(*#### DECLARATIE ####*)
// Datum : 17 december 2020, Auteur: Gerard Harkema
// Dual magazijn: twee objecten van dezelfde klasse, elk met hun eigen I/O.
// Na één druk op start worden beide magazijnen leeggemaakt: om de beurt een beker
// uit magazijn 1 en magazijn 2, tot beide leeg zijn. Bediening en signalering zijn gezamenlijk.
PROGRAM MagazijnTest
VAR
	xInitialaized				: BOOL := FALSE;
	
	// I/O van de magazijnen: referenties naar de GVL
	io1			: magazijnIO;
	io2			: magazijnIO;
	magazijn1	: MagazijnClass;
	magazijn2	: MagazijnClass;
	
	// TRUE zolang de magazijnen automatisch worden leeggemaakt
	xLeegmaken	: BOOL := FALSE;
	// FALSE = magazijn 1 is aan de beurt, TRUE = magazijn 2
	xBeurt2		: BOOL := FALSE;
	// Welk magazijn deze keer start
	xKies2		: BOOL;
	xMislukt	: BOOL;
	// Korte pauze tussen twee bekers, zodat de leeg-melding van de simulatie is bijgewerkt
	tonPauze	: TON;
END_VAR

(*#### IMPLEMENTATIE ####*)
IF NOT xInitialaized THEN

	// Forse Persluct aanwezig
	gvl.Ix_PersluchtAanwezig := TRUE;
	
	// I/O magazijn 1 koppelen via referenties
	io1.Ix_MagazijnLeeg			REF= GVL.Ix_MagazijnLeeg;
	io1.Ix_UitstoterBekerIn		REF= GVL.Ix_UitstoterBekerIn;
	io1.Ix_UitstoterBekerUit	REF= GVL.Ix_UitstoterBekerUit;
	io1.Qx_BekerUitstoten		REF= GVL.Qx_BekerUitstoten;
	magazijn1.initialize(IORef := io1);
	
	// I/O magazijn 2 koppelen via referenties
	io2.Ix_MagazijnLeeg			REF= GVL.Ix_MagazijnLeeg2;
	io2.Ix_UitstoterBekerIn		REF= GVL.Ix_UitstoterBekerIn2;
	io2.Ix_UitstoterBekerUit	REF= GVL.Ix_UitstoterBekerUit2;
	io2.Qx_BekerUitstoten		REF= GVL.Qx_BekerUitstoten2;
	magazijn2.initialize(IORef := io2);
	
	xInitialaized	:= TRUE;
END_IF

// --- Bediening ---
IF Ix_Startknop THEN
	IF NOT magazijn1.isError() AND NOT magazijn2.isError() THEN
		xLeegmaken := TRUE;
	END_IF
	Ix_Startknop := FALSE;
END_IF

// Stopknop is een verbreekcontact: FALSE = ingedrukt. De lopende slag wordt nog afgemaakt.
IF NOT Ix_Stopknop THEN
	xLeegmaken := FALSE;
END_IF

IF Ix_Resetknop THEN
	xLeegmaken := FALSE;
	magazijn1.reset();
	magazijn2.reset();
END_IF

IF Ix_Noodstop THEN
	xLeegmaken := FALSE;
	magazijn1.noodstop();
	magazijn2.noodstop();
END_IF

// Een storing in een van beide magazijnen stopt het leegmaken
IF magazijn1.isError() OR magazijn2.isError() THEN
	xLeegmaken := FALSE;
END_IF

// --- Om de beurt uitstoten tot beide magazijnen leeg zijn ---
// Pas een nieuwe beker als beide magazijnen klaar zijn en de pauze voorbij is
tonPauze(IN := xLeegmaken AND magazijn1.isKlaar() AND magazijn2.isKlaar(), PT := T#1S);

IF tonPauze.Q THEN
	IF magazijn1.isMagazijnLeeg() AND magazijn2.isMagazijnLeeg() THEN
		// Klaar: beide magazijnen zijn leeg
		xLeegmaken := FALSE;
	ELSE
		// Is het magazijn dat aan de beurt is leeg, neem dan het andere
		xKies2 := xBeurt2;
		IF xKies2 AND magazijn2.isMagazijnLeeg() THEN
			xKies2 := FALSE;
		ELSIF NOT xKies2 AND magazijn1.isMagazijnLeeg() THEN
			xKies2 := TRUE;
		END_IF
		
		IF xKies2 THEN
			xMislukt := magazijn2.start();
		ELSE
			xMislukt := magazijn1.start();
		END_IF
		
		// Gelukt: de volgende keer is het andere magazijn aan de beurt
		IF NOT xMislukt THEN
			xBeurt2 := NOT xKies2;
		END_IF
	END_IF
END_IF

// --- Signalering (gezamenlijk) ---
// Groen: beide magazijnen klaar en er wordt niet leeggemaakt
Qx_GroeneLamp := magazijn1.isKlaar() AND magazijn2.isKlaar() AND NOT xLeegmaken;
// Rood: storing in een van beide magazijnen
Qx_RodeLamp := magazijn1.isError() OR magazijn2.isError();
// Geel: een van beide magazijnen is leeg
Qx_GeleLamp := magazijn1.isMagazijnLeeg() OR magazijn2.isMagazijnLeeg();
 
magazijn1.cycle();
magazijn2.cycle();
