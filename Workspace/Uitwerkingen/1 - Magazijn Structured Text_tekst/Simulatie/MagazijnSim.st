(*#### DECLARATIE ####*)
PROGRAM MagazijnSim
VAR
	// Timer om uitstoten en intrekken te vertragen
	Fb_Pulse: BLINK;
	// Timer om intrekken te vertragen
	Fb_Trigger: F_TRIG;
	// Eerste keer om visualisatie te updaten
	Mx_FirstTime: BOOL := TRUE;
	// Afhandeling van het magazijn
	Me_MagState: MAGAZIJNDUT := MAGAZIJNDUT.INGETROKKEN;
END_VAR

(*#### IMPLEMENTATIE ####*)
//
// Common stuff.
//

IF (Mx_FirstTime) THEN
	SIM.Vw_MagBlokAantal := 8;
	SIM.Vx_MagBlokUit:= FALSE;
	
	Mx_FirstTime := FALSE;
END_IF

					
//
// Handle all pulse and trigger events.
//
Fb_Pulse(ENABLE:=TRUE,TIMELOW:=T#200MS, TIMEHIGH:=T#200MS);
Fb_Trigger(CLK:=Fb_Pulse.OUT);


//
// Only if no emergency active, start handling the simulation.
//
IF (SIM.Ix_MagazijnVullen) THEN
	Mx_FirstTime := TRUE;
	SIM.Ix_MagazijnVullen := FALSE;
	RETURN;
END_IF
	
//
// The pulse determines the speed of the cilinder to move in
// ore move out. The cilinder is only moved if the airpressure 
// is available.
//
IF (Fb_Trigger.Q AND SIM.Vx_MagLuchtDrukError) THEN
		
			
	CASE Me_MagState OF
		MAGAZIJNDUT.INGETROKKEN:
			IF (SIM.Vx_MagBlokUit) THEN
				SIM.Vw_MagBlokAantal := SIM.Vw_MagBlokAantal - 1;
			END_IF
		
			SIM.Vw_MagUitstoterBekerX := 1;
			SIM.Vw_MagBlok1X    	  := SIM.Vw_MagUitstoterBekerX;
			SIM.Vx_MagBlokUit         := FALSE;
	
			IF (Qx_BekerUitstoten) THEN
				Me_MagState := MAGAZIJNDUT.UITSTOTEN;
			END_IF

		MAGAZIJNDUT.INTREKKEN:
			SIM.Vw_MagUitstoterBekerX := SIM.Vw_MagUitstoterBekerX - 30;
			
			IF (SIM.Vw_MagUitstoterBekerX < 0) THEN 
				SIM.Vw_MagUitstoterBekerX := 0; 
			END_IF		
			
			IF (SIM.Vw_MagUitstoterBekerX = 0) THEN
				Me_MagState := MAGAZIJNDUT.INGETROKKEN;				
			END_IF		

			IF (Qx_BekerUitstoten) THEN
				Me_MagState := MAGAZIJNDUT.UITSTOTEN;
			END_IF	
	
		MAGAZIJNDUT.UITGESTOTEN:
			SIM.Vx_MagBlokUit         := SIM.Vx_MagBlok1;
						
			IF (NOT Qx_BekerUitstoten) THEN
				Me_MagState := MAGAZIJNDUT.INTREKKEN;
			END_IF	
		
		MAGAZIJNDUT.UITSTOTEN:
			SIM.Vw_MagUitstoterBekerX := SIM.Vw_MagUitstoterBekerX + 30;
			SIM.Vw_MagBlok1X    	  := SIM.Vw_MagUitstoterBekerX;			
		
			IF (SIM.Vw_MagUitstoterBekerX > 70) THEN
				Me_MagState := MAGAZIJNDUT.UITGESTOTEN;				
			END_IF		

			IF (NOT Qx_BekerUitstoten) THEN
				Me_MagState := MAGAZIJNDUT.INTREKKEN;
			END_IF	
		
	END_CASE

	GVL.Ix_UitstoterBekerIn  := (Me_MagState = MAGAZIJNDUT.INGETROKKEN) AND SIM.Vx_MagIsInError;
	GVL.Ix_UitstoterBekerUit := (Me_MagState = MAGAZIJNDUT.UITGESTOTEN) AND SIM.Vx_MagIsUitError;	
	GVL.Ix_MagazijnLeeg 	 := (SIM.Vw_MagBlokAantal <= 0) AND (Ix_UitstoterBekerIn);	
	
	SIM.Vx_MagBlok[8] := (SIM.Vw_MagBlokAantal >= 8);
	SIM.Vx_MagBlok[7] := (SIM.Vw_MagBlokAantal >= 7);
	SIM.Vx_MagBlok[6] := (SIM.Vw_MagBlokAantal >= 6);
	SIM.Vx_MagBlok[5] := (SIM.Vw_MagBlokAantal >= 5);		
	SIM.Vx_MagBlok[4] := (SIM.Vw_MagBlokAantal >= 4);
	SIM.Vx_MagBlok[3] := (SIM.Vw_MagBlokAantal >= 3);
	SIM.Vx_MagBlok[2] := (SIM.Vw_MagBlokAantal >= 2);
	SIM.Vx_MagBlok[1] := (SIM.Vw_MagBlokAantal >= 1);	
	
END_IF	




