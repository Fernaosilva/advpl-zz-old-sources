#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

Function GFEFIX15()
	Local cArqExp := "C:\tmp\GFEFIX15.TXT"
	Local nHdlArq := FCreate(cArqExp,0)
	Local cTexto
	
	If nHdlArq == -1
		GFEConout("ERROR", "Erro na criação do arquivo!")
	EndIf
	
	GFEConout("INFO", "Iniciando Processo...")
	
	dbSelectArea("GWJ")
	GWJ->(dbSetOrder(1))
	GWJ->(dbSeek(xFilial("GWJ")))
	While !(GWJ->(Eof()))
		dbSelectArea("GW6")
		dbSetOrder(1)
		If dbSeek(xFilial("GW6")+GWJ->GWJ_EMIFAT+GWJ->GWJ_SERFAT+GWJ->GWJ_NRFAT+DTOS(GWJ->GWJ_DTEMFA)) .And. GW6->GW6_SITFIN == "4"
			cTexto := TRIM(GWJ->GWJ_FILIAL) + ";" + TRIM(GWJ->GWJ_CDTRP) + ";" + TRIM(GWJ->GWJ_NRPF) + ";" + TRIM(GW6->GW6_NRFAT)
			FWrite(nHdlArq,cTexto + CRLF)
			GWJ->(DbSkip())			
		Else
			GWJ->(DbSkip())
		EndIf
	EndDo
	
	FClose(nHdlArq)
	GFEConout("INFO", "Finalizando Processo...")
Return