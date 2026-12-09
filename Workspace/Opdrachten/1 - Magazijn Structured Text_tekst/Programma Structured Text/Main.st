(*#### DECLARATIE ####*)
// ============================================================
// Opdracht 1 - Bekermagazijn in Structured Text
// Toestandsmachine met ENUM (magazijnStates) en CASE, volgens het statediagram.
// Wijzig niets in de map Simulatie: jouw code komt in Main.
// TODO 1: schrijf eerst je testspecificatie (minimaal 6 testgevallen):
//         start, magazijn leeg, start bij leeg magazijn, reset, noodstop, opnieuw vullen.
// TODO 2: maak in de map 'Programma Structured Text' een DUT (ENUM) magazijnStates aan
//         met de toestanden uit het statediagram: idle, in, travel_out, out, travel_in, error.
//         Haal daarna het commentaar weg rond eState hieronder en rond de CASE.
// ============================================================
PROGRAM Main
VAR
	// Huidige toestand van het magazijn (begint in idle)
	// eState	: magazijnStates := magazijnStates.idle;
	// Flankdetectie: alleen het moment van indrukken telt, niet het ingedrukt houden
	rtStart	: R_TRIG;
	rtReset	: R_TRIG;
	// Bewaking: een slag van de uitstoter mag niet langer dan 3 seconden duren
	tonSlag	: TON;
END_VAR

(*#### IMPLEMENTATIE ####*)
// --- Ingangen voorbewerken: flanken van de drukknoppen ---
// TODO 3: roep rtStart en rtReset elke cyclus aan met Ix_Startknop en Ix_Resetknop


// --- Toestandsmachine ---
(*  <-- TODO 2: dit commentaar weghalen zodra magazijnStates bestaat
CASE eState OF

	magazijnStates.idle:
		// TODO 4: klaar voor gebruik: groene lamp aan.
		//         Start (rtStart.Q) en magazijn NIET leeg: uitstoter naar buiten, groen uit, naar travel_out.
		//         Start en magazijn leeg: rood aan, groen uit, naar error.
		;

	magazijnStates.travel_out:
		// TODO 5: wacht tot de uitstoter helemaal uit is (Ix_UitstoterBekerUit),
		//         stuur dan de uitstoter terug en ga naar out.
		;

	magazijnStates.out:
		// TODO 6: de beker is uitgestoten: ga direct door naar travel_in.
		;

	magazijnStates.travel_in:
		// TODO 7: wacht tot de uitstoter weer helemaal in is (Ix_UitstoterBekerIn), ga dan naar in.
		;

	magazijnStates.in:
		// TODO 8: cyclus klaar: groene lamp aan, terug naar idle.
		;

	magazijnStates.error:
		// TODO 9: storing: rode lamp aan, groene lamp en uitstoter uit.
		//         Met de resetknop (rtReset.Q): rood uit, groen aan, terug naar idle.
		;

END_CASE
*)

// --- Gele lamp: waarschuwing zolang het magazijn leeg is ---
// TODO 10: gele lamp aan zolang het magazijn leeg is


// --- Time-out: duurt een slag van de uitstoter te lang, dan storing ---
// TODO 11: laat tonSlag alleen lopen in travel_out of travel_in (PT := T#3S).
//          Bij tonSlag.Q: uitstoter uit, groen uit, rood aan, naar error.
//          Test dit met de foutknoppen in de simulatie (Luchtdruk, Is In, Is Uit).


// --- Noodstop: gaat voor alles, vanuit elke toestand ---
// (staat bewust NA de CASE, zodat geen enkele toestand hem kan overschrijven)
// Ix_Noodstop is actief-hoog: TRUE = noodstop ingedrukt
// TODO 12: bij noodstop: uitstoter uit, groen uit, rood aan, naar error.

