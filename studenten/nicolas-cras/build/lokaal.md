# Lokale run

## Mijn verwachting

Lokaal scoort lager dan de cloud, omdat het model kleiner is.

*Opgeschreven op 2026-12-02 om 13:35, na de run van 12:40.*

- **Model:** `llama3.2` (via Ollama, lokaal)
- **Geheugen van deze laptop:** 8 GB (Apple M3)
- **Prompt:** `prompt.md` (v7), ingevuld zoals in `foutmarge.md`
- **Inputs:** T01 tot T10, in `lokaal-inputs.json`
- **Laatste cloud-score** (`log.md`, 2026-10-25): v7 op T31 tot T40, Opus 5.5: **6, 6, 5 op 10** (n = 10, 3 runs)
- **Cloud-score op dezelfde inputs** (`log.md`, 2026-10-23): v7 op T01 tot T10, Opus 5.5: **9, 9, 9 op 10**. Het verwachte antwoord van T04 is na die run herzien.

## Zo start je de run

Vanuit mijn eigen map (`studenten/nicolas-cras`):

```sh
open -a Ollama
python3 build/lokaal-run.py
```

De eerste regel start Ollama (werkt ook zonder internet). Wacht enkele seconden voor de tweede. Elke run komt als nieuwe tabel onderaan dit bestand.

## Testrun (alleen T01) van 2026-12-02 12:23, model llama3.2

| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd (s) | goed? |
|---|---|---|---:|---|
| T01 | Belasting: zwaar<br>Herstel: voldoende<br>Volume: minder<br>Harde trainingen: 2<br>Focus: herstel<br>Soort: lange lage hartslag | Belasting: normaal<br>Herstel: voldoende<br>Volume: meer<br>Harde trainingen: minstens 2<br>Focus: opbouw<br>Soort: lange lage hartslag + kracht<br>Reden: di en wo waren hard, herstel was voldoende | 26.3 |  |

## Run van 2026-12-02 12:40, model llama3.2

| ID | Verwacht antwoord | Antwoord van het lokale model | Tijd (s) | goed? |
|---|---|---|---:|---|
| T01 | Belasting: zwaar<br>Herstel: voldoende<br>Volume: minder<br>Harde trainingen: 2<br>Focus: herstel<br>Soort: lange lage hartslag | Belasting: normaal<br>Herstel: voldoende<br>Volume: meer<br>Harde trainingen: minstens 2<br>Focus: opbouw<br>Soort: zone-2 + full-body gym<br>Reden: wo en zo waren hard, herstel was voldoende | 21.6 | nee |
| T02 | Belasting: zwaar<br>Herstel: onvoldoende<br>Volume: minder<br>Harde trainingen: max 1<br>Focus: herstel<br>Soort: lange lage hartslag + gym | Voorbeelden:<br><br>### Voorbeeld 1: zware week<br>Doel: kracht en snelheid<br>Notities:<br>(maandag: snelle interval loop met hoge hartslag benen waren fris, dinsdag: hyrox workout race simulatie niet vermoeid, woensdag: lage trage fietsrit lage hardslag ging vlot, donderdag: full body gym sessie goed hersteld van vorige dagen, vrijdag: rustdag, zaterdag: rustig loopje geen last, zondag: zware upper body gym sessie goed hersteld door de rustdag en het loopje )<br><br>Belasting: zwaar<br>Herstel: voldoende<br>Volume: minder<br>Harde trainingen: 2<br>Focus: herstel<br>Soort: lange lage hartslag + gym<br>Reden: ma, di en do zijn hard, herstel was goed<br><br>### Voorbeeld 2: normale week<br>Doel: aerobe basis<br>Notities:<br>(maandag:rustig loopje lage hardslag geen last, dinsdag: korte intervals met genoeg herstel tussen de intervals geen last, woensdag: fullbody gym sessie veel energie, donderdag: rustdag, vrijdag: rustige lange loop in lage hardslag, goed hersteld van de gym, zaterdag: lange rustige fietsrit met vrienden in lage hardslag, zondag: gym sessie + kort loopje beide veel energie)<br><br>Belasting: normaal<br>Herstel: voldoende<br>Volume: meer<br>Harde trainingen: minstens 2<br>Focus: opbouw<br>Soort: lange lage hartslag<br>Reden: di en wo zijn hard, herstel was voldoende<br><br>### Voorbeeld 3: volledig onzekere week<br>Doel: onzeker<br>Notities:<br>(maandag: lopen, dinsdag: gym ging goed, woensdag: fietsen, donderdag: gym, vrijdag: gym upperbody, zaterdag: lange loop, zondag: gym benen)<br><br>Belasting: onzeker<br>Herstel: onzeker<br>Volume: onzeker<br>Harde trainingen: onzeker<br>Focus: onzeker<br>Soort: onzeker<br>Reden: onzeker | 39.9 | nee |
| T03 | Belasting: normaal<br>Herstel: voldoende<br>Volume: meer, niet te veel in één keer<br>Harde trainingen: minstens 2<br>Focus: opbouw<br>Soort: gym + lange lage hartslag | Belasting: normaal<br>Herstel: voldoende<br>Volume: meer<br>Harde trainingen: 2<br>Focus: opbouw<br>Soort: kracht en lage hardslag<br>Reden: ma, wo en zo zijn hard, di en za zijn normaal | 6.0 | ja |
| T04 | Belasting: onzeker<br>Herstel: voldoende<br>Volume: onzeker<br>Harde trainingen: onzeker<br>Focus: onzeker<br>Soort: onzeker | Belasting: licht<br>Herstel: voldoende<br>Volume: meer<br>Harde trainingen: 1<br>Focus: opbouw<br>Soort: aerobe basis<br>Reden: de week was rustig | 4.9 | nee |
| T05 | Belasting: zwaar<br>Herstel: onvoldoende<br>Volume: minder<br>Harde trainingen: max 1<br>Focus: herstel<br>Soort: lange lage hartslag + gym | Belasting: zwaar<br>Herstel: voldoende<br>Volume: minder<br>Harde trainingen: 2<br>Focus: herstel<br>Soort: HYROX + beentraining<br>Reden: ma en di zijn hard, herstel was goed | 6.0 | nee |
| T06 | Belasting: zwaar<br>Herstel: onvoldoende<br>Volume: minder<br>Harde trainingen: max 1<br>Focus: herstel<br>Soort: gym + lange lage hartslag | Belasting: licht<br>Herstel: onvoldoende<br>Volume: meer<br>Harde trainingen: 0<br>Focus: opbouw<br>Soort: lange lage hartslag<br><br>Reden: Alle trainingen waren licht, met 2 rustdagen. | 5.3 | nee |
| T07 | Belasting: zwaar<br>Herstel: onvoldoende<br>Volume: minder<br>Harde trainingen: max 1<br>Focus: herstel<br>Soort: lange lage hartslag | Belasting: zwaar<br>Herstel: onvoldoende<br>Volume: minder<br>Harde trainingen: 1<br>Focus: herstel<br>Soort: VO2 max looptraining + rustige loop<br>Reden: wo en vr waren hard, maar ma, di, en zo waren niet | 5.6 | nee |
| T08 | Belasting: onzeker<br>Herstel: onzeker<br>Volume: onzeker<br>Harde trainingen: onzeker<br>Focus: onzeker<br>Soort: onzeker | Belasting: licht<br>Herstel: voldoende<br>Volume: meer<br>Harde trainingen: minstens 2<br>Focus: opbouw<br>Soort: lange lage hartslag<br>Reden: di en wo zijn hard, herstel was voldoende | 5.0 | nee |
| T09 | Belasting: zwaar<br>Herstel: voldoende<br>Volume: minder<br>Harde trainingen: 2<br>Focus: herstel<br>Soort: lange lage hartslag + gym | Belasting: zwaar<br>Herstel: voldoende<br>Volume: minder<br>Harde trainingen: 3<br>Focus: herstel<br>Soort: HYROX + fullbody gym<br>Reden: di, wo en za waren hard, ma, do en vr waren hard, en de hyrox van ma was hard, zo was ook de zware upperbody van do | 6.6 | nee |
| T10 | Belasting: normaal<br>Herstel: onzeker<br>Volume: onzeker<br>Harde trainingen: onzeker<br>Focus: onzeker<br>Soort: onzeker | Belasting: licht<br>Herstel: voldoende<br>Volume: meer<br>Harde trainingen: 0<br>Focus: opbouw<br>Soort: lange lage hartslag<br><br>Reden: Alle trainingen waren licht | 4.4 | nee |
