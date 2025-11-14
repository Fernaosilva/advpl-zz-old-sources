#INCLUDE "JURA232.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA232
Contatos (SU5) para integração com o LegalDesk.

@author Cristina Cintra
@since 22/02/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA232()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0001 ) //"Contatos - Integração LegalDesk"
oBrowse:SetAlias( "SU5" )
oBrowse:SetLocate()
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

@author Cristina Cintra
@since 22/02/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0002, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA232", 0, 8, 0, NIL } ) // "Imprimir"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View dos Contatos para integração com o LegalDesk.

@author Cristina Cintra
@since 22/02/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel     := FWLoadModel( "JURA232" )
Local oStructSU5
Local oView

oStructSU5 := FWFormStruct( 2, "SU5" )

JurSetAgrp( 'SU5',, oStructSU5 )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "SU5MASTER", oStructSU5, "SU5MASTER"  )   
                                                   
oView:CreateHorizontalBox( "PRINCIPAL" , 100 )

oView:SetOwnerView( "SU5MASTER" , "PRINCIPAL" )

oView:SetUseCursor( .T. )
oView:EnableControlBar( .T. )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados dos Contatos para integração com o LegalDesk.

@author Cristina Cintra
@since 22/02/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oStructSU5 := NIL
Local oModel     := NIL

//-----------------------------------------
//Monta a estrutura do formulário com base no dicionário de dados
//-----------------------------------------
oStructSU5 := FWFormStruct(1, "SU5")

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA232", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "SU5MASTER", /*cOwner*/, oStructSU5,/*Pre-Validacao*/,/*Pos-Validacao*/,/*Load*/) 
oModel:GetModel( "SU5MASTER" ):SetDescription( STR0001 ) //"Contatos - Integração LegalDesk"

Return oModel