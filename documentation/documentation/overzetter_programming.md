# Opdracht 3: Twee objecten laten samenwerken
*Les 3, presentatie: "Twee objecten laten samenwerken"*

## Leerdoel
Je laat een magazijn- en een overzetterobject samenwerken via een coördinerende klasse, ontworpen met een klassediagram met associaties en een statediagram. Je test eerst de objecten los en daarna het geheel.

## De nieuwe opstelling
![image](../images/les3_opstelling.png)

* Nieuwe simulatie: een magazijn en een overzetter, zonder sorteergoten.
* De overzetter pakt een beker links met vacuüm op en zet hem rechts op de afgifteplaats af.
* **Zichtbare controle**: elke beker die het magazijn verlaat, moet op de afgifteplaats verschijnen met dezelfde kleur.

## Klassediagram met associaties
**StationClass** coördineert: het station heeft een magazijn en een overzetter als attribuut (associatie, multipliciteit 1) en praat met die objecten alleen via hun methodes.

![image](../images/les3_klassediagram_station.png)

## Statediagram OverzetterClass
![image](../images/les3_statediagram_overzetter.png)

* `start()` werkt alleen vanuit *is_midden*; `isKlaar()` wordt TRUE in *is_midden*.
* Fout of noodstop: *error*. `initialize()` en `reset()` sturen de arm eerst naar een veilige stand.
* In het midden zit geen eindschakelaar: *ga_naar_midden* gebruikt een timer van 2 s, die je elke cyclus buiten de CASE aanroept.

## Coördinatie als statediagram
Het station regelt, de objecten voeren uit.

![image](../images/les3_statediagram_station.png)

**Spelregels**
* Objecten praten alleen via methodes: `start()`, `isKlaar()` en `isError()`.
* Kom nooit aan de I/O van een ander object.
* Noodstop en reset geeft het station door aan beide objecten.

In `StationClass.cycle()` laat het station eerst de objecten hun eigen `cycle()` uitvoeren, dan zet een fout in een van de objecten het station in error en daarna volgt de CASE van de coördinatie.

## Integratietest
1. **MagazijnTest**: het magazijn los, met de testspecificatie uit opdracht 1.
2. **OverzetterTest**: de overzetter los, gedrag volgens zijn statediagram.
3. **Station**: samen, inclusief de overdracht en fouten halverwege.

Een los object test je door in de taakconfiguratie (MainTask) de aanroep van Main te vervangen door MagazijnTest of OverzetterTest (map *TestProgramms*). De taak *Simulatie* blijft de simulatie aanroepen.

## Aan de slag
Maak gebruik van het voorbereide CODESYS project *"3 - Magazijn Overzetter OO Programming.project"* in de map **Workspace\Opdrachten** (download: https://github.com/AvansMechatronica/Codesys_IAP.git). MagazijnClass is gegeven (de uitwerking van opdracht 2-1).

1. **OverzetterClass.cycle()**: schrijf het statediagram van de overzetter (TODO 1 t/m 7) en test los met OverzetterTest. De overige methodes van OverzetterClass zijn gegeven.
2. **Ontwerp StationClass**: maak het klassediagram af en teken het coördinatie-statediagram.
3. **StationClass.cycle()**: schrijf de coördinatie (TODO 1 t/m 3). `start()`, `noodstop()`, `reset()`, `isKlaar()`, `initialize()` en de I/O-koppeling in Main zijn gegeven.
4. **Integratietest**: eerst de objecten los, daarna het station.

**Resultaat**: drie samenwerkende klassen, de basis voor opdracht 4.

### Tips
* Wijzig nooit de code in de map *Simulatie*.
* De toestanden staan al klaar in de map *States* (`magazijnStates`, `overzetterStates`, `stationStates`), de I/O-structuren in de map *Structures*.
