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
// TODO 8: roep rtUit en rtIn aan met IO.Ix_UitstoterBekerUit en IO.Ix_UitstoterBekerIn

// 2. Bewaken: de timer loopt alleen tijdens een slag
// TODO 9: roep tonSlag aan: IN alleen TRUE in travel_out of travel_in, PT := T#3S

// 3. Statemachine bijwerken (met 4. outputs bij de transitie)
(*  <-- TODO 1: dit commentaar weghalen zodra magazijnStates bestaat
CASE eState OF

	magazijnStates.idle:
		// Wachten op start(); de transitie gebeurt in start()
		;

	magazijnStates.travel_out:
		// TODO 10: bij een flank van de eindschakelaar uit (rtUit.Q): uitstoter terugsturen, naar out
		;

	magazijnStates.out:
		// TODO 11: de beker is uitgestoten: direct door naar travel_in
		;

	magazijnStates.travel_in:
		// TODO 12: bij een flank van de eindschakelaar in (rtIn.Q): naar in
		;

	magazijnStates.in:
		// TODO 13: cyclus klaar: xKlaar := TRUE en terug naar idle
		;

	magazijnStates.error:
		// TODO 14: storing: uitstoter blijft uit, xKlaar := FALSE (wachten op reset())
		;

END_CASE
*)

// TODO 15: time-out (tonSlag.Q): uitstoter uit, xKlaar := FALSE, naar error
