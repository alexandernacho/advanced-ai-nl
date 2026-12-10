#!/usr/bin/env python3
"""Lokale testrun van de Build: stuurt elke input naar het lokale Ollama-model.

Gebruik (vanuit studenten/vincent-pots):
    python3 build/lokaal-run.py          # alle inputs in lokaal-inputs.json
    python3 build/lokaal-run.py T01      # alleen de opgegeven ID's

Alleen de standaardbibliotheek van Python. Alleen localhost, geen internet.
Het verwachte antwoord wordt nooit naar het model gestuurd.
"""
import json
import sys
import time
import urllib.error
import urllib.request
from pathlib import Path

MODEL = "llama3.2"
CAN_THINK = False  # llama3.2 kan niet denken, dus "think" wordt niet meegestuurd
URL = "http://localhost:11434/api/generate"  # vaste localhost-adres, geen andere host

BUILD = Path(__file__).resolve().parent
INPUTS = BUILD / "lokaal-inputs.json"
TABEL = BUILD / "lokaal.md"
MARKER = "<!-- tabel -->"


def vraag_model(prompt):
    payload = {"model": MODEL, "prompt": prompt, "stream": False}
    if CAN_THINK:
        payload["think"] = False
    data = json.dumps(payload).encode("utf-8")
    req = urllib.request.Request(URL, data=data, headers={"Content-Type": "application/json"})
    with urllib.request.urlopen(req, timeout=900) as resp:
        return json.loads(resp.read().decode("utf-8"))


def een_regel(tekst):
    return " ".join(tekst.split())


def cel(tekst):
    return tekst.replace("|", "\\|").replace("\r", "").replace("\n", "<br>")


def schrijf_tabel(rijen):
    tekst = TABEL.read_text(encoding="utf-8") if TABEL.exists() else ""
    if MARKER not in tekst:
        tekst = tekst.rstrip() + "\n\n" + MARKER + "\n"
    voor = tekst.split(MARKER)[0] + MARKER + "\n\n"
    tabel = ["| ID | Verwacht antwoord | Antwoord lokaal model | Tijd (s) | goed? |",
             "|---|---|---|---|---|"]
    for r in rijen:
        tabel.append(f"| {r['id']} | {cel(r['verwacht'])} | {cel(r['antwoord'])} | {r['tijd']} |  |")
    TABEL.write_text(voor + "\n".join(tabel) + "\n", encoding="utf-8")


def main():
    items = json.loads(INPUTS.read_text(encoding="utf-8"))["items"]
    if len(sys.argv) > 1:
        gevraagd = set(a.upper() for a in sys.argv[1:])
        items = [i for i in items if i["id"] in gevraagd]
        if not items:
            sys.exit(f"Geen inputs gevonden voor: {', '.join(sorted(gevraagd))}")

    rijen = []
    for item in items:
        start = time.time()
        try:
            antwoord_json = vraag_model(item["prompt"])
            antwoord = antwoord_json.get("response", "").strip()
            tijd = round(antwoord_json.get("total_duration", 0) / 1e9, 2)
        except (urllib.error.URLError, OSError, ValueError) as fout:
            antwoord = f"FOUT: {fout}"
            tijd = round(time.time() - start, 2)

        print(f"{item['id']}")
        print(f"Input:    {een_regel(item['input'])}")
        print(f"Antwoord: {antwoord}")
        print(f"Verwacht: {item['verwacht']}")
        print(f"Tijd:     {tijd} s")
        print()
        sys.stdout.flush()

        rijen.append({"id": item["id"], "verwacht": item["verwacht"],
                      "antwoord": antwoord, "tijd": tijd})

    schrijf_tabel(rijen)
    print(f"Tabel geschreven in {TABEL}")


if __name__ == "__main__":
    main()
