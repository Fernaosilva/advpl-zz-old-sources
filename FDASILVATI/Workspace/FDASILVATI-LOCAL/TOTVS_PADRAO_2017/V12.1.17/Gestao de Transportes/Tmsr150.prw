#INCLUDE "TMSR150.CH"
#include "protheus.ch"
#include "report.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMSR150   ³ Autor ³Rodolfo K. Rosseto     ³ Data ³09/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime ocorrencias de entrega por filial.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMSR150()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR150R3()
EndIf

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local oReport
Local oFilial
Local oOcorren
Local oTotFil
Local cAliasQry   := GetNextAlias()
Local cAliasTot   := GetNextAlias()

Pergunte("TMR150",.F.)

DEFINE REPORT oReport NAME "TMSR150" TITLE STR0016 DESCRIPTION STR0017 PARAMETER "TMR150" LANDSCAPE ACTION {|oReport| ReportPrint(oReport,cAliasQry,cAliasTot)}

	DEFINE SECTION oFilial OF oReport TITLE STR0024 TABLES "DUA"

		DEFINE CELL NAME "DUA_FILOCO" OF oFilial ALIAS "DUA"
		DEFINE CELL NAME "SIGLA" 		OF oFilial ALIAS "   " TITLE STR0025 SIZE 3 BLOCK { || Tabela("M1", (cAliasQry)->DUA_FILOCO, .F.) }
		
	DEFINE SECTION oOcorren OF oFilial TITLE STR0022 TABLES "DUA" TOTAL IN COLUMN
		
		DEFINE CELL NAME "DUA_CODOCO" OF oOcorren ALIAS "DUA"
		DEFINE CELL NAME "DT2_DESCRI" OF oOcorren ALIAS "DT2"
		DEFINE CELL NAME "QTDTOTAL"	OF oOcorren ALIAS "   " TITLE STR0018	SIZE 3 BLOCK { || (cAliasQry)->MES+(cAliasQry)->ANT }
		DEFINE CELL NAME "QTDMES" 		OF oOcorren ALIAS "   " TITLE STR0019	SIZE 3 BLOCK { || (cAliasQry)->MES }
		DEFINE CELL NAME "QTDANTER" 	OF oOcorren ALIAS "   " TITLE STR0020	SIZE 3 BLOCK { || (cAliasQry)->ANT }
		DEFINE CELL NAME "PERC" 		OF oOcorren ALIAS "   " TITLE STR0021	SIZE 3 BLOCK { || ( ((cAliasQry)->MES+(cAliasQry)->ANT)/ TMSR150Cnt((cAliasQry)->DUA_FILOCO)) * 100 }

		DEFINE FUNCTION FROM oOcorren:Cell("QTDTOTAL") 	FUNCTION SUM NO END REPORT
		DEFINE FUNCTION FROM oOcorren:Cell("QTDMES") 	FUNCTION SUM NO END REPORT
		DEFINE FUNCTION FROM oOcorren:Cell("QTDANTER") 	FUNCTION SUM NO END REPORT
		DEFINE FUNCTION FROM oOcorren:Cell("PERC") 		FUNCTION SUM NO END REPORT
		
	DEFINE SECTION oTotFil OF oFilial TITLE STR0023 TABLES "DUA" TOTAL TEXT STR0023 TOTAL IN COLUMN

		DEFINE CELL NAME "DUA_CODOCO" OF oTotFil ALIAS "DUA" BLOCK { || (cAliasTot)->DUA_CODOCO }
		DEFINE CELL NAME "DT2_DESCRI" OF oTotFil ALIAS "DT2" TITLE STR0026
		DEFINE CELL NAME "QTDTOTAL"	OF oTotFil ALIAS "   " TITLE STR0018 	SIZE 3 BLOCK { || (cAliasTot)->MES+(cAliasTot)->ANT }
		DEFINE CELL NAME "QTDMES" 		OF oTotFil ALIAS "   " TITLE STR0019	SIZE 3 BLOCK { || (cAliasTot)->MES }
		DEFINE CELL NAME "QTDANTER" 	OF oTotFil ALIAS "   " TITLE STR0020	SIZE 3 BLOCK { || (cAliasTot)->ANT }
		DEFINE CELL NAME "PERC" 		OF oTotFil ALIAS "   " TITLE STR0021	SIZE 3 BLOCK { || Round((((cAliasTot)->MES+(cAliasTot)->ANT) / TMSR150Cnt()) * 100,2) }
		
Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo Riera          ³ Data ³04.05.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport,cAliasQry,cAliasTot)

Local cSerTms   := StrZero(3,Len(DT2->DT2_SERTMS)) // Entrega
Local cFilOco   := ''
Local cIniRef   := StrZero(MV_PAR02,4) + StrZero(MV_PAR01,2)+ "01"
Local cFimRef   := StrZero(MV_PAR02,4) + StrZero(MV_PAR01,2)+ "31"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transforma parametros Range em expressao SQL                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MakeSqlExpr(oReport:uParam)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query do relatorio da secao Ocorrencias                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BEGIN REPORT QUERY oReport:Section(1)

	BeginSql Alias cAliasQry

	SELECT DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI, SUM(MES) MES, SUM(ANT) ANT
	FROM (
	SELECT DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI, COUNT(*) MES, 0 ANT
	
	FROM  %table:DUA% DUA
	
	JOIN  %table:DT2% DT2
	ON DT2_FILIAL = %xFilial:DT2%
	AND DT2_CODOCO = DUA_CODOCO
	AND DT2.%NotDel%
	
	JOIN  %table:DT6% DT6
	ON DT6_FILIAL = %xFilial:DT6%
	AND DT6_DATEMI BETWEEN %Exp:cIniRef% AND %Exp:cFimRef%
	AND DT6_FILDOC = DUA_FILDOC
	AND DT6_DOC = DUA_DOC
	AND DT6_SERIE = DUA_SERIE
	AND DT6.%NotDel%
	
	WHERE DUA_FILIAL = %xFilial:DUA%
		AND DUA_FILOCO BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
		AND DUA_SERTMS = %Exp:cSerTms%
		AND DUA.%NotDel%

	GROUP BY DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI
	
	UNION ALL
	SELECT DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI, 0 MES, COUNT(*) ANT
	
	FROM  %table:DUA% DUA
	
	JOIN  %table:DT2% DT2
	ON DT2_FILIAL = %xFilial:DT2%
	AND DT2_CODOCO = DUA_CODOCO
	AND DT2.%NotDel%
	
	JOIN  %table:DT6% DT6
	ON DT6_FILIAL = %xFilial:DT6%
	AND DT6_DATEMI < %Exp:cIniRef%
	AND DT6_FILDOC = DUA_FILDOC
	AND DT6_DOC = DUA_DOC
	AND DT6_SERIE = DUA_SERIE
	AND DT6.%NotDel%
	
	WHERE DUA_FILIAL = %xFilial:DUA%
		AND DUA_FILOCO BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
		AND DUA_SERTMS = %Exp:cSerTms%
		AND DUA.%NotDel%
	
	GROUP BY DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI ) QUERY
	GROUP BY DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI
	ORDER BY DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI
	
	EndSql

END REPORT QUERY oReport:Section(1)

BEGIN REPORT QUERY oReport:Section(1):Section(2)

	BeginSql Alias cAliasTot

	%noparser%
	
	SELECT DUA_FILIAL, DUA_CODOCO, DT2_DESCRI, SUM(MES) MES, SUM(ANT) ANT
	FROM (
	SELECT DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI, COUNT(*) MES, 0 ANT
	
	FROM  %table:DUA% DUA
	
	JOIN  %table:DT2% DT2
	ON DT2_FILIAL = %xFilial:DT2%
	AND DT2_CODOCO = DUA_CODOCO
	AND DT2.%NotDel%
	
	JOIN  %table:DT6% DT6
	ON DT6_FILIAL = %xFilial:DT6%
	AND DT6_DATEMI BETWEEN %Exp:cIniRef% AND %Exp:cFimRef%
	AND DT6_FILDOC = DUA_FILDOC
	AND DT6_DOC = DUA_DOC
	AND DT6_SERIE = DUA_SERIE
	AND DT6.%NotDel%
	
	WHERE DUA_FILIAL = %xFilial:DUA%
		AND DUA_FILOCO BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
		AND DUA_SERTMS = %Exp:cSerTms%
		AND DUA.%NotDel%

	GROUP BY DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI
	
	UNION ALL
	SELECT DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI, 0 MES, COUNT(*) ANT
	
	FROM  %table:DUA% DUA
	
	JOIN  %table:DT2% DT2
	ON DT2_FILIAL = %xFilial:DT2%
	AND DT2_CODOCO = DUA_CODOCO
	AND DT2.%NotDel%
	
	JOIN  %table:DT6% DT6
	ON DT6_FILIAL = %xFilial:DT6%
	AND DT6_DATEMI < %Exp:cIniRef%
	AND DT6_FILDOC = DUA_FILDOC
	AND DT6_DOC = DUA_DOC
	AND DT6_SERIE = DUA_SERIE
	AND DT6.%NotDel%
	
	WHERE DUA_FILIAL = %xFilial:DUA%
		AND DUA_FILOCO BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
		AND DUA_SERTMS = %Exp:cSerTms%
		AND DUA.%NotDel%
	
	GROUP BY DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI ) QUERY
	GROUP BY DUA_FILIAL, DUA_CODOCO, DT2_DESCRI
	ORDER BY DUA_FILIAL, DUA_CODOCO, DT2_DESCRI	
	
	EndSql

END REPORT QUERY oReport:Section(1):Section(2)

oReport:Section(1):Section(1):SetParentQuery()

oReport:SetMeter(DUA->(LastRec()))

dbSelectArea(cAliasQry)
If !(cAliasQry)->(Eof())
	While !oReport:Cancel() .And. !(cAliasQry)->(Eof())
		cFilOco := (cAliasQry)->DUA_FILOCO
	
		oReport:Section(1):Init()
		oReport:Section(1):PrintLine()
		oReport:Section(1):Finish()
	
		oReport:Section(1):Section(1):Init()
		While !oReport:Cancel() .And. !(cAliasQry)->(Eof()) .And. (cAliasQry)->DUA_FILOCO == cFilOco
			oReport:Section(1):Section(1):PrintLine()
			dbSelectArea(cAliasQry)
			dbSkip()
		EndDo
		oReport:Section(1):Section(1):Finish()
	
	EndDo
	
	oReport:Skipline(1)
	oReport:PrintText(STR0027,oReport:Row(),10) //"Resumo Geral por Ocorrencia"
	oReport:PrintText("_____________________________",oReport:Row(),10)
	oReport:Skipline(1)
	
	oReport:Section(1):Section(2):Init()
	While !oReport:Cancel() .And. !(cAliasTot)->(Eof())
		oReport:Section(1):Section(2):PrintLine()
		dbSelectArea(cAliasTot)
		dbSkip()
	EndDo
	oReport:Section(1):Section(2):Finish()
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMSR150Cnt³ Autor ³Rodolfo K. Rosseto     ³ Data ³09/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calculo das Quantidades por Filial e Total					     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Numerico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Filial da Ocorrencia                                ³±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMSR150Cnt(cFilOco)

Local cSerTms      := StrZero(3,Len(DT2->DT2_SERTMS)) // Entrega
Local nQtdFil      := 0
Local cAliasTotFil := GetNextAlias()
Local cWhere       := ''
Local cGroup       := ''
Local cOrder       := ''
Local cFimRef      := StrZero(MV_PAR02,4) + StrZero(MV_PAR01,2)+ "31"

Default cFilOco    := ''

cWhere := "%"
If !Empty(cFilOco)
	cWhere += "AND DUA_FILOCO = '" + cFilOco + "' "
Else
	cWhere += "AND DUA_FILOCO BETWEEN '" +mv_par03+ "'  AND '" + mv_par04 + "' "
EndIf
cWhere += "%"

cGroup := "%"
If !Empty(cFilOco)
	cGroup += " DUA_FILIAL, DUA_FILOCO "
Else
	cGroup += " DUA_FILIAL "
EndIf
cGroup += "%"

cOrder := "%"
If !Empty(cFilOco)
	cOrder += " DUA_FILIAL, DUA_FILOCO "
Else
	cOrder += " DUA_FILIAL "
EndIf
cOrder += "%"

BeginSql Alias cAliasTotFil

	SELECT MIN(DUA_FILOCO), COUNT(*) TOTFIL

	FROM %table:DUA% DUA

	JOIN %table:DT2% DT2
	ON DT2_FILIAL  = %xFilial:DT2%
	AND DT2_CODOCO = DUA_CODOCO
	AND DT2.%NotDel%

	JOIN %table:DT6% DT6
	ON DT6_FILIAL  = %xFilial:DT6%
	AND DT6_DATEMI <= %Exp:cFimRef%
	AND DT6_FILDOC = DUA_FILDOC
	AND DT6_DOC    = DUA_DOC
	AND DT6_SERIE  = DUA_SERIE
	AND DT6.%NotDel%

	WHERE DUA_FILIAL  = %xFilial:DUA%
		AND DUA_SERTMS = %Exp:cSerTms%
		AND DUA.%NotDel%
		%Exp:cWhere%

	GROUP BY %Exp:cGroup%
	ORDER BY %Exp:cOrder%

EndSql

nQtdFil := (cAliasTotFil)->TOTFIL

Return nQtdFil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR150R3³ Autor ³ Regiane Rocha Barreira³ Data ³26.11.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime ocorrencias de entrega por filial.				     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR150R3	   			                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 												                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR150R3()

Local wnrel   := "TMSR150"			//'Nome do Arquivo utilizado no Spool'
Local cDesc1  := STR0001			//'Impressao ocorrencias de entrega por filial'
Local cDesc2  := STR0002			//'Emite ocorrencias de entrega por filial'
Local cDesc3  := STR0003			//'conforme os parametros informados'
Local Tamanho := "M" 				// P/M/G

Private cRefere := ""  // Referencia
Private aTotFil := {} // Totais por filial

Private cString := "DUA" 			//'Alias utilizado na Filtragem'
Private aReturn := { STR0004, 1, STR0005, 1, 2, 1, '', 1 } //'Zebrado'###'Administracao'
//[1] Reservado para Formulario
//[2] Reservado para N§ de Vias
//[3] Destinatario
//[4] Formato => 1-Comprimido 2-Normal
//[5] Midia   => 1-Disco 2-Impressora
//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
//[7] Expressao do Filtro
//[8] Ordem a ser selecionada
//[9]..[10]..[n] Campos a Processar (se houver)

Private nLastKey := 0					//' Controla o cancelamento da SetPrint e SetDefault'
Private Titulo   := STR0001 	  		//'Coletas nao efetuadas por ocorrencia'
Private lEnd     := .F.				//'Controle de cancelamento do relatorio'
Private nomeprog := "TMSR150"
Private cArqTmp  := ""
Private cArqTmp1 := ""
Private cPerg    := "TMR150"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Mes Referencia                                ³
//³ mv_par02	 // Ano Referencia                                ³
//³ mv_par03	 // Fil. Destino De                               ³
//³ mv_par04	 // Fil. Destino Ate                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

// Envia para a SetPrinter
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,Tamanho)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
Endif

// Chamada da rotina de armazenamento de dados...
Processa({||TMSR150TRB() })
	
// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMSR150Imp(@lEnd,wnRel,cString,nomeprog,Titulo,Tamanho)},Titulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR150TRB³ Autor ³Regiane Rocha Barreira ³ Data ³26.11.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function TMSR150TRB()

Local cQuery     := ""
Local cSerTms    := StrZero(3,Len(DT2->DT2_SERTMS)) // Entrega
Local nTotOco    := 0  // Total da ocorrencia por filial
Local nTotOcoMes := 0  // Total da ocorrencia no mes por filial 
Local nTotOcoAnt := 0  // Total da ocorrencia no mes anterior por filial 
Local cIniRef   := StrZero(MV_PAR02,4) + StrZero(MV_PAR01,2)+ "01"
Local cFimRef   := StrZero(MV_PAR02,4) + StrZero(MV_PAR01,2)+ "31"

cQuery := "SELECT DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI, SUM(MES) MES, SUM(ANT) ANT "
cQuery += "FROM ( "
cQuery += "SELECT DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI, COUNT(*) MES, 0 ANT "
cQuery += "FROM "+RetSQLName("DUA")+" DUA "

cQuery += "JOIN "+RetSQLName("DT2")+" DT2 "
cQuery += "ON DT2_FILIAL = '" + xFilial("DT2") +"' "
cQuery += "AND DT2_CODOCO = DUA_CODOCO "
cQuery += "AND DT2.D_E_L_E_T_ = ' ' "
	
cQuery += "JOIN "+RetSQLName("DT6")+" DT6 "
cQuery += "ON DT6_FILIAL = '" + xFilial("DT6") +"' "
cQuery += "AND DT6_DATEMI BETWEEN '" + cIniRef + "' AND '" + cFimRef + "'"
cQuery += "AND DT6_FILDOC = DUA_FILDOC "
cQuery += "AND DT6_DOC = DUA_DOC "
cQuery += "AND DT6_SERIE = DUA_SERIE "
cQuery += "AND DT6.D_E_L_E_T_ = ' ' "
	
cQuery += "WHERE DUA_FILIAL = '" + xFilial("DUA") +"' "
cQuery += "AND DUA_FILOCO BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "'"
cQuery += "AND DUA_SERTMS = '" + cSerTms +"' "
cQuery += "AND DUA.D_E_L_E_T_ = ' ' "
cQuery += "GROUP BY DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI "
	
cQuery += "UNION ALL "
cQuery += "SELECT DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI, 0 MES, COUNT(*) ANT "
	
cQuery += "FROM "+RetSQLName("DUA")+" DUA "
	
cQuery += "JOIN "+RetSQLName("DT2")+" DT2 "
cQuery += "ON DT2_FILIAL = '" + xFilial("DT2") +"' "
cQuery += "AND DT2_CODOCO = DUA_CODOCO "
cQuery += "AND DT2.D_E_L_E_T_ = ' ' "
	
cQuery += "JOIN "+RetSQLName("DT6")+" DT6 "
cQuery += "ON DT6_FILIAL = '" + xFilial("DT6") +"' "
cQuery += "AND DT6_DATEMI < '" + cIniRef + "' "
cQuery += "AND DT6_FILDOC = DUA_FILDOC "
cQuery += "AND DT6_DOC = DUA_DOC "
cQuery += "AND DT6_SERIE = DUA_SERIE "
cQuery += "AND DT6.D_E_L_E_T_ = ' ' "
	
cQuery += "WHERE DUA_FILIAL = '" + xFilial("DUA") +"' "
cQuery += "AND DUA_FILOCO BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "'"
cQuery += "AND DUA_SERTMS = '" + cSerTms +"' "
cQuery += "AND DUA.D_E_L_E_T_ = ' ' "
	
cQuery += "GROUP BY DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI ) QUERY "
cQuery += "GROUP BY DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI "
cQuery += "ORDER BY DUA_FILIAL, DUA_FILOCO, DUA_CODOCO, DT2_DESCRI"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

TRB->(DbGotop())
While TRB->(!EOF())
	cFilOco := TRB->DUA_FILOCO
	While TRB->(!Eof() .And. TRB->DUA_FILOCO == cFilOco)
		nTotOco    := nTotOco    + (TRB->ANT+TRB->MES)	 	// Total de ocorrencias por filial
		nTotOcoMes := nTotOcoMes + TRB->MES						// Total de ocorrencias no mes por filial
		nTotOcoAnt := nTotOcoAnt + TRB->ANT						// Total de ocorrencias nos meses anteriores por filial
		TRB->(dbSkip())
	EndDo
  	Aadd(aTotFil,{cFilOco,nTotOco,nTotOcoMes,nTotOcoAnt})  // Grava os dados no array
	nTotOco    := 0
	nTotOcoMes := 0
	nTotOcoAnt := 0
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR150Imp³ Autor ³Regiane Rocha Barreira ³ Data ³26.11.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao das ocorrencias de entrega por filial.		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR150Imp(lEnd,wnrel,cString,nomeprog,Titulo,Tamanho)

Local cFilOco    := ""
Local nTotGer    := 0	// Total geral da ocorrencia
Local nTotGerMes := 0	// Total geral da ocorrencia no mes 
Local nTotGerAnt := 0	// Total geral da ocorrencia no mes anterior
Local aTotGer    := {}	// Totais gerais
Local nTotGerOco := 0	// Total geral das ocorrencias
Local nPerc      := 0
Local ni         := 0
Local nQtdEmi    := 0
Local nPercFil   := 0
Local cSigla     := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTipo	:= IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private li		:= 80
Private m_pag	:= 01
Private nOrdem	:= aReturn[8]
Private cbCont	:= 00
Private Cbtxt	:= Space( 10 )

Private Cabec1	:= ""
Private Cabec2	:= ""
Private Cabec3	:= ""

DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())

While !Eof()
	
	cFilOco := TRB->DUA_FILOCO

	While TRB->(!Eof() .And. TRB->DUA_FILOCO == cFilOco)
		IncRegua()
		
		If lEnd
			li++
			@ PROW()+1,001 PSAY STR0013 // "CANCELADO PELO OPERADOR"
			Exit
		EndIf
		
		If li > 55
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
			@ li,000 PSAY STR0009 //"FILIAL   SIGLA    OCORRENCIA  DESCRICAO                                  QTDE    QTDE   QTDE  PERC(%)"
			li++
			@ li,000 PSAY STR0010 //"																								 TOTAL   MES    ANTER"   
			li++			
			@ li,000 PSAY __PrtThinLine()
			li++
		Endif
      
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula os percentuais das ocorrencias							  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		nPosTot := Ascan(aTotFil,{|x|x[1] == TRB->DUA_FILOCO})
		nTotFil := aTotFil[nPosTot,2]                                                     

		nPerc := ((TRB->ANT+TRB->MES) / nTotFil) * 100
		cSigla := Left(Tabela("M1",TRB->DUA_FILOCO,.F.),3)
		If Empty(cSigla)
			cSigla := Space(3)
		EndIF		

		@ li,000 PSAY TRB->DUA_FILOCO 
		@ li,009 PSAY cSigla
		@ li,018 PSAY TRB->DUA_CODOCO 
		@ li,030 PSAY TRB->DT2_DESCRI
		@ li,075 PSAY (TRB->ANT+TRB->MES)
		@ li,085 PSAY TRB->MES 
		@ li,095 PSAY TRB->ANT
		@ li,102 PSAY nPerc
		nPercFil += nPerc
		li++
		
		TRB->(DbSkip())
	EndDo

	nPosTot := Ascan(aTotFil,{|x|x[1] == cFilOco})

	nTotFil    := aTotFil[nPosTot,2]
	nTotFilMes := aTotFil[nPosTot,3]
	nTotFilAnt := aTotFil[nPosTot,4]
		
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,030 PSAY STR0011 //"Total da Filial "
	@ li,075 PSAY nTotFil    
	@ li,085 PSAY nTotFilMes
	@ li,095 PSAY nTotFilAnt    
	@ li,102 PSAY nPercFil
   li++
	@ li,000 PSAY __PrtThinLine()
	li+=2

	DbSelectArea( "TRB" )
	nPercFil := 0
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Array com totais gerais 	       				       	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("TRB")
DbGotop()

While TRB->(!Eof())   

	cCodOco := TRB->DUA_CODOCO // Pega o CODOCO
   cDescri := TRB->DT2_DESCRI 
   
	While TRB->(!Eof() .And. TRB->DUA_CODOCO == cCodOco)
	
	   nTotGer    := nTotGer    + (TRB->ANT+TRB->MES)
	   nTotGerMes := nTotGerMes + TRB->MES
	   nTotGerAnt := nTotGerAnt + TRB->ANT
	   
		TRB->(DbSkip())
	EndDo

  	Aadd(aTotGer,{cCodOco,cDescri,nTotGer,nTotGerMes,nTotGerAnt})  // Grava os dados no array

   nTotGerOco := nTotGerOco + nTotGer
   
	nTotGer    := 0
	nTotGerMes := 0
	nTotGerAnt := 0
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime totais gerais 													  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nI := 1 To Len(aTotGer)
	nPerc := (aTotGer[nI,3] / nTotGerOco) * 100

	@ li,000 PSAY STR0015 //"General"
	@ li,018 PSAY aTotGer[nI,1]
	@ li,030 PSAY aTotGer[nI,2]
	@ li,075 PSAY aTotGer[nI,3]
	@ li,085 PSAY aTotGer[nI,4]
	@ li,095 PSAY aTotGer[nI,5]
	@ li,102 PSAY Round(nPerc,2)
	li++
Next

If Li != 80
	roda(CbCont,cbtxt,Tamanho)
EnDif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	SET PRINTER TO
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

Return Nil