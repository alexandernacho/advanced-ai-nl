# Reflectie 2

Ik voorspelde dat een klein lokaal model slechter zou presteren dan Haiku, met 4 op 10. Het resultaat was 3 op 10 (6 van 20 runs juist, llama3.2:3b via Ollama, T01 tot T10, twee runs). Haiku haalde 6 op 10 met dezelfde prompt. Het lokale model was dus ruim de helft slechter, en vier reviews gaven bij dezelfde input een ander antwoord.

Het voordeel van lokaal is privacy: gastgegevens blijven op de eigen laptop en gaan niet via het internet naar een externe dienst. Een run duurde 1 tot 7 seconden en kostte niets. Maar een tool die zo vaak fout zit, kan de receptie nu geen werk besparen.

Ik raad het hotel daarom aan om voorlopig geen klein lokaal model te gebruiken voor belangrijke receptietaken. Een cloudmodel zoals Haiku presteert nu beter, maar dan moet het hotel extra letten op de privacy van gastgegevens. Op termijn lijkt een lokaal model interessant, zodra de kwaliteit voldoende verbeterd is.

Het cijfer dat ik het minst vertrouw is die 3 op 10 zelf: het is gemeten op slechts 10 reviews, met één klein model en twee runs. Als een groter lokaal model op dezelfde testset ruim boven de 6 op 10 van Haiku komt, verandert mijn advies, want dan houdt het hotel de privacy van gastgegevens en de kwaliteit.
