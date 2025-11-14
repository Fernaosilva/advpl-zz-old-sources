#include "protheus.ch"

#DEFINE VALMERC		1  // Valor total do mercadoria
#DEFINE VALDESC		2  // Valor total do desconto
#DEFINE FRETE		3  // Valor total do Frete
#DEFINE VALDESP		4  // Valor total da despesa
#DEFINE TOTF1		5  // Total de Despesas Folder 1
#DEFINE TOTPED		6  // Total do Pedido
#DEFINE SEGURO		7  // Valor total do seguro
#DEFINE TOTF3		8  // Total utilizado no Folder 3
#DEFINE IMPOSTOS	9  // Array contendo Os Valores de Impostos Exibidos no ListBox
#DEFINE	 NTRIB		10 // Valor das despesas nao tributadas - Portugal
#DEFINE TARA		11 // Valor da Tara - Portugal       

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUCOM44 ³ Autor ³ Felipe Geraldo - MRC  ³ Data ³ 03/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de envio de email WF para solicitantes e aprovadores³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACOM - PROJETO A009/13 SEA - CHAMADO 275364             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Acao (0=Envio Solic/1=Envio Ap N1/2=Envio Ap N2)   ³±±
±±³          ³ ExpC2 - Numero do Pedido									  ³±±
±±³          ³ ExpX3 - Grupo de Aprovacao ou Solicitantes   			  ³±±
±±³          ³ ExpN4 - Tp Operacao (3=Inclusao/4=Alteracao/5=Exclusao)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador    ³ Data   ³Chamado³ Motivo da Alteracao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³02/09/13³ 275364³ Inclusao do link no email do timeout ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³09/09/13³ 279428³Verifica parametro p/ enviar emails   ³±±
±±³               ³        ³       ³de aviso a solicitante, comprador e   ³±±
±±³               ³        ³       ³aprovador							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³03/04/14³291549 ³Gravar DATA liberacao N1 campo        ³±±
±±³               ³        ³       ³CR_A_LIBN1							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³28/07/14³301935 ³Projeto SEA II. Ajuste da rotina para ³±±
±±³               ³        ³       ³considerar PC de import vindo pelo EIC³±±
±±³               ³05/11/14³       ³Identificado um problema no envio da  ³±±
±±³               ³        ³       ³msg de insuficiencia de saldo.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³12/11/14³309404 ³ Adiciona a condicao de pagto no WF   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³12/11/14³308416 ³ Adiciona a taxa do dolar dos ultimos ³±±
±±³               ³        ³       ³ pedidos				   			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³21/11/14³308416 ³ Adiciona a taxa do dolar do pedido   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges    ³11/02/15³315190 ³Adaptacao da rotina para reenvio de WF³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges    ³09/06/16³339907 ³Caso o aprovador N1 que gerou o pedido³±±
±±³               ³        ³       ³de compra não poderá enviar WF pra ele³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³02/01/17³358103 ³Inclusao de impostos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³18/07/17³362811 ³Ajuste da variavel aValores           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM44(_nAcao,_cNumDoc,_xGrpSol,_nOper,_cCodApr,_cUsrApr)

//Variaveis Locais
Local _aAtuAnt := GetArea()
Local _aSC3Ant := SC3->(GetArea())
Local _aSC7Ant := SC7->(GetArea())

If _nAcao = 0 //Envia email para solicitante e comprador
	MsgRun("Processando Workflow ao solicitante. Aguarde...","",{|| CursorWait(), COM44SOL(_cNumDoc,_xGrpSol,_nOper) ,CursorArrow()})
ElseIf _nAcao = 1 //Envia email para aprovador N1
	MsgRun("Processando Workflow ao aprovador N1. Aguarde...","",{|| CursorWait(), COM44AN1(_cNumDoc,_xGrpSol,_nOper) ,CursorArrow()})	
Else //Envia email para aprovador N2
	MsgRun("Processando Workflow ao aprovador N2. Aguarde...","",{|| CursorWait(), COM44AN2(xFilial("SC7")+_cNumDoc,_cCodApr,_cUsrApr,_xGrpSol) ,CursorArrow()})		
EndIf

//Restaura Areas
RestArea(_aSC3Ant)
RestArea(_aSC7Ant)
RestArea(_aAtuAnt)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM44SOL ³ Autor ³ Felipe Geraldo        ³ Data ³ 03/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Envia email para solicitante da SC						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM44SOL(_cNumDoc,_aSolic,_nOper)

//Variaveis Locais
Local _aCodProd  := {}
Local _aUltComp  := {}
Local lAmbOfic   := IIF(Alltrim(Upper(GetEnvServer())) $ Alltrim(Upper(GetNewPar("CE_AMBOFWF",""))),.T.,.F.)
Local cURL       := Alltrim(GetNewPar(IIF(lAmbOfic,"CE_URLPROD","CE_URLTEST"),""))
Local cChave     := xFilial("SC7") + _cNumDoc
Local _cNumPAR   := ""
Local _cMoedaSC7 := ""
Local _cCondPg   := "" //Felipe - 12/11/14 - Condicao de pagto do PC no WF
Local cDestSol
Local cDestComp
Local cTitulo
Local cMsg
Local cCompl
Local nTipo
Local cAlias
Local cAssunto
Local cFilPC	
Local cNumPC	
Local dEmisPC	
Local cProcWF	
Local cWFMailID
Local cSolicPC
Local cCodProc
Local cProcID
// Alex Borges - 23/06/17
Private oHtml
Private oProcess
Private aValores := {0,0,0,0,0,0,0,0,{{'','',0,0,0}},0,0}  // Alex Borges - 17/07/17

//Posiciona no registro da SC7
dbSelectArea("SC7")
SC7->(dbSetOrder(1))
SC7->(dbSeek(cChave))
    
//Atualiza as variaveis
cFilPC	   := SC7->C7_FILIAL
cNumPC	   := SC7->C7_NUM
dEmisPC	   := SC7->C7_EMISSAO
cProcWF	   := SC7->C7_A_WFID
cWFMailID  := SC7->C7_A_MID
nTipo	   := SC7->C7_TIPO
_cMoedaSC7 := GetNewPar("MV_MOEDA"+Alltrim(Str(SC7->C7_MOEDA)),"REAL")
_cCondPg   := Alltrim(SC7->C7_COND) + " - " + Alltrim(Posicione("SE4",1,xFilial("SE4")+SC7->C7_COND,"E4_DESCRI")) //Felipe - 12/11/14 - Condicao de pagto do PC no WF
             
If nTipo = 1
	cCodProc := "100001"
	cAlias	 := "SC1"
Else
	cCodproc := "100002"
	cAlias	 := "SC3"
EndIf

//Encerra os processos anteriores
If _nOper == 5 .AND. !Empty(Alltrim(cProcWF))
	U_COM44ENC(cCodProc , cProcWF)
EndIf

//Alex Borges 28/07/2014 - Chamado 301935
If !Empty(SC7->C7_NUMIMP)
    aValores := U_GetValor(xFilial("SC7")+SC7->C7_NUM)
EndIf
    
dbSelectArea(cAlias)
(cAlias)->(dbSetOrder(1))

If _nOper = 3
	If nTipo = 1
		cTitulo := "Inclusão de Pedido de Compra"
		cCompl	:= "inclusão de Pedido de Compra"	
		cMsg	:= "Prezado(a) Sr.(a) Solicitante, foi criado o pedido de compra abaixo."
		cAssunto := "Inclusão do PC " + SC7->C7_NUM
		oProcess := TWFProcess():New(cCodProc,"Criação do Pedido de Compra")
		oProcess:NewTask("Inclusão Pedido Compra","\Workflow\html\ZCOMW05.HTML")
		oProcess:Track("100021","PC número " + cNumPC + " incluído")
	Else
		cTitulo := "Inclusão de Autorização de Entrega"
		cCompl	:= "inclusão de Autorização de Entrega"	
		cMsg	:= "Prezado(a) Sr.(a) Comprador(a), foi criada a autorização de entrega abaixo."
		cAssunto := "Inclusão da AE " + SC7->C7_NUM
		oProcess := TWFProcess():New(cCodProc,"Criação da Autorização de Entrega")
		oProcess:NewTask("Inclusão Autorização de Entrega","\Workflow\html\ZCOMW05.HTML")		
		oProcess:Track("100001","AE número " + cNumPC + " incluída")
	EndIf
ElseIf _nOper = 4
	If nTipo = 1
		cTitulo := "Alteração de Pedido de Compra"
		cCompl	:= "alteração de Pedido de Compra feita em " + DTOC(Date()) + " as " + Time()
		cMsg	:= "Prezado(a) Sr.(a) Solicitante, o pedido de compra abaixo foi alterado por " + Alltrim(UsrFullName(__cUserID)) + "."
		cAssunto := "Alteração do PC " + SC7->C7_NUM
		oProcess := TWFProcess():New(cCodProc,"Alteração do Pedido de Compra",cWFMailID)
		U_COM44PRO(@oProcess)
		oProcess:NewTask("Alteração Pedido Compra","\Workflow\html\ZCOMW05.HTML")
		oProcess:Track("100022","PC número " + cNumPC + " alterado")
	Else
		cTitulo := "Alteração da Autorização de Entrega"
		cCompl	:= "alteração da Autorização de Entrega feita em " + DTOC(Date()) + " as " + Time()
		cMsg	:= "Prezado(a) Sr.(a) Comprador(a), a autorização de entrega abaixo foi alterada por " + Alltrim(UsrFullName(__cUserID)) + "."
		cAssunto := "Alteração da AE " + SC7->C7_NUM
		oProcess := TWFProcess():New(cCodProc,"Alteração da Autorização de Entrega",cWFMailID)		
		U_COM44PRO(@oProcess)
		oProcess:NewTask("Alteração Autorização de Entrega","\Workflow\html\ZCOMW05.HTML")
		oProcess:Track("100002","AE número " + cNumPC + " alterada")
	EndIf
Else
	If nTipo = 1
		cTitulo := "Exclusão de Pedido de Compra"
		cCompl	:= "exclusão de Pedido de Compra feita em " + DTOC(Date()) + " as " + Time()
		cMsg	:= "Prezado(a) Sr.(a) Solicitante, o pedido de compra abaixo foi excluído por " + Alltrim(UsrFullName(__cUserID)) + "."
		cAssunto := "Exclusão do PC " + SC7->C7_NUM
		oProcess := TWFProcess():New(cCodProc,"Exclusão do Pedido de Compra",cWFMailID)
		U_COM44PRO(@oProcess)
		oProcess:NewTask("Exclusão Pedido Compra","\Workflow\html\ZCOMW05.HTML")
		oProcess:Track("100023","PC número " + cNumPC + " excluído")
	Else
		cTitulo := "Exclusão da Autorização de Entrega"
		cCompl	:= "exclusão da Autorização de Entrega feita em " + DTOC(Date()) + " as " + Time()
		cMsg	:= "Prezado(a) Sr.(a) Comprador(a), a autorização de entrega abaixo foi excluída por " + Alltrim(UsrFullName(__cUserID)) + "."
		cAssunto := "Exclusão da AE " + SC7->C7_NUM
		oProcess := TWFProcess():New(cCodProc,"Exclusão da Autorização de Entrega",cWFMailID)			
		U_COM44PRO(@oProcess)
		oProcess:NewTask("Exclusão Autorização de Entrega","\Workflow\html\ZCOMW05.HTML")
		oProcess:Track("100003","AE número " + cNumPC + " excluída")
	EndIf
EndIf

oHtml := oProcess:oHtml
oHtml:ValByName("HTML_TITULO",IIF(nTipo=1,"Pedido de Compra","Autorização de Entrega"))
oHtml:ValByName("PCAE_DATE",GravaData(Date(),.T.,5))
oHtml:ValByName("PCAE_TIME",Time())
oHtml:ValByName("PCAE_CHAVE",cChave)
oHtml:ValByName("PCAE_CODPROC",cCodProc)
oHtml:ValByName("PCAE_IDUSR",__cUserID)
oHtml:ValByName("PCAE_TITULO",cTitulo)
oHtml:ValByName("PCAE_INFO",cMsg)
oHtml:ValByName("PCAE_FILIAL",cFilPC + " - " + Alltrim(SM0->M0_FILIAL))
oHtml:ValByName("PCAE_LCB2",IIF(nTipo=1,"Número do Pedido","Número da Autorização"))
oHtml:ValByName("PCAE_NUM",cNumPC)
oHtml:ValByName("PCAE_EMISSAO",GravaData(dEmisPC,.T.,5))
oHtml:ValByName("PCAE_lCB4",IIF(nTipo=1,"Solicitante","Contratante"))
oHtml:ValByName("PCAE_FORNECEDOR",SC7->C7_FORNECE + "/" + SC7->C7_LOJA + " - " + Alltrim(Posicione("SA2",1,xFilial("SA2")+SC7->C7_FORNECE+SC7->C7_LOJA,"A2_NOME")))
oHtml:ValByName("PCAE_COMPRADOR",Alltrim(UsrFullName(U_COM44RID(SC7->C7_COMPRAD))))
oHtml:ValByName("PCAE_PROCID",oProcess:fProcessID)
oHtml:ValByName("PCAE_TP_OP",cCompl)
oHtml:ValByName("PCAE_LIT1",IIF(nTipo=1,"Item PC","Item AE"))
oHtml:ValByName("PCAE_LIT8",IIF(nTipo=1,"Número SC","Número CP"))
oHtml:ValByName("PCAE_LIT9",IIF(nTipo=1,"Item SC","Item CP"))

If !lAmbOfic
	oHtml:ValByName("MSG_TESTE","ATENÇÃO! Processo executado em ambiente de testes. Não tem valor oficial.")
EndIf

While !SC7->(EOF()) .And.SC7->C7_FILIAL+SC7->C7_NUM == cChave
	_cNumPAR := ""
	AADD(oHtml:ValByName("PCAE_ITEM.ITEM"),SC7->C7_ITEM)
	AADD(oHtml:ValByName("PCAE_ITEM.PRODUTO"),Alltrim(SC7->C7_PRODUTO))
	AADD(oHtml:ValByName("PCAE_ITEM.DESC"),Alltrim(SC7->C7_DESCRI))
	AADD(oHtml:ValByName("PCAE_ITEM.QTDE"),Alltrim(Transform(SC7->C7_QUANT,X3Picture("C7_QUANT"))))
	AADD(oHtml:ValByName("PCAE_ITEM.PR_UNIT"),Alltrim(Transform(SC7->C7_PRECO,X3Picture("C7_PRECO"))))
	AADD(oHtml:ValByName("PCAE_ITEM.PR_TOTAL"),Alltrim(Transform(SC7->C7_TOTAL,X3Picture("C7_TOTAL"))))
	AADD(oHtml:ValByName("PCAE_ITEM.PRAZO_ENT"),GravaData(SC7->C7_DATPRF,.T.,5))
	AADD(oHtml:ValByName("PCAE_ITEM.SC_CP"),SC7->C7_NUMSC)
	AADD(oHtml:ValByName("PCAE_ITEM.IT_SC_PC"),SC7->C7_ITEMSC)
	AADD(oHtml:ValByName("PCAE_ITEM.IT_CC"),Alltrim(SC7->C7_CC))
	If nTipo = 1
		_cNumPAR := Alltrim(Posicione("SC1",1,xFilial("SC1") + SC7->C7_NUMSC + SC7->C7_ITEMSC,"C1_PARNUM"))		
	Else
		_cNumPAR := Alltrim(SC7->C7_PARNUM)
	EndIf
	AADD(oHtml:ValByName("PCAE_ITEM.IT_PAR"),Iif(!Empty(_cNumPAR),Alltrim(Posicione("ZZA",1,xFilial("ZZA")+_cNumPAR,"ZZA_DESC")),""))

	//Email do comprador
	cDestComp := Alltrim(UsrRetMail(U_COM44RID(SC7->C7_COMPRAD)))

	//Ultimas Compras
	If aScan( _aCodProd , Alltrim(SC7->C7_PRODUTO) ) = 0

		//Soh adiciona uma vez cada produto do pedido
		aAdd(_aCodProd,Alltrim(SC7->C7_PRODUTO))
		
		//Retorna os dados das ultimas 3 compras do produto
		_aUltComp := U_COM44ULT(SC7->C7_FILIAL,Alltrim(SC7->C7_PRODUTO))
	
		//Se o produto ja teve entrada
		If Len(_aUltComp) > 0
			AADD(oHtml:ValByName("ULT.COD_PROD"),Alltrim(SC7->C7_PRODUTO))
			AADD(oHtml:ValByName("ULT.COD_FOR1"),_aUltComp[1,1])
			AADD(oHtml:ValByName("ULT.QUANTIDADE1"),Alltrim(Transform(_aUltComp[1,2],X3Picture("C7_QUANT"))))
			AADD(oHtml:ValByName("ULT.PRC_UNIT1"),Alltrim(Transform(_aUltComp[1,3],X3Picture("C7_PRECO"))))
			AADD(oHtml:ValByName("ULT.DTDIGIT1"),GravaData(StoD(_aUltComp[1,4]),.T.,5))
			AADD(oHtml:ValByName("ULT.TAXA1"),Alltrim(Transform(_aUltComp[1,5],X3Picture("C7_CRWCOTA")))) //Felipe - 12/11/14 - TAxa do dolar dos ultimos pedidos
			AADD(oHtml:ValByName("ULT.COD_FOR2"),_aUltComp[2,1])
			AADD(oHtml:ValByName("ULT.QUANTIDADE2"),Alltrim(Transform(_aUltComp[2,2],X3Picture("C7_QUANT"))))
			AADD(oHtml:ValByName("ULT.PRC_UNIT2"),Alltrim(Transform(_aUltComp[2,3],X3Picture("C7_PRECO"))))
			AADD(oHtml:ValByName("ULT.DTDIGIT2"),GravaData(StoD(_aUltComp[2,4]),.T.,5))			
			AADD(oHtml:ValByName("ULT.TAXA2"),Alltrim(Transform(_aUltComp[2,5],X3Picture("C7_CRWCOTA")))) //Felipe - 12/11/14 - TAxa do dolar dos ultimos pedidos
			AADD(oHtml:ValByName("ULT.COD_FOR3"),_aUltComp[3,1])
			AADD(oHtml:ValByName("ULT.QUANTIDADE3"),Alltrim(Transform(_aUltComp[3,2],X3Picture("C7_QUANT"))))
			AADD(oHtml:ValByName("ULT.PRC_UNIT3"),Alltrim(Transform(_aUltComp[3,3],X3Picture("C7_PRECO"))))
			AADD(oHtml:ValByName("ULT.DTDIGIT3"),GravaData(StoD(_aUltComp[3,4]),.T.,5))
			AADD(oHtml:ValByName("ULT.TAXA3"),Alltrim(Transform(_aUltComp[3,5],X3Picture("C7_CRWCOTA")))) //Felipe - 12/11/14 - TAxa do dolar dos ultimos pedidos
		Else
			AADD(oHtml:ValByName("ULT.COD_PROD"),"")
			AADD(oHtml:ValByName("ULT.COD_FOR1"),"")
			AADD(oHtml:ValByName("ULT.QUANTIDADE1"),"")
			AADD(oHtml:ValByName("ULT.PRC_UNIT1"),"")
			AADD(oHtml:ValByName("ULT.DTDIGIT1"),"")
			AADD(oHtml:ValByName("ULT.TAXA1"),"")
			AADD(oHtml:ValByName("ULT.COD_FOR2"),"")
			AADD(oHtml:ValByName("ULT.QUANTIDADE2"),"")
			AADD(oHtml:ValByName("ULT.PRC_UNIT2"),"")
			AADD(oHtml:ValByName("ULT.DTDIGIT2"),"")
			AADD(oHtml:ValByName("ULT.TAXA2"),"")			
			AADD(oHtml:ValByName("ULT.COD_FOR3"),"")
			AADD(oHtml:ValByName("ULT.QUANTIDADE3"),"")
			AADD(oHtml:ValByName("ULT.PRC_UNIT3"),"")
			AADD(oHtml:ValByName("ULT.DTDIGIT3"),"")
			AADD(oHtml:ValByName("ULT.TAXA3"),)			
		EndIf
		
	EndIf
	
	dbSelectArea("SC7")
	SC7->(DbSkip())
End

//Email dos solicitantes
For _ni:=1 To Len(_aSolic)
	If Empty(cDestSol)
		cDestSol := _aSolic[_ni,2]
	Else
		cDestSol := cDestSol + ";" + _aSolic[_ni,2]
	EndIf
	If Empty(cSolicPC)
		cSolicPC := Alltrim(UsrFullName(_aSolic[_ni,1]))
	Else
		cSolicPC := cSolicPC + " / " + Alltrim(UsrFullName(_aSolic[_ni,1]))
	EndIf
Next

oHtml:ValByName("PCAE_SOL_CONT",Alltrim(cSolicPC))
oHtml:ValByName("PCAE_VLR_MERC",Alltrim(Transform(aValores[1],X3Picture("C7_TOTAL"))))
oHtml:ValByName("PCAE_MOEDA",Alltrim(_cMoedaSC7))
oHtml:ValByName("PCAE_FRETE",Alltrim(Transform(aValores[3],X3Picture("C7_FRETE"))))
oHtml:ValByName("PCAE_DESC",Alltrim(Transform(aValores[2],X3Picture("C7_VLDESC"))))
oHtml:ValByName("PCAE_DESP",Alltrim(Transform(aValores[4],X3Picture("C7_DESPESA"))))
oHtml:ValByName("PCAE_SEG",Alltrim(Transform(aValores[7],X3Picture("C7_DESPESA"))))
oHtml:ValByName("PCAE_LRP6",IIF(nTipo=1,"Total do Pedido","Total da Autorização"))
oHtml:ValByName("PCAE_TOTAL",Alltrim(Transform(aValores[6],X3Picture("C7_TOTAL"))))
oHtml:ValByName("PCAE_CONDPG",Alltrim(_cCondPg)) //Felipe - 12/11/14 - Condicao de pagto do PC no WF
oProcess:cSubject := cAssunto

If nTipo = 1
	If lAmbOfic
		If Empty(cDestSol)
			Alert("Solicitante sem e-mail cadastrado. Não será enviado e-mail para o solicitante.")
			oProcess:Track("100015","Solicitante sem e-mail. Não foi enviado e-mail para o solicitante")
		Else
			oProcess:cTo := cDestSol
			oProcess:Track("100024","Aviso PC enviado para: " + cDestSol)
		EndIf
	Else
		If Empty(cDestSol)
			cDestSol := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX03","X5_DESCRI")))
			oProcess:cTo := cDestSol
			oProcess:Track("100024","Aviso PC enviado para: " + cDestSol)				
		Else
			oProcess:cTo := cDestSol
			oProcess:Track("100024","Aviso PC enviado para: " + cDestSol)
		EndIf
	EndIf
Else
	If lAmbOfic
		If Empty(cDestComp)
			Alert("Comprador sem e-mail cadastrado. Não será enviado e-mail para o Comprador.")
			oProcess:Track("100004","Comprador sem e-mail. Não foi enviado e-mail para o comprador")
		Else
			oProcess:cTo := cDestComp
			oProcess:Track("100005","Aviso AE enviado para: " + cDestComp)
		EndIf
	Else
		If Empty(cDestComp)
			cDestComp := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX04","X5_DESCRI")))
			oProcess:cTo := cDestComp
			oProcess:Track("100005","Aviso AE enviado para: " + cDestComp)
		Else
			oProcess:cTo := cDestComp
			oProcess:Track("100005","Aviso AE enviado para: " + cDestComp)
		EndIf			
	EndIf
EndIf

//Dispara o email
cMailID := oProcess:Start()
cProcID := oProcess:fProcessID

//Grava o nuemro do processo no PC
dbSelectArea("SC7")
SC7->(dbGoTop())
SC7->(dbSeek(cChave))
While SC7->(!Eof()) .And. SC7->C7_FILIAL + SC7->C7_NUM == cChave
	RecLock("SC7",.F.)
	SC7->C7_A_WFID 	:= cProcID
	SC7->C7_A_MID	:= cMailID
	SC7->(MsUnLock())
	SC7->(dbSkip())
End

UsrFullName(__cUserID)
WFSendMail({cEmpAnt,cFilAnt})

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM44RID ³ Autor ³ Felipe Geraldo        ³ Data ³ 03/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o ID do usuário									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM44RID(cUsrName,_lTipo)

// Alex Borges - 23/06/17
Local cUsrID
Default _lTipo := .T.

If _lTipo
	PswOrder(2)
	If PswSeek(cUsrName,.T.)
		cUsrID := PswID()
	Else
		cUsrID := Space(6)
	EndIf
Else
	PswOrder(1)
	If PswSeek(cUsrName,.T.)
		cUsrID := PswRet()[1][2]
	Else
		cUsrID := Space(6)
	EndIf
EndIf

UsrFullName(__cUserID)

Return(cUsrID)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM44PRO ³ Autor ³ Felipe Geraldo        ³ Data ³ 03/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara o processo para a nova tarefa posicionando na ul-  ³±±
±±³          ³tima tarefa												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM44PRO(oProcess)

Local cFindKey

If oProcess:nTaskID > 0
	oProcess:nTaskID := 1
	oProcess:fTaskID := int2Hex(oProcess:nTaskID,2)

	WF3->(dbSetOrder(1))
	
	cFindKey := xFilial("WF3") + left(oProcess:fProcessID + "." + oProcess:fTaskID + space(100),100) + "000003"
			
	While WF3->(DbSeek(Lower(cFindKey))) .or. WF3->(DbSeek(Upper(cFindKey)))
		oProcess:nTaskID++
		oProcess:fTaskID := int2Hex(oProcess:nTaskID,2)
		cFindKey := xFilial("WF3") + left(oProcess:fProcessID + "." +  oProcess:fTaskID + space(100),100) + "000003"
	End
	
	oProcess:nTaskID--
	oProcess:fTaskID := int2Hex(oProcess:nTaskID,2)		
	
Else
	oProcess:nTaskID := 0
	oProcess:fTaskID := int2Hex(oProcess:nTaskID,2)
EndIf
	
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM44AN1 ³ Autor ³ Felipe Geraldo        ³ Data ³ 03/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Envia email WF para aprovador N1 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM44AN1(_cNumDoc,_cGrpApr,_nOper)

//Variaveis Locais
Local _aCodProd  := {}
Local _aUltComp  := {}
Local _aAnterior := GetArea()
Local _aAreaSCR  := SCR->(GetArea())
Local _aAreaSAL  := SAL->(GetArea())
Local lAmbOfic   := IIF(Alltrim(Upper(GetEnvServer())) $ Alltrim(Upper(GetNewPar("CE_AMBOFWF",""))),.T.,.F.)
Local cURL       := Alltrim(GetNewPar(IIF(lAmbOfic,"CE_URLPROD","CE_URLTEST"),""))
Local cChave     := xFilial("SC7") + _cNumDoc
Local nOp        := Iif(_nOper=3,1,Iif(_nOper=4,2,3))
Local cNivel     := "01"
Local _cAprovadores := ""
Local _cUserWF   := ""
Local _cNumPAR   := ""
Local _cCondPg   := "" //Felipe - 12/11/14 - Condicao de pagto do PC no WF
Local _nTxUsPc   := 0  //Felipe - 21/11/14 - Taxa do dolar do PC/AE
Local lContinua  := .T.
Local _lEnvTime  := GetNewPar("CE_PARWF06",.T.)
Local cPrazo
Local nDias
Local nHoras
Local nMinutos
Local cDestAprov
Local cTitulo
Local cMsg
Local cCompl
Local nTipo
Local cAlias
Local cAssunto
Local cFilPC	
Local cNumPC	
Local dEmisPC	
Local cProcWF	
Local cWFMailID
Local cSolicPC
	
Local cCodProc
Local cProcID
Local cMoedaDoc
Local cMoedaAlc
Local cTipoSCR
Local cNumSCR
Local cFornece
Local cLoja
Local cCodCompr
Local cGrpAprov
Local cTipoLib
Local aRetSaldo
Local nTaxa
Local nMoedaDoc
Local nTotal

//Posiciona no registro da SC7
dbSelectArea("SC7")
SC7->(dbSetOrder(1))
SC7->(dbSeek(cChave))

//Atualiza as variaveis
cFilPC		:= SC7->C7_FILIAL
cNumPC		:= SC7->C7_NUM
dEmisPC		:= SC7->C7_EMISSAO
cProcWF		:= SC7->C7_A_WFID
cWFMailID	:= SC7->C7_A_MID
nTipo		:= SC7->C7_TIPO
cNumSCR		:= PADR(SC7->C7_NUM,TamSX3("CR_NUM")[1])
cFornece	:= SC7->C7_FORNECE
cLOja		:= SC7->C7_LOJA
//cCodCompr	:= SC7->C7_COMPRAD Alex Borges 25/07/2014 Chamado 301935
cGrpAprov	:= SC7->C7_APROV
nMoedaDoc	:= SC7->C7_MOEDA
_cCondPg    := Alltrim(SC7->C7_COND) + " - " + Alltrim(Posicione("SE4",1,xFilial("SE4")+SC7->C7_COND,"E4_DESCRI")) //Felipe - 12/11/14 - Condicao de pagto do PC no WF
_nTxUsPc    := Iif(SC7->C7_MOEDA=0 .OR. SC7->C7_MOEDA=1,1,SC7->C7_TXMOEDA) //Felipe - 21/11/14 - Taxa do dolar no PC/AE

// Verifica o comprador do PC
//Alex Borges 25/07/2014 Chamado 301935
aValores := U_GetValor(xFilial("SC7")+SC7->C7_NUM) // Alex Borges 11/02/2015 Chamado 315190
If Empty(SC7->C7_NUMIMP)
	cCodCompr	:= SC7->C7_COMPRAD 
Else
    //aValores := U_GetValor(xFilial("SC7")+SC7->C7_NUM) // Alex Borges 11/02/2015 Chamado 315190
    dbSelectArea("SW2")
    dbSetOrder(1)
    If dbSeek(xFilial("SW2")+SC7->C7_NUM)
    	dbSelectArea("SY1")
	    dbSetOrder(1)
    	If dbSeek(xFilial("SY1")+SW2->W2_COMPRA)
    		PswOrder(1)
			// Busca o login do usuario
			If PswSeek(SY1->Y1_USER)  	
				_aUser:= PswRet(1)
				cCodCompr := _aUser[1][2]
			EndIf
    	EndIf
    EndIf
EndIf


If nTipo = 1
	cCodProc := "100001"
	cAlias	 := "SC1"
	cTipoSCR := "PC"
Else
	cCodproc := "100002"
	cAlias	 := "SC3"
	cTipoSCR := "AE"
EndIf

//Posiciona SCR para buscar os aprovadores do grupo
dbSelectArea("SCR")
SCR->(dbSetOrder(1))
If nOp = 1 .OR. nOp = 2
	If SCR->(dbSeek( xFilial("SCR") + cTipoSCR + cNumSCR + cNivel ))
		While SCR->(!Eof()) .And. SCR->CR_FILIAL + SCR->CR_TIPO + SCR->CR_NUM + SCR->CR_NIVEL == xFilial("SCR") + cTipoSCR + cNumSCR + cNivel
			//Alex Borges - 09/06/16 - Chamado 339907
			//Caso o usuário que gerou o pedido de compra for aprovador N1 deleta a linha
			If SC7->C7_USER = SCR->CR_USER
				SCR->(RecLock("SCR",.F.))
				SCR->(DBDELETE())
				SCR->(MsUnlock())
			Else
				If Empty(_cAprovadores)
					_cAprovadores := "'" + SCR->CR_APROV + "'"
				Else
					_cAprovadores := _cAprovadores + ",'" + SCR->CR_APROV + "'"
				EndIf
			EndIf
			SCR->(dbSkip())
		End
	Else
		lContinua := .F.
	EndIf
ElseIf nOp = 3
	If SCR->(dbSeek( xFilial("SCR") + cTipoSCR + cNumSCR ))
		cNivel := ""
		While !SCR->(EOF()) .And. SCR->CR_FILIAL + SCR->CR_TIPO + SCR->CR_NUM == xFilial("SCR") + cTipoSCR + cNumSCR
			//Alex Borges - 09/06/16 - Chamado 339907
			//Caso o usuário que gerou o pedido de compra for aprovador N1 deleta a linha
			If SC7->C7_USER = SCR->CR_USER 
				SCR->(RecLock("SCR",.F.))
				SCR->(DBDELETE())
				SCR->(MsUnlock())
			Else
				If Empty(_cAprovadores)
					_cAprovadores := "'" + SCR->CR_APROV + "'"
				Else
					_cAprovadores := _cAprovadores + ",'" + SCR->CR_APROV + "'"
				EndIf
			EndIf
			SCR->(dbSkip())
		End		
	Else
		lContinua := .F.
	EndIf
EndIf

//Encerra os processos anteriores
If !Empty(Alltrim(cProcWF))
	U_COM44ENC(cCodProc , cProcWF)
EndIf

If lContinua
	cPrazo	  := Alltrim(GetNewPar(IIF(cNivel=="01","CE_PARWF01","CE_PARWF02"),"000000"))
	nDias 	  := Val(Left(cPrazo,2))
	nHoras	  := Val(Substr(cPrazo,3,2))
	nMinutos  := Val(Substr(cPrazo,5,2))
	cMoedaDoc := GetNewPar("MV_MOEDA" + Alltrim(Str(nMoedaDoc)),"REAL")

	dbSelectArea(cAlias)
	(cAlias)->(dbSetOrder(1))

	If nOp == 1
		If nTipo == 1
			cTitulo := "Aprovação de Pedido de Compra (incluído)"
			cCompl	:= "inclusão de Pedido de Compra"	
			cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), foi criado o pedido de compra abaixo."
			cAssunto := "Link para liberação/bloqueio do PC " + SC7->C7_NUM
			oProcess := TWFProcess():New(cCodProc,"Aprovação do Pedido de Compra",cWFMailID)
		Else
			cTitulo := "Aprovação de Autorização de Entrega (incluída)"
			cCompl	:= "inclusão de Autorização de Entrega"	
			cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), foi criada a autorização de entrega abaixo."
			cAssunto := "Link para liberação/bloqueio da AE " + SC7->C7_NUM
			oProcess := TWFProcess():New(cCodProc,"Aprovação da Autorização de Entrega",cWFMailID)
		EndIf
	ElseIf nOp == 2
		If nTipo == 1
			cTitulo := "Aprovação de Pedido de Compra (alterado)"
			cCompl	:= "alteração de Pedido de Compra feita em " + DTOC(Date()) + " as " + Time()
			cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), o pedido de compra abaixo foi alterado por " + Alltrim(UsrFullName(__cUserID)) + "."
			cAssunto := "Link para liberação/bloqueio do PC " + SC7->C7_NUM
			oProcess := TWFProcess():New(cCodProc,"Aprovação do Pedido de Compra",cWFMailID)
		Else
			cTitulo := "Aprovação de Autorização de Entrega (alterada)"
			cCompl	:= "alteração da Autorização de Entrega feita em " + DTOC(Date()) + " as " + Time()
			cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), a autorização de entrega abaixo foi alterada por " + Alltrim(UsrFullName(__cUserID)) + "."
			cAssunto := "Link para liberação/bloqueio da AE " + SC7->C7_NUM
			oProcess := TWFProcess():New(cCodProc,"Aprovação da Autorização de Entrega",cWFMailID)		
		EndIf
	ElseIf nOp == 3
		If nTipo == 1
			cTitulo := "Exclusão de Pedido de Compra"
			cCompl	:= "exclusão de Pedido de Compra feita em " + DTOC(Date()) + " as " + Time()
			cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), o pedido de compra abaixo foi excluído por " + Alltrim(UsrFullName(__cUserID)) + "."
			cAssunto := "Exclusão do PC " + SC7->C7_NUM
			oProcess := TWFProcess():New(cCodProc,"Exclusão do Pedido de Compra",cWFMailID)
		Else
			cTitulo := "Exclusão da Autorização de Entrega"
			cCompl	:= "exclusão da Autorização de Entrega feita em " + DTOC(Date()) + " as " + Time()
			cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), a autorização de entrega abaixo foi excluída por " + Alltrim(UsrFullName(__cUserID)) + "."
			cAssunto := "Exclusão da AE " + SC7->C7_NUM
			oProcess := TWFProcess():New(cCodProc,"Exclusão da Autorização de Entrega",cWFMailID)			
		EndIf
	EndIf

	//Se ha aprovadores
	If !Empty(_cAprovadores)	

		//Valida se ja existe o alias
		If Select("TRBSAL") > 0
			TRBSAL->(dbCloseArea())
		EndIf
		
		//Executa a seleção dos registros
		_cQuery	:= " SELECT * "
		_cQuery	+= " FROM " + RetSqlName("SAL") + " SAL "
		_cQuery	+= " WHERE SAL.D_E_L_E_T_ = ' ' "
		_cQuery	+= " AND AL_FILIAL = '" + xFilial("SAL") + "' "
		_cQuery	+= " AND AL_COD    = '" + _cGrpApr + "' "
		_cQuery	+= " AND AL_NIVEL  = '01' "
		_cQuery	+= " AND AL_APROV IN (" + _cAprovadores + ") "
		_cQuery	+= " ORDER BY AL_A_PRIOR , AL_ITEM "
		_cQuery := ChangeQuery(_cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBSAL",.T.,.T.)
	
		dbSelectArea("TRBSAL")
		TRBSAL->(dbGoTop())
		If TRBSAL->(!Eof())
			_cUserWF := TRBSAL->AL_USER
		EndIf
		
		//Fecha o Alias
		TRBSAL->(dbCloseArea())

	EndIf
	
	//Alex Borges 21/06/2016 - Chamado 339907
	dbSelectArea("SAK")
	cHierAprov := GetAdvFVal("SAK","AK_A_HIERA",XFILIAL("SAK")+_cUserWF,2,"") // Retorna a hierarquia do aprovador que irá enviar o WF
	cHierNWF   := Alltrim(GETMV("CE_HIEWFN1")) // Hierarquias que não recebe WF em N1
	lCont      := .T.
	
	If cHierAprov $ cHierNWF
		_cUserWF :=	""
		lCont    := .F.
	EndIf
	
	If !Empty(_cUserWF)
	    
		dbSelectArea("SCR")
		SCR->(dbSetOrder(2))
		If SCR->(dbSeek( xFilial("SCR") + cTipoSCR + cNumSCR + _cUserWF ))
	
			U_COM44PRO(@oProcess)
	
			If nOp == 1 .OR. nOp == 2
				If nTipo == 1
					oProcess:NewTask("Aprovação Pedido Compra","\Workflow\html\ZCOMW06.HTML")
				Else
					oProcess:NewTask("Aprovação Autorização de Entrega","\Workflow\html\ZCOMW06.HTML")		
				EndIf
				oHtml := oProcess:oHtml
				oHtml:ValByName("AD_PERG",IIF(nTipo==1,"pedido de compra","autorização de entrega"))
				oHtml:ValByName("AD_OBS",Alltrim(SCR->CR_OBS))
				oHtml:ValByName("AD_MX_TA",Alltrim(Str(TamSX3("CR_OBS")[1])))
			Else
				If nTipo == 1
					oProcess:NewTask("Exclusão Pedido Compra","\Workflow\html\ZCOMW07.HTML")
				Else
					oProcess:NewTask("Exclusão Autorização de Entrega","\Workflow\html\ZCOMW07.HTML")
				EndIf
				oHtml := oProcess:oHtml
			EndIf
			
			dbSelectArea("SAL")
			aRetSaldo := MaSalAlc(SCR->CR_APROV,SCR->CR_EMISSAO)
			nTotal    := xMoeda(SCR->CR_TOTAL,If(SCR->(FieldPos("CR_MOEDA")>0),SCR->CR_MOEDA,1),aRetSaldo[2],SCR->CR_EMISSAO,,If(SCR->(FieldPos("CR_TXMOEDA")>0),SCR->CR_TXMOEDA,0))
			cMoedaAlc := GetNewPar("MV_MOEDA" + Alltrim(Str(aRetSaldo[2])),"")
			
			dbSelectArea("SAL")
			SAL->(DbSetOrder(3))
			If SAL->(dbSeek( xFilial("SAL") + cGrpAprov + SCR->CR_APROV ))
				If SAL->AL_LIBAPR == "A"
					cTipoLib := "Aprovação"
				Else
					cTipoLib := "Visto/Livre"
				EndIf
			ElseIf SAL->( dbSeek(xFilial("SAL") + cGrpAprov + SCR->CR_APRORI ))
				If SAL->AL_LIBAPR == "A"
					cTipoLib := "Aprovação"
				Else
					cTipoLib := "Visto/Livre"
				EndIf
			Else
				cTipoLib := "Visto/Livre"
			EndIf
			
			nTaxa := RecMoeda(SCR->CR_EMISSAO,aRetSaldo[2]) / RecMoeda(SCR->CR_EMISSAO,nMoedaDoc)
			oHtml:ValByName("HTML_TITULO",IIF(nTipo==1,"Aprovação Pedido de Compra","Aprovação Autorização de Entrega"))
			oHtml:ValByName("AD_DATE",GravaData(Date(),.T.,5))
			oHtml:ValByName("AD_TIME",Time())
			oHtml:ValByName("AD_CHAVE",cChave)
			oHtml:ValByName("AD_CODPROC",cCodProc)
			oHtml:ValByName("AD_IDUSR",__cUserID)
			oHtml:ValByName("AD_USRAPR",SCR->CR_USER)
			oHtml:ValByName("AD_CODAPR",SCR->CR_APROV)
			oHtml:ValByName("AD_GRPAPR",cGrpAprov)
			oHtml:ValByName("AD_TPLIB",cTipoLib)
			oHtml:ValByName("AD_NVLIB",SCR->CR_NIVEL)
			oHtml:ValByName("AD_TITULO",cTitulo)
			oHtml:ValByName("AD_INFO",cMsg)
			oHtml:ValByName("AD_FILIAL",cFilPC + " - " + Alltrim(SM0->M0_FILIAL))
			oHtml:ValByName("AD_LCB2",IIF(nTipo==1,"Número do Pedido","Número da Autorização"))
			oHtml:ValByName("AD_NUM",cNumPC)
			oHtml:ValByName("AD_EMISSAO",GravaData(dEmisPC,.T.,5))
			oHtml:ValByName("AD_lCB4",IIF(nTipo==1,"Solicitante","Contratante"))
			oHtml:ValByName("AD_FORNECEDOR",cFornece + "/" + cLoja + " - " + Alltrim(Posicione("SA2",1,xFilial("SA2")+cFornece+cLoja,"A2_NOME")))
			oHtml:ValByName("AD_COMPRADOR",Alltrim(UsrFullName(U_COM44RID(cCodCompr))))
			oHtml:ValByName("AD_PROCID",oProcess:fProcessID)
			oHtml:ValByName("AD_TP_OP",cCompl)
			oHtml:ValByName("AD_LIT1",IIF(nTipo==1,"Item PC","Item AE"))
			oHtml:ValByName("AD_LIT8",IIF(nTipo==1,"Número SC","Número CP"))
			oHtml:ValByName("AD_LIT9",IIF(nTipo==1,"Item SC","Item CP"))
	
			If !lAmbOfic
				oHtml:ValByName("MSG_TESTE","ATENÇÃO! Processo executado em ambiente de testes. Não tem valor oficial.")
			EndIf
	
			dbSelectArea("SC7")
			SC7->(dbSetOrder(1))
			SC7->(dbSeek(cChave))
			While !SC7->(EOF()) .And.SC7->C7_FILIAL + SC7->C7_NUM == cChave
				_cNumPAR   := ""
				AADD(oHtml:ValByName("AD_ITEM.ITEM"),SC7->C7_ITEM)
				AADD(oHtml:ValByName("AD_ITEM.PRODUTO"),Alltrim(SC7->C7_PRODUTO))
				AADD(oHtml:ValByName("AD_ITEM.DESC"),Alltrim(SC7->C7_DESCRI))
				AADD(oHtml:ValByName("AD_ITEM.QTDE"),Alltrim(Transform(SC7->C7_QUANT,X3Picture("C7_QUANT"))))
				AADD(oHtml:ValByName("AD_ITEM.PR_UNIT"),Alltrim(Transform(SC7->C7_PRECO,X3Picture("C7_PRECO"))))				
				AADD(oHtml:ValByName("AD_ITEM.ALIQIMP"),Alltrim(Transform(SC7->C7_IPI,X3Picture("C7_IPI")))) // Ricardo Lima - 02/01/17				
				AADD(oHtml:ValByName("AD_ITEM.IMPOSTO"),Alltrim(Transform(SC7->C7_VALIPI,X3Picture("C7_VALIPI")))) // Ricardo Lima - 02/01/17
				AADD(oHtml:ValByName("AD_ITEM.PR_TOTAL"),Alltrim(Transform(SC7->C7_TOTAL+SC7->C7_VALIPI,X3Picture("C7_TOTAL"))))
				AADD(oHtml:ValByName("AD_ITEM.PRAZO_ENT"),GravaData(SC7->C7_DATPRF,.T.,5))
				AADD(oHtml:ValByName("AD_ITEM.SC_CP"),SC7->C7_NUMSC)
				AADD(oHtml:ValByName("AD_ITEM.IT_SC_PC"),SC7->C7_ITEMSC)
				AADD(oHtml:ValByName("AD_ITEM.IT_CC"),Alltrim(SC7->C7_CC))
				If nTipo = 1
					_cNumPAR := Alltrim(Posicione("SC1",1,xFilial("SC1") + SC7->C7_NUMSC + SC7->C7_ITEMSC,"C1_PARNUM"))
				Else
					_cNumPAR := Alltrim(SC7->C7_PARNUM)
				EndIf				
				AADD(oHtml:ValByName("AD_ITEM.IT_PAR"),Iif(!Empty(_cNumPAR),Alltrim(Posicione("ZZA",1,xFilial("ZZA")+_cNumPAR,"ZZA_DESC")),""))

				If (cAlias)->(dbSeek( xFilial(cAlias) + SC7->C7_NUMSC + SC7->C7_ITEMSC ))
					cSolicPC := UsrFullName((cAlias)->&(Right(cAlias,2)+"_USER"))
				EndIf
               
				_cGrupoProd:= Left(Posicione("SB1",1,xFilial("SB1")+Alltrim(SC7->C7_PRODUTO),"B1_GRUPO"),2) //Bru
				//Ultimas Compras
				If aScan( _aCodProd , Alltrim(SC7->C7_PRODUTO) ) = 0
		
					//Soh adiciona uma vez cada produto do pedido
					aAdd(_aCodProd,Alltrim(SC7->C7_PRODUTO))
				
					//Retorna os dados das ultimas 3 compras do produto
					_aUltComp := U_COM44ULT(SC7->C7_FILIAL,Alltrim(SC7->C7_PRODUTO))
			
					//Se o produto ja teve entrada
					If Len(_aUltComp) > 0
						AADD(oHtml:ValByName("ULT.COD_PROD"),Alltrim(SC7->C7_PRODUTO))
						AADD(oHtml:ValByName("ULT.COD_FOR1"),_aUltComp[1,1])
						AADD(oHtml:ValByName("ULT.QUANTIDADE1"),Alltrim(Transform(_aUltComp[1,2],X3Picture("C7_QUANT"))))
						AADD(oHtml:ValByName("ULT.PRC_UNIT1"),Alltrim(Transform(_aUltComp[1,3],X3Picture("C7_PRECO"))))
						AADD(oHtml:ValByName("ULT.DTDIGIT1"),GravaData(StoD(_aUltComp[1,4]),.T.,5))
						AADD(oHtml:ValByName("ULT.TAXA1"),Alltrim(Transform(_aUltComp[1,5],X3Picture("C7_CRWCOTA")))) //Felipe - 12/11/14 - Taxa do dolar nos ultimos pedidos
						AADD(oHtml:ValByName("ULT.COD_FOR2"),_aUltComp[2,1])
						AADD(oHtml:ValByName("ULT.QUANTIDADE2"),Alltrim(Transform(_aUltComp[2,2],X3Picture("C7_QUANT"))))
						AADD(oHtml:ValByName("ULT.PRC_UNIT2"),Alltrim(Transform(_aUltComp[2,3],X3Picture("C7_PRECO"))))
						AADD(oHtml:ValByName("ULT.DTDIGIT2"),GravaData(StoD(_aUltComp[2,4]),.T.,5))
						AADD(oHtml:ValByName("ULT.TAXA2"),Alltrim(Transform(_aUltComp[2,5],X3Picture("C7_CRWCOTA")))) //Felipe - 12/11/14 - Taxa do dolar nos ultimos pedidos
						AADD(oHtml:ValByName("ULT.COD_FOR3"),_aUltComp[3,1])
						AADD(oHtml:ValByName("ULT.QUANTIDADE3"),Alltrim(Transform(_aUltComp[3,2],X3Picture("C7_QUANT"))))
						AADD(oHtml:ValByName("ULT.PRC_UNIT3"),Alltrim(Transform(_aUltComp[3,3],X3Picture("C7_PRECO"))))
						AADD(oHtml:ValByName("ULT.DTDIGIT3"),GravaData(StoD(_aUltComp[3,4]),.T.,5))
						AADD(oHtml:ValByName("ULT.TAXA3"),Alltrim(Transform(_aUltComp[3,5],X3Picture("C7_CRWCOTA"))))	//Felipe - 12/11/14 - Taxa do dolar nos ultimos pedidos
					Else
						AADD(oHtml:ValByName("ULT.COD_PROD"),"")
						AADD(oHtml:ValByName("ULT.COD_FOR1"),"")
						AADD(oHtml:ValByName("ULT.QUANTIDADE1"),"")
						AADD(oHtml:ValByName("ULT.PRC_UNIT1"),"")
						AADD(oHtml:ValByName("ULT.DTDIGIT1"),"")
						AADD(oHtml:ValByName("ULT.TAXA1"),"")						
						AADD(oHtml:ValByName("ULT.COD_FOR2"),"")
						AADD(oHtml:ValByName("ULT.QUANTIDADE2"),"")
						AADD(oHtml:ValByName("ULT.PRC_UNIT2"),"")
						AADD(oHtml:ValByName("ULT.DTDIGIT2"),"")
						AADD(oHtml:ValByName("ULT.TAXA2"),"")
						AADD(oHtml:ValByName("ULT.COD_FOR3"),"")
						AADD(oHtml:ValByName("ULT.QUANTIDADE3"),"")
						AADD(oHtml:ValByName("ULT.PRC_UNIT3"),"")
						AADD(oHtml:ValByName("ULT.DTDIGIT3"),"")
						AADD(oHtml:ValByName("ULT.TAXA3"),"")
					EndIf
				
				EndIf
	
				dbSelectArea("SC7")
				SC7->(dbSkip())
			End
	
			oHtml:ValByName("AD_SOL_CONT",Alltrim(cSolicPC))
			oHtml:ValByName("AD_VLR_MERC",Alltrim(Transform(aValores[VALMERC],X3Picture("C7_TOTAL"))))
			oHtml:ValByName("AD_FRETE",Alltrim(Transform(aValores[FRETE],X3Picture("C7_FRETE"))))
			oHtml:ValByName("AD_DESC",Alltrim(Transform(aValores[VALDESC],X3Picture("C7_VLDESC"))))
			oHtml:ValByName("AD_DESP",Alltrim(Transform(aValores[VALDESP],X3Picture("C7_DESPESA"))))
			oHtml:ValByName("AD_SEG",Alltrim(Transform(aValores[SEGURO],X3Picture("C7_DESPESA"))))
			oHtml:ValByName("AD_IMPOSTO",Alltrim(Transform( nTotal - aValores[TOTPED] ,X3Picture("C7_VALIPI"))))  // Ricardo Lima - 02/01/17
			oHtml:ValByName("AD_LRP6",IIF(nTipo==1,"Total do Pedido","Total da Autorização"))
			oHtml:ValByName("AD_TOTAL",Alltrim(Transform(nTotal,X3Picture("C7_TOTAL"))))
			oHtml:ValByName("AD_LRP7",IIF(nTipo==1,"Moeda do Pedido","Moeda da Autorização"))
			oHtml:ValByName("AD_MOEDA_PCAE",Alltrim(cMoedaDoc))
			oHtml:ValByName("AD_MOEDA_ALC",Alltrim(cMoedaAlc))
			oHtml:ValByName("AD_TX_CONV",Alltrim(Transform(nTaxa,X3Picture("M2_MOEDA" + Alltrim(Str(aRetSaldo[2]))))))
			oHtml:ValByName("AD_LRP10",IIF(nTipo==1,"Total Pedido Alçada","Total Autorização Alçada"))
			oHtml:ValByName("AD_TOT_ALC",Alltrim(Transform(nTotal,X3Picture("AK_LIMITE"))))
			oHtml:ValByName("AD_TP_LIB",cTipoLib)
			oHtml:ValByName("AD_NIVEL",SCR->CR_NIVEL)
			oHtml:ValByName("AD_COND_PGTO",Alltrim(_cCondPg)) //Felipe - 12/11/14 - Condicao de pagto do PC no WF
			oHtml:ValByName("AD_TAXA_USPC",Alltrim(Transform(_nTxUsPc,X3Picture("C7_TXMOEDA")))) //Felipe - 21/11/14 - Taxa em dolar do PC
	
			If nOp == 1 .OR. nOp == 2

				oProcess:bReturn := "U_COM44RET()"
				If _lEnvTime
					oProcess:bTimeOut := {{"U_COM44OUT()",nDias,nHoras,nMinutos}}
				EndIf
				oProcess:cTo  := NIL
				oProcess:cCC  := NIL
				oProcess:cBCC := NIL
				
			    If _cGrupoProd = 'AL'
	       	   		oProcess:AttachFile("\workflow\estudo_aluminio\gestão de pedido_alumínio.xls")//bruno
		     	EndIf            
		
				cMailID    := oProcess:Start("\WORKFLOW\CROWN")
				cHtmlFile  := cMailID + ".htm"
				cMailTo    := "mailto:" + AllTrim(GetMV("MV_WFMAIL"))
				cHtmlTexto := WFLoadFile("\WORKFLOW\CROWN\" + cHtmlFile)
				cHtmlTexto := StrTran(cHtmlTexto,cMailTo,"WFHTTPRET.APL")
				WFSaveFile("\WORKFLOW\CROWN\" + cHtmlFile + "l",cHtmlTexto)			
				fErase("\WORKFLOW\CROWN\" + cHtmlFile)			
	
				RecLock("SCR",.F.)
				SCR->CR_A_WFID 	:= oProcess:fProcessID
				SCR->CR_A_MID	:= cMailID
				SCR->(MsUnLock())
	
				If nTipo = 1
					oProcess:NewTask("Montagem e envio de link aprovar PC nível 01","\Workflow\html\ZCOMW02.HTML")
					oProcess:Track("100028","Envio de link para " + Alltrim(UsrFullName(SCR->CR_USER)) + " aprovar nível 01 PC número " + cNumPC)
					If nOp = 1
						cMsgLink := "Foi criado o pedido de compra número " + cNumPC + " na Filial " +  Alltrim(SM0->M0_FILIAL)
						cMsgLink += " pelo(a) comprador(a) " + Alltrim(UsrFullName(U_COM44RID(cCodCompr))) + ". Para liberar ou bloquear o pedido de compra"
					ElseIf nOp = 2
										cMsgLink := "O(a) usuário(a) " + Alltrim(UsrFullName(__cUserID)) + " alterou em " + DTOC(Date()) + " as " + Time()
						cMsgLink += " o pedido de compra número " + cNumPC + " feito na Filial " + Alltrim(SM0->M0_FILIAL)
						cMsgLink += " pelo(a) comprador(a) " + Alltrim(UsrFullName(U_COM44RID(cCodCompr))) + ". Para liberar ou bloquear o pedido de compra"
					EndIf
				Else
					If cNivel == "01"
						oProcess:NewTask("Montagem e envio de link aprovar AE nível 01","\Workflow\html\ZCOMW02.HTML")
						oProcess:Track("100008","Envio de link para " + Alltrim(UsrFullName(SCR->CR_USER)) + " aprovar nível 01 AE número " + cNumPC)
					Else
						oProcess:NewTask("Montagem e envio de link aprovar AE nível 02","\Workflow\html\ZCOMW02.HTML")
						oProcess:Track("100009","Envio de link para " + Alltrim(UsrFullName(SCR->CR_USER)) + " aprovar nível 02 AE número " + cNumPC)
					EndIf
					If nOp == 1
						cMsgLink := "Foi criada a autorização de entrega número " + cNumPC + " na Filial " +  Alltrim(SM0->M0_FILIAL)
						cMsgLink += " pelo(a) comprador(a) " + Alltrim(UsrFullName(U_COM44RID(cCodCompr))) + ". Para liberar ou bloquear a autorização de entrega"
					ElseIf nOp == 2
						cMsgLink := "O(a) usuário(a) " + Alltrim(UsrFullName(__cUserID)) + " alterou em " + DTOC(Date()) + " as " + Time()
						cMsgLink += " a autorização de entrega número " + cNumPC + " feito na Filial " + Alltrim(SM0->M0_FILIAL)
						cMsgLink += " pelo(a) comprador(a) " + Alltrim(UsrFullName(U_COM44RID(cCodCompr))) + ". Para liberar ou bloquear a autorização de entrega"
					ElseIf nOp == 4
						cMsgLink := "O(a) usuário(a) " + Alltrim(UsrFullName(__cUserID)) + " estornou em " + DTOC(Date()) + " as " + Time()
						cMsgLink += " a liberação/bloqueio da autorização de entrega número " + cNumPC + " feito na Filial " + Alltrim(SM0->M0_FILIAL)
						cMsgLink += " pelo(a) comprador(a) " + Alltrim(UsrFullName(U_COM44RID(cCodCompr))) + ". Para liberar ou bloquear a autorização de entrega"
					ElseIf nOp == 5
						cMsgLink := "O(a) aprovador(a) " + Alltrim(UsrFullName(cUsrApr)) + " liberou em " + DTOC(Date()) + " as " + Time()
						cMsgLink += " o nível 01 da autorização de entrega número " + cNumPC + " feito na Filial " + Alltrim(SM0->M0_FILIAL)
						cMsgLink += " pelo(a) comprador(a) " + Alltrim(UsrFullName(U_COM44RID(cCodCompr))) + ". Para liberar ou bloquear a autorização de entrega"
					EndIf
				EndIf
				
				If nOp = 1
					If nTipo == 1
						cTitLink := "Aprovação de Pedido de Compra em Nível 01 (incluído)"
					ElseIf nTipo == 2
						cTitLink := "Aprovação de Autorização de Entrega em Nível 01 (incluída)"
					EndIf
				ElseIf nOp = 2
					If nTipo == 1
						cTitLink := "Aprovação de Pedido de Compra em Nível 01 (alterado)"
					Else
						cTitLink := "Aprovação de Autorização de Entrega em Nível 01 (alterada)"
					EndIf
				EndIf
				
				oHtml := oProcess:oHtml
				oHtml:ValByName("SC_DATE",GravaData(Date(),.T.,5))
				oHtml:ValByName("SC_TIME",Time())
				oHtml:ValByName("WF_TITULO",cTitLink)
				oHtml:ValByName("WF_OP","aprovador(a)")
				oHtml:ValByName("WF_DESC",cMsgLink)
				oHtml:ValByName("WF_LINK",cURL + "/WORKFLOW/" + cHtmlFile+ "l")
			
			EndIf
			
			oProcess:cSubject := cAssunto
			cDest := Lower(Alltrim(UsrRetMail(SCR->CR_USER)))
			
			If lAmbOfic
				If Empty(cDest)
					Alert("Aprovador " + Alltrim(UsrFullName(SCR->CR_USER)) + " sem e-mail cadastrado. Não será enviado e-mail para o aprovador.")
					oProcess:Track(IIF(nTipo==1,"100030","100010"),"Aprovador " + Alltrim(UsrFullName(SCR->CR_USER)) + " sem e-mail. Não foi enviado e-mail para o aprovador")
				Else
					oProcess:cTo := cDest
					oProcess:Track(IIF(nTipo==1,"100031","100011"),IIF(nOp==3,"Aviso ","Link ") + "enviado para o e-mail: " + cDest)
				EndIf
			Else
				cDest := ""
				If Empty(cDest)
					If SCR->CR_NIVEL == "01"
						cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX05","X5_DESCRI")))				
					Else
						cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX06","X5_DESCRI")))
					EndIf
				EndIf
				oProcess:cTo := cDest
				oProcess:Track(IIF(nTipo==1,"100031","100011"),IIF(nOp==3,"Aviso ","Link ") + "enviado para o e-mail: " + cDest)
			EndIf
			
			cMailID := oProcess:Start()
			cProcID := oProcess:fProcessID
			
			If nOp = 3
				RecLock("SCR",.F.)
				SCR->CR_A_WFID 	:= oProcess:fProcessID
				SCR->CR_A_MID	:= cMailID
				SCR->(MsUnLock())
			EndIf
		
		EndIf
	
	EndIf

	If lCont //Alex Borges 21/06/2016 - Chamado 339907
		If nOp = 1 .OR. nOp = 2
			SC7->(dbGoTop())
			SC7->(dbSeek(cChave))
			While SC7->(!Eof()) .And. SC7->C7_FILIAL + SC7->C7_NUM == cChave
				SC7->(Reclock("SC7",.F.))
				SC7->C7_A_WFID := SCR->CR_A_WFID
				SC7->C7_A_MID  := SCR->CR_A_MID
				SC7->(MsUnlock())
				SC7->(dbSkip())
			End
		EndIf
	EndIf
EndIf

UsrFullName(__cUserID)
WFSendMail({cEmpAnt,cFilAnt})

RestArea(_aAreaSCR)
RestArea(_aAreaSAL)
RestArea(_aAnterior)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM44ENC ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Checa se existe tarefa pendente p/ o processo e finaliza se³±±
±±³          ³ caso exista                                                ³±±        						  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM44ENC( _cCodProc , cProcID)

Local aArea	:= GetArea()

cProcID := Alltrim(cProcID)

DbSelectArea("WFA")
WFA->(DbSetOrder(2)) //WFA_FILIAL+WFA_IDENT
WFA->(DbSeek(xFilial("WFA")+cProcID))
                
While !WFA->(EOF()) .And. WFA->WFA_FILIAL+Left(WFA->WFA_IDENT,8) == xFilial("WFA")+cProcID
	//Instanciando o objeto oProcess() e utilizando o metodo Finish() para forcar o encerramento do processo.
	oProcess := TWFProcess():New(_cCodProc , "Reconstrucao do objeto:" + WFA->WFA_IDENT, WFA->WFA_IDENT)	
	oProcess:Finish()           
	WFA->(DbSkip())
End

RestArea(aArea)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM44RET ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa o retorno da liberacao ou bloqueio do PC ou AE N1 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM44RET(oProcess)

//Variaveis Locais
Local _lEnvSoli := GetNewPar("CE_PARWF03",.T.)
Local _lEnvComp := GetNewPar("CE_PARWF04",.T.)
Local _lEnvApro := GetNewPar("CE_PARWF05",.T.)
Local lContinua := .F.
Local cChave
Local cUsrAprov
Local cCodAprov
Local cGrpAprov
Local cNvlAprov
Local cOpAprov
Local cOBS
Local cTipoSCR
Local cNumSCR
Local aRetSaldo
Local nSaldo	 
Local nTotal
Local nSalDif

//Variaveis Privadas
Private _lTraSup  := .F.
Private _lTraAus  := .F.
Private _lAproSup := .F.
Private _cNivel
Private _dDataLib

oHtml       := oProcess:oHtml
cChave		:= oHtml:RetByName("AD_CHAVE")
cUsrAprov	:= oHtml:RetByName("AD_USRAPR")
cCodAprov	:= oHtml:RetByName("AD_CODAPR")
cGrpAprov	:= oHtml:RetByName("AD_GRPAPR")
//cNvlAprov	:= oHtml:RetByName("AD_NVLIB")
cNvlAprov	:= "01"
cOpAprov	:= oHtml:RetByName("AD_APROV")
cOBS		:= "WF-" + oHtml:RetByName("AD_OBS")

dbSelectArea("SC7")
SC7->(dbSetOrder(1))
If SC7->(dbSeek(cChave))
	lContinua := .T.
EndIf

If lContinua

	lContinua := .F.
	If SC7->C7_TIPO == 1
		cTipoSCR := "PC"
	Else
		cTipoSCR := "AE"
	EndIf

	//Posiciona no registro do aprovador no SCR
	cNumSCR := PADR(SC7->C7_NUM,TamSX3("CR_NUM")[1])
	dbSelectArea("SCR")
	SCR->(dbSetOrder(1))
	If SCR->(dbSeek( xFilial("SCR") + cTipoSCR + cNumSCR + cNvlAprov ))
		While SCR->(!Eof()) .And. SCR->CR_FILIAL + SCR->CR_TIPO + SCR->CR_NUM + SCR->CR_NIVEL == xFilial("SCR") + cTipoSCR + cNumSCR + cNvlAprov
			If Alltrim(SCR->CR_USER) == Alltrim(cUsrAprov) .And. Alltrim(SCR->CR_APROV) == Alltrim(cCodAprov)
				lContinua := .T.
				Exit
			EndIf
			SCR->(DbSkip())
		End
	EndIf
	
EndIf

If lContinua
	lContinua := .F.
	aRetSaldo := MaSalAlc(Alltrim(cCodAprov),Date())
	nSaldo 	  := aRetSaldo[1]
	nTotal    := xMoeda(SCR->CR_TOTAL,SCR->CR_MOEDA,aRetSaldo[2],SCR->CR_EMISSAO,,SCR->CR_TXMOEDA)

	dbSelectArea("SAL")       
	SAL->(dbSetOrder(3))
	IF !SAL->(DbSeek(xFilial("SAL")+cGrpAprov+cCodAprov))
		If !Empty(SCR->(FieldPos("CR_USERORI")))
	           SAL->(DbSeek(xFilial("SAL")+cGrpAprov+SCR->CR_APRORI)) 
	    EndIf
	EndIf
		
	If cOpAprov == "S"
		If SAL->AL_LIBAPR != "A"
			nSalDif := nSaldo
		Else
			nSalDif := nSaldo - nTotal
		EndIf
		
		If nSalDif < 0
			U_COM44SAL()
		Else
			lContinua := .T.
		EndIf
	Else
		lContinua := .T.
	EndIf	
EndIf

If lContinua
	_cNivel := "01" //SCR->CR_NIVEL
	MaAlcDoc({SCR->CR_NUM,SCR->CR_TIPO,nTotal,cCodAprov,,cGrpAprov,,,,,cObs},Date(),If(cOpAprov=="S",4,6))
	If _lEnvSoli .OR. _lEnvComp
		U_COM44AVI(.T.,cCodAprov,.F.,cUsrAprov,_lEnvSoli,_lEnvComp)
	EndIf

	//Envia Workflow para o aprovador N2
	If cOpAprov == "S" //.And. nSit == 2
		COM44AN2(cChave,cCodAprov,cUsrAprov,cGrpAprov)
	EndIf

EndIf

WFSendMail({cEmpAnt,cFilAnt})

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM44OUT ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa o timeout referente ao prazo de liberacao do PC/AE³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM44OUT(oProcess)

Local lAmbOfic  := IIF(Alltrim(Upper(GetEnvServer())) $ Alltrim(Upper(GetNewPar("CE_AMBOFWF",""))),.T.,.F.)
Local _cEmlTime := GetNewPar("CE_PARWF07","")
Local lContinua := .F.
Local cChave
Local cTitulo
Local cMsg
Local cCompl
Local nTipo
Local cAlias
Local cAssunto
Local cFilPC	
Local cNumPC	
Local dEmisPC	
Local cProcWF	
Local cWFMailID
Local cSolicPC
Local cURL	
Local cCodProc
Local cProcID
Local cMoedaDoc
Local cMoedaAlc
Local cTipoSCR
Local cNumSCR
Local cFornece
Local cLoja
Local cCodCompr
Local cGrpAprov
Local cTipoLib
Local aRetSaldo
Local nTaxa
Local nMoedaDoc
Local nTotal
Local cNivel
Local cDate
Local cTime
Local cUsrAprov
Local cCodAprov
Local cNvlAprov
Local cHtmlFile

Set Century On

oHtml := oProcess:oHtml
cDate		:= DTOC(oHtml:RetByName("AD_DATE"))
cTime		:= oHtml:RetByName("AD_TIME")
cChave		:= oHtml:RetByName("AD_CHAVE")
cUsrAprov	:= oHtml:RetByName("AD_USRAPR")
cCodAprov	:= oHtml:RetByName("AD_CODAPR")
//cNvlAprov	:= oHtml:RetByName("AD_NVLIB")
cNvlAprov	:= "01"

dbSelectArea("SC7")
SC7->(dbSetOrder(1))
If SC7->(DbSeek(cChave))
	lContinua := .T.
EndIf

If lContinua
	lContinua := .F.

	aValores := U_GetValor(cChave)
	
	SC7->(dbSeek(cChave))
	
	cFilPC		:= SC7->C7_FILIAL
	cNumPC		:= SC7->C7_NUM
	dEmisPC		:= SC7->C7_EMISSAO
	cProcWF		:= SC7->C7_A_WFID
	cWFMailID	:= SC7->C7_A_MID
	nTipo		:= SC7->C7_TIPO
	cURL        := Alltrim(GetNewPar(IIF(lAmbOfic,"CE_URLPROD","CE_URLTEST"),""))
	cNumSCR		:= PADR(SC7->C7_NUM,TamSX3("CR_NUM")[1])
	cFornece	:= SC7->C7_FORNECE
	cLoja		:= SC7->C7_LOJA
	//cCodCompr	:= SC7->C7_COMPRAD Alex Borges 25/07/2014 - Chamado 301935
	cGrpAprov	:= SC7->C7_APROV
	nMoedaDoc	:= SC7->C7_MOEDA
    
	// Verifica o comprador do PC
	//Alex Borges 25/07/2014 Chamado 301935
	If Empty(SC7->C7_NUMIMP)
		cCodCompr	:= SC7->C7_COMPRAD 
	Else
	    dbSelectArea("SW2")
	    dbSetOrder(1)
	    If dbSeek(xFilial("SW2")+SC7->C7_NUM)
	    	dbSelectArea("SY1")
		    dbSetOrder(1)
	    	If dbSeek(xFilial("SY1")+SW2->W2_COMPRA)
	    		PswOrder(1)
				// Busca o login do usuario
				If PswSeek(SY1->Y1_USER)  	
					_aUser:= PswRet(1)
					cCodCompr := _aUser[1][2]
				EndIf
	    	EndIf
	    EndIf
	EndIf
	
	If nTipo == 1
		cCodProc := "100001"
		cAlias	 := "SC1"
		cTipoSCR := "PC"
	Else
		cCodproc := "100002"
		cAlias	 := "SC3"
		cTipoSCR := "AE"
	EndIf

	cNumSCR := PADR(SC7->C7_NUM,TamSX3("CR_NUM")[1])

	dbSelectArea("SCR")
	SCR->(dbSetOrder(1))
	If SCR->( dbSeek(xFilial("SCR") + cTipoSCR + cNumSCR + cNvlAprov ))
		While !SCR->(EOF()) .And. SCR->CR_FILIAL+SCR->CR_TIPO+SCR->CR_NUM+SCR->CR_NIVEL == xFilial("SCR")+cTipoSCR+cNumSCR+cNvlAprov
			If Alltrim(SCR->CR_USER) == Alltrim(cUsrAprov) .And. Alltrim(SCR->CR_APROV) == Alltrim(cCodAprov)
				lContinua := .T.
				cHtmlFile := Alltrim(SCR->CR_A_MID) + ".html"
				Exit
			EndIf
			
			SCR->(DbSkip())
		End
	EndIf
EndIf

If lContinua	
	cNivel := SCR->CR_NIVEL
	cMoedaDoc := GetNewPar("MV_MOEDA" + Alltrim(Str(nMoedaDoc)),"")

	DbSelectArea(cAlias)
	(cAlias)->(DbSetOrder(1))

	DbSelectArea("SAL")

	aRetSaldo := MaSalAlc(SCR->CR_APROV,SCR->CR_EMISSAO)
	nTotal    := xMoeda(SCR->CR_TOTAL,If(SCR->(FieldPos("CR_MOEDA")>0),SCR->CR_MOEDA,1),aRetSaldo[2],SCR->CR_EMISSAO,,If(SCR->(FieldPos("CR_TXMOEDA")>0),SCR->CR_TXMOEDA,0))
	cMoedaAlc := GetNewPar("MV_MOEDA" + Alltrim(Str(aRetSaldo[2])),"")

	If nTipo == 1
		cTitulo := "Aviso para liberar/bloquear o Pedido de Compra"
		cCompl	:= "timeout (prazo de aviso ao aprovador para liberar/bloquear o pedido de compra)"
		cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), o pedido de compra abaixo ainda não foi liberado/bloqueado. "
		cMsg	+= "O link para liberação/bloqueio foi enviado por e-mail em " + cDate + " as " + cTime + ". Favor verificar."
		cAssunto := "Aviso de não liberação/bloqueio do PC " + SC7->C7_NUM
		oProcess := TWFProcess():New(cCodProc,"Montagem e envio de aviso timeout liberação/bloqueio Pedido de Compra",cWFMailID)
	Else
		cTitulo := "Aviso para liberar/bloquear a Autorização de Entrega"
		cCompl	:= "timeout (prazo de aviso ao aprovador para liberar/bloquear a autorização de entrega)"
		cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), a autorização de entrega abaixo ainda não foi liberada/bloqueada. "
		cMsg	+= "O link para liberação/bloqueio foi enviado por e-mail em " + cDate + " as " + cTime + ". Favor verificar."
		cAssunto := "Aviso de não liberação/bloqueio da AE " + SC7->C7_NUM
		oProcess := TWFProcess():New(cCodProc,"Montagem e envio de aviso timeout liberação/bloqueio Autorização de Entrega",cWFMailID)
	EndIf

	U_COM44PRO(@oProcess)

	If nTipo == 1
		oProcess:NewTask("Montagem e envio de aviso timeout liberação/bloqueio Pedido de Compra","\Workflow\html\ZCOMW47.HTML")
		oProcess:Track("100040","Comunicação prazo para liberar/bloquear nível " + cNivel + " PC número " + cNumPC)
	Else
		oProcess:NewTask("Montagem e envio de aviso timeout liberação/bloqueio Autorização de Entrega","\Workflow\html\ZCOMW47.HTML")
		oProcess:Track("100020","Comunicação prazo para liberar/bloquear nível " + cNivel + " AE número " + cNumPC)
	EndIf
		
	oHtml := oProcess:oHtml

	DbSelectArea("SAL")
	SAL->(DbSetOrder(3))
	If SAL->(DbSeek(xFilial("SAL")+cGrpAprov+SCR->CR_APROV))
		If SAL->AL_LIBAPR == "A"
			cTipoLib := "Aprovação"
		Else
			cTipoLib := "Visto/Livre"
		EndIf
	ElseIf SAL->(DbSeek(xFilial("SAL")+cGrpAprov+SCR->CR_APRORI))
		If SAL->AL_LIBAPR == "A"
			cTipoLib := "Aprovação"
		Else
			cTipoLib := "Visto/Livre"
		EndIf
	Else
		cTipoLib := "Visto/Livre"
	EndIf

	nTaxa := RecMoeda(SCR->CR_EMISSAO,aRetSaldo[2]) / RecMoeda(SCR->CR_EMISSAO,nMoedaDoc)
	oHtml:ValByName("HTML_TITULO",IIF(nTipo==1,"Aprovação Pedido de Compra","Aprovação Autorização de Entrega"))
	oHtml:ValByName("AD_DATE",GravaData(Date(),.T.,5))
	oHtml:ValByName("AD_TIME",Time())
	oHtml:ValByName("AD_CHAVE",cChave)
	oHtml:ValByName("AD_CODPROC",cCodProc)
	oHtml:ValByName("AD_IDUSR",__cUserID)
	oHtml:ValByName("AD_USRAPR",SCR->CR_USER)
	oHtml:ValByName("AD_CODAPR",SCR->CR_APROV)
	oHtml:ValByName("AD_GRPAPR",cGrpAprov)
	oHtml:ValByName("AD_TPLIB",cTipoLib)
	oHtml:ValByName("AD_NVLIB",SCR->CR_NIVEL)
	oHtml:ValByName("AD_TITULO",cTitulo)
	oHtml:ValByName("AD_INFO",cMsg)
	oHtml:ValByName("AD_FILIAL",cFilPC + " - " + Alltrim(SM0->M0_FILIAL))
	oHtml:ValByName("AD_LCB2",IIF(nTipo==1,"Número do Pedido","Número da Autorização"))
	oHtml:ValByName("AD_NUM",cNumPC)
	oHtml:ValByName("AD_EMISSAO",GravaData(dEmisPC,.T.,5))
	oHtml:ValByName("AD_lCB4",IIF(nTipo==1,"Solicitante","Contratante"))
	oHtml:ValByName("AD_FORNECEDOR",cFornece + "/" + cLoja + " - " + Alltrim(Posicione("SA2",1,xFilial("SA2")+cFornece+cLoja,"A2_NOME")))
	oHtml:ValByName("AD_COMPRADOR",Alltrim(UsrFullName(U_COM44RID(cCodCompr))))
	oHtml:ValByName("AD_PROCID",oProcess:fProcessID)
	oHtml:ValByName("AD_TP_OP",cCompl)
	oHtml:ValByName("AD_LIT1",IIF(nTipo==1,"Item PC","Item AE"))
	oHtml:ValByName("AD_LIT8",IIF(nTipo==1,"Número SC","Número CP"))
	oHtml:ValByName("AD_LIT9",IIF(nTipo==1,"Item SC","Item CP"))

	If !lAmbOfic
		oHtml:ValByName("MSG_TESTE","ATENÇÃO! Processo executado em ambiente de testes. Não tem valor oficial.")
	EndIf

	DbSelectArea("SC7")
	SC7->(DbSetOrder(1))
	SC7->(DbSeek(cChave))
	While !SC7->(EOF()) .And.SC7->C7_FILIAL+SC7->C7_NUM == cChave
		AADD(oHtml:ValByName("AD_ITEM.ITEM"),SC7->C7_ITEM)
		AADD(oHtml:ValByName("AD_ITEM.PRODUTO"),Alltrim(SC7->C7_PRODUTO))
		AADD(oHtml:ValByName("AD_ITEM.DESC"),Alltrim(SC7->C7_DESCRI))
		AADD(oHtml:ValByName("AD_ITEM.QTDE"),Alltrim(Transform(SC7->C7_QUANT,X3Picture("C7_QUANT"))))
		AADD(oHtml:ValByName("AD_ITEM.PR_UNIT"),Alltrim(Transform(SC7->C7_PRECO,X3Picture("C7_PRECO"))))
		AADD(oHtml:ValByName("AD_ITEM.PR_TOTAL"),Alltrim(Transform(SC7->C7_TOTAL,X3Picture("C7_TOTAL"))))
		AADD(oHtml:ValByName("AD_ITEM.PRAZO_ENT"),GravaData(SC7->C7_DATPRF,.T.,5))
		AADD(oHtml:ValByName("AD_ITEM.SC_CP"),SC7->C7_NUMSC)
		AADD(oHtml:ValByName("AD_ITEM.IT_SC_PC"),SC7->C7_ITEMSC)
		If (cAlias)->(DbSeek(xFilial(cAlias)+SC7->C7_NUMSC+SC7->C7_ITEMSC))
			cSolicPC := UsrFullName((cAlias)->&(Right(cAlias,2)+"_USER"))
		EndIf
		SC7->(DbSkip())
	End

	oHtml:ValByName("AD_SOL_CONT",Alltrim(cSolicPC))
	oHtml:ValByName("AD_VLR_MERC",Alltrim(Transform(aValores[VALMERC],X3Picture("C7_TOTAL"))))
	oHtml:ValByName("AD_FRETE",Alltrim(Transform(aValores[FRETE],X3Picture("C7_FRETE"))))
	oHtml:ValByName("AD_DESC",Alltrim(Transform(aValores[VALDESC],X3Picture("C7_VLDESC"))))
	oHtml:ValByName("AD_DESP",Alltrim(Transform(aValores[VALDESP],X3Picture("C7_DESPESA"))))
	oHtml:ValByName("AD_SEG",Alltrim(Transform(aValores[SEGURO],X3Picture("C7_DESPESA"))))
	oHtml:ValByName("AD_LRP6",IIF(nTipo==1,"Total do Pedido","Total da Autorização"))
	oHtml:ValByName("AD_TOTAL",Alltrim(Transform(aValores[TOTPED],X3Picture("C7_TOTAL"))))
	oHtml:ValByName("AD_LRP7",IIF(nTipo==1,"Moeda do Pedido","Moeda da Autorização"))
	oHtml:ValByName("AD_MOEDA_PCAE",Alltrim(cMoedaDoc))
	oHtml:ValByName("AD_MOEDA_ALC",Alltrim(cMoedaAlc))
	oHtml:ValByName("AD_TX_CONV",Alltrim(Transform(nTaxa,X3Picture("M2_MOEDA" + Alltrim(Str(aRetSaldo[2]))))))
	oHtml:ValByName("AD_LRP10",IIF(nTipo==1,"Total Pedido Alçada","Total Autorização Alçada"))
	oHtml:ValByName("AD_TOT_ALC",Alltrim(Transform(nTotal,X3Picture("AK_LIMITE"))))
	oHtml:ValByName("AD_TP_LIB",cTipoLib)
	oHtml:ValByName("AD_NIVEL",SCR->CR_NIVEL)
	oHtml:ValByName("WF_LINK",cURL + "/WORKFLOW/" + cHtmlFile) //Felipe 02/09/13 - Inclusao do link no email do timeout
	oProcess:cSubject := cAssunto

	If Empty(_cEmlTime)
		cDest := Lower(Alltrim(UsrRetMail(SCR->CR_USER)))
	Else
		cDest := Alltrim(_cEmlTime)
	EndIf

	If lAmbOfic
		If Empty(cDest)
			oProcess:Track(IIF(nTipo==1,"100030","100010"),"Aprovador " + Alltrim(UsrFullName(SCR->CR_USER)) + " sem e-mail. Não foi enviado e-mail para o aprovador")
		Else
			oProcess:cTo := cDest
			oProcess:Track(IIF(nTipo==1,"100031","100011"),"Aviso enviado para o e-mail: " + cDest)
		EndIf
	Else
		If Empty(cDest)
			If SCR->CR_NIVEL == "01"
				cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX05","X5_DESCRI")))
			Else
				cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX06","X5_DESCRI")))
			EndIf			
		EndIf
		oProcess:cTo := cDest
	EndIf

	oProcess:Start()

EndIf

WFSendMail({cEmpAnt,cFilAnt})

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM44VER ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o aprovador ja liberou/bloqueou o documento em ³±±
±±³          ³ outro nivel                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM44VER(cTipoDoc,cNumDoc,cCodAprov,cNivel)

Local aArea		:= GetArea()
Local aAreaSCR	:= SCR->(GetArea())
Local aAreaSAK	:= SAK->(GetArea())
Local lRetorno	:= .T.
Local cUsrApr	:= ""

DbSelectArea("SAK")
SAK->(DbSetOrder(1))
If SAK->(DbSeek(xFilial("SAK")+cCodAprov))
	cUsrApr 	:= SAK->AK_USER
Else
	lRetorno 	:= .F.
EndIf

If lRetorno

	DbSelectArea("SCR")
	SCR->(DbSetOrder(1))
	SCR->(DbSeek(xFilial("SCR")+cTipoDoc+cNumDoc))
	While !SCR->(EOF()) .And. SCR->CR_FILIAL+SCR->CR_TIPO+SCR->CR_NUM == xFilial("SCR")+cTipoDoc+cNumDoc
		If SCR->CR_NIVEL != cNivel .And. SCR->CR_USER == cUsrApr .And. SCR->CR_STATUS $ "03$04"
			lRetorno := .F.
			Exit
		EndIf
		SCR->(DbSkip())
	End

EndIf

RestArea(aAreaSAK)
RestArea(aAreaSCR)
RestArea(aArea)

Return (lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM44VAN ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Dispara o e-mail para o aprovador avisando que o mesmo ja  ³±±
±±³          ³ liberou/bloqueou o documento em outro nivel                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM44VAN()

Local cChave	:= SC7->C7_FILIAL + SC7->C7_NUM
Local lAmbOfic  := IIF(Alltrim(Upper(GetEnvServer())) $ Alltrim(Upper(GetNewPar("CE_AMBOFWF",""))),.T.,.F.)
Local cTitulo
Local cMsg
Local cCompl
Local nTipo
Local cAlias
Local cAssunto
Local cFilPC	
Local cNumPC	
Local dEmisPC	
Local cProcWF	
Local cWFMailID
Local cSolicPC
Local cURL	
Local cCodProc
Local cProcID
Local cMoedaDoc
Local cMoedaAlc
Local cTipoSCR
Local cNumSCR
Local cFornece
Local cLoja
Local cCodCompr
Local cGrpAprov
Local cTipoLib
Local aRetSaldo
Local nTaxa
Local nMoedaDoc
Local nTotal
Local cNivel

Set Century On

DbSelectArea("SC7")
SC7->(DbSetOrder(1))
SC7->(DbSeek(cChave))

aValores := U_GetValor(cChave)

SC7->(DbSeek(cChave))

cFilPC		:= SC7->C7_FILIAL
cNumPC		:= SC7->C7_NUM
dEmisPC		:= SC7->C7_EMISSAO
cProcWF		:= SC7->C7_A_WFID
cWFMailID	:= SC7->C7_A_MID
nTipo		:= SC7->C7_TIPO
cURL        := Alltrim(GetNewPar(IIF(lAmbOfic,"CE_URLPROD","CE_URLTEST"),""))
cNumSCR		:= PADR(SC7->C7_NUM,TamSX3("CR_NUM")[1])
cFornece	:= SC7->C7_FORNECE
cLoja		:= SC7->C7_LOJA
//cCodCompr	:= SC7->C7_COMPRAD //Alex Borges 25/07/2014 Chamado 301935
cGrpAprov	:= SC7->C7_APROV
nMoedaDoc	:= SC7->C7_MOEDA  

// Verifica o comprador do PC
//Alex Borges 25/07/2014 Chamado 301935
If Empty(SC7->C7_NUMIMP)
	cCodCompr	:= SC7->C7_COMPRAD 
Else
    dbSelectArea("SW2")
    dbSetOrder(1)
    If dbSeek(xFilial("SW2")+SC7->C7_NUM)
    	dbSelectArea("SY1")
	    dbSetOrder(1)
    	If dbSeek(xFilial("SY1")+SW2->W2_COMPRA)
    		PswOrder(1)
			// Busca o login do usuario
			If PswSeek(SY1->Y1_USER)  	
				_aUser:= PswRet(1)
				cCodCompr := _aUser[1][2]
			EndIf
    	EndIf
    EndIf
EndIf

If nTipo == 1
	cCodProc := "100001"
	cAlias	 := "SC1"
	cTipoSCR := "PC"
Else
	cCodproc := "100002"
	cAlias	 := "SC3"
	cTipoSCR := "AE"
EndIf

cNivel := "01"
cMoedaDoc := GetNewPar("MV_MOEDA" + Alltrim(Str(nMoedaDoc)),"")

DbSelectArea(cAlias)
(cAlias)->(DbSetOrder(1))

DbSelectArea("SAL")

aRetSaldo := MaSalAlc(SCR->CR_APROV,SCR->CR_EMISSAO)
nTotal    := xMoeda(SCR->CR_TOTAL,If(SCR->(FieldPos("CR_MOEDA")>0),SCR->CR_MOEDA,1),aRetSaldo[2],SCR->CR_EMISSAO,,If(SCR->(FieldPos("CR_TXMOEDA")>0),SCR->CR_TXMOEDA,0))
cMoedaAlc := GetNewPar("MV_MOEDA" + Alltrim(Str(aRetSaldo[2])),"")

If nTipo == 1
	cTitulo := "Pedido de Compra já Liberado/Bloqueado em Outro Nível pelo Aprovador"
	cCompl	:= "tentativa em " + DTOC(Date()) + " as " + Time() + " de liberar o pedido de compra já liberado/bloqueado pelo aprovador em outro nível"
	cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), o pedido de compra abaixo não foi liberado via workflow por estar liberado/bloqueado em outro nível pelo mesmo aprovador."
	cAssunto := "PC " + SC7->C7_NUM + " já liberado/bloqueado em outro nível pelo aprovador"
	oProcess := TWFProcess():New(cCodProc,"Pedido de Compra já Liberado/Bloqueado em Outro Nível pelo Aprovador",cWFMailID)
Else
	cTitulo := "Autorização de Entrega já Liberada/Bloqueada em Outro Nível pelo Aprovador"
	cCompl	:= "tentativa em " + DTOC(Date()) + " as " + Time() + " de liberar a autorização de entrega já liberada/bloqueada pelo aprovador em outro nível"
	cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), a autorização de entrega abaixo não foi liberada via workflow por estar liberada/bloqueada em outro nível pelo mesmo aprovador."
	cAssunto := "AE " + SC7->C7_NUM + " já liberada/bloqueada em outro nível pelo aprovador"
	oProcess := TWFProcess():New(cCodProc,"Autorização de Entrega já Liberada/Bloqueada em Outro Nível pelo Aprovador",cWFMailID)
EndIf

U_COM44PRO(@oProcess)

If nTipo == 1
	oProcess:NewTask("Pedido de Compra já Liberado/Bloqueado em Outro Nível pelo Aprovador","\Workflow\html\ZCOMW07.HTML")
	oProcess:Track("100045","PC número " + cNumPC + " já liberado/bloqueado pelo aprovador " + Alltrim(UsrFullName(SCR->CR_USER)) + " em outro nível")
Else
	oProcess:NewTask("Autorização de Entrega já Liberada/Bloqueada em Outro Nível pelo Aprovador","\Workflow\html\ZCOMW07.HTML")
	oProcess:Track("100025","AE número " + cNumPC + " já liberado/bloqueado pelo aprovador " + Alltrim(UsrFullName(SCR->CR_USER)) + " em outro nível")
EndIf
	
oHtml := oProcess:oHtml

DbSelectArea("SAL")
SAL->(DbSetOrder(3))
If SAL->(DbSeek(xFilial("SAL")+cGrpAprov+SCR->CR_APROV))
	If SAL->AL_LIBAPR == "A"
		cTipoLib := "Aprovação"
	Else
		cTipoLib := "Visto/Livre"
	EndIf
ElseIf SAL->(DbSeek(xFilial("SAL")+cGrpAprov+SCR->CR_APRORI))
	If SAL->AL_LIBAPR == "A"
		cTipoLib := "Aprovação"
	Else
		cTipoLib := "Visto/Livre"
	EndIf
Else
	cTipoLib := "Visto/Livre"
EndIf

nTaxa := RecMoeda(SCR->CR_EMISSAO,aRetSaldo[2]) / RecMoeda(SCR->CR_EMISSAO,nMoedaDoc)
oHtml:ValByName("HTML_TITULO",IIF(nTipo==1,"Aprovação Pedido de Compra","Aprovação Autorização de Entrega"))
oHtml:ValByName("AD_DATE",GravaData(Date(),.T.,5))
oHtml:ValByName("AD_TIME",Time())
oHtml:ValByName("AD_CHAVE",cChave)
oHtml:ValByName("AD_CODPROC",cCodProc)
oHtml:ValByName("AD_IDUSR",__cUserID)
oHtml:ValByName("AD_USRAPR",SCR->CR_USER)
oHtml:ValByName("AD_CODAPR",SCR->CR_APROV)
oHtml:ValByName("AD_GRPAPR",cGrpAprov)
oHtml:ValByName("AD_TPLIB",cTipoLib)
oHtml:ValByName("AD_NVLIB",SCR->CR_NIVEL)
oHtml:ValByName("AD_TITULO",cTitulo)
oHtml:ValByName("AD_INFO",cMsg)
oHtml:ValByName("AD_FILIAL",cFilPC + " - " + Alltrim(SM0->M0_FILIAL))
oHtml:ValByName("AD_LCB2",IIF(nTipo==1,"Número do Pedido","Número da Autorização"))
oHtml:ValByName("AD_NUM",cNumPC)
oHtml:ValByName("AD_EMISSAO",GravaData(dEmisPC,.T.,5))
oHtml:ValByName("AD_lCB4",IIF(nTipo==1,"Solicitante","Contratante"))
oHtml:ValByName("AD_FORNECEDOR",cFornece + "/" + cLoja + " - " + Alltrim(Posicione("SA2",1,xFilial("SA2")+cFornece+cLoja,"A2_NOME")))
oHtml:ValByName("AD_COMPRADOR",Alltrim(UsrFullName(U_COM44RID(cCodCompr))))
oHtml:ValByName("AD_PROCID",oProcess:fProcessID)
oHtml:ValByName("AD_TP_OP",cCompl)
oHtml:ValByName("AD_LIT1",IIF(nTipo==1,"Item PC","Item AE"))
oHtml:ValByName("AD_LIT8",IIF(nTipo==1,"Número SC","Número CP"))
oHtml:ValByName("AD_LIT9",IIF(nTipo==1,"Item SC","Item CP"))

If !lAmbOfic
	oHtml:ValByName("MSG_TESTE","ATENÇÃO! Processo executado em ambiente de testes. Não tem valor oficial.")
EndIf

DbSelectArea("SC7")
SC7->(DbSetOrder(1))
SC7->(DbSeek(cChave))

While !SC7->(EOF()) .And.SC7->C7_FILIAL+SC7->C7_NUM == cChave
	AADD(oHtml:ValByName("AD_ITEM.ITEM"),SC7->C7_ITEM)
	AADD(oHtml:ValByName("AD_ITEM.PRODUTO"),Alltrim(SC7->C7_PRODUTO))
	AADD(oHtml:ValByName("AD_ITEM.DESC"),Alltrim(SC7->C7_DESCRI))
	AADD(oHtml:ValByName("AD_ITEM.QTDE"),Alltrim(Transform(SC7->C7_QUANT,X3Picture("C7_QUANT"))))
	AADD(oHtml:ValByName("AD_ITEM.PR_UNIT"),Alltrim(Transform(SC7->C7_PRECO,X3Picture("C7_PRECO"))))
	AADD(oHtml:ValByName("AD_ITEM.PR_TOTAL"),Alltrim(Transform(SC7->C7_TOTAL,X3Picture("C7_TOTAL"))))
	AADD(oHtml:ValByName("AD_ITEM.PRAZO_ENT"),GravaData(SC7->C7_DATPRF,.T.,5))
	AADD(oHtml:ValByName("AD_ITEM.SC_CP"),SC7->C7_NUMSC)
	AADD(oHtml:ValByName("AD_ITEM.IT_SC_PC"),SC7->C7_ITEMSC)

	If (cAlias)->(DbSeek(xFilial(cAlias)+SC7->C7_NUMSC+SC7->C7_ITEMSC))
		cSolicPC := UsrFullName((cAlias)->&(Right(cAlias,2)+"_USER"))
	EndIf
	
	SC7->(DbSkip())
End

oHtml:ValByName("AD_SOL_CONT",Alltrim(cSolicPC))
oHtml:ValByName("AD_VLR_MERC",Alltrim(Transform(aValores[VALMERC],X3Picture("C7_TOTAL"))))
oHtml:ValByName("AD_FRETE",Alltrim(Transform(aValores[FRETE],X3Picture("C7_FRETE"))))
oHtml:ValByName("AD_DESC",Alltrim(Transform(aValores[VALDESC],X3Picture("C7_VLDESC"))))
oHtml:ValByName("AD_DESP",Alltrim(Transform(aValores[VALDESP],X3Picture("C7_DESPESA"))))
oHtml:ValByName("AD_SEG",Alltrim(Transform(aValores[SEGURO],X3Picture("C7_DESPESA"))))
oHtml:ValByName("AD_LRP6",IIF(nTipo==1,"Total do Pedido","Total da Autorização"))
oHtml:ValByName("AD_TOTAL",Alltrim(Transform(aValores[TOTPED],X3Picture("C7_TOTAL"))))
oHtml:ValByName("AD_LRP7",IIF(nTipo==1,"Moeda do Pedido","Moeda da Autorização"))
oHtml:ValByName("AD_MOEDA_PCAE",Alltrim(cMoedaDoc))
oHtml:ValByName("AD_MOEDA_ALC",Alltrim(cMoedaAlc))
oHtml:ValByName("AD_TX_CONV",Alltrim(Transform(nTaxa,X3Picture("M2_MOEDA" + Alltrim(Str(aRetSaldo[2]))))))
oHtml:ValByName("AD_LRP10",IIF(nTipo==1,"Total Pedido Alçada","Total Autorização Alçada"))
oHtml:ValByName("AD_TOT_ALC",Alltrim(Transform(nTotal,X3Picture("AK_LIMITE"))))
oHtml:ValByName("AD_TP_LIB",cTipoLib)
oHtml:ValByName("AD_NIVEL",SCR->CR_NIVEL)
oProcess:cSubject := cAssunto
cDest := Lower(Alltrim(UsrRetMail(SCR->CR_USER)))

If lAmbOfic
	If Empty(cDest)
		oProcess:Track(IIF(nTipo==1,"100030","100010"),"Aprovador " + Alltrim(UsrFullName(SCR->CR_USER)) + " sem e-mail. Não foi enviado e-mail para o aprovador")
	Else
		oProcess:cTo := cDest
		oProcess:Track(IIF(nTipo==1,"100031","100011"),"Aviso enviado para o e-mail: " + cDest)
	EndIf
Else
	cDest := ""
	If Empty(cDest)
		If SCR->CR_NIVEL == "01"
			cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX05","X5_DESCRI")))
		Else
			cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX06","X5_DESCRI")))
		EndIf
	EndIf
	oProcess:cTo := cDest
	oProcess:Track(IIF(nTipo==1,"100031","100011"),"Aviso enviado para o e-mail: " + cDest)
EndIf

oProcess:Start()

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM44SAL ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Dispara o e-mail para o aprovador avisando insuficiencia   ³±±
±±³          ³ de saldo										              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM44SAL()

Local cChave	:= SC7->C7_FILIAL + SC7->C7_NUM
Local lAmbOfic  := IIF(Alltrim(Upper(GetEnvServer())) $ Alltrim(Upper(GetNewPar("CE_AMBOFWF",""))),.T.,.F.)
Local cTitulo
Local cMsg
Local cCompl
Local nTipo
Local cAlias
Local cAssunto
Local cFilPC	
Local cNumPC	
Local dEmisPC	
Local cProcWF	
Local cWFMailID
Local cSolicPC
Local cURL	
Local cCodProc
Local cProcID
Local cMoedaDoc
Local cMoedaAlc
Local cTipoSCR
Local cNumSCR
Local cFornece
Local cLoja
Local cCodCompr
Local cGrpAprov
Local cTipoLib
Local aRetSaldo
Local nTaxa
Local nMoedaDoc
Local nTotal
Local cNivel

Set Century On

DbSelectArea("SC7")
SC7->(DbSetOrder(1))
SC7->(DbSeek(cChave))

aValores := U_GetValor(cChave)

SC7->(DbSeek(cChave))

cFilPC		:= SC7->C7_FILIAL
cNumPC		:= SC7->C7_NUM
dEmisPC		:= SC7->C7_EMISSAO
cProcWF		:= SC7->C7_A_WFID
cWFMailID	:= SC7->C7_A_MID
nTipo		:= SC7->C7_TIPO
cURL        := Alltrim(GetNewPar(IIF(lAmbOfic,"CE_URLPROD","CE_URLTEST"),""))
cNumSCR		:= PADR(SC7->C7_NUM,TamSX3("CR_NUM")[1])
cFornece	:= SC7->C7_FORNECE
cLoja		:= SC7->C7_LOJA
//cCodCompr	:= SC7->C7_COMPRAD //Alex Borges 25/07/2014 Chamado 301935
cGrpAprov	:= SC7->C7_APROV
nMoedaDoc	:= SC7->C7_MOEDA

// Verifica o comprador do PC
//Alex Borges 25/07/2014 Chamado 301935
If Empty(SC7->C7_NUMIMP)
	cCodCompr	:= SC7->C7_COMPRAD 
Else
	dbSelectArea("SW2")
    dbSetOrder(1)
    If dbSeek(xFilial("SW2")+SC7->C7_NUM)
    	dbSelectArea("SY1")
	    dbSetOrder(1)
    	If dbSeek(xFilial("SY1")+SW2->W2_COMPRA)
    		PswOrder(1)
			// Busca o login do usuario
			If PswSeek(SY1->Y1_USER)  	
				_aUser:= PswRet(1)
				cCodCompr := _aUser[1][2]
			EndIf
    	EndIf
    EndIf
EndIf

If nTipo == 1
	cCodProc := "100001"
	cAlias	 := "SC1"
	cTipoSCR := "PC"
Else
	cCodproc := "100002"
	cAlias	 := "SC3"
	cTipoSCR := "AE"
EndIf

cNivel := "01" //SCR->CR_NIVEL
cMoedaDoc := GetNewPar("MV_MOEDA" + Alltrim(Str(nMoedaDoc)),"")

DbSelectArea(cAlias)
(cAlias)->(DbSetOrder(1))

DbSelectArea("SAL")

//aRetSaldo := MaSalAlc(SCR->CR_APROV,SCR->CR_EMISSAO) // Alex Borges - 05/11/14  Chamado 301935
aRetSaldo := MaSalAlc(SCR->CR_APROV,DATE())
nTotal    := xMoeda(SCR->CR_TOTAL,If(SCR->(FieldPos("CR_MOEDA")>0),SCR->CR_MOEDA,1),aRetSaldo[2],SCR->CR_EMISSAO,,If(SCR->(FieldPos("CR_TXMOEDA")>0),SCR->CR_TXMOEDA,0))
cMoedaAlc := GetNewPar("MV_MOEDA" + Alltrim(Str(aRetSaldo[2])),"")

If nTipo == 1
	cTitulo := "Insuficiência de Saldo"
	cCompl	:= "insuficiência de saldo para liberar o Pedido de Compra em " + DTOC(Date()) + " as " + Time()
	cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), o pedido de compra abaixo não foi liberado via workflow por insuficiência de saldo. "
	cMsg	+= " Saldo disponível: " + Alltrim(A097Moeda(aRetSaldo[2])) + " " + Alltrim(Transform(aRetSaldo[1],X3Picture("AK_LIMITE"))) + "."
	cAssunto := "Insuficiência de saldo para liberar o PC " + SC7->C7_NUM
	oProcess := TWFProcess():New(cCodProc,"Insuficiência de Saldo para Liberar o Pedido de Compra",cWFMailID)
Else
	cTitulo := "Insuficiência de Saldo"
	cCompl	:= "insuficiência de saldo para liberar a Autorização de Entrega em " + DTOC(Date()) + " as " + Time()
	cMsg	:= "Prezado(a) Sr.(a) Aprovador(a), a autorização de entrega abaixo não foi liberada via workflow por insuficiência de saldo. "
	cMsg	+= " Saldo disponível: " + Alltrim(A097Moeda(aRetSaldo[2])) + " " + Alltrim(Transform(aRetSaldo[1],X3Picture("AK_LIMITE"))) + "."
	cAssunto := "Insuficiência de saldo para liberar a AE " + SC7->C7_NUM
	oProcess := TWFProcess():New(cCodProc,"Insuficiência de Saldo para Liberar a Autorização de Compra",cWFMailID)
EndIf

U_COM44PRO(@oProcess)

If nTipo == 1
	oProcess:NewTask("Insuficiência de Saldo para Liberar o Pedido de Compra","\Workflow\html\ZCOMW07.HTML")
	oProcess:Track("100039","Insuficiência saldo aprovador " + Alltrim(UsrFullName(SCR->CR_USER)) + " aprovar nível " + cNivel + " PC número " + cNumPC)
Else
	oProcess:NewTask("Insuficiência de Saldo para Liberar a Autorização de Compra","\Workflow\html\ZCOMW07.HTML")
	oProcess:Track("100019","Insuficiência saldo aprovador " + Alltrim(UsrFullName(SCR->CR_USER)) + " aprovar nível " + cNivel + " PC número " + cNumPC)
EndIf
	
oHtml := oProcess:oHtml

DbSelectArea("SAL")
SAL->(DbSetOrder(3))
If SAL->(DbSeek(xFilial("SAL")+cGrpAprov+SCR->CR_APROV))
	If SAL->AL_LIBAPR == "A"
		cTipoLib := "Aprovação"
	Else
		cTipoLib := "Visto/Livre"
	EndIf
ElseIf SAL->(DbSeek(xFilial("SAL")+cGrpAprov+SCR->CR_APRORI))
	If SAL->AL_LIBAPR == "A"
		cTipoLib := "Aprovação"
	Else
		cTipoLib := "Visto/Livre"
	EndIf
Else
	cTipoLib := "Visto/Livre"
EndIf

nTaxa := RecMoeda(SCR->CR_EMISSAO,aRetSaldo[2]) / RecMoeda(SCR->CR_EMISSAO,nMoedaDoc)
oHtml:ValByName("HTML_TITULO",IIF(nTipo==1,"Aprovação Pedido de Compra","Aprovação Autorização de Entrega"))
oHtml:ValByName("AD_DATE",GravaData(Date(),.T.,5))
oHtml:ValByName("AD_TIME",Time())
oHtml:ValByName("AD_CHAVE",cChave)
oHtml:ValByName("AD_CODPROC",cCodProc)
oHtml:ValByName("AD_IDUSR",__cUserID)
oHtml:ValByName("AD_USRAPR",SCR->CR_USER)
oHtml:ValByName("AD_CODAPR",SCR->CR_APROV)
oHtml:ValByName("AD_GRPAPR",cGrpAprov)
oHtml:ValByName("AD_TPLIB",cTipoLib)
oHtml:ValByName("AD_NVLIB",SCR->CR_NIVEL)
oHtml:ValByName("AD_TITULO",cTitulo)
oHtml:ValByName("AD_INFO",cMsg)
oHtml:ValByName("AD_FILIAL",cFilPC + " - " + Alltrim(SM0->M0_FILIAL))
oHtml:ValByName("AD_LCB2",IIF(nTipo==1,"Número do Pedido","Número da Autorização"))
oHtml:ValByName("AD_NUM",cNumPC)
oHtml:ValByName("AD_EMISSAO",GravaData(dEmisPC,.T.,5))
oHtml:ValByName("AD_lCB4",IIF(nTipo==1,"Solicitante","Contratante"))
oHtml:ValByName("AD_FORNECEDOR",cFornece + "/" + cLoja + " - " + Alltrim(Posicione("SA2",1,xFilial("SA2")+cFornece+cLoja,"A2_NOME")))
oHtml:ValByName("AD_COMPRADOR",Alltrim(UsrFullName(U_COM44RID(cCodCompr))))
oHtml:ValByName("AD_PROCID",oProcess:fProcessID)
oHtml:ValByName("AD_TP_OP",cCompl)
oHtml:ValByName("AD_LIT1",IIF(nTipo==1,"Item PC","Item AE"))
oHtml:ValByName("AD_LIT8",IIF(nTipo==1,"Número SC","Número CP"))
oHtml:ValByName("AD_LIT9",IIF(nTipo==1,"Item SC","Item CP"))

If !lAmbOfic
	oHtml:ValByName("MSG_TESTE","ATENÇÃO! Processo executado em ambiente de testes. Não tem valor oficial.")
EndIf

DbSelectArea("SC7")
SC7->(DbSetOrder(1))
SC7->(DbSeek(cChave))

While !SC7->(EOF()) .And.SC7->C7_FILIAL+SC7->C7_NUM == cChave
	AADD(oHtml:ValByName("AD_ITEM.ITEM"),SC7->C7_ITEM)
	AADD(oHtml:ValByName("AD_ITEM.PRODUTO"),Alltrim(SC7->C7_PRODUTO))
	AADD(oHtml:ValByName("AD_ITEM.DESC"),Alltrim(SC7->C7_DESCRI))
	AADD(oHtml:ValByName("AD_ITEM.QTDE"),Alltrim(Transform(SC7->C7_QUANT,X3Picture("C7_QUANT"))))
	AADD(oHtml:ValByName("AD_ITEM.PR_UNIT"),Alltrim(Transform(SC7->C7_PRECO,X3Picture("C7_PRECO"))))
	AADD(oHtml:ValByName("AD_ITEM.PR_TOTAL"),Alltrim(Transform(SC7->C7_TOTAL,X3Picture("C7_TOTAL"))))
	AADD(oHtml:ValByName("AD_ITEM.PRAZO_ENT"),GravaData(SC7->C7_DATPRF,.T.,5))
	AADD(oHtml:ValByName("AD_ITEM.SC_CP"),SC7->C7_NUMSC)
	AADD(oHtml:ValByName("AD_ITEM.IT_SC_PC"),SC7->C7_ITEMSC)

	If (cAlias)->(DbSeek(xFilial(cAlias)+SC7->C7_NUMSC+SC7->C7_ITEMSC))
		cSolicPC := UsrFullName((cAlias)->&(Right(cAlias,2)+"_USER"))
	EndIf
	
	SC7->(DbSkip())
End

oHtml:ValByName("AD_SOL_CONT",Alltrim(cSolicPC))
oHtml:ValByName("AD_VLR_MERC",Alltrim(Transform(aValores[VALMERC],X3Picture("C7_TOTAL"))))
oHtml:ValByName("AD_FRETE",Alltrim(Transform(aValores[FRETE],X3Picture("C7_FRETE"))))
oHtml:ValByName("AD_DESC",Alltrim(Transform(aValores[VALDESC],X3Picture("C7_VLDESC"))))
oHtml:ValByName("AD_DESP",Alltrim(Transform(aValores[VALDESP],X3Picture("C7_DESPESA"))))
oHtml:ValByName("AD_SEG",Alltrim(Transform(aValores[SEGURO],X3Picture("C7_DESPESA"))))
oHtml:ValByName("AD_LRP6",IIF(nTipo==1,"Total do Pedido","Total da Autorização"))
oHtml:ValByName("AD_TOTAL",Alltrim(Transform(aValores[TOTPED],X3Picture("C7_TOTAL"))))
oHtml:ValByName("AD_LRP7",IIF(nTipo==1,"Moeda do Pedido","Moeda da Autorização"))
oHtml:ValByName("AD_MOEDA_PCAE",Alltrim(cMoedaDoc))
oHtml:ValByName("AD_MOEDA_ALC",Alltrim(cMoedaAlc))
oHtml:ValByName("AD_TX_CONV",Alltrim(Transform(nTaxa,X3Picture("M2_MOEDA" + Alltrim(Str(aRetSaldo[2]))))))
oHtml:ValByName("AD_LRP10",IIF(nTipo==1,"Total Pedido Alçada","Total Autorização Alçada"))
oHtml:ValByName("AD_TOT_ALC",Alltrim(Transform(nTotal,X3Picture("AK_LIMITE"))))
oHtml:ValByName("AD_TP_LIB",cTipoLib)
oHtml:ValByName("AD_NIVEL",SCR->CR_NIVEL)

oProcess:cSubject := cAssunto
cDest := Lower(Alltrim(UsrRetMail(SCR->CR_USER)))

If lAmbOfic
	If Empty(cDest)
		oProcess:Track(IIF(nTipo==1,"100030","100010"),"Aprovador " + Alltrim(UsrFullName(SCR->CR_USER)) + " sem e-mail. Não foi enviado e-mail para o aprovador")
	Else
		oProcess:cTo := cDest
		oProcess:Track(IIF(nTipo==1,"100031","100011"),"Aviso enviado para o e-mail: " + cDest)
	EndIf
Else
	cDest := ""
	If Empty(cDest)
		If SCR->CR_NIVEL == "01"
			cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX05","X5_DESCRI")))
		Else
			cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX06","X5_DESCRI")))
		EndIf
	EndIf
	oProcess:cTo := cDest
	oProcess:Track(IIF(nTipo==1,"100031","100011"),"Aviso enviado para o e-mail: " + cDest)
EndIf

oProcess:Start()

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM44AVI ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Workflow de aviso de liberacao ou bloqueio do PC ou AE     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM44AVI(lWF,cAprov,lAproSup,cUsrAprov,_lEnvSoli,_lEnvComp)

Local cChave	:= SC7->C7_FILIAL+SC7->C7_NUM
Local nTipo		:= SC7->C7_TIPO
Local cProcWF	:= SC7->C7_A_WFID
Local cTipoSCR	:= IIF(nTipo==1,"PC","AE")
Local cNumSCR	:= PADR(SC7->C7_NUM,TamSX3("CR_NUM")[1])
Local nSit		:= U_COM44NIV(cTipoSCR,cNumSCR)
Local cUsrSub	:= ""
Local cNivel
Local cOperac
Local cCodproc	:= IIF(nTipo==1,"100001","100002")

If nSit > 1

    //Encerrra o processo anterior
	U_COM44ENC(cCodproc , cProcWF)

	If nSit == 2 .Or. nSit == 3
		cNivel := "01"
	Else
		cNivel := "02"
	EndIf
	
	If nSit == 2 .Or. nSit == 4
		cOperac := "L"
	Else
		cOperac := "B"
	EndIf
	
	DbSelectArea("SCR")
	SCR->(DbSetOrder(1))
	If SCR->(DbSeek(xFilial("SCR")+cTipoSCR+cNumSCR))
		While SCR->CR_FILIAL+SCR->CR_TIPO+SCR->CR_NUM == xFilial("SCR")+cTipoSCR+cNumSCR
			If SCR->CR_NIVEL == cNivel .AND. (SCR->CR_STATUS == "03" .Or. SCR->CR_STATUS == "04")
				cUsrSub := SCR->CR_USER
			EndIf
			If cOperac == "L"
				SCR->(Reclock("SCR",.F.))
				SCR->CR_CRWLIB1 := Alltrim(U_COM44RID(cUsrAprov,.F.))
				SCR->CR_A_LIBN1 := Date() // Alex Borges Chamado 291549
				SCR->(msUnlock())
			EndIf
			SCR->(DbSkip())
		End
	EndIf
	
	DbSelectArea("SC7")
	SC7->(DbSetOrder(1))
	If SC7->(DbSeek(cChave))
		U_COM44ALT(4,U_GetValor(cChave),lWF,cAprov,lAproSup,cUsrSub,cNivel,cOperac,cUsrAprov,_lEnvSoli,_lEnvComp) 	//Felipe Geraldo - 09/09/13 - Passa parametros se envia email aos solicitantes e compradores
	EndIf

EndIf

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM44NIV ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o documento esta aprovado e em qual nivel 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM44NIV(cTipoDoc,cNumDoc)

Local aArea		:= GetArea()
Local aAreaSCR	:= SCR->(GetArea())
Local nSit		:= 1
Local lLibNv1	:= .F.
Local lLibNv2	:= .F.
Local lBloNv1	:= .F.
Local lBloNv2	:= .F.
Local lPendNv1	:= .F.
Local lPendNv2	:= .F.

DbSelectArea("SCR")
SCR->(DbSetOrder(1))
SCR->(DbSeek(xFilial("SCR")+cTipoDoc+cNumDoc))

While !SCR->(EOF()) .And. SCR->CR_FILIAL+SCR->CR_TIPO+SCR->CR_NUM == xFilial("SCR")+cTipoDoc+cNumDoc
	
	If SCR->CR_STATUS == "03"
		If SCR->CR_NIVEL == "01"
			lLibNv1	:= .T.
		Else
			lLibNv2 := .T.
		EndIf
	ElseIf SCR->CR_STATUS == "04"
		If SCR->CR_NIVEL == "01"
			lBloNv1	:= .T.
		Else
			lBloNv2 := .T.
		EndIf
	ElseIf SCR->CR_STATUS != "05"
		If SCR->CR_NIVEL == "01"
			lPendNv1 := .T.
		Else
			lPendNv2 := .T.
		EndIf
	EndIf
	
	SCR->(DbSkip())
End

If !lPendNv2 .And. !lLibNv2 .And. !lBloNv2
	If lLibNv1 .And. !lBloNv1 .And. !lPendNv1
		nSit := 4
	ElseIf !lLibNv1 .And. lBloNv1 .And. !lPendNv1
		nSit := 5
	Else
		nSit := 1
	EndIf
ElseIf !lPendNv1 .And. !lLibNv1 .And. !lBloNv1
	If lLibNv2 .And. !lBloNv2 .And. !lPendNv2
		nSit := 4
	ElseIf !lLibNv2 .And. lBloNv2 .And. !lPendNv2
		nSit := 5
	Else
		nSit := 1
	EndIf
Else
	If (lLibNv1 .Or. lLibNv2) .And. !lBloNv1 .And. !lBloNv2 .And. !lPendNv1 .And. !lPendNv2
		nSit := 4
	ElseIf lLibNv1 .And. !lBloNv1 .And. !lPendNv1 .And. lBloNv2 
		nSit := 5
	ElseIf lLibNv1 .And. !lBloNv1 .And. !lPendNv1
		nSit := 2
	ElseIf !lLibNv1 .And. lBloNv1 .And. !lPendNv1
		nSit := 3
	Else
		nSit := 1
	EndIf
EndIf

RestArea(aAreaSCR)
RestArea(aArea)

Return (nSit)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM44ALT ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Dispara e-mail para o solicitante e/ou comprador qdo ocorre³±±
±±³          ³ alteracao no processo de liberacao de documentos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM44ALT(nOp,aValores,lWF,cAprov,lAproSup,cUsrSub,cNivel,cOperac,cUsrAprov,_lEnvSoli,_lEnvComp)

Local _aCodProd  := {}
Local _aUltComp  := {}
Local cChave	 := SC7->C7_FILIAL+SC7->C7_NUM
Local lAmbOfic   := IIF(Alltrim(Upper(GetEnvServer())) $ Alltrim(Upper(GetNewPar("CE_AMBOFWF",""))),.T.,.F.)
Local cDestSol	 := ""
Local cDest	 	 := ""
Local _cMoedaSC7 := ""
Local _cCondPg   := "" //Felipe - 12/11/14 - Condicao de pagto do PC no WF
Local cDestComp
Local cTitulo
Local cMsg
Local cCompl
Local nTipo
Local cAlias
Local cAssunto
Local cFilPC	
Local cNumPC	
Local dEmisPC	
Local cProcWF	
Local cWFMailID
Local cSolicPC
Local cURL	
Local cCodProc
Local cProcID
Local cUsrApr

Default lWF 		:= .F.
Default cAprov		:= ""
Default lAproSup	:= .F.
Default	cUsrSub		:= ""
Default cNivel		:= ""
Default	cOperac		:= ""
Default	_lEnvSoli   := .T.
Default	_lEnvComp   := .T.

If nOp == 4
	cUsrApr	:= Posicione("SAK",1,xFilial("SAK")+cAprov,"AK_USER")
EndIf

DbSelectArea("SC7")
SC7->(DbSetOrder(1))
SC7->(DbSeek(cChave))

cFilPC	   := SC7->C7_FILIAL
cNumPC	   := SC7->C7_NUM
dEmisPC	   := SC7->C7_EMISSAO
cProcWF	   := SC7->C7_A_WFID
cWFMailID  := SC7->C7_A_MID
nTipo	   := SC7->C7_TIPO
_cMoedaSC7 := GetNewPar("MV_MOEDA"+Alltrim(Str(SC7->C7_MOEDA)),"REAL")
cURL       := Alltrim(GetNewPar(IIF(lAmbOfic,"CE_URLPROD","CE_URLTEST"),""))
_cCondPg   := Alltrim(SC7->C7_COND) + " - " + Alltrim(Posicione("SE4",1,xFilial("SE4")+SC7->C7_COND,"E4_DESCRI")) //Felipe - 12/11/14 - Condicao de pagto do PC no WF

If nTipo == 1
	cCodProc := "100001"
	cAlias	 := "SC1"
Else
	cCodproc := "100002"
	cAlias	 := "SC3"
EndIf

DbSelectArea(cAlias)
(cAlias)->(DbSetOrder(1))

If nOp == 4
	If nTipo == 1
		If cOperac == "L"
			cTitulo := "Liberação do Pedido de Compra Nível " + cNivel
			cCompl	:= "liberação do nível " + cNivel + " do Pedido de Compra feita em " + DTOC(Date()) + " as " + Time()
			cMsg	:= "O(a) aprovador(a) " + Alltrim(UsrFullName(cUsrApr)) + " liberou via " 
			cMsg	+=  IIF(lWF,"workflow","Protheus") + " o nível " + cNivel + " do pedido de compra abaixo."
			cAssunto := "Liberação do nível " + cNivel + " do PC " + SC7->C7_NUM
			oProcess := TWFProcess():New(cCodProc,"Liberação do nível " + cNivel + " do Pedido de Compra",cWFMailID)
			U_COM44PRO(@oProcess)
			oProcess:NewTask("Liberação nível " + cNivel + " Pedido de Compra","\Workflow\html\ZCOMW05.HTML")
			oProcess:Track(IIF(cNivel=="01","100035","100036"),"Liberação nível " + cNivel + " PC número " + cNumPC)
		Else
			cTitulo := "Bloqueio do Pedido de Compra Nível " + cNivel
			cCompl	:= "Bloqueio do nível " + cNivel + " do Pedido de Compra feito em " + DTOC(Date()) + " as " + Time()
			cMsg	:= "O(a) aprovador(a) " + Alltrim(UsrFullName(cUsrApr)) + " bloqueou via " 
			cMsg	+=  IIF(lWF,"workflow","Protheus") + " o nível " + cNivel + " do pedido de compra abaixo."
			cAssunto := "Bloqueio do nível " + cNivel + " do PC " + SC7->C7_NUM
			oProcess := TWFProcess():New(cCodProc,"Bloqueio do nível " + cNivel + " do Pedido de Compra",cWFMailID)
			U_COM44PRO(@oProcess)
			oProcess:NewTask("Bloqueio nível " + cNivel + " Pedido de Compra","\Workflow\html\ZCOMW05.HTML")
			oProcess:Track(IIF(cNivel=="01","100037","100038"),"Bloqueio nível " + cNivel + " PC número " + cNumPC)
		EndIf
	Else
		If cOperac == "L"
			cTitulo := "Liberação da Autorização de Entrega Nível " + cNivel
			cCompl	:= "liberação do nível " + cNivel + " da Autorização de Entrega feita em " + DTOC(Date()) + " as " + Time()
			cMsg	:= "O(a) aprovador(a) " + Alltrim(UsrFullName(cUsrApr)) + " liberou via " 
			cMsg	+=  IIF(lWF,"workflow","Protheus") + " o nível " + cNivel + " da autorização de entrega abaixo."
			cAssunto := "Liberação do nível " + cNivel + " da AE " + SC7->C7_NUM
			oProcess := TWFProcess():New(cCodProc,"Liberação do nível " + cNivel + " da Autorização de Entrega",cWFMailID)
			U_COM44PRO(@oProcess)
			oProcess:NewTask("Liberação nível " + cNivel + " Autorização de Entrega","\Workflow\html\ZCOMW05.HTML")
			oProcess:Track(IIF(cNivel=="01","100015","100016"),"Liberação nível " + cNivel + " AE número " + cNumPC)
		Else
			cTitulo := "Bloqueio da Autorização de Entrega Nível " + cNivel
			cCompl	:= "Bloqueio do nível " + cNivel + " da Autorização de Entrega feito em " + DTOC(Date()) + " as " + Time()
			cMsg	:= "O(a) aprovador(a) " + Alltrim(UsrFullName(cUsrApr)) + " bloqueou via " 
			cMsg	+=  IIF(lWF,"workflow","Protheus") + " o nível " + cNivel + " da autorização de entrega abaixo."
			cAssunto := "Bloqueio do nível " + cNivel + " da AE " + SC7->C7_NUM
			oProcess := TWFProcess():New(cCodProc,"Bloqueio do nível " + cNivel + " da Autorização de Entrega",cWFMailID)
			U_COM44PRO(@oProcess)
			oProcess:NewTask("Bloqueio nível " + cNivel + " Autorização de Entrega","\Workflow\html\ZCOMW05.HTML")
			oProcess:Track(IIF(cNivel=="01","100017","100018"),"Bloqueio nível " + cNivel + " AE número " + cNumPC)
		EndIf
	EndIf
EndIf

oHtml := oProcess:oHtml
oHtml:ValByName("HTML_TITULO",IIF(nTipo==1,"Pedido de Compra","Autorização de Entrega"))
oHtml:ValByName("PCAE_DATE",GravaData(Date(),.T.,5))
oHtml:ValByName("PCAE_TIME",Time())
oHtml:ValByName("PCAE_CHAVE",cChave)
oHtml:ValByName("PCAE_CODPROC",cCodProc)
oHtml:ValByName("PCAE_IDUSR",__cUserID)
oHtml:ValByName("PCAE_TITULO",cTitulo)
oHtml:ValByName("PCAE_INFO",cMsg)
oHtml:ValByName("PCAE_FILIAL",cFilPC + " - " + Alltrim(SM0->M0_FILIAL))
oHtml:ValByName("PCAE_LCB2",IIF(nTipo==1,"Número do Pedido","Número da Autorização"))
oHtml:ValByName("PCAE_NUM",cNumPC)
oHtml:ValByName("PCAE_EMISSAO",GravaData(dEmisPC,.T.,5))
oHtml:ValByName("PCAE_lCB4",IIF(nTipo==1,"Solicitante","Contratante"))
oHtml:ValByName("PCAE_FORNECEDOR",SC7->C7_FORNECE + "/" + SC7->C7_LOJA + " - " + Alltrim(Posicione("SA2",1,xFilial("SA2")+SC7->C7_FORNECE+SC7->C7_LOJA,"A2_NOME")))
oHtml:ValByName("PCAE_COMPRADOR",Alltrim(UsrFullName(U_COM44RID(SC7->C7_COMPRAD))))
oHtml:ValByName("PCAE_PROCID",oProcess:fProcessID)
oHtml:ValByName("PCAE_TP_OP",cCompl)
oHtml:ValByName("PCAE_LIT1",IIF(nTipo==1,"Item PC","Item AE"))
oHtml:ValByName("PCAE_LIT8",IIF(nTipo==1,"Número SC","Número CP"))
oHtml:ValByName("PCAE_LIT9",IIF(nTipo==1,"Item SC","Item CP"))

If !lAmbOfic
	oHtml:ValByName("MSG_TESTE","ATENÇÃO! Processo executado em ambiente de testes. Não tem valor oficial.")
EndIf

While !SC7->(EOF()) .And.SC7->C7_FILIAL+SC7->C7_NUM == cChave
	AADD(oHtml:ValByName("PCAE_ITEM.ITEM"),SC7->C7_ITEM)
	AADD(oHtml:ValByName("PCAE_ITEM.PRODUTO"),Alltrim(SC7->C7_PRODUTO))
	AADD(oHtml:ValByName("PCAE_ITEM.DESC"),Alltrim(SC7->C7_DESCRI))
	AADD(oHtml:ValByName("PCAE_ITEM.QTDE"),Alltrim(Transform(SC7->C7_QUANT,X3Picture("C7_QUANT"))))
	AADD(oHtml:ValByName("PCAE_ITEM.PR_UNIT"),Alltrim(Transform(SC7->C7_PRECO,X3Picture("C7_PRECO"))))
	AADD(oHtml:ValByName("PCAE_ITEM.PR_TOTAL"),Alltrim(Transform(SC7->C7_TOTAL,X3Picture("C7_TOTAL"))))
	AADD(oHtml:ValByName("PCAE_ITEM.PRAZO_ENT"),GravaData(SC7->C7_DATPRF,.T.,5))
	AADD(oHtml:ValByName("PCAE_ITEM.SC_CP"),SC7->C7_NUMSC)
	AADD(oHtml:ValByName("PCAE_ITEM.IT_SC_PC"),SC7->C7_ITEMSC)
	AADD(oHtml:ValByName("PCAE_ITEM.IT_CC"),Alltrim(SC7->C7_CC))
	AADD(oHtml:ValByName("PCAE_ITEM.IT_PAR"),Iif(!Empty(SC7->C7_PARNUM),Alltrim(Posicione("ZZA",1,xFilial("ZZA")+SC7->C7_PARNUM,"ZZA_DESC")),""))

	If (cAlias)->(DbSeek(xFilial(cAlias)+SC7->C7_NUMSC+SC7->C7_ITEMSC))
		cSolicPC := UsrFullName((cAlias)->&(Right(cAlias,2)+"_USER"))
		cDestSol := Alltrim(UsrRetMail((cAlias)->&(Right(cAlias,2)+"_USER")))
	EndIf
	
	If cOperac == "L"
		SC7->(Reclock("SC7",.F.))
		SC7->C7_CRWUSUL := Alltrim(U_COM44RID(cUsrAprov,.F.))
		SC7->(msUnlock())
	EndIf
	
	cDestComp := Alltrim(UsrRetMail(U_COM44RID(SC7->C7_COMPRAD)))

	//Ultimas Compras
	If aScan( _aCodProd , Alltrim(SC7->C7_PRODUTO) ) = 0

		//Soh adiciona uma vez cada produto do pedido
		aAdd(_aCodProd,Alltrim(SC7->C7_PRODUTO))
		
		//Retorna os dados das ultimas 3 compras do produto
		_aUltComp := U_COM44ULT(SC7->C7_FILIAL,Alltrim(SC7->C7_PRODUTO))
	
		//Se o produto ja teve entrada
		If Len(_aUltComp) > 0
			AADD(oHtml:ValByName("ULT.COD_PROD"),Alltrim(SC7->C7_PRODUTO))
			AADD(oHtml:ValByName("ULT.COD_FOR1"),_aUltComp[1,1])
			AADD(oHtml:ValByName("ULT.QUANTIDADE1"),Alltrim(Transform(_aUltComp[1,2],X3Picture("C7_QUANT"))))
			AADD(oHtml:ValByName("ULT.PRC_UNIT1"),Alltrim(Transform(_aUltComp[1,3],X3Picture("C7_PRECO"))))
			AADD(oHtml:ValByName("ULT.DTDIGIT1"),GravaData(StoD(_aUltComp[1,4]),.T.,5))
			AADD(oHtml:ValByName("ULT.TAXA1"),Alltrim(Transform(_aUltComp[1,5],X3Picture("C7_CRWCOTA")))) //Felipe - 12/11/14 - Taxa do dolar nos ultimos pedidos
			AADD(oHtml:ValByName("ULT.COD_FOR2"),_aUltComp[2,1])
			AADD(oHtml:ValByName("ULT.QUANTIDADE2"),Alltrim(Transform(_aUltComp[2,2],X3Picture("C7_QUANT"))))
			AADD(oHtml:ValByName("ULT.PRC_UNIT2"),Alltrim(Transform(_aUltComp[2,3],X3Picture("C7_PRECO"))))
			AADD(oHtml:ValByName("ULT.DTDIGIT2"),GravaData(StoD(_aUltComp[2,4]),.T.,5))			
			AADD(oHtml:ValByName("ULT.TAXA2"),Alltrim(Transform(_aUltComp[2,5],X3Picture("C7_CRWCOTA")))) //Felipe - 12/11/14 - Taxa do dolar nos ultimos pedidos
			AADD(oHtml:ValByName("ULT.COD_FOR3"),_aUltComp[3,1])
			AADD(oHtml:ValByName("ULT.QUANTIDADE3"),Alltrim(Transform(_aUltComp[3,2],X3Picture("C7_QUANT"))))
			AADD(oHtml:ValByName("ULT.PRC_UNIT3"),Alltrim(Transform(_aUltComp[3,3],X3Picture("C7_PRECO"))))
			AADD(oHtml:ValByName("ULT.DTDIGIT3"),GravaData(StoD(_aUltComp[3,4]),.T.,5))
			AADD(oHtml:ValByName("ULT.TAXA3"),Alltrim(Transform(_aUltComp[3,5],X3Picture("C7_CRWCOTA")))) //Felipe - 12/11/14 - Taxa do dolar nos ultimos pedidos
		Else
			AADD(oHtml:ValByName("ULT.COD_PROD"),"")
			AADD(oHtml:ValByName("ULT.COD_FOR1"),"")
			AADD(oHtml:ValByName("ULT.QUANTIDADE1"),"")
			AADD(oHtml:ValByName("ULT.PRC_UNIT1"),"")
			AADD(oHtml:ValByName("ULT.DTDIGIT1"),"")
			AADD(oHtml:ValByName("ULT.TAXA1"),"")
			AADD(oHtml:ValByName("ULT.COD_FOR2"),"")
			AADD(oHtml:ValByName("ULT.QUANTIDADE2"),"")
			AADD(oHtml:ValByName("ULT.PRC_UNIT2"),"")
			AADD(oHtml:ValByName("ULT.DTDIGIT2"),"")
			AADD(oHtml:ValByName("ULT.TAXA2"),"")			
			AADD(oHtml:ValByName("ULT.COD_FOR3"),"")
			AADD(oHtml:ValByName("ULT.QUANTIDADE3"),"")
			AADD(oHtml:ValByName("ULT.PRC_UNIT3"),"")
			AADD(oHtml:ValByName("ULT.DTDIGIT3"),"")
			AADD(oHtml:ValByName("ULT.TAXA3"),"")			
		EndIf
		
	EndIf       
	
	dbSelectArea("SC7")	
	SC7->(DbSkip())
End

oHtml:ValByName("PCAE_SOL_CONT",Alltrim(cSolicPC))
oHtml:ValByName("PCAE_VLR_MERC",Alltrim(Transform(aValores[VALMERC],X3Picture("C7_TOTAL"))))
oHtml:ValByName("PCAE_MOEDA",Alltrim(_cMoedaSC7))
oHtml:ValByName("PCAE_FRETE",Alltrim(Transform(aValores[FRETE],X3Picture("C7_FRETE"))))
oHtml:ValByName("PCAE_DESC",Alltrim(Transform(aValores[VALDESC],X3Picture("C7_VLDESC"))))
oHtml:ValByName("PCAE_DESP",Alltrim(Transform(aValores[VALDESP],X3Picture("C7_DESPESA"))))
oHtml:ValByName("PCAE_SEG",Alltrim(Transform(aValores[SEGURO],X3Picture("C7_DESPESA"))))
oHtml:ValByName("PCAE_LRP6",IIF(nTipo==1,"Total do Pedido","Total da Autorização"))
oHtml:ValByName("PCAE_TOTAL",Alltrim(Transform(aValores[TOTPED],X3Picture("C7_TOTAL"))))
oHtml:ValByName("PCAE_CONDPG",Alltrim(_cCondPg)) //Felipe - 12/11/14 - Condicao de pagto do PC no WF
oProcess:cSubject := cAssunto

If lAmbOfic
	If nTipo == 1
		If _lEnvSoli
			If Empty(cDestSol)
				If !lWF
					Alert("Solicitante sem e-mail cadastrado. Não será enviado e-mail para o solicitante.")
				EndIf
				oProcess:Track("100015","Solicitante sem e-mail. Não foi enviado e-mail para o solicitante")
			Else
				cDest := cDestSol + ";"
			EndIf
		EndIf
	EndIf
	If _lEnvComp
		If Empty(cDestComp)
			If !lWF
				Alert("Comprador sem e-mail cadastrado. Não será enviado e-mail para o Comprador.")
			EndIf
			oProcess:Track(IIF(nTipo==1,"100013","100004"),"Comprador sem e-mail. Não foi enviado e-mail para o comprador")
		Else
			cDest += cDestComp
		EndIf
	EndIf
	oProcess:cTo := cDest
	oProcess:Track(IIF(nTipo==1,"100024","100005"),"Aviso " + IIF(nTipo==1,"PC","AE") + " enviado para: " + cDest)
Else
	If nTipo == 1
		If _lEnvSoli
			If Empty(cDestSol)
				cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX03","X5_DESCRI"))) + ";"
				cDest += Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX02","X5_DESCRI")))
				oProcess:Track("100015","Solicitante sem e-mail. Não foi enviado e-mail para o solicitante")
			Else
				cDest := cDestSol + ";"
			EndIf
		EndIf
	EndIf
	If _lEnvComp
		If Empty(cDestComp)
			cDest := Lower(Alltrim(Posicione("SX5",1,xFilial("SX5")+"ZX04","X5_DESCRI")))
		Else
			cDest += cDestComp
		EndIf
	EndIf
	oProcess:cTo := cDest
	oProcess:Track(IIF(nTipo==1,"100024","100005"),"Aviso " + IIF(nTipo==1,"PC","AE") + " enviado para: " + cDest)
EndIf

cMailID := oProcess:Start()
cProcID := oProcess:fProcessID

UsrFullName(__cUserID)

SC7->(DbGoTop())
SC7->(DbSeek(cChave))

Return()


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM44ULT ³ Autor ³ Felipe Geraldo        ³ Data ³ 17/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna array com as 3 ultimas compras do produto		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM44ULT(_cFilialSC7,_cProdSC7)

//Variaveis Locais
Local _aRet := {}
Local _aAreaAnt := GetArea()
Local _cQuery   := ""
Local _nCount   := 1
Local _lForExc  := .T.

//Verifica se o cadastro de fornecedores eh exclusivo ou compartilhado
dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SA2")
If SX2->X2_MODO == "C"
	_lForExc := .F.
EndIf

//Valida se ja existe o alias
If Select("TRBSD1") > 0
	TRBSD1->(dbCloseArea())
EndIf

//Executa a seleção dos registros
_cQuery	:= " SELECT D1_COD,A2_NREDUZ,D1_QUANT,D1_VUNIT,D1_DTDIGIT,D1_PEDIDO,C7_MOEDA,C7_CRWCOTA,C7_TXMOEDA " //Felipe - 12/11/14 - Retorna dados dos pedidos
_cQuery	+= " FROM " + RetSqlName("SD1") + " SD1 "
_cQuery	+= " INNER JOIN " + RetSqlName("SF4") + " SF4 "
_cQuery	+= "  ON D1_FILIAL = F4_FILIAL "
_cQuery	+= "  AND D1_TES = F4_CODIGO "
_cQuery	+= "  AND F4_DUPLIC = 'S' "
_cQuery	+= "  AND SF4.D_E_L_E_T_ = ' ' "
_cQuery	+= " INNER JOIN " + RetSqlName("SA2") + " SA2 "
_cQuery	+= "  ON SA2.D_E_L_E_T_ = ' ' "
If _lForExc
	_cQuery	+= "  AND D1_FILIAL = A2_FILIAL "
EndIf
_cQuery	+= "  AND D1_FORNECE = A2_COD "
_cQuery	+= "  AND D1_LOJA = A2_LOJA "
_cQuery	+= " INNER JOIN " + RetSqlName("SC7") + " SC7 " //Felipe - 12/11/14 - Vincula SC7 na query para retornar dados dos pedidos
_cQuery	+= "  ON D1_FILIAL = C7_FILIAL "
_cQuery	+= "  AND D1_PEDIDO = C7_NUM "
_cQuery	+= "  AND SC7.D_E_L_E_T_ = ' ' "
_cQuery	+= " WHERE SD1.D_E_L_E_T_ = ' ' "
_cQuery	+= " AND D1_FILIAL = '" + _cFilialSC7 + "' "
_cQuery	+= " AND D1_TIPO = 'N' "
_cQuery	+= " AND D1_COD = '" + _cProdSC7 + "' "
_cQuery	+= " ORDER BY D1_DTDIGIT DESC "
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBSD1",.T.,.T.)

//Adiciona registros no array
dbSelectArea("TRBSD1")
TRBSD1->(dbGoTop())
While TRBSD1->(!Eof()) .AND. _nCount <= 3
	aAdd(_aRet, { Alltrim(TRBSD1->A2_NREDUZ) , TRBSD1->D1_QUANT , TRBSD1->D1_VUNIT , TRBSD1->D1_DTDIGIT , Iif(TRBSD1->C7_MOEDA=0 .OR. TRBSD1->C7_MOEDA=1 ,1,TRBSD1->C7_TXMOEDA) }) //Felipe - 12/11/14 - Adiciona a taxa do dolar dos pedidos
	_nCount++
	TRBSD1->(dbSkip())
End

//Ajusta array para o retorno - Preciso de 3 linhas no array
If _nCount = 2 //Query retornou apenas 1 registro - Adiciona mais 2
	aAdd(_aRet, { "" , 0 , 0 , "" , 0 }) //Felipe - 12/11/14 - Adiciona mais uma coluna referente a taxa do dolar do PC
	aAdd(_aRet, { "" , 0 , 0 , "" , 0 }) //Felipe - 12/11/14 - Adiciona mais uma coluna referente a taxa do dolar do PC
ElseIf _nCount = 3 //Query retornou apenas 2 registro  - Adiciona mais 1
	aAdd(_aRet, { "" , 0 , 0 , "" , 0 }) //Felipe - 12/11/14 - Adiciona mais uma coluna referente a taxa do dolar do PC
EndIf

//Valida se ja existe o alias
If Select("TRBSD1") > 0
	TRBSD1->(dbCloseArea())
EndIf

//Restura Areas
RestArea(_aAreaAnt)

Return _aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM44AN2 ³ Autor ³ Felipe Geraldo        ³ Data ³ 03/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Envia email WF para aprovador N2 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM44AN2(_cChave,_cCodApr,_cUsrApr,_cGrpApr)

//Variaveis Locais
Local _aAnterior := GetArea()

//Envia Email para Aprovador N2
U_ALUCOM45(_cChave,_cCodApr,_cUsrApr,_cGrpApr,3,.T.)

//Restaurar Area
RestArea(_aAnterior)

Return
