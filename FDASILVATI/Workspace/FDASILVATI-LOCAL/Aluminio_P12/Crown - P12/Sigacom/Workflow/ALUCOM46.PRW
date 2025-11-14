#Include "rwmake.ch"
#include "protheus.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUCOM46 ³ Autor ³ Felipe Geraldo - MRC  ³ Data ³ 07/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Workflow etapa da Divergencia.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACOM - PROJETO A009/13 SEA - CHAMADO 275364             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Chave (C7_FILIAL + C7_NUM)					      ³±±
±±³          ³ ExpC2 - Grupo de Aprovacao 					  			  ³±±
±±³          ³ ExpN3 - Tp Operacao (3=Inclusao/4=Alteracao/5=Exclusao)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador    ³ Data   ³Chamado³ Motivo da Alteracao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³02/09/13³ 275364³ Inclusao do link no email do timeout ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³10/09/13³ 279428³Verifica parametros p/ enviar emails  ³±±
±±³			      ³        ³       ³de aviso a solicitante, comprador e   ³±±
±±³			      ³        ³       ³aprovador							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³17/09/13³ 280061³Tratamento de aprovador x fornecedor  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³30/04/14³ 296131³Projeto A026/13. Otimização do fluxo  ³±±
±±³               ³        ³       ³de divergencias. para divergencia 8   ³±±
±±³               ³        ³       ³alterar o vencimento do título.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³07/05/14³ 296131³Projeto A026/13. Otimização do fluxo  ³±±
±±³               ³        ³       ³de divergencias. para divergencia 2   ³±±
±±³               ³        ³       ³cria um titulo de NDF.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³05/06/14³Chamado 296131. Projeto A026/13. Otimização do³±±
±±³               ³        ³fluxo de divergencias. Ajuste para apresentar ³±±
±±³               ³        ³o valor da NDF a ser gerada.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³10/07/14³Chamado 301935. Projeto SEA II. Considerar    ³±±
±±³               ³        ³Hierarquia na definicao do proximo aprovador. ³±±
±±³               ³        ³Envio WF para o aprovador N2 qdo o titulo     ³±±
±±³               ³        ³possuir mais de uma divergencia pendente.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano Guedes ³23/08/14³Chamado 294070. Informar tipo de moeda        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³17/11/14³ALTERADO VALOR A SER GRAVADO NO TITULO GERADO ³±±
±±³               ³        ³PELA DIVREGENCIA, CH:  308170                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³02/12/14³Chamado 309826. No momento da aprovação N1 p/ ³±±
±±³               ³        ³N2, precisa identificar se o aprovador N1 da  ³±±
±±³               ³        ³divergencia é a mesma pessoa que aprovou N2   ³±±
±±³               ³        ³no pedido de compra, se for o aprovador N2 da ³±±
±±³               ³        ³divergencia sera o superior do aprovador N1   ³±±
±±³               ³        ³que esta aprovando a divergencia.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³11/02/15³315190³Adaptacao da rotina para reenvio de WF ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)   ³14/07/15³326129³PROJETO A002/15 RECUSA SOLUCAO DIVERG  ³±±
±±³               ³		   ³      ³Adiciona botao para recusar solucao    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³22/12/15³336501³Definição do aprovador substituto.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³22/06/16³339907³Não envia WF para N1 quando for título ³±±
±±³               ³        ³      ³Manual ou compra simplificada.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³29/06/16³incluido qual a moeda da divergencia para     ³±±
±±³               ³        ³envio do workflow, Chamado: 348882            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³22/12/16³Chamado 353527. Correção da divergencia quando³±±
±±³               ³        ³o aprovador do PC aprovou por substituição.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EDUARDO SOUZA  ³15/01/18³Chamado 373372. Correcao error.log na exclusao³±±
±±³               ³        ³de documento de entrada.                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges    ³18/01/18³ Chamado:362811 Protheus 12. Adaptação para   ³±±
±±³			      ³        ³ nova regra de alçada.                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM46(nOp,cUsrApr,cNivel,lAproSup,cUsrSub,cCodApr)

	Local cOp := Alltrim(Str(nOp))

	/*
	1=DIVERGENCIA GERADA
	2=DIVERGENCIA ALTERADA
	3=DIVERGENCIA EXCLUIDA
	4=DIVERGENCIA SOLUCIONADA
	5=DIVERGENCIA APROVADA
	*/

	If cOp $ "1#2#3#4#5#6"
		MsgRun("Processando Workflow. Aguarde...","",{|| CursorWait(), U_COM46PRO(nOp,cUsrApr,cNivel,.F.,lAproSup,cUsrSub,cCodApr),CursorArrow()})
	EndIf

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM46PRO ³ Autor ³ Felipe Geraldo        ³ Data ³ 07/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicia o processo e dispara o email p/ o comprador/solicit ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Andre (MRC)    ³10/05/17³364041 ³Ajustado parametro lFinanc para       ³±±
±±³			      ³        ³       ³contemplar divergencia por Devolucao  ³±±
±±³			      ³        ³       ³de Cliente ARMC						  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM46PRO(nOp,cUsrApr,cNivel,lWF,lAproSup,cUsrSub,cCodApr)

	Local aArea	:= GetArea()
	Local aAreaSZD	:= SZD->(GetArea())
	Local aAreaSA2	:= SA2->(GetArea())
	Local aAreaSB1	:= SB1->(GetArea())
	Local aAreaSF1	:= SF1->(GetArea())
	Local aAreaSD1	:= SD1->(GetArea())
	Local aAreaSC1	:= SC1->(GetArea())
	Local aAreaSC7	:= SC7->(GetArea())
	Local aAreaWF3	:= WF3->(Getarea())

	//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
	//Adicionado Divergencia B
	Local lFinanc	:= IIF( SZD->ZD_DIVERG $ "3#6#B", .T., .F.)

	Local lAmbOfic  := IIF(Alltrim(Upper(GetEnvServer())) $ Alltrim(Upper(GetNewPar("CE_AMBOFWF",""))),.T.,.F.)
	Local lSemPC    := IIF(Empty(SZD->ZD_PEDIDO),.T.,.F.)
	Local lDivSoluc := IIF(!Empty(SZD->ZD_SOLUCAO),.T.,.F.)
	Local cDest		:= ""
	Local cChave	:= ""
	Local cCodProc	:= "100003"
	Local _lEnvSoli := GetNewPar("CE_PARWF03",.T.)
	Local _lEnvComp := GetNewPar("CE_PARWF04",.T.)
	Local _lEnvApro := GetNewPar("CE_PARWF05",.T.)
	Local lComp
	Local cTitulo
	Local cMsg
	Local cCompl
	Local cAssunto
	Local cProcWF
	Local cWFMailID
	Local cURL
	Local cProcID
	Local cMailID
	Local cIdent
	Local cProcNF

	If lWF
		Set Century On
	EndIf

	Default cUsrApr		:= ""
	Default cNivel		:= ""
	Default lWF 		:= .F.
	Default lAproSup	:= .F.
	Default	cUsrSub		:= ""
	Default cCodApr		:= ""

	If lFinanc
		cChave := SZD->ZD_FILIAL+SZD->ZD_NUM+SZD->ZD_SERIE+SZD->ZD_PARCELA+SZD->ZD_TIPO+SZD->ZD_FORNECE+SZD->ZD_LOJA
		cIdent := SZD->ZD_DIVERG + "-" + Capital(Alltrim(Posicione("SX5",1,xFilial("SX5")+"Z8" + SZD->ZD_DIVERG ,"X5_DESCRI"))) + " | " + Alltrim(SZD->ZD_SERIE) + "/" + Alltrim(SZD->ZD_NUM) +;
		"/" + Alltrim(SZD->ZD_PARCELA) + "/" + Alltrim(SZD->ZD_TIPO) + "/" + Alltrim(SZD->ZD_FORNECE) + "/" + Alltrim(SZD->ZD_LOJA)
	Else
		cChave := SZD->ZD_FILIAL+SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_ITEMNF+SZD->ZD_DIVERG
		cIdent := SZD->ZD_DIVERG + "-" + Capital(Alltrim(Posicione("SX5",1,xFilial("SX5")+"Z8" + SZD->ZD_DIVERG ,"X5_DESCRI"))) + " | " + Alltrim(SZD->ZD_SERIE) + "/" + Alltrim(SZD->ZD_NUM) +;
		"/" + Alltrim(SZD->ZD_TIPO) + "/" + Alltrim(SZD->ZD_ITEMNF) + "/" + Alltrim(SZD->ZD_FORNECE) + "/" + Alltrim(SZD->ZD_LOJA)
	EndIf

	cProcWF		:= SZD->ZD_A_WFID
	cWFMailID	:= SZD->ZD_A_MID
	cURL        := Alltrim(GetNewPar(IIF(lAmbOfic,"CE_URLPROD","CE_URLTEST"),""))

	If !Empty(Alltrim(cProcWF))
		U_COM44ENC( cCodProc , cProcWF)
	EndIf

	If !lFinanc

		If !lSemPC
			DbSelectArea("SC7")
			SC7->(dbSetOrder(1))
			SC7->(DbSeek(xFilial("SC7")+SZD->ZD_PEDIDO+SZD->ZD_ITEMPC))
		EndIf

		DbSelectArea("SA2")
		SA2->(DbSetOrder(1))
		SA2->(DbSeek(xFilial("SA2")+SZD->ZD_FORNECE+SZD->ZD_LOJA))

		DbSelectArea("SB1")
		SB1->(DbSetOrder(1))
		SB1->(DbSeek(xFilial("SB1")+SZD->ZD_PRODUTO))

		DbSelectArea("SD1")
		SD1->(DbSetOrder(1))
		SD1->(DbSeek(xFilial("SD1")+SZD->ZD_NUM+SZD->ZD_SERIE+SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_PRODUTO+SZD->ZD_ITEMNF))

		DbSelectArea("SF1")
		SF1->(DbSetOrder(1))
		SF1->(DbSeek(xFilial("SF1")+SZD->ZD_NUM+SZD->ZD_SERIE+SZD->ZD_FORNECE+SZD->ZD_LOJA))

		DbSelectArea("SC1")
		SC1->(DbSetOrder(1))
		If !lSemPC
			SC1->(DbSeek(xFilial("SC1")+SC7->C7_NUMSC+SC7->C7_ITEMSC))
		EndIf

	EndIf

	lComp := lSemPC //IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),.T.,.F.)

	If nOp == 1
		cTitulo := "Inclusão de Divergência"
		cCompl	:= "inclusão de divergência feita em " + DTOC(Date()) + " as " + Time()
		cMsg	:= "Foi incluída por " + Alltrim(UsrFullName(__cUserID)) + " a divergência abaixo."
		cAssunto := "Inclusão de Divergência do tipo " + cIdent
		oProcess := TWFProcess():New(cCodProc,"Inclusão de Divergância")
		oProcess:NewTask("Inclusão de Divergência",IIF(lFinanc,"\Workflow\html\ZCOMW12.HTML","\Workflow\html\ZCOMW11.HTML"))
		oProcess:Track("100001","Divergência tipo " + cIdent + " incluída")
	ElseIf nOp == 2
		cTitulo := "Alteração de Divergência"
		cCompl	:= "alteração de divergência feita em " + DTOC(Date()) + " as " + Time()
		cMsg	:= "Foi alterada por " + Alltrim(UsrFullName(__cUserID)) + " a divergência abaixo."
		cAssunto := "Alteração de Divergência do tipo " + cIdent
		oProcess := TWFProcess():New(cCodProc,"Alteração de Divergância",cWFMailID)
		U_COM44PRO(@oProcess)
		oProcess:NewTask("Alteração de Divergência",IIF(lFinanc,"\Workflow\html\ZCOMW12.HTML","\Workflow\html\ZCOMW11.HTML"))
		oProcess:Track("100005","Divergência tipo " + cIdent + " alterada")
	ElseIf nOp == 3
		cTitulo := "Exclusão de Divergência"
		cCompl	:= "exclusão de divergência feita em " + DTOC(Date()) + " as " + Time()
		cMsg	:= "Foi excluída por " + Alltrim(UsrFullName(__cUserID)) + " a divergência abaixo."
		cAssunto := "Exclusão de Divergência do tipo " + cIdent
		oProcess := TWFProcess():New(cCodProc,"Exclusão de Divergância",cWFMailID)
		U_COM44PRO(@oProcess)
		oProcess:NewTask("Exclusão de Divergência",IIF(lFinanc,"\Workflow\html\ZCOMW12.HTML","\Workflow\html\ZCOMW11.HTML"))
		oProcess:Track("100006","Divergência tipo " + cIdent + " excluída")
	ElseIf nOp == 4
		cTitulo := "Inclusão de Solução para Divergência"
		cCompl	:= "inclusão de solução para divergência feita em " + DTOC(Date()) + " as " + Time()
		cMsg	:= "Foi informada via Protheus por " + Alltrim(UsrFullName(__cUserID)) + " a solução para a divergência abaixo."
		cAssunto := "Inclusão de solução para Divergência do tipo " + cIdent
		oProcess := TWFProcess():New(cCodProc,"Inclusão Solução de Divergância",cWFMailID)
		U_COM44PRO(@oProcess)
		oProcess:NewTask("Inclusão Solução de Divergância","\Workflow\html\ZCOMW15.HTML")
		oProcess:Track("100009","Incluída solução da divergência tipo " + cIdent + " via Protheus")
	ElseIf nOp == 5
		cTitulo := "Aprovação da Divergência Nível " + cNivel
		cCompl	:= "aprovação do nível " + cNivel + " da Divergência feita em " + DTOC(Date()) + " as " + Time()
		If lAproSup
			cMsg	:= "O(a) aprovador(a) " + Alltrim(UsrFullName(cUsrApr)) + " superior do aprovador(a) " + Alltrim(UsrFullName(cUsrSub))
			cMsg	+= " aprovou via Protheus o nível " + cNivel + " da divergência abaixo. Aprovada pela opção superior."
		Else
			cMsg	:= "O(a) aprovador(a) " + Alltrim(UsrFullName(cUsrApr)) + " aprovou via "
			cMsg	+=  IIF(lWF,"workflow","Protheus") + " o nível " + cNivel + " da divergência abaixo."
		EndIf
		cAssunto := "Aprovação do nível " + cNivel + " da Divergência " + cIdent
		oProcess := TWFProcess():New(cCodProc,"Aprovação do nível " + cNivel + " da Divergência",cWFMailID)
		U_COM44PRO(@oProcess)
		If cNivel == "01"
			oProcess:NewTask("Aprovação nível " + cNivel + " Divergência",IIF(lFinanc,"\Workflow\html\ZCOMW23.HTML","\Workflow\html\ZCOMW22.HTML"))
			oProcess:Track("100020","Aprovação nível 01 Divergência tipo " + cIdent)
			oProcess:Track("100021","Aprovador: " + Alltrim(UsrFullName(cUsrApr)))
		Else
			oProcess:NewTask("Aprovação nível " + cNivel + " Divergência",IIF(lFinanc,"\Workflow\html\ZCOMW12.HTML","\Workflow\html\ZCOMW11.HTML"))
			oProcess:Track("100021","Aprovação nível 02 Divergência tipo " + cIdent)
			oProcess:Track("100021","Aprovador: " + Alltrim(UsrFullName(cUsrApr)))
		EndIf
	EndIf

	oHtml := oProcess:oHtml
	oHtml:ValByName("HTML_TITULO","Divergência")
	oHtml:ValByName("DV_DATE",GravaData(Date(),.T.,5))
	oHtml:ValByName("DV_TIME",Time())
	oHtml:ValByName("DV_CHAVE",cChave)
	oHtml:ValByName("DV_CODPROC",cCodProc)
	oHtml:ValByName("DV_IDUSR",__cUserID)
	oHtml:ValByName("DV_TITULO",cTitulo)
	oHtml:ValByName("DV_INFO",cMsg)

	//Detalhes da Divergencia
	oHtml:ValByName("DV_FILIAL",SZD->ZD_FILIAL + " - " + Alltrim(SM0->M0_FILIAL))
	oHtml:ValByName("DV_DATA",GravaData(SZD->ZD_DTVENC,.T.,5))
	oHtml:ValByName("DV_DIVERG",SZD->ZD_DIVERG + "-" + Capital(Alltrim(Posicione("SX5",1,xFilial("SX5")+"Z8" + SZD->ZD_DIVERG ,"X5_DESCRI"))) )
	oHtml:ValByName("DV_USRDIV",Alltrim(SZD->ZD_SOLICIT) + " - " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_SOLICIT))))
	oHtml:ValByName("DV_SERIE",Alltrim(SZD->ZD_SERIE))
	oHtml:ValByName("DV_NUM",Alltrim(SZD->ZD_NUM))
	oHtml:ValByName("DV_TIPO",Alltrim(SZD->ZD_TIPO))
	oHtml:ValByName("DV_FORNEC",SZD->ZD_FORNECE + "/" + SZD->ZD_LOJA + " - " + Alltrim(SZD->ZD_NREDUZ))

	If lFinanc
		oHtml:ValByName("DV_PARCELA",Alltrim(SZD->ZD_PARCELA))
		oHtml:ValByName("DV_CC",Alltrim(SZD->ZD_A_CC) + " - " + Alltrim(Posicione("CTT",1,xFilial("CTT")+SZD->ZD_A_CC,"CTT_DESC01")))
	Else
		oHtml:ValByName("DV_ITEMNF",Alltrim(SZD->ZD_ITEMNF))
		oHtml:ValByName("DV_PEDIDO",Alltrim(SZD->ZD_PEDIDO))
		oHtml:ValByName("DV_ITEMPC",Alltrim(SZD->ZD_ITEMPC))
		oHtml:ValByName("DV_PROD",Alltrim(SZD->ZD_PRODUTO))
		oHtml:ValByName("DV_TES",Alltrim(SZD->ZD_TES) +  " - " + Alltrim(Posicione("SF4",1,xFilial("SF4")+SZD->ZD_TES,"F4_TEXTO")))
		oHtml:ValByName("DV_DESCPROD",IIF(!Empty(Alltrim(SD1->D1_CDESCRI)),Alltrim(SD1->D1_CDESCRI),Alltrim(SB1->B1_DESC)))
		oHtml:ValByName("DV_QTDNF",Alltrim(Transform(SD1->D1_QUANT,X3Picture("D1_QUANT"))))
		oHtml:ValByName("DV_QTDPC",IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),Alltrim(Transform(SC7->C7_QUANT,X3Picture("C7_QUANT"))),""))
		oHtml:ValByName("DV_VLRNF",Alltrim(Transform(SD1->D1_VUNIT,X3Picture("D1_VUNIT"))))
		oHtml:ValByName("DV_MOEDANF"," R$ ")  // Adriano Guedes chamado 294070 em 23/08/2014
		oHtml:ValByName("DV_VLRPC",IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),Alltrim(Transform(SC7->C7_PRECO,X3Picture("C7_PRECO"))),""))
		oHtml:ValByName("DV_MOEDAPC",IIF(SZD->ZD_MOEDAPC < 2," R$ ", IIF(SZD->ZD_MOEDAPC = 2," US$ ",""))) // Adriano Guedes chamado 294070 em 23/08/2014
		oHtml:ValByName("DV_TITNF",Alltrim(Transform(SD1->D1_TOTAL,X3Picture("D1_TOTAL"))))
		oHtml:ValByName("DV_TITPC",IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),Alltrim(Transform(SC7->C7_TOTAL,X3Picture("C7_TOTAL"))),""))
	EndIf

	// Ricardo Lima - 29/06/16
	_cMoedaDiv := GetAdvFVal("SE2","E2_MOEDA",XFILIAL("SE2") + SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_PARCELA,6,"")
	_cVLRCRZ   := GetAdvFVal("SE2","E2_VLCRUZ",XFILIAL("SE2") + SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_PARCELA,6,"")
	_cVLROrig  := GetAdvFVal("SE2","E2_VALOR",XFILIAL("SE2") + SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_PARCELA,6,"")
	IF _cVLRCRZ = SZD->ZD_VALOR .AND. _cVLROrig = _cVLRCRZ .AND. _cMoedaDiv = 1
		_cMoedaDiv := " R$ "
	elseIF _cVLRCRZ = SZD->ZD_VALOR .AND. _cVLROrig != _cVLRCRZ
		_cMoedaDiv := " R$ "
	elseIF _cVLRCRZ = SZD->ZD_VALOR .AND. _cVLROrig = _cVLRCRZ .AND. _cMoedaDiv != 1
		_cMoedaDiv := IIF(_cMoedaDiv=2," US$ ",IIF(_cMoedaDiv=9," EUR ", IIF(_cMoedaDiv=8," Libra Ester. ",iif( _cMoedaDiv=1," R$ "," "))))
	ENDIF

	oHtml:ValByName("DV_VLRDV", Alltrim(Transform(SZD->ZD_VALOR,"@E 999,999,999.99")))
	oHtml:ValByName("DV_MOEDADV"," R$ ") // Adriano Guedes chamado 294070 em 23/08/2014
	oHtml:ValByName("DV_SITUA",Iif(Empty(SZD->ZD_SOLUCAO),"Não Solucionada",Iif(Empty(SZD->ZD_USULIB),"Pendente N1",Iif(Empty(SZD->ZD_USULIBF),"Pendente N2","Aprovada"))) )
	oHtml:ValByName("DV_PROCID",oProcess:fProcessID)
	oHtml:ValByName("DV_DTSOL",IIF(!Empty(SZD->ZD_DATA),GravaData(SZD->ZD_DATA,.T.,5),""))
	oHtml:ValByName("DV_USRSOL",IIF(!Empty(Alltrim(SZD->ZD_USUAR)),Alltrim(SZD->ZD_USUAR) + " - " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_USUAR))),""))
	oHtml:ValByName("DV_TXTSOL",Alltrim(SZD->ZD_SOLUCAO))

	// Alex Borges 13/05/2014
	If !lFinanc
		dbSelectArea("SE2")
		SE2->(dbSetOrder(6))
		If DbSeek(xFilial("SE2")+SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_PARCELA)
			oHtml:ValByName("DV_DTORIG",IIF(!Empty(SE2->E2_VENCORI),GravaData(SE2->E2_VENCORI,.T.,5),""))
			oHtml:ValByName("DV_DTINF", IIF(!Empty(SE2->E2_VENCTO) ,GravaData(SE2->E2_VENCTO ,.T.,5),""))
			oHtml:ValByName("DV_DTNEW", IIF(!Empty(SZD->ZD_DTVENC1),GravaData(SZD->ZD_DTVENC1,.T.,5),""))
			oHtml:ValByName("DV_VLRNDF",Alltrim(Transform(SZD->ZD_VLRNDF,"@E 999,999,999.99")))
		EndIf
	EndIf

	If nOp != 4
		//Liberacao Nivel 01
		oHtml:ValByName("DV_DTLIB1",IIF(!Empty(SZD->ZD_DTLIB1),GravaData(SZD->ZD_DTLIB1,.T.,5),""))
		oHtml:ValByName("DV_LIBNV1",IIF(SZD->ZD_LIBERA=="S","Sim","Não"))
		oHtml:ValByName("DV_USRLIB1",IIF(!Empty(Alltrim(SZD->ZD_USULIB)),Alltrim(SZD->ZD_USULIB) + " - " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_USULIB))),""))
	EndIf

	If nOp != 4 .And. !(nOp == 5 .And. cNivel == "01")
		//Liberacao Nivel 02
		oHtml:ValByName("DV_DTLIB2",IIF(!Empty(SZD->ZD_DTLIB2),GravaData(SZD->ZD_DTLIB1,.T.,5),""))
		oHtml:ValByName("DV_LIBNV2",IIF(SZD->ZD_LIBFIN=="S","Sim","Não"))
		oHtml:ValByName("DV_USRLIB2",IIF(!Empty(Alltrim(SZD->ZD_USULIBF)),Alltrim(SZD->ZD_USULIBF) + " - " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_USULIBF))),""))
	EndIf

	oHtml:ValByName("DV_TP_OP",cCompl)

	If !lAmbOfic
		oHtml:ValByName("MSG_TESTE","ATENÇÃO! Processo executado em ambiente de testes. Não tem valor oficial.")
	EndIf

	oProcess:cSubject := cAssunto
	If lSemPC
		If _lEnvSoli
			cDest := Alltrim(UsrRetMail(U_COM44RID(SZD->ZD_SOLICIT)))
		EndIf
	Else
		If _lEnvComp .OR. _lEnvSoli
			If _lEnvComp
				cDest := Alltrim(UsrRetMail(U_COM44RID(SC7->C7_COMPRAD)))
			EndIf
			If _lEnvSoli
				If !Empty(cDest)
					cDest := cDest + ";" + Alltrim(UsrRetMail(U_COM44RID(SZD->ZD_SOLICIT)))
				Else
					cDest := Alltrim(UsrRetMail(U_COM44RID(SZD->ZD_SOLICIT)))
				EndIf
			EndIf
		EndIf
	EndIf

	If lAmbOfic
		If Empty(cDest)
			If !lFinanc .And. lComp
				If !lWF .And. _lEnvComp .And. !lSemPC
					Alert("Comprador sem e-mail cadastrado. Não será enviado e-mail para o(a) comprador(a).")
				EndIf
				If _lEnvComp .And. !lSemPC
					oProcess:Track("100002","Comprador(a) sem e-mail. Não foi enviado e-mail para o(a) comprador(a)")
				EndIf
			Else
				If !lWF .AND. _lEnvSoli
					Alert("Gerador da divergência sem e-mail cadastrado. Não será enviado e-mail para o(a) gerador(a) da divergência.")
				EndIf
				If _lEnvSoli
					oProcess:Track("100003","Gerador(a) da divergência sem e-mail. Não foi enviado e-mail para o(a) geradora(a) da divergência")
				EndIf
			EndIf
		Else
			If _lEnvSoli .OR. _lEnvComp
				oProcess:cTo := cDest
				oProcess:Track("100004","Aviso divergência enviado para: " + cDest)
			EndIf
		EndIf
	Else
		cDest := ""
		If _lEnvSoli .OR. _lEnvComp
			If Empty(cDest)
				cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX08","X5_DESCRI")))
			EndIf
			oProcess:cTo := cDest
			oProcess:Track("100004","Aviso divergência enviado para: " + cDest)
		EndIf
	EndIf

	cMailID := oProcess:Start()
	cProcID := oProcess:fProcessID

	RecLock("SZD",.F.)
	SZD->ZD_A_WFID 	:= cProcID
	SZD->ZD_A_MID	:= cMailID
	SZD->(MsUnLock())

	If !lFinanc
		If !Empty(Alltrim(SF1->F1_A_MID))
			DbSelectArea("WF3")
			WF3->(DbSetOrder(1))
			If WF3->(DbSeek(xFilial("WF3")+SF1->F1_A_WFID))
				cProcNF := WF3->WF3_PROC
			Else
				cProcNF := "100001"
			EndIf

			If nOp == 1
				oProcess := TWFProcess():New(cProcNf,"Inclusão de Divergência",SF1->F1_A_MID)
				U_COM44PRO(@oProcess)
				oProcess:Track(IIF(cProcNF=="100001","100052","100030"),"Incluída Divergência do tipo " + cIdent + " para NF " + Alltrim(SD1->D1_SERIE) + "/" + Alltrim(SD1->D1_DOC) + "/" + Alltrim(SD1->D1_ITEM))
			ElseIf nOp == 3
				oProcess := TWFProcess():New(cProcNf,"Exclusão de Divergência",SF1->F1_A_MID)
				U_COM44PRO(@oProcess)
				oProcess:Track(IIF(cProcNF=="100001","100052","100030"),"Excluída Divergência do tipo " + cIdent + " para NF " + Alltrim(SD1->D1_SERIE) + "/" + Alltrim(SD1->D1_DOC) + "/" + Alltrim(SD1->D1_ITEM))
			ElseIf nOp == 4
				oProcess := TWFProcess():New(cProcNf,"Incluída solução divergência",SF1->F1_A_MID)
				U_COM44PRO(@oProcess)
				oProcess:Track(IIF(cProcNF=="100001","100052","100030"),"Incluída solução para divergência do tipo " + cIdent + " para NF " + Alltrim(SD1->D1_SERIE) + "/" + Alltrim(SD1->D1_DOC) + "/" + Alltrim(SD1->D1_ITEM))
			ElseIf nOp == 5
				oProcess := TWFProcess():New(cProcNf,"Aporvação nível " + cNivel + " da divergência",SF1->F1_A_MID)
				U_COM44PRO(@oProcess)
				oProcess:Track(IIF(cProcNF=="100001","100052","100030"),"Aprovação nível " + cNivel + " da divergência do tipo " + cIdent + " para NF " + Alltrim(SD1->D1_SERIE) + "/" + Alltrim(SD1->D1_DOC) + "/" + Alltrim(SD1->D1_ITEM))
			EndIf
		EndIf

		If !lSemPC
			If SC7->C7_TIPO == 1
				If !Empty(Alltrim(SC7->C7_A_MID))
					If nOp == 1
						oProcess := TWFProcess():New("100001","Inclusão de Divergência",SC7->C7_A_MID)
						U_COM44PRO(@oProcess)
						oProcess:Track("100050","Incluída Divergência do tipo " + cIdent + " para PC " + SZD->ZD_PEDIDO + "/" + SZD->ZD_ITEMPC)
					ElseIf nOp == 3
						oProcess := TWFProcess():New("100001","Exclusão de Divergência",SC7->C7_A_MID)
						U_COM44PRO(@oProcess)
						oProcess:Track("100050","Excluída Divergência do tipo " + cIdent + " para PC " + SZD->ZD_PEDIDO + "/" + SZD->ZD_ITEMPC)
					ElseIf nOp == 4
						oProcess := TWFProcess():New("100001","Incluída solução divergência",SC7->C7_A_MID)
						U_COM44PRO(@oProcess)
						oProcess:Track("100050","Incluída solução para divergência do tipo " + cIdent + " para PC " + SZD->ZD_PEDIDO + "/" + SZD->ZD_ITEMPC)
					ElseIf nOp == 5
						oProcess := TWFProcess():New("100001","Aporvação nível " + cNivel + " da divergência",SC7->C7_A_MID)
						U_COM44PRO(@oProcess)
						oProcess:Track("100050","Aprovação nível " + cNivel + " da divergência do tipo " + cIdent + " para PC " + SZD->ZD_PEDIDO + "/" + SZD->ZD_ITEMPC)
					EndIf
				EndIf
			Else
				If !Empty(Alltrim(SC7->C7_A_MID))
					If nOp == 1
						oProcess := TWFProcess():New("100002","Inclusão de Divergência",SC7->C7_A_MID)
						U_COM44PRO(@oProcess)
						oProcess:Track("100029","Incluída Divergência do tipo " + cIdent + " para AE " + SZD->ZD_PEDIDO + "/" + SZD->ZD_ITEMPC)
					ElseIf nOp == 3
						oProcess := TWFProcess():New("100002","Exclusão de Divergência",SC7->C7_A_MID)
						U_COM44PRO(@oProcess)
						oProcess:Track("100029","Excluída Divergência do tipo " + cIdent + " para AE " + SZD->ZD_PEDIDO + "/" + SZD->ZD_ITEMPC)
					ElseIf nOp == 4
						oProcess := TWFProcess():New("100002","Incluída solução divergência",SC7->C7_A_MID)
						U_COM44PRO(@oProcess)
						oProcess:Track("100029","Incluída solução para divergência do tipo " + cIdent + " para AE " + SZD->ZD_PEDIDO + "/" + SZD->ZD_ITEMPC)
					ElseIf nOp == 5
						oProcess := TWFProcess():New("100002","Aporvação nível " + cNivel + " da divergência",SC7->C7_A_MID)
						U_COM44PRO(@oProcess)
						oProcess:Track("100029","Aprovação nível " + cNivel + " da divergência do tipo " + cIdent + " para AE " + SZD->ZD_PEDIDO + "/" + SZD->ZD_ITEMPC)
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	UsrFullName(__cUserID)

	If (nOp == 1 .AND. lDivSoluc) .OR. nOp == 2 //Divergencia gerada e ja solcuionada ou divergencia alterada, envia email ao aprovador
		U_COM46APR(nOp,"01")
	ElseIf nOp == 3 .AND. _lEnvApro //Exclusao da divergencia
		U_COM46APR(nOp)
	ElseIf nOp == 4 //Solucao da divergencia, manda email ao aprovador
		U_COM46APR(nOp,"01",cUsrApr)
	ElseIf nOp == 5 //Aprovacao da divergencia
		If cNivel == "01"
			U_COM46APR(nOp,"02",cUsrApr,lAproSup,cUsrSub,lWF) //Manda email ao aprovador N2
		EndIf
	EndIf

	UsrFullName(__cUserID)

	WFSendMail({cEmpAnt,cFilAnt})

	RestArea(aAreaWF3)
	RestArea(aAreaSF1)
	RestArea(aAreaSD1)
	RestArea(aAreaSC1)
	RestArea(aAreaSC7)
	RestArea(aAreaSB1)
	RestArea(aAreaSA2)
	RestArea(aAreaSZD)
	RestArea(aArea)

Return()


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM46APR ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Dispara e-mail para aprovador.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³10/05/17³364041 ³Ajustado parametro lFinanc para       ³±±
±±³			      ³        ³       ³contemplar divergencia por Devolucao  ³±±
±±³			      ³        ³       ³de Cliente ARMC						  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM46APR(nOp,cNivel,cAprov,lAproSup,cUsrSub,lWF,lTemProc)

	Local aAntAtu	:= GetArea()
	Local aAreaSAK	:= SAK->(GetArea())
	Local aAreaSCR	:= SCR->(GetArea())
	Local lAmbOfic  := IIF(Alltrim(Upper(GetEnvServer())) $ Alltrim(Upper(GetNewPar("CE_AMBOFWF",""))),.T.,.F.)
	Local _cNumPC   := IIF(Empty(SZD->ZD_PEDIDO) .OR. SZD->ZD_PEDIDO == "000000","",SZD->ZD_PEDIDO)
	Local _cNumSCR  := ""
	Local cDest		:= ""
	Local cChave	:= ""
	Local _cCodApr  := ""
	Local cCodProc	:= "100003"
	Local lContinua	:= .T.

	//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
	//Adicionado Divergencia B
	Local lFinanc	:= IIF( SZD->ZD_DIVERG $ "3#6#B", .T., .F.)

	Local _cGrpSZD  := SZD->ZD_A_GAPR
	Local _cSoliSZD := Alltrim(SZD->ZD_SOLICIT)
	Local _cSoluSZD := Alltrim(SZD->ZD_USUAR)
	Local _cLibN1SZD:= Alltrim(SZD->ZD_USULIB)
	Local _cFornSZD := SZD->ZD_FORNECE
	Local _nVlrSZD  := SZD->ZD_VALOR
	Local lComp		:= .F.
	Local cUsrApr	:= ""
	Local _lEnvTime := GetNewPar("CE_PARWF06",.T.)
	Local aAprov
	Local cPrazo
	Local nDias
	Local nHoras
	Local nMinutos
	Local cTitulo
	Local cMsg
	Local cCompl
	Local cAssunto
	Local cProcWF
	Local cWFMailID
	Local cURL
	Local cProcID
	Local cMailID
	Local cIdent
	Local cProcNF
	Local nI
	Local cAprvExc

	If lWF
		Set Century On
	EndIf
    
    Default cNivel   := "" //Eduardo Souza Chamado: 373372 (15/01/2018)
	Default cAprov 	 := ""
	Default lAproSup := .F.
	Default cUsrSub	 := ""
	Default lWF		 := .F.
	Default lTemProc := .T.

	If Empty(Alltrim(SZD->ZD_A_GAPR))
		lContinua := .F.
	EndIf

	If lContinua

		If nOp == 1 .OR. nOp == 2 //Titulo Manual

			_aDadosGrp := {}
			_aDadosGrp := COM46GRP(_cGrpSZD,cNivel,_nVlrSZD,_cSoliSZD,_cSoluSZD,_cLibN1SZD,_cFornSZD)
			If Len(_aDadosGrp) > 0
				cUsrApr  := _aDadosGrp[1,1]
				_cCodApr := _aDadosGrp[1,2]

				//Alex Borges - 22/06/16 - Chamado 339907
				If cNivel = "01"
					dbSelectArea("SAK")
					cHierAprov := GetAdvFVal("SAK","AK_A_HIERA",XFILIAL("SAK")+cUsrApr,2,"") // Retorna a hierarquia do aprovador que irá enviar o WF
					cHierNWF   := Alltrim(GETMV("CE_HIEWFN1")) // Hierarquias que não recebe WF em N1

					If cHierAprov $ cHierNWF
						cUsrApr     := ""
						_cCodApr    := ""
						lContinua   := .F.
					EndIf
				EndIf
			Else
				If lTemProc
					oProcess:Track("100059", Alltrim(SZD->ZD_SERIE) + "/" + Alltrim(SZD->ZD_NUM) + "/" + Alltrim(SZD->ZD_PARCELA) + "/" + Alltrim(SZD->ZD_TIPO) + "/" + Alltrim(SZD->ZD_FORNECE) + "/" + Alltrim(SZD->ZD_LOJA) )
				EndIf
			EndIf

		ElseIf nOp == 3 //Exclusao

			If !Empty(SZD->ZD_USUAR) .AND. Empty(SZD->ZD_USULIB)
				cNivel := "01" //Envia email ao aprovador N1
			ElseIf !Empty(SZD->ZD_USULIB) .AND. Empty(SZD->ZD_USULIBF)
				cNivel := "02"//Envia email ao aprovador N2
			EndIf

			If !Empty(cNivel)

				If !Empty(_cNumPC)
					_cNumSCR := PADR(_cNumPC,TamSX3("CR_NUM")[1])
					dbSelectArea("SCR")
					dbSetOrder(4)
					If dbSeek( xFilial("SCR") + _cNumSCR + Alltrim(cNivel) )
						While SCR->(!Eof()) .AND. SCR->CR_FILIAL + SCR->CR_NUM + Alltrim(SCR->CR_NIVEL) == xFilial("SCR") + _cNumSCR + Alltrim(cNivel)
							If Alltrim(SCR->CR_STATUS) == "03"
								cUsrApr  := SCR->CR_USER
								_cCodApr := SCR->CR_APROV
								Exit
							EndIf
							SCR->(dbSkip())
						End
					EndIf
				Else
					_aDadosGrp := {}
					_aDadosGrp := COM46GRP(_cGrpSZD,cNivel,_nVlrSZD,_cSoliSZD,_cSoluSZD,_cLibN1SZD,_cFornSZD)
					If Len(_aDadosGrp) > 0
						cUsrApr  := _aDadosGrp[1,1]
						_cCodApr := _aDadosGrp[1,2]
					EndIf
				EndIf

			EndIf

		ElseIf nOp == 4 .And. !lWF

			If !Empty(_cNumPC)
				_cNumSCR := PADR(_cNumPC,TamSX3("CR_NUM")[1])
				dbSelectArea("SCR")
				dbSetOrder(4)
				If dbSeek( xFilial("SCR") + _cNumSCR + Alltrim(cNivel) )
					While SCR->(!Eof()) .AND. SCR->CR_FILIAL + SCR->CR_NUM + Alltrim(SCR->CR_NIVEL) == xFilial("SCR") + _cNumSCR + Alltrim(cNivel)
						If Alltrim(SCR->CR_STATUS) == "03"
							cUsrApr  := SCR->CR_USER
							_cCodApr := SCR->CR_APROV
							Exit
						EndIf
						SCR->(dbSkip())
					End
				EndIf
				If Empty(cUsrApr) .AND. lTemProc
					oProcess:Track("100059", Alltrim(SZD->ZD_SERIE) + "/" + Alltrim(SZD->ZD_NUM) + "/" + Alltrim(SZD->ZD_PARCELA) + "/" + Alltrim(SZD->ZD_TIPO) + "/" + Alltrim(SZD->ZD_FORNECE) + "/" + Alltrim(SZD->ZD_LOJA) )
				EndIf
			Else
				_aDadosGrp := {}
				_aDadosGrp := COM46GRP(_cGrpSZD,cNivel,_nVlrSZD,_cSoliSZD,_cSoluSZD,_cLibN1SZD,_cFornSZD)
				If Len(_aDadosGrp) > 0
					cUsrApr  := _aDadosGrp[1,1]
					_cCodApr := _aDadosGrp[1,2]

					//Alex Borges - 22/06/16 - Chamado 339907
					If cNivel = "01"
						dbSelectArea("SAK")
						cHierAprov := GetAdvFVal("SAK","AK_A_HIERA",XFILIAL("SAK")+cUsrApr,2,"") // Retorna a hierarquia do aprovador que irá enviar o WF
						cHierNWF   := Alltrim(GETMV("CE_HIEWFN1")) // Hierarquias que não recebe WF em N1

						If cHierAprov $ cHierNWF
							cUsrApr     := ""
							_cCodApr    := ""
							lContinua   := .F.
						EndIf
					EndIf

				Else
					If lTemProc
						oProcess:Track("100059", Alltrim(SZD->ZD_SERIE) + "/" + Alltrim(SZD->ZD_NUM) + "/" + Alltrim(SZD->ZD_PARCELA) + "/" + Alltrim(SZD->ZD_TIPO) + "/" + Alltrim(SZD->ZD_FORNECE) + "/" + Alltrim(SZD->ZD_LOJA) )
					EndIf
				EndIf
			EndIf

		ElseIf nOp == 5

			If !Empty(_cNumPC)
				_cNumSCR := PADR(_cNumPC,TamSX3("CR_NUM")[1])
				dbSelectArea("SCR")
				dbSetOrder(4)
				If dbSeek( xFilial("SCR") + _cNumSCR + Alltrim(cNivel) )
					While SCR->(!Eof()) .AND. SCR->CR_FILIAL + SCR->CR_NUM + Alltrim(SCR->CR_NIVEL) == xFilial("SCR") + _cNumSCR + Alltrim(cNivel)
						If Alltrim(SCR->CR_STATUS) == "03"
							cUsrApr := SCR->CR_USER
							_cCodApr:= SCR->CR_APROV
							Exit
						EndIf
						SCR->(dbSkip())
					End
				EndIf
				If Empty(cUsrApr) .AND. lTemProc
					oProcess:Track("100060", Alltrim(SZD->ZD_SERIE) + "/" + Alltrim(SZD->ZD_NUM) + "/" + Alltrim(SZD->ZD_PARCELA) + "/" + Alltrim(SZD->ZD_TIPO) + "/" + Alltrim(SZD->ZD_FORNECE) + "/" + Alltrim(SZD->ZD_LOJA) )
				EndIf
			Else
				_aDadosGrp := {}
				_aDadosGrp := COM46GRP(_cGrpSZD,cNivel,_nVlrSZD,_cSoliSZD,_cSoluSZD,_cLibN1SZD,_cFornSZD)
				If Len(_aDadosGrp) > 0
					cUsrApr  := _aDadosGrp[1,1]
					_cCodApr := _aDadosGrp[1,2]

					//Alex Borges - 22/06/16 - Chamado 339907
					If cNivel = "01"
						dbSelectArea("SAK")
						cHierAprov := GetAdvFVal("SAK","AK_A_HIERA",XFILIAL("SAK")+cUsrApr,2,"") // Retorna a hierarquia do aprovador que irá enviar o WF
						cHierNWF   := Alltrim(GETMV("CE_HIEWFN1")) // Hierarquias que não recebe WF em N1

						If cHierAprov $ cHierNWF
							cUsrApr     := ""
							_cCodApr    := ""
							lContinua   := .F.
						EndIf
					EndIf

				Else
					If lTemProc
						oProcess:Track("100060", Alltrim(SZD->ZD_SERIE) + "/" + Alltrim(SZD->ZD_NUM) + "/" + Alltrim(SZD->ZD_PARCELA) + "/" + Alltrim(SZD->ZD_TIPO) + "/" + Alltrim(SZD->ZD_FORNECE) + "/" + Alltrim(SZD->ZD_LOJA) )
					EndIf
				EndIf
			EndIf

		EndIf

		// Alex Borges 01/09/2014 - Chamado 301935
		//Verifica se o aprovador era substituto na data de aprovação do PC
		If !Empty(_cNumPC)
			cQueryAus := "SELECT PCD_APROV "
			cQueryAus += "  FROM "+RetSqlName("SCR")+" CR, "
			cQueryAus += "       "+RetSqlName("PCD")+" CD "
			cQueryAus += " WHERE CR_FILIAL  = '"+xFilial("PCD")+"' "
			cQueryAus += "   AND CR_NUM     = '"+_cNumPC+"' "
			cQueryAus += "   AND CR_NIVEL   = '"+cNivel+"' "
			cQueryAus += "   AND CR_STATUS  = '03' "
			cQueryAus += "   AND CR_FILIAL  = PCD_FILIAL "
			cQueryAus += "   AND CR_APROV   = PCD_APROV1 "
			cQueryAus += "   AND CR_DATALIB BETWEEN PCD_DTINIC AND PCD_DTFIM "
			cQueryAus += "   AND CR.D_E_L_E_T_ <> '*' "
			cQueryAus += "   AND CD.D_E_L_E_T_ <> '*' "

			cQueryAus := ChangeQuery(cQueryAus)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQueryAus),"TRBAUS",.T.,.T.)

			dbSelectArea("TRBAUS")
			TRBAUS->(dbGoTop())
			While TRBAUS->(!Eof())
				_cCodApr :=  TRBAUS->PCD_APROV
				cUsrApr  := POSICIONE("SAK",1,xFilial("SAK")+_cCodApr,"AK_USER")
				TRBAUS->(dbSkip())
			EndDo
			TRBAUS->(dbCloseArea())

			// Alex Borges - 02/12/2014 - Chamado 309826
			// Verifica se o aprovador N1, foi quem aprovou N2 no pedido de compra
			If cNivel = '02'
				aAreaSCR := SCR->(GetArea())

				dbSelectArea("SCR")
				dbSetOrder(4)
				// Busca o aprovador N2 do Pedido de Compra
				If dbSeek( xFilial("SCR") + _cNumSCR + cNivel )
					While SCR->(!Eof()) .AND. SCR->CR_FILIAL + SCR->CR_NUM + Alltrim(SCR->CR_NIVEL) == xFilial("SCR") + _cNumSCR + Alltrim(cNivel)
						If Alltrim(SCR->CR_STATUS) == "03"
							_cCodApr:= SCR->CR_APROV // RICARDO LIMA - 22/12/16 - Chamado 353527
							cUsrApr := SCR->CR_USER
							Exit
						EndIf
						SCR->(dbSkip())
					End
				EndIf
				cUsN2 := UsrRetName(cUsrApr)

				// Se o aprovador N1 for a mesma pessoa que aprovou N2 no pedido de compra, o proximo aprovador será o superior do aprovador N1 da divergencia
				If UPPER(ALLTRIM(SubStr(CUSERNAME,1,15))) $ UPPER(ALLTRIM(cUsN2)) .or. substr(UPPER(ALLTRIM(cUsN2)),1,5) == substr(UPPER(ALLTRIM(SubStr(CUSERNAME,1,15))),1,5)
					aAreaSAK := SAK->(GetArea())
					dbSelecTArea("SAK")
					dbSetOrder(2)
					// Busca o aprovador N2
					If dbSeek(xFilial("SAK")+cUsrApr)
						//Identifica o superior
						_cCodApr := SAK->AK_APROSUP
					EndIf
					cUsrApr  := POSICIONE("SAK",1,xFilial("SAK")+_cCodApr,"AK_USER")
					RestArea(aAreaSAK)
				EndIf
				RestArea(aAreaSCR)
			EndIf
		EndIf



		//Verifica se o aprovador esta ausente
		cQuerySup := "SELECT DISTINCT CD.PCD_APROV1, AK.AK_APROSUP "
		cQuerySup += "  FROM "+RetSqlName("PCD")+" CD, "
		cQuerySup += "       "+RetSqlName("SAK")+" AK "
		cQuerySup += " WHERE CD.PCD_FILIAL = '"+xFilial("PCD")+"' "
		cQuerySup += "   AND CD.PCD_APROV = '"+_cCodApr+"' "
		cQuerySup += "   AND CD.PCD_STATUS = '2' "
		cQuerySup += "   AND CD.PCD_FILIAL = AK.AK_FILIAL "
		cQuerySup += "   AND CD.PCD_APROV1 = AK.AK_COD "
		cQuerySup += "   AND CD.D_E_L_E_T_ <> '*' "
		cQuerySup += "   AND AK.D_E_L_E_T_ <> '*' "

		cQuerySup := ChangeQuery(cQuerySup)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuerySup),"TRBSUP",.T.,.T.)

		dbSelectArea("TRBSUP")
		TRBSUP->(dbGoTop())
		While TRBSUP->(!Eof())
			If cNivel = '01'
				//_cCodApr :=  PCD_APROV1  //Alex Borges - 11/02/15 - Chamado 315190
				_cCodApr :=  TRBSUP->PCD_APROV1
			Else
				//_cCodApr :=  TRBSUP->AK_APROSUP
				_cCodApr :=  TRBSUP->PCD_APROV1 // Alex Borges - 22/12/2015 - Chamado 336501
			EndIf
			cUsrApr  := POSICIONE("SAK",1,xFilial("SAK")+_cCodApr,"AK_USER")

			TRBSUP->(dbSkip())
		EndDo
		TRBSUP->(dbCloseArea())

		If Empty(cUsrApr)
			lContinua := .F.
		EndIf

	EndIf

	If lContinua
		If lFinanc
			cChave := SZD->ZD_FILIAL+SZD->ZD_NUM+SZD->ZD_SERIE+SZD->ZD_PARCELA+SZD->ZD_TIPO+SZD->ZD_FORNECE+SZD->ZD_LOJA
			cIdent := SZD->ZD_DIVERG + "-" + Capital(Alltrim(Posicione("SX5",1,xFilial("SX5")+"Z8" + SZD->ZD_DIVERG ,"X5_DESCRI"))) + " | " + Alltrim(SZD->ZD_SERIE) + "/" + Alltrim(SZD->ZD_NUM) +;
			"/" + Alltrim(SZD->ZD_PARCELA) + "/" + Alltrim(SZD->ZD_TIPO) + "/" + Alltrim(SZD->ZD_FORNECE) + "/" + Alltrim(SZD->ZD_LOJA)
		Else
			cChave := SZD->ZD_FILIAL+SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_ITEMNF+SZD->ZD_DIVERG
			cIdent := SZD->ZD_DIVERG + "-" + Capital(Alltrim(Posicione("SX5",1,xFilial("SX5")+"Z8" + SZD->ZD_DIVERG ,"X5_DESCRI"))) + " | " + Alltrim(SZD->ZD_SERIE) + "/" + Alltrim(SZD->ZD_NUM) +;
			"/" + Alltrim(SZD->ZD_TIPO) + "/" + Alltrim(SZD->ZD_ITEMNF) + "/" + Alltrim(SZD->ZD_FORNECE) + "/" + Alltrim(SZD->ZD_LOJA)
		EndIf

		cProcWF		:= SZD->ZD_A_WFID
		cWFMailID	:= SZD->ZD_A_MID
		cURL        := Alltrim(GetNewPar(IIF(lAmbOfic,"CE_URLPROD","CE_URLTEST"),""))

		If !lFinanc

			If !Empty(_cNumPC)
				DbSelectArea("SC7")
				SC7->(dbSetOrder(1))
				SC7->(DbSeek(xFilial("SC7")+SZD->ZD_PEDIDO+SZD->ZD_ITEMPC))
			EndIf

			DbSelectArea("SA2")
			SA2->(DbSetOrder(1))
			SA2->(DbSeek(xFilial("SA2")+SZD->ZD_FORNECE+SZD->ZD_LOJA))

			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			SB1->(DbSeek(xFilial("SB1")+SZD->ZD_PRODUTO))

			DbSelectArea("SD1")
			SD1->(DbSetOrder(1))
			SD1->(DbSeek(xFilial("SD1")+SZD->ZD_NUM+SZD->ZD_SERIE+SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_PRODUTO+SZD->ZD_ITEMNF))

			DbSelectArea("SF1")
			SF1->(DbSetOrder(1))
			SF1->(DbSeek(xFilial("SF1")+SZD->ZD_NUM+SZD->ZD_SERIE+SZD->ZD_FORNECE+SZD->ZD_LOJA))

			DbSelectArea("SC1")
			SC1->(DbSetOrder(1))

			lComp := IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),.T.,.F.)

		EndIf

		cPrazo	    := Alltrim(GetNewPar(IIF(cNivel=="01","CE_PARWF01","CE_PARWF02"),"000000"))
		nDias 		:= Val(Left(cPrazo,2))
		nHoras		:= Val(Substr(cPrazo,3,2))
		nMinutos	:= Val(Substr(cPrazo,5,2))

		If nOp == 1
			cTitulo := "Aprovação de Divergência em Nível 01 (incluída)"
			cCompl	:= "inclusão de divergência feita em " + DTOC(Date()) + " as " + Time()
			cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), foi gerada a divergência abaixo."
			cAssunto := "Link para aprovação em nível 01 da divergência tipo " + cIdent
			oProcess := TWFProcess():New(cCodProc,"Aprovação da Divergência",cWFMailID)
		ElseIf nOp == 2
			cTitulo := "Aprovação de Divergência em Nível 01 (alterada)"
			cCompl	:= "alteração de divergência feita em " + DTOC(Date()) + " as " + Time()
			cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), a divergência abaixo foi alterada por " + Alltrim(UsrFullName(__cUserID)) + "."
			cAssunto := "Link para aprovação em nível 01 da divergência tipo " + cIdent
			oProcess := TWFProcess():New(cCodProc,"Aprovação da Divergência",cWFMailID)
		ElseIf nOp == 3
			cTitulo := "Exclusão de Divergência"
			cCompl	:= "exclusão de divergência feita em " + DTOC(Date()) + " as " + Time()
			cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), a divergência abaixo foi excluída por " + Alltrim(UsrFullName(__cUserID)) + "."
			cAssunto := "Exclusão da divergência tipo " + cIdent
			oProcess := TWFProcess():New(cCodProc,"Exclusão da Divergência",cWFMailID)
		ElseIf nOp == 4
			cTitulo := "Aprovação de Divergência em Nível 01 (solução informada)"
			cCompl	:= "solução informada para divergência em " + DTOC(Date()) + " as " + Time()
			cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), foi informada via " + IIF(lWF,"workflow","Protheus")
			cMsg	+= " a solução para a divergência abaixo por " + Alltrim(UsrFullName(cAprov)) + "."
			cAssunto := "Link para aprovação em nível 01 da divergência tipo " + cIdent
			oProcess := TWFProcess():New(cCodProc,"Aprovação da Divergência",cWFMailID)
		ElseIf nOp == 5
			cTitulo := "Aprovação de Divergência em Nível 02 (nível 01 aprovado)"
			cCompl	:= "aprovação do nível 01 da Divergência feita em " + DTOC(Date()) + " as " + Time()
			cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), foi aprovada via " + IIF(lWF,"workflow","Protheus") + " o nível "
			cMsg	+= "01 da divergência abaixo pelo aprovador(a) " + Alltrim(UsrFullName(cAprov)) + "."
			cAssunto := "Link para aprovação em nível 02 da divergência tipo " + cIdent
			oProcess := TWFProcess():New(cCodProc,"Aprovação da Divergência",cWFMailID)
		EndIf

		U_COM44PRO(@oProcess)

		If nOp == 1 .Or. nOp == 2 .Or. nOp == 4
			oProcess:NewTask("Aprovação da Divergência",IIF(lFinanc,"\Workflow\html\ZCOMW17.HTML","\Workflow\html\ZCOMW16.HTML"))
		ElseIf nOp == 3
			oProcess:NewTask("Exclusão de Divergência",IIF(lFinanc,"\Workflow\html\ZCOMW12.HTML","\Workflow\html\ZCOMW11.HTML"))
		ElseIf nOp == 5
			oProcess:NewTask("Aprovação da Divergência",IIF(lFinanc,"\Workflow\html\ZCOMW25.HTML","\Workflow\html\ZCOMW24.HTML"))
		EndIf

		oHtml := oProcess:oHtml
		oHtml:ValByName("HTML_TITULO","Divergência")
		oHtml:ValByName("DV_DATE",GravaData(Date(),.T.,5))
		oHtml:ValByName("DV_TIME",Time())
		oHtml:ValByName("DV_CHAVE",cChave)
		oHtml:ValByName("DV_CODPROC",cCodProc)
		oHtml:ValByName("DV_IDUSR",__cUserID)

		If nOp != 3
			oHtml:ValByName("DV_TP_DV",SZD->ZD_DIVERG)
			oHtml:ValByName("DV_NIVEL",cNivel)
			oHtml:ValByName("DV_IDAPROV",cUsrApr)
			oHtml:ValByName("DV_CODAPROV",_cCodApr)
			oHtml:ValByName("DV_GRPAPROV",SZD->ZD_A_GAPR)
			oHtml:ValByName("DV_PRAZO_AV",cPrazo)
		EndIf

		oHtml:ValByName("DV_TITULO",cTitulo)
		oHtml:ValByName("DV_INFO",cMsg)

		//Detalhes da Divergencia
		oHtml:ValByName("DV_FILIAL",SZD->ZD_FILIAL + " - " + Alltrim(SM0->M0_FILIAL))
		oHtml:ValByName("DV_DATA",GravaData(SZD->ZD_DATA,.T.,5))
		oHtml:ValByName("DV_DIVERG",SZD->ZD_DIVERG + "-" + Capital(Alltrim(Posicione("SX5",1,xFilial("SX5")+"Z8" + SZD->ZD_DIVERG ,"X5_DESCRI"))) )
		oHtml:ValByName("DV_USRDIV",Alltrim(SZD->ZD_SOLICIT) + " - " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_SOLICIT))))
		oHtml:ValByName("DV_SERIE",Alltrim(SZD->ZD_SERIE))
		oHtml:ValByName("DV_NUM",Alltrim(SZD->ZD_NUM))
		oHtml:ValByName("DV_TIPO",Alltrim(SZD->ZD_TIPO))
		oHtml:ValByName("DV_FORNEC",SZD->ZD_FORNECE + "/" + SZD->ZD_LOJA + " - " + Alltrim(SZD->ZD_NREDUZ))

		If lFinanc
			oHtml:ValByName("DV_PARCELA",Alltrim(SZD->ZD_PARCELA))
			oHtml:ValByName("DV_CC",Alltrim(SZD->ZD_A_CC) + " - " + Alltrim(Posicione("CTT",1,xFilial("CTT")+SZD->ZD_A_CC,"CTT_DESC01")))
		Else
			oHtml:ValByName("DV_ITEMNF",Alltrim(SZD->ZD_ITEMNF))
			oHtml:ValByName("DV_PEDIDO",Alltrim(SZD->ZD_PEDIDO))
			oHtml:ValByName("DV_ITEMPC",Alltrim(SZD->ZD_ITEMPC))
			oHtml:ValByName("DV_PROD",Alltrim(SZD->ZD_PRODUTO))
			oHtml:ValByName("DV_TES",Alltrim(SZD->ZD_TES) +  " - " + Alltrim(Posicione("SF4",1,xFilial("SF4")+SZD->ZD_TES,"F4_TEXTO")))
			oHtml:ValByName("DV_DESCPROD",IIF(!Empty(Alltrim(SD1->D1_CDESCRI)),Alltrim(SD1->D1_CDESCRI),Alltrim(SB1->B1_DESC)))
			oHtml:ValByName("DV_QTDNF",Alltrim(Transform(SD1->D1_QUANT,X3Picture("D1_QUANT"))))
			oHtml:ValByName("DV_QTDPC",IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),Alltrim(Transform(SC7->C7_QUANT,X3Picture("C7_QUANT"))),""))
			oHtml:ValByName("DV_VLRNF",Alltrim(Transform(SD1->D1_VUNIT,X3Picture("D1_VUNIT"))))
			oHtml:ValByName("DV_MOEDANF", " R$ ")  // Adriano Guedes chamado 294070 em 23/08/2014
			oHtml:ValByName("DV_VLRPC",IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),Alltrim(Transform(SC7->C7_PRECO,X3Picture("C7_PRECO"))),""))
			oHtml:ValByName("DV_MOEDAPC",IIF(SZD->ZD_MOEDAPC < 2," R$ ", IIF(SZD->ZD_MOEDAPC = 2," US$ ",""))) // Adriano Guedes chamado 294070 em 23/08/2014
			oHtml:ValByName("DV_TITNF",Alltrim(Transform(SD1->D1_TOTAL,X3Picture("D1_TOTAL"))))
			oHtml:ValByName("DV_TITPC",IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),Alltrim(Transform(SC7->C7_TOTAL,X3Picture("C7_TOTAL"))),""))
		EndIf

		// Ricardo Lima - 29/06/16
		_cMoedaDiv := GetAdvFVal("SE2","E2_MOEDA",XFILIAL("SE2") + SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_PARCELA,6,"")
		_cVLRCRZ   := GetAdvFVal("SE2","E2_VLCRUZ",XFILIAL("SE2") + SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_PARCELA,6,"")
		_cVLROrig  := GetAdvFVal("SE2","E2_VALOR",XFILIAL("SE2") + SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_PARCELA,6,"")

		IF _cVLRCRZ = SZD->ZD_VALOR .AND. _cVLROrig = _cVLRCRZ .AND. _cMoedaDiv = 1
			_cMoedaDiv := " R$ "
		elseIF _cVLRCRZ = SZD->ZD_VALOR .AND. _cVLROrig != _cVLRCRZ
			_cMoedaDiv := " R$ "
		elseIF _cVLRCRZ = SZD->ZD_VALOR .AND. _cVLROrig = _cVLRCRZ .AND. _cMoedaDiv != 1
			_cMoedaDiv := IIF(_cMoedaDiv=2," US$ ",IIF(_cMoedaDiv=9," EUR ", IIF(_cMoedaDiv=8," Libra Ester. ",iif( _cMoedaDiv=1," R$ "," "))))
		ENDIF

		oHtml:ValByName("DV_VLRDV", Alltrim(Transform(SZD->ZD_VALOR,"@E 999,999,999.99")))
		oHtml:ValByName("DV_MOEDADV", " R$ ")  // Adriano Guedes chamado 294070 em 23/08/2014
		oHtml:ValByName("DV_SITUA",Iif(Empty(SZD->ZD_SOLUCAO),"Não Solucionada",Iif(Empty(SZD->ZD_USULIB),"Pendente N1",Iif(Empty(SZD->ZD_USULIBF),"Pendente N2","Aprovada"))) )
		oHtml:ValByName("DV_PROCID",oProcess:fProcessID)

		// Alex Borges 13/05/2014
		If !lFinanc
			dbSelectArea("SE2")
			SE2->(dbSetOrder(6))
			If DbSeek(xFilial("SE2")+SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_PARCELA)
				// Ricardo lima - 29/06/16
				//_cMoedaDiv := IIF(SE2->E2_MOEDA=2," US$ ",IIF(SE2->E2_MOEDA=9," EUR ", IIF(SE2->E2_MOEDA=8," Libra Ester. ",iif( SE2->E2_MOEDA=1," R$ "," "))))
				oHtml:ValByName("DV_DTORIG",IIF(!Empty(SE2->E2_VENCORI),GravaData(SE2->E2_VENCORI,.T.,5),""))
				oHtml:ValByName("DV_DTINF", IIF(!Empty(SE2->E2_VENCTO) ,GravaData(SE2->E2_VENCTO ,.T.,5),""))
				oHtml:ValByName("DV_DTNEW", IIF(!Empty(SZD->ZD_DTVENC1),GravaData(SZD->ZD_DTVENC1,.T.,5),""))
				oHtml:ValByName("DV_VLRNDF",Alltrim(Transform(SZD->ZD_VLRNDF,"@E 999,999,999.99")))
			EndIf
		EndIf

		//Solucao
		oHtml:ValByName("DV_DTSOL",IIF(!Empty(SZD->ZD_DATA),GravaData(SZD->ZD_DATA,.T.,5),""))
		oHtml:ValByName("DV_USRSOL",IIF(!Empty(Alltrim(SZD->ZD_USUAR)),Alltrim(SZD->ZD_USUAR) + " - " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_USUAR))),""))
		oHtml:ValByName("DV_TXTSOL",Alltrim(SZD->ZD_SOLUCAO))

		If nOp = 3 .Or. nOp == 5
			//Liberacao Nivel 01
			oHtml:ValByName("DV_DTLIB1",IIF(!Empty(SZD->ZD_DTLIB1),GravaData(SZD->ZD_DTLIB1,.T.,5),""))
			oHtml:ValByName("DV_LIBNV1",IIF(SZD->ZD_LIBERA=="S","Sim","Não"))
			oHtml:ValByName("DV_USRLIB1",IIF(!Empty(Alltrim(SZD->ZD_USULIB)),Alltrim(SZD->ZD_USULIB) + " - " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_USULIB))),""))
		EndIf

		If nOp == 3
			//Liberacao Nivel 02
			oHtml:ValByName("DV_DTLIB2",IIF(!Empty(SZD->ZD_DTLIB2),GravaData(SZD->ZD_DTLIB1,.T.,5),""))
			oHtml:ValByName("DV_LIBNV2",IIF(SZD->ZD_LIBFIN=="S","Sim","Não"))
			oHtml:ValByName("DV_USRLIB2",IIF(!Empty(Alltrim(SZD->ZD_USULIBF)),Alltrim(SZD->ZD_USULIBF) + " - " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_USULIBF))),""))
		EndIf

		oHtml:ValByName("DV_TP_OP",cCompl)
		If !lAmbOfic
			oHtml:ValByName("MSG_TESTE","ATENÇÃO! Processo executado em ambiente de testes. Não tem valor oficial.")
		EndIf

		If nOp != 3
			oProcess:bReturn := "U_COM46RET()"
			If _lEnvTime
				oProcess:bTimeOut := {{"U_COM46OUT()",nDias,nHoras,nMinutos}}
			EndIf

			oProcess:cTo  := NIL
			oProcess:cCC  := NIL
			oProcess:cBCC := NIL

			cMailID    := oProcess:Start("\WORKFLOW\CROWN")
			cHtmlFile  := cMailID + ".htm"
			cMailTo    := "mailto:" + AllTrim(GetMV("MV_WFMAIL"))
			cHtmlTexto := WFLoadFile("\WORKFLOW\CROWN\" + cHtmlFile)
			cHtmlTexto := StrTran(cHtmlTexto,cMailTo,"WFHTTPRET.APL")
			WFSaveFile("\WORKFLOW\CROWN\" + cHtmlFile + "l",cHtmlTexto)
			fErase("\WORKFLOW\CROWN\" + cHtmlFile)
			cProcID := oProcess:fProcessID

			RecLock("SZD",.F.)
			SZD->ZD_A_WFID 	:= cProcID
			SZD->ZD_A_MID	:= cMailID
			SZD->(MsUnLock())

			oProcess:NewTask("Montagem e envio de link aprovar divergência nível 01","\Workflow\html\ZCOMW02.HTML")

			If nOp == 1
				cMsgLink := "Foi gerada a divergência do tipo " + cIdent + " na Filial " +  Alltrim(SM0->M0_FILIAL)
				cMsgLink += " pelo(a) usuário(a) " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_SOLICIT))) + ". Para aprovar o nível 01 da divergência"
				cTitLink := "Aprovação de Divergência em Nível 01 (incluída)"
			ElseIf nOp == 2
				cMsgLink := "O(a) usuário(a) " + Alltrim(UsrFullName(__cUserID)) + " alterou em " + DTOC(Date()) + " as " + Time()
				cMsgLink += " a divergência do tipo " + cIdent + " gerada na Filial " + Alltrim(SM0->M0_FILIAL) + ". Para aprovar o nível 01 da divergência"
				cTitLink := "Aprovação de Divergência em Nível 01 (alterada)"
			ElseIf nOp == 4
				cMsgLink := "O(a) usuário(a) " + Alltrim(UsrFullName(cAprov)) + " informou em " + DTOC(Date()) + " as " + Time() + " via " + IIF(lWF,"workflow","Protheus")
				cMsgLink += " a solução para divergência do tipo " + cIdent + " gerada na Filial " + Alltrim(SM0->M0_FILIAL) + ". Para aprovar o nível 01 da divergência"
				cTitLink := "Aprovação de Divergência em Nível 01 (solução informada)"
			ElseIf nOp == 5
				cMsgLink := "O(a) aprovador(a) " + Alltrim(UsrFullName(cAprov)) + " aprovou em " + DTOC(Date()) + " as " + Time() + " via " + IIF(lWF,"workflow","Protheus")
				cMsgLink += " o nível 01 da divergência tipo " + cIdent + " gerada na Filial " + Alltrim(SM0->M0_FILIAL)
				cMsgLink += " pelo(a) usuário(a) " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_SOLICIT))) + ". "
				cMsgLink += "Para aprovar o nível 02 da divergência"
				cTitLink := "Aprovação de Divergência em Nível 02 (aprovado nível 01)"
			EndIf

			oHtml := oProcess:oHtml
			oHtml:ValByName("SC_DATE",GravaData(Date(),.T.,5))
			oHtml:ValByName("SC_TIME",Time())
			oHtml:ValByName("WF_TITULO",cTitLink)
			oHtml:ValByName("WF_OP","aprovador(a)")
			oHtml:ValByName("WF_DESC",cMsgLink)
			oHtml:ValByName("WF_LINK",cURL + "/WORKFLOW/" + cHtmlFile+ "l")

			If !Empty(SZD->ZD_PEDIDO)

				cAprov1 := ""
				cAprov2 := ""

				cQuery := " SELECT CR_NIVEL, AK_NOME
				cQuery += "  FROM " + RetSqlName("SCR") + " CR,
				cQuery += "       " + RetSqlName("SAK") + " AK
				cQuery += " WHERE CR_FILIAL = AK_FILIAL "
				cQuery += "  AND CR_APROV = AK_COD "
				cQuery += "  AND CR_FILIAL = '"+SZD->ZD_FILIAL+"' "
				cQuery += "  AND CR_NUM = '"+SZD->ZD_PEDIDO+"' "
				cQuery += "   AND CR_STATUS = '03' "
				cQuery += "  AND CR.D_E_L_E_T_ <> '*' "
				cQuery += "  AND AK.D_E_L_E_T_ <> '*' "

				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"TRBAPV",.T.,.T.)

				dbSelectArea("TRBAPV")
				TRBAPV->(dbGoTop())
				While TRBAPV->(!Eof())
					If TRBAPV->CR_NIVEL = '01'
						cAprov1 := TRBAPV->AK_NOME
					Else
						cAprov2 := TRBAPV->AK_NOME
					EndIf
					TRBAPV->(dbSkip())
				EndDo
				TRBAPV->(dbCloseArea())

				//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
				//Adicionado Divergencia B
				If SZD->ZD_DIVERG != "B"
					oHtml:ValByName("WF_MSG","Aprovadores do Pedido de compra")
				Else
					oHtml:ValByName("WF_MSG","Aprovadores da Devolução de Cliente ARMC")
				Endif
				oHtml:ValByName("WF_APROV1", "Nivel 1 - " + cAprov1 )					//Andre
				oHtml:ValByName("WF_APROV2", "Nivel 2 - " + cAprov2 )					//Andre
			EndIf

		EndIf

		oProcess:cSubject := cAssunto
		cDest := Lower(Alltrim(UsrRetMail(cUsrApr)))

		If lAmbOfic
			If Empty(cDest)
				If !lWF
					Alert("Aprovador " + Alltrim(UsrFullName(cUsrApr)) + " sem e-mail cadastrado. Não será enviado e-mail para o aprovador.")
				EndIf
				oProcess:Track("100013","Aprovador " + Alltrim(UsrFullName(cUsrApr)) + " sem e-mail. Não foi enviado e-mail para o aprovador")
			Else
				oProcess:cTo := cDest
				oProcess:Track("100014",IIF(nOp==3,"Aviso ","Link ") + "enviado para o e-mail: " + cDest)
			EndIf
		Else
			cDest := ""
			If Empty(cDest)
				If cNivel == "01"
					cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX09","X5_DESCRI")))
				Else
					cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX10","X5_DESCRI")))
				EndIf
			EndIf
			oProcess:Track("100014",IIF(nOp==3,"Aviso ","Link ") + "enviado para o e-mail: " + cDest)
			oProcess:cTo := cDest
		EndIf

		cMailID := oProcess:Start()
		cProcID := oProcess:fProcessID

		If nOp == 3
			RecLock("SZD",.F.)
			SZD->ZD_A_WFID 	:= cProcID
			SZD->ZD_A_MID	:= cMailID
			SCR->(MsUnLock())
		EndIf

		If nOp != 3 .AND. !lFinanc

			If !Empty(Alltrim(SF1->F1_A_MID))
				DbSelectArea("WF3")
				WF3->(DbSetOrder(1))
				If WF3->(DbSeek(xFilial("WF3")+SF1->F1_A_WFID))
					cProcNF := WF3->WF3_PROC
				Else
					cProcNF := "100001"
				EndIf

				oProcess := TWFProcess():New(cProcNf,"Divergência aguardando aprovação nível " + cNivel,SF1->F1_A_MID)
				U_COM44PRO(@oProcess)
			EndIf

			If lComp
				If SC7->C7_TIPO == 1
					If !Empty(Alltrim(SC7->C7_A_MID))
						oProcess := TWFProcess():New("100001","Divergência aguardando aprovação nível " + cNivel,SC7->C7_A_MID)
						U_COM44PRO(@oProcess)
					EndIf

					If SC1->(DbSeek(xFilial("SC1")+SC7->C7_NUMSC+SC7->C7_ITEMSC))
						If !Empty(Alltrim(SC1->C1_A_MID))
							oProcess := TWFProcess():New("100001","Divergência aguardando aprovação nível " + cNivel,SC1->C1_A_MID)
							U_COM44PRO(@oProcess)
						EndIf
					EndIf
				Else
					If !Empty(Alltrim(SC7->C7_A_MID))
						oProcess := TWFProcess():New("100002","Divergência aguardando aprovação nível " + cNivel,SC7->C7_A_MID)
						U_COM44PRO(@oProcess)
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	UsrFullName(__cUserID)

	RestArea(aAreaSCR)
	RestArea(aAreaSAK)
	RestArea(aAntAtu)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM46RET ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa o retorno da aprovacao da divergencia.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³10/05/17³364041 ³Atualizando dados da Devolução        ³±±
±±³			      ³        ³       ³conforme retorno da aprovação ou não  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM46RET(oProcess)

	Local _lEnvSoli := GetNewPar("CE_PARWF03",.T.)
	Local _lEnvComp := GetNewPar("CE_PARWF04",.T.)
	Local cTpDv
	Local cChave
	Local cNivel
	Local cCodApr
	Local cUsrApr
	Local cIdent
	Local lFinanc
	Local nVal
	Local cStatus
	Local cOpAprov
	Local _dDtAprN1  := sTod("")
	Local _cCodAprN1 := ""
	Local _cUsrSoluc := ""
	Local _cSolucao  := ""
	Local _cMotRecu  := ""
	Local _nVlrAprN1 := 0
	Local _nTxAprN1  := 0

	Private nSAKLimite	:= 0
	Private nSCSSaldo	:= 0
	Private nSCSMoeda	:= 0
	Private nZDValor	:= 0

	oHtml     := oProcess:oHtml
	cTpDv	  := oHtml:RetByName("DV_TP_DV")
	cChave	  := oHtml:RetByName("DV_CHAVE")
	cNivel	  := oHtml:RetByName("DV_NIVEL")
	cCodApr	  := oHtml:RetByName("DV_CODAPROV")
	cUsrApr	  := oHtml:RetByName("DV_IDAPROV")
	cOpAprov  := oHtml:RetByName("DV_APROV")
	_cMotRecu := oHtml:RetByName("DV_TXTRECSOL")

	//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
	//Adicionado Divergencia B
	lFinanc	:= IIF( cTpDv $ "3#6#B", .T., .F.)

	dbSelectArea("SZD")
	If lFinanc
		SZD->(dbSetOrder(3))
	Else
		SZD->(dbSetOrder(4))
	EndIf
	If SZD->(dbSeek(cChave))

		//Felipe - 14/07/15 - Tratamento para recusa de solucao da divergencia
		If cOpAprov == "A"

			nVal := U_COM46LIM(cCodApr)
			If nVal = 0 .AND. cNivel == "01" .AND. !VLDUSRN1(cUsrApr,cCodApr) //Valida se nao eh o mesmo que solucionou
				nVal := 4
			ElseIf nVal = 0 .AND. cNivel == "02" .AND. !VLDUSRN1(cUsrApr,cCodApr) //Valida se nao eh o mesmo que solucionou
				nVal := 4
			ElseIf nVal = 0 .AND. cNivel == "02" .AND. !VLDUSRN2(cUsrApr,cCodApr) //Valida se nao eh o mesmo que aprovou N1
				nVal := 3
			EndIf

			If nVal == 0
				dbSelectArea("SCS")
				SCS->(dbSetOrder(2))
				If SCS->(dbSeek(xFilial("SCS")+cCodApr+DTOS(CTOD('01' + '/' + Str(Month(Date())) + '/' + Str(Year(Date()))))))

					RecLock("SCS",.F.)
					SCS->CS_SALDO-=nZDValor
					SCS->(MsUnlock())

					If cNivel == "01"
						RecLock("SZD",.F.)
						SZD->ZD_LIBERA  := "S"
						SZD->ZD_USULIB  := UsrRetName(cUsrApr)
						SZD->ZD_DTLIB1  := Date()
						SZD->ZD_A_CDUS1 := cUsrApr
						SZD->(MsUnlock())

						//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
						//Adicionado Divergencai B
						If SZD->ZD_DIVERG = "B"
							dbSelectArea("ZA4")
							dbSetOrder( 6 )			//filial + numero + prefixo + parcela
							If dbSeek( xFilial("ZA4") + SZD->ZD_NUM + SZD->ZD_SERIE + SZD->ZD_PARCELA )
								If RecLock("ZA4", .F.)
									ZA4->ZA4_UAPRN1 := cUsrApr
									ZA4->ZA4_DAPRN1 := dDatabase
									ZA4->ZA4_STATUS	:= "1"
									MsUnLock()
								Endif
							Endif

							//Retornando tabela ativa
							dbSelectArea("SZD")
						Endif

					Else
						RecLock("SZD",.f.)
						SZD->ZD_LIBFIN  := "S"
						SZD->ZD_USULIBF := UsrRetName(cUsrApr)
						SZD->ZD_DTLIB2  := Date()
						SZD->ZD_A_CDUS2 := cUsrApr
						SZD->(MsUnlock())

						//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
						//Adicionado Divergencia B
						If SZD->ZD_DIVERG = "B"
							dbSelectArea("ZA4")
							dbSetOrder( 6 )			//filial + numero + prefixo + parcela
							If dbSeek( xFilial("ZA4") + SZD->ZD_NUM + SZD->ZD_SERIE + SZD->ZD_PARCELA )
								If RecLock("ZA4", .F.)
									ZA4->ZA4_UAPRN2 := cUsrApr
									ZA4->ZA4_DAPRN2 := dDatabase
									ZA4->ZA4_STATUS	:= "3"
									MsUnLock()
								Endif
							Endif

							//Retornando tabela ativa
							dbSelectArea("SZD")
						Endif

						U_COM46LIB() //Verifica e libera titulo no Financeiro
					EndIf

					If _lEnvSoli .OR. ( !Empty(SZD->ZD_PEDIDO) .AND. _lEnvComp )
						U_COM46PRO(5,cUsrApr,cNivel,.T.,.F.,,cCodApr) //Manda email ao solicitante, comprador e aprovador
					Else
						U_COM44ENC( "100003" , SZD->ZD_A_WFID) //Encerra o processo
						If cNivel == "01"
							U_COM46APR(5,"02",cUsrApr,,,.T.) //Manda email ao aprovador N2
						EndIf
					EndIf

				EndIf
			Else
				oProcess:Finish()
				U_COM46NAO(cCodApr,cUsrApr,cNivel,nVal)
			EndIf

		Else //Felipe - 14/07/15 - Recusa de solucao da divergencia

			//ATUALIZA VARIAVEIS
			_dDtAprN1  := SZD->ZD_DTLIB1
			_cCodAprN1 := SZD->ZD_A_CDUS1
			_cUsrSoluc := Alltrim(SZD->ZD_USUAR)
			_cSolucao  := Alltrim(SZD->ZD_SOLUCAO)
			_nVlrAprN1 := SZD->ZD_VALOR

			//LIMPA CAMPOS ATUALIZADOS PELA SOLUCAO DA DIVERGENCIA
			SZD->(Reclock("SZD",.F.))
			SZD->ZD_DATA    := sTod("")
			SZD->ZD_USUAR   := ""
			SZD->ZD_SOLUCAO := ""
			SZD->ZD_VENCTIT := sTod("")
			SZD->ZD_A_RECSO := Iif(Empty(_cMotRecu),"WF - NAO INFORMADO MOTVO",Alltrim(_cMotRecu))
			SZD->ZD_A_USREC := UsrRetName(cUsrApr)
			SZD->ZD_A_HRECU := Time()
			SZD->ZD_A_DTREC := Date()
			If SZD->ZD_DIVERG = '8'
				SZD->ZD_DTVENC1 := sTod("")
			Endif
			If SZD->ZD_DIVERG = '2'
				SZD->ZD_DTVENC2 := sTod("")
				SZD->ZD_CCNDF   := ""
				SZD->ZD_OBSNDF  := ""
				SZD->ZD_VLRNDF  := 0
			Endif

			If cNivel == "02"
				//LIMPA CAMPOS ATUALIZADOS PELA APROVACAO N1
				SZD->ZD_LIBERA  := ""
				SZD->ZD_USULIB  := ""
				SZD->ZD_DTLIB1  := sTod("")
				SZD->ZD_A_CDUS1 := ""
			EndIf

			//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
			//Adicionado Divergencia B
			If SZD->ZD_DIVERG = "B"
				dbSelectArea("ZA4")
				dbSetOrder( 6 )			//filial + numero + prefixo + parcela
				If dbSeek( xFilial("ZA4") + SZD->ZD_NUM + SZD->ZD_SERIE + SZD->ZD_PARCELA )
					If RecLock("ZA4", .F.)
						ZA4->ZA4_UAPRN2 := ""
						ZA4->ZA4_DAPRN2 := CTOD("  /  /  ")
						ZA4->ZA4_UAPRN2 := ""
						ZA4->ZA4_DAPRN2 := CTOD("  /  /  ")
						ZA4->ZA4_STATUS	:= "2"	//ZA4_STATUS ( 0=Bloqueado;1=Aprovado N1;2=Aguar. Aprovação N1/N2;3=Aguar. ARMC;4=Aguard. NFE;5=Processo Finalizado )
						ZA4->ZA4_NUM	:= SPACE( 09 )
						ZA4->ZA4_SERIE	:= SPACE( 03 )
						ZA4->ZA4_PARCEL	:= SPACE( 01 )
						MsUnLock()

						//Pesquisando Titulo provisório e excluindo o mesmo para permitir exclusão/alteração da armc
						dbSelectArea("SE1")
						dbSetOrder( 1 )
						If dbSeek( xFilial("SE1") + SZD->ZD_SERIE + SZD->ZD_NUM + SZD->ZD_PARCELA + MVPROVIS )
							If RecLock("SZD", .F. )
								dbDelete()
								MsUnlock()
							Endif
						Endif

					Endif
				Endif

				//Retornando tabela ativa
				dbSelectArea("SZD")
			Endif

			SZD->(MsUnlock())

			//SE DIVERGENCIA TEM VALOR E JA APROVADO N1
			If _nVlrAprN1 > 0 .AND. cNivel == "02"

				//POSICIONA NO APROVADOR N1
				dbSelectArea("SAK")
				dbSetOrder(2)
				If dbSeek( xFilial("SAK") + _cCodAprN1)

					//POSICIONA NA ALCADA DO APROVADOR N1 NO MES QUE LIBEROU
					dbSelectArea("SCS")
					dbSetOrder(2)
					If dbSeek( xFilial("SCS") + SAK->AK_COD + dToS(cToD('01' + '/' + Str(Month(_dDtAprN1)) + '/' + Str(Year(_dDtAprN1)))))

						//VERIFICA SE A ALCADA EH EM DOLAR
						If SCS->CS_MOEDA = 2
							_nTxAprN1  := U_COM63TAX(_dDtAprN1)
							_nVlrAprN1 := _nVlrAprN1 / _nTxAprN1
						Endif
						SCS->(Reclock("SCS",.F.))
						SCS->CS_SALDO := SCS->CS_SALDO + _nVlrAprN1
						SCS->(MsUnlock())

					Endif
				EndIf
			Endif

			//ENVIA EMAIL A QUEM SOLUCIONOU E APROVADOR N1
			U_COM63EML(_cUsrSoluc,_cCodAprN1,_cSolucao,Alltrim(UsrRetName(cUsrApr)),.F.)

		EndIf

	EndIf

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM46LIM ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consiste limite de aprovacao do aprovador.		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM46LIM(cAprov)

	Local nRet			:= 2
	Local dSCSData		:= CTOD("  /  /  ")
	Local cSAKAKCOD		:= ""
	Local nDolar		:= 0

	DbSelectArea("SAK")
	SAK->(DbSetOrder(1))
	If SAK->(DbSeek(xFilial("SAK")+cAprov))

		MaSalAlc(SAK->AK_COD,CTOD('01' + '/' + Str(MONTH(Date())) + '/' + Str(YEAR(Date()))),.T.)

		nSAKLimite := SAK->AK_LIMMAX

		DbSelectArea("SCS")
		SCS->(DbSetOrder(2))
		If SCS->(DbSeek(xFilial("SCS")+SAK->AK_COD+DTOS(CTOD('01' + '/' + Str(MONTH(Date())) + '/' + Str(YEAR(Date()))))))
			nSCSSaldo := SCS->CS_SALDO
			dSCSData  := SCS->CS_DATA
			nSCSMoeda := SCS->CS_MOEDA
			cSAKAKCOD := SAK->AK_COD

			If nSCSMoeda == 2
				DbSelectArea("SM2")
				SM2->(DbSetOrder(1))
				If SM2->(DbSeek(Date()))
					nDolar := SM2->M2_MOEDA2
				Else
					nDolar := 1
				EndIf

				If nDolar <= 0
					nDolar := 1
				EndIf

				nZDValor := SZD->ZD_VALOR / nDolar
			Else
				nZDValor := SZD->ZD_VALOR
			EndIf

			//If nZDValor > nSAKLimite aqui // Alex Borges - 18/01/2018 - Chamado 362811
			If  !U_ALUCOM78(nZDValor,SZD->ZD_A_GAPR,SAK->AK_A_NIVEL,SAK->AK_COD)
				nRet := 1	//Sem Limite na SAK
			ElseIf nZDValor > nSCSSaldo
				nRet := 2	//Sem saldo na SCS
			Else
				nRet := 0
			Endif
		Else
			nRet := 2 //Sem saldo na SCS
		Endif
	Else
		nRet := 2 //Sem Saldo na SCS
	Endif

Return(nRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM46NAO ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Envia email p/ aprovador quando nao aprovada a divergencia ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³10/05/17³364041 ³Ajustado parametro lFinanc para       ³±±
±±³			      ³        ³       ³contemplar divergencia por Devolucao  ³±±
±±³			      ³        ³       ³de Cliente ARMC						  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM46NAO(cCodApr,cUsrApr,cNivel,nVal)

	Local lAmbOfic  := IIF(Alltrim(Upper(GetEnvServer())) $ Alltrim(Upper(GetNewPar("CE_AMBOFWF",""))),.T.,.F.)
	Local cDest		:= ""
	Local cChave	:= ""
	Local cCodProc	:= "100003"
	Local lContinua	:= .T.

	//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
	//Adicionado Divergencia B
	Local lFinanc	:= IIF( SZD->ZD_DIVERG $ "3#6#B", .T., .F.)

	Local lComp		:= .F.
	Local cTitulo
	Local cMsg
	Local cCompl
	Local cAssunto
	Local cProcWF
	Local cWFMailID
	Local cURL
	Local cIdent

	Set Century On

	If lFinanc
		cChave := SZD->ZD_FILIAL+SZD->ZD_NUM+SZD->ZD_SERIE+SZD->ZD_PARCELA+SZD->ZD_TIPO+SZD->ZD_FORNECE+SZD->ZD_LOJA
		cIdent := SZD->ZD_DIVERG + "-" + Capital(Alltrim(Posicione("SX5",1,xFilial("SX5")+"Z8" + SZD->ZD_DIVERG ,"X5_DESCRI"))) + " | " + Alltrim(SZD->ZD_SERIE) + "/" + Alltrim(SZD->ZD_NUM) +;
		"/" + Alltrim(SZD->ZD_PARCELA) + "/" + Alltrim(SZD->ZD_TIPO) + "/" + Alltrim(SZD->ZD_FORNECE) + "/" + Alltrim(SZD->ZD_LOJA)
	Else
		cChave := SZD->ZD_FILIAL+SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_ITEMNF+SZD->ZD_DIVERG
		cIdent := SZD->ZD_DIVERG + "-" + Capital(Alltrim(Posicione("SX5",1,xFilial("SX5")+"Z8" + SZD->ZD_DIVERG ,"X5_DESCRI"))) + " | " + Alltrim(SZD->ZD_SERIE) + "/" + Alltrim(SZD->ZD_NUM) +;
		"/" + Alltrim(SZD->ZD_TIPO) + "/" + Alltrim(SZD->ZD_ITEMNF) + "/" + Alltrim(SZD->ZD_FORNECE) + "/" + Alltrim(SZD->ZD_LOJA)
	EndIf

	cProcWF		:= SZD->ZD_A_WFID
	cWFMailID	:= SZD->ZD_A_MID
	cURL        := Alltrim(GetNewPar(IIF(lAmbOfic,"CE_URLPROD","CE_URLTEST"),""))

	If !lFinanc
		DbSelectArea("SC7")
		SC7->(dbSetOrder(1))
		SC7->(DbSeek(xFilial("SC7")+SZD->ZD_PEDIDO+SZD->ZD_ITEMPC))

		DbSelectArea("SA2")
		SA2->(DbSetOrder(1))
		SA2->(DbSeek(xFilial("SA2")+SZD->ZD_FORNECE+SZD->ZD_LOJA))

		DbSelectArea("SB1")
		SB1->(DbSetOrder(1))
		SB1->(DbSeek(xFilial("SB1")+SZD->ZD_PRODUTO))

		DbSelectArea("SD1")
		SD1->(DbSetOrder(1))
		SD1->(DbSeek(xFilial("SD1")+SZD->ZD_NUM+SZD->ZD_SERIE+SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_PRODUTO+SZD->ZD_ITEMNF))

		DbSelectArea("SF1")
		SF1->(DbSetOrder(1))
		SF1->(DbSeek(xFilial("SF1")+SZD->ZD_NUM+SZD->ZD_SERIE+SZD->ZD_FORNECE+SZD->ZD_LOJA))

		DbSelectArea("SC1")
		SC1->(DbSetOrder(1))

		lComp		:= IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),.T.,.F.)
	EndIf

	If nVal == 1
		cTitulo := "Limite para Aprovação de Divergência em Nível " + cNivel + " Ultrapassado"
		cCompl	:= "limite para aprovar a Divergência ultrapassado em " + DTOC(Date()) + " as " + Time()
		cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), a divergência abaixo não foi aprovada via workflow por ter ultrapassado o limite de aprovação. "
		cMsg	+= "Limite disponível: " + IIF(nSCSMoeda<2,"R$",Alltrim(A097Moeda(nSCSMoeda))) + " " + Alltrim(Transform(nSAKLimite,X3Picture("AK_LIMITE"))) + "."
		cAssunto := "Limite ultrapassado para aprovar em nível " + cNivel + " a divergência tipo " + cIdent
		oProcess := TWFProcess():New(cCodProc,"Limite Ultrapassado para Aprovar a Divergência",cWFMailID)
	ElseIf nVal == 2
		cTitulo := "Insuficiência de Saldo para Aprovação de Divergência em Nível " + cNivel
		cCompl	:= "insuficiência de saldo para aprovar a Divergência em " + DTOC(Date()) + " as " + Time()
		cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), a divergência abaixo não foi aprovada via workflow por insuficiência de saldo. "
		cMsg	+= "Saldo disponível: " + IIF(nSCSMoeda<2,"R$",Alltrim(A097Moeda(nSCSMoeda))) + " " + Alltrim(Transform(nSCSSaldo,X3Picture("AK_LIMITE"))) + "."
		cAssunto := "Insuficiência de saldo para aprovar em nível " + cNivel + " a divergência tipo " + cIdent
		oProcess := TWFProcess():New(cCodProc,"Insuficiência de Saldo para Aprovar a Divergência",cWFMailID)
	ElseIf nVal == 3
		cTitulo := "Divergência já Aprovada em Nível 01 pelo Aprovador"
		cCompl	:= "tentativa em " + DTOC(Date()) + " as " + Time() + " de aprovar a divergência já aprovada pelo aprovador em nível 01"
		cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), a divergência abaixo não foi aprovada via workflow por estar aprovada em nível 01 pelo mesmo aprovador."
		cAssunto := "Divergência tipo " + cIdent + " já aprovada em nível 01 pelo aprovador"
		oProcess := TWFProcess():New(cCodProc,"Divergência já Aprovada em Nível 01 pelo Aprovador",cWFMailID)
	ElseIf nVal == 4
		cTitulo := "Divergência Solucionada pelo Aprovador"
		cCompl	:= "tentativa em " + DTOC(Date()) + " as " + Time() + " de aprovar a divergência que foi solucionada pelo aprovador"
		cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), a divergência abaixo não foi aprovada via workflow pois foi solucionada pelo mesmo aprovador."
		cAssunto := "Divergência tipo " + cIdent + " solucionada pelo aprovador"
		oProcess := TWFProcess():New(cCodProc,"Divergência Solucionada pelo Aprovador",cWFMailID)
	EndIf

	U_COM44PRO(@oProcess)

	If cNivel == "01"
		oProcess:NewTask("Aprovação da Divergência",IIF(lFinanc,"\Workflow\html\ZCOMW19.HTML","\Workflow\html\ZCOMW18.HTML"))
	Else
		oProcess:NewTask("Aprovação da Divergência",IIF(lFinanc,"\Workflow\html\ZCOMW27.HTML","\Workflow\html\ZCOMW26.HTML"))
	EndIf

	oHtml := oProcess:oHtml

	oHtml:ValByName("HTML_TITULO","Divergência")
	oHtml:ValByName("DV_DATE",GravaData(Date(),.T.,5))
	oHtml:ValByName("DV_TIME",Time())
	oHtml:ValByName("DV_TP_DV",SZD->ZD_DIVERG)
	oHtml:ValByName("DV_CHAVE",cChave)
	oHtml:ValByName("DV_NIVEL",cNivel)
	oHtml:ValByName("DV_CODPROC",cCodProc)
	oHtml:ValByName("DV_IDAPROV",cUsrApr)
	oHtml:ValByName("DV_CODAPROV",cCodApr)
	oHtml:ValByName("DV_TITULO",cTitulo)
	oHtml:ValByName("DV_INFO",cMsg)

	//Detalhes da Divergencia
	oHtml:ValByName("DV_FILIAL",SZD->ZD_FILIAL + " - " + Alltrim(SM0->M0_FILIAL))
	oHtml:ValByName("DV_DATA",GravaData(SZD->ZD_DTVENC,.T.,5))
	oHtml:ValByName("DV_DIVERG",SZD->ZD_DIVERG + "-" + Capital(Alltrim(Posicione("SX5",1,xFilial("SX5")+"Z8" + SZD->ZD_DIVERG ,"X5_DESCRI"))) )
	oHtml:ValByName("DV_USRDIV",Alltrim(SZD->ZD_SOLICIT) + " - " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_SOLICIT))))
	oHtml:ValByName("DV_SERIE",Alltrim(SZD->ZD_SERIE))
	oHtml:ValByName("DV_NUM",Alltrim(SZD->ZD_NUM))
	oHtml:ValByName("DV_TIPO",Alltrim(SZD->ZD_TIPO))
	oHtml:ValByName("DV_FORNEC",SZD->ZD_FORNECE + "/" + SZD->ZD_LOJA + " - " + Alltrim(SZD->ZD_NREDUZ))

	If lFinanc
		oHtml:ValByName("DV_PARCELA",Alltrim(SZD->ZD_PARCELA))
		oHtml:ValByName("DV_CC",Alltrim(SZD->ZD_A_CC) + " - " + Alltrim(Posicione("CTT",1,xFilial("CTT")+SZD->ZD_A_CC,"CTT_DESC01")))
	Else
		oHtml:ValByName("DV_ITEMNF",Alltrim(SZD->ZD_ITEMNF))
		oHtml:ValByName("DV_PEDIDO",Alltrim(SZD->ZD_PEDIDO))
		oHtml:ValByName("DV_ITEMPC",Alltrim(SZD->ZD_ITEMPC))
		oHtml:ValByName("DV_PROD",Alltrim(SZD->ZD_PRODUTO))
		oHtml:ValByName("DV_TES",Alltrim(SZD->ZD_TES) +  " - " + Alltrim(Posicione("SF4",1,xFilial("SF4")+SZD->ZD_TES,"F4_TEXTO")))
		oHtml:ValByName("DV_DESCPROD",IIF(!Empty(Alltrim(SD1->D1_CDESCRI)),Alltrim(SD1->D1_CDESCRI),Alltrim(SB1->B1_DESC)))
		oHtml:ValByName("DV_QTDNF",Alltrim(Transform(SD1->D1_QUANT,X3Picture("D1_QUANT"))))
		oHtml:ValByName("DV_QTDPC",IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),Alltrim(Transform(SC7->C7_QUANT,X3Picture("C7_QUANT"))),""))
		oHtml:ValByName("DV_VLRNF",Alltrim(Transform(SD1->D1_VUNIT,X3Picture("D1_VUNIT"))))
		oHtml:ValByName("DV_MOEDANF"," R$ ")// Adriano Guedes chamado 294070 em 23/08/2014
		oHtml:ValByName("DV_VLRPC",IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),Alltrim(Transform(SC7->C7_PRECO,X3Picture("C7_PRECO"))),""))
		oHtml:ValByName("DV_MOEDAPC",IIF(SZD->ZD_MOEDAPC < 2," R$ ", IIF(SZD->ZD_MOEDAPC = 2," US$ ",""))) // Adriano Guedes chamado 294070 em 23/08/2014
		oHtml:ValByName("DV_TITNF",Alltrim(Transform(SD1->D1_TOTAL,X3Picture("D1_TOTAL"))))
		oHtml:ValByName("DV_TITPC",IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),Alltrim(Transform(SC7->C7_TOTAL,X3Picture("C7_TOTAL"))),""))
	EndIf

	// Ricardo Lima - 29/06/16
	_cMoedaDiv := GetAdvFVal("SE2","E2_MOEDA",XFILIAL("SE2") + SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_PARCELA,6,"")
	_cVLRCRZ   := GetAdvFVal("SE2","E2_VLCRUZ",XFILIAL("SE2") + SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_PARCELA,6,"")
	_cVLROrig  := GetAdvFVal("SE2","E2_VALOR",XFILIAL("SE2") + SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_PARCELA,6,"")
	IF _cVLRCRZ = SZD->ZD_VALOR .AND. _cVLROrig = _cVLRCRZ .AND. _cMoedaDiv = 1
		_cMoedaDiv := " R$ "
	elseIF _cVLRCRZ = SZD->ZD_VALOR .AND. _cVLROrig != _cVLRCRZ
		_cMoedaDiv := " R$ "
	elseIF _cVLRCRZ = SZD->ZD_VALOR .AND. _cVLROrig = _cVLRCRZ .AND. _cMoedaDiv != 1
		_cMoedaDiv := IIF(_cMoedaDiv=2," US$ ",IIF(_cMoedaDiv=9," EUR ", IIF(_cMoedaDiv=8," Libra Ester. ",iif( _cMoedaDiv=1," R$ "," "))))
	ENDIF
	oHtml:ValByName("DV_VLRDV", Alltrim(Transform(SZD->ZD_VALOR,"@E 999,999,999.99")))
	oHtml:ValByName("DV_MOEDADV"," R$ ")// Adriano Guedes chamado 294070 em 23/08/2014
	oHtml:ValByName("DV_SITUA",Iif(Empty(SZD->ZD_SOLUCAO),"Não Solucionada",Iif(Empty(SZD->ZD_USULIB),"Pendente N1",Iif(Empty(SZD->ZD_USULIBF),"Pendente N2","Aprovada"))) )
	oHtml:ValByName("DV_PROCID",oProcess:fProcessID)

	//Solucao
	oHtml:ValByName("DV_DTSOL",IIF(!Empty(SZD->ZD_DATA),GravaData(SZD->ZD_DATA,.T.,5),""))
	oHtml:ValByName("DV_USRSOL",IIF(!Empty(Alltrim(SZD->ZD_USUAR)),Alltrim(SZD->ZD_USUAR) + " - " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_USUAR))),""))
	oHtml:ValByName("DV_TXTSOL",Alltrim(SZD->ZD_SOLUCAO))

	If cNivel == "02"
		//Dados da Liberacao Nivel 01
		oHtml:ValByName("DV_DTLIB1",IIF(!Empty(SZD->ZD_DTLIB1),GravaData(SZD->ZD_DTLIB1,.T.,5),""))
		oHtml:ValByName("DV_LIBNV1",IIF(SZD->ZD_LIBERA=="S","Sim","Não"))
		oHtml:ValByName("DV_USRLIB1",IIF(!Empty(Alltrim(SZD->ZD_USULIB)),Alltrim(SZD->ZD_USULIB) + " - " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_USULIB))),""))
	EndIf

	oHtml:ValByName("DV_TP_OP",cCompl)

	If !lAmbOfic
		oHtml:ValByName("MSG_TESTE","ATENÇÃO! Processo executado em ambiente de testes. Não tem valor oficial.")
	EndIf

	oProcess:cSubject := cAssunto
	cDest := Lower(Alltrim(UsrRetMail(cUsrApr)))

	If lAmbOfic
		If Empty(cDest)
			oProcess:Track("100013","Aprovador " + Alltrim(UsrFullName(cUsrApr)) + " sem e-mail. Não foi enviado e-mail para o aprovador")
		Else
			oProcess:cTo := cDest
			oProcess:Track("100014","Aviso enviado para o e-mail: " + cDest)
		EndIf
	Else
		cDest := ""
		If Empty(cDest)
			If cNivel == "01"
				cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX09","X5_DESCRI")))
			Else
				cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX10","X5_DESCRI")))
			EndIf
		EndIf
		oProcess:cTo := cDest
	EndIf

	oProcess:Start()

	WFSendMail({cEmpAnt,cFilAnt})

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VLDUSRN1 ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se nao eh o mesmo aprovador que solucionou	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VLDUSRN1(cUsrApr,cCodApr)

	Local _lRet := .T.

	If UPPER(Alltrim(Substr(SZD->ZD_USUAR,1,10))) $ UPPER(Alltrim(SubStr(UsrRetName(cUsrApr),1,10)))
		_lRet := .F.
	EndIf

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VLDUSRN2 ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se nao eh o mesmo aprovador N1 e N2 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VLDUSRN2(cUsrApr,cCodApr)

	Local _lRet := .T.

	If UPPER(Alltrim(Substr(SZD->ZD_USULIB,1,10))) $ UPPER(Alltrim(SubStr(UsrRetName(cUsrApr),1,10)))
		_lRet := .F.
	EndIf

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM46LIB ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de liberacao do titulo com divergencia no financeiro³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³10/05/17³364041 ³Adicionado condição IF para satisfazer³±±
±±³			      ³        ³       ³divergencia por Devolucao de Cliente  ³±±
±±³			      ³        ³       ³ARMC             				  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM46LIB()

	Local aAntArea    := GetArea()
	Local aE1Area     := SE1->(GetArea())
	Local aE2Area     := SE2->(GetArea())
	Local _cZDSerie   := ""
	Local _cZDNum     := ""
	Local _cZDFornece := ""
	Local _cZDLoja    := ""
	Local _cZDParcela := ""
	Local _cQuery     := ""
	Local lLibera     := .T.
	Local lAmbOfic  := IIF(Alltrim(Upper(GetEnvServer())) $ Alltrim(Upper(GetNewPar("CE_AMBOFWF",""))),.T.,.F.) // Alex Borges 31/07/2014 Chamado 301935

	dbSelectArea("SZD")

	_cZDNum     := SZD->ZD_NUM
	_cZDSerie   := SZD->ZD_SERIE
	_cZDTipo    := SZD->ZD_TIPO
	_cZDProduto := SZD->ZD_PRODUTO
	_cZDFornece := SZD->ZD_FORNECE
	_cZDLoja    := SZD->ZD_LOJA
	_cZDParcela := SZD->ZD_PARCELA
	_cZDnome    := SZD->ZD_NREDUZ // Alex Borges 31/07/2014 - Chamado 301935

	If SZD->ZD_DIVERG <> '6'

		If Select("SZDTMP") > 0
			SZDTMP->(dbCloseArea())
		EndIf
		_cQuery := " SELECT COUNT(*) QTDREG FROM " + RetSqlName("SZD") + " SZD "
		_cQuery += " WHERE ZD_FILIAL = '" + xFilial("SZD") + "' AND "
		_cQuery += " ZD_NUM = '" + _cZDNum + "' AND "
		_cQuery += " ZD_SERIE = '" + _cZDSerie + "' AND "
		_cQuery += " ZD_FORNECE = '" + _cZDFornece + "' AND "
		_cQuery += " ZD_LOJA = '" + _cZDLoja + "' AND "
		_cQuery += " ZD_LIBFIN = ' ' AND "
		_cQuery += " ZD_USULIBF = ' ' AND "
		_cQuery += " SZD.D_E_L_E_T_ = ' ' "
		_cQuery += " ORDER BY ZD_FILIAL,ZD_NUM,ZD_SERIE,ZD_FORNECE,ZD_LOJA "
		_cQuery := ChangeQuery(_cQuery)
		MemoWrite("\SYSTEM\QUERY\COM46LIB.SQL",_cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"SZDTMP",.T.,.T.)

		dbSelectArea("SZDTMP")
		SZDTMP->(dbGoTop())
		If SZDTMP->QTDREG > 0
			lLibera :=.F.
		EndIf
		SZDTMP->(dbCloseArea())

	Endif

	lMsErroAuto := .F.

	If lLibera

		//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
		//Adicionado condição PR para satisfazer projeto de devoluçao de cliente - armc
		If AllTrim( _cZDTipo ) = "PR"

			dbSelectArea("SE1")
			dbSetOrder( 1 )
			dbSeek( xFilial("SE1") + SZD->ZD_SERIE + _cZDNUM + _cZDParcela + MVPROVIS )
			If RecLock("SE1", .F. )
				SE1->E1_A_DIVER := "N"
				MsUnlock()
			Endif

		ElseIf _cZDTipo == "NCC"

			dbSelectArea("SE1")
			dbSetOrder(2)
			dbSeek( xFilial("SE1") + _cZDFORNECE + _cZDLOJA + _cZDSERIE + _cZDNUM + _cZDParcela + _cZDTipo )
			If RecLock("SE1",.F.)
				SE1->E1_A_DIVER := "N"
				MsUnlock()
			Endif

		Else
			// Alex Borges - 30/04/2014 - Chamado 296131
			lAtualizaTit := .T.
			//Alex Borges -  07/05/2014 - Chamado 296131
			If SZD->ZD_DIVERG = '2' .AND. !Empty(SZD->ZD_DTVENC2)
				// Cria o título NDF
				/* RICARDO LIMA - 17/11/14 */
				_aSE2Incl := {	{"E2_FILIAL"	,Xfilial("SZD")   	,Nil},;
				{"E2_A_CC"		,SZD->ZD_CCNDF   	,Nil},;
				{"E2_PREFIXO" 	,"NDF" 				,Nil},;
				{"E2_NUM"	  	,SZD->ZD_NUM 		,Nil},;
				{"E2_PARCELA" 	,SZD->ZD_PARCELA   	,Nil},;
				{"E2_FORNECE" 	,SZD->ZD_FORNECE	,Nil},;
				{"E2_LOJA"	  	,SZD->ZD_LOJA     	,Nil},;
				{"E2_NATUREZ"	,GETMV("CE_NATUNDF"),Nil},;
				{"E2_TIPO"	  	,"NDF"        		,Nil},;
				{"E2_VENCTO"	,SZD->ZD_DTVENC2   	,Nil},;
				{"E2_VALOR"	,SZD->ZD_VLRNDF 		,Nil},;
				{"E2_HIST"	  	,SZD->ZD_OBSNDF		,Nil}}

				MSExecAuto({|x,y,z| Fina050(x,y,z)},_aSE2Incl,,3) //Inclusao

				If lMsErroAuto
					MostraErro()
					lAtualizaTit := .F.
				Else
					If RecLock("SZD",.f.)
						SZD->ZD_PREFNDF := SE2->E2_PREFIXO
						SZD->ZD_NUMNDF  := SE2->E2_NUM
						SZD->ZD_PARCNDF := SE2->E2_PARCELA
						SZD->(MsUnlock())
					Endif
				Endif
			Endif

			If SZD->ZD_DIVERG = '8'
				DbSelectArea("SE2")
				DbSetOrder(6)
				dbSeek(xFilial("SE2")+SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_PARCELA)
				// Altera a data de vencimento do título
				_aSE2Alt := {	{"E2_FILIAL" 	,xFilial("SE2")  	,Nil},;
				{"E2_PREFIXO" 	,SE2->E2_PREFIXO	,Nil},;
				{"E2_NUM"	  	,SE2->E2_NUM 		,Nil},;
				{"E2_PARCELA" 	,SE2->E2_PARCELA   	,Nil},;
				{"E2_TIPO"	  	,SE2->E2_TIPO      	,Nil},;
				{"E2_FORNECE" 	,SE2->E2_FORNECE	,Nil},;
				{"E2_LOJA"	  	,SE2->E2_LOJA      	,Nil},;
				{"E2_VENCTO"	,SZD->ZD_DTVENC1   	,Nil}}

				MSExecAuto({|x,y,z| Fina050(x,y,z)},_aSE2Alt,,4) //Alteração

				If lMsErroAuto
					MostraErro()
					lAtualizaTit := .F.
				Endif
			Endif

			dbSelectArea("SE2")
			dbSetOrder(6)
			dbSeek( xFilial("SE2") + _cZDFORNECE + _cZDLOJA + _cZDSERIE + _cZDNUM )
			While SE2->(!Eof()) .AND. _cZDFORNECE + _cZDLOJA + _cZDSERIE + _cZDNUM == SE2->E2_FORNECE + SE2->E2_LOJA + SE2->E2_PREFIXO + SE2->E2_NUM
				If lAtualizaTit
					If RecLock("SE2",.f.)
						SE2->E2_DIVERG := "N"
						SE2->(MsUnlock())
					Endif
				EndIf
				SE2->(dbSkip())
			End

		EndIf
	Else
		//Alex Borges 31/07/2014 - Chamado 301935
		//Dispara email para o aprovador informando que o Titulo não foi totalmente aprovado pois existe outras divergencias pendentes.
		cCodProc   := "100003"
		cWFMailID  := ""

		//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
		//Hist   : retirado linha abaixo
		//_cZDFORNECE + _cZDLOJA + _cZDSERIE + _cZDNUM + _cZDParcela + _cZDTipo

		cTitulo     := "Titulo Não Liberado para Pagamento"
		cMsg	    := "Prezado(a) Sr.(a) Solucionador(a), foi aprovada a divergencia do tipo "+ALLTRIM(SZD->ZD_DIVERG)+" do titulo "+_cZDSERIE+"-"+_cZDNUM+" do fornecedor "+ALLTRIM(_cZDnome)+" "
		cMsg	    += "mas o titulo não será liberado para pagamento, pois existem outras divergencias pendentes para liberação."
		cAssunto    := "Titulo Não Liberado para Pagamento - Outras Pendencias"

		oProcess    := TWFProcess():New(cCodProc,"Exclusão do Pedido de Compra",cWFMailID)
		U_COM44PRO(@oProcess)
		oProcess:NewTask("Envio WF de Titulos do contas a pagar que possui aprovacao pendente ","\Workflow\html\ZCOMW48.HTML")
		oProcess:cSubject := cAssunto

		oHtml := oProcess:oHtml
		oHtml:ValByName("WF_TITULO",cTitulo)
		oHtml:ValByName("WF_DESC",cMsg)

		//Define o destinatario do email
		cDest := ""
		If lAmbOfic
			cDest := Alltrim(UsrRetMail(U_COM44RID(SZD->ZD_SOLICIT)))
		Else
			cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX09","X5_DESCRI")))
		EndIf

		oProcess:cTo := cDest
		oProcess:Track(cCodProc,"Aviso Divergencia enviado para: " + cDest)

		//Dispara o email
		cMailID := oProcess:Start()
		cProcID := oProcess:fProcessID

	EndIf

	RestArea(aE1Area)
	RestArea(aE2Area)
	RestArea(aAntArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM46GRP ³ Autor ³ Felipe Geraldo        ³ Data ³ 09/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o aprovador que ira receber o workflow para diver- ³±±
±±³          ³ cias sem pededo                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM46GRP(_cGrp,_cNiv,_nVal,_cSoliSZD,_cSoluSZD,_cLibN1SZD,_cFornSZD)

	Local _aRet    := {}
	Local _aAntAtu := GetArea()
	Local _aAntSAK := SAK->(GetArea())
	Local _cQuery  := ""
	Local _cSupN1  := POSICIONE("SAK",2,xFilial("SAK")+U_COM44RID(_cLibN1SZD),"AK_APROSUP") //	Alex Borges - 01/09/2014 - Chamado 301935

	//Caso possuir um superior envia WF para o superior
	//	Alex Borges - 01/09/2014 - Chamado 301935
	If Empty(_cSupN1) .OR. _cNiv = '01'
		//Valida se ja existe o alias
		If Select("TRBSAL") > 0
			TRBSAL->(dbCloseArea())
		EndIf

		//Executa a seleção dos registros
		_cQuery	:= " SELECT * "
		_cQuery	+= " FROM " + RetSqlName("SAL") + " SAL "
		_cQuery	+= " WHERE SAL.D_E_L_E_T_ = ' ' "
		_cQuery	+= " AND AL_FILIAL = '" + xFilial("SAL") + "' "
		_cQuery	+= " AND AL_COD    = '" + _cGrp + "' "
		_cQuery	+= " AND AL_NIVEL  = '" + _cNiv + "' "
		_cQuery	+= " ORDER BY AL_A_PRIOR , AL_ITEM "
		_cQuery := ChangeQuery(_cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBSAL",.T.,.T.)

		dbSelectArea("TRBSAL")
		TRBSAL->(dbGoTop())
		While TRBSAL->(!Eof())

			dbSelectArea("SAK")
			dbSetOrder(2)
			If dbSeek( xFilial("SAK") + TRBSAL->AL_USER )

				//Felipe - 17/09/13 - Valida se o aprovador nao eh o fornecedor do titulo
				If Empty(_cFornSZD) .OR. _cFornSZD <> SAK->AK_A_FORN

					//Validacao solicitante x aprovador atual
					If !UPPER(Alltrim(Substr(_cSoliSZD,1,10))) $ UPPER(Alltrim(SubStr(UsrRetName(TRBSAL->AL_USER),1,10)))

						//Validacao solucionador x aprovador atual
						If !UPPER(Alltrim(Substr(_cSoluSZD,1,10))) $ UPPER(Alltrim(SubStr(UsrRetName(TRBSAL->AL_USER),1,10)))

							If _cNiv == "01"
								If _nVal >= SAK->AK_LIMMIN .AND. _nVal <= SAK->AK_LIMMAX
									aAdd(_aRet,{ TRBSAL->AL_USER , TRBSAL->AL_APROV })
									Exit
								EndIf
							Else
								//Validacao aprovador N1 x aprovador atual
								If !UPPER(Alltrim(Substr(_cLibN1SZD,1,10))) $ UPPER(Alltrim(SubStr(UsrRetName(TRBSAL->AL_USER),1,10)))
									//Alex Borges - 10/07/2014 - Chamado 301935
									//Verifica a hierarquia do aprovador N1
									cHierN1 := u_RetHiera("01",_cLibN1SZD)
									cHierN2 := u_RetHiera("02",TRBSAL->AL_APROV)
									If _nVal >= SAK->AK_LIMMIN .AND. _nVal <= SAK->AK_LIMMAX .AND. cHierN2 > cHierN1
										//If _nVal >= SAK->AK_LIMMIN .AND. _nVal <= SAK->AK_LIMMAX
										aAdd(_aRet,{ TRBSAL->AL_USER , TRBSAL->AL_APROV })
										Exit
									EndIf
								EndIf
							EndIf

						EndIf

					EndIf

				EndIf

			EndIf

			dbSelectArea("TRBSAL")
			TRBSAL->(dbSkip())
		End

		//Valida se ja existe o alias
		If Select("TRBSAL") > 0
			TRBSAL->(dbCloseArea())
		EndIf

	Else
		dbSelectArea("SAK")
		dbSetOrder(1)
		If dbSeek( xFilial("SAK") + _cSupN1 )
			//Verifica se o superiot possui limite
			If _nVal >= SAK->AK_LIMMIN .AND. _nVal <= SAK->AK_LIMMAX
				aAdd(_aRet,{ SAK->AK_USER , SAK->AK_COD })
			EndIf
		EndIf
	EndIf


	RestArea(_aAntSAK)
	RestArea(_aAntAtu)

Return _aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM46OUT ³ Autor ³ Felipe Geraldo        ³ Data ³ 11/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa o timeout referente ao prazo da aprovacao da      ³±±
±±³          ³ divergencia		                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³10/05/17³364041 ³Ajustado parametro lFinanc para       ³±±
±±³			      ³        ³       ³contemplar divergencia por Devolucao  ³±±
±±³			      ³        ³       ³de Cliente ARMC						  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM46OUT(oProcess)

	Local lAmbOfic  := IIF(Alltrim(Upper(GetEnvServer())) $ Alltrim(Upper(GetNewPar("CE_AMBOFWF",""))),.T.,.F.)
	Local _cEmlTime := GetNewPar("CE_PARWF07","")
	Local cDest		:= ""
	Local cChave	:= ""
	Local cCodProc	:= "100003"
	Local lComp		:= .F.
	Local cTitulo
	Local cMsg
	Local cCompl
	Local cAssunto
	Local cProcWF
	Local cWFMailID
	Local cURL
	Local cProcID
	Local cMailID
	Local cIdent
	Local cProcNF
	Local cDate
	Local cTime
	Local lFinanc
	Local cTpDv
	Local cNivel
	Local cCodApr
	Local cUsrApr
	Local cDate
	Local cTime
	Local cHtmlFile

	Set Century On

	oHtml := oProcess:oHtml

	cTpDv		:= oHtml:RetByName("DV_TP_DV")
	cChave		:= oHtml:RetByName("DV_CHAVE")
	cNivel		:= oHtml:RetByName("DV_NIVEL")
	cCodApr		:= oHtml:RetByName("DV_CODAPROV")
	cUsrApr		:= oHtml:RetByName("DV_IDAPROV")
	cDate		:= DTOC(oHtml:RetByName("DV_DATE"))
	cTime		:= oHtml:RetByName("DV_TIME")

	//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
	//Adicionado Divergencia B
	lFinanc	:= IIF( cTpDv $ "3#6#B", .T., .F.)

	DbSelectArea("SZD")

	If lFinanc
		SZD->(DbSetOrder(3))
	Else
		SZD->(DbSetOrder(4))
	EndIf

	If SZD->(DbSeek(cChave))
		If lFinanc
			cIdent := SZD->ZD_DIVERG + "-" + Capital(Alltrim(Posicione("SX5",1,xFilial("SX5")+"Z8" + SZD->ZD_DIVERG ,"X5_DESCRI"))) + " | " + Alltrim(SZD->ZD_SERIE) + "/" + Alltrim(SZD->ZD_NUM) +;
			"/" + Alltrim(SZD->ZD_PARCELA) + "/" + Alltrim(SZD->ZD_TIPO) + "/" + Alltrim(SZD->ZD_FORNECE) + "/" + Alltrim(SZD->ZD_LOJA)
		Else
			cIdent := SZD->ZD_DIVERG + "-" + Capital(Alltrim(Posicione("SX5",1,xFilial("SX5")+"Z8" + SZD->ZD_DIVERG ,"X5_DESCRI"))) + " | " + Alltrim(SZD->ZD_SERIE) + "/" + Alltrim(SZD->ZD_NUM) +;
			"/" + Alltrim(SZD->ZD_TIPO) + "/" + Alltrim(SZD->ZD_ITEMNF) + "/" + Alltrim(SZD->ZD_FORNECE) + "/" + Alltrim(SZD->ZD_LOJA)
		EndIf

		cProcWF		:= SZD->ZD_A_WFID
		cWFMailID	:= SZD->ZD_A_MID
		cHtmlFile   := Alltrim(SZD->ZD_A_MID) + ".html"
		cURL        := Alltrim(GetNewPar(IIF(lAmbOfic,"CE_URLPROD","CE_URLTEST"),""))

		If !lFinanc
			DbSelectArea("SC7")
			SC7->(dbSetOrder(1))
			SC7->(DbSeek(xFilial("SC7")+SZD->ZD_PEDIDO+SZD->ZD_ITEMPC))

			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			SB1->(DbSeek(xFilial("SB1")+SZD->ZD_PRODUTO))

			DbSelectArea("SD1")
			SD1->(DbSetOrder(1))
			SD1->(DbSeek(xFilial("SD1")+SZD->ZD_NUM+SZD->ZD_SERIE+SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_PRODUTO+SZD->ZD_ITEMNF))

			lComp		:= IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),.T.,.F.)
		EndIf

		cTitulo := "Aviso para aprovar Divergência em nível " + cNivel
		cCompl	:= "timeout (prazo de aviso ao aprovador para aprovar a Divergência em nível " + cNivel + ")"
		cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), a divergência abaixo ainda não foi aprovada em nível " + cNivel + ". "
		cMsg	+= "O link para aprovação foi enviado por e-mail em " + cDate + " as " + cTime + ". Favor verificar."
		cAssunto := "Aviso de não aprovação em nível " + cNivel + " de divergência tipo " + cIdent
		oProcess := TWFProcess():New(cCodProc,"Timeout falta aprovação da divergência",cWFMailID)

		U_COM44PRO(@oProcess)

		If cNivel == "01"
			oProcess:NewTask("Timeout falta aprovação da divergência",IIF(lFinanc,"\Workflow\html\ZCOMW39.HTML","\Workflow\html\ZCOMW38.HTML"))
		Else
			oProcess:NewTask("Timeout falta aprovação da divergência",IIF(lFinanc,"\Workflow\html\ZCOMW37.HTML","\Workflow\html\ZCOMW36.HTML"))
		EndIf

		oHtml := oProcess:oHtml
		oHtml:ValByName("HTML_TITULO","Divergência")
		oHtml:ValByName("DV_DATE",GravaData(Date(),.T.,5))
		oHtml:ValByName("DV_TIME",Time())
		oHtml:ValByName("DV_TP_DV",SZD->ZD_DIVERG)
		oHtml:ValByName("DV_CHAVE",cChave)
		oHtml:ValByName("DV_NIVEL",cNivel)
		oHtml:ValByName("DV_CODPROC",cCodProc)
		oHtml:ValByName("DV_IDAPROV",cUsrApr)
		oHtml:ValByName("DV_CODAPROV",cCodApr)
		oHtml:ValByName("WF_LOGO",cURL)
		oHtml:ValByName("DV_TITULO",cTitulo)
		oHtml:ValByName("DV_INFO",cMsg)

		//Detalhes da Divergencia
		oHtml:ValByName("DV_FILIAL",SZD->ZD_FILIAL + " - " + Alltrim(SM0->M0_FILIAL))
		oHtml:ValByName("DV_DATA",GravaData(SZD->ZD_DATA,.T.,5))
		oHtml:ValByName("DV_DIVERG",SZD->ZD_DIVERG + "-" + Capital(Alltrim(Posicione("SX5",1,xFilial("SX5")+"Z8" + SZD->ZD_DIVERG ,"X5_DESCRI")))	 )
		oHtml:ValByName("DV_USRDIV",Alltrim(SZD->ZD_SOLICIT) + " - " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_SOLICIT))))
		oHtml:ValByName("DV_SERIE",Alltrim(SZD->ZD_SERIE))
		oHtml:ValByName("DV_NUM",Alltrim(SZD->ZD_NUM))
		oHtml:ValByName("DV_TIPO",Alltrim(SZD->ZD_TIPO))
		oHtml:ValByName("DV_FORNEC",SZD->ZD_FORNECE + "/" + SZD->ZD_LOJA + " - " + Alltrim(SZD->ZD_NREDUZ))

		If lFinanc
			oHtml:ValByName("DV_PARCELA",Alltrim(SZD->ZD_PARCELA))
			oHtml:ValByName("DV_CC",Alltrim(SZD->ZD_A_CC) + " - " + Alltrim(Posicione("CTT",1,xFilial("CTT")+SZD->ZD_A_CC,"CTT_DESC01")))
		Else
			oHtml:ValByName("DV_ITEMNF",Alltrim(SZD->ZD_ITEMNF))
			oHtml:ValByName("DV_PEDIDO",Alltrim(SZD->ZD_PEDIDO))
			oHtml:ValByName("DV_ITEMPC",Alltrim(SZD->ZD_ITEMPC))
			oHtml:ValByName("DV_PROD",Alltrim(SZD->ZD_PRODUTO))
			oHtml:ValByName("DV_TES",Alltrim(SZD->ZD_TES) +  " - " + Alltrim(Posicione("SF4",1,xFilial("SF4")+SZD->ZD_TES,"F4_TEXTO")))
			oHtml:ValByName("DV_DESCPROD",IIF(!Empty(Alltrim(SD1->D1_CDESCRI)),Alltrim(SD1->D1_CDESCRI),Alltrim(SB1->B1_DESC)))
			oHtml:ValByName("DV_QTDNF",Alltrim(Transform(SD1->D1_QUANT,X3Picture("D1_QUANT"))))
			oHtml:ValByName("DV_QTDPC",IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),Alltrim(Transform(SC7->C7_QUANT,X3Picture("C7_QUANT"))),""))
			oHtml:ValByName("DV_VLRNF",Alltrim(Transform(SD1->D1_VUNIT,X3Picture("D1_VUNIT"))))
			oHtml:ValByName("DV_MOEDADV"," R$ ") // Adriano Guedes chamado 294070 em 23/08/2014
			oHtml:ValByName("DV_VLRPC",IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),Alltrim(Transform(SC7->C7_PRECO,X3Picture("C7_PRECO"))),""))
			oHtml:ValByName("DV_MOEDAPC",IIF(SZD->ZD_MOEDAPC < 2," R$ ", IIF(SZD->ZD_MOEDAPC = 2," US$ ",""))) // Adriano Guedes chamado 294070 em 23/08/2014
			oHtml:ValByName("DV_TITNF",Alltrim(Transform(SD1->D1_TOTAL,X3Picture("D1_TOTAL"))))
			oHtml:ValByName("DV_TITPC",IIF(!Empty(Alltrim(SZD->ZD_PEDIDO)).And.!Empty(Alltrim(SZD->ZD_ITEMPC)),Alltrim(Transform(SC7->C7_TOTAL,X3Picture("C7_TOTAL"))),""))
		EndIf

		// Ricardo Lima - 29/06/16
		_cMoedaDiv := GetAdvFVal("SE2","E2_MOEDA",XFILIAL("SE2") + SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_PARCELA,6,"")
		_cVLRCRZ   := GetAdvFVal("SE2","E2_VLCRUZ",XFILIAL("SE2") + SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_PARCELA,6,"")
		_cVLROrig  := GetAdvFVal("SE2","E2_VALOR",XFILIAL("SE2") + SZD->ZD_FORNECE+SZD->ZD_LOJA+SZD->ZD_SERIE+SZD->ZD_NUM+SZD->ZD_PARCELA,6,"")
		IF _cVLRCRZ = SZD->ZD_VALOR .AND. _cVLROrig = _cVLRCRZ .AND. _cMoedaDiv = 1
			_cMoedaDiv := " R$ "
		elseIF _cVLRCRZ = SZD->ZD_VALOR .AND. _cVLROrig != _cVLRCRZ
			_cMoedaDiv := " R$ "
		elseIF _cVLRCRZ = SZD->ZD_VALOR .AND. _cVLROrig = _cVLRCRZ .AND. _cMoedaDiv != 1
			_cMoedaDiv := IIF(_cMoedaDiv=2," US$ ",IIF(_cMoedaDiv=9," EUR ", IIF(_cMoedaDiv=8," Libra Ester. ",iif( _cMoedaDiv=1," R$ "," "))))
		ENDIF
		oHtml:ValByName("DV_VLRDV", Alltrim(Transform(SZD->ZD_VALOR,"@E 999,999,999.99")))
		oHtml:ValByName("DV_MOEDADV", " R$ ")// Adriano Guedes chamado 294070 em 23/08/2014
		oHtml:ValByName("DV_SITUA",Iif(Empty(SZD->ZD_SOLUCAO),"Não Solucionada",Iif(Empty(SZD->ZD_USULIB),"Pendente N1",Iif(Empty(SZD->ZD_USULIBF),"Pendente N2","Aprovada"))) )
		oHtml:ValByName("DV_PROCID",oProcess:fProcessID)

		//Solucao
		oHtml:ValByName("DV_DTSOL",IIF(!Empty(SZD->ZD_DATA),GravaData(SZD->ZD_DATA,.T.,5),""))
		oHtml:ValByName("DV_USRSOL",IIF(!Empty(Alltrim(SZD->ZD_USUAR)),Alltrim(SZD->ZD_USUAR) + " - " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_USUAR))),""))
		oHtml:ValByName("DV_TXTSOL",Alltrim(SZD->ZD_SOLUCAO))

		If cNivel == "02"
			//Liberacao Nivel 01
			oHtml:ValByName("DV_DTLIB1",IIF(!Empty(SZD->ZD_DTLIB1),GravaData(SZD->ZD_DTLIB1,.T.,5),""))
			oHtml:ValByName("DV_LIBNV1",IIF(SZD->ZD_LIBERA=="S","Sim","Não"))
			oHtml:ValByName("DV_USRLIB1",IIF(!Empty(Alltrim(SZD->ZD_USULIB)),Alltrim(SZD->ZD_USULIB) + " - " + Alltrim(UsrFullName(U_COM44RID(SZD->ZD_USULIB))),""))
		EndIf

		oHtml:ValByName("WF_LINK",cURL + "/WORKFLOW/" + cHtmlFile) //Felipe 02/09/13 - Inclusao do link no email do timeout
		oHtml:ValByName("DV_TP_OP",cCompl)

		If !lAmbOfic
			oHtml:ValByName("MSG_TESTE","ATENÇÃO! Processo executado em ambiente de testes. Não tem valor oficial.")
		EndIf

		oProcess:cSubject := cAssunto
		If Empty(_cEmlTime)
			cDest := Alltrim(UsrRetMail(cUsrApr))
		Else
			cDest := Alltrim(_cEmlTime)
		EndIf

		If lAmbOfic
			If Empty(cDest)
				oProcess:Track("100013","Aprovador " + Alltrim(UsrFullName(cUsrApr)) + " sem e-mail. Não foi enviado e-mail para o aprovador")
			Else
				oProcess:cTo := cDest
				oProcess:Track("100014","Aviso enviado para o e-mail: " + cDest)
			EndIf
		Else
			If Empty(cDest)
				If cNivel == "01"
					cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX09","X5_DESCRI")))
				Else
					cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX10","X5_DESCRI")))
				EndIf
			EndIf
			oProcess:cTo := cDest
			oProcess:Track("100014","Aviso enviado para o e-mail: " + cDest)
		EndIf

		oProcess:Start()

	EndIf

	WFSendMail({cEmpAnt,cFilAnt})

Return()


User Function RetHiera(cNivel,cAprovador)

	cHierarquia := ""
	aAreaSAK := SAK->(GetArea())
	dbSelectArea("SAK")
	If cNivel = "01"
		PswOrder(2)
		// Busca o id do usuario do aprovador
		If PswSeek(cAprovador)
			_aUser:= PswRet(1)
			_Id := _aUser[1][1]
			dbSetOrder(2)
			If dbSeek(xFilial("SAK")+_Id)
				cHierarquia := SAK->AK_A_HIERA
			EndIf
		EndIf

	Else
		dbSetOrder(1)
		If dbSeek(xFilial("SAK")+cAprovador)
			cHierarquia := SAK->AK_A_HIERA
		EndIf
	EndIf

	RestArea(aAreaSAK)

Return cHierarquia
