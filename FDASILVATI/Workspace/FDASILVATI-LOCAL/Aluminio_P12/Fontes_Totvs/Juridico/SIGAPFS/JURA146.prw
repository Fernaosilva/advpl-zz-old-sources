#INCLUDE "JURA146.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA146
Consulta de WO / WO por caso

@author David Gonçalves Fernandes
@since 29/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA146()
Local oRelation,  oFWLayer
Local oPanelDown, oPanelUp

Local aCoors  := FwGetDialogSize( oMainWnd )

Private oDlg
Private nOperacao := 0
Private oBrowseNUF, oBrowseNUG


Define MsDialog oDlg Title STR0001 From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel //"Operação de Pré-Faturas"

oFWLayer := FWLayer():New()
oFWLayer:Init( oDlg, .F., .T. )

// Painel Superior
oFWLayer:AddLine( 'UP', 50, .F. )
oFWLayer:AddCollumn( 'ALL', 100, .T., 'UP' )
oPanelUp := oFWLayer:GetColPanel( 'ALL', 'UP' )

oBrowseNUF := FWMBrowse():New()
oBrowseNUF:SetOwner( oPanelUp )
oBrowseNUF:SetDescription( STR0007 )
oBrowseNUF:SetAlias( "NUF" )             
oBrowseNUF:SetLocate()
oBrowseNUF:SetMenuDef( 'JURA146' )
oBrowseNUF:DisableDetails()
oBrowseNUF:SetProfileID('1')
oBrowseNUF:SetCacheView(.F.)
oBrowseNUF:SetWalkThru(.F.)
oBrowseNUF:SetAmbiente(.F.)	
JurSetLeg( oBrowseNUF, "NUF" )
JurSetBSize( oBrowseNUF )
oBrowseNUF:Activate()

// Painel Inferior
oFWLayer:addLine( 'DOWN', 50, .F. )
oFWLayer:AddCollumn( 'ALL' ,  100, .T., 'DOWN' )
oPanelDown  := oFWLayer:GetColPanel( 'ALL' , 'DOWN'  )

oBrowseNUG := FWMBrowse():New()
oBrowseNUG:SetOwner( oPanelDown )
oBrowseNUG:SetDescription( STR0007 )
oBrowseNUG:SetAlias( "NUG" )             
oBrowseNUG:SetMenuDef( 'JURA201' )
oBrowseNUG:DisableDetails()
oBrowseNUG:SetProfileID('2')
JurSetLeg( oBrowseNUG, "NUG" )
JurSetBSize( oBrowseNUG )
oBrowseNUG:Activate()

// Relacionamento entre os Paineis
oRelation := FWBrwRelation():New()
oRelation:AddRelation( oBrowseNUF  , oBrowseNUG , { { "NUG_FILIAL", "xFilial( 'NUG' )" }, {"NUG_CWO" , "NUF_COD"   } } )
oRelation:Activate()

Activate MsDialog oDlg Center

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

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"         , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0024, "J146FltCs()"     , 0, 1, 0, .T. } ) // "Pesq. por Caso"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA146" , 0, 2, 0, NIL } ) // "Visualizar"
/*
aAdd( aRotina, { STR0003, "VIEWDEF.JURA146" , 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA146" , 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA146" , 0, 5, 0, NIL } ) // "Excluir"
*/
aAdd( aRotina, { STR0011  ,"JA146SET()"     , 0, 6, 0, NIL } ) // "Cancelar WO"
aAdd( aRotina, { STR0023  ,"Sair146()"      , 0, 3, 0, NIL } )

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Time Sheets dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA146" )
Local oStructNUF := FWFormStruct( 2, "NUF" )
//Local oStructNUG := FWFormStruct( 2, "NUG" )

Local oStructNW0 := FWFormStruct( 2, "NW0" ) // "WO - Time-Sheet"
Local oStructNVZ := FWFormStruct( 2, "NVZ" ) // "WO - Despesa"
Local oStructNW4 := FWFormStruct( 2, "NW4" ) // "WO - Tabelado"
Local oStructNWC := FWFormStruct( 2, "NWC" ) // "WO - Êxito"
Local oStructNWD := FWFormStruct( 2, "NWD" ) // "WO - Fat Adic"
Local oStructNWE := FWFormStruct( 2, "NWE" ) // "WO - Fixo"

//oStructNUG:RemoveField( "NUG_COD" )
//oStructNUG:RemoveField( "NUG_CWO" )
JurSetAgrp( 'NUF',, oStructNUF ) //Define os agrupamentos dos campos // By JPP - 09/04/2014 - 17:12 - Requisito 003231 - Roadmap 2014 - Definição de agrupamentos da tabela NUF.

oStructNW0:RemoveField( "NW0_CWO" )
oStructNW0:RemoveField( "NW0_CPART1" )
oStructNVZ:RemoveField( "NVZ_CWO" )
oStructNW4:RemoveField( "NW4_CWO" )
oStructNW4:RemoveField( "NW4_CPART1" )
oStructNWC:RemoveField( "NWC_CWO" )
oStructNWD:RemoveField( "NVD_CWO" )
oStructNWE:RemoveField( "NWE_CWO" )

// By JPP - 10/04/2014 - 11:57  - Requisito 003231 - RoadMap - 2014 - Ocultar a exibição dos campos abaixo na tela de Consulta de WO.
//Na aba de “WO – Time Sheet” da tela de “Consulta de WO”, deverá ocultar os campos: NW0_SITUAC, NW0_PRECNF, NW0_CFATUR, NW0_CESCR, NW0_CANC, NW0_CODUSR, NW0_COTAC1 e NW0_COTAC2.
oStructNW0:RemoveField("NW0_SITUAC")
oStructNW0:RemoveField("NW0_PRECNF")
oStructNW0:RemoveField("NW0_CFATUR")
oStructNW0:RemoveField("NW0_CESCR")
oStructNW0:RemoveField("NW0_CANC")
oStructNW0:RemoveField("NW0_CODUSR")
oStructNW0:RemoveField("NW0_COTAC1")
oStructNW0:RemoveField("NW0_COTAC2")
oStructNW0:RemoveField("NW0_CPART2")  // By JPP - 02/07/2014 - 14:00 - Requisito 003231 - O campo NW0_CPART2 também não pode ser exibido em tela.   

// Na aba de “WO – Despesas” da tela de “Consulta de WO”, deverá ocultar os campos: NVZ_SITUAC, NVZ_PRECNF, NVZ_CFATUR, NVZ_CESCR, NVZ_CANC, NVZ_CODUSR, NVZ_COTAC1 e NVZ_COTAC2.
oStructNVZ:RemoveField( "NVZ_SITUAC" )
oStructNVZ:RemoveField( "NVZ_PRECNF" )
oStructNVZ:RemoveField( "NVZ_CFATUR" )
oStructNVZ:RemoveField( "NVZ_CESCR" )
oStructNVZ:RemoveField( "NVZ_CANC" )
oStructNVZ:RemoveField( "NVZ_CODUSR" )
oStructNVZ:RemoveField( "NVZ_COTAC1" )
oStructNVZ:RemoveField( "NVZ_COTAC2" )

// Na aba de “WO – Tabelado” da tela de “Consulta de WO”, deverá ocultar os campos: NW4_SITUAC, NW4_PRECNF, NW4_CFATUR, NW4_CESCR, NW4_CANC, NW4_CODUSR, NW4_COTAC1 e NW4_COTAC2.
oStructNW4:RemoveField( "NW4_SITUAC" )
oStructNW4:RemoveField( "NW4_PRECNF" )
oStructNW4:RemoveField( "NW4_CFATUR" )
oStructNW4:RemoveField( "NW4_CESCR" )
oStructNW4:RemoveField( "NW4_CANC" )
oStructNW4:RemoveField( "NW4_CODUSR" )
oStructNW4:RemoveField( "NW4_COTAC1" )
oStructNW4:RemoveField( "NW4_COTAC2" )

// Na aba de “WO – Parc. Adicional” da tela de “Consulta de WO”, deverá ocultar os campos: NWD_SITUAC, NWD_PRECNF, NWD_CFATUR, NWD_CESCR, NWD_CWO, NWD_CANC, NWD_CODUSR, NWD_COTAC1, NWD_COTAC2, NWD_COTAC3 e NWD_COTAC4.
oStructNWD:RemoveField( "NWD_SITUAC" )
oStructNWD:RemoveField( "NWD_PRECNF" )
oStructNWD:RemoveField( "NWD_CFATUR" )
oStructNWD:RemoveField( "NWD_CESCR" )
oStructNWD:RemoveField( "NWD_CWO" )
oStructNWD:RemoveField( "NWD_CANC" )
oStructNWD:RemoveField( "NWD_CODUSR" )
oStructNWD:RemoveField( "NWD_COTAC1" )
oStructNWD:RemoveField( "NWD_COTAC2" )
oStructNWD:RemoveField( "NWD_COTAC3" )
oStructNWD:RemoveField( "NWD_COTAC4" )

// Na aba de “WO – Parc. Fixo” da tela de “Consulta de WO”, deverá ocultar os campos: NWE_SITUAC, NWE_PRECNF, NWE_CFATUR, NWE_CESCR, NWE_CANC, NWE_CODUSR, NWE_COTAC1 e NWE_COTAC2.
oStructNWE:RemoveField( "NWE_SITUAC" )
oStructNWE:RemoveField( "NWE_PRECNF" )
oStructNWE:RemoveField( "NWE_CFATUR" )
oStructNWE:RemoveField( "NWE_CESCR" )
oStructNWE:RemoveField( "NWE_CANC" )
oStructNWE:RemoveField( "NWE_CODUSR" )
oStructNWE:RemoveField( "NWE_COTAC1" )
oStructNWE:RemoveField( "NWE_COTAC2" )

JurSetAgrp( 'NUF',, oStructNUF ) // Ativa o agrupamento de campos da tabela NUF definido no cadastro de agrupamentos.
// By JPP - 10/04/2014 - 11:57  - Requisito 003231 - RoadMap - 2014 - Fim da implementação

oView := FWFormView():New()
oView:SetModel( oModel )

oView:AddField( "JURA146_NUF", oStructNUF, "NUFMASTER"  )

oView:AddGrid(  "JURA146_NW0", oStructNW0, "NW0DETAIL"  ) //TS
oView:AddGrid(  "JURA146_NVZ", oStructNVZ, "NVZDETAIL"  ) //Desp
oView:AddGrid(  "JURA146_NW4", oStructNW4, "NW4DETAIL"  ) //Tab
//oView:AddGrid(  "JURA146_NWC", oStructNWC, "NWCDETAIL"  ) //Exito
oView:AddGrid(  "JURA146_NWD", oStructNWD, "NWDDETAIL"  ) //Adicional
oView:AddGrid(  "JURA146_NWE", oStructNWE, "NWEDETAIL"  ) //Fixo

oView:CreateFolder("FOLDER_01")
oView:AddSheet("FOLDER_01", "ABA_01_01",  STR0007 ) //"Consulta de WO"
oView:AddSheet("FOLDER_01", "ABA_02_01",  STR0013 ) //"WO - Time-Sheet"
oView:AddSheet("FOLDER_01", "ABA_03_01",  STR0014 ) //"WO - Despesas"
oView:AddSheet("FOLDER_01", "ABA_04_01",  STR0015 ) //"WO - Tabelado"
//oView:AddSheet("FOLDER_01", "ABA_05_01",  STR0019 ) //"WO - Parc. Êxito"
oView:AddSheet("FOLDER_01", "ABA_06_01",  STR0020 ) //"WO - Parc. Adicional"
oView:AddSheet("FOLDER_01", "ABA_07_01",  STR0021 ) //"WO - Parc. Fixo"


oView:createHorizontalBox("BOX_01_F01_A01",100,,,"FOLDER_01","ABA_01_01") //"WO"
oView:createHorizontalBox("BOX_01_F01_A02",100,,,"FOLDER_01","ABA_02_01") //"WO - Time-Sheet"
oView:createHorizontalBox("BOX_01_F01_A03",100,,,"FOLDER_01","ABA_03_01") //"WO - Despesas"
oView:createHorizontalBox("BOX_01_F01_A04",100,,,"FOLDER_01","ABA_04_01") //"WO - Tabelado"
//oView:createHorizontalBox("BOX_01_F01_A05",100,,,"FOLDER_01","ABA_05_01") //"WO - Parc. Êxito"
oView:createHorizontalBox("BOX_01_F01_A06",100,,,"FOLDER_01","ABA_06_01") //"WO - Parc. Adicional"
oView:createHorizontalBox("BOX_01_F01_A07",100,,,"FOLDER_01","ABA_07_01") //"WO - Parc. Fixo"

oView:SetOwnerView( "JURA146_NUF", "BOX_01_F01_A01" )
oView:SetOwnerView( "JURA146_NW0", "BOX_01_F01_A02" )
oView:SetOwnerView( "JURA146_NVZ", "BOX_01_F01_A03" )
oView:SetOwnerView( "JURA146_NW4", "BOX_01_F01_A04" )
//oView:SetOwnerView( "JURA146_NWC", "BOX_01_F01_A05" )
oView:SetOwnerView( "JURA146_NWD", "BOX_01_F01_A06" )
oView:SetOwnerView( "JURA146_NWE", "BOX_01_F01_A07" )

oView:SetDescription( STR0007 ) // "Consulta de WO"
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Time Sheets dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0

@obs NUFMASTER - Dados do Time Sheets dos Profissionais

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNUF    := FWFormStruct( 1, "NUF" )
//Local oStructNUG    := FWFormStruct( 1, "NUG" )

Local oStructNW0 := FWFormStruct( 1, "NW0" ) // "WO - Time-Sheet"
Local oStructNVZ := FWFormStruct( 1, "NVZ" ) // "WO - Despesa"
Local oStructNW4 := FWFormStruct( 1, "NW4" ) // "WO - Tabelado"
Local oStructNWC := FWFormStruct( 1, "NWC" ) // "WO - Êxito"
Local oStructNWD := FWFormStruct( 1, "NWD" ) // "WO - Fat Adic"
Local oStructNWE := FWFormStruct( 1, "NWE" ) // "WO - Fixo"
//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA146", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NUFMASTER", NIL, oStructNUF, /*Pre-Validacao*/, /*Pos-Validacao*/ )
//oModel:AddGrid( "NUGDETAIL" , "NUFMASTER"   /*cOwner*/, oStructNUG, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 

oModel:AddGrid( "NW0DETAIL" , "NUFMASTER"   /*cOwner*/, oStructNW0, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 
oModel:AddGrid( "NVZDETAIL" , "NUFMASTER"   /*cOwner*/, oStructNVZ, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 
oModel:AddGrid( "NW4DETAIL" , "NUFMASTER"   /*cOwner*/, oStructNW4, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 
oModel:AddGrid( "NWCDETAIL" , "NUFMASTER"   /*cOwner*/, oStructNWC, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 
oModel:AddGrid( "NWDDETAIL" , "NUFMASTER"   /*cOwner*/, oStructNWD, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 
oModel:AddGrid( "NWEDETAIL" , "NUFMASTER"   /*cOwner*/, oStructNWE, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 

oModel:SetDescription( STR0008 ) // "Modelo de Dados de Consulta de WO"
oModel:GetModel( "NUFMASTER" ):SetDescription( STR0009 ) // "Dados de Consulta de WO"

oModel:GetModel( "NW0DETAIL" ):SetDescription( STR0013 ) // "Dados de WO - Time-Sheet"
oModel:GetModel( "NVZDETAIL" ):SetDescription( STR0014 ) // "Dados de WO - Despesas"
oModel:GetModel( "NW4DETAIL" ):SetDescription( STR0015 ) // "Dados de WO - Tabelado"

oModel:GetModel( "NWCDETAIL" ):SetDescription( STR0019 ) // "WO - Parc. Êxito"
oModel:GetModel( "NWDDETAIL" ):SetDescription( STR0020 ) // "WO - Parc. Adicional"
oModel:GetModel( "NWEDETAIL" ):SetDescription( STR0021 ) // "WO - Parc. Fixo"

oModel:SetRelation( "NW0DETAIL", { { "NW0_FILIAL", "xFilial( 'NW0' ) " } , { "NW0_CWO", "NUF_COD" } } , NW0->( IndexKey( 8 ) ) )
oModel:SetRelation( "NVZDETAIL", { { "NVZ_FILIAL", "xFilial( 'NVZ' ) " } , { "NVZ_CWO", "NUF_COD" } } , NVZ->( IndexKey( 8 ) ) )
oModel:SetRelation( "NW4DETAIL", { { "NW4_FILIAL", "xFilial( 'NW4' ) " } , { "NW4_CWO" , "NUF_COD" } } , NW4->( IndexKey( 3 ) ) )

oModel:SetRelation( "NWCDETAIL", { { "NWC_FILIAL", "xFilial( 'NWC' ) " } , { "NWC_CWO" , "NUF_COD" } } , NWC->( IndexKey( 6 ) ) )
oModel:SetRelation( "NWDDETAIL", { { "NWD_FILIAL", "xFilial( 'NWD' ) " } , { "NWD_CWO" , "NUF_COD" } } , NWD->( IndexKey( 6 ) ) )
oModel:SetRelation( "NWEDETAIL", { { "NWE_FILIAL", "xFilial( 'NWE' ) " } , { "NWE_CWO" , "NUF_COD" } } , NWE->( IndexKey( 6 ) ) )

oModel:GetModel( "NW0DETAIL" ):SetUniqueLine( { "NW0_CTS"   } )
oModel:GetModel( "NVZDETAIL" ):SetUniqueLine( { "NVZ_CDESP" } )
oModel:GetModel( "NW4DETAIL" ):SetUniqueLine( { "NW4_CLTAB" } )
oModel:GetModel( "NWCDETAIL" ):SetUniqueLine( { "NWC_CEXITO" } )
oModel:GetModel( "NWDDETAIL" ):SetUniqueLine( { "NWD_CFTADC" } )
oModel:GetModel( "NWEDETAIL" ):SetUniqueLine( { "NWE_CFIXO " } )

JurSetRules( oModel, "NUFMASTER",, "NUF",,  )

JurSetRules( oModel, "NW0DETAIL",, "NW0",,  )
JurSetRules( oModel, "NVZDETAIL",, "NVZ",,  )
JurSetRules( oModel, "NW4DETAIL",, "NW4",,  )

JurSetRules( oModel, "NWCDETAIL",, "NWC",,  )
JurSetRules( oModel, "NWDDETAIL",, "NWD",,  )
JurSetRules( oModel, "NWEDETAIL",, "NWE",,  )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA146SET
Cancela o WO: 
Volta os lançamentos para 'Pende0nte'

@author David Gonçalves Fernandes
@since 04/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA146SET()
Local lRet      := .T.
Local aArea     := GetArea()
Local cWOCodig  := NUF->NUF_COD
Local aObs		  := {}
Local nLanctos  := 0
Local cMsg      := ''

	If NUF->NUF_SITUAC == '1'
		aOBS := JurMotWO('NUF_OBSCAN', STR0011, ) 
		If !Empty(aOBS)
			nLanctos := JACANCWO(cWOCodig, aObs)
			If nLanctos >= 0
				cMsg := Replicate('-',65) + CRLF + STR0016 + Alltrim(str(nLanctos)) + STR0017 // "WO Cancelado:" / " Lançamentos restaurados"
				AutoGrLog(cMsg)
			Else
				cMsg := STR0022 //"Problema para cancelar o WO"
			EndIf
		EndIf
	Else
		cMsg := STR0018 //"O WO já está cancelado"
		lRet := .F.
	EndIf
	
	If nLanctos >= 0
		JurLogLote()
	Else
		JurMsgErro( cMsg )
	EndIf
	
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Sair146()
Função para sair da tela de consulta de WO 

@author TOTVS
@since 04/01/10
@version 1.0

/*/
//-------------------------------------------------------------------

Function Sair146()
  oDlg:End()
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} J146FltCs()
Tela de paramentros para fazer filtro por caso. 

@oModel		Estrutura da tela de operações de pré-fatura que sofre ação do filtro 

@author Luciano Pereira dos Santos
@since 24/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------

Function J146FltCs()
//Local aArea      	:= GetArea()
Local oGetGrup      := Nil
Local oGetClie      := Nil
Local oGetLoja		:= Nil
Local oGetCaso		:= Nil
Local oDtIni		:= Nil
Local oDtFim		:= Nil
Local oDlg			:= Nil
Local lRet			:= .T.
Local cFiltro 		:= "1 = 1"
Local clblClien		:= JURX3INFO( 'NUG_CCLIEN' , "NX3_TITULO" ) // "Cód Cliente"
Local clblLoja		:= JURX3INFO( 'NUG_CLOJA'  , "NX3_TITULO" ) // "Cód Loja"
Local clblCaso		:= JURX3INFO( 'NUG_CCASO'  , "NX3_TITULO" ) // "Cód Caso"
Local dDtIni		:= Date() - 30 //Criavar( 'NUF_DTEMI' )
Local dDtFim		:= Date()
Local oFilDt		:= Nil
Local cFilDt		:= STR0030 // "Emissão"

Private cGetGrup	:= Criavar( 'A1_GRPVEN' )
Private cGetClie	:= Criavar( 'NUG_CCLIEN') 
Private cGetLoja	:= Criavar( 'NUG_CLOJA' ) 
Private cGetCaso	:= Criavar( 'NUG_CCASO' )



DEFINE MSDIALOG oDlg TITLE STR0025 FROM 0,0 TO 180,420 PIXEL // "Pesquisa por caso"

	oGetClie := TJurPnlCampo():New(05,05,60,22,oDlg, , 'NUG_CCLIEN',{|| },{|| cGetClie := oGetClie:Valor},,,,'SA1NX0') //"Cliente"

	oGetLoja := TJurPnlCampo():New(05,75,25,22,oDlg, , 'NUG_CLOJA',{|| },{|| cGetLoja := oGetLoja:Valor},,,,) //"Loja"
	oGetLoja:oCampo:bValid  := {|| J146VLDFL('1', oGetClie, oGetLoja, oGetCaso) }    

	oGetCaso := TJurPnlCampo():New(05,145,60,22,oDlg, ,'NUG_CCASO',{|| },{|| cGetCaso := oGetCaso:Valor},,,,'NVENX0') //"Caso"
	oGetCaso:oCampo:bValid  := {|| J146VLDFL('2', oGetClie, oGetLoja, oGetCaso) }

	oFilDt := TJurPnlCampo():New(35,05,60,22,oDlg, STR0029, '',{|| },{|| cFilDt:= oFilDt:Valor }, STR0030,,,,,(STR0030+';'+STR0031) ) //"Filtra Por" ## "Emissão" ### "Cancelamento"
	
	oDtIni := TJurPnlCampo():New(35,75,60,22,oDlg, STR0032, 'NUF_DTEMI',{|| },{|| dDtIni := oDtIni:Valor },DtoC(dDtIni),,,) //"Data Início"
	oDtFim := TJurPnlCampo():New(35,145,60,22,oDlg, STR0033, 'NUF_DTEMI',{|| },{|| dDtFim := oDtFim:Valor },DtoC(dDtFim),,,) //"Data Fim"
	
			
   	@ 070,005 Button STR0001 Size 050,012 PIXEL OF oDlg  Action ( lRet := (J146GetFlt(cGetClie, cGetLoja, cGetCaso, dDtIni, dDtFim, cFilDt )), IIf(lRet == .T.,oDlg:End(),.F.) ) //"Pesquizar"
	@ 070,075 Button STR0026 Size 050,012 PIXEL OF oDlg  Action (oBrowseNUF:SetFilterDefault(cFiltro)) //"Remover Filtro"
	@ 070,145 Button STR0023 Size 050,012 PIXEL OF oDlg  Action (oDlg:End(),lRet == .T.) //"Sair"
	
ACTIVATE MSDIALOG oDlg CENTERED 

//	RestArea( aArea )

Return lRet


//-------------------------------------------------------------------
/*/ { Protheus.doc } J146VLDFL
Rotina de validação e preenchimento dos campos Grupo,Cliente,Loja e Caso 
para filtrar por caso

@Param  cTipo   	Tipo da Ação: 1 = Cliente/Loja;  2 = Caso
@Param	oGetClie    Objeto da classe TJurPnlCampo contendo cliente
@Param	oGetLoja    Objeto da classe TJurPnlCampo contendo loja
@Param	oGetCaso    Objeto da classe TJurPnlCampo contendo Caso

@author Luciano Pereira dos Santos

@since 24/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J146VLDFL(cTipo, oGetClie, oGetLoja, oGetCaso)
Local lRet  := .T.     
Local cCaso := GETMV('MV_JCASO1') 

  If cTipo == '1' .And. !Empty(oGetClie:Valor) .And. !Empty(oGetLoja:Valor) 
		lRet := ExistCPO( 'SA1', oGetClie:Valor + oGetLoja:Valor) .Or. (Empty(oGetClie:Valor) .And. Empty(oGetLoja:Valor) )  
  EndIf   
  
  If cTipo == '2' .And. !Empty(oGetCaso:Valor)
    If cCaso == '1' .And. !Empty(oGetClie:Valor) .And. !Empty(oGetLoja:Valor) 
      lRet := ExistCPO( 'NVE', oGetClie:Valor + oGetLoja:Valor + oGetCaso:Valor)
    ElseIf cCaso == '2'
      lRet := ExistCPO( 'NVE', oGetCaso:Valor,3) 
      If lRet 
      	oGetClie:Valor := Posicione('NVE',3,xFilial('NVE')+oGetCaso:Valor, 'NVE_CCLIEN')
      	oGetLoja:Valor := Posicione('NVE',3,xFilial('NVE')+oGetCaso:Valor, 'NVE_LCLIEN')
      EndIf	
    Else
      lRet := .F.
      oGetCaso:Limpar()   
      JurMsgErro(STR0027) // "Preencher corretamente as informações"
    EndIf 
  EndIf

Return lRet  



//-------------------------------------------------------------------
/*/{Protheus.doc} J146GetFlt()
Função que devolve o filtro para a dialog de pesquisa de casos. 

@Param oGetClie		Objeto contendo o método "valor" com Código do cliente
@Param oGetLoja		Objeto contendo o método "valor" com Código da loja
@Param oGetCaso		Objeto contendo o método "valor" com Código do Caso

@Return    @lret retono com exito ou fracaço ao realizar o filtro.

@author Luciano Pereira dos Santos
@since 24/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J146GetFlt(cGetClie, cGetLoja, cGetCaso, dDtIni, dDtFim, cFilDt)
Local cCaso     := SuperGetMV("MV_JCASO1",, "1")
Local aArea     := GetArea()
Local cQuery 	:= " "
Local cQryRes   := GetNextAlias()
Local cRet		:= ""
Local lRet 		:= .T.
Local cFiltro 	:= "1 = 1"

If Empty(cGetCaso)
	JurMsgErro(STR0027) // "Preencher corretamente as informações"
	lRet := .F.
EndIf

If lRet
	If  cCaso == "1" .and. (Empty(cGetClie) .And. Empty(cGetLoja))
		JurMsgErro(STR0027) // "Preencher corretamente as informações"
		lRet := .F.
	EndIf
EndIf

If lRet
	If Empty(cFilDt)
		JurMsgErro(STR0034) // "Escolha um filtro por Data!"
		lRet := .F.
	EndIf
EndIf

If lRet
	If dDtIni > dDtFim
		JurMsgErro(STR0035) // "A data início não pode ser maior que a data fim!"
		lRet := .F.
	EndIf
EndIf

If (lRet)
	
	cQuery := "	SELECT NUF.NUF_COD "+CRLF
	cQuery += " FROM "+ RetSqlName("NUF") + " NUF (NOLOCK), "+CRLF
	cQuery += " 	 "+ RetSqlName("NUG") + " NUG (NOLOCK)  "+CRLF
	cQuery += "  	WHERE NUF.NUF_FILIAL = '" + xFilial("NUF") + "' "+CRLF
	cQuery += "  	AND NUG.NUG_FILIAL = '" + xFilial("NUG") + "' "+CRLF
	If alltrim(cFilDt) == STR0030 //"Emissão"
		cQuery += "  	AND NUF.NUF_DTEMI >= '" + DtoS(dDtIni) + "' "+CRLF
		cQuery += "  	AND NUF.NUF_DTEMI <= '" + DtoS(dDtFim) + "' "+CRLF
	ElseIf alltrim(cFilDt) == STR0031 //"Cancelamento"
		cQuery += "  	AND NUF.NUF_DTCAN >= '" + DtoS(dDtIni) + "' "+CRLF
		cQuery += "  	AND NUF.NUF_DTCAN <= '" + DtoS(dDtFim) + "' "+CRLF
	EndIf
	cQuery += "  	AND NUG.NUG_CWO    = NUF.NUF_COD "+CRLF
	cQuery += "  	AND NUG.NUG_CCASO  = '"+cGetCaso+"' "+CRLF
	If !Empty(cGetClie) .And. !Empty(cGetLoja)
		cQuery += "	 AND NUG.NUG_CCLIEN = '"+cGetClie+ "' "+CRLF
		cQuery += "	 AND NUG.NUG_CLOJA  = '"+cGetLoja+ "' "+CRLF
	EndIf
	cQuery += " 	 AND NUF.D_E_L_E_T_ = ' ' "+CRLF
	cQuery += " 	 AND NUG.D_E_L_E_T_ = ' ' "+CRLF
	cQuery += " 	 GROUP BY NUF.NUF_COD "+CRLF
	
	cQuery := ChangeQuery(cQuery, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
	
	If !(cQryRes)->( EOF() )
		
		cRet +=  "(NUF_COD $ '"
		While !(cQryRes)->( EOF() )
			cRet += (cQryRes)->NUF_COD + "|"
			(cQryRes)->( dbskip() )
		End
		cRet +=  "')"
		
	EndIf
	
	(cQryRes)->( DbCloseArea() )
	
	If len(cRet)> 0
		
		If len(cRet) < 2000 // proteção para o limite do filtro
			oBrowseNUF:SetFilterDefault( cRet )
		Else
			JurMsgErro(STR0036+CRLF+STR0037) //"O intervalo de tempo informado excedeu o retorno maxímo de registros!" ## "Por favor, selecione um intervalo de tempo menor"
			oBrowseNUF:SetFilterDefault( cFiltro )
			lRet := .F.
		EndIf
		
	ELse
		JurMsgErro(STR0028) // "Não foram encontrados WO para o filtro informado!"
		oBrowseNUF:SetFilterDefault( cFiltro )
		lRet := .F.
	EndIf
	
EndIf


RestArea( aArea )

return (lRet)

