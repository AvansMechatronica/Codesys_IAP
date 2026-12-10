# Inleiding
In deze workshop leer je een PLC object-georiënteerd programmeren in **Structured Text** (IEC 61131-3) met CODESYS. Je werkt aan één opstelling die steeds groter wordt: eerst een bekermagazijn, daarna een magazijn met een overzetter en tot slot een compleet sorteerstation.

## Waarom object-georiënteerd?
Machines worden groter, modulairder en veranderen vaker. Klassieke PLC-code groeit daar slecht in mee: elk gelijk station krijgt een gekopieerde versie van de code en iedere POU kan elke globale variabele lezen en schrijven. Met klassen en objecten beschrijf je een machinedeel één keer; elk object heeft zijn eigen toestand en zijn eigen I/O. Andere code gebruikt een object alleen via zijn methodes, zoals `start()`, `isKlaar()` en `isError()`.

## Opbouw
Elke les bestaat uit een college van 30 minuten en 30 minuten zelfwerkzaamheid. De presentaties en de opdrachten sluiten op elkaar aan:

| Les | Presentatie | Opdracht | CODESYS project |
|-----|-------------|----------|-----------------|
| 1 | Noodzaak en rol van OO-PLC | - | - |
| 1 | Structured Text (en naslag: Structured Text syntax) | [Opdracht 1](structured_text_programming.md) | *1 - Magazijn Structured Text* |
| 2 | Eén klasse, één object | [Opdracht 2-1](object_oriented_programming.md) | *2-1 - Magazijn OO Programming* |
| 2 | Eén klasse, één object | [Opdracht 2-2](object_oriented_programming.md) | *2-2 - Dual Magazijn OO Programming* |
| 3 | Twee objecten laten samenwerken | [Opdracht 3](overzetter_programming.md) | *3 - Magazijn Overzetter OO Programming* |
| - | - | [Opdracht 4 (uitdaging)](sorteerstation_programming.md) | *4 - Sorteerstation OO Programming* |

Je werkt in elke opdracht met dezelfde aanpak:
1. **Eerst ontwerpen**: een klassediagram voor de structuur en een UML-statediagram voor het gedrag.
2. **Dan programmeren**: het statediagram wordt een ENUM met toestanden en een `CASE` in de methode `cycle()`.
3. **Testen**: eerst een testspecificatie maken, daarna testen in de simulatie. Test eerst elk object los en daarna het geheel.

## Simulatie
Alle opdrachten worden in de **simulatie** van CODESYS uitgevoerd; je hebt geen fysieke PLC nodig. Elk project bevat een map *Simulatie* met een gesimuleerde opstelling en een visualisatie waarop je de opstelling bedient en ziet bewegen.

* Wijzig **nooit** de code in de map *Simulatie*.
* Met de vinkjes in de visualisatie (bijvoorbeeld luchtdruk, *Is In* en *Is Uit*) boots je storingen na. Neem die mee in je testspecificatie.

## De projecten downloaden
Je kunt de CODESYS projecten downloaden via [deze github link](https://github.com/AvansMechatronica/Codesys_IAP).

* De opdrachten staan in de map **Workspace\Opdrachten**.
* In elk project staan **TODO's** in de code: ze geven aan wat je zelf moet maken. Zoek ze op met *Bewerken → Zoeken* (zoekterm `TODO`).
* Pak het zip-bestand uit op een voor jou bekende plaats.
* Het pad naar de hoofdmap mag niet meer dan 200 karakters bevatten.
* Bij voorkeur **niet opslaan** in een OneDrive-map.

## Afspraken over naamgeving
* De prefix van een variabele geeft het type: `x` BOOL, `i` INT, `t` TIME, `e` ENUM, `ton` TON, `rt` R_TRIG.
* Inputs beginnen met `Ix_`, outputs met `Qx_`; ze staan in de GVL.
* Klassen eindigen op `Class` (bijvoorbeeld `MagazijnClass`), ENUM's met toestanden op `States` (bijvoorbeeld `magazijnStates`).

Veel succes en plezier bij deze workshop.
