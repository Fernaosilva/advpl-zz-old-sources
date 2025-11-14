#INCLUDE "sm1m020.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "ISAMQry.ch"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
	/*/{Protheus.doc} SM1M020MVC - Cadastro de Contas a Pagar
@author Alessandro Figueiredo
@since 25/08/2015
/*/
//-------------------------------------------------------------------
Function SM1M020MVC
Local aRotina := menudef()

PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI

//Carrega variaveis com a definicao default dos tipos de titulos financeiro
CarTpTit() 

PRIVATE cLote:= Posicione("SX5",1,"09FIN","X5_DESCRI")
PRIVATE lAtuRat:= .F.
PRIVATE cBanco:= GetMv( "MV_BANCO" )
PRIVATE cConta:= Criavar( "SE4" , "E4_CONTA" )
PRIVATE cAgencia:= Criavar( "SE4" , "E4_AGENCIA" )
PRIVATE cContrato:= CriaVar( "SE4" , "E4_CONTRA" )
PRIVATE cSetFilter:= SE1->(DBFILTER())
PRIVATE cFiltIndex:= nil
PRIVATE aCols:= {}
PRIVATE aHeader:= {}
PRIVATE N:= 1
PRIVATE aArqLan:= {}
PRIVATE cNomePes:= Criavar("SA1","A1_NOME")
PRIVATE cCodPes:= Criavar("SA1","A1_PESSOA")
PRIVATE lRenMult:= .T.
PRIVATE lVenIgual:= .T.
PRIVATE lComIgual:= .T.
PRIVATE aHeadSDE := CriaAhead('SDE','DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5')
PRIVATE aColsSDE := {}

SmMVCBrw('SE2', STR0008, aRotina, M020Legenda('SE2'))

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
@author Alessandro Figueiredo
@since 25/08/2015
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

//Cria a estrutura a ser usado no Modelo de Dados
Local oStruSE2  := FWFormStruct(1, 'SE2')
Local oStruAdt  := DefStrAdt()
Local oModel
Local oStruTPrg

//Cria o objeto do modelo de dados
oModel := MPFormModel():New('SM1M020MVC',/*bPreValidacao*/, { |oMdl| posValid( oMdl ) }, { |oMdl| commit( oMdl ) }, { |o| cancel(o) })
oModel:lExChild := .T.

oStruTPrg := DefStrTPrg(1, oModel, "SE2")
// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields('SE2MASTER', /*cOwner*/, oStruSE2)

// Campos para titulos de adiantamento
oModel:AddFields( "SE2ADT", "SE2MASTER", oStruAdt, /*bLinePre*/,  /*bPosValidacao*/, { || LoadAdt()} )

// Campos para titulos com repetição
oModel:AddFields( "SE2TPRG", "SE2MASTER", oStruTPrg, /*bLinePre*/,  /*bPosValidacao*/, { |o, l| SmLoadTPrg("SE2", o, l)} )
oModel:GetModel("SE2TPRG"):SetOptional(.T.)
oModel:GetModel( 'SE2TPRG' ):SetDescription(STR0008)

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0008)

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'SE2MASTER' ):SetDescription(STR0008)

// Adiciona rotina de pré validação (pré screen)
oModel:SetVldActivate({ |oMdl| preactivate( oMdl ) })

oModel:GetModel( 'SE2ADT' ):SetDescription(STR0008)

// Adiciona grid de departamento
//E2_FILIAL+E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA+E2_SERIE
oModel:AddGrid('SE2DETAIL','SE2MASTER', oStruSE2)
oModel:SetRelation( "SE2DETAIL", { ;
			{ "E2_FILIAL", "xFilial( 'SE2' )" } ;
		,	{ "E2_NUM", "E2_NUM" } ;
		,	{ "E2_SERIE", "E2_SERIE" } ;
		,	{ "E2_PESSOA", "E2_PESSOA" } ;
		,	{ "E2_TIPO", "E2_TIPO" } ;
		,	{ "E2_SUBTIT", "1" } ; //Se estiver posicionado em uma parcela, não é para carrear itens mesmo 
	}, SE2->( IndexKey( 17 ) ) )
oModel:GetModel( "SE2DETAIL" ):SetUniqueLine( {"E2_PARCELA"} )
oModel:GetModel( "SE2DETAIL" ):SetOptional(.T.)

oModel:GetModel( "SE2DETAIL" ):SetNoInsertLine(.T.) //Bloqueia a inserção de linha
oModel:GetModel( "SE2DETAIL" ):SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha

Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
@author Alessandro Figueiredo
@since 25/08/2015
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel := FWLoadModel('SM1M020MVC')

return m1m020View("SE2", oModel)

Function m1m020View(cTab, oModel)
Local oStruSE2 := FWFormStruct( 2, cTab )
Local oStruSE2Ite := Struite(cTab)
Local oStruTPrg := DefStrTPrg(2)
Local oView

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel(oModel)

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField('VIEW_' + cTab, oStruSE2, cTab + 'MASTER')
oView:AddGrid('VIEW_' + cTab + 'DET', oStruSE2Ite, cTab + 'DETAIL')
oView:AddField('VIEW_SEP', oStruTPrg, cTab + 'TPRG')

//Disponibiliza 100% da tela para formulário
oView:CreateHorizontalBox('TELA', 50)
oView:CreateHorizontalBox('PARCS', 50)
//oView:CreateVerticalBox('B_PARCELAS', 50, 'PARCS')
//oView:CreateVerticalBox('B_RECORREN', 50, 'PARCS')

// Folders do rodapé da tela do pedido de venda.
oView:CreateFolder("MYFOLDER", "PARCS")
oView:addSheet("MYFOLDER", "PARCELAS", "Parcelametno")
oView:addSheet("MYFOLDER", "RECORREN", "Recorrência")

oView:CreateHorizontalBox( "B_PARCELAS"	, 100, , , "MYFOLDER" , "PARCELAS")
oView:CreateHorizontalBox( "B_RECORREN"	, 100, , , "MYFOLDER" , "RECORREN")

//Posiciona formulário na tela reservada (Junta linha 86 com 89)
oView:SetOwnerView('VIEW_' + cTab, 'TELA')
oView:SetOwnerView('VIEW_' + cTab + 'DET', 'B_PARCELAS')
oView:SetOwnerView('VIEW_SEP', 'B_RECORREN')

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

Static Function Struite(cTab)
Local oStruSE1 := FWFormStruct( 2, cTab)
Local cPrf     := Fprefix(cTab)

oStruSE1:RemoveField(cPrf + "_NUM")
oStruSE1:RemoveField(cPrf + "_TIPO")
oStruSE1:RemoveField(cPrf + "_PESSOA")
oStruSE1:RemoveField(cPrf + "_NOME")
oStruSE1:RemoveField(cPrf + "_SERIE")
oStruSE1:RemoveField(cPrf + "_EMISSAO")
oStruSE1:RemoveField(cPrf + "_MOEDA")
oStruSE1:RemoveField(cPrf + "_FILORIG")

Return oStruSE1

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
@author Alessandro Figueiredo
@since 25/08/2015
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
Local lAllMenu := FWIsAllMenu()

ADD OPTION aRotina TITLE STR0001	ACTION 'VIEWDEF.SM1M020MVC'	OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0002	ACTION 'VIEWDEF.SM1M020MVC'	OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0003	ACTION 'VIEWDEF.SM1M020MVC'	OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0004	ACTION 'VIEWDEF.SM1M020MVC'	OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0005	ACTION "M020Baixa"  		OPERATION 4 ACCESS 0 //"Baixar"
ADD OPTION aRotina TITLE STR0217	ACTION "BaixaMult"  		OPERATION 4 ACCESS 0 //"Baixar Simultâneo"
ADD OPTION aRotina TITLE STR0033	ACTION "M020Cancel"  		OPERATION 5 ACCESS 0 //"Canc.Baixas"
ADD OPTION aRotina TITLE STR0006	ACTION 'VIEWDEF.SM1M020MVC'	OPERATION 5 ACCESS 0 //"Excluir"
ADD OPTION aRotina TITLE STR0050	ACTION "AxPrint"			OPERATION 7 ACCESS 0 //"Imprimir"
ADD OPTION aRotina TITLE STR0051	ACTION "M020CHK"			OPERATION 8 ACCESS 0 //"Cheques"
ADD OPTION aRotina TITLE STR0123	ACTION "SM1M240"			OPERATION 9 ACCESS 0 //"Bordero"
ADD OPTION aRotina TITLE STR0007	ACTION "M020Legenda"		OPERATION 3 ACCESS 0 //"Legenda"
ADD OPTION aRotina TITLE STR0148	ACTION "M020Renego"			OPERATION 9 ACCESS 0 //"Renegociar"
ADD OPTION aRotina TITLE STR0161	ACTION "M020Libe"			OPERATION 10 ACCESS 0 //"Liberar"
ADD OPTION aRotina TITLE STR0169	ACTION "M020MCOM"			OPERATION 4 ACCESS 0 //"Compensação"
ADD OPTION aRotina TITLE STR0170	ACTION "M020MEst"			OPERATION 4 ACCESS 0 //"Estorno Comp."
ADD OPTION aRotina TITLE STR0215	ACTION "M020AltObs"			OPERATION 4 ACCESS 0 //"Alterar Obs."
ADD OPTION aRotina TITLE STR0216	ACTION "CtPagF12"			OPERATION 15 ACCESS 0 //"Parâmetros"

If lAllMenu .Or. GetMv("MV_MULTRAT") == "S" //Manipulação múltipla de rateios
	ADD OPTION aRotina TITLE STR0218	ACTION "SmTitRateio"	OPERATION 3 ACCESS 0 
EndIf

Return aRotina

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³posValid³ Autor ³ Marcelo Pimentel       ³ Data ³ 09-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se os campos obrigatorios na Enchoice.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function posValid(oModel)
Local aAreas     := GetAreas({"SM2"})
Local lRet	     := .T.
Local lCNAB      := (M->E2_CNAB == "1")
Local nMaxTEd    := GetMv("MV_VLMTED")
Local nOpc       := oModel:GetOperation()

If nOpc == MODEL_OPERATION_INSERT .Or. nOpc == MODEL_OPERATION_UPDATE
	If lRet .And. M->E2_VALOR < nMaxTed .And. AllTrim(M->E2_FORMA) == "02"
		lRet := .F.
		Help(2,"M020TudOk",STR0203,STR0204 + AllTrim(Str(nMaxTed))) //"Forma de pagamento.###""Transferencias bancarias do tipo TED, obrigatoriamente, precisam ser maiores que R$3000"
	ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO" 
		If !Empty(M->E2_BANCO+M->E2_AGENCIA+M->E2_CONTA)
			If Empty(M->E2_BANCO)
				Help(2,"M020TudOk",STR0010,STR0011) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se o codigo do banco foi informado corretamente."
				lRet := .F.
			ElseIf Empty(M->E2_AGENCIA)
				Help(2,"M020TudOk",STR0010,STR0012) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a agencia do banco foi informada corretamente."
				lRet := .F.
			ElseIf Empty(M->E2_CONTA)
				Help(2,"M020TudOk",STR0010,STR0013) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a conta do banco foi informada corretamente."
				lRet := .F.
			EndIf
		EndIf
		
		If lRet .And. lCNAB
			If Empty(M->E2_FORMA)
				Help(2,"M020TudOk",STR0010,STR0125) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a forma de pagamento foi informada corretamente."
				lRet := .F.
			ElseIf Empty(M->E2_FINALD)
				Help(2,"M020TudOk",STR0010,STR0126) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a finalidade do pagamento foi informada corretamente."
				lRet := .F.
			EndIf
		EndIf                 
	EndIf
	
	If lRet
		If M->E2_TIPO $ MVPAGANT .And. nOpc == MODEL_OPERATION_INSERT
			If !Empty(cBancoAdt)
				oModel:SetValue("SE2ADT", "BANCO_ADT", cBancoAdt)
				oModel:SetValue("SE2ADT", "AGENCIA_ADT", cAgenciaAdt)
				oModel:SetValue("SE2ADT", "CONTA_ADT", cNumCon)
			EndIf

			If (Empty(oModel:GetValue("SE2ADT", "BANCO_ADT")) .Or.;
				Empty(oModel:GetValue("SE2ADT", "AGENCIA_ADT")) .Or.;
				Empty(oModel:GetValue("SE2ADT", "CONTA_ADT")))
				//
				lRet := .F.
				Help(2,"M020TudOk","Não é permitida a inclusão de titulos de adiantamento, sem informar os dados de Banco, Agência e Conta do adiantamento","Verifique as informações enviadas")
			EndIf
		EndIf

		If lRet .And. M->E2_MOEDA <> "1"
			DbSelectArea("SM2")
			DbGoTop()
			If Eof()
				Help(2,"M020TudOk",STR0205,STR0206) //"Não existe moeda cadastrada"###"Executar o cadastro de moedas"
				lRet := .F.
			ElseIf xMoeda(M->E2_VALOR,Val(M->E2_MOEDA),1,dDataBase()) == 0
				Help(2,"M010TudOk",STR0207,STR0208) //"Moeda cadastrada com valor ZERO"###"Atualizar o cadastro de moedas"
				lRet := .F.
			EndIf
		EndIf
	EndIf

	lRet := lRet .And. SmVldForma(M->E2_FORMAPG, M->E2_VALOR, nOpc)
	lRet := lRet .And. SmVldTitParc(oModel, "SE2")
EndIf
lRet := lRet .And. SmVldTPrg(oModel, "SE2")

RestAreas( aAreas )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadAdt
Load do model SE2ADT
As posições do vetor de retorno devem ser na mesma sequência dos campos.
@author Claudio Donizete
@since 25/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadAdt()
Local aRet := {}
Local cSeek
Local aAreaSe5 := SE5->(GetArea())

SE5->(DbSetOrder(3)) //E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE
cSeek := SE2->(E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA+"P"+E2_SERIE)

If SE5->(SMSeek(xFilial("SE5")+cSeek)) .And. xFilial("SE5")+cSeek==SE5->(E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE)
	aRet       := {	SE5->E5_BANCO,;
					SE5->E5_AGENCIA,;
					SE5->E5_CONTA,;
					SE5->E5_NUMCHEQ,;
					SE5->E5_HISTORI }
Else
	aRet       := {	"",;
					"",;
					"",;
					"",;
					"" }					
Endif

SE5->(RestArea(aAreaSE5))
						
Return {aRet,SE2->( Recno() )}

//-------------------------------------------------------------------
/*/{Protheus.doc} SmLoadTPrg
Load do model SE2TPRG e SE1TPRG
As posições do vetor de retorno devem ser na mesma sequência dos campos.

@param cAlias, character, alias da tabela
@param, oStruTPrg, object, estrutura

@author thiago.santos
@since 19/09/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmLoadTPrg(cAlias, oFW, lCopy)
Local aAreas
Local cPrf    := FPrefix(cAlias)
Local cAutoId := (cAlias)->(SmField(cPrf + "_AUTOID"))
Local aRet := {}

If Empty(cAutoId)
	aRet := SmMVCEmpty(oFW)
Else
	aAreas  := GetAreas({"SEP"})
	dbSelectArea("SEP")
	dbSetorder(4)
	If SMSeek(xFilial("SEP") + cAutoId)
		aRet := SEP->({	{"EP_FREQUEN", EP_FREQUEN}	;
					,	{"EP_QTRECOR", EP_QTRECOR}	;
					,	{"EP_INCLUI", EP_INCLUI}	;
					,	{"EP_DIASANT", EP_DIASANT}	;
					,	{"EP_ATIVO", EP_ATIVO}	;
					,	{"EP_NUMPAG", EP_NUMPAG}	;
					,	{"REPLICAR", "2"} ;
		})
	EndIf
	aRet := SmMVCEmpty(oFW, aRet)
	RestAreas(aAreas)
EndIf
						
Return {aRet, (cAlias)->( Recno() )}

//-------------------------------------------------------------------
/*/{Protheus.doc} SmLoadTPrg
Load do model SE2TPRG e SE1TPRG
As posições do vetor de retorno devem ser na mesma sequência dos campos.

@param cAlias, character, alias da tabela
@param, oStruTPrg, object, estrutura

@author thiago.santos
@since 19/09/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmVldTPrg(oModel, cAlias)
Local oTPrg   := oModel:GetModel(cAlias + "TPRG")
Local cDesc
Local aAreas
Local cPrf
Local oCab
Local cAutoId
Local oMTPrgCab
Local lRet    := .T.
Local oMTPrg

If !Empty(oTPrg:GetValue("EP_FREQUEN"))
	aAreas  := GetAreas({cAlias})
	cPrf    := FPrefix(cAlias) + "_"
	oCab    := oModel:GetModel(cAlias + "MASTER")
	cAutoId := oCab:GetValue(cPrf + "AUTOID")
	If !Empty(cAutoId) .And. oModel:GetOperation() == MODEL_OPERATION_DELETE
		If m020Replicar(oTPrg)
			//Tratamento para deleção. Se replicar for .T., então é preciso desativar o registro de recorrência
			dbSelectArea("SEP")
			dbSetorder(4)
			If !SmSeek(xFilial("SEP") + cAutoId)
				SMTHROW TYPE "SERVERERROR" ERROR "Inconsistência: scheduledAccount " + cAutoId + " não existe"
			EndIf
			oMTPrg := FWLoadModel("SM1M040MVC")
			oMTPrgCab := oMTPrg:GetModel("SEPMASTER")
			oMTPrg:SetOperation(MODEL_OPERATION_UPDATE)
			lRet := lRet .And. oMTPrg:Activate()
			lRet := lRet .And. oMTPrgCab:SetValue("EP_ATIVO", "2")
		EndIf
	ElseIf oCab:GetValue(cPrf + "TOTPARC") > 1
		SmHelp(2, "incompatibleRecurrence", "Não é permitido usar recorrência e parcelamento", "É preciso escolher entre uma das opções", cPrf + "TOTPARC")
		lRet := .F.
	ElseIf Empty(oCab:GetValue(cPrf + "DESCRI"))
		SmHelp(2, "operationDenied", "O campo descrição é obrigatório se repetição for informada", "Preencha o campo descrição", cPrf + "DESCRI")
		lRet := .F.
	ElseIf Empty(cAutoId) .Or. m020Replicar(oTPrg) //Se for inclusão ou se for pra alterar contas subsequentes
		oMTPrg := FWLoadModel("SM1M040MVC")
		oMTPrgCab := oMTPrg:GetModel("SEPMASTER")
		dbSelectArea("SEP")
		If Empty(cAutoId) //Inclusão de transação programada
			oMTPrg:SetOperation(MODEL_OPERATION_INSERT)
		Else
			dbSetorder(4)
			If SmSeek(xFilial("SEP") + cAutoId)
				//Alteração
				oMTPrg:SetOperation(MODEL_OPERATION_UPDATE)
			Else
				SMTHROW TYPE "SERVERERROR" ERROR "Inconsistência: scheduledAccount " + cAutoId + " não existe"
			EndIf
		EndIf
	
		lRet := lRet .And. oMTPrg:Activate()
		lRet := lRet .And. oMTPrgCab:SetValue("EP_CODCAT", oCab:GetValue(cPrf + "CODCAT"))
		lRet := lRet .And. oMTPrgCab:SetValue("EP_VALOR", oCab:GetValue(cPrf + "VALOR"))
		cDesc := oCab:GetValue(cPrf + "DESCRI")
		If Left(cDesc, 5) == "AUTO:" .And. !Empty(SubStr(cDesc, 6))
			cDesc := SubStr(cDesc, 6)
		EndIf
		lRet := lRet .And. oMTPrgCab:SetValue("EP_DESCRI", cDesc)
		lRet := lRet .And. oMTPrgCab:SetValue("EP_OBSERV", oCab:GetValue(cPrf + "OBSERV"))
		lRet := lRet .And. oMTPrgCab:SetValue("EP_FORMAPG", oCab:GetValue(cPrf + "FORMAPG"))
		lRet := lRet .And. oMTPrgCab:SetValue("EP_OPERPG", oCab:GetValue(cPrf + "OPERPG"))
		lRet := lRet .And. oMTPrgCab:SetValue("EP_BANDCA", oCab:GetValue(cPrf + "BANDCA"))
		lRet := lRet .And. oMTPrgCab:SetValue("EP_ATIVO", oTPrg:GetValue("EP_ATIVO"))
		If !Empty(oCab:GetValue(cPrf + "BANCO"))
			lRet := lRet .And. oMTPrgCab:SetValue("EP_BANCO", oCab:GetValue(cPrf + "BANCO"))
		EndIf
		If !Empty(oCab:GetValue(cPrf + "AGENCIA"))
			lRet := lRet .And. oMTPrgCab:SetValue("EP_AGENCIA", oCab:GetValue(cPrf + "AGENCIA"))
		EndIf
		If !Empty(oCab:GetValue(cPrf + "CONTA"))
			lRet := lRet .And. oMTPrgCab:SetValue("EP_CONTA", oCab:GetValue(cPrf + "CONTA"))
		EndIf
		If Empty(cAutoId) //Inclusão de transação programada
			lRet := lRet .And. oMTPrgCab:SetValue("EP_FREQUEN", oTPrg:GetValue("EP_FREQUEN"))
			lRet := lRet .And. oMTPrgCab:SetValue("EP_QTRECOR", oTPrg:GetValue("EP_QTRECOR"))
			lRet := lRet .And. oMTPrgCab:SetValue("EP_INCLUI", oTPrg:GetValue("EP_INCLUI"))
			lRet := lRet .And. oMTPrgCab:SetValue("EP_DIASANT", oTPrg:GetValue("EP_DIASANT"))
			lRet := lRet .And. oMTPrgCab:SetValue("EP_TPCART", IIF(cAlias == "SE2", "2", "1"))
			lRet := lRet .And. oMTPrgCab:SetValue("EP_TIPO", oCab:GetValue(cPrf + "TIPO"))
			lRet := lRet .And. oMTPrgCab:SetValue("EP_PESSOA", oCab:GetValue(cPrf + "PESSOA"))
			lRet := lRet .And. oMTPrgCab:SetValue("EP_MOEDA", oCab:GetValue(cPrf + "MOEDA"))
			lRet := lRet .And. oMTPrgCab:SetValue("EP_FLAGPAR", "2")
			lRet := lRet .And. oMTPrgCab:SetValue("EP_DIA", DAY(oCab:GetValue(cPrf + "VENCTO")))
			//A próxima data é contada a partir do vencimento de acordo com a configuração de repetição
			lRet := lRet .And. oMTPrgCab:SetValue("EP_PROXDAT", ;
						SEPProxData(oCab:GetValue(cPrf + "VENCTO") ;
								,	oTPrg:GetValue("EP_FREQUEN") ;
								,	oCab:GetValue(cPrf + "VENCTO") ;
								,	oMTPrgCab:GetValue("EP_DIA")))
		EndIf
	EndIf
	
	If ValType(oMTPrg) == "O"
		lRet := lRet .And. oMTPrg:VldData()
		If !lRet
			//Para mostrar o erro acima
			oModel:aErrorMessage := oMTPrg:aErrorMessage
		EndIf
		If !lRet .Or. SmIsSimulation()
			oMTPrg:CancelData()
			oMTPrg:Deactivate()
			FreeObj(oMTPrg)
		Else
			SmRestBuff("SM1M020MVC_OMTPRG", oMTPrg)
		Endif
	EndIf

	RestAreas(aAreas)
EndIf

Return lRet

//Atualizar todos os títulos que possuem o mesmo tipo de recorrência
Static function DelTPrgTit(cAlias, cAutoId, nRecno, cPrf)
#IFDEF TOP
	Local cSQL := "DELETE FROM " + cAlias

	cSQL += " WHERE " + SmSubRegFil(cAlias, xFilial(cAlias))
	cSQL += " and " + cPrf + "_AUTOID = " + Any2dbStr(cAutoId)
	//Só atualiza contas totalmente em aberto
	cSQL += " and " + cPrf + "_VALOR = " + cPrf + "_SALDO"
	cSQL += " and R_E_C_N_O_ > " + Any2dbStr(nRecno)
	
	SmSQLRun(cSQL)
#ENDIF

Return

//Atualizar todos os títulos que possuem o mesmo tipo de recorrência
Static function UpdTPrgTit(cAlias, cAutoId, nRecno, cPrf, cCodCat, nValor, cDescription, cOBSERV, cFORMAPG, cOPERPG, cBANDCA)
#IFDEF TOP
	Local cSQL := "UPDATE " + cAlias + " SET "

	cSQL += cPrf + "_OBSERV = " + Any2dbStr(cOBSERV)
	cSQL += "," + cPrf + "_FORMAPG = " + Any2dbStr(cFORMAPG)
	cSQL += "," + cPrf + "_OPERPG = " + Any2dbStr(cOPERPG)
	cSQL += "," + cPrf + "_BANDCA = " + Any2dbStr(cBANDCA)

	If !Empty(nValor)
		cSQL += "," + cPrf + "_VALOR = " + Any2dbstr(nValor)
		cSQL += "," + cPrf + "_SALDO = " + Any2dbstr(nValor)
	EndIf

	If !Empty(cCodCat)
		cSQL += "," + cPrf + "_CODCAT = " + Any2dbstr(cCodCat)
	EndIf

	If !Empty(cDescription)
		cSQL += "," + cPrf + "_DESCRI = " + Any2dbstr(IIF(Left(cDescription, 5) == "AUTO:", cDescription, "AUTO:" + cDescription))
	EndIf

	cSQL += " WHERE " + SmSubRegFil(cAlias, xFilial(cAlias))
	cSQL += " and " + cPrf + "_AUTOID = " + Any2dbStr(cAutoId)
	//Só atualiza contas totalmente em aberto
	cSQL += " and " + cPrf + "_VALOR = " + cPrf + "_SALDO"
	cSQL += " and R_E_C_N_O_ > " + Any2dbStr(nRecno)
	
	SmSQLRun(cSQL)
#ENDIF

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrAdt
Estrutura auxiliar para o model de Título de adiantamento
@author Claudio Donizete
@since 25/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function DefStrAdt(cAlias)
Local aArea    := GetArea()
Local bValid   := { || }
Local bWhen    := { || }
Local bRelac   := { || }
Local cStrOp
oStruct := FWFormModelStruct():New()
Default cAlias := "SE2"

cStrOp := IIF(cAlias == "SE2", "pagamento", "recebimento")

bValid :=  bValid := { |A,B,C,D| FwInitCpo(A,B,C), lRetorno := .T., FwCloseCpo( A, B, C, lRetorno ), lRetorno }
bWhen  :=  Nil
oStruct:AddField( ;
	"Banco"               , ;              // [01] Titulo do campo
	"Banco do " + cStrOp + " antecipado"              , ;              // [02] ToolTip do campo
	"BANCO_ADT"  		  , ;              // [03] Id do Field
	"C"                   , ;              // [04] Tipo do campo
	3                     , ;              // [05] Tamanho do campo
	0                     , ;              // [06] Decimal do campo
	bValid                , ;              // [07] Code-block de validação do campo
	Nil                   , ;              // [08] Code-block de validação When do campo
	Nil                   , ;              // [09] Lista de valores permitido do campo
	.F.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                   , ;              // [11] Code-block de inicializacao do campo
	Nil                   , ;              // [12] Indica se trata-se de um campo chave
	.T.                   , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                   // [14] Indica se o campo é virtual

oStruct:AddField( ;
	"Agência"             , ;              // [01] Titulo do campo
    "Agência do " + cStrOp + " antecipado"               , ;              // [02] ToolTip do campo
	"AGENCIA_ADT"          , ;              // [03] Id do Field
	"C"                    , ;              // [04] Tipo do campo
	5                      , ;              // [05] Tamanho do campo
	0                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

oStruct:AddField( ;
	"Conta"                , ;              // [01] Titulo do campo
	"Conta do " + cStrOp + " antecipado", ;              // [02] ToolTip do campo
	"CONTA_ADT"           , ;              // [03] Id do Field
	"C"                    , ;              // [04] Tipo do campo
	10                     , ;              // [05] Tamanho do campo
	0 	                   , ;              // [06] Decimal do campo
	{ || ExistCpo("SA6",cCodBco+cAgencia+cConta) }, ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.) 		                            // [14] Indica se o campo é virtual
                              
oStruct:AddField( ;
	"Número do cheque"     , ;              // [01] Titulo do campo
	"Cheque do " + cStrOp + " antecipado", ;              // [02] ToolTip do campo
	"CHEQUE_ADT"           , ;              // [03] Id do Field
	"C"                    , ;              // [04] Tipo do campo
	15                     , ;              // [05] Tamanho do campo
	0                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

oStruct:AddField( ;
	"Histórico"                , ;              // [01] Titulo do campo
	"Histórico do " + cStrOp + " antecipado"                , ;              // [02] ToolTip do campo
	"HISTORICO_ADT"        , ;              // [03] Id do Field
	"C"                    , ;              // [04] Tipo do campo
	40                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

If cAlias == "SE2"
	bValid := {|oMdlVld| ExistCpo("SA6",oMdlVld:GetModel("SE2MASTER"):GetValue("SE2ADT","BANCO_ADT")+oMdlVld:GetModel("SE2MASTER"):GetValue("SE2ADT","AGENCIA_ADT")+oMdlVld:GetModel("SE2MASTER"):GetValue("SE2ADT","CONTA_ADT"))}
Else
	bValid := {|oMdlVld| BFieldValid(oMdlVld) }
EndIf

oStruct:SetProperty('CONTA_ADT',MODEL_FIELD_VALID, bValid)

RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrTPrg
Estrutura auxiliar para transação programada

@author Claudio Donizete
@since 25/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function DefStrTPrg(nTipo, oModel, cAlias)
Local nSelect  := Select()
Local aCampos  := {"EP_FREQUEN", "EP_QTRECOR", "EP_INCLUI", "EP_DIASANT", "EP_ATIVO", "EP_NUMPAG"}
Local nLen     := Len(aCampos)
Local cPrf
Local bWhen
Local oStruct
Local bAccept
Local aStru
Local nI

Default nTipo := 1

If nTipo == 1
	cPrf     := FPrefix(cAlias)
	bWhen    := {|| Empty(oModel:GetValue(cAlias + "MASTER", cPrf + "_AUTOID")) }
	oStruct := FWFormModelStruct():New()
	For nI := 1 to nLen
		aStru := FieldInfo(aCampos[nI])
		If aCampos[nI] == "EP_QTRECOR"
			SmAddMVCField(oStruct, aStru,,,, bWhen, {{"EP_NUMPAG", {|| M->EP_QTRECOR }}})
		ElseIf aCampos[nI] == "EP_ATIVO"
			SmAddMVCField(oStruct, aStru)
		Else
			SmAddMVCField(oStruct, aStru,,,, bWhen)
		EndIf
	Next
	#IFDEF TOP
		aStru := FieldInfo("EP_FLAGPAR")
		SmAddMVCField(oStruct, aStru, "REPLICAR",, "Replicar alteração para contas seguintes", {|| !Empty(oModel:GetValue(cAlias + "MASTER", cPrf + "_AUTOID")) })
	#ENDIF

	oStruct:SetProperty("EP_FREQUEN", MODEL_FIELD_OBRIGAT, .F.)
	oStruct:SetProperty("EP_QTRECOR", MODEL_FIELD_INIT, {|| 1 })
	oStruct:SetProperty("EP_INCLUI", MODEL_FIELD_INIT, {|| "1" })
	oStruct:SetProperty("EP_ATIVO", MODEL_FIELD_INIT, {|| "1" })
	oStruct:SetProperty("REPLICAR", MODEL_FIELD_INIT, {|| "2" })
Else
	bAccept  := {|c| SmIn(c, aCampos)}
	oStruct := FTFormStruct(nTipo, "SEP", bAccept)
	#IFDEF TOP
		aStru := FieldInfo("EP_FLAGPAR")
		SmAddMVCFView(oStruct, aStru, "07", "REPLICAR",,,, "Replicar alteração para contas seguintes")
	#endif
Endif

dbSelectArea(nSelect)

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} commit
Gravação do Model
@author Claudio Donizete
@since 25/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function commit(oModel)
Local aArea		:= GetAreas({'SE5'})
Local lRet := .F.
Local aUsuCta := Iif(GetMv("MV_LIMPAG")=="S",LimUsuCta(),{})
Local nOperation := oModel:GetOperation()
Local oCab := oModel:GetModel("SE2MASTER")
Local oIte := oModel:GetModel("SE2DETAIL")
Local aValor := { SE2->E2_VALOR, SE2->E2_VALIRRF, SE2->E2_VENCTO }
Local nI

If nOperation == MODEL_OPERATION_INSERT
	//Retorna:
	//[1] - Limite Unitário
	//[2] - Limite Mensal
	//[3] - Valor de Cta no mês
					
	If Len(aUsuCta) > 0 .And. (aUsuCta[1][3]+oModel:GetValue("SE2MASTER", "E2_VALOR")  > aUsuCta[1][2] .Or. oModel:GetValue("SE2MASTER", "E2_VALOR") > aUsuCta[1][1])
		oModel:SetValue("SE2MASTER", "E2_STATUS", "5") // Bloqueado
		If !oIte:IsEmpty() //Caso tenha parcelas
			For nI := 1 To oIte:GetQTDLine()
				If !oIte:IsDeleted()
					oModel:SetValue("SE2MASTER", "E2_STATUS", "5") // Bloqueado
				EndIf
			Next
		EndIf
	EndIf
Endif

lRet := FWFormCommit( oModel,, {|o| _after(nOperation, o, aValor) }) // Salva o Model

If lRet
	SmSaveTPrg("SE2", oModel)
EndIf

RestArea(aArea)

Return lRet

/*/{Protheus.doc} m020combef
Implementa a gravação dos títulos programados

@param cAlias, character, nome da tabela
@param oFW, object, objeto de cabeçalho do título

@author thiago.santos
@since 05/04/2017
/*/
Function SmSaveTPrg(cAlias, oModel)
Local nOper  := oModel:GetOperation()
LOcal oFW    := oModel:GetModel(cAlias + "MASTER")
Local oMTPrg := SmRestBuff("SM1M020MVC_OMTPRG")
Local lRet   := .T.
Local nSecs
Local cPrf
Local aArea
Local cAutoId
Local nOp

If ValType(oMTPrg) == "O"
	cPrf  := FPrefix(cAlias)
	aArea := (cAlias)->(GetArea())
	cAutoId := oFW:GetValue(cPrf + "_AUTOID")
	If nOper == MODEL_OPERATION_DELETE
		DelTPrgTit(cAlias, cAutoId, (cAlias)->(Recno()), cPrf)
	Else
		If !Empty(cAutoId)
			//Atualizar todos os títulos subsequentes
			UpdTPrgTit(cAlias, cAutoId, (cAlias)->(Recno()), cPrf ;
				, oFW:GetValue(cPrf + "_CODCAT") ;
				, oFW:GetValue(cPrf + "_VALOR") ;
				, oFW:GetValue(cPrf + "_DESCRI") ;
				, oFW:GetValue(cPrf + "_OBSERV") ;
				, oFW:GetValue(cPrf + "_FORMAPG") ;
				, oFW:GetValue(cPrf + "_OPERPG") ;
				, oFW:GetValue(cPrf + "_BANDCA") ;
			)
		EndIf
	EndIf
	nOp := oMTPrg:GetOperation()
	lRet := lRet .And. oMTPrg:CommitData()
	cAutoId := SEP->EP_SEQUEN
	oMTPrg:Deactivate()
	FreeObj(oMTPrg)
	RestArea(aArea)
	If lRet .And. nOper != MODEL_OPERATION_DELETE
		RecLock(cAlias, .F.)
		SmField(cPrf + "_AUTOID", cAutoId)
		MSUnLock()
		If HTTPRequest()
			HTTPBuff("EXEC", {|| _insProc(cAutoId) })
		Else
			M040Check(cAutoId)
		EndIf
	Endif
EndIf

Return lRet

Static Function _insProc(cAutoId)
Local nSecs := Seconds()

M040Check(cAutoId)
ConOut("[" + FWEnvServer() + "] contas geradas para transação " + cAutoId + " em " + cValToChar(FWDeltaSecs(nSecs)))

Return

Static Function _after(nOperation, oFW, aValor)
Local aArea := GetArea()
Local oModel  := oFW:GetModel()
Local oCab    := oModel:GetModel("SE2MASTER")
Local oAdt    := oModel:GetModel("SE2ADT")
Local lRet    := .T.
Local cSeek

If nOperation == MODEL_OPERATION_INSERT
	If oFW:GetId() == "SE2MASTER"
		SmGrvNextCode(.T., oFW:GetValue("E2_NUM"))
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso seja um recebimento antecipado, ir 		³
	//³ gerar uma movimenta‡„o banc ria.				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oModel:GetValue("SE2MASTER", "E2_TIPO") $ MVPAGANT
	
		RecLock("SE5",.T.)
			SE5->E5_FILIAL		:= xFilial("SE5")
			SE5->E5_CODCAT		:= oCab:GetValue("E2_CODCAT")
			SE5->E5_BANCO		:= oAdt:GetValue("BANCO_ADT")
			SE5->E5_AGENCIA		:= oAdt:GetValue("AGENCIA_ADT")
			SE5->E5_CONTA		:= oAdt:GetValue("CONTA_ADT")
			SE5->E5_DATA		:= oCab:GetValue("E2_EMISSAO")
			SE5->E5_RECPAG		:= "P"
			SE5->E5_NUM			:= oCab:GetValue("E2_NUM")
			SE5->E5_PARCELA		:= oCab:GetValue("E2_PARCELA")
			SE5->E5_TIPO		:= oCab:GetValue("E2_TIPO")
			SE5->E5_PESSOA		:= oCab:GetValue("E2_PESSOA")
			SE5->E5_HISTORI		:= Iif(Empty(oAdt:GetValue("HISTORICO_ADT")),"MOVIMENTO DE PAGAMENTO ANTECIPADO", oAdt:GetValue("HISTORICO_ADT"))
			SE5->E5_NUMCHEQ		:= oAdt:GetValue("CHEQUE_ADT")
			SE5->E5_JUROS		:= 0
			SE5->E5_DESC		:= 0
			SE5->E5_VALPAG		:= oCab:GetValue("E2_VALOR") 
			SE5->E5_DTDIGIT		:= dDataBase()
			SE5->E5_SERIE		:= oCab:GetValue("E2_SERIE")
			SE5->E5_MOVBCO		:= "1"  
			SE5->E5_VALIRRF		:= 0
			If cPaisLoc != "BRA"
				SE5->E5_VALBCO	:= oCab:GetValue("E2_VALOR") //Round(xMoeda(nValMov,nMoeda,Val(cMoedaBco),dDataPag,nDecsBco+1),nDecsBco)
			EndIf
			SE5->E5_FILORIG		:= oCab:GetValue("E2_FILORIG")
			SE5->E5_FLUXO		:= "1" //"Sim"
			SE5->E5_DOCUMEN		:= ""
			SE5->E5_SEQ		    := ""
			SE5->E5_TIPODOC		:= "PA"
			SE5->E5_DTCRED		:= oCab:GetValue("E2_EMISSAO")
		MsUnlock()

		SmAtuSalBco(oModel:GetValue("SE2ADT", "BANCO_ADT"), oAdt:GetValue("AGENCIA_ADT"), oAdt:GetValue("CONTA_ADT"), oCab:GetValue("E2_EMISSAO"), oCab:GetValue("E2_VALOR"), "-")
		
	EndIf

	If oFW:GetValue("E2_PAGO") == "1" .And. ((oFW:GetId() == "SE2MASTER" .And. oFW:GetValue("E2_TOTPARC") <= 1) ;
			.Or. oFW:GetId() == "SE2DETAIL")
		//
		If SE2->E2_SALDO > 0 .And. !Empty(SE2->E2_BANCO) .and. !Empty(SE2->E2_AGENCIA) .and. !Empty(SE2->E2_CONTA)
			SE2->(M020Baixa("SE2", Recno(), 4, .F., E2_BANCO, E2_CONTA, E2_AGENCIA,, .F.,, E2_SALDO, E2_EMISSAO))
		EndIf
	EndIf
	//TODO - Tratar rateio adequadamente
	//Rateios com subitens precisam ser revistos (prever parcelas, etc...)
	//M1M020GrRa(3)
ElseIf nOperation == MODEL_OPERATION_UPDATE
	SmUpdTitParent(oCab, "SE2", aValor)

	//TODO - Tratar rateio adequadamente
	//Rateios com subitens precisam ser revistos (prever parcelas, etc...)
	//M1M020GrRa(4)
ElseIf nOperation == MODEL_OPERATION_DELETE

	IF SE2->(Empty(E2_NUMBOR) .And. E2_SERIE <> "REN".And. E2_SALDO = E2_VALOR)
		lRet := M020AxDel("SE1")
	EndIf

	// Caso seja um recebimento antecipado, apaga a movimentação bancária
	If SE2->E2_TIPO $ MVPAGANT
		cSeek := SE2->(E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA+"P"+E2_SERIE)
		SE5->(DbSetOrder(3)) //E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE
		If SE5->(SMSeek(xFilial("SE5")+cSeek)) .And. xFilial("SE5")+cSeek==SE5->(E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE)
			//Atualiza saldo da conta
			If cPaisLoc == "BRA"
				SmAtuSalBco(E5_BANCO, E5_AGENCIA, E5_CONTA, E5_DATA, E5_VALPAG, "+", SE5->E5_DTCRED)
			Else
				SmAtuSalBco(E5_BANCO, E5_AGENCIA, E5_CONTA, E5_DATA, E5_VALBCO, "+", SE5->E5_DTCRED)
			EndIf

			//Deleta movimento
			If RecLock("SE5",.F.)
				DbDelete()
				MsUnlock()
			EndIf
		EndIf
	EndIf

	If SE2->E2_SERIE <> "REN"
		//TODO - Tratar rateio adequadamente
		//Rateios com subitens precisam ser revistos (prever parcelas, etc...)
		//M1M020GrRa(5)
		If (SE2->E2_TIPO == "9") .And. (Upper(AllTrim(SE2->E2_ORIGEM)) == "SM1M130") //Comissão
			ExcPgtSE3(SE2->E2_PESSOA,SE2->E2_NUM)
		EndIf
	Else
		ExcReabSEZ(SE2->E2_FILIAL,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_PESSOA,"SE2")
		//TODO - Tratar rateio adequadamente
		//Rateios com subitens precisam ser revistos (prever parcelas, etc...)
		//M1M020GrRa(5)
	EndIf
Endif	

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Validação do pré-activate do model
@author Claudio Donizete
@since 25/11/2015
/*/
//-------------------------------------------------------------------
Static Function preactivate(oMdl) 
Local nOperation := oMdl:GetOperation()
Local lRet     := .T.
	
//=============================================================================================
//*** DELETE ***
If nOperation == MODEL_OPERATION_DELETE

	If SE2->E2_TOTPARC > 1
		If SE2->E2_SUBTIT > 1 //Título de cabeçalho baixado
			SmHelp(2,"M020BX", STR0230, STR0233)
			lRet := .F.
		EndIf
	ElseIf SE2->E2_SUBTIT == 1 //Título de cabeçalho baixado
		SmHelp(2,"M020BX", STR0228, STR0229)
		lRet := .F.
	//ElseIf !EMPTY(SE2->E2_ORIGEM) .And. (Upper(AllTrim(SE2->E2_ORIGEM)) == "SM2M040" .Or. Upper(AllTrim(SE2->E2_ORIGEM)) == "SM4M030")
	//	Help(2,STR0200,STR0201,"")
	//	lRet := .F.
	Else
		If Empty(SE2->E2_NUMBOR)	
			If SE2->(E2_SERIE == "REN" .And. E2_SALDO != 0 .And. !SmVldExcRen("SE2", E2_NUM, E2_SERIE, E2_PESSOA))
				lRet := .F.
			EndIf
		Else
			Help(2,"BORDERO","Este título está no bordero: "+SE2->E2_NUMBOR + " exclusão não permitida","")
			lRet := .F.
		EndIf
	EndIf
//*** UPDATE ***
ElseIf nOperation == MODEL_OPERATION_UPDATE

	If SE2->E2_TIPO $ MVPAGANT
		Help(2,"M010PA",STR0174,STR0175) //"Por medida de segurança não será permitido a alteração de títulos ref. a adiantamento."###"Para alterar este título, deve-se excluí-lo e incluí-lo novamente."
		lRet	:= .F.
	ElseIf SE2->E2_STATUS $ "5"
		Help(2,"M020TudOk",STR0162,STR0163)
		lRet	:= .F.
	EndIf

	If Empty(SE2->E2_NUMBOR)
		If SE2->E2_TOTPARC > 1
			If SE2->E2_SUBTIT > 1 //Título de cabeçalho baixado
				SmHelp(2,"M020BX", STR0221, STR0222)
				lRet := .F.
			EndIf
		EndIf
	Else
		Help(2,"M020TudOk",STR0124,"") //"Nao e possivel alterar esse registro, pois ele encontra-se com: Bordero gerado, Bodero enviado ao banco, Bordero pendente ou Bordero encerrado"
	    lRet	:= .F.
	EndIf

EndIf
//=============================================================================================

If lRet .and. SE2->E2_TOTPARC <= 1 .And. (nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE)
	If !((SE2->E2_SALDO = SE2->E2_VALOR) .And. !Pertence("23",SE2->E2_STATUS))
		If GetRemotetype() == -1
			Help(2,"M020BX",STR0014,"") //"Esta despesa ja foi encerrada, ou possui baixa parcial ou Cheque gerado. Verifique a operação."
		Else
			Help(2,"M020BX",STR0014,"") //"Esta despesa ja foi encerrada, ou possui baixa parcial ou Cheque gerado. Verifique a operação."
		EndIf
		lRet := .F.
	EndIf
EndIf

Return lRet

//Validação para modelo de SM1M010
Static Function BFieldValid(oMdlVld)
Local lRet
lRet:=	ExistCpo("SA6",oMdlVld:GetModel("SE1MASTER"):GetValue("SE1ADT","BANCO_ADT")+oMdlVld:GetModel("SE1MASTER"):GetValue("SE1ADT","AGENCIA_ADT")+oMdlVld:GetModel("SE1MASTER"):GetValue("SE1ADT","CONTA_ADT"))

Return lRet

Static Function cancel(oModel)

SmGrvNextCode(.F.)

return .T.

Static Function m020Replicar(oTPrg)

Return oTPrg:GetValue("REPLICAR") == "1" .Or. (Type("cReplicar") == "L" .And. cReplicar)

/*/{Protheus.doc} SmQryReneg
Retorna um filtro para obter os titulos originais ou originados de uma renegociação

@param nTipo, numeric, 1 para obter os títulos originais, 2 para os originados
@param cCntTipo, character, Tipo da conta: R - Receber, P - Pagar 
@param aChave, array, chave da conta a pagar ou receber

@author thiago.santos
@since 19/04/2017
/*/
Function SmQryReneg(nTipo, cCntTipo, aChave)
Local cRet       := "EXISTS (SELECT * FROM SEZ WHERE " + SmSubRegFil("SEZ",, IIF(cCntTipo == "R", "SE1", "SE2"))
Local cChave     //:= aChave[1] + aChave[2] + aChave[3] = aChave[4] + aChave[5]

VarInfo("chave", aChave)
cChave     := aChave[1] + aChave[2] + aChave[3] + aChave[4] + aChave[5]
cRet += " and EZ_TIPOLAN = " + Any2DbStr(cCntTipo)
If nTipo == 2
	cRet += " and EZ_CHDEST = "
	cRet += IIF(cCntTipo == "R", "E1_FILIAL+", "E2_FILIAL+") + Any2DbStr(cChave)
	cRet += " and EZ_CHORIG = " + IIF(cCntTipo == "R", "E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE", "E2_FILIAL+E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA+E2_SERIE")
Else
	cRet += " and EZ_CHORIG = "
	cRet += IIF(cCntTipo == "R", "E1_FILIAL+", "E2_FILIAL+") + Any2DbStr(cChave)
	cRet += " and EZ_CHDEST = " + IIF(cCntTipo == "R", "E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE", "E2_FILIAL+E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA+E2_SERIE")
EndIF
cRet += ")"

Return cRet