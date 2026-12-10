# Opdracht 2: Eén klasse, één object
*Les 2, presentatie: "Eén klasse, één object"*

## Leerdoel
Je brengt de besturing uit opdracht 1 onder in de klasse **MagazijnClass** volgens een gegeven klassediagram, maakt er een object van en koppelt de I/O via referenties. Daarna laat je twee objecten van dezelfde klasse samenwerken.

## Waarom een klasse?
In opdracht 1 kent Main precies één magazijn, met vaste namen uit de GVL. Een tweede magazijn betekent: alle code kopiëren en elke variabelenaam aanpassen. Met een klasse schrijf je de code één keer en maak je er zoveel objecten van als je nodig hebt, elk met zijn eigen toestand en zijn eigen I/O.

In CODESYS is een klasse een `FUNCTION_BLOCK` met methodes. Een object doet niets uit zichzelf: roep `magazijn.cycle()` elke PLC-cyclus aan, daarin draait het statediagram. Het object maak je aan in het testprogramma **MagazijnTest**; dat vervangt de Main uit opdracht 1.

## Het klassediagram van MagazijnClass
![image](../images/les2_klassediagram_magazijn.png)

* **-** *private*: alleen de klasse zelf ziet het. Attributen zijn altijd private.
* **+** *public*: andere programma's mogen de methode aanroepen.

### De methodes van MagazijnClass
* **cycle()**: voert elke PLC-cyclus het statediagram uit en schrijft de outputs.
* **initialize(IORef)**: koppelt de I/O van het object (zie *I/O via referenties*).
* **start() : BOOL**: start het uitstoten van één beker. Start bij een leeg magazijn gaat naar error.
* **noodstop()**: zet alle actuatoren direct uit; het object gaat in error.
* **reset()**: heft de error op.
* **isError() : BOOL**: TRUE als het object in error staat.
* **isMagazijnLeeg() : BOOL**: TRUE als het magazijn leeg is.
* **isKlaar() : BOOL**: TRUE als er een nieuwe start gegeven kan worden.

`start()`, `noodstop()` en `reset()` wijzigen alleen `eState`; de outputs worden in `cycle()` geschreven.

## Statediagram naar cycle()
Het statediagram uit opdracht 1 blijft hetzelfde; de CASE verhuist naar de methode `cycle()`. Elke cyclus doet `cycle()` dezelfde vier stappen:

![image](../images/les2_cycle_stappen.png)

1. **Input events detecteren**: flanken met `R_TRIG` (`rtUit`, `rtIn`).
2. **Bewaken**: de timer `tonSlag` bijwerken; duurt een slag te lang, dan is dat een time-out.
3. **Statemachine bijwerken**: `CASE eState OF`; bij een event of time-out volgt een transitie.
4. **Outputs schrijven**: bij de transitie.

## I/O via referenties
Gebruikt de klasse de GVL direct, dan werkt ze maar voor één magazijn met vaste namen. Daarom krijgt het object zijn I/O via een structuur met referenties, **magazijnIO**. In het testprogramma koppel je elk signaal met `REF=` aan de GVL en geef je de structuur met `initialize()` aan het object. Het attribuut `xGekoppeld` zorgt dat `cycle()` pas iets doet als de referenties geldig zijn.

![image](../images/les2_io_referenties.png)

## Opdracht 2-1: MagazijnClass
Maak gebruik van het voorbereide CODESYS project *"2-1 - Magazijn OO Programming.project"* in de map **Workspace\Opdrachten** (download: https://github.com/AvansMechatronica/Codesys_IAP.git). Volg de TODO's in het project.

1. **ENUM en referenties**
    * Maak de enumeratie **magazijnStates** met de toestanden uit het statediagram en haal het commentaar rond `eState` weg.
    * Koppel in **MagazijnTest** de I/O: vul een `magazijnIO`-structuur met `REF=` en roep `magazijn.initialize()` aan.
2. **CASE overzetten naar cycle()**: maak `cycle()` en de overige methodes compleet. De methodes zijn al gedeclareerd.
3. **Testen**: met de testspecificatie uit opdracht 1. Die moet ongewijzigd slagen.

### Tips
* Pas de besturing alleen aan in MagazijnClass en MagazijnTest.
* Wijzig nooit de code in de map *Simulatie*.

## Opdracht 2-2: twee magazijnen
Twee magazijnen, één MagazijnClass. Maak gebruik van het voorbereide CODESYS project *"2-2 - Dual Magazijn OO Programming.project"* in de map **Workspace\Opdrachten**.

**MagazijnClass is gegeven en verander je niet.** Je werkt alleen in **MagazijnTest**; volg de TODO's.

1. **I/O toekennen**: maak twee objecten van MagazijnClass, elk met een eigen `magazijnIO` (`io1`, `io2`), gekoppeld met `REF=` en `initialize()`.
2. **Bediening**: één set knoppen voor beide magazijnen: start, stop, reset en noodstop.
3. **Samenwerken**: na één druk op start stoot het programma om de beurt een beker uit magazijn 1 en magazijn 2, tot beide magazijnen leeg zijn. Een leeg magazijn wordt overgeslagen.
4. **Signalering**: één set lampen voor beide magazijnen. Test met de visualisatie **DualMagazijnHMI**.

Zo zie je de belofte van object-georiënteerd programmeren: de klasse gebruik je twee keer zonder één regel code te kopiëren.

## Extra opdracht: HMI
* Maak een HMI waarop de volgende items aanwezig zijn:
    * **Aantal uitgestoten**: teller (indicator) die aangeeft hoeveel bekers er per magazijn zijn uitgestoten
    * **Reset aantal**: knop (control) waarmee de teller van het aantal uitgestoten bekers op 0 gezet kan worden
    * **Error**: lamp (indicator) die aangeeft dat het systeem in de fout-toestand staat
* Bij de HMI hoort de klasse **hmiClass**

![image](../images/klasse_diagram_2.png)

### De methodes van hmiClass
* **incrementAantal()**: verhoogt het aantal bekers op het HMI-paneel met 1
* **getAantal()**: geeft het aantal getelde bekers terug aan de aanroepende klasse
* **setError()**: afhankelijk van een meegegeven parameter licht de Error-lamp op
* **reset()**: zet de Error-lamp uit en zet de teller van het aantal bekers op 0

### Tips
* Maak een HMI-paneel (visualisatie) met de 3 indicators/controls (aantal, Reset aantal en Error) en koppel ze aan globale variabelen met functionele namen.
* Maak de klasse **hmiClass** met de bijbehorende methodes.
* Maak een object van **hmiClass** in MagazijnTest, met een functionele naam.
* Maak MagazijnTest compleet, zodat de HMI gaat functioneren, en test in de simulatie.
