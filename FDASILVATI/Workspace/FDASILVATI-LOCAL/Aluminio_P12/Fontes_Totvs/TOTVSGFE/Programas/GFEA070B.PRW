#INCLUDE "GFEA070B.ch"
#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA070B
Relacionamento de pré-fatuas na fatura

@sample
Uso interno

@author Israel Alcantara Possoli	
@since 22/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA070B()
	Local aCoors := FWGetDialogSize( oMainWnd )
	Local aPercLayers[4]
	Local oDialog70B
	Local oLayerCabecalho, oLayerParaVincular, oLayerVinculadas, oLayerStatus
	Local oPanelCabecalho, oPanelStatus
	
	Local nI
	Local cDsEmiGW6	:= POSICIONE("GU3", 1, xFilial("GU3") + GW6->GW6_EMIFAT, "GU3_NMEMIT")
	
	Private cFilGW6 	:= GW6->GW6_FILIAL
	Private cEmissGW6	:= GW6->GW6_EMIFAT
	Private cSerieGW6 	:= GW6->GW6_SERFAT
	Private cNrGW6 		:= GW6->GW6_NRFAT
	Private cDtGW6 		:= GW6->GW6_DTEMIS
	Private nValorFat	:= GW6->GW6_VLFATU
	Private nValorPF	:= 0
	
	Private oMarkPF, oMarkRelPF
	
	Private aGWJMark 		:= {}
	Private aGWJFields 		:= {}
	
	Private aGWJRelMark		:= {}
	Private aGWJRelColumns 	:= {}
	Private aGWJRelDados 	:= {}
	
	Private aGWJAlias
	Private aGWJ_SITFIN		// Cache com as opções do combobox de GWJ_SIT
	Private lRaizCNPJ
	Private cTrpRaizCNPJ	:= AllTrim(cEmissGW6)				// Cache com os transportadores com a mesma raiz do CNPJ da fatura (Quando MV_VLCNPJ)
	Private oFWLayer
	Private cAliasTotPF
	
	If GWJ->(FieldPos("GWJ_MARK")) == 0
		If cVersao == "11"
			Help(,, 'Help',, "Para executar esta função, é necessário atualizar o compatibilizador GFE1189Y.", 1, 0 )
			Return .F.
		Else
			Help(,, 'Help',, "Para executar esta função, é necessário atualizar o dicionário.", 1, 0 )
			Return .F.
		EndIf
   	EndIf
   	
   	// Se for chamado pelo Menu Funcional, aborta a execução
   	If cVersao == "11" .AND. IsInCallStack("EXECUTEMDEF")
		Help(,, 'Help',, "Para executar esta função, é necessário acessar pela Fatura de Frete.", 1, 0 )
		Return .F.
   	EndIf
   	
	If GW6->GW6_SITFIN = "2" .Or. GW6->GW6_SITFIN = "4" 
		Help( ,, 'Help',, "Não é possível vincular pré-faturas quando a Fatura já está atualizada ou está pendente no financeiro.", 1, 0 )
		Return .F.
	EndIf
	
	ProcCargaDados()
	
	Define MsDialog oDialog70B Title "Vincular pré-faturas na fatura de frete" From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel
		/* -- Layers -------------------------------------------------- */
		oFWLayer := FWLayer():New()
		oFWLayer:Init(oDialog70B, .F., .T.)
		
		aPercLayers[1] := oFWLayer:HeightToPerc(120)
		aPercLayers[4] := oFWLayer:HeightToPerc(60)
		aPercLayers[2] := ((100 - (aPercLayers[1] + aPercLayers[4])) / 2) + 5
		aPercLayers[3] := (100 - (aPercLayers[1] + aPercLayers[2] + aPercLayers[4]))
		
		// Cabeçalho
		oFWLayer:AddLine('L_CABECALHO', aPercLayers[1], .F.)
		oFWLayer:AddCollumn('CABECALHO', 100, .T., 'L_CABECALHO')
		oFWLayer:AddWindow('CABECALHO', 'WIN_CABECALHO', "Fatura", 100, .F., .F., /*bAction*/, "L_CABECALHO")
		oLayerCabecalho := oFWLayer:GetWinPanel('CABECALHO', 'WIN_CABECALHO', 'L_CABECALHO')
		oPanelCabecalho := TScrollBox():Create(oLayerCabecalho,01,01,10,10,.T.,.T.,.T.)
		oPanelCabecalho:Align := CONTROL_ALIGN_ALLCLIENT		
		
		// Pré-faturas para vincular
		oFWLayer:AddLine('L_PR_NAO_VINCULADAS', aPercLayers[2], .F.)
		oFWLayer:AddCollumn('PF_NAO_VINCULADAS', 100, .T., 'L_PR_NAO_VINCULADAS')
		oLayerParaVincular := oFWLayer:GetColPanel('PF_NAO_VINCULADAS', 'L_PR_NAO_VINCULADAS')
	
		// Pré-faturas vinculadas
		oFWLayer:AddLine('L_PR_VINCULADAS', aPercLayers[3], .F.)
		oFWLayer:AddCollumn('PF_VINCULADAS', 100, .T., 'L_PR_VINCULADAS')
		oLayerVinculadas := oFWLayer:GetColPanel('PF_VINCULADAS', 'L_PR_VINCULADAS')

		// Status
		oFWLayer:AddLine('L_STATUS', aPercLayers[4], .F.)
		oFWLayer:AddCollumn('STATUS', 100, .T., 'L_STATUS')
		oLayerStatus := oFWLayer:GetColPanel('STATUS', 'L_STATUS')
		oPanelStatus := TScrollBox():Create(oLayerStatus,01,01,10,10,.T.,.T.,.T.)
		oPanelStatus:Align := CONTROL_ALIGN_ALLCLIENT		
		
		oFontBold := TFont():New(,,,.T., .T.)
		
		// Campos do cabeçalho
		
		@ 005, 005 SAY oSay3 PROMPT "Filial"  	  SIZE 037, 007 OF oPanelCabecalho COLORS RGB(0, 74, 119), 16777215 PIXEL
		@ 013, 005 MSGET oGet1 	VAR cFilGW6   SIZE 025, 010 OF oPanelCabecalho READONLY PIXEL

		@ 005, 040 SAY oSay3 PROMPT "Emissor"  	  SIZE 037, 007 OF oPanelCabecalho COLORS RGB(0, 74, 119), 16777215 PIXEL
		@ 013, 040 MSGET oGet2 	VAR cEmissGW6 SIZE 060, 010 OF oPanelCabecalho READONLY PIXEL

		@ 005, 105 SAY oSay3 PROMPT "Descrição"   SIZE 037, 007 OF oPanelCabecalho COLORS RGB(0, 74, 119), 16777215 PIXEL
		@ 013, 105 MSGET oGet3 	VAR cDsEmiGW6 SIZE 150, 010 OF oPanelCabecalho READONLY PIXEL
		
		@ 005, 265 SAY oSay3 PROMPT "Série"  	  SIZE 020, 007 OF oPanelCabecalho COLORS RGB(0, 74, 119), 16777215 PIXEL
		@ 013, 265 MSGET oGet4 	VAR cSerieGW6 SIZE 030, 010 OF oPanelCabecalho READONLY PIXEL
		
		@ 005, 303 SAY oSay3 PROMPT "Fatura"  	  SIZE 020, 007 OF oPanelCabecalho COLORS RGB(0, 74, 119), 16777215 PIXEL
		@ 013, 303 MSGET oGet5 	VAR cNrGW6 	  SIZE 045, 010 OF oPanelCabecalho READONLY PIXEL
		
		// Campos do Status
		@ 004, 005 SAY oSay3 PROMPT "Valor da Fatura"		SIZE 050, 007 OF oPanelStatus COLORS RGB(0, 74, 119), 16777215 FONT oFontBold PIXEL 
		@ 012, 005 MSGET oGet6 	 VAR GW6->GW6_VLFATU 	PICTURE '@E 999,999,999.99' SIZE 050, 010 OF oPanelStatus READONLY PIXEL
		
		@ 004, 065 SAY oSay3 PROMPT "Valor de Desconto"		SIZE 050, 007 OF oPanelStatus COLORS RGB(0, 74, 119), 16777215 PIXEL
		@ 012, 065 MSGET oGet7 	 VAR GW6->GW6_VLDESC 	PICTURE '@E 999,999,999.99' SIZE 050, 010 OF oPanelStatus READONLY PIXEL
		
		@ 004, 125 SAY oSay3 PROMPT "Valor de Juros"		SIZE 050, 007 OF oPanelStatus COLORS RGB(0, 74, 119), 16777215 PIXEL
		@ 012, 125 MSGET oGet8 	 VAR GW6->GW6_VLJURO 	PICTURE '@E 999,999,999.99' SIZE 050, 010 OF oPanelStatus READONLY PIXEL
		
		@ 004, 190 SAY oSay3 PROMPT "Vl das Pré-Faturas"	SIZE 060, 007 OF oPanelStatus COLORS RGB(0, 74, 119), 16777215 FONT oFontBold PIXEL 
		@ 012, 190 MSGET oGet9 	 VAR nValorPF 	  		PICTURE '@E 999,999,999.99' SIZE 060, 010 OF oPanelStatus READONLY PIXEL  
		
		// Browse com as pré-faturas disponíveis para vincular
		oMarkPF := FWMarkBrowse():New()
		oMarkPF:SetOwner(oLayerParaVincular)
		oMarkPF:SetDescription("Pré-Faturas disponíveis")
		oMarkPF:SetAlias("GWJ")
		oMarkPF:SetProfileID('1')
		oMarkPF:SetFieldMark("GWJ_MARK")
		IF !lRaizCNPJ
			oMarkPF:SetFilterDefault("GWJ_FILIAL = '" + cFilGW6 + "' .AND. GWJ_CDTRP = '" +  cEmissGW6 + "' .AND. GWJ_SIT = '3' .AND. Empty(GWJ_NRFAT)")
		Else
			oMarkPF:SetFilterDefault("GWJ_FILIAL = '" + cFilGW6 + "' .AND. GWJ_SIT = '3' .AND. Empty(GWJ_NRFAT) .AND. AllTrim(GWJ_CDTRP) $ '" + cTrpRaizCNPJ + "'")
		EndIf
		
		oMarkPF:ForceQuitButton(.F.)
		oMarkPF:SetAmbiente(.F.)
		oMarkPF:SetWalkthru(.F.)
		oMarkPF:DisableReport()
		oMarkPF:DisableSaveFilter()
		oMarkPF:GetFilterDefault()
		oMarkPF:DisableLocate()
		oMarkPF:SetColumns(aGWJFields)
		oMarkPF:GetFilterDefault()
		oMarkPF:DisableDetails()
		oMarkPF:SetMenuDef("")
		oMarkPF:SetAllMark({|| ProcMarkAll(oMarkPF, aGWJMark)})
		oMarkPF:SetCustomMarkRec({|| MarkRecord(oMarkPF, aGWJMark)})
		oMarkPF:AddButton('Relacionar',{|| ProcRelacionar(oMarkPF)},,3,,.F.)
		oMarkPF:AddButton('Visualizar',{|| ViewPreFat()},,2,,.F.)
		
		oMarkPF:Activate()
		oMarkPFOrder()
		
		
		/******************************************************************/
		// Browse com as pré-faturas vinculadas
		/******************************************************************/
		oMarkRelPF := FWMarkBrowse():New()
		oMarkRelPF:SetOwner(oLayerVinculadas)
		oMarkRelPF:SetDescription("Pré-Faturas vinculadas")
		oMarkRelPF:SetAlias(aGWJAlias)
		oMarkRelPF:SetProfileID('2')
		oMarkRelPF:DisableReport()
		oMarkRelPF:DisableFilter()
		oMarkRelPF:DisableSeek()
		oMarkRelPF:ForceQuitButton(.T.)
		oMarkRelPF:SetAmbiente(.F.)
		oMarkRelPF:SetWalkthru(.F.)
		oMarkRelPF:SetFieldMark("GWJ_MARK")
		oMarkRelPF:SetFilterDefault("GWJ_FILFAT = '" + cFilGW6 + ;
									"' .AND. GWJ_EMIFAT = '" + cEmissGW6 + ;
									"' .AND. GWJ_SERFAT = '" + cSerieGW6 + ;
									"' .AND. GWJ_NRFAT = '"  + cNrGW6 + "'")
		
		oMarkRelPF:DisableDetails()
		oMarkRelPF:SetMenuDef("")
		oMarkRelPF:SetAllMark({|| ProcMarkAll(oMarkRelPF, aGWJRelMark)})
		oMarkRelPF:SetCustomMarkRec({|| MarkRecord(oMarkRelPF, aGWJRelMark)})
		oMarkRelPF:AddButton('Remover',{|| ProcRemover()},,3,,.F.)
		oMarkRelPF:SetColumns(aGWJRelColumns)
		oMarkRelPF:Activate()
		
		oMarkPF:oBrowse:UpdateBrowse()
	
	Activate MsDialog oDialog70B Center
	
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA70BDSF
Retorna a descrição do valor do combo-box do campo GWJ_SITFIN

@sample
Uso interno

@author Israel Alcantara Possoli	
@since 30/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA70BDSF(cVal)

Return(SubStr(aGWJ_SITFIN[Val(cVal)], 3, 15))



//-------------------------------------------------------------------
// oMarkPFOrder
// Ordena e remove as colunas desnecessárias do Browse superior
//-------------------------------------------------------------------
Static Function oMarkPFOrder()
	Local nI
	Local cCampos := 'GWJ_HRIMPL, GWJ_EMIFAT, GWJ_SERFAT, GWJ_NRFAT, GWJ_DTEMFA'
	
	For nI := 1 To Len(oMarkPF:oBrowse:aColumns)
		If oMarkPF:oBrowse:aColumns[nI]:cReadVar != Nil
			If oMarkPF:oBrowse:aColumns[nI]:cReadVar $ cCampos
				oMarkPF:oBrowse:DelColumn(oMarkPF:oBrowse:aColumns[nI]:nOrder)
			EndIf
		EndIf
	Next
	
	oMarkPF:oBrowse:SetOrderColumns({{1,4},{4,1}})
Return



//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA70BCNPJ
Verifica se a raiz do CNPJ da pré-fatura é a mesma raiz do CNPJ da fatura

@sample
Uso Interno. Browse de pré-faturas a serem relacionadas

@author Israel Alcantara Possoli	
@since 30/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA70BCNPJ()
	Local cCNPJGW6Transp
	Local cQuery
	Local cAliasGU3 := GetNextAlias()
	Local cRet := ""
	
	cCNPJGW6Transp := AllTrim(SUBSTR(Posicione("GU3", 1, xFilial("GU3") + cEmissGW6, "GU3_IDFED"), 1, 8))
	
	If Empty(cCNPJGW6Transp)
		Return (cEmissGW6)
	EndIf
	
	cQuery := "SELECT GU3_CDEMIT FROM " + RetSQLName("GU3") + " WHERE SUBSTRING(GU3_IDFED,1,8) = '" + cCNPJGW6Transp + "' AND D_E_L_E_T_ = ''"
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAliasGU3, .T., .F.)
	
	cRet := AllTrim(cEmissGW6)
	
	dbSelectArea((cAliasGU3))
	dbGoTop()
	While !(cAliasGU3)->(Eof())
		If (cAliasGU3)->GU3_CDEMIT != cEmissGW6
			cRet += ", " + AllTrim((cAliasGU3)->GU3_CDEMIT)
		EndIf
		(cAliasGU3)->(dbSkip())
	EndDo
	
Return (cRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA70BVLPF
Retorna o valor da pré-fatura (GWJ) posicionada

@sample
Uso Interno. Browse de pré-faturas

@author Israel Alcantara Possoli	
@since 03/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA70BVLPF(cAli)
	Local nRet := 0

	dbSelectArea("GWF")
	dbSetOrder(3)	// GWF_FILPRE+GWF_NRPREF
	If dbSeek((cAli)->GWJ_FILIAL + (cAli)->GWJ_NRPF)
		While !GWF->(Eof()) .AND. GWF->GWF_FILPRE == (cAli)->GWJ_FILIAL .AND. GWF->GWF_NRPREF == (cAli)->GWJ_NRPF
			nRet += GWF->GWF_VLAJUS
			
			dbSelectArea("GWI")
			dbSetOrder(1)
			dbSeek(GWF->GWF_FILIAL + GWF->GWF_NRCALC )
			While !GWI->(Eof()) .AND. GWI->GWI_FILIAL == GWF->GWF_FILIAL .AND. GWI->GWI_NRCALC == GWF->GWF_NRCALC 
				If GWI->GWI_TOTFRE == "1"
					nRet += GWI->GWI_VLFRET
				EndIf
				GWI->(dbSkip())
			EndDo
			GWF->(dbSkip())
		EndDo
	EndIf
Return(nRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA70BVTPF
Retorna o valor da pré-fatura (GWJ) posicionada

@sample
Uso Interno. Browse de pré-faturas

@author Israel Alcantara Possoli	
@since 03/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ValorTotalPF()
	Private cFilGW6 	:= GW6->GW6_FILIAL
	Private cEmissGW6	:= GW6->GW6_EMIFAT
	Private cSerieGW6 	:= GW6->GW6_SERFAT
	Private cNrGW6 		:= GW6->GW6_NRFAT
	Private cDtGW6 		:= GW6->GW6_DTEMIS
	
	cQuery := "SELECT SUM(GWI_VLFRET + GWF_VLAJUS) AS VLPF FROM " + RetSQLName("GWJ") + " GWJ "
	cQuery += "INNER JOIN " + RetSQLName("GWF") + " GWF ON"
	cQuery += " GWF_FILPRE = GWJ_FILIAL AND"
	cQuery += " GWF_NRPREF = GWJ_NRPF AND"
	cQuery += " GWF.D_E_L_E_T_ = '' "
	cQuery += "INNER JOIN " + RetSQLName("GWI") + " GWI ON"
	cQuery += " GWI_FILIAL = GWF_FILIAL AND"
	cQuery += " GWI_NRCALC = GWF_NRCALC AND"
	cQuery += " GWI.D_E_L_E_T_ = '' "
	cQuery += "WHERE GWJ_FILFAT = '" + cFilGW6   + "' AND"
	cQuery += " GWJ_EMIFAT = '"      + cEmissGW6 + "' AND"
	cQuery += " GWJ_SERFAT = '"      + cSerieGW6 + "' AND"
	cQuery += " GWJ_NRFAT = '"       + cNrGW6    + "' AND"
	cQuery += " GWJ_DTEMFA = '"   + DTOS(cDtGW6) + "' AND"
	cQuery += " GWJ.D_E_L_E_T_ = ''"	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAliasTotPF, .T., .F.)
	
	dbSelectArea((cAliasTotPF))
	dbGoTop()
	If !(cAliasTotPF)->(Eof())
		nValorPF := (cAliasTotPF)->VLPF
	EndIf
	
	(cAliasTotPF)->(dbCloseArea())
Return


//-------------------------------------------------------------------
/*ProcCargaDados
Processamento da Carga Inicial

@author Israel Alcantara Possoli	
@since 03/11/2015
@version 1.0
*/
//-------------------------------------------------------------------
Static Function ProcCargaDados()
	MsgRun( "Carregando registros", "Carregando registros", {|| CargaDados() } )
Return


//-------------------------------------------------------------------
/*CargaDados
Carga Inicial

@author Israel Alcantara Possoli	
@since 03/11/2015
@version 1.0
*/
//-------------------------------------------------------------------
Static Function CargaDados()
	Local oStructGWJ
	Local nI
	Local bCargaDados
	Local cCampos
	Local cMask
	
	aGWJAlias 		:= GetNextAlias()
	cAliasTotPF		:= GetNextAlias()
	aGWJ_SITFIN 	:= StrTokArr(Posicione("SX3", 2, "GWJ_SITFIN", "X3_CBOX"), ';')
	lRaizCNPJ 		:= SuperGetMV('MV_VLCNPJ',,'1') == "2"
	
	ValorTotalPF()
	
	cCampos := 'GWJ_FILIAL, GWJ_NRPF, GWJ_CDTRP, GWJ_NMTRP, GWJ_DTIMPL, GWJ_DTVCTO, GWJ_SITFIN, GWJ_DTFIN'
	
	If lRaizCNPJ
		cTrpRaizCNPJ := GFEA70BCNPJ()
	EndIf
	
	
	Chkfile("GWJ",, aGWJAlias)
	
	oStructGWJ := FWFormStruct( 1, 'GWJ' , { |x| ALLTRIM(x) $ cCampos } )
	
	Aadd(aGWJFields, {"Valor", {|| GFEA70BVLPF("GWJ") },"N","@E 999,999,999.99",, 12, 2,,,,,,,,, })
	
	For nI := 1 To Len(oStructGWJ:aFields)
		If oStructGWJ:aFields[nI][3] == "GWJ_SIT"
			Loop
		EndIF
		
		Do Case
			Case oStructGWJ:aFields[nI][3] == "GWJ_FILIAL"
				bCargaDados := "{|| (aGWJAlias)->GWJ_FILIAL + '-' + FWFilName(cEmpAnt, (aGWJAlias)->GWJ_FILIAL)}"
				//bCargaDados := "{|| SELF:BRWGETFIL(&CCPOFIL)}"
				cMask		:= ""
				oStructGWJ:aFields[nI][5] := FWSizeFilial() + 20
			Case oStructGWJ:aFields[nI][3] == "GWJ_SITFIN"
				bCargaDados := "{|| GFEA70BDSF((aGWJAlias)->" + oStructGWJ:aFields[nI][3] + ")}"
				cMask		:= ""
				oStructGWJ:aFields[nI][5] := 25
			Case oStructGWJ:aFields[nI][3] == "GWJ_NMTRP"
				bCargaDados := '{|| POSICIONE("GU3",1,XFILIAL("GU3") + (aGWJAlias)->GWJ_CDTRP,"GU3_NMEMIT")}'
				cMask		:= ""
				oStructGWJ:aFields[nI][5] := 30
			Otherwise
				bCargaDados := "{|| (aGWJAlias)->" + oStructGWJ:aFields[nI][3] + "}"
				cMask		:= "@!"
		EndCase
		
		// Coluna: Valor da pré-fatura		
		If nI == 3
	        AAdd(aGWJRelColumns,FWBrwColumn():New())
	        aGWJRelColumns[Len(aGWJRelColumns)]:SetData(&("{|| GFEA70BVLPF((aGWJAlias)) }"))
	        aGWJRelColumns[Len(aGWJRelColumns)]:SetTitle("Valor")
	        aGWJRelColumns[Len(aGWJRelColumns)]:SetSize(12) 
	        aGWJRelColumns[Len(aGWJRelColumns)]:SetDecimal(2)
	        aGWJRelColumns[Len(aGWJRelColumns)]:SetPicture("@E 999,999,999.99")		
		EndIf
		
        AAdd(aGWJRelColumns,FWBrwColumn():New())
        aGWJRelColumns[Len(aGWJRelColumns)]:SetData(&(bCargaDados))
        aGWJRelColumns[Len(aGWJRelColumns)]:SetTitle(oStructGWJ:aFields[nI][1])
        aGWJRelColumns[Len(aGWJRelColumns)]:SetSize(oStructGWJ:aFields[nI][5]) 
        aGWJRelColumns[Len(aGWJRelColumns)]:SetDecimal(oStructGWJ:aFields[nI][6])
        aGWJRelColumns[Len(aGWJRelColumns)]:SetPicture(cMask)
	Next
Return


//-------------------------------------------------------------------
/*ProcRelacionar
Processamento - Relacionar pré-faturas selecionadas

@author Israel Alcantara Possoli	
@since 03/11/2015
@version 1.0
*/
//-------------------------------------------------------------------
Static Function ProcRelacionar(oMrkBrowse, cAlias)
	If Len(aGWJMark) == 0
		Help(,, 'Help',, "Selecione uma ou mais pré-faturas para relacionar a fatura.", 1, 0 )
		Return .F.
	EndIf
	
    MsgRun( "Relacionando pré-faturas na fatura", "Relacionando pré-faturas na fatura", {|| Relacionar(oMrkBrowse, cAlias) } )
Return 


//-------------------------------------------------------------------
/*ProcRelacionar
Relacionar pré-faturas selecionadas

@author Israel Alcantara Possoli	
@since 03/11/2015
@version 1.0
*/
//-------------------------------------------------------------------
Static Function Relacionar(oMrkBrowse, cAlias)
	Local aArea         := GetArea()
	Local nI
	
	For nI := 1 To Len(aGWJMark)
		dbSelectArea("GWJ")
		dbGoTo(aGWJMark[nI])
		RecLock("GWJ", .F.)
			GWJ->GWJ_MARK   := "  "
			GWJ->GWJ_FILFAT := cFilGW6
			GWJ->GWJ_EMIFAT := cEmissGW6
			GWJ->GWJ_SERFAT := cSerieGW6
			GWJ->GWJ_NRFAT  := cNrGW6
			GWJ->GWJ_DTEMFA := cDtGW6
		MsUnlock()
	Next
	
	aGWJMark := {}
	aSize(aGWJMark, 0)
	
	RestArea(aArea)
	
	ValorTotalPF()
	
	oMarkPF:Refresh()
	oMarkPF:GoTop()
	oMarkPF:Refresh()
		
	oMarkRelPF:Refresh()
	oMarkRelPF:GoTop()
	oMarkRelPF:Refresh()	
Return



//-------------------------------------------------------------------
/*ProcRelacionar
Processamento - Desvincular  pré-faturas selecionadas

@author Israel Alcantara Possoli	
@since 03/11/2015
@version 1.0
*/
//-------------------------------------------------------------------
Static Function ProcRemover(oMrkBrowse, cAlias)
	If Len(aGWJRelMark) == 0
		Help(,, 'Help',, "Selecione uma ou mais pré-faturas para remover da fatura.", 1, 0 )
		Return .F.
	EndIf

    MsgRun( "Removendo pré-faturas da fatura", "Removendo pré-faturas da fatura", {|| Remover(oMrkBrowse, cAlias) } )
Return    


//-------------------------------------------------------------------
/*ProcRelacionar
Desvincular  pré-faturas selecionadas

@author Israel Alcantara Possoli	
@since 03/11/2015
@version 1.0
*/
//-------------------------------------------------------------------
Static Function Remover(oMrkBrowse, cAlias)
	Local aArea         := GetArea()
	Local nI
	
	
	oMarkPF:SetFilterDefault("")	
	
	For nI := 1 To Len(aGWJRelMark)
		dbSelectArea("GWJ")
		dbGoTo(aGWJRelMark[nI])
		RecLock("GWJ", .F.)
			GWJ->GWJ_MARK   := "  "
			GWJ->GWJ_FILFAT := ""
			GWJ->GWJ_EMIFAT := ""
			GWJ->GWJ_SERFAT := ""
			GWJ->GWJ_NRFAT  := ""
			GWJ->GWJ_DTEMFA := STOD("  /  /    ")
		MsUnlock()
	Next
	
	aGWJRelMark := {}
	aSize(aGWJRelMark, 0)
	
	IF !lRaizCNPJ
		oMarkPF:SetFilterDefault("GWJ_FILIAL = '" + cFilGW6 + "' .AND. GWJ_CDTRP = '" +  cEmissGW6 + "' .AND. GWJ_SIT = '3' .AND. Empty(GWJ_NRFAT)")
	Else
		oMarkPF:SetFilterDefault("GWJ_FILIAL = '" + cFilGW6 + "' .AND. GWJ_SIT = '3' .AND. Empty(GWJ_NRFAT) .AND. ALLTRIM(GWJ_CDTRP) $ '" + cTrpRaizCNPJ + "'")
	EndIf
	
	
	RestArea(aArea)
	
	ValorTotalPF()
	
	oMarkPF:Refresh()
	oMarkPF:GoTop()
	oMarkPF:Refresh()
	
	oMarkRelPF:Refresh()
	oMarkRelPF:GoTop()
	oMarkRelPF:Refresh()
Return



//-------------------------------------------------------------------
/*MarkRecord
Marca a pré-fatura selecionada

@author Israel Alcantara Possoli	
@since 03/11/2015
@version 1.0
*/
//-------------------------------------------------------------------
Static Function MarkRecord(oMrkBrowse, aMark)
	Local nPos
	
	If ( !oMrkBrowse:IsMark() )
	    RecLock(oMrkBrowse:Alias(),.F.)
	    (oMrkBrowse:Alias())->GWJ_MARK  := oMrkBrowse:Mark()
	    (oMrkBrowse:Alias())->(MsUnLock())
	    
		If aScan(aMark, (oMrkBrowse:Alias())->(RecNo())) <= 0
			aAdd(aMark, (oMrkBrowse:Alias())->(RecNo()))
		EndIf
	Else
	    RecLock(oMrkBrowse:Alias(),.F.)
	    (oMrkBrowse:Alias())->GWJ_MARK  := ""
	    (oMrkBrowse:Alias())->(MsUnLock())
	    
		nPos := aScan( aMark, { |x| x == (oMrkBrowse:Alias())->(RecNo()) } )
		If nPos > 0
			aDel(aMark, nPos)
			aSize(aMark, Len(aMark) - 1)
		EndIf
	EndIf     

Return( .T. )


//-------------------------------------------------------------------
/*ProcMarkAll e MarkAll
Marca todos os registros

@author Israel Alcantara Possoli	
@since 03/11/2015
@version 1.0
*/
//-------------------------------------------------------------------
Static Function ProcMarkAll(oMrkBrowse, aMark)
    MsgRun( "Marcando registros", "Marcando registros", {|| MarkAll(oMrkBrowse, aMark) } )
Return    

Static Function MarkAll(oMrkBrowse, aMark)
	Local aArea := GetArea()

	oMrkBrowse:GoTop()
	
	dbSelectArea((oMrkBrowse:Alias()))
	dbGoTop()
	
	While !(oMrkBrowse:Alias())->( Eof() )
		If ((oMrkBrowse:Alias())->GWJ_MARK <> oMrkBrowse:Mark())
			RecLock(oMrkBrowse:Alias(), .F.)
				(oMrkBrowse:Alias())->GWJ_MARK := oMrkBrowse:Mark()
			MsUnlock()
			
			If aScan(aMark, (oMrkBrowse:Alias())->(RecNo())) <= 0
				aAdd(aMark, (oMrkBrowse:Alias())->(RecNo()))
			EndIf
					
		ElseIf ((oMrkBrowse:Alias())->GWJ_MARK == oMrkBrowse:Mark())
			RecLock(oMrkBrowse:Alias(), .F.)
				(oMrkBrowse:Alias())->GWJ_MARK := "  "
			MsUnlock()
			
			nPos := aScan( aMark, { |x| x == (oMrkBrowse:Alias())->(RecNo()) } )
			If nPos > 0
				aDel(aMark, nPos)
				aSize(aMark, Len(aMark) - 1)
			EndIf		
		EndIf
		(oMrkBrowse:Alias())->( dbSkip() ) 
	EndDo
	
	RestArea(aArea)
	oMrkBrowse:Refresh()
Return


//-------------------------------------------------------------------
/*ViewPreFat
Visualiza a pré-fatura

@author Israel Alcantara Possoli	
@since 03/11/2015
@version 1.0
*/
//-------------------------------------------------------------------
Static Function ViewPreFat()
	If GWJ->(Eof())
		Help(,, 'Help',, "Nenhuma pré-fatura selecionada para visualizar", 1, 0 )
		Return .F.
	EndIf
	
	FWExecView("Visualizar", "GFEC055", 1,,{|| .T.})
Return
