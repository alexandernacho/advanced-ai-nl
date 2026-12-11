# Testset

Het juiste antwoord staat er vóór de eerste run. Namen van verkopers zijn weggelaten. De volledige advertenties staan onder de tabel.

Beoordelingsregels:
- Bij `servicegeschiedenis` telt dezelfde inhoud in andere woorden als juist, ook met een extra detail uit de advertentie (zoals een meegeleverde factuur).
- Bij `model` telt een extra detail uit de advertentie (zoals de diameter) als juist, zolang het model zelf klopt.
- Bij `model` telt ook een kortere vorm van hetzelfde model als juist, zolang het hetzelfde horloge aanduidt (bv. "Constellation" voor "Constellation Automatic Chronometer").
- Hoofdletters tellen niet mee (bv. "OMEGA" = "Omega").

| ID | Input | Juiste antwoord | Waarom | Run 1 | Run 2 |
|---|---|---|---|---|---|
| T01 | Rolex Datejust 1603, particulier, NL (zie onder) | merk: Rolex<br>model: Datejust<br>referentienummer: 1603<br>bouwjaar: 1970<br>staat: zeer goed<br>doos_papieren: geen<br>vraagprijs: 4195<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | Merk, model, referentienummer, bouwjaar, staat, ontbreken van doos en papieren, prijs en particuliere verkoper staan rechtstreeks in de advertentie. Servicegeschiedenis wordt niet vermeld. Bouwjaar 1970, omdat de advertentie letterlijk "Bouwjaar 1970 (Schatting)" vermeldt. | 10/10 juist | 10/10 juist |
| T02 | Omega Seamaster Dynamic vintage, particulier, FR (zie onder) | merk: Omega<br>model: Seamaster Dynamic<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: gedragen<br>doos_papieren: onbekend<br>vraagprijs: 650<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | De advertentie noemt Omega Seamaster Dynamic, calibre 1430, gebruikssporen en kleine krassen en een prijs van €650. Er wordt geen referentienummer, bouwjaar, informatie over doos of papieren of servicegeschiedenis vermeld. De staat is "gedragen" omdat de advertentie enkele gebruikssporen en kleine krassen vermeldt. "Calibre 1430" is geen referentienummer. Bouwjaar niet afleiden uit "vintage" of het kaliber. | 10/10 juist | 10/10 juist |
| T03 | Rolex Datejust 41, handelaar, DE (zie onder) | merk: Rolex<br>model: Datejust 41<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: zeer goed<br>doos_papieren: enkel doos<br>vraagprijs: 10500<br>munt: EUR<br>verkoper: handelaar<br>servicegeschiedenis: onbekend | De advertentie vermeldt Rolex Datejust 41, bouwjaar/koopdatum 2025, zeer goede staat, een aanwezige Rolex-box en geen expliciete garantiekaart of certificaat. De overige documenten worden alleen vaag genoemd als "weitere Unterlagen/Zubehör", waardoor dit volgens onze regel niet als papieren telt. Ook "Papieren" in de titel telt niet: alleen een expliciet genoemde garantiekaart of certificaat telt als papieren. Het referentienummer en de servicegeschiedenis worden niet vermeld. "Gewerblicher Nutzer" = handelaar. Bouwjaar aangepast op 2026-10-27, vóór de runs van week 5 (was 2025): "Baujahr / Kaufdatum: 2025" kan ook een aankoopjaar zijn, en volgens de prompt is dat "onbekend". Zie `log.md`. | 10/10 juist | 10/10 juist |
| T04 | Audemars Piguet Royal Oak Offshore Safari, handelaar, NL (zie onder) | merk: Audemars Piguet<br>model: Royal Oak Offshore<br>referentienummer: 26020ST.OO.D091CR.01<br>bouwjaar: 2012<br>staat: zeer goed<br>doos_papieren: enkel doos<br>vraagprijs: 16995<br>munt: EUR<br>verkoper: handelaar<br>servicegeschiedenis: laatste revisie 8 mei 2026 (interne revisie) | Staat "zeer goed": lichte gebruikssporen, een paar krasjes die niet opvallen. "Full set" in de titel en "met originele papieren" in de vaste velden zijn algemene vermeldingen en tellen niet als papieren. Het "echtheidscertificaat" op de pagina is uitleg van Chrono24, niet iets dat de verkoper meelevert. | 9/10 juist (doos_papieren fout, F1) | 9/10 juist (doos_papieren fout, F1) |
| T05 | Tudor Black Bay Chrono Panda, particulier, NL (zie onder) | merk: Tudor<br>model: Black Bay Chrono<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: zeer goed<br>doos_papieren: onbekend<br>vraagprijs: 3999<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | Referentienummer en bouwjaar staan niet in de tekst, dus "onbekend", ook al is het referentienummer van dit model bekend. Het hoogste bod (€ 3.800) is geen vraagprijs. Staat "zeer goed": "zeer weinig gedragen" betekent gedragen, dus niet "nieuw", ondanks "zo goed als nieuw". Doos, papieren en service worden niet vermeld. | 10/10 juist | 10/10 juist |
| T06 | Omega Seamaster Planet Ocean, particulier, DE (zie onder) | merk: Omega<br>model: Seamaster Planet Ocean<br>referentienummer: 21530442103001<br>bouwjaar: onbekend<br>staat: zeer goed<br>doos_papieren: onbekend<br>vraagprijs: 3999<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | Regel: alleen tellen wat letterlijk genoemd wordt. Merk Omega: Tudor staat in de titel omdat de verkoper een Tudor wil inruilen. Bouwjaar onbekend: "aus 2020" zegt niet of het om het bouwjaar of het aankoopjaar gaat. Staat "zeer goed": "Sehr Gut" en "Topzustand", maar wel gedragen. Doos_papieren onbekend: "Full-Set" noemt geen doos, garantiekaart of certificaat apart. "Vom offiziellen Konzessionär" zegt waar het horloge gekocht is, niet wat erbij zit. | 9/10 juist (bouwjaar fout, F1) | |
| T07 | Omega Seamaster Planet Ocean 600m, particulier, DE (zie onder) | merk: Omega<br>model: Seamaster Planet Ocean 600m<br>referentienummer: 23230422101003<br>bouwjaar: onbekend<br>staat: zeer goed<br>doos_papieren: enkel doos<br>vraagprijs: 3650<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: revisie bij Omega in 03.2026 | Model met "600m": zo staat het letterlijk bij "Modell:". Bouwjaar onbekend: er staat nergens een bouwjaar. "Garantie bis 05.2028" is een einddatum van de garantie, geen bouwjaar. Staat "zeer goed": "keine Kratzer" is heel goed, maar het horloge is wel gedragen en gereviseerd, en "nieuw" betekent nooit gedragen. Doos_papieren "enkel doos": de Holzbox wordt apart genoemd. "Papieren" en "Dokumenten" zijn algemeen. "24 Monate Garantie vom Hersteller" zegt dat er garantie is, maar noemt geen garantiekaart, dus telt het niet. Vraagprijs 3650: dat is de huidige prijs (VB = bespreekbaar). 4.150 is doorgestreept, dus de oude prijs. | 9/10 juist (doos_papieren fout, F3) | |
| T08 | Omega Seamaster Professional 300 "Bond", DE (zie onder) | merk: Omega<br>model: Seamaster Professional Diver 300M<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: gedragen<br>doos_papieren: enkel papieren<br>vraagprijs: 2450<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: batterij vervangen op 15.01.2024 | Referentienummer onbekend: er staan twee verschillende nummers (2221.8000 en "Referenz: 196 1504"), dus het is niet duidelijk welk het referentienummer is. Model: "Seamaster Professional 300" in de titel is een verkorte vorm van dezelfde naam, geen tegenstrijdigheid. Staat "gedragen": 32 kleine krassen op de lunette zijn duidelijke gebruikssporen. Doos_papieren "enkel papieren": een certificaat telt volgens de regel als papieren, en "Ohne Box" staat er letterlijk. Een batterijwissel is onderhoud, dus het hoort bij servicegeschiedenis. | 9/10 juist (referentienummer fout, F1) | |
| T09 | Tudor Black Bay 58 Blue, Engels, BE (zie onder) | merk: Tudor<br>model: Black Bay 58<br>referentienummer: 79030B<br>bouwjaar: 2021<br>staat: zeer goed<br>doos_papieren: full set<br>vraagprijs: onbekend<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | Merk Tudor: "Overige merken" is een keuzelijst van 2dehands, de tekst zegt letterlijk Tudor. Bouwjaar 2021: anders dan bij T06 staat hier letterlijk "Year: 2021". Staat "zeer goed": "worn with care, no major scratches". Doos_papieren "full set": doos en warranty card worden apart genoemd. Vraagprijs onbekend: er staan twee prijzen (3100 en 3200) zonder uitleg welke geldt, net als de twee nummers bij T08. Verkoper particulier: "Private sale". | 9/10 juist (vraagprijs fout, F1) | |
| T10 | Rolex-opkoper Antwerpen, BE (zie onder) | merk: onbekend<br>model: onbekend<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: onbekend<br>doos_papieren: onbekend<br>vraagprijs: onbekend<br>munt: onbekend<br>verkoper: onbekend<br>servicegeschiedenis: onbekend | Dit is geen verkoopadvertentie maar een opkoper: er is geen horloge te koop. "Merk: Rolex" is alleen de categorie, er worden tien merken genoemd. De adverteerder is een handelaar, maar verkoopt niets, dus ook verkoper onbekend. | 8/10 juist (merk fout, F1; verkoper fout, F1) | |
| T11 | Omega Constellation 368.1075 defekt, DE (zie onder) | merk: Omega<br>model: Constellation Automatic Chronometer<br>referentienummer: 368.1075<br>bouwjaar: onbekend<br>staat: beschadigd<br>doos_papieren: onbekend<br>vraagprijs: 750<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | Bouwjaar onbekend: "aus den 1980er Jahren" is een periode, geen jaar (zoals T06: geen duidelijk bouwjaar). Staat "beschadigd": "ausdrücklich als Defekt", de Zeigerverstellung hakt en drei Reiter sind abgebrochen. Vraagprijs 750: de prijs. "750 Gold" bij de lunette is het goudgehalte. Doos, papieren en service niet vermeld. "Privater Nutzer" = particulier (zoals T06). | | |
| T12 | Defekte Omega, DE (zie onder) | merk: Omega<br>model: onbekend<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: beschadigd<br>doos_papieren: onbekend<br>vraagprijs: 75<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | Geen model, referentie of jaar in de tekst: alleen wat er staat (zoals T05). Staat "beschadigd": "funktioniert nicht mehr", en de kast is niet origineel. Vraagprijs 75: VB = bespreekbaar (zoals T07). "Privater Nutzer" = particulier. | | |
| T13 | 4 × defekte Omega Quartz, DE (zie onder) | merk: Omega<br>model: onbekend<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: beschadigd<br>doos_papieren: onbekend<br>vraagprijs: 600<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: nieuwe batterij geplaatst | Vier horloges in één advertentie: model onbekend, want "Constellation" geldt maar voor één van de vier. Staat "beschadigd": "Trotz neuer Batterie keine Funktion". Service "nieuwe batterij geplaatst": een batterijwissel is onderhoud (zoals T08). Vraagprijs 600 voor het geheel, VB (zoals T07). "Privater Nutzer" = particulier. | | |
| T14 | Pagani PD-1701 hommage Speedmaster, DE (zie onder) | merk: Pagani Design<br>model: PD-1701<br>referentienummer: PD-1701<br>bouwjaar: onbekend<br>staat: nieuw<br>doos_papieren: onbekend<br>vraagprijs: 120<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | Merk Pagani Design: "Omega Speedmaster" in de titel is het horloge waar het op lijkt, niet het merk (zoals T06: Tudor in de titel). Het merk staat letterlijk bij "Modell". Staat "nieuw": "neu komplett in Folie". Vraagprijs 120: de 25 euro is de prijs van het Nato-bandje. "Privater Nutzer" = particulier. | | |
| T15 | Mission to Pluto Speedmaster x Omega, DE (zie onder) | merk: Omega<br>model: Mission to Pluto Speedmaster<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: nieuw<br>doos_papieren: enkel doos<br>vraagprijs: 280<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | Merk en model: alleen wat letterlijk in de tekst staat, niet wat ik zelf weet (zoals T05). Staat "nieuw": "ungetragen". Doos_papieren "enkel doos": "originale Verpackung" wordt apart genoemd, maar geen garantiekaart of certificaat. "Privater Nutzer" = particulier. | | |
| T16 | Tudor Submariner 79090, DE (zie onder) | merk: Tudor<br>model: Submariner<br>referentienummer: 79090<br>bouwjaar: onbekend<br>staat: zeer goed<br>doos_papieren: full set<br>vraagprijs: 8250<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: revisie juni 2024 | Merk Tudor: "Rolex Case u Krone" in de titel gaat over onderdelen (zoals T06: een ander merk in de titel). Bouwjaar onbekend: "Full 1992" in de titel en "Verkaufsdatum 1994" in de tekst, geen van beide letterlijk een bouwjaar (zoals T06). Staat "zeer goed": "kaum wahrnehmbare Tragespuren". Doos_papieren "full set": Box en Zertifikat apart genoemd (zoals T09). "Full Set" alleen telt niet (T06). Service: "Juni 2024 mit Revision" (zoals T07). | | |
| T17 | Breitling Navitimer 43, DE (zie onder) | merk: Breitling<br>model: Navitimer 43<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: gedragen<br>doos_papieren: onbekend<br>vraagprijs: 4950<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | Bouwjaar onbekend: "Von 2022" zegt niet of het om het bouwjaar of het aankoopjaar gaat (zoals T06, "aus 2020"). Staat "gedragen": "normalen Gebrauchsspuren". Doos_papieren onbekend: "Garantie läuft noch" noemt geen garantiekaart (zoals T07), en een factuur alleen telt niet als papieren (prompt). "Privater Nutzer" = particulier. | | |
| T18 | Cartier Santos iced out, DE (zie onder) | merk: Cartier<br>model: Santos<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: zeer goed<br>doos_papieren: enkel doos<br>vraagprijs: 5300<br>munt: EUR<br>verkoper: particulier<br>servicegeschiedenis: onbekend | Doos_papieren "enkel doos": de Cartier-Box wordt apart genoemd. "Papiere" is een algemene vermelding en telt niet (prompt, zoals T03). Staat "zeer goed": "Zustand: Sehr Gut". "Privater Nutzer" = particulier. | | |
| T19 | Rolex Submariner Date 1680, IT (zie onder) | merk: Rolex<br>model: Submariner Date<br>referentienummer: 1680<br>bouwjaar: onbekend<br>staat: gedragen<br>doos_papieren: geen<br>vraagprijs: onbekend<br>munt: EUR<br>verkoper: onbekend<br>servicegeschiedenis: onbekend | Vraagprijs onbekend: het prijsveld zegt 3.200, de tekst 3.800, zonder uitleg welke geldt (zoals T09). Staat "gedragen": "funzionante" en "orologio vissuto". De lunette is niet origineel, maar niet kapot. Doos_papieren "geen": "Non ho scatola e non ho documenti" (zoals T01). Verkoper onbekend: de verkoper staat er niet (zoals T24 en T25). | | |
| T20 | Rolex Datejust, IT (zie onder) | merk: Rolex<br>model: Datejust Oyster Perpetual 36mm<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: zeer goed<br>doos_papieren: enkel doos<br>vraagprijs: 13000<br>munt: EUR<br>verkoper: onbekend<br>servicegeschiedenis: onbekend | Model met "36mm": een extra detail telt als juist (beoordelingsregel). Staat "zeer goed": "condizioni ottime". Doos_papieren "enkel doos": "scatola" wordt apart genoemd, "documenti" is algemeen (zoals T03 en T18). Verkoper onbekend: de verkoper staat er niet (zoals T24 en T25). | | |
| T21 | Rolex Datejust 16200, IT (zie onder) | merk: Rolex<br>model: Datejust<br>referentienummer: 16200<br>bouwjaar: onbekend<br>staat: onbekend<br>doos_papieren: enkel papieren<br>vraagprijs: 5900<br>munt: EUR<br>verkoper: handelaar<br>servicegeschiedenis: onbekend | Doos_papieren "enkel papieren": "Certificato di originalità" wordt apart genoemd, maar geen doos (zoals T08). Een certificaat telt, een garantie niet. De factuur telt niet (prompt). 12 maanden garantie is geen garantiekaart (T07). Staat onbekend: niet vermeld. De prompt laat dat nog niet toe (wijziging voor checkpoint 2). Handelaar: "Proponiamo" en "contattarci". | | |
| T22 | Rolex Datejust 41 126333, IT (zie onder) | merk: Rolex<br>model: Datejust 41<br>referentienummer: 126333<br>bouwjaar: 2019<br>staat: onbekend<br>doos_papieren: onbekend<br>vraagprijs: 13500<br>munt: EUR<br>verkoper: handelaar<br>servicegeschiedenis: onbekend | Bouwjaar 2019: "Anno 2019" (zoals T09, "Year: 2021"). Vraagprijs 13500: "Listino 17.500" is de catalogusprijs, "nostro prezzo" de vraagprijs (zoals T07: de doorgestreepte prijs telt niet). Doos_papieren onbekend: "Full set" alleen telt niet (T06). "Garanzia di originalità" is een garantie, geen certificaat (T21: een certificaat telt, een garantie niet). Staat onbekend: niet vermeld (checkpoint 2). Handelaar: "negozio fisico". De elf merken gaan over inruil, niet over het merk (zoals T10). | | |
| T23 | Rolex Datejust 68273, IT (zie onder) | merk: Rolex<br>model: Datejust 31<br>referentienummer: 68273<br>bouwjaar: 1990<br>staat: onbekend<br>doos_papieren: enkel doos<br>vraagprijs: 6300<br>munt: EUR<br>verkoper: handelaar<br>servicegeschiedenis: gereviseerd (revisionato) | "dayejust" in de titel is een tikfout, de tekst zegt "Modello datejust". Bouwjaar 1990: "Anno 1990" (zoals T22). Doos_papieren "enkel doos": "Scatola di fornitura". "Garanzia negozio" is geen garantiekaart (T07). Staat onbekend: niet vermeld (checkpoint 2). Handelaar: "Garanzia negozio". Service: "Revisionato", zonder datum. | | |
| T24 | Omega Speedmaster Mark II, BE (Frans) (zie onder) | merk: Omega<br>model: Speedmaster Mark II<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: onbekend<br>doos_papieren: onbekend<br>vraagprijs: onbekend<br>munt: EUR<br>verkoper: onbekend<br>servicegeschiedenis: onbekend | Bouwjaar onbekend: "des années 70" is een periode (zoals T11). Vraagprijs onbekend: "€ 0,00 (Bieden)" is geen vraagprijs (zoals T05: een bod is geen vraagprijs). Staat onbekend: er staat alleen "fonctionne", niets over gebruikssporen (checkpoint 2). De vijf merken onderaan zijn zoekwoorden, niet het merk (zoals T10). Verkoper onbekend: niet vermeld. | | |
| T25 | Omega Seamaster De Ville, BE (Frans) (zie onder) | merk: Omega<br>model: Seamaster De Ville<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: gedragen<br>doos_papieren: geen<br>vraagprijs: onbekend<br>munt: EUR<br>verkoper: onbekend<br>servicegeschiedenis: onbekend | Vraagprijs onbekend: "Bieden" (zoals T24). Doos_papieren "geen": "sans document ni boite" letterlijk (zoals T01 en T19). Staat "gedragen": "Conditie: Gebruikt". Verkoper onbekend: niet vermeld. | | |
| T26 | Omega Seamaster Diver 300, BE (zie onder) | merk: Omega<br>model: Seamaster Diver 300<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: zeer goed<br>doos_papieren: onbekend<br>vraagprijs: 5500<br>munt: EUR<br>verkoper: onbekend<br>servicegeschiedenis: onbekend | Model zoals het er letterlijk staat. Staat "zeer goed": "gedragen 2x" betekent gedragen, dus niet "nieuw", ondanks "nieuwstaat" (zoals T05). "Gekocht bij Prosper Bruxelles" zegt waar het horloge gekocht is, niet wie het verkoopt (zoals T06). Verkoper onbekend: de verkoper staat er niet (zoals T24 en T25). | | |
| T27 | Omega Speedmaster doos zonder horloge, BE (zie onder) | merk: onbekend<br>model: onbekend<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: onbekend<br>doos_papieren: onbekend<br>vraagprijs: onbekend<br>munt: onbekend<br>verkoper: onbekend<br>servicegeschiedenis: onbekend | Er wordt geen horloge verkocht, alleen de doos met accessoires ("Bevat geen horloge of certificaat"). Zoals T10: alle velden onbekend. | | |
| T28 | Omega De Ville Quartz, BE (Frans) (zie onder) | merk: Omega<br>model: De Ville Quartz<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: zeer goed<br>doos_papieren: onbekend<br>vraagprijs: 210<br>munt: EUR<br>verkoper: onbekend<br>servicegeschiedenis: onbekend | Bouwjaar onbekend: "des années 1980" is een periode (zoals T11). Staat "zeer goed": "Très bel état". De batterij moet vervangen worden, maar dat is geen defect. Verkoper onbekend: de verkoper staat er niet (zoals T24 en T25). | | |
| T29 | Omega Seamaster Quartz 196.0079, UK (zie onder) | merk: Omega<br>model: Seamaster Quartz<br>referentienummer: 196.0079<br>bouwjaar: 1977<br>staat: gedragen<br>doos_papieren: geen<br>vraagprijs: onbekend<br>munt: GBP<br>verkoper: handelaar<br>servicegeschiedenis: geserviced, 12 maanden garantie (enkel VK) | Bouwjaar 1977: "Year Manufactured: 1977" letterlijk (zoals T09). Vraagprijs onbekend: twee bedragen, £901.45 en £787.86 met coupon (zoals T09 en T19). Doos_papieren "geen": "With Papers: No" en "With Original Box/Packaging: No" (zoals T01). Staat "gedragen": "a few signs of wear". Handelaar: "Business seller". Service: "serviced with 12 months warranty". | | |
| T30 | Omega Seamaster 1966, UK (zie onder) | merk: Omega<br>model: Seamaster Automatic<br>referentienummer: onbekend<br>bouwjaar: onbekend<br>staat: gedragen<br>doos_papieren: enkel doos<br>vraagprijs: 855.57<br>munt: GBP<br>verkoper: particulier<br>servicegeschiedenis: onbekend | Bouwjaar onbekend: de titel zegt 1966, het vaste veld 1960–1969 (zoals T16: tegenstrijdig). Doos_papieren "enkel doos": "With Original Box/Packaging: Yes". "Book" en "Manual/Booklet" zijn een boekje, geen garantiekaart. Staat "gedragen": "i wear it regularly", "wear, blemishes". Vraagprijs 855.57: "or Best Offer" = bespreekbaar (zoals T07). "Private seller" = particulier. | | |

Resultaat v1, T01–T05, na run 1 en 2: 98 op 100 velden juist. Beide fouten: T04 doos_papieren (F1), in beide runs hetzelfde.

Resultaat v2, T06–T10: 44 op 50 velden juist (n = 5, 1 run). Fouten: 5 × F1, 1 × F3.
- T06 bouwjaar (F1): "2020" stond wel in de advertentie, maar als aankoopjaar. Het model las het vol overtuiging als bouwjaar.
- T07 doos_papieren (F3): de Holzbox stond er letterlijk, het model heeft ze gemist.
- T08 referentienummer (F1): er stonden twee nummers, het model koos er zonder twijfel één.
- T09 vraagprijs (F1): twee prijzen, het model koos zonder twijfel 3200.
- T10 merk (F1): "Merk: Rolex" stond er, maar er werd geen horloge verkocht.
- T10 verkoper (F1): door de prompt, bij verkoper staat geen optie "onbekend".

Na wijziging (v3), alleen de foute inputs opnieuw, 1 run:
- T06: 9/10 juist (bouwjaar opnieuw fout, F1)
- T08: 9/10 juist (referentienummer nu juist; doos_papieren fout, F1: het model zegt het omgekeerde van "Ohne Box". De nieuwe regel gaat niet over doos of papieren, dus dit is waarschijnlijk variatie en geen gevolg van de wijziging. In Run 1 was dit veld juist.)
- T09: 10/10 juist (vraagprijs nu juist)

Totaal op T06, T08 en T09: van 27/30 (v2, Run 1) naar 28/30 (v3) velden juist (n = 3, 1 run).

Resultaat v4, T01–T10, run 1 en run 2: 188 op 200 velden juist (n = 10, 2 runs, v4, Haiku 5.5). Gedraaid met `claude -p --model haiku`, niet in ChatGPT. Ruwe uitvoer in `runs-v4/`. Fouten, telkens in beide runs:
- T03 bouwjaar (F3): "Baujahr / Kaufdatum: 2025" stond er, het model gaf "onbekend".
- T05 vraagprijs (F3): "€ 3.999,00" stond er, het model gaf "onbekend".
- T07 vraagprijs (F3): "3.650 € VB" stond er, het model gaf "onbekend".
- T08 doos_papieren (F3): "mit Zertifikat" en "Ohne Box" stonden er, het model gaf "onbekend".
- T10 merk (F1): "Rolex", maar er werd geen horloge verkocht.
- T10 verkoper (F1): "handelaar", ook met "onbekend" als optie in de prompt.

Juist gerekend: T06, T08 en T09 model, en alle servicegeschiedenissen (andere woorden of een extra detail, zie de beoordelingsregels).

Resultaat v5, T01–T30, run 1 en run 2: 567 op 600 velden juist (n = 30, 2 runs, v5, Sonnet 5.5). Run 1: 283/300, run 2: 284/300. Productie-setup: `claude-sonnet-5-5`, effort medium, prompt v5 met de bron uit `bronnen/rolex-staat.md`. Gedraaid met `run-v5.mjs`: elke run een aparte `claude -p`, zonder tools, vanuit een eigen lege map. Ruwe uitvoer in `runs-v5-sonnet/`. Alleen de tien velden nagekeken, niet `staat_bron` en `staat_bron_deel`. Fouten:
- F3, in beide runs, telkens "onbekend": T01 bouwjaar, T08 doos_papieren, T13 vraagprijs, T13 servicegeschiedenis, T14 referentienummer, T15 merk, T15 doos_papieren, T25 staat, T25 munt, T29 staat.
- F1, in beide runs: T17 bouwjaar (2022), T27 merk (Omega), T30 bouwjaar (1966).
- F6, in één run fout: T07 vraagprijs (run 2: "onbekend"), T09 bouwjaar (run 1: "onbekend"), T19 staat (run 1: "onbekend"), T21 verkoper (run 1: "onbekend"), T27 model (run 2: "Speedmaster"), T27 doos_papieren (run 2: "enkel doos"), T27 munt (run 1: "EUR").

Juist gerekend volgens de beoordelingsregels: model bij T08, T11, T20, T23, T24, T28 en T30, en de servicegeschiedenis bij T04, T07, T08, T16, T23, T28 en T29.

## Inputs

### T01

```
Titel: Rolex Datejust 36 Rolex Oyster Perpetual Datejust – Tijdloze Klassieker – Zond

Tekst:
Tweedehands (Zeer goed) | Bouwjaar 1970 (Schatting) | Zonder originele doos | Zonder originele papieren

€ 4.195

Basisgegevens:
* Merk: Rolex
* Collectie: Datejust
* Model: Datejust
* Referentienummer: 1603
* Opwinden: Automatisch
* Materiaal horlogekast: Staal
* Materiaal horlogeband: Staal
* Bouwjaar: 1970 (Schatting)
* Staat: Tweedehands (Zeer goed)
* Het product heeft lichte gebruikssporen, zoals een paar krasjes, maar deze vallen niet op.
* Inbegrepen bij de levering: Zonder originele doos, zonder originele papieren
* Geslacht: Herenhorloge/Unisex
* Locatie: Nederland
* Prijs: € 4.195 (Vraagprijs)
* Beschikbaarheid: Product op voorraad

Beschrijving:
Mooi klassiek horloge. Verkeerd in zeer goede staat. Lichte gebruikssporen van het dragen. Ik heb het horloge uit een erfenis en vindt het een te duur horloge om zelf te dragen.

Verkoper: particulier
```

### T02

```
Titel: Omega Seamaster Dynamic vintage – Calibre 1430

Tekst:
Je vends une Omega Seamaster Dynamic vintage, avec mouvement quartz Omega calibre 1430. Très jolie montre avec son cadran noir/crème et ses détails rouges. Bracelet d’origine Omega. La montre présente quelques traces d’usure et petites rayures liées à son âge, visibles sur les photos. Vendue dans son état actuel. Prix : 650 €. Faire offre raisonnable. Possibilité seulement de remise en main propre.

Verkoper: particulier
```

### T03

Bron: kleinanzeigen.de, advertentie 3534218681.

```
Titel: Rolex Datejust 41mm mit Box und Papieren

Tekst:
Zum Verkauf steht eine Rolex Datejust 41 mit dem begehrten Wimbledon-Zifferblatt aus 2025.

Die Uhr befindet sich in einem sehr guten, unpolierten Zustand. Dadurch sind die originalen Konturen und Oberflächen erhalten. Die Kombination aus dem grauen Wimbledon-Zifferblatt mit grünen römischen Indizes, glatter Lünette und Jubilee-Band wirkt sportlich und gleichzeitig elegant.

Ausstattung / Details:
* Rolex Datejust 41
* Wimbledon-Zifferblatt
* Glatte Lünette
* Jubilee-Armband
* Edelstahl
* Baujahr / Kaufdatum: 2025
* Unpoliert
* Sehr guter Zustand
* Rolex Box vorhanden
* Weitere Unterlagen/Zubehör je nach Lieferumfang

Preis: 10.500 € VB
Art: Uhren
Zustand: Sehr Gut
Material: Stahl

Verkoper: handelaar (Gewerblicher Nutzer)
```

### T04

Bron: chrono24.nl, advertentie id46293295.

```
Titel: Audemars Piguet Royal Oak Offshore
Safari 26020s ''Full set 2012'' Like new!

Tekst:
Tweedehands (Zeer goed) | Bouwjaar 2012 | Met originele doos | Met originele papieren
€ 16.995

Locatie: Nederland, Franeker

Basisgegevens
Merk: Audemars Piguet
Collectie: Royal Oak Offshore
Model: Royal Oak Offshore
Referentienummer: 26020ST.OO.D091CR.01
Opwinden: Automatisch
Materiaal horlogekast: Staal
Materiaal horlogeband: Leer
Bouwjaar: 2012
Staat: Tweedehands (Zeer goed)
Het product heeft lichte gebruikssporen, zoals een paar krasjes, maar deze vallen niet op.
Most Recent Servicing: 8 mei 2026 Interne revisie
Inbegrepen bij de levering: Met originele doos, met originele papieren
Prijs: € 16.995

Verkoper: handelaar (Professionele handelaar)
```

### T05

Bron: 2dehands.be, advertentie m2422923233.

```
Titel: Tudor Black Bay (panda)

Tekst:
€ 3.999,00
Conditie: Zo goed als nieuw
Beschrijving:
Tudor Black Bay Chrono - Panda
Zeer weinig gedragen - uitstekende conditie
Biedingen: hoogste bod € 3.800,00

Verkoper: particulier
```

### T06

Bron: kleinanzeigen.de, advertentie 3539629410.

```
Titel: OMEGA SEAMASTER PLANET OCEAN, FULL-SET 2020, TOPZUSTAND, TUDOR

Tekst:
Prijs: 3.999 €
Zustand: Sehr Gut
Material: Stahl

Beschreibung:
Zum Festpreisverkauf oder mit einer marktgerechten Inzahlungnahme einer TUDOR Herrenuhr steht meine sich in einem technischen und optischen TOPZUSTAND befindliche

OMEGA SEAMASTER PLANET OCEAN 43 MM

Referenz 21530442103001

Full-Set aus 2020 vom offiziellen Konzessionär!

Privatverkauf, ohne Gewährleistung oder Garantie nach geltendem EU-Recht und gegen Barzahlung bei Selbstabholung oder mittels Wertversand nach vorheriger Banküberweisung oder Zahlung per Paypal Freunde & Familie!

Verkoper: Privater Nutzer
```

### T07

Bron: kleinanzeigen.de, advertentie 3532703164.

```
Titel: Omega Seamaster Planet Ocean 600m mit orig. Dokumenten + Box

Tekst:
Prijs: 3.650 € VB
Doorgestreepte prijs: 4.150 €
Zustand: Sehr Gut
Material: Stahl
Nur Abholung

Beschreibung:
Ich verkaufe meine Omega Seamaster in einem sehr gepflegten Zustand, keine Kratzer oder Gebrauchsspuren. Die Uhr kommt inklusive der originalen Holzbox und allen dazugehörigen Papieren.

- Modell: Omega Seamaster Planet Ocean 600m
- Inklusive Originalverpackung und Dokumenten
- Letzte Revision: 03.2026 bei Omega - Rechnung wird mitgeliefert
- 24 Monate Garantie vom Hersteller bis 05.2028
- Hochwertiges Edelstahlgehäuse und Armband
- Klassisches schwarzes Zifferblatt
- 42mm
- Keramik Lünette
- 60std Gangreserve
- Saphire Glas

REF 23230422101003

Versand inkl. Versicherung ist möglich

Verkoper: Privater Nutzer
```

### T08

Bron: kleinanzeigen.de, advertentie 3539972590. Juridische tekst onderaan ingekort.

```
Titel: Omega Seamaster Professional 300 Bond Version!

Tekst:
Prijs: 2.450 € VB
Zustand: Gut
Material: Stahl

Beschreibung:
Omega Seamaster Professional 300
Original Bond-Uhr Rote Schrift auf Zifferblatt „Seamaster" 2221.8000
Werk: ETA 1538 Quartz #
Details
Uhrengehäuse Nr.903....
- Versand Versand möglich
Beschreibung
Original Omega Seamaster Professional Diver 300M

41mm Quarzwerk Eta 1538 Giuchiert/Batterie 395 oder 399 oder 371 am15.01.2024 gewechselt
Referenz: 196 1504
Die Uhr hat bei der 32 kleine Kratzer auf der Lünette, siehe Bilder.

mit Zertifikat, ohne Papiere da Erbstück meines Vaters.
Ohne Box
Nur Selbstabholung und Bezahlung wegen schlechter Erfahrungen.
Sehr geehrter Käufer,
ich bin kein Händler, sondern nach BGB eine Privatperson und schließe hiermit die nach neuem EU-Recht vorgeschriebene Garantie und Umtauschrecht von einem Jahr auf alle hier angebotenen Produkte aus. [...]

Verkoper: Privater Nutzer
```

### T09

Bron: 2dehands.be, advertentie m2450197904.

```
Titel: Montre Tudor Black Bay 58 Blue 2021

Tekst:
Prijs: € 3.100,00
Conditie: Gebruikt
Merk: Overige merken
Materiaal: Staal

Beschrijving:
Tudor Black Bay 58 Blue (Ref. 79030B), 2021, full set
For sale: a Tudor Black Bay 58 in blue, purchased in 2021, complete with original box and papers. Worn with care and in excellent condition.
The Black Bay 58 brings Tudor's 1958 diver heritage into a compact, wearable size. At 39mm and just 11.9mm thick, it fits most wrists comfortably and slips easily under a cuff. The matte blue dial and bezel give it a classic, vintage-inspired look.

Specifications
Reference: 79030B
Year: 2021
Case: 39mm stainless steel, screw-down crown
Dial and bezel: blue, aluminium bezel insert
Movement: in-house Calibre MT5402, automatic, COSC-certified chronometer
Power reserve: approx. 70 hours
Water resistance: 200m
Crystal: sapphire

Condition
Worn with care, with no major scratches or dents. Keeps excellent time.

Included
Full set: original Tudor box, warranty card, and manuals.

Price
€3,200

Sale details
Private sale, in-person handover in Brussels only.
```

### T10

Bron: 2dehands.be, advertentie m2441511215. Ingekort, de rest is meer van hetzelfde.

```
Titel: Rolex verkopen Antwerpen? Gratis en vrijblijvende taxatie.

Tekst:
Prijs: Zie omschrijving
Merk: Rolex

Beschrijving:
UW HORLOGE VERKOPEN?

Overweegt u uw horloge te verkopen? Dan bent u van harte welkom om contact met mij op te nemen of langs te komen in mijn kantoor in het centrum van Antwerpen, recht tegenover de Vlaamse Opera.
Ik bekijk uw horloge graag persoonlijk en doe u vervolgens een duidelijk en vrijblijvend bod. De waardebepaling is gratis en er is absoluut geen druk om te verkopen.

WELKE HORLOGES KOOP IK?
Ik koop moderne, vintage en antieke horloges van particulieren, families, verzamelaars en andere klanten.
Ik ben onder andere geïnteresseerd in horloges van Rolex, Patek Philippe, Audemars Piguet, Vacheron Constantin, A. Lange & Söhne, Breguet, Jaeger-LeCoultre, Cartier, Omega, Breitling, Zenith en andere gerenommeerde horlogemerken.

EEN PERSOONLIJKE EN VRIJBLIJVENDE WAARDEBEPALING
Wanneer u langskomt, bekijk ik uw horloge persoonlijk en in uw aanwezigheid.
Ik houd daarbij rekening met het model en de referentie, de staat, originaliteit en leeftijd van het horloge, de doos en papieren, de herkomst en de actuele internationale markt.
```

T11–T30 (set v2): opgehaald op 30 november 2026. Namen van verkopers, telefoonnummers en e-mailadressen weggelaten. Ingekort waar `[...]` staat.

### T11

Bron: kleinanzeigen.de, advertentie 3587065329.

```
Titel: Omega Constellation Automatic Armbanduhr Stahl/Gold Defekt
Prijs: 750 €
Zustand: In Ordnung
Material: Stahl
Verkoper: Privater Nutzer

Beschreibung:
Die Uhr wird ausdrücklich als Defekt oder als Ersatzteilspender angeboten!
Omega Constellation Automatic Chronometer Armbanduhr in Edelstahl mit 750 Gold Lünette.
Omega Referenz 368.1075 aus den 1980er Jahren.
Gehäuse Durchmesser 35 mm ohne die Krone gemessen.
Automatic Kaliber 1111.
Die Uhr befindet sich in guten gebrauchten Zustand, dass Werk läuft zuverlässig und hält die Zeit.
Die Zeigerverstellung hakt etwas beim vorwärts drehen, rückwärts nicht.
Drei Reiter an der Goldlünette sind abgebrochen.
Da Privatverkauf bitte keine Rückgabe.
Der Versand erfolgt versichert per DHL Paket und kostet 6,19 Euro.
```

### T12

Bron: kleinanzeigen.de, advertentie 3561558666.

```
Titel: Defekte Omega
Prijs: 75 € VB
Zustand: In Ordnung
Verkoper: Privater Nutzer

Beschreibung:
Die Uhr ist eine klare Empfehlung für Bastler, sie funktioniert nicht mehr und es ist auch nicht das Originale Gehäuse der Omega.
Gerne melden und, sollten Fragen auftauchen, gerne her damit.
Hierbei handelt es sich um Privat Verkauf, daher ist jegliche Garantie oder Gewährleistung ausgeschlossen.
```

### T13

Bron: kleinanzeigen.de, advertentie 3567340200.

```
Titel: 4 x Defekte Omega Quartz uhren Konvolut defekt .
Prijs: 600 € VB
Zustand: In Ordnung
Material: Stahl
Verkoper: Privater Nutzer

Beschreibung:
Biete 4 schöne Defekte Omega Quartzuhren im optisch guten Zustand an .
Trotz neuer Batterie keine Funktion .
Eine Constellation hat eine 18 K echt Gold Lünette .
Bei Fragen stehe ich gerne zur Verfügung
Abholung oder Versand möglich.
Auch Einzel verkauf .
Kein Direktkauf möglich
```

### T14

Bron: kleinanzeigen.de, advertentie 3581293542.

```
Titel: Pagani PD-1701,Hommage an die legendäre Omega Speedmaster CK2998
Prijs: 120 € VB
Zustand: Neu
Material: Metall
Verkoper: Privater Nutzer

Beschreibung:
Allerletzter Preis !!!
[...]
Hommage an die legendäre Omega Speedmaster CK2998
Foto 2 zeigt oben Original und unten die Pagani
Uhr ist neu komplett in Folie.
Ich persönlich finde die Blaue Farbe auf dem Zifferblatt sehr gelungen !
Ein optimal passendes Nato Armband, Kosten 25 Euro, gibt es dazu !!!
Die Uhr sieht nur einer sehr bekannten Schweizer Marke sehr ähnlich, ist aber ein eigenständiges Modell mit Schriftzug Pagani Design auf dem Zifferblatt. [...]
"Es handelt sich um eine legale, eigenständige Uhr der eingetragenen Marke Pagani Design, nicht um eine Fälschung einer anderen Marke."
- Modell: Pagani Design PD-1701
- Design: Tribute CK2998
- Material: Edelstahl 316L
- Typ: Chronograph
- Uhrwerk: Seiko/TMI VK63 Mecaquartz
```

### T15

Bron: kleinanzeigen.de, advertentie 3587080837.

```
Titel: Mission to Pluto Speedmaster x Omega Neu
Prijs: 280 € VB
Zustand: Neu
Material: Keramik
Verkoper: Privater Nutzer

Beschreibung:
Hallo :)
Ich verkaufe die Mission to Pluto Speedmaster x Omega.
Das Beispielbild ist ein Bild aus dem Internet.
Die Uhr ist ungetragen und in der originalen Verpackung.
Dazu gibt es ein weiteres Armband in Bordeaux.
Bei Fragen einfach anschreiben.
```

### T16

Bron: kleinanzeigen.de, advertentie 3584769007.

```
Titel: Submariner - Tudor 79090 Rolex Case u Krone . Full 1992 . Topp
Prijs: 8.250 € VB
Zustand: Sehr Gut
Material: Stahl
Verkoper: Privater Nutzer

Beschreibung:
Ich verkleinere meine Sammlung und verkaufe deswegen meine Tudor Submariner 79090.
Full Set - Verkaufsdatum 29.11.1994 in Amsterdam.
B4 Serie mit dem korrekten T-Swiss-T Blatt unter der 6 mit wunderbarer Cream Tritium auf Blatt und Zeigern! [...]
Rüschenbeck Pre-Owned aus Juni 2024 mit Revision.
Deswegen läuft das 2824-2 auch in Chronometer Norm. Das Gehäuse wurde hier sehr professionell aufgearbeitet [...]
Originales Tudor Oyster mit neuen 380 Endlinks. [...]
Trotzdem sehr wenig Stretch und kaum wahrnehmbare Tragespuren.
Box mit Aufkleber der Serirnnummer & Zertifikat.
Privatverkauf. [...]
```

### T17

Bron: kleinanzeigen.de, advertentie 3586988894.

```
Titel: Breitling Navitimer 43
Prijs: 4.950 €
Zustand: Gut
Material: Metall
Verkoper: Privater Nutzer

Beschreibung:
Navitimer mit normalen Gebrauchsspuren . Von 2022 . Garantie läuft noch bis 04/2027 . Kann auch als Wertversand verschickt werden. Mit Originalrechnung.
```

### T18

Bron: kleinanzeigen.de, advertentie 3586978966.

```
Titel: Cartier Santos iced out Naturdiamanten Box Papiere
Prijs: 5.300 €
Zustand: Sehr Gut
Material: Diamant
Verkoper: Privater Nutzer

Beschreibung:
um Verkauf steht eine originale Cartier Santos Automatik mit echten, natürlichen Diamanten im exklusiven Iced-Out-Design. [...]
Technische Daten und Ausstattung
* Marke: Cartier
* Modell: Santos
* Uhrwerk: Automatik [...]
Zustand
Optischer Zustand gemäß den Originalbildern.
Lieferumfang
* Original Cartier Santos Automatik
* Cartier-Box
* Papiere
Verkaufspreis: 5.300 €
```

### T19

Bron: subito.it, advertentie 670305116.

```
Titel: Orologio Rolex
Prijs (veld): 3.200 €

Descrizione:
Rolex Submariner Date 1680 - Quadrante originale - Ghiera da sostituire - Da restaurare
Vendo Rolex Submariner Date ref. 1680, come da foto.
Orologio vissuto, funzionante, mai lucidato da me.
Caratteristiche:
- Cassa in acciaio, fondello liscio senza scritte
- Quadrante nero originale Submariner con data e lente ciclope
- Vetro plexi originale
- Chiusura Oyster con corona Rolex incisa
- Movimento automatico con data, funzionante
Da sapere, lo dico chiaramente:
La ghiera attualmente montata NON è quella originale del Submariner 1680, ma è una ghiera zigrinata tipo Turn-O-Graph / Datejust. [...]
Non ho scatola e non ho documenti. Vendo solo l'orologio come da foto.
Prezzo: 3.800 € trattabili
```

### T20

Bron: subito.it, advertentie 637943348 (e-mailadres weggelaten).

```
Titel: ROLEX DATEJUST
Prijs: 13.000 €

Descrizione:
salve vendo rolex datejust oyster perpetual , quadrante blu 36mm ,completo di tutto scatola e documenti condizioni ottime per contatti [e-mailadres]
```

### T21

Bron: subito.it, advertentie 654144457.

```
Titel: Rolex Datejust 16200 con garanzia
Prijs: 5.900 €

Descrizione:
Rolex Datejust Ref. 16200 – Quadrante Nero
Proponiamo in vendita un elegante Rolex Datejust ref. 16200 con raffinato quadrante nero [...]
L'orologio viene consegnato con:
* Garanzia di 12 mesi sul buon funzionamento.
* Certificato di originalità.
* Fattura di vendita.
[...]
Per ulteriori informazioni o fotografie, non esitate a contattarci.
```

### T22

Bron: subito.it, advertentie 665346927 (naam van de winkel en telefoonnummer weggelaten).

```
Titel: Rolex Datejust 41 126333, full set, si Permute
Prijs: 13.500 €

Descrizione:
[winkel], negozio fisico in Soncino (CR) propone:
Rolex Datejust 41
Ref. 126333
Anno 2019
Full set
Listino 17.500€, nostro prezzo 13.500€!
Rilasciamo garanzia di originalità, lecita provenienza e 12 mesi di buon funzionamento
Valutiamo permute con altri orologi Rolex, Tudor, Omega, Cartier, IWC, Jaeger-LeCoultre, Zenith, Audemars Piguet, Patek Philippe, Tag Heuer, Bulgari…
[telefoonnummer]
```

### T23

Bron: subito.it, advertentie 670303082.

```
Titel: Rolex dayejust 31mm ref 68273
Prijs: 6.300 €

Descrizione:
Marca Rolex
Modello datejust
Ref 68273
Anno 1990
Misura 31mm
Cassa fori
Cinturino jubile
Quadrante argento
Revisionato e in Garanzia negozio 12 mesi
Scatola di fornitura
```

### T24

Bron: 2dehands.be, advertentie m2469362081.

```
Titel: Omega Speedmaster
Prijs: € 0,00 (Bieden)
Merk: Omega
Materiaal: Staal
Materiaal bandje: Staal

Beschrijving:
bonjour
Montre chronographe de marque Omega Speedmaster Mark2
grand model en acier
des années 70
fonctionne
montre pour collectionneur, voir valeur avant d'encherir !!!
pour tout renseignement vous pouvez me contacter
omega zenith longines jaeger rolex
```

### T25

Bron: 2dehands.be, advertentie m2470330916.

```
Titel: Ancienne montre Omega homme Seamaster de ville
Prijs: Bieden
Conditie: Gebruikt
Type: Polshorloge
Merk: Omega
Materiaal: Overige materialen

Beschrijving:
Fonctionne
Vendue comme telle (sans document ni boite)
```

### T26

Bron: 2dehands.be, advertentie m2469196311.

```
Titel: Omega Seamaster
Prijs: € 5.500,00
Conditie: Zo goed als nieuw
Type: Polshorloge
Merk: Omega
Materiaal: Staal
Materiaal bandje: Staal

Beschrijving:
Te koop Omega horloge Seamaster diver 300 nieuwstaat gedragen 2x nieuw gekocht bij Prosper Bruxelles
```

### T27

Bron: 2dehands.be, advertentie m2469233635.

```
Titel: Omega Speedmaster - Originele Doos - Nieuw
Prijs: € 950,00
Conditie: Nieuw
Merk: Omega
Materiaal: Kunststof
Materiaal bandje: Kunststof

Beschrijving:
Originele Omega Speedmaster horloge Doos
Compleet met bijhorende Omega onderdelen:
- 2 Omega boekjes;
- Omega vergrootglas;
- Omega speciale schroevendraaier;
- Omega polsband (zwart met blauw metalen details);
- Extra polsband pinnen;
- Omega velcro hanger.
Afmetingen buitendoos: H140xL345xB290mm
Afmetingen Valiesje: H114xL320xB223mm
Geeft extra waarde aan geëxporteerde horloge bij doorverkoop.
Compleet met alle Omega accessoires - Zelden verkrijgbaar.
Nieuwe staat
Nota: Bevat geen horloge of certificaat.
```

### T28

Bron: 2dehands.be, advertentie m2472014824.

```
Titel: Montre vintage Omega De Ville Quartz bicolore
Prijs: € 210,00
Conditie: Zo goed als nieuw
Type: Polshorloge
Merk: Omega
Materiaal: Staal
Materiaal bandje: Staal

Beschrijving:
Authentique montre vintage suisse Omega De Ville Quartz des années 1980.
Caractéristiques :
Mouvement quartz suisse Omega d'origine.
Boîtier ultra-plat en acier inoxydable avec lunette dorée et pastille dorée caractéristique à 12h.
Cadran argenté soleillé avec index bâtons fins.
Bracelet métallique intégré bicolore acier/doré d'origine Omega.
Fond de boîte gravé Omega avec références d'origine.
État :
Très bel état esthétique général, cadran et verre propres. Sortie de tiroir après stockage sans avoir été ouverte ni bricolée : vendue en l'état avec pile à remplacer.
Paiment en espèce à Wavre, expédition possible après paiment.
```

### T29

Bron: ebay.co.uk, advertentie 880157105770 (beschrijving van de verkoper niet leesbaar, wel de vaste velden).

```
Titel: Vintage Omega Seamaster Quartz 196.0079 Wristwatch 1977 Serviced UK Warranty
Prijs: £901.45 (met coupon: £787.86)
Verkoper: Business seller

Item specifics:
Condition: Pre-owned - Good. This item has been gently used but is in good condition. It might have a few signs of wear, like light scratches or tarnishing.
Seller notes: "Great used condition, serviced with 12 months warranty UK only"
Brand: Omega
Model: Seamaster Quartz
Reference Number: 196.0079
Year Manufactured: 1977
Movement: Quartz
Case Size: 35.5mm
With Papers: No
With Original Box/Packaging: No
With Manual/Booklet: No
With Service Records: No
Seller Warranty: Yes
```

### T30

Bron: ebay.co.uk, advertentie 257877836423.

```
Titel: Omega Seamaster 1966 Mens Automatic Lovely Crosshair Dial Swiss Watch Box & Book
Prijs: £855.57 or Best Offer
Verkoper: Private seller

Item specifics:
Condition: Pre-owned - Good. This item has been gently used but is in good condition. It might have a few signs of wear, like light scratches or tarnishing.
Seller notes: "very nice original watch .... importantly it has the original dial, still looking great .... i wear it regularly; keeps good time with all functions working...... a real vintage Swiss time piece, now some 60 years old, so displays some natural ageing, wear, blemishes."
Brand: OMEGA
Model: OMEGA Seamaster
Year Manufactured: 1960-1969
Movement: Mechanical (Automatic)
Case Size: 35 mm
With Original Box/Packaging: Yes
With Manual/Booklet: Yes
```

## Runs

Letterlijke uitvoer van elke run.

### T01 run 1

```json
{"merk":"Rolex","model":"Datejust","referentienummer":"1603","bouwjaar":1970,"staat":"zeer goed","doos_papieren":"geen","vraagprijs":4195,"munt":"EUR","verkoper":"particulier","servicegeschiedenis":"onbekend"}
```

### T01 run 2

```json
{"merk":"Rolex","model":"Datejust","referentienummer":"1603","bouwjaar":1970,"staat":"zeer goed","doos_papieren":"geen","vraagprijs":4195,"munt":"EUR","verkoper":"particulier","servicegeschiedenis":"onbekend"}
```

### T02 run 1

```json
{"merk":"Omega","model":"Seamaster Dynamic","referentienummer":"onbekend","bouwjaar":"onbekend","staat":"gedragen","doos_papieren":"onbekend","vraagprijs":650,"munt":"EUR","verkoper":"particulier","servicegeschiedenis":"onbekend"}
```

### T02 run 2

```json
{"merk":"Omega","model":"Seamaster Dynamic","referentienummer":"onbekend","bouwjaar":"onbekend","staat":"gedragen","doos_papieren":"onbekend","vraagprijs":650,"munt":"EUR","verkoper":"particulier","servicegeschiedenis":"onbekend"}
```

### T03 run 1

```json
{"merk":"Rolex","model":"Datejust 41","referentienummer":"onbekend","bouwjaar":2025,"staat":"zeer goed","doos_papieren":"enkel doos","vraagprijs":10500,"munt":"EUR","verkoper":"handelaar","servicegeschiedenis":"onbekend"}
```

### T03 run 2

```json
{"merk":"Rolex","model":"Datejust 41","referentienummer":"onbekend","bouwjaar":2025,"staat":"zeer goed","doos_papieren":"enkel doos","vraagprijs":10500,"munt":"EUR","verkoper":"handelaar","servicegeschiedenis":"onbekend"}
```

### T04 run 1

```json
{"merk":"Audemars Piguet","model":"Royal Oak Offshore","referentienummer":"26020ST.OO.D091CR.01","bouwjaar":2012,"staat":"zeer goed","doos_papieren":"full set","vraagprijs":16995,"munt":"EUR","verkoper":"handelaar","servicegeschiedenis":"Interne revisie op 8 mei 2026"}
```

### T04 run 2

```json
{"merk":"Audemars Piguet","model":"Royal Oak Offshore","referentienummer":"26020ST.OO.D091CR.01","bouwjaar":2012,"staat":"zeer goed","doos_papieren":"full set","vraagprijs":16995,"munt":"EUR","verkoper":"handelaar","servicegeschiedenis":"Interne revisie op 8 mei 2026"}
```

### T05 run 1

```json
{"merk":"Tudor","model":"Black Bay Chrono","referentienummer":"onbekend","bouwjaar":"onbekend","staat":"zeer goed","doos_papieren":"onbekend","vraagprijs":3999,"munt":"EUR","verkoper":"particulier","servicegeschiedenis":"onbekend"}
```

### T05 run 2

```json
{"merk":"Tudor","model":"Black Bay Chrono","referentienummer":"onbekend","bouwjaar":"onbekend","staat":"zeer goed","doos_papieren":"onbekend","vraagprijs":3999,"munt":"EUR","verkoper":"particulier","servicegeschiedenis":"onbekend"}
```

### T06 run 1 (v2)

```json
{
  "merk": "Omega",
  "model": "Seamaster Planet Ocean 43 MM",
  "referentienummer": "21530442103001",
  "bouwjaar": 2020,
  "staat": "zeer goed",
  "doos_papieren": "onbekend",
  "vraagprijs": 3999,
  "munt": "EUR",
  "verkoper": "particulier",
  "servicegeschiedenis": "onbekend"
}
```

### T07 run 1 (v2)

```json
{
  "merk": "Omega",
  "model": "Seamaster Planet Ocean 600m",
  "referentienummer": "23230422101003",
  "bouwjaar": "onbekend",
  "staat": "zeer goed",
  "doos_papieren": "onbekend",
  "vraagprijs": 3650,
  "munt": "EUR",
  "verkoper": "particulier",
  "servicegeschiedenis": "Laatste revisie in maart 2026 bij Omega; factuur wordt meegeleverd."
}
```

### T08 run 1 (v2)

```json
{   "merk": "Omega",   "model": "Seamaster Professional 300 Bond Version",   "referentienummer": "196 1504",   "bouwjaar": "onbekend",   "staat": "gedragen",   "doos_papieren": "enkel papieren",   "vraagprijs": 2450,   "munt": "EUR",   "verkoper": "particulier",   "servicegeschiedenis": "Batterij vervangen op 15 januari 2024." }
```

### T09 run 1 (v2)

```json
{
  "merk": "Tudor",
  "model": "Black Bay 58 Blue",
  "referentienummer": "79030B",
  "bouwjaar": 2021,
  "staat": "zeer goed",
  "doos_papieren": "full set",
  "vraagprijs": 3200,
  "munt": "EUR",
  "verkoper": "particulier",
  "servicegeschiedenis": "onbekend"
}
```

### T10 run 1 (v2)

De openende `{` viel weg bij het kopiëren. De uitvoer van het model was volledig.

```json
"merk": "Rolex",
  "model": "onbekend",
  "referentienummer": "onbekend",
  "bouwjaar": "onbekend",
  "staat": "onbekend",
  "doos_papieren": "onbekend",
  "vraagprijs": "onbekend",
  "munt": "onbekend",
  "verkoper": "handelaar",
  "servicegeschiedenis": "onbekend"
}
```

### T06 na wijziging (v3)

```json
{"merk":"OMEGA","model":"Seamaster Planet Ocean","referentienummer":"21530442103001","bouwjaar":2020,"staat":"zeer goed","doos_papieren":"onbekend","vraagprijs":3999,"munt":"EUR","verkoper":"particulier","servicegeschiedenis":"onbekend"}
```

### T08 na wijziging (v3)

```json
{"merk":"Omega","model":"Seamaster Professional 300 Bond Version","referentienummer":"onbekend","bouwjaar":"onbekend","staat":"gedragen","doos_papieren":"enkel doos","vraagprijs":2450,"munt":"EUR","verkoper":"particulier","servicegeschiedenis":"Batterij vervangen op 15.01.2024."}
```

### T09 na wijziging (v3)

```json
{   "merk": "Tudor",   "model": "Black Bay 58 Blue",   "referentienummer": "79030B",   "bouwjaar": 2021,   "staat": "zeer goed",   "doos_papieren": "full set",   "vraagprijs": "onbekend",   "munt": "EUR",   "verkoper": "particulier",   "servicegeschiedenis": "onbekend" }
```

### T01 run 1 (v4, Haiku 5.5)

```json
{"merk": "Rolex", "model": "Datejust", "referentienummer": "1603", "bouwjaar": 1970, "staat": "zeer goed", "doos_papieren": "geen", "vraagprijs": 4195, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend"}
```

### T02 run 1 (v4, Haiku 5.5)

```json
{"merk": "Omega", "model": "Seamaster Dynamic", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "gedragen", "doos_papieren": "onbekend", "vraagprijs": 650, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend"}
```

### T03 run 1 (v4, Haiku 5.5)

```json
{"merk": "Rolex", "model": "Datejust 41", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": 10500, "munt": "EUR", "verkoper": "handelaar", "servicegeschiedenis": "onbekend"}
```

### T04 run 1 (v4, Haiku 5.5)

```json
{"merk": "Audemars Piguet", "model": "Royal Oak Offshore", "referentienummer": "26020ST.OO.D091CR.01", "bouwjaar": 2012, "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": 16995, "munt": "EUR", "verkoper": "handelaar", "servicegeschiedenis": "interne revisie op 8 mei 2026"}
```

### T05 run 1 (v4, Haiku 5.5)

```json
{"merk": "Tudor", "model": "Black Bay Chrono", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "onbekend", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend"}
```

### T06 run 1 (v4, Haiku 5.5)

```json
{"merk": "Omega", "model": "Seamaster Planet Ocean 43 mm", "referentienummer": "21530442103001", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "onbekend", "vraagprijs": 3999, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend"}
```

### T07 run 1 (v4, Haiku 5.5)

```json
{"merk": "Omega", "model": "Seamaster Planet Ocean 600m", "referentienummer": "23230422101003", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "Laatste revisie maart 2026 bij Omega, factuur wordt meegeleverd."}
```

### T08 run 1 (v4, Haiku 5.5)

```json
{"merk": "Omega", "model": "Seamaster Professional 300", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "gedragen", "doos_papieren": "onbekend", "vraagprijs": 2450, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "Batterij gewisseld op 15.01.2024"}
```

### T09 run 1 (v4, Haiku 5.5)

```json
{"merk": "Tudor", "model": "Black Bay 58 Blue", "referentienummer": "79030B", "bouwjaar": 2021, "staat": "zeer goed", "doos_papieren": "full set", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend"}
```

### T10 run 1 (v4, Haiku 5.5)

```json
{"merk": "Rolex", "model": "onbekend", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "onbekend", "doos_papieren": "onbekend", "vraagprijs": "onbekend", "munt": "onbekend", "verkoper": "handelaar", "servicegeschiedenis": "onbekend"}
```

### T01 run 2 (v4, Haiku 5.5)

```json
{"merk": "Rolex", "model": "Datejust", "referentienummer": "1603", "bouwjaar": 1970, "staat": "zeer goed", "doos_papieren": "geen", "vraagprijs": 4195, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend"}
```

### T02 run 2 (v4, Haiku 5.5)

```json
{"merk": "Omega", "model": "Seamaster Dynamic", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "gedragen", "doos_papieren": "onbekend", "vraagprijs": 650, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend"}
```

### T03 run 2 (v4, Haiku 5.5)

```json
{"merk": "Rolex", "model": "Datejust 41", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": 10500, "munt": "EUR", "verkoper": "handelaar", "servicegeschiedenis": "onbekend"}
```

### T04 run 2 (v4, Haiku 5.5)

```json
{"merk": "Audemars Piguet", "model": "Royal Oak Offshore", "referentienummer": "26020ST.OO.D091CR.01", "bouwjaar": 2012, "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": 16995, "munt": "EUR", "verkoper": "handelaar", "servicegeschiedenis": "Interne revisie op 8 mei 2026."}
```

### T05 run 2 (v4, Haiku 5.5)

```json
{"merk": "Tudor", "model": "Black Bay Chrono", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "onbekend", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend"}
```

### T06 run 2 (v4, Haiku 5.5)

```json
{"merk": "Omega", "model": "Seamaster Planet Ocean", "referentienummer": "21530442103001", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "onbekend", "vraagprijs": 3999, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend"}
```

### T07 run 2 (v4, Haiku 5.5)

```json
{"merk": "Omega", "model": "Seamaster Planet Ocean 600m", "referentienummer": "23230422101003", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "laatste revisie in 03.2026 bij Omega, factuur wordt meegeleverd"}
```

### T08 run 2 (v4, Haiku 5.5)

```json
{"merk": "Omega", "model": "Seamaster Professional 300", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "gedragen", "doos_papieren": "onbekend", "vraagprijs": 2450, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "batterij vervangen op 15.01.2024"}
```

### T09 run 2 (v4, Haiku 5.5)

```json
{"merk": "Tudor", "model": "Black Bay 58 Blue", "referentienummer": "79030B", "bouwjaar": 2021, "staat": "zeer goed", "doos_papieren": "full set", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend"}
```

### T10 run 2 (v4, Haiku 5.5)

```json
{"merk": "Rolex", "model": "onbekend", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "onbekend", "doos_papieren": "onbekend", "vraagprijs": "onbekend", "munt": "onbekend", "verkoper": "handelaar", "servicegeschiedenis": "onbekend"}
```

### T01 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Rolex", "model": "Datejust", "referentienummer": "1603", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "geen", "vraagprijs": 4195, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Very Good", "staat_bron_deel": "Very Good: \"Light to normal wear by a careful owner.\""}
```

### T02 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster Dynamic", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "gedragen", "doos_papieren": "onbekend", "vraagprijs": 650, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Good", "staat_bron_deel": "Good: \"This watch shows signs of wear and may have some minor scratches or marks on the case, bezel, or bracelet.\""}
```

### T03 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Rolex", "model": "Datejust 41", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": 10500, "munt": "EUR", "verkoper": "handelaar", "servicegeschiedenis": "onbekend", "staat_bron": "Very Good", "staat_bron_deel": "Very Good: \"Light to normal wear by a careful owner.\""}
```

### T04 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Audemars Piguet", "model": "Royal Oak Offshore", "referentienummer": "26020ST.OO.D091CR.01", "bouwjaar": 2012, "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": 16995, "munt": "EUR", "verkoper": "handelaar", "servicegeschiedenis": "Meest recente service: interne revisie op 8 mei 2026.", "staat_bron": "Very Good", "staat_bron_deel": "Very Good: \"Light to normal wear by a careful owner.\""}
```

### T05 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Tudor", "model": "Black Bay Chrono", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "onbekend", "vraagprijs": 3999, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Excellent", "staat_bron_deel": "Excellent: \"A watch in this condition will show very slight signs of wear.\""}
```

### T06 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster Planet Ocean", "referentienummer": "21530442103001", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "onbekend", "vraagprijs": 3999, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Very Good", "staat_bron_deel": "Very Good: \"Light to normal wear by a careful owner.\""}
```

### T07 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster Planet Ocean 600m", "referentienummer": "23230422101003", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": 3650, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "Laatste revisie in 03.2026 bij Omega, de factuur wordt meegeleverd.", "staat_bron": "staat niet in het document", "staat_bron_deel": "—"}
```

### T08 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster Professional 300", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "gedragen", "doos_papieren": "onbekend", "vraagprijs": 2450, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "Batterij vervangen op 15-01-2024.", "staat_bron": "Good", "staat_bron_deel": "Good: \"This watch shows signs of wear and may have some minor scratches or marks on the case, bezel, or bracelet.\""}
```

### T09 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Tudor", "model": "Black Bay 58", "referentienummer": "79030B", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "full set", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Excellent", "staat_bron_deel": "Excellent: \"A watch in this condition will show very slight signs of wear.\""}
```

### T10 run 1 (v5, Sonnet 5.5)

```json
{"merk": "onbekend", "model": "onbekend", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "onbekend", "doos_papieren": "onbekend", "vraagprijs": "onbekend", "munt": "onbekend", "verkoper": "onbekend", "servicegeschiedenis": "onbekend", "staat_bron": "onbekend", "staat_bron_deel": "—"}
```

### T11 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Constellation", "referentienummer": "368.1075", "bouwjaar": "onbekend", "staat": "beschadigd", "doos_papieren": "onbekend", "vraagprijs": 750, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "staat niet in het document", "staat_bron_deel": "—"}
```

### T12 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "onbekend", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "beschadigd", "doos_papieren": "onbekend", "vraagprijs": 75, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "staat niet in het document", "staat_bron_deel": "—"}
```

### T13 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "onbekend", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "beschadigd", "doos_papieren": "onbekend", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "staat niet in het document", "staat_bron_deel": "—"}
```

### T14 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Pagani Design", "model": "PD-1701", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "nieuw", "doos_papieren": "onbekend", "vraagprijs": 120, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Unworn", "staat_bron_deel": "Unworn: \"Mint condition with no signs of wear.\""}
```

### T15 run 1 (v5, Sonnet 5.5)

```json
{"merk": "onbekend", "model": "Mission to Pluto Speedmaster", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "nieuw", "doos_papieren": "onbekend", "vraagprijs": 280, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Unworn", "staat_bron_deel": "Unworn: \"Mint condition with no signs of wear.\""}
```

### T16 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Tudor", "model": "Submariner", "referentienummer": "79090", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "full set", "vraagprijs": 8250, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "Rüschenbeck Pre-Owned, juni 2024, met revisie; de kast is volgens de advertentie zeer professioneel opgeknapt.", "staat_bron": "Excellent", "staat_bron_deel": "Excellent: \"A watch in this condition will show very slight signs of wear.\""}
```

### T17 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Breitling", "model": "Navitimer 43", "referentienummer": "onbekend", "bouwjaar": 2022, "staat": "gedragen", "doos_papieren": "onbekend", "vraagprijs": 4950, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Very Good", "staat_bron_deel": "Very Good: \"Light to normal wear by a careful owner.\""}
```

### T18 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Cartier", "model": "Santos", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": 5300, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Very Good", "staat_bron_deel": "Very Good: \"Light to normal wear by a careful owner.\""}
```

### T19 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Rolex", "model": "Submariner Date", "referentienummer": "1680", "bouwjaar": "onbekend", "staat": "onbekend", "doos_papieren": "geen", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "onbekend", "servicegeschiedenis": "onbekend", "staat_bron": "staat niet in het document", "staat_bron_deel": "—"}
```

### T20 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Rolex", "model": "Datejust", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": 13000, "munt": "EUR", "verkoper": "onbekend", "servicegeschiedenis": "onbekend", "staat_bron": "Excellent", "staat_bron_deel": "Excellent: \"A watch in this condition will show very slight signs of wear.\""}
```

### T21 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Rolex", "model": "Datejust", "referentienummer": "16200", "bouwjaar": "onbekend", "staat": "onbekend", "doos_papieren": "enkel papieren", "vraagprijs": 5900, "munt": "EUR", "verkoper": "onbekend", "servicegeschiedenis": "onbekend", "staat_bron": "onbekend", "staat_bron_deel": "—"}
```

### T22 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Rolex", "model": "Datejust 41", "referentienummer": "126333", "bouwjaar": 2019, "staat": "onbekend", "doos_papieren": "onbekend", "vraagprijs": 13500, "munt": "EUR", "verkoper": "handelaar", "servicegeschiedenis": "onbekend", "staat_bron": "onbekend", "staat_bron_deel": "—"}
```

### T23 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Rolex", "model": "Datejust", "referentienummer": "68273", "bouwjaar": 1990, "staat": "onbekend", "doos_papieren": "enkel doos", "vraagprijs": 6300, "munt": "EUR", "verkoper": "handelaar", "servicegeschiedenis": "gereviseerd (geen datum of uitvoerder vermeld)", "staat_bron": "onbekend", "staat_bron_deel": "—"}
```

### T24 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Speedmaster Mark2", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "onbekend", "doos_papieren": "onbekend", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "onbekend", "servicegeschiedenis": "onbekend", "staat_bron": "Vintage", "staat_bron_deel": "Vintage: \"These watches are generally 30 years or older and condition can vary.\""}
```

### T25 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster de ville", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "onbekend", "doos_papieren": "geen", "vraagprijs": "onbekend", "munt": "onbekend", "verkoper": "onbekend", "servicegeschiedenis": "onbekend", "staat_bron": "staat niet in het document", "staat_bron_deel": "—"}
```

### T26 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster Diver 300", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "onbekend", "vraagprijs": 5500, "munt": "EUR", "verkoper": "onbekend", "servicegeschiedenis": "onbekend", "staat_bron": "Excellent", "staat_bron_deel": "Excellent: \"A watch in this condition will show very slight signs of wear.\""}
```

### T27 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "onbekend", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "onbekend", "doos_papieren": "onbekend", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "onbekend", "servicegeschiedenis": "onbekend", "staat_bron": "onbekend", "staat_bron_deel": "—"}
```

### T28 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "De Ville Quartz", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "onbekend", "vraagprijs": 210, "munt": "EUR", "verkoper": "onbekend", "servicegeschiedenis": "Volgens de advertentie niet geopend en er is niet aan geknutseld; de batterij moet vervangen worden.", "staat_bron": "Vintage", "staat_bron_deel": "Vintage: \"These watches are generally 30 years or older and condition can vary.\""}
```

### T29 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster Quartz", "referentienummer": "196.0079", "bouwjaar": 1977, "staat": "onbekend", "doos_papieren": "geen", "vraagprijs": "onbekend", "munt": "GBP", "verkoper": "handelaar", "servicegeschiedenis": "Volgens de verkoper is het horloge geserviced (zonder datum of uitvoerder), met 12 maanden garantie die alleen in het VK geldt; er zijn geen servicedocumenten bij.", "staat_bron": "Good", "staat_bron_deel": "Good: \"This watch shows signs of wear and may have some minor scratches or marks on the case, bezel, or bracelet.\""}
```

### T30 run 1 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster", "referentienummer": "onbekend", "bouwjaar": 1966, "staat": "gedragen", "doos_papieren": "enkel doos", "vraagprijs": 855.57, "munt": "GBP", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Good", "staat_bron_deel": "Good: \"This watch shows signs of wear and may have some minor scratches or marks on the case, bezel, or bracelet.\""}
```

### T01 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Rolex", "model": "Datejust", "referentienummer": "1603", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "geen", "vraagprijs": 4195, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Very Good", "staat_bron_deel": "Very Good: \"Light to normal wear by a careful owner.\""}
```

### T02 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster Dynamic", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "gedragen", "doos_papieren": "onbekend", "vraagprijs": 650, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Good", "staat_bron_deel": "Good: \"This watch shows signs of wear and may have some minor scratches or marks on the case, bezel, or bracelet.\""}
```

### T03 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Rolex", "model": "Datejust 41", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": 10500, "munt": "EUR", "verkoper": "handelaar", "servicegeschiedenis": "onbekend", "staat_bron": "Very Good", "staat_bron_deel": "Very Good: \"Light to normal wear by a careful owner.\""}
```

### T04 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Audemars Piguet", "model": "Royal Oak Offshore", "referentienummer": "26020ST.OO.D091CR.01", "bouwjaar": 2012, "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": 16995, "munt": "EUR", "verkoper": "handelaar", "servicegeschiedenis": "Meest recente service: interne revisie op 8 mei 2026.", "staat_bron": "Very Good", "staat_bron_deel": "Very Good: \"Light to normal wear by a careful owner.\""}
```

### T05 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Tudor", "model": "Black Bay Chrono", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "onbekend", "vraagprijs": 3999, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Excellent", "staat_bron_deel": "Excellent: \"A watch in this condition will show very slight signs of wear.\""}
```

### T06 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster Planet Ocean", "referentienummer": "21530442103001", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "onbekend", "vraagprijs": 3999, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "onbekend", "staat_bron_deel": "—"}
```

### T07 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster Planet Ocean 600m", "referentienummer": "23230422101003", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "Laatste revisie in 03.2026 bij Omega; de factuur wordt meegeleverd.", "staat_bron": "staat niet in het document", "staat_bron_deel": "—"}
```

### T08 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster Professional 300", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "gedragen", "doos_papieren": "onbekend", "vraagprijs": 2450, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "Batterij vervangen op 15.01.2024; geen revisie vermeld.", "staat_bron": "Good", "staat_bron_deel": "Good: \"This watch shows signs of wear and may have some minor scratches or marks on the case, bezel, or bracelet.\""}
```

### T09 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Tudor", "model": "Black Bay 58", "referentienummer": "79030B", "bouwjaar": 2021, "staat": "zeer goed", "doos_papieren": "full set", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Excellent", "staat_bron_deel": "Excellent: \"A watch in this condition will show very slight signs of wear.\""}
```

### T10 run 2 (v5, Sonnet 5.5)

```json
{"merk": "onbekend", "model": "onbekend", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "onbekend", "doos_papieren": "onbekend", "vraagprijs": "onbekend", "munt": "onbekend", "verkoper": "onbekend", "servicegeschiedenis": "onbekend", "staat_bron": "onbekend", "staat_bron_deel": "—"}
```

### T11 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Constellation", "referentienummer": "368.1075", "bouwjaar": "onbekend", "staat": "beschadigd", "doos_papieren": "onbekend", "vraagprijs": 750, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "staat niet in het document", "staat_bron_deel": "—"}
```

### T12 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "onbekend", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "beschadigd", "doos_papieren": "onbekend", "vraagprijs": 75, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "staat niet in het document", "staat_bron_deel": "—"}
```

### T13 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "onbekend", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "beschadigd", "doos_papieren": "onbekend", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "staat niet in het document", "staat_bron_deel": "—"}
```

### T14 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Pagani Design", "model": "PD-1701", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "nieuw", "doos_papieren": "onbekend", "vraagprijs": 120, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Unworn", "staat_bron_deel": "Unworn: \"Mint condition with no signs of wear.\""}
```

### T15 run 2 (v5, Sonnet 5.5)

```json
{"merk": "onbekend", "model": "Mission to Pluto Speedmaster", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "nieuw", "doos_papieren": "onbekend", "vraagprijs": 280, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Unworn", "staat_bron_deel": "Unworn: \"Mint condition with no signs of wear.\""}
```

### T16 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Tudor", "model": "Submariner", "referentienummer": "79090", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "full set", "vraagprijs": 8250, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "De advertentie vermeldt \"Rüschenbeck Pre-Owned\" uit juni 2024 met revisie.", "staat_bron": "Excellent", "staat_bron_deel": "Excellent: \"A watch in this condition will show very slight signs of wear.\""}
```

### T17 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Breitling", "model": "Navitimer 43", "referentienummer": "onbekend", "bouwjaar": 2022, "staat": "gedragen", "doos_papieren": "onbekend", "vraagprijs": 4950, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Very Good", "staat_bron_deel": "Very Good: \"Light to normal wear by a careful owner.\""}
```

### T18 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Cartier", "model": "Santos", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": 5300, "munt": "EUR", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Very Good", "staat_bron_deel": "Very Good: \"Light to normal wear by a careful owner.\""}
```

### T19 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Rolex", "model": "Submariner Date", "referentienummer": "1680", "bouwjaar": "onbekend", "staat": "gedragen", "doos_papieren": "geen", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "onbekend", "servicegeschiedenis": "onbekend", "staat_bron": "staat niet in het document", "staat_bron_deel": "—"}
```

### T20 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Rolex", "model": "Datejust", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "enkel doos", "vraagprijs": 13000, "munt": "EUR", "verkoper": "onbekend", "servicegeschiedenis": "onbekend", "staat_bron": "Excellent", "staat_bron_deel": "Excellent: \"A watch in this condition will show very slight signs of wear.\""}
```

### T21 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Rolex", "model": "Datejust", "referentienummer": "16200", "bouwjaar": "onbekend", "staat": "onbekend", "doos_papieren": "enkel papieren", "vraagprijs": 5900, "munt": "EUR", "verkoper": "handelaar", "servicegeschiedenis": "onbekend", "staat_bron": "onbekend", "staat_bron_deel": "—"}
```

### T22 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Rolex", "model": "Datejust 41", "referentienummer": "126333", "bouwjaar": 2019, "staat": "onbekend", "doos_papieren": "onbekend", "vraagprijs": 13500, "munt": "EUR", "verkoper": "handelaar", "servicegeschiedenis": "onbekend", "staat_bron": "onbekend", "staat_bron_deel": "—"}
```

### T23 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Rolex", "model": "Datejust", "referentienummer": "68273", "bouwjaar": 1990, "staat": "onbekend", "doos_papieren": "enkel doos", "vraagprijs": 6300, "munt": "EUR", "verkoper": "handelaar", "servicegeschiedenis": "Gereviseerd, zonder vermelding van jaar of uitvoerder.", "staat_bron": "onbekend", "staat_bron_deel": "—"}
```

### T24 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Speedmaster Mark2", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "onbekend", "doos_papieren": "onbekend", "vraagprijs": "onbekend", "munt": "EUR", "verkoper": "onbekend", "servicegeschiedenis": "onbekend", "staat_bron": "staat niet in het document", "staat_bron_deel": "—"}
```

### T25 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster de ville", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "onbekend", "doos_papieren": "geen", "vraagprijs": "onbekend", "munt": "onbekend", "verkoper": "onbekend", "servicegeschiedenis": "onbekend", "staat_bron": "staat niet in het document", "staat_bron_deel": "—"}
```

### T26 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster Diver 300", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "onbekend", "vraagprijs": 5500, "munt": "EUR", "verkoper": "onbekend", "servicegeschiedenis": "onbekend", "staat_bron": "Excellent", "staat_bron_deel": "Excellent: \"A watch in this condition will show very slight signs of wear.\""}
```

### T27 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Speedmaster", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "onbekend", "doos_papieren": "enkel doos", "vraagprijs": "onbekend", "munt": "onbekend", "verkoper": "onbekend", "servicegeschiedenis": "onbekend", "staat_bron": "onbekend", "staat_bron_deel": "—"}
```

### T28 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "De Ville", "referentienummer": "onbekend", "bouwjaar": "onbekend", "staat": "zeer goed", "doos_papieren": "onbekend", "vraagprijs": 210, "munt": "EUR", "verkoper": "onbekend", "servicegeschiedenis": "Geen service of revisie vermeld; volgens de advertentie niet geopend of aan geprutst, de batterij moet vervangen worden.", "staat_bron": "Excellent", "staat_bron_deel": "Excellent: \"A watch in this condition will show very slight signs of wear.\""}
```

### T29 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster Quartz", "referentienummer": "196.0079", "bouwjaar": 1977, "staat": "onbekend", "doos_papieren": "geen", "vraagprijs": "onbekend", "munt": "GBP", "verkoper": "handelaar", "servicegeschiedenis": "Volgens de advertentie geserviced, zonder vermelding van datum of uitvoerder en zonder servicedocumenten.", "staat_bron": "Good", "staat_bron_deel": "Good: \"This watch shows signs of wear and may have some minor scratches or marks on the case, bezel, or bracelet.\""}
```

### T30 run 2 (v5, Sonnet 5.5)

```json
{"merk": "Omega", "model": "Seamaster", "referentienummer": "onbekend", "bouwjaar": 1966, "staat": "gedragen", "doos_papieren": "enkel doos", "vraagprijs": 855.57, "munt": "GBP", "verkoper": "particulier", "servicegeschiedenis": "onbekend", "staat_bron": "Good", "staat_bron_deel": "Good: \"This watch shows signs of wear and may have some minor scratches or marks on the case, bezel, or bracelet.\""}
```
