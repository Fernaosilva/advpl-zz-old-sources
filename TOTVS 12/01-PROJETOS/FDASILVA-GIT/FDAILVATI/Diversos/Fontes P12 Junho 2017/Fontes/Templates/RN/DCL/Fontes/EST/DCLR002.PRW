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
Template Function DCLR002()
Local oReport
Local oLBB
Local oLBC
Local oBreakSem

Private cAlias := GetNextAlias()

Pergunte("ANP45REL",.F.)

DEFINE REPORT oReport NAME "MYREPORT" TITLE "ANP 45"  ACTION {|oReport| PrintReport(oReport)} PARAMETER "ANP45REL"

	DEFINE SECTION oLBB OF oReport TITLE "Relatório ANP45 Gerencial" TABLES "LBB","SB1" 

		DEFINE CELL NAME "LBB_LOCMNT" OF oLBB ALIAS "LBB"
		DEFINE CELL NAME "LBB_CODPRO" OF oLBB ALIAS "LBB"
		DEFINE CELL NAME "B1_DESC" OF oLBB ALIAS "SB1"
		DEFINE CELL NAME "LBB_MES" OF oLBB ALIAS "LBB"
		DEFINE CELL NAME "LBB_OBS" OF oLBB ALIAS "LBB"
		
	DEFINE SECTION oLBC OF oLBB TITLE "Detalhamento" TABLE "LBC","LBB" TOTAL IN COLUMN

		DEFINE CELL NAME "LBC_SEMANA" OF oLBC ALIAS "LBC" TITLE "Semana"
		DEFINE CELL NAME "LBC_DATA" OF oLBC ALIAS "LBC" TITLE "Data"
		DEFINE CELL NAME "LBC_LASTRO" OF oLBC ALIAS "LBC" Title "Latro"
		DEFINE CELL NAME "LBC_VOLLOC" OF oLBC ALIAS "LBC" Title "Vol. Armazenado"
		DEFINE CELL NAME "LBC_VOLTRA" OF oLBC ALIAS "LBC" Title "Vol. Transito"
		DEFINE CELL NAME "TEMP_TOTAL" OF oLBC ALIAS "LBC" Title "Total" PICTURE "@E 999,999,999,999.999"
		DEFINE CELL NAME "LBB_ESDMOB" OF oLBC ALIAS "LBB" Title "EsdM Objetivo"
		DEFINE CELL NAME "TEMP_DIF" OF oLBC ALIAS "LBC" Title "Diferença" 
		
		DEFINE BREAK oBreakSem OF oLBC WHEN oLBC:Cell("LBC_SEMANA")
		
		DEFINE FUNCTION FROM oLBC:Cell("LBC_VOLLOC") FUNCTION AVERAGE BREAK oBreakSem NO END REPORT
		DEFINE FUNCTION FROM oLBC:Cell("LBC_VOLTRA") FUNCTION AVERAGE BREAK oBreakSem NO END REPORT
		DEFINE FUNCTION FROM oLBC:Cell("TEMP_TOTAL") FUNCTION AVERAGE BREAK oBreakSem NO END REPORT 
		DEFINE FUNCTION FROM oLBC:Cell("LBB_ESDMOB") FUNCTION AVERAGE BREAK oBreakSem NO END REPORT
		
		DEFINE FUNCTION FROM oLBC:Cell("TEMP_DIF") FUNCTION SUM BREAK oBreakSem NO END REPORT
	
	//oLBC:Cell("TEMP_DIF"):AFORMATCOND := {{"(cAlias)->TEMP_DIF < 0",,255}}
	//oLBC:Cell("TEMP_TOTAL"):AFORMATCOND := {{"(cAlias)->TEMP_TOTAL < (cAlias)->LBB_ESDMOB",,255}}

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
			//Campos Secção LBB 
			//---------------------
			LBB_LOCMNT,LBB_CODPRO,B1_DESC,LBB_MES,LBB_OBS,
			//--------------------------
			//Campos Somados Secção LBC
			//--------------------------
			LBC_DATA,LBB_ESDMOB,LBC_SEMANA,
			//--------------------------
			//Campos Somados Secção LBC
			//--------------------------
			SUM(LBC_LASTRO) LBC_LASTRO ,SUM(LBC_VOLLOC) LBC_VOLLOC ,SUM(LBC_VOLTRA) LBC_VOLTRA, 
			//---------------------
			//Campos Temporarios
			//---------------------
			SUM(LBC_VOLLOC+LBC_VOLTRA) TEMP_TOTAL,	(SUM(LBC_LASTRO+LBC_VOLLOC+LBC_VOLTRA) - LBB_ESDMOB) TEMP_DIF,
			//----------------------------
			//Campos para relacionamento
			//----------------------------
			LBC_CODREG,LBC_LOCMNT,LBC_CODPRO,LBB_CODREG,LBB_LOCMNT,LBB_CODPRO
		
		FROM %table:LBB% LBB, %table:LBC% LBC,%table:SB1% SB1 
		WHERE 
		
		LBB_NATURE = LBC_NATURE AND LBB_CODREG = LBC_CODREG AND
		LBB_INST1 = LBC_INST1 AND LBB_INST2 = LBC_INST2 AND
		LBB_LOCMNT = LBC_LOCMNT AND LBB_CODPRO = LBC_CODPRO AND
		LBB_SEMANA = LBC_SEMANA
		AND // Join LBB e SB1
		B1_FILIAL = %xfilial:SB1% AND B1_COD = LBB_CODPRO
		AND SB1.%NotDel%
		AND LBB.%NotDel%
		AND LBC.%NotDel%
		AND %Exp:cWhere% 
		
		Group BY 
		LBB_LOCMNT,LBB_CODPRO,B1_DESC,LBB_MES,LBB_OBS,LBC_DATA,LBB_ESDMOB,
		LBC_CODREG,LBC_LOCMNT,LBC_CODPRO,LBB_CODREG,LBB_LOCMNT,LBB_CODPRO,LBC_SEMANA
	
		
	EndSql
	
END REPORT QUERY oReport:Section(1) PARAM MV_PAR02,MV_PAR04
	
	oReport:Section(1):Section(1):SetParentQuery()
	oReport:Section(1):Section(1):SetParentFilter({|cParam| (cAlias)->LBC_CODREG+LBC_LOCMNT+LBC_CODPRO == cParam},{|| (cAlias)->LBB_CODREG+LBB_LOCMNT+LBB_CODPRO })
	
	oReport:Section(1):Print()
Return