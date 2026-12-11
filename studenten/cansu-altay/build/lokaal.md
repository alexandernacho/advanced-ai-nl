# Lokale test — Trainingsnotities

## Mijn verwachting vóór de test

Ik verwacht dat het lokale model lager scoort dan de 10 op 10 van mijn laatste cloudtest. Bij korte, duidelijke notities verwacht ik weinig problemen. Ik denk dat het model soms een typfout in de naam van een oefening mist. Ook verwacht ik dat het vaker fouten maakt bij afkortingen of ontbrekende informatie, bijvoorbeeld door een aantal sets te gokken.

- **Lokaal model** — `llama3.2`
- **RAM van deze Mac** — 8 GB
- **Laatste cloudmodeltest** — 10/10 met GPT‑5.6 Luna high en prompt v5 ([logboek](log.md#24-oktober-2026--modeltest-week-5)).
- **Prompt** — [v5](prompt-v5.md), de versie waarmee T01–T10 in de cloudmodeltest zijn gemeten. T07 staat ook als voorbeeld in die prompt.
- **Geheugen** — De download is circa 2,0 GB. Het script gebruikt een contextvenster van 2.048 tokens om het extra geheugengebruik te beperken. Het werkelijke RAM-gebruik tijdens de run is nog niet gemeten.

## Zo start je de run

De test gebruikt de gewone processor (CPU). Bij de eerste poging stopte Ollama bij T01 met `GGML_ASSERT(buf_dst) failed`.

Zorg dat Ollama draait en dat `llama3.2` al lokaal aanwezig is. Voer deze commando’s uit in Terminal vanuit je eigen map `studenten/cansu-altay`.

Als Ollama nog niet draait, start de lokale server in een apart Terminal-venster en laat dat venster open:

```sh
OLLAMA_NO_CLOUD=1 OLLAMA_HOST=127.0.0.1:11434 /Applications/Ollama.app/Contents/Resources/ollama serve
```

Voor een korte controle met alleen T01:

```sh
python3 build/lokaal-run --alleen-t01
```

Voor de volledige run met T01 tot en met T10:

```sh
python3 build/lokaal-run
```

Het script voegt de resultaten hieronder toe. Vul de kolom `goed?` zelf in.

## Resultaten — 2026-12-04 00:30:58

| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd in seconden | goed? |
|---|---|---|---:|---|
| T01 | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; bulgarian split squat &#124; 20kg &#124; 4 &#124; 12 &#124; | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; bulgarian split squat &#124; 20 kg &#124; 4 &#124; 12 &#124; | 29.640326208 | |

## Resultaten — 2026-12-04 00:39:54

| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd in seconden | goed? |
|---|---|---|---:|---|
| T01 | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; bulgarian split squat &#124; 20kg &#124; 4 &#124; 12 &#124; | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; bulgarian split squat &#124; 20kg &#124; 4 &#124; 12 &#124; | 29.512557959 | ja |
| T02 | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; RDL &#124; 40kg &#124; 4 &#124; 12 &#124; | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; RDL &#124; 40 kg &#124; 4 &#124; 12 &#124; | 4.565499375 | ja |
| T03 | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; cable kickbacks &#124; 15kg &#124; 4 &#124; 12 &#124; | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; cable kickbaks &#124; 15kg &#124; 4 &#124; 12 &#124; | 4.988698625 | nee |
| T04 | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; hip thrusts &#124; 60kg &#124; 4 &#124; 12 &#124; | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; hip thrusts &#124; 60kg &#124; 4 &#124; 12 &#124; | 4.636519083 | ja |
| T05 | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; seated hamstring curl &#124; 20kg &#124; 4 &#124; 12 &#124; | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; seated hamstring curl &#124; 20 kg &#124; 4 &#124; 12 &#124; | 4.657053458 | ja |
| T06 | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; cable straight arm pull down &#124; 20kg &#124; onbekend &#124; 3 x 12, laatste set: tot failure (aantal onbekend) &#124; | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; cable strght arm pull down &#124; 20kg &#124; 3 &#124; 12, tot failure (aantal onbekend) &#124; | 6.082631042 | nee |
| T07 | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; Dumbbell Row (Single‑Arm) &#124; onbekend &#124; 4 &#124; 15 &#124; | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; Dumbbell Row (Single-Arm) &#124; onbekend &#124; 4 &#124; 15 &#124; | 5.20238375 | ja |
| T08 | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; dumbbell pullover &#124; 10kg, 12, 14 &#124; 3 &#124; tot failure (aantal onbekend), tot failure (aantal onbekend), tot failure (aantal onbekend) &#124; | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; dumbbell pullover &#124; 10kg &#124; 3 &#124; onbekend &#124;<br>&#124; dumbbell pullover &#124; 12kg &#124; 3 &#124; onbekend &#124;<br>&#124; dumbbell pullover &#124; 14kg &#124; 3 &#124; onbekend &#124; | 8.489063666 | nee |
| T09 | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; facepulls &#124; 30kg &#124; 4 &#124; onbekend, onbekend, onbekend, tot failure (aantal onbekend) &#124; | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; Facepulls &#124; 30kg &#124; 4 &#124; onbekend (tot faillure) &#124; | 5.4270195 | nee |
| T10 | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; lat pulldown &#124; 35kg &#124; 3 &#124; 12 &#124; | &#124; Oefening &#124; Gewicht &#124; Sets &#124; Herhalingen &#124;<br>&#124;---&#124;---&#124;---&#124;---&#124;<br>&#124; Lat Pulldown &#124; 35 kg &#124; 3 &#124; 12 &#124; | 5.164028667 | ja |

## Vergelijking cloud en lokaal

| | Cloud | Lokaal |
|---|---|---|
| Model | GPT-5,6 Luna high | llama3,2 op de CPU |
| Geheugen van mijn Mac | — | 8 GB |
| Score op dezelfde tien inputs | 10/10 | 6/10 |
| Modelkosten per run van tien inputs | Circa $0,0033, raming op basis van [de modeltest](modellen,md) | € 0 aan modelkosten |
| Tijd per input | Niet opgenomen in deze vergelijking | Gemiddeld 7,87 s, mediaan 5,18 s |
| Waar ging mijn invoer naartoe? | Servers van de aanbieder | Ollama op mijn Mac |
| Waargenomen fouten | Geen op deze testset | Typfouten bleven staan bij T03 en T06. Bij T06, T08 en T09 gingen ook details over de sets verloren. |
