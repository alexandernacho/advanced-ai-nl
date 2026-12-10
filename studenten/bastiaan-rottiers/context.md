# Context — Bastiaan Rottiers

## Wie ik ben
- Student IBM, jaar 3, Arteveldehogeschool.
- Ik werk flexibel op mijn vrije dagen bij SirCatering, vaak in het Wintercircus in Gent.
- In het Wintercircus sta ik vaak achter de bar en dien ik drank en eten op.
- Op verplaatsing help ik met de opbouw van trouwfeesten en werk ik aan de bar of in de bediening.
- Ik ben betrokken bij een chiro en heb daar al eens een website voor gemaakt.

## Taal en toon
- Liefst Nederlands; Engelse termen mogen.
- Houd antwoorden kort en duidelijk. Als iets niet duidelijk is, vraag ik extra uitleg.

## Wat ik al kan
- Git: nieuw voor mij, voor het eerst gebruikt bij de opzet van deze cursus.
- AI-tools: vooral ChatGPT, ook ervaring met Claude.
- Ik gebruik AI vooral om foto's te maken en heb al eens een website voor mijn chiro gemaakt.
- Verdere programmeerervaring is nog niet besproken.

## Dit vak
- Cursusproject: bachelorproef binnen **3KMO wordt ondernemer**, samen met drie medestudenten.
- Bedrijfsidee: **WATTZAK**, opbergzakken om laadkabels van een auto overzichtelijk in de koffer te bewaren.
- Productideeën tot nu toe: een zak aan de hoofdsteun achter de achterbank, en een variant met velcro aan de zijkant van de koffer.
- Traject: 4 ECTS.

## Doe dit niet
- Geef geen onduidelijke of onjuiste antwoorden, zeker wanneer ik AI gebruik om iets te controleren.
- Spreek mijn informatie niet tegen zonder goede onderbouwing; geef aan wanneer iets onzeker is of gecontroleerd moet worden.

## Documentbeheer bachelorproef
- Week-8-publicatie na bespreking toegestaan: Bastiaan zei alles te mogen indienen zolang er geen financiële bedrijfsgegevens of inloggegevens in staan. De ruwe bachelorproefmap blijft buiten Git. Historische T09/T10-invoer is achteraf geanonimiseerd voor publicatie, met aparte hashes; geen nieuwe run of aangepaste historische score. Verplichte AI-modelkosten/meetgegevens zijn cursusgegevens, geen bedrijfsfinanciën.
- Week 8: Bastiaan wil eerst bespreken wat openbaar mag vóór publicatie van testinvoer of modelantwoorden. Volledige historische T09/T10-bronnen en antwoorden blijven voorlopig privé. Zijn huidige keuze voor WATTZAK is uitsluitend analyseren en rapporteren; broncorrecties en extern delen vragen een aparte concrete opdracht. Hij kan in zijn huidige werkwijze Codex niet aan Teams koppelen en past de online Teams-bestanden zelf aan. Dit is geen bewijs dat alle overige uitgaande tools technisch uitgeschakeld zijn.
- Week 8 lokaal: verwachting vooraf is ongeveer 4/10, omdat de oude prompt/criteria nog niet goed waren uitgewerkt. Test gebruikt bewaarde v7 en dezelfde set-v2 T01–T10, niet de nieuwe skill. De assistent mag alleen T01 technisch testen met `build/lokaal-run.ps1 -Smoke`, zonder modelantwoord te tonen/lezen of te beoordelen. Bastiaan draait de volledige reeks zelf offline en beoordeelt. Lees geen lokale antwoordbestanden of achteraf gevulde antwoordtabellen tijdens de voorbereiding. De volledige historische T09/T10-modelinvoer staat privé in `Bachelorproef/controles/week-08-lokaal/`.
- Ollama 0.40.21 en lokaal model `gemma4:e2b-it-q4_K_M` (4,6 GB, ID b37049369adf) zijn geïnstalleerd/gedownload. Technische T01-proef slaagde met done=True, stop, 2173 inputtokens en circa 61,96 s; antwoord niet gelezen of beoordeeld. T02–T10 niet uitgevoerd. De eigen offline run start vanuit de studentenmap met `powershell -NoProfile -ExecutionPolicy Bypass -File .\build\lokaal-run.ps1`. Volledige resultaten blijven waar nodig privé; bespreek publicatie vóór commit/push.
- Daarna voerde Bastiaan de volledige T01–T10-run zelf uit en bevestigde alles zonder wifi te hebben gedaan. Run 20261208T201550097Z: definitief 2/10, alleen T02/T04 goed; T08 herzien na uitleg over gemiste datum/status, zonder sleutelwijziging. Hij deelde de antwoorden achteraf in de chat; de assistent hielp vergelijken, Bastiaan beoordeelde. Gemiddeld 55,22 s API-tijd. Dit is alleen de oude v7-Canvas-benchmark, niet zijn huidige bredere documentcontroleskill. Volgens Bastiaan is zijn huidige app veel beter en ontbrak in de oude opzet extra lesuitleg. Hij zou de geteste lokale batchopzet niet gebruiken omdat hij het bijsturen uit Codex mist; dat is geen bewijs dat lokale modellen geen vervolgvragen kunnen verwerken. Offline nieuwsantwoord: geen realtime toegang; ChatGPT bleef bij hem laden zonder wifi.
- Op 8 december 2026 bevestigd gebruiksdoel: na nieuwe documentuploads nieuwe informatie, cijferverschillen en onregelmatigheden tussen WATTZAK-documenten laten analyseren. Bastiaan wil dit echt als app gebruiken. De huidige uitvoering is de skill in Codex; geen zelfstandige app of automatische Teams-synchronisatie. Actuele testadministratie en pitchuitleg staan in `build/testoverzicht.md` en `build/pitch-uitleg.md`. Oude Canvas-scores gelden niet als betrouwbaarheid van de volledige documentcontrole. Nieuwe antwoordsleutels en inhoudelijke beoordelingen blijven van Bastiaan.
- De private bachelorproefbestanden staan in `Bachelorproef/`; begin bij `Bachelorproef/START-HIER.md`.
- Teams-uploads bevatten nieuwe en aangepaste bestanden. Gebruik de nieuwste versie; een bestand dat ontbreekt in een gedeeltelijke upload is niet automatisch verwijderd.
- De controle van 30 november 2026 staat in `Bachelorproef/CONTROLEPUNTEN-2026-11-30.md`. Lees die bij vervolgwerk aan de bachelorproef.
- Laatste update: 8 december 2026, 113 bestanden uit de nieuwe export verwerkt. Bastiaan bevestigde het losse `10-Wattzak-Eline De Meyer - Definitief.docx` als leidend businessplan. Actueel rapport: `Bachelorproef/controles/2026-12-08-documentcontrole.md`; begin daarmee en START-HIER. Alle twintig eerdere meldingen opgevolgd; broninhoud niet gecorrigeerd en Excel niet herberekend. Nieuwe uploadverwerking is werkelijk uitgevoerd, maar nog niet door Bastiaan als formele test beoordeeld. Bevestigd vervangen versies staan in een lokale Prullenbak-map; twijfelachtige werkversies wachten op bevestiging.
- De controlepunten zijn bevindingen en vragen, geen goedgekeurde correcties. Pas de brondocumenten niet aan zonder opdracht van Bastiaan.
- Week 7: skill `$wattzak-update` staat in `.agents/skills/wattzak-update/SKILL.md`. Combineert verwerking van aangeleverde Teams-updates met controle van alle openstaande problemen. Geen automatische wekelijkse synchronisatie. Drie afgebakende gedragstests staan privé in `Bachelorproef/controles/week-07-skill-tests.md`; de publieke samenvatting staat in `build/week-07-skill-tests.md`. Bastiaan beoordeelt de drie inhoudelijke controles als 3/3, met de vermelde beperkingen. Nieuwe Teams-imports zijn nog niet getest.
