# Oefening 1: de trifecta van mijn eigen AI

| Connector of tool | 1. Onbetrouwbare inhoud? | 2. Privédata? | 3. Weg naar buiten? |
|---|---|---|---|
| Gmail | ✔ iedereen kan me mailen | ✔ al mijn mails | ✔ send_message, reply, forward |
| CoinGecko | ✘ publieke prijzen | ✘ | ✘ |
| Claude Docs | ✘ | ✔ mijn documenten | ✔ export en delen |
| Artifacts | ✘ | ✘ | ✔ publish zet een pagina online |
| klantbericht (skill) | ✔ bericht van een vreemde koper | ✘ | ✘ ik verstuur zelf |
| Build: leveranciersproduct screenen | ✔ productpagina van een vreemde verkoper | ✘ | ✘ |
| WebSearch | ✔ webpagina's | ✘ | ✔ de zoekvraag gaat naar buiten |
| Bash | ✔ kan webpagina's ophalen | ✔ alle bestanden op mijn laptop | ✔ kan internet op |
| SendMessage, PushNotification, RemoteTrigger | ✘ | ✘ | ✔ |

## Tel samen

Alle drie in 1 gesprek: Gmail alleen heeft al de 3 benen. Ook WebSearch + Bash samen.

## Het been dat ik wegknip

Ik zet send_message, reply en forward op Always ask in de Gmail-connector. Been 3 is dus niet weg: Claude kan nog mailen, maar moet het mij altijd eerst vragen. Ik ben de rem. Echt wegknippen kan met Never allow. Wat ik verlies: ongeveer 10 seconden per mail.

## Oefening 2

Mijn capstone-plek: mijn eigen verkoop op Vinted. De tool zoals ik hem echt gebruik: de Build en klantbericht, in een apart gesprek zonder Gmail, WebSearch en Bash.

**1. Onbetrouwbare inhoud:** ✔ De verkopers op AliExpress, Alibaba en DHgate schrijven de productpagina's die ik plak. Elke koper op Vinted kan me een bericht sturen, dat ik in klantbericht plak. In mijn Gmail kunnen valse leveranciers of spammers mij van alles sturen.

**2. Privédata:** ✔ Via Gmail: al mijn mails, Vinted-verkopen, namen en adressen van kopers, bestellingen bij AliExpress. Via Bash: alle bestanden op mijn laptop, ook verkoopcijfers en inkoopprijzen (± 5 euro inkoop, ± 17 euro verkoop). Betaalgegevens staan niet in mijn mail of bestanden, die kan hij niet zien.

**3. Weg naar buiten:** ✔ Via Gmail: send_message, reply en forward, die staan op Always ask. Via Bash en WebSearch: internet op, dus data naar buiten. Artifacts: een pagina online zetten. Op Vinted zelf kan hij niets: berichten aan kopers verstuur ik zelf.

**Het been dat ik wegknip:** been 3. Ik draai de Build en klantbericht in een apart gesprek zonder Gmail, WebSearch en Bash. Ik plak alleen de tekst erin. Dan kan hij niets versturen. Wat het kost: ik kopieer de pagina zelf en plak het antwoord zelf naar Vinted, ongeveer 1 minuut per product of bericht. Dat deed ik al zo. In Gmail laat ik versturen op Always ask: daar is het een rem, geen knip.

**Shadow AI:** Heel soms gebruik ik Perplexity, buiten mijn vaste tool, om iets op te zoeken over een product. Daar zitten mijn regels A-D niet in, dus dan check ik niet op namaak of CE. Ik weet niet waar wat ik daar plak naartoe gaat.

**Zelfzeker fout:** Als de tool zelfzeker GO zegt bij een product met risico, koop ik het in. Dan ben ik het hele bedrag van een bestelling kwijt (20 à 60 euro), of krijg ik problemen op Vinted. Bij mijn hertest was 1 van de 13 fout (T05). Ik controleer zelf: ik zoek elk citaat met Ctrl+F op de pagina, dan zie ik of het verzonnen is. Een antwoord aan een koper lees ik altijd na voor ik het zelf verstuur, dus een verkeerde belofte vang ik daar. Wie het anders merkt: de koper, en dan is het te laat.
