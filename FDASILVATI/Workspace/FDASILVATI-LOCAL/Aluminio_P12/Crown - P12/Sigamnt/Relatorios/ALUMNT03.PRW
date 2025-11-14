#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

// ##########################################################################################
// Projeto:
// Modulo : SIGACOM
// Fonte  : ALUMNT03
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 03/08/17 | Andre (MRC)       | Relatório - Detalhe da Ordem de Serviço    | 356281
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function ALUMNT03()

Private oReport		:= Nil
Private oSection	:= Nil
Private cPerg		:= "ALUMNT03"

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
// Projeto:
// Modulo : SIGACOM
// Fonte  : ReportDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 03/08/17 | Andre (MRC)       |                                            | 356281
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function ReportDef()

LOCAL oReport
LOCAL oSection
LOCAL oCell
LOCAL lLineBreak    := .T.

oReport := TReport():New("ALUCOM73", "Relatório Ordem Serviço", cPerg, { |oReport| PrintReport( oReport ) }, "Relatório Ordem Serviço")
oReport:SetLandscape( .T. )

oSection := TRSection():New( oReport, "Relatório Ordem Serviço", {"TBLMnt"} )

TRCell():New( oSection, "TJ_FILIAL"		, "TBLMnt", RetTitle("TJ_FILIAL"	)	, PesqPict("STJ", "TJ_FILIAL"	)	, TamSX3("TJ_FILIAL"	)[1], /*lPixel*/, {|| TBLMnt->TJ_FILIAL 								}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "TJ_TERMINO"	, "TBLMnt", RetTitle("TJ_TERMINO"	)	, PesqPict("STJ", "TJ_TERMINO"	)	, TamSX3("TJ_TERMINO"	)[1], /*lPixel*/, {|| NGRetSX3Box("TJ_TERMINO", TBLMnt->TJ_TERMINO )	}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "TJ_ORDEM"		, "TBLMnt", RetTitle("TJ_ORDEM"		)	, PesqPict("STJ", "TJ_ORDEM"	)	, TamSX3("TJ_ORDEM"		)[1], /*lPixel*/, {|| TBLMnt->TJ_ORDEM 									}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "TJ_PLANO"   	, "TBLMnt", RetTitle("TJ_PLANO"		)	, PesqPict("STJ", "TJ_PLANO"	)	, TamSX3("TJ_PLANO"		)[1], /*lPixel*/, {|| TBLMnt->TJ_PLANO	 								}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "TJ_CODBEM"		, "TBLMnt", RetTitle("TJ_CODBEM"	)	, PesqPict("STJ", "TJ_CODBEM"	)	, TamSX3("TJ_CODBEM"	)[1], /*lPixel*/, {|| TBLMnt->TJ_CODBEM 								}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "T9_NOME"		, "TBLMnt", RetTitle("T9_NOME"		)	, PesqPict("STJ", "T9_NOME"		)	, TamSX3("T9_NOME"		)[1], /*lPixel*/, {|| TBLMnt->T9_NOME 									}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "TJ_SERVICO"	, "TBLMnt", RetTitle("TJ_SERVICO"	)	, PesqPict("STJ", "TJ_SERVICO"	)	, TamSX3("TJ_SERVICO"	)[1], /*lPixel*/, {|| TBLMnt->TJ_SERVICO 								}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "T4_NOME"		, "TBLMnt", RetTitle("T4_NOME"		)	, PesqPict("STJ", "T4_NOME"		)	, TamSX3("T4_NOME"		)[1], /*lPixel*/, {|| TBLMnt->T4_NOME 									}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "TJ_DTORIGI"	, "TBLMnt", RetTitle("TJ_DTORIGI"	)	, PesqPict("STJ", "TJ_DTORIGI"	)	, TamSX3("TJ_DTORIGI"	)[1], /*lPixel*/, {|| STOD( TBLMnt->TJ_DTORIGI )						}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "TJ_TIPO"		, "TBLMnt", RetTitle("TJ_TIPO"		)	, PesqPict("STJ", "TJ_TIPO"		)	, TamSX3("TJ_TIPO"		)[1], /*lPixel*/, {|| TBLMnt->TJ_TIPO									}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "TE_NOME"		, "TBLMnt", RetTitle("TE_NOME"		)	, PesqPict("STJ", "TE_NOME"		)	, TamSX3("TE_NOME"		)[1], /*lPixel*/, {|| TBLMnt->TE_NOME 									}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "TE_CARACTE"	, "TBLMnt", RetTitle("TE_CARACTE"	)	, PesqPict("STJ", "TE_CARACTE"	)	, TamSX3("TE_CARACTE"	)[1], /*lPixel*/, {|| NGRetSX3Box("TE_CARACTE", TBLMnt->TE_CARACTE )	}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "TJ_CODAREA"	, "TBLMnt", RetTitle("TJ_CODAREA"	)	, PesqPict("STJ", "TJ_CODAREA"	)	, TamSX3("TJ_CODAREA"	)[1], /*lPixel*/, {|| TBLMnt->TJ_CODAREA								}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "TJ_CCUSTO"		, "TBLMnt", RetTitle("TJ_CCUSTO"	)	, PesqPict("STJ", "TJ_CCUSTO"	)	, TamSX3("TJ_CCUSTO"	)[1], /*lPixel*/, {|| TBLMnt->TJ_CCUSTO									}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "TJ_SITUACA"	, "TBLMnt", RetTitle("TJ_SITUACA"	)	, PesqPict("STJ", "TJ_SITUACA"	)	, TamSX3("TJ_SITUACA"	)[1], /*lPixel*/, {|| NGRetSX3Box("TJ_SITUACA", TBLMnt->TJ_SITUACA )	}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "TJ_OBSERVA"	, "TBLMnt", RetTitle("TJ_OBSERVA"	)	, PesqPict("STJ", "TJ_OBSERVA"	)	, TamSX3("TJ_OBSERVA"	)[1], /*lPixel*/, {|| TBLMnt->TJ_OBSERVA								}, /*cAlign*/, lLineBreak )
TRCell():New( oSection, "TJ_TIPOOS"		, "TBLMnt", RetTitle("TJ_TIPOOS"	)	, PesqPict("STJ", "TJ_TIPOOS"	)	, TamSX3("TJ_TIPOOS"	)[1], /*lPixel*/, {|| NGRetSX3Box("TJ_TIPOOS", TBLMnt->TJ_TIPOOS )		}, /*cAlign*/, lLineBreak )

oReport:Section(1):SetUseQuery( .F. )

Pergunte(oReport:uParam, .F.)

Return(oReport)



// ##########################################################################################
// Projeto:
// Modulo : SIGACOM
// Fonte  : PrintReport
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 03/08/17 | Andre (MRC)       | Definição dos dados e impressão            | 356281
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function PrintReport( oReport )

LOCAL cQuery	:= ""
LOCAL aConfSched:= IIf(isBlind(), FWSchPrintCFG(), {} )
LOCAL nSection  := IIf(isBlind(), aConfSched[4], oReport:Section(1):GetOrder() )
LOCAL oSecao	:= oReport:Section( nSection )

If SELECT("TBLMnt") > 0
	dbSelectArea("TBLMnt")
	dbCloseArea()
EndIf

cQuery := ""
cQuery += " SELECT "
cQuery += "     STJ.TJ_FILIAL, "
cQuery += "     STJ.TJ_TERMINO, "
cQuery += "     STJ.TJ_ORDEM, "
cQuery += "     STJ.TJ_PLANO, "
cQuery += "     STJ.TJ_CODBEM,"
cQuery += "     TRIM( ST9.T9_NOME ) T9_NOME,"
cQuery += "     STJ.TJ_SERVICO, "
cQuery += "     TRIM( ST4.T4_NOME ) T4_NOME,"
cQuery += "     STJ.TJ_DTORIGI, "
cQuery += "     STJ.TJ_TIPO, "
cQuery += "     TRIM( STE.TE_NOME ) TE_NOME, "
cQuery += "     STE.TE_CARACTE, "
cQuery += "     STJ.TJ_CODAREA, "
cQuery += "     STJ.TJ_CCUSTO, "
cQuery += "     STJ.TJ_SITUACA, "
cQuery += "     TRIM( UTL_RAW.CAST_TO_VARCHAR2( DBMS_LOB.SUBSTR( STJ.TJ_OBSERVA,2000 ) ) ) TJ_OBSERVA, "
cQuery += "     STJ.TJ_TIPOOS "

cQuery += " FROM " + RetSQLName("STJ") + " STJ "
cQuery += "     LEFT JOIN " + RetSQLName("ST9") + " ST9 ON "
cQuery += "         ST9.T9_FILIAL  = STJ.TJ_FILIAL "
cQuery += "     AND ST9.T9_CODBEM  = STJ.TJ_CODBEM "
cQuery += "     AND ST9.D_E_L_E_T_ = ' ' "

cQuery += "     LEFT JOIN " + RetSQLName("ST4") + " ST4 ON "
cQuery += "         ST4.T4_FILIAL  = STJ.TJ_FILIAL "
cQuery += "     AND ST4.T4_SERVICO = STJ.TJ_SERVICO "
cQuery += "     AND ST4.D_E_L_E_T_ = ' ' "

cQuery += "     LEFT JOIN " + RetSQLName("STE") + " STE ON "
cQuery += "         STE.TE_FILIAL  = STJ.TJ_FILIAL "
cQuery += "     AND STE.TE_TIPOMAN = STJ.TJ_TIPO "
cQuery += "     AND STE.D_E_L_E_T_ = ' ' "

cQuery += " WHERE "
cQuery += "     STJ.TJ_FILIAL   = '" + xFilial("STJ") + "' "
cQuery += " AND STJ.TJ_ORDEM   >= '" + MV_PAR01 + "' "
cQuery += " AND STJ.TJ_ORDEM   <= '" + MV_PAR02 + "' "
cQuery += " AND STJ.TJ_CODBEM  >= '" + MV_PAR03 + "' "
cQuery += " AND STJ.TJ_CODBEM  <= '" + MV_PAR04 + "' "

If MV_PAR05 = 1
	cQuery += " AND STJ.TJ_SITUACA  = 'C' "
ElseIf MV_PAR05 = 2
	cQuery += " AND STJ.TJ_SITUACA  = 'L' "
ElseIf MV_PAR05 = 3
	cQuery += " AND STJ.TJ_SITUACA  = 'P' "
Endif

cQuery += " AND STJ.TJ_DTORIGI >= '" + DTOS( MV_PAR06 ) + "' "
cQuery += " AND STJ.TJ_DTORIGI <= '" + DTOS( MV_PAR07 ) + "' "
cQuery += " AND STJ.D_E_L_E_T_  = ' ' "

cQuery += " ORDER BY "
cQuery += "     STJ.TJ_FILIAL, STJ.TJ_ORDEM, STJ.TJ_DTORIGI "

cQuery := ChangeQuery( cQuery )

MemoWrite("\SYSTEM\QUERY\ALUMNT03.SQL", cQuery )

dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "TBLMnt", .F., .F. )

dbSelectArea("TBLMnt")
dbGoTop()

oSecao:SetHeaderPage()
oSecao:Init()

While !oReport:Cancel() .AND. !EOF()

	oSecao:Cell("TJ_FILIAL"	):Show()
	oSecao:Cell("TJ_TERMINO"):Show()
	oSecao:Cell("TJ_ORDEM"	):Show()
	oSecao:Cell("TJ_PLANO"	):Show()
	oSecao:Cell("TJ_CODBEM"	):Show()
	oSecao:Cell("T9_NOME"	):Show()
	oSecao:Cell("TJ_SERVICO"):Show()
	oSecao:Cell("T4_NOME"	):Show()
	oSecao:Cell("TJ_DTORIGI"):Show()
	oSecao:Cell("TJ_TIPO"	):Show()
	oSecao:Cell("TE_NOME"	):Show()
	oSecao:Cell("TE_CARACTE"):Show()
	oSecao:Cell("TJ_CODAREA"):Show()
	oSecao:Cell("TJ_CCUSTO"	):Show()
	oSecao:Cell("TJ_SITUACA"):Show()
	oSecao:Cell("TJ_OBSERVA"):Show()
	oSecao:Cell("TJ_TIPOOS"	):Show()

	oSecao:PrintLine()

	dbSelectArea("TBLMnt")
	dbSkip()

Enddo

oSecao:SetPageBreak()

Return Nil