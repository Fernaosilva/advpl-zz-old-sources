#INCLUDE "sm1a010.ch"   
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "FWMVCDEF.CH"

#DEFINE NQTD_CSV 55 //Quantidade de campos no CSV
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1A010  ³ Autor ³ Edson / Marcelo       ³ Data ³ 27-12-2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao de Cadastro de Pessoas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1A010MVC()
Local aRotina := menudef()
Local oBrowse
Private cForceTipo := "P"

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SA1")
oBrowse:SetaRotina(aRotina)

// Titulo da Browse
oBrowse:SetDescription(STR0001) //"Cadastro de Pessoas"
// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)
oBrowse:Activate() 



//Return MBrowse("SA1",STR0003,aRotina)  //"Cadastro de Pessoas"

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
@author Alessandro Figueiredo
@since 05/08/2015
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

//Cria a estrutura a ser usado no Modelo de Dados
Local oStruSA1 := FWFormStruct(1, 'SA1')
Local oModel

//Cria o objeto do modelo de dados
oModel := MPFormModel():New('SM1A010MVC',/*bPreValidacao*/, {|oMdl| M1A010TOK(oMdl:GetOperation(), oMdl) }, { |oMdl| commit( oMdl ) }, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields('SA1MASTER', /*cOwner*/, oStruSA1)

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0001)

// Adiciona rotina de pré validação (pré screen)
oModel:SetVldActivate({ |oMdl| preactivate( oMdl ) })

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'SA1MASTER' ):SetDescription(STR0001)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
@author Alessandro Figueiredo
@since 05/08/2015
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel := modeldef()
// Cria a estrutura a ser usada na View
Local oStruSYD := FWFormStruct( 2, 'SA1' )
// Cria Variável
Local oView

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel(oModel)

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField('VIEW_SA1', oStruSYD, 'SA1MASTER')

//Disponibiliza 100% da tela para formulário
oView:CreateHorizontalBox('TELA', 100)

//Posiciona formulário na tela reservada (Junta linha 86 com 89)
oView:SetOwnerView('VIEW_SA1', 'TELA')

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})


Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
@author Alessandro Figueiredo
@since 05/08/2015
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

//menu


ADD OPTION aRotina TITLE 'Pesquisar'  ACTION 'VIEWDEF.SM1A010MVC'  OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.SM1A010MVC'  OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.SM1A010MVC'  OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SM1A010MVC'  OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.SM1A010MVC'  OPERATION 5 ACCESS 0 //"Excluir"

Return aRotina

Function commit(oMdl)
Local lRet      := .T.

If lRet := FWFormCommit( oMdl ) // Salva o Model
	If oMdl:GetOperation() == MODEL_OPERATION_INSERT ;
		.And. Type("cForceTipo") == "C" .And. Alltrim(oMdl:GetValue("SA1MASTER", "A1_PESSOA")) == Alltrim(cCalcCode)
		//
		If cForceTipo == "C"
			PutMV("MV_NUMAUTC", cCalcCode)
		ElseIf cForceTipo == "F"
			PutMV("MV_NUMAUTF", cCalcCode)	
		ElseIf cForceTipo == "V"
			PutMV("MV_NUMAUTV", cCalcCode)	
		ElseIf cForceTipo == "T"
			PutMV("MV_NUMAUTT", cCalcCode)	
		EndIf
	EndIf

	Sm010Integra("SA1", {SA1->(Recno())}, .T.)
Endif

Return lRet

//validação de Pré ativação
Static Function preactivate( oMdl )
Local nOper := oMdl:GetOperation()
Local lRet := .T.


If nOper == MODEL_OPERATION_DELETE
	lRet := SmCanDel(.T.,{	{"SC7",3,.T.},;
						{"SC5",3,.T.},;
						{"SF2",2,.T.},;
						{"SE1",2,.T.},;
						{"SE2",2,.T.},;
						{"SE2",2,.T.},;
						{"SA5",1,.T.},;
						{"SF1",2,.T.},;
						{"AB6",2,.T.},;
						{"SA2",1,.T.} },SA1->A1_PESSOA,"SA1")
EndIf

Return lRet