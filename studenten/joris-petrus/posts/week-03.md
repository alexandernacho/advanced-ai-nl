# Week 3: Wat in mijn hoofd zit, weet het model niet

## Wat ontbrak er in mijn context?
In week 2 koos mijn tool bij twee reviews een ander onderwerp dan ik. Bij "14 personen laten staan, niemand komen opdagen" zei hij twee keer stiptheid. Bij "vorige was beter" zei hij twee keer overig. Ik werk zelf als chauffeur bij GetDriven, dus voor mij was het duidelijk: in beide gevallen ligt het probleem bij de chauffeur. Maar dat stond nergens in mijn prompt. Het model kon het dus niet weten en vulde het gat met een gok.

Toen ik mijn prompt naast de zes bouwstenen legde, zag ik meer. Er stonden geen voorbeelden in en geen uitweg. Mijn regels hadden geen enkele "want". Ik had ook niet uitgelegd wat elk onderwerp betekent, bijvoorbeeld het verschil tussen chauffeur en stiptheid.

## Mijn eerste cijfer
Met mijn nieuwe prompt (v2) haalde ik 19 op 20 juist (n = 10, 2 runs). Er was één fout, bij T05 ("vorige was beter", 2 sterren). In run 1 zei de tool chauffeur, in run 2 overig. Dat is een F6, wisselend. Volgens mij botsen daar twee regels: "twijfel je over het onderwerp, kies overig" en "een verwijzing naar een vorige chauffeur is chauffeur". Het model kiest dan de ene keer de ene regel en de andere keer de andere.

Andere klassen van fouten had ik niet. Eerlijk gezegd betekent 19 op 20 ook dat mijn testset te makkelijk is. Ik moet lastigere reviews zoeken.

## Eén wijziging
Ik voegde regels met een "want" toe. Chauffeur betekent ook dat de chauffeur niet kwam opdagen of dat de klant naar een vorige chauffeur verwijst, want dan ligt het probleem bij de persoon. Stiptheid betekent dat de chauffeur wel kwam, maar te laat. Daarna waren T04 en T05 in run 1 allebei juist.

Toch is dat nog geen bewijs. Ten eerste veranderde ik eigenlijk meer dan één ding tegelijk: ik voegde ook voorbeelden, een uitweg en een afbakening van de input toe. Ik weet dus niet welke wijziging het verschil maakte. Ten tweede schreef ik de nieuwe regels net voor deze twee reviews. Dan is het logisch dat ze nu kloppen. Ten derde zijn tien inputs weinig, en T05 wisselde nog altijd in run 2. Om echt te weten of mijn prompt beter is, heb ik meer en nieuwe reviews nodig die ik niet kende toen ik de regels schreef.
