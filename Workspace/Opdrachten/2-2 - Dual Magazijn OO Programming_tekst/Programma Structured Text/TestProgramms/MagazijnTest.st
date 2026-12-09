(*#### DECLARATIE ####*)
// Datum : 17 december 2020, Auteur: Gerard Harkema
// Opdracht Dual magazijn: twee objecten van dezelfde klasse MagazijnClass, elk met hun eigen I/O.
// MagazijnClass is af en verander je NIET. Jij schrijft in dit programma:
//   - het koppelen van de I/O aan de twee objecten (via referenties en initialize())
//   - het samenwerken: na één druk op start om de beurt een beker uit magazijn 1 en
//     magazijn 2 stoten, tot beide magazijnen leeg zijn
//   - de gezamenlijke bediening en signalering
// De I/O van magazijn 2 staat in de GVL met een 2 erachter (Ix_MagazijnLeeg2, Qx_BekerUitstoten2, ...).
PROGRAM MagazijnTest
VAR
	xInitialaized	: BOOL := FALSE;
	
	// De twee objecten van de klasse MagazijnClass
	magazijn1		: MagazijnClass;
	magazijn2		: MagazijnClass;
	
	// TODO 1: declareer voor elk magazijn een variabele van het type magazijnIO (bijv. io1 en io2)
	
	// TODO 5: declareer hier de variabelen die je nodig hebt voor de samenwerking, bijvoorbeeld:
	//         - of de magazijnen automatisch worden leeggemaakt
	//         - welk magazijn aan de beurt is
	//         - een TON voor een korte pauze (T#1S) tussen twee bekers
END_VAR

(*#### IMPLEMENTATIE ####*)
// ============================================================
// Initialiseren (eenmalig bij opstarten)
// ============================================================
IF NOT xInitialaized THEN

	// Forse Persluct aanwezig
	gvl.Ix_PersluchtAanwezig := TRUE;
	
	// TODO 2: koppel de I/O van magazijn 1 met REF= aan de GVL-variabelen
	//         Ix_MagazijnLeeg, Ix_UitstoterBekerIn, Ix_UitstoterBekerUit en Qx_BekerUitstoten
	
	// TODO 3: koppel de I/O van magazijn 2 met REF= aan de GVL-variabelen met een 2 erachter
	
	// TODO 4: geef elk object zijn eigen I/O met initialize(IORef := ...)
	
	xInitialaized	:= TRUE;
END_IF

// ============================================================
// Bediening (één set knoppen voor beide magazijnen)
// ============================================================
IF Ix_Startknop THEN
	// TODO 6: start het leegmaken, maar alleen als geen van beide magazijnen in storing staat
	
	Ix_Startknop := FALSE;
END_IF

// TODO 7: stopknop (verbreekcontact: FALSE = ingedrukt) stopt het leegmaken;
//         de lopende slag mag nog worden afgemaakt

// TODO 8: resetknop reset beide magazijnen en stopt het leegmaken

// TODO 9: noodstop zet beide magazijnen in noodstop en stopt het leegmaken

// ============================================================
// Samenwerking: om de beurt uitstoten tot beide magazijnen leeg zijn
// ============================================================
// TODO 10: - stop het leegmaken bij een storing in een van beide magazijnen
//          - start pas een nieuwe beker als beide magazijnen klaar zijn (isKlaar)
//            en de pauze voorbij is
//          - start het magazijn dat aan de beurt is; is dat magazijn leeg, neem dan het andere
//          - wissel de beurt alleen als start() gelukt is (start() geeft TRUE bij mislukken)
//          - zijn beide magazijnen leeg, dan is het leegmaken klaar

// ============================================================
// Signalering (één set lampen voor beide magazijnen)
// ============================================================
// TODO 11: Qx_GroeneLamp: beide magazijnen klaar en er wordt niet leeggemaakt
//          Qx_RodeLamp  : storing in een van beide magazijnen
//          Qx_GeleLamp  : een van beide magazijnen is leeg

// ============================================================
// Elke PLC-cyclus: beide objecten hun statemachine laten uitvoeren
// ============================================================
magazijn1.cycle();
magazijn2.cycle();
