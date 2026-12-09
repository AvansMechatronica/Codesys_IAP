(*#### DECLARATIE ####*)
// Datum : 17 december 2020, Auteur: Gerard Harkema
METHOD initialize
VAR_INPUT
	IORef 							:REFERENCE TO 	sorteerGootIO;
END_VAR

(*#### IMPLEMENTATIE ####*)
// TODO 1: koppel het attribuut IO met REF= aan IORef
// TODO 2: geef de deelobjecten hun eigen I/O uit IO: meetstation, uitvoerGoot1, uitvoerGoot2 en uitvoerGoot3
//         (roep van elk object initialize() aan)
// TODO 3: zet de sorteergoot klaar voor de eerste beker: eState := sorteerStates.wacht_op_start
