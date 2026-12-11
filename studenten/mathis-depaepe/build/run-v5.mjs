// Productie-setup: prompt v5 uit prompt.md, met de bron uit bronnen/rolex-staat.md,
// op T01–T30 uit test-set.md. Zelfde opstelling als run-foutmarge.mjs:
// elke run een aparte `claude -p`-aanroep, zonder tools, vanuit een eigen lege map buiten de repo.
// Gebruik (vanuit deze map): node run-v5.mjs <uitvoermap> [model] [effort] [runs] [aantal inputs]
// Zonder model/effort/runs/aantal: claude-sonnet-5-5, effort medium, 2 runs, T01–T30.
import { readFileSync, writeFileSync, mkdirSync, mkdtempSync, existsSync, readdirSync } from "node:fs";
import { spawn } from "node:child_process";
import { join, dirname } from "node:path";
import { tmpdir } from "node:os";
import { fileURLToPath } from "node:url";

const [outDir, MODEL = "claude-sonnet-5-5", EFFORT = "medium", RUNS = 2, N = 30] = process.argv.slice(2);
const PARALLEL = 6;

const buildDir = dirname(fileURLToPath(import.meta.url));
if (!outDir) throw new Error("Gebruik: node run-v5.mjs <uitvoermap>");
if (existsSync(outDir) && readdirSync(outDir).length) throw new Error(`${outDir} is niet leeg`);
mkdirSync(outDir, { recursive: true });
const read = (f) => readFileSync(join(buildDir, f), "utf8").replace(/\r\n/g, "\n");

// Bron: alles onder de streep in bronnen/rolex-staat.md.
const bron = read("bronnen/rolex-staat.md").split("\n---\n")[1].trim();

// Prompt: het ```text-blok uit prompt.md, afgeknipt na "ADVERTENTIE", met de bron ingevuld.
const block = read("prompt.md").match(/```text\n([\s\S]*?)\n```/)[1];
const placeholder = "[plak de tekst uit bronnen/rolex-staat.md]";
if (!block.includes(placeholder)) throw new Error("Plaats voor de bron niet gevonden in prompt.md");
const head = block
  .slice(0, block.indexOf("ADVERTENTIE\n") + "ADVERTENTIE\n".length)
  .replace(placeholder, bron);

// Advertenties: het eerste ```-blok onder elke "### Txx" in test-set.md.
const testSet = read("test-set.md");
const jobs = [];
for (let i = 1; i <= Number(N); i++) {
  const id = "T" + String(i).padStart(2, "0");
  const ad = testSet.match(new RegExp(`### ${id}\\n[\\s\\S]*?\`\`\`\\n([\\s\\S]*?)\\n\`\`\``))[1];
  const input = head + ad + "\n";
  writeFileSync(join(outDir, `${id}-input.txt`), input);
  for (let run = 1; run <= Number(RUNS); run++) jobs.push({ id, run, input });
}

function runOne({ id, run, input }) {
  return new Promise((resolve) => {
    const workDir = mkdtempSync(join(tmpdir(), "build-run-"));
    // shell: true om de npm-shim van claude te vinden; "\"\"" geeft een lege --tools.
    const p = spawn("claude", [
      "-p", "--model", MODEL, "--tools", "\"\"", "--safe-mode", "--strict-mcp-config",
      "--no-session-persistence", "--output-format", "json", "--effort", EFFORT,
    ], { cwd: workDir, shell: true, timeout: 300000 });
    let out = "", err = "";
    p.stdout.on("data", (d) => (out += d));
    p.stderr.on("data", (d) => (err += d));
    p.on("close", () => {
      writeFileSync(join(outDir, `${id}-run${run}.raw.json`), out + (err ? "\nSTDERR:\n" + err : ""));
      let text = "";
      try { text = JSON.parse(out).result; } catch { text = "PARSE-FOUT"; }
      writeFileSync(join(outDir, `${id}-run${run}.txt`), text);
      console.log(id, "run", run, "klaar");
      resolve();
    });
    p.stdin.end(input);
  });
}

const queue = [...jobs];
await Promise.all(Array.from({ length: PARALLEL }, async () => {
  while (queue.length) await runOne(queue.shift());
}));
