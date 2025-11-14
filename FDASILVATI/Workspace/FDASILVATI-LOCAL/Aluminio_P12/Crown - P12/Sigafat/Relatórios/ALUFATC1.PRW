#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFATC1  ³ Autor ³ Andre (MRC)          ³ Data ³ 31/10/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Historico de Alteração de Pedido              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFAT - R4                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
USER Function ALUFATC1()

Private oReport		:= Nil
Private oSection	:= Nil
Private cPerg		:= "ALUFATC0"

If FindFunction("TRepInUse") .And. TRepInUse()
	//INTERFACE DE IMPRESSAO
	oReport := ReportDef()
	oReport:PrintDialog()
Else
    //Return U_FinXR350R3() // Executa versão anterior do fonte
Endif

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ³ Autor ³ Andre (MRC)           ³ Data ³ 31/10/16 ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definição da estrutura do relatório.                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function ReportDef()

LOCAL oReport
LOCAL oSection
LOCAL oCell
LOCAL lLineBreak    := .T.

oReport := TReport():New("ALUFATC1", "Historico de Alteração de Pedido", cPerg, { |oReport| PrintReport( oReport ) }, "Impressão Historico de Alteração de Pedido")
oReport:SetLandscape(.T.)

oSection := TRSection():New( oReport, "Pedidos", {"cQueryTMP"} )
TRCell():New( oSection, "C5_NUM"		, "cQueryTMP", "Pedido"			, "@!"					, TamSX3("C5_NUM")[1]		, /*lPixel*/, {|| cQueryTMP->C5_NUM }									, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C5_EMISSAO"	, "cQueryTMP", "Emissao"		, "99/99/99"			, TamSX3("C5_EMISSAO")[1]	, /*lPixel*/, {|| STOD( cQueryTMP->C5_EMISSAO ) }						, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C5_CRWTIPO"	, "cQueryTMP", "Operacao"		, "@!"					, TamSX3("C5_CRWTIPO")[1]	, /*lPixel*/, {|| NGRetSX3Box("C5_CRWTIPO", cQueryTMP->C5_CRWTIPO ) }	, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C5_CLIENTE"	, "cQueryTMP", "Cliente"		, "@!"					, TamSX3("C5_CLIENTE")[1]	, /*lPixel*/, {|| cQueryTMP->C5_CLIENTE }								, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C5_LOJACLI"	, "cQueryTMP", "Loja"			, "@!"					, TamSX3("C5_LOJACLI")[1]	, /*lPixel*/, {|| cQueryTMP->C5_LOJACLI }								, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "A1_NOME"		, "cQueryTMP", "Nome"			, "@!"					, TamSX3("A1_NOME")[1]		, /*lPixel*/, {|| cQueryTMP->A1_NOME }									, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "A1_GRPCLI"		, "cQueryTMP", "Grupo Cliente"	, "@!"					, TamSX3("A1_GRPCLI")[1]	, /*lPixel*/, {|| cQueryTMP->A1_GRPCLI }								, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ACY_DESCRI"	, "cQueryTMP", "Descricao"		, "@!"					, TamSX3("ACY_DESCRI")[1]	, /*lPixel*/, {|| cQueryTMP->ACY_DESCRI }								, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C5_CLIENT"		, "cQueryTMP", "Cli. Remessa"	, "@!"					, TamSX3("C5_CLIENT")[1]	, /*lPixel*/, {|| cQueryTMP->C5_CLIENT }								, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C5_LOJAENT"	, "cQueryTMP", "Loja Remessa"	, "@!"					, TamSX3("C5_LOJAENT")[1]	, /*lPixel*/, {|| cQueryTMP->C5_LOJAENT }								, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C5_TRANSP"		, "cQueryTMP", "Transport"		, "@!"					, TamSX3("C5_TRANSP")[1]	, /*lPixel*/, {|| cQueryTMP->C5_TRANSP }								, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "A4_NOME"		, "cQueryTMP", "Nome"			, "@!"					, TamSX3("A4_NOME")[1]		, /*lPixel*/, {|| cQueryTMP->A4_NOME }									, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_ITEM"		, "cQueryTMP", "Item"			, "@!"					, TamSX3("C6_ITEM")[1]		, /*lPixel*/, {|| cQueryTMP->C6_ITEM }									, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_PRODUTO"	, "cQueryTMP", "Produto"		, "@!"					, TamSX3("C6_PRODUTO")[1]	, /*lPixel*/, {|| cQueryTMP->C6_PRODUTO }								, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_DESCRI"		, "cQueryTMP", "Descricao"		, "@!"					, TamSX3("C6_DESCRI")[1]	, /*lPixel*/, {|| cQueryTMP->C6_DESCRI }								, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_A_QTDPA"	, "cQueryTMP", "Qtd Palete"		, "@E 99999"			, TamSX3("C6_A_QTDPA")[1]	, /*lPixel*/, {|| STR( cQueryTMP->C6_A_QTDPA ) }						, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_QTDVEN"		, "cQueryTMP", "Qtd Venda"		, "@E 999,999,999.9999"	, TamSX3("C6_QTDVEN")[1]	, /*lPixel*/, {|| STR( cQueryTMP->C6_QTDVEN ) }							, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_QTDENT"		, "cQueryTMP", "Qtd Entregue"	, "@E 999,999,999.9999"	, TamSX3("C6_QTDENT")[1]	, /*lPixel*/, {|| STR( cQueryTMP->C6_QTDENT ) }							, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_QTDENT"		, "cQueryTMP", "Saldo"			, "@E 999,999,999.9999"	, TamSX3("C6_QTDENT")[1]	, /*lPixel*/, {|| STR( cQueryTMP->C6_QTDVEN - cQueryTMP->C6_QTDENT ) }	, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_A_JUST"		, "cQueryTMP", "Justificativa"	, "@!"					, TamSX3("C6_A_JUST")[1]	, /*lPixel*/, {|| cQueryTMP->C6_A_JUST }								, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZZK_A_DESC"	, "cQueryTMP", "Descricao"		, "@!"					, TamSX3("ZZK_A_DESC")[1]	, /*lPixel*/, {|| cQueryTMP->ZZK_A_DESC }								, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_A_DTJU"		, "cQueryTMP", "Dt. Justif."	, "@!"					, TamSX3("C6_A_DTJU")[1]	, /*lPixel*/, {|| STOD( cQueryTMP->C6_A_DTJU ) }						, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_A_PEDJU"	, "cQueryTMP", "Pedido Relac"	, "@!"					, TamSX3("C6_A_PEDJU")[1]	, /*lPixel*/, {|| cQueryTMP->C6_A_PEDJU }								, /*cAlign*/, lLineBreak )

oReport:Section(1):SetUseQuery(.F.) // Novo compomente tReport para adcionar campos de usuario no relatorio qdo utiliza query

Pergunte(oReport:uParam, .F.)

Return(oReport)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrintReport ºAutor  ³ Andre (MRC)      º Data ³ 07/11/2016  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function PrintReport( oReport )

LOCAL cQuery	:= ""
LOCAL cPedido	:= SPACE( 06 )
LOCAL cItem		:= SPACE( 02 )
LOCAL cProduto	:= SPACE( 15 )
Local aConfSched:= IIf(isBlind(), FWSchPrintCFG(),{})
Local nSection  := IIf(isBlind(), aConfSched[4], oReport:Section(1):GetOrder())
LOCAL oSecao	:= oReport:Section( nSection )
LOCAL _lFirst	:= .T.

cQuery	:= ""
cQuery	+= " SELECT "
cQuery	+= "     SC5.C5_NUM, SC5.C5_EMISSAO, SC5.C5_TRANSP, SC5.C5_CRWTIPO, "
cQuery	+= "     SC5.C5_CLIENTE, SC5.C5_LOJACLI, SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME, "
cQuery	+= "     SA1.A1_GRPCLI, ACY.ACY_DESCRI, "
cQuery	+= "     SC5.C5_CLIENT, SC5.C5_LOJAENT, SA11.A1_COD, SA11.A1_LOJA, SA11.A1_NOME, "
cQuery	+= "     SA4.A4_NOME, "
cQuery	+= "     SC6.C6_NUM, SC6.C6_ITEM, SC6.C6_PRODUTO, SC6.C6_DESCRI, SC6.C6_A_QTDPA, SC6.C6_QTDVEN, SC6.C6_QTDENT, "
cQuery	+= "     SC6.C6_A_JUST, ZZK.ZZK_A_DESC, SC6.C6_A_DTJU, SC6.C6_A_PEDJU "
cQuery	+= " FROM " + RetSQLName("SC5") + " SC5"
cQuery	+= "     LEFT JOIN " + RetSQLName("SC6") + " SC6 ON "
cQuery	+= "            SC6.C6_FILIAL  = SC5.C5_FILIAL "
cQuery	+= "        AND SC6.C6_NUM     = SC5.C5_NUM "
cQuery	+= "        AND SC6.D_E_L_E_T_ = ' ' "

cQuery	+= "     LEFT JOIN " + RetSQLName("SB1") + " B1 ON "
cQuery	+= "           B1.B1_FILIAL   = SC5.C5_FILIAL "
cQuery	+= "       AND B1.B1_COD      = SC6.C6_PRODUTO "
cQuery	+= "       AND B1.D_E_L_E_T_  = ' '"

cQuery	+= "     LEFT JOIN " + RetSQLName("SA1") + " SA1 ON "
cQuery	+= "           SA1.A1_FILIAL   = '" + xFilial("SA1") + "'"
cQuery	+= "       AND SA1.A1_COD      = SC5.C5_CLIENTE "
cQuery	+= "       AND SA1.A1_LOJA     = SC5.C5_LOJACLI "
cQuery	+= "       AND SA1.D_E_L_E_T_  = ' ' "

cQuery	+= "     LEFT JOIN " + RetSQLName("SA1") + " SA11 ON "
cQuery	+= "           SA11.A1_FILIAL   = '" + xFilial("SA1") + "'"
cQuery	+= "       AND SA11.A1_COD      = SC5.C5_CLIENT "
cQuery	+= "       AND SA11.A1_LOJA     = SC5.C5_LOJAENT "
cQuery	+= "       AND SA11.D_E_L_E_T_  = ' ' "

cQuery	+= "     LEFT JOIN " + RetSQLName("SA4") + " SA4 ON "
cQuery	+= "           SA4.A4_FILIAL   = '" + xFilial("SA4") + "'"
cQuery	+= "       AND SA4.A4_COD      = SC5.C5_TRANSP "
cQuery	+= "       AND SA4.D_E_L_E_T_  = ' ' "

cQuery	+= "     LEFT JOIN " + RetSQLName("ACY") + " ACY ON "
cQuery	+= "           ACY.ACY_FILIAL   = '" + xFilial("ACY") + "'"
cQuery	+= "       AND ACY.ACY_GRPVEN   = SA1.A1_GRPCLI "
cQuery	+= "       AND ACY.D_E_L_E_T_   = ' ' "

cQuery	+= "     LEFT JOIN " + RetSQLName("ZZK") + " ZZK ON "
cQuery	+= "           ZZK.ZZK_FILIAL   = '" + xFilial("ZZK") + "'"
cQuery	+= "       AND ZZK.ZZK_A_COD    = SC6.C6_A_JUST "
cQuery	+= "       AND ZZK.D_E_L_E_T_   = ' ' "

cQuery	+= " WHERE "
cQuery	+= "     SC5.C5_FILIAL  >= '" + MV_PAR11 + "'"
cQuery	+= " AND SC5.C5_FILIAL  <= '" + MV_PAR12 + "'"
cQuery	+= " AND SC5.C5_NUM     >= '" + MV_PAR01 + "'"
cQuery	+= " AND SC5.C5_NUM     <= '" + MV_PAR02 + "'"
cQuery	+= " AND SC5.C5_CLIENTE >= '" + MV_PAR03 + "'"
cQuery	+= " AND SC5.C5_CLIENTE <= '" + MV_PAR04 + "'"
cQuery	+= " AND SC5.C5_TRANSP  >= '" + MV_PAR05 + "'"
cQuery	+= " AND SC5.C5_TRANSP  <= '" + MV_PAR06 + "'"
cQuery	+= " AND SC6.C6_PRODUTO >= '" + MV_PAR07 + "'"
cQuery	+= " AND SC6.C6_PRODUTO <= '" + MV_PAR08 + "'"
cQuery	+= " AND SC5.C5_EMISSAO >= '" + DTOS( MV_PAR09 ) + "'"
cQuery	+= " AND SC5.C5_EMISSAO <= '" + DTOS( MV_PAR10 ) + "'"
cQuery	+= " AND SC6.C6_A_JUST  != '      '"
cQuery	+= " AND B1.B1_TIPO      = 'PA'"
cQuery	+= " AND SC5.D_E_L_E_T_  = ' '"

cQuery	+= " ORDER BY "
cQuery	+= "     SC5.C5_NUM, SC5.C5_EMISSAO, SC5.C5_CLIENTE, SC5.C5_LOJACLI, SC6.C6_ITEM, SC6.C6_PRODUTO "
cQuery	:= ChangeQuery( cQuery )

MemoWrite("ALUFATC1.SQL", cQuery )

If SELECT("cQueryTMP") > 0
	dbSelectArea("cQueryTMP")
	dbCloseArea()
EndIf

dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "cQueryTMP", .F., .F. )

dbSelectArea("cQueryTMP")
dbGoTop()

oSecao:SetHeaderPage()
oSecao:Init()

While !oReport:Cancel() .AND. !EOF()

	oSecao:Cell("C5_NUM"		):Show()
	oSecao:Cell("C5_EMISSAO"	):Show()
	oSecao:Cell("C5_CRWTIPO"	):Show()
	oSecao:Cell("C6_A_JUST"		):Show()
	oSecao:Cell("ZZK_A_DESC"	):Show()
	oSecao:Cell("C6_A_DTJU"		):Show()
	oSecao:Cell("C6_A_PEDJU"	):Show()
	oSecao:Cell("C5_CLIENTE"	):Show()
	oSecao:Cell("C5_LOJACLI"	):Show()
	oSecao:Cell("A1_NOME"		):Show()
	oSecao:Cell("A1_GRPCLI"		):Show()
	oSecao:Cell("ACY_DESCRI"	):Show()
	oSecao:Cell("C5_CLIENT"		):Show()
	oSecao:Cell("C5_LOJAENT"	):Show()
	oSecao:Cell("C5_TRANSP"		):Show()
	oSecao:Cell("A4_NOME"		):Show()
	oSecao:Cell("C6_ITEM"		):Show()
	oSecao:Cell("C6_PRODUTO"	):Show()
	oSecao:Cell("C6_DESCRI"		):Show()
	oSecao:Cell("C6_A_QTDPA"	):Show()
	oSecao:Cell("C6_QTDVEN"		):Show()
	oSecao:Cell("C6_QTDENT"		):Show()

	oSecao:PrintLine()

	dbSelectArea("cQueryTMP")
	dbSkip()

Enddo

oSecao:SetPageBreak()

dbSelectArea("cQueryTMP")
dbCloseArea()

Return Nil