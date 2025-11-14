#INCLUDE "GTPA405.CH"
#INCLUDE "PROTHEUS.CH" 
#INCLUDE 'FWMVCDEF.CH'

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA402
Cadastro do complemento de veiculo 

@sample		GTPA402()

@param 			

@return		
@author		Fabrica
@since			10/12/2014
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Function GTPA405()
Local oBrowse  

DbSelectArea('G56')
DbSelectArea('GYY')
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('G56') 
oBrowse:SetDescription(STR0001)//"Complementos de Veículo"

oBrowse:Activate()

Return

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Define o modelo de dados  

@sample		ModelDef()

@param 			

@return		oModel - Objeto
@author		Fabrica
@since			10/12/2014
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Static Function ModelDef() 

// Cria a estrutura a ser usada no Model
Local oStruG56 := FWFormStruct( 1, 'G56', /*bAvalCampo*/, /*lViewUsado*/ ) 
Local oStruGYY := FWFormStruct( 1, 'GYY', /*bAvalCampo*/, /*lViewUsado*/ ) 
Local oModel

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( 'GTPA405M', /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ ) 

// Adiciona ao modelo uma estrutura de formulário de edição por campo (antiga enchoice)
oModel:AddFields( 'G56MASTER', /*cOwner*/, oStruG56, ) 

// Adiciona ao modelo uma estrutura de formulário de edição por grid (antiga getdados)
oModel:AddGrid( 'GYYDETAIL', 'G56MASTER', oStruGYY, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ ) 

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation("GYYDETAIL",{{"GYY_FILIAL","xFilial('GYY')"},{"GYY_CODVEI","G56_CODVEI"}},GYY->(IndexKey()))								   

//Chave Primaria
oModel:SetPrimaryKey({"G56_CODVEI"})   
                                                  
// Liga o controle de nao repeticao de linha
oModel:GetModel("GYYDETAIL"):SetUniqueLine({"GYY_CODACS"})
                                            
//O preenchimento da grid é opcional (Não é obrigatorio)
oModel:GetModel("GYYDETAIL"):SetOptional(.T.)

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0002) //"Complementos de Veículo"

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'G56MASTER' ):SetDescription( 'Master' ) 
oModel:GetModel( 'GYYDETAIL' ):SetDescription( 'Detail'  ) 

Return oModel

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Define a interface para cadastro  

@sample		ViewDef()

@param 			

@return		oView - Objeto
@author		Fabrica
@since			10/12/2014
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Static Function ViewDef()      

// Cria a estrutura a ser usada na View
Local oStruG56 := FWFormStruct( 2, 'G56' ) 
Local oStruGYY := FWFormStruct( 2, 'GYY' )

// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado 
Local oModel   	 :=  FWLoadModel( 'GTPA405' ) 
Local oView

// Cria o objeto de View
oView := FWFormView():New() 

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel ) 
                                               
//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_G56', oStruG56, 'G56MASTER' )                     

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  'VIEW_GYY', oStruGYY, 'GYYDETAIL' ) 
                                                                         
// Criar "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'SUPERIOR'  , 40 ) 
oView:CreateHorizontalBox( 'INFERIOR'  , 60 ) 

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'VIEW_G56', 'SUPERIOR'   ) 
oView:SetOwnerView( 'VIEW_GYY', 'INFERIOR'     ) 

oView:EnableTitleView('VIEW_GYY',STR0003)   //"Acessórios de Veículo"

Return oView        


//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao de definição do aRotina

@sample		MenuDef()

@param 			

@return		aRotina - retorna a array com lista de aRotina   
@author		Fabrica
@since			10/12/2014
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Static Function MenuDef() 
Local aRotina := {} 

ADD OPTION aRotina Title STR0004 Action 'PesqBrw'         OPERATION 1 ACCESS 0//"Pesquisar"
ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.GTPA405' OPERATION 2 ACCESS 0//"Visualizar"
ADD OPTION aRotina Title STR0006 Action 'VIEWDEF.GTPA405' OPERATION 3 ACCESS 0//"Incluir"
ADD OPTION aRotina Title STR0007 Action 'VIEWDEF.GTPA405' OPERATION 4 ACCESS 0//"Alterar"
ADD OPTION aRotina Title STR0008 Action 'VIEWDEF.GTPA405' OPERATION 5 ACCESS 0 //"Excluir"
Return aRotina 
