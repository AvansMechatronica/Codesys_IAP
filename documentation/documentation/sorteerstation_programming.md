# Opdracht 4: Sorteerstation (uitdaging)
*Uitdaging na les 3; hier hoort geen aparte presentatie bij.*

## Leerdoel
Je breidt het station uit opdracht 3 uit met een sorteergoot. Je schrijft zelf een complete klasse met een samengesteld statediagram en neemt het nieuwe object op in de coördinatie van het station.

## De opstelling
Het sorteerstation bestaat uit vier samenwerkende delen:
* **Magazijn** (`MagazijnClass`): stoot een beker uit. Gegeven.
* **Overzetter** (`OverzetterClass`): zet de beker op de transportband. Gegeven.
* **Sorteergoot** (`SorteerGootClass`): meet het type beker en sorteert hem in een van vier goten. **Deze klasse schrijf je zelf.**
    * Het meetstation (`MeetstationClass`) bepaalt het producttype: `metaal_blank`, `metaal_zwart`, `kunstof_rood` of `kunstof_zwart`.
    * Goot 1, 2 en 3 hebben een uitschuiver (`UitvoerGootClass`, gegeven); goot 4 ligt aan het eind van de band.
    * Elke goot heeft een teller; een goot is vol bij 3 bekers.
* **Sorteerstation** (`SorteerStationClass`): coördineert de drie objecten.

## Statediagram SorteerGootClass
De toestanden staan in `sorteerStates`:

| Toestand | Wat gebeurt er |
|----------|----------------|
| *wacht_op_start* | Klaar voor een nieuwe beker. Zit een goot vol, dan naar *goot_vol*. |
| *stopper_uit* | Stopper uit en band aan; zodra de beker bij het meetstation staat naar *meten*. |
| *meten* | Producttype bepalen en de goot kiezen. Goot 1-3: uitschuiver uit (*uitvoer_goot_uit*), goot 4: *transporteren_naar_goot*. Onbekend type: *error*. |
| *uitvoer_goot_uit* | Wacht tot de gekozen uitschuiver uit is, dan *transporteren_naar_goot*. |
| *transporteren_naar_goot* | Als de beker weg is: teller van de goot +1, band uit. Goot 1-3: *uitvoer_goot_in*, goot 4: *wacht_op_start*. |
| *uitvoer_goot_in* | Wacht tot de uitschuiver in is, dan *wacht_op_start*. |
| *goot_vol* | Wacht tot de goten geleegd zijn (`productTellerReset()`), dan *wacht_op_start*. |
| *error* / *reset_error* | Band, stopper en *StationBezet* uit; na reset wachten tot alle uitschuivers in zijn. |

## Aan de slag
Maak gebruik van het voorbereide CODESYS project *"4 - Sorteerstation OO Programming.project"* in de map **Workspace\Opdrachten** (download: https://github.com/AvansMechatronica/Codesys_IAP.git).

Het station werkt al met alleen het magazijn en de overzetter. Volg de TODO's:

1. **Ontwerp**: teken het klassediagram en het statediagram van SorteerGootClass voordat je programmeert.
2. **SorteerGootClass** (TODO 1 t/m 14): alle methodes zijn leeg, de attributen staan klaar.
    * `initialize()`: I/O koppelen met `REF=` en de deelobjecten (meetstation en uitvoergoten) hun eigen I/O geven.
    * `start()`, `cycle()`, `noodstop()`, `reset()`, `isError()`, `isGootVol()`, `isKlaar()` en `productTellerReset()`.
    * Laat in `cycle()` de drie uitvoergoten elke cyclus hun eigen `cycle()` uitvoeren, buiten de CASE.
3. **SorteerStationClass** (TODO S1 t/m S10): neem de sorteergoot op in het station.
    * Voeg het object `sorteerGoot` toe, geef het zijn I/O en roep elke cyclus zijn `cycle()` aan.
    * Neem de sorteergoot mee in klaar, error, reset en noodstop.
    * Start na het overzetten de sorteergoot en wacht tot die klaar is. Is een goot vol, dan gaat het station naar *service*; na het legen zet je de tellers terug.
4. **Testen**: test de sorteergoot eerst los met de testprogramma's in de map *TestProgramms* (SorteerTest, UitvoerGootTest), daarna het hele station.

### Tips
* Volg dezelfde spelregels als in opdracht 3: objecten praten alleen via methodes en komen nooit aan de I/O van een ander object.
* Wijzig nooit de code in de map *Simulatie*.
