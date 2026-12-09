(*#### DECLARATIE ####*)
METHOD start : BOOL
// Start het uitstoten van een beker. Geeft TRUE terug als starten mislukt
VAR_INPUT
END_VAR

(*#### IMPLEMENTATIE ####*)
// TODO 16: guard: niet gekoppeld of niet in idle? Dan start := TRUE (mislukt) en RETURN
// TODO 17: guard: magazijn leeg (isMagazijnLeeg())? Dan naar error, start := TRUE en RETURN
// TODO 18: anders: xKlaar := FALSE, uitstoter naar buiten, naar travel_out, start := FALSE (gelukt)
// Afspraak: start() zet alleen eState en de uitstoter; al het andere gebeurt in cycle().
