(*#### DECLARATIE ####*)
METHOD noodstop
// Zet het magazijn direct in een veilige toestand
VAR_INPUT
END_VAR

(*#### IMPLEMENTATIE ####*)
// Vanuit elke toestand: uitstoter uit en naar error
IF xGekoppeld THEN
	IO.Qx_BekerUitstoten := FALSE;
END_IF
xKlaar := FALSE;
eState := magazijnStates.error;
