#INCLUDE "TMSR550.CH"
#INCLUDE "PROTHEUS.CH"
#DEFINE USADO CHR(0)+CHR(0)+CHR(1)

Static aRetBox := RetSx3Box( Posicione('SX3', 2, 'AAM_TIPFRE', 'X3CBox()' ),,, Len(AAM->AAM_TIPFRE) )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR550  ³ Autor ³ Eduardo de Souza      ³ Data ³ 30/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Emissao do Clientes sem movimento                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR550()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR550R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 30/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR550                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local cAliasQry := GetNextAlias()
Local aOrdem    := {}
Local aAreaSM0  := SM0->(GetArea())
Local nOrdem    := 1
Local nTotalCli := 1
Local nQtdMes   := {}
Local aRelato   := {}
Local aRelTot   := {}
Local nCount1   := 0
Local nPosTot   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:= TReport():New("TMSR550",STR0014,"TMA990", {|oReport| ReportPrint(oReport,cAliasQry,nQtdMes,aRelato,@nCount1,aRelTot,@nPosTot)},STR0015) // 'Clientes sem movimento' ### 'Este programa ira imprimir o relatorio de clientes sem movimento.'
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

AjustaSX1()

Pergunte(oReport:uParam,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aOrdem, STR0016 ) // "Filial"

oFilial:= TRSection():New(oReport,STR0016,{},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
TRCell():New(oFilial,"M0_CODFIL","SM0",STR0016,/*Picture*/,15,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilial,"M0_CIDENT","SM0",STR0017,/*Picture*/,30,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilial,"M0_ESTENT","SM0",STR0018,/*Picture*/, 2,/*lPixel*/,/*{|| code-block de impressao }*/)

oCliente:= TRSection():New(oFilial,STR0019,{},/*Ordem do relatorio*/,/*Campos do SX3*/,/*Campos do SIX*/)
oCliente:lReadOnly := .T. //Se retirar este comando desposiciona os totalizadores
TRCell():New(oCliente,"SEQUEN"  ,"",STR0020,"@E 999999"         ,6 /*Tamanho*/,/*lPixel*/, {|| nOrdem++ },,,,,,.T.)
TRCell():New(oCliente,"CLIENTE" ,"",STR0021,/*Picture*/         ,15/*Tamanho*/,/*lPixel*/, {|| aRelato[nCount1,4] },,,,,,.T.)
TRCell():New(oCliente,"CODCLI"  ,"",STR0022,/*Picture*/         ,9/*Tamanho*/,/*lPixel*/, {|| aRelato[nCount1,2] + "/" + aRelato[nCount1,3] },,,,,,.T.)
TRCell():New(oCliente,"TIPFRE"  ,"",STR0044,/*Picture*/         ,9/*Tamanho*/,/*lPixel*/, {|| AllTrim( aRetBox[ Ascan( aRetBox, { |x| x[ 2 ] == aRelato[nCount1,18]} ), 3 ]) },,,,,,.T.)
TRCell():New(oCliente,"SERV"    ,"",STR0045,/*Picture*/         ,4/*Tamanho*/,/*lPixel*/, {|| aRelato[nCount1,19] },,,,,,.T.)
TRCell():New(oCliente,"INIVIGEN","",STR0038,/*Picture*/    ,8/*Tamanho*/,/*lPixel*/, {|| aRelato[nCount1,17] },,,,,,.F.)
TRCell():New(oCliente,"FATURAM" ,"",STR0023,"@E 999,999,999.99" ,12/*Tamanho*/,/*lPixel*/, {|| aRelato[nCount1,5] },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oCliente,"MEDIAMES","",STR0024,"@E 999,999,999.99" ,12/*Tamanho*/,/*lPixel*/, {|| Round( aRelato[nCount1,5] / nQtdMes,2) },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oCliente,"PESOREAL","",STR0025,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1]+TamSx3("DT6_PESO")[2],/*lPixel*/, {|| aRelato[nCount1,6] },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oCliente,"PESOCUB" ,"",STR0026,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1]+TamSx3("DT6_PESO")[2],/*lPixel*/, {|| aRelato[nCount1,7] },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oCliente,"PESOCOB" ,"",STR0027,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1]+TamSx3("DT6_PESO")[2],/*lPixel*/, {|| aRelato[nCount1,8] },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oCliente,"FRETEMED","",STR0028,"@E 99,999.99"      , 8/*Tamanho*/,/*lPixel*/, {|| Round((aRelato[nCount1,5] / (aRelato[nCount1,6] / 1000)),2) },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oCliente,"QTDDOC"  ,"",STR0029,"@E 9,999,999"      , 7/*Tamanho*/,/*lPixel*/, {|| aRelato[nCount1,13] },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oCliente,"FREMDDOC","",STR0030,"@E 999,999.99"     , 9/*Tamanho*/,/*lPixel*/, {|| Round((aRelato[nCount1,5] / aRelato[nCount1,13]),2) },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oCliente,"PESMDDOC","",STR0031,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1]+TamSx3("DT6_PESO")[2],/*lPixel*/, {|| Round((aRelato[nCount1,6] / aRelato[nCount1,13]),2) },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oCliente,"VALMERC" ,"",STR0032,"@E 9999,999,999.99",13/*Tamanho*/,/*lPixel*/, {|| aRelato[nCount1,11] },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oCliente,"VALMERKG","",STR0033,"@E 9,999.99"       , 7/*Tamanho*/,/*lPixel*/, {|| Round((aRelato[nCount1,11] / aRelato[nCount1,6]),2) },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oCliente,"PERCINC" ,"",STR0034,"@E 999.9%"         , 5/*Tamanho*/,/*lPixel*/, {|| Round((aRelato[nCount1,5] / aRelato[nCount1,11]) * 100,1) },"RIGHT",,"RIGHT",,,.T.)

oTotal:= TRSection():New(oFilial,STR0035,{},/*Ordem do relatorio*/,/*Campos do SX3*/,/*Campos do SIX*/)
oTotal:SetHeaderSection(.F.)
oTotal:lReadOnly := .T. //--Se permitir alterar fica diferente dos itens
TRCell():New(oTotal,"SEQUEN"  ,"",STR0020,"@E 999999"         ,6 /*Tamanho*/,/*lPixel*/,{|| nOrdem++ },,,,,,.T.)
TRCell():New(oTotal,"CLIENTE" ,"",STR0021,/*Picture*/         ,15/*Tamanho*/,/*lPixel*/, {|| STR0036 },,,,,,.T.)
TRCell():New(oTotal,"CODCLI"  ,"",STR0022,/*Picture*/         ,9/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.)
TRCell():New(oTotal,"TIPFRE"  ,"",STR0044,/*Picture*/         ,9/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.)
TRCell():New(oTotal,"SERV"    ,"",STR0045,/*Picture*/         ,4/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.)
TRCell():New(oTotal,"INIVIGEN","",STR0038,/*Picture*/    ,8/*Tamanho*/,/*lPixel*/,/*{|| aRelato[nCount1,17] }*/,,,,,,.F.)
TRCell():New(oTotal,"FATURAM" ,"",STR0023,"@E 999,999,999.99" ,12/*Tamanho*/,/*lPixel*/, {|| aRelTot[nPosTot,5] },,,,,,.T.)
TRCell():New(oTotal,"MEDIAMES","",STR0024,"@E 999,999,999.99" ,12/*Tamanho*/,/*lPixel*/, {|| Round( aRelTot[nPosTot,5] / nQtdMes,2) },,,,,,.T.)
TRCell():New(oTotal,"PESOREAL","",STR0025,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1]+TamSx3("DT6_PESO")[2],/*lPixel*/, {|| aRelTot[nPosTot,6] },,,,,,.T.)
TRCell():New(oTotal,"PESOCUB" ,"",STR0026,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1]+TamSx3("DT6_PESO")[2],/*lPixel*/, {|| aRelTot[nPosTot,7] },,,,,,.T.)
TRCell():New(oTotal,"PESOCOB" ,"",STR0027,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1]+TamSx3("DT6_PESO")[2],/*lPixel*/, {|| aRelTot[nPosTot,8] },,,,,,.T.)
TRCell():New(oTotal,"FRETEMED","",STR0028,"@E 99,999.99"      , 8/*Tamanho*/,/*lPixel*/, {|| Round((aRelTot[nPosTot,5] / (aRelTot[nPosTot,6] / 1000)),2) },,,,,,.T.)
TRCell():New(oTotal,"QTDDOC"  ,"",STR0029,"@E 9,999,999"      , 7/*Tamanho*/,/*lPixel*/, {|| aRelTot[nPosTot,13] },,,,,,.T.)
TRCell():New(oTotal,"FREMDDOC","",STR0030,"@E 999,999.99"     , 9/*Tamanho*/,/*lPixel*/, {|| Round((aRelTot[nPosTot,5] / aRelTot[nPosTot,13]),2) },,,,,,.T.)
TRCell():New(oTotal,"PESMDDOC","",STR0031,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1]+TamSx3("DT6_PESO")[2],/*lPixel*/, {|| Round((aRelTot[nPosTot,6] / aRelTot[nPosTot,13]),2) },,,,,,.T.)
TRCell():New(oTotal,"VALMERC" ,"",STR0032,"@E 9999,999,999.99",13/*Tamanho*/,/*lPixel*/, {|| aRelTot[nPosTot,11] },,,,,,.T.)
TRCell():New(oTotal,"VALMERKG","",STR0033,"@E 9,999.99"       , 7/*Tamanho*/,/*lPixel*/, {|| Round((aRelTot[nPosTot,11] / aRelTot[nPosTot,6]),2) },,,,,,.T.)
TRCell():New(oTotal,"PERCINC" ,"",STR0034,"@E 999.9%"         , 5/*Tamanho*/,/*lPixel*/, {|| Round((aRelTot[nPosTot,5] / aRelTot[nPosTot,11]) * 100,1) },,,,,,.T.)

TRFunction():New(oCliente:Cell("SEQUEN" ),/*cId*/,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/,oFilial)
TRFunction():New(oTotal:Cell("FATURAM" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oTotal:Cell("MEDIAMES"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oTotal:Cell("PESOREAL"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oTotal:Cell("PESOCUB" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oTotal:Cell("PESOCOB" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oTotal:Cell("FRETEMED"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oTotal:Cell("QTDDOC"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oTotal:Cell("FREMDDOC"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oTotal:Cell("PESMDDOC"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oTotal:Cell("VALMERC" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oTotal:Cell("VALMERKG"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oTotal:Cell("PERCINC" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/)

TRPosition():New(oReport:Section(1),"SM0",1,{|| cEmpAnt + aRelato[nCount1,1] })

RestArea( aAreaSM0 )

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 24/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR420                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry,nQtdMes,aRelato,nCount1,aRelTot,nPosTot)

Local nAno      := 0
Local nMes1     := 0
Local nMes2     := 0
Local nCount    := 0
Local cCodFil   := ''
Local lPrintTot := .F.

nAno := Year(mv_par02) - Year(mv_par01)
For nCount := 1 To nAno
	nMes2 += 12
Next nCount

nMes2 += Month(mv_par02)
nMes1 := Month(mv_par01)

nQtdMes := nMes2 - nMes1

If nQtdMes == 0
	nQtdMes := 1
EndIf

//-- Retorna os dados para impressao
aRel := TMR550Prc(.F.,,,,,{},.F.)
aRelato := aRel[1]
aRelTot := aRel[2]

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(Len(aRelato))

For nCount1 := 1 To Len(aRelato)

	If cCodFil <> aRelato[nCount1,1]
		oReport:Section(1):Section(1):Finish()
		oReport:Section(1):Finish()
		//-- Impressao do totalizador
		If lPrintTot
			If ( nPosTot:= Ascan(aReltot,{|x| x[1] == cCodFil+"ZZ"}) ) > 0
				oReport:Section(1):Section(2):Init()
				oReport:Section(1):Section(2):PrintLine()
				oReport:Section(1):Section(2):Finish()
			EndIf
		EndIf
		lPrintTot := .T.
		oReport:Section(1):Init()
		oReport:Section(1):PrintLine()
		oReport:Section(1):Section(1):Init()
	EndIf

	oReport:Section(1):Section(1):PrintLine()
	cCodFil := aRelato[nCount1,1]

Next nCount1

//-- Impressao do ultimo totalizador
If Len(aRelato) > 0
	If ( nPosTot:= Ascan(aReltot,{|x| x[1] == cCodFil+"ZZ"}) ) > 0
		oReport:Section(1):Section(2):Init()
		oReport:Section(1):Section(2):PrintLine()
		oReport:Section(1):Section(2):Finish()
	EndIf
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSR550R3 ³ Autor ³Wellington A Santos    ³ Data ³20.03.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao do Clientes sem movimento                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RTMSR502                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³LExp - Indica se o relatorio foi chamado da tela            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA990                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR550R3(lTela,aContrt)
Local aAreaSM0 := SM0->(GetArea())
Local cTitulo  := STR0001
Local cString  := "DT6"
Local cPerg    := "TMA990"
Local cNomeProg:= "TMSR550"
Local cDesc1   := STR0002
Local cDesc2   := STR0003
Local cDesc3   := ""
Local cTamanho := "G"
Local nCont1   := 0
Local wnrel

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Vari veis utilizadas para impressao do cabe‡alho e rodap‚ ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private Li       := 80
Private M_Pag    := 1
Private aReturn  := {STR0004,1,STR0005,2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private nLastKey := 0     
Default lTela    := .F.
Default aContrt  := {}

If lTela
	wnrel:=SetPrint(cString,cNomeProg,     ,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",,cTamanho)
Else
	wnrel:=SetPrint(cString,cNomeProg,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",,cTamanho)
EndIf
If nLastKey = 27
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	dbClearFilter()
	Return
Endif

AjustaSX1()

Pergunte(cPerg,.F.)

RptStatus({|lEnd| TMR550Prc(@lEnd,wnRel,cTitulo,cTamanho,cNomeProg,aContrt)},cTitulo)

RestArea (aAreaSM0)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMR550Prc ³ Autor ³Wellington A Santos    ³ Data ³21/03/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa o Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMR550Prc                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR550,TMSA990                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMR550Prc(lEnd,wnRel,cTitulo,cTamanho,cNomeProg,aContrt,lPrint)
Local nCount0   := 0
Local nCount1   := 0
Local nCount2   := 0
Local nTaxas    := 0
Local aRelTot   := {}
Local aTotGer   := {0,0,0,0,0,0,0,0,0,0,0}
Local nSeek     := 0
Local cCodFil   := ''
Local nOrdem    := 0
Local nTotalCli := 0
Local cChave    := ''
Local cCabec1   := STR0007
Local cCabec2   := STR0008
Default lPrint  := .T.
Private aRelato := {}

cTitulo := STR0001 + Space(5) + STR0009 + ": " + DtoC(mv_par01) + Space(5) + STR0010 + ": " ;
+ DtoC(mv_par02) + Space(5) + STR0042 + ": " + mv_par05 + Space(5) + STR0043 + ": " +Space(5) + mv_par06

//////////////////////////////////////////
//  Cria e Carrega Array para Impressao //
//////////////////////////////////////////

If Len(aContrt) == 0
	aContrt := tmsa990Qry('2')
EndIf
//--Formato do array contrt
//--aContrt[,1] = Flag marcado ou nao
//--aContrt[,2] = Nome do cliente devedor
//--aContrt[,3] = Valor total
//--aContrt[,4] = Quantidade de documentos
//--aContrt[,5] = Peso real
//--aContrt[,6] = inicio da vigencia do contrato
//--aContrt[,7] = descricao do tipo de transporte
//--aContrt[,8] = numero do contrato do cliente
//--aContrt[,9] = codigo do cliente devedor
//--aContrt[,10]= loja do cliente devedor
//--aContrt[,11]= filial
//--aContrt[,12]= Valor da mercadoria
//--aContrt[,13]= Peso Cubado
//--aContrt[,14]= Peso cobrado
//--aContrt[,15]= Volumes
//--aContrt[,16]= tipo de transporte
//--aContrt[,17]= tipo de frete
//--aContrt[,18]= servico  

//-- Formato do vetor aRelato
//-- 01 - Codigo Filial
//-- 02 - Codigo Cliente
//-- 03 - Loja Cliente
//-- 04 - Nome Cliente
//-- 05 - Frete
//-- 06 - Peso Real
//-- 07 - Peso Cubado
//-- 08 - Peso Cobrado
//-- 09 - Densidade
//-- 10 - Taxas
//-- 11 - Valor Mercadoria
//-- 12 - Quantidade de Volumes
//-- 13 - Quantidade de Documentos
//-- 14 - Fator de Apuracao
//-- 15 - Fator de Apuracao Invertido
//-- 16 - Filiais de Origem
//-- 17 - Inicio Vigencia
//-- 18 - Tipo Frete     
//-- 19 - Servico
For nCount0 := 1 To Len(aContrt)
	If lEnd
		Exit
	EndIf
	cCodFil := aContrt[nCount0,11]
	//-- Grava Linhas Detalhe da Filial e das Quebras
	Aadd(aRelato,{cCodFil ,; //1
		aContrt[nCount0,9] ,; //2
		aContrt[nCount0,10],; //3
		aContrt[nCount0,2] ,; //4
		aContrt[nCount0,3] ,; //5
		aContrt[nCount0,5] ,; //6
		aContrt[nCount0,13],; //7
		aContrt[nCount0,14] ,; //8
		 0                 ,; //9
		nTaxas             ,; //10
		aContrt[nCount0,12],; //11
		aContrt[nCount0,15],; //12
		aContrt[nCount0,4] ,; //13
		0                  ,; //14
		0                  ,; //15
		aContrt[nCount0,11],; //16
		aContrt[nCount0,6],; //17
		aContrt[nCount0,17],; //18
		aContrt[nCount0,18]}) //19

	//-- Grava Total de Cada Quebra
	nSeek   := Ascan(aReltot,{|x| x[1] == cCodFil+"ZZ"})
	cCodFil := aContrt[nCount0,11] + "ZZ"
	If nSeek == 0
		Aadd(aReltot,{cCodFil,;//1
		Space(Len(DTC->DTC_CLIREM)),;//2
		Space(Len(DTC->DTC_LOJREM)),;//3
		Space(Len(SA1->A1_NREDUZ))   ,;//4
		aContrt[nCount0,3]         ,;//5
		aContrt[nCount0,5]         ,;//6
		aContrt[nCount0,13]        ,;//7
		aContrt[nCount0,14]        ,;//8
		 0                         ,;//9
		nTaxas                     ,;//10
		aContrt[nCount0,12]        ,;//11
		aContrt[nCount0,15]        ,;//12
		aContrt[nCount0,4]         ,;//13
		0                           ,;//14
		0                           ,; //15
		aContrt[nCount0,11],;         //16
		aContrt[nCount0,6],; //17
		aContrt[nCount0,17]}) //18

	Else
		aReltot[nSeek,5]  += aContrt[nCount0,3]
		aReltot[nSeek,6]  += aContrt[nCount0,5]
		aReltot[nSeek,7]  += aContrt[nCount0,13]
		aReltot[nSeek,8]  += aContrt[nCount0,14]
		aReltot[nSeek,9]  += 0
		aReltot[nSeek,10] += nTaxas
		aReltot[nSeek,11] += aContrt[nCount0,12]
		aReltot[nSeek,12] += aContrt[nCount0,15]
		aReltot[nSeek,13] += aContrt[nCount0,4]
	EndIf

Next nCount0

If lPrint
	For nCount1 := 1 To Len(aRelTot)
		Aadd(aRelato,{	aRelTot[nCount1,1],aRelTot[nCount1,2],aRelTot[nCount1,3],aRelTot[nCount1,4],;
						aRelTot[nCount1,5],aRelTot[nCount1,6],aRelTot[nCount1,7],aRelTot[nCount1,8],;
						aRelTot[nCount1,9],aRelTot[nCount1,10],aRelTot[nCount1,11],aRelTot[nCount1,12],;
						aRelTot[nCount1,13],aRelTot[nCount1,14],aRelTot[nCount1,15],aRelTot[nCount1,16]})
	Next nCount1
	aRelTot := {}

	If Len(aRelato) > 0
		TMA550Ord() //--ordena o array aRelato
		
		// Ranking de Clientes n Maiores
		//          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21
		//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
		//                                                                             --------Tipo de Apuracao------ ------------------------Peso---------------- -Frete-- --Qtde--- --Frete---   ---Peso--- ----Valor----- -Valor-- -Perc--
		//  -Seq-- ---------Nome Cliente---------- -Fil Negociac-- -Frete- Ini.Vigen.  --Faturamento-- --Media Mes--- -----Real----- ----Cubado---- ---Cobrado---- -Medio-- --Docs--- Med/Docto-   Medio/Doc- --Mercadoria-- Merc/Kg- Inciden
		//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
		//         Gerencia : XX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XX              Periodo : 99/99/99  ate  99/99/99
		//X 999999 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXX XXX/XXX XX/XX/XXXX  999,999,999.99 999.99% 999,999,999.99 999,999,999.99 999.99% 999,999,999.99 999,999,999.99 9,999.99 9,999,999 999,999.99 999,999.99 9999,999,999.99 9,999.99 999.9%
		//         Sub Total                                                           999,999,999.99 999.99% 999,999,999.99 999,999,999.99 999.99% 999,999,999.99 999,999,999.99 9,999.99 9,999,999 999,999.99 999,999.99 9999,999,999.99 9,999.99 999.9%
		//=============================================================================================================================================================================================================================
		//         Total Geral                                      999,999,999.99 999,999,999.99 999.99% 999,999,999.99 999.99% 999,999,999.99 999,999,999.99 9,999.99 9,999,999 999,999.99 999,999.99 9999,999,999.99 9,999.99 999.9%
		For nCount1 := 1 To Len(aRelato)
			If nCount1 <> Len(aRelato) .And. cChave <> aRelato[nCount1,1] .And. !( "ZZ" $ aRelato[nCount1,1] )
				cChave  := aRelato[nCount1,1]
				nOrdem  := 0
				TMR550Cab(cChave,cTitulo,cTamanho,cCabec1,cCabec2,cNomeProg) //-- Imprime cabecalho da filial
			EndIf
			If aRelato[nCount1,2] == Space(Len(DTC->DTC_CLIREM)) .And. aRelato[nCount1,3] == Space(Len(DTC->DTC_LOJREM))
				If nCount1 > 1
					TMR550Tot(1,aTotGer,cTitulo,cTamanho,cNomeProg,cCabec1,cCabec2,nCount1) //-- Imprime total  da filial
				EndIf
			Else				
				nOrdem ++
				nTotalCli ++
				TMR550Imp(1,nCount1,nOrdem,aRelato[nCount1,4],aRelato[nCount1,6],0,aTotGer,cTitulo,cTamanho,cCabec1,cCabec2,cNomeProg) //-- Imprime detalhes de todos os graus
				For nCount2 := 1 To 11 //alimenta o array atotger com todas as variaveis numericas do arelato
					aTotGer[nCount2] += aRelato[nCount1,(nCount2 + 4)]
				Next nCount2
			EndIf
		Next nCount1
	EndIf
	If nOrdem > 0  .And. Len(aTotGer) > 1
		TMR550Tot(2,aTotGer,cTitulo,cTamanho,cNomeProg,cCabec1,cCabec2,,nTotalCli) //-- Imprime total geral
	EndIf
	//-- Se impressao em disco, chama o gerenciador de impressao...
	If aReturn[5] == 1
		SET PRINTER TO
		dbCommitAll()
		OurSpool(wnrel)
	Endif
	
	MS_FLUSH()
EndIf

Return { aRelato, aRelTot }

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMR550Imp ³ Autor ³Wellington A Santos    ³ Data ³21.03.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime Linha de Detalhe                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMR550Imp                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMR550Imp                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMR550Imp(nAcao,nCount1,nOrdem,cCodCli,cNomCli,nFatVlr,aTotGer,cTitulo,cTamanho,cCabec1,cCabec2,cNomeProg)

Local nQtdMes   := 0
Local nAno      := 0
Local nMes1     := 0
Local nMes2     := 0
Local nCount    := 0
Default nAcao   := 1
Default nCount1 := 1
Default nOrdem  := 1    
Default cCodCli := ""
Default cNomCli := ""
Default nFatVlr := 0
Default aTotGer := {}
Default cTitulo := ""
Default cTamanho:= "G"

nAno := Year(mv_par02) - Year(mv_par01)
For nCount := 1 To nAno
	nMes2 += 12
Next nCount

nMes2 += Month(mv_par02)
nMes1 := Month(mv_par01)

nQtdMes := nMes2 - nMes1

If nQtdMes == 0
	nQtdMes := 1
EndIf

If li > 61
	Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,cTamanho,IIF(aReturn[4]==1,15,18))
EndIf
//-- Formato do vetor aRelato
//-- 01 - Codigo Filial
//-- 02 - Codigo Cliente
//-- 03 - Loja Cliente
//-- 04 - Nome Cliente
//-- 05 - Frete
//-- 06 - Peso Real
//-- 07 - Peso Cubado
//-- 08 - Peso Cobrado
//-- 09 - Densidade
//-- 10 - Taxas
//-- 11 - Valor Mercadoria
//-- 12 - Quantidade de Volumes
//-- 13 - Quantidade de Documentos
//-- 14 - Fator de Apuracao
//-- 15 - Fator de Apuracao Invertido
//-- 16 - Filiais de Origem

@ Li,001 PSAY nOrdem Picture "@E 9999"
@ Li,006 PSAY PadR(aRelato[nCount1,4],Len(SA1->A1_NREDUZ))
SM0->(DbSetOrder(1))
SM0->(MsSeek(cEmpAnt + AllTrim(aRelato[nCount1,16])))
@ Li,027 PSAY aRelato[nCount1,2] + "/" + aRelato[nCount1,3]
@ Li,043 PSAY AllTrim( aRetBox[ Ascan( aRetBox, { |x| x[ 2 ] == aRelato[nCount1,18]} ), 3 ])
@ Li,051 PSAY aRelato[nCount1,17]
@ Li,064 PSAY aRelato[nCount1,5] Picture "@E 999,999,999.99"
@ Li,079 PSAY Round( aRelato[nCount1,5] / nQtdMes,2) Picture "@E 999,999,999.99"
@ Li,094 PSAY aRelato[nCount1,6] Picture "@E 9,999,999.9999"
@ Li,109 PSAY aRelato[nCount1,7] Picture "@E 9,999,999.9999"
@ Li,124 PSAY aRelato[nCount1,8] Picture "@E 9,999,999.9999"
nVlrTrb := Round((aRelato[nCount1,5] / (aRelato[nCount1,6] / 1000)),2)
@ Li,139 PSAY nVlrTrb Picture "@E 99,999.99"
@ Li,148 PSAY aRelato[nCount1,13] Picture "@E 9,999,999"
nVlrTrb := Round((aRelato[nCount1,5] / aRelato[nCount1,13]),2)
@ Li,158 PSAY nVlrTrb Picture "@E 999,999.99"
nVlrTrb := Round((aRelato[nCount1,6] / aRelato[nCount1,13]),2)
@ Li,169 PSAY nVlrTrb Picture "@E 9,999,999.9999"
@ Li,180 PSAY aRelato[nCount1,11] Picture "@E 9999,999,999.99"
nVlrTrb := Round((aRelato[nCount1,11] / aRelato[nCount1,6]),2)
@ Li,196 PSAY nVlrTrb Picture "@E 9,999.99"
nVlrTrb := Round((aRelato[nCount1,5] / aRelato[nCount1,11]) * 100,1)
@ Li,205 PSAY nVlrTrb Picture "@E 999.9%"
@ Li,215 PSAY aRelato[nCount1,19]
Li ++


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMR550Tot ³ Autor ³Wellington A Santos    ³ Data ³21.03.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime Total dos Maiores e Geral dos Graus                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMR550Tot                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR550                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMR550Tot(nAcao,aTotGer,cTitulo,cTamanho,cNomeProg,cCabec1,cCabec2,nCount0,nTotalCli)
Local nVlrTrb := 0
Local nQtdMes := 0
Local nAno    := 0
Local nMes1   := 0
Local nMes2   := 0
Local nCount  := 0
Default nTotalCli := 0
nAno := Year(mv_par02) - Year(mv_par01)
For nCount := 1 To nAno
	nMes2 += 12
Next nCount

nMes2 += Month(mv_par02)
nMes1 := Month(mv_par01)

nQtdMes := nMes2 - nMes1

If nQtdMes == 0
	nQtdMes := 1
EndIf

Default nAcao   := 1
Default aTotGer := {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
Default cTitulo := ""
Default cTamanho:= "G"

If Li > 61
	Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,cTamanho,IIF(aReturn[4]==1,15,18))
EndIf
Li ++
If nAcao == 1
	@ Li,009 PSAY STR0013
	@ Li,064 PSAY aRelato[nCount0,5] Picture "@E 999,999,999.99"
	@ Li,079 PSAY Round(aRelato[nCount0,5] / nQtdMes,2) Picture "@E 999,999,999.99"
	@ Li,094 PSAY aRelato[nCount0,6] Picture "@E 9,999,999.9999"
	@ Li,109 PSAY aRelato[nCount0,7] Picture "@E 9,999,999.9999"
	@ Li,124 PSAY aRelato[nCount0,8] Picture "@E 9,999,999.9999"
	nVlrTrb := Round((aRelato[nCount0,5] / (aRelato[nCount0,6] / 1000)),2)
	@ Li,139 PSAY nVlrTrb Picture "@E 99,999.99"
	@ Li,148 PSAY aRelato[nCount0,13] Picture "@E 9,999,999"
	nVlrTrb := Round((aRelato[nCount0,5] / aRelato[nCount0,13]),2)
	@ Li,158 PSAY nVlrTrb Picture "@E 999,999.99"
	nVlrTrb := Round((aRelato[nCount0,6] / aRelato[nCount0,13]),2)
	@ Li,169 PSAY nVlrTrb Picture "@E 9,999,999.9999"
	@ Li,180 PSAY aRelato[nCount0,11] Picture "@E 9999,999,999.99"
	nVlrTrb := Round((aRelato[nCount0,11] / aRelato[nCount0,6]),2)
	@ Li,196 PSAY nVlrTrb Picture "@E 9,999.99"
	nVlrTrb := Round((aRelato[nCount0,5] / aRelato[nCount0,11]) * 100,1)
	@ Li,205 PSAY nVlrTrb Picture "@E 999.9%"
	Li ++
	@ Li,000 PSAY __PrtThinLine()
	Li ++
Else
//-- 01 - Frete
//-- 02 - Peso Real
//-- 03 - Peso Cubado
//-- 04 - Peso Cobrado
//-- 05 - Densidade
//-- 06 - Taxas
//-- 07 - Valor Mercadoria
//-- 08 - Quantidade de Volumes
//-- 09 - Quantidade de Documentos
//-- 10 - Fator de Apuracao
//-- 11 - Fator de Apuracao Invertido
//-- 12 - Filiais de Origem
	cTotal := STR0037
	Li ++
	@ Li,009 PSAY STR0012
	@ Li,030 PSAY cTotal
	@ Li,035+Len(cTotal) PSAY nTotalCli
	@ Li,064 PSAY aTotGer[1] Picture "@E 999,999,999.99"
	@ Li,079 PSAY Round(aTotGer[1] / nQtdMes,2) Picture "@E 999,999,999.99"
	@ Li,094 PSAY aTotGer[2] Picture "@E 9,999,999.9999"
	@ Li,109 PSAY aTotGer[3] Picture "@E 9,999,999.9999"
	@ Li,124 PSAY aTotGer[4] Picture "@E 9,999,999.9999"
	nVlrTrb := Round((aTotGer[1] / (aTotGer[2] / 1000)),2)
	@ Li,139 PSAY nVlrTrb Picture "@E 99,999.99"
	@ Li,148 PSAY aTotGer[9] Picture "@E 9,999,999"
	nVlrTrb := Round((aTotGer[1] / aTotGer[9]),2)
	@ Li,158 PSAY nVlrTrb Picture "@E 999,999.99"
	nVlrTrb := Round((aTotGer[2] / aTotGer[9]),2)
	@ Li,169 PSAY nVlrTrb Picture "@E 9,999,999.9999"
	@ Li,180 PSAY aTotGer[7] Picture "@E 9999,999,999.99"
	nVlrTrb := Round((aTotGer[7] / aTotGer[2]),2)
	@ Li,196 PSAY nVlrTrb Picture "@E 9,999.99"
	nVlrTrb := Round((aTotGer[1] / aTotGer[7]) * 100,1)
	@ Li,205 PSAY nVlrTrb Picture "@E 999.9%"
	Li ++
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMR550Cab ³ Autor ³Wellington A Santos    ³ Data ³23.03.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime Cabecalho da filial                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMR550Cab                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RTMSR502                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMR550Cab(cChave,cTitulo,cTamanho,cCabec1,cCabec2,cNomeProg)
Local cDescr1  := ""
Local cDescr2  := ""
Local cDescr3  := ""
Local cDescr4  := ""
Local aAreaSM0 := {}
Local cTipFil  := ''
Local nPos     := 0
Default cChave  := "01"
Default cTitulo  := ""
Default cTamanho := "G"

If MV_PAR09 == 1
	cTipFil := STR0040
ElseIf MV_PAR09 == 2
	cTipFil := STR0041
Else
	cTipFil := STR0039
EndIf

aAreaSM0 := SM0->(GetArea())
SM0->(DbSetOrder(1))
SM0->(MsSeek(cEmpAnt + cChave))
cDescr1 := STR0011 + Space(1) + cTipFil
cDescr2 := SM0->M0_CODFIL
cDescr3 := SM0->M0_CIDENT
cDescr4 := SM0->M0_ESTENT
RestArea (aAreaSM0)
If li > 61
	Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,cTamanho,IIF(aReturn[4]==1,15,18))
EndIf
nPos := 009
@ Li,nPos PSAY cDescr1
nPos += Len(cDescr1) + 4
@ Li,nPos PSAY cDescr2
nPos += Len(cDescr2) + 4
@ Li,nPos PSAY cDescr3
nPos += Len(cDescr3) + 4
@ Li,nPos PSAY cDescr4
Li ++
Li ++

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMA550Ord ³ Autor ³Wellington A dos Santos³ Data ³21/03/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ ordena o array aRelato                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMA550Ord                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR550                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMA550Ord()

aRelato := aSort(aRelato,,,{ |x,y| x[1]+x[4] < y[1]+y[4]  })

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Telso Carneiro      º Data ³  12/09/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX1()

SX1->(DbSetOrder(1))
If SX1->( DBSeek(PADR("TMA990",Len(SX1->X1_GRUPO),' ')+"09")) .AND. (Alltrim(SX1->X1_DEF02) <> "Filial Destino" .OR. ;
		 Alltrim(SX1->X1_DEF03) <> "Filial Negociac")
	Reclock("SX1",.F.) 
	SX1->X1_DEF02 := "Filial Destino"
	SX1->X1_DEF03 := "Filial Negociac"	
	MsUnLock()
EndIf

Return(Nil)