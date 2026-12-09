(*#### DECLARATIE ####*)
// Datum : 17 december 2020, Auteur: Gerard Harkema
METHOD cycle
VAR

END_VAR
	

(*#### IMPLEMENTATIE ####*)
// TODO S3: neem de sorteergoot mee in x_Klaar (sorteerGoot.isKlaar()) en x_Error (sorteerGoot.isError())
x_Klaar := magazijn.isKlaar() 
	   AND overzetter.isKlaar();

x_Error := magazijn.isError()
	   OR overzetter.isError();
	   
	   
IF x_Error THEN
	eState := sorteerStationStates.error;
END_IF

IF IO.hmi.Ix_Startknop THEN
	x_Enable := TRUE;
END_IF
	  
IF NOT IO.hmi.Ix_Stopknop THEN
	x_Enable := FALSE;
END_IF

IF IO.hmi.Ix_ResetKnop THEN
	magazijn.reset();
	overzetter.reset();
	// TODO S4: reset ook de sorteergoot
	x_Enable := FALSE;
	eState := sorteerStationStates.wacht_op_klaar;
END_IF

IF IO.hmi.Ix_Noodstop THEN
	magazijn.noodstop();
	overzetter.noodstop();
	// TODO S5: zet ook de sorteergoot in noodstop
	eState := sorteerStationStates.error;
END_IF

IO.hmi.Qx_GroeneLamp	:= NOT x_Klaar;
IO.hmi.Qx_RodeLamp 	:= x_Error;

 
CASE eState OF
	sorteerStationStates.idle:
		eState := sorteerStationStates.wacht_op_klaar;
	sorteerStationStates.wacht_op_klaar:
		IF x_Klaar THEN
			eState := sorteerStationStates.wacht_enable;
		END_IF
	sorteerStationStates.wacht_enable:
		// TODO S6: ga ook naar service als een goot vol is (sorteerGoot.isGootVol())
		IF magazijn.isMagazijnLeeg() THEN
			IO.hmi.Qx_GeleLamp		:= TRUE;
			eState := sorteerStationStates.service;
		ELSE
			IF x_Enable THEN
				magazijn.start();
				eState := sorteerStationStates.product_uitgifte;
			END_IF
		END_IF
	sorteerStationStates.product_uitgifte:
		IF magazijn.isKlaar() THEN
			overzetter.start();
			eState := sorteerStationStates.product_overzetten;
		END_IF
	sorteerStationStates.product_overzetten:
		IF overzetter.isKlaar() THEN
			// TODO S7: start de sorteergoot (sorteerGoot.start()) en ga naar product_sorteren
			//          in plaats van direct terug naar wacht_enable
			eState := sorteerStationStates.wacht_enable;
		END_IF
	sorteerStationStates.product_sorteren:
		// TODO S8: wacht tot de sorteergoot klaar is (sorteerGoot.isKlaar()), dan terug naar wacht_enable
		;
	sorteerStationStates.service:
		IF IO.hmi.Ix_Startknop THEN
			// TODO S9: de goten zijn geleegd: zet de tellers terug met sorteerGoot.productTellerReset()
			IO.hmi.Qx_GeleLamp		:= FALSE;
			eState := sorteerStationStates.wacht_enable;
		END_IF
END_CASE;


magazijn.cycle();
overzetter.cycle();
// TODO S10: laat ook de sorteergoot elke cyclus zijn cycle() uitvoeren
