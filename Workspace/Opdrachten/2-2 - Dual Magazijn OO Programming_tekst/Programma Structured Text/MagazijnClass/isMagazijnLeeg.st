(*#### DECLARATIE ####*)
METHOD isMagazijnLeeg : BOOL
// TRUE als er geen bekers meer in het magazijn zitten
VAR_INPUT
END_VAR

(*#### IMPLEMENTATIE ####*)
IF xGekoppeld THEN
	isMagazijnLeeg := IO.Ix_MagazijnLeeg;
ELSE
	isMagazijnLeeg := FALSE;
END_IF
