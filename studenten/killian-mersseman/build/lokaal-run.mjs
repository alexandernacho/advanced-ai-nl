import { readFile, appendFile } from 'node:fs/promises';
import { request } from 'node:http';
import { parseArgs } from 'node:util';

const { values } = parseArgs({
  options: {
    proef: { type: 'boolean' },
    kort: { type: 'boolean' },
    'toon-korte-prompt': { type: 'boolean' },
  },
});
const korteInvoer = values.proef || values.kort || values['toon-korte-prompt'];
const model = 'llama3.2';
const inputs = JSON.parse(await readFile(new URL('./lokaal-inputs.json', import.meta.url), 'utf8'));
const ids = korteInvoer
  ? ['T01']
  : Array.from({ length: 10 }, (_, index) => `T${String(index + 1).padStart(2, '0')}`);
if (!ids.every((id, index) => inputs[index]?.id === id && inputs[index].prompt && inputs[index].verwacht)
    || (!korteInvoer && inputs.length !== ids.length)) {
  throw new Error(`lokaal-inputs.json moet ${korteInvoer ? 'T01' : 'T01 tot T10'} bevatten, met prompt en verwacht antwoord.`);
}
if (!values.proef) {
  const onbevestigd = inputs.slice(0, ids.length).filter(input => input.verwachting_bevestigd === false);
  if (onbevestigd.length) {
    throw new Error(`Bevestig eerst de verwachte antwoorden voor ${onbevestigd.map(input => input.id).join(', ')}.`);
  }
}

function cel(tekst) {
  return String(tekst).replaceAll('|', '&#124;').replace(/\r?\n/g, '<br>');
}

function genereer(payload) {
  const body = JSON.stringify(payload);
  return new Promise((resolve, reject) => {
    // Ollama sends headers only after generation when stream is false.
    const aanvraag = request('http://127.0.0.1:11434/api/generate', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Content-Length': Buffer.byteLength(body),
      },
    }, async antwoord => {
      try {
        antwoord.setEncoding('utf8');
        let tekst = '';
        for await (const deel of antwoord) tekst += deel;
        resolve({ status: antwoord.statusCode, inhoud: JSON.parse(tekst) });
      } catch (fout) {
        reject(fout);
      }
    });
    aanvraag.on('error', reject);
    aanvraag.end(body);
  });
}

const verslag = new URL('./lokaal.md', import.meta.url);
async function bewaarRij(index, rij) {
  const titel = values.kort ? 'Verkorte vervolgtest T01' : 'Lokale run';
  const kop = index === 0
    ? `\n## ${titel}\n\n| ID | Verwacht antwoord | Lokaal antwoord | Tijd (s) | Goed? |\n|---|---|---|---:|---|\n`
    : '';
  await appendFile(verslag, kop + rij);
}

for (const [index, input] of inputs.slice(0, ids.length).entries()) {
  let prompt = input.prompt;
  if (korteInvoer) {
    const [instructies, ...paginas] = prompt.split(/(?=^--- PDF-pagina \d+ ---$)/m);
    const bronpaginas = new Set([1, 3, 26, 28, 37]);
    prompt = instructies + paginas.filter(pagina => {
      const nummer = Number(pagina.match(/^--- PDF-pagina (\d+) ---/)[1]);
      return bronpaginas.has(nummer);
    }).join('');
  }
  if (values['toon-korte-prompt']) {
    process.stdout.write(prompt);
    break;
  }
  console.log(`${input.id} — ${input.samenvatting}: Ollama verwerkt het rapport…`);
  const { status, inhoud: antwoord } = await genereer({
    model,
    prompt,
    stream: false,
    truncate: false,
    options: korteInvoer
      ? { num_ctx: 8192, ...(values.proef && { num_predict: 64 }) }
      : { num_ctx: 49152 },
  });
  if (status !== 200) {
    const melding = `Ollama gaf HTTP ${status}${antwoord.error ? `: ${antwoord.error}` : ''}`;
    if (values.proef || status === 404) throw new Error(`${input.id}: ${melding}`);
    await bewaarRij(index, `| ${input.id} | ${cel(input.verwacht)} | ${cel(melding)} | | |\n`);
    console.log(`${input.id} — ${input.samenvatting}\n${melding}\nVerwacht: ${input.verwacht}\n`);
    continue;
  }
  if (!antwoord.done || typeof antwoord.response !== 'string' || !Number.isFinite(antwoord.total_duration)) {
    throw new Error(`${input.id}: Ollama gaf geen volledig antwoord met tijdsmeting.`);
  }
  const seconden = (antwoord.total_duration / 1e9).toFixed(2);
  if (values.proef) {
    console.log(`${input.id}: verbinding en antwoordformaat gecontroleerd (${seconden} s).`);
    break;
  }
  await bewaarRij(index, `| ${input.id} | ${cel(input.verwacht)} | ${cel(antwoord.response)} | ${seconden} | |\n`);
  console.log(`${input.id} — ${input.samenvatting}\n${antwoord.response}\nVerwacht: ${input.verwacht}\nTijd: ${seconden} s\n`);
}
