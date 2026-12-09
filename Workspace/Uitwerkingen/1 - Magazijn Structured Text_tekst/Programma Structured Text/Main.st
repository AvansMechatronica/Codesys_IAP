(*#### DECLARATIE ####*)
PROGRAM Main
VAR
	// Huidige toestand van het magazijn (begint in idle)
	eState	: magazijnStates := magazijnStates.idle;
	// Flankdetectie: alleen het moment van indrukken telt, niet het ingedrukt houden
	rtStart	: R_TRIG;
	rtReset	: R_TRIG;
	// Bewaking: een slag van de uitstoter mag niet langer dan 3 seconden duren
	tonSlag	: TON;
END_VAR
(*#### IMPLEMENTATIE ####*)
// ============================================================
// Opdracht 1 - Bekermagazijn in Structured Text
// Toestandsmachine met ENUM (magazijnStates) en CASE
// ============================================================

// --- Ingangen voorbewerken: flanken van de drukknoppen ---
rtStart(CLK := Ix_Startknop);
rtReset(CLK := Ix_Resetknop);

// --- Toestandsmachine ---
CASE eState OF

	magazijnStates.idle:
		// Klaar voor gebruik: groene lamp aan
		Qx_GroeneLamp := TRUE;
		IF rtStart.Q AND NOT Ix_MagazijnLeeg THEN
			// Er zijn bekers: uitstoter naar buiten sturen
			Qx_BekerUitstoten := TRUE;
			Qx_GroeneLamp := FALSE;
			eState := magazijnStates.travel_out;
		ELSIF rtStart.Q AND Ix_MagazijnLeeg THEN
			// Start terwijl het magazijn leeg is: storing
			Qx_RodeLamp := TRUE;
			Qx_GroeneLamp := FALSE;
			eState := magazijnStates.error;
		END_IF

	magazijnStates.travel_out:
		// Wachten tot de uitstoter helemaal uit is
		IF Ix_UitstoterBekerUit THEN
			Qx_BekerUitstoten := FALSE;		// uitstoter weer terugsturen
			eState := magazijnStates.out;
		END_IF

	magazijnStates.out:
		// Beker is uitgestoten; de uitstoter is al teruggestuurd
		eState := magazijnStates.travel_in;

	magazijnStates.travel_in:
		// Wachten tot de uitstoter weer helemaal in is
		IF Ix_UitstoterBekerIn THEN
			eState := magazijnStates.in;
		END_IF

	magazijnStates.in:
		// Cyclus klaar: terug naar de rusttoestand
		Qx_GroeneLamp := TRUE;
		eState := magazijnStates.idle;

	magazijnStates.error:
		// Storing: rode lamp aan, groene lamp en uitstoter uit
		Qx_RodeLamp := TRUE;
		Qx_GroeneLamp := FALSE;
		Qx_BekerUitstoten := FALSE;
		// Met de resetknop de storing opheffen
		IF rtReset.Q THEN
			Qx_RodeLamp := FALSE;
			Qx_GroeneLamp := TRUE;
			eState := magazijnStates.idle;
		END_IF

END_CASE

// --- Gele lamp: waarschuwing zolang het magazijn leeg is ---
Qx_GeleLamp := Ix_MagazijnLeeg;

// --- Time-out: duurt een slag van de uitstoter te lang, dan storing ---
tonSlag(IN := (eState = magazijnStates.travel_out) OR (eState = magazijnStates.travel_in), PT := T#3S);
IF tonSlag.Q THEN
	Qx_BekerUitstoten := FALSE;
	Qx_GroeneLamp := FALSE;
	Qx_RodeLamp := TRUE;
	eState := magazijnStates.error;
END_IF

// --- Noodstop: gaat voor alles, vanuit elke toestand ---
// (staat bewust NA de CASE, zodat geen enkele toestand hem kan overschrijven)
// Ix_Noodstop is actief-hoog: TRUE = noodstop ingedrukt
IF Ix_Noodstop THEN
	Qx_BekerUitstoten := FALSE;
	Qx_GroeneLamp := FALSE;
	Qx_RodeLamp := TRUE;
	eState := magazijnStates.error;
END_IF
