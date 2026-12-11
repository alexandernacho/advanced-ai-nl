---
name: wattzak-update
description: Verwerk een aangeleverde Teams-update voor WATTZAK en controleer actuele bachelorproefdocumenten op tegenstrijdigheden. Volg alle nog openstaande problemen op, zonder de inhoud zelf te corrigeren.
---

# WATTZAK bijwerken en controleren

Werk in de eigen studentenmap. Lees `context.md` en `Bachelorproef/START-HIER.md` voor de actuele indeling. Deze skill wordt gestart na een upload of op verzoek; hij plant geen automatische wekelijkse taak en haalt Teams niet zelfstandig op.

## Bestanden bijwerken

- Zoek nieuwe Teams-exports en losse bestanden in `Bachelorproef/99-inbox/`. Is er niets nieuws, meld dat en controleer de bestaande bestanden wanneer daarom gevraagd wordt.
- Een aangeleverde update is leidend voor dezelfde documenten. Vervang oudere actieve kopieën door de nieuwste aangeleverde versie, behoud identieke bestanden en maak geen extra historische kopieën. Verwijder geen bestanden omdat ze ontbreken in een gedeeltelijke export.
- Bekijk eerst de inhoud van een archief en de bestaande indeling. Bewaar nieuwe bestanden op de passende plaats en werk het dossieroverzicht bij. Bij onduidelijke dubbele versies: vraag gericht welke leidend is en verwerk de overige bestanden verder.
- Controleer bron- en doelhashes na kopiëren of vervangen. Een ZIP-downloadtijd bewijst geen oorspronkelijke wijzigingsdatum. Noteer welke bronupload is gebruikt, wat toegevoegd/vervangen/identiek was en welke bestanden niet verwerkt konden worden.
- Bestaande importscripts mogen helpen, maar lees hun gedrag eerst. Gebruik ze niet blind als hun vervangings-, archiverings- of naamgevingsregels afwijken van deze afspraken. Beperk alle bestandshandelingen tot de bachelorproefmap; controleer uitgepakte paden en doelbotsingen voor de mutatie.
- Het vervangen door aangeleverde inhoud is toegestaan; het inhoudelijk corrigeren van die documenten is een aparte opdracht.

## Inhoud controleren

Vergelijk de actuele documenten die bij dezelfde opdracht of hetzelfde onderwerp horen: onder meer businessplan, financieel plan, boekhouding, productomschrijving, planning, verkoopplan en cursusvereisten. Oud archief is geen actuele bron. Een gedateerd vroeg concept is niet vanzelf een fout in de huidige keuze.

Lees de daadwerkelijke broninhoud, niet alleen bestandsnamen, zoekresultaten of eerdere rapporten. Controleer bedragen, eenheden, periodes, doelgroepen, productversies, aantallen en deadlines in hun context. Maak onderscheid tussen een rekenfout, een aantoonbare tegenstrijdigheid en een vraag die bevestiging vereist. Noem het geen fout als verschillen door btw, periode, doelgroep of historische versie verklaard kunnen worden.

Bij spreadsheets: inspecteer celtype, formule en opgeslagen resultaat waar relevant. Een tekstuele datum kan anders worden behandeld dan een echte datum. Opgeslagen Excel-uitkomsten zijn geen bewijs dat een werkboek opnieuw is berekend. Claim geen herberekening zonder die uitgevoerd te hebben.

Geef per bevinding bronpaden plus een concrete vindplaats: paragraaf, slide, tabblad/cel of een kort citaat. Verzin geen paginanummers. Een onleesbare bron of ontbrekende bijlage blijft een expliciet controlehiaat. Gebruik geen complete private documenten als input voor webzoekopdrachten.

## Alle openstaande problemen opvolgen

Lees de vorige controle, aanvankelijk `Bachelorproef/CONTROLEPUNTEN-2026-11-30.md`, en daarna het meest recente controlerapport. Gebruik vaste probleem-ID's zodat dezelfde bevinding geen dubbele melding krijgt.

- **Open:** opnieuw vastgesteld in actuele bronnen. Neem het opnieuw op, ook wanneer de betrokken bestanden niet gewijzigd zijn.
- **Niet verifieerbaar:** onvoldoende actuele informatie om een eerder probleem opnieuw te beoordelen. Laat het in de openstaande lijst staan met de reden.
- **Opgelost:** actuele broninhoud bewijst dat het eerdere verschil is weggenomen. Een nieuwe bestandsdatum, een gewijzigde hash of een algemene mededeling is op zichzelf onvoldoende. Verplaats het naar een korte lijst opgeloste punten met bewijs.
- **Nieuw:** voeg nieuw gevonden problemen toe aan de openstaande lijst.

Een ontbrekend bestand in een gedeeltelijke upload lost geen probleem op. Kies niet zelf welk tegenstrijdig cijfer de waarheid is. Wijzig geen formules, cijfers, productteksten of deadlines om problemen te laten verdwijnen.

## Rapport en privacy

Bewaar een nieuw rapport onder `Bachelorproef/controles/` met controledatum en zo nodig een volgnummer, zonder een bestaande controle te overschrijven. Neem op:

1. De verwerkte upload en bestandsoverzicht, of de vermelding dat er geen nieuwe upload was.
2. Alle nog openstaande punten: ID, status, verschil, bronnen/vindplaatsen en wat bevestigd moet worden. Benoem de belangrijkste gevolgen eerst.
3. Opgeloste punten met actueel bewijs.
4. Controlehiaten en niet uitgevoerde onderdelen, zoals import of herberekening.

Deel in de chat een korte samenvatting en een link naar het private rapport. Zet geen private bedrijfsinhoud, rekeningnummers, persoonsgegevens, wachtwoorden of ruwe teamdocumenten in de publieke skill, cursuspost of testverslagen. De bachelorproefmap blijft buiten Git. Voor publieke cursusbewijzen gebruikt de student alleen een niet-vertrouwelijke samenvatting.

## Afgebakende test

Bij een test op specifieke bestanden of één eerder probleem: houd die scope aan. Lees de aangewezen bronnen en rapporteer het resultaat zonder import, bronwijziging of een volledige dossiercontrole. Meld expliciet welke onderdelen daarmee niet zijn getest. Een test met bestaande bestanden bewijst geen correcte verwerking van een nieuwe Teams-export.
