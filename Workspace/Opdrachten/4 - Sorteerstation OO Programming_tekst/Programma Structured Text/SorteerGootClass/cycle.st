(*#### DECLARATIE ####*)
// Datum : 17 december 2020, Auteur: Gerard Harkema
METHOD cycle
VAR_INPUT
END_VAR
VAR CONSTANT
	MAX_AANTAL_IN_GOOT		: UINT := 3;
END_VAR

(*#### IMPLEMENTATIE ####*)
// Goot 1, 2 en 3 hebben een uitschuiver (UitvoerGootClass); goot 4 ligt aan het eind van de band.
// TODO 6: schrijf de statemachine als CASE eState OF, volgens het statediagram van SorteerGootClass:
//   wacht_op_start          : zit een van de goten vol (aantal_in_gootX >= MAX_AANTAL_IN_GOOT)? -> goot_vol
//   stopper_uit             : beker staat bij het meetstation (IO.Ix_BekerInGoot en
//                             IO.meetstation.Ix_BekerAanwezig) -> meten
//   meten                   : product_type := meetstation.getProductType(); kies met een CASE de goot
//                             (product_type_goot1..4). Goot 1-3: uitvoerGootX.gaUit() -> uitvoer_goot_uit.
//                             Goot 4: -> transporteren_naar_goot. Onbekend: -> error. Stopper weer in.
//   uitvoer_goot_uit        : wacht tot de gekozen uitschuiver uit is (uitvoerGootX.isUit())
//                             -> transporteren_naar_goot
//   transporteren_naar_goot : als de beker weg is (NOT IO.Ix_BekerInGoot): uitschuiver weer in (gaIn()),
//                             teller van de goot +1, band uit. Goot 1-3 -> uitvoer_goot_in, goot 4 -> wacht_op_start
//   uitvoer_goot_in         : wacht tot de uitschuiver in is (uitvoerGootX.isIn()) -> wacht_op_start
//   reset_error             : wacht tot alle drie de uitschuivers in zijn -> wacht_op_start
//   goot_vol                : zijn alle goten weer onder het maximum (na productTellerReset()) -> wacht_op_start
// TODO 7: in error: transportband, stopper en Qx_StationBezet uit
// TODO 8: laat de drie uitvoergoten elke cyclus hun eigen cycle() uitvoeren (buiten de CASE)
