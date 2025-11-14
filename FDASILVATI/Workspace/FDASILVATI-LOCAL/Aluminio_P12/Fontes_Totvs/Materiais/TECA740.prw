#INCLUDE 'TECA740.CH'
#INCLUDE 'PROTHEUS.CH' 
#INCLUDE 'FWMVCDEF.CH' 

STATIC lChargeCalcs := .T.
STATIC oCharge      := Nil
STATIC lDoCommit    := .F.
STATIC cXmlDados    := ''
STATIC cXmlCalculo  := ''

//------------------------------------------------------------------------------
/*/{Protheus.doc} TECA740
	Nova interface para orçamento de serviços

@sample 	TECA740() 

@param		Nenhum
@since		20/08/2013       
@version	P11   
/*/
//------------------------------------------------------------------------------
Function TECA740()

Local oBrw := FwMBrowse():New()

oBrw:SetAlias( 'TFJ' )
oBrw:SetMenudef( 'TECA740' )
oBrw:SetDescription( OEmToAnsi( STR0001 ) ) //'Orçamento para Serviços' 
oBrw:Activate()

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} Menudef
	Criacao do MenuDef.

@sample 	Menudef() 
@param		Nenhum
@return	 	aMenu, Array, Opção para seleção no Menu
@since		20/00/2013       
@version	P11   
/*/
//------------------------------------------------------------------------------
Static Function Menudef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'PesqBrw'        OPERATION 1 ACCESS 0	// "Pesquisar"
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.TECA740' OPERATION 2 ACCESS 0	// "Visualizar"

Return (aRotina)


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
	Definição do modelo de Dados

@since 10/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel := Nil

Local oStrTFJ := FWFormStruct(1,'TFJ')

Local oStrTFL := FWFormStruct(1,'TFL')
Local oStrTFF := FWFormStruct(1,'TFF')
Local oStrTFG := FWFormStruct(1,'TFG')
Local oStrTFH := FWFormStruct(1,'TFH')
Local oStrTFI := FWFormStruct(1,'TFI')
Local oStrTFU := FWFormStruct(1,'TFU')

Local oStrABP := FWFormStruct(1,'ABP')
Local oStrTEV := FWFormStruct(1,'TEV')
Local xAux    := Nil

If lChargeCalcs
//------------------------------------------------------------------------------------------------------------------------------------
//  Função para preencher o conteúdo dos campos totalizadores em outros grids
//  Somente carrega os calcs quando não tiver que fazer o load pelo XML
//------------------------------------------------------------
//  Não cria os gatilhos para não interferir nos totalizadores e gerar valores de cobrança por fora 
// combinados a cobrança dentro do contrato
	If !IsInCallStack("At870GerOrc")
		xAux := FwStruTrigger( 'TFG_TOTAL', 'TFG_TOTAL', 'At740TrgGer( "CALC_TFG", "TOT_MI", "TFF_RH", "TFF_TOTMI" )', .F. )
			oStrTFG:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
		
		xAux := FwStruTrigger( 'TFH_TOTAL', 'TFH_TOTAL', 'At740TrgGer( "CALC_TFH", "TOT_MC", "TFF_RH", "TFF_TOTMC" )', .F. )
			oStrTFH:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
		
		xAux := FwStruTrigger( 'TFF_SUBTOT', 'TFF_SUBTOT', 'At740TrgGer( "CALC_TFF", "TOT_RH", "TFL_LOC", "TFL_TOTRH" )', .F. )
			oStrTFF:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
			
		xAux := FwStruTrigger( 'TFF_TOTMI', 'TFF_TOTMI', 'At740TrgGer( "CALC_TFF", "TOT_RHMI", "TFL_LOC", "TFL_TOTMI" )', .F. )
			oStrTFF:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
			
		xAux := FwStruTrigger( 'TFF_TOTMC', 'TFF_TOTMC', 'At740TrgGer( "CALC_TFF", "TOT_RHMC", "TFL_LOC", "TFL_TOTMC" )', .F. )
			oStrTFF:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
		
		xAux := FwStruTrigger( 'TEV_SUBTOT', 'TEV_SUBTOT', 'At740TrgGer( "CALC_TEV", "TOT_ADICIO", "TFI_LE", "TFI_TOTAL", "TFI_DESCON" )', .F. )
			oStrTEV:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
		
		xAux := FwStruTrigger( 'TFI_TOTAL', 'TFI_TOTAL', 'At740TrgGer( "CALC_TFI", "TOT_LE", "TFL_LOC", "TFL_TOTLE" )', .F. )
			oStrTFI:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	EndIf
	
	xAux := FwStruTrigger( 'TFL_TOTRH', 'TFL_TOTRH', 'At740TrgGer( "TOTAIS", "TOT_RH", "TFJ_REFER", "TFJ_TOTRH" )', .F. )
		oStrTFL:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'TFL_TOTMI', 'TFL_TOTMI', 'At740TrgGer( "TOTAIS", "TOT_MI", "TFJ_REFER", "TFJ_TOTMI" )', .F. )
		oStrTFL:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	xAux := FwStruTrigger( 'TFL_TOTMC', 'TFL_TOTMC', 'At740TrgGer( "TOTAIS", "TOT_MC", "TFJ_REFER", "TFJ_TOTMC" )', .F. )
		oStrTFL:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'TFL_TOTLE', 'TFL_TOTLE', 'At740TrgGer( "TOTAIS", "TOT_LE", "TFJ_REFER", "TFJ_TOTLE" )', .F. )
		oStrTFL:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
		
	xAux := FwStruTrigger( 'TFI_TOTAL', 'TFI_VALDES', 'At740LeTot( "2" )',.F.) // calcula o valor de desconto
		oStrTFI:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'TFI_DESCON', 'TFI_VALDES', 'At740LeTot( "2" )',.F.)  // calcula o valor de desconto
		oStrTFI:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
		
	xAux := FwStruTrigger( 'TFI_DESCON', 'TFI_TOTAL', 'At740LeTot( "1" )',.F.)  // calcula o valor total considerando o desconto
		oStrTFI:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

//------------------------------------------------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------------------------------------------------
EndIf

//------------------------------------------------------------
//  Não cria os gatilhos para não interferir nos totalizadores e gerar valores de cobrança por fora 
// combinados a cobrança dentro do contrato
If !IsInCallStack("At870GerOrc")

	xAux := FwStruTrigger( 'TFF_SUBTOT', 'TFF_TOTAL', 'At740InPad()',.F.)
		oStrTFF:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])	
			
	xAux := FwStruTrigger( 'TFF_TOTMI', 'TFF_TOTAL', 'At740InPad()',.F.)
		oStrTFF:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'TFF_TOTMC', 'TFF_TOTAL', 'At740InPad()',.F.)
		oStrTFF:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])	
	
	xAux := FwStruTrigger( 'TFH_DESCON', 'TFH_TOTAL', 'At740CDesc("TFH_MC","TFH_QTDVEN","TFH_PRCVEN","TFH_DESCON","TFH_TOTAL")',.F.)
		oStrTFH:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])	
	
	xAux := FwStruTrigger( 'TFG_DESCON', 'TFG_TOTAL', 'At740CDesc("TFG_MI","TFG_QTDVEN","TFG_PRCVEN","TFG_DESCON","TFG_TOTAL")',.F.)
		oStrTFG:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])	
		
	xAux := FwStruTrigger( 'TFF_DESCON', 'TFF_SUBTOT', 'At740CDesc("TFF_RH","TFF_QTDVEN","TFF_PRCVEN","TFF_DESCON","TFF_SUBTOT")',.F.)
		oStrTFF:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	
EndIf

xAux := FwStruTrigger( 'TFU_CODABN', 'TFU_ABNDES', 'At740TrgABN()',.F.)	
	oStrTFU:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
xAux := FwStruTrigger( 'ABP_BENEFI', 'ABP_DESCRI', 'At740DeBenefi()',.F.)
	oStrABP:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
xAux := FwStruTrigger( 'ABP_VERBA', 'ABP_DSVERB', 'Posicione("SRV", 1, xFilial("SRV")+M->ABP_VERBA, "RV_DESC" )',.F.)
	oStrABP:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
xAux := FwStruTrigger( 'TEV_MODCOB', 'TEV_UM', 'At740TrgTEV( "TEV_MODCOB" )',.F.)
	oStrTEV:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
oStrTFL:SetProperty( "TFL_CODPAI", MODEL_FIELD_OBRIGAT, .F. )
oStrTFF:SetProperty( "TFF_CODPAI", MODEL_FIELD_OBRIGAT, .F. )
oStrTFF:SetProperty( "TFF_LOCAL", MODEL_FIELD_OBRIGAT, .F. )
oStrTFG:SetProperty( "TFG_CODPAI", MODEL_FIELD_OBRIGAT, .F. )
oStrTFG:SetProperty( "TFG_LOCAL", MODEL_FIELD_OBRIGAT, .F. )
oStrTFH:SetProperty( "TFH_CODPAI", MODEL_FIELD_OBRIGAT, .F. )
oStrTFH:SetProperty( "TFH_LOCAL", MODEL_FIELD_OBRIGAT, .F. )
oStrTFI:SetProperty( "TFI_CODPAI", MODEL_FIELD_OBRIGAT, .F. )
oStrTFI:SetProperty( "TFI_LOCAL", MODEL_FIELD_OBRIGAT, .F. )
oStrTFI:SetProperty( "TFI_TOTAL", MODEL_FIELD_OBRIGAT, .F. )
oStrTFU:SetProperty( "TFU_CODTFF", MODEL_FIELD_OBRIGAT, .F. )
oStrTFU:SetProperty( "TFU_LOCAL", MODEL_FIELD_OBRIGAT, .F. )

oStrABP:SetProperty( "ABP_ITRH"  , MODEL_FIELD_OBRIGAT, .F. )
oStrTEV:SetProperty( "TEV_CODLOC", MODEL_FIELD_OBRIGAT, .F. )

oStrTFH:SetProperty('TFH_PERINI',MODEL_FIELD_VALID,{|oMdlVld|At740VldDt("TFH_MC","TFH_PERINI","TFH_PERINI","TFH_PERFIM")})
oStrTFH:SetProperty('TFH_PERFIM',MODEL_FIELD_VALID,{|oMdlVld|At740VldDt("TFH_MC","TFH_PERFIM","TFH_PERINI","TFH_PERFIM")})

oStrTFG:SetProperty('TFG_PERINI',MODEL_FIELD_VALID,{|oMdlVld|At740VldDt("TFG_MI","TFG_PERINI","TFG_PERINI","TFG_PERFIM")})
oStrTFG:SetProperty('TFG_PERFIM',MODEL_FIELD_VALID,{|oMdlVld|At740VldDt("TFG_MI","TFG_PERFIM","TFG_PERINI","TFG_PERFIM")})

oStrTFF:SetProperty('TFF_PERINI',MODEL_FIELD_VALID,{|oMdlVld|At740VldDt("TFF_RH","TFF_PERINI","TFF_PERINI","TFF_PERFIM")})
oStrTFF:SetProperty('TFF_PERFIM',MODEL_FIELD_VALID,{|oMdlVld|At740VldDt("TFF_RH","TFF_PERFIM","TFF_PERINI","TFF_PERFIM")})

oStrTFI:SetProperty('TFI_PERINI',MODEL_FIELD_VALID,{|oMdlVld|At740VldDt("TFI_LE","TFI_PERINI","TFI_PERINI","TFI_PERFIM")})
oStrTFI:SetProperty('TFI_PERFIM',MODEL_FIELD_VALID,{|oMdlVld|At740VldDt("TFI_LE","TFI_PERFIM","TFI_PERINI","TFI_PERFIM")})

oStrTFL:SetProperty('TFL_DTFIM',MODEL_FIELD_VALID,{|oModel|At740VlVig(oModel)})

oStrTFF:SetProperty('TFF_PRCVEN',MODEL_FIELD_WHEN,{|oModel|At740BlTot(oModel)})

oStrTFF:SetProperty('TFF_PRCVEN',MODEL_FIELD_OBRIGAT,.F.)
oStrTFF:SetProperty('TFF_PRCVEN',MODEL_FIELD_WHEN ,{|oModel|At740BlTot(oModel)})
oStrTFF:SetProperty('TFF_PRCVEN',MODEL_FIELD_VALID,{|oModel|At740VlVlr("TFF_RH","TFF_PRCVEN",oModel)})

oStrTFG:SetProperty('TFG_PRCVEN',MODEL_FIELD_OBRIGAT,.F.)
oStrTFG:SetProperty('TFG_PRCVEN',MODEL_FIELD_VALID,{|oModel|At740VlVlr("TFG_MI","TFG_PRCVEN",oModel)})

oStrTFH:SetProperty('TFH_PRCVEN',MODEL_FIELD_OBRIGAT,.F.)
oStrTFH:SetProperty('TFH_PRCVEN',MODEL_FIELD_VALID,{|oModel|At740VlVlr("TFH_MC","TFH_PRCVEN",oModel)})

oStrTEV:SetProperty('TEV_UM',MODEL_FIELD_WHEN,{|| IsInCallStack('RunTrigger') .Or. FwFldGet('TEV_MODCOB') <> '2' } )

oModel := MPFormModel():New('TECA740',,{|oModel| At740TdOk(oModel) },{|oModel| At740Cmt( oModel ) }, {|a,b,c,d| At740Canc( a,b,c,d ) } )
oModel:SetDescription( STR0001 ) // 'Orçamento para Serviços'

oModel:addFields('TFJ_REFER',,oStrTFJ)

oModel:addGrid('TFL_LOC','TFJ_REFER',oStrTFL)
oModel:SetRelation('TFL_LOC', { { 'TFL_FILIAL', 'xFilial("TFJ")' }, { 'TFL_CODPAI', 'TFJ_CODIGO' } }, TFL->(IndexKey(1)) )

oModel:addGrid('TFF_RH','TFL_LOC',oStrTFF, {|oMdlG,nLine,cAcao,cCampo| PreLinTFF(oMdlG, nLine, cAcao, cCampo) },{|oMdlG,nLine,cAcao,cCampo| PosLinTFF(oMdlG, nLine, cAcao, cCampo)})
oModel:SetRelation('TFF_RH', { { 'TFF_FILIAL', 'xFilial("TFF")' }, { 'TFF_CODPAI', 'TFL_CODIGO' }, { 'TFF_LOCAL', 'TFL_LOCAL' } }, TFF->(IndexKey(1)) )

oModel:addGrid('ABP_BENEF','TFF_RH',oStrABP)
oModel:SetRelation('ABP_BENEF', { { 'ABP_FILIAL', 'xFilial("ABP")' }, { 'ABP_ITRH', 'TFF_COD' } }, ABP->(IndexKey(1)) )

oModel:addGrid('TFG_MI','TFF_RH',oStrTFG, {|oMdlG,nLine,cAcao,cCampo| PreLinTFG(oMdlG, nLine, cAcao, cCampo) },{|oMdlG,nLine,cAcao,cCampo| PosLinTFG(oMdlG, nLine, cAcao, cCampo)} )
oModel:SetRelation('TFG_MI', { { 'TFG_FILIAL', 'xFilial("TFG")' }, { 'TFG_CODPAI', 'TFF_COD' }, { 'TFG_LOCAL', 'TFL_LOCAL' } }, TFG->(IndexKey(1)) )

oModel:addGrid('TFH_MC','TFF_RH',oStrTFH, {|oMdlG,nLine,cAcao,cCampo| PreLinTFH(oMdlG, nLine, cAcao, cCampo) },{|oMdlG,nLine,cAcao,cCampo| PosLinTFH(oMdlG, nLine, cAcao, cCampo)} )
oModel:SetRelation('TFH_MC', { { 'TFH_FILIAL', 'xFilial("TFH")' }, { 'TFH_CODPAI', 'TFF_COD' }, { 'TFH_LOCAL', 'TFL_LOCAL' } }, TFH->(IndexKey(1)) )

oModel:addGrid('TFU_HE','TFF_RH',oStrTFU )
oModel:SetRelation('TFU_HE', { { 'TFU_FILIAL', 'xFilial("TFU")' }, { 'TFU_CODTFF', 'TFF_COD' }, { 'TFU_LOCAL', 'TFL_LOCAL' } }, TFU->(IndexKey(1)) )

oModel:addGrid('TFI_LE','TFL_LOC',oStrTFI, {|oMdlG,nLine,cAcao,cCampo| PreLinTFI(oMdlG, nLine, cAcao, cCampo) } )
oModel:SetRelation('TFI_LE', { { 'TFI_FILIAL', 'xFilial("TFI")' }, { 'TFI_CODPAI', 'TFL_CODIGO' }, { 'TFI_LOCAL', 'TFL_LOCAL' } }, TFI->(IndexKey(1)) )

oModel:addGrid('TEV_ADICIO','TFI_LE',oStrTEV, {|oMdlG,nLine,cAcao,cCampo| PreLinTEV(oMdlG, nLine, cAcao, cCampo) } )
oModel:SetRelation('TEV_ADICIO', { { 'TEV_FILIAL', 'xFilial("TEV")' }, { 'TEV_CODLOC', 'TFI_COD' } }, TEV->(IndexKey(1)) )

oModel:getModel('TFJ_REFER'):SetDescription(STR0004) // 'Ref. Proposta'
oModel:getModel('TFL_LOC'):SetDescription(STR0005) // 'Locais'
oModel:getModel('TFF_RH'):SetDescription(STR0006) // 'Recursos Humanos'
oModel:getModel('TFG_MI'):SetDescription(STR0007) // 'Materiais de Implantação'
oModel:getModel('TFH_MC'):SetDescription(STR0008) // 'Material de Consumo'
oModel:getModel('TFU_HE'):SetDescription(STR0031) // 'Hora Extra'
oModel:getModel('TFI_LE'):SetDescription(STR0009) // 'Locação de Equipamentos'
oModel:getModel('ABP_BENEF'):SetDescription(STR0010)  // 'Beneficios'
oModel:getModel('TEV_ADICIO'):SetDescription(STR0011)  // 'Cobrança da Locação'

oModel:getModel('TEV_ADICIO'):SetOptional(.T.)
oModel:getModel('TFI_LE'):SetOptional(.T.)
oModel:getModel('TFH_MC'):SetOptional(.T.)
oModel:getModel('TFG_MI'):SetOptional(.T.)
oModel:getModel('TFU_HE'):SetOptional(.T.)
oModel:getModel('ABP_BENEF'):SetOptional(.T.)
oModel:getModel('TFF_RH'):SetOptional(.T.)

If lChargeCalcs
	oModel:AddCalc( 'CALC_TFI', 'TFL_LOC', 'TFI_LE', 'TFI_TOTAL', 'TOT_LE', 'SUM', /*bCondition*/, /*bInitValue*/, STR0012 /*cTitle*/, /*bFormula*/) // 'Tot. Loc. Equipamento'
	
	oModel:AddCalc( 'CALC_TFF', 'TFL_LOC', 'TFF_RH', 'TFF_SUBTOT', 'TOT_RH', 'SUM', /*bCondition*/, /*bInitValue*/,STR0013 /*cTitle*/, /*bFormula*/)  // 'Tot. Rec. Humanos'
	oModel:AddCalc( 'CALC_TFF', 'TFL_LOC', 'TFF_RH', 'TFF_TOTMI', 'TOT_RHMI', 'SUM', /*bCondition*/, /*bInitValue*/,STR0014 /*cTitle*/, /*bFormula*/)  // 'Tot. Mat. Implantação'
	oModel:AddCalc( 'CALC_TFF', 'TFL_LOC', 'TFF_RH', 'TFF_TOTMC', 'TOT_RHMC', 'SUM', /*bCondition*/, /*bInitValue*/,STR0015 /*cTitle*/, /*bFormula*/)  // 'Tot. Mat. Consumo'
	
	oModel:AddCalc( 'CALC_TFG', 'TFF_RH', 'TFG_MI', 'TFG_TOTAL', 'TOT_MI', 'SUM', /*bCondition*/, /*bInitValue*/,STR0014 /*cTitle*/, /*bFormula*/)  // 'Tot. Mat. Implantação'
	oModel:AddCalc( 'CALC_TFH', 'TFF_RH', 'TFH_MC', 'TFH_TOTAL', 'TOT_MC', 'SUM', /*bCondition*/, /*bInitValue*/,STR0015 /*cTitle*/, /*bFormula*/)  // 'Tot. Mat. Consumo'
	oModel:AddCalc( 'CALC_TEV', 'TFI_LE', 'TEV_ADICIO', 'TEV_SUBTOT', 'TOT_ADICIO', 'SUM', /*bCondition*/, /*bInitValue*/,STR0016 /*cTitle*/, /*bFormula*/)  // 'Tot. Cobrança Loc. Equip.'
	
	oModel:AddCalc( 'CALC_TFL', 'TFJ_REFER', 'TFL_LOC', 'TFL_TOTRH', 'TOT_RH', 'SUM', /*bCondition*/, /*bInitValue*/,STR0017 /*cTitle*/, /*bFormula*/)  // 'Geral RH'
	oModel:AddCalc( 'CALC_TFL', 'TFJ_REFER', 'TFL_LOC', 'TFL_TOTMI', 'TOT_MI', 'SUM', /*bCondition*/, /*bInitValue*/,STR0018 /*cTitle*/, /*bFormula*/)  // 'Geral MI'
	oModel:AddCalc( 'CALC_TFL', 'TFJ_REFER', 'TFL_LOC', 'TFL_TOTMC', 'TOT_MC', 'SUM', /*bCondition*/, /*bInitValue*/,STR0019 /*cTitle*/, /*bFormula*/)  // 'Geral MC'
	oModel:AddCalc( 'CALC_TFL', 'TFJ_REFER', 'TFL_LOC', 'TFL_TOTLE', 'TOT_LE', 'SUM', /*bCondition*/, /*bInitValue*/,STR0020 /*cTitle*/, /*bFormula*/)  // 'Geral LE'
	oModel:AddCalc( 'CALC_TFL', 'TFJ_REFER', 'TFL_LOC', 'TFL_TOTAL', 'TOT_GERAL', 'SUM', /*bCondition*/, /*bInitValue*/,STR0021 /*cTitle*/, /*bFormula*/) // 'Geral Proposta'
	
	// --------------------------------------------------------------
	//  Totais que são exibidos na interface
	// 
	oModel:AddCalc( 'TOTAIS', 'TFJ_REFER', 'TFL_LOC', 'TFL_TOTRH', 'TOT_RH', 'FORMULA',{||.T.} /*bCondition*/, /*bInitValue*/,STR0017 /*cTitle*/,{|oModel| oModel:GetValue("CALC_TFL","TOT_RH")} /*bFormula*/) // 'Geral RH'
	oModel:AddCalc( 'TOTAIS', 'TFJ_REFER', 'TFL_LOC', 'TFL_TOTMI', 'TOT_MI', 'FORMULA',{||.T.} /*bCondition*/, /*bInitValue*/,STR0018 /*cTitle*/,{|oModel| oModel:GetValue("CALC_TFL","TOT_MI")} /*bFormula*/)  // 'Geral MI'
	oModel:AddCalc( 'TOTAIS', 'TFJ_REFER', 'TFL_LOC', 'TFL_TOTMC', 'TOT_MC', 'FORMULA',{||.T.} /*bCondition*/, /*bInitValue*/,STR0019 /*cTitle*/,{|oModel| oModel:GetValue("CALC_TFL","TOT_MC")} /*bFormula*/)  // 'Geral MC'
	oModel:AddCalc( 'TOTAIS', 'TFJ_REFER', 'TFL_LOC', 'TFL_TOTLE', 'TOT_LE', 'FORMULA',{||.T.} /*bCondition*/, /*bInitValue*/,STR0020 /*cTitle*/,{|oModel| oModel:GetValue("CALC_TFL","TOT_LE")} /*bFormula*/)  // 'Geral LE'

	oModel:AddCalc( 'TOTAIS', 'TFJ_REFER', 'TFL_LOC', 'TFL_TOTAL', 'TOT_GERAL', 'FORMULA',{||.T.} /*bCondition*/, /*bInitValue*/,STR0021 /*cTitle*/, ;
		{|oModel| oModel:GetValue("TOTAIS","TOT_RH")+oModel:GetValue("TOTAIS","TOT_MI")+oModel:GetValue("TOTAIS","TOT_MC")+oModel:GetValue("TOTAIS","TOT_LE")} /*bFormula*/)  // 'Geral Proposta'
	//--------------------- fim dos totais exibidos --------------------------------------
	
	oMdlCalc := oModel:GetModel("TOTAIS")		
	oMdlCalc:AddEvents("TOTAIS","TOT_GERAL","",{||.T.})
	
EndIf

oModel:SetActivate( {|oModel| InitDados( oModel ) } )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} At740GtDes
	Função para cálculo dos valores gerais da proposta

@since   	04/10/2013
@version 	P11.90
/*/
//-------------------------------------------------------------------
Function At740GtDes()

Local oModel := FwModelActive()
Local oMdlCalc := oModel:GetModel("TOTAIS")
	
oMdlCalc:LoadValue('TOT_RH',(oMdlCalc:GetValue('TOT_RH')),.T.)
oMdlCalc:LoadValue('TOT_MI',(oMdlCalc:GetValue('TOT_MI')),.T.)
oMdlCalc:LoadValue('TOT_MC',(oMdlCalc:GetValue('TOT_MC')),.T.)
oMdlCalc:LoadValue('TOT_LE',(oMdlCalc:GetValue('TOT_LE')),.T.)	

oMdlCalc:LoadValue('TOT_GERAL',oMdlCalc:GetValue('TOT_RH')+oMdlCalc:GetValue('TOT_MI')+oMdlCalc:GetValue('TOT_MC')+oMdlCalc:GetValue('TOT_LE'),.T.)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
	Definição da interface

@since   	10/09/2013
@version 	P11.90

/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oView   := Nil
Local oModel  := If( oCharge <> NIl, oCharge, ModelDef() )
Local lConExt := IsInCallStack("At870GerOrc")
Local cMenuRH := ""
Local cMenuMI := ""
Local cMenuMC := ""

Local oStrTFJ  := FWFormStruct(2, 'TFJ', {|cCpo| At740SelFields( 'TFJ', Alltrim(cCpo) ) } )
Local oStrTFL  := FWFormStruct(2, 'TFL', {|cCpo| At740SelFields( 'TFL', Alltrim(cCpo) ) } )
Local oStrTFF  := FWFormStruct(2, 'TFF', {|cCpo| At740SelFields( 'TFF', Alltrim(cCpo) ) } )
Local oStrABP  := FWFormStruct(2, 'ABP', {|cCpo| At740SelFields( 'ABP', Alltrim(cCpo) ) } )
Local oStrTFG  := FWFormStruct(2, 'TFG', {|cCpo| At740SelFields( 'TFG', Alltrim(cCpo) ) } )
Local oStrTFH  := FWFormStruct(2, 'TFH', {|cCpo| At740SelFields( 'TFH', Alltrim(cCpo) ) } )
Local oStrTFI  := FWFormStruct(2, 'TFI', {|cCpo| At740SelFields( 'TFI', Alltrim(cCpo) ) } )
Local oStrTFU  := FWFormStruct(2, 'TFU', {|cCpo| At740SelFields( 'TFU', Alltrim(cCpo) ) } )
Local oStrTEV  := FWFormStruct(2, 'TEV', {|cCpo| At740SelFields( 'TEV', Alltrim(cCpo) ) } )

Local oStrCalc := FWCalcStruct( oModel:GetModel('TOTAIS') )

If IsInCallStack("At870Revis") .Or. lConExt
	oStrTFJ:SetProperty('*', MVC_VIEW_CANCHANGE, .F.)
EndIf

oView := FWFormView():New()

oView:SetModel(oModel)
oView:AddField('VIEW_REFER', oStrTFJ, 'TFJ_REFER' )
oView:AddGrid('VIEW_LOC'   , oStrTFL, 'TFL_LOC')
oView:AddGrid('VIEW_RH'    , oStrTFF, 'TFF_RH')

oView:AddGrid('VIEW_MI'    , oStrTFG, 'TFG_MI')
oView:AddGrid('VIEW_MC'    , oStrTFH, 'TFH_MC')

If !lConExt
	oView:AddGrid('VIEW_BENEF' , oStrABP, 'ABP_BENEF')
	oView:AddGrid('VIEW_HE'    , oStrTFU, 'TFU_HE')	
	oView:AddGrid('VIEW_LE'    , oStrTFI, 'TFI_LE')
	oView:AddGrid('VIEW_ADICIO', oStrTEV, 'TEV_ADICIO')
EndIf

oView:AddField('VIEW_CALC' ,oStrCalc, 'TOTAIS')

oStrTFF:RemoveField("TFF_CALCMD")

// Adiciona as visões na tela
oView:CreateHorizontalBox( 'TOP'   , 30 )
oView:CreateHorizontalBox( 'MIDDLE', 60 )
oView:CreateHorizontalBox( 'DOWN'  , 10 )


oView:CreateFolder( 'ABAS', 'MIDDLE')
oView:AddSheet('ABAS','ABA01',STR0022)  // 'Locais de Atendimento'
oView:AddSheet('ABAS','ABA02',STR0006)  // 'Recursos Humanos'
If !lConExt
	oView:AddSheet('ABAS','ABA03',STR0009)  // 'Locação de Equipamentos'
EndIf

// cria as abas e sheet para incluir
oView:CreateHorizontalBox( 'ID_ABA01' , 100,,, 'ABAS', 'ABA01' ) // Define a área de Locais
oView:CreateHorizontalBox( 'ID_ABA02' , 060,,, 'ABAS', 'ABA02' ) // Define a área de RH
oView:CreateHorizontalBox( 'ID_ABA02A', 040,,, 'ABAS', 'ABA02' ) // área dos acionais relacionados com RH 

	// cria folder e sheets para Abas de Material Consumo, Implantação e Benefícios
	oView:CreateFolder( 'RH_ABAS', 'ID_ABA02A')
	oView:AddSheet('RH_ABAS','RH_ABA02',STR0007) // 'Materiais de Implantação'
	oView:AddSheet('RH_ABAS','RH_ABA03',STR0008) // 'Materiais de Consumo'
	If !lConExt	
		oView:AddSheet('RH_ABAS','RH_ABA01',STR0023) // 'Benefícios RH'
		oView:AddSheet('RH_ABAS','RH_ABA04',STR0031) // 'Hora Extra'
	EndIf
	
If !lConExt
	oView:CreateHorizontalBox( 'ID_RH_01' , 100,,, 'RH_ABAS', 'RH_ABA01' ) // Define a área de Benefícios item de Rh
	oView:CreateHorizontalBox( 'ID_RH_04' , 100,,, 'RH_ABAS', 'RH_ABA04' ) // Define a área da Hora Extra
EndIf

oView:CreateHorizontalBox( 'ID_RH_02' , 100,,, 'RH_ABAS', 'RH_ABA02' ) // Define a área de Materiais de Implantação
oView:CreateHorizontalBox( 'ID_RH_03' , 100,,, 'RH_ABAS', 'RH_ABA03' ) // Define a área de Materiais de Consumo

If !lConExt
	oView:CreateHorizontalBox( 'ID_ABA03' , 070,,, 'ABAS', 'ABA03' ) // Define a área de Locação de Equipamentos
	oView:CreateHorizontalBox( 'ID_ABA03A', 030,,, 'ABAS', 'ABA03' )
EndIf

// Faz a amarração das VIEWs dos modelos com as divisões na interface
oView:SetOwnerView( 'VIEW_REFER' , 'TOP'    ) // Cabeçalho
oView:SetOwnerView('VIEW_CALC','DOWN') // Totais
oView:SetOwnerView( 'VIEW_LOC'  , 'ID_ABA01')  // Grid Locais

oView:SetOwnerView( 'VIEW_RH'  , 'ID_ABA02')  // Grid RH

	If !lConExt	
		oView:SetOwnerView( 'VIEW_BENEF', 'ID_RH_01')  // Grid Benefícios
		oView:SetOwnerView( 'VIEW_HE'   , 'ID_RH_04')  // Grid Hora Extra
	EndIf
	
	oView:SetOwnerView( 'VIEW_MI'   , 'ID_RH_02')  // Grid Materiais de Implantação
	oView:SetOwnerView( 'VIEW_MC'   , 'ID_RH_03')  // Grid Materiais de Consumo
	
If !lConExt
	oView:SetOwnerView( 'VIEW_LE'  , 'ID_ABA03')  // Grid Locação de Equipamentos
		oView:SetOwnerView( 'VIEW_ADICIO'  , 'ID_ABA03A')
		oView:EnableTitleView('VIEW_ADICIO', STR0011)  // 'Cobrança da Locação'
EndIf	

oView:AddIncrementField('VIEW_MC' , 'TFH_ITEM' )
oView:AddIncrementField('VIEW_MI' , 'TFG_ITEM' )
oView:AddIncrementField('VIEW_RH' , 'TFF_ITEM' )
oView:SetAfterViewActivate({|oView| At740Refre(oView)}) 

SetKey( VK_F4, { || AT740F4() } )

If !lConExt 
	oView:AddIncrementField('VIEW_BENEF' , 'ABP_ITEM' )
	oView:AddIncrementField('VIEW_ADICIO' , 'TEV_ITEM' ) 
	oView:AddIncrementField('VIEW_LE' , 'TFI_ITEM' )
EndIf 
 
oView:AddUserButton(STR0032,"",{|oModel| TECA998(oModel)},,,) // "Planilha Preço"
oView:AddUserButton(STR0033,"",{|oModel| At740CpCal(oModel)},,,) //"Copiar Cálculo"
oView:AddUserButton(STR0034,"",{|oModel| At740ClCal(oModel)},,,) //"Colar Cálculo"

// Botões para adicionar os itens de cortesia
If ! IsInCallStack("TECA270")	
	
	cMenuRH := If( lConExt, STR0056, STR0057 ) //"Rec.Hum. Extra"#"Cortesia Rec.Hum."
	cMenuMI := If( lConExt, STR0058, STR0059 ) //"Mat.Imp. Extra"#"Cortesia Mat.Imp."
	cMenuMC := If( lConExt, STR0060, STR0061 ) //"Mat.Con. Extra"#"Cortesia Mat.Con."

	oView:AddUserButton(cMenuRH,"",{|oModel| At740Cortesia(oModel,"002")},,,) 
	oView:AddUserButton(cMenuMI,"",{|oModel| At740Cortesia(oModel,"003")},,,) 
	oView:AddUserButton(cMenuMC,"",{|oModel| At740Cortesia(oModel,"004")},,,) 
	
EndIf

Return oView

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740SelFields
	Filtra os campos de controle da rotina para não serem exibidos na view
@sample 	At740SelFields() 
@since		27/11/2013       
@version	P11.90
@param   	cTab, Caracter, Código da tabela a ter o campo avaliado
@param   	cCpoAval, Caracter, Código do campo a ser avaliado

@return 	lRet, Logico, define se o campo deve ser apresentado na view
/*/
//------------------------------------------------------------------------------
Function At740SelFields( cTab, cCpoAval )

Local lRet  := .T.

If !Empty( cTab ) .And. !Empty( cCpoAval )
	If cTab == 'TFJ'
		
		lRet := !( cCpoAval $ 'TFJ_PROPOS#TFJ_PREVIS#TFJ_ENTIDA#TFJ_ITEMRH#TFJ_ITEMMI#TFJ_ITEMMI#TFJ_DESCON' )
		lRet := lRet .And. !( cCpoAval $ 'TFJ_ITEMMC#TFJ_ITEMLE#TFJ_CONTRT#TFJ_CONREV#TFJ_STATUS#TFJ_TOTRH#TFJ_TOTMI#TFJ_TOTMC#TFJ_TOTLE#TFJ_CODVIS' )
	
	ElseIf cTab == 'TFL'
	
		lRet := !( cCpoAval $ 'TFL_CODIGO#TFL_CODPAI#TFL_CONTRT#TFL_CONREV#TFL_PLAN#TFL_CODSUB' )
		lRet := lRet .And. !( cCpoAval $ 'TFL_ITPLRH#TFL_ITPLMI#TFL_ITPLMC#TFL_ITPLLE' )
	
	ElseIf cTab == 'TFF'
	
		lRet := !( cCpoAval $ 'TFF_COD#TFF_LOCAL#TFF_CODPAI#TFF_CONTRT#TFF_CONREV#TFF_CODSUB#TFF_COBCTR' )
	
	ElseIf cTab == 'TFI'
	
		lRet := !( cCpoAval $ 'TFI_COD#TFI_LOCAL#TFI_OK#TFI_SEPARA#TFI_CODPAI#TFI_CONTRT#TFI_CONREV#TFI_CODSUB' )
	
	ElseIf cTab == 'ABP'
	
		lRet := !( cCpoAval $ 'ABP_COD#ABP_REVISA#ABP_CODPRO#ABP_ENTIDA#ABP_ITRH#ABP_ITEMPR' )
	
	ElseIf cTab == 'TFG'
	
		lRet := !( cCpoAval $ 'TFG_COD#TFG_LOCAL#TFG_CODPAI#TFG_SLD#TFG_CODSUB#TFG_COBCTR' )
	
	ElseIf cTab == 'TFH'
	
		lRet := !( cCpoAval $ 'TFH_COD#TFH_LOCAL#TFH_CODPAI#TFH_SLD#TFH_CODSUB#TFH_COBCTR' )
	
	ElseIf cTab == 'TFU'
	
		lRet := !( cCpoAval $ 'TFU_CODIGO#TFU_CODTFF#TFU_LOCAL' )
	
	ElseIf cTab == 'TEV'
		
		lRet := !( cCpoAval $ 'TEV_CODLOC#TEV_SLD' )
		
	Else
	
		lRet := .F.
		
	EndIf

Else
	lRet := .F.
EndIf

Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740SubTot
	Inicializa o subtotal da linha
@sample 	At740SubTot() 
@since		12/09/2013       
@version	P11.90
@return 	nValor, NUMERIC, valor da multiplicação do preço unitário com a quantidade
/*/
//------------------------------------------------------------------------------
Function At740SubTot()

Local nValor     := 0
Local oMdlAtivo  := FwModelActive()
Local oMdlGrid   := Nil

If oMdlAtivo <> Nil .And. oMdlAtivo:GetId()=="TECA740"
	
	oMdlGrid := oMdlAtivo:GetModel( "TEV_ADICIO" )
	
	If oMdlGrid:GetLine()<>0
		
		nValor := FWFLDGET("TEV_VLRUNI") * FWFLDGET("TEV_QTDE")
	EndIf

EndIf

Return nValor

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740Cmt
	Realizar a gravação dos dados
@sample 	At740Cmt() 
@since		20/09/2013       
@version	P11.90
@return 	oModel, Object, instância do modelo de dados MpFormModel
/*/
//------------------------------------------------------------------------------
Static Function At740Cmt( oModel )

Local lRet := .T.
Local aCriaSb2 := {}

Local nLocais := 0
Local nRHs    := 0
Local nMateriais := 0
Local lSeqTrn    := (TFF->(FieldPos("TFF_SEQTRN"))>0)

Local aRows    := {}
Local aItemRH  := {}

If At740GCmt()
	//----------------------------------------------------------
	//  Identifica os produtos que ainda não estão com o saldo inicial
	// criado
	DbSelectArea('SB1')
	SB1->( DbSetOrder( 1 ) ) // B1_FILIAL+B1_COD

	DbSelectArea('SB2')
	SB2->( DbSetOrder( 1 ) ) // B2_FILIAL+B2_COD+B2_LOCAL
	
	aRows := FwSaveRows()
	
	For nLocais := 1 To oModel:GetModel('TFL_LOC'):Length()
		
		oModel:GetModel('TFL_LOC'):GoLine( nLocais )
		
		For nRHs := 1 To oModel:GetModel('TFF_RH'):Length()
			
			oModel:GetModel('TFF_RH'):GoLine( nRHs )
			
			For nMateriais := 1 To oModel:GetModel('TFG_MI'):Length()
				
				oModel:GetModel('TFG_MI'):GoLine( nMateriais )
				
				If !oModel:GetModel('TFG_MI'):IsDeleted() .And. ;
					SB1->( DbSeek( xFilial('SB1')+oModel:GetModel('TFG_MI'):GetValue('TFG_PRODUT') ) ) .And. ;
					SB2->( !DbSeek( xFilial('SB2')+SB1->(B1_COD+B1_LOCPAD) ) ) .And. ;
					aScan( aCriaSb2, {|pos| pos[1]==SB1->B1_COD } ) == 0
					
					aAdd( aCriaSb2, { SB1->B1_COD, SB1->B1_LOCPAD } )
				EndIf
				
			Next nMateriais
			
			For nMateriais := 1 To oModel:GetModel('TFH_MC'):Length()
				oModel:GetModel('TFH_MC'):GoLine( nMateriais )
				
				If !oModel:GetModel('TFH_MC'):IsDeleted() .And. ;
					SB1->( DbSeek( xFilial('SB1')+oModel:GetModel('TFH_MC'):GetValue('TFH_PRODUT') ) ) .And. ;
					SB2->( !DbSeek( xFilial('SB2')+SB1->(B1_COD+B1_LOCPAD) ) ) .And. ;
					aScan( aCriaSb2, {|pos| pos[1]==SB1->B1_COD } ) == 0
					
					aAdd( aCriaSb2, { SB1->B1_COD, SB1->B1_LOCPAD } )
				EndIf
			Next nMateriais
			
			If oModel:GetModel("TFF_RH"):GetValue("TFF_COBCTR") == "2" .And. ;
				IsInCallStack("At870GerOrc") // Verifica as operações dos itens extras do contrato
			
				lRecLock := At740VldTFF(	oModel:GetModel("TFL_LOC"):GetValue("TFL_CONTRT"),;
											oModel:GetModel("TFF_RH"):GetValue("TFF_COD"),;
											xFilial("TFF", cFilAnt) ) 		
			
				Aadd(aItemRH,{ oModel:GetModel("TFF_RH"):GetValue("TFF_PRODUT"),;
								 oModel:GetModel("TFF_RH"):GetValue("TFF_CARGO")	,;
								 oModel:GetModel("TFF_RH"):GetValue("TFF_FUNCAO"),;
								 oModel:GetModel("TFF_RH"):GetValue("TFF_PERINI"),;
								 oModel:GetModel("TFF_RH"):GetValue("TFF_PERFIM"),;
								 oModel:GetModel("TFF_RH"):GetValue("TFF_TURNO")	,;
								 oModel:GetModel("TFF_RH"):GetValue("TFF_QTDVEN"),;
								 oModel:GetModel("TFF_RH"):GetValue("TFF_COD"),; 
								 If( lSeqTrn, oModel:GetModel("TFF_RH"):GetValue("TFF_SEQTRN"), "" ),;
								 lRecLock,;
								 xFilial("TFF", cFilAnt) } )	
								
			EndIf	
			
		
		Next nRHs
		
		If Len(aItemRH) > 0 // Cria a configuração de alocação para os itens extras
			At850CnfAlc(	oModel:GetModel("TFL_LOC"):GetValue("TFL_CONTRT"),;
						 	oModel:GetModel("TFL_LOC"):GetValue("TFL_LOCAL"), aItemRH )
		Endif
		 
	Next nLocais
	
	FwRestRows( aRows )
	
	lRet := FwFormCommit( oModel )
	
	//--------------------------------------------
	//  Cria o saldo inicial dos produtos não encontrados na SB2
	For nMateriais := 1 To Len( aCriaSb2 )
		CriaSb2( aCriaSb2[nMateriais,1], aCriaSb2[nMateriais,2] )
	Next nMateriais
Else
	
	cXmlDados := ( oModel:GetXmlData() )
EndIf

If Type('nSaveSx8Len') <> 'U'
	While ( GetSx8Len() > nSaveSx8Len )
		ConfirmSX8()
	End	
EndIf

cXmlCalculo  := ''

Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740Canc
	Bloco no momento de cancelamento dos dados da rotina
@sample 	At740Canc() 
@since		03/10/2013       
@version	P11.90
@return 	oModel, Object, Classo do modelo de dados MpFormModel
/*/
//------------------------------------------------------------------------------
Static Function At740Canc( a,b,c,d )

If Type('nSaveSx8Len') <> 'U'
	While ( GetSx8Len() > nSaveSx8Len )
		RollBackSX8()
	End	
EndIf

cXmlCalculo  := ''

Return .T.

//------------------------------------------------------------------------------
/*/{Protheus.doc} AtIniPadMvc
	Função para inicializador padrão genérico de descrição ou conteúdos relacionados
a uma chave

@sample 	AtIniPadMvc( "TECA740", "TEV_ADICIO", cTab, nInd, cKey, cCampo, cFormula )
@sample 	AtIniPadMvc( "TECA740", "TEV_ADICIO", , , , , 'FWFLDGET("TEV_VLRUNI") * FWFLDGET("TEV_QTDE")' )

@since		23/09/2013       
@version	P11.90

@return 	xConteudo, Qualquer, retorna o conteúdo conforme a pesquisa ou tipo do campo

@param  	cIdMdlMain, Objeto, id do objeto do modelo de dados principal
@param  	cIdMdlGrd, Objeto, id do objeto do modelo do grid
@param  	cCampo, Caracter, Conteúdo a ser retornado quando a pesquisa ocorrer com sucesso
				ou o campo alvo para recepção do valor (quando usado fórmula)
@param  	cTab, Caracter, nome da tabela para pesquisa
@param  	nInd, Numerico, índice para ordem na busca do registro
@param  	cKey, Caracter, chave de pesquisa do registro
@param  	cFormula, Caracter, conteúdo para ser macro executado
/*/
//------------------------------------------------------------------------------
Function AtIniPadMvc( cIdMdlMain, cIdMdlGrd, cCampo, cTab, nInd, cKey, cFormula, cTipoDefault )

Local xConteudo := Nil
Local cTipo     := ""
Local oMdlAtivo := FwModelActive()

cTipo := If( cCampo<>Nil, GetSx3Cache( PadR( cCampo, 10 ), 'X3_TIPO' ), If( cTipoDefault<>Nil, cTipoDefault, Nil ) )

If !Empty(cTipo)
	If cTipo $ 'C#M'
		xConteudo := ''		
	ElseIf cTipo == 'N'
		xConteudo := 0	
	ElseIf cTipo == 'D'
		xConteudo := CtoD('')	
	ElseIf cTipo == 'L'
		xConteudo := .F.		
	EndIf
Else 	
	xConteudo := ''
EndIf

If oMdlAtivo <> Nil .And. oMdlAtivo:GetId() == cIdMdlMain .And. ;
	oMdlAtivo:GetModel( cIdMdlGrd ) <> Nil .And. oMdlAtivo:GetModel( cIdMdlGrd ):GetOperation() <> MODEL_OPERATION_INSERT

	If oMdlAtivo:GetModel( cIdMdlGrd ):GetLine() == 0 // a linha posicionada do grid
		
		If !Empty( cFormula )
			
			If !( 'FWFLDGET' $ Upper( cFormula ) )  // verifica se tem get de conteúdo da linha do model
				xConteudo := &cFormula
			EndIf
		Else
			
			cKey := &cKey
			xConteudo := GetAdvFVal( cTab, cCampo, cKey, nInd, xConteudo )
		EndIf
	
	Else
		
		If !Empty( cFormula )
		
			xConteudo := &cFormula
		
		EndIf
		
	EndIf
	
EndIf

Return xConteudo

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740TrgGer
	Função para preencher o conteúdo de grids superiores com a somatória

@sample 	At740TrgGer( "CALC_TFH", "TOT_MC", "TFF_RH", "TFF_TOTMC" )

@since		23/09/2013       
@version	P11.90

/*/
//------------------------------------------------------------------------------
Function At740TrgGer( cMdlCalc, cCpoTot, cMdlCDom, cCpoCDOM, cCpoDesc )

Local nValor := 0
Local oMdl   := FwModelActive()

Default cCpoDesc := ''

If oMdl:GetId()=='TECA740'
	nValor := oMdl:GetModel( cMdlCalc ):GetValue( cCpoTot )
	
	If !Empty( cCpoDesc )
		nValor := ( nValor * ( 1 - ( oMdl:GetModel( cMdlCDom ):GetValue( cCpoDesc ) / 100 ) ) )
	EndIf
	
	oMdl:GetModel( cMdlCDom ):SetValue( cCpoCDOM, nValor )
EndIf

Return 0


//------------------------------------------------------------------------------
/*/{Protheus.doc} At740TrgABN
	

@sample 	At740TrgABN()

@since		23/09/2013       
@version	P11.90

/*/
//------------------------------------------------------------------------------
Function At740TrgABN()

Local cCodAbn  := ""
Local cRetABN	 := ""
Local oMdl   	 := FwModelActive()
Local aAreaABN := ABN->(GetArea())

If oMdl:GetId()=="TECA740"

	cCodAbn := oMdl:GetModel( "TFU_HE" ):GetValue( "TFU_CODABN" )
	
	ABN->(dbSetOrder(1))
	If ABN->(dbSeek(xFilial("ABN")+cCodAbn))
		cRetABN := ABN->ABN_DESC
	EndIf
	
EndIf

RestArea(aAreaABN)

Return(cRetABN)

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740TrgTEV
	Dispara o preenchimento do campo de unidade de medida
@sample 	At740TrgTEV()

@since		23/09/2013       
@version	P11.90

@param   	cCpoOrigem, Caracter, Id do campo que disparou o gatilho
@return  	xRet, Qualquer, conteúdo a ser inserido no contra-domínio
/*/
//------------------------------------------------------------------------------
Function At740TrgTEV( cCpoOrigem )

Local xRet := Nil

If cCpoOrigem == 'TEV_MODCOB'

	If M->TEV_MODCOB == '2'  // Modo de Cobrança igual a disponibilidade
		xRet := 'UN'
	Else
		xRet := '  '
	EndIf

EndIf

Return xRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740DeBenefi
	Função executada no gatilho do código do benefício para captura da descrição

@sample 	At740DeBenefi()

@since		27/11/2013       
@version	P11.90
/*/
//------------------------------------------------------------------------------
Function At740DeBenefi()

Local cRet := ' '

DbSelectArea('SX5')
SX5->( DbSetOrder( 1 ) )

If SX5->( DbSeek( xFilial("SX5")+"AZ"+M->ABP_BENEFI) )
	cRet := X5Descri()
EndIf

Return cRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} InitDados
	

@sample 	InitDados(  )

@since		23/09/2013
@version	P11.90

@param  	oMdlGer, Objeto, objeto geral do model que será alterado

/*/
//------------------------------------------------------------------------------
Static Function InitDados ( oMdlGer )

Local oMdlLoc	:= oMdlGer:GetModel("TFL_LOC")
Local oMdlRh	:= oMdlGer:GetModel("TFF_RH")
Local nLinLoc	:= 0
Local nLinRh	:= 0
Local aSaveRows := {}

Local nTotGerMI := 0
Local nTotGerMC := 0
Local nTotGerLE := 0
Local nTotGerRH := 0
Local nTotGeral := 0
Local nTotMI    := 0
Local nTotMC    := 0
Local nTotal    := 0

aSaveRows := FwSaveRows()

For nLinLoc := 1 To oMdlLoc:Length()

	oMdlLoc:GoLine( nLinLoc )
	
	If !oMdlLoc:IsDeleted()
	
		For nLinRh := 1 to oMdlRh:Length()
		
			oMdlRh:GoLine( nLinRh )
			
			If !oMdlRh:IsDeleted()
			
				nTotMI := At600IniTot( 'TFG_MI', 'TFG_TOTAL' )
				nTotMC := At600IniTot( 'TFH_MC', 'TFH_TOTAL' )
								
				At740Set(oMdlRh, 'TFF_TOTMI', nTotMI )
				At740Set(oMdlRh, 'TFF_TOTMC', nTotMC )
				At740Set(oMdlRh, 'TFF_SUBTOT', FwFldGet('TFF_PRCVEN') * FwFldGet('TFF_QTDVEN') )
								
				nTotal	:= At740InPad()
				At740Set(oMdlRh, 'TFF_TOTAL', nTotal )				
				
			EndIf
			
		Next nLinRh
		
		nTotGerMI	:= At600IniTot( 'TFF_RH', 'TFF_TOTMI' )
		nTotGerMC	:= At600IniTot( 'TFF_RH', 'TFF_TOTMC' )
		nTotGerLE	:= At600IniTot( 'TFI_LE', 'TFI_TOTAL' )
		
		nTotGerRH := oMdlLoc:GetValue( 'TFL_TOTRH' )
		At740Set(oMdlLoc, 'TFL_TOTMI', nTotGerMI )
		At740Set(oMdlLoc, 'TFL_TOTMC', nTotGerMC )
		At740Set(oMdlLoc, 'TFL_TOTLE', nTotGerLE )
		
		nTotGeral := nTotGerRH + nTotGerMI + nTotGerMC + nTotGerLE
		
		At740Set(oMdlLoc, 'TFL_TOTAL', nTotGeral )
					
	EndIf

Next nLinLoc
If  oMdlGer:GetModel('TOTAIS')<>NIL
	At740Set(oMdlGer:GetModel("TFJ_REFER"), 'TFJ_TOTRH', oMdlGer:GetModel('TOTAIS'):GetValue('TOT_RH'))
	At740Set(oMdlGer:GetModel("TFJ_REFER"), 'TFJ_TOTMI', oMdlGer:GetModel('TOTAIS'):GetValue('TOT_MI'))
	At740Set(oMdlGer:GetModel("TFJ_REFER"), 'TFJ_TOTMC', oMdlGer:GetModel('TOTAIS'):GetValue('TOT_MC'))
	At740Set(oMdlGer:GetModel("TFJ_REFER"), 'TFJ_TOTLE', oMdlGer:GetModel('TOTAIS'):GetValue('TOT_LE'))
EndIf

FwRestRows( aSaveRows )

If oMdlGer:GetOperation() <> MODEL_OPERATION_INSERT
	oMdlGer:GetModel('TFL_LOC'):GoLine( 1 )

ElseIf oMdlGer:GetOperation() <> MODEL_OPERATION_VIEW
	oMdlGer:lModify := .F.
EndIf

If IsInCallStack("At870GerOrc") // Verifica as operações dos itens extras do contrato
	
	oMdlGer:GetModel("TFL_LOC"):SetNoInsertLine(.T.)
	oMdlGer:GetModel("TFL_LOC"):SetNoDeleteLine(.T.)
	oMdlGer:GetModel("TFL_LOC"):SetNoUpdateLine(.T.)
	
	oMdlGer:GetModel("TFF_RH"):SetNoInsertLine(.T.)
	oMdlGer:GetModel("TFF_RH"):SetNoDeleteLine(.T.)
	oMdlGer:GetModel("TFF_RH"):SetNoUpdateLine(.T.)
		
	oMdlGer:GetModel("TFG_MI"):SetNoInsertLine(.T.)
	oMdlGer:GetModel("TFG_MI"):SetNoDeleteLine(.T.)
	oMdlGer:GetModel("TFG_MI"):SetNoUpdateLine(.T.)
	
	oMdlGer:GetModel("TFH_MC"):SetNoInsertLine(.T.)
	oMdlGer:GetModel("TFH_MC"):SetNoDeleteLine(.T.)
	oMdlGer:GetModel("TFH_MC"):SetNoUpdateLine(.T.)

EndIf


Return

Static Function At740Set(oModel, cField, xValue)
	Local lRet := .T.
	If oModel:GetOperation() == MODEL_OPERATION_VIEW
		oModel:LoadValue( cField, xValue )
	Else
		lRet := oModel:SetValue( cField, xValue )
	EndIf
Return
//------------------------------------------------------------------------------
/*/{Protheus.doc} At600IniTot
	

@sample 	AT600INITOT( "TFH_MC", "TFH_TOTAL" )

@since		23/09/2013
@version	P11.90

/*/
//------------------------------------------------------------------------------
Static Function At600IniTot( cMdlAlvo, cCpoSoma )

Local nValor    := 0
Local oMdlGer   := FwModelActive()
Local oMdlGrid  := Nil
Local nLinhaMdl := 0

Local aSaveRows := {}

If oMdlGer <> Nil .And. oMdlGer:GetId()=='TECA740'
	
	aSaveRows := FwSaveRows()
	
	oMdlGrid := oMdlGer:GetModel(cMdlAlvo)
	
	// ----------------------------------------------------
	//   Varre as linhas do grid para capturar o conteúdo dos campos
	For nLinhaMdl := 1 To oMdlGrid:Length()
		
		oMdlGrid:GoLine( nLinhaMdl )
	
		If !oMdlGrid:IsDeleted()
			
			nValor += oMdlGrid:GetValue(cCpoSoma)
			
		EndIf
	
	Next nLinhaMdl
	
	FwRestRows( aSaveRows )

EndIf

Return nValor

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740CpyMdl
	Realiza a cópia dos dados de um modelo para outro
evitando sobrepor conteudo de alguns campos, informados na exceção

@sample 	At740CpyMdl

@since		23/09/2013
@version	P11.90

/*/
//------------------------------------------------------------------------------
Function At740CpyMdl( oObjFrom, oObjTo )

Local lRet      := .T.

FillModel( @lRet, 'TFJ_REFER', oObjFrom, @oObjTo )

Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} FillModel
	Função para preenchimento dos dados do modelo indicado pelos parâmetros e 
identifica a necessidade de preenchimento de grid/modelos filhos

@sample 	FillModel

@since		23/09/2013
@version	P11.90

@param 		lRet, Logico, indice/define o status do processamento pela rotina (referência)
@param 		cIdMdl, Caracter, id do model a ser preenchido
@param 		oFrom, Objeto, Modelo de dados para cópia das informações
@param 		oTo, Objeto, Modelo de dados para inclusão das informações

/*/
//------------------------------------------------------------------------------
Static Function FillModel( lRet, cIdModl, oFrom, oTo )

                      // ID_MODEL     CAMPO_CHAVE, LISTA_SUBMODELS
Local aElementos := { { 'TFJ_REFER' , ''         , { 'TFL_LOC' }} , ;
						{'TFL_LOC'   , 'TFL_LOCAL' , { 'TFF_RH', 'TFI_LE' }} , ;
						{'TFF_RH'    , 'TFF_PRODUT', { 'ABP_BENEF', 'TFG_MI', 'TFH_MC', 'TFU_HE' } } , ;
						{'ABP_BENEF' , 'ABP_BENEFI', {} }, ;
						{'TFG_MI'    , 'TFG_PRODUT', {} }, ;
						{'TFH_MC'    , 'TFH_PRODUT', {} }, ;
						{'TFU_HE'    , 'TFU_CODABN', {} }, ;
						{'TFI_LE'    , 'TFI_PRODUT', { 'TEV_ADICIO' } },  ;
						{'TEV_ADICIO', 'TEV_MODCOB' , {} } }
/*
	ID_MODEL - identificador do model para cópia dos dados
	CAMPO_CHAVE - campo para verificar se é necessário copiar o conteúdo da linha (somente utilizado quando for grid)
	LISTA_SUBMODELS - 
*/

Local aNoCpos  := {'TFJ_CODIGO', 'TFJ_PREVIS', 'TFL_CODIGO', 'TFL_CODPAI', 'TFF_COD', 'TFF_CODPAI', 'TFF_LOCAL', 'TFG_COD', 'TFG_CODPAI', 'TFG_LOCAL', ;
						'TFH_COD', 'TFH_CODPAI', 'TFH_LOCAL','TFI_COD', 'TFI_CODPAI', 'TFI_LOCAL','ABP_ITRH', 'TEV_CODLOC', 'TFU_CODIGO', 'TFU_CODTFF', 'TFU_LOCAL' }

Local nPosElem := aScan( aElementos, {|x| x[1]==cIdModl} )
Local nPosSub  := 0

Local oFromAux := oFrom:GetModel( aElementos[nPosElem,1] )
Local oToAux   := oTo:GetModel( aElementos[nPosElem,1] )

Local nForTo   := 0
Local nSubMdls  := 0

//  caso os totalizadores estejam habilitados para a rotina
// inibe a cópia dos campos que são totalizados por gatilhos
If oToAux:ClassName()=='FWFORMGRID'

	For nForTo := 1 To oFromAux:Length()
	
		oFromAux:GoLine( nForTo )
		
		// verifica se o campo principal do grid está preenchido, ou seja
		// se há necessidade de copiar
		If !oFromAux:IsDeleted() .And. !Empty( oFromAux:GetValue( aElementos[nPosElem,2] ) )
			// testa quando é necessário adicionar uma nova linha
			If nForTo > oToAux:Length()
				oToAux:AddLine()
			EndIf
			
			oToAux:GoLine( nForTo )
			
			lRet := AtCpyData( oFromAux, oToAux, aNoCpos )
			
			If lRet
				For nSubMdls := 1 To Len( aElementos[nPosElem,3] )
					cIdModl := aElementos[nPosElem,3,nSubMdls]
					
					FillModel( @lRet, cIdModl, oFrom, oTo )
					
					If !lRet
						Exit
					EndIf
					
				Next nSubMdls
			
			EndIf
			
		EndIf
		
		If !lRet
			Exit
		EndIf
		
	Next nForTo

Else
	
	lRet := AtCpyData( oFromAux, oToAux, aNoCpos )
	
	If lRet
		For nSubMdls := 1 To Len( aElementos[nPosElem,3] )
			cIdModl := aElementos[nPosElem,3,nSubMdls]
			 
			FillModel( @lRet, cIdModl, oFrom, oTo )
			
			If !lRet
				Exit
			EndIf
			
		Next nSubMdls
	
	EndIf
	
EndIf

Return



//------------------------------------------------------------------------------
/*/{Protheus.doc} At740InPad
	
Função para inicializador padrão do total 

@sample 	AtIniPadMvc()

@since		02/10/2013       
@version	P11.90

@return 	nRet, retorna o resultado do cálculo

/*/
//------------------------------------------------------------------------------
Function At740InPad()

Local aArea	:= GetArea()
Local oModel	:= FwModelActive()
Local oMdlRh	:= oModel:GetModel("TFF_RH")
Local nTotRh 	:= oMdlRh:GetValue("TFF_SUBTOT")
Local nTotMI	:= oMdlRh:GetValue("TFF_TOTMI")
Local nTotMC	:= oMdlRh:GetValue("TFF_TOTMC")
Local nRet		:= 0

nRet := nTotRh+nTotMI+nTotMC
			
RestArea(aArea)

Return nRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740CDesc
	
Função para cálcular o desconto do produto.

@sample 	At740CDesc(cMdlDom,cCmpQtd,cCmpVlr,cCmpDesc,cCmpAlvo)

@since		02/10/2013      
@version	P11.90

@return 	nResp, Númerico, retorna o conteúdo do cálculo. 

@param  	cMdlDom, Caracter, nome do modelo de dados principal
@param  	cCmpQtd, Caracter, nome do campo para cálculo
@param  	cCmpVlr, Caracter, nome do campo para cálculo
@param  	cCmpDesc, Caracter, nome do campo para cálculo
@param  	cCmpAlvo, Caracter, nome do campo para receber resultado
/*/
//------------------------------------------------------------------------------
Function At740CDesc(cMdlDom,cCmpQtd,cCmpVlr,cCmpDesc,cCmpAlvo)

Local oModel	:= FwModelActive()
Local oMdlPr	:= oModel:GetModel(cMdlDom)
Local nQtd		:= oMdlPr:GetValue(cCmpQtd)
Local nVlr		:= oMdlPr:GetValue(cCmpVlr)
Local nDesc	:= oMdlPr:GetValue(cCmpDesc)
Local nResp	:= 0

nResp := (nQtd*nVlr)*(1-(nDesc/100))

oMdlPr:SetValue( cCmpAlvo, nResp )


Return nResp

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740VldDt
	
Função para validação dos períodos iniciais e finais dos materiais e alocações.

@sample 	At740VldDt(cModelo,cCpoSelec,cCpoDtIn,cCpoDtFm)

@since		02/10/2013      
@version	P11.90

@return 	lRet, Lógico, retorna .T. se data for válida.

@param  	cModelo, Caracter, nome do modelo de dados principal.
@param  	cCpoSelec, Caracter, nome do campo da data selecionada para validação.
@param  	cCpoDtIn, Caracter, nome do campo da data inicial.
@param  	cCpoDtFm, Caracter, nome do campo da data final.
/*/
//------------------------------------------------------------------------------
Function At740VldDt(cModelo,cCpoSelec,cCpoDtIn,cCpoDtFm)

Local oModel  := FwModelActive()
Local oMdl		:= oModel:GetModel(cModelo)
Local lRet     := .F.
	
If Left(cCpoSelec,3) $ "TFI#TFF" .And. SubStr(cCpoSelec,5) == "PERINI"	

	If DTOS(oMdl:GetValue(cCpoDtIn)) >= DTOS(FWFLDGET("TFL_DTINI")) .AND. (DTOS(oMdl:GetValue(cCpoDtIn)) <= DTOS(FWFLDGET("TFL_DTFIM")) .OR. Empty(FWFLDGET("TFL_DTFIM")) )  		
		lRet := .T.
	EndIf

ElseIf Left(cCpoSelec,3) $ "TFI#TFF" .And. SubStr(cCpoSelec,5) == "PERFIM" 

	If !Empty(oMdl:GetValue(cCpoDtIn))		
		If DTOS(oMdl:GetValue(cCpoDtFm)) >= DTOS(oMdl:GetValue(cCpoDtIn)) .AND. (DTOS(oMdl:GetValue(cCpoDtFm)) <= DTOS(FWFLDGET("TFL_DTFIM")) .OR. Empty(FWFLDGET("TFL_DTFIM")) ) 
			lRet := .T.
		EndIf		
	EndIf
	
ElseIf SubStr(cCpoSelec,5) == "PERINI"

	If DTOS(oMdl:GetValue(cCpoDtIn)) >= DTOS(FWFLDGET("TFF_PERINI")) .AND. ;
	  (DTOS(oMdl:GetValue(cCpoDtIn)) <= DTOS(FWFLDGET("TFF_PERFIM")) .OR. ;
	  Empty(FWFLDGET("TFF_PERFIM")) )  		
		lRet := .T.
	EndIf	

ElseIf SubStr(cCpoSelec,5) == "PERFIM"

	If !Empty(oMdl:GetValue(cCpoDtIn))		
		If DTOS(oMdl:GetValue(cCpoDtFm)) >= DTOS(oMdl:GetValue(cCpoDtIn)) .AND. ;
		  (DTOS(oMdl:GetValue(cCpoDtFm)) <= DTOS(FWFLDGET("TFF_PERFIM")) .OR. ;
		  Empty(FWFLDGET("TFF_PERFIM")) ) 
			lRet := .T.
		EndIf		
	EndIf
	
EndIf

Return lRet


//------------------------------------------------------------------------------
/*/{Protheus.doc} At740VldHr
	
Função para validação dos horarios do periodos iniciais e finais dos materiais e alocações.

@sample 	At740VldDt(cModelo,cCpoSelec,cCpoDtIn,cCpoDtFm)

@since		23/10/2013      
@version	P11.90

@return 	lRet, Lógico, retorna .T. se o horario for válido.

@param  	cModelo, Caracter, nome do modelo de dados principal.
@param  	cCpoSelec, Caracter, nome do campo da hora selecionada para validação.
@param  	cCpoHrIn, Caracter, nome do campo da hora inicial.
@param  	cCpoHrFm, Caracter, nome do campo da hora final.
/*/
//------------------------------------------------------------------------------
Function At740VldHr(cModelo,cCpoSelec,cCpoHrIn,cCpoHrFm)

Local oModel  := FwModelActive()
Local oMdl		:= oModel:GetModel(cModelo)
Local lRet    := (Len(Alltrim(oMdl:GetValue(cCpoSelec))) == 1)

If !lRet

	If SubStr(cCpoSelec,5) == "HORAIN" .And. ! Empty(FwFldGet("TFF_HORAIN"))
	
		If oMdl:GetValue(cCpoHrIn) >= FwFldGet("TFF_HORAIN") .And. ;
		   (oMdl:GetValue(cCpoHrIn) <= FwFldGet("TFF_HORAFI") .OR. Empty(FwFldGet("TFF_HORAFI")))  		
			lRet := .T.
		EndIf
	
	ElseIf SubStr(cCpoSelec,5) == "HORAFI" .And. ! Empty(FwFldGet("TFF_HORAFI"))
	
		If !Empty(oMdl:GetValue(cCpoHrIn))	
			If oMdl:GetValue(cCpoHrFm) >= oMdl:GetValue(cCpoHrIn) .And. ;
				(oMdl:GetValue(cCpoHrFm) >= FwFldGet("TFF_HORAIN") .Or. Empty(FwFldGet("TFF_HORAIN"))) .And. ;
				(oMdl:GetValue(cCpoHrFm) <= FwFldGet("TFF_HORAFI") .Or. Empty(FwFldGet("TFF_HORAFI"))) 
				lRet := .T.
			EndIf	
		EndIf
		
	EndIf
	
EndIf

Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740VlVig
	Valida a fata de vigência em todos os grids dependentes da tabela TFL

@sample 	At740VlVig(oModel)

@since		05/10/2013      
@version	P11.90

@return 	lRet, Lógico, retorna .T. se data for válida.

@param  	oModel, Objeto, modelo de dados da tabela TFL
/*/
//------------------------------------------------------------------------------
Function At740VlVig(oModel)

Local oMdlGeral := FwModelActive()
Local oMdlRH	:= oMdlGeral:GetModel("TFF_RH")
Local oMdlMI	:= oMdlGeral:GetModel("TFG_MI")
Local oMdlMC	:= oMdlGeral:GetModel("TFH_MC")
Local oMdlLE	:= oMdlGeral:GetModel("TFI_LE")
Local nLinRh	:= 0
Local nLinMi	:= 0
Local nLinMc	:= 0
Local nLinLe	:= 0
Local aSaveRows := {}
Local lRet := .T.

aSaveRows := FwSaveRows()

For nLinRh := 1 to oMdlRH:Length() // Aba Recursos humanos
		
	oMdlRH:GoLine( nLinRh )
			
	If !oMdlRH:IsDeleted()
	
		If DTOS(FwFldGet("TFL_DTFIM")) >= DTOS(oMdlRH:GetValue("TFF_PERFIM"))
		
			For nLinMi := 1 to oMdlMI:Length() // Aba Materiais de Implantação
			
				oMdlMI:GoLine( nLinMi )
				
					If !oMdlMI:IsDeleted()
					
						If DTOS(FwFldGet("TFL_DTFIM")) < DTOS(oMdlMI:GetValue("TFG_PERFIM"))
							lRet := .F.
						EndIf
						
					EndIf		
			
			Next nLinMi
			
			For nLinMc := 1 to oMdlMC:Length() // Aba Materiais de Consumo
		
				oMdlMC:GoLine( nLinMc )
				
					If !oMdlMC:IsDeleted()
					
						If DTOS(FwFldGet("TFL_DTFIM")) < DTOS(oMdlMC:GetValue("TFH_PERFIM"))
							lRet := .F.
						EndIf
						
					EndIf		
			
			Next nLinMc
		
		Else
		
			lRet := .F.
			
		EndIf
	
	EndIf

Next nLinRh

For nLinLe := 1 to oMdlLE:Length()

	oMdlLE:GoLine( nLinLe )
	
	If !oMdlLE:IsDeleted()
	
		If DTOS(FwFldGet("TFL_DTFIM")) < DTOS(oMdlLE:GetValue("TFI_PERFIM"))
			lRet := .F.
		EndIf
						
	EndIf	

Next nLinLe

FwRestRows( aSaveRows )

If !lRet

	oModel:GetModel():SetErrorMessage(oModel:GetId(),"TFL_DTFIM",oModel:GetModel():GetId(),	"TFL_DTFIM",'TFL_DTFIM',; 
		STR0025, STR0026 )  // 'Data final de vigência menor que o período final dos recursos, materiais e locação' ### 'Digite uma data maior.'

EndIf	
	
Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740SCmt / At740GCmt
	Altera o conteúdo da variável 

@sample 	At740CpyMdl

@since		23/09/2013
@version	P11.90

/*/
//------------------------------------------------------------------------------
Function At740SCmt( lValor )

lDoCommit := lValor

Return 

Function At740GCmt()

Return lDoCommit

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740SLoad
	Realiza a cópia dos dados de um modelo para outro
evitando sobrepor conteudo de alguns campos, informados na exceção

@sample 	At740CpyMdl

@since		23/09/2013
@version	P11.90

/*/
//------------------------------------------------------------------------------
Function At740SLoad( oObj )

oCharge := oObj

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740SCalc / At740GCalc
	Realiza a cópia dos dados de um modelo para outro
evitando sobrepor conteudo de alguns campos, informados na exceção

@sample 	At740SCalc

@since		23/09/2013
@version	P11.90

@param 		lCalcs, Logico, define se irá fazer o load do model considerando os calcs 
		ou não
/*/
//------------------------------------------------------------------------------
Function At740SCalc( lCalcs )

lChargeCalcs := lCalcs

Return
// retorna a forma de load do model
Function At740GCalc()

Return lChargeCalcs

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740GXML
	Realiza a cópia dos dados de um modelo para outro
evitando sobrepor conteudo de alguns campos, informados na exceção

@sample 	At740GXML

@since		23/09/2013
@version	P11.90

/*/
//------------------------------------------------------------------------------
Function At740GXML()

Return cXmlDados

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740VldPrd
	Valida o produto selecionado conforme o tipo Rec. Humano, Mat. consumo, etc

@sample  	At740VldPrd

@since   	23/09/2013
@version 	P11.90

@param   	ExpN, Numerico, define qual o tipo do produto para validar sendo:
				1 - Recurso Humano
				2 - Material de Implantação
				3 - Material de Consumo
				4 - Equipamentos para Locação
@param   	ExpC, Caracter, código do produto a ser validado

@return  	ExpL, Logico, indica de se é valido (.T.) ou não (.F.)
/*/
//------------------------------------------------------------------------------
Function At740VldPrd( nTipo, cCodProd )

Local lRet := .F.

DEFAULT nTipo := 0
DEFAULT cCodProd := ''
//--------------------------------------------------------------------
// Posiciona na tabela SB5 para verificar a configuração do produto
// conforme cada tipo exige

DbSelectArea('SB5')
SB5->( DbSetOrder( 1 ) ) //B5_FILIAL+B5_COD

If !Empty(cCodProd) .And. SB5->( DbSeek( xFilial('SB5')+cCodProd ) )
	Do Case  
	
		CASE nTipo == 1 // Recurso Humano
			lRet := SB5->B5_TPISERV == '4'
	
		CASE nTipo == 2 // Material de Implantação
			lRet := SB5->B5_TPISERV $ '1235' .And. B5_GSMI == '1'
		
		CASE nTipo == 3 // Material de Consumo
			lRet := SB5->B5_TPISERV $ '5' .And. B5_GSMC == '1'
		
		CASE nTipo == 4 // Locação de Equipamentos
			lRet := SB5->B5_TPISERV $ '5' .And. B5_GSLE == '1'
	
	End Case

EndIf

Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740TdOk
	Validação geral do modelo

@sample 	At740TdOk

@since		23/09/2013
@version	P11.90

/*/
//------------------------------------------------------------------------------
Function At740TdOk( oMdlGer )

Local lRet := .T.
Local oMdlLoc  := oMdlGer:GetModel('TFL_LOC')
Local oMdlGrid := oMdlGer:GetModel('TFI_LE')
Local oMdlCobLoc := oMdlGer:GetModel('TEV_ADICIO')

Local nLinGrd  := 0
Local nLinFil  := 0
Local nLinTev  := 0

Local aSave := FwSaveRows()
Local lOk      := .T.

Local nValRH 	:= 0
Local nValMI 	:= 0
Local nValMC 	:= 0
Local nValLE 	:= 0

Local lVldMedReal := IsInCallStack('At870Revis') .And. FindFunction('At870ValNew') 

lRet := ( oMdlGer:GetModel('TFJ_REFER'):GetValue('TFJ_TOTRH') <> 0 .Or. ;
			oMdlGer:GetModel('TFJ_REFER'):GetValue('TFJ_TOTMI') <> 0 .Or. ;
			oMdlGer:GetModel('TFJ_REFER'):GetValue('TFJ_TOTMC') <> 0 .Or. ;
			oMdlGer:GetModel('TFJ_REFER'):GetValue('TFJ_TOTLE') <> 0 ) // verifica se foram inseridos produtos/recursos no orçamento 

If lVldMedReal
	CNA->(DbSetOrder(1))  // CNA_FILIAL+CNA_CONTRA+CNA_REVISA+CNA_NUMERO
EndIf

If lRet
	//--------------------------------------------------------------------------------
	//  Valida a existência de cobrança para os itens de locação de equipamentos
	For nLinGrd := 1 To oMdlLoc:Length()
	
		oMdlLoc:GoLine( nLinGrd )
		
		If !oMdlLoc:IsDeleted()
			
			// Varre as linhas da locação de equipamento
			For nLinFil := 1 To oMdlGrid:Length()
			
				oMdlGrid:GoLine( nLinFil )
				
				If !oMdlGrid:IsDeleted() .And. !Empty( oMdlGrid:GetValue('TFI_PRODUT') )
					
					// varre as linhas de cobrança da locação
					For nLinTev := 1 To oMdlCobLoc:Length()
						
						oMdlCobLoc:GoLine( nLinTev )
						
						If !oMdlCobLoc:IsDeleted() .And. oMdlCobLoc:GetValue('TEV_SUBTOT') <> 0
							lOk := .T.
							Exit
						Else
							lOk := .F.
						EndIf
					
					Next nLinTev // cobrança da locação
					
					If lOk
						//  quando identifica uma cobrança, vai para a próxima linha 
						// dos itens de locação
						Loop 
					Else
						//  quando identifica erro, sai com erro e força o preenchimento
						lRet := .F.
						Help(,,'AT740COBLOC',, STR0027 + CRLF + ;  // 'Cobrança da locação não preenchida para o item: ' 
												STR0028 + STR(nLinGrd) + CRLF + ;  // 'Item Local '
												STR0029 + STR(nLinFil) + CRLF + ;  // 'Item Locação '
												STR0030 ,1,0)  // 'Preencha a cobrança e depois confirme o Orçamento' 
						Exit
					EndIf
					
				EndIf
			
			Next nLinFil  // itens da locação
			
			If lVldMedReal .And. Empty( oMdlLoc:GetValue("TFL_CODSUB") )
				
				At870ValNew( oMdlGer, nLinGrd, @nValRH, @nValMI, @nValMC, @nValLE )
				
				lRet :=  CNA->(DbSeek(xFilial("CNA")+oMdlLoc:GetValue("TFL_CONTRT")+oMdlLoc:GetValue("TFL_CONREV")+oMdlLoc:GetValue("TFL_PLAN"))) .And. ;
							( ( nValRH + nValMI + nValMC + nValLE ) > ( CNA->(CNA_VLTOT - CNA_SALDO) ) )
				If !lRet
					Help(,,'AT740MEDMENOR',,;
						I18N(STR0063, ; // "O valor medido (#1) na planilha é superior ao valor (#2) definido para revisão do local #3 (linha: #4 )"
							{ cValToChar(CNA->(CNA_VLTOT - CNA_SALDO)), cValToChar(nValRH + nValMI + nValMC + nValLE),;
							oMdlLoc:GetValue("TFL_LOCAL"), cValToChar(nLinGrd) } ),;
						1,0)  // 'Preencha a cobrança e depois confirme o Orçamento'
					Exit
				EndIf
				
			EndIf
			
		EndIf
	
	Next nLinGrd  // locais de atendimento

Else

	Help(,,'AT740VAZIO',, STR0038,1,0)  // 'Não foram inseridos produtos na rotina' 

EndIf
FwRestRows( aSave )

Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740BlTot
	Validação da edição do campo preço de venda de recursos humanos

@sample 	At740BlTot

@since		24/10/2013
@version	P11.90

/*/
//------------------------------------------------------------------------------
Function At740BlTot(oModel)

Local aArea := GetArea()
Local lBloq := SuperGetMv("MV_ATBLTOT",,.F.)
Local lRet	:= .T.

If lBloq .And. !Empty(oModel:GetValue("TFF_CALCMD"))
	lRet	:= .F.
EndIf

RestArea(aArea)

Return lRet


/*/{Protheus.doc} At740QtdVen
	
@since 31/10/2013
@version 11.9
		
@return lRet, regra para when do campo TFI_QTDVEN 

@description
Função com regras para WHEN do campo TFI_QTDVEN

/*/
Function At740QtdVen()
	Local lRet := .T.
	
	If IsInCallStack("TECA870")
		lRet := .F.
	EndIf
Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740CpCal
	Copiar a planilha de preço do item posicionado

@sample 	At740CpCal

@since		11/11/2013
@version	P11.90

/*/
//------------------------------------------------------------------------------
Function At740CpCal(oModel)

Local aArea := GetArea()
Local oMdlRh := oModel:GetModel("TFF_RH")

	cXmlCalculo := oMdlRh:GetValue("TFF_CALCMD") 

RestArea(aArea)

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740ClCal
	Colar a planilha de preço e executar cálculo no item posicionado.

@sample 	At740ClCal

@since		11/11/2013
@version	P11.90

/*/
//------------------------------------------------------------------------------
Function At740ClCal(oModel)

Local aArea	:= GetArea()
Local oMdlRh	:= oModel:GetModel("TFF_RH")
Local cPreco	:= ""

	If !Empty(cXmlCalculo)
		oFWSheet := FWUIWorkSheet():New(,.F. ) //instancia a planilha sem exibição
		oFwSheet:LoadXmlModel(cXmlCalculo) 
		cPreco := oFwSheet:GetCellValue("TOTAL_RH") 
		
		If oMdlRh:GetOperation() <> MODEL_OPERATION_VIEW
			oMdlRh:SetValue("TFF_PRCVEN",cPreco)
			oMdlRh:SetValue("TFF_CALCMD",cXmlCalculo)
		EndIf	
	Else
		Aviso(STR0035, STR0036, {STR0037}, 2)	//"Atenção!"#"Para utilizar o botão Colar Cálculo, necessário posicionar no item de recursos humanos que tenha formação de preço"{"OK"}		
	EndIf	
	
	
RestArea(aArea)

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740LeTot
	Função para cálculo do desconto e valor total dos itens da locação

@sample 	At740LeTot( cTipoCalc )

@since		10/12/2013
@version	P11.90

@param 		cTipoCalc, Char, Define o formato do cálculo retornado o valor total ou o valor do desconto
				'1' = deve retornar o valor Total
				'2' = deve retornar o valor de desconto
@return 	nValor, Numeric, valor para atribuição no campo
/*/
//------------------------------------------------------------------------------
Function At740LeTot( cTipoCalc )

Local oMdlAtivo := FwModelActive()
Local nValor    := 0

Default cTipoCalc := '1'

If oMdlAtivo <> Nil .And. oMdlAtivo:GetId()=='TECA740' 

	If oMdlAtivo:GetModel('CALC_TEV') <> Nil
		nValor := oMdlAtivo:GetModel('CALC_TEV'):GetValue('TOT_ADICIO')
	Else
		nValor := IterTev( oMdlAtivo:GetModel('TEV_ADICIO') )
	EndIf
	
	If cTipoCalc == '2'
		nValor := ( nValor )*(oMdlAtivo:GetModel('TFI_LE'):GetValue('TFI_DESCON')/100)
	Else
		nValor := ( nValor )*(1-(oMdlAtivo:GetModel('TFI_LE'):GetValue('TFI_DESCON')/100))
	EndIf
EndIf

Return nValor

//------------------------------------------------------------------------------
/*/{Protheus.doc} IterTev
	Soma os valores da TEV na definição de cobrança da locação

@sample 	IterTev( cTipoCalc )

@since		10/12/2013
@version	P11.90

@param 		oMdlTEV, Object, Model com as informações da cobrança da locação

@return 	nValor, Numeric, valor para atribuição no campo
/*/
//------------------------------------------------------------------------------
Static Function IterTev( oMdlTEV )

Local nValTev := 0
Local nLinhas := 0
Local nLinTev := oMdlTEV:GetLine()

For nLinhas := 1 To oMdlTEV:Length()
	
	oMdlTEV:GoLine( nLinhas )
	
	If !oMdlTEV:IsDeleted()
		nValTev += oMdlTEV:GetValue('TEV_SUBTOT')
	EndIf

Next nLinhas

oMdlTev:GoLine( nLinTev )

Return nValTEV

//------------------------------------------------------------------------------
/*/{Protheus.doc} PreLin[Tab]
	Executa a atualização dos valores quando excluída linha de grid que replica informação
a grids superiores

@sample 	PreLinTEV(oMdlG, nLine, cAcao, cCampo)

@since		11/12/2013
@version	P11.90

@param 		oMdlGrid, Objeto, objeto do grid em validação
@param 		nLine, Numerico, linha em ação
@param 		cAcao, Caracter, tipo da ação (DELETE, UNDELETE, etc)
@param 		cCampo, Caracter, campo da ação

@return 	lOk, Logico, permite ou não a atualização
/*/
//------------------------------------------------------------------------------

//------------------------------------------------------
//  Atualização exclusão da cobrança da locação
Static Function PreLinTEV(oMdlG, nLine, cAcao, cCampo)

Local lOk      := .T.
Local oMdlFull := FwModelActive()
Local nValDel  := 0
Local nTotAtual := 0
Local nTotDesc := 0
Local oMdlUse  := Nil

If oMdlFull <> Nil .And. oMdlFull:GetId()=='TECA740'
	If cAcao == 'DELETE'
		
		//-----------------------------------------------
		//  Atualiza o item da locação vinculado
		oMdlUse := oMdlFull:GetModel('TFI_LE')
		
		nValDel := oMdlG:GetValue('TEV_SUBTOT')
		nTotAtual := ( oMdlUse:GetValue('TFI_TOTAL') + oMdlUse:GetValue('TFI_VALDES') )
		nTotAtual -= nValDel
		
		nTotDesc := ( nTotAtual * ( oMdlUse:GetValue('TFI_DESCON')/100 ) )
		nTotAtual := ( nTotAtual * ( 1- ( oMdlUse:GetValue('TFI_DESCON')/100 ) ) )
		
		lOk := oMdlUse:SetValue('TFI_TOTAL', nTotAtual )
		lOk := oMdlUse:SetValue('TFI_VALDES', nTotDesc )
		
	ElseIf cAcao == 'UNDELETE'
	
		//-----------------------------------------------
		//  Atualiza o item da locação vinculado
		oMdlUse := oMdlFull:GetModel('TFI_LE')
		
		nValDel := oMdlG:GetValue('TEV_SUBTOT')
		nTotAtual := ( oMdlUse:GetValue('TFI_TOTAL') + oMdlUse:GetValue('TFI_VALDES') )
		nTotAtual += nValDel
		
		nTotDesc := ( nTotAtual * ( oMdlUse:GetValue('TFI_DESCON')/100 ) )
		nTotAtual := ( nTotAtual * ( 1 - ( oMdlUse:GetValue('TFI_DESCON')/100 ) ) )
		
		lOk := oMdlUse:SetValue('TFI_TOTAL', nTotAtual )
		lOk := oMdlUse:SetValue('TFI_VALDES', nTotDesc )
	
	EndIf

EndIf

Return lOk

//-----------------------------------------------
// atualização de exclusão da TFI
Static Function PreLinTFI(oMdlG, nLine, cAcao, cCampo)

Local lOk      := .T.
Local oMdlFull := FwModelActive()
Local nValDel  := 0
Local nTotAtual := 0
Local oMdlUse  := Nil

If oMdlFull <> Nil .And. oMdlFull:GetId()=='TECA740'
	If cAcao == 'DELETE'
		
		//-----------------------------------------------
		//  Atualiza o item da locação vinculado
		oMdlUse := oMdlFull:GetModel('TFL_LOC')
		
		nValDel := oMdlG:GetValue('TFI_TOTAL')
		nTotAtual := oMdlUse:GetValue('TFL_TOTLE')
		nTotAtual -= nValDel
		
		lOk := oMdlUse:SetValue('TFL_TOTLE', nTotAtual )
		
	ElseIf cAcao == 'UNDELETE'
	
		//-----------------------------------------------
		//  Atualiza o item da locação vinculado
		oMdlUse := oMdlFull:GetModel('TFL_LOC')
		
		nValDel := oMdlG:GetValue('TFI_TOTAL')
		nTotAtual := oMdlUse:GetValue('TFL_TOTLE')
		nTotAtual += nValDel
		
		lOk := oMdlUse:SetValue('TFL_TOTLE', nTotAtual )
		
	EndIf

EndIf

Return lOk

//-----------------------------------------------
// atualização de exclusão da TFG
Static Function PreLinTFG(oMdlG, nLine, cAcao, cCampo)

Local lOk      := .T.
Local oMdlFull := FwModelActive()
Local nValDel  := 0
Local nTotAtual := 0
Local oMdlUse  := Nil

If oMdlFull <> Nil .And. oMdlFull:GetId()=='TECA740' .And. !IsInCallStack('At740Cortesia')
	If cAcao == 'DELETE'
		
		//-----------------------------------------------
		//  Atualiza o item da locação vinculado
		oMdlUse := oMdlFull:GetModel('TFF_RH')
		
		nValDel := oMdlG:GetValue('TFG_TOTAL')
		nTotAtual := oMdlUse:GetValue('TFF_TOTMI')
		nTotAtual -= nValDel
		
		lOk := oMdlUse:SetValue('TFF_TOTMI', nTotAtual )
		
	ElseIf cAcao == 'UNDELETE'
	
		//-----------------------------------------------
		//  Atualiza o item da locação vinculado
		oMdlUse := oMdlFull:GetModel('TFF_RH')
		
		nValDel := oMdlG:GetValue('TFG_TOTAL')
		nTotAtual := oMdlUse:GetValue('TFF_TOTMI')
		nTotAtual += nValDel
		
		lOk := oMdlUse:SetValue('TFF_TOTMI', nTotAtual )
		
	EndIf

EndIf

Return lOk

//-----------------------------------------------
// atualização de exclusão da TFH
Static Function PreLinTFH(oMdlG, nLine, cAcao, cCampo)

Local lOk      := .T.
Local oMdlFull := FwModelActive()
Local nValDel  := 0
Local nTotAtual := 0
Local oMdlUse  := Nil

If oMdlFull <> Nil .And. oMdlFull:GetId()=='TECA740' .And. !IsInCallStack('At740Cortesia')
	If cAcao == 'DELETE'
		
		//-----------------------------------------------
		//  Atualiza o item da locação vinculado
		oMdlUse := oMdlFull:GetModel('TFF_RH')
		
		nValDel := oMdlG:GetValue('TFH_TOTAL')
		nTotAtual := oMdlUse:GetValue('TFF_TOTMC')
		nTotAtual -= nValDel
		
		lOk := oMdlUse:SetValue('TFF_TOTMC', nTotAtual )
		
	ElseIf cAcao == 'UNDELETE'
	
		//-----------------------------------------------
		//  Atualiza o item da locação vinculado
		oMdlUse := oMdlFull:GetModel('TFF_RH')
		
		nValDel := oMdlG:GetValue('TFH_TOTAL')
		nTotAtual := oMdlUse:GetValue('TFF_TOTMC')
		nTotAtual += nValDel
		
		lOk := oMdlUse:SetValue('TFF_TOTMC', nTotAtual )
		
	EndIf

EndIf

Return lOk

//-----------------------------------------------
// atualização de exclusão da TFF
Static Function PreLinTFF(oMdlG, nLine, cAcao, cCampo)

Local lOk      := .T.
Local oMdlFull := FwModelActive()
Local nValDel  := 0
Local nTotAtual := 0
Local oMdlUse  := Nil

If oMdlFull <> Nil .And. oMdlFull:GetId()=='TECA740' .And. !IsInCallStack('At740Cortesia')
	If cAcao == 'DELETE'
		
		//-----------------------------------------------
		//  Atualiza o item da locação vinculado
		oMdlUse := oMdlFull:GetModel('TFL_LOC')
		
		// valor do RH
		nValDel := oMdlG:GetValue('TFF_SUBTOT')
		nTotAtual := oMdlUse:GetValue('TFL_TOTRH')
		nTotAtual -= nValDel	
		
		lOk := oMdlUse:SetValue('TFL_TOTRH', nTotAtual )
		
		
		// valor do Material de Implantação
		nValDel := oMdlG:GetValue('TFF_TOTMI')
		nTotAtual := oMdlUse:GetValue('TFL_TOTMI')
		nTotAtual -= nValDel
		
		lOk := oMdlUse:SetValue('TFL_TOTMI', nTotAtual )
		
		// valor do Material de Consumo
		nValDel := oMdlG:GetValue('TFF_TOTMC')
		nTotAtual := oMdlUse:GetValue('TFL_TOTMC')
		nTotAtual -= nValDel
		
		lOk := oMdlUse:SetValue('TFL_TOTMC', nTotAtual )		
		
	ElseIf cAcao == 'UNDELETE'
	
		//-----------------------------------------------
		//  Atualiza o item da locação vinculado
		oMdlUse := oMdlFull:GetModel('TFL_LOC')
		
		// valor do RH
		nValDel := oMdlG:GetValue('TFF_SUBTOT')
		nTotAtual := oMdlUse:GetValue('TFL_TOTRH')
		nTotAtual += nValDel
		
		lOk := oMdlUse:SetValue('TFL_TOTRH', nTotAtual )
		
		// valor do Material de Implantação
		nValDel := oMdlG:GetValue('TFF_TOTMI')
		nTotAtual := oMdlUse:GetValue('TFL_TOTMI')
		nTotAtual += nValDel
		
		lOk := oMdlUse:SetValue('TFL_TOTMI', nTotAtual )
		
		// valor do Material de Consumo
		nValDel := oMdlG:GetValue('TFF_TOTMC')
		nTotAtual := oMdlUse:GetValue('TFL_TOTMC')
		nTotAtual += nValDel
		
		lOk := oMdlUse:SetValue('TFL_TOTMC', nTotAtual )
	
	ElseIf cAcao == 'SETVALUE' .AND. IsInCallStack('At870Revis') .And. !( IsInCallStack("Initdados") .Or. IsInCallStack("AtCpyData") )
		IF oMdlG:GetValue('TFF_COBCTR') == '2' .AND. oMdlG:IsUpdated()
			Help( ' ' , 1 , 'AT740EXTRA' , ,  STR0064, 1 , 0 ) // "Não é permitida alteração de itens extras"
			lOk := .F.
		ENDIF
	EndIf

EndIf

Return lOk

//------------------------------------------------------------------------------
/*/{Protheus.doc} At740VldUM
	 Valida a unidade de medida digitada 

@sample		At740VldUM()

@since		19/12/2013
@version	P11.90

@return 	lValido, Logico, define se a unidade de medida é valida (.T.) ou não (.F.)
/*/
//------------------------------------------------------------------------------
Function At740VldUM()

Local lValido := .F.

lValido := Empty( M->TEV_UM )

If !lValido
	DbSelectArea('SAH')
	SAH->( DbSetOrder( 1 ) )  // AH_FILIAL+AH_UNIMED

	lValido := SAH->( DbSeek( xFilial('SAH')+M->TEV_UM ) )

EndIf

Return lValido
//------------------------------------------------------------------------------
/*/{Protheus.doc} AT740F4()
Rotina consulta estoque através do último produto SB1 que está posicionado


@author arthur.colado
@since 07/04/2014
@version 1.0
/*/
//------------------------------------------------------------------------------

Static Function AT740F4()
Local cFilBkp := cFilAnt
Local cReadVar := ReadVar()
Local cConsulta := ""
Local oMdl := FwModelActive()

Set Key VK_F4 TO

If FWModeAccess("SB1")=="E"
	cFilAnt := SB1->B1_FILIAL
EndIf	

If cReadVar == "M->TFG_QTDVEN"
	cConsulta := oMdl:getModel("TFG_MI"):GetValue("TFG_PRODUT")
EndIf

If cReadVar == "M->TFH_QTDVEN"
	cConsulta := oMdl:getModel("TFH_MC"):GetValue("TFH_PRODUT")
EndIf

If !Empty(cConsulta)
	MaViewSB2(cConsulta)
EndIf

cFilAnt := cFilBkp
Set Key VK_F4 TO AT740F4()

Return Nil

/*/{Protheus.doc} At740Refre
Reposiciona grid do local de atendimento
@since 20/08/2014
@version 11.9
@param oView, objeto, View Orçamento de Serviços

/*/
Static Function At740Refre(oView)

If oView:GetOperation() <> MODEL_OPERATION_VIEW
	oView:GoLine('TFL_LOC',1)  //VIEW_LOC	
EndIf

Return

/*/{Protheus.doc} At740VlSeq
Valida a Sequencia do Turno
@since 20/08/2014
@version 11.9
@param oModel, objeto, MOdel do Orçamento de Serviços
@return lRet, Sequencia do turno existente

/*/
Function At740VlSeq(oModel)

Local lRet	:= .T.
Local cFil := ""
Local cSeq := ""
Local cTno := ""
Local oTFF := Nil
Local aArea := GetArea()
Local aAreaSPJ := SPJ->(GetArea())

Default oModel := FwModelActive()

oTFF := oModel:GetModel("TFF_RH")
cTno := oTFF:GetValue("TFF_TURNO")
cSeq := oTFF:GetValue("TFF_SEQTRN")

If !Empty(cSeq)
	cFil	:= xFilial( "SPJ" , xFilial("SRA") )
	lRet := SPJ->( MsSeek( cFil + cTno + cSeq , .F. ) )
		
	If !( lRet )
		Help( ' ' , 1 , 'SEQTURNINV' , , OemToAnsi( STR0055 ) , 1 , 0 ) //Sequencia Nao Cadastrada Para o Turno
	EndIf
EndIf

RestArea(aAreaSPJ)
RestArea(aArea)

Return( lRet )


//------------------------------------------------------------------------------
/*/{Protheus.doc} PosLinTFF
	 Permite a inclusão de valores zerados para a cortesia

@sample		PosLinTFF()

@since		15/04/2014
@version	P12

/*/
//------------------------------------------------------------------------------
Static Function PosLinTFF(oMdlG, nLine, cAcao, cCampo)

Local lRet      := .T.
Local oMdlFull := FwModelActive()

If oMdlFull <> Nil .And. oMdlFull:GetId()=='TECA740'	
	If !cAcao == "DELETE" .And. !IsInCallStack("ATCPYDATA") .And. !IsInCallStack("At740Cortesia")
		If oMdlG:GetValue("TFF_COBCTR") == "1" .And. cAcao <> Nil
			lRet := At740VlVlr("TFF_RH","TFF_PRCVEN")
		EndIf		
	EndIf
EndIf

Return(lRet)


//------------------------------------------------------------------------------
/*/{Protheus.doc} PosLinTFG
	 Permite a inclusão de valores zerados para a cortesia

@sample		PosLinTFG()

@since		16/04/2014
@version	P12

/*/
//------------------------------------------------------------------------------
Static Function PosLinTFG(oMdlG, nLine, cAcao, cCampo)

Local lRet      := .T.
Local oMdlFull := FwModelActive()

If oMdlFull <> Nil .And. oMdlFull:GetId()=='TECA740'
	If !cAcao == "DELETE" .And. !IsInCallStack("ATCPYDATA") .And. !IsInCallStack("At740Cortesia")
		If oMdlG:GetValue("TFG_COBCTR") == "1" .And. cAcao <> Nil
			lRet := At740VlVlr("TFG_MI","TFG_PRCVEN")
		EndIf		
	EndIf	
EndIf

Return(lRet)


//------------------------------------------------------------------------------
/*/{Protheus.doc} PosLinTFH
	 Permite a inclusão de valores zerados para a cortesia

@sample		PosLinTFH()

@since		16/04/2014
@version	P12

/*/
//------------------------------------------------------------------------------
Static Function PosLinTFH(oMdlG, nLine, cAcao, cCampo)

Local lRet      := .T.
Local oMdlFull := FwModelActive()

If oMdlFull <> Nil .And. oMdlFull:GetId()=='TECA740'
	If !cAcao == "DELETE" .And. !IsInCallStack("ATCPYDATA") .And. !IsInCallStack("At740Cortesia")
		If oMdlG:GetValue("TFH_COBCTR") == "1" .And. cAcao <> Nil
			lRet := At740VlVlr("TFH_MC","TFH_PRCVEN")
		EndIf		
	EndIf
EndIf

Return(lRet)


//------------------------------------------------------------------------------
/*/{Protheus.doc} At740Cortesia
	 Incluir cortesia no orçamento de serviços 

@sample	At740Cortesia()

@param 		oModel - Objeto, utilizado para o modelo de orçamento de serviços
@param		cRegra - String, regra da rotina a ser acessada

@since		10/04/2014
@version	P12

/*/
//------------------------------------------------------------------------------
Function At740Cortesia( oModel, cRegra )

Local oModelLC := oModel:GetModel("TFL_LOC")
Local oModelRH := oModel:GetModel("TFF_RH") 
Local oModelMI := oModel:GetModel("TFG_MI")
Local oModelMC := oModel:GetModel("TFH_MC")
Local lExtOrc	 := IsInCallStack("At870GerOrc") 
Local aRecHum  := {}
Local aMatImp  := {}
Local aMatCons := {}
Local nPosItem := 0
Local cNumItem := ""
Local cTitulo  := ""
Local lUpdOk   := At740AVerif()

Local lConfirm

Local nI, nX

If lUpdOk

	If cRegra == "002" // Cortesia RH
		
		// Atualiza os dados de local da cortesia
		At740ASetLoc( oModelLC, .T., FwFldGet("TFL_LOCAL") )
		At740ASetRec( oModel  , .T., FwFldGet("TFL_LOCAL") )		
				
		cTitulo := If( lExtOrc, STR0047, STR0048 ) // "Recursos Humanos Extra"#"Cortesia Recursos Humanos"
		
		lConfirm := ( FWExecView( cTitulo,"VIEWDEF.TECA740A", MODEL_OPERATION_INSERT, /*oDlg*/, {||.T.} /*bCloseOk*/, ;  //  "Cortesia Recursos Humanos" 
								{||.T.}/*bOk*/,30,/*aButtons*/, {||.T.}/*bCancel*/ ) == 0 )			
								
		If lConfirm
		
			If IsInCallStack("At870GerOrc")	
				oModelRH:SetNoInsertLine(.F.)
				oModelRH:SetNoDeleteLine(.F.)
				oModelRH:SetNoUpdateLine(.F.)
			EndIf
		
			aRecHum := At740AGet()
			
			// Remove os itens que foram não fazem mais parte da cortesia	
			For nI:=1 To oModelRH:Length()
					
				oModelRH:GoLine(nI)							
				
				If oModelRH:GetValue("TFF_COBCTR") == "1" .Or. Empty(oModelRH:GetValue("TFF_COBCTR"))
					Loop
				EndIf
				
				nPosItem := aScan( aRecHum, { |x| 	x[1] == oModelRH:GetValue("TFF_ITEM") .And. ; 
													  	x[2] == oModelRH:GetValue("TFF_PRODUT") } )
				
				If nPosItem == 0	
					oModelRH:DeleteLine()
				EndIf				
				
			Next nI
			
			// Adiciona ou atualiza os itens de cortesia
			If Len(aRecHum) > 0
			
				For nI:=1 To Len(aRecHum)
															
					If ! oModelRH:SeekLine( { 	{"TFF_ITEM",aRecHum[nI][1]},;
													{"TFF_PRODUT",aRecHum[nI][2]},; 
													{"TFF_COBCTR", "2" } } )									
						If oModelRH:Length() > 1 .Or. ! Empty(oModelRH:GetValue("TFF_PRODUT"))
							oModelRH:Goline(oModelRH:Length())
							cNumItem := Soma1(oModelRH:GetValue("TFF_ITEM"))
							oModelRH:AddLine()							
							oModelRH:LoadValue( "TFF_ITEM", cNumItem  )							
						EndIf						
					EndIf
						
					oModelRH:SetValue( "TFF_PRODUT"	, aRecHum[nI][2]  )
					oModelRH:SetValue( "TFF_DESCRI"	, aRecHum[nI][3]  )
					oModelRH:SetValue( "TFF_UM"		, aRecHum[nI][4]  )
					oModelRH:SetValue( "TFF_QTDVEN"	, aRecHum[nI][5]  )
					oModelRH:SetValue( "TFF_PERINI"	, aRecHum[nI][6]  )
					oModelRH:SetValue( "TFF_PERFIM"	, aRecHum[nI][7]  )
					oModelRH:SetValue( "TFF_HORAIN"	, aRecHum[nI][8]  )
					oModelRH:SetValue( "TFF_HORAFI"	, aRecHum[nI][9]  )
					oModelRH:SetValue( "TFF_FUNCAO"	, aRecHum[nI][10] )
					oModelRH:SetValue( "TFF_DFUNC"	, aRecHum[nI][11] )
					oModelRH:SetValue( "TFF_TURNO"	, aRecHum[nI][12] )
					oModelRH:SetValue( "TFF_DTURNO"	, aRecHum[nI][13] )
					oModelRH:SetValue( "TFF_CARGO"	, aRecHum[nI][14] )
					oModelRH:SetValue( "TFF_DCARGO"	, aRecHum[nI][15] )
					oModelRH:SetValue( "TFF_CALCMD"	, aRecHum[nI][16] )
					oModelRH:SetValue( "TFF_COBCTR"	, "2" )
					oModelRH:SetValue( "TFF_ESCALA"	, aRecHum[nI][31] )
					oModelRH:SetValue( "TFF_CALEND"	, aRecHum[nI][32] )
					
					If IsInCallStack("At870GerOrc")
						oModelRH:SetValue( "TFF_PRCVEN"	, aRecHum[nI][19] )
						oModelRH:SetValue( "TFF_DESCON"	, aRecHum[nI][20] )
						oModelRH:SetValue( "TFF_VALDES"	, aRecHum[nI][21] )
						oModelRH:SetValue( "TFF_PRCVEN"	, aRecHum[nI][22] )
						oModelRH:SetValue( "TFF_SUBTOT"	, aRecHum[nI][27] )
						oModelRH:SetValue( "TFF_TOTMI"	, aRecHum[nI][28] )
						oModelRH:SetValue( "TFF_TOTMC"	, aRecHum[nI][29] )
						oModelRH:SetValue( "TFF_TOTAL"	, aRecHum[nI][30] )
					Else
						oModelRH:SetValue( "TFF_PRCVEN" , 0 )   // Determina valor Preço de Venda R$ 0 quando Cortesia de Recursos Humanos
						
					EndIf													
				Next nI						
										
			EndIf			
			
			If IsInCallStack("At870GerOrc")	
				oModelRH:SetNoInsertLine(.T.)
				oModelRH:SetNoDeleteLine(.T.)
				oModelRH:SetNoUpdateLine(.T.)
			EndIf					
								
			oModelRH:GoLine(1)
						
		EndIf	
	
	ElseIf cRegra == "003" // Cortesia MI
			
		// Atualiza os dados de local da cortesia
		At740BSetLoc( oModelLC, FwFldGet("TFL_LOCAL") )
		At740BSetRec( oModel  , FwFldGet("TFL_LOCAL") )
		At740BSetMat( oModel, .T., FwFldGet("TFL_LOCAL") ) 			
		
		cTitulo := If( lExtOrc, STR0049, STR0050 ) // "Material de Implantação Extra"#"Cortesia Material de Implantação"
		
		lConfirm := ( FWExecView( cTitulo,'VIEWDEF.TECA740B', MODEL_OPERATION_INSERT, /*oDlg*/, {||.T.} /*bCloseOk*/, ;  //  "Cortesia Material de Implantação" 
								{||.T.}/*bOk*/,30,/*aButtons*/, {||.T.}/*bCancel*/ ) == 0 )
		
		If lConfirm
		
			If IsInCallStack("At870GerOrc")	
				oModelMI:SetNoInsertLine(.F.)
				oModelMI:SetNoDeleteLine(.F.)
				oModelMI:SetNoUpdateLine(.F.)
			EndIf
		
			aMatImp := At740BGet()
			
			// Remove os itens que foram não fazem mais parte da cortesia	
			For nI:=1 To Len(aMatImp)
						
				If oModelRH:SeekLine( { { "TFF_ITEM", aMatImp[nI][1] }, { "TFF_PRODUT", aMatImp[nI][2] } } )	
					
					For nX:=1 To oModelMI:Length()
						
						oModelMI:GoLine(nX)							
						
						If oModelMI:GetValue("TFG_COBCTR") == "1" .Or. Empty(oModelMI:GetValue("TFG_COBCTR")) 
							Loop
						EndIf
						
						nPosItem := aScan( aMatImp[nI][3], { |x| 	x[1] == oModelMI:GetValue("TFG_ITEM") .And. ;
																		x[2] == oModelMI:GetValue("TFG_PRODUT") } )
						
						If nPosItem == 0	
							oModelMI:DeleteLine()
						EndIf				
							
					Next nI
										
				EndIf
				
			Next nI											
			
			// Adiciona ou atualiza os itens de cortesia
			If Len(aMatImp) > 0
			
				For nI:=1 To Len(aMatImp)				
				
					If oModelRH:SeekLine( { { "TFF_ITEM", aMatImp[nI][1] }, { "TFF_PRODUT", aMatImp[nI][2] } } )		
				
						For nX:=1 To Len(aMatImp[nI][3])
					
							If Empty(aMatImp[nI][3][nX][2]) 
								Loop
							EndIf
							
							If ! oModelMI:SeekLine( { { "TFG_ITEM", aMatImp[nI][3][nX][1] },; 	
														 { "TFG_PRODUT", aMatImp[nI][3][nX][2] },; 
															{ "TFG_COBCTR", "2" } } )																								
								If oModelMI:Length() > 1 .Or. ! Empty(oModelMI:GetValue("TFG_PRODUT"))
									oModelMI:Goline(oModelMI:Length())
									cNumItem := Soma1(oModelMI:GetValue("TFG_ITEM"))
									oModelMI:AddLine()							
									oModelMI:LoadValue( "TFG_ITEM", cNumItem  )							
								EndIf					
							EndIf							
								
							oModelMI:SetValue( "TFG_PRODUT"	, aMatImp[nI][3][nX][2] )
							oModelMI:SetValue( "TFG_DESCRI"	, aMatImp[nI][3][nX][3] )
							oModelMI:SetValue( "TFG_UM"		, aMatImp[nI][3][nX][4] )
							oModelMI:SetValue( "TFG_QTDVEN"	, aMatImp[nI][3][nX][5] )
							oModelMI:SetValue( "TFG_PERINI"	, aMatImp[nI][3][nX][6] )
							oModelMI:SetValue( "TFG_PERFIM"	, aMatImp[nI][3][nX][7] )
							oModelMI:SetValue( "TFG_TES"	, aMatImp[nI][3][nX][8] )
							oModelMI:SetValue( "TFG_CODPAI"	, aMatImp[nI][3][nX][9] )
							oModelMI:SetValue( "TFG_COBCTR"	, "2" )	
							
							If IsInCallStack("At870GerOrc")
								oModelMI:SetValue( "TFG_PRCVEN", aMatImp[nI][3][nX][10] )
								oModelMI:SetValue( "TFG_TOTAL", aMatImp[nI][3][nX][11] )
								oModelMI:SetValue( "TFG_VALDES", aMatImp[nI][3][nX][12] )
								oModelMI:SetValue( "TFG_DESCON", aMatImp[nI][3][nX][13] )
								If Empty( oModelMI:GetValue( "TFG_COD" ) )
									oModelMI:SetValue( "TFG_COD", aMatImp[nI][3][nX][19] )
								EndIf
							Else
							   oModelMI:SetValue( "TFG_PRCVEN" , 0 )   // Determina valor Preço de Venda R$ 0 quando Cortesia de Material de Implantação
							  							   		   					
					    	EndIf													
											
						Next nX
						
					EndIf
					
				Next nI
				
			EndIf				
			
			If IsInCallStack("At870GerOrc")	
				oModelMI:SetNoInsertLine(.T.)
				oModelMI:SetNoDeleteLine(.T.)
				oModelMI:SetNoUpdateLine(.T.)
			EndIf			
			
			oModelRH:GoLine(1)
				
		EndIf 
		
	ElseIf cRegra == "004" // Cortesia MC
	
		// Atualiza os dados de local da cortesia
		At740CSetLoc( oModelLC, FwFldGet("TFL_LOCAL") )
		At740CSetRec( oModel  , FwFldGet("TFL_LOCAL") )
		At740CSetMat( oModel	 , FwFldGet("TFL_LOCAL") )		
		
		
		cTitulo := If( lExtOrc, STR0051, STR0052 ) // "Material de Consumo Extra"#"Cortesia Material de Consumo"
		
		lConfirm := ( FWExecView( cTitulo,'VIEWDEF.TECA740C', MODEL_OPERATION_INSERT, /*oDlg*/, {||.T.} /*bCloseOk*/, ;  //  "Cortesia Material de Consumo" 
								{||.T.}/*bOk*/,30,/*aButtons*/, {||.T.}/*bCancel*/ ) == 0 )
								
		If lConfirm
	
			If IsInCallStack("At870GerOrc")	
				oModelMC:SetNoInsertLine(.F.)
				oModelMC:SetNoDeleteLine(.F.)
				oModelMC:SetNoUpdateLine(.F.)
			EndIf		
		
			aMatCons := At740CGet()
			
			// Remove os itens que foram não fazem mais parte da cortesia	
			For nI:=1 To Len(aMatCons)
						
				If oModelRH:SeekLine( { { "TFF_ITEM", aMatCons[nI][1] }, { "TFF_PRODUT", aMatCons[nI][2] } } )	
					
					For nX:=1 To oModelMC:Length()
						
						oModelMC:GoLine(nX)							
						
						If oModelMC:GetValue("TFH_COBCTR") == "1" .Or. Empty(oModelMC:GetValue("TFH_COBCTR"))
							Loop
						EndIf
						
						nPosItem := aScan( aMatCons[nI][3], { |x| x[1] == oModelMC:GetValue("TFH_ITEM") .And. ;
																		x[2] == oModelMC:GetValue("TFH_PRODUT") } )
						
						If nPosItem == 0	
							oModelMC:DeleteLine()
						EndIf				
							
					Next nI
										
				EndIf
				
			Next nI				
			
			If Len(aMatCons) > 0	
			
				For nI:=1 To Len(aMatCons)				
				
					If oModelRH:SeekLine( { { "TFF_ITEM", aMatCons[nI][1] }, { "TFF_PRODUT", aMatCons[nI][2] } } )		
				
						For nX:=1 To Len(aMatCons[nI][3])
					
							If Empty(aMatCons[nI][3][nX][2]) 
								Loop
							EndIf
														
							If ! oModelMC:SeekLine( { 	{ "TFH_ITEM", aMatCons[nI][3][nX][1] },;
															{ "TFH_PRODUT", aMatCons[nI][3][nX][2] },; 
															{ "TFH_COBCTR", "2" } } )																								
								If oModelMC:Length() > 1 .Or. ! Empty(oModelMC:GetValue("TFH_PRODUT"))
									oModelMC:Goline(oModelMC:Length())
									cNumItem := Soma1(oModelMC:GetValue("TFH_ITEM"))
									oModelMC:AddLine()							
									oModelMC:LoadValue( "TFH_ITEM", cNumItem  )							
								EndIf					
							EndIf							
								
							oModelMC:SetValue( "TFH_PRODUT"	, aMatCons[nI][3][nX][2] )
							oModelMC:SetValue( "TFH_DESCRI"	, aMatCons[nI][3][nX][3] )
							oModelMC:SetValue( "TFH_UM"		, aMatCons[nI][3][nX][4] )
							oModelMC:SetValue( "TFH_QTDVEN"	, aMatCons[nI][3][nX][5] )
							oModelMC:SetValue( "TFH_PERINI"	, aMatCons[nI][3][nX][6] )
							oModelMC:SetValue( "TFH_PERFIM"	, aMatCons[nI][3][nX][7] )
							oModelMC:SetValue( "TFH_TES"	, aMatCons[nI][3][nX][8] )
							oModelMC:SetValue( "TFH_CODPAI"	, aMatCons[nI][3][nX][9] )
							oModelMC:SetValue( "TFH_COBCTR"	, "2" )
							
							If IsInCallStack("At870GerOrc")
								oModelMC:SetValue( "TFH_PRCVEN", aMatCons[nI][3][nX][10] )
								oModelMC:SetValue( "TFH_TOTAL", aMatCons[nI][3][nX][11] )
								oModelMC:SetValue( "TFH_VALDES", aMatCons[nI][3][nX][12] )
								oModelMC:SetValue( "TFH_DESCON", aMatCons[nI][3][nX][13] )
								If Empty( oModelMC:GetValue( "TFH_COD" ) )
									oModelMC:SetValue( "TFH_COD", aMatCons[nI][3][nX][19] )
								EndIf
							Else
							   oModelMC:SetValue( "TFH_PRCVEN" , 0 )   // Determina valor Preço de Venda R$ 0 quando Cortesia de Material de Consumo
							   							  
						 EndIf														
											
						Next nX
						
					EndIf
					
				Next nI				
						
			EndIf	
			
			If IsInCallStack("At870GerOrc")	
				oModelMC:SetNoInsertLine(.T.)
				oModelMC:SetNoDeleteLine(.T.)
				oModelMC:SetNoUpdateLine(.T.)
			EndIf			
			
			oModelRH:GoLine(1)			
			
		EndIf
	
	EndIf
	
EndIf		

Return(Nil)


//------------------------------------------------------------------------------
/*/{Protheus.doc} At740VlVlr
	
Função para validação dos valores para os recursos humanos

@sample 	At740VlVlr(oModel,cCpoSelec)

@since		15/04/2014      
@version	P12

@return 	lRet, Lógico, retorna .T. se data for válida.

@param  	cModelo, Caracter, nome do modelo de dados principal.
@param  	cCpoSelec, Caracter, nome do campo da data selecionada para validação.

/*/
//------------------------------------------------------------------------------
Function At740VlVlr(cModel,cCpoSelec,oModel)

Local oMdl   := Nil
Local lRet   := .F.
Local lExtra := .F.

Default oModel := FwModelActive()
  
If oModel != Nil

	If oModel:GetId() == "TECA740" 
		oMdl := oModel:GetModel(cModel)
	Else
		oMdl := oModel
	EndIf
	
	If oMdl != Nil
	
		If Left(cCpoSelec,3) == "TFF"
			lExtra := (oMdl:GetValue("TFF_COBCTR") == "2")
		ElseIf Left(cCpoSelec,3) == "TFG" 
			lExtra := (oMdl:GetValue("TFG_COBCTR") == "2")
		ElseIf Left(cCpoSelec,3) == "TFH"
			lExtra := (oMdl:GetValue("TFH_COBCTR") == "2")
		EndIf
		
		If lExtra
		
			If (IsInCallStack("At740Cortesia") .Or. IsInCallStack("At870GerOrc"))
				lRet := .T.
			Else			
				If oMdl:GetValue(cCpoSelec) > 0
					Help(,,"AT740VLR",,"O valor do preço de venda para a cortesia, deve ser igual a 0.",1,0) // "O valor do preço de venda para a cortesia, deve ser igual a 0."				
				Else
					lRet := .T. 
				EndIf						
			EndIf	
					 
		Else
		
			If (IsInCallStack("At870GerOrc") .Or. IsInCallStack("At740Cortesia"))
				lRet := .T.
			Else			
				If oMdl:GetValue(cCpoSelec) <= 0		
					Help(,,"AT740VLR",,STR0054,1,0) // "O valor do preço de venda, deve ser maior que 0."
				Else 
					lRet := .T.	
				EndIf
			EndIf				
		
		EndIf
		
	EndIf
	
EndIf

Return lRet


//------------------------------------------------------------------------------
/*/{Protheus.doc} At740VldTFF
	
Valida se existe o recurso ja criado na configuração de alocação do atendente

@sample 	At740VldTFF(cContrato,cCodTFF,cFilTFF)

@since		24/04/2014      
@version	P12

@return 	lRet, Lógico, retorna .T. se data for válida.

@param  	cContrato, Caracter, Numero do contrato para a consistencia.
@param  	cCodTFF, Caracter, codigo do recurso para a consistencia.
@param  	cFilTFF, Caracter, filial do recurso para a consistencia.

/*/
//------------------------------------------------------------------------------
Function At740VldTFF( cContrato, cCodTFF, cFilTFF )

Local lRet  := .T.
Local aArea := GetArea()
Local lFilTFF := FindFunction("ExistFilTFF") .And. ExistFilTFF()

Default cFilTFF := xFilial("TFF", cFilAnt)

dbSelectArea("ABQ")
ABQ->(dbSetOrder(2))

If ABQ->(dbSeek(xFilial("ABQ")+cContrato+"CN9"))
		
	While ABQ->(!Eof()) .And. ABQ->ABQ_FILIAL == xFilial("ABQ") .And. ;
		  	ABQ->ABQ_CONTRT == cContrato .And. ABQ->ABQ_ORIGEM == "CN9"

		IF !lFilTFF	
			If ABQ->ABQ_CODTFF == cCodTFF
				lRet := .F.
				Exit
			EndIf
		ELSE
			If (ABQ->ABQ_CODTFF == cCodTFF) .AND. (ABQ->ABQ_FILTFF == cFilTFF)
				lRet := .F.
				Exit
			EndIf
		ENDIF
		
		ABQ->(dbSkip())
	
	EndDo
	
EndIf	

RestArea(aArea)

Return(lRet) 

//-------------------------------------------
/*/{Protheus.doc} At740AjSX7()
	Ajusta o dicionário de gatilhos
/*/
Function At740AjSX7()

DbSelectArea("SX7")
SX7->( DbSetOrder( 1 ) ) // X7_CAMPO+X7_SEQUENC

If !SX7->( DbSeek( "TFF_CALEND"+"001" ) ) .And. ;
	!( Alltrim(SX7->X7_REGRA) == 'Posicione( "AC0", 1, xFilial("AC0")+M->TFF_CALEND, "AC0_DESC" )' )

	RecLock("SX7",.T.) //Gatilho do campo TFF_CALEND para a descrição do calendário
	X7_CAMPO   := "TFF_CALEND"
	X7_SEQUENC := "001"
	X7_REGRA   := 'Posicione( "AC0", 1, xFilial("AC0")+M->TFF_CALEND, "AC0_DESC" )'
	X7_CDOMIN  := "TFF_DSCALE"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
	MsUnlock()
	
	DbSelectArea("SX3")
	DbSetOrder(2) // X3_CAMPO
	
	If SX3->( DbSeek( "TFF_CALEND" ) )
		RecLock("SX3",.F.)
		X3_TRIGGER = "S"
		MsUnlock()
	EndIf
	
EndIf

Return