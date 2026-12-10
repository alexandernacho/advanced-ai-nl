# Draait T01-T10 uit lokaal-inputs.json op een lokaal model via Ollama.
#   python3 build/lokaal-run.py [T01 T02 ...]
# Alleen localhost, geen internet. Het verwachte antwoord gaat nooit mee naar het model.
# Schrijft een tabel onderaan build/lokaal.md, met een lege kolom "goed?".
import json, os, sys, urllib.request, urllib.error

B = os.path.dirname(os.path.abspath(__file__))
cfg = json.load(open(f"{B}/lokaal-inputs.json"))
MODEL, ONLY = cfg["model"], sys.argv[1:]


def vraag(tekst):
    # num_ctx: Ollama knipt standaard af op een klein contextvenster, en dan valt
    # het begin van de prompt stil weg. 16384 tokens is ruim genoeg voor prompt plus input.
    body = {"model": MODEL, "prompt": tekst, "stream": False, "think": False,
            "options": {"num_ctx": 16384}}
    for _ in range(2):
        req = urllib.request.Request("http://localhost:11434/api/generate",
                                     data=json.dumps(body).encode(),
                                     headers={"Content-Type": "application/json"})
        try:
            with urllib.request.urlopen(req, timeout=900) as r:
                return json.load(r)
        except urllib.error.HTTPError as e:
            # Een model dat niet kan denken, weigert het veld "think": dan zonder.
            if e.code == 400 and "think" in body:
                del body["think"]
                continue
            raise


def cel(s):
    return " ".join(str(s).split()).replace("|", "\\|")


rijen = []
for i in cfg["inputs"]:
    if ONLY and i["id"] not in ONLY:
        continue
    res = vraag(i["tekst"])
    sec = res["total_duration"] / 1e9
    print(f"{i['id']}  ({sec:.1f} s)\nInput:    {cel(i['input'])}\nLokaal:\n{res['response'].strip()}\nVerwacht: {i['verwacht']}\n", flush=True)
    rijen.append(f"| {i['id']} | {cel(i['verwacht'])} | {cel(res['response'])} | {sec:.1f} | |")

with open(f"{B}/lokaal.md", "a") as f:
    f.write(f"\n## Run op {MODEL}\n\n| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd (s) | goed? |\n|---|---|---|---|---|\n")
    f.write("\n".join(rijen) + "\n")
print(f"{len(rijen)} antwoorden bijgeschreven in build/lokaal.md")
