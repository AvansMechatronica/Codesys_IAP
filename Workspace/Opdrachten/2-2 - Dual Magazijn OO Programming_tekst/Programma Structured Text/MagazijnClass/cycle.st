(*#### DECLARATIE ####*)
METHOD cycle
// Elke PLC-cyclus aanroepen: input events, bewaken, statemachine bijwerken, outputs schrijven
VAR_INPUT
END_VAR

(*#### IMPLEMENTATIE ####*)
// Zonder geldige referenties kan het object niets doen
IF NOT xGekoppeld THEN
	RETURN;
END_IF

// 1. Input events: flanken van de eindschakelaars
rtUit(CLK := IO.Ix_UitstoterBekerUit);
rtIn(CLK := IO.Ix_UitstoterBekerIn);

// 2. Bewaken: de timer loopt alleen tijdens een slag
tonSlag(IN := (eState = magazijnStates.travel_out) OR (eState = magazijnStates.travel_in), PT := T#3S);

// 3. Statemachine bijwerken (met 4. outputs bij de transitie)
CASE eState OF

	magazijnStates.idle:
		// Wachten op start(); de transitie gebeurt in start()
		;

	magazijnStates.travel_out:
		// Wachten tot de uitstoter helemaal uit is
		IF rtUit.Q THEN
			IO.Qx_BekerUitstoten := FALSE;		// uitstoter weer terugsturen
			eState := magazijnStates.out;
		END_IF

	magazijnStates.out:
		// Beker is uitgestoten; de uitstoter is al teruggestuurd
		eState := magazijnStates.travel_in;

	magazijnStates.travel_in:
		// Wachten tot de uitstoter weer helemaal in is
		IF rtIn.Q THEN
			eState := magazijnStates.in;
		END_IF

	magazijnStates.in:
		// Cyclus klaar: terug naar de rusttoestand
		xKlaar := TRUE;
		eState := magazijnStates.idle;

	magazijnStates.error:
		// Storing: uitstoter blijft uit, wachten op reset()
		IO.Qx_BekerUitstoten := FALSE;
		xKlaar := FALSE;

END_CASE

// Time-out: duurt een slag te lang (geen lucht, kapotte eindschakelaar), dan storing
IF tonSlag.Q THEN
	IO.Qx_BekerUitstoten := FALSE;
	xKlaar := FALSE;
	eState := magazijnStates.error;
END_IF
