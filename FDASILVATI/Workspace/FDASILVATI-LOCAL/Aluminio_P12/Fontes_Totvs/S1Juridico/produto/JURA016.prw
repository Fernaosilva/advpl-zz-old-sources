#INCLUDE "JURA016.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA016
Preposto

@author Juliana Iwayama Velho
@since 23/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA016()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NQM" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NQM" )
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

@author Juliana Iwayama Velho
@since 23/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) //"Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA016", 0, 2, 0, NIL } ) //"Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA016", 0, 3, 0, NIL } ) //"Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA016", 0, 4, 0, NIL } ) //"Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA016", 0, 5, 0, NIL } ) //"Excluir"
//aAdd( aRotina, { STR0006, "VIEWDEF.JURA016", 0, 8, 0, NIL } ) //"Imprimir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Preposto

@author Juliana Iwayama Velho
@since 23/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA016" )
Local oStruct := FWFormStruct( 2, "NQM" )

JurSetAgrp( 'NQM',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA016_VIEW", oStruct, "NQMMASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA016_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) //"Preposto"
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Preposto

@author Juliana Iwayama Velho
@since 23/04/09
@version 1.0

@obs NQMMASTER - Dados do Preposto

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNQM := FWFormStruct( 1, "NQM" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA016", /*Pre-Validacao*/, {|oModel|JURA016TOK(oModel)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NQMMASTER", NIL, oStructNQM, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) //"Modelo de Dados de Preposto"
oModel:GetModel( "NQMMASTER" ):SetDescription( STR0009 ) //"Dados de Preposto"

JurSetRules( oModel, 'NQMMASTER',, 'NQM' )

Return oModel


Function JURA016TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NRT")
	DbSetOrder(4)

	If DbSeek(xFilial("NRT")+NQM->NQM_COD)
		lRet:=.F.    
		Help(2,'','Há modelo relacionado com esse preposto.','Efetue primeiramente a exclusão do modelo.')
	Endif
     

	If lRet
		DbSelectArea("NTA")
		DbSetOrder(9)

		If DbSeek(xFilial("NTA")+NQM->NQM_COD)
			lRet:=.F.    
			Help(2,'','Há follow-up relacionado com esse       preposto.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif  
	Endif  
	
Endif 
RestArea(aArea)
Return lRet