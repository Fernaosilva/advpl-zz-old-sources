#INCLUDE "JURA057.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA057
Documento padrão E-billing

@author David Gonçalves Fernandes
@since 07/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA057()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NRW" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NRW" )
JurSetBSize( oBrowse )
oBrowse:Activate()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author David Gonçalves Fernandes
@since 07/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA057", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA057", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA057", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA057", 0, 5, 0, NIL } ) // "Excluir"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA057", 0, 8, 0, NIL } ) // "Imprimir"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Codigos de Sistema E-billing

@author David Gonçalves Fernandes
@since 07/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel     := FWLoadModel( "JURA057" )
Local oStructNRW := FWFormStruct( 2, "NRW" ) //Doc padrão ebilling
Local oStructNRY := FWFormStruct( 2, "NRY" ) // Fase E-Billing

Local oStructNRZ := FWFormStruct( 2, "NRZ" ) // Tarefa E-Billing
Local oStructNRV := FWFormStruct( 2, "NRV" ) // Categoria E-Billing
Local oStructNS2 := FWFormStruct( 2, "NS2" ) // Categoria E-Billing (De-Para)
Local oStructNS0 := FWFormStruct( 2, "NS0" ) // Tipo de Atividade E-Billing
//Local oStructNS1 := FWFormStruct( 2, "NS1" ) // Tipo de Atividade E-Billing (De-Para)
Local oStructNS3 := FWFormStruct( 2, "NS3" ) // Tipo de Despesa E-Billing
Local oStructNS4 := FWFormStruct( 2, "NS4" ) // Tipo de Despesa E-Billing (De-Para)

Local oStructNXN := FWFormStruct( 2, "NXN" ) // Tipo de Tabelados E-Billing
Local oStructNXO := FWFormStruct( 2, "NXO" ) // Tipo de Tabelados E-Billing (De-Para)

oStructNRY:RemoveField("NRY_COD")
oStructNRY:RemoveField("NRY_CDOC")
oStructNRV:RemoveField("NRV_COD")
oStructNRV:RemoveField("NRV_CDOC")
oStructNRZ:RemoveField("NRZ_COD")
oStructNRZ:RemoveField("NRZ_CFASE")
oStructNRZ:RemoveField("NRZ_CDOC")
oStructNS0:RemoveField("NS0_COD")
oStructNS0:RemoveField("NS0_CDOC")
//oStructNS1:RemoveField("NS1_COD")
//oStructNS1:RemoveField("NS1_CDOC")
//oStructNS1:RemoveField("NS1_CATIV")
oStructNS2:RemoveField("NS2_COD")
oStructNS2:RemoveField("NS2_CDOC")
oStructNS2:RemoveField("NS2_CCATE")
oStructNS3:RemoveField("NS3_COD")
oStructNS3:RemoveField("NS3_CDOC")
oStructNS4:RemoveField("NS4_COD")
oStructNS4:RemoveField("NS4_CDOC")
oStructNS4:RemoveField("NS4_CDESP")

oStructNXN:RemoveField("NXN_COD")
oStructNXN:RemoveField("NXN_CDOC")
oStructNXO:RemoveField("NXO_COD")
oStructNXO:RemoveField("NXO_CDOC")
oStructNXO:RemoveField("NXO_CSRVTB")

JurSetAgrp( "NRW",, oStructNRW )
/*
JurSetAgrp( "NRY",, oStructNRY )
//JurSetAgrp( "NRZ",, oStructNRZ )
JurSetAgrp( "NRV",, oStructNRV )
//JurSetAgrp( "NS2",, oStructNS2 )
JurSetAgrp( "NS0",, oStructNS0 )
JurSetAgrp( "NS3",, oStructNS3 )
//JurSetAgrp( "NS4",, oStructNS4 )
*/

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA057_NRW", oStructNRW, "NRWMASTER"  )

oView:AddGrid( "JURA057_NRY", oStructNRY, "NRYDETAIL"  )                                                          
oView:AddGrid( "JURA057_NRZ", oStructNRZ, "NRZDETAIL"  )
oView:AddGrid( "JURA057_NRV", oStructNRV, "NRVDETAIL"  )
oView:AddGrid( "JURA057_NS2", oStructNS2, "NS2DETAIL"  )
oView:AddGrid( "JURA057_NS0", oStructNS0, "NS0DETAIL"  )
//oView:AddGrid( "JURA057_NS1", oStructNS1, "NS1DETAIL"  )
oView:AddGrid( "JURA057_NS3", oStructNS3, "NS3DETAIL"  )
oView:AddGrid( "JURA057_NS4", oStructNS4, "NS4DETAIL"  )

oView:AddGrid( "JURA057_NXN", oStructNXN, "NXNDETAIL"  )
oView:AddGrid( "JURA057_NXO", oStructNXO, "NXODETAIL"  )

oView:CreateHorizontalBox( "FORMFIELD", 20 )
oView:CreateHorizontalBox( "FORFOLDER", 80 )

oView:CreateFolder("FOLDER_01","FORFOLDER")
oView:AddSheet("FOLDER_01", "ABA_01_01", STR0010 )  //"Fase / Tarefa"
oView:AddSheet("FOLDER_01", "ABA_01_02", STR0012 )  //"Tipo de Atividade"
oView:AddSheet("FOLDER_01", "ABA_01_03", STR0011 )  //"Categoria"
oView:AddSheet("FOLDER_01", "ABA_01_04", STR0013 )  //"Tipo de Despesa"
oView:AddSheet("FOLDER_01", "ABA_01_05", STR0025 )  //"Tipo de Serviço Tabelado"

oView:createVerticalBox("NRYGRID", 40,,,"FOLDER_01","ABA_01_01") //Fase
oView:createVerticalBox("NRZGRID", 60,,,"FOLDER_01","ABA_01_01") //Tarefa

oView:createHorizontalBox("NS0GRID", 100,,,"FOLDER_01","ABA_01_02") //Tipo de Atividade
//oView:createHorizontalBox("NS1GRID", 50,,,"FOLDER_01","ABA_01_02") //Tipo de Atividade (De-Para)

oView:createVerticalBox("NRVGRID", 40,,,"FOLDER_01","ABA_01_03") //Categoria
oView:createVerticalBox("NS2GRID", 60,,,"FOLDER_01","ABA_01_03") //Categoria (De-Para)

oView:createVerticalBox("NS3GRID", 40,,,"FOLDER_01","ABA_01_04") //Tipo de Despesa
oView:createVerticalBox("NS4GRID", 60,,,"FOLDER_01","ABA_01_04") //Tipo de Despesa (De-Para)

oView:createVerticalBox("NXNGRID", 40,,,"FOLDER_01","ABA_01_05") //Tipo de Serviço Tabelado
oView:createVerticalBox("NXOGRID", 60,,,"FOLDER_01","ABA_01_05") //Tipo de Serviço Tabelado (De-Para)

oView:SetOwnerView( "JURA057_NRW", "FORMFIELD"  )
oView:SetOwnerView( "JURA057_NRY", "NRYGRID" )

oView:SetOwnerView( "JURA057_NRZ", "NRZGRID" )
oView:SetOwnerView( "JURA057_NRV", "NRVGRID" )
oView:SetOwnerView( "JURA057_NS2", "NS2GRID" )
oView:SetOwnerView( "JURA057_NS0", "NS0GRID" )
//oView:SetOwnerView( "JURA057_NS1", "NS1GRID" )
oView:SetOwnerView( "JURA057_NS3", "NS3GRID" )
oView:SetOwnerView( "JURA057_NS4", "NS4GRID" )

oView:SetOwnerView( "JURA057_NXN", "NXNGRID" )
oView:SetOwnerView( "JURA057_NXO", "NXOGRID" )

oView:SetDescription( STR0007 ) // "Codigos de Sistema E-billing"
oView:EnableControlBar( .T. )

oView:EnableTitleView( "JURA057_NRY" )
oView:EnableTitleView( "JURA057_NRZ" )

oView:EnableTitleView( "JURA057_NRV" )
oView:EnableTitleView( "JURA057_NS2" )

oView:EnableTitleView( "JURA057_NS0" )

oView:EnableTitleView( "JURA057_NS3" )
oView:EnableTitleView( "JURA057_NS4" )

oView:EnableTitleView( "JURA057_NXN" )
oView:EnableTitleView( "JURA057_NXO" )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Codigos de Sistema E-billing

@author David Gonçalves Fernandes
@since 07/05/09
@version 1.0

@obs NRWMASTER - Dados do Codigos de Sistema E-billing
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNRW := FWFormStruct( 1, "NRW" ) //Doc padrão ebilling
Local oStructNRY := FWFormStruct( 1, "NRY" ) // Fase E-Billing
Local oStructNRZ := FWFormStruct( 1, "NRZ" ) // Tarefa E-Billing

Local oStructNRV := FWFormStruct( 1, "NRV" ) // Categoria E-Billing
Local oStructNS2 := FWFormStruct( 1, "NS2" ) // Categoria E-Billing (De-Para)
Local oStructNS0 := FWFormStruct( 1, "NS0" ) // Tipo de Atividade E-Billing
//Local oStructNS1 := FWFormStruct( 1, "NS1" ) // Tipo de Atividade E-Billing (De-Para)
Local oStructNS3 := FWFormStruct( 1, "NS3" ) // Tipo de Despesa E-Billing
Local oStructNS4 := FWFormStruct( 1, "NS4" ) // Tipo de Despesa E-Billing (De-Para)

Local oStructNXN := FWFormStruct( 1, "NXN" ) // Tipo de Tabelados E-Billing
Local oStructNXO := FWFormStruct( 1, "NXO" ) // Tipo de Tabelados E-Billing (De-Para)

Local oCommit    := JA057COMMIT():New()

/*
oStructNRY:RemoveField("NRY_CDOC")
oStructNRV:RemoveField("NRV_CDOC")
oStructNRZ:RemoveField("NRZ_CFASE")
oStructNRZ:RemoveField("NRZ_CDOC")
oStructNS0:RemoveField("NS0_CDOC")
oStructNS2:RemoveField("NS2_CDOC")
oStructNS2:RemoveField("NS2_CCATE")
oStructNS3:RemoveField("NS3_CDOC")
oStructNS4:RemoveField("NS4_CDOC")
oStructNS4:RemoveField("NS4_CDESP")
*/
//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA057", /*Pre-Validacao*/,{|oModel| JA057TOK(oModel)}, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NRWMASTER", NIL, oStructNRW, /*Pre-Validacao*/, /*Pos-Validacao*/ )

oModel:AddGrid( "NRYDETAIL" , "NRWMASTER"   /*cOwner*/, oStructNRY, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 
oModel:AddGrid( "NRZDETAIL" , "NRYDETAIL"   /*cOwner*/, oStructNRZ, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 
oModel:AddGrid( "NRVDETAIL" , "NRWMASTER"   /*cOwner*/, oStructNRV, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 
oModel:AddGrid( "NS2DETAIL" , "NRVDETAIL"   /*cOwner*/, oStructNS2, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 
oModel:AddGrid( "NS0DETAIL" , "NRWMASTER"   /*cOwner*/, oStructNS0, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 
//oModel:AddGrid( "NS1DETAIL" , "NS0DETAIL"   /*cOwner*/, oStructNS1, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 
oModel:AddGrid( "NS3DETAIL" , "NRWMASTER"   /*cOwner*/, oStructNS3, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 
oModel:AddGrid( "NS4DETAIL" , "NS3DETAIL"   /*cOwner*/, oStructNS4, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 

oModel:AddGrid( "NXNDETAIL" , "NRWMASTER"   /*cOwner*/, oStructNXN, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 
oModel:AddGrid( "NXODETAIL" , "NXNDETAIL"   /*cOwner*/, oStructNXO, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 

oModel:SetRelation( "NRYDETAIL"    , { { "NRY_FILIAL", "xFilial('NRY')" } , { "NRY_CDOC"   , "NRW_COD" } } , NRY->( IndexKey( 1 ) ) )
oModel:SetRelation( "NRZDETAIL"    , { { "NRZ_FILIAL", "xFilial('NRZ')" } , { "NRZ_CDOC"   , "NRW_COD" } , { "NRZ_CFASE"   , "NRY_COD" } } , NRZ->( IndexKey( 2 ) ) )
oModel:SetRelation( "NRVDETAIL"    , { { "NRV_FILIAL", "xFilial('NRV')" } , { "NRV_CDOC"   , "NRW_COD" } } , NRV->( IndexKey( 1 ) ) )
oModel:SetRelation( "NS2DETAIL"    , { { "NS2_FILIAL", "xFilial('NS2')" } , { "NS2_CDOC"   , "NRW_COD" } , { "NS2_CCATE"   , "NRV_COD" } } , NS2->( IndexKey( 3 ) ) )
oModel:SetRelation( "NS0DETAIL"    , { { "NS0_FILIAL", "xFilial('NS0')" } , { "NS0_CDOC"   , "NRW_COD" } } , NS0->( IndexKey( 1 ) ) )
//oModel:SetRelation( "NS1DETAIL"    , { { "NS1_FILIAL", "xFilial('NS1')" } , { "NS1_CDOC"   , "NRW_COD" } , { "NS1_CATIV"   , "NS0_COD" } } , NS1->( IndexKey( 1 ) ) )
oModel:SetRelation( "NS3DETAIL"    , { { "NS3_FILIAL", "xFilial('NS3')" } , { "NS3_CDOC"   , "NRW_COD" } } , NS3->( IndexKey( 1 ) ) )
oModel:SetRelation( "NS4DETAIL"    , { { "NS4_FILIAL", "xFilial('NS4')" } , { "NS4_CDOC"   , "NRW_COD" } , { "NS4_CDESP"   , "NS3_COD" } } , NS4->( IndexKey( 3 ) ) )

oModel:SetRelation( "NXNDETAIL"    , { { "NXN_FILIAL", "xFilial('NXN')" } , { "NXN_CDOC"   , "NRW_COD" } } , NXN->( IndexKey( 1 ) ) )
oModel:SetRelation( "NXODETAIL"    , { { "NXO_FILIAL", "xFilial('NXO')" } , { "NXO_CDOC"   , "NRW_COD" } , { "NXO_CSRVTB"  , "NXN_COD" } } , NXO->( IndexKey( 3 ) ) )

oModel:GetModel( "NRYDETAIL" ):SetUniqueLine( { "NRY_CFASE" } )   
oModel:GetModel( "NRZDETAIL" ):SetUniqueLine( { "NRZ_CTAREF" } )   
oModel:GetModel( "NRVDETAIL" ):SetUniqueLine( { "NRV_CCATE" } )   
oModel:GetModel( "NS2DETAIL" ):SetUniqueLine( { "NS2_CCATEJ" } )   
oModel:GetModel( "NS0DETAIL" ):SetUniqueLine( { "NS0_CATIV" } )   
//oModel:GetModel( "NS1DETAIL" ):SetUniqueLine( { "NS1_CATIVJ" } )   
oModel:GetModel( "NS3DETAIL" ):SetUniqueLine( { "NS3_CDESP" } )   
oModel:GetModel( "NS4DETAIL" ):SetUniqueLine( { "NS4_CDESPJ" } )   

oModel:GetModel( "NXNDETAIL" ):SetUniqueLine( { "NXN_CSRVTB" } )   
oModel:GetModel( "NXODETAIL" ):SetUniqueLine( { "NXO_CSRVTJ" } )   

oModel:SetDescription( STR0008 ) // "Modelo de Dados de Codigos de Sistema E-billing"
oModel:GetModel( "NRWMASTER" ):SetDescription( STR0009 ) // "Dados de Codigos de Sistema E-billing"

oModel:GetModel( "NRYDETAIL" ):SetDescription( STR0014 ) // "Fase E-billing"
oModel:GetModel( "NRZDETAIL" ):SetDescription( STR0015 ) // "Tarefa E-billing"
oModel:GetModel( "NRVDETAIL" ):SetDescription( STR0016 ) // "Categoria E-Billing"
oModel:GetModel( "NS2DETAIL" ):SetDescription( STR0017 ) // "Categorias do Jurídico" 
oModel:GetModel( "NS0DETAIL" ):SetDescription( STR0018 ) // "Tipo de Atividade E-Billing"
//oModel:GetModel( "NS1DETAIL" ):SetDescription( STR0019 ) // "Tipos de Atividade do Jurídico" 
oModel:GetModel( "NS3DETAIL" ):SetDescription( STR0020 ) // "Tipo de Despesa E-Billing"
oModel:GetModel( "NS4DETAIL" ):SetDescription( STR0021 ) // "Tipos de Despesa do Jurídico" 

oModel:GetModel( "NXNDETAIL" ):SetDescription( STR0023 ) // "Tipo de Serviço Tabelado E-Billing" 
oModel:GetModel( "NXODETAIL" ):SetDescription( STR0024 ) // "Tipos de Serviço Tabelado do Jurídico"  

oModel:GetModel( "NRYDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NRZDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NRVDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NS2DETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NS0DETAIL" ):SetDelAllLine( .T. )
//oModel:GetModel( "NS1DETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NS3DETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NS4DETAIL" ):SetDelAllLine( .T. )

oModel:GetModel( "NXNDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NXODETAIL" ):SetDelAllLine( .T. )

oModel:SetOptional( "NRYDETAIL" , .T. )
oModel:SetOptional( "NRZDETAIL" , .T. )

oModel:SetOptional( "NRVDETAIL" , .T. )
oModel:SetOptional( "NS2DETAIL" , .T. )

oModel:SetOptional( "NS0DETAIL" , .T. )
//oModel:SetOptional( "NS1DETAIL" , .T. )

oModel:SetOptional( "NS3DETAIL" , .T. )
oModel:SetOptional( "NS4DETAIL" , .T. )

oModel:SetOptional( "NXNDETAIL" , .T. )
oModel:SetOptional( "NXODETAIL" , .T. )

oModel:InstallEvent("JA057COMMIT", /*cOwner*/, oCommit)

JurSetRules( oModel, "NRWMASTER",, 'NRW' )
JurSetRules( oModel, "NRYDETAIL",, 'NRY' )
JurSetRules( oModel, "NRZDETAIL",, 'NRZ' )
JurSetRules( oModel, "NRVDETAIL",, 'NRV' )
JurSetRules( oModel, "NS2DETAIL",, 'NS2' )
JurSetRules( oModel, "NS0DETAIL",, 'NS0' )
//JurSetRules( oModel, "NS1DETAIL",, 'NS1' )
JurSetRules( oModel, "NS3DETAIL",, 'NS3' )
JurSetRules( oModel, "NS4DETAIL",, 'NS4' )

JurSetRules( oModel, "NXNDETAIL",, 'NS3' )
JurSetRules( oModel, "NXODETAIL",, 'NS4' )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA057CHAV
Valida se o campo editado já existem em outro registro, do mesmo tipo,
para o mesmo documento

@Param  cCampo	Campo que está sendo editado, para chamada pelo dicionário
@return lRet 		indica se a velidação foi bem sucedida ou não
@sample	JA057CHAV('NS1_CATIVJ')

@author David Gonçalves Fernandes
@since 03/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA057CHAV(cCampo)
Local aArea       := GetArea()
Local lRet		  := .T.
Local oModel	  := FwModelActive()
Local nPos        := 0
Local nI          := 0
Local oGrid1	  := nil
Local oGrid2	  := nil
Local nQtdLine	  := 0
Local nQtdLine2   := 0
Local nLinha	  := 0
Local nGrid1Ln	  := 0
Local nGrid2Ln	  := 0
Local cTabela     := ''
Local cValor      := ''
Local lCodTarVaz  := .F. 

Default cCampo	  := ''

If cCampo == "NRZ_CTAREF"
	oGrid1  := oModel:GetModel("NRYDETAIL")  //Fase
	oGrid2  := oModel:GetModel("NRZDETAIL")	//Tarefa
ElseIf cCampo == "NS2_CCATEJ"
	oGrid1 := oModel:GetModel("NRVDETAIL")  //Categoria
	oGrid2 := oModel:GetModel("NS2DETAIL")  //Categoria (de-para)
ElseIf cCampo == "NXO_CSRVTJ"
	oGrid1 := oModel:GetModel('NXNDETAIL')  //Serviços tabelado
	oGrid2 := oModel:GetModel('NXODETAIL')  //Serviços tabelado (de-para)
ElseIf cCampo == "NS4_CDESPJ"
	oGrid1 := oModel:GetModel("NS3DETAIL")  //Despesa
	oGrid2 := oModel:GetModel("NS4DETAIL")  //Despesa (de-para)
Else
	cCampo := ''
EndIf

If !Empty(cCampo)
	cTabela := SUBSTR(cCampo,1,3) 
	cValor  := FWFldGet(cCampo)
EndIf

nGrid1Ln := oGrid1:nLine
nGrid2Ln := oGrid2:nLine

If lRet .AND. cCampo <> ''
	
	nQtdLine := oGrid1:GetQtdLine()
	For nLinha := 1 to nQtdLine
		oGrid1:GoLine(nLinha)
			
		nQtdLine2 := oGrid2:GetQtdLine()
		For nI := 1 To nQtdLine2
			If !oGrid2:IsEmpty(nI) .And. !oGrid2:IsDeleted(nI) .And. ( oGrid2:GetValue(cCampo, nI) == cValor ) .And. nLinha <> nGrid1Ln
				nPos := nI
				Exit
			EndIf
		Next
			
		If nPos > 0
			lRet := .F.
			Exit
		EndIf
	Next
EndIf

oGrid1:GoLine(nGrid1Ln)
oGrid2:GoLine(nGrid2Ln)

If lRet
	If cTabela == "NRZ"
		If Empty(oGrid1:GetValue("NRY_CFASE"))
	  	lCodTarVaz := .T.
			lRet := .F.
		EndIf
	EndIf
EndIf

If !lRet
    If lCodTarVaz
		JurMsgErro( STR0026+" "+STR0014 ) // "É necessário preencher as informações de" ## "Fase E-Billing"
	Else
		JurMsgErro( STR0022 ) //"Já existe registo com este código"
	EndIf
EndIf
	
RestArea(aArea)
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA057TOK
Pós-validação do modelo de dados

@Param  oModel	Campo que está sendo editado, para chamada pelo dicionário
@return lRet 	Indica se a velidação foi bem sucedida

@author Luciano Pereira dos Santos
@since 12/08/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA057TOK(oModel)
Local lRet       := .T.
Local aModel     := {{"NRY","NRZ"},{"NS0","NS0" },{"NRV","NS2" },{"NS3","NS4"},{"NXN","NXO"}}
Local cMsg		 := ""
Local oGrid1	 := nil
Local oGrid2	 := nil
Local nGrid1Ln   := 0
Local nI		 := 0 	
Local nY		 := 0 
Local lTodosGridsVazios := .T. 

For nI := 1 to len(aModel)  //Percorre os modelos Pai/Filho 
	oGrid1 := oModel:GetModel(aModel[nI][1]+"DETAIL")
	If !oGrid1:IsEmpty()
	   lTodosGridsVazios := .F. 
	   nGrid1Ln := oGrid1:nLine
	   For nY := 1 to oGrid1:GetQtdLine()  //Percorre os pais			
			oGrid1:GoLine(nY) 
			If !oGrid1:IsDeleted()
				oGrid2 := oModel:GetModel(aModel[nI][2]+"DETAIL")
			    If oGrid2:IsEmpty() .or. J057DelGrd(oGrid2) 
					Do Case
						Case aModel[nI][2] == "NRZ"
				    		cMsg += STR0014+","+STR0027+Alltrim(str(nY))+":"+CRLF+CRLF +STR0026+STR0015  //#"Fase E-billing" ##" linha " ###"É necessário preencher as informções de "  ###"Tarefa E-billing"
						Case aModel[nI][2] == "NS2"
							cMsg += STR0016+","+STR0027+Alltrim(str(nY))+":"+CRLF+CRLF +STR0026+STR0017  //#"Categoria E-Billing" ##" linha " ###"É necessário preencher as informções de " #### "Categorias do Jurídico" 
						Case aModel[nI][2] == "NS4"
							cMsg += STR0020+","+STR0027+Alltrim(str(nY))+":"+CRLF+CRLF +STR0026+STR0021  //#"Tipo de Despesa E-Billing" ##" linha " ###"É necessário preencher as informções de " #### "Tipos de Despesa do Jurídico" 
						Case aModel[nI][2] == "NXO"
							cMsg += STR0023+","+STR0027+Alltrim(str(nY))+":"+CRLF+CRLF +STR0026+STR0024  //#"Tipo de Serviço Tabelado E-Billing" ##" linha " ###"É necessário preencher as informções de " #### "Tipos de Serviço Tabelado do Jurídico"
					EndCase
					lRet := .F.
					Exit
	            EndIf
	            
	            If lRet .and. aModel[nI][1] $ "NRY|NS0|NRV" // Validação para obrigar a preencher Fase/Tarefa/Atividade/Categoria 
                	Do Case	
	                	Case oModel:GetModel("NRYDETAIL"):IsEmpty() .or. J057DelGrd(oModel:GetModel("NRYDETAIL")) 
	                		cMsg += STR0026+STR0014  //# "É necessário preencher as informções de "  ##"Fase E-billing" 
	                		lRet := .F.
							Exit
	                	Case oModel:GetModel("NRZDETAIL"):IsEmpty() .or. J057DelGrd(oModel:GetModel("NRZDETAIL")) 
	                		cMsg += STR0026+STR0015  //#"É necessário preencher as informções de "  ##"Tarefa E-billing" 
	                		lRet := .F.
							Exit
	                	Case oModel:GetModel("NS0DETAIL"):IsEmpty() .or.J057DelGrd(oModel:GetModel("NS0DETAIL"))
	            			cMsg += STR0026+STR0018 //#"É necessário preencher as informções de "  ##"Tipo de Atividade E-Billing"
	                    	lRet := .F.
							Exit
						Case oModel:GetModel("NRVDETAIL"):IsEmpty() .or. J057DelGrd(oModel:GetModel("NRVDETAIL")) 
	                		cMsg += STR0026+STR0016  //#"É necessário preencher as informções de "  ##"Categoria E-Billing" 
	                		lRet := .F.
							Exit	
					  EndCase
	            EndIf
	            	            
	    	EndIf  
	    	
	    Next nY
		oGrid1:GoLine(nGrid1Ln)
	EndIf
    If !lRet
	 	Exit
	EndIf
Next nI

If !Empty(cMsg)
	JurMsgErro( cMsg )
EndIf

If lRet .And. lTodosGridsVazios // validação para não permitir a inclusão apenas do cabeçalho dos Documentos Padrões Ebilling.
   JurMsgErro( STR0028 )  // 'O preenchimento das pastas do "Documento Padrão E-Billing" é obrigatório.'
   lRet := .F. 
EndIf	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J057DelGrd()
Valida se todas as linhas do grid estao deletadas

@Param  oGrid	Grid a ser verificado
@return lRet 	.T. se todas as linhas do grid estao deletadas

@author Luciano Pereira dos Santos
@since 12/08/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static function J057DelGrd(oGrid)
Local lRet     := .T.
Local nGridLn  := 0
Local nI       := 0 

nGridLn := oGrid:nLine

For nI := 1 to oGrid:GetQtdLine()
	If !oGrid:IsDeleted(nI)
    	lRet := .F.
    	Exit
    EndIf
Next nI

oGrid:GoLine(nGridLn)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J057Pesc
Filtra os registros da pesquisa de categoria juridica (NRN1), para que apresente apenas os registros validos.

@param 	oGrid1   	Grid NRV
@param 	oGrid2 		Grid NS2

@author Wellington Coelho
@since 21/08/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J057Pesc()
Local oModel    := FwModelActive()
Local oGrid1    := oModel:GetModel("NRVDETAIL")
Local oGrid2    := oModel:GetModel("NS2DETAIL")
Local nQtdLine1	:= oGrid1:GetQtdLine()
Local nQtdLine2	:= oGrid2:GetQtdLine()
Local aPesc	    := {}
Local nI        := 0
Local nJ        := 0
Local nCont	    := 0
Local cRet	    := "@#@#"

For nI := 1 To nQtdLine1
	oGrid1:GoLine(nI)
	For nJ := 1 To oGrid2:GetQtdLine()
		If !oGrid2:IsDeleted(nJ)
			If nCont == 0
				cRet := "@#NRN->NRN_COD <> '" + oGrid2:Getvalue("NS2_CCATEJ",nJ) + "'"
				nCont++
			Else
				cRet += " .AND. NRN->NRN_COD <> '" + oGrid2:Getvalue("NS2_CCATEJ",nJ) + "'"
			EndIf
		EndIf
	Next
Next

If nCont > 0
	cRet += "@#"
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J057PescB
Filtra os registros da pesquisa de categoria juridica (NRH3 e NRD1), para que apresente apenas os registros validos.

@param 	cConsulta  Consulta que chamou a função (NRH3 ou NRD1).

@author Julio de Paula Paz
@since 13/10/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J057PescB(cConsulta)
Local oModel       := FwModelActive()
Local oGridNS3     := oModel:GetModel("NS3DETAIL")
Local oGridNS4 	   := oModel:GetModel("NS4DETAIL")
Local oGridNXO 	   := oModel:GetModel("NXODETAIL")
Local oGridNXN 	   := oModel:GetModel("NXNDETAIL")
Local nQtdLinNS3   := oGridNS3:GetQtdLine()
Local nQtdLinNXN   := oGridNXN:GetQtdLine()
Local aPesc        := {}
Local nI           := 0
Local nJ           := 0
Local nCont        := 0
Local cRet         := "@#@#"

Begin Sequence
   If cConsulta == "NRH3" 
      For nI := 1 To nQtdLinNS3
          oGridNS3:GoLine(nI)
          For nJ := 1 To oGridNS4:GetQtdLine()
              oGridNS4:GoLine(nJ)
              If !oGridNS4:IsDeleted()
                 If nCont == 0
                    cRet := "@#NRH->NRH_COD <> '" + oGridNS4:Getvalue("NS4_CDESPJ") + "' " 
                    nCont++
                 Else
                    cRet += " .AND. NRH->NRH_COD <> '" + oGridNS4:Getvalue("NS4_CDESPJ") + "' "
                 EndIf
              EndIf
          Next
      Next
   ElseIf cConsulta == "NRD1"
      For nI := 1 To nQtdLinNXN
          oGridNXN:GoLine(nI)
          For nJ := 1 To oGridNXO:GetQtdLine()
              oGridNXO:GoLine(nJ)
              If !oGridNXO:IsDeleted()
                 If nCont == 0
                    cRet := "@#NRD->NRD_COD <> '" + oGridNXO:Getvalue("NXO_CSRVTJ") + "' "
                    nCont++
                 Else
                    cRet += " .AND. NRD->NRD_COD <> '" + oGridNXO:Getvalue("NXO_CSRVTJ") + "' " 
                 EndIf
              EndIf
          Next
      Next
   EndIf

   If nCont > 0
      cRet += "@#"
   EndIf

End Sequence

Return cRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA057COMMIT
Classe interna implementando o FWModelEvent, para execução de função 
durante o commit.

@author Cristina Cintra Santos
@since 21/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Class JA057COMMIT FROM FWModelEvent
    Method New()
    Method InTTS()
End Class

Method New() Class JA057COMMIT
Return

Method InTTS(oSubModel, cModelId) Class JA057COMMIT
	JFILASINC(oSubModel:GetModel(), "NRW", "NRWMASTER", "NRW_COD")
Return
