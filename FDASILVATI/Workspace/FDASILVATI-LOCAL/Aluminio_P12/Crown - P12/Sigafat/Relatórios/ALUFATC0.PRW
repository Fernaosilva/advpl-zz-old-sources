#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFATC0  ³ Autor ³ Andre (MRC)          ³ Data ³ 31/10/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Saldo Pedido                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFAT - R4                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre     ³15/02/17³360714 ³Ajustado query para satisfazer condição    ³±±
±±³          ³        ³       ³de pedido que foi eliminado residuo        ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
USER Function ALUFATC0()

Private oReport		:= Nil
Private oSection	:= Nil
Private cPerg		:= "ALUFATC0"

If FindFunction("TRepInUse") .And. TRepInUse()
	//INTERFACE DE IMPRESSAO
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	Alert("Utilizar Relatório Personalizado")
    //Return U_FinXR350R3() // Executa versão anterior do fonte
Endif

//oReport:oSection(1):Finish()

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

oReport := TReport():New("ALUFATC0", "Saldo Carteira de Pedidos", cPerg, { |oReport| PrintReport( oReport ) }, "Impressão Carteira de Pedidos.")
oReport:SetLandscape(.T.)

oSection := TRSection():New( oReport, "Pedidos", {"cQueryTMP"} )
TRCell():New( oSection, "C5_NUM"		, "cQueryTMP", "Pedido"			, "@!"					, TamSX3("C5_NUM")[1]		, /*lPixel*/, {|| cQueryTMP->C5_NUM }																						, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C5_EMISSAO"	, "cQueryTMP", "Emissao"		, "99/99/99"			, TamSX3("C5_EMISSAO")[1]	, /*lPixel*/, {|| STOD( cQueryTMP->C5_EMISSAO ) }																			, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C5_CRWTIPO"	, "cQueryTMP", "Operacao"		, "@!"					, TamSX3("C5_CRWTIPO")[1]	, /*lPixel*/, {|| NGRetSX3Box("C5_CRWTIPO", cQueryTMP->C5_CRWTIPO ) }														, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C5_CLIENTE"	, "cQueryTMP", "Cliente"		, "@!"					, TamSX3("C5_CLIENTE")[1]	, /*lPixel*/, {|| cQueryTMP->C5_CLIENTE }																					, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C5_LOJACLI"	, "cQueryTMP", "Loja"			, "@!"					, TamSX3("C5_LOJACLI")[1]	, /*lPixel*/, {|| cQueryTMP->C5_LOJACLI }																					, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "A1_NREDUZ"		, "cQueryTMP", "Nome"			, "@!"					, TamSX3("A1_NREDUZ")[1]	, /*lPixel*/, {|| cQueryTMP->A1_NREDUZ }																					, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "A1_GRPCLI"		, "cQueryTMP", "Grupo Cliente"	, "@!"					, TamSX3("A1_GRPCLI")[1]	, /*lPixel*/, {|| cQueryTMP->A1_GRPCLI }																					, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ACY_DESCRI"	, "cQueryTMP", "Descricao"		, "@!"					, TamSX3("ACY_DESCRI")[1]	, /*lPixel*/, {|| cQueryTMP->ACY_DESCRI }																					, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C5_CLIENT"		, "cQueryTMP", "Cli. Remessa"	, "@!"					, TamSX3("C5_CLIENT")[1]	, /*lPixel*/, {|| cQueryTMP->C5_CLIENT }																					, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C5_LOJAENT"	, "cQueryTMP", "Loja Remessa"	, "@!"					, TamSX3("C5_LOJAENT")[1]	, /*lPixel*/, {|| cQueryTMP->C5_LOJAENT }																					, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_ITEM"		, "cQueryTMP", "Item"			, "@!"					, TamSX3("C6_ITEM")[1]		, /*lPixel*/, {|| cQueryTMP->C6_ITEM }																						, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_PRODUTO"	, "cQueryTMP", "Produto"		, "@!"					, TamSX3("C6_PRODUTO")[1]	, /*lPixel*/, {|| cQueryTMP->C6_PRODUTO }																					, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_DESCRI"		, "cQueryTMP", "Descricao"		, "@!"					, TamSX3("C6_DESCRI")[1]	, /*lPixel*/, {|| cQueryTMP->C6_DESCRI }																					, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_A_QTDPA"	, "cQueryTMP", "Qtd Palete"		, "@E 99999"			, TamSX3("C6_A_QTDPA")[1]	, /*lPixel*/, {|| STR( cQueryTMP->C6_A_QTDPA ) }																			, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_QTDVEN"		, "cQueryTMP", "Qtd Venda"		, "@E 999.999.999,9999"	, TamSX3("C6_QTDVEN")[1]	, /*lPixel*/, {|| STR( cQueryTMP->C6_QTDVEN ) }																				, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_QTDENT"		, "cQueryTMP", "Qtd Entregue"	, "@E 999.999.999,9999"	, TamSX3("C6_QTDENT")[1]	, /*lPixel*/, {|| STR( cQueryTMP->C6_QTDENT ) }																				, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "C6_SALDO"		, "cQueryTMP", "Saldo"			, "@E 999,999,999.9999"	, TamSX3("C6_QTDENT")[1]	, /*lPixel*/, {|| STR( cQueryTMP->C6_SALDO ) }																				, /*cAlign*/, lLineBreak )

TRCell():New( oSection, "QTD_PLAN"		, "cQueryTMP", "Qtd.Planejada"	, "@E 99999"			, TamSX3("C6_A_QTDPA")[1]	, /*lPixel*/, {|| STR( cQueryTMP->QTD_PLAN ) }																				, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "QTD_A_PLAN"	, "cQueryTMP", "Qtd. A Planejar", "@E 99999"			, TamSX3("C6_A_QTDPA")[1]	, /*lPixel*/, {|| STR( cQueryTMP->QTD_A_PLAN ) }																			, /*cAlign*/, lLineBreak )

TRCell():New( oSection, "ZZC_A_OE"		, "cQueryTMP", "Ord. Embarque"	, "9999999999"			, TamSX3("ZZC_A_OE")[1]		, /*lPixel*/, {|| STR( cQueryTMP->ZZC_A_OE ) }																				, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZZC_A_TRAN"	, "cQueryTMP", "Transport"		, "@!"					, TamSX3("ZZC_A_TRAN")[1]	, /*lPixel*/, {|| cQueryTMP->ZZC_A_TRAN }																					, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "A4_NREDUZ"		, "cQueryTMP", "Nome"			, "@!"					, TamSX3("A4_NREDUZ")[1]	, /*lPixel*/, {|| cQueryTMP->A4_NREDUZ }																					, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZZC_A_DTCA"	, "cQueryTMP", "Dt. Carrega."	, "@!"					, TamSX3("ZZC_A_DTCA")[1]	, /*lPixel*/, {|| DTOC( STOD( Substr( cQueryTMP->ZZC_A_DTCA, 01, 08 ) ) ) + " " + Substr( cQueryTMP->ZZC_A_DTCA, 10, 08 ) }	, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZZC_A_DTEN"	, "cQueryTMP", "Dt. Entrega"	, "99/99/99"			, TamSX3("ZZC_A_DTEN")[1]	, /*lPixel*/, {|| STOD( cQueryTMP->ZZC_A_DTEN ) }																			, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZZJ_A_QTPA"	, "cQueryTMP", "Qtd Palete"		, "@E 99999"			, TamSX3("ZZJ_A_QTPA")[1]	, /*lPixel*/, {|| STR( cQueryTMP->ZZJ_A_QTPA ) }																			, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZZJ_A_QTD"		, "cQueryTMP", "Quantidade"		, "@E 999.999.999,9999"	, TamSX3("ZZJ_A_QTD")[1]	, /*lPixel*/, {|| STR( cQueryTMP->ZZJ_A_QTD ) }																				, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "F2_DOC"		, "cQueryTMP", "Nt.Fiscal"		, "@!"					, TamSX3("F2_DOC")[1]		, /*lPixel*/, {|| cQueryTMP->F2_DOC }																						, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "F2_SERIE"		, "cQueryTMP", "Serie"			, "@!"					, TamSX3("F2_SERIE")[1]		, /*lPixel*/, {|| cQueryTMP->F2_SERIE }																						, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "F2_EMISSAO"	, "cQueryTMP", "Dt.Emissao"		, "@!"					, TamSX3("F2_EMISSAO")[1]	, /*lPixel*/, {|| DTOC( STOD( Substr( cQueryTMP->F2_EMISSAO, 01, 08 ) ) ) + " " + Substr( cQueryTMP->F2_EMISSAO, 10, 05 ) }	, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "POSICAO"		, "cQueryTMP", "Posicao"		, "@!"					, 30						, /*lPixel*/, {|| IIf( cQueryTMP->REMISSAO > cQueryTMP->PDTCA, "ATRASADO", IIf( cQueryTMP->REMISSAO = cQueryTMP->PDTCA, "EM DIA", IIF( Empty( cQueryTMP->REMISSAO ), "", "ANTECIPADO") ) ) }, /*cAlign*/, lLineBreak )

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
LOCAL aConfSched:= IIf(isBlind(), FWSchPrintCFG(),{})
LOCAL nSection  := IIf(isBlind(), aConfSched[4], oReport:Section(1):GetOrder())
LOCAL oSecao	:= oReport:Section( nSection )
LOCAL _lFirsLine	:= .T.

cQuery	:= ""
cQuery	+= " SELECT "
cQuery	+= "     SC5.C5_NUM, SC5.C5_EMISSAO, SC5.C5_CRWTIPO, "
cQuery	+= "     SC5.C5_CLIENTE, SC5.C5_LOJACLI, SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NREDUZ, "
cQuery	+= "     SA1.A1_GRPCLI, ACY.ACY_DESCRI, "
cQuery	+= "     SC5.C5_CLIENT, SC5.C5_LOJAENT, SA11.A1_COD, SA11.A1_LOJA, SA11.A1_NREDUZ, "
cQuery	+= "     SC6.C6_NUM, SC6.C6_ITEM, SC6.C6_PRODUTO, SC6.C6_DESCRI, SC6.C6_A_QTDPA, SC6.C6_QTDVEN, SC6.C6_QTDENT, (SC6.C6_QTDVEN - SC6.C6_QTDENT) AS C6_SALDO, "

cQuery	+= "     ( "
cQuery	+= "		SELECT "
cQuery	+= "		          SUM(ZZJ_A_QTPA) "
cQuery	+= "		     FROM " + RetSQLName("ZZJ")
cQuery	+= "		     WHERE "
cQuery	+= "		          ZZJ_FILIAL  = SC6.C6_FILIAL "
cQuery	+= "		      AND ZZJ_A_PED   = SC6.C6_NUM "
cQuery	+= "		      AND ZZJ_A_ITPE  = SC6.C6_ITEM "
cQuery	+= "		      AND ZZJ_A_PRPE  = SC6.C6_PRODUTO "
cQuery	+= "		      AND D_E_L_E_T_  = ' ' "
cQuery	+= "     ) AS QTD_PLAN, "

cQuery	+= "     ( SC6.C6_A_QTDPA "
cQuery	+= "           - "
cQuery	+= "       ( "
cQuery	+= "         SELECT "
cQuery	+= "             SUM(ZZJ_A_QTPA) "
cQuery	+= "         FROM " + RetSQLName("ZZJ")
cQuery	+= "         WHERE "
cQuery	+= "             ZZJ_FILIAL  = SC6.C6_FILIAL "
cQuery	+= "         AND ZZJ_A_PED   = SC6.C6_NUM "
cQuery	+= "         AND ZZJ_A_ITPE  = SC6.C6_ITEM "
cQuery	+= "         AND ZZJ_A_PRPE  = SC6.C6_PRODUTO "
cQuery	+= "         AND D_E_L_E_T_  = ' ' "
cQuery	+= "       ) "
cQuery	+= "     ) AS QTD_A_PLAN, "

cQuery	+= "     ZZC.ZZC_A_OE, ZZC.ZZC_A_TRAN, SA4.A4_NREDUZ, (ZZC.ZZC_A_DTCA || ' ' || ZZC.ZZC_A_HRIN) AS ZZC_A_DTCA, ZZC.ZZC_A_DTEN, "
cQuery	+= "     ZZJ.ZZJ_A_QTPA, ZZJ.ZZJ_A_QTD, "
cQuery	+= "     SF2.F2_DOC, SF2.F2_SERIE, (SF2.F2_EMISSAO || ' ' || SF2.F2_HORA) AS F2_EMISSAO, "
cQuery	+= "     ZZC.ZZC_A_DTCA AS PDTCA, SF2.F2_EMISSAO AS REMISSAO, "
cQuery	+= "     '' AS POSICAO"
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

cQuery	+= "     LEFT JOIN " + RetSQLName("ZZJ") + " ZZJ ON "
cQuery	+= "           ZZJ.ZZJ_FILIAL  = SC6.C6_FILIAL "
cQuery	+= "       AND ZZJ.ZZJ_A_PED   = SC6.C6_NUM "
cQuery	+= "       AND ZZJ.ZZJ_A_ITPE  = SC6.C6_ITEM "
cQuery	+= "       AND ZZJ.ZZJ_A_PRPE  = SC6.C6_PRODUTO "
cQuery	+= "       AND ZZJ.D_E_L_E_T_  = ' '

cQuery	+= "     LEFT JOIN " + RetSQLName("ZZC") + " ZZC ON "
cQuery	+= "           ZZC.ZZC_FILORI  = ZZJ.ZZJ_FILIAL "
cQuery	+= "       AND ZZC.ZZC_A_OE    = ZZJ.ZZJ_A_OE "
cQuery	+= "       AND ZZC.D_E_L_E_T_  = ' '

cQuery	+= "     LEFT JOIN " + RetSQLName("SA4") + " SA4 ON "
cQuery	+= "           SA4.A4_FILIAL   = '" + xFilial("SA4") + "'"
cQuery	+= "       AND SA4.A4_COD      = ZZC.ZZC_A_TRAN "
cQuery	+= "       AND SA4.D_E_L_E_T_  = ' ' "

cQuery	+= "     LEFT JOIN " + RetSQLName("ACY") + " ACY ON "
cQuery	+= "           ACY.ACY_FILIAL   = '" + xFilial("ACY") + "'"
cQuery	+= "       AND ACY.ACY_GRPVEN   = SA1.A1_GRPCLI "
cQuery	+= "       AND ACY.D_E_L_E_T_   = ' ' "

cQuery	+= "     LEFT JOIN " + RetSQLName("SF2") + " SF2 ON "
cQuery	+= "           SF2.F2_FILIAL   = ZZJ.ZZJ_FILIAL"
cQuery	+= "       AND SF2.F2_DOC      = ZZJ.ZZJ_A_NF "
cQuery	+= "       AND SF2.F2_SERIE    = ZZJ.ZZJ_A_SER "
cQuery	+= "       AND SF2.D_E_L_E_T_   = ' ' "

cQuery	+= " WHERE "
cQuery	+= "     SC5.C5_FILIAL  >= '" + MV_PAR11 + "'"
cQuery	+= " AND SC5.C5_FILIAL  <= '" + MV_PAR12 + "'"
cQuery	+= " AND SC5.C5_NUM     >= '" + MV_PAR01 + "'"
cQuery	+= " AND SC5.C5_NUM     <= '" + MV_PAR02 + "'"
cQuery	+= " AND SC5.C5_CLIENTE >= '" + MV_PAR03 + "'"
cQuery	+= " AND SC5.C5_CLIENTE <= '" + MV_PAR04 + "'"
cQuery	+= " AND ZZC.ZZC_A_TRAN >= '" + MV_PAR05 + "'"
cQuery	+= " AND ZZC.ZZC_A_TRAN <= '" + MV_PAR06 + "'"
cQuery	+= " AND SC6.C6_PRODUTO >= '" + MV_PAR07 + "'"
cQuery	+= " AND SC6.C6_PRODUTO <= '" + MV_PAR08 + "'"
cQuery	+= " AND SC5.C5_EMISSAO >= '" + DTOS( MV_PAR09 ) + "'"
cQuery	+= " AND SC5.C5_EMISSAO <= '" + DTOS( MV_PAR10 ) + "'"
cQuery	+= " AND B1.B1_TIPO      = 'PA'"

//Andre (MRC) 15/02/17
//	Chamado..: 360714
//	Descric..: Adicionado condição de filtro por cliente
cQuery	+= " AND SC6.C6_BLQ     != 'R'"

cQuery	+= " AND SC5.D_E_L_E_T_  = ' '"

cQuery	+= " ORDER BY "
cQuery	+= "     SC5.C5_NUM, SC5.C5_EMISSAO, SC5.C5_CLIENTE, SC5.C5_LOJACLI, SC6.C6_ITEM, SC6.C6_PRODUTO, ZZC.ZZC_A_OE "
cQuery	:= ChangeQuery( cQuery )

MemoWrite("ALUFATC0.SQL", cQuery )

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

	cPedido		:= cQueryTMP->C5_NUM
	cItem		:= cQueryTMP->C6_ITEM
	cProduto	:= cQueryTMP->C6_PRODUTO
	_lFirsLine	:= .T.

	While !EOF() .AND. cQueryTMP->C6_NUM == cPedido .AND. cQueryTMP->C6_ITEM == cItem

		If _lFirsLine
			oSecao:Cell("C5_NUM"		):Show()
			oSecao:Cell("C5_EMISSAO"	):Show()
			oSecao:Cell("C5_CRWTIPO"	):Show()
			oSecao:Cell("C5_CLIENTE"	):Show()
			oSecao:Cell("C5_LOJACLI"	):Show()
			oSecao:Cell("A1_NREDUZ"		):Show()
			oSecao:Cell("A1_GRPCLI"		):Show()
			oSecao:Cell("ACY_DESCRI"	):Show()
			oSecao:Cell("C5_CLIENT"		):Show()
			oSecao:Cell("C5_LOJAENT"	):Show()
			oSecao:Cell("C6_ITEM"		):Show()
			oSecao:Cell("C6_PRODUTO"	):Show()
			oSecao:Cell("C6_DESCRI"		):Show()
			oSecao:Cell("C6_A_QTDPA"	):Show()
			oSecao:Cell("C6_QTDVEN"		):Show()
			oSecao:Cell("C6_QTDENT"		):Show()
			oSecao:Cell("C6_SALDO"		):Show()
			oSecao:Cell("QTD_PLAN"		):Show()
			oSecao:Cell("QTD_A_PLAN"	):Show()
			oSecao:Cell("ZZC_A_OE"		):Show()
			oSecao:Cell("ZZC_A_TRAN"	):Show()
			oSecao:Cell("A4_NREDUZ"		):Show()
			oSecao:Cell("ZZC_A_DTCA"	):Show()
			oSecao:Cell("ZZC_A_DTEN"	):Show()
			oSecao:Cell("ZZJ_A_QTPA"	):Show()
			oSecao:Cell("ZZJ_A_QTD"		):Show()
			oSecao:Cell("F2_DOC"		):Show()
			oSecao:Cell("F2_SERIE"		):Show()
			oSecao:Cell("F2_EMISSAO"	):Show()
			oSecao:Cell("POSICAO"		):Show()

			_lFirsLine := .F.

			oSecao:PrintLine()
		Else
			oSecao:Cell("C5_NUM"		):Hide()
			oSecao:Cell("C5_EMISSAO"	):Hide()
			oSecao:Cell("C5_CRWTIPO"	):Hide()
			oSecao:Cell("C5_CLIENTE"	):Hide()
			oSecao:Cell("C5_LOJACLI"	):Hide()
			oSecao:Cell("A1_NREDUZ"		):Hide()
			oSecao:Cell("A1_GRPCLI"		):Hide()
			oSecao:Cell("ACY_DESCRI"	):Hide()
			oSecao:Cell("C5_CLIENT"		):Hide()
			oSecao:Cell("C5_LOJAENT"	):Hide()
			oSecao:Cell("C6_ITEM"		):Hide()
			oSecao:Cell("C6_PRODUTO"	):Hide()
			oSecao:Cell("C6_DESCRI"		):Hide()
			oSecao:Cell("C6_A_QTDPA"	):Hide()
			oSecao:Cell("C6_QTDVEN"		):Hide()
			oSecao:Cell("C6_QTDENT"		):Hide()
			oSecao:Cell("C6_SALDO"		):Hide()
			oSecao:Cell("QTD_PLAN"		):Hide()
			oSecao:Cell("QTD_A_PLAN"	):Hide()
			oSecao:Cell("ZZC_A_OE"		):Show()
			oSecao:Cell("ZZC_A_TRAN"	):Show()
			oSecao:Cell("A4_NREDUZ"		):Show()
			oSecao:Cell("ZZC_A_DTCA"	):Show()
			oSecao:Cell("ZZC_A_DTEN"	):Show()
			oSecao:Cell("ZZJ_A_QTPA"	):Show()
			oSecao:Cell("ZZJ_A_QTD"		):Show()
			oSecao:Cell("F2_DOC"		):Show()
			oSecao:Cell("F2_SERIE"		):Show()
			oSecao:Cell("F2_EMISSAO"	):Show()
			oSecao:Cell("POSICAO"		):Show()
			oSecao:PrintLine()
		Endif

		dbSelectArea("cQueryTMP")
		dbSkip()

	Enddo

	dbSelectArea("cQueryTMP")

Enddo

oSecao:SetPageBreak()

dbSelectArea("cQueryTMP")
dbCloseArea()

Return Nil