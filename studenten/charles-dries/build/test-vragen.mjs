import { readFile } from 'node:fs/promises';

const prompt = (await readFile(new URL('./prompt-v2.md', import.meta.url), 'utf8')).split('```text\n')[1].split('```')[0];
const cases = [
  ['V01', 'Krijgen we korting als we met een grote groep komen?', 'prijs', 'vraag'],
  ['V02', 'Is er overnachting beschikbaar?', 'onzeker/anders', 'vraag'],
  ['V03', 'Is het een risicofuif en kan ik mij veilig voelen?', 'veiligheid', 'vraag'],
];
for (const [id, input, onderwerp, soort] of cases) {
  try {
    const response = await fetch('http://127.0.0.1:11434/api/generate', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ model: 'gemma4:e2b-it-q4_K_M', prompt: prompt + input, stream: false, think: false }) });
    if (!response.ok) throw new Error(`Ollama gaf HTTP ${response.status}`);
    const result = await response.json();
    console.log(JSON.stringify({ id, verwacht: { onderwerp, soort }, antwoord: result.response }));
  } catch (error) {
    console.error(`${id}: ${error.message}`);
    process.exitCode = 1;
    break;
  }
}
