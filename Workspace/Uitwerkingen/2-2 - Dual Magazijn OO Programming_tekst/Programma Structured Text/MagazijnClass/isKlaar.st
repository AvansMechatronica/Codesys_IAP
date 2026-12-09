(*#### DECLARATIE ####*)
METHOD isKlaar : BOOL
// TRUE als het magazijn klaar is voor een nieuwe opdracht
VAR_INPUT
END_VAR

(*#### IMPLEMENTATIE ####*)
isKlaar := xKlaar AND (eState = magazijnStates.idle);
