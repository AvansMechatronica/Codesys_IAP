(*#### DECLARATIE ####*)
// Datum : 17 december 2020, Auteur: Gerard Harkema
// Opdracht les 2: het bekermagazijn als klasse (zie klassediagram MagazijnClass)
// Zet het gedrag uit Main van les 1 over naar de methodes van deze klasse.
// TODO 1: maak in de map 'Programma Structured Text' een DUT (ENUM) magazijnStates aan met de
//         toestanden uit het statediagram van les 1: idle, in, travel_out, out, travel_in, error.
//         Haal daarna het commentaar weg rond eState hieronder en rond de CASE in cycle().
FUNCTION_BLOCK MagazijnClass
VAR
	// I/O van dit magazijn, gekoppeld via referenties in initialize()
	IO				: magazijnIO;
	// Huidige toestand van het statediagram uit les 1
	// eState			: magazijnStates := magazijnStates.idle;	// <-- TODO 1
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
