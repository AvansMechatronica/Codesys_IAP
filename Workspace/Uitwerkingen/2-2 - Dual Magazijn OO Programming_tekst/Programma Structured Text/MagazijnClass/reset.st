(*#### DECLARATIE ####*)
METHOD reset
// Herstelt het magazijn na een storing of noodstop
VAR_INPUT
END_VAR

(*#### IMPLEMENTATIE ####*)
// Alleen een storing kan gereset worden; daarna weer klaar in idle
IF xGekoppeld AND eState = magazijnStates.error THEN
	IO.Qx_BekerUitstoten := FALSE;
	xKlaar := TRUE;
	eState := magazijnStates.idle;
END_IF
