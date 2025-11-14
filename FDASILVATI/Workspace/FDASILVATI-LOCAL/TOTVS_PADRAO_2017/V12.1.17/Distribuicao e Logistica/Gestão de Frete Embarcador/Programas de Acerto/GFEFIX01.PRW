#INCLUDE "PROTHEUS.CH" 

//Programa de correção para informar a ocorrência do Cálculo de Frete.

Function GFEFIX01()
	
	Local cTpCalc := ""
	Local cMsg    := ""
	
	If !GFEUFIXCAD("GFEFIX01", {"U_GFE11507"}, @cMsg)
		Help( ,, 'HELP',, cMsg, 1, 0)
		Return
	EndIf
	
	dbSelectArea("GWD")
	GWD->( dbSetOrder(1) )     
	GWD->( dbGoTop() )
	
	While !GWD->( Eof() )
		
		cTpCalc := ""
		
		dbSelectArea("GU5")
		GU5->( dbSetOrder(1) )
		If GU5->( dbSeek(xFilial("GU5") + GWD->GWD_CDTIPO) )
			
			If GU5->GU5_EVENTO <> "1"
				dbSelectArea("GWD")
				GWD->( dbSkip() )
				Loop
			EndIf
			
			cTpCalc := GU5->GU5_TPCALC
			
		EndIf
		
		dbSelectArea("GWL")
		GWL->( dbSetOrder(1) )
		If GWL->( dbSeek(xFilial("GWL") + GWD->GWD_NROCO) )
			
			dbSelectArea("GWH")
			GWH->( dbSetOrder(2) )
			GWH->( dbSeek(xFilial("GWH") + GWL->GWL_TPDC + GWL->GWL_EMITDC + GWL->GWL_SERDC + GWL->GWL_NRDC) )
				     
			While !GWH->( Eof() ) .And. GWH->GWH_CDTPDC == GWL->GWL_TPDC .And. GWH->GWH_EMISDC == GWL->GWL_EMITDC .And. ;
				  GWH->GWH_SERDC == GWL->GWL_SERDC .And. GWH->GWH_NRDC == GWL->GWL_NRDC
			
				dbSelectArea("GWF")
				GWF->( dbSetOrder(1) )
				If GWF->( dbSeek(xFilial("GWF") + GWH->GWH_NRCALC) )
					
					If cTpCalc == "1" .And. GWF->GWF_TPCALC == "4" .Or. ;
					   cTpCalc == "2" .And. GWF->GWF_TPCALC == "5" .Or. ;
					   cTpCalc == "3" .And. GWF->GWF_TPCALC == "7"
						
						RecLock("GWF", .F.)
							GWF->GWF_NROCO := GWD->GWD_NROCO
						MsUnlock("GWF")
						
						Exit
						
					EndIf 
					
				EndIf
				
				dbSelectArea("GWH")
				GWH->( dbSkip() )
			EndDo
			
		EndIf
		
		dbSelectArea("GWD")
		GWD->( dbSkip() )		
	EndDo

	GFEUFIXATU("GFEFIX01")
Return
