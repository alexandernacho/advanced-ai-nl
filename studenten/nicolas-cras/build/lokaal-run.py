#!/usr/bin/env python3
"""Lokale testrun van de Build met Ollama. Praat alleen met localhost.

Gebruik:  python3 build/lokaal-run.py            (alle inputs)
          python3 build/lokaal-run.py --only T01 (één input)
"""

import json
import sys
import urllib.error
import urllib.request
from datetime import datetime
from pathlib import Path

MODEL = "llama3.2"
HOST = "http://localhost:11434"
NUM_CTX = 4096

MAP = Path(__file__).resolve().parent
INPUTS = MAP / "lokaal-inputs.json"
VERSLAG = MAP / "lokaal.md"

# Lege ProxyHandler: nooit via een proxy, altijd rechtstreeks naar localhost.
OPENER = urllib.request.build_opener(urllib.request.ProxyHandler({}))


def vraag(pad, gegevens):
    verzoek = urllib.request.Request(
        HOST + pad,
        data=json.dumps(gegevens).encode("utf-8"),
        headers={"Content-Type": "application/json"},
    )
    with OPENER.open(verzoek, timeout=600) as antwoord:
        return json.load(antwoord)


def cel(tekst):
    return tekst.strip().replace("|", "\\|").replace("\r", "").replace("\n", "<br>")


def schrijf(tekst):
    with VERSLAG.open("a", encoding="utf-8") as bestand:
        bestand.write(tekst)


def main():
    inputs = json.loads(INPUTS.read_text(encoding="utf-8"))
    argumenten = sys.argv[1:]
    if argumenten:
        if len(argumenten) != 2 or argumenten[0] != "--only":
            sys.exit("Gebruik: python3 build/lokaal-run.py [--only T01]")
        inputs = [x for x in inputs if x["id"] == argumenten[1]]
        if not inputs:
            sys.exit(f"Onbekende input: {argumenten[1]}")

    if MODEL.endswith("cloud"):
        sys.exit("Alleen lokale modellen.")

    try:
        info = vraag("/api/show", {"model": MODEL})
    except urllib.error.HTTPError as fout:
        sys.exit(f"Ollama draait, maar kent {MODEL} niet ({fout.code}). Doe: ollama pull {MODEL}")
    except (urllib.error.URLError, OSError) as fout:
        sys.exit(f"Geen verbinding met Ollama op {HOST} ({fout}). Start Ollama met: open -a Ollama")
    kan_denken = "thinking" in info.get("capabilities", [])

    soort = f"Testrun (alleen {inputs[0]['id']})" if argumenten else "Run"
    schrijf(
        f"\n## {soort} van {datetime.now():%Y-%m-%d %H:%M}, model {MODEL}\n\n"
        "| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd (s) | goed? |\n"
        "|---|---|---|---:|---|\n"
    )

    for item in inputs:
        # Alleen de prompt gaat naar het model, nooit het verwachte antwoord.
        gegevens = {
            "model": MODEL,
            "prompt": item["prompt"],
            "stream": False,
            "options": {"num_ctx": NUM_CTX},
        }
        if kan_denken:
            gegevens["think"] = False

        kort = item["input"] if len(item["input"]) <= 150 else item["input"][:147] + "..."
        print(f"{item['id']}\nInput: {kort}\nBezig...", flush=True)

        try:
            resultaat = vraag("/api/generate", gegevens)
            antwoord = resultaat["response"]
            seconden = f"{resultaat['total_duration'] / 1e9:.1f}"
            gelukt = True
        except (urllib.error.URLError, OSError, KeyError, ValueError) as fout:
            antwoord, seconden, gelukt = f"FOUT: {fout}", "-", False

        print(f"\nAntwoord lokaal model:\n{antwoord.strip()}")
        print(f"\nVerwacht antwoord:\n{item['verwacht']}")
        print(f"\nTijd: {seconden} s")
        if gelukt and resultaat.get("prompt_eval_count", 0) >= NUM_CTX - 50:
            print("Let op: de prompt vult het hele contextvenster en is mogelijk ingekort.")
        print(flush=True)

        schrijf(f"| {item['id']} | {cel(item['verwacht'])} | {cel(antwoord)} | {seconden} |  |\n")

        if not gelukt and argumenten:
            sys.exit(1)

    print(f"Klaar. De tabel staat onderaan in {VERSLAG}")


if __name__ == "__main__":
    main()
