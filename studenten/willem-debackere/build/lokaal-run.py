"""Stuurt de inputs uit build/lokaal-inputs.json één voor één naar het lokale model (Ollama, localhost).

Gebruik vanuit de map studenten/willem-debackere:
    python build/lokaal-run.py            # alle inputs
    python build/lokaal-run.py --only T01 # alleen één input
"""
import json
import sys
import time
import urllib.request
from pathlib import Path

MODEL = "gemma4:e2b-it-q4_K_M"
URL = "http://localhost:11434/api/generate"
MAP = Path(__file__).resolve().parent
INPUTS = MAP / "lokaal-inputs.json"
LOKAAL_MD = MAP / "lokaal.md"
KOP = "## Resultaten per input"


try:
    sys.stdout.reconfigure(encoding="utf-8")
except AttributeError:
    pass


def vraag_model(prompt):
    body = json.dumps({
        "model": MODEL,
        "prompt": prompt,
        "stream": False,
        "think": False,
    }).encode("utf-8")
    req = urllib.request.Request(URL, data=body, headers={"Content-Type": "application/json"})
    start = time.time()
    with urllib.request.urlopen(req, timeout=900) as resp:
        data = json.loads(resp.read().decode("utf-8"))
    seconden = data.get("total_duration", 0) / 1e9 or (time.time() - start)
    return data.get("response", "").strip(), seconden


def cel(tekst):
    return str(tekst).replace("\n", " ").replace("|", "/").strip()


def main():
    only = None
    if "--only" in sys.argv:
        only = sys.argv[sys.argv.index("--only") + 1]
    items = json.loads(INPUTS.read_text(encoding="utf-8"))
    if only:
        items = [i for i in items if i["id"] == only]

    rijen = []
    for item in items:
        eerste_regel = item["prompt"].split("URL: ", 1)[-1].split("\n", 1)[0]
        print(f"{item['id']}  |  {eerste_regel}")
        antwoord, seconden = vraag_model(item["prompt"])
        print(antwoord)
        print(f"Verwacht: {item['verwacht']}")
        print(f"Tijd: {seconden:.1f} s")
        print()
        rijen.append((item["id"], item["verwacht"], antwoord, seconden))

    tabel = [
        KOP,
        "",
        "| ID | Verwacht antwoord | Antwoord lokaal model | Tijd (s) | goed? |",
        "|---|---|---|---|---|",
    ]
    for tid, verwacht, antwoord, seconden in rijen:
        tabel.append(f"| {tid} | {cel(verwacht)} | {cel(antwoord)} | {seconden:.1f} | |")
    nieuw = "\n".join(tabel) + "\n"

    tekst = LOKAAL_MD.read_text(encoding="utf-8") if LOKAAL_MD.exists() else ""
    if KOP in tekst:
        tekst = tekst.split(KOP, 1)[0]
    LOKAAL_MD.write_text(tekst.rstrip() + "\n\n" + nieuw, encoding="utf-8")
    print(f"Tabel geschreven naar {LOKAAL_MD}")


if __name__ == "__main__":
    main()
