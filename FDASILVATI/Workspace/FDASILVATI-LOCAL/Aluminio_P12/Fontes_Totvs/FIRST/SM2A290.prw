#INCLUDE 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM2A290.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A290
Função para a chamada da rotina de cadastro do Produto 
@author Bruno Akyo Kubagawa
@since 20/08/2013
*/
//-------------------------------------------------------------------
Function SM2A290()
Local aRotina    := MenuDef()
PRIVATE oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SB1")
oBrowse:SetaRotina(aRotina)
oBrowse:SetDescription("Produto")
oBrowse:SetUseCursor(.F.)
oBrowse:Activate()
					
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Definição da Manutenção do cadastro do Produto
@return Array, Retorna o vetor da manutenção da Rotina
@author Bruno Akyo Kubagawa
@since 25/07/2013
*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRet       := {}

ADD OPTION aRet TITLE "Incluir"  	ACTION 'VIEWDEF.SM2A290' OPERATION 3  ACCESS 0 //"Incluir"

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo MVC
@return object, Retorna o objeto modelo do MVC
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruSB1  := FWFormStruct( 1, "SB1", /*bAvalCampo*/, /*lViewUsado*/ ) 
Local oModel

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SM2A290", , { |oMdl| M2A290Pos( oMdl ) },/* { |oMdl| M2A290Grv( oMdl ) }*/, /*{ |oMdl| M4M010Canc( oMdl ) } */)
// Campos do cabeçalho
oModel:AddFields( "SB1MASTER", /*cOwner*/, oStruSB1,   /*bLinePre*/,  /*bPosValidacao*/,  /*bCarga*/ )
// Adiciona a descricao do Modelo de Dados
oModel:SetDescription("Produto")
// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( "SB1MASTER" ):SetDescription( "Produto" ) 

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição da view MVC 
@return object, Retorna o objeto view do MVC
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel     := FWLoadModel( "SM2A290" )
Local oStruSB1   := FWFormStruct( 2, "SB1" )
Local oView  

// Cria o objeto de View
oView := FWFormView():New()
// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )
//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_CAPA", oStruSB1, "SB1MASTER" )
// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A290Pos
Validação ao confirmar o cadastro
@param oModel, object, Objeto do modelo
@return boolean, Retorna verdadeiro se os dados estão corretos.
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
//-------------------------------------------------------------------
Static Function M2A290Pos(oModel)
Local lRet       := .T.
Local cLocalProd := ""
Local aArea      := GetArea()
Local nOperation := oModel:GetOperation()

SB1->(DbSetOrder(1))
If nOperation == MODEL_OPERATION_INSERT .And. SB1->(DbSeek(xFilial("SB1")+oModel:GetValue("SB1MASTER", "B1_CODPROD")))
	lRet := .F.
	Help(2,"TES",STR0003,STR0004) //"Código do produto ja cadastrado.", "Informe outro código."
EndIf

If lRet
	If ISInCallStack("SM2M040")
		If Empty(oModel:GetValue("SB1MASTER", "B1_TE"))
			lRet := .F.
			Help(2,"TES",STR0001,STR0002) //"TES de Entrada está vazia.","Preencha a TES de Entrada"
		Else
			SF4->(DbSetOrder(1))
			If !SF4->(DbSeek(xFilial("SF4")+oModel:GetValue("SB1MASTER", "B1_TE")))	
				lRet := .F.
				Help(2,"TES",STR0005,STR0006) //"Código da TES de entrada inválido.", "Informe um TES cadastrada entre 001 até 499."
			ElseIf Val(oModel:GetValue("SB1MASTER", "B1_TE")) > 499
				lRet := .F.
				Help(2,"TES",STR0007,STR0009) // "Tipo de TES Entrada invalido. O codigo do     TES de Entrada deve ser menor ou igual a 500."	
			EndIf
		EndIf
	EndIf
EndIf

If lRet .And. !Empty(cLocalProd := oModel:GetValue("SB1MASTER", "B1_LOCAL"))
	SAG->(DbSetOrder(1))
	If !SAG->(DbSeek(xFilial("SAG")+cLocalProd))
		lRet := .F.
		Help(2,"TES",STR0008,STR0009) // "Código de Armazem invalido"#"Utilize a consulta padrão"
	EndIf
	lRet := lRet .And. ValCQProd(cLocalProd) .And. VldLocal(cLocalProd)
EndIf

RestArea(aArea)
Return lRet