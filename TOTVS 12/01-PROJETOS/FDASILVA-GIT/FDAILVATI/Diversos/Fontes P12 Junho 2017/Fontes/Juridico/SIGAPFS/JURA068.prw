#INCLUDE "JURA068.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA068 
Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA068()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NS7" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NS7" )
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

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA068", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA068", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA068", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA068", 0, 5, 0, NIL } ) // "Excluir"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA068", 0, 8, 0, NIL } ) // "Imprimir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA068" )
Local oStruct := FWFormStruct( 2, "NS7" )

JurSetAgrp( 'NS7',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA068_VIEW", oStruct, "NS7MASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA068_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "Contem As Informacoes Escrit."
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0

@obs NS7MASTER - Dados do Contem As Informacoes Escrit.

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NS7" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA068", /*Pre-Validacao*/, /*Pos-Validacao*/, {|oX|JA068Commit(oX)}/*Commit*/,/*Cancel*/)
oModel:AddFields( "NS7MASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Contem As Informacoes Escrit."
oModel:GetModel( "NS7MASTER" ):SetDescription( STR0009 ) // "Dados de Contem As Informacoes Escrit."

JurSetRules( oModel, 'NS7MASTER',, 'NS7' )

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} JA068Commit
Commit de dados de Escritório

@author Jorge Luis Branco Martins Junior
@since 12/09/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA068Commit(oModel)
Local lRet := .T.
Local cCod := oModel:GetValue("NS7MASTER","NS7_COD")
Local nOpc := oModel:GetOperation()

	lRet := FWFormCommit(oModel)
  
	If nOpc == 3 .And. nModulo == 76
		lRet := JurSetRest('NS7',cCod)
	EndIf
	
	If lRet
		J170GRAVA(oModel, xFilial('NS7') + oModel:GetValue("NS7MASTER","NS7_COD"))
	EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA068DTINAT
Rotina para preenchimento da data de inativação do escritório.

@author Cristina Cintra
@since 11/12/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA068DTINAT() 
Local dData

Do Case
	Case M->NS7_ATIVO == '1' //Ativo
		dData := ''

	Case M->NS7_ATIVO == '2' //Inativo
		dData := IIF(Empty(NS7->NS7_DTINAT), Date(), NS7->NS7_DTINAT)

EndCase

Return dData

//-------------------------------------------------------------------
/*/{Protheus.doc} JA068FILIA
Validação da filial do escritório

@author Andreia Lima
@since 31/08/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA068FILIA()
Local lRet := .T.
	
	If SuperGetMV("MV_JFTJURI",, "2" ) == "1"
		lRet := ExistCpo('SM0',M->NS7_CEMP+M->NS7_CFILIA,1).And.ExistChav('NS7',M->NS7_CFILIA+M->NS7_CEMP,4)
	EndIf
	
Return lRet

