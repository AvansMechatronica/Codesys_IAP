(*#### DECLARATIE ####*)
METHOD isError : BOOL
// TRUE als het magazijn in storing staat
VAR_INPUT
END_VAR

(*#### IMPLEMENTATIE ####*)
isError := (eState = magazijnStates.error);
