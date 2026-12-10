# Trifecta, 8 december 2026

## Oefening 1: mijn eigen AI

Actief in de Claude-app (Instellingen → Plugins): Claude in Chrome, Gmail, Google Drive, Microsoft 365. De tools heb ik laten oplijsten door de app zelf.

| Connector of tool | 1. Onbetrouwbare inhoud? | 2. Privédata? | 3. Weg naar buiten? |
|---|---|---|---|
| Gmail | ✔ iedereen kan me mailen | ✔ al mijn mails | ✔ `send_message`, `forward` |
| Google Drive | ✔ anderen kunnen bestanden met me delen | ✔ schoolwerk, documenten | ✔ `share_file` |
| Microsoft 365 | ✔ iedereen kan naar mijn schoolmail sturen | ✔ schoolmail, agenda, namen op school | ✔ `outlook_send_mail`, `forward` |
| Claude in Chrome | ✔ elke webpagina | ✔ ik ben ingelogd op Canvas, Gmail… | ✔ `navigate`, `form_input` |
| CoinGecko | ✘ publieke prijzen | ✘ | ✘ alleen een prijs opvragen |
| Skill `/les` | ✘ slides van de docent | ✘ lesmateriaal, niet geheim | ✘ de skill zelf verstuurt niets |
| Build (zonder tools) | ✔ mails van vreemden | ✔ de inhoud van mijn mails | ✘ `--tools ""`: hij kan niets versturen |

**Samen in één gesprek:** in de Claude-app staan de vier connectors tegelijk aan. Elk heeft op zich al alle drie de benen.

**Het been dat ik wegknip:** 3. Ik moet dan zelf op verzenden klikken.
**Hoe:** in de app per tool instellen dat Claude altijd eerst toestemming vraagt (versturen, delen, links openen). Want dan kan ik alles blijven gebruiken.
**Zwak punt:** het werkt alleen als ik echt lees wat ik goedkeur.

## Oefening 2: mijn capstone-plek

Het "bedrijf" ben ik. Mijn advies (pitch 1): AI sorteert mijn schoolmails automatisch in mijn mailbox, met Claude en de Microsoft 365-connector.

| | Bij mij |
|---|---|
| **1. Onbetrouwbare inhoud** | ✔ Iedereen kan naar mijn schoolmail sturen |
| **2. Privédata** | ✔ Schoolmail, agenda, namen op school |
| **3. Weg naar buiten** | ✔ `outlook_send_mail`, `outlook_forward_mail`, `sharepoint_upload_file` staan standaard aan |
| **Het been dat ik wegknip** | 3: versturen heeft de tool niet nodig om te sorteren. Kost: 0 seconden per mail, want sorteren heeft geen versturen nodig. Wel één keer instellen in de app. |
| **Shadow AI** | Ik plakte mijn 30 testmails in Claude. De namen heb ik pas erna vervangen, in mijn testset. |
| **Zelfzeker fout** | Het ergste: een taak met een deadline belandt bij `negeren`. Ik zou het niet merken. In mijn test van 30 mails gebeurde het niet. Oplossing: elke dag even in `negeren` kijken. Dat kost wel tijd van mijn winst. |
