#INCLUDE "sm1m130.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "FWMVCDEF.CH"

#define COMISSAO_ESTORNO "X"
#define COMISSAO_MANUAL  "M"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm1m130  ³ Autor ³ Alessandro Figueiredo      ³ Data ³ 07-12-2015³     ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Programa de manutencao de comissões                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP (Loc. Rep. Dominicana)                              ³±±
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
Function SM1M130MVC()
Local aRotina := menudef()
Local oBrowse


oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SE3")
oBrowse:SetaRotina(aRotina)

// Titulo da Browse
oBrowse:SetDescription(STR0001) //"Cadastro de de manutencao de comissões"
// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)
oBrowse:Activate() 



Return


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
@author Alessandro Figueiredo
@since 07/12/2015
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

//Cria a estrutura a ser usado no Modelo de Dados
Local oStruSE3 := FWFormStruct(1, 'SE3')
Local oModel

//Cria o objeto do modelo de dados
oModel := MPFormModel():New('SM1M130MVC',/*bPreValidacao*/, {|oModel| VerM130MVC(oModel)}, {|oModel| M130Comit(oModel)} , /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields('SE3MASTER', /*cOwner*/, oStruSE3)

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0001)

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'SE3MASTER' ):SetDescription(STR0001)

//Verifica se pode excluir
oModel:SetVldActivate({|oModel|M130VldExl(oModel)})

Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
@author Alessandro Figueiredo
@since 07/12/2015
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel := modeldef()
// Cria a estrutura a ser usada na View
Local oStruSE3 := FWFormStruct( 2, 'SE3' )
// Cria Variável
Local oView

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel(oModel)

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField('VIEW_SE3', oStruSE3, 'SE3MASTER')

//Disponibiliza 100% da tela para formulário
oView:CreateHorizontalBox('TELA', 100)

//Posiciona formulário na tela reservada (Junta linha 86 com 89)
oView:SetOwnerView('VIEW_SE3', 'TELA')



// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})


Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
@author Alessandro Figueiredo
@since 07/12/2015
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

//menu


ADD OPTION aRotina TITLE 'Pesquisar'  ACTION 'VIEWDEF.SM1M130MVC'  OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.SM1M130MVC'  OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.SM1M130MVC'  OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SM1M130MVC'  OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.SM1M130MVC'  OPERATION 5 ACCESS 0 //"Excluir"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} VerM130MVC - Faz crítica aos campos informados (posvalid)
@author Alessandro Figueiredo
@since 07/12/2015
/*/
//-------------------------------------------------------------------
Static Function VerM130MVC (oModel)

Local lRet := .T.


BEGIN SEQUENCE

if empty(oModel:GetlModel("SE3MASTER","E3_BASE")) .OR. oModel:GetlModel("SE3MASTER","E3_BASE") == 0 
	Help(2,"","Valor de Base está igual a brancos ou zeros !","Digite um valor válido !")
	BREAK	
endif 

if empty(oModel:GetlModel("SE3MASTER","E3_PORC")) .OR. oModel:GetlModel("SE3MASTER","E3_PORC") == 0 
	Help(2,"","% de comissão está igual a brancos ou zeros !","Digite um % válido!")
	BREAK	
endif 

M->E3_COMISS := (M->E3_BASE * M->E3_PORC)/100

if empty(oModel:GetlModel("SE3MASTER","E3_COMISS")) .OR. oModel:GetlModel("SE3MASTER","E3_COMISS") == 0 
	Help(2,"","Valor da comissão está igual a brancos ou zeros !","Digite um valor base e um % de comissão válido!")
	BREAK	
endif 

	RECOVER 
		lRet := .F. 
END SEQUENCE 

lRet := M130VldMot(oModel:GetValue("SE3MASTER", "E3_ORIGEM"), oModel:GetValue("SE3MASTER", "E3_MOTIVO"))

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ComM130MVC - Faz gravação dos campos (commit)
@author Alessandro Figueiredo
@since 07/12/2015
/*/
//-------------------------------------------------------------------
Static Function M130Comit(oModel)
Local lRet       := .T.
Local nOperation := oModel:GetOperation()
lRet := FWFormCommit( oModel ) // Salva o Model

If lRet .And. nOperation == MODEL_OPERATION_INSERT .And. oModel:GetValue("SE3MASTER","E3_ORIGEM") == COMISSAO_MANUAL 
	GrvSX6Emp(cEmpAnt,"MV_DOCCOMI",oModel:GetValue("SE3MASTER","E3_NUM"))
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} M130VldExl - Verifica se pode excluir
@author Alessandro Figueiredo
@since 18/12/2015
/*/
//-------------------------------------------------------------------

Static Function M130VldExl(oModel)
Local lRet       := .T.
Local nOperation := oModel:GetOperation()

conout(se3->(recno()))

If nOperation == MODEL_OPERATION_DELETE 
	if !SE3->E3_ORIGEM == 'M' 
		Help(2,"EXCLUIR",STR0056,"") // "Não poderá ser excluído o registro. Somente origem M='Manual'"
		lRet := .F.
	endif
EndIF

Return lRet
