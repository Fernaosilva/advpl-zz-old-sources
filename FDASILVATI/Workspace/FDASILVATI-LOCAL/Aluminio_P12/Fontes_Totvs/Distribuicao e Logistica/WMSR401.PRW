#include 'Protheus.ch'   
#Include 'WMSR401.CH'

//-----------------------------------------------------------
/*/{Protheus.doc} WmsR401
Lista dos mapas de separacao de uma carga

@author  Alex Egydio
@since   29/06/06
/*/
//-----------------------------------------------------------
Function WmsR401()
Local oReport
	If !SuperGetMV("MV_WMSNEW", .F., .F.)
		Return WMSR400()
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
Local cAliasNew := 'D12'
Local cTitle    := OemToAnsi(STR0001) // Lista dos mapas de uma carga
Local lNomCar	:= DAK->(FieldPos('DAK_NOMCAR'))>0
Local oReport
Local oSection1
	DbSelectArea(cAliasNew)
	DbSetOrder(1)
	cAliasNew := GetNextAlias()
	// Criacao do componente de impressao
	oReport := TReport():New('WMSR401',cTitle,'WMR400',{|oReport| ReportPrint(oReport,cAliasNew)},STR0001) // Lista dos mapas de uma carga
	//--------------------------------------
	// Variaveis utilizadas para parametros
	// mv_par01 - Carga     De  ?
	// mv_par02 - Carga     Ate ?
	//--------------------------------------
	Pergunte(oReport:uParam,.F.)
	// Criacao da secao utilizada pelo relatorio
	oSection1:= TRSection():New(oReport,STR0002,{'D12'},/*aOrdem*/) // Movimentos por endereco
	TRCell():New(oSection1,'D12_CARGA' ,'D12')
	TRCell():New(oSection1,'D12_IDUNIT','D12')
	TRCell():New(oSection1,'D12_MAPSEP','D12')
	TRCell():New(oSection1,'LACUNA1'   ,'',STR0003,,3,,{||'( )'}) // Lacuna 1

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
Local cSemMpSep := Space(Len(D12->D12_MAPSEP))
Local lNomCar	:= DAK->(FieldPos('DAK_NOMCAR'))>0

	oSection1:Cell('LACUNA1'):HideHeader()

	If	lNomCar
		oSection1:Cell('DAK_NOMCAR'):HideHeader()
	EndIf

	// Transforma parametros Range em expressao SQL
	MakeSqlExpr(oReport:GetParam())
	oSection1:BeginQuery()
	BeginSql Alias cAliasNew
		SELECT D12_CARGA,D12_IDUNIT,D12_MAPSEP
		FROM %table:D12% D12
		WHERE D12.D12_FILIAL = %xFilial:D12%
		AND   D12_TM      > '500'
		AND   D12_CARGA  <> %Exp:cSemCarga%
		AND   D12_MAPSEP <> %Exp:cSemMpSep%
		AND   D12_CARGA  BETWEEN %Exp:MV_PAR01% AND %Exp:MV_PAR02%
		AND   D12.%NotDel%
		GROUP BY D12_CARGA,D12_IDUNIT,D12_MAPSEP
		ORDER BY D12_CARGA,D12_IDUNIT,D12_MAPSEP
	EndSql
	// Metodo EndQuery ( Classe TRSection )
	// Prepara o relatório para executar o Embedded SQL.
	// ExpA1 : Array com os parametros do tipo Range
	oSection1:EndQuery(/*Array com os parametros do tipo Range*/)

	oReport:SetMeter(D12->(RecCount()))
	DbSelectArea(cAliasNew)
	oSection1:Init()
	While !oReport:Cancel() .And. !(cAliasNew)->(Eof())
		oReport:IncMeter()
		If	oReport:Cancel()
			Exit
		EndIf
		If	cQuebra != (cAliasNew)->(D12_CARGA+D12_IDUNIT)
			cQuebra := (cAliasNew)->(D12_CARGA+D12_IDUNIT)
			oReport:EndPage()
			oSection1:Cell('D12_CARGA'):Show()
			oSection1:Cell('D12_IDUNIT'):Show()
			If	lNomCar
				DAK->(DbSetOrder(1))
				If	DAK->(MsSeek(xFilial('DAK')+(cAliasNew)->D12_CARGA))
					oSection1:Cell('DAK_NOMCAR'):SetValue(DAK->DAK_NOMCAR)
					oSection1:Cell('DAK_NOMCAR'):Show()
				EndIf
	    	EndIf
		EndIf
		oSection1:PrintLine()
		oSection1:Cell('D12_CARGA'):Hide()
		oSection1:Cell('D12_IDUNIT'):Hide()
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