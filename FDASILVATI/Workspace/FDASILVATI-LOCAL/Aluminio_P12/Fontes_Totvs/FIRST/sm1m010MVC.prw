#INCLUDE "sm1m010.ch" 
#INCLUDE "PROTHEUS.CH"
#include "TBICONN.ch"
#include "ISAMQry.ch"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SDIC.CH"   

//-------------------------------------------------------------------
	/*/{Protheus.doc} SM1M010MVC - Cadastro de Contas a Receber
@author Alessandro Figueiredo
@since 25/08/2015
/*/
//-------------------------------------------------------------------

Function SM1M010MVC(lManutCall,nCallOpcx)
DEFAULT lManutCall := .F.


PRIVATE cBancoAdt		:= CriaVar("SA6","A6_BANCO")
PRIVATE cAgenciaAdt	:= CriaVar("SA6","A6_AGENCIA")
PRIVATE cNumCon		:= CriaVar("SA6","A6_CONTA")
Private cArq    		:= "SE1" //Utilizada rotina de compensacao

PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI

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

PRIVATE aRotina	:= menudef()

SmMVCBrw('SE1', STR0008, aRotina, M020Legenda('SE1'))

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
@author Alessandro Figueiredo
@since 25/08/2015
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

//Cria a estrutura a ser usado no Modelo de Dados
Local oStruSE1 := FWFormStruct(1, 'SE1')
Local oStruAdt := DefStrAdt('SE1')
Local oModel
Local oStruTPrg

PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI
//Cria o objeto do modelo de dados
oModel := MPFormModel():New('SM1M010MVC', /*bPreValidacao*/, { |oMdl| posvalid( oMdl ) }, { |oMdl| commit( oMdl ) }, { |o| cancel(o) }) 
oModel:lExChild := .T.
oStruTPrg := DefStrTPrg(1, oModel, "SE1")

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields('SE1MASTER', /*cOwner*/, oStruSE1)

// Adiciona rotina de pré validação (pré screen)
oModel:SetVldActivate({ |oMdl| preactivate( oMdl ) })

// Campos para titulos de adiantamento
oModel:AddFields( "SE1ADT", "SE1MASTER", oStruAdt, /*bLinePre*/,  /*bPosValidacao*/, { || LoadAdt()} )

// Campos para titulos com repetição
oModel:AddFields( "SE1TPRG", "SE1MASTER", oStruTPrg, /*bLinePre*/,  /*bPosValidacao*/, { |o, l| SmLoadTPrg("SE1", o, l)} )
oModel:GetModel("SE1TPRG"):SetOptional(.T.)
oModel:GetModel( 'SE1TPRG' ):SetDescription(STR0009)

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0009)

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'SE1MASTER' ):SetDescription(STR0009)

oModel:GetModel( 'SE1ADT' ):SetDescription(STR0008)

// Adiciona grid de departamento
oModel:AddGrid('SE1DETAIL','SE1MASTER', oStruSE1)
oModel:SetRelation( "SE1DETAIL", { ;
			{ "E1_FILIAL", "xFilial( 'SE1' )" } ;
		,	{ "E1_NUM", "E1_NUM" } ;
		,	{ "E1_SERIE", "E1_SERIE" } ;
		,	{ "E1_PESSOA", "E1_PESSOA" } ;
		,	{ "E1_TIPO", "E1_TIPO" } ;
		,	{ "E1_FILORIG", "E1_FILORIG" } ;
		,	{ "E1_SUBTIT", "1" } ; //Se estiver posicionado em uma parcela, não é para carrear itens mesmo 
	}, SE1->( IndexKey( 18 ) ) )
oModel:GetModel( "SE1DETAIL" ):SetUniqueLine( {"E1_PARCELA"} )
oModel:GetModel( "SE1DETAIL" ):SetOptional(.T.)

oModel:GetModel( "SE1DETAIL" ):SetNoInsertLine(.T.) //Bloqueia a inserção de linha
oModel:GetModel( "SE1DETAIL" ):SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha

Return oModel



//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
@author Alessandro Figueiredo
@since 25/08/2015
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel := FWLoadModel('SM1M010MVC')

return m1m020View("SE1", oModel)

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
@author Alessandro Figueiredo
@since 25/08/2015
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina    := {}
Local lAllMenu := FWIsAllMenu()

ADD OPTION aRotina TITLE STR0001	ACTION 'VIEWDEF.SM1M010MVC'	OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0002	ACTION 'VIEWDEF.SM1M010MVC'	OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0003	ACTION 'VIEWDEF.SM1M010MVC'	OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0004	ACTION 'VIEWDEF.SM1M010MVC'	OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0005	ACTION "M010Baixa"			OPERATION 4 ACCESS 0 
ADD OPTION aRotina TITLE STR0158	ACTION "BaixaMult"			OPERATION 4 ACCESS 0 
ADD OPTION aRotina TITLE STR0006	ACTION "M010Cancel"			OPERATION 5 ACCESS 0 
ADD OPTION aRotina TITLE STR0148	ACTION "M010CobDes"			OPERATION 4 ACCESS 0 
ADD OPTION aRotina TITLE STR0007	ACTION 'VIEWDEF.SM1M010MVC'	OPERATION 5 ACCESS 0 //"Excluir" 
ADD OPTION aRotina TITLE STR0051	ACTION "AxPrint"			OPERATION 7 ACCESS 0 
ADD OPTION aRotina TITLE STR0056	ACTION "SmPrtBol('SE1',0)"	OPERATION 8 ACCESS 0 
ADD OPTION aRotina TITLE STR0057	ACTION "SM1M260"			OPERATION 9 ACCESS 0 
ADD OPTION aRotina TITLE STR0078	ACTION "M010Renego"			OPERATION 8 ACCESS 0 
ADD OPTION aRotina TITLE STR0091	ACTION "M010Comp"			OPERATION 4 ACCESS 0 
ADD OPTION aRotina TITLE STR0092	ACTION "M010MEst"			OPERATION 4 ACCESS 0 
ADD OPTION aRotina TITLE STR0008	ACTION "M010Legenda"		OPERATION 3 ACCESS 0  
ADD OPTION aRotina TITLE STR0144	ACTION "M010AltObs"			OPERATION 4 ACCESS 0  
ADD OPTION aRotina TITLE STR0132	ACTION "M010Chk"			OPERATION 9	ACCESS 0  
ADD OPTION aRotina TITLE STR0161	ACTION "M010MltBol"			OPERATION 10 ACCESS 0  
ADD OPTION aRotina TITLE STR0157	ACTION "CtRecF12"			OPERATION 11 ACCESS 0 

If lAllMenu .Or. GetMv("MV_MULTRAT") == "S" 
	ADD OPTION aRotina TITLE STR0159	ACTION "SmTitRateio"	OPERATION 3 ACCESS 0
EndIf

ADD OPTION aRotina TITLE STR0165	ACTION "M010Padr"			OPERATION 3 ACCESS 0

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} posvalid // PosValid
@author Alessandro Figueiredo
@since 01/09/2015
/*/
//-------------------------------------------------------------------

Static Function posvalid(oMdl)
Local aAreas     := GetAreas({"SE1", "SM2", "SA1"})
Local nOpcx      := oMdl:GetOperation() // Alessandro em 10/11/2015
Local lRet       := .T.                  
Local lCNAB      := (M->E1_CNAB == "1")
Local cAntClient := Posicione("SA1",1,SE1->E1_PESSOA,"A1_VENCIM")

dbSelectArea("SE1")

If nOpcx == MODEL_OPERATION_UPDATE .Or. nOpcx == MODEL_OPERATION_INSERT
	If Type("lObsAlt") != "L" .Or.  !lObsAlt
		If M->E1_VENCTO < M->E1_EMISSAO .Or. AllTrim(cAntClient) != "2" .AND. M->E1_VENCREA < M->E1_VENCTO
			Help(2,"SM1MCriCr",STR0093,"") //"A data de vencimento e vencimento real não pode ser menor que a data de emissão."
			lRet	:= .F.
		ElseIf lRet .And. lCNAB .And. !Empty(M->E1_BANCO+M->E1_AGENCIA+M->E1_CONTA)
			If Empty(M->E1_BANCO)
				Help(2,"SM1MCriCr",STR0011,STR0012) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se o codigo do banco foi informado corretamente."
				lRet := .F.
			ElseIf Empty(M->E1_AGENCIA)
				Help(2,"SM1MCriCr",STR0011,STR0013) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a agencia do banco foi informada corretamente."
				lRet := .F.
			ElseIf Empty(M->E1_CONTA)
				Help(2,"SM1MCriCr",STR0011,STR0014) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a conta do banco foi informada corretamente."
				lRet := .F.
			EndIf
		EndIf
	
		If lRet
			lRet := M1M010VCNAB('SM1MCriCr',lCNAB)
		EndIf //If lRet
		
		If lRet .And. (M->E1_CNAB == "1" .And. M->E1_LOCIMP == "1" .And. M->E1_CART == "1")
			Help(2,"SM1MCriCr",STR0071,STR0072) //"Inconsistência na escolha de parâmetros"###"Sendo um título enviado por CNAB e a impressão do boleto no CLIENTE, a carteira não pode ser SIMPLES SEM REGISTRO"
			lRet := .F.
		Endif
		
		If lRet .And. M->E1_TIPO $ MVRECANT .And. nOpcx == MODEL_OPERATION_INSERT
			If !Empty(cBancoAdt)
				oMdl:SetValue("SE1ADT", "BANCO_ADT", cBancoAdt)
				oMdl:SetValue("SE1ADT", "AGENCIA_ADT", cAgenciaAdt)
				oMdl:SetValue("SE1ADT", "CONTA_ADT", cNumCon)
			EndIf
	
			If (Empty(oMdl:GetValue("SE1ADT", "BANCO_ADT")) .Or.;
				Empty(oMdl:GetValue("SE1ADT", "AGENCIA_ADT")) .Or.;
				Empty(oMdl:GetValue("SE1ADT", "CONTA_ADT")))
				//
				lRet := .F.
				Help(2,"SM1MCriCr","Não é permitido a inclusão de titulos de adiantamento, sem informar os dados de Banco, Agência e Conta do adiantamento","Verifique as informações enviadas")  
			Endif
		EndIf
		
		If lRet .And. M->E1_MOEDA <> "1"
			DbSelectArea("SM2")
			DbGoTop()
			If Eof()
				Help(2,"SM1MCriCr",STR0122,STR0123) //"Não existe moeda cadastrada"###"Executar o cadastro de moedas"
				lRet := .F.
			Else
				If xMoeda(M->E1_VALOR,Val(M->E1_MOEDA),1,dDataBase()) == 0
					Help(2,"SM1MCriCr",STR0124,STR0125) //"Moeda cadastrada com valor ZERO"###"Atualizar o cadastro de moedas"
					lRet := .F.
				EndIf
			EndIf
		EndIf
		
		If !IsInCallStack("SM1M140") .And. M->E1_VALOR != SE1->E1_VALOR //se houve alteração no valor
			lAtuRat := .T.
		EndIf
		
		If lRet .And. !IsInCallStack("SM1M140") .And. !Empty(M->E1_NUMBCO)
			NextNumBco(M->E1_BANCO + M->E1_AGENCIA + M->E1_CONTA)
		EndIf	//If lRet .And. !IsInCallStack("SM1M140")
	
		//Verifica se está ocorrendo uma associação de documento de no. de cheque com título
		If lRet .And. nOpcx == MODEL_OPERATION_UPDATE .And. !Empty(M->E1_DOCCHK)  
			//verifica se existe um título qualquer com esse número de documento de cheque
			//verifica se título ja foi associado a outro cheque
			If !Empty(SE1->E1_DOCCHK)
				Help(2,"","Já existe cheque para este título !","Utilize um título que não tenha possua cheque!")
				lRet := .F.	
			Else
				//Verifica se o documento do número de cheque existe
				dbSelectArea("SER")
				SER->(dbSetOrder(1))
				If !SER->(SMSeek(xFilial("SER")+M->E1_DOCCHK))
					Help(2,"", "Número de Documento de Cheque não encontrado ! ","Utilizar um documento de número de cheque existente !")
					lRet := .F.
				//verifica se valor do cheque é igual ao valor do saldo do título
				ElseIf ER_VALOR <> M->E1_SALDO 
					Help(2,"", "Valor do Cheque está diferente do valor do saldo do Título ! ","Utilize um documento com valor de cheque igual ao valor do salto do título !")
					lRet := .F.
				ElseIf ER_STATUS <> "0"
					Help(2,"","Foi passado um cheque não avulso para ser vinculado ao título.","O cheque precisa ser avulso e terá o status alterado para em aberto após a vinculação !")
					lRet := .F.
				EndIf
			Endif
		
			//Verifica se o documento do número de cheque já foi usado em outro título
			If lRet
				dbSelectArea("SE1")
				dbSetOrder(14)
				If SMSeek(xFilial("SE1") + M->E1_DOCCHK)
					Help(2,"", "Este número de documento de cheque já foi usado do título : " + cValtoChar(SE1->E1_DOCCHK)+ " ! ","Utilize um documento de cheque que não tenha sido utilizado na baixa de um título !")
					lRet := .F.
				EndIf
			EndIf
		EndIf 
	
		lRet := lRet .And. SmVldForma(M->E1_FORMAPG, M->E1_VALOR, nOpcx)
		lRet := lRet .And. SmVldTitParc(oMdl, "SE1")
	EndIf
EndIf
lRet := lRet .And. SmVldTPrg(oMdl, "SE1")

RestAreas( aAreas )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} preactivate
@author Alessandro Figueiredo
@since 01/09/2015
/*/
//-------------------------------------------------------------------

Function preactivate(oMdl) // PRE SCREEN
Local nOpcx    := oMdl:GetOperation()
Local lRet     := .T.

//=============================================================================================
//*** DELETE ***

If nOpcx == MODEL_OPERATION_DELETE

	If SE1->E1_TOTPARC > 1
		If SE1->E1_SUBTIT > 1 //Título de cabeçalho baixado
			SmHelp(2,"M020BX", STR0166, STR0167)
			lRet := .F.
		EndIf
	ElseIf SE1->E1_SUBTIT == 1 //Título de cabeçalho baixado
		SmHelp(2,"M020BX", STR0168, STR0169)
		lRet := .F.
	//ElseIf !EMPTY(SE1->E1_ORIGEM) .And. (Upper(AllTrim(SE1->E1_ORIGEM)) == "SM4M030" .Or. Upper(AllTrim(SE1->E1_ORIGEM)) == "SM2M040" )
	//	help(2,STR0085,STR0160, "")
	//	lRet := .F.
	ElseIf Empty(SE1->E1_NUMBOR)
		If SE1->(E1_SERIE = "REN" .And. E1_SALDO != 0 .And. !SmVldExcRen("SE1", E1_NUM, E1_SERIE, E1_PESSOA))
			lRet := .T.
		EndIf                   
	Else
		Help(2,"BORDERO","Este título está no bordero: "+SE1->E1_NUMBOR,"")
		lRet := .F.
	EndIf		
//=============================================================================================

//=============================================================================================
//*** UPDATE ***
ElseIf nOpcx == MODEL_OPERATION_UPDATE
	If Type("lObsAlt") != "L" .Or.  !lObsAlt
		If SE1->E1_TIPO $ MVRECANT
			Help(2,"M010RA",STR0104,STR0105) //"Por medida de segurança não será permitido a alteração de títulos ref. a adiantamento."###"Para alterar este título, deve-se excluí-lo e incluí-lo novamente."
			lRet := .F.
		EndIf
		
		If SE1->E1_TOTPARC > 1
			If SE1->E1_SUBTIT > 1 //Título de cabeçalho baixado
				SmHelp(2,"M020BX", STR0166, STR0167)
				lRet := .F.
			ElseIf Empty(SE1->E1_COND)
				SmHelp(2,"M020BX", STR0171, STR0172)
				lRet := .F.
			EndIf
		Endif
		
		If lRet
			M1M010Rate(2,,,.F.,.T.) //carrega a acolssde sempre que alterar um título
		EndIf
	EndIf
EndIf
//=============================================================================================

If lRet .And. SE1->E1_TOTPARC <= 1 .And. (nOpcx == MODEL_OPERATION_UPDATE .Or. nOpcx == MODEL_OPERATION_DELETE)
	If SE1->(E1_SALDO <> E1_VALOR)
		Help(2,"M010BX",STR0015,"") //"Esta receita ja foi encerrada ou possui baixa parcial. Verifique a operação."
		lRet := .F.
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} commit
@author Alessandro Figueiredo
@since 02/09/2015
/*/
//-------------------------------------------------------------------
Static Function commit(oMdl)
Local nOpcx    := oMdl:GetOperation()
Local lRet      := .F.
Local cCheqAtu
Local cCheqAnt
Local cNumBanco := ""

cCheqAtu := oMdl:GetValue("SE1MASTER", "E1_DOCCHK")
cCheqAnt := IIF(nOpcx == MODEL_OPERATION_UPDATE, SE1->E1_DOCCHK, "")
cNumBanco := SE1->E1_NUMBCO // GUARDA O CONTEUDO DO CAMPO E1_NUMBCO ANTES DA ALTERAÇÃO.
lRet := FWFormCommit(oMdl, {|o| _Before(o, cCheqAtu, cCheqAnt) }, {|o| _After(o, cNumBanco, SE1->({E1_VALOR, E1_VALIRRF, E1_VENCTO})) })

If lRet
	SmSaveTPrg("SE1", oMdl)
EndIf

Return lRet

Static Function _Before(oFw, cCheqAtu, cCheqAnt)
Local oMdl     := oFW:GetModel()
Local nOpcx    := oMdl:GetOperation()
Local lRet       := .T.
Local aArea 

If nOpcx == MODEL_OPERATION_UPDATE
	If !(RTrim(cCheqAtu) == RTrim(cCheqAnt))
		If !Empty(cCheqAnt)
			//O usuário está trocando o cheque
			//O cheque anterior tem que ficar avulso
		EndIf
		
		aArea := getArea()
		dbSelectArea("SER")
		SER->(dbSetOrder(1))
		
		 If SER->(SMSeek(xFilial("SER")+cCheqAtu))
		 	RecLock("SER",.F.)
		 		//Altera o status do cheque de avulso para em aberto
		 		SER->ER_STATUS := "3"
		 	MsUnlock()
		 EndIf
		 
		 RestArea(aArea)
		//O novo cheque do título tem que ficar em aberto
	EndIf
EndIf

Return lRet

Static Function _After(oFW, cNumBanco, aValor)
Local oMdl     := oFW:GetModel()
Local nOpcx    := oMdl:GetOperation()
Local oCab     := oMdl:GetModel("SE1MASTER")
Local oAdt     := oMdl:GetModel("SE1ADT")
Local cAutoId := SE1->E1_AUTOID
Local lRet     := .T.

If nOpcx == MODEL_OPERATION_UPDATE
	// Verifica se o campo E1_NUMBCO foi preenchido.
	If Empty(cNumBanco) .and. !Empty(SE1->E1_NUMBCO)
		ConfirmSx8()
	EndIf
	
	SmUpdTitParent(oCab, "SE1", aValor)

	//TODO - Tratar rateio adequadamente
	//Rateios com subitens precisam ser revistos (prever deleção, inclusão de parcela, etc...)
	//M1M010GrRa(4)
	If !Empty(cAutoId) 
		M040Check(cAutoId)
	Endif
ElseIf nOpcx == MODEL_OPERATION_INSERT
	If oFW:GetId() == "SE1MASTER"
		SmGrvNextCode(.T., oFW:GetValue("E1_NUM"))
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso seja um recebimento antecipado, ir 		³
	//³ gerar uma movimenta‡„o banc ria.				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oMdl:GetValue("SE1MASTER", "E1_TIPO") $ MVRECANT
	
		RecLock("SE5",.T.)
			SE5->E5_FILIAL		:= xFilial("SE5")
			SE5->E5_CODCAT		:= oCab:GetValue("E1_CODCAT")
			SE5->E5_BANCO		:= oAdt:GetValue("BANCO_ADT")
			SE5->E5_AGENCIA		:= oAdt:GetValue("AGENCIA_ADT")
			SE5->E5_CONTA		:= oAdt:GetValue("CONTA_ADT")
			SE5->E5_DATA		:= oCab:GetValue("E1_EMISSAO")
			SE5->E5_RECPAG		:= "R"
			SE5->E5_NUM			:= oCab:GetValue("E1_NUM")
			SE5->E5_PARCELA		:= oCab:GetValue("E1_PARCELA")
			SE5->E5_TIPO		:= oCab:GetValue("E1_TIPO")
			SE5->E5_PESSOA		:= oCab:GetValue("E1_PESSOA")
			SE5->E5_HISTORI		:= Iif(Empty(oAdt:GetValue("HISTORICO_ADT")),"MOVIMENTO DE PAGAMENTO ANTECIPADO", oAdt:GetValue("HISTORICO_ADT"))
			SE5->E5_NUMCHEQ		:= oAdt:GetValue("CHEQUE_ADT")
			SE5->E5_JUROS		:= 0
			SE5->E5_DESC		:= 0
			SE5->E5_VALPAG		:= oCab:GetValue("E1_VALOR") 
			SE5->E5_DTDIGIT		:= dDataBase()
			SE5->E5_SERIE		:= oCab:GetValue("E1_SERIE")
			SE5->E5_MOVBCO		:= "1"  
			SE5->E5_VALIRRF		:= 0
			If cPaisLoc != "BRA"
				SE5->E5_VALBCO	:= oCab:GetValue("E1_VALOR") //Round(xMoeda(nValMov,nMoeda,Val(cMoedaBco),dDataPag,nDecsBco+1),nDecsBco)
			EndIf
			SE5->E5_FILORIG		:= oCab:GetValue("E1_FILORIG")
			SE5->E5_FLUXO		:= "1" //"Sim"
			SE5->E5_DOCUMEN		:= ""
			SE5->E5_SEQ		    := ""
			SE5->E5_TIPODOC		:= "RA"
			SE5->E5_DTCRED		:= oCab:GetValue("E1_EMISSAO")
		MsUnlock()
		
	
		SmAtuSalBco(oAdt:GetValue("BANCO_ADT"), oAdt:GetValue("AGENCIA_ADT"), oAdt:GetValue("CONTA_ADT"), oCab:GetValue("E1_EMISSAO"), oCab:GetValue("E1_VALOR"), "-")
	EndIf

	If oFW:GetValue("E1_PAGO") == "1" .And. ((oFW:GetId() == "SE1MASTER" .And. oFW:GetValue("E1_TOTPARC") <= 1) ;
			.Or. oFW:GetId() == "SE1DETAIL")
		//
		If SE1->E1_SALDO > 0 .And. !Empty(SE1->E1_BANCO) .and. !Empty(SE1->E1_AGENCIA) .and. !Empty(SE1->E1_CONTA)
			SE1->(M010Baixa("SE1", Recno(), 4, .F., E1_BANCO, E1_CONTA, E1_AGENCIA,, .F.,, E1_SALDO, E1_EMISSAO))
		EndIf
	EndIf
	//TODO - Tratar rateio adequadamente
	//Rateios com subitens precisam ser revistos (prever parcelas, etc...)
	//M1M010GrRa(3)
	If !Empty(cAutoId) 
		M040Check(cAutoId)
	Endif
ElseIf nOpcx == MODEL_OPERATION_DELETE
	IF SE1->(Empty(E1_NUMBOR) .And. E1_SERIE <> "REN".And. E1_SALDO = E1_VALOR)
		lRet := M010AxDel("SE1")
	EndIf

	IF Empty(SE1->E1_NUMBOR)
		If SE1->E1_SERIE <> "REN"
			If SE1->E1_SALDO = SE1->E1_VALOR
				lRet := _del()
			EndIf
		ElseIf SE1->E1_SERIE = "REN" .And. SE1->E1_SALDO # 0 .And. SmVldExcRen("SE1",SE1->E1_NUM,SE1->E1_SERIE,SE1->E1_PESSOA)
			lRet := SE1->(ExcReabSEZ(E1_FILIAL, E1_NUM, E1_PARCELA, E1_PESSOA,"SE1"))
			lRet := lRet .And. _del()
		EndIf    
	Endif

	//TODO - Tratar rateio adequadamente
	//Rateios com subitens precisam ser revistos (prever parcelas, etc...)
	//M1M010GrRa(5)
EndIf

Return lRet

Static Function _del()

M1M010GrRa(5)
dbSelectArea("SE1")		
CTB_Del()

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadAdt
Load do model SE1ADT
As posições do vetor de retorno devem ser na mesma sequência dos campos.
@author Bruno Nunes
@since 30/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadAdt()
Local aRet := {}
Local cSeek
Local aAreaSe5 := SE5->(GetArea())

If SE1->E1_TIPO $ MVRECANT
	SE5->(DbSetOrder(3)) //E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE
	cSeek := SE1->(E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+"R"+E1_SERIE)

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
Else	
	aRet       := {	"",;
						"",;
						"",;
						"",;
						"" }
EndIf 




SE5->(RestArea(aAreaSE5))						
Return {aRet,SE1->( Recno() )}

Static Function BFieldValid(oMdlVld)
Local lRet
lRet:=	ExistCpo("SA6",oMdlVld:GetModel("SE1MASTER"):GetValue("SE1ADT","BANCO_ADT")+oMdlVld:GetModel("SE1MASTER"):GetValue("SE1ADT","AGENCIA_ADT")+oMdlVld:GetModel("SE1MASTER"):GetValue("SE1ADT","CONTA_ADT"))

Return lRet

Static Function cancel(oModel)

SmGrvNextCode(.F.)

return .T.