#INCLUDE "JURA039.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA039
Tipo de Atividade Time-sheet

@author David Gonçalves Fernandes
@since 28/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA039()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NRC" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NRC" )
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
@since 28/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA039", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA039", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA039", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA039", 0, 5, 0, NIL } ) // "Excluir"
//aAdd( aRotina, { STR0006, "VIEWDEF.JURA039", 0, 8, 0, NIL } ) // "Imprimir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Tipo de Atividade Time-sheet

@author David Gonçalves Fernandes
@since 28/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  	 := FWLoadModel( "JURA039" )
Local oStructNRC := FWFormStruct( 2, "NRC" )
//Local oStructNR5 := FWFormStruct( 2, "NR5" )

//oStructNR5:RemoveField( "NR5_CTATV" )
//oStructNR5:RemoveField( "NR5_DTATV" )

JurSetAgrp( 'NRC',, oStructNRC )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA039_NRC",  oStructNRC, "NRCMASTER"  )
//oView:AddGrid(  "JURA039_NR5" , oStructNR5, "NR5IDIOMA"  )
oView:CreateHorizontalBox( "NRCFIELDS", 50 )
//oView:CreateHorizontalBox( "NR5GRID" , 50 )

oView:SetOwnerView( "JURA039_NRC", "NRCFIELDS" )
//oView:SetOwnerView( "JURA039_NR5", "NR5GRID" )

oView:SetDescription( STR0007 ) // "Tipo de Atividade Time-sheet"
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Tipo de Atividade Time-sheet

@author David Gonçalves Fernandes
@since 28/04/09
@version 1.0

@obs NRCMASTER - Dados do Tipo de Atividade Time-sheet

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNRC := FWFormStruct( 1, "NRC" )
//Local oStructNR5 := FWFormStruct( 1, "NR5" )

//oStructNR5:RemoveField( "NR5_CTATV" )
//oStructNR5:RemoveField( "NR5_DTATV" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA039",/*Pre-Validacao*/,{ | oX | JA039TUDOK( oX ) } /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NRCMASTER", NIL, oStructNRC, /*Pre-Validacao*/, /*Pos-Validacao*/ )
//oModel:AddGrid  ( "NR5IDIOMA", "NRCMASTER" /*cOwner*/, oStructNR5, /*bLinePre*/, /*bLinePost*/, /*bPre*/,  /*bPost*/ )

//oModel:GetModel( "NR5IDIOMA" ):SetUniqueLine( { "NR5_CIDIOM" } )
//oModel:SetRelation( "NR5IDIOMA", { { "NR5_FILIAL", "xFilial('NR5')" } , { "NR5_CTATV", "NRC_COD" } } , NR5->( IndexKey( 1 ) ) )

oModel:SetDescription( STR0008 ) // "Modelo de Dados de Tipo de Atividade Time-sheet"
//oModel:GetModel( "NRCMASTER" ):SetDescription( STR0009 ) // "Dados de Tipo de Atividade Time-sheet"
//oModel:GetModel( "NR5IDIOMA" ):SetDescription( STR0010 ) // "Descrição do Serviço por Idioma"

//oModel:GetModel( "NR5IDIOMA" ):SetDelAllLine( .F. )

//oModel:SetOptional( "NR5IDIOMA", .T.)

JurSetRules( oModel, 'NRCMASTER',, 'NRC' )
//JurSetRules( oModel, "NR5IDIOMA",, 'NR5' )

//oModel:SetActivate( { |oModel| JURADDIDIO(oModel:GetModel("NR5IDIOMA"), "NR5") } )

Return oModel

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA039TUDOK
Executa as rotinas ao confirmar as alteração no Model.

@author Felipe Bonvicini Conti
@since 05/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA039TUDOK ( oModel )
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NUE")
	DbSetOrder(3)

	If DbSeek(xFilial("NUE")+NRC->NRC_COD)
		lRet:=.F.    
		Help(2,'','Há time sheet relacionado com esse tipo de atividade.','Efetue primeiramente a exclusão do      relacionamento.')
	Endif                                                     
	

Endif

RestArea(aArea)


Return lRet
