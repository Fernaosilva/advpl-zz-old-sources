#INCLUDE "JURA021.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
//----------------------------------------------------------------------
/*/{Protheus.doc} JURA021
Tipos de Follow-up

@author Clovis E. Teixeira dos Santos
@since 05/05/09
@version 1.0
/*/
//----------------------------------------------------------------------
Function JURA021()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NQS" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NQS" )
//JurSetBSize( oBrowse )
JurSetBSize( oBrowse,"70,70,70" ) 

oBrowse:Activate()

Return NIL
//----------------------------------------------------------------------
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

@author Clovis E. Teixeira dos Santos
@since 05/05/09
@version 1.0
/*/
//------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA021", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA021", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA021", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA021", 0, 5, 0, NIL } ) // "Excluir"
//aAdd( aRotina, { STR0006, "VIEWDEF.JURA021", 0, 8, 0, NIL } ) // "Imprimir"

Return aRotina
//------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Tipos de Follow-up

@author Clovis E. Teixeira dos Santos
@since 05/05/09
@version 1.0
/*/
//------------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel := FwLoadModel( "JURA021" )
Local oStructNQS
Local oStructNVD

//------------------------------------------------------------------------
//Montagem da interface via dicionario de dados
//------------------------------------------------------------------------
oStructNQS := FWFormStruct( 2, "NQS" )
oStructNVD := FWFormStruct( 2, "NVD" )

oStructNVD:RemoveField( "NVD_CTIPOF" )

//------------------------------------------------------------------------
//Montagem do View normal se Container
//------------------------------------------------------------------------
JurSetAgrp( 'NQS',, oStructNQS )

oView := FWFormView():New()

oView:SetModel( oModel )
oView:SetDescription( STR0007 ) // "Tipos de Follow-up"

oView:AddField( "JURA021_TIPOFU", oStructNQS , "NQSMASTER" )
oView:AddGrid(  "JURA021_DETAIL", oStructNVD , "NVDDETAIL" )

oView:CreateHorizontalBox( "FORMTIPOFU", 50 )
oView:CreateHorizontalBox( "FORMDETAIL", 50 )

oView:SetOwnerView( "NQSMASTER", "FORMTIPOFU" )
oView:SetOwnerView( "NVDDETAIL", "FORMDETAIL" )

oView:SetUseCursor( .T. )
oView:EnableControlBar( .T. )

Return oView
	
//------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Tipos de Follow-up

@author Clovis E. Teixeira dos Santos
@since 05/05/09
@version 1.0

@obs NQSMASTER - Cabecalho Tipos de Follow-up / NRTDETAIL - Itens Tipos de Follow-up
/*/
//------------------------------------------------------------------------
Static Function ModelDef()
Local oModel     := NIL
Local oStructNQS
Local oStructNVD

//-------------------------------------------------------------------------
//Monta a estrutura do formulário com base no dicionário de dados
//-------------------------------------------------------------------------
oStructNQS := FWFormStruct(1,"NQS")
oStructNVD := FWFormStruct(1,"NVD")

oStructNVD:RemoveField( "NVD_CTIPOF" )

//-------------------------------------------------------------------------
//Monta o modelo do formulário
//-------------------------------------------------------------------------
oModel:= MpFormModel():New( "JURA021", /*Pre-Validacao*/, {|oModel|JURA021TOK(oModel)}/*Pos-Validacao*/ )
oModel:SetDescription( STR0007 ) // "Modelo de Dados da Tipos de Follow-up"

oModel:AddFields( "NQSMASTER", /*cOwner*/, oStructNQS, /*Pre-Validacao*/,/*Pos-Validacao*/)
oModel:AddGrid( "NVDDETAIL", "NQSMASTER" /*cOwner*/, oStructNVD, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )

oModel:GetModel( "NQSMASTER" ):SetDescription( STR0008 ) // "Cabecalho Tipos de Follow-up"
oModel:GetModel( "NVDDETAIL" ):SetDescription( STR0009 ) // "Itens Tipos de Follow-up"

oModel:SetRelation( "NVDDETAIL", { { "NVD_FILIAL", "XFILIAL('NVD')" }, { "NVD_CTIPOF", "NQS_COD" } }, NVD->( IndexKey( 1 ) ) )
                                                 
oModel:GetModel( 'NVDDETAIL' ):SetDelAllLine( .T. )    
oModel:GetModel('NVDDETAIL' ):SetUniqueLine( { 'NVD_CTFPAD' } )

oModel:SetOptional( 'NVDDETAIL' , .T. )

JurSetRules( oModel, 'NQSMASTER',, 'NQS' )
JurSetRules( oModel, 'NVDDETAIL',, 'NVD' )

Return oModel

Function JURA021TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NRT")
	DbSetOrder(7)

	If DbSeek(xFilial("NRT")+NQS->NQS_COD)
		lRet:=.F.    
		Help(2,'','Há modelo de follow-up relacionado com esse tipo.','Efetue primeiramente a exclusão do relacionamento.')
	Endif 
	
	If lRet
		DbSelectArea("NTA")
		DbSetOrder(5)

		If DbSeek(xFilial("NTA")+NQS->NQS_COD)
			lRet:=.F.    
			Help(2,'','Há follow-up relacionado com esse tipo.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif  
	Endif  
	
Endif

RestArea(aArea)
Return lRet