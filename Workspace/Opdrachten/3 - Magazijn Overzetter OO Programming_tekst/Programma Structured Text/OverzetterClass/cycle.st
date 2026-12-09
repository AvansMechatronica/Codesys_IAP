(*#### DECLARATIE ####*)
// Datum : 17 december 2020, Auteur: Gerard Harkema
METHOD cycle
VAR
END_VAR
(*#### IMPLEMENTATIE ####*)
// TODO 1: schrijf de statemachine van de overzetter als CASE eState OF (zie statediagram OverzetterClass).
//         De beweging start in start(); cycle() handelt de toestanden daarna af:
// TODO 2: ga_naar_links : bij IO.Ix_OverzetterIsLinks: Qx_OverzetterLinks uit, vacuum aan (Qx_VacuumAan), naar is_links
// TODO 3: is_links      : bij IO.Ix_VacuumAanwezig (beker opgepakt): Qx_OverzetterRechts aan, naar ga_naar_rechts
// TODO 4: ga_naar_rechts: bij IO.Ix_OverzetterIsRechts: Qx_OverzetterRechts uit, vacuum uit,
//                         Qx_BekerLossen aan, naar is_rechts
// TODO 5: is_rechts     : als het vacuum weg is (NOT IO.Ix_VacuumAanwezig): Qx_BekerLossen uit,
//                         Qx_OverzetterLinks aan, naar ga_naar_midden
// TODO 6: ga_naar_midden: de overzetter heeft geen eindschakelaar in het midden, dus gebruik de timer:
//                         bij timer.Q: Qx_OverzetterLinks uit, naar is_midden, xKlaar := TRUE
// TODO 7: roep de timer elke cyclus aan (buiten de CASE!): IN alleen TRUE in ga_naar_midden, PT := T#2S
