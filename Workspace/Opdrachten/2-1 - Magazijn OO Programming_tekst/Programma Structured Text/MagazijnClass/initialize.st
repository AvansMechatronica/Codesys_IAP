(*#### DECLARATIE ####*)
METHOD initialize
// Koppelt de I/O van dit object via referenties (eenmalig aanroepen bij opstarten)
VAR_INPUT
	IORef	: magazijnIO;
END_VAR

(*#### IMPLEMENTATIE ####*)
// TODO 5: kopieer de referenties uit IORef naar het attribuut IO (IO := IORef;)
// TODO 6: controleer met __ISVALIDREF() of alle vier de referenties geldig zijn
//                     en onthoud dat in xGekoppeld
// TODO 7: geldig: uitstoter uit, naar idle, xKlaar := TRUE.
//                     Niet geldig: naar error, xKlaar := FALSE.
