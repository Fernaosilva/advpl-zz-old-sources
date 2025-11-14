#INCLUDE  'TMSR480.CH'

Static lTMSItCt := Iif(FindFunction("TmsUniNeg"),TmsUniNeg(),.F.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR480  ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de clientes com ajustes                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR480()

Local oReport
Local aArea := GetArea()

If TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR480R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR480                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local oFilNeg
Local oTabFre
Local oCliente
Local oTotaliz
Local oComp
Local aOrdem     := {}
Local cAliasQry  := GetNextAlias()
Local cAliasQry2 := GetNextAlias()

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
oReport:= TReport():New("TMSR480",STR0021,Iif(lTMSItCt,"TMR480A","TMR480"), {|oReport| ReportPrint(oReport,cAliasQry,cAliasQry2)},STR0020) // "Clientes com ajuste" ### "Este programa tem o objetivo de imprimir os clientes com ajuste"
oReport:SetLandscape()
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
Aadd( aOrdem, "Filial Negociação + Tabela Frete + Tipo Tabela" )

If lTMSItCt
	oFilNeg := TRSection():New(oReport,"Filial Negociação",{"AAM","DDA","DUY","SA1","SA3"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
Else
	oFilNeg := TRSection():New(oReport,"Filial Negociação",{"AAM","DUX","DUY","SA1","SA3"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
EndIf
oFilNeg:SetPageBreak(.T.)
TRCell():New(oFilNeg,"DUY_FILDES","DUH","Filial Negociação",/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilNeg,"DES.FILIAL",""   ,"Descrição"        ,""        ,15         ,          , {|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DUY_FILDES,"M0_FILIAL") }) // 'Descrição''

If lTMSItCt
	oTabFre := TRSection():New(oFilNeg,"Tabela de Frete",{"AAM","DDA","DUY","SA1","SA3"},/*Ordem do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/)
Else
	oTabFre := TRSection():New(oFilNeg,"Tabela de Frete",{"AAM","DUX","DUY","SA1","SA3"},/*Ordem do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/)
EndIf

If lTMSItCt
	TRCell():New(oTabFre,"CODTABFRE","DDA",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oTabFre,"CODTIPTAB","DDA",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oTabFre,"DT0_DESTIP","DT0",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| Tabela("M5",(cAliasQry)->CODTIPTAB,.F.) } )
Else
	TRCell():New(oTabFre,"CODTABFRE","DUX",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oTabFre,"CODTIPTAB","DUX",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oTabFre,"DT0_DESTIP","DT0",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| Tabela("M5",(cAliasQry)->CODTIPTAB,.F.) } )
EndIf

If lTMSItCt
	oCliente := TRSection():New(oTabFre,"Cliente",{"AAM","DDA","DUY","SA1","SA3"},/*Ordem do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/)
Else
	oCliente := TRSection():New(oTabFre,"Cliente",{"AAM","DUX","DUY","SA1","SA3"},/*Ordem do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/)
EndIf
oCliente:SetTotalInLine(.F.)
TRCell():New(oCliente,"A1_NREDUZ" ,"SA1",STR0022   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"A1_CGC"    ,"SA1",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"AAM_TIPFRE","AAM",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"DUY_DESCRI","DUY",STR0023   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"DUY_EST"   ,"DUY",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"A3_NREDUZ" ,"SA3",STR0024   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"AAM_CONTRT","AAM",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oCliente,"AAM_INIVIG","AAM",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
If lTMSItCt
	TRCell():New(oCliente,"CODSERVIC","DDA",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oCliente,"CODNEG","DDA",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
Else
	TRCell():New(oCliente,"CODSERVIC","DUX",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
EndIf
TRCell():New(oCliente,"AAM_REAAUT","AAM",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
If lTMSItCt
	TRCell():New(oCliente,"DDA_FATCUB","DDA",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
Else
	TRCell():New(oCliente,"DUX_FATCUB","DUX",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
EndIf

oTotaliz := TRFunction():New(oCliente:Cell("AAM_CONTRT" ),/*cId*/,"COUNT",/*oBreak*/,STR0025,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFilNeg)
oTotaliz:SetCondition({ || (cAliasQry)->AAM_TIPFRE <> StrZero(2,Len(AAM->AAM_TIPFRE)) })

oTotaliz := TRFunction():New(oCliente:Cell("AAM_CONTRT" ),/*cId*/,"COUNT",/*oBreak*/,STR0026,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFilNeg)
oTotaliz:SetCondition({ || (cAliasQry)->AAM_TIPFRE <> StrZero(1,Len(AAM->AAM_TIPFRE)) })

oTotaliz := TRFunction():New(oCliente:Cell("AAM_CONTRT" ),/*cId*/,"COUNT",/*oBreak*/,STR0025,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/,oTabFre)
oTotaliz:SetCondition({ || (cAliasQry)->AAM_TIPFRE <> StrZero(2,Len(AAM->AAM_TIPFRE)) })

oTotaliz := TRFunction():New(oCliente:Cell("AAM_CONTRT" ),/*cId*/,"COUNT",/*oBreak*/,STR0026,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/,oTabFre)
oTotaliz:SetCondition({ || (cAliasQry)->AAM_TIPFRE <> StrZero(1,Len(AAM->AAM_TIPFRE)) })

oComp := TRSection():New(oCliente,"Componentes",{"DVE","DT3"},/*Ordem do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/)
oComp:SetTotalInLine(.F.)
TRCell():New(oComp,"DVE_CODPAS","DVE",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oComp,"DT3_DESCRI","DT3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oComp,"COBRADO"   ,""   ,STR0027   ,/*Picture*/ ,1          ,/*lPixel*/, {|| If((cAliasQry2)->COBRADO == "1",STR0028,STR0029) })
TRCell():New(oComp,"DT3_CALPES","DT3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR330                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry,cAliasQry2)

Local cWhere  := ''
Local cQuery1 := ''
Local cQuery2 := ''
Local cComp   := ''

Local cJoinSel := ""
Local cJoinCrt := ""
Local cJoinSrv := ""
Local cJoinSub := ""
Local cJoinOrd := ""

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

cWhere := '%'
If MV_PAR03 <> 3
	cWhere += " AND AAM_REAAUT ='" + AllTrim( Str(MV_PAR03) )+ "' "
EndIf
If MV_PAR04 <> 3
	cWhere += " AND AAM_TIPFRE ='" + AllTrim( Str(MV_PAR04) )+ "' "
EndIf
If MV_PAR05 == MV_PAR06
	cWhere += " AND DC5_TIPTRA = '" + MV_PAR05 + "' "
Else
	cWhere += " AND DC5_TIPTRA BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' "
EndIf
If MV_PAR07 == MV_PAR08
	If lTMSItCt
		cWhere += " AND DDA_SERVIC = '" + MV_PAR07 + "' "
	Else
		cWhere += " AND DUX_SERVIC = '" + MV_PAR07 + "' "
	EndIf
	cWhere += " AND DC5_SERVIC = '" + MV_PAR07 + "' "
Else
	If lTMSItCt
		cWhere += " AND DDA_SERVIC BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' "
	Else
		cWhere += " AND DUX_SERVIC BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' "
	EndIf
	cWhere += " AND DC5_SERVIC BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' "
EndIf
If MV_PAR09 == MV_PAR11
	cWhere += " AND AAM_CODCLI ='" + MV_PAR09 + "' "
Else
	cWhere += " AND AAM_CODCLI BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR11 + "' "
EndIf
If MV_PAR10 == MV_PAR12
	cWhere += " AND AAM_LOJA ='" + MV_PAR10 + "' "
Else
	cWhere += " AND AAM_LOJA BETWEEN '" + MV_PAR10 + "' AND '" + MV_PAR12 + "' "
EndIf
If MV_PAR13 == MV_PAR15
	If lTMSItCt
		cWhere += " AND DDA_TABFRE = '" + MV_PAR13 + "' "
	Else
		cWhere += " AND DUX_TABFRE = '" + MV_PAR13 + "' "
	EndIf
Else
	If lTMSItCt
		cWhere += " AND DDA_TABFRE BETWEEN '" + MV_PAR13 + "' AND '" + MV_PAR15 + "' "
	Else
		cWhere += " AND DUX_TABFRE BETWEEN '" + MV_PAR13 + "' AND '" + MV_PAR15 + "' "
	EndIf
EndIf
If MV_PAR14 == MV_PAR16
	If lTMSItCt
		cWhere += " AND DDA_TIPTAB ='" + MV_PAR14 + "' "
	Else
		cWhere += " AND DUX_TIPTAB ='" + MV_PAR14 + "' "
	EndIf
Else
	If lTMSItCt
		cWhere += " AND DDA_TIPTAB BETWEEN '" + MV_PAR14 + "' AND '" + MV_PAR16 + "' "
	Else
		cWhere += " AND DUX_TIPTAB BETWEEN '" + MV_PAR14 + "' AND '" + MV_PAR16 + "' "
	EndIf
EndIf
cWhere += '%'

cQuery1 := '%'
If MV_PAR01 == MV_PAR02
	cQuery1 += " AND DUY_FILDES = '" + MV_PAR01 + "' "
Else
	cQuery1 += " AND DUY_FILDES BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
EndIf
cQuery1 += '%'

cQuery2 := '%'
If MV_PAR01 == MV_PAR02
	cQuery2 += " AND DW3_FILNEG = '" + MV_PAR01 + "' "
Else
	cQuery2 += " AND DW3_FILNEG BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
EndIf
cQuery2 += '%'

If lTMSItCt
	cJoinSel := "%DDA_TABFRE CODTABFRE,DDA_TIPTAB CODTIPTAB,DDA_SERVIC CODSERVIC,DDA_CODNEG CODNEG,DDA_FATCUB%"
	cJoinCrt := "% INNER JOIN " + RetSqlName("DDC") + " DDC " + ;
				"    ON DDC_FILIAL = '" + xFilial("DDC") + "' " + ;
				"   AND DDC_NCONTR = AAM_CONTRT " + ;
				"   AND DDC.D_E_L_E_T_ = ' ' " + ;
				"  INNER JOIN " + RetSqlName("DDA") + " DDA " + ;
				"    ON DDA_FILIAL = '" + xFilial("DDA") + "' " +;
				"   AND DDA_NCONTR = DDC_NCONTR " + ;
				"   AND DDA_CODNEG = DDC_CODNEG " + ;
				"   AND DDA.D_E_L_E_T_ = ' ' %"
	cJoinSrv := "%  AND DC5_SERVIC = DDA_SERVIC %"
	cJoinSub := "%  AND DVC_TABFRE = DDA_TABFRE " + ;
				"   AND DVC_TIPTAB = DDA.DDA_TIPTAB " + ;
				"   AND ( DVC_SERVIC = DDA_SERVIC OR DVC_SERVIC = ' ' ) %"
	cJoinOrd := "%DDA_TABFRE,DDA_TIPTAB%"
Else
	cJoinSel := "%DUX_TABFRE CODTABFRE,DUX_TIPTAB CODTIPTAB,DUX_SERVIC CODSERVIC,DUX_FATCUB%"
	cJoinCrt := "% INNER JOIN " + RetSqlName("DUX") + " DUX " + ;
				"    ON DUX_FILIAL = '" + xFilial("DUX") + "' " + ;
				"   AND DUX_NCONTR = AAM_CONTRT " + ;
				"   AND DUX.D_E_L_E_T_ = ' ' %"
	cJoinSrv := "%  AND DC5_SERVIC = DUX_SERVIC %"
	cJoinSub := "%  AND DVC_TABFRE = DUX_TABFRE " + ;
				"   AND DVC_TIPTAB = DUX.DUX_TIPTAB " + ;
				"   AND ( DVC_SERVIC = DUX_SERVIC OR DVC_SERVIC = ' ' ) %"
	cJoinOrd := "%DUX_TABFRE,DUX_TIPTAB%"
EndIf
	
BeginSql Alias cAliasQry

	SELECT * FROM (
	SELECT DISTINCT 
	    AAM_CODCLI,AAM_LOJA,AAM_CONTRT,AAM_INIVIG,AAM_TIPFRE,AAM_REAAUT,A1_CGC,A1_NREDUZ,A1_COND,DUY_FILIAL,
	    A1_VEND,%Exp:cJoinSel%,DUY_DESCRI,DUY_EST,A3_NREDUZ, DUY_FILDES
	  FROM %Table:AAM% AAM
	  %Exp:cJoinCrt%
	 INNER JOIN %Table:SA1% SA1
	    ON  A1_FILIAL = %xFilial:SA1%
	    AND A1_COD    = AAM_CODCLI
	    AND A1_LOJA   = AAM_LOJA
	    AND SA1.D_E_L_E_T_ = ' ' 
	  LEFT JOIN %Table:SA3% SA3
	    ON A3_FILIAL  = %xFilial:SA3%
	    AND A3_COD    = A1_VEND
	    AND SA3.D_E_L_E_T_ = ' ' 
	  INNER JOIN %Table:DC5% DC5
	    ON  DC5_FILIAL = %xFilial:DC5%
	    %Exp:cJoinSrv%
	    AND DC5.D_E_L_E_T_ = ' ' 
	  INNER JOIN %Table:DUY% DUY
	    ON DUY_FILIAL = %xFilial:DUY%
	    AND DUY_GRPVEN = A1_CDRDES 
	    AND DUY.D_E_L_E_T_ = ' ' 
		%Exp:cQuery1%
	  WHERE AAM_FILIAL = %xFilial:AAM%
	    AND AAM_FIMVIG = ' ' 
	    AND EXISTS(
	            SELECT 'X' 
	               FROM %Table:DVC% DVC 
	               WHERE DVC_FILIAL = %xFilial:DVC%
	                 AND DVC_CODCLI = AAM_CODCLI 
	                 AND DVC_LOJCLI = AAM_LOJA 
	                 %Exp:cJoinSub%
	                 AND DVC.D_E_L_E_T_ = ' ')
	    AND AAM.D_E_L_E_T_ = ' ' 
	    AND NOT EXISTS ( 
	            SELECT '1' 
	                FROM %Table:DW3% DW3
	                WHERE DW3_FILIAL = %xFilial:DW3%
	                  AND DW3_CODCLI = A1_COD
	                  AND DW3_LOJCLI = A1_LOJA
	                  AND ( DW3_TIPTRA = DC5_TIPTRA
	                     OR DW3_TIPTRA = '4' )
	                  AND D_E_L_E_T_ = ' ' )
		%Exp:cWhere%
	UNION ALL
	SELECT DISTINCT 
	    AAM_CODCLI,AAM_LOJA,AAM_CONTRT,AAM_INIVIG,AAM_TIPFRE,AAM_REAAUT,A1_CGC,A1_NREDUZ,A1_COND,DUY_FILIAL,
	    A1_VEND,%Exp:cJoinSel%,DUY_DESCRI,DUY_EST,A3_NREDUZ, DW3_FILNEG DUY_FILDES
	  FROM %Table:AAM% AAM
	  %Exp:cJoinCrt%
	  INNER JOIN %Table:SA1% SA1
	    ON  A1_FILIAL = %xFilial:SA1%
	    AND A1_COD    = AAM_CODCLI
	    AND A1_LOJA   = AAM_LOJA
	    AND SA1.D_E_L_E_T_ = ' ' 
	  LEFT JOIN %Table:SA3% SA3
	    ON A3_FILIAL  = %xFilial:SA3%
	    AND A3_COD    = A1_VEND
	    AND SA3.D_E_L_E_T_ = ' ' 
	  INNER JOIN %Table:DC5% DC5
	    ON  DC5_FILIAL = %xFilial:DC5%
	    %Exp:cJoinSrv%
	    AND DC5.D_E_L_E_T_ = ' ' 
	  INNER JOIN %Table:DUY% DUY
	    ON DUY_FILIAL = %xFilial:DUY%
	    AND DUY_GRPVEN = A1_CDRDES 
	    AND DUY.D_E_L_E_T_ = ' ' 
  	  INNER JOIN %Table:DW3% DW3
	    ON  DW3_FILIAL = %xFilial:DW3%
	    AND DW3_CODCLI = A1_COD
	    AND DW3_LOJCLI = A1_LOJA
	    AND DW3_VEND   = A3_COD
	    AND ( DW3_TIPTRA = DC5_TIPTRA
	       OR DW3_TIPTRA = '4' )
	    AND DW3.D_E_L_E_T_ = ' '
		%Exp:cQuery2%
	  WHERE AAM_FILIAL = %xFilial:AAM%
	    AND AAM_FIMVIG = ' ' 
	    AND EXISTS(
	            SELECT 'X' 
	               FROM %Table:DVC% DVC 
	               WHERE DVC_FILIAL = %xFilial:DVC%
	                 AND DVC_CODCLI = AAM_CODCLI 
	                 AND DVC_LOJCLI = AAM_LOJA 
	                 %Exp:cJoinSub%
	                 AND DVC.D_E_L_E_T_ = ' ')
	    AND AAM.D_E_L_E_T_ = ' ' 
		%Exp:cWhere%
		) TRB1
		ORDER BY DUY_FILIAL,DUY_FILDES,CODTABFRE,CODTIPTAB ,A1_NREDUZ
EndSql 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Metodo EndQuery ( Classe TRSection )                                    ³
//³                                                                        ³
//³Prepara o relatório para executar o Embedded SQL.                       ³
//³                                                                        ³
//³ExpA1 : Array com os parametros do tipo Range                           ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
If !Empty(MV_PAR17)
	Begin Report Query oReport:Section(1):Section(1):Section(1):Section(1)

	//-- Componentes a serem impressos
	cComp := Alltrim(MV_PAR17)
	cWhere := "% AND DVE_CODPAS IN ("
	While !Empty(SubStr(cComp,1,At(",",cComp)-1))
		cWhere += "'" + SubStr(cComp,1,At(",",cComp)-1) + "',"
		cComp := SubStr(cComp,At(",",cComp)+1)
	EndDo
	cWhere += "'" + cComp + "') %"

	BeginSql Alias cAliasQry2
		SELECT DVE_CODPAS, MAX(DT3_DESCRI) DT3_DESCRI, MAX(DT3_CALPES) DT3_CALPES, MIN(COBRADO) COBRADO
		    FROM (
		    SELECT DVE_CODPAS, DT3_DESCRI, DT3_CALPES, '2' COBRADO
		      FROM %table:DVE% DVE
		      JOIN %table:DT3% DT3
		        ON DT3_FILIAL  = %xFilial:DT3%
		        AND DT3_CODPAS = DVE_CODPAS
		        AND DT3.%NotDel%
		      WHERE DVE_FILIAL = %xFilial:DVE%
		        AND DVE_TABFRE = %Exp:(cAliasQry)->CODTABFRE%
		        AND DVE_TIPTAB = %Exp:(cAliasQry)->CODTIPTAB%
		        AND DVE.%NotDel%
 				  %Exp:cWhere%
		    UNION ALL
		    SELECT DVE_CODPAS, DT3_DESCRI, DT9_CALPES, '1' COBRADO
		      FROM %table:DVE% DVE
		      JOIN %table:DT3% DT3
		        ON DT3_FILIAL  = %xFilial:DT3%
		        AND DT3_CODPAS = DVE_CODPAS
		        AND DT3.%NotDel%
		      LEFT JOIN %table:DT9% DT9
		        ON DT9_FILIAL  = %xFilial:DT9%
		        AND DT9_NCONTR = %Exp:(cAliasQry)->AAM_CONTRT%
		        AND DT9_SERVIC = %Exp:(cAliasQry)->CODSERVIC%
		        AND DT9_CODPAS = DVE_CODPAS
		        AND DT9.%NotDel%
		      WHERE DVE_FILIAL = %xFilial:DVE%
		        AND DVE_TABFRE = %Exp:(cAliasQry)->CODTABFRE%
		        AND DVE_TIPTAB = %Exp:(cAliasQry)->CODTIPTAB%
		        AND DVE.%NotDel%
				  %Exp:cWhere%
		        AND EXISTS( 
		            SELECT '1' 
	 			        FROM %table:DVC% DVC
					     JOIN %table:DVD% DVD
		                ON DVD_FILIAL = %xFilial:DVD%
		                AND DVD_TABFRE = DVC_TABFRE
		                AND DVD_TIPTAB = DVC_TIPTAB
		                AND DVD_CODCLI = DVC_CODCLI
		                AND DVD_LOJCLI = DVC_LOJCLI
		                AND DVD_CDRORI = DVC_CDRORI
		                AND DVD_CDRDES = DVC_CDRDES
		                AND DVD_SEQTAB = DVC_SEQTAB
		                AND DVD_SERVIC = DVC_SERVIC
		                AND DVD_CODPRO = DVC_CODPRO
		                AND DVD_SEQTAB = DVC_SEQTAB
		                AND DVD_CODPAS = DVE.DVE_CODPAS
		                AND DVD.%NotDel%
		              WHERE DVC_FILIAL = %xFilial:DVC%
		                AND DVC_CODCLI = %Exp:(cAliasQry)->AAM_CODCLI%
		                AND DVC_LOJCLI = %Exp:(cAliasQry)->AAM_LOJA%
					       AND DVC_TABFRE = %Exp:(cAliasQry)->CODTABFRE%
					       AND DVC_TIPTAB = %Exp:(cAliasQry)->CODTIPTAB%
		                AND ( DVC_SERVIC = %Exp:(cAliasQry)->CODSERVIC% OR DVC_SERVIC = ' ' )
		                AND DVC.%NotDel%
		                AND DVC_SEQTAB = (
		                        SELECT Max(DVC_SEQTAB)
		                          FROM %Table:DVC% DVC2
		                          WHERE DVC_FILIAL = %xFilial:DVC%
		                            AND DVC_TABFRE = %Exp:(cAliasQry)->CODTABFRE%
		                            AND DVC_TIPTAB = %Exp:(cAliasQry)->CODTIPTAB%
		                            AND DVC_CODCLI = %Exp:(cAliasQry)->AAM_CODCLI%
		                            AND DVC_LOJCLI = %Exp:(cAliasQry)->AAM_LOJA%
		                            AND ( DVC_SERVIC = %Exp:(cAliasQry)->CODSERVIC% OR DVC_SERVIC = ' ' )
		                            AND %NotDel%) ) ) QUERY
		GROUP BY DVE_CODPAS
	EndSql
	
	End Report Query oReport:Section(1):Section(1):Section(1):Section(1)
EndIf

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(AAM->(LastRec()))

//-- Utiliza a query do Pai
oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):Section(1):SetParentQuery()

DbSelectArea(cAliasQry)
If !(cAliasQry)->(Eof())
	While !oReport:Cancel() .And. !(cAliasQry)->(Eof())
		cFilNeg := (cAliasQry)->DUY_FILDES
		oReport:Section(1):Init()
		oReport:Section(1):PrintLine()
		While !(cAliasQry)->(Eof()) .And. (cAliasQry)->DUY_FILDES == cFilNeg
			cTabFre := (cAliasQry)->CODTABFRE
			cTipTab := (cAliasQry)->CODTIPTAB
			oReport:Section(1):Section(1):Init()
			oReport:Section(1):Section(1):PrintLine()
			While !(cAliasQry)->(Eof()) .And. 	(cAliasQry)->DUY_FILDES == cFilNeg .And. ;
															(cAliasQry)->CODTABFRE + (cAliasQry)->CODTIPTAB == cTabFre + cTipTab
				oReport:Section(1):Section(1):Section(1):Init()
				oReport:Section(1):Section(1):Section(1):PrintLine()
				lFinish := .F.
				oReport:Section(1):Section(1):Section(1):Section(1):ExecSQL()
				
				If !Empty(MV_PAR17) .AND. !(cAliasQry2)->(Eof())
					While !(cAliasQry2)->(Eof())
						lFinish := .T.
						oReport:Section(1):Section(1):Section(1):Section(1):Init()
						oReport:Section(1):Section(1):Section(1):Section(1):PrintLine()
						(cAliasQry2)->(dbSkip())
					EndDo
				EndIf	
				
				If lFinish
					oReport:Section(1):Section(1):Section(1):Finish()
				EndIf
				oReport:Section(1):Section(1):Section(1):Section(1):Finish()
				(cAliasQry)->(dbSkip())
			EndDo
			If !lFinish
				oReport:Section(1):Section(1):Section(1):Finish()
			EndIf
			oReport:Section(1):Section(1):Finish()	
			(cAliasQry)->(dbSkip())
		EndDo
		oReport:IncMeter()
		oReport:Section(1):Finish()
		(cAliasQry)->(dbSkip())
	EndDo
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSR480R3 ³ Autor ³Wellington A Dos Santos³ Data ³31/04/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de clientes com ajustes                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR480                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Tmsr480R3()

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Par„metros para a fun‡„o SetPrint () ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1    := ""
Local cDesc2    := ""
Local cDesc3    := ""
Local cTamanho
Local wnrel		 := "TMSR480"
Local cString	 :="AAM"

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Par„metros para a fun‡„o Cabec () ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cRelatorio := ""
Local cTitulo    := ""

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Vari veis utilizadas para impressao do cabe‡alho e rodap‚ ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private Li     := 80
Private M_Pag  := 1
Private tamanho:="G"
Private cPerg  :="TMR480"
Private cMain  := GetNextAlias()
// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Vari veis utilizadas pela fun‡„o SetDefault () ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aReturn  := { STR0001, 1,STR0002, 1, 2, 1, "",1 } //"Zebrado"###"Administração"
Private nLastKey := 0

cDesc1     := STR0003
cDesc2     := ""
cDesc3     := ""
cPerg      := Iif(lTMSItCt,"TMR480A","TMR480")  // Nome do grupo de perguntas
cRelatorio := "TMSR480" // Nome do relat¢rio em disco
cTitulo    := STR0004
Tamanho    := "G"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros			           ³
//| MV_PAR01       //Filial de negociacao de 
//| MV_PAR02       //Filial de negociacao ate
//³ MV_PAR03       // Contrato (Sem reajuste / com reajuste / ambos)       ³
//³ MV_PAR04	   // Tipo de frete (cif/fob)			           ³
//³ MV_PAR05       // Tipo de transporte de                                ³
//³ MV_PAR06       // Tipo de transporte ate		                   ³
//³ MV_PAR07       // servico de                            		   ³
//| MV_PAR08       // servido ate      					   |
//³ MV_PAR09       // cliente de                          		   ³ 
//³ MV_PAR10       // loja    de                           		   ³
//³ MV_PAR11       // cliente ate                        	           ³
//³ MV_PAR12       // loja    ate                        	           ³
//³ MV_PAR13       // tabela de frete de                   	           ³
//³ MV_PAR14       // tipo da tabela de frete de          		   ³
//³ MV_PAR15       // tabela de frete ate                 	           ³
//³ MV_PAR16       // tipo da tabela de frete ate         		   ³
//³ MV_PAR17       // Componentes configurados para serem impressos ³
//³ MV_PAR18       // Negociacao de                            		   ³
//| MV_PAR19       // Negociacao ate      					   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte ( cPerg, .F. )

wnrel:=SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,Tamanho,,.F.)

If nLastKey != 27
	SetDefault ( aReturn, cString )
	RptStatus({|lEnd| Tmr480Imp(@lEnd,wnRel,cString,cTitulo,Tamanho,cRelatorio)},cTitulo)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Tmr480Imp ³ Autor ³Wellington A Santos    ³ Data ³31/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Clientes com ajuste                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ Tmr480Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ TMSR480                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ lEnd    - A‡Æo do Codeblock                                ³±±
±±³           ³ wnRel   - T¡tulo do relat¢rio                              ³±±
±±³           ³ cString - Mensagem                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tmr480Imp(lEnd,wnRel,cString,cTitulo,cTamanho,cRelatorio)

Local cAliasDVE  := GetNextAlias()
Local cAliasCob  := GetNextAlias()
Local cQuery,cWhere,cOrder,cExist
Local cTabFre    := ""
Local cTiptab    := ""
Local cFilNeg    := ""
Local nSeek      := 0
Local aCompTab   := {}
Local cCabec1    := ""
Local cCabec2    := ""
Local nMax       := 7//numero maximo de compontes que podem ser impressos no relatorio
Local nTotalCif  := 0
Local nTotalFob  := 0
Local nTabCif    := 0
Local nTabFob    := 0
Local nFilCif    := 0
Local nFilFob    := 0
Local nCountMax  := 0
Local aAreaSM0   := SM0->( GetArea() )
Local nMaxLin    := 60
Local cCliente   := ''

Private cPictCGC := PesqPict("DA4","DA4_CGC")  

cWhere := " WHERE " 
cWhere += " A1_FILIAL  ='"+ xFilial("SA1") +"' AND"
cWhere += " A3_FILIAL  ='"+ xFilial("SA3") +"' AND"
cWhere += " AAM_FILIAL ='"+ xFilial("AAM") +"' AND "
cWhere += " DUY_FILIAL ='"+ xFilial("DUY") +"' AND "
If lTMSItCt
	cWhere += " DDA_FILIAL ='"+ xFilial("DDA") +"' AND "
Else
	cWhere += " DUX_FILIAL ='"+ xFilial("DUX") +"' AND "
EndIf
cWhere += " DC5_FILIAL ='"+ xFilial("DC5") +"' AND "
cWhere += " AAM_CODCLI =A1_COD AND "
cWhere += " AAM_LOJA   =A1_LOJA AND "
If lTMSItCt
	cWhere += " AAM_CONTRT =DDA_NCONTR AND "
Else
	cWhere += " AAM_CONTRT =DUX_NCONTR AND "
EndIf
If MV_PAR03 <> 3
	cWhere += " AAM_REAAUT ='" + AllTrim( Str(MV_PAR03) )+ "' AND "
EndIf
If MV_PAR04 <> 3
	cWhere += " AAM_TIPFRE ='" + AllTrim( Str(MV_PAR04) )+ "' AND "
EndIf
If MV_PAR05 == MV_PAR06
	cWhere += " DC5_TIPTRA = '" + MV_PAR05 + "' AND "
Else
	cWhere += " DC5_TIPTRA BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND "
EndIf
If lTMSItCt
	cWhere += " DC5_SERVIC = DDA_SERVIC AND "
Else
	cWhere += " DC5_SERVIC = DUX_SERVIC AND "
EndIf
If lTMSItCt
	If MV_PAR18 == MV_PAR19
		cWhere += " DDA_CODNEG = '" + MV_PAR18 + "' AND "
	Else
		cWhere += " DDA_CODNEG BETWEEN '" + MV_PAR18 + "' AND '" + MV_PAR19 + "' AND "
	EndIf
EndIf
If MV_PAR07 == MV_PAR08
	If lTMSItCt
		cWhere += " DDA_SERVIC = '" + MV_PAR07 + "' AND "
	Else
		cWhere += " DUX_SERVIC = '" + MV_PAR07 + "' AND "
	EndIf
	cWhere += " DC5_SERVIC = '" + MV_PAR07 + "' AND "
Else
	If lTMSItCt
		cWhere += " DDA_SERVIC BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' AND "
	Else
		cWhere += " DUX_SERVIC BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' AND "
	EndIf
	cWhere += " DC5_SERVIC BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' AND "
EndIf
If MV_PAR09 == MV_PAR11
	cWhere += " AAM_CODCLI ='" + MV_PAR09 + "' AND "
Else
	cWhere += " AAM_CODCLI BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR11 + "' AND "
EndIf
If MV_PAR10 == MV_PAR12
	cWhere += " AAM_LOJA ='" + MV_PAR10 + "' AND "
Else
	cWhere += " AAM_LOJA BETWEEN '" + MV_PAR10 + "' AND '" + MV_PAR12 + "' AND "
EndIf
If MV_PAR13 == MV_PAR15
	If lTMSItCt
		cWhere += " DDA_TABFRE = '" + MV_PAR13 + "' AND "
	Else
		cWhere += " DUX_TABFRE = '" + MV_PAR13 + "' AND "
	EndIf
Else
	If lTMSItCt
		cWhere += " DDA_TABFRE BETWEEN '" + MV_PAR13 + "' AND '" + MV_PAR15 + "' AND "
	Else
		cWhere += " DUX_TABFRE BETWEEN '" + MV_PAR13 + "' AND '" + MV_PAR15 + "' AND "
	EndIf
EndIf
If MV_PAR14 == MV_PAR16
	If lTMSItCt
		cWhere += " DDA_TIPTAB ='" + MV_PAR14 + "' AND "
	Else
		cWhere += " DUX_TIPTAB ='" + MV_PAR14 + "' AND "
	EndIf
Else
	If lTMSItCt
		cWhere += " DDA_TIPTAB BETWEEN '" + MV_PAR14 + "' AND '" + MV_PAR16 + "' AND "
	Else
		cWhere += " DUX_TIPTAB BETWEEN '" + MV_PAR14 + "' AND '" + MV_PAR16 + "' AND "
	EndIf
EndIf
cWhere += " AAM_FIMVIG ='       ' AND "
cWhere += " EXISTS(SELECT 'X' FROM " + RetSqlName("DVC") + " DVC WHERE DVC.DVC_FILIAL = '"+xFilial("DVC")+ "' AND  "
cWhere += " DUY_GRPVEN     = A1_CDRDES AND "
cWhere += " DVC.DVC_CODCLI = AAM.AAM_CODCLI AND "
cWhere += " DVC.DVC_LOJCLI = AAM.AAM_LOJA AND  "
If lTMSItCt
	cWhere += " DVC.DVC_TABFRE = DDA_TABFRE AND "
	cWhere += " DVC.DVC_TIPTAB = DDA.DDA_TIPTAB AND "
	cWhere += " ( DVC.DVC_SERVIC = DDA_SERVIC OR "
	cWhere += " DVC.DVC_SERVIC = '" + Space(Len(DVC->DVC_SERVIC)) + "' ) AND " 
Else
	cWhere += " DVC.DVC_TABFRE = DUX_TABFRE AND "
	cWhere += " DVC.DVC_TIPTAB = DUX.DUX_TIPTAB AND "
	cWhere += " ( DVC.DVC_SERVIC = DUX_SERVIC OR "
	cWhere += " DVC.DVC_SERVIC = '" + Space(Len(DVC->DVC_SERVIC)) + "' ) AND " 
EndIf
cWhere += " DVC.D_E_L_E_T_ =' ') AND "
cWhere += " SA1.D_E_L_E_T_ = ' ' AND "
cWhere += " AAM.D_E_L_E_T_ = ' ' AND "
cWhere += " SA3.D_E_L_E_T_ = ' ' AND "
cWhere += " DUY.D_E_L_E_T_ = ' ' AND "
If lTMSItCt
	cWhere += " DDA.D_E_L_E_T_ = ' ' "
Else
	cWhere += " DUX.D_E_L_E_T_ = ' ' "
EndIf

cExist := " EXISTS(SELECT '1' FROM " + RetSqlName("DW3") + " DW3 "
cExist += " WHERE "
cExist += " DW3_FILIAL = '" + xFilial("DW3") + "' "
cExist += " AND DW3_CODCLI = A1_COD "
cExist += " AND DW3_LOJCLI = A1_LOJA"
cExist += " AND ( DW3_TIPTRA = DC5_TIPTRA "
cExist += " OR DW3_TIPTRA = '4' ) "
cExist += " AND D_E_L_E_T_ = ' ' ) "
If lTMSItCt
	cOrder := " ORDER BY DUY_FILDES,DDA_TABFRE,DDA_TIPTAB,A1_NREDUZ "
Else
	cOrder := " ORDER BY DUY_FILDES,DUX_TABFRE,DUX_TIPTAB,A1_NREDUZ "
EndIf

cQuery := " SELECT DISTINCT AAM_CODCLI,AAM_LOJA,AAM_CONTRT,AAM_INIVIG,AAM_TIPFRE,AAM_REAAUT,A1_CGC,A1_NREDUZ,A1_COND,"
cQuery += "A1_VEND,DUY_DESCRI,DUY_EST,A3_NREDUZ, DUY_FILDES, "
If lTMSItCt
	cQuery += "DDA_TABFRE CODTABFRE,DDA_TIPTAB CODTIPTAB,DDA_SERVIC CODSERVIC,DDA_CODNEG CODNEG,DDA_FATCUB CODFATCUB"
Else
	cQuery += "DUX_TABFRE CODTABFRE,DUX_TIPTAB CODTIPTAB,DUX_SERVIC CODSERVIC,DUX_FATCUB CODFATCUB"
EndIf

cQuery += " FROM " + RetSqlName("AAM") + " AAM," + Iif(lTMSItCt,RetSqlName("DDA") + " DDA, ",RetSqlName("DUX") + " DUX, ") + ;
					 RetSqlName("SA3") + " SA3, " + RetSqlName("SA1") + " SA1," + RetSqlName("DC5") + " DC5, " + RetSqlName("DUY") + " DUY "
cQuery += cWhere
cQuery += " AND A3_COD     = A1_VEND "
cQuery += " AND NOT "
cQuery += cExist
If MV_PAR01 == MV_PAR02
	cQuery += " AND DUY_FILDES = '" + MV_PAR01 + "' "
Else
	cQuery += " AND DUY_FILDES BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
EndIf
cQuery += " UNION ALL "
cQuery += " SELECT DISTINCT AAM_CODCLI,AAM_LOJA,AAM_CONTRT,AAM_INIVIG,AAM_TIPFRE,AAM_REAAUT,A1_CGC,A1_NREDUZ,A1_COND,"
cQuery += "A1_VEND,DUY_DESCRI,DUY_EST,A3_NREDUZ, DW3_FILNEG DUY_FILDES,"

If lTMSItCt
	cQuery += "DDA_TABFRE CODTABFRE,DDA_TIPTAB CODTIPTAB,DDA_SERVIC CODSERVIC,DDA_CODNEG CODNEG,DDA_FATCUB CODFATCUB"
Else
	cQuery += "DUX_TABFRE CODTABFRE,DUX_TIPTAB CODTIPTAB,DUX_SERVIC CODSERVIC,DUX_FATCUB CODFATCUB"
EndIf

cQuery += " FROM " + RetSqlName("AAM") + " AAM,"+ Iif(lTMSItCt,RetSqlName("DDA") + " DDA, ",RetSqlName("DUX") + " DUX, ") + ;
					 RetSqlName("SA3") + " SA3, " + RetSqlName("SA1") + " SA1," + RetSqlName("DC5") + " DC5, " + RetSqlName("DUY") + " DUY ," + ;
					 RetSqlName("DW3") + " DW3 " 
cQuery += cWhere
cQuery += " AND DW3_CODCLI = A1_COD "
cQuery += " AND DW3_LOJCLI = A1_LOJA "
cQuery += " AND DW3_VEND   = A3_COD "
cQuery += " AND ( DW3_TIPTRA = DC5_TIPTRA "
cQuery += " OR DW3_TIPTRA = '4' ) "
cQuery += " AND DW3.D_E_L_E_T_ = ' ' "
If MV_PAR01 == MV_PAR02
	cQuery += " AND DW3_FILNEG = '" + MV_PAR01 + "' "
Else
	cQuery += " AND DW3_FILNEG BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
EndIf
cQuery += cOrder
cQuery := ChangeQuery(cQuery)
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cMain,.T.,.T.)
TcSetField(cMain,"AAM_INIVIG","D",8,0)

Do While (cMain)->(!Eof() ) .And. !lEnd
	cFilNeg := (cMain)->( DUY_FILDES )
	nFilCif := 0
	nFilFob := 0
	Do While (cMain)->(!Eof() ) .And. (cMain)->( DUY_FILDES ) == cFilNeg .And. !lEnd
		cTabFre := (cMain)->CODTABFRE
		cTipTab := (cMain)->CODTIPTAB
		//Query para buscar compontes da tabela de frete
		cQuery := " SELECT DVE_CODPAS,DT3_DESCRI,DT3_CALPES FROM " + RetSqlName("DVE") + " DVE, " + RetSqlName("DT3") + " DT3 "
		cQuery += " WHERE DVE_FILIAL = '" + xFilial("DVE") + "'  "
		cQuery += " AND DVE_TABFRE = '" + cTabFre + "'  "
		cQuery += " AND DVE_TIPTAB = '" + cTipTab + "' "
		cQuery += " AND DVE.D_E_L_E_T_ = ' ' " 
		cQuery += " AND DT3_FILIAL = '" + xFilial("DT3") + "'  "
		cQuery += " AND DT3_CODPAS = DVE_CODPAS "
		cQuery += " AND DT3.D_E_L_E_T_ = ' ' " 
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDVE,.T.,.T.)
		 //                                    1                       2                    3                           4                                5         
		//Formato do array aCompTab { codigo do componente , flag se e cobrado,  Descricao do componente , Campo que informa se usa peso ou nao , flag se imprimi o componente no relatorio }
		aCompTab := {}
		nCountMax:= 0
		Do While (cAliasDVE)->( !Eof() )
			AAdd( aCompTab , { (cAliasDVE)->DVE_CODPAS , .F. , AllTrim( (cAliasDVE)->DT3_DESCRI ), ;
			(cAliasDVE)->DT3_CALPES , (cAliasDVE)->DVE_CODPAS $ MV_PAR17 } ) //futuro campo a ser implementado} )
			(cAliasDVE)->( DbSkip() )
			If Val( (cAliasDVE)->DT3_CALPES ) > 0
				nCountMax++
			EndIF
		EndDo	
		If nCountMax > 5//quantidade maxima de componentes com peso para imprimir
			nMax := 6
		ElseIf nCountMax < 5
			nMax := 10
		EndIf
		(cAliasDVE)->( DbCloseArea() )
		aSort( aCompTab,,,{|x,y| x[1] < y[1]})
		nTabCif := 0
		nTabFob := 0
		If li >= nMaxLin
			SM0->(MsSeek(SM0->M0_CODIGO + (cMain)->DUY_FILDES ))
			cCabec1 := STR0006 + Space(2) + (cMain)->DUY_FILDES + Space(2) + SM0->M0_FILIAL
			cabec(cTitulo,cCabec1,cCabec2,cRelatorio,cTamanho,18)
		EndIf
		Tmr480Cab(aCompTab,nMax)//imprimi cabecalho do relatorio
		Do While (cMain)->(!Eof() ) .And. (cMain)->( CODTABFRE + CODTIPTAB) == cTabFre + cTipTab .And. (cMain)->( DUY_FILDES ) == cFilNeg .And. !lEnd
			If li >= nMaxLin
				SM0->(MsSeek(SM0->M0_CODIGO + (cMain)->DUY_FILDES ))
				cCabec1 := STR0006 + Space(2) + (cMain)->DUY_FILDES + Space(2) + SM0->M0_FILIAL
				cabec(cTitulo,cCabec1,cCabec2,cRelatorio,cTamanho,18)
				Tmr480Cab(aCompTab,nMax)//imprimi cabecalho do relatorio
			EndIf
          //query que verifica quais componentes sao cobrados para o cliente
			cQuery := " SELECT DVE_CODPAS,DT3_CALPES,DT9_CALPES FROM " + RetSqlName("DT3") + " DT3, ";
			+ RetSqlName("DVE") + " DVE "
			cQuery += " LEFT JOIN " + RetSqlName("DT9") + " DT9 "
			cQuery += " ON DT9_FILIAL  = '" + xFilial("DT9") + "' "
			cQuery += " AND DT9_NCONTR = '" + (cMain)->AAM_CONTRT + "' "
			cQuery += " AND DT9_SERVIC = '" + (cMain)->CODSERVIC + "' "
			cQuery += " AND DT9_CODPAS = DVE_CODPAS "
			cQuery += " AND DT9.D_E_L_E_T_ = ' ' "
			cQuery += " WHERE DVE_FILIAL = '"+xFilial("DVE")+"'  "
			cQuery += " AND DVE_TABFRE = '" + cTabfre + "' "
			cQuery += " AND DVE_TIPTAB = '" + cTipTab + "' "
			cQuery += " AND DVE.D_E_L_E_T_ = ' ' "
			cQuery += " AND DT3_FILIAL     = '" + xFilial("DT3") + "'  "
			cQuery += " AND DT3_CODPAS     = DVE_CODPAS "
			cQuery += " AND DT3.D_E_L_E_T_ = ' ' " 
			cQuery += " AND EXISTS( SELECT '1' FROM " + RetSqlName("DVC") + " DVC, " + RetSqlName("DVD") + " DVD  "
			cQuery += " WHERE DVC_FILIAL = '"+xFilial("DVC")+"' "
			cQuery += " AND DVD_FILIAL = '"+xFilial("DVD")+"' "
			cQuery += " AND DVC_TABFRE = DVD_TABFRE "
			cQuery += " AND DVC_TIPTAB = DVC_TIPTAB "
			cQuery += " AND DVC_CODCLI = DVD_CODCLI "
			cQuery += " AND DVC_LOJCLI = DVD_LOJCLI "
			cQuery += " AND DVC_CDRORI = DVD_CDRORI "
			cQuery += " AND DVC_CDRDES = DVD_CDRDES "
			cQuery += " AND DVC_SEQTAB = DVD_SEQTAB "
			cQuery += " AND DVC_SERVIC = DVD_SERVIC "
			cQuery += " AND DVC_CODPRO = DVD_CODPRO "
			cQuery += " AND DVC_SEQTAB = DVD_SEQTAB "
			cQuery += " AND DVC.D_E_L_E_T_ = ' ' "
			cQuery += " AND DVD.D_E_L_E_T_ = ' ' "
			cQuery += " AND DVD_CODCLI = '" + (cMain)->AAM_CODCLI +"'  "
			cQuery += " AND DVD_LOJCLI = '" + (cMain)->AAM_LOJA +"'  "
			cQuery += " AND DVD_TABFRE = '" + cTabFre + "'  "
			cQuery += " AND DVD_TIPTAB = '" + cTipTab + "'  "
			cQuery += " AND DVD_CODPAS = DVE_CODPAS "
  			cQuery += " AND ( DVD.DVD_SERVIC = '" + (cMain)->CODSERVIC + "' OR DVD.DVD_SERVIC = '" + Space(Len( DUX->DUX_SERVIC)) + "' ) "
			cQuery += " AND DVC_CODCLI = '" + (cMain)->AAM_CODCLI +"'  "
			cQuery += " AND DVC_LOJCLI = '" + (cMain)->AAM_LOJA +"'  "
			cQuery += " AND DVC_TABFRE = '" + cTabFre + "'  "
			cQuery += " AND DVC_TIPTAB = '" + cTipTab + "'  "
  			cQuery += " AND ( DVC.DVC_SERVIC = '" + (cMain)->CODSERVIC + "' OR DVC.DVC_SERVIC = '" + Space(Len( DUX->DUX_SERVIC)) + "' ) "
			cQuery += " AND DVC_SEQTAB = (SELECT Max(DVC_SEQTAB)  "
			cQuery += " FROM " + RetSqlName("DVC") + " DVC2  "
			cQuery += " WHERE DVC_FILIAL = '"+xFilial("DVC")+"'  "
			cQuery += " AND DVC_TABFRE = '" + cTabFre + "'  "
			cQuery += " AND DVC_TIPTAB = '" + cTipTab + "'  "
			cQuery += " AND DVC_CODCLI = '" + (cMain)->AAM_CODCLI +"'  "
			cQuery += " AND DVC_LOJCLI = '" + (cMain)->AAM_LOJA	 +"'  "
  			cQuery += " AND ( DVC.DVC_SERVIC = '" + (cMain)->CODSERVIC + "' OR DVC.DVC_SERVIC = '" + Space(Len( DUX->DUX_SERVIC)) + "' ) "
			cQuery += " AND D_E_L_E_T_ = ' ') ) "
	
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,ChangeQuery(cQuery) ),cAliasCob,.T.,.T.)
		
			Do While (cAliasCob)->( !Eof() )
				nSeek := Ascan(aCompTab, { |x| (cAliasCob)->DVE_CODPAS == Alltrim(x[1]) })
				If nSeek > 0
					aCompTab[nSeek,2] := .T.
					aCompTab[nSeek,4] := If( !Empty(DT9_CALPES),DT9_CALPES,DT3_CALPES)
				EndIf
				(cAliasCob)->( DbSkip() )
			EndDo
			(cAliasCob)->(DbCloseArea() )
	
			Tmr480Ite(aCompTab,nMax)//imprimi os itens do relatorio
			If cCliente <> (cMain)->( AAM_CODCLI + AAM_LOJA )
				If (cMain)->AAM_TIPFRE == "1"
					nTotalCif += 1
					nTabCif   += 1
					nFilCif   += 1
				ElseIf (cMain)->AAM_TIPFRE == "2"
					nTotalFob += 1
					nTabFob   += 1
					nFilFob   += 1
				Else
					nTotalFob += 1
					nTabFob   += 1
					nFilFob   += 1
					nTotalCif += 1
					nTabCif   += 1
					nFilCif   += 1
				EndIf
				cCliente := (cMain)->( AAM_CODCLI + AAM_LOJA )
			EndIf
			(cMain)->( DbSkip() )
		EndDo
	
		If ( nTabCif > 0 .Or. nTabFob > 0 ) .And. !lEnd 
			li ++
			@li++,0 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
			@li++,1 psay STR0007 + AllTrim( Str(nTabCif) ) + Space(9 - Len(AllTrim( Str(nTabCif) ) ) ) + STR0008 + AllTrim( Str(nTabFob) )
			@li++,0 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
			If li >= 57
				li := 80
			EndIf
		EndIf
	EndDo

	If ( nFilCif > 0 .Or. nFilFob > 0 ) .And. !lEnd 
		li ++
		@li++,0 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
		@li++,1 psay STR0009 + AllTrim( Str(nFilCif) ) + Space(9 -Len(AllTrim( Str(nFilCif) ) ) ) + STR0008 + AllTrim( Str(nFilFob) )
		@li++,0 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	EndIf
	If (cMain)->( !Eof() ) .And. !lEnd
		li      := 80
	EndIf
EndDo

If ( nTotalCif > 0 .Or. nTotalFob > 0 ) .And. !lEnd 
	li ++
	@li++,0 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	@li++,1 psay STR0010 + AllTrim( Str(nTotalCif) ) + Space( 9- Len(AllTrim( Str(nTotalCif) ) ) ) + STR0008 + AllTrim( Str(nTotalFob) )
	@li++,0 psay __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
EndIf

Set Device To Screen

Set Filter to

If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	Ourspool(wnrel)
Endif

(cMain)->( DbCloseArea() )

MS_FLUSH()

RestArea(aAreaSM0)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Tmr480Leg ³ Autor ³Wellington A Santos    ³ Data ³31/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Clientes com ajuste                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ Tmr480Leg(aCompTab)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ TMSR480                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ aCompTab - Array com os componentes de frete               ³±±
±±³           ³ nMax     - Tamanho das colunas do relatorio                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tmr480Leg(aCompTab,nMax)

Local nConComp := 0
Local cLegend  := ''
//Formato do array aCompTab { codigo do componente , flag se e cobrado,  Descricao do componente , Campo que informa se usa peso ou nao , flag se imprimi o componente no relatorio }
For nConComp := 1 To Len(aCompTab)
	If aCompTab[nConComp,5] .And. nMax >= nConComp
		cLegend +=  AllTrim( aCompTab[nConComp,1] ) + "=" + AllTrim( aCompTab[nConComp,3] ) + Space(4)
	EndIf
Next nConComp

Return cLegend

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Tmr480Cab ³ Autor ³Wellington A Santos    ³ Data ³31/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Clientes com ajuste                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ Tmr480Cab()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ TMSR480                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tmr480Cab(aCompTab,nMax)

Local nConComp := 0
Local nColComp := 158
Local nConCol  := nColComp
Local cDesTab  := Left( tabela("M5",(cMain)->CODTIPTAB,.F.) , 15 )
Local cLegend  := Tmr480Leg(aCompTab,nMax)
Local cString0 := Space(3) + STR0011 + (cMain)->CODTABFRE + "/" + (cMain)->CODTIPTAB + Space(3) + cDesTab + Space(3) + STR0005 + cLegend
Local cString1 := STR0012
Local cString3 := STR0013 
Local cString4 := "+------------------------------------------------+---+-------------------------------------+--------------------+---------------------------------------------|"

@li,0 psay cString0
li ++
@li,0 psay cString1
nConCol  := nColComp
//                                    1                       2                    3                           4                                5         
//Formato do array aCompTab { codigo do componente , flag se e cobrado,  Descricao do componente , Campo que informa se usa peso ou nao , flag se imprimi o componente no relatorio }ponente no relatorio }
For nConComp := 1 To Len(aCompTab)
	If aCompTab[nConComp,5]  .And. nMax >= nConComp //se imprimo o componente sim ou nao
		If aCompTab[nConComp,4] $ "1,2"//1= peso real 2=cubado
			@li,nConCol psay Replicate('-',4) + aCompTab[nConComp,1] + Replicate('-',3) + "|"
			nConCol += 10
	   Else
			@li,nConCol psay Replicate('-',1) + aCompTab[nConComp,1] + Replicate('-',1) + "|"
			nConCol += 5
		EndIf
	EndIf
Next nConComp
nConCol := nColComp
li ++
@li,0 psay cString3
For nConComp := 1 To Len(aCompTab)
	If aCompTab[nConComp,5]  .And. nMax >= nConComp //se imprimo o componente sim ou nao
		If aCompTab[nConComp,4] $ "1,2"//1= peso real 2=cubado
			@li,nConCol psay STR0014
			nConCol += 10
	   Else
			@li,nConCol psay STR0015
			nConCol += 5
		EndIf
	EndIf
Next nConComp
li ++
@li,0 psay cString4

nConCol := nColComp
For nConComp := 1 To Len(aCompTab) 
	If aCompTab[nConComp,5] .And. nMax >= nConComp //se imprimo o componente sim ou nao
		If aCompTab[nConComp,4] $ "1,2" //1= peso real 2=cubado
			@li, nConCol psay "----+----+"
			nConCol += 10
	   Else
			@li,nConCol psay "----+"
			nConCol += 5
		EndIf
	EndIf
Next nConComp

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Tmr480Ite ³ Autor ³Wellington A Santos    ³ Data ³31/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Clientes com ajuste                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ Tmr480Ite()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ TMSR480                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Tmr480Ite(aCompTab,nMax)

Local nColComp := 157
Local nConComp := 0
Local nConCol  := nColComp
Local nColImp  := -1

li++
@li,nColImp psay "|" + (cMain)->A1_NREDUZ   //20 posicoes
@li,nColImp+ 30 psay (cMain)->A1_CGC Picture cPictCGC //18 posicoes
If (cMain)->AAM_TIPFRE == "1" 
	cTipFre := "C"
ElseIf (cMain)->AAM_TIPFRE == "2" 
	cTipFre := "F"
Else
	cTipFre := "A"
EndIf	
@li,nColImp + 50 psay "|" + Space(1) + cTipFre //1 posicao
@li,nColImp + 54 psay "|" + (cMain)->DUY_DESCRI//20 posicoes
@li,nColImp + 89 psay "|" + (cMain)->DUY_EST + "|"//2 posicoes
@li,nColImp + 93 psay (cMain)->A3_NREDUZ //15 posicoes
@li,nColImp + 113 psay "|" + (cMain)->AAM_CONTRT + "|" //15 posicoes
@li,nColImp + 130 psay (cMain)->AAM_INIVIG //10 posicoes
@li,nColImp + 140 psay "|" +(cMain)->CODSERVIC + Space(6 - Len((cMain)->CODSERVIC)) + "|" //6 posicoes
@li,nColImp + 149 psay Iif( (cMain)->AAM_REAAUT == "1","S","N" ) + Space(1) + "|" //1 posicao
@li,nColImp + 151 psay AllTrim ( Str( (cMain)->CODFATCUB ) ) + Space(6 - Len( AllTrim ( Str( (cMain)->CODFATCUB ) ) ) ) + " |" //5 posicoes
 //                                    1                       2                    3                           4                                5         
//Formato do array aCompTab { codigo do componente , flag se e cobrado,  Descricao do componente , Campo que informa se usa peso ou nao , flag se imprimi o componente no relatorio }ponente no relatorio }
For nConComp := 1 To Len(aCompTab)
	If aCompTab[nConComp,5] .And. nMax >= nConComp //se imprimo o componente sim ou nao
		If aCompTab[nConComp,4] $ "1,2" //1= peso real 2=cubado
			@li,nConCol psay Space(1) + If (aCompTab[nConComp,2] , "S" , "N") + Space(2) + "|" +If ( aCompTab[nConComp,4] == "1","Real","Cub.") + "|"
			nConCol += 10
      Else
			@li,nConCol psay Space(1) + If (aCompTab[nConComp,2] , "S" , "N")  + Space(2) + "|"
			nConCol += 5
		EndIf
	EndIf
Next nConComp

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Tmr480Sel ³ Autor ³Wellington A Santos    ³ Data ³31/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Selecionar os componetes a serem impressos                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ Tmsr480Sel()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ TMSR480                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Tmr480Sel()

Local aLayOut  := {}
Local nCountLay:= 0
Local cSelecao := ''

DT3->( DbGoTop() )
DT3->(DbSetOrder(1))

Do While DT3->( !Eof() )
	Aadd( aLayOut, { .F., DT3->DT3_CODPAS , DT3->DT3_DESCRI  } )	
	DT3->( DbSkip() )
EndDo

If TMSABrowse( aLayOut,STR0016 ,,,,.F., { STR0017, STR0018 } )
	For nCountLay := 1 To Len(aLayOut)
		If aLayOut[nCountLay,1]
			cSelecao += aLayOut[nCountLay,2] + ","
		EndIf
	Next nCountLay
	If !Empty(cSelecao)
		cSelecao := Substr(cSelecao,1,Len(cSelecao) - 1 )
	EndIf
EndIf		

VAR_IXB := cSelecao

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ PutSXB   ³ Autor ³Wellington A Santos    | Data ³06.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Filiais de negociacao por cliente              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA999                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function PutSXB()

Local cSXB := "DT1"

//-- SXB
SXB->(dbSetOrder(1))
If SXB->(!MsSeek(cSXB + "101"))
	RecLock('SXB',.T.)
	SXB->XB_ALIAS   := cSXB
	SXB->XB_TIPO    := '1'
	SXB->XB_SEQ     := '01'
	SXB->XB_COLUNA  := 'RE'
	SXB->XB_DESCRI  := STR0019
	SXB->XB_CONTEM  := 'DT3'
	MsUnLock()
EndIf
If SXB->(!MsSeek(cSXB + "201"))
	RecLock('SXB',.T.)
	SXB->XB_ALIAS   := cSXB
	SXB->XB_TIPO    := '2'
	SXB->XB_SEQ     := '01'
	SXB->XB_COLUNA  := '01'
	SXB->XB_CONTEM  := 'Tmr480Sel()'
	MsUnLock()
EndIf
If SXB->(!MsSeek(cSXB + "501"))
	RecLock('SXB',.T.)
	SXB->XB_ALIAS   := cSXB
	SXB->XB_TIPO    := '5'
	SXB->XB_SEQ     := '01'
	SXB->XB_CONTEM  := 'VAR_IXB'
	MsUnLock()
EndIf

Return
