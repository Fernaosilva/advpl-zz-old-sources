#include 'Protheus.ch' 
#Include 'WMSR401.CH' 

//-----------------------------------------------------------
/*/{Protheus.doc} WMSR400
Lista dos mapas de separacao de uma carga

@author  Alex Egydio
@since   29/06/06
/*/
//-----------------------------------------------------------
Function WmsR400()
Local oReport
	If SuperGetMv("MV_WMSNEW",.F.,.F.)
		Return WMSR401()
	EndIf	
	AjustaSX1()
	// Interface de impressao
	oReport:= ReportDef()
	oReport:PrintDialog()
Return NIL
//------------------------------------------------------------
//  Definições do relatório
//------------------------------------------------------------
Static Function ReportDef()
Local cAliasNew := 'SDB'
Local cTitle    := OemToAnsi(STR0001) // Lista dos mapas de uma carga
Local lNomCar	:= DAK->(FieldPos('DAK_NOMCAR'))>0
Local oReport 
Local oSection1
	DbSelectArea(cAliasNew)
	DbSetOrder(1)
		cAliasNew := GetNextAlias()
	// Criacao do componente de impressao
	oReport := TReport():New('WMSR400',cTitle,'WMR400',{|oReport| ReportPrint(oReport,cAliasNew)},'Lista dos mapas de uma carga')
	//------------------------------------
	// Variaveis utilizadas para parametros
	// mv_par01 - Carga     De  ?
	// mv_par02 - Carga     Ate ?
	//------------------------------------
	Pergunte(oReport:uParam,.F.)
	// Criacao da secao utilizada pelo relatorio
	oSection1:= TRSection():New(oReport,'Movimentos por endereco',{'SDB'},/*aOrdem*/)
	TRCell():New(oSection1,'DB_CARGA' ,'SDB')
	TRCell():New(oSection1,'DB_UNITIZ',	'SDB')
	TRCell():New(oSection1,'DB_MAPSEP',	'SDB')
	TRCell():New(oSection1,'LACUNA1'  ,	'','Lacuna 1',,3,,{||'( )'})
	
	If	lNomCar
		TRCell():New(oSection1,'DAK_NOMCAR','DAK')
	EndIf
Return(oReport)
//-----------------------------------------------------------
// Impressão do relatório
//-----------------------------------------------------------
Static Function ReportPrint(oReport,cAliasNew)
Local oSection1 := oReport:Section(1)
Local cQuebra   := ''
Local cSemCarga := Space(Len(DCF->DCF_CARGA))
Local cSemMpSep := Space(Len(SDB->DB_MAPSEP))
Local lNomCar	  := DAK->(FieldPos('DAK_NOMCAR'))>0

	oSection1:Cell('LACUNA1'):HideHeader()
	
	If	lNomCar
		oSection1:Cell('DAK_NOMCAR'):HideHeader()
	EndIf
	// Transforma parametros Range em expressao SQL
	MakeSqlExpr(oReport:GetParam())
	oSection1:BeginQuery()
	BeginSql Alias cAliasNew
		SELECT DB_CARGA,DB_UNITIZ,DB_MAPSEP
		FROM %table:SDB% SDB
		WHERE SDB.DB_FILIAL = %xFilial:SDB%
		AND   DB_ESTORNO = ' '
		AND   DB_ATUEST  = 'N'
		AND   DB_TM      > '500'
		AND   DB_CARGA  <> %Exp:cSemCarga%
		AND   DB_MAPSEP <> %Exp:cSemMpSep%
		AND   DB_CARGA  BETWEEN %Exp:MV_PAR01% AND %Exp:MV_PAR02%
		AND   SDB.%NotDel%
		GROUP BY DB_CARGA,DB_UNITIZ,DB_MAPSEP
		ORDER BY DB_CARGA,DB_UNITIZ,DB_MAPSEP
	EndSql
	// Metodo EndQuery ( Classe TRSection )
	// Prepara o relatório para executar o Embedded SQL.
	// ExpA1 : Array com os parametros do tipo Range
	oSection1:EndQuery(/*Array com os parametros do tipo Range*/)
	oReport:SetMeter(SDB->(RecCount()))
	DbSelectArea(cAliasNew)
	oSection1:Init()
	While !oReport:Cancel() .And. !(cAliasNew)->(Eof())
		oReport:IncMeter()
		If	oReport:Cancel()
			Exit
		EndIf
		If	cQuebra != (cAliasNew)->(DB_CARGA+DB_UNITIZ)
			cQuebra := (cAliasNew)->(DB_CARGA+DB_UNITIZ)
			oReport:EndPage()
			oSection1:Cell('DB_CARGA'):Show()
			oSection1:Cell('DB_UNITIZ'):Show()
			If	lNomCar
				DAK->(DbSetOrder(1))
				If	DAK->(MsSeek(xFilial('DAK')+(cAliasNew)->DB_CARGA))
					oSection1:Cell('DAK_NOMCAR'):SetValue(DAK->DAK_NOMCAR)
					oSection1:Cell('DAK_NOMCAR'):Show()
				EndIf
		    EndIf
		EndIf
		oSection1:PrintLine()
		oSection1:Cell('DB_CARGA'):Hide()
		oSection1:Cell('DB_UNITIZ'):Hide()
		If	lNomCar
			oSection1:Cell('DAK_NOMCAR'):Hide()
		EndIf
		(cAliasNew)->(dbSkip())
	EndDo
	oSection1:Finish()
Return NIL
//-----------------------------------------------------------
// AjustaSX1
//-----------------------------------------------------------
Static Function AjustaSX1()
Local cPerg      := 'WMR400'
Local aHelpPor01 := {'Carga inicial para seleção dos','movimentos de WMS'}
Local aHelpEsp01 := {'Carga inicial para selección','de los movimientos de WMS.'}
Local aHelpEng01 := {'Initial cargo to select the','WMS movements.'}
Local aHelpPor02 := {'Carga final para seleção dos','movimentos de WMS.'}
Local aHelpEsp02 := {'Carga final para selección','de los movimientos de WMS.'}
Local aHelpEng02 := {'Final cargo to select the','WMS movements.'}
	PutSx1(cPerg,'01','Carga     De  ?','Carga     De  ?','Carga     De  ?','mv_ch1','C', 6, 0, 0,'G','','DAK','','','mv_par01','','','','','','','','','','','','','','','','',aHelpPor01,aHelpEng01,aHelpEsp01)
	PutSx1(cPerg,'02','Carga     Ate ?','Carga     Ate ?','Carga     Ate ?','mv_ch2','C', 6, 0, 0,'G','','DAK','','','mv_par02','','','','','','','','','','','','','','','','',aHelpPor02,aHelpEng02,aHelpEsp02)
	PutSX1Help('P.'+cPerg+'01.',aHelpPor01,aHelpEng01,aHelpEsp01)
	PutSX1Help('P.'+cPerg+'02.',aHelpPor02,aHelpEng02,aHelpEsp02)
Return NIL