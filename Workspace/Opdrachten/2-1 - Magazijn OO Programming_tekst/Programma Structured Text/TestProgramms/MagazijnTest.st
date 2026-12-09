(*#### DECLARATIE ####*)
// Datum : 17 december 2020, Auteur: Gerard Harkema
PROGRAM MagazijnTest
VAR
	xInitialaized				: BOOL := FALSE;
	
	magazijn: MagazijnClass;
	
	// TODO 2: declareer io : magazijnIO; voor de referenties naar de GVL
	
END_VAR

(*#### IMPLEMENTATIE ####*)
IF NOT xInitialaized THEN

	// Forse Persluct aanwezig
	gvl.Ix_PersluchtAanwezig := TRUE;
	
	// TODO 3: koppel io met REF= aan GVL.Ix_MagazijnLeeg, GVL.Ix_UitstoterBekerIn,
	//                      GVL.Ix_UitstoterBekerUit en GVL.Qx_BekerUitstoten
	// TODO 4: geef het object zijn I/O met magazijn.initialize(IORef := io);
	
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
