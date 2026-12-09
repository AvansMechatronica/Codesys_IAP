(*#### DECLARATIE ####*)
METHOD start : BOOL
// Start het uitstoten van een beker. Geeft TRUE terug als starten mislukt
VAR_INPUT
END_VAR

(*#### IMPLEMENTATIE ####*)
// Guard: alleen starten vanuit de rusttoestand
IF NOT xGekoppeld OR eState <> magazijnStates.idle THEN
	start := TRUE;		// mislukt
	RETURN;
END_IF

// Guard: start terwijl het magazijn leeg is geeft een storing
IF isMagazijnLeeg() THEN
	xKlaar := FALSE;
	eState := magazijnStates.error;
	start := TRUE;		// mislukt
	RETURN;
END_IF

xKlaar := FALSE;
IO.Qx_BekerUitstoten := TRUE;
eState := magazijnStates.travel_out;
start := FALSE;			// gelukt
