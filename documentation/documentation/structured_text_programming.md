# Opdracht 1: Structured Text
*Les 1, presentaties: "Structured Text" en "Structured Text syntax" (naslag)*

## Leerdoel
Je schrijft een besturing in Structured Text voor het bekermagazijn, ontworpen met een UML-statediagram, en test die in simulatie tegen een testspecificatie.

## De opstelling: het bekermagazijn
Een cilinder stoot steeds één beker uit het magazijn. Je bedient het magazijn met de knoppen start, reset en noodstop; drie lampen (groen, geel en rood) geven de toestand aan.

![image](../images/beker_magazijn_sumulatie.png)

**Bekermagazijn in de simulatie**

### Besturingseisen
* Na opstarten brandt de groene lamp.
* Start stoot één beker uit, alleen als het magazijn niet leeg is; tijdens het uitstoten is groen uit.
* Is het magazijn leeg, dan brandt de gele lamp.
* Start bij een leeg magazijn: rode lamp aan, groene uit, het systeem gaat in **error**.
* Reset heft de error op: rood uit, groen aan.
* Noodstop: alle actuatoren worden direct uitgeschakeld en het systeem gaat in **error**.

### De I/O in de GVL
De inputs (`Ix_...`) en outputs (`Qx_...`) van het magazijn zijn gedeclareerd in de GVL, bijvoorbeeld `Ix_MagazijnLeeg`, `Ix_UitstoterBekerIn`, `Ix_UitstoterBekerUit` en `Qx_BekerUitstoten`. Jouw code komt in het programma **Main (PRG)**.

## Van statediagram naar code
Eerst ontwerpen, dan programmeren. Het gedrag van het magazijn staat in een UML-statediagram:

![image](../images/les1_statediagram_magazijn.png)

* Een **toestand** is een afgeronde rechthoek.
* Een **event** staat als tekst bij de pijl, een **[guard]** is een voorwaarde voor de overgang.
* Noodstop leidt vanuit elke toestand naar *error*.

Het statediagram zet je in twee stappen om naar Structured Text: de toestanden worden een **ENUM** en elke toestand krijgt een eigen tak in een **CASE**.

![image](../images/les1_enum_case.png)

### Cilinderslag bewaken met een TON
Zonder lucht of met een defecte eindschakelaar blijft de besturing in *travel_out* of *travel_in* hangen. Bewaak de slag daarom met een timer (TON): duurt de slag te lang, dan volgt een time-out naar *error*. Roep de timer elke cyclus aan, buiten de CASE.

![image](../images/les1_ton_bewaking.png)

## Aan de slag
Maak gebruik van het voorbereide CODESYS project *"1 - Magazijn Structured Text.project"* in de map **Workspace\Opdrachten** (download: https://github.com/AvansMechatronica/Codesys_IAP.git).

1. **Testspecificatie**: maak eerst een testspecificatie met minimaal 6 testgevallen: start, leeg, start bij leeg magazijn, reset, noodstop en opnieuw vullen. Bedenk ook wat de besturing moet doen bij de foutknoppen in de simulatie (luchtdruk, *Is In*, *Is Uit*).
2. **ENUM + CASE**: volg de TODO's in Main.
    * De declaraties (`rtStart`, `rtReset`, `tonSlag`) en de lege CASE-takken staan al klaar.
    * Maak zelf de enumeratie **magazijnStates** (DUT) met de toestanden uit het statediagram.
    * Haal daarna het commentaar rond `eState` en de CASE weg en schrijf de besturing.
3. **Testen**: test in de simulatie tegen je testspecificatie, ook met de foutknoppen.

### Tips
* Gebruik flanken (`R_TRIG`) voor de knoppen: een event is precies één cyclus TRUE.
* Gebruik de juiste prefix voor de namen van variabelen.
* Zorg dat de simulatie-applicatie actief is.
* Wijzig nooit de code in de map *Simulatie*.
* De syntax van Structured Text (datatypes, IF/CASE/FOR, STRUCT/ENUM/ARRAY, functies en functieblokken) vind je in de presentatie "Structured Text syntax".
