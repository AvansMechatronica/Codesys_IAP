(*#### DECLARATIE ####*)
// Datum : 17 december 2020, Auteur: Gerard Harkema
PROGRAM MagazijnTest
VAR
	xInitialaized				: BOOL := FALSE;
	
	// I/O van het magazijn: referenties naar de GVL
	io		: magazijnIO;
	magazijn: MagazijnClass;
	
END_VAR

(*#### IMPLEMENTATIE ####*)
IF NOT xInitialaized THEN

	// Forse Persluct aanwezig
	gvl.Ix_PersluchtAanwezig := TRUE;
	
	// I/O koppelen via referenties
	io.Ix_MagazijnLeeg		REF= GVL.Ix_MagazijnLeeg;
	io.Ix_UitstoterBekerIn	REF= GVL.Ix_UitstoterBekerIn;
	io.Ix_UitstoterBekerUit	REF= GVL.Ix_UitstoterBekerUit;
	io.Qx_BekerUitstoten	REF= GVL.Qx_BekerUitstoten;
	magazijn.initialize(IORef := io);
	
	xInitialaized	:= TRUE;
END_IF

IF Ix_Startknop THEN
	magazijn.start();
	Ix_Startknop := FALSE;
END_IF

IF Ix_Resetknop THEN
	magazijn.reset();
END_IF

IF Ix_Noodstop THEN
	magazijn.noodstop();
END_IF

Qx_GroeneLamp := magazijn.isKlaar();
Qx_RodeLamp := magazijn.isError();
Qx_GeleLamp := magazijn.isMagazijnLeeg();
 
magazijn.cycle();
