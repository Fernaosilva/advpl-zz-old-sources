#include "protheus.ch"
#include "report.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} DCLR001
Relatório resumido para atender a resolução ANP 45/2013

@author Alexandre Gimenez
@since 05/5/2016
@version P11/P12
/*/
//-------------------------------------------------------------------
Template Function DCLR001()
Local oReport
Local oLBB
Local lRet := AliasInDic("LBB")


Pergunte("ANP45REL",.F.)

DEFINE REPORT oReport NAME "DCLR001" TITLE "ANP 45"  ACTION {|oReport| PrintReport(oReport)} PARAMETER "ANP45REL"

	DEFINE SECTION oLBB OF oReport TITLE "Relatorio ANP45" TABLES "LBB" 

		DEFINE CELL NAME "LBB_NATURE" OF oLBB ALIAS "LBB"
		DEFINE CELL NAME "LBB_CODREG" OF oLBB ALIAS "LBB"
		DEFINE CELL NAME "LBB_INST1" OF oLBB ALIAS "LBB"
		DEFINE CELL NAME "LBB_INST2" OF oLBB ALIAS "LBB"
		DEFINE CELL NAME "LBB_LOCMNT" OF oLBB ALIAS "LBB"
		DEFINE CELL NAME "LBB_CODPRO" OF oLBB ALIAS "LBB"
		DEFINE CELL NAME "LBB_SEMANA" OF oLBB ALIAS "LBB"
		DEFINE CELL NAME "LBB_MES" OF oLBB ALIAS "LBB"
		DEFINE CELL NAME "LBB_ANO" OF oLBB ALIAS "LBB"
		DEFINE CELL NAME "LBB_ESMD" OF oLBB ALIAS "LBB"
		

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
Local cAlias := GetNextAlias()
Local cWhere	:= DclGetWhere()

MakeSqlExp("ANP45REL")
	
BEGIN REPORT QUERY oReport:Section(1)
	
	BeginSql alias cAlias
		SELECT LBB_NATURE,LBB_CODREG,LBB_INST1,LBB_INST2,LBB_LOCMNT,LBB_CODPRO,
				LBB_SEMANA,LBB_MES,LBB_ANO,LBB_ESMD
		
		FROM %table:LBB% LBB
		WHERE LBB.%NotDel% 
		AND %Exp:cWhere%
	EndSql
	
END REPORT QUERY oReport:Section(1) PARAM MV_PAR02,MV_PAR04

	oReport:Section(1):Print()
Return