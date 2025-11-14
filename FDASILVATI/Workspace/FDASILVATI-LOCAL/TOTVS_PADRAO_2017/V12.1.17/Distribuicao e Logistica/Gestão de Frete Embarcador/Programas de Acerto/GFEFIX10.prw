#INCLUDE 'PROTHEUS.CH'

Function GFEFIX10()
	
	If MsgYesNo( "Este programa de acerto tem por Objetivo ajustar o 1º Trecho do Documento de Carga, ajustando o Campo de código do transportador (GWU_CDTRP) para que fique igual ao Código do Transportador do Romaneio (GWN_CDTRP)" + CRLF + CRLF + "Deseja continuar?", "Frete Embarcador - Programa de Acerto - GFEFIX10")
		dbSelectArea("GW1")
		dbSetOrder(1)
		dbGoTop()
		While !GW1->( Eof() )
			
			dbSelectArea("GWU")
			dbSetOrder(1)
			If dbSeek(GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC+"01")
				
				dbSelectArea("GWN")
				dbSetOrder(1)
				If dbSeek(GW1->GW1_FILIAL+GW1->GW1_NRROM)
					RecLock("GWU", .F.)
						GWU->GWU_CDTRP := GWN->GWN_CDTRP
					MsUnlock("GWU")
				EndIf
			EndIf
		GW1->( dbSkip() )
		EndDo
		
		GW1->( dbCloseArea() )
		GWU->( dbCloseArea() )
		GWN->( dbCloseArea() )		
		
		Help( ,, 'HELP',, "Processo finalizado.", 1, 0)	
	
	EndIf

Return

