#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA283.CH'
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA283
Cadastro de Advogados

@author Denis R. de Oliveira
@since 13/01/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA283()

Local cTitulo, cMensagem := ""
Local oBrw	:= FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0002 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0003 }, 3 ) // #"Encerrar"
	
Else
	oBrw:SetDescription( STR0001 ) //Cadastro de Advogados
	oBrw:SetAlias( 'CMW' )
	oBrw:SetMenuDef( 'TAFA283' )
	oBrw:Activate()
EndIf

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef
Funcao generica MVC com as opcoes de menu

@author Denis R. de Oliveira
@since13/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()

Return XFUNMnuTAF( "TAFA283" )                                                                          

//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Denis R. de Oliveira
@since 13/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	

Local oStruCMW	:= FWFormStruct( 1, 'CMW' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel 		:= MPFormModel():New("TAFA283")

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCRC:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_CMW', /*cOwner*/, oStruCMW)
oModel:GetModel( 'MODEL_CMW' ):SetPrimaryKey( { 'CMW_FILIAL' , 'CMW_ID'} )

Return oModel             

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View   

@return oView - Objeto da View MVC

@author Denis R. de Oliveira
@since 13/01/2014
@version 1.0                  

/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel		:= FWLoadModel( 'TAFA283' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruCMW	:= FWFormStruct( 2, 'CMW' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_CMW', oStruCMW, 'MODEL_CMW' )
oView:EnableTitleView( 'VIEW_CMW',  STR0001 ) //Cadastro de Advogados

oView:CreateHorizontalBox( 'FIELDSCMW', 100 )

oView:SetOwnerView( 'VIEW_CMW', 'FIELDSCMW' )


Return oView
