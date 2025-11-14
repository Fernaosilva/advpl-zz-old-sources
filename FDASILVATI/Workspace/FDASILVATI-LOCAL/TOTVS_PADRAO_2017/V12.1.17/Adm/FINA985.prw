#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'FINA985.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} FINA985 
Cadastro dos complementos dos impostos - tabela FKE

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Function FINA985 ()
Local oBrowse

DBSelectArea("FKE")
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('FKE')
oBrowse:SetDescription(STR0001) //'Complemento do imposto'
oBrowse:Activate()

Return NIL

//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.FINA985' OPERATION 2 ACCESS 0 //'Visualizar'
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.FINA985' OPERATION 3 ACCESS 0 //'Incluir' 
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.FINA985' OPERATION 4 ACCESS 0 //'Alterar'
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.FINA985' OPERATION 5 ACCESS 0 //'Excluir' 
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.FINA985' OPERATION 8 ACCESS 0 //'Imprimir'

Return aRotina


//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruFKE := FWFormStruct( 1, 'FKE', /*bAvalCampo*/,/*lViewUsado*/ )
Local oModel

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New('FKEMODEL', /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

oModel:SetActivate ()

//oStruFKE:SetProperty('FKE_TPIMP'		, MODEL_FIELD_INIT, bInitDesc 		)
oStruFKE:SetProperty( "FKE_TPIMP", MODEL_FIELD_INIT, FWBuildFeature( STRUCT_FEATURE_INIPAD, '"INSS"' ) )
oStruFKE:SetProperty( "FKE_TPIMP", MODEL_FIELD_WHEN, {||.F.} )
// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( 'FKEMASTER', /*cOwner*/, oStruFKE, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

oModel:SetPrimaryKey( { "FKE_FILIAL", "FKE_IDFKE" } )

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( STR0007 ) //'Cadastro de Complemento do Imposto'

oModel:GetModel( 'FKEMASTER' ):SetDescription(STR0001 ) //"Complemento do Imposto"



Return oModel


//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel   := FWLoadModel( 'FINA985' )
// Cria a estrutura a ser usada na View
Local oStruFKE:= FWFormStruct( 2, 'FKE' )
Local oView


oStruFKE:SetProperty( 'FKE_IDFKE'  , MVC_VIEW_ORDEM, '02' )
oStruFKE:SetProperty( 'FKE_DESCR'  , MVC_VIEW_ORDEM, '03' )
oStruFKE:SetProperty( 'FKE_TPIMP'  , MVC_VIEW_ORDEM, '04' )
oStruFKE:SetProperty( 'FKE_DEDACR'  , MVC_VIEW_ORDEM, '05' )
oStruFKE:SetProperty( 'FKE_APLICA'  , MVC_VIEW_ORDEM, '06' )
oStruFKE:SetProperty( 'FKE_CARTEI'  , MVC_VIEW_ORDEM, '07' )
oStruFKE:SetProperty( 'FKE_CALCUL'  , MVC_VIEW_ORDEM, '08' )
oStruFKE:SetProperty( 'FKE_PERCEN'  , MVC_VIEW_ORDEM, '09' )
oStruFKE:SetProperty( 'FKE_TPATRB'  , MVC_VIEW_ORDEM, '10' )
oStruFKE:SetProperty( 'FKE_DESATR'  , MVC_VIEW_ORDEM, '11' )

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_FKE', oStruFKE, 'FKEMASTER' )

Return oView



//-------------------------------------------------------------------
/*/{Protheus.doc} F985FilImp 
Filtro da consulta SXB 0D do campo FKE_TPATRB para trazer somente os tipos
que podem ser por base ou por valor

@return cFiltro retorna os códigos a serem exibidos no campo FKE_TPATRB conforme o que foi selecionado
em tipo de imposto e se aplica na base ou valor

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------

Function F985FilImp()
Local cFiltro := ""
If Alltrim(M->FKE_TPIMP) == "INSS"

	If M->FKE_APLICA == "1" // BASE
		cFiltro := "001   |002   |003   |006   "
	Else
		cFiltro := "004   |005   |006   |007   |008   |009   "                                                                                                                                                                                        	
	EndIf	
Else
	cFiltro := "001   |002   |003   |004   |005   |006   |007   |008   |009   "
EndIf

If Existblock("FA985TPA",)
	cFiltro += ExecBlock("FA985TPA",.F.,.F.)
EndIf	
Return cFiltro

//-------------------------------------------------------------------
/*/{Protheus.doc} F985VldATRB 
Função que valida o FKE_TPATRB para usar apenas os tipos
que podem ser por base ou por valor

@return lRet

@author Pâmela Bernardo
@since 15/05/2017
@version P11
/*/
//-------------------------------------------------------------------
Function F985VldATRB()
	Local lRet := .T.
	Local cFiltro := F985FilImp()
	If Alltrim(M->FKE_TPIMP) == "INSS"
	
		If M->FKE_APLICA == "1"  
			If !(M->FKE_TPATRB $ cFiltro)	// BASE
				lRet := .F.
				Help(" ",1,"TPACAOINVAL")
			Endif
		Else
			If !(M->FKE_TPATRB $ cFiltro)    
		   		lRet := .F.
				Help(" ",1,"TPACAOINVAL")
			Endif                                                                                                                                                                             	
		EndIf	

	EndIf

Return lRet
