(*#### DECLARATIE ####*)
// Datum : 17 december 2020, Auteur: Gerard Harkema
// Uitwerking les 2: het bekermagazijn als klasse (zie klassediagram MagazijnClass)
FUNCTION_BLOCK MagazijnClass
VAR
	// I/O van dit magazijn, gekoppeld via referenties in initialize()
	IO				: magazijnIO;
	// Huidige toestand van het statediagram uit les 1
	eState			: magazijnStates := magazijnStates.idle;
	// Klaar voor een nieuwe start (groene lamp)
	xKlaar			: BOOL := FALSE;
	// TRUE zodra initialize() is aangeroepen: pas dan zijn de referenties geldig
	xGekoppeld		: BOOL := FALSE;
	// Flankdetectie van de eindschakelaars
	rtUit			: R_TRIG;
	rtIn			: R_TRIG;
	// Bewaking: een slag van de uitstoter mag niet langer dan 3 seconden duren
	tonSlag			: TON;
END_VAR

(*#### IMPLEMENTATIE ####*)
// Het gedrag zit in de methodes. Roep magazijn.cycle() elke PLC-cyclus aan.
