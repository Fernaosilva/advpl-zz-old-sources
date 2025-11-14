#INCLUDE "GTPA400.CH"
#INCLUDE "PROTHEUS.CH" 
#INCLUDE 'FWMVCDEF.CH'

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA402
Cadastro de Setores de Escalas   

@sample		GTPA402()

@param 			

@return		
@author		Fabrica
@since			10/12/2014
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Function GTPA400()
Local oBrowse  

DbSelectArea('GYT')
DbSelectArea('GYU')
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('GYT') 
oBrowse:SetDescription(STR0001)//"Setores de Escala"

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
Local oStruGYT := FWFormStruct( 1, 'GYT', /*bAvalCampo*/, /*lViewUsado*/ ) 
Local oStruGYU := FWFormStruct( 1, 'GYU', /*bAvalCampo*/, /*lViewUsado*/ ) 
Local oModel

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( 'GTPA400M', /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ ) 

// Adiciona ao modelo uma estrutura de formulário de edição por campo (antiga enchoice)
oModel:AddFields( 'GYTMASTER', /*cOwner*/, oStruGYT, ) 

// Adiciona ao modelo uma estrutura de formulário de edição por grid (antiga getdados)
oModel:AddGrid( 'GYUDETAIL', 'GYTMASTER', oStruGYU, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ ) 

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation("GYUDETAIL",{{"GYU_FILIAL","xFilial('GYU')"},{"GYU_CODSET","GYT_CODIGO"}},GYU->(IndexKey()))								   

//Chave Primaria
oModel:SetPrimaryKey({"GYT_CODIGO"})      

// Liga o controle de nao repeticao de linha
oModel:GetModel("GYUDETAIL"):SetUniqueLine({"GYU_CODVEI"})

//O preenchimento da grid é opcional (Não é obrigatorio)
oModel:GetModel("GYUDETAIL"):SetOptional(.T.)


// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( STR0002 ) //"Setores de Escala"

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'GYTMASTER' ):SetDescription( 'Master' ) 
oModel:GetModel( 'GYUDETAIL' ):SetDescription( 'Detail'  ) 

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
Local oStruGYT := FWFormStruct( 2, 'GYT' ) 
Local oStruGYU := FWFormStruct( 2, 'GYU' )

// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado 
Local oModel   	 :=  FWLoadModel( 'GTPA400' ) 
Local oView

// Cria o objeto de View
oView := FWFormView():New() 

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel ) 
                                               
//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_GYT', oStruGYT, 'GYTMASTER' )                     

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  'VIEW_GYU', oStruGYU, 'GYUDETAIL' ) 

// Criar "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'SUPERIOR'  , 40)
oView:CreateHorizontalBox( 'INFERIOR'  , 60) 

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'VIEW_GYT', 'SUPERIOR' ) 
oView:SetOwnerView( 'VIEW_GYU', 'INFERIOR' )             

oView:EnableTitleView('VIEW_GYU',STR0003) //"Veículos X Setor"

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

ADD OPTION aRotina Title STR0004  	Action 'PesqBrw'         OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina Title STR0005 	Action 'VIEWDEF.GTPA400' OPERATION 2 ACCESS 0//"Visualizar"
ADD OPTION aRotina Title STR0006   Action 'VIEWDEF.GTPA400' OPERATION 3 ACCESS 0//"Incluir"
ADD OPTION aRotina Title STR0007   Action 'VIEWDEF.GTPA400' OPERATION 4 ACCESS 0//"Alterar"
ADD OPTION aRotina Title STR0008	Action 'VIEWDEF.GTPA400' OPERATION 5 ACCESS 0 //"Excluir"

Return aRotina 
