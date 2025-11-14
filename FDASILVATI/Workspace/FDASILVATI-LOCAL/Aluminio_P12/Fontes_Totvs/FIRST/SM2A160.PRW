#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM2A160.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A160
Regras de Comissão
@author David Moraes
@since 22/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM2A160()
Local aRotina    := MenuDef()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SZ1")
oBrowse:SetaRotina(aRotina)

// Titulo da Browse
oBrowse:SetDescription(STR0009)//"Cadastro de Regra de Comissão"

// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)

oBrowse:Activate() 

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
MenuDef
@author David Moraes
@since 22/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef() 
Local aRet       := {}

// Utilizando um menu que ja existe em outra aplicacao 
ADD OPTION aRet TITLE STR0001  	ACTION 'AxPesqui'        OPERATION 1  ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE STR0002 	ACTION 'VIEWDEF.SM2A160' OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0003   ACTION 'VIEWDEF.SM2A160' OPERATION 3  ACCESS 0 //"Incluir" 
ADD OPTION aRet TITLE STR0004   ACTION 'VIEWDEF.SM2A160' OPERATION 4  ACCESS 0 //"Alterar"
ADD OPTION aRet TITLE STR0005   ACTION 'VIEWDEF.SM2A160' OPERATION 5  ACCESS 0 //"Excluir" 

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model
@author David Moraes
@since 22/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruSZ1 := FWFormStruct( 1, "SZ1", /*bAvalCampo*/,/*lViewUsado*/ )
Local oModel 
 
// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SM2A160", /*bPreValidacao*/, { |oMdl| M2A160Pos( oMdl ) }, /*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( "SZ1MASTER", /*cOwner*/, oStruSZ1, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0008)

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( "SZ1MASTER" ):SetDescription(STR0008)

Return oModel 

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
ViewDef
@author David Moraes
@since 22/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel   := FWLoadModel( "SM2A160" )
// Cria a estrutura a ser usada na View
Local oStruSZ1 := FWFormStruct( 2, "SZ1" )
Local oView  
Local cCampos := {}

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SZ1_VEND", oStruSZ1, "SZ1MASTER" )

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView 

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A160Pos
Pós validação do Model
@author David Moraes
@since 23/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2A160Pos(oModel)
Local nOperation := oModel:GetOperation()
Local lRet       := .T.
                         
DbSelectArea("SZ1")
DbSetOrder(1)
If nOperation == MODEL_OPERATION_INSERT
	If SZ1->(DbSeek(xFilial("SZ1")+oModel:GetValue("SZ1MASTER", "Z1_VEND")+;
									oModel:GetValue("SZ1MASTER", "Z1_COND")+oModel:GetValue("SZ1MASTER", "Z1_CODPROD")))
		HELP(2,"JAGRAVADO",STR0006,STR0007) //"Já existe registro com esta informação"###"Troque a chave principal deste registro."
		lRet := .F.
	EndIf 
EndIf

//-------------------------------------------------------
//Verifica se foi preenchido pelo menos um dos campos:
//Z1_COND|Z1_CODPROD
//-------------------------------------------------------
If Empty(oModel:GetValue("SZ1MASTER","Z1_COND")) .And. Empty(oModel:GetValue("SZ1MASTER","Z1_CODPROD"))
	HELP(2,"CONDPROD",STR0010,STR0011) //"Campos Cond. Pagto. e Produto não preenchidos"###"Preencha um dos campos"
	lRet := .F.
EndIf

Return lRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} M2AComiss                          	
Verifica o percentual de comissão do produto de acordo com o cadastro da regra de comissão.
@author David Moraes
@since 22/11/2011
@version 1.0
@param cVendedor - Código do Vendedor
@param cCondPgto - Condição de pagamento		     
@param cProduto  - Código do Produto 						  
/*/
//-------------------------------------------------------------------
//
Function M2AComiss(cVendedor, cCondPgto, cProduto)
Local nRet      	:= 0 //Retorna o Percentual
Local aArea	   	:= GetArea()
Local aAreaZ1		:= SZ1->(GetArea())
Local lFound		:= .F. //Localizou Regra?
DbSelectArea("SZ1")
DbSetOrder(1)


//--------------------------------------------------------------
//Prioridade na procura de Percentual:
//1°: Condição e Produto Informados
//2°: Produto Informado
//3°: Condição Informada
//---------------------------------------------------------------
If 	DbSeek(xFilial("SZ1")+cVendedor+cCondPgto+cProduto)
	lFound:=.T.
ElseIf(MsSeek(xFilial("SZ1")+cVendedor+CriaVar("SZ1","Z1_COND")+cProduto))
	lFound:= .T.
ElseIf(MsSeek(xFilial("SZ1")+cVendedor+cCondPgto+CriaVar("SZ1","Z1_CODPROD")))
	lFound:= .T.
EndIf

If(lFound)
	nRet += SZ1->Z1_COMIS
EndIf


RestArea(aAreaZ1)
RestArea(aArea)
Return nRet