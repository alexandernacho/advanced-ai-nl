import { readFile, appendFile } from 'node:fs/promises';
import { fileURLToPath } from 'node:url';
import path from 'node:path';

const dir = path.dirname(fileURLToPath(import.meta.url));
const input = JSON.parse(await readFile(path.join(dir, 'lokaal-inputs.json'), 'utf8'));
const test = process.argv.includes('--test');
const output = path.join(dir, 'lokaal.md');
const safe = text => String(text).replaceAll('|', '\\|').replaceAll('\r', '').replaceAll('\n', '<br>');
if (!test) await appendFile(output, '\n\n## Resultaten lokale run\n\n| ID | Verwacht antwoord | Antwoord lokaal model | Tijd (seconden) | Goed? |\n|---|---|---|---:|---|\n');
for (const item of test ? input.slice(0, 1) : input) {
  try {
    const response = await fetch('http://127.0.0.1:11434/api/generate', {method:'POST', headers:{'Content-Type':'application/json'}, body:JSON.stringify({model:'gemma4:e2b-it-q4_K_M', prompt:item.prompt, stream:false, think:false})});
    if (!response.ok) throw new Error(`Ollama gaf HTTP ${response.status}`);
    const result = await response.json();
    if (test) { console.log('T01: technische test geslaagd; antwoord niet getoond of opgeslagen.'); continue; }
    const seconds = (result.total_duration / 1e9).toFixed(2);
    console.log(`${item.id}\nInput: ${item.input}\nAntwoord: ${result.response}\nVerwacht: ${item.verwacht}\nTijd: ${seconds} seconden\n`);
    await appendFile(output, `| ${item.id} | ${safe(item.verwacht)} | ${safe(result.response)} | ${seconds} |  |\n`);
  } catch (error) { console.error(`Fout bij ${item.id}: ${error.message}`); process.exitCode = 1; break; }
}
