#INCLUDE "PROTHEUS.CH"

/*-----------------------

Função para preencher os campos de Transportador,
Ação DF e Ação DC na tabela de Ocorrência de Frete.

-----------------------*/

Function GFEFIX02()

	Local nTrecho
	Local cMsg  := ""
	
	If !GFEUFIXCAD("GFEFIX02", {"U_GFE11532"}, @cMsg)
		Help( ,, 'HELP',, cMsg, 1, 0)
		Return
	EndIf
	
	dbSelectArea("GWD")
	GWD->( dbSetOrder(1) )
	GWD->( dbGoTop() )
	
	While !GWD->( Eof() )
		
		If !Empty(GWD->GWD_CDTRP) .And. !Empty(GWD->GWD_ACAODC) .And. !Empty(GWD->GWD_ACAODF)
			dbSelectArea("GWD")
			GWD->( dbSkip() )
			Loop
		EndIf
		
		dbSelectArea("GWL")
		GWL->( dbSetOrder(1) )
		If GWL->( MSSeek(GWD->GWD_FILIAL + GWD->GWD_NROCO) )
			
			nTrecho := 0
			
			dbSelectArea("GWU")
			GWU->( dbSetOrder(1) )
			GWU->( MSSeek(GWL->GWL_FILDC + GWL->GWL_TPDC + GWL->GWL_EMITDC + GWL->GWL_SERDC + GWL->GWL_NRDC) )
			While !GWU->( Eof() ) .And. GWU->GWU_FILIAL == GWL->GWL_FILDC .And. GWU->GWU_CDTPDC == GWL->GWL_TPDC .And. ;
				  GWU->GWU_EMISDC == GWL->GWL_EMITDC .And. GWU->GWU_SERDC == GWL->GWL_SERDC .And. GWU->GWU_NRDC == GWL->GWL_NRDC
				
				nTrecho := RecNo()
				
				dbSelectArea("GWU")
				GWU->( dbSkip() )
			EndDo
			
			If nTrecho != 0
			
				GWU->( dbGoTo(nTrecho) )
				
				dbSelectArea("GU5")
				GU5->( dbSetOrder(1) )
				If GU5->( dbSeek(xFilial("GU5") + GWD->GWD_CDTIPO) )
					
					RecLock("GWD", .F.)
						If Empty(GWD->GWD_CDTRP) 
							GWD->GWD_CDTRP  := GWU->GWU_CDTRP
						EndIf
						
						If Empty(GWD->GWD_ACAODC)
							GWD->GWD_ACAODC := GU5->GU5_CANCDC
						EndIf
						
						If Empty(GWD->GWD_ACAODF)
							GWD->GWD_ACAODF := GU5->GU5_ACAODF
						EndIf
					GWD->( MSUnlock() )
					
				EndIf
			
			EndIf
		
		EndIf
		
		dbSelectArea("GWD")
		GWD->( dbSkip() )
	EndDo  
	
	GFEUFIXATU("GFEFIX02")
	
Return
