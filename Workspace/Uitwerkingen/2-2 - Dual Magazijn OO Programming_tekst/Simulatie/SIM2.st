(*#### DECLARATIE ####*)
{attribute 'qualified_only'}
// Simulatievariabelen van magazijn 2 (zelfde betekenis als in SIM)
VAR_GLOBAL
	// Magazijn opnieuw vullen (simulatie)
	Ix_MagazijnVullen 	: BOOL;
	// Visualisatie X positie van de uitstoter
	Vw_MagUitstoterBekerX: INT := 30;
	// Visualisatie invisible blok uitgestoten
	Vx_MagBlokUit: BOOL := TRUE;
	// Visualisatie invisible blok 1
	Vx_MagBlok1: BOOL := TRUE;
	// Visualisatie invisible blokken
	Vx_MagBlok: ARRAY[1..8] OF BOOL;
	// Aantal blokken in het magazijn
	Vw_MagBlokAantal: INT := 4;
	// Simulatie onthoudt dat een blok maar 1x wordt uitgestoten
	Vw_MagBlok1X: INT := 0;
	// Simulatie error. Inverse logica.
	Vx_MagLuchtDrukError: BOOL := TRUE;
	// Simulatie error. Inverse logica.
	Vx_MagIsInError: BOOL := TRUE;
	// Simulatie error. Inverse logica.
	Vx_MagIsUitError: BOOL := TRUE;
END_VAR

