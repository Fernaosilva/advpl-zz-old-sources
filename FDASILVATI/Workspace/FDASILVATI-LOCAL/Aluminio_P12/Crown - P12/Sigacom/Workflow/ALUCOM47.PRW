#Include "rwmake.ch"
#include "protheus.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUCOM47 ³ Autor ³ Felipe Geraldo - MRC  ³ Data ³ 09/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Workflow etapa da Nota Fiscal.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ponto de entrada padrao.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACOM - PROJETO A009/13 SEA - CHAMADO 275364             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado³ Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe      ³09/09/13³279428 ³Verifica parametro p/ enviar emails 	  ³±±
±±³Geraldo     ³        ³       ³de aviso a solicitante, comprador e      ³±±
±±³            ³        ³       ³aprovador							      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM47(nOp,_lEnvSoli,_lEnvComp)

Local aArea	    := GetArea()
Local aAreaSF1	:= SF1->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSC1	:= SC1->(GetArea())
Local aAreaSC7	:= SC7->(GetArea())
Local cOp	    := Alltrim(Str(nOp))

If cOp $ "1#2"
	//Felipe Geraldo - 09/09/13 - Passa parametros se envia email aos solicitantes e compradores
	MsgRun("Processando Workflow. Aguarde...","",{|| CursorWait(), U_COM47PRO(nOp,_lEnvSoli,_lEnvComp) ,CursorArrow()})
EndIf

RestArea(aAreaSF1)
RestArea(aAreaSD1)
RestArea(aAreaSC1)
RestArea(aAreaSC7)
RestArea(aArea)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM46PRO ³ Autor ³ Felipe Geraldo        ³ Data ³ 07/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicia o processo e envia email p/ solicitante e comprador ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM47PRO(nOp,_lEnvSoli,_lEnvComp)

Local cChave	:= SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
Local lAmbOfic  := IIF(Alltrim(Upper(GetEnvServer())) $ Alltrim(Upper(GetNewPar("CE_AMBOFWF",""))),.T.,.F.)
Local aDestSol	:= {}
Local aDestComp	:= {}
Local lContinua := .F.
Local lTipoPC	:= .F.
Local cDestSol	:= ""
Local cDestComp	:= ""
Local cDest		:= ""
Local cTitulo
Local cMsg
Local cCompl
Local nTipo
Local cAlias
Local cAssunto
Local cProcWF	
Local cWFMailID
Local cURL	
Local cCodProc
Local cProcID
Local nI

cProcWF		:= SF1->F1_A_WFID
cWFMailID	:= SF1->F1_A_MID
cURL        := Alltrim(GetNewPar(IIF(lAmbOfic,"CE_URLPROD","CE_URLTEST"),""))

DbSelectArea("SC7")
SC7->(DbSetOrder(1))

DbSelectArea("SC1")
SC1->(DbSetOrder(1))

DbSelectArea("SD1")
SD1->(DbSetOrder(1))
SD1->(DbSeek(cChave))

While !SD1->(EOF()) .And. SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == cChave
	If !Empty(Alltrim(SD1->D1_PEDIDO)) .And. SD1->D1_TIPO == "N"
		lContinua := .T.
		
		If SC7->(Dbseek(xFilial("SC7")+SD1->D1_PEDIDO))
			If SC7->C7_TIPO == 1
				lTipoPC := .T.
			EndIf			
		EndIf		
	EndIf

	SD1->(DbSkip())
End

If lContinua

	SD1->(DbGoTop())
	SD1->(DbSeek(cChave))

	If lTipoPC
		cCodProc := "100001"
	Else
		cCodproc := "100002"
	EndIf

	If nOp == 1
		cTitulo := "Inclusão de Nota Fiscal"
		cCompl	:= "inclusão de Nota Fiscal feita em " + DTOC(Date()) + " as " + Time()
		cMsg	:= "Foi incluída por " + Alltrim(UsrFullName(__cUserID)) + " a nota fiscal abaixo."
		cAssunto := "Inclusão de Nota Fiscal " + Alltrim(SF1->F1_SERIE) + "/" + Alltrim(SF1->F1_DOC)
		oProcess := TWFProcess():New(cCodProc,"Inclusão de Nota Fiscal")
		oProcess:NewTask("Inclusão Nota Fiscal","\Workflow\html\ZCOMW10.HTML")
		oProcess:Track(IIF(lTipoPC,"100046","100026"),"NF " + Alltrim(SF1->F1_SERIE) + "/" + Alltrim(SF1->F1_DOC) + "/" + Alltrim(SF1->F1_FORNECE) + "/" + Alltrim(SF1->F1_LOJA) + " incluída")
	Else
		cTitulo := "Exclusão de Nota Fiscal"
		cCompl	:= "exclusão de Nota Fiscal feita em " + DTOC(Date()) + " as " + Time()	
		cMsg	:= "Foi excluída por " + Alltrim(UsrFullName(__cUserID)) + " a nota fiscal abaixo."
		cAssunto := "Exclusão de Nota Fiscal " + Alltrim(SF1->F1_SERIE) + "/" + Alltrim(SF1->F1_DOC)
		oProcess := TWFProcess():New(cCodProc,"Exclusão de Nota Fiscal",cWFMailID)			
		U_COM44PRO(@oProcess)
		oProcess:NewTask("Exclusão Nota Fiscal","\Workflow\html\ZCOMW10.HTML")
		oProcess:Track(IIF(lTipoPC,"100047","100027"),"NF " + Alltrim(SF1->F1_SERIE) + "/" + Alltrim(SF1->F1_DOC) + "/" + Alltrim(SF1->F1_FORNECE) + "/" + Alltrim(SF1->F1_LOJA) + " excluída")
	EndIf

	oHtml := oProcess:oHtml
	oHtml:ValByName("HTML_TITULO","Nota Fiscal")
	oHtml:ValByName("NF_DATE",GravaData(Date(),.T.,5))
	oHtml:ValByName("NF_TIME",Time())
	oHtml:ValByName("NF_CHAVE",SF1->F1_FILIAL+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_SERIE+SF1->F1_DOC)
	oHtml:ValByName("NF_CODPROC",cCodProc)
	oHtml:ValByName("NF_IDUSR",__cUserID)
	oHtml:ValByName("NF_TITULO",cTitulo)
	oHtml:ValByName("NF_INFO",cMsg)
	oHtml:ValByName("NF_FILIAL",SF1->F1_FILIAL + " - " + Alltrim(SM0->M0_FILIAL))
	oHtml:ValByName("NF_SERIE",Alltrim(SF1->F1_SERIE))
	oHtml:ValByName("NF_NUM",Alltrim(SF1->F1_DOC))
	oHtml:ValByName("NF_ESPECIE",Alltrim(SF1->F1_ESPECIE) + " - " + Alltrim(Posicione("SX5",1,xFilial("SX5")+"42"+SF1->F1_ESPECIE,"X5_DESCRI")))
	oHtml:ValByName("NF_EMISSAO",GravaData(SF1->F1_EMISSAO,.T.,5))
	oHtml:ValByName("NF_DT_ENT",GravaData(SF1->F1_DTDIGIT,.T.,5))
	oHtml:ValByName("NF_FORNECEDOR",SF1->F1_FORNECE + "/" + SF1->F1_LOJA + " - " + Alltrim(Posicione("SA2",1,xFilial("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA,"A2_NOME")))
	oHtml:ValByName("NF_FORMA_PGTO",Alltrim(SF1->F1_COND) + " - " + Alltrim(Posicione("SE4",1,xFilial("SE4")+SF1->F1_COND,"E4_DESCRI")))
	oHtml:ValByName("NF_PROCID",oProcess:fProcessID)
	oHtml:ValByName("NF_TP_OP",cCompl)

	If !lAmbOfic
		oHtml:ValByName("MSG_TESTE","ATENÇÃO! Processo executado em ambiente de testes. Não tem valor oficial.")
	EndIf

	While !SD1->(EOF()) .And. SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == cChave
		AADD(oHtml:ValByName("NF_ITEM.ITEM"),SD1->D1_ITEM)
		AADD(oHtml:ValByName("NF_ITEM.PRODUTO"),Alltrim(SD1->D1_COD))
		AADD(oHtml:ValByName("NF_ITEM.DESC"),Alltrim(SD1->D1_CDESCRI))
		AADD(oHtml:ValByName("NF_ITEM.QTDE"),Alltrim(Transform(SD1->D1_QUANT,X3Picture("D1_QUANT"))))
		AADD(oHtml:ValByName("NF_ITEM.PR_UNIT"),Alltrim(Transform(SD1->D1_VUNIT,X3Picture("D1_VUNIT"))))
		AADD(oHtml:ValByName("NF_ITEM.PR_TOTAL"),Alltrim(Transform(SD1->D1_TOTAL,X3Picture("D1_TOTAL"))))
		AADD(oHtml:ValByName("NF_ITEM.PC_AE"),SD1->D1_PEDIDO)
		AADD(oHtml:ValByName("NF_ITEM.IT_PC_AE"),SD1->D1_ITEMPC)
		
		If !Empty(Alltrim(SD1->D1_PEDIDO)) .And. SC7->(Dbseek(xFilial("SC7")+SD1->D1_PEDIDO+SD1->D1_ITEMPC))
			AADD(oHtml:ValByName("NF_ITEM.PRAZO_ENT"),GravaData(SC7->C7_DATPRF,.T.,5))
			AADD(oHtml:ValByName("NF_ITEM.SC_CP"),SC7->C7_NUMSC)
			AADD(oHtml:ValByName("NF_ITEM.IT_SC_PC"),SC7->C7_ITEMSC)
		
			If SC7->C7_TIPO == 1
				If SC1->(DbSeek(xFilial("SC1")+SC7->C7_NUMSC+SC7->C7_ITEMSC))
					If aScan(aDestSol,Alltrim(UsrRetMail(SC1->C1_USER))) == 0
						AADD(aDestSol,Alltrim(UsrRetMail(SC1->C1_USER)))
					EndIf
				EndIf
			EndIf
			
			If aScan(aDestComp,Alltrim(UsrRetMail(U_COM44RID(SC7->C7_COMPRAD)))) == 0
				AADD(aDestComp,Alltrim(UsrRetMail(U_COM44RID(SC7->C7_COMPRAD))))
			EndIf
		Else
			AADD(oHtml:ValByName("NF_ITEM.PRAZO_ENT"),"")
			AADD(oHtml:ValByName("NF_ITEM.SC_CP"),"")
			AADD(oHtml:ValByName("NF_ITEM.IT_SC_PC"),"")		
		EndIf
		
		SD1->(DbSkip())
	End

	oHtml:ValByName("NF_VLR_MERC",Alltrim(Transform(MaFisRet(,"NF_VALMERC"),X3Picture("D1_TOTAL"))))
	oHtml:ValByName("NF_FRETE",Alltrim(Transform(MaFisRet(,"NF_FRETE"),X3Picture("D1_TOTAL"))))
	oHtml:ValByName("NF_DESC",Alltrim(Transform(MaFisRet(,"NF_DESCONTO"),X3Picture("D1_VALDESC"))))
	oHtml:ValByName("NF_SEG",Alltrim(Transform(MaFisRet(,"NF_SEGURO"),X3Picture("D1_TOTAL"))))
	oHtml:ValByName("NF_DESP",Alltrim(Transform(MaFisRet(,"NF_DESPESA"),X3Picture("D1_TOTAL"))))
	oHtml:ValByName("NF_VLR_BRUTO",Alltrim(Transform(MaFisRet(,"NF_TOTAL"),X3Picture("F1_VALBRUT"))))

	oProcess:cSubject := cAssunto
	
	//Felipe Geraldo - 09/09/13 - Verifica se envia email aos solicitantes
	If _lEnvSoli
		For nI := 1 to Len(aDestSol)
			cDestSol := aDestSol[nI] + ";"
		Next
	EndIf
	
	//Felipe Geraldo - 09/09/13 - Verifica se envia email aos compradores
	If _lEnvComp
		For nI := 1 to Len(aDestComp)
			cDestComp := aDestComp[nI] + ";"
		Next
	EndIf

	If lAmbOfic
		If lTipoPC
			If _lEnvSoli
				If Empty(cDestSol)
					Alert("Solicitante(s) sem e-mail cadastrado. Não será enviado e-mail para o(s) solicitante(s).")
					oProcess:Track("100015","Solicitante(s) sem e-mail. Não foi enviado e-mail para o(s) solicitante(s)")
				Else
					cDest := cDestSol
				EndIf
			EndIf
		EndIf
		If _lEnvComp
			If Empty(cDestComp)
				Alert("Comprador(es) sem e-mail cadastrado. Não será enviado e-mail para o(s) comprador(es).")
				oProcess:Track(IIF(lTipoPC,"100013","100004"),"Comprador(es) sem e-mail. Não foi enviado e-mail para o(s) comprador(es)")
			Else
				cDest += cDestComp
			EndIf
		EndIf
		oProcess:cTo := cDest
		oProcess:Track(IIF(lTipoPC,"100024","100005"),"Aviso NF enviado para: " + cDest)
	Else
		cDest := ""
		If lTipoPC
			If _lEnvSoli
				If Empty(cDestSol)
					cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX03","X5_DESCRI")))
				Else
					cDest := cDestSol
				EndIf
			EndIf
		EndIf
		If _lEnvComp
			If Empty(cDestComp)
				cDest += Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"Z504","X5_DESCRI")))
			Else
				cDest += cDestComp
			EndIf
		EndIf
		oProcess:cTo := cDest
		oProcess:Track(IIF(lTipoPC,"100024","100005"),"Aviso NF enviado para: " + cDest)
	EndIf

	cMailID := oProcess:Start()
	cProcID := oProcess:fProcessID

	RecLock("SF1",.F.)
	SF1->F1_A_WFID 	:= cProcID
	SF1->F1_A_MID	:= cMailID
	SF1->(MsUnLock())
	
	SD1->(DbGoTop())
	SD1->(DbSeek(cChave))
	While !SD1->(EOF()) .And. SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == cChave
		If !Empty(Alltrim(SD1->D1_PEDIDO)) .And. SC7->(Dbseek(xFilial("SC7")+SD1->D1_PEDIDO+SD1->D1_ITEMPC))		

			If SC7->C7_TIPO == 1
				If !Empty(Alltrim(SC7->C7_A_MID))
					If nOp == 1
						oProcess := TWFProcess():New("100001","Inclusão de NF",SC7->C7_A_MID)
						U_COM44PRO(@oProcess)
						oProcess:Track("100048","Incluída NF " + Alltrim(SD1->D1_SERIE) + "/" + Alltrim(SD1->D1_DOC) + "/" + Alltrim(SD1->D1_ITEM) + " para PC " + SD1->D1_PEDIDO + "/" + SD1->D1_ITEMPC)
					Else
						oProcess := TWFProcess():New("100001","Exclusão de NF",SC7->C7_A_MID)
						U_COM44PRO(@oProcess)
						oProcess:Track("100048","Excluída NF " + Alltrim(SD1->D1_SERIE) + "/" + Alltrim(SD1->D1_DOC) + "/" + Alltrim(SD1->D1_ITEM) + " para PC " + SD1->D1_PEDIDO + "/" + SD1->D1_ITEMPC)
					EndIf
				EndIf
			Else
				If !Empty(Alltrim(SC7->C7_A_MID))
					If nOp == 1
						oProcess := TWFProcess():New("100002","Inclusão de NF",SC7->C7_A_MID)
						U_COM44PRO(@oProcess)
						oProcess:Track("100028","Incluída NF " + Alltrim(SD1->D1_SERIE) + "/" + Alltrim(SD1->D1_DOC) + "/" + Alltrim(SD1->D1_ITEM) + " para AE " + SD1->D1_PEDIDO + "/" + SD1->D1_ITEMPC)
					Else
						oProcess := TWFProcess():New("100002","Exclusão de NF",SC7->C7_A_MID)
						U_COM44PRO(@oProcess)
						oProcess:Track("100028","Excluída NF " + Alltrim(SD1->D1_SERIE) + "/" + Alltrim(SD1->D1_DOC) + "/" + Alltrim(SD1->D1_ITEM) + " para AE " + SD1->D1_PEDIDO + "/" + SD1->D1_ITEMPC)
					EndIf
				EndIf			
			EndIf
		EndIf
		
		SD1->(DbSkip())
	End

EndIf
	
UsrFullName(__cUserID)

WFSendMail({cEmpAnt,cFilAnt})

Return()