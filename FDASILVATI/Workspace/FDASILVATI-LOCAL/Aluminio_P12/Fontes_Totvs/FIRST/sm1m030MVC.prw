#INCLUDE "sm1m030.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "FWMVCDEF.CH"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm1m030  ³ Autor ³ Alessandro Figueiredo      ³ Data ³ 11-12-2015³     ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Programa de movimentação bancária                            ³±±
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
Function sm1m030MVC()
Local aRotina := menudef()
Local oBrowse


oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SE5")
oBrowse:SetaRotina(aRotina)

// Titulo da Browse
oBrowse:SetDescription(STR0001) //"Cadastro de movimentação bancária"
// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)
oBrowse:Activate() 



Return


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
@author Alessandro Figueiredo
@since 11/12/2015
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

//Cria a estrutura a ser usado no Modelo de Dados
Local oStruSE5 := FWFormStruct(1, 'SE5')
Local oModel

//Cria o objeto do modelo de dados
oModel := MPFormModel():New('sm1m030MVC',/*bPreValidacao*/, /*pos valid*/ {|oModel| PosM030MVC(oModel)}, /*commit */ {|oModel| ComM030MVC(oModel)}  , /*bCancel*/ )


// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields('SE5MASTER', /*cOwner*/, oStruSE5)

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0001)

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'SE5MASTER' ):SetDescription(STR0001)

oModel:SetVldActivate( {|| preactivate(oModel) })

Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
@author Alessandro Figueiredo
@since 11/12/2015
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel := modeldef()
// Cria a estrutura a ser usada na View
Local oStruSE5 := FWFormStruct( 2, 'SE5' )
// Cria Variável
Local oView

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel(oModel)

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField('VIEW_SE5', oStruSE5, 'SE5MASTER')

//Disponibiliza 100% da tela para formulário
oView:CreateHorizontalBox('TELA', 100)

//Posiciona formulário na tela reservada (Junta linha 86 com 89)
oView:SetOwnerView('VIEW_SE5', 'TELA')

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


ADD OPTION aRotina TITLE 'Pesquisar'  ACTION 'VIEWDEF.sm1m030MVC'  OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.sm1m030MVC'  OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.sm1m030MVC'  OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.sm1m030MVC'  OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.sm1m030MVC'  OPERATION 5 ACCESS 0 //"Excluir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} PosM030MVC - Faz crítica aos campos informados (posvalid)
@author Alessandro Figueiredo
@since 14/12/2015
/*/
//-------------------------------------------------------------------
Static Function PosM030MVC (oModel)

Local nOperation := oModel:GetOperation()
Local lRet := .T.
Local lSDEVazio := .F.

PRIVATE cCtrCom  := ""


//MODEL_OPERATION_INSERT

If nOperation == MODEL_OPERATION_INSERT  
	SED->(dbSetOrder(1))
	SED->(SMSeek(xFilial("SED")+M->E5_CODCAT))
	
	If M->E5_RECPAG == "R" .And. SED->ED_TPCART == "2"
	   Help(2,"CATEG_INV","Tipo de Categoria financeira inválida.","Você esta tentando utilizar uma categoria de despesa para uma movimentação de receita. Verifique a categoria selecionada.")
		lRet := .F.
	ElseIf M->E5_RECPAG == "P" .And. SED->ED_TPCART == "1" 
	   Help(2,"CATEG_INV","Tipo de Categoria financeira inválida.","Você esta tentando utilizar uma categoria de receita para uma movimentação de despesa. Verifique a categoria selecionada.")
		lRet := .F.
	EndIf
	
	If (lRet .And. !(SED->ED_TPCART$"890")) .And. ( Empty(M->E5_BANCO) .Or. Empty(M->E5_AGENCIA).Or.Empty(M->E5_CONTA))
	   Help(2,"NO_BANCO","Banco/Agência/Conta informado invalido.","Os campos Banco/Agência/Conta deverão ser preenchidos obrigatóriamente para esta categoria selecionada ( 8=Provisão, 9=Depreciação e 0=Apropriação de Custos ). Verifique os campos informados.")
	   lRet := .F.
	EndIf
	
	If (lRet .And. (SED->ED_TPCART$"890")) .And. ( !Empty(M->E5_BANCO) .Or. !Empty(M->E5_AGENCIA).Or.!Empty(M->E5_CONTA))
	   Help(2,"CHK_BANCO","Banco/Agência/Conta informado invalido.","Os campos Banco/Agência/Conta não deverão ser preenchidos obrigatóriamente para esta categoria selecionada ( 8=Provisão, 9=Depreciação e 0=Apropriação de Custos ). Verifique os campos informados.")
	   lRet := .F.
	EndIf
	
	If lRet .And. !ChkSalM030(M->E5_RECPAG,M->E5_BANCO,M->E5_AGENCIA,M->E5_CONTA,M->E5_DATA,M->E5_VALPAG)
		lRet := .F.
	EndIf
Elseif nOperation == MODEL_OPERATION_DELETE
	If !Empty(SE5->E5_NUM)
   		Help(2,"TITALTER","Esta movimentação não poderá ser excluida pois a mesma foi gerada a partir de uma baixa de titulos.","Verifique a movimentação selecionada ou faça a alteração da baixa através da baixa de titulos a pagar ou receber.")
   		lRet := .F.
	EndIF
ElseIf nOperation == MODEL_OPERATION_UPDATE

	If Empty(SE5->E5_NUM)
		lSDEVazio := Empty(SE5->E5_CTRCOM)
		If !lSDEVazio
			cCtrCom := SE5->E5_CTRCOM
		EndIf
		
		//valida campos - inicio
		SED->(dbSetOrder(1))
		SED->(SMSeek(xFilial("SED")+M->E5_CODCAT))
		
		If M->E5_RECPAG == "R" .And. SED->ED_TPCART == "2"
		   Help(2,"CATEG_INV","Tipo de Categoria financeira inválida.","Você esta tentando utilizar uma categoria de despesa para uma movimentação de receita. Verifique a categoria selecionada.")
			lRet := .F.
		ElseIf M->E5_RECPAG == "P" .And. SED->ED_TPCART == "1" 
		   Help(2,"CATEG_INV","Tipo de Categoria financeira inválida.","Você esta tentando utilizar uma categoria de receita para uma movimentação de despesa. Verifique a categoria selecionada.")
			lRet := .F.
		EndIf
		
		If (lRet .And. !(SED->ED_TPCART$"890")) .And. ( Empty(M->E5_BANCO) .Or. Empty(M->E5_AGENCIA).Or.Empty(M->E5_CONTA))
		   Help(2,"NO_BANCO","Banco/Agência/Conta informado invalido.","Os campos Banco/Agência/Conta deverão ser preenchidos obrigatóriamente para esta categoria selecionada ( 8=Provisão, 9=Depreciação e 0=Apropriação de Custos ). Verifique os campos informados.")
		   lRet := .F.
		EndIf
		
		If (lRet .And. (SED->ED_TPCART$"890")) .And. ( !Empty(M->E5_BANCO) .Or. !Empty(M->E5_AGENCIA).Or.!Empty(M->E5_CONTA))
		   Help(2,"CHK_BANCO","Banco/Agência/Conta informado invalido.","Os campos Banco/Agência/Conta não deverão ser preenchidos obrigatóriamente para esta categoria selecionada ( 8=Provisão, 9=Depreciação e 0=Apropriação de Custos ). Verifique os campos informados.")
		   lRet := .F.
		EndIf
		
		If lRet .And. !ChkSalM030(M->E5_RECPAG,M->E5_BANCO,M->E5_AGENCIA,M->E5_CONTA,M->E5_DATA,M->E5_VALPAG)
			lRet := .F.
		EndIf
		//valida campos - fim

	Else
    	Help(2,"TITALTER","Esta movimentação não poderá ser alterada pois a mesma foi gerada a partir de uma baixa de titulos.","Verifique a movimentação selecionada ou faça a alteração da baixa através da baixa de titulos a pagar ou receber.")
		lRet := .F.
	EndIf

EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} ComM030MVC - Faz gravação dos campos (commit)
@author Alessandro Figueiredo
@since 14/12/2015
/*/
//-------------------------------------------------------------------
Static Function ComM030MVC(oModel)

Local lRet       := .T.
Local nOperation := oModel:GetOperation()
Local nValAnt	:= SE5->E5_VALPAG
Local dDataAnt	:= SE5->E5_DATA
Local lDel      := .F.

PRIVATE cCtrcom  := ""

If nOperation == MODEL_OPERATION_INSERT 

	cCtrCom := SmGetSX8("SE5", "E5_CTRCOM", 12)
	lRet := FWFormCommit( oModel ) // Salva o Model
	if lRet
		If(M->E5_RECPAG=="R")
		   M030GrvRec()
		else 
			M030GrvPag()
		endif
		SE5->( ConfirmSX8() )
	endif
	
ElseIf nOperation == MODEL_OPERATION_UPDATE
    
	lRet := FWFormCommit( oModel ) // Salva o Model
	nValAnt	:= SE5->E5_VALPAG
	dDataAnt	:= SE5->E5_DATA

	If SE5->E5_RECPAG== "R"
		M030GrvRec(.T.,nValAnt,dDataAnt)
	ElseIf SE5->E5_RECPAG== "P"
		M030GrvPag(.T.,nValAnt,dDataAnt)
	EndIf
	SE5->( ConfirmSx8() )

Elseif nOperation == MODEL_OPERATION_DELETE
	lRet := FWFormCommit( oModel, /*before*/, /*after*/, {|| M030ExcPag(nValAnt,dDataAnt) }, /* Final */ ) // Salva o Model
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ChkSalM030 - Verifica Saldo Bancario   
@author Alessandro Figueiredo
@since 14/12/2015
/*/
//-------------------------------------------------------------------



Static Function ChkSalM030(cRecpag,cBanco,cAgencia,cConta,dData,nValpag, lTela, cMsg)
Local lRet       := .T.

Default lTela := .F.
default cMsg := ""
If cRecpag == "P"
	If SE8->( SMSeek(xFilial("SE8")+cBanco+cAgencia+cConta+DTOS(dData)) )
		If (SE8->E8_VALOR < 0) .Or. (SE8->E8_VALOR - nValpag < 0)
				lRet := .T.
				cMsg := STR0051 + STR0054 //Saldo bancário disponível nesta conta não é suficiente para efetuar o pagamento. Caso prossiga o saldo da conta ficará negativo. Deseja prosseguir?#[SIM]"				
		EndIf
	EndIf
EndIf

Return lRet

Static Function preactivate(oModel)
Local nOperation := oModel:GetOperation()
Local lRet       := .T.

If nOperation == MODEL_OPERATION_DELETE
	If !Empty(SE5->E5_NUM)
	   Help(2,"TITALTER","Esta movimentação não poderá ser excluida pois a mesma foi gerada a partir de uma baixa de titulos.","Verifique a movimentação selecionada ou faça a alteração da baixa através da baixa de titulos a pagar ou receber.")
	   lRet := .F.
	EndIf
EndIf

Return lRet