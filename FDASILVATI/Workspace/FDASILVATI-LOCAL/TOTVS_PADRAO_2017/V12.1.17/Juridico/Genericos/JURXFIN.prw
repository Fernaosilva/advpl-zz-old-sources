#INCLUDE 'protheus.ch'
#INCLUDE "FWMVCDef.ch"
#INCLUDE "JURXFIN.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JurListCon()
Retorna a lista de opções dos tipos de contas para o dicionário.

@author Bruno Ritter
@since 26/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurListCon()
Local oTpConta := JURTPCONTA():New()
Local cRet     := oTpConta:GetListDic()

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurValSED()
Valida o campo e volta o valor padrão dos campos relacionados na função.
Valida se existe apenas uma natureza do tipo "5-Despesa de Cliente",
"6-Transitória de Pós pagamentos" ou "7-Transitória de pagamentos".

@author Bruno Ritter
@since 26/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurValSED()
Local aArea      := Getarea()
Local oTpConta   := JURTPCONTA():New()
Local lRet       := .T.
Local cCampo     := ReadVar()
Local cVlCampo   := &cCampo
Local cQuery     := ""
Local cQryRes    := ""
Local cCodigo    := ""
Local cDescTpCt  := ""
Local cMoeNac    := SuperGetMv('MV_JMOENAC',,'01')

If "ED_CCJURI" $ cCampo

	lRet := Vazio() .Or. Pertence("1234567")

	If lRet .And. cVlCampo $ ("5|6|7")
		cQuery :=  "SELECT COUNT(SED.R_E_C_N_O_) RECNO, SED.ED_CODIGO "
		cQuery +=   " FROM "+RetSqlName("SED")+" SED "
		cQuery +=  " WHERE SED.D_E_L_E_T_ = ' ' "
		cQuery +=    " AND SED.ED_FILIAL = '"+ xFilial("SED")+ "'"
		cQuery +=    " AND SED.ED_CCJURI = '"+ cVlCampo +"'"
		cQuery +=    " GROUP BY SED.ED_CODIGO"

		cQryRes := GetNextAlias()
		cQuery  := ChangeQuery(cQuery)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQryRes,.T.,.T.)

		lRet     := ((cQryRes)->RECNO == 0)
		cCodigo  := (cQryRes)->ED_CODIGO

		(cQryRes)->( dbcloseArea() )
	Else
		lRet := .T.
	EndIf

	If !lRet
		JurMsgErro(I18N(STR0004,{cCodigo,JurInfBox('ED_CCJURI', cVlCampo)}) ,, I18N(STR0005,{cCodigo}))
		//#"Natureza '#1' já está cadastrada com centro de custo '#2'." ##"Altere o centro custo na natureza '#1' ou informe outro centro de custo."
	EndIf

ElseIf "ED_CFJUR" $ cCampo

	If M->ED_TPCOJR <> "1" .And. M->ED_CFJUR == "1"
		lRet := .F.
		cDescTpCt := oTpConta:GetNmConta("1")
		JurMsgErro(STR0018,,I18N(STR0019,{AllTrim(RetTitle('ED_CFJUR')),cDescTpCt})) // "O campo foi alterado de forma indevida." -- "O '#1' só pode ser utilizado com naturezas do tipo conta '#2'."
	EndIf

	If lRet
		If M->ED_CFJUR <> "2" .And. M->ED_CCJURI == "6"
			lRet := .F.
			JurMsgErro(STR0018,,I18N(STR0022,{AllTrim(RetTitle('ED_CFJUR')), AllTrim(RetTitle('ED_CCJURI'))})) // "O campo foi alterado de forma indevida." -- "O '#1' não pode ser alterado quando o '#2' estiver com este conteúdo."
		EndIf
	EndIf

ElseIf "ED_BANCJUR" $ cCampo

	If M->ED_BANCJUR <> "2" .And. M->ED_CCJURI == "6"
		lRet := .F.
		JurMsgErro(STR0018,,I18N(STR0022,{AllTrim(RetTitle('ED_BANCJUR')), AllTrim(RetTitle('ED_CCJURI'))})) // "O campo foi alterado de forma indevida." -- "O '#1' não pode ser alterado quando o '#2' estiver com este conteúdo."
	EndIf

	If M->ED_BANCJUR == "1" .And. M->ED_TPCOJR <> "1"
		lRet := .F.
		JurMsgErro(STR0018,,I18N(STR0022,{AllTrim(RetTitle('ED_BANCJUR')), AllTrim(RetTitle('ED_TPCOJR'))})) // "O campo foi alterado de forma indevida." -- "O '#1' não pode ser alterado quando o '#2' estiver com este conteúdo."
	EndIf

ElseIf "ED_CPJUR" $ cCampo

	If M->ED_CPJUR <> "1" .And. M->ED_CCJURI == "6"
		lRet := .F.
		JurMsgErro(STR0018,,I18N(STR0022,{AllTrim(RetTitle('ED_CPJUR')), AllTrim(RetTitle('ED_CCJURI'))})) // "O campo foi alterado de forma indevida." -- "O '#1' não pode ser alterado quando o '#2' estiver com este conteúdo."
	EndIf

ElseIf "ED_CRJUR" $ cCampo

	If M->ED_CRJUR <> "2" .And. M->ED_CCJURI == "6"
		lRet := .F.
		JurMsgErro(STR0018,,I18N(STR0022,{AllTrim(RetTitle('ED_CRJUR')), AllTrim(RetTitle('ED_CCJURI'))})) // "O campo foi alterado de forma indevida." -- "O '#1' não pode ser alterado quando o '#2' estiver com este conteúdo."
	EndIf

ElseIf "ED_CMOEJUR" $ cCampo

	lRet := (ExistCpo('CTO', M-> ED_CMOEJUR, 1) .AND. (JAVLDCAMPO('SEDMASTER', 'ED_CMOEJUR', 'CTO', 'CTO_BLOQ', '2' )))

	If lRet .And. M->ED_CMOEJUR <> cMoeNac .And. M->ED_CCJURI == "6"
		lRet := .F.
		JurMsgErro(STR0018,,I18N(STR0022,{AllTrim(RetTitle('ED_CMOEJUR')), AllTrim(RetTitle('ED_CCJURI'))})) // "O campo foi alterado de forma indevida." -- "O '#1' não pode ser alterado quando o '#2' estiver com este conteúdo."
	EndIf

ElseIf "ED_TPCOJR" $ cCampo

	If M->ED_TPCOJR <> "1"
		If M->ED_CCJURI == "6"
			lRet := .F.
			JurMsgErro(STR0018,,I18N(STR0022,{AllTrim(RetTitle('ED_TPCOJR')), AllTrim(RetTitle('ED_CCJURI'))})) // "O campo foi alterado de forma indevida." -- "O '#1' não pode ser alterado quando o '#2' estiver com este conteúdo."
		ElseIf M->ED_BANCJUR == "1"
			lRet := .F.
			JurMsgErro(STR0018,,I18N(STR0022,{AllTrim(RetTitle('ED_TPCOJR')), AllTrim(RetTitle('ED_BANCJUR'))})) // "O campo foi alterado de forma indevida." -- "O '#1' não pode ser alterado quando o '#2' estiver com este conteúdo."
		EndIf
	EndIf

EndIf

Restarea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurWhenSED(cCampo)
Valida o When dos campos da pasta do júridico na SED

@Param  cCampo   Nome do campo da condição When

@author Bruno Ritter
@since 26/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurWhenSED(cCampo)
Local lRet       := SuperGetMV("MV_JURXFIN",,.F.) //Habilita a integracao entre os modulos SIGAFIN - Financeiro e SIGAPFS - Juridico
Local oTpConta   := Nil

Default cCampo   := ""

If lRet .And. !Empty(cCampo)
	Do Case
	Case cCampo == "ED_CCJURI"
		lRet := M->ED_BANCJUR == "2"

	Case cCampo == "ED_RATJUR"
		lRet := M->ED_CCJURI=='4' .And. M->ED_BANCJUR == "2"

	Case cCampo $ "ED_CBANCO|ED_CAGENC|ED_CCONTA"
		If altera
			//verifica se existe lançamento, se existir nao pode ser alterado.
			lRet := JExitLanc()
			If lRet
				lRet := M->ED_BANCJUR == "1"
			EndIf	
		Else	
			lRet := M->ED_BANCJUR == "1"
		Endif


	Case cCampo == "ED_TPCOJR"
		If altera
			//verifica se existe lançamento, se existir nao pode ser alterado.
			lRet := JExitLanc()
		EndIf

	Case cCampo == "ED_CMOEJUR"
		If altera
			//verifica se existe lançamento, se existir nao pode ser alterado.
			lRet := JExitLanc()
		EndIf

	Case cCampo == "ED_BANCJUR"
		If altera
			//verifica se existe lançamento, se existir nao pode ser alterado.
			lRet := JExitLanc()
		EndIf
		
	Otherwise
		lRet := .F.
	EndCase
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURRAT()
Verifica se o rateio jurídico é válido

@author Abner Fogaça de Oliveira
@since 28/07/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURRAT()
Local lRet     := .F.
Local aArea    := Getarea()

OH6->(DbsetOrder(1)) //OH6_FILIAL+OH6_CODIGO

If OH6->(Dbseek(xFilial('OH6')+M->ED_RATJUR))
	If OH6->OH6_ATIVO == '1'
		lRet := .T.
	Else
		lRet := .F.
		JurMsgErro(STR0001,,STR0002) //#Código do rateio selecionado encontra-se inativo ##Informe um código de rateio válido
	EndIf
Else
	lRet := .F.
	JurMsgErro(STR0003,,STR0002) //#Código do rateio não encontrado ##Informe um código de rateio válido
EndIf

Restarea(aArea)

Return lRet

//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} JVldFin010
Função chamada no pós valid do Model da FINA010(Natureza) para validações referente a integração SIGAFIN x SIGAPFS

@author Jorge Luis Branco Martins Junior
@version 12.1.17
@since 23/08/17

@param oModel Modelo de Dados de Natureza (SED)

@return lRet
/*/
//-------------------------------------------------------------------------------------------------------------
Function JVldFin010(oModel)
Local lRet      := .T.
Local oModelSED := oModel:GetModel("SEDMASTER")

If SED->(ColumnPos("ED_CMOEJUR")) > 0 .And.; // Proteção
		SED->(ColumnPos("ED_TPCOJR")) > 0 .And.;
		SED->(ColumnPos("ED_BANCJUR")) > 0 .And.;
		SED->(ColumnPos("ED_CBANCO")) > 0 .And.;
		SED->(ColumnPos("ED_CCONTA")) > 0 .And.;
		SED->(ColumnPos("ED_CAGENC")) > 0

	If (oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR) // Inclusão ou Alteração
		lRet := JF010PrCpo(oModelSED) // Validações de preenchimento de campos

		lRet := lRet .And. JF010VldMd(oModelSED) // Validações a moeda da Natureza x Banco

		lRet := lRet .And. JVldNatBan(oModelSED) // Validações para Natureza do tipo Banco/Caixa
	EndIf

EndIf

Return lRet

//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} JF010PrCpo
Validações de preenchimento de campos

@author Jorge Luis Branco Martins Junior
@version 12.1.17
@since 11/08/17

@param oModel Modelo de Dados

@return lRet
/*/
//-------------------------------------------------------------------------------------------------------------
Static Function JF010PrCpo(oModelSED)
Local cProblema := ""
Local cSolucao  := ""
Local cCampos   := ""
Local oTpConta  := Nil
Local lRet      := .T.

	If !Empty(oModelSED:GetValue('ED_CMOEJUR')) .And. Empty(oModelSED:GetValue('ED_TPCOJR'))

		cProblema := I18N(STR0017, {AllTrim(RetTitle('ED_TPCOJR'))}) // "O campo '#1' não foi preenchido."
		cSolucao  := I18N(STR0016, {AllTrim(RetTitle('ED_CMOEJUR'))}) // "Quando o campo '#1' estiver preenchido é obrigatório preencher o campo citado acima."

		lRet := .F.
		JurMsgErro(cProblema,,cSolucao)
	EndIf

	If lRet .And. oModelSED:GetValue('ED_BANCJUR') == '1' .And. ;
		( Empty(oModelSED:GetValue('ED_CBANCO')) .Or. ;
		Empty(oModelSED:GetValue('ED_CAGENC')) .Or. ;
		Empty(oModelSED:GetValue('ED_CCONTA')) )

		cCampos   := AllTrim(RetTitle('ED_CBANCO')) + ", " + ;
					AllTrim(RetTitle('ED_CAGENC')) + ", " + ;
					AllTrim(RetTitle('ED_CCONTA'))

		cProblema := I18N(STR0006, {cCampos}) // "Ao menos um dos seguintes campos não foi preenchido: #1."
		cSolucao  := I18N(STR0007, {AllTrim(RetTitle('ED_BANCJUR'))}) //"Para o '#1' igual a 1-Sim é obrigatório preencher os campos citados acima."

		lRet := .F.
		JurMsgErro(cProblema,,cSolucao)

	EndIf

Return lRet

//-------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} JF010VldMd
Validações a moeda do banco quando ele for preenchido.

@author Bruno Ritter
@since 06/11/2017

@param oModel Modelo de Dados

@return lRet
/*/
//-------------------------------------------------------------------------------------------------------------
Static Function JF010VldMd(oModelSED)
Local lRet       := .T.
Local nMoedaBanc := 0
Local cBanco     := ""
Local cAgencia   := ""
Local cConta     := ""

	If oModelSED:GetValue('ED_BANCJUR') == '1'
		cBanco     := oModelSED:GetValue('ED_CBANCO')
		cAgencia   := oModelSED:GetValue('ED_CAGENC')
		cConta     := oModelSED:GetValue('ED_CCONTA')
		nMoedaBanc := JurGetDados("SA6", 1, xFilial("SA6")+ cBanco + cAgencia + cConta, "A6_MOEDA")

		If nMoedaBanc != Val(oModelSED:GetValue('ED_CMOEJUR'))
			lRet := .F.
			JurMsgErro(STR0038,,STR0039) //"A moeda da natureza está diferente da moeda banco",,"Verifique o cadastro Banco."
		EndIf

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JVldNatBan(oModelSED)
Função verificar se o Banco já esta sendo usado em outra natureza.

@author Luciano Pereira dos Santos
@since 02/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JVldNatBan(oModelSED)
Local lRet       := .T.
Local cNatureza  := ""
Local cNatExist  := ""
Local cQuery     := ""
Local cQueryRes  := ""
Local cBanco     := ""
Local cAgencia   := ""
Local cConta     := ""

If oModelSED:GetValue('ED_BANCJUR') == '1'

	cBanco    := oModelSED:GetValue('ED_CBANCO')
	cAgencia  := oModelSED:GetValue('ED_CAGENC')
	cConta    := oModelSED:GetValue('ED_CCONTA')
	cNatExist := oModelSED:GetValue('ED_CODIGO')
	cQueryRes := GetNextAlias()

	cQuery += " SELECT SED.ED_CODIGO " + CRLF
	cQuery += " FROM " + RetSqlName("SED") + " SED " + CRLF
	cQuery += " WHERE SED.ED_FILIAL = '" + xFilial("SED") + "' " + CRLF
	cQuery +=        " AND SED.ED_BANCJUR = '1' " + CRLF
	cQuery +=        " AND SED.ED_CBANCO = '"+cBanco+"' " + CRLF
	cQuery +=        " AND SED.ED_CAGENC = '"+cAgencia+"' " + CRLF
	cQuery +=        " AND SED.ED_CCONTA = '"+cConta+"' " + CRLF
	cQuery +=        " AND SED.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQueryRes, .T., .F. )

	If !(cQueryRes)->(EOF())
		cNatureza := (cQueryRes)->ED_CODIGO
	EndIf

	(cQueryRes)->(DbCloseArea())

	If !Empty(cNatureza) .And. cNatureza != cNatExist
		JurMsgErro(I18N(STR0042,{cNatureza}),,STR0043) //#"A natureza '#1' já utiliza o mesmo banco, agência e conta informado." ##"Utilize outro o banco, agência e conta para essa natureza."
		lRet := .F.
	EndIf

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurValNat
Função para validar a natureza

@param cCampo       Campo do modelo referente ao código da natureaza (ED_CODIGO).
@param cValid       Ativa a validação adicional : 1- Contas a pagar; 2- Contas a receber.
@param cValor       Valor do campo referente ao código da natureaza (ED_CODIGO), usado
                    em validações onde não existe modelo (tela criada manualmente).
@param lVldCCJuri   Ativa validação de centro de custo especiais (ED_CCJURI) : 
                    5- Despesa de Cliente; 6- Transitória pós-pagamento.
@param cValAddCCJ   Passar os centro de custo Jurídicos para serem validados
                    Ex: "4|3", os centro de custo 4-Rateio e 3-Profissional não poderam ser usados

@author bruno.ritter
@since 23/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurValNat(cCampo, cValid, cValor, lVldCCJuri, cValAddCCJ)
Local lRet       := .T.
Local cTitle     := ""
Local aRetDados  := {}
Local cNatureza  := ""
Local cBxTPosPag := ""

Default cCampo      := ''
Default cValid      := ''
Default cValor      := ''
Default lVldCCJuri  := .F.
Default cValAddCCJ  := ''

If lVldCCJuri
	cValAddCCJ += "|5|6" //5-Despesa de Cliente; 6-Transitória pós-pagamento.
EndIf

If Empty(cValor) .And. !Empty(cCampo)
	cNatureza := FwFldGet(cCampo)
Else
	cNatureza := cValor
EndIf

aRetDados :=JurGetDados("SED", 1, xFilial("SED")+cNatureza, {"ED_CODIGO", "ED_TIPO", "ED_CMOEJUR", "ED_MSBLQL", "ED_CPJUR", "ED_CRJUR", "ED_CCJURI"})
If Empty(aRetDados)
	JurMsgErro(STR0008,,STR0009) //"Natureza não encontrada" //"Selecione uma Natureza valida"
	lRet := .F.

ElseIf Len(aRetDados) < 2 .OR. aRetDados[2] != "2"
	JurMsgErro(STR0010,,STR0011) //"Não é permitido a utilização de Natureza sintética" //"Selecione uma Natureza analítica"
	lRet := .F.

ElseIf Len(aRetDados) < 3 .OR. Empty(aRetDados[3])
	cTitle := RetTitle("ED_CMOEJUR")
	JurMsgErro(I18N(STR0012,{cTitle}),, I18N(STR0013,{cTitle})) //"Não é permitido a utilização de Naturezas com o campo '#1' vazio" //"Selecione uma Natureza com campo '#1' preenchido"
	lRet := .F.

ElseIf Len(aRetDados) < 4 .OR. aRetDados[4] != "2"
	JurMsgErro(STR0014,,STR0015) //"Não é permitido a utilização de Natureza bloqueada" // "Selecione uma Natureza ativa"
	lRet := .F.

ElseIf cValid == '1'
	If Len(aRetDados) < 5 .OR. aRetDados[5] != "1"
		JurMsgErro(I18N(STR0023, {cNatureza}),,STR0024) //"A natureza '#1' não é uma natureza de contas a pagar." // "Selecione uma natureza de contas a pagar."
		lRet := .F.
	EndIf

ElseIf cValid == '2'
	If Len(aRetDados) < 6 .OR. aRetDados[6] != "1"
		JurMsgErro(I18N(STR0025, {cNatureza}),,STR0026) //"A natureza '#1' não é uma natureza de contas a receber." // "Selecione uma natureza de contas a receber."
		lRet := .F.
	EndIf

ElseIf !Empty(cValAddCCJ)
	If Len(aRetDados) < 7 .OR. aRetDados[7] $ cValAddCCJ
		cTitle     := AllTrim(RetTitle('ED_CCJURI'))
		cBxTPosPag := JurInfBox('ED_CCJURI', aRetDados[7], '3')
		JurMsgErro(I18n(STR0040,{cTitle, cBxTPosPag}),, STR0041) //"Não é possível utilizar uma natureza com o campo '#1' igual a '#2'." // "Informe uma natureza válida"			 
		lRet := .F.
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurDocVinc
Função para chamada dos Docs Vinculados relacionados a Fatura do Título
a Receber.
Chamada pelo menu da FINA040 - Contas a Receber.

OBS: Preenchimento do E1_JURFAT, que contém o Escritório e Cód da Fatura:
cFatJur := xFilial( 'NXA' ) + '-' + NXA->NXA_CESCR + '-' + NXA->NXA_COD + '-' + cFilAnt

@author Cristina Cintra
@since 13/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurDocVinc()
Local cJurFat := Strtran(SE1->E1_JURFAT,"-","")
Local nTamFil := TamSX3("NXA_FILIAL")[1]
Local nTamEsc := TamSX3("NXA_CESCR")[1]
Local nTamFat := TamSX3("NXA_COD")[1]
Local cEscrit := Substr(cJurFat, nTamFil+1, nTamEsc)
Local cFatura := Substr(cJurFat, nTamFil+nTamEsc+1, nTamFat)

If (AllTrim(SE1->E1_ORIGEM)) == "JURA203" .And. !Empty(cJurFat)
	J204PDF(.T.,cEscrit, cFatura)
Else
	MsgInfo(STR0021, STR0020) // "A demonstração de Documentos Relacionados só está disponível nos títulos a receber das faturas geradas pelo SIGAPFS." "Atenção!"
EndIf

Return Nil



//-------------------------------------------------------------------
/*/{Protheus.doc} JurSalNat(cNatureza, cFilOrig)
Rotina para retornar o saldo da natureza.

@Param  cNatureza Código da natureza
@Param  cFilOrig  Código da filial de origem (usar para natureza modelo
					compartilhado com o Lançamento

@Return nRet Saldo no valor da moeda da natureza.

@author Luciano Pereira dos Santos
@since 01/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSalNat(cNatureza, cFilOrig)
Local nRet       := 0
Local aArea      := GetArea()
Local aSED       := {}
Local cMoeda     := ''
Local cTpCont    := ''
Local cQuery     := ''
Local cQryRes    := ''

Default cFilOrig := xFilial('SED')

aSED := JurGetDados('SED', 1, FWxFilial("SED",cFilOrig) + cNatureza, {'ED_TPCOJR','ED_CMOEJUR'})

If Len(aSED) == 2
	cTpCont := aSED[1]
	cMoeda  := aSED[2]

	If cTpCont $ '1|7' //"1 - Banco/Caixa" ou "7 - C. C. Profissional"
		cQuery  := " SELECT "
		cQuery +=    " SUM( "
		cQuery +=        " CASE "
		cQuery +=            " WHEN FIW.FIW_CARTEI = 'R' THEN  FIW.FIW_VALOR "
		cQuery +=            " WHEN FIW.FIW_CARTEI = 'P' THEN - FIW.FIW_VALOR "
		cQuery +=        " ELSE 0 "
		cQuery +=     " END) FIW_VALOR "
		cQuery += " FROM " + RetSqlName('FIW') + " FIW "
		cQuery += " WHERE FIW.FIW_FILIAL = '"+ FWxFilial("FIW",cFilOrig) +"'"
		cQuery +=   " AND FIW.FIW_NATUR = '"+ cNatureza+ "'"
		cQuery +=   " AND FIW.FIW_MOEDA = '"+ cMoeda+ "'"
		cQuery +=   " AND FIW.FIW_TPSALD = '3'"
		cQuery +=   " AND FIW.D_E_L_E_T_ = ' '"

		cQuery  := ChangeQuery(cQuery, .F.)
		cQryRes := GetNextAlias()

		DbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery), cQryRes, .T., .F. )

		nRet := (cQryRes)->FIW_VALOR

		(cQryRes)->(DbCloseArea())
	EndIf

EndIf

RestArea(aArea)

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JIniValDes()
Rotina de inicializador padrão dos valores de saldo e total do
desdobramento no cabeçalho.

Usado nas telas de desdobramento e desdobramento pós pagto.

@param oModel    Modelo de dados de desdobramento/desd. pós pagto
@param cTab      Indica se é desdobramento ou desd. pós pagto
                 - OHF - Desdobramento (JURA246)
				 - OHG - Desdobramento pós pagto (JURA247)

@Return lRet  Indica se os campos de Valor do saldo/total do
              desdobramento foram atualizados

@author Jorge Martins
@since 05/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JIniValDes(oModel, cTab)
Local lRet       := .T.
Local oModDet    := oModel:GetModel(cTab + 'DETAIL')
Local cCpoValor  := IIf(cTab == "OHF", 'E2__VALOR', 'E2_VALOR')
Local nValTit    := oModel:GetValue('SE2MASTER', cCpoValor)
Local cFilSE2    := oModel:GetValue('SE2MASTER', 'E2_FILIAL')
Local cPrefixo   := oModel:GetValue('SE2MASTER', 'E2_PREFIXO')
Local cNum       := oModel:GetValue('SE2MASTER', 'E2_NUM')
Local cParcela   := oModel:GetValue('SE2MASTER', 'E2_PARCELA')
Local cTipo      := oModel:GetValue('SE2MASTER', 'E2_TIPO')
Local cFornece   := oModel:GetValue('SE2MASTER', 'E2_FORNECE')
Local cLoja      := oModel:GetValue('SE2MASTER', 'E2_LOJA')
Local nDecimal   := TamSx3('E2_VALOR')[2]
Local nConLin    := 0
Local nTotal     := 0
Local nSaldo     := 0
Local nValDesPos := 0

//Função executada ao inicar o modulo do SIGAPFS, mas como o desdobramento não é executado pelo SIGAPFS, se faz necessário executar essa função para atribuir valor para variável static de situações de pré-fatura.
JurSitLoad()

For nConLin := 1 To oModDet:GetQtdLine()
	nTotal += oModDet:GetValue( cTab + '_VALOR', nConLin)
Next nConLin

If cTab == "OHF"
	nSaldo := Round(nValTit - nTotal, nDecimal)
ElseIf cTab == "OHG"
	nValDesPos := JValDesPos(cFilSE2, cPrefixo, cNum, cParcela, cTipo, cFornece, cLoja)
	nSaldo := Round(nValDesPos - nTotal, nDecimal)
EndIf

IIF(lRet, lRet := oModel:LoadValue('SE2MASTER','E2__TOTDES', Round(nTotal, nDecimal )), )
IIF(lRet, lRet := oModel:LoadValue('SE2MASTER','E2__SLDDES', Round(nSaldo, nDecimal )), )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JAtuValDes()
Rotina para atualizar os campos de valores de saldo e total do
desdobramento no cabeçalho durante as alterações.

Usado nas telas de desdobramento e desdobramento pós pagto.

@param cTab          Indica se é desdobramento ou desd. pós pagto
                     - OHF - Desdobramento (JURA246)
				     - OHG - Desdobramento pós pagto (JURA247)
@param oModel       Modelo que está sendo usado (OHF ou OHG)
@param nLine         Linha que está posicionado o grid
@param cAction       Ação que foi executada no modelo (DELETE, SETVALUE)

@Return lRet  Indica se os campos de Valor do saldo/total do
              desdobramento foram atualizados

@author Jorge Martins
@since 06/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAtuValDes(cTab, oModel, nLine, cAction)
Local lRet       := .T.
Local nOpc       := 0
Local oModDet    := Nil
Local nValTit    := 0
Local cFilSE2    := ""
Local cPrefixo   := ""
Local cNum       := ""
Local cParcela   := ""
Local cTipo      := ""
Local cFornece   := ""
Local cLoja      := ""
Local nDecimal   := TamSx3('E2_VALOR')[2]
Local nTotal     := 0
Local nSaldo     := 0
Local nConLin    := 0
Local cCpoValor  := IIf(cTab == "OHF", 'E2__VALOR', 'E2_VALOR')

Default oModel   := FwModelActive()
Default nLine    := 0
Default cAction  := ""

nOpc       := oModel:GetOperation()
oModDet    := oModel:GetModel(cTab + 'DETAIL')
If nLine == 0
	nLine  := oModDet:GetLine()
EndIf
nValTit    := oModel:GetValue('SE2MASTER', cCpoValor)
cFilSE2    := oModel:GetValue('SE2MASTER', 'E2_FILIAL')
cPrefixo   := oModel:GetValue('SE2MASTER', 'E2_PREFIXO')
cNum       := oModel:GetValue('SE2MASTER', 'E2_NUM')
cParcela   := oModel:GetValue('SE2MASTER', 'E2_PARCELA')
cTipo      := oModel:GetValue('SE2MASTER', 'E2_TIPO')
cFornece   := oModel:GetValue('SE2MASTER', 'E2_FORNECE')
cLoja      := oModel:GetValue('SE2MASTER', 'E2_LOJA')

For nConLin := 1 To oModDet:GetQtdLine()
	If Empty(cAction) // Valid do campo de valor
		If !oModDet:IsDeleted(nConLin) .And. !Empty(oModDet:GetValue( cTab + '_CITEM',nConLin))
			nTotal += oModDet:GetValue( cTab + '_VALOR', nConLin)
		EndIf
	Else // Pré-Valid da linha do modelo
		If !Empty(oModDet:GetValue( cTab + '_CITEM',nConLin)) .And.;
		   ( (!(cAction == 'DELETE' .And. nConLin == nLine .And. !oModDet:IsDeleted(nConLin)) .And.;
		   !(nConLin != nLine .And. oModDet:IsDeleted(nConLin))) .Or. (cAction == 'SETVALUE' .And. !oModDet:IsDeleted(nConLin)) )

			nTotal += oModDet:GetValue( cTab + '_VALOR', nConLin)

		EndIf
	EndIf
Next nConLin

If nOpc == 3 .Or. nOpc == 4

	If cTab == "OHF"
		nSaldo := Round(nValTit - nTotal, nDecimal)
	ElseIf cTab == "OHG"
		nValDesPos := JValDesPos(cFilSE2, cPrefixo, cNum, cParcela, cTipo, cFornece, cLoja)
		nSaldo := Round(nValDesPos - nTotal, nDecimal)
	EndIf

	IIF(lRet, lRet := oModel:LoadValue('SE2MASTER','E2__TOTDES', Round(nTotal, nDecimal )), )
	IIF(lRet, lRet := oModel:LoadValue('SE2MASTER','E2__SLDDES', Round(nSaldo, nDecimal )), )

EndIf

oModDet:GoLine(nLine)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JValDesPos()
Rotina que indica a somatória dos valores de desdobramentos que
estão com a Natureza do tipo "Desdobramento Pós Pagamento"

Usado na tela de desdobramento pós pagto.

@param cFilSE2    Filial do título da SE2 (Contas a pagar)
@param cPrefixo   Prefixo do título
@param cNum       Número do título
@param cParcela   Parcela do título
@param cTipo      Tipo do título
@param cFornece   Fornecedor
@param cLoja      Loja do fornecedor

@Return nValor  Valor do saldo/total do desdobramento

@author Jorge Martins
@since 06/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JValDesPos(cFilSE2, cPrefixo, cNum, cParcela, cTipo, cFornece, cLoja)
Local nValor     := 0
Local cQuery     := ""
Local cChave     := cFilSE2 + "|" +  cPrefixo + "|" + cNum + "|" + cParcela + "|" + cTipo + "|" + cFornece + "|" + cLoja
Local cIdDoc     := FINGRVFK7("SE2", cChave) // IDDOC da FK7 para busca
Local cQueryRes  := GetNextAlias()

cQuery += " SELECT SUM(OHF.OHF_VALOR) VALOR " + CRLF
cQuery +=   " FROM " + RetSqlName("OHF") + " OHF " + CRLF
cQuery +=     " INNER JOIN " + RetSqlName("SED") + " SED " + CRLF
cQuery +=        " ON ( SED.ED_FILIAL = '" + xFilial("SED") + "' " + CRLF
cQuery +=        " AND  SED.ED_CODIGO = OHF_CNATUR " + CRLF
cQuery +=        " AND  SED.ED_CCJURI = '6' " + CRLF
cQuery +=        " AND  SED.D_E_L_E_T_ = ' ' ) " + CRLF

cQuery +=   " WHERE OHF.OHF_FILIAL = '" + cFilSE2 + "' " + CRLF
cQuery +=     " AND OHF_IDDOC = '" + cIdDoc + "'" + CRLF
cQuery +=     " AND OHF.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery, .F. )
DBUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cQueryRes, .T., .F. )

If !(cQueryRes)->(EOF())
	nValor := (cQueryRes)->VALOR
EndIf

(cQueryRes)->(DbCloseArea())

Return nValor


//-------------------------------------------------------------------
/*/{Protheus.doc} JVldBxPag(nRecno, lTodos, lShowMsg)
Rotina para centralizar as regras de validação de titulos no
contas a pagar quando a integração esta ativa MV_JURXFIN = .T.

@param nRecno     Recno  do título da SE2 (Contas a pagar)
@param lTodos     Se .T. indica se foi precionada a opção de selecionar todos os título
@param lPrimeiro  Quando encontrar o primeiro título que não atenda a validação e
					exibir a mensagem, retorna por referencia que não serão exibidas
					novas mensagens caso ocorram inconsistencias nos próximos títulos.

@Return lRet   .T. Se o título é valido para ser manipulado.

@author Luciano Pereira dos Santos
@since 09/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JVldBxPag(nRecno, lTodos, lPrimeiro)
Local lRet       := .T.
Local aArea      := GetArea()
Local cChave     := ''
Local cIdDoc     := ''
Local cSolucao   := ''
Local cProblema  := ''
Local cNatTrans  := AllTrim(JurBusNat("7")) // Natureza Transitória de Pagamento

Default lTodos    := .F.
Default lPrimeiro := .T.

//Garante o posicionamento no registro da SE2
SE2->(DbGoto(nRecno))
cChave := SE2->E2_FILIAL+'|'+SE2->E2_PREFIXO+'|'+SE2->E2_NUM+'|'+SE2->E2_PARCELA+'|'+SE2->E2_TIPO+'|'+SE2->E2_FORNECE+'|'+SE2->E2_LOJA
cIdDoc := FINGRVFK7("SE2", cChave)

//validação quanto a baixa de titulos com desdobremento completo
lRet := JurDesdobr(cIdDoc, SE2->E2_VALOR)

If !lRet .And. lPrimeiro
	If AllTrim(SE2->E2_NATUREZ) == cNatTrans // Natureza transitória de pagamento
		cProblema := Iif(lTodos ,STR0027, STR0029) //#"Existem título(s) com valor diferente do total desdobrado." ##"Não é possível realizar a operação em um título com valor desdobrado diferente do valor do título."
		cSolucao  := Iif(lTodos ,STR0028, STR0030) //"Corrija o valor desdobrado do(s) título(s) para realizar a operação." ##"Corrija o valor desdobrado para realizar a operação."
	
	Else // Natureza definida
		cProblema := Iif(lTodos ,STR0046, STR0048) //"Há título(s) sem as informações de centro de custo jurídico."      # "Não é possível realizar a operação em um título sem as informações de centro de custo jurídico."
		cSolucao  := Iif(lTodos ,STR0047, STR0049) //"Preencha as informações no(s) título(s) para realizar a operação." # "Preencha as informações no título para realizar a operação." 

	EndIf

	JurMsgErro(cProblema,'JurDesdobr' ,cSolucao)
	lPrimeiro := .F.
EndIf

RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurDesdobr(cIdDoc, nValorTit)
Rotina pra verificar se o título foi totalmente desdobrado.

@param cIdDoc     Codigo de identificação do titulo da SE2 (Contas a pagar)
@param nValorTit  Valor do Titulo da SE2 (Contas a pagar)

@Return lRet   .T. Se o titulo foi totalmente desdobrado.

@author Luciano Pereira dos Santos
@since 06/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurDesdobr(cIdDoc, nValorTit)
Local lRet       := .T.
Local aAreaOHF   := OHF->(GetArea())
Local nTotDesdob := 0
Local cFilOHF    := xFilial("OHF")

OHF->(DbSetOrder(1)) //OHF_FILIAL + OHF_IDDOC + OHF_CITEM
If OHF->(DbSeek(cFilOHF + cIdDoc))
	While !OHF->(EOF()) .And. OHF->OHF_FILIAL + OHF->OHF_IDDOC == cFilOHF + cIdDoc
		nTotDesdob += OHF->OHF_VALOR
 		OHF->(DbSkip())
	EndDo
	If (nTotDesdob != nValorTit)
		lRet := .F.
	EndIf
Else
	lRet := .F.
EndIf

RestArea(aAreaOHF)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIncMov(oModel, cNatureza, cTpNatur)
Função para incluir uma movimentação bancária.

@param cNatureza  - Codigo de Natureza
@param cTpNatur   - O=Natureza de Origem, D=Naturaza de destino
@param cCodLanc   - Código do lanaçamento que originou a movimentação bancária
@param cNatMoeda  - a moeda que será usada para gerar a movimentação
@param nValorLanc - valor da movimentação referente a moeda informada em 'cNatMoeda'
@param dDataLanc  - Data da movimentação bancária.

@Return Nil

@author Luciano.pereira
@since 26/07/2017
/*/
//-------------------------------------------------------------------

Function JurIncMov(cNatureza, cTpNatur, cCodLanc, cNatMoeda, nValorLanc, dDataLanc, nTaxa)
Local aFina100   := {}
Local nOpc       := 0
Local oTpConta   := JURTPCONTA():New()
Local cMoedaSM2  := ""
Local cRetNat    := ""
Local cNatBanco  := ""
Local cNatAgenc  := ""
Local cNatConta  := ""
Local cNatBancJr := ""
Local cTpContJr  := ""

Default nTaxa    := GetCotacD(cNatMoeda, dDataLanc)
Private lMsErroAuto := .F.

	cRetNat := JurGetDados("SED", 1, xFilial("SED")+cNatureza, {"ED_BANCJUR", "ED_CBANCO", "ED_CAGENC", "ED_CCONTA", "ED_TPCOJR"})
	cNatBancJr  := cRetNat[1]
	cNatBanco   := cRetNat[2]
	cNatAgenc   := cRetNat[3]
	cNatConta   := cRetNat[4]
	cTpContJr   := cRetNat[5]

	If cNatBancJr == "1"
		cMoedaSM2  := "M"+Iif(cNatMoeda < "10", Right(cNatMoeda,1),cNatMoeda) //Remove o zero a esquerda

		If oTpConta:GetRecPag(cTpContJr, cTpNatur) == 'P'
			nOpc := 3
		ElseIf oTpConta:GetRecPag(cTpContJr, cTpNatur) == 'R'
			nOpc := 4
		EndIf

		aFina100 := { {"E5_DATA"        ,dDataLanc               , Nil},;
						{"E5_MOEDA"     ,cMoedaSM2               , Nil},;
						{"E5_VALOR"     ,nValorLanc              , Nil},;
						{"E5_NATUREZ"   ,cNatureza               , Nil},;
						{"E5_BANCO"     ,cNatBanco               , Nil},;
						{"E5_AGENCIA"   ,cNatAgenc               , Nil},;
						{"E5_CONTA"     ,cNatConta               , Nil},;
						{"E5_DOCUMEN"   ,cCodLanc                , Nil},;
						{"E5_TXMOEDA"   ,nTaxa                   , Nil},;
						{"E5_HISTOR"    ,STR0037+" - "+cCodLanc  , Nil}} //"Lanc entre naturezas"

		aFina100 := FWVetByDic(aFina100,"SE5",.F.,1)
		MsExecAuto({|x,y,z| FINA100(x,y,z)},0,aFina100, nOpc)
		If lMsErroAuto
			MostraErro()
		EndIf
	EndIf

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} JurExcMov(cCodLanc)
Rotina de exclusão na alteração

@param cCodLanc   - Codigo do lançamento
@param cOrigem    - Fonte de Origem (ex: JURA241)
@param cExcNatExp - Código da natureza para ser excluída (Se Vazio, exclui todas o código e fonte do lançamento)

@Return Nil 

@author Luciano.pereira
@since 26/07/2017
/*/
//-------------------------------------------------------------------

Function JurExcMov(cCodLanc, cOrigem, cExcNatExp)
Local aAreaSE5  := SE5->(GetArea())
Local cTmpSE5   := GetNextAlias()
Local cQrySE5   := ""
Local aFina100  := {}

Default cExcNatExp := ""
Private lMsErroAuto := .F.

cQrySE5 := " SELECT R_E_C_N_O_ FROM " + RetSqlName("SE5")
cQrySE5 += " WHERE D_E_L_E_T_ = ' ' "
cQrySE5 +=   " AND E5_FILIAL  = '" + xFilial("SE5") + "' "
cQrySE5 +=   " AND E5_DOCUMEN = '" + cCodLanc + "' "
cQrySE5 +=   " AND E5_ORIGEM  = '" + cOrigem + "' "
cQrySE5 +=   " AND E5_SITUACA NOT IN ('C','X','E') "
If !Empty(cExcNatExp)
	cQrySE5 += " AND E5_NATUREZ  = '" + cExcNatExp + "' "
EndIf
cQrySE5 := ChangeQuery(cQrySE5)

DbUseArea(.T., "TOPCONN", TCGenQry(,,cQrySE5), cTmpSE5, .T., .T.)
SE5->(DbSetOrder(21)) // E5_FILIAL+E5_IDORIG+E5_TIPODOC

While  (cTmpSE5)->( ! Eof() )
	SE5->(DbGoTo( (cTmpSE5)->R_E_C_N_O_ ))
	aFina100 := { {"E5_FILIAL"	,SE5->E5_FILIAL	,Nil},;
				  {"E5_IDORIG"	,SE5->E5_IDORIG	,Nil},;
				  {"E5_TIPODOC"	,SE5->E5_TIPODOC,Nil},;
				  {"INDEX"		,21				,Nil} }
	MsExecAuto({|x,y,z| FINA100(x,y,z)},0,aFina100,5)
	If lMsErroAuto
		MostraErro()
	EndIf
	(cTmpSE5)->(DbSkip())
End

(cTmpSE5)->(DbCloseArea())
RestArea(aAreaSE5)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JurBusNat
Função para buscar natureza financeira conforme o centro de custo infomado.

@Param cTipoNat   Centro de Custo Jurídico para busca da natureza relacionada a ele.
@Param cBanco     Banco para busca da natureza relacionada a ele.
@Param cAgenc     Agência para busca da natureza relacionada a ele.
@Param cConta     Conta para busca da natureza relacionada a ele.

@Return cNatureza Natureza relacionada ao Centro de Custo ou ao Banco informados.

@author bruno.ritter
@since 19/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurBusNat(cTipoNat, cBanco, cAgenc, cConta)
Local cNatureza  := ""
Local cQuery     := ""
Local cQueryRes  := GetNextAlias()

Default cTipoNat := ""
Default cBanco   := ""
Default cAgenc   := ""
Default cConta   := ""

	cQuery += " SELECT SED.ED_CODIGO " + CRLF
	cQuery += " FROM " + RetSqlName("SED") + " SED " + CRLF
	cQuery += " WHERE  SED.ED_FILIAL = '" + xFilial("SED") + "' " + CRLF
	If !Empty(cTipoNat)
		cQuery +=    " AND  SED.ED_CCJURI = '" + cTipoNat + "' " + CRLF
	Else
		cQuery +=    " AND  SED.ED_CBANCO = '" + cBanco + "' " + CRLF
		cQuery +=    " AND  SED.ED_CAGENC = '" + cAgenc + "' " + CRLF
		cQuery +=    " AND  SED.ED_CCONTA = '" + cConta + "' " + CRLF
	EndIf
	cQuery +=        " AND  SED.D_E_L_E_T_ = ' '  "

	cQuery := ChangeQuery(cQuery, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQueryRes, .T., .F. )
	
	If !(cQueryRes)->(EOF())
		cNatureza := (cQueryRes)->ED_CODIGO
	EndIf

	(cQueryRes)->(DbCloseArea())

Return cNatureza

//-------------------------------------------------------------------
/*/{Protheus.doc} JURSLDOHB
Função executar a função AtuSldNat() conforme os parâmetros gerados pelo método BeforeTTS da classe JA241CM

@param oSelf => Objeto de controle do processo
@param nInc  => Incremento do processamento

@author Abner Fogaça de Oliveira
@since 08/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSLDOHB(oSelf, nInc)
Local aArea      := GetArea()
Local aRet       := {}
Local cQuery     := ''
Local cQryRes    := ''
Local nOper      := 3
Local lEstorno   := .F.
Local lAtuO      := .F.
Local lAtuD      := .F.
Local cTpContO   := ''
Local cTpContD   := ''
Local cMoedaNac  := SuperGetMv('MV_JMOENAC',,'01')
Local cNatO      := ''
Local cNatD      := ''
Local aPNatO     := {}
Local aPNatD     := {}

Default oSelf := NIL

If oSelf <> nil
	oSelf:SetRegua2(0)
EndIf

cQuery := " SELECT 'O' TIPO, SED.ED_TPCOJR, SED.ED_CMOEJUR, OHB.OHB_NATORI NATUREZA, OHB.OHB_CMOELC, "+CRLF
cQuery +=          " OHB.OHB_VALOR, OHB.OHB_DTLANC, OHB.OHB_VALORC, OHB.R_E_C_N_O_ RECNO "+CRLF
cQuery +=   " FROM " + RetSqlName("OHB") + " OHB "+CRLF
cQuery +=  " INNER JOIN " + RetSqlName("SED") + " SED "+CRLF
cQuery +=     " ON OHB.OHB_FILORI = SED.ED_FILIAL "+CRLF
cQuery +=    " AND SED.ED_FILIAL  = '" + xFilial("SED") + "' "+CRLF
cQuery +=    " AND SED.ED_BANCJUR = 2 "+CRLF
cQuery +=    " AND OHB.OHB_NATORI = SED.ED_CODIGO "+CRLF
cQuery +=  " WHERE OHB.OHB_DTLANC >= '" + DTOS(mv_par04) +"' "+CRLF
cQuery +=    " AND OHB.OHB_DTLANC <= '" + DTOS(mv_par05) +"' "+CRLF
cQuery +=    " AND OHB.OHB_NATORI >= '" + mv_par06 +"' "+CRLF
cQuery +=    " AND OHB.OHB_NATORI <= '" + mv_par07 +"' "+CRLF
cQuery +=    " AND OHB.OHB_ORIGEM = '5' "+CRLF
cQuery +=    " AND OHB.D_E_L_E_T_ = ' ' "+CRLF
cQuery +=    " AND SED.D_E_L_E_T_ = ' ' "+CRLF

cQuery +=   " UNION ALL "+CRLF

cQuery += " SELECT 'D' TIPO, SED.ED_TPCOJR, SED.ED_CMOEJUR, OHB.OHB_NATDES NATUREZA, OHB.OHB_CMOELC, "+CRLF
cQuery +=          " OHB.OHB_VALOR, OHB.OHB_DTLANC, OHB.OHB_VALORC, OHB.R_E_C_N_O_ RECNO "+CRLF
cQuery +=   " FROM " + RetSqlName("OHB") + " OHB "+CRLF
cQuery +=  " INNER JOIN " + RetSqlName("SED") + " SED "+CRLF
cQuery +=     " ON OHB.OHB_FILORI = SED.ED_FILIAL "+CRLF
cQuery +=    " AND SED.ED_FILIAL  = '" + xFilial("SED") + "' "+CRLF
cQuery +=    " AND SED.ED_BANCJUR = 2 "+CRLF
cQuery +=    " AND OHB.OHB_NATDES = SED.ED_CODIGO "+CRLF
cQuery +=  " WHERE OHB.OHB_DTLANC >= '" + DTOS(mv_par04) +"' "+CRLF
cQuery +=    " AND OHB.OHB_DTLANC <= '" + DTOS(mv_par05) +"' "+CRLF
cQuery +=    " AND OHB.OHB_NATDES >= '" + mv_par06 +"' "+CRLF
cQuery +=    " AND OHB.OHB_NATDES <= '" + mv_par07 +"' "+CRLF
cQuery +=    " AND OHB.OHB_ORIGEM = '5' "+CRLF
cQuery +=    " AND OHB.D_E_L_E_T_ = ' ' "+CRLF
cQuery +=    " AND SED.D_E_L_E_T_ = ' ' "+CRLF

cQuery := ChangeQuery(cQuery, .F.)
cQryRes := GetNextAlias()
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery), cQryRes, .T., .F. )

While !(cQryRes)->(EOF())

	If oSelf <> nil
		oSelf:IncRegua2(STR0033) //"Atualizando saldos dos lançamentos das naturezas jurídicas..."
	EndIf

	lAtuO    := Iif((cQryRes)->TIPO=='O', .T., .F.)
	lAtuD    := Iif((cQryRes)->TIPO=='D', .T., .F.)

	If lAtuO
		cTpContO   := (cQryRes)->ED_TPCOJR
		cMoedaO    := (cQryRes)->ED_CMOEJUR
		cNatO      := (cQryRes)->NATUREZA
		cTpContD   := ''
		cMoedaD    := ''
		cNaturezaD := ''

	Elseif lAtuD
		cTpContD   := (cQryRes)->ED_TPCOJR
		cMoedaD    := (cQryRes)->ED_CMOEJUR
		cNatD      := (cQryRes)->NATUREZA
		cTpContO   := ''
		cMoedaO    := ''
		cNaturezaO := ''
	EndIf

	cMoedaLanc     := (cQryRes)->OHB_CMOELC
	nValorLanc     := (cQryRes)->OHB_VALOR
	dDataLan       := SToD((cQryRes)->OHB_DTLANC)
	nValorCot      := (cQryRes)->OHB_VALORC
	nRecno         := (cQryRes)->RECNO

	aRet := J241Params(nOper, lEstorno, lAtuO, cTpContO, cMoedaO, cNatO, lAtuD, cTpContD, cMoedaD, cNatD,;
		cMoedaLanc, cMoedaNac, nValorLanc, dDataLan, nValorCot, nRecno)

	If !Empty(aRet) .And. Len(aRet) == 2
		aPNatO := aRet[1]
		aPNatD := aRet[2]

		If Len(aPNatO) == 15
			AtuSldNat( aPNatO[1] ,aPNatO[2] ,aPNatO[3] ,aPNatO[4] ,aPNatO[5] ,;
				aPNatO[6] ,aPNatO[7] ,aPNatO[8] ,aPNatO[9] ,aPNatO[10],;
				aPNatO[11],aPNatO[12],aPNatO[13],aPNatO[14],aPNatO[15])
		EndIf

		If Len(aPNatD) == 15
			AtuSldNat( aPNatD[1] ,aPNatD[2] ,aPNatD[3] ,aPNatD[4] ,aPNatD[5] ,;
				aPNatD[6] ,aPNatD[7] ,aPNatD[8] ,aPNatD[9] ,aPNatD[10],;
				aPNatD[11],aPNatD[12],aPNatD[13],aPNatD[14],aPNatD[15])
		EndIf

	EndIf
	(cQryRes)->(DbSkip())
EndDo

(cQryRes)->(DbCloseArea())

RestArea(aArea)

Return aRet

//----------------------------------------------------------------------
/*/ { Protheus.doc } JurF3NXA1
Função filtro da de faturas para o escritório selecionado - NXA1

Caso o campo de escritório esteja preenchido serão exibidos
as faturas desse escritório. Caso contrário serão exibidos todas faturas.

@author 	Jonatas Martins
@since		26/10/2017
/*/
//----------------------------------------------------------------------
Function JurF3NXA1()
Local cRet := "@# "

If Type( 'cEscrit' ) == 'C' .And. ! Empty( cEscrit )
	cRet += "NXA->NXA_CESCR == '" + cEscrit + "'"
EndIf

cRet += "@#"

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JFltF3SED
Filtro da consulta padrão "SED". 
Utilizado para localização "BRA".

@return cRet   Filtro usado na consulta

@author Jorge Luis Branco Martins Junior
@since 26/01/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JFltF3SED()
Local cRet     := "@#SED->ED_TIPO $ ' /2'@#"    // Filtro padrão da consulta
Local lIntPFS  := SuperGetMV("MV_JURXFIN",,.F.) // Integração SIGAPFS x SIGAFIN
Local cCampo   := ""
	
	If lIntPFS
	
		// A consulta terá seu filtro alterado somente para campos indicados abaixo.
		// Pois existem vários campos que utilizam a consulta, porém não necessitam de alteração.
		cCampo := Alltrim(StrTran(ReadVar(),'M->',''))

		If cCampo == "E7_NATUREZ"
			cRet := "@#SED->ED_TIPO == '2' .And. !Empty(SED->ED_CMOEJUR) .And. SED->ED_MSBLQL == '2' .And. !(SED->ED_CCJURI $ '5|6')@#"
		EndIf

	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurListCc()
Carregar a lista do combo box do centro de custo da natureza

@return cRet - String as opções de centro de custo da natureza.

@author nivia.ferreira
@since 02/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurListCc()

Local cRet := Alltrim(STR0044) // "1=Escritório; 2=Escritório e C.C. Jurídico; 3=Profissional; 4=Tabela de Rateio; 5=Desp de Cliente; 6=Transitória Pós Pagamento; 7=Transitória de Pagamento; 8=Transitória de Recebimento"

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUpdHistCR
Atualiza a posição do contas a receber referente ao ano-mês atual.

@author Bruno Ritter
@since 06/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUpdHistCR()
Local cQuery     := ""
Local cQueryRes  := GetNextAlias()
Local cSpcDtCanc := Space(TamSx3('NXA_DTCANC')[1])
Local cData      := DtoS(Date())
Local cAnoMes    := AnoMes(Date())

dbSelectArea( 'OHH' ) // Cria a tabela caso ela não exista ainda no banco.

cQuery += " SELECT SE1.E1_FILIAL OHH_FILIAL, " + CRLF
cQuery +=        " SE1.E1_PREFIXO OHH_PREFIX, " + CRLF
cQuery +=        " SE1.E1_NUM OHH_NUM, " + CRLF
cQuery +=        " SE1.E1_PARCELA OHH_PARCEL, " + CRLF
cQuery +=        " SE1.E1_TIPO OHH_TIPO, " + CRLF
cQuery +=        " '"+cData+"' OHH_DTHIST, "+CRLF
cQuery +=        " SE1.E1_JURFAT OHH_JURFAT, "+CRLF
cQuery +=        " '"+cAnoMes+"' OHH_ANOMES, "+CRLF
cQuery +=        " SE1.E1_HIST OHH_HIST, "+CRLF
cQuery +=        " SE1.E1_MOEDA OHH_CMOEDA, " + CRLF
cQuery +=        " SE1.E1_CLIENTE OHH_CCLIEN, " + CRLF
cQuery +=        " SE1.E1_LOJA OHH_CLOJA, " + CRLF
cQuery +=        " SE1.E1_NATUREZ OHH_CNATUR, " + CRLF
cQuery +=        " SE1.E1_VALOR OHH_VALOR, " + CRLF
cQuery +=        " SE1.E1_SALDO OHH_SALDO, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN SE1.E1_JURFAT IS NULL OR SE1.E1_ORIGEM = 'FINA040' THEN 0 " + CRLF // Digitado
cQuery +=            " ELSE SE1.E1_BASEIRF " + CRLF // Gerado 
cQuery +=        " END OHH_VLFATH, " + CRLF 
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN SE1.E1_JURFAT IS NULL OR SE1.E1_ORIGEM = 'FINA040' THEN 0 " + CRLF // Digitado
cQuery +=            " ELSE SE1.E1_VALOR - SE1.E1_BASEIRF " + CRLF // Gerado 
cQuery +=        " END OHH_VLFATD, " + CRLF
cQuery +=        " SE1.E1_IRRF OHH_VLIRRF, " + CRLF
cQuery +=        " SE1.E1_VENCREA OHH_VENCRE, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN SE1.E1_JURFAT IS NULL OR SE1.E1_ORIGEM = 'FINA040' THEN '1' " + CRLF // Digitado
cQuery +=            " ELSE '2' " + CRLF // Gerado
cQuery +=        " END OHH_TPENTR, " + CRLF 
cQuery +=        " SE1.E1_PIS OHH_VLPIS, " + CRLF
cQuery +=        " SE1.E1_COFINS OHH_VLCOFI, " + CRLF
cQuery +=        " SE1.E1_CSLL OHH_VLCSLL, " + CRLF
cQuery +=        " SE1.E1_ISS OHH_VLISS, " + CRLF
cQuery +=        " SE1.E1_INSS OHH_VLINSS " + CRLF
cQuery += " FROM " + RetSqlName( "SE1" ) + " SE1 " + CRLF
cQuery += " FROM " + RetSqlName( "SE1" ) + " SE1 " + CRLF
cQuery += " WHERE SE1.E1_ORIGEM IN ('JURA203','FINA040') " + CRLF
cQuery +=       " AND SE1.E1_TITPAI = '" + Space(TamSx3('E1_TITPAI')[1]) + "' " + CRLF
cQuery +=       " AND SE1.E1_SALDO = '" + cSpcDtCanc + "' " + CRLF
cQuery +=       " AND SE1.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery, .F.)

dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQueryRes, .T., .F. )

nRet := (cQueryRes)->TOTAL

(cQueryRes)->(DbCloseArea())

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JGrvBaixa
Realiza as operações referente ao módulo SIGAPFS logo após a baixa
dos títulos do contas a receber no financeiro.

@param  nSE1Recno, numerico, Recno do registro SE1
@param  nSE5Recno, numerico, Recno do registro SE5
@param  nRegCmp  , numerico, Recno do Título que está sendo usado para compensar

@author Bruno Ritter | Jorge Martins
@since 08/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JGrvBaixa(nSE1Recno, nSE5Recno, nRegCmp)
Local lIntPFS     := SuperGetMV("MV_JURXFIN",,.F.) // Integração SIGAPFS x SIGAFIN
Local lRet        := .T.

Default nSE1Recno := 0
Default nSE5Recno := 0
Default nRegCmp    := 0

If lIntPFS
	J255APosHis(nSE1Recno)           // Atualiza a posição histórica do contas a receber
	J256GrvRas(nSE1Recno, nSE5Recno) // Rastreamento de recebimento por casos da fatura
	lRet := lRet .And. J241LancCR(nSE1Recno, nSE5Recno, nRegCmp) // Gera o Lançamento com os dados da baixa.
EndIf

If lRet
	J069ValAdi(nSE1Recno)            // Atualiza valores do adiantamento (Saldo, Valor Utilizado e Valor Estornado)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JCancBaixa
Realiza as operações referente ao módulo SIGAPFS logo apó o 
cancelamento da baixa dos títulos do contas a receber no financeiro.

@param  nSE1Recno, numerico, Recno do registro SE1
@param  nSE5Recno, numerico, Recno do registro SE5
@param  dBaixaCan, data    , data da baixa a receber que foi cancelada

@author Bruno Ritter | Jorge Martins
@since 08/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCancBaixa( nSE1Recno, nSE5Recno, dBaixaCan )
Local lIntPFS     := SuperGetMV("MV_JURXFIN",,.F.) // Integração SIGAPFS x SIGAFIN
Local lRet        := .T.

Default nSE1Recno := 0
Default nSE5Recno := 0
Default dBaixaCan := Date()

If lIntPFS
	J255APosHis(nSE1Recno, dBaixaCan) // Cancela a posição histórica do contas a receber
	J256DelRas(nSE1Recno, nSE5Recno)  // Deleta rastramento das baixas dos casos da fatura.
	lRet := lRet .And. J241DelLan(nSE1Recno, nSE5Recno) // Deleta os Lançamento gerados pelo Contas a Receber.
EndIf

If lRet
	J069ValAdi(nSE1Recno)             // Atualiza valores do adiantamento (Saldo, Valor Utilizado e Valor Estornado)
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JIncTitCR
Realiza as operações referente ao módulo SIGAPFS logo após a inclusão
dos títulos do contas a receber no financeiro.

@param  nSE1Recno, numerico, Recno do registro SE1
@param  dEmissao , data    , Data da emissão do título

@author Bruno Ritter | Jorge Martins
@since 09/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JIncTitCR( nSE1Recno, dEmissao )
Local lRet := .T.

Default nSE1Recno := 0
Default dEmissao  := Date()

BEGIN TRANSACTION
	J255APosHis( nSE1Recno, dEmissao ) // Inclui posição histórica do contas a receber.
	lRet := lRet .And. J241InsAD( nSE1Recno) // Gerar lançamento quando o título for RA

	If !lRet
		DisarmTransaction()
	EndIf
END TRANSACTION

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JAltTitCR
Realiza as operações referente ao módulo SIGAPFS logo após a alteração
dos títulos do contas a receber no financeiro.

@param  nSE1Recno, numerico, Recno do registro SE1
@param  dEmissao , data    , Data da emissão do título
@param  aAtuPFS  , array   , retorna ALGUNS campos quer foram alterados.

@author Bruno Ritter | Jorge Martins
@since 09/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAltTitCR( nSE1Recno, dEmissao, aAtuPFS )
Local cCamposAtu  := ""

Default nSE1Recno := 0
Default dEmissao  := Date()
Default aAtuPFS   := {}

Aeval( aAtuPFS , { |cCampo| cCamposAtu += cCampo+"|" } )

BEGIN TRANSACTION

	If "E1_VALOR" $ cCamposAtu .Or. "E1_HIST" $ cCamposAtu .Or. "E1_VENCREA" $ cCamposAtu .Or. "E1_NATUREZ" $ cCamposAtu
		J255APosHis(nSE1Recno, dEmissao) // Altera a posição histórica do contas a receber.
	EndIf

	If "E1_HIST" $ cCamposAtu //Só é possível alterar o histórico no RA
		J241UpdRA(nSE1Recno, cCamposAtu) // Altera o lançamento gerado na inclusão do RA
	EndIf

END TRANSACTION

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JDelTitCR
Realiza as operações referente ao módulo SIGAPFS logo após a exclusão
dos títulos do contas a receber no financeiro.

@param  cChaveSE1, caractere, Chave do registro SE1

@author Bruno Ritter | Jorge Martins
@since 09/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JDelTitCR(cChaveSE1)
Local lRet := .T.

BEGIN TRANSACTION
	J255DelHist(cChaveSE1) // Deleta a posição histórica do contas a receber referente ao cChaveSE1.

	lRet := lRet .And. J241DelLan(,,cChaveSE1)

	If !lRet
		DisarmTransaction()
	EndIf
END TRANSACTION

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JGrvBxRA
Realiza as operações referente ao módulo SIGAPFS logo após a baixa
dos títulos de adiantamento "RA" do contas a receber no financeiro.

@param  nSE1Recno, numerico, Recno do registro SE1

@author Jorge Martins
@since 16/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JGrvBxRA(nSE1Recno)

Default nSE1Recno := 0

J069ValAdi(nSE1Recno) // Atualiza valores do adiantamento (Saldo, Valor Utilizado e Valor Estornado)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JurDtBxCR(nRecnoSE5)
Retorna data da baixa para estorno de compensação

@param  nRecnoSE5,  Recno do título (SE5).
@return dDtBaixa ,  Data da baixa.

@author Bruno Ritter | Jorge Martins
@since 13/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurDtBxCR(nRecnoSE5)
Local dDtBaixa   := Date()
Local nRecSE5old := SE5->(Recno())
Local cQuery     := ""
Local cQryRes    := ""

SE5->(DbGoto(nRecnoSE5))

If SE5->E5_RECPAG  == 'R'
	dDtBaixa := SE5->E5_DTDISPO

Else
	cQuery := " SELECT SE5.E5_DTDISPO " + CRLF
	cQuery += " FROM "+RetSqlName( "SE5" ) + " SE5 " + CRLF
	cQuery += " WHERE SE5.E5_FILIAL  = '" + SE5->E5_FILIAL  + "' " + CRLF
	cQuery +=   " AND SE5.E5_PREFIXO = '" + SE5->E5_PREFIXO + "' " + CRLF
	cQuery +=   " AND SE5.E5_NUMERO  = '" + SE5->E5_NUMERO  + "' " + CRLF
	cQuery +=   " AND SE5.E5_PARCELA = '" + SE5->E5_PARCELA + "' " + CRLF
	cQuery +=   " AND SE5.E5_TIPO    = '" + SE5->E5_TIPO    + "' " + CRLF
	cQuery +=   " AND SE5.E5_CLIFOR  = '" + SE5->E5_CLIFOR  + "' " + CRLF
	cQuery +=   " AND SE5.E5_LOJA    = '" + SE5->E5_LOJA    + "' " + CRLF
	cQuery +=   " AND SE5.E5_SEQ     = '" + SE5->E5_SEQ     + "' " + CRLF
	cQuery +=   " AND SE5.E5_RECPAG  = 'R' " + CRLF
	cQuery +=   " AND SE5.D_E_L_E_T_ = ' ' " + CRLF

	cQryRes := GetNextAlias()
	cQuery := ChangeQuery(cQuery, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

	If !(cQryRes)->( EOF() )
		dDtBaixa := StoD((cQryRes)->E5_DTDISPO)
	EndIf
	
	(cQryRes)->( DbCloseArea() )
EndIf

SE5->(DbGoto(nRecSE5old))

Return dDtBaixa

//-------------------------------------------------------------------
/*/{Protheus.doc} JGrvBxPag
Realiza as operações referente ao módulo SIGAPFS logo no momento da
baixa dos títulos do contas a pagar no financeiro.

@param  nSE2Recno, numerico, Recno do registro SE2
@param  nRegCmp  , numerico, Recno do Título que está sendo usado para compensar

@author Jorge Martins
@since 26/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JGrvBxPag(nRecnoSE2, nOpc, nRecnoSE5, nRegCmp)
Local lRet       := .T.
Local lIntPFS    := SuperGetMV("MV_JURXFIN",,.F.) // Integração SIGAPFS x SIGAFIN
Local nItemPFS   := 0
Local aModelLanc := {}
Local aAreas     := { SE2->(GetArea()) , SE5->(GetArea()) , GetArea() }
Local cChave     := ""

Default nRecnoSE2  := 0
Default nOpc       := 0
Default nRecnoSE5  := {}
Default nRegCmp    := 0


If lIntPFS .And. OHB->(ColumnPos("OHB_CPAGTO")) > 0
	If nOpc == MODEL_OPERATION_INSERT
		lRet := JGeraLanc(nRecnoSE2, @aModelLanc, nRecnoSE5, nRegCmp)

	ElseIf nOpc == MODEL_OPERATION_DELETE
		lRet    := JurDelLanc(, @aModelLanc, "P", ,nRecnoSE2)
	EndIf

	// Integração SIGAPFS x SIGAFIN - Criação de Lançamentos (OHB) no momento da baixa
	If !Empty(aModelLanc)
		For nItemPFS := 1 To Len(aModelLanc)
			aModelLanc[nItemPFS]:CommitData()
		Next
	EndIf

EndIf

Aeval( aAreas , {|aArea| RestArea( aArea ) } )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JGeraLanc()
Cria os lançamentos (OHB) na baixa dos títulos a pagar, verificando os 
desdobramentos e desdobramentos pós pagamento, proporcionalizando de
acordo com o valor da baixa.

@param cIdDoc     Id do título a pagar

@Return lRet      .T. Se a geração dos lançamentos foi feita com sucesso.

@author Cristina Cintra/Thiago Murakami
@since 21/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JGeraLanc(nRecnoSE2, aModelLanc, nRecnoSE5, nRegCmp)
Local aAreaOHB   := OHB->(GetArea())
Local aAreaOHF   := OHF->(GetArea())
Local lRet       := .T.
Local cBcoLanc   := ""
Local cAgeLanc   := ""
Local cCtaLanc   := ""
Local cHistLanc  := ""
Local nTxLanc    := 0
Local cNatTrans  := JurBusNat("7") // Natureza cujo tipo é o 7-Transitória de Pagamento
Local cNatPag    := ""             // Natureza relacionada ao banco da baixa ou Pagamento adiantado
Local nValBxSE5  := 0
Local dDataSE5   := Date()
Local cSeqSE5    := ""
Local cMoedaSE5  := ""
Local cNatSE2    := ""
Local cMoedaSE2  := ""
Local nValSE2    := 0
Local nValOHF    := 0
Local nCotac     := 0
Local nI         := 1
Local aSetValue  := {}
Local aSetFields := {}
Local lBaixaPA   := .F.
Local cNatOrig   := ""
Local cNatDest   := ""
Local cChvTitP   := ""
Local cChvPagP   := ""
Local cIdDocTit  := ""
Local cIdDocPag  := ""
Local lReturn    := .F.

Default nRegCmp  := 0

SE2->(DbGoto(nRecnoSE2))
SE5->(DbGoto(nRecnoSE5))

lBaixaPA   := SE2->E2_TIPO == MVPAGANT .And. !Empty(SE5->E5_BANCO) // Baixa de RA

 //Não executar nada quando for uma compensação e estiver posicionado no PA,
 // pois a compensação faz duas baixas, a do PA e a do Título a Pagar.
lReturn    := SE2->E2_TIPO == MVPAGANT .And. Empty(SE5->E5_BANCO)

If !lReturn
	If Empty(SE5->E5_BANCO) // Compensação
		//Posiciona no PA
		SE2->(dbGoTo(nRegCmp))
		cChvPagP  := SE2->E2_FILIAL + "|" +  SE2->E2_PREFIXO + "|" + SE2->E2_NUM + "|" + SE2->E2_PARCELA + "|" + SE2->E2_TIPO + "|" + SE2->E2_FORNECE + "|" + SE2->E2_LOJA
		cIdDocPag := FINGRVFK7("SE2", cChvPagP)
		OHF->(DbSetOrder(1)) // OHF_FILIAL+OHF_IDDOC+OHF_CITEM
		If OHF->(DbSeek(SE2->E2_FILIAL + cIdDocPag) )
			//PA só pode ter um desdobramento
			cNatPag := OHF->OHF_CNATUR
		EndIf

		//Posiciona no Título a Pagar
		SE2->(dbGoTo(nRecnoSE2))

	Else //Baixa
		cBcoLanc   := SE5->E5_BANCO
		cAgeLanc   := SE5->E5_AGENCIA
		cCtaLanc   := SE5->E5_CONTA
		cNatPag    := JurBusNat("", cBcoLanc, cAgeLanc, cCtaLanc)

	EndIf

	cChvTitP  := SE2->E2_FILIAL + "|" +  SE2->E2_PREFIXO + "|" + SE2->E2_NUM + "|" + SE2->E2_PARCELA + "|" + SE2->E2_TIPO + "|" + SE2->E2_FORNECE + "|" + SE2->E2_LOJA
	cIdDocTit := FINGRVFK7("SE2", cChvTitP)

	cNatSE2    := SE2->E2_NATUREZ
	nValSE2    := SE2->E2_VALOR
	cMoedaSE2  := PADL(SE2->E2_MOEDA, TamSx3('CTO_MOEDA')[1],'0') // Moeda do título
	cHistLanc  := Iif(Empty(SE5->E5_HISTOR), STR0045, SE5->E5_HISTOR) // "Baixa a pagar automática"
	cMoedaSE5  := SE5->E5_MOEDA
	nValBxSE5  := SE5->E5_VALOR
	dDataSE5   := SE5->E5_DATA
	cSeqSE5    := SE5->E5_SEQ

	/* 
	O sistema permite que no momento da baixa de um título em moeda estrangeira, seja selecionado um banco com moeda nacional.

	Por isso é necessário realizar a conversão do valor do título, já que a baixa será feita na moeda do banco,
	e o lançamento será gerado com a moeda do banco e com o valor convertido.

	Ex: SE2 - Título
		- Valor do título = 1000 - Moeda do título = 2 (Dólar) - Taxa moeda = 4
		SE5 - Baixa
	- Valor da baixa  = 4000 (Valor do título x Taxa moeda) - Moeda do banco  = 1 (Nacional)
		OHB - Lançamento
		- Valor do lançamento = 4000 - Moeda do lançamento = 1 (Nacional)
		Cotação no lançamento = 0,25 -> (1 / Taxa Moeda)
	*/

	If cMoedaSE2 <> cMoedaSE5
		If FwIsInCallStack("FINA090") // Baixa automática e baixa de borderô
			nTxLanc := IIf(SE2->E2_TXMOEDA > 0, SE2->E2_TXMOEDA, RecMoeda(Date(), SE2->E2_MOEDA) )
		
		ElseIf FwIsInCallStack("FINA080") // Baixa manual e baixa em lote
			If Type("nOldTxMoed") <> "U" // nOldTxMoed -> Taxa da Moeda da Baixa (Usada na baixa manual)
				nTxLanc := nOldTxMoed
			ElseIf Type("nValPadrao") <> "U" .And. Type("nValEstrang") <> "U" // Baixa em lote
				nTxLanc := nValPadrao / nValEstrang
			EndIf
		EndIf

		nCotac  := 1 / nTxLanc
		nValSE2 := nValSE2 * nTxLanc // Aplica a taxa de conversão no valor do título, para que fique convertido na moeda do banco da baixa
	EndIf

	If cNatSE2 == cNatTrans .And. !lBaixaPA
		// Cria um lançamento com 100% do valor da baixa com Origem na Natureza do Banco e Destino na Transitória de Pagamento

		If cNatPag != cNatTrans //Trantamento quando for uma compensação.
			aAdd(aSetValue, {"OHB_NATORI" , cNatPag   })
			aAdd(aSetValue, {"OHB_NATDES" , cNatTrans })
			aAdd(aSetValue, {"OHB_ORIGEM" , "1"       }) // 1-Contas a Pagar
			aAdd(aSetValue, {"OHB_DTLANC" , dDataSE5  })
			aAdd(aSetValue, {"OHB_CMOELC" , cMoedaSE5 })
			aAdd(aSetValue, {"OHB_VALOR"  , nValBxSE5 })
			If nCotac > 0
				aAdd(aSetValue, {"OHB_COTAC", nCotac })
			EndIf
			aAdd(aSetValue, {"OHB_HISTOR" , cHistLanc })
			aAdd(aSetValue, {"OHB_FILORI" , cFilAnt   })
			aAdd(aSetValue, {"OHB_CPAGTO" , cChvTitP  })
			aAdd(aSetValue, {"OHB_SE5SEQ" , cSeqSE5   })

			aAdd(aSetFields, {"OHBMASTER", {} /*aSeekLine*/, aSetValue})
			aAdd(aModelLanc, JurGrModel("JURA241", MODEL_OPERATION_INSERT, {}/*aSeek*/, aSetFields))
		EndIf
		
		// Cria um lançamento para cada desdobramento
		OHF->(DbSetOrder(1)) // OHF_FILIAL+OHF_IDDOC+OHF_CITEM
		If OHF->(DbSeek( SE2->E2_FILIAL + cIdDocTit))

			While !OHF->(Eof()) .And. cIdDocTit == OHF->OHF_IDDOC
			
				nValOHF := OHF->OHF_VALOR
				If nCotac > 0
					nValOHF := nValOHF * nTxLanc
				EndIf

				aAdd(aSetValue, {"OHB_NATORI" , cNatTrans                                                            })
				aAdd(aSetValue, {"OHB_NATDES" , OHF->OHF_CNATUR                                                      })
				aAdd(aSetValue, {"OHB_CESCRD" , OHF->OHF_CESCR                                                       })
				aAdd(aSetValue, {"OHB_CCUSTD" , OHF->OHF_CCUSTO                                                      })
				aAdd(aSetValue, {"OHB_SIGLAD" , JurGetDados("RD0", 1, xFilial("RD0") + OHF->OHF_CPART2, "RD0_SIGLA") })
				aAdd(aSetValue, {"OHB_CTRATD" , OHF->OHF_CRATEI                                                      })
				aAdd(aSetValue, {"OHB_CCLID"  , OHF->OHF_CCLIEN                                                      })
				aAdd(aSetValue, {"OHB_CLOJD"  , OHF->OHF_CLOJA                                                       })
				aAdd(aSetValue, {"OHB_CCASOD" , OHF->OHF_CCASO                                                       })
				aAdd(aSetValue, {"OHB_CTPDPD" , OHF->OHF_CTPDSP                                                      })
				aAdd(aSetValue, {"OHB_QTDDSD" , OHF->OHF_QTDDSP                                                      })
				aAdd(aSetValue, {"OHB_COBRAD" , OHF->OHF_COBRA                                                       }) 
				aAdd(aSetValue, {"OHB_DTDESP" , OHF->OHF_DTDESP                                                      })
				aAdd(aSetValue, {"OHB_ORIGEM" , "1"                                                                  }) // 1-Contas a Pagar
				aAdd(aSetValue, {"OHB_SIGLA"  , JurGetDados("RD0", 1, xFilial("RD0") + OHF->OHF_CPART, "RD0_SIGLA")  })
				aAdd(aSetValue, {"OHB_DTLANC" , dDataSE5                                                             })
				aAdd(aSetValue, {"OHB_CMOELC" , cMoedaSE5                                                            })
				aAdd(aSetValue, {"OHB_VALOR"  , JurValOHB(nValBxSE5, nValSE2, nValOHF)                               })
				If nCotac > 0
					aAdd(aSetValue, {"OHB_COTAC", nCotac                                                             })
				EndIf
				aAdd(aSetValue, {"OHB_CHISTP" , OHF->OHF_CHISTP                                                      })
				aAdd(aSetValue, {"OHB_HISTOR" , OHF->OHF_HISTOR                                                      })
				aAdd(aSetValue, {"OHB_FILORI" , cFilAnt                                                              })
				aAdd(aSetValue, {"OHB_ITDES"  , OHF->OHF_CITEM                                                       })
				aAdd(aSetValue, {"OHB_CPAGTO" , cChvTitP                                                             })
				aAdd(aSetValue, {"OHB_SE5SEQ" , cSeqSE5                                                              })

				aAdd(aSetFields, {"OHBMASTER", {} /*aSeekLine*/, aSetValue})
				aAdd(aModelLanc, JurGrModel("JURA241", MODEL_OPERATION_INSERT, {}/*aSeek*/, aSetFields))

				OHF->(DbSkip())

			EndDo

		EndIf

	Else
		// Cria um lançamento com 100% do valor da baixa com Origem na Natureza do Banco e Destino na Natureza da SE2 / único desdobramento

		OHF->(DbSetOrder(1)) // OHF_FILIAL+OHF_IDDOC+OHF_CITEM
		If OHF->(DbSeek( SE2->E2_FILIAL + cIdDocTit)) 

			If lBaixaPA
				cNatOrig   := OHF->OHF_CNATUR
				cNatDest   := cNatPag
			Else
				cNatOrig   := cNatPag
				cNatDest   := OHF->OHF_CNATUR
			EndIf

			nValOHF := OHF->OHF_VALOR
			If nCotac > 0
				nValOHF := nValOHF * nTxLanc
			EndIf

			aAdd(aSetValue, {"OHB_NATORI" , cNatOrig                                                              })
			aAdd(aSetValue, {"OHB_NATDES" , cNatDest                                                              })
			aAdd(aSetValue, {"OHB_CESCRD" , OHF->OHF_CESCR                                                        })
			aAdd(aSetValue, {"OHB_CCUSTD" , OHF->OHF_CCUSTO                                                       })
			aAdd(aSetValue, {"OHB_SIGLAD" , JurGetDados("RD0", 1, xFilial("RD0") + OHF->OHF_CPART2, "RD0_SIGLA")  })
			aAdd(aSetValue, {"OHB_CTRATD" , OHF->OHF_CRATEI                                                       })
			aAdd(aSetValue, {"OHB_CCLID"  , OHF->OHF_CCLIEN                                                       })
			aAdd(aSetValue, {"OHB_CLOJD"  , OHF->OHF_CLOJA                                                        })
			aAdd(aSetValue, {"OHB_CCASOD" , OHF->OHF_CCASO                                                        })
			aAdd(aSetValue, {"OHB_CTPDPD" , OHF->OHF_CTPDSP                                                       })
			aAdd(aSetValue, {"OHB_QTDDSD" , OHF->OHF_QTDDSP                                                       })
			aAdd(aSetValue, {"OHB_COBRAD" , OHF->OHF_COBRA                                                        })
			aAdd(aSetValue, {"OHB_DTDESP" , OHF->OHF_DTDESP                                                       })
			aAdd(aSetValue, {"OHB_ORIGEM" , "1"                                                                   })
			aAdd(aSetValue, {"OHB_SIGLA"  , JurGetDados("RD0", 1, xFilial("RD0") + OHF->OHF_CPART, "RD0_SIGLA")   })
			aAdd(aSetValue, {"OHB_DTLANC" , dDataSE5                                                              })
			aAdd(aSetValue, {"OHB_CMOELC" , cMoedaSE5                                                             })
			aAdd(aSetValue, {"OHB_VALOR"  , JurValOHB(nValBxSE5, nValSE2, nValOHF)                                })
			If nCotac > 0
				aAdd(aSetValue, {"OHB_COTAC", nCotac                                                              })
			EndIf
			aAdd(aSetValue, {"OHB_CHISTP" , OHF->OHF_CHISTP                                                       })
			aAdd(aSetValue, {"OHB_HISTOR" , OHF->OHF_HISTOR                                                       })
			aAdd(aSetValue, {"OHB_FILORI" , cFilAnt                                                               })
			aAdd(aSetValue, {"OHB_ITDES"  , OHF->OHF_CITEM                                                        })
			aAdd(aSetValue, {"OHB_CPAGTO" , cChvTitP                                                              })
			aAdd(aSetValue, {"OHB_SE5SEQ" , cSeqSE5                                                               })

			aAdd(aSetFields, {"OHBMASTER", {} /*aSeekLine*/, aSetValue})
			aAdd(aModelLanc, JurGrModel("JURA241", MODEL_OPERATION_INSERT, {}/*aSeek*/, aSetFields))

		EndIf
		
	EndIf

	For nI := 1 To Len(aModelLanc)
		If Empty(aModelLanc[nI])
			lRet       := .F.
			aModelLanc := {}
			Exit
		EndIf
	Next
EndIf

RestArea(aAreaOHF)
RestArea(aAreaOHB)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurDelLanc()
Deleta os lançamentos (OHB) na baixa dos títulos a Pagar/Receber, 

@param cChave     Chave do contas a Pagar/Receber
@param aModelLanc Array vazio para receber os modelos não comitados para ser delatados (passar como referência).
@param cOrigem    Origem do título (P=Pagar, R=Receber)
@param cSeqSE5    Sequencia do SE5
@param nRecnoSE2  Recno do contas a Pagar/Receber

@return lRet      Se houve erro para gerar o modelo

@author Cristina Cintra/Thiago Murakami
@since 21/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurDelLanc(cChave, aModelLanc, cOrigem, cSeqSE5, nRecnoSE2)
Local aAreaOHB   := OHB->(GetArea())
Local aAreaOHF   := OHF->(GetArea())
Local lRet       := .T.
Local nI         := 0
Local cCodOHB    := ""
Local aSeek      := {}
Local aCampos    := {}
Local aCodOHB    := {}

Default cSeqSE5   := SE5->E5_SEQ
Default cChave    := ""
Default nRecnoSE2 := 0

	If nRecnoSE2 > 0
		SE2->(dbGoTo(nRecnoSE2))
		cChave  := SE2->E2_FILIAL + "|" +  SE2->E2_PREFIXO + "|" + SE2->E2_NUM + "|" + SE2->E2_PARCELA + "|" + SE2->E2_TIPO + "|" + SE2->E2_FORNECE + "|" + SE2->E2_LOJA
	EndIf

	aAdd(aCampos, {"OHB_SE5SEQ", cSeqSE5 } )
	If cOrigem == "P"
		aAdd(aCampos, {"OHB_CPAGTO", cChave      } )
	Else
		aAdd(aCampos, {"OHB_CRECEB", cChave      } )
	EndIf
	
	aCodOHB := JGetInfOHB("OHB_CODIGO", aCampos)
	
	For nI := 1 to Len(aCodOHB)

		cCodOHB := aCodOHB[nI][1]

		// Array para busca do Lançamento na OHB que será excluído
		aAdd(aSeek, "OHB")
		aAdd(aSeek, 1)
		aAdd(aSeek, xFilial("OHB") + cCodOHB)

		aAdd(aModelLanc, JurGrModel("JURA241", MODEL_OPERATION_DELETE, aSeek))

		aSeek := {}

	Next

	For nI := 1 To Len(aModelLanc)
		If Empty(aModelLanc[nI])
			lRet       := .F.
			aModelLanc := {}
			Exit
		EndIf
	Next

aSize(aSeek  ,0)
aSize(aCampos,0)
aSize(aCodOHB,0)

RestArea(aAreaOHF)
RestArea(aAreaOHB)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurSetVal()
Realiza SetValue dos campos para replicar os valores do
desdobramento pós pagamento para o lançamento.

@param oModel      => Modelo da tabela a ser verificada
@param cCampo      => Campo para setar o valor
@param xValue      => Valor para ser inserido no campo

@author Jorge Martins
@since 21/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSetVal(oModel, cCampo, xValue)

If oModel:GetValue(cCampo) != xValue
	If oModel:CanSetValue(cCampo)
		oModel:SetValue(cCampo, xValue)
	EndIf
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JurValOHB()
Faz o cálculo do valor do Lançamento que será gerado a partir da baixa,
com base no valor do desdobramento.

@author Cristina Cintra/Jorge Martins
@since 22/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurValOHB(nValBx, nValTit, nValDesd)
Local nVal   := 0
Local nProp  := 0

nProp := nValDesd / nValTit
nVal  := nProp * nValBx

Return nVal

//-------------------------------------------------------------------
/*/{Protheus.doc} JGetInfOHB()
Retorna informações do lançamento OHB referente ao filtro indicado

@param cInfo       => Indica campo que deseja ter o valor
@param aCampos     => {cCampo,cValor} // Indica campo e valor para busca

@return cRet       => Código do Lançamento (OHB)

@author Jorge Martins
@since 23/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JGetInfOHB(cInfo, aCampos)
Local cRet      := ""
Local aSQL      := {}
Local cQuery    := 0
Local nI        := 0

Default cInfo   := ""
Default aCampos := {}

If !Empty(cInfo) .And. Len(aCampos) > 0
	cQuery := " SELECT " + cInfo + " CINFO " + CRLF

	cQuery += " FROM " + RetSqlName( "OHB" ) + " OHB " + CRLF
	cQuery +=         " WHERE OHB_FILIAL = '" + xFilial( "OHB" ) + "' " + CRLF

	For nI := 1 To Len(aCampos)
		cQuery +=      " AND " + aCampos[nI][1] + " = '" + aCampos[nI][2] + "' " + CRLF
	Next
	cQuery +=          " AND D_E_L_E_T_ = ' ' "

	aSQL := JurSQL(cQuery, {"CINFO"})

EndIf

Return aSQL


//-------------------------------------------------------------------
/*/{Protheus.doc} JurIsJuTit(nRecno)
Função para verificar se o titulo é do Jurídico.
Chamada na FINA070 - Contas a Receber.

@param  nRecno, numerico, Recno do registro SE1

@return lRet, logico, .T. se o titulo for do PFS

@author Luciano Pereira dos Santos
@since 26/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIsJuTit(nRecno)
Local lRet    := .F.
Local aArea   := GetArea()
Local lIntPFS := SuperGetMV("MV_JURXFIN",,.F.) // Integração SIGAPFS x SIGAFIN

If lIntPFS 
	SE1->(DbGoto(nRecno))
	lRet := !SE1->(EOF()) .And. !Empty(SE1->E1_JURFAT)
EndIf
	
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIsDesp(cCodNat)
Verifica se a natureza tem o centro de custo de despesa para cliente.

@param cTab        => Tabela que será verificada
@param cCodNat     => Código da Natureza

@Return lIsDespesa => Se o centro de custo é despesa para cliente

@author Jorge Martins
@since 10/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurIsDesp(cTab, cCodNat)
	Local oModel     := FWModelActive()
	Local oModelTab  := oModel:GetModel( cTab + "DETAIL" )
	Local nLine      := oModelTab:GetLine()
	Local lIsDespesa := .F.
	Local cTipoNat   := ''

	Default cCodNat  := ''

	If Empty(cCodNat)
		cTipoNat  := JurGetDados('SED', 1, xFilial('SED') + oModelTab:GetValue( cTab + '_CNATUR', nLine), 'ED_CCJURI')
		lIsDespesa := cTipoNat == '5'
	Else
		lIsDespesa := JurGetDados('SED', 1, xFilial('SED') + cCodNat, 'ED_CCJURI') == '5'
	EndIf

Return lIsDespesa

//-------------------------------------------------------------------
/*/{Protheus.doc} JurBolFat
Emissão de boleto de fatura SIGAPFS via financeiro SIGAFIN

@param   nSE1Recno, numerico, RECNO do título a receber

@author  Jonatas Martins / Jorge Martins
@since   18/04/2018
@version 1.0
@obs     Função chamada no menu do FINA040 e FINA740
/*/
//-------------------------------------------------------------------
Function JurBolFat( nSE1Recno )
	Local cJurFat  := ""
	Local cResult  := ""
	Local aAreaSE1 := SE1->( GetArea() )
	
	Local nTamFil   := 0
	Local nTamEsc   := 0
	Local nTamFat   := 0
	Local aResult   := {}
	Local cEscrit   := ""
	Local cFatura   := ""
	Local cParcela  := ""
	LOcal lParcPos  := .F. // Indica se fará a impressão somente da parcela posicionada
	
	Default nSE1Recno := 0
	
	SE1->( DbGoTo( nSE1Recno ) )
	
	If JurVldBol()
		aResult  := JurGetResult()
		cResult  := aResult[1]        // "1 = Impressora, 2 = Tela, 3 = Nenhum"
		lParcPos := aResult[2] == "1" // "1 = Parcela atual, 2 = Todas pendentes"
		If ! Empty( cResult )
			nTamFil   := TamSX3("NXA_FILIAL")[1]
			nTamEsc   := TamSX3("NXA_CESCR")[1]
			nTamFat   := TamSX3("NXA_COD")[1]
			cJurFat   := Strtran(SE1->E1_JURFAT,"-","")
			cEscrit   := Substr(cJurFat, nTamFil+1, nTamEsc)
			cFatura   := Substr(cJurFat, nTamFil+nTamEsc+1, nTamFat)
			cParcela  := IIf(lParcPos, SE1->E1_PARCELA, "")
			
			FWMsgRun(, {|| JurBoleto(cEscrit, cFatura, cResult, cParcela) }, STR0066, STR0067) // "Processando" # "Gerando boleto aguarde..."
		EndIf
	EndIf
	
	RestArea( aAreaSE1 )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JurVldBol
Validações para emissão de boleto via financeiro

@return  lVldBol, logico, Verdadeiro/Falso

@author  Jonatas Martins / Jorge Martins
@since   18/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurVldBol()
	Local cTpImposto  := MVABATIM
	Local lVldBol     := .F.
	
	Do Case
		Case SE1->( Eof() )
			JurMsgErro( STR0050 , , STR0051 ) // "Título não entrado no banco de dados!" # "Contate o Administrador do sistema."
		
		Case SE1->E1_TIPO $ cTpImposto
			JurMsgErro( STR0065 , , STR0053 ) // "Não é possível gerar boletos dos títulos de impostos!" # "Somente títulos de faturas podem gerar boletos."
			
		Case Empty( SE1->E1_JURFAT )
			JurMsgErro( STR0052 , , STR0053 ) // "O título não está vinculado a fatura do SIGAPFS!" # "Somente títulos de faturas podem gerar boletos."
			
		Case SE1->E1_BOLETO <> '1'
			JurMsgErro( STR0054 , , STR0055 ) // "O título não está configurado para geração de boleto!" # "Verifique o campo E1_BOLETO."
			
		Case SE1->E1_VALOR <> SE1->E1_SALDO
			 JurMsgErro( STR0063 , , STR0064 ) // "O título possui movimentações!" # "Somente títulos sem movimentações podem gerar boletos."
	
		OtherWise
			lVldBol := .T.
	EndCase
	
Return ( lVldBol )

//-------------------------------------------------------------------
/*/{Protheus.doc} JurGetResult
Monta tela para escolha do tipo de impressão do boleto

@return  cCbResult, carater, Tipo da impressão escolhida

@author  Jonatas Martins / Jorge Martins
@since   18/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurGetResult()
	Local aResult    := {}
	Local cCbResult  := Space( 25 )
	Local aCbResult  := {}
	Local cCbParcela := STR0068 // "Somente atual"
	Local aCbParcela := {}
	Local oDlg       := Nil
	Local lCancel    := .T.
	
	aCbResult  := { STR0056 , STR0057 , STR0058 } // "Impressora, Tela, Nenhum"
	aCbParcela := { STR0068 , STR0069 } // "Somente atual, Todas pendentes"
	
	DEFINE MSDIALOG oDlg TITLE STR0059 FROM 0,0 TO 100,252  PIXEL //"Tipo de Impressão"

	@ 005, 005 Say STR0060 Size 030,008 PIXEL OF oDlg //"Resultado:"
	@ 015, 005 ComboBox cCbResult Items aCbResult Size 050, 012 Pixel Of oDlg

	@ 005, 065 Say STR0070 Size 030,008 PIXEL OF oDlg // "Parcela(s):"
	@ 015, 065 ComboBox cCbParcela Items aCbParcela Size 060, 012 Pixel Of oDlg

	@ 033, 044 Button STR0061 Size 037,012 PIXEL OF oDlg  Action  ( lCancel := .F., oDlg:End() )  //"Emitir"
	@ 033, 087 Button STR0062 Size 037,012 PIXEL OF oDlg  Action  ( lCancel := .T., oDlg:End() )  //"Cancelar"

	ACTIVATE MSDIALOG oDlg CENTERED

	If lCancel
		cCbResult  := ""
		cCbParcela := ""
	EndIf

	If !Empty( cCbResult )
		Do Case
			Case cCbResult == STR0056 // "Impressora"
				cCbResult := "1"

			Case cCbResult == STR0057 // "Tela"
				cCbResult := "2"

			OtherWise
				cCbResult := "3" // "Nenhum"
		EndCase
	EndIf

	If ! Empty( cCbParcela )
		Do Case
			Case cCbParcela == STR0068 // "Somente atual"
				cCbParcela := "1"
			
			Case cCbParcela == STR0069 // "Todas pendentes"
				cCbParcela := "2"

		EndCase
	EndIf

	aResult := {cCbResult, cCbParcela}

Return aResult

//-------------------------------------------------------------------
/*/{Protheus.doc} JAVLESCRIT
Valida o escritório para relacionar ao banco em MATA070 (OHK)

@author  Bruno Ritter
@since   24/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAVLESCRIT(cEscrit)
Local aRetNS7 := {}
Local lRet    := .T.

aRetNS7 := JurGetDados("NS7", 1, xFilial("NS7") + cEscrit, {"NS7_ATIVO", "NS7_EMITEF"})

If Empty(aRetNS7)
	lRet := .F.
	JurMsgErro(STR0071,,STR0072) // "Código de Escritório não existe." "Selecione um Escritório válido."
EndIf

If lRet .And. aRetNS7[1] == "2"
	lRet := .F.
	JurMsgErro(STR0073,,STR0072) // "Escritório selecionado não está ativo." "Selecione um Escritório válido."
EndIf

If lRet .And. aRetNS7[2] == "2"
	lRet := .F.
	JurMsgErro(STR0074,,STR0072) // "Escritório selecionado não emite fatura." "Selecione um Escritório válido."
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JATdOkOHK
Pós valid da linha do modelo OHK "Bancos x Escritório"

@author  Bruno Ritter
@since   24/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JATdOkOHK(oGrid)
Local lRet := .T.

	If Empty( oGrid:GetValue("OHK_CESCRI") )
		lRet := .F.
		JurMsgErro(STR0075,,STR0076) //"O código do Escritório é obrigatório" "Informe o código do Escritório."
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JIncTitCP
Realiza as operações referente ao módulo SIGAPFS logo após a inclusão
dos títulos do contas a pagar no financeiro.

@param  nSE1Recno, numerico, Recno do registro SE1

@author Bruno Ritter
@since 25/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JIncTitCP( nSE2Recno, nRecSE5 )
Local lRet        := .T.
Default nSE2Recno := 0

	SE2->(DbGoTo(nSE2Recno))

	If FindFunction("J246AtuOHF") .And. !(SE2->E2_TIPO $ MVPAGANT)
		lRet := J246AtuOHF(.T., nSE2Recno)
	EndIf

	If FindFunction("J246IncPA") .And. SE2->E2_TIPO $ MVPAGANT
		lRet := J246IncPA(nSE2Recno)
	EndIf

	If lRet .And. FindFunction("J241InsAD") 
		lRet := J241InsAD(, nSE2Recno, nRecSE5)
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JAltTitCP
Realiza as operações referente ao módulo SIGAPFS logo após a alteração
dos títulos do contas a pagar no financeiro.

@param  nSE2Recno, numerico, Recno do registro SE2

@author Bruno Ritter
@since 25/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAltTitCP( nSE2Recno )
Local lRet        := .T.
Default nSE2Recno := 0

	SE2->(DbGoTo(nSE2Recno))
	If FindFunction("J246AtuOHF") .And. !(SE2->E2_TIPO $ MVPAGANT)
		lRet := J246AtuOHF(.F., nSE2Recno)
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JDelTitCP
Realiza as operações referente ao módulo SIGAPFS logo após a exclusão
dos títulos do contas a receber no financeiro.

@param  cChaveSE2, caractere, Chave do registro SE2

@author Bruno Ritter
@since 25/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JDelTitCP(nSE2Recno)
Local lRet      := .T.

	SE2->(DbGoTo(nSE2Recno))

	If FindFunction("J246DelOHF") 
		lRet := J246DelOHF(nSE2Recno) //Deleta o desdobramento.
		If lRet .And. SE2->E2_TIPO $ MVPAGANT //Executa apenas quando for PA
			lRet := J241DelLan(, , , nSE2Recno) //Deleta lançamento gerado pelo PA
		EndIf
	EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JExitLanc
Verifica se exite o Lançamento na alteração da natureza

@author Nivia Ferreira
@since 03/05/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JExitLanc()

cQuery :=  " SELECT COUNT(OHB.R_E_C_N_O_) RECNO"
cQuery +=  " FROM "+RetSqlName("OHB")+" OHB "
cQuery +=  "	WHERE OHB_FILIAL= '"+ xFilial("OHB")+ "'"
cQuery +=  "	AND D_E_L_E_T_ =' '"
cQuery +=  "	AND (OHB_NATORI='" + SED->ED_CODIGO  +"' OR OHB_NATDES='"+ SED->ED_CODIGO +"')"

cQryRes := GetNextAlias()
cQuery  := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQryRes,.T.,.T.)

lRet     := ((cQryRes)->RECNO == 0)
(cQryRes)->( dbcloseArea() )

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} JInTtsSED(oModel)
Método que é chamado pelo MVC da SED - FINA110 quando ocorrer as ações do commit após as gravações, porém antes do final da transação. 

@param  oModel, Model da SED

@author Bruno Ritter
@since 25/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JInTtsSED(oModel)

	If SED->(ColumnPos("ED_TPCOJR")) > 0 .And. !Empty(oModel:GetValue("SEDMASTER", "ED_TPCOJR"))
		JFILASINC(oModel:GetModel(), "SED", "SEDMASTER", "ED_CODIGO") // Grava na fila de sincronização - Integração LegalDesk SIGAPFS
	EndIf

Return Nil