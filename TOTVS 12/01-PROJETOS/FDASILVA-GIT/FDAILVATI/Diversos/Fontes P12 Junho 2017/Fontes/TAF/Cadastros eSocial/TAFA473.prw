#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA473.CH'
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA473
Cadastro de trabalhador autônomo

@author Rodrigo Aguilar
@since 15/05/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA473()

local oBrw := FWmBrowse():New()

oBrw:SetDescription( 'Cadastro de Trabalhador Autônomo' )
oBrw:SetAlias( 'C9V' )
oBrw:SetMenuDef( 'TAFA473' )
oBrw:SetFilterDefault( "C9V_NOMEVE == 'TAUTO'" )
oBrw:SetOnlyFields( { 'C9V_FILIAL','C9V_CPF','C9V_DTNASC','C9V_NIS, C9V_NOME' } ) 
oBrw:Activate()

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef
Funcao generica MVC com as opcoes de menu

@author Rodrigo Aguilar
@since 15/05/2017
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()
Return XFUNMnuTAF( "TAFA473" )                                                                          

//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Rodrigo Aguilar
@since 15/05/2017
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	

local oStruC9V := FWFormStruct( 1, 'C9V' , { |x| ALLTRIM(x) $ 'C9V_FILIAL, C9V_ID, C9V_CPF, C9V_NIS, C9V_NOME, C9V_DTNASC, C9V_NOMEVE, C9V_MATRIC, C9V_ATIVO'  } )
Local oModel   := MpFormModel():New( "TAFA256",,,{ |oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

//-----------------------------------------------------------------
//Retirando a obrigatoriedade dos campos da tabela C9V que não são 
//usados no cadastro
//-----------------------------------------------------------------
oStruC9V:SetProperty( 'C9V_NIS'   , MODEL_FIELD_OBRIGAT , .F.  )
oStruC9V:SetProperty( 'C9V_MATRIC'   , MODEL_FIELD_OBRIGAT , .F.  )
oStruC9V:SetProperty( 'C9V_NOMEVE'   , MODEL_FIELD_INIT , { || 'TAUTO' }  )
oStruC9V:SetProperty( 'C9V_ATIVO'   , MODEL_FIELD_INIT , { || '1' }  )
oStruC9V:SetProperty( 'C9V_FILIAL'   , MODEL_FIELD_INIT , { || xFilial('C9V') }  )

oModel:AddFields( 'MODEL_C9V', /*cOwner*/, oStruC9V )
oModel:GetModel ( 'MODEL_C9V' ):SetPrimaryKey({ "C9V_CPF", "C9V_MATRIC", "C9V_NOMEVE" })

Return ( oModel )             

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View   

@return oView - Objeto da View MVC

@author Rodrigo Aguilar
@since 15/05/2017
@version 1.0                  

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel	:= FWLoadModel( 'TAFA473' )
local oStruC9V := FWFormStruct( 2, 'C9V' , { |x| ALLTRIM(x) $ 'C9V_ID, C9V_CPF, C9V_NIS, C9V_NOME, C9V_DTNASC, C9V_NOMEVE, C9V_MATRIC'  } )
Local oView		:= FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_C9V', oStruC9V, 'MODEL_C9V' )

oView:EnableTitleView( 'VIEW_C9V',  'Cadastro de Trabalhador Autônomo' )

oView:CreateHorizontalBox( 'FIELDSC9V', 100 )

oView:SetOwnerView( 'VIEW_C9V', 'FIELDSC9V' )

//----------------------------------------------------------------------------
//Retirando os campos que precisam existir para tratamento de chave unica mas
//nao precisam estar na view
//----------------------------------------------------------------------------
oStruC9V:RemoveField('C9V_MATRIC')
oStruC9V:RemoveField('C9V_NOMEVE')

Return ( oView )

Static Function SaveModel( oModel )

local nOperation := oModel:GetOperation()
local oModelC9V  := oModel:GetModel( "MODEL_C9V" )
local lRet       := .T.

If nOperation == MODEL_OPERATION_INSERT

	C9V->( dbSetOrder(4) )
	If C9V->( MsSeek( xFilial( "C9V" ) + oModelC9V:GetValue('C9V_CPF') + 'TAUTO1' ) )
		oModel:SetErrorMessage (,,,,,'Já existe esse mesmo CPF cadastrado para outro trabalhador autônomo','Deve existir apenas um CPF cadastrado para cada trabalhador autônomo') 
		lRet := .F.
	Endif

Endif

If lRet
	FwFormCommit( oModel )
endif

Return lRet
