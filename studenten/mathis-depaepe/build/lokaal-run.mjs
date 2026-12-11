// Lokale run van de Build: prompt v5 op T01–T10, met een model in Ollama op deze laptop.
// Gebruikt geen internet, alleen http://localhost:11434. Het verwachte antwoord gaat nooit mee naar het model.
// Gebruik (vanuit studenten/mathis-depaepe): node build/lokaal-run.mjs [model] [aantal inputs]
// Zonder argumenten: gemma4:e2b-it-q4_K_M, T01–T10.
import { readFileSync, appendFileSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";

const [MODEL = "gemma4:e2b-it-q4_K_M", N = 10] = process.argv.slice(2);
const OLLAMA = "http://localhost:11434";
const buildDir = dirname(fileURLToPath(import.meta.url));
const inputs = JSON.parse(readFileSync(join(buildDir, "lokaal-inputs.json"), "utf8")).slice(0, Number(N));

async function post(path, body) {
  const r = await fetch(OLLAMA + path, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(body) });
  if (!r.ok) throw new Error(`${path}: HTTP ${r.status} ${await r.text()}`);
  return r.json();
}

// Kan het model denken? Dan "think": false meesturen.
let show;
try { show = await post("/api/show", { model: MODEL }); }
catch (e) { console.error(`Ollama niet bereikbaar of model ${MODEL} niet gevonden. Draait Ollama? (${e.message})`); process.exit(1); }
const canThink = (show.capabilities || []).includes("thinking");

const cell = (s) => String(s).replace(/\r?\n/g, " ").replace(/\|/g, "\\|").trim();
const eenRegel = (input) => cell(input.split("ADVERTENTIE\n")[1] || input).slice(0, 140);
const rows = [];

console.log(`Model: ${MODEL} · denken: ${canThink ? "uit" : "kan niet"} · ${inputs.length} inputs\n`);
for (const { id, input, verwacht } of inputs) {
  const body = { model: MODEL, prompt: input, stream: false };
  if (canThink) body.think = false;
  let antwoord, sec;
  try {
    const res = await post("/api/generate", body);
    antwoord = res.response.trim();
    sec = (res.total_duration / 1e9).toFixed(1);
  } catch (e) {
    antwoord = "FOUT: " + e.message;
    sec = "—";
  }
  const verwachtTekst = Object.entries(verwacht).map(([k, v]) => `${k}: ${v}`).join("; ");
  console.log(`${id} · ${eenRegel(input)}`);
  console.log(`Lokaal model:\n${antwoord}`);
  console.log(`Verwacht: ${verwachtTekst}`);
  console.log(`Tijd: ${sec} s\n`);
  rows.push(`| ${id} | ${cell(Object.entries(verwacht).map(([k, v]) => `${k}: ${v}`).join("<br>"))} | ${cell(antwoord)} | ${sec} | |`);
}

const datum = new Date().toISOString().slice(0, 10);
appendFileSync(join(buildDir, "lokaal.md"),
  `\n## Resultaat lokale run (${datum}, ${MODEL})\n\n` +
  `| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd (s) | goed? |\n|---|---|---|---|---|\n` +
  rows.join("\n") + "\n");
console.log("Tabel toegevoegd onder build/lokaal.md.");
