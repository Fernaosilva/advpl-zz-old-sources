#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA294.CH'
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA294
Cadastro de Beneficiários

@author Denis R. de Oliveira
@since15/01/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA294()

Local cTitulo, cMensagem	:= ""
Local oBrw	:=  FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0002 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0003 }, 3 ) // #"Encerrar"
	
Else
	oBrw:SetDescription( STR0001 ) //Cadastro de Beneficiários
	oBrw:SetAlias( 'C9Z' )
	oBrw:SetMenuDef( 'TAFA294' )
	oBrw:Activate()

EndIf

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef
Funcao generica MVC com as opcoes de menu

@author Denis R. de Oliveira
@since15/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()
Return XFUNMnuTAF( "TAFA294" )                                                                          

//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Denis R. de Oliveira
@since15/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	

Local oStruC9Z := FWFormStruct( 1, 'C9Z' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel	 := MPFormModel():New("TAFA294")

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCRC:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_C9Z', /*cOwner*/, oStruC9Z)
oModel:GetModel( 'MODEL_C9Z' ):SetPrimaryKey( { 'C9Z_FILIAL' , 'C9Z_ID'} )

Return oModel             


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View   

@return oView - Objeto da View MVC

@author Denis R. de Oliveira
@since15/01/2014
@version 1.0                  

/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel		:= FWLoadModel( 'TAFA294' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruC9Z	:= FWFormStruct( 2, 'C9Z' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_C9Z', oStruC9Z, 'MODEL_C9Z' )
oView:EnableTitleView( 'VIEW_C9Z',  STR0001 ) //Cadastro de Beneficiários

oView:CreateHorizontalBox( 'FIELDSC9Z', 100 )

oView:SetOwnerView( 'VIEW_C9Z', 'FIELDSC9Z' )


Return oView
