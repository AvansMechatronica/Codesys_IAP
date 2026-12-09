(*#### DECLARATIE ####*)
// Datum : 17 december 2020, Auteur: Gerard Harkema
METHOD start : BOOL
VAR_INPUT
END_VAR

(*#### IMPLEMENTATIE ####*)
// TODO 4: guard: alleen starten vanuit wacht_op_start. Anders: stopper en band uit,
//         naar error, start := TRUE (mislukt) en RETURN
// TODO 5: stopper uit (Qx_StopperUit) en transportband aan (Qx_MotorAfvoerAan), naar stopper_uit
