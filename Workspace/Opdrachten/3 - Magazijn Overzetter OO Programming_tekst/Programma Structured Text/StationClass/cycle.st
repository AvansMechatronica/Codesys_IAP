(*#### DECLARATIE ####*)
// Datum : 26 november 2026, Auteur: Gerard Harkema
METHOD cycle
VAR
END_VAR
(*#### IMPLEMENTATIE ####*)
// TODO 1: laat eerst de objecten hun eigen statemachine uitvoeren: roep magazijn.cycle() en
//         overzetter.cycle() elke cyclus aan (buiten de CASE)
// TODO 2: een fout in een van de objecten (isError()) zet het hele station in error
// TODO 3: schrijf de coordinatie als CASE eState OF, volgens het statediagram van StationClass.
//         De objecten praten alleen via methodes: start(), isKlaar(), isError().
//   idle                   : niets doen, wachten op start()
//   magazijn_uitstoten     : magazijn.start(); mislukt (TRUE) -> error, anders -> wacht_magazijn_klaar
//   wacht_magazijn_klaar   : als magazijn.isKlaar() -> overzetten
//   overzetten             : overzetter.start(); mislukt (TRUE) -> error, anders -> wacht_overzetter_klaar
//   wacht_overzetter_klaar : als overzetter.isKlaar() -> idle
//   error                  : niets doen, wachten op reset()
