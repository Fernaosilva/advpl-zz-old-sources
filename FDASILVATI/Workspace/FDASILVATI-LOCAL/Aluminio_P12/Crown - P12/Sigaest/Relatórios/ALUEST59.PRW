#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : ALUEST59
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Relatório - Processo de Devolução          | 358797
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function ALUEST59()

Private oReport		:= Nil
Private oSection	:= Nil
Private cPerg		:= "ALUEST59"

If FindFunction("TRepInUse") .And. TRepInUse()
	//INTERFACE DE IMPRESSAO
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	Alert("Utilizar Relatório Personalizado")
    //Return U_FinXR350R3() // Executa versão anterior do fonte
Endif

Return Nil



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : ReportDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Definição da estrutura do relatório        | 358797
// ---------+-------------------+--------------------------------------------+---------------
// 31/05/17 | Andre (MRC)       | Ajustado condição para impressao do Nr. RAC| 364345
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function ReportDef()

LOCAL oReport
LOCAL oSection
LOCAL oCell
LOCAL lLineBreak    := .T.

oReport := TReport():New("ALUEST59", "Relatório de Devolução", cPerg, { |oReport| PrintReport( oReport ) }, "Impressão Relatório de Devolução")
oReport:SetLandscape(.T.)

oSection := TRSection():New( oReport, "Processo de Devolução", {"cQueryTMP"} )
TRCell():New( oSection, "ZA4_STATUS"	, "cQueryTMP", "Status"			, "@!"					, TamSX3("ZA4_STATUS")[1]	, /*lPixel*/, {|| NGRetSX3Box("ZA4_STATUS", cQueryTMP->ZA4_STATUS ) }											, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_CODIGO"	, "cQueryTMP", "Processo"		, "@!"					, TamSX3("ZA4_CODIGO")[1]	, /*lPixel*/, {|| cQueryTMP->ZA4_CODIGO }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_EMISSA"	, "cQueryTMP", "Emissao"		, "99/99/99"			, TamSX3("ZA4_EMISSA")[1]	, /*lPixel*/, {|| STOD( cQueryTMP->ZA4_EMISSA ) }																, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_CODCLI"	, "cQueryTMP", "Cliente"		, "@!"					, TamSX3("ZA4_CODCLI")[1]	, /*lPixel*/, {|| cQueryTMP->ZA4_CODCLI }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_LOJCLI"	, "cQueryTMP", "Loja"			, "@!"					, TamSX3("ZA4_LOJCLI")[1]	, /*lPixel*/, {|| cQueryTMP->ZA4_LOJCLI }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_NOMCLI"	, "cQueryTMP", "Nome"			, "@!"					, TamSX3("ZA4_NOMCLI")[1]	, /*lPixel*/, {|| cQueryTMP->ZA4_NOMCLI }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_CODSET"	, "cQueryTMP", "Setor"			, "@!"					, TamSX3("ZA4_CODSET")[1]	, /*lPixel*/, {|| cQueryTMP->ZA4_CODSET }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_DSCSET"	, "cQueryTMP", "Descrição"		, "@!"					, TamSX3("ZA4_DSCSET")[1]	, /*lPixel*/, {|| cQueryTMP->ZA4_DSCSET }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_CODINC"	, "cQueryTMP", "Incidente"		, "@!"					, TamSX3("ZA4_CODINC")[1]	, /*lPixel*/, {|| cQueryTMP->ZA4_CODINC }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_DSCINC"	, "cQueryTMP", "Descrição"		, "@!"					, TamSX3("ZA4_DSCINC")[1]	, /*lPixel*/, {|| cQueryTMP->ZA4_DSCINC }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_TIPO"		, "cQueryTMP", "Tipo"			, "@!"					, 30						, /*lPixel*/, {|| NGRetSX3Box("ZA4_TIPO", cQueryTMP->ZA4_TIPO ) }												, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_MESREF"	, "cQueryTMP", "Mês Referencia"	, "@!"					, 30						, /*lPixel*/, {|| NGRetSX3Box("ZA4_MESREF", cQueryTMP->ZA4_MESREF ) }											, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_APUDE"		, "cQueryTMP", "Apuração De?"	, "99/99/99"			, TamSX3("ZA4_APUDE")[1]	, /*lPixel*/, {|| STOD( cQueryTMP->ZA4_APUDE ) }																, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_APUATE"	, "cQueryTMP", "Apuração Ate?"	, "99/99/99"			, TamSX3("ZA4_APUATE")[1]	, /*lPixel*/, {|| STOD( cQueryTMP->ZA4_APUATE ) }																, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_CODDEV"	, "cQueryTMP", "Cod. Devolução"	, "@!"					, TamSX3("ZA4_CODDEV")[1]	, /*lPixel*/, {|| cQueryTMP->ZA4_CODDEV }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_DSCDEV"	, "cQueryTMP", "Descrição"		, "@!"					, TamSX3("ZA4_DSCDEV")[1]	, /*lPixel*/, {|| cQueryTMP->ZA4_DSCDEV }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_NUMRAC"	, "cQueryTMP", "Nr. RAC"		, "@E 999999"			, TamSX3("ZA4_NUMRAC")[1]	, /*lPixel*/, {|| cQueryTMP->ZA4_NUMRAC }																		, /*cAlign*/, lLineBreak )

//Chamado : 364345
//Data    : 31/05/17
TRCell():New( oSection, "ZA4_NRAC"		, "cQueryTMP", "RAC Compl."		, ""					, TamSX3("ZA4_NRAC")[1]		, /*lPixel*/, {|| cQueryTMP->ZA4_NRAC }																			, /*cAlign*/, lLineBreak )

TRCell():New( oSection, "ZA4_USER"		, "cQueryTMP", "Usuário"		, "@!"					, TamSX3("ZA4_USER")[1]		, /*lPixel*/, {|| cQueryTMP->ZA4_USER }																			, /*cAlign*/, lLineBreak )

TRCell():New( oSection, "ZA5_ITEM"		, "cQueryTMP", "Item"			, "@!"					, TamSX3("ZA5_ITEM")[1]		, /*lPixel*/, {|| cQueryTMP->ZA5_ITEM  }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA5_CODPRO"	, "cQueryTMP", "Produto"		, "@!"					, TamSX3("ZA5_CODPRO")[1]	, /*lPixel*/, {|| cQueryTMP->ZA5_CODPRO }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA5_DSCPRO"	, "cQueryTMP", "Descrição"		, "@!"					, TamSX3("ZA5_DSCPRO")[1]	, /*lPixel*/, {|| cQueryTMP->ZA5_DSCPRO }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA5_QUANT"		, "cQueryTMP", "Quantidade"		, "@E 999,999,999.9999"	, TamSX3("ZA5_QUANT")[1]	, /*lPixel*/, {|| STR( cQueryTMP->ZA5_QUANT ) }																	, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA5_PRCUNI"	, "cQueryTMP", "Prc. Unitário"	, "@E 999,999,999.9999"	, TamSX3("ZA5_PRCUNI")[1]	, /*lPixel*/, {|| STR( cQueryTMP->ZA5_PRCUNI ) }																, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA5_TOTAL"		, "cQueryTMP", "Vlr. Total"		, "@E 999,999,999.9999"	, TamSX3("ZA5_TOTAL")[1]	, /*lPixel*/, {|| STR( cQueryTMP->ZA5_TOTAL ) }																	, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA5_PESUNI"	, "cQueryTMP", "Peso Unitário"	, "@E 999,999,999.9999"	, TamSX3("ZA5_PESUNI")[1]	, /*lPixel*/, {|| STR( cQueryTMP->ZA5_PESUNI ) }																, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA5_PESTOT"	, "cQueryTMP", "Peso Total"		, "@E 999.999.999,9999"	, TamSX3("ZA5_PESTOT")[1]	, /*lPixel*/, {|| STR( cQueryTMP->ZA5_PESTOT ) }																, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA5_PROMO"		, "cQueryTMP", "Promoção ?"		, "@!"					, TamSX3("ZA5_PROMO")[1]	, /*lPixel*/, {|| NGRetSX3Box("ZA5_PROMO", cQueryTMP->ZA5_PROMO ) }												, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA5_NFREF"		, "cQueryTMP", "Nt.Fiscal Ref."	, "@!"					, TamSX3("ZA5_NFREF")[1]	, /*lPixel*/, {|| cQueryTMP->ZA5_NFREF }																		, /*cAlign*/, lLineBreak )

TRCell():New( oSection, "ZA6_DIPOSI"	, "cQueryTMP", "Disposicao"		, "@!"					, TamSX3("ZA6_DIPOSI")[1]	, /*lPixel*/, {|| NGRetSX3Box("ZA6_DIPOSI", cQueryTMP->ZA6_DIPOSI )  }											, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA6_CTRC"		, "cQueryTMP", "NF CTRC"		, "@!"					, TamSX3("ZA6_CTRC")[1]		, /*lPixel*/, {|| cQueryTMP->ZA6_CTRC }																			, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA6_SCTRC"		, "cQueryTMP", "Serie"			, "@!"					, TamSX3("ZA6_SCTRC")[1]	, /*lPixel*/, {|| cQueryTMP->ZA6_SCTRC }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA6_FCTRC"		, "cQueryTMP", "Transp. CTRC"	, "@!"					, TamSX3("ZA6_FCTRC")[1]	, /*lPixel*/, {|| cQueryTMP->ZA6_FCTRC  }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA6_LFCTRC"	, "cQueryTMP", "Loja"			, "@!"					, TamSX3("ZA6_LFCTRC")[1]	, /*lPixel*/, {|| cQueryTMP->ZA6_LFCTRC }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA6_MOTORI"	, "cQueryTMP", "Motorista"		, "@!"					, TamSX3("ZA6_MOTORI")[1]	, /*lPixel*/, {|| cQueryTMP->ZA6_MOTORI }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA6_PLCAVA"	, "cQueryTMP", "Pl Cavalo"		, "@!"					, TamSX3("ZA6_PLCAVA")[1]	, /*lPixel*/, {|| cQueryTMP->ZA6_PLCAVA }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA6_PLCARR"	, "cQueryTMP", "Pl Carreta"		, "@!"					, TamSX3("ZA6_PLCARR")[1]	, /*lPixel*/, {|| cQueryTMP->ZA6_PLCARR }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA6_TPVOLU"	, "cQueryTMP", "Tp. Volume"		, "@!"					, TamSX3("ZA6_TPVOLU")[1]	, /*lPixel*/, {|| GetAdvFVal("SX5", "X5_DESCRI", cQueryTMP->ZA4_FILIAL + "ZE" + cQueryTMP->ZA6_TPVOLU, 1, "" ) }, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA6_VOLUM"		, "cQueryTMP", "Volume"			, "@!"					, TamSX3("ZA6_VOLUM")[1]	, /*lPixel*/, {|| STR( cQueryTMP->ZA6_VOLUM ) }																	, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA6_NFABAT"	, "cQueryTMP", "NF Abatimento"	, "@!"					, TamSX3("ZA6_NFABAT")[1]	, /*lPixel*/, {|| cQueryTMP->ZA6_NFABAT }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA6_SNFABA"	, "cQueryTMP", "Serie"			, "@!"					, TamSX3("ZA6_SNFABA")[1]	, /*lPixel*/, {|| cQueryTMP->ZA6_SNFABA }																		, /*cAlign*/, lLineBreak )

//Chamado : 364345
//Data    : 31/05/17
//TRCell():New( oSection, "ZA6_NFCLIE"	, "cQueryTMP", "NF Cliente"		, "@!"					, TamSX3("ZA6_NFCLIE")[1]	, /*lPixel*/, {|| cQueryTMP->ZA6_NFCLIE }																		, /*cAlign*/, lLineBreak )
//TRCell():New( oSection, "ZA6_SNFCLI"	, "cQueryTMP", "Serie"			, "@!"					, TamSX3("ZA6_SNFCLI")[1]	, /*lPixel*/, {|| cQueryTMP->ZA6_SNFCLI }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZB8_NFCLIE"	, "cQueryTMP", "NF Cliente"		, "@!"					, TamSX3("ZB8_NFCLIE")[1]	, /*lPixel*/, {|| cQueryTMP->ZB8_NFCLIE }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZB8_SNFCLI"	, "cQueryTMP", "Serie"			, "@!"					, TamSX3("ZB8_SNFCLI")[1]	, /*lPixel*/, {|| cQueryTMP->ZB8_SNFCLI }																		, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "ZA4_OBSINC"	, "cQueryTMP", "Observacao"		, "@!"					, TamSX3("ZA4_OBSINC")[1]	, /*lPixel*/, {|| cQueryTMP->ZA4_OBSINC }																		, /*cAlign*/, lLineBreak )

oReport:Section(1):SetUseQuery(.F.) // Novo compomente tReport para adcionar campos de usuario no relatorio qdo utiliza query

Pergunte(oReport:uParam, .F.)

Return(oReport)



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : PrintReport
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Definição dos dados e impressão            | 358797
// ---------+-------------------+--------------------------------------------+---------------
// 31/05/17 | Andre (MRC)       | Ajustado condição para impressao do Nr. RAC| 364345
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function PrintReport( oReport )

LOCAL cQuery	:= ""
LOCAL aConfSched:= IIf(isBlind(), FWSchPrintCFG(),{})
LOCAL nSection  := IIf(isBlind(), aConfSched[4], oReport:Section(1):GetOrder())
LOCAL oSecao	:= oReport:Section( nSection )
LOCAL _lFirsLine	:= .T.

If SELECT("cQueryTMP") > 0
	dbSelectArea("cQueryTMP")
	dbCloseArea()
EndIf

cQuery	:= ""
cQuery	+= " SELECT "
cQuery	+= "     ZA4.ZA4_FILIAL, ZA4.ZA4_STATUS, ZA4.ZA4_CODIGO, ZA4.ZA4_EMISSA, ZA4.ZA4_CODCLI, ZA4.ZA4_LOJCLI, ZA4.ZA4_NOMCLI, "
cQuery	+= "     ZA4.ZA4_CODSET, ZA4.ZA4_DSCSET, ZA4.ZA4_CODINC, ZA4.ZA4_DSCINC, ZA4.ZA4_TIPO,   ZA4.ZA4_MESREF, "
cQuery	+= "     ZA4.ZA4_APUDE,  ZA4.ZA4_APUATE, ZA4.ZA4_CODDEV, ZA4.ZA4_DSCDEV, "
cQuery	+= "     ZA4.ZA4_NUMRAC, ZA4.ZA4_NRAC, ZA4.ZA4_USER, "
cQuery	+= "     TRIM( UTL_RAW.CAST_TO_VARCHAR2( DBMS_LOB.SUBSTR( ZA4.ZA4_OBSINC,2000 ) ) ) ZA4_OBSINC, "
cQuery	+= "     ZA5.ZA5_ITEM, ZA5.ZA5_CODPRO, ZA5.ZA5_DSCPRO, ZA5.ZA5_QUANT, ZA5.ZA5_PRCUNI, ZA5.ZA5_TOTAL, "
cQuery	+= "     ZA5.ZA5_PESUNI, ZA5.ZA5_PESTOT, ZA5.ZA5_PROMO, ZA5.ZA5_NFREF, "
cQuery	+= "     ZA6.ZA6_DIPOSI, ZA6.ZA6_CTRC, ZA6.ZA6_SCTRC, ZA6.ZA6_FCTRC, ZA6.ZA6_LFCTRC, ZA6.ZA6_MOTORI, "
cQuery	+= "     ZA6.ZA6_PLCAVA, ZA6.ZA6_PLCARR, ZA6.ZA6_TPVOLU, ZA6.ZA6_VOLUM, ZA6.ZA6_NFABAT, ZA6.ZA6_SNFABA, "
cQuery	+= "     ZB8.ZB8_NFCLIE, ZB8.ZB8_SNFCLI "
cQuery	+= " FROM " + RetSQLName("ZA4") + " ZA4, " + RetSQLName("ZA5") + " ZA5 "
cQuery	+= "   LEFT JOIN " + RetSQLName("ZA6") + " ZA6 ON "
cQuery	+= "      ZA6.ZA6_FILIAL  = ZA5.ZA5_FILIAL "
cQuery	+= "  AND ZA6.ZA6_CODIGO  = ZA5.ZA5_CODIGO "
cQuery	+= "  AND ZA6.D_E_L_E_T_  = ' ' "

cQuery	+= "   LEFT JOIN " + RetSQLName("ZB8") + " ZB8 ON "
cQuery	+= "      ZB8.ZB8_FILIAL  = ZA5.ZA5_FILIAL "
cQuery	+= "  AND ZB8.ZB8_CODIGO  = ZA5.ZA5_CODIGO "
cQuery	+= "  AND ZB8.D_E_L_E_T_  = ' ' "

cQuery	+= " WHERE "
cQuery	+= "     ZA4.ZA4_FILIAL  = '" + xFilial("ZA4") + "'"
cQuery	+= " AND ZA5.ZA5_FILIAL  = ZA4.ZA4_FILIAL "

cQuery	+= " AND ZA4.ZA4_CODIGO >= '" + MV_PAR01 + "'"
cQuery	+= " AND ZA4.ZA4_CODIGO <= '" + MV_PAR02 + "'"

cQuery	+= " AND ZA4.ZA4_EMISSA >= '" + DTOS( MV_PAR03 ) + "'"
cQuery	+= " AND ZA4.ZA4_EMISSA <= '" + DTOS( MV_PAR04 ) + "'"

cQuery	+= " AND ZA5.ZA5_CODIGO  = ZA4.ZA4_CODIGO "
cQuery	+= " AND ZA4.D_E_L_E_T_  = ' ' "
cQuery	+= " AND ZA5.D_E_L_E_T_  = ' ' "
cQuery	+= " ORDER BY "
cQuery	+= "     ZA4.ZA4_CODIGO, ZA5.ZA5_ITEM "
cQuery	:= ChangeQuery( cQuery )

MemoWrite("\SYSTEM\QUERY\ALUEST59.SQL", cQuery )

dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "cQueryTMP", .F., .F. )

dbSelectArea("cQueryTMP")
dbGoTop()

oSecao:SetHeaderPage()
oSecao:Init()

While !oReport:Cancel() .AND. !EOF()

	oSecao:Cell("ZA4_STATUS"	):Show()
	oSecao:Cell("ZA4_CODIGO"	):Show()
	oSecao:Cell("ZA4_EMISSA"	):Show()
	oSecao:Cell("ZA4_CODCLI"	):Show()
	oSecao:Cell("ZA4_LOJCLI"	):Show()
	oSecao:Cell("ZA4_NOMCLI"	):Show()
	oSecao:Cell("ZA4_CODSET"	):Show()
	oSecao:Cell("ZA4_DSCSET"	):Show()
	oSecao:Cell("ZA4_CODINC"	):Show()
	oSecao:Cell("ZA4_DSCINC"	):Show()
	oSecao:Cell("ZA4_TIPO"		):Show()
	oSecao:Cell("ZA4_MESREF"	):Show()
	oSecao:Cell("ZA4_APUDE"		):Show()
	oSecao:Cell("ZA4_APUATE"	):Show()
	oSecao:Cell("ZA4_CODDEV"	):Show()
	oSecao:Cell("ZA4_DSCDEV"	):Show()
	oSecao:Cell("ZA4_NUMRAC"	):Show()

	//Chamado : 364345
	//Data    : 31/05/17
	oSecao:Cell("ZA4_NRAC"		):Show()

	oSecao:Cell("ZA4_USER"		):Show()

	oSecao:Cell("ZA5_ITEM"		):Show()
	oSecao:Cell("ZA5_CODPRO"	):Show()
	oSecao:Cell("ZA5_DSCPRO"	):Show()
	oSecao:Cell("ZA5_QUANT"		):Show()
	oSecao:Cell("ZA5_PRCUNI"	):Show()
	oSecao:Cell("ZA5_TOTAL"		):Show()
	oSecao:Cell("ZA5_PESUNI"	):Show()
	oSecao:Cell("ZA5_PESTOT"	):Show()
	oSecao:Cell("ZA5_PROMO"		):Show()
	oSecao:Cell("ZA5_NFREF"		):Show()

	oSecao:Cell("ZA6_DIPOSI"	):Show()
	oSecao:Cell("ZA6_CTRC"		):Show()
	oSecao:Cell("ZA6_SCTRC"		):Show()
	oSecao:Cell("ZA6_FCTRC"		):Show()
	oSecao:Cell("ZA6_LFCTRC"	):Show()
	oSecao:Cell("ZA6_MOTORI"	):Show()
	oSecao:Cell("ZA6_PLCAVA"	):Show()
	oSecao:Cell("ZA6_PLCARR"	):Show()
	oSecao:Cell("ZA6_TPVOLU"	):Show()
	oSecao:Cell("ZA6_VOLUM"		):Show()

	//Chamado : 364345
	//Data    : 31/05/17
	//oSecao:Cell("ZA6_NFCLIE"	):Show()
	//oSecao:Cell("ZA6_SNFCLI"	):Show()

	oSecao:Cell("ZA6_NFABAT"	):Show()
	oSecao:Cell("ZA6_SNFABA"	):Show()

	//Chamado : 364345
	//Data    : 31/05/17
	oSecao:Cell("ZB8_NFCLIE"	):Show()
	oSecao:Cell("ZB8_SNFCLI"	):Show()

	oSecao:Cell("ZA4_OBSINC"	):Show()

	oSecao:PrintLine()

	dbSelectArea("cQueryTMP")
	dbSkip()

Enddo

oSecao:SetPageBreak()

Return Nil