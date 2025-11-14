#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA254.CH'
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA254
Cadastro MVC de Responsável pela Informação

@author Leandro Prado
@since 27/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA254()

Local oBrw			:= FWmBrowse():New()
Local cTitulo		:= ""
Local cMensagem	:= ""

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0002 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0003 }, 3 ) // #"Encerrar"
	
Else

	oBrw:SetDescription( STR0001 ) //Responsável pela Informação
	oBrw:SetAlias( 'C9F')
	oBrw:SetMenuDef( 'TAFA254' )
	oBrw:Activate()

EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef
Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 27/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()
Return XFUNMnuTAF( "TAFA254" )                                                                          

//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Leandro Prado
@since 27/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	

Local oStruC9F := FWFormStruct( 1, 'C9F' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel := MPFormModel():New('TAFA254' )

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_C9F', /*cOwner*/, oStruC9F)
oModel:GetModel( 'MODEL_C9F' ):SetPrimaryKey( { 'C9F_FILIAL' , 'C9F_ID' } )


Return oModel             


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Leandro Prado
@since 27/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel		:= FWLoadModel( 'TAFA254' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruC9F	:= FWFormStruct( 2, 'C9F' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_C9F', oStruC9F, 'MODEL_C9F' )

oView:EnableTitleView( 'VIEW_C9F',  STR0001 ) //Responsável pela Informação

oView:CreateHorizontalBox( 'FIELDSC9F', 100 )

oView:SetOwnerView( 'VIEW_C9F', 'FIELDSC9F' )

Return oView