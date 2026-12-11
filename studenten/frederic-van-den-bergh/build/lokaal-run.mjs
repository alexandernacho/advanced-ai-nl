// Lokale testrun: stuurt build/lokaal-inputs.json naar het lokale Ollama-model.
// Gebruikt alleen Node (ingebouwd) en localhost. Geen internet, geen extra installaties.
//
// Gebruik:
//   node build/lokaal-run.mjs          -> alle inputs in lokaal-inputs.json
//   node build/lokaal-run.mjs T01      -> alleen T01 (of meerdere IDs: T01 T02)

import { readFileSync, writeFileSync, existsSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const MODEL = "gemma4:e2b-it-q4_K_M"; // lokaal model, geen :cloud
const URL_GENERATE = "http://localhost:11434/api/generate";

const here = dirname(fileURLToPath(import.meta.url));
const inputsPath = join(here, "lokaal-inputs.json");
const mdPath = join(here, "lokaal.md");

const START = "<!-- tabel-start -->";
const EIND = "<!-- tabel-eind -->";

const data = JSON.parse(readFileSync(inputsPath, "utf8"));
const filter = process.argv.slice(2).map((s) => s.toUpperCase());
const inputs = filter.length ? data.inputs.filter((i) => filter.includes(i.id)) : data.inputs;

if (inputs.length === 0) {
  console.error("Geen inputs gevonden voor:", filter.join(", "));
  process.exit(1);
}

const een_regel = (tekst) => tekst.replace(/\s+/g, " ").trim();
const cel = (tekst) => tekst.replace(/\|/g, "\\|").replace(/\r?\n/g, " <br> ").trim();

async function vraag(prompt) {
  const res = await fetch(URL_GENERATE, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ model: MODEL, prompt, stream: false, think: false }),
  });
  if (!res.ok) {
    throw new Error(`HTTP ${res.status}: ${await res.text()}`);
  }
  return res.json();
}

const rijen = [];

for (const [n, item] of inputs.entries()) {
  if (n > 0) console.log("");
  process.stdout.write(`${item.id}: ${een_regel(item.input)}\n`);
  let antwoord, seconden;
  try {
    const r = await vraag(item.prompt);
    antwoord = (r.response ?? "").trim();
    seconden = (r.total_duration ?? 0) / 1e9;
  } catch (err) {
    if (err.cause?.code === "ECONNREFUSED" || /fetch failed/.test(err.message)) {
      console.error("\nKan Ollama niet bereiken op localhost:11434. Start Ollama en probeer opnieuw.");
      process.exit(1);
    }
    antwoord = `FOUT: ${err.message}`;
    seconden = NaN;
  }
  console.log(`Antwoord lokaal model:\n${antwoord}`);
  console.log(`Verwacht: ${item.verwacht}`);
  console.log(`Tijd: ${Number.isNaN(seconden) ? "-" : seconden.toFixed(2) + " s"}`);
  rijen.push({ id: item.id, verwacht: item.verwacht, antwoord, seconden });
}

// Tabel onder in lokaal.md schrijven, tussen de markers
const tabel = [
  "| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd (s) | goed? |",
  "|---|---|---|---|---|",
  ...rijen.map((r) =>
    `| ${r.id} | ${cel(r.verwacht)} | ${cel(r.antwoord)} | ${Number.isNaN(r.seconden) ? "-" : r.seconden.toFixed(2)} | |`
  ),
].join("\n");

if (!existsSync(mdPath)) {
  console.error("\nlokaal.md bestaat niet; tabel niet opgeslagen.");
  process.exit(1);
}
let md = readFileSync(mdPath, "utf8");
const a = md.indexOf(START);
const b = md.indexOf(EIND);
if (a === -1 || b === -1) {
  md += `\n${START}\n${tabel}\n${EIND}\n`;
} else {
  md = md.slice(0, a + START.length) + "\n" + tabel + "\n" + md.slice(b);
}
writeFileSync(mdPath, md, "utf8");
console.log(`\nTabel opgeslagen in ${mdPath}`);
