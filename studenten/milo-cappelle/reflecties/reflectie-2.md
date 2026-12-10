# Reflectie 2


## Wat kan mijn tool nu?
Mijn tool gebruikt nu Sonnet 5.5 in de cloud en die herkent bijna alle aanvragen juist (10/10 en 9/10). In het begin herkende de tool enkel aanvragen waar de woorden 'slopen' of 'graven' in stonden, nu herkent hij ook de aanvragen waar geen standaardwoorden in staan, zoals keermuren of het uitbaggeren van een vijver. Het lokale model van llama3.2 zonder internet kan het ook, maar de antwoorden kloppen meestal niet.

## Wat kan hij niet?
Het lokale model llama3.2 werkt de tool niet goed, hij faalt bijna bij elke aanvraag. Bij bijna elke aanvraag zegt hij 'onzeker' omdat er geen woorden als 'grondwerk' of 'afbraakwerk' instaan of deze woorden niet worden beschreven. Sonnet faalt dan weer op 1 fout na niet, enkel heeft hij moeite als het 'beide' moet zijn, dan kiest hij dan 'grondwerk' of afbraak' in plaats van 'beide'. 

## Welk cijfer bewijst dat?
De cijfers van de resultaten van Sonnet 5.5 en llama 3.2 op 1 run van 10 inputs bewijzen dit. De 10/10 en 9/10 van Sonnet en de 3/10 van llama. 

## Wat zegt de vergelijking cloud tegen lokaal over wat ik mijn bedrijf aanraad?
Ik raad Deprez de cloudversie aan, ookal kost deze meer. De lokale gratis versie maakt teveel fouten waardoor deze niet intressant is. Deprez zal teveel intressante potentiële werven missen en bij de versie op de cloud bijna niet niet. De kostprijs weegt ook niet op voor zo'n groot bedrijf al Deprez, want naar mijn schatting verdiend Deprez met 1 werf de kostprijs van de tool in veelvouden terug.
