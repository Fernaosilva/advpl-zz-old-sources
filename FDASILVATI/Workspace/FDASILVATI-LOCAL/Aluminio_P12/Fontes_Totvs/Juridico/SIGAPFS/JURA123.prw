#INCLUDE "JURA123.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA123
Localidade Esc p/ Cliente

@author David Gonçalves Fernandes
@since 05/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA123()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NTP" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NTP" )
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
@since 05/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA123", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA123", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA123", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA123", 0, 5, 0, NIL } ) // "Excluir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Localidade Esc p/ Cliente

@author David Gonçalves Fernandes
@since 05/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA123" )
Local oStruct := FWFormStruct( 2, "NTP" )

JurSetAgrp( 'NTP',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA123_VIEW", oStruct, "NTPMASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA123_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "Localidade Esc p/ Cliente"
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Localidade Esc p/ Cliente

@author David Gonçalves Fernandes
@since 05/06/09
@version 1.0

@obs NTPMASTER - Dados do Localidade Esc p/ Cliente

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NTP" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA123", /*Pre-Validacao*/, /*Pos-Validacao*/, Iif(FindFunction("JFILASINC"), { | oX | JFILASINC(oX, "NTP", "NTPMASTER", "NTP_COD") },) /*Commit*/,/*Cancel*/)
oModel:AddFields( "NTPMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Localidade Esc p/ Cliente"
oModel:GetModel( "NTPMASTER" ):SetDescription( STR0009 ) // "Dados de Localidade Esc p/ Cliente"
JurSetRules( oModel, "NTPMASTER",, "NTP",, "JURA123" )

Return oModel
