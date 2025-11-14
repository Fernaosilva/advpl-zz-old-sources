#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

// FIX para envio das pré-faturas que estejam como atualizadas, mas que tiveram erro na atualização
Function GFEFIX14()
	GFEConout("INFO","Iniciando Processo...")
	
	// Seleciona as pré-faturas que que estão atualizadas no financeiro e com obs diferente de "sucesso"
	dbSelectArea("GWJ")
	GWJ->(dbSetOrder(1))
	GWJ->(dbSeek(xFilial("GWJ")))
	While !(GWJ->(Eof()))
		GFEConout("INFO","Processando pré-fatura - " + GWJ->GWJ_NRPF)
		If At("SUCESSO",GWJ->GWJ_MOTFIN) == 0 .And. GWJ->GWJ_SITFIN == "4"
			GFEConout("ERROR","Pré-fatura com situação incorreta!")
			dbSelectArea("GW6")
			dbSetOrder(1)
			If dbSeek(xFilial("GW6")+GWJ->GWJ_EMIFAT+GWJ->GWJ_SERFAT+GWJ->GWJ_NRFAT+DTOS(GWJ->GWJ_DTEMFA)) .And. GW6->GW6_SITFIN == "4"
				GFEConout("INFO","Pré-fatura com situação não alterada, pois a fatura vinculada já está atualizada no financeiro!")
				GWJ->(DbSkip())			
			Else
				GFEConout("INFO","Pré-fatura com situação alterada para pendente")
				RecLock("GWJ",.F.)
					GWJ->GWJ_SITFIN := "2"
					GWJ->GWJ_DTFIN  := dDataBase
				MsUnLock("GWJ")
				GWJ->(DbSkip())
			EndIf
		Else
			GFEConout("INFO",'Pré-fatura com situação correta')
			GWJ->(DbSkip())
		EndIF
	EndDo	
	
	GFEConout("INFO","Finalizado Processo")
Return