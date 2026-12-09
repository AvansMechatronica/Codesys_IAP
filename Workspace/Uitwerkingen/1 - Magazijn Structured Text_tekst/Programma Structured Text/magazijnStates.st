(*#### DECLARATIE ####*)
{attribute 'qualified_only'}
{attribute 'strict'}
// Toestanden van het bekermagazijn (zie statediagram les 1)
TYPE magazijnStates :
(
	idle := 0,		// wacht op startknop, groene lamp aan
	in,				// uitstoter is weer ingetrokken
	travel_out,		// uitstoter beweegt naar buiten
	out,			// uitstoter is uitgeschoven, beker is uitgestoten
	travel_in,		// uitstoter beweegt terug naar binnen
	error			// storing: rode lamp aan, wacht op resetknop
);
END_TYPE

