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
Local lSaldoTer	:= SuperGetMV("MV_ANP45TE",.F.,.F.)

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
		DEFINE CELL NAME "LBC_LASTRO" OF oLBC ALIAS "LBC" Title "Latro" PICTURE "@E 999,999,999,999.999"
		DEFINE CELL NAME "LBC_VOLLOC" OF oLBC ALIAS "LBC" Title "Vol. Armazenado" PICTURE "@E 999,999,999,999.999"
		DEFINE CELL NAME "LBC_VOLTRA" OF oLBC ALIAS "LBC" Title "Vol. Transito" PICTURE "@E 999,999,999,999.999"
		If lSaldoTer
			DEFINE CELL NAME "LBC_VOLTER" OF oLBC ALIAS "LBC" Title "Vol. Em Terceiros" PICTURE "@E 999,999,999,999.999"
		EndIf
		DEFINE CELL NAME "TEMP_TOTAL" OF oLBC ALIAS "LBC" Title "Total" PICTURE "@E 999,999,999,999.999" Size 15
		DEFINE CELL NAME "LBB_ESDMOB" OF oLBC ALIAS "LBB" Title "EsdM Objetivo" PICTURE "@E 999,999,999,999.999"
		DEFINE CELL NAME "TEMP_DIF" OF oLBC ALIAS "LBC" Title "Diferença"  PICTURE "@E 999,999,999,999.999"
		
		DEFINE BREAK oBreakSem OF oLBC WHEN oLBC:Cell("LBC_SEMANA")
		
		DEFINE FUNCTION FROM oLBC:Cell("LBC_VOLLOC") FUNCTION AVERAGE BREAK oBreakSem NO END REPORT
		DEFINE FUNCTION FROM oLBC:Cell("LBC_VOLTRA") FUNCTION AVERAGE BREAK oBreakSem NO END REPORT
		DEFINE FUNCTION FROM oLBC:Cell("TEMP_TOTAL") FUNCTION AVERAGE BREAK oBreakSem NO END REPORT 
		DEFINE FUNCTION FROM oLBC:Cell("LBB_ESDMOB") FUNCTION AVERAGE BREAK oBreakSem NO END REPORT
		If lSaldoTer
			DEFINE FUNCTION FROM oLBC:Cell("LBC_VOLTER") FUNCTION AVERAGE BREAK oBreakSem NO END REPORT
		EndIf
		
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
Local cCampos := ""
Local cCampos2:= ""
Local cCpoSel	:= ""
Local lSaldoTer	:= SuperGetMV("MV_ANP45TE",.F.,.F.)
Local cANPUM	:= SuperGetMv("MV_ANP45UM",.F.,1)
Local cESDMOB	:= CaseUM('LBB_ESDMOB',cANPUM)
Local cLastro	:= CaseUM('LBC_LASTRO',cANPUM)
Local cVolLoc	:= CaseUM('LBC_VOLLOC',cANPUM,.F.)
Local cVolTer	:= CaseUM('LBC_VOLTER',cANPUM,.F.) 
Local cVolTra	:= CaseUM('LBC_VOLTRA',cANPUM) 
Local cGroup	:= "LBB_LOCMNT,LBB_CODPRO,B1_DESC,LBB_MES,LBB_OBS,LBC_DATA,LBB_ESDMOB,LBC_CODREG,LBC_LOCMNT,LBC_CODPRO,LBB_CODREG,LBB_LOCMNT,LBB_CODPRO,LBC_SEMANA"

If lSaldoTer
	cCampos := CaseUM("SUM(LBC_VOLLOC + LBC_VOLTRA + LBC_VOLTER)",cANPUM) // Somatario do total
	cCampos2:= CaseUM("(SUM(LBC_VOLLOC + LBC_VOLTRA + LBC_VOLTER + LBC_LASTRO) - LBB_ESDMOB)",cANPUM) //Somatoria da diferenca
	cCpoSel := "%SUM("+cVolLoc+") LBC_VOLLOC, SUM("+cVolter+") LBC_VOLTER%"  
Else
	cCampos := CaseUM("SUM(LBC_VOLLOC + LBC_VOLTRA)",cANPUM)  // Somatario do total
	cCampos2:= CaseUM("(SUM(LBC_VOLLOC + LBC_VOLTRA + LBC_LASTRO) - LBB_ESDMOB)",cANPUM)//Somatoria da diferenca
	cCpoSel := "%SUM("+cVolLoc+") LBC_VOLLOC%"
EndIf
//Ajusta groupBy
IF cANPUM == 2
	cGroup += ",B1_TIPCONV,B1_CONV"
ElseIF cANPUM == 3
	cGroup += ",B5_TCONDCL,B5_CONVDCL"
EndIf

cGroup := "%" +cGroup+ "%"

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
			LBC_DATA,LBC_SEMANA,%Exp:cESDMOB% AS LBB_ESDMOB,
			//--------------------------
			//Campos Somados Secção LBC
			//--------------------------
			SUM(%Exp:cLastro%) LBC_LASTRO ,%Exp:cCpoSel%,SUM(%Exp:cVoltra%) LBC_VOLTRA, 
			//---------------------
			//Campos Temporarios
			//---------------------
			%Exp:cCampos% TEMP_TOTAL,%Exp:cCampos2% TEMP_DIF,
			//----------------------------
			//Campos para relacionamento
			//----------------------------
			LBC_CODREG,LBC_LOCMNT,LBC_CODPRO,LBB_CODREG,LBB_LOCMNT,LBB_CODPRO
		
		FROM %table:LBB% LBB, %table:LBC% LBC,%table:SB1% SB1 
			LEFT JOIN %table:SB5% SB5 
				ON B5_FILIAL = %xfilial:SB5% 
				AND SB1.B1_COD = SB5.B5_COD 
				AND SB5.%NotDel%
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
		%Exp:cGroup%
	
	EndSql
	
END REPORT QUERY oReport:Section(1) PARAM MV_PAR02,MV_PAR04
	
	oReport:Section(1):Section(1):SetParentQuery()
	oReport:Section(1):Section(1):SetParentFilter({|cParam| (cAlias)->LBC_CODREG+LBC_LOCMNT+LBC_CODPRO == cParam},{|| (cAlias)->LBB_CODREG+LBB_LOCMNT+LBB_CODPRO })
	
	oReport:Section(1):Print()
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} CaseUM
Retorna case para montagem de query com conversao de UM

@author Alexandre Gimenez
@since 24/07/2017
@version P11/P12
/*/
//-------------------------------------------------------------------
Static function CaseUM(cCampo,nMult,lExp)
Local cRet := ""

Default lExp := .T.

If nMult = 2
	cRet := "Case when B1_TIPCONV = 'M' THEN ( Case WHEN B1_CONV > 0 then("+cCampo+" * B1_CONV ) Else ("+cCampo+") END ) 	When B1_TIPCONV = 'D' THEN ( Case WHEN B1_CONV > 0 then("+cCampo+" / B1_CONV ) Else ("+cCampo+")  END ) ELSE ("+cCampo+") End"
ElseIF nMult = 3
	cRet := "Case when B5_TCONDCL = 'M' THEN ( Case WHEN B5_CONVDCL > 0 then("+cCampo+" * B5_CONVDCL ) Else ("+cCampo+") END ) When B5_TCONDCL = 'D' THEN ( Case WHEN B5_CONVDCL > 0 then("+cCampo+" / B5_CONVDCL ) Else ("+cCampo+")  END ) ELSE ("+cCampo+") End"
Else
	cRet := cCampo
EndIf

If lExp
	cRet := "%" + cRet + "%"
EndIf

Return cRet