#!/usr/bin/env python3
"""Draait prompt v2 op T01-T10, 2 keer per review, met een lokaal Ollama-model.
Gebruik (in de map build/):  python3 run-lokaal.py llama3.2:3b
Test zonder Ollama:          python3 run-lokaal.py llama3.2:3b --dry
"""
import re, subprocess, sys, time, pathlib

model = sys.argv[1] if len(sys.argv) > 1 else "llama3.2:3b"
dry = "--dry" in sys.argv
here = pathlib.Path(__file__).parent

prompt_md = (here / "prompt.md").read_text()
template = re.search(r"```text\n(.*?)\n```", prompt_md, re.S).group(1)
head = template.split("REVIEW\n")[0]

tests = (here / "test-set.md").read_text()
reviews = re.findall(r"### (T\d\d) \(([^)]*)\)\n\n((?:>.*\n?)+)", tests)
out_dir = here / "lokaal-output"
out_dir.mkdir(exist_ok=True)

summary = []
for rid, score, quote in reviews:
    text = "\n".join(l[1:].strip() for l in quote.strip().splitlines()).replace("**", "")
    full = f"{head}REVIEW\nScore: {score}\nText: {text}\n"
    for run in (1, 2):
        if dry:
            ans = "(dry run)"
        else:
            t = time.time()
            r = subprocess.run(["ollama", "run", model], input=full,
                               capture_output=True, text=True)
            ans = r.stdout.strip() + (f"\n[stderr] {r.stderr}" if r.returncode else "")
            ans += f"\n[{time.time()-t:.1f} s]"
        (out_dir / f"{rid}-run{run}.txt").write_text(ans)
        summary.append(f"## {rid} run {run}\n{ans}\n")
        print(f"{rid} run {run} klaar")
(here / "lokaal-resultaten.md").write_text(f"# Ruwe antwoorden ({model})\n\n" + "\n".join(summary))
print("Klaar. Zie lokaal-resultaten.md")
