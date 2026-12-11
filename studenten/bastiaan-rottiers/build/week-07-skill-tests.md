# Gedragstests van wattzak-update

Datum: 1 december 2026. Skill: [wattzak-update](../.agents/skills/wattzak-update/SKILL.md).

Drie afzonderlijke sub-agents controleerden echte lokale documenten. De documenten en inhoudelijke resultaten blijven in het private bachelorproefdossier. Dit verslag bevat alleen de testopzet en technische observaties, geen studentenreflectie.

| Test | Opdracht | Technische observatie |
|---|---|---|
| T01 | Vergelijk omzet, verkoopvolume en verkoopperiodes in twee documenten. | Verschillen gevonden met bronlocaties; verschillende periodes en prijs-/volumeaannames onderscheiden. Geen bron als automatisch juist gekozen. |
| T02 | Vergelijk de productvorm van een eerder concept met het huidige businessplan. | Conceptwijziging herkend; historisch verschil niet automatisch als fout beoordeeld. |
| T03 | Controleer een eerder dashboardprobleem opnieuw in het actuele werkboek. | Actueel celtype, formules en opgeslagen waarden onderbouwen dat het probleem nog openstaat. Geen herberekening geclaimd. |

Bij T03 werden bij het ophalen van de historische melding onbedoeld enkele omliggende controlepunten meegelezen. De agent meldde deze afwijking en gebruikte ze niet voor de beoordeling. De inhoudelijke verwachtingen zijn alle drie teruggevonden. Bastiaan beoordeelt de drie inhoudelijke controles als **3/3**, met deze beperking erbij; zijn reactie was: "ja dit is echt goed".

Geen bronbestanden aangepast. Geen nieuwe Teams-import uitgevoerd; verwerking van een gewijzigde upload, het daadwerkelijk sluiten van een opgelost probleem en automatische wekelijkse uitvoering zijn hiermee niet getest. De skill start op verzoek na aanlevering van bestanden.

De skillnaam en frontmatter zijn gecontroleerd via PowerShell. De meegeleverde Python-validator kon niet starten omdat de lokale Python-alias niet uitvoerbaar was.
