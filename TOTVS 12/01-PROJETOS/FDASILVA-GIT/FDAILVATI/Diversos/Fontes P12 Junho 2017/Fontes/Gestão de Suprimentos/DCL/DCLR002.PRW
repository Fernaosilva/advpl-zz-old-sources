#include "protheus.ch"
#include "report.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} DCLR002
Relatório analitivo para atender a resolução ANP 45/2013

@author Alexandre Gimenez
@since 05/5/2016
@version P11/P12
/*/
//-------------------------------------------------------------------
Static Function DCLR002()
Local oReport
Local oD39
Local oD34
Local oBreakSem

Private cAlias := GetNextAlias()

Pergunte("ANP45REL",.F.)

DEFINE REPORT oReport NAME "MYREPORT" TITLE "ANP 45"  ACTION {|oReport| PrintReport(oReport)} PARAMETER "ANP45REL"

	DEFINE SECTION oD39 OF oReport TITLE "Relatório ANP45 Gerencial" TABLES "D39","SB1" 

		DEFINE CELL NAME "D39_LOCMNT" OF oD39 ALIAS "D39"
		DEFINE CELL NAME "D39_CODPRO" OF oD39 ALIAS "D39"
		DEFINE CELL NAME "B1_DESC" OF oD39 ALIAS "SB1"
		DEFINE CELL NAME "D39_MES" OF oD39 ALIAS "D39"
		DEFINE CELL NAME "D39_OBS" OF oD39 ALIAS "D39"
		
	DEFINE SECTION oD34 OF oD39 TITLE "Detalhamento" TABLE "D34","D39" TOTAL IN COLUMN

		DEFINE CELL NAME "D34_SEMANA" OF oD34 ALIAS "D34" TITLE "Semana"
		DEFINE CELL NAME "D34_DATA" OF oD34 ALIAS "D34" TITLE "Data"
		DEFINE CELL NAME "D34_LASTRO" OF oD34 ALIAS "D34" Title "Latro"
		DEFINE CELL NAME "D34_VOLLOC" OF oD34 ALIAS "D34" Title "Vol. Armazenado"
		DEFINE CELL NAME "D34_VOLTRA" OF oD34 ALIAS "D34" Title "Vol. Transito"
		DEFINE CELL NAME "TEMP_TOTAL" OF oD34 ALIAS "D34" Title "Total" PICTURE "@E 999,999,999,999.999"
		DEFINE CELL NAME "D39_ESDMOB" OF oD34 ALIAS "D39" Title "EsdM Objetivo"
		DEFINE CELL NAME "TEMP_DIF" OF oD34 ALIAS "D34" Title "Diferença" 
		
		DEFINE BREAK oBreakSem OF oD34 WHEN oD34:Cell("D34_SEMANA")
		
		DEFINE FUNCTION FROM oD34:Cell("D34_VOLLOC") FUNCTION AVERAGE BREAK oBreakSem NO END REPORT
		DEFINE FUNCTION FROM oD34:Cell("D34_VOLTRA") FUNCTION AVERAGE BREAK oBreakSem NO END REPORT
		DEFINE FUNCTION FROM oD34:Cell("TEMP_TOTAL") FUNCTION AVERAGE BREAK oBreakSem NO END REPORT 
		DEFINE FUNCTION FROM oD34:Cell("D39_ESDMOB") FUNCTION AVERAGE BREAK oBreakSem NO END REPORT
		
		DEFINE FUNCTION FROM oD34:Cell("TEMP_DIF") FUNCTION SUM BREAK oBreakSem NO END REPORT

oReport:PrintDialog()
Return



//-------------------------------------------------------------------
/*/{Protheus.doc} PrintReport
Impressão de Relatório

@author Alexandre Gimenez
@since 05/5/2016
@version P11/P12
/*/
//-------------------------------------------------------------------
Static Function PrintReport(oReport)
Local cWhere	:= DclGetWhere()

MakeSqlExp("ANP45REL")
	
BEGIN REPORT QUERY oReport:Section(1)
	
	BeginSql alias cAlias
		SELECT 
			//---------------------	
			//Campos Secção D39 
			//---------------------
			D39_LOCMNT,D39_CODPRO,B1_DESC,D39_MES,D39_OBS,
			//--------------------------
			//Campos Somados Secção D34
			//--------------------------
			D34_DATA,D39_ESDMOB,D34_SEMANA,
			//--------------------------
			//Campos Somados Secção D34
			//--------------------------
			SUM(D34_LASTRO) D34_LASTRO ,SUM(D34_VOLLOC) D34_VOLLOC ,SUM(D34_VOLTRA) D34_VOLTRA, 
			//---------------------
			//Campos Temporarios
			//---------------------
			SUM(D34_VOLLOC+D34_VOLTRA) TEMP_TOTAL,	(SUM(D34_LASTRO+D34_VOLLOC+D34_VOLTRA) - D39_ESDMOB) TEMP_DIF,
			//----------------------------
			//Campos para relacionamento
			//----------------------------
			D34_CODREG,D34_LOCMNT,D34_CODPRO,D39_CODREG,D39_LOCMNT,D39_CODPRO
		
		FROM %table:D39% D39, %table:D34% D34,%table:SB1% SB1 
		WHERE 
		
		D39_NATURE = D34_NATURE AND D39_CODREG = D34_CODREG AND
		D39_INST1 = D34_INST1 AND D39_INST2 = D34_INST2 AND
		D39_LOCMNT = D34_LOCMNT AND D39_CODPRO = D34_CODPRO AND
		D39_SEMANA = D34_SEMANA
		AND // Join D39 e SB1
		B1_FILIAL = %xfilial:SB1% AND B1_COD = D39_CODPRO
		AND SB1.%NotDel%
		AND D39.%NotDel%
		AND D34.%NotDel%
		AND %Exp:cWhere% 
		
		Group BY 
		D39_LOCMNT,D39_CODPRO,B1_DESC,D39_MES,D39_OBS,D34_DATA,D39_ESDMOB,
		D34_CODREG,D34_LOCMNT,D34_CODPRO,D39_CODREG,D39_LOCMNT,D39_CODPRO,D34_SEMANA
	
		
	EndSql
	
END REPORT QUERY oReport:Section(1) PARAM MV_PAR02,MV_PAR04
	
	oReport:Section(1):Section(1):SetParentQuery()
	oReport:Section(1):Section(1):SetParentFilter({|cParam| (cAlias)->D34_CODREG+D34_LOCMNT+D34_CODPRO == cParam},{|| (cAlias)->D39_CODREG+D39_LOCMNT+D39_CODPRO })
	
	oReport:Section(1):Print()
Return