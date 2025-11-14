#include "APWizard.ch"
//Extras
#xtranslate bSETGET(<uVar>) => { | u | If( PCount() == 0, <uVar>, <uVar> := u ) }
#xcommand DEFAULT <uVar1> := <uVal1> ;
      [, <uVarN> := <uValN> ] => ;
    <uVar1> := If( <uVar1> == nil, <uVal1>, <uVar1> ) ;;
   [ <uVarN> := If( <uVarN> == nil, <uValN>, <uVarN> ); ]

//Pula Linha
#Define CTRL Chr(13)+Chr(10)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBVenda  ºAutor  ³Carlos A. Gomes Jr. º Data ³  20/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de contabilizacao de Vendas                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CTBVenda(lOnLine)

Local lExibe    := .T.
Local lOk       := .F.
Local cArquivo  := ""
Local nHdlPrv   := 0

DEFAULT lOnLine := .F.

If lOnLine
	Return //Desabilitado pois não pronto para contabilização on-line
	/*
	If MV_PAR03 != 1  
		Return
	Else
		lExibe := IIF(lOnLine .And. mv_par01==1,.T.,.F.)
		AxTPLCTB1(,LEB->LEB_CONTRA,LEB->LEB_CONTRA,LEB->LEB_DTVEND,LEB->LEB_DTVEND,@lOk,@cArquivo,@nHdlPrv,,,,lExibe,lOnLine)
	EndIf
	*/
Else
	TelaCTB(@lExibe,@lOk,@cArquivo,@nHdlPrv,1)
EndIf

If lOk
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para Lan‡amento Cont bil                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cA100Incl(cArquivo,nHdlPrv,3,"L00001",lExibe,.F.,,)
Else
	MsgInfo("Nenhum registro processado!")
EndIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBNFE    ºAutor  ³Carlos A. Gomes Jr. º Data ³  20/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de contabilizacao de Notas Fiscais de Entrada       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CTBNFE(lOnLine)

Local lExibe    := .T.
Local lOk       := .F.
Local cArquivo  := ""
Local nHdlPrv   := 0

DEFAULT lOnLine := .F.

If lOnLine
	If MV_PAR03 != 1  
		Return
	Else
		lExibe := IIF(lOnLine .And. mv_par01==1,.T.,.F.)
		MsgAlert("Contabilização OnLine de NFE não prevista!!!")
	EndIf
Else
	TelaCTB(@lExibe,@lOk,@cArquivo,@nHdlPrv,2)
EndIf

If lOk
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para Lan‡amento Cont bil                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cA100Incl(cArquivo,nHdlPrv,3,"L00002",lExibe,.F.)
Else
	MsgInfo("Nenhum registro processado!")
EndIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBCMonet ºAutor  ³Carlos A. Gomes Jr. º Data ³  20/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de contabilizacao da Correcao Monetaria             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CTBCMonet(lOnLine)

Local lExibe    := .T.
Local lOk       := .F.
Local cArquivo  := ""
Local nHdlPrv   := 0

DEFAULT lOnLine := .F.

If lOnLine
	If MV_PAR03 != 1  
		Return
	Else
		lExibe := IIF(lOnLine .And. mv_par01==1,.T.,.F.)
		MsgAlert("Contabilização OnLine de CM não prevista!!!")
	EndIf
Else
	TelaCTB(@lExibe,@lOk,@cArquivo,@nHdlPrv,3)
EndIf

If lOk
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para Lan‡amento Cont bil                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cA100Incl(cArquivo,nHdlPrv,3,"L00003",lExibe,.F.)
Else
	MsgInfo("Nenhum registro processado!")
EndIF

Return
      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBJAprop ºAutor  ³Carlos A. Gomes Jr. º Data ³  20/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de contabilizacao da Correcao Monetaria             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CTBJAprop(lOnLine)

Local lExibe    := .T.
Local lOk       := .F.
Local cArquivo  := ""
Local nHdlPrv   := 0

DEFAULT lOnLine := .F.

If lOnLine
	If MV_PAR03 != 1  
		Return
	Else
		lExibe := IIF(lOnLine .And. mv_par01==1,.T.,.F.)
		MsgAlert("Contabilização OnLine de CM não prevista!!!")
	EndIf
Else
	TelaCTB(@lExibe,@lOk,@cArquivo,@nHdlPrv,4)
EndIf

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TelaCTB   ºAutor  ³Carlos A. Gomes Jr. º Data ³  10/15/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tela contabilizacao das vendas.                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TelaCTB(lExibe,lOk,cArquivo,nHdlPrv,nRot)

Local oWizard, oPanel, oGet1, oGet2, oGet3, oGet4, oMeter, oCbx
Local cText     := ""
Local cInicial  := ""
Local cFinal    := ""
Local dInicial  := dDataBase - 30
Local dFinal    := dDataBase
Local nActual   := 1
Local lFim      := .F.
Local nReg      := 0
Local cTit01    := ""
Local cTit02    := "" 
Local cTitGet01 := ""
Local cTitGet02 := ""
Local cTitGet03 := ""
Local cTitGet04 := ""
Local cGetF3    := ""
Local bFunNext  := {} 

DEFAULT lExibe := .T.
DEFAULT nRot   := 1

cText := 'Este programa fará a a contabilizaçãp '

Do Case
	Case nRot == 1
		cText     += 'dos contratos de venda '
		cTit01    := 'Contabilidade. Contratos de venda.'
		cTit02    := 'Escolha de contratos:'
		cTitGet01 := "Digite o primeiro contrato :"
		cTitGet02 := "Digite o último contrato :"
		cTitGet03 := "Digite a data do primeiro contrato :"
		cTitGet04 := "Digite a data do ultimo contrato :"
		cGetF3    := "LEB"
		bFunNext  := {|| AxTPLCTB1(@oMeter,cInicial,cFinal,dInicial,dFinal,@lOk,@cArquivo,@nHdlPrv,@nReg,@oPanel,@oWizard,lExibe,.F.) }
		cInicial  := Space(6)
		cFinal    := "ZZZZZZ"
		
	Case nRot == 2
		cText     += 'das nostas fiscais de entrada '
		cTit01    := 'Contabilidade. Notas Fiscais de Entrada.'
		cTit02    := 'Escolha de Notas Fiscais:'
		cTitGet01 := "Digite o primeiro Lote :"
		cTitGet02 := "Digite o último Lote :"
		cTitGet03 := "Digite a data da primeira nota :"
		cTitGet04 := "Digite a data da ultima nota :"
		cGetF3    := "LE8"
		bFunNext  := {|| AxTPLCTB2(@oMeter,cInicial,cFinal,dInicial,dFinal,@lOk,@cArquivo,@nHdlPrv,@nReg,@oPanel,@oWizard,lExibe,.F.) }
		cInicial  := Space(12)
		cFinal    := "ZZZZZZZZZZZZ"

	Case nRot == 3
		cText     += 'da correção monetária '
		cTit01    := 'Contabilidade. Lançamentos de Correção Monetária.'
		cTit02    := 'Escolha de contratos:'
		cTitGet01 := "Digite o primeiro contrato :"
		cTitGet02 := "Digite o último contrato :"
		cTitGet03 := "Digite a data inicial de base de correção :"
		cTitGet04 := "Digite a data final de base de correção :"
		cGetF3    := "LEB"
		bFunNext  := {|| AxTPLCTB3(@oMeter,cInicial,cFinal,dInicial,dFinal,@lOk,@cArquivo,@nHdlPrv,@nReg,@oPanel,@oWizard,lExibe,.F.) }
		cInicial  := Space(6)
		cFinal    := "ZZZZZZ"

	Case nRot == 4
		cText     += 'da apropriação de juros '
		cTit01    := 'Contabilidade. Lançamentos de Apropriação de Juros.'
		cTit02    := 'Escolha de contratos:'
		cTitGet01 := "Digite o primeiro contrato :"
		cTitGet02 := "Digite o último contrato :"
		cTitGet03 := "Digite a data inicio apropriação :"
		cTitGet04 := "Digite a data fim de apropriação :"
		cGetF3    := "LEB"
		bFunNext  := {|| AxTPLCTB4(@oMeter,cInicial,cFinal,dInicial,dFinal,@lOk,@cArquivo,@nHdlPrv,@nReg,@oPanel,@oWizard,lExibe,.F.) }
		cInicial  := Space(6)
		cFinal    := "ZZZZZZ"

EndCase

cText += 'de acordo com os parametros escolhidos na próxima tela.' + CTRL + CTRL + CTRL
cText += 'Para continuar clique em "Avançar>>".'

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao do Wizard³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE WIZARD oWizard TITLE cTit01 ;
HEADER 'Gestão de Empreendimentos Imobiliários' ; 
MESSAGE 'Processo Off-Line.' TEXT cText ;
NEXT {|| .T.} FINISH {|| .T.} PANEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Primeiro Panel - Parametrizacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CREATE PANEL oWizard HEADER cTit02 ;
MESSAGE 'Informe o contrato inicial e o contrato final.' ;
BACK {|| .T. } NEXT bFunNext FINISH {|| .T. } PANEL
oPanel := oWizard:GetPanel(2)

TSay():New(10,08,{|| cTitGet01 },oPanel,,,,,,.T.)
TSay():New(25,08,{|| cTitGet02 },oPanel,,,,,,.T.)
TSay():New(40,08,{|| cTitGet03 },oPanel,,,,,,.T.)
TSay():New(55,08,{|| cTitGet04 },oPanel,,,,,,.T.)

oGet1 := TGet():New(08,120, bSETGET(cInicial),oPanel,80,10,"@!",,,,,,,.T.,,,,.T.,,,,,cGetF3,)
oGet2 := TGet():New(23,120, bSETGET(cFinal  ),oPanel,80,10,"@!",,,,,,,.T.,,,,.T.,,,,,cGetF3,)
oGet3 := TGet():New(38,120, bSETGET(dInicial),oPanel,80,10,,,,,,,,.T.,,,,.T.,,,,,,)
oGet4 := TGet():New(53,120, bSETGET(dFinal  ),oPanel,80,10,,,,,,,,.T.,,,,.T.,,,,,,)

oCbx := TCheckBox():New(70,08, "Exibir tela de lançamentos?", bSETGET(lExibe),oPanel,80,10,,,,,,,,.T.,,,)
TSay():New(90,08,{|| 'Clique em "Avançar>>" para iniciar o processo.'},oPanel,,,,,,.T.)

TSay():New(110,08,{|| "Andamento do Processamento :"},oPanel,,,,,,.T.)
oMeter := TMeter():New( 120,08, bSETGET(nActual),, oPanel, 260,10,,.T.,,,,,,,,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Segundo Panel - Finalização ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CREATE PANEL oWizard HEADER 'Finalização.' ;
MESSAGE 'Fim de processo de contabilização.' ;
BACK {|| .F. } NEXT {|| .T. } FINISH {|| .T. } PANEL         

ACTIVATE WIZARD oWizard CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AxTPLCTB1 ºAutor  ³Carlos A. Gomes Jr. º Data ³  10/15/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa contabilidade das vendas.                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AxTPLCTB1(oMeter,cInicial,cFinal,dInicial,dFinal,lOk,cArquivo,nHdlPrv,nReg,oPanel,oWizard,lExibe,lOnLine)

Local n        := 0
Local cQry     := ""
Local nTotal   := 0
Local aArea    := GetArea()
Local aAreaLEB := LEB->(GetArea())
Local aAreaLEC := LEC->(GetArea())
Local aAreaLE8 := LE8->(GetArea())
Local aAreaLE7 := LE7->(GetArea())

LEC->(DbSetOrder(1))
LE8->(DbSetOrder(1))
LE7->(DbSetOrder(1))

DEFAULT lOnLine := .F.

nReg := 0

If !lOnLine
	oMeter:nTotal := 10
EndIF

cQry := "SELECT R_E_C_N_O_ NREGIS"
cQry += " FROM "+RetSqlName("LEB")+" LEB"
cQry += " WHERE LEB.LEB_CONTRA <> '" + Space(6) + "' AND"
cQry += " LEB.LEB_DCTVEN = '        ' AND"
cQry += " LEB.LEB_CONTRA >= '" + cInicial + "' AND"
cQry += " LEB.LEB_CONTRA <= '" + cFinal + "' AND"
cQry += " LEB.LEB_DTVEND >= '" + DTOS(dInicial) + "' AND"
cQry += " LEB.LEB_DTVEND <= '" + DTOS(dFinal) + "' AND"
cQry += " LEB.D_E_L_E_T_ <> '*' AND LEB.LEB_FILIAL = '"+xFilial("LEB")+"'"   

cQry := ChangeQuery(cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRBCTB", .F., .T.)                                

TRBCTB->(DbGoTop())

If TRBCTB->(Eof())
	MsgAlert("Não há registros para contabilizar!")
	TRBCTB->(DbCloseArea())
	Return .F.
EndIf

IF VerPadrao("L01")
	nHdlPrv := HeadProva( "L01", Iif(lOnLine,"TPLOTA09","CTBVenda"), Subs(cUsuario,7,5), @cArquivo )
Else
	MsgAlert("Cadastre os lançamentos Padrão L01!")
	TRBCTB->(DbCloseArea())
	Return .F.
EndIf

Do While !TRBCTB->(Eof())

	nReg++

	If !lOnLine
		n++
		If n > 10
			n := 1
		EndIf
		oMeter:Set(n)
	EndIf
	
	LEB->(DbGoTo(TRBCTB->NREGIS))
	nTotal += DetProva( nHdlPrv , "L01" , Iif(lOnLine,"TPLOTA09","CTBVenda"), "L00001" )
	RecLock("LEB",.F.)
	LEB->LEB_DCTVEN := dDataBase
	MsUnLock()
	LEC->(DbSeek(xFilial("LEC")+ LEB->LEB_PROPOS))

	Do While !LEC->(Eof()) .And. xFilial("LEC")+ LEB->LEB_PROPOS == LEC->LEC_FILIAL+LEC->LEC_PROPOS .And. VerPadrao("L03")
		LE8->(DbSeek(xFilial("LE8")+ LEC->LEC_IMOVEL))
		If !Empty(LE8->LE8_PARTRE)
			LE7->(DbSeek(xFilial("LE7")+LE8->LE8_PARTRE))
			Do While !LE7->(Eof()) .And. xFilial("LE7")+LE8->LE8_PARTRE == LE7->LE7_FILIAL+LE7->LE7_GRUPO
				nTotal += DetProva( nHdlPrv , "L03" , Iif(lOnLine,"TPLOTA09","CTBVenda"), "L00001" )
				LE7->(DbSkip())
			EndDo
		EndIf
		LEC->(DbSkip())
	EndDo

	TRBCTB->(DbSkip())
EndDo
TRBCTB->(DbCloseArea())
	
If !(nTotal > 0)
	MsgInfo("Cuidado! O valor total parece estar inconsistente. Verifique!")
Endif
RodaProva(nHdlPrv,nTotal)

lOk := (nReg > 0)

If !lOnLine
	MntPanelFim(@oPanel,nReg,@oWizard,lOk,lExibe)
EndIf

LE7->(RestArea(aAreaLE7))
LE8->(RestArea(aAreaLE8))
LEC->(RestArea(aAreaLEC))
LEB->(RestArea(aAreaLEB))
RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AxTPLCTB2 ºAutor  ³Carlos A. Gomes Jr. º Data ³  10/15/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa contabilidade das notas fiscais de entrada.        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AxTPLCTB2(oMeter,cInicial,cFinal,dInicial,dFinal,lOk,cArquivo,nHdlPrv,nReg,oPanel,oWizard,lExibe,lOnLine)

Local n        := 0
Local cQry     := ""
Local nTotal   := 0
Local aArea    := GetArea()
Local aAreaSD1 := SD1->(GetArea())

DEFAULT lOnLine := .F.
nReg := 0

If !lOnLine
	oMeter:nTotal := 10
EndIF

cQry := "SELECT R_E_C_N_O_ NREGIS"
cQry += " FROM "+RetSqlName("LFA")+" LFA "
cQry += " WHERE LFA.LFA_DTLANC = '        ' AND"
cQry += " (LFA.LFA_TIPO = 'NFETOT' OR LFA.LFA_TIPO = 'NFEVEN' OR LFA.LFA_TIPO = 'BXCNFE') AND"
cQry += " LFA.LFA_IMOVEL >= '" + cInicial + "' AND"
cQry += " LFA.LFA_IMOVEL <= '" + cFinal + "' AND"
cQry += " LFA.LFA_DATA >= '" + DTOS(dInicial) + "' AND"
cQry += " LFA.LFA_DATA <= '" + DTOS(dFinal) + "' AND"
cQry += " LFA.D_E_L_E_T_ <> '*' AND LFA.LFA_FILIAL = '"+xFilial("LFA")+"'"

cQry := ChangeQuery(cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRBCTB", .F., .T.)                                

TRBCTB->(DbGoTop())

If TRBCTB->(Eof())
	MsgAlert("Não há registros para contabilizar!")
	TRBCTB->(DbCloseArea())
	Return .F.
EndIf

IF VerPadrao("L02")
	nHdlPrv := HeadProva( "L02", Iif(lOnLine,"COMO??","CTBNFE"), Subs(cUsuario,7,5), @cArquivo )
Else
	MsgAlert("Cadastre o lançamento padrão L02!")
	TRBCTB->(DbCloseArea())
	Return .F.
EndIf

Do While !TRBCTB->(Eof())
	nReg++

	If !lOnLine
		n++
		If n > 10
			n := 1
		EndIf
		oMeter:Set(n)
	EndIf
	
	LFA->(DbGoTo(TRBCTB->NREGIS))
	SF1->(DbSeek(xFilial("SF1")+LFA->LFA_DOC+LFA->LFA_SERIE+LFA->LFA_FORNEC+LFA->LFA_LOJAFO))
	LE8->(DbSeek(xFilial("SF1")+LFA->LFA_IMOVEL))
	nTotal += DetProva( nHdlPrv , "L02" , Iif(lOnLine,"COMO??","CTBNFE"), "L00002" )
	RecLock("LFA",.F.)
	LFA->LFA_DTLANC := dDataBase
	MsUnLock()

	TRBCTB->(DbSkip())
EndDo
TRBCTB->(DbCloseArea())
	
If !(nTotal > 0)
	MsgInfo("Cuidado! O valor total parece estar inconsistente. Verifique!")
Endif

RodaProva(nHdlPrv,nTotal)
lOk := (nReg > 0)

If !lOnLine
	MntPanelFim(@oPanel,nReg,@oWizard,lOk,lExibe)
EndIf
	
SD1->(RestArea(aAreaSD1))
RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AxTPLCTB3 ºAutor  ³Carlos A. Gomes Jr. º Data ³  10/15/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa contabilidade da Correcao Monetaria.               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AxTPLCTB3(oMeter,cInicial,cFinal,dInicial,dFinal,lOk,cArquivo,nHdlPrv,nReg,oPanel,oWizard,lExibe,lOnLine)

Local n        := 0
Local cQry     := ""
Local nTotal   := 0
Local aArea    := GetArea()
Local aAreaLFA := LFA->(GetArea())
Local aAreaLF9 := LF9->(GetArea())
Local aAreaLEB := LEB->(GetArea())
Local aAreaLEC := LEC->(GetArea())
Local aAreaLE8 := LE8->(GetArea())
Local aAreaLE7 := LE7->(GetArea())

Private TPLNUM    // Numero de contrato
Private TPLDTCM   // Data da correção Utilizar STOD antes.
Private TPLBCMP   // Base CM principal
Private TPLBCMJ   // Base CM juros Price
Private TPLCMP    // CM do Principal
Private TPLCMJ    // CM do Juros da price.
Private TPLCMCUS  // CM do Custo.
Private TPLCMRES  // CM do Residuo

LFA->(DbSetOrder(3))
LF9->(DbSetOrder(2))
LEC->(DbSetOrder(1))
LE8->(DbSetOrder(1))
LE7->(DbSetOrder(1))

DEFAULT lOnLine := .F.
nReg := 0

If !lOnLine
	oMeter:nTotal := 10
EndIF

cQry := "SELECT LEB.R_E_C_N_O_ REGLEB,"
cQry += " LF9.LF9_PREFIX,LF9.LF9_NUM, LF9.LF9_DTBAS, LF9.LF9_DTCM,"
cQry += " SUM(LF9.LF9_BASCMP) BASCMP, SUM(LF9.LF9_BASCMJ) BASCMJ,"
cQry += " SUM(LF9.LF9_CMP) CMP, SUM(LF9.LF9_CMJ) CMJ"
cQry += " FROM "+RetSqlName("LF9")+" LF9, "+RetSqlName("LEB")+" LEB"
cQry += " WHERE"
cQry += " LEB.LEB_CONTRA = LF9.LF9_NUM AND"
cQry += " LF9.LF9_NUM <> '" + Space(6) + "' AND"
cQry += " LF9.LF9_DTCTB = '        ' AND"
cQry += " LF9.LF9_NUM >= '" + cInicial + "' AND"
cQry += " LF9.LF9_NUM <= '" + cFinal + "' AND"
cQry += " LF9.LF9_DTBAS >= '" + DTOS(dInicial) + "' AND"
cQry += " LF9.LF9_DTBAS <= '" + DTOS(dFinal) + "' AND"
cQry += " LEB.LEB_FILIAL = '"+xFilial("LEB")+"' AND LEB.D_E_L_E_T_ <> '*' AND"
cQry += " LF9.D_E_L_E_T_ <> '*' AND LF9.LF9_FILIAL = '"+xFilial("LF9")+"'"
cQry += " GROUP BY LF9.LF9_PREFIX,LF9.LF9_NUM, LF9.LF9_DTBAS, LF9.LF9_DTCM, LEB.R_E_C_N_O_"

cQry := ChangeQuery(cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRBCTB", .F., .T.)                                

TRBCTB->(DbGoTop())

If TRBCTB->(Eof())
	MsgAlert("Não há registros para contabilizar!")
	TRBCTB->(DbCloseArea())
	Return .F.
EndIf

IF VerPadrao("L04")
	nHdlPrv := HeadProva( "L04", Iif(lOnLine,"COMO??","CTBCM"), Subs(cUsuario,7,5), @cArquivo )
Else
	MsgAlert("Cadastre o lançamentos Padrão L04!")
	TRBCTB->(DbCloseArea())
	Return .F.
EndIf

Do While !TRBCTB->(Eof())
	nReg++
	
	If !lOnLine
		n++
		If n > 10
			n := 1
		EndIf
		oMeter:Set(n)
	EndIf
	
	LEB->(DbGoTo(TRBCTB->REGLEB))
	
	TPLNUM    := TRBCTB->LF9_NUM
	TPLDTCM   := STOD(TRBCTB->LF9_DTBAS)
	TPLBCMP   := TRBCTB->BASCMP
	TPLBCMJ   := TRBCTB->BASCMJ
	TPLCMP    := TRBCTB->CMP
	TPLCMJ    := TRBCTB->CMJ
	TPLCMCUS  := 0

	cQry := "SELECT SUM(LFG_CORRAC) CMRES"
	cQry += " FROM "+RetSqlName("LFG")+" LFG"
	cQry += " WHERE LFG.LFG_FILIAL = '"+xFilial("LFG")+"' AND"
	cQry += " LFG.D_E_L_E_T_ <> '*' AND"
	cQry += " LFG.LFG_CONTRA = '"+TRBCTB->LF9_NUM+"' AND"
	cQry += " LFG.LFG_BASECO = '"+TRBCTB->LF9_DTBAS+"'"
	cQry += " GROUP BY LFG_CONTRA, LFG_BASECO"

	cQry := ChangeQuery(cQry)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRBCT2", .F., .T.)                                
	
	TRBCT2->(DbGoTop())
	If !TRBCT2->(Eof())
		TPLCMRES := TRBCT2->CMRES
	Else
		TPLCMRES := 0
	EndIf
	TRBCT2->(DbCloseArea())
	
	LEC->(DbSeek(xFilial("LEC")+ LEB->LEB_PROPOS))
	
	Do While !LEC->(Eof()) .And. xFilial("LEC")+ LEB->LEB_PROPOS == LEC->LEC_FILIAL+LEC->LEC_PROPOS
		LE8->(DbSeek(xFilial("LE8")+LEC->LEC_IMOVEL))
		
		If LFA->(DbSeek(xFilial("LFA")+LEC->LEC_IMOVEL+"CMCUST"+Left(TRBCTB->LF9_DTBAS,6) ))
			TPLCMCUS += LFA->LFA_CUSTO
			RecLock("LFA",.F.)
			LFA->LFA_DTLANC := dDataBase
			MsUnLock()
		EndIf
		
		If !Empty(LE8->LE8_PARTRE) .And. VerPadrao("L05")
			LE7->(DbSeek(xFilial("LE7")+LE8->LE8_PARTRE))
			Do While !LE7->(Eof()) .And. xFilial("LE7")+LE8->LE8_PARTRE == LE7->LE7_FILIAL+LE7->LE7_GRUPO
				nTotal += DetProva( nHdlPrv , "L05" , Iif(lOnLine,"COMO??","CTBCM"), "L00003" )
				LE7->(DbSkip())
			EndDo
		EndIf
		LEC->(DbSkip())
	EndDo

	nTotal += DetProva( nHdlPrv , "L04" , Iif(lOnLine,"COMO??","CTBCM"), "L00003" )

	LF9->(DbSeek(xFilial("LF9")+TRBCTB->LF9_DTCM+TRBCTB->LF9_PREFIX+TRBCTB->LF9_NUM))
	Do While !LF9->(Eof()) .And. xFilial("LF9")+TRBCTB->LF9_DTBAS+TRBCTB->LF9_PREFIX+TRBCTB->LF9_NUM == LF9->LF9_FILIAL+DTOS(LF9->LF9_DTBAS)+LF9->LF9_PREFIX+LF9->LF9_NUM
		RecLock("LF9",.F.)
		LF9->LF9_DTCTB := dDataBase
		MsUnLock()
		LF9->(DbSkip())
	EndDo

	TRBCTB->(DbSkip())
EndDo
TRBCTB->(DbCloseArea())
	
If !(nTotal > 0)
	MsgInfo("Cuidado! O valor total parece estar inconsistente. Verifique!")
Endif

RodaProva(nHdlPrv,nTotal)
lOk := (nReg > 0)

If !lOnLine
	MntPanelFim(@oPanel,nReg,@oWizard,lOk,lExibe)
EndIf

LFA->(RestArea(aAreaLFA))
LF9->(RestArea(aAreaLF9))
LE7->(RestArea(aAreaLE7))
LE8->(RestArea(aAreaLE8))
LEC->(RestArea(aAreaLEC))
LEB->(RestArea(aAreaLEB))
RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AxTPLCTB4 ºAutor  ³Carlos A. Gomes Jr. º Data ³  10/15/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa contabilidade da apropriacao de juros.             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AxTPLCTB4(oMeter,cInicial,cFinal,dInicial,dFinal,lOk,cArquivo,nHdlPrv,nReg,oPanel,oWizard,lExibe,lOnLine)

Local n        := 0
Local cQry     := ""
Local nTotal   := 0
Local aArea    := GetArea()
Local aAreaSD1 := SD1->(GetArea())
Local dDataTmp := ""

DEFAULT lOnLine := .F.
nReg := 0

If !lOnLine
	oMeter:nTotal := 10
EndIF

cQry := "SELECT LFA.LFA_DTMOVM DTMOVM, LFA.R_E_C_N_O_ NREGIS"
cQry += " FROM "+RetSqlName("LFA")+" LFA "
cQry += " WHERE LFA.LFA_DTLANC = '        ' AND"
cQry += " SUBSTRING(LFA.LFA_TIPO,1,2) = 'AP' AND"
cQry += " LFA.LFA_FORNEC >= '" + cInicial + "' AND"
cQry += " LFA.LFA_FORNEC <= '" + cFinal + "' AND"
cQry += " LFA.LFA_DTMOVM >= '" + DTOS(dInicial) + "' AND"
cQry += " LFA.LFA_DTMOVM <= '" + DTOS(dFinal) + "' AND"
cQry += " LFA.D_E_L_E_T_ <> '*' AND LFA.LFA_FILIAL = '"+xFilial("LFA")+"'"
cQry += " ORDER BY LFA.LFA_DTMOVM"

cQry := ChangeQuery(cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRBCTB", .F., .T.)                                

TRBCTB->(DbGoTop())

If TRBCTB->(Eof())
	MsgAlert("Não há registros para contabilizar!")
	TRBCTB->(DbCloseArea())
	Return .F.
EndIf

IF !VerPadrao("L08")
	MsgAlert("Cadastre o lançamento padrão L08!")
	TRBCTB->(DbCloseArea())
	Return .F.
EndIf

Do While !TRBCTB->(Eof())
	nReg++

	If !lOnLine
		n++
		If n > 10
			n := 1
		EndIf
		oMeter:Set(n)
	EndIf

	If dDataTmp != TRBCTB->DTMOVM
		dDataTmp := TRBCTB->DTMOVM
		nTotal   := 0
		nHdlPrv  := HeadProva( "L08", Iif(lOnLine,"NÃO HÁ TRATAMENTO ON LINE","CTBNFE"), Subs(cUsuario,7,5), @cArquivo )
	EndIf
	
	LFA->(DbGoTo(TRBCTB->NREGIS))
	LE8->(DbSeek(xFilial("SF1")+LFA->LFA_IMOVEL))
	nTotal += DetProva( nHdlPrv , "L08" , Iif(lOnLine,"NÃO HÁ TRATAMENTO ON LINE","CTBAPJ"), "L00008" )
	RecLock("LFA",.F.)
	LFA->LFA_DTLANC := dDataBase
	MsUnLock()

	TRBCTB->(DbSkip())
	
	If TRBCTB->(Eof()) .Or. dDataTmp != TRBCTB->DTMOVM
	
		If !(nTotal > 0)
			MsgInfo("Cuidado! O valor total parece estar inconsistente. Verifique!")
		Endif
		
		RodaProva(nHdlPrv,nTotal)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Envia para Lan‡amento Cont bil                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cA100Incl(cArquivo,nHdlPrv,3,"L00004",lExibe,.F.,,StoD(dDataTmp))

    EndIf


EndDo
TRBCTB->(DbCloseArea())
lOk := (nReg > 0)

If !lOnLine
	MntPanelFim(@oPanel,nReg,@oWizard,lOk,lExibe,.T.)
EndIf
	
SD1->(RestArea(aAreaSD1))
RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MntPanelFimºAutor  ³Carlos A. Gomes Jr. º Data ³  11/12/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao com a tela final do Wizard.                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MntPanelFim(oPanel,nReg,oWizard,lOk,lExibe,lAgrup)

DEFAULT lAgrup := .F.

oPanel := oWizard:GetPanel(3)

If lOk
	TSay():New(20,08,{|| "A contabilização foi preparada corretamente."},oPanel,,,,,,.T.)
	TSay():New(30,08,{|| "Foram " + Iif(lAgrup,"tratados ","preparados ") + StrZero(nReg,6) + " registros para contabilização."},oPanel,,,,,,.T.)
	If !lAgrup
		TSay():New(40,08,{|| 'Clique em "Finalizar" para que os registros sejam confirmados na contabilidade.'},oPanel,,,,,,.T.)
	EndIf
	If !lAgrup
		If lExibe
			TSay():New(60,08,{|| "Será exibida a tela para confirmação de cada lançamento!"},oPanel,,,,,,.T.)
		Else
			TSay():New(60,08,{|| "Este processo pode demorar alguns segundos."},oPanel,,,,,,.T.)
		EndIf
	Else
		TSay():New(60,08,{|| "Os registros foram gravados na contabilidade conforme as teças exibidas."},oPanel,,,,,,.T.)
	EndIf
Else
	TSay():New(20,08,{|| "Atenção!!!!"},oPanel,,,,,,.T.)
	TSay():New(40,08,{|| "Não foram gerados registros para a contabilização."},oPanel,,,,,,.T.)
	TSay():New(60,08,{|| "Verifique!!!"},oPanel,,,,,,.T.)
EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TPLCSTBX  ºAutor  ³Microsiga           º Data ³  01/13/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Acumula os lancamentos de baixa de custos do arquivo LFA.   º±±
±±º          ³Parametros:                                                 º±±
±±º          ³Data DE        - Data inicio periodo                        º±±
±±º          ³Data ATE       - Data final periodo                         º±±
±±º          ³N. tit. DE     - N. do primeiro titulo                      º±±
±±º          ³N. tit. ATE    - N. do ultimo titulo                        º±±
±±º          ³N. parcela DE  - N. da primeira parcela                     º±±
±±º          ³N. parcela ATE - N. da ultima parcela                       º±±
±±º          ³Filial         - Filial a contabilizar                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function TPLCSTBX(dDtDe,dDtAte,cTitDe,cTitAte,cParDe,cParAte,cFilBx)

Local nValAcu   := 0
Local cQry      := ""
Local aAreaLFA  := GetArea()
Local cLOGTESTE := ""

If AllTrim(FunName()) = "CTBA080"
	Return nValAcu
EndIf

DEFAULT dDtDe   := Iif(Type("MV_PAR04")=="D",MV_PAR04,dDataBase)
DEFAULT dDtAte  := Iif(Type("MV_PAR05")=="D",MV_PAR05,dDataBase)
DEFAULT cTitDe  := SE1->E1_NUM
DEFAULT cTitAte := SE1->E1_NUM
DEFAULT cParDe  := SE1->E1_PARCELA
DEFAULT cParAte := SE1->E1_PARCELA
DEFAULT cFilBx  := LFA->(xFilial("LFA"))

cLOGTESTE += varinfo("Dia de",dDtDe,,.F.)
cLOGTESTE += Chr(13)+Chr(10)
cLOGTESTE += varinfo("Dia Ate",dDtAte,,.F.)
cLOGTESTE += Chr(13)+Chr(10)
cLOGTESTE += varinfo("Titulo De",cTitDe,,.F.)
cLOGTESTE += Chr(13)+Chr(10)
cLOGTESTE += varinfo("Titulo Ate",cTitAte,,.F.)
cLOGTESTE += Chr(13)+Chr(10)
cLOGTESTE += varinfo("Parcela de",cParDe,,.F.)
cLOGTESTE += Chr(13)+Chr(10)
cLOGTESTE += varinfo("Parcela Ate",cParAte,,.F.)
cLOGTESTE += Chr(13)+Chr(10)
cLOGTESTE += varinfo("Filial",cFilBx,,.F.)
cLOGTESTE += Chr(13)+Chr(10)+Chr(13)+Chr(10)

cQry := "SELECT LFA.LFA_CUSTO CUSTO, LFA.R_E_C_N_O_ LFAREC FROM "+RetSqlName("LFA")+" LFA "
cQry += "WHERE LFA.LFA_DATA >= '"+DTOS(dDtDe)+"' AND "
cQry += "LFA.LFA_DATA <= '"+DTOS(dDtAte)+"' AND "
cQry += "LFA.LFA_DTLANC = '        ' AND "
cQry += "LFA.LFA_FORNEC >= '"+cTitDe+"' AND "
cQry += "LFA.LFA_FORNEC <= '"+cTitAte+"' AND "
cQry += "LFA.LFA_TIPO >= 'BX"+cParDe+"' AND "
cQry += "LFA.LFA_TIPO <= 'BX"+cParAte+"' AND "
cQry += "LFA.LFA_FILIAL = '"+cFilBx+"' AND  LFA.D_E_L_E_T_ <> '*'"

cQry := ChangeQuery(cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRBBX", .F., .T.)                                

TRBBX->(DbGoTop())
cLOGTESTE += varinfo("Encontrou Lancamento ?",Iif(TRBBX->(Eof()),"Não","Sim"),,.F.) 

Do While !TRBBX->(Eof())
	nValAcu += TRBBX->CUSTO
	LFA->(DbGoTo(TRBBX->LFAREC))
	RecLock("LFA",.F.)
	LFA->LFA_DTLANC := dDataBase
	MsUnLock()
	TRBBX->(DbSkip())
EndDo

TRBBX->(DbCloseArea())

cLOGTESTE += Chr(13)+Chr(10)
cLOGTESTE += varinfo("Valor contabilizar",nValAcu,,.F.)
MsgInfo(cLOGTESTE)

RestArea(aAreaLFA)

Return nValAcu

