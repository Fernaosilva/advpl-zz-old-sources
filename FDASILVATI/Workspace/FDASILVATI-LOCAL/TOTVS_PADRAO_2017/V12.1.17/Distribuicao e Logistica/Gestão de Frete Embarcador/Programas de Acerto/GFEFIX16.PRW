#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

Function GFEFIX16()
	GFEConout("INFO","Iniciando Processo...")
	
	dbSelectArea("GWJ")
	GWJ->(dbSetOrder(1))
	GWJ->(dbSeek(xFilial("GWJ")))
	While !(GWJ->(Eof()))
		GFEConout("INFO","Processando pré-fatura - " + GWJ->GWJ_NRPF)
		If DTOS(GWJ->GWJ_DTFIN) == "20150303"
			dbSelectArea("GWF")
			GWF->(dbSetOrder(3))
			If dbSeek(xFilial("GWJ")+GWJ->GWJ_NRPF)
				dbSelectArea("GWH")
				GWH->(dbSetOrder(1))
				If dbSeek(xFilial("GWH")+GWF->GWF_NRCALC)
					dbSelectArea("GW4")
					GW4->(dbSetOrder(2))
					If dbSeek(xFilial("GW4")+GWH->GWH_EMISDC+GWH->GWH_SERDC+GWH->GWH_NRDC+GWH->GWH_CDTPDC)
						dbSelectArea("GW3")
						GW3->(dbSetOrder(1))
						If dbSeek(xFilial("GW3")+GW4->GW4_CDESP+GW4->GW4_EMISDF+GW4->GW4_SERDF+GW4->GW4_NRDF+DTOS(GW4->GW4_DTEMIS))
							dbSelectArea("GW6")
							GW6->(dbSetOrder(1))
							If dbSeek(xFilial("GW6")+GW3->GW3_EMIFAT+GW3->GW3_SERFAT+GW3->GW3_NRFAT+DTOS(GW3->GW3_DTEMFA)) .And. GW6->GW6_SITFIN == "4"
								GFEConout("INFO","Pré-fatura com situação alterada para pendente desatualização")
								RecLock("GWJ",.F.)
									GWJ->GWJ_SITFIN := "5"
									GWJ->GWJ_DTFIN  := dDataBase
								MsUnLock("GWJ")
								GWJ->(DbSkip())
							Else
								GWJ->(DbSkip())
							EndIf
						Else
							GWJ->(DbSkip())
						EndIf
					Else	
						GWJ->(DbSkip())
					EndIf
				Else
					GWJ->(DbSkip())
				EndIf
			Else
				GWJ->(DbSkip())
			EndIf
		Else
			GWJ->(dbSkip())
		EndIf
	EndDo
	
	GFEConout("INFO","Finalizando Processo...")
Return