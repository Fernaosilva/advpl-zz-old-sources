#INCLUDE "GFEA018.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA018
Cadastro do relacionamento entre unidade de medida e atributo de cálculo
Generico.

@sample
GFEA018()

@author Luciano de Araujo
@since 13/05/10
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFEA018()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("GUD")							             // Alias da tabela utilizada
oBrowse:SetMenuDef("GFEA018")					             // Nome do fonte onde esta a função MenuDef
oBrowse:SetDescription(STR0001)	 // Descrição do browse  //"Cadastro Unid. Medida X Atrib. Cálculo"
oBrowse:Activate()

Return(Nil)


//---------------------------------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
// Adiciona botões do browse
ADD OPTION aRotina TITLE STR0002  ACTION "AxPesqui"         OPERATION 1 ACCESS 0 //"Pesquisar" //"Pesquisar"
ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.GFEA018" OPERATION 2 ACCESS 0 //"Visualizar" //"Visualizar"
ADD OPTION aRotina TITLE STR0004    ACTION "VIEWDEF.GFEA018" OPERATION 3 ACCESS 0 //"Incluir" //"Incluir"
ADD OPTION aRotina TITLE STR0005    ACTION "VIEWDEF.GFEA018" OPERATION 4 ACCESS 0 //"Alterar" //"Alterar"
ADD OPTION aRotina TITLE STR0006    ACTION "VIEWDEF.GFEA018" OPERATION 5 ACCESS 0 //"Excluir" //"Excluir"
ADD OPTION aRotina TITLE STR0007     ACTION "VIEWDEF.GFEA018" OPERATION 9 ACCESS 0 //"Copiar" //"Copiar"
ADD OPTION aRotina TITLE STR0008   ACTION "VIEWDEF.GFEA018" OPERATION 8 ACCESS 0 //"Imprimir" //"Imprimir"

Return aRotina

//---------------------------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel

// cID     Identificador do modelo 
// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
// bPost   Code-Block de validação do formulário de edição
// bCommit Code-Block de persistência do formulário de edição
// bCancel Code-Block de cancelamento do formulário de edição
oModel := MPFormModel():New("GFEA018",/*bPre*/,/*bPost*/,/*bCommit*/,/*bCancel*/)
// cId          Identificador do modelo
// cOwner       Identificador superior do modelo
// oModelStruct Objeto com  a estrutura de dados
// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
// bPost        Code-Block de validação do formulário de edição
// bLoad        Code-Block de carga dos dados do formulário de edição
oModel:AddFields("GFEA018_GUD", Nil, FWFormStruct(1,"GUD"),/*bPre*/,/*bPost*/,/*bLoad*/)
oModel:SetPrimaryKey({"GUD_FILIAL", "GUD_UNIMED"})

Return oModel

//---------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel := FWLoadModel("GFEA018")
	Local oView  := Nil

	oView := FWFormView():New()
	// Objeto do model a se associar a view.
	oView:SetModel(oModel)
	// cFormModelID - Representa o ID criado no Model que essa FormField irá representar
	// oStruct - Objeto do model a se associar a view.
	// cLinkID - Representa o ID criado no Model ,Só é necessári o caso estamos mundando o ID no View.
	oView:AddField( "GFEA018_GUD" , FWFormStruct(2,"GUD"), /*cLinkID*/ )	//
	// cID		  	Id do Box a ser utilizado 
	// nPercHeight  Valor da Altura do box( caso o lFixPixel seja .T. é a qtd de pixel exato)
	// cIdOwner 	Id do Box Vertical pai. Podemos fazer diversas criações uma dentro da outra.
	// lFixPixel	Determina que o valor passado no nPercHeight é na verdade a qtd de pixel a ser usada.
	// cIDFolder	Id da folder onde queremos criar o o box se passado esse valor, é necessário informar o cIDSheet
	// cIDSheet     Id da Sheet(Folha de dados) onde queremos criar o o box.

	oView:CreateHorizontalBox( "MASTER" , 100,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	// Associa um View a um box
	oView:SetOwnerView( "GFEA018_GUD" , "MASTER" )
	
Return oView