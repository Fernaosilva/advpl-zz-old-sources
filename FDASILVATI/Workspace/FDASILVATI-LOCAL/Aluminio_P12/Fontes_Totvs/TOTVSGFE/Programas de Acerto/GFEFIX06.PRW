#INCLUDE "PROTHEUS.CH"

Function GFEFIX06()
	
	Local aAreaGWM
	Local cChave
	Local lCampoDc:= ValGWM_DTEMDC()
	
	MSgInfo("Este programa de acerto não se aplica para esta versão do Protheus.")
	Return
			
	dbSelectArea("GWM")
	GWM->( dbSetOrder(2) )
	GWM->( dbGoTop() )
	
	If lCampoDc
		dbSelectArea("GW1")
		GW1->(dbSetOrder(1))
	EndIf
	
	While !GWM->( Eof() )
		
		If lCampoDc .And. Empty(GWM->GWM_DTEMDC)
			If GW1->( dbSeek(GWM->GWM_FILIAL+GWM->GWM_CDTPDC+GWM->GWM_EMISDC+GWM->GWM_SERDC+GWM->GWM_NRDC))
				RecLock("GWM", .F.)
					GWM->GWM_DTEMDC := GW1->GW1_DTEMIS
				GWM->( MsUnlock() )
			EndIf
		EndIf
		
		If Empty(GWM->GWM_CDTRP)
			
			Do Case
				
				Case GWM->GWM_TPDOC == "1"
					
					dbSelectArea("GWF")
					GWF->( dbSetOrder(1) )
					If GWF->( dbSeek(GWM->GWM_FILIAL + GWM->GWM_NRDOC ) )
						
						aAreaGWM := GWM->( GetArea() )
						
						cChave := GWM->GWM_FILIAL + GWM->GWM_TPDOC + Space(TamSX3("GWM_CDESP")[1]) + GWF->GWF_TRANSP + ;
								  Space(TamSX3("GWM_SERDOC")[1]) + PadR(GWF->GWF_NRCALC, TamSX3("GWM_NRDOC")[1]) + DToS(GWF->GWF_DTCRIA)
						
						dbSelectArea("GWM")
						GWM->( dbSetOrder(1) )
						If !GWM->( dbSeek(cChave) )
						    
							RestArea(aAreaGWM)
							
							RecLock("GWM", .F.)
								
								GWM->GWM_CDTRP := GWF->GWF_TRANSP
								
							GWM->( MsUnlock() )
						
						Else
							
							RestArea(aAreaGWM)
							
							RecLock("GWM", .F.)
								
								dbDelete()
								
							GWM->( MsUnlock() )
						
						EndIf
						
						RestArea(aAreaGWM)
						
					EndIf
					
				Case GWM->GWM_TPDOC == "2"
					
					// Documento de Frete já salva o GWM_CDTRP com o GW3_EMISDF
					
				Case GWM->GWM_TPDOC == "3"
					
					dbSelectArea("GW2")
					GW2->( dbSetOrder(1) )
					If GW2->( dbSeek(GWM->GWM_FILIAL + GWM->GWM_NRDOC) )
						
						aAreaGWM := GWM->( GetArea() )
						
						cChave := GWM->GWM_FILIAL + GWM->GWM_TPDOC + Space(TamSX3("GWM_CDESP")[1]) + GW2->GW2_CDPROP + ;
								  Space(TamSX3("GWM_SERDOC")[1]) + PadR(GW2->GW2_NRCONT, TamSX3("GWM_NRDOC")[1]) + DToS(GW2->GW2_DTCRIA)
						
						dbSelectArea("GWM")
						GWM->( dbSetOrder(1) )
						If !GWM->( dbSeek(cChave) )
							
							RestArea(aAreaGWM)
							
							RecLock("GWM", .F.)
								
								GWM->GWM_CDTRP := GW2->GW2_CDPROP
								
							GWM->( MsUnlock() )
						
						Else
							
							RestArea(aAreaGWM)
							
							RecLock("GWM", .F.)
								
								dbDelete()
								
							GWM->( MsUnlock() )
							
						EndIf
						
						RestArea(aAreaGWM)
						
					EndIf
					
			EndCase
		
		EndIf
		
		GWM->( dbSkip() )

		
	EndDo
	
	GFEUFIXATU("GFEFIX06")
	
Return
