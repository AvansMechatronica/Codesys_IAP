(*#### DECLARATIE ####*)
METHOD initialize
// Koppelt de I/O van dit object via referenties (eenmalig aanroepen bij opstarten)
VAR_INPUT
	IORef	: magazijnIO;
END_VAR

(*#### IMPLEMENTATIE ####*)
// Kopieert de referenties: IO wijst daarna naar dezelfde GVL-variabelen als IORef
IO := IORef;
xGekoppeld := __ISVALIDREF(IO.Ix_MagazijnLeeg)
		AND __ISVALIDREF(IO.Ix_UitstoterBekerIn)
		AND __ISVALIDREF(IO.Ix_UitstoterBekerUit)
		AND __ISVALIDREF(IO.Qx_BekerUitstoten);

IF xGekoppeld THEN
	IO.Qx_BekerUitstoten := FALSE;
	eState := magazijnStates.idle;
	xKlaar := TRUE;
ELSE
	eState := magazijnStates.error;
	xKlaar := FALSE;
END_IF
