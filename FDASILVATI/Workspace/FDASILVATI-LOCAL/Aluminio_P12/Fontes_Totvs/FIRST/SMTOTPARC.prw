#include 'totvs.ch'
#include 'SMTOTPARC.ch'
#include 'ISAMQry.ch'
#INCLUDE "FWMVCDEF.CH"

Static nIRRF
Static _setValue
Static _ignore
Static _LastForma
Static _BandOper

/*/{Protheus.doc} SmTotParc
	Define o total de parcelas
@author thiago.santos
@since 12/05/2016
@version 1.0

/*/
Function SmTotParc(cCond, cForma, nValor, nIPI, nValSol, cParcField)´
Local aArea  := GetArea()
Local lRet   :=  .T.
Local aForma := SmGetForma(cForma, cCond, nValor)
Local aVenc  := {}
Local cTab
Local cPrf
Local oCab
Local oIte

If Empty(cCond)
	oCab := FWModelActive()
	cTab := FTable(cParcField)
	cPrf := FPrefix(cTab)
	oIte := oCab:GetModel(cTab + "DETAIL")
	oCab := oCab:GetModel(cTab + "MASTER")
	DelParcs(oIte, 1)
ElseIf Empty(aForma)
	lRet := .F.
Else
	oCab := FWModelActive()
	cTab := FTable(cParcField)
	cPrf := FPrefix(cTab)
	oIte := oCab:GetModel(cTab + "DETAIL")
	oCab := oCab:GetModel(cTab + "MASTER")
	If FWMVCExChild(oIte)
		lRet := .F.
	Else
		aVenc := Condicao(nValor, cCond, nIPI, dDataBase, nValSol, /*aImpVar*/, /*aE6*/, aForma[2])
		aSize(aForma, 0)
		lRet := UpdParcs(oCab, oIte, aVenc, cPrf, nValor, cTab)
	EndIf
EndIf

If lRet
	If Len(aVenc) <= 1
		oCab:LoadValue(cPrf + "_TOTPARC", 1)
		oCab:LoadValue(cPrf + "_SALDO", oCab:GetValue(cPrf + "_VALOR"))
	Else
		oCab:LoadValue(cPrf + "_TOTPARC", Len(aVenc))
		oCab:LoadValue(cPrf + "_SALDO", 0)
	Endif

	If Len(aVenc) >= 1
		oCab:SetValue(cPrf + "_VENCTO", aVenc[1, 1])
	EndIf
EndIf

RestArea(aArea)

Return lRet

/*/{Protheus.doc} SmTitMVC
	Verifica se o MVC ativo é de contas a pagar ou receber
@author thiago.santos
@since 12/05/2016
@version 1.0

/*/
Function SmTitMVC()

Return FunName() == "SM1M010MVC" .or. FunName() == "SM1M020MVC"

/*/{Protheus.doc} SmTitMVC
	Verifica se o MVC ativo é de contas a pagar ou receber
@author thiago.santos
@since 12/05/2016
@version 1.0

/*/
Function SmTitRestri(cOrigem0)
Local cOrigem := Upper(AllTrim(cOrigem0))

Return EMPTY(cOrigem) .Or. (Type("aCols") == "A" .And. Len(aCols) > 0) ; //Se origem for vazia ou estiver no item
		.Or. (cOrigem != "SM4M030" .And. cOrigem != "SM2M040" )

/*/{Protheus.doc} SmQtdparc
Calcula quantas parcelas a condição de pagamento possui

@param cCond, character, Condição de pagamento

@return numeric, a quantidade de parcelas da condição de pagamento

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmQtdparc(cCond)
Local aArea := GetArea()
Local nDup := 0
Local cString
Local cE6_TIPO
Local aArr

If (SE6->E6_CODCND != cCond .Or. Empty(SE6->E6_CODCND))
	SMSeek(xFilial("SE6")+cCond)
	If !Found()
		nDup := 1
	EndIf
EndIf

If Empty(nDup)
	cString := SE6->E6_COND
	cE6_TIPO := SE6->E6_TIPO
	
	If !(cE6_TIPO $ "28")
		aArr := Split(cString, ",",, {|cInfo| Val(Alltrim(cInfo)) })
	Endif
	
	If cE6_TIPO == "1"
		nDup := Len(aArr)
	ElseIf cE6_TIPO == "2"
		nDup := Val(Subs(cString,2,1))
	ElseIf cE6_TIPO == "3" .Or. cE6_TIPO == "4" .or. cE6_TIPO == "6"
		nDup := aArr[1]
	ElseIf cE6_TIPO == "5"
		If Len(aArr) == 3
			nDup := aArr[2]
		Else
			nDup := 1
		EndIf
	ElseIf cE6_TIPO == "7"
		If Len(aArr) != 13
			nDup := 1
		Else
			nDup := aArr[1]
		EndIf
	ElseIf cE6_TIPO == "8"
		aTP8:= ArrayTP8(cString)
		nDup := Len(aTP8)
	EndIf
EndIf

RestArea(aArea)

Return nDup

/*/{Protheus.doc} SmGetForma
Valida a forma x condição e valor e retorna informações de juros e taxas 

@param cForma, character, código da forma de pagamento
@param cCond, character, código da condição de pagamento
@param nValor, numeric, Valor a ser pago

@return array, vazio se a forma for inválida, do contrário, a primeira posição conterá taxas administrativas, a segunda, juros

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmGetForma(cForma, cCond, nValor)
Local aRet

If Empty(cForma)
	aRet := {0, 0}
Else
	aRet := SmInfFPag(cForma, nValor, cCond)
	
	If Empty(aRet)
		SmHelp(2,"FORMAPAG", STR0001, STR0002)
	EndIf
EndIf

Return aRet

/*/{Protheus.doc} SmVldForma
Valida a forma x condição e valor e retorna informações de juros e taxas 

@param cForma, character, código da forma de pagamento
@param cCond, character, código da condição de pagamento
@param nValor, numeric, Valor a ser pago

@return array, vazio se a forma for inválida, do contrário, a primeira posição conterá taxas administrativas, a segunda, juros

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmVldForma(cForma, nValor, nOperation)
Local oLic := SmGetLicense()
Local lRet := .T.

If nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_INSERT
	If oLic:nProdId == 18 .And. GetMV("MV_FORMAPG", .F., 0) == 1 .And. Empty(cForma) .And. !Empty(nValor)
		SmHelp(2,"PARCELAS", STR0012, STR0013)
		lRet := .F.
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} SmInfFPag
Valida a forma x condição e valor e retorna informações de juros e taxas 

@param cForma, character, código da forma de pagamento
@param nValor, numeric, Valor a ser pago
@param cCond, character, Condição de pagamento

@return array, vazio se a forma for inválida, do contrário, a primeira posição conterá taxas administrativas, a segunda, juros

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmInfFPag(cForma, nValor, cCond)
Local aRet
Local cCursor
#IFDEF TOP
Local aArea := GetArea()
Local cFilter := SmSubRegFil("Z15", xFilial("SE1")) + " and Z15_CODIGO = " + Any2DBStr(cForma)
Local cSQL

cSQL := "SELECT Z15_TAXA, Z15_JUROS, Z15_COND, Z15_MINVAL FROM Z15"
cSQL += " INNER JOIN SE6 ON " + SmSubRegFil("SE6",, "Z15") ;
		+ " and E6_CODCND = Z15_COND WHERE " + cFilter

If nValor != nil .And. cCond != nil
	cSQL += " and Z15_MINVAL <= " + Any2DBStr(nValor) ;
		+	" and E6_VLRMIN <= " + Any2DBStr(nValor) ;
		+	" and E6_CODCND = " + Any2DBStr(cCond)
EndIf

cCursor := SmSQLExec(cSQL, "Z15")

If !Empty(cCursor)
	If SmHasResult()
		If nValor != nil .And. cCond != nil
			aRet := {Z15_TAXA, Z15_JUROS}
		Else
			aRet := {}
			SCAN
				aAdd(aRet, {Z15_TAXA, Z15_JUROS, Z15_COND, Z15_MINVAL})
			ENDSCAN
		Endif
	EndIf
	dbCloseArea()
EndIf
RestArea(aArea)
#ELSE
If nValor != nil .And. cCond != nil
	aRet := XSELECT #(Z15->Z15_TAXA), #(Z15->Z15_JUROS) ;
			FROM (TAB Z15 ;
				ORDER -1 ;
				WHERE Z15_FILIAL == ?xFilial("Z15")? ;
					.AND. Z15_CODIGO == ?cForma? ;
					.AND. Z15_MINVAL <= ?nValor? ;
					.AND. Z15_COND == ?cCond? ;
			) PARAMS {{"cCond", cCond}, {"nValor", nvalor}, {"cForma", cForma}} ;
			TOP 1
Else
	aRet := XSELECT #(Z15->Z15_TAXA), #(Z15->Z15_JUROS), #(Z15->Z15_COND), #(Z15->Z15_MINVAL) ;
			FROM (TAB Z15 ;
				ORDER 1 ;
				WHERE Z15_FILIAL == ?xFilial("SE1")? ;
					.AND. Z15_CODIGO == ?cForma? ;
			) PARAMS {{"cForma", cForma}}
Endif
#ENDIF

Return aRet

Static Function UpdParcs(oCab, oIte, aVenc, cPrf, nTotal, cAlias)
Local lRet := .T.
Local nTot := Len(aVenc)
Local aF   := oCab:GetStruct():GetFields()
Local nF   := Len(aF)
Local uParentV
Local cF
Local cParc := "00"
Local nI   := 1
Local nJ

oIte:SetNoInsertLine(.F.) //Libera a inserção de linha
oIte:SetNoDeleteLine(.F.) //Libera a exclusão de linha

If nTot > 1
	//Mais de uma parcela, gera títulos filhos
	For nI := 1 to nTot 
		If oIte:getQtdLine() < nI
			oIte:Addline()
		Else
			oIte:GoLine(nI)
			If oIte:IsDeleted()
				oIte:UndeleteLine()
			EndIf
		EndIf
	
		For nJ := 1 To nF
			cF := aF[nJ, 3]
			uParentV := oCab:aDataModel[MODEL_FIELD_DATA][nJ][MODEL_DATA_VALUE]
			ParcRepl(cF, uParentV, oIte, cAlias, aVenc[nI, 1], aVenc[nI, 2], @cParc, .F., nTotal)
		Next

		If !lRet .or. !oIte:VldLineData()
			lRet := .F.
			nI := 1
			Exit
		EndIf
	Next
EndIf

//Apaga registro de teste
Delparcs(oIte, nI)

oIte:SetNoInsertLine(.T.) //Bloqueia a inserção de linha
oIte:SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha

If nTot > 1
	oIte:GoLine(1)
EndIf

mvc2mem(oCab, .T.)

Return lRet

Static Function DelParcs(oIte, nIni)
Local nI
Local nTot

If !oIte:isEmpty()
	nTot := oIte:GetQtdLine()
	oIte:SetNoDeleteLine(.F.) //Libera a exclusão de linha
	For nI := nIni to nTot
		oIte:GoLine(nI)
		oIte:DeleteLine()
	Next
Endif

Return

/*/{Protheus.doc} SmTitSerie
Validação da série do título 

@param cMemCpo, character, série informada

@return boolean, se a série foi ou não aceita

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmTitSerie(cMemCpo)
Local lRet := .T.

If cMemCpo == "REN"
	Help(2,"INVCAR", STR0003, STR0004)
	lRet := .F.
Endif

If lRet
	lRet := FVldCpo(cMemCpo, "Serie")
EndIf

Return lRet

/*/{Protheus.doc} SmTitTipo
Validação do tipo do título 

@param cMemCpo, character, tipo informado

@return boolean, se o tipo foi ou não aceita

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmTitTipo(cMemCpo, nTotParcs)
Local lRet := .T.

If !isDigit(cMemCpo) .And. nTotParcs > 1
	Help(2,"INVCAR", STR0005, STR0006)
	lRet := .F.
Endif

If lRet
	lRet := FVldCpo(cMemCpo, "Tipo")
EndIf

Return lRet

/*/{Protheus.doc} SmParcRepl
Atualização das parcelas, de acordo com mudanças no cabeçalho

@return boolean, se tudo deu certo durante a atualização

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmParcRepl()
Local lRet    := .T.
Local cF := ReadVar()
Local oIte := FWModelActive()
Local uParentV := &(cF)
Local cPrf
Local dVencBase
Local oCab
Local cTab
Local cF_
Local nLen
Local nI

cF   := SubStr(cF, at(">", cF) + 1)
cPrf := Left(cF, 3)
cF_  := SubStr(cF, 4)
cTab := FTable(cF)

If oIte != nil
	oCab := oIte:GetModel(cTab + "MASTER")
	oIte := oIte:GetModel(cTab + "DETAIL")
EndIf

If oIte != nil .And. !_ignore(cF_)
	If Type("aCols") != "A" .Or. Empty(aCols)
		If cF_ == "VALOR" .Or. cF_ == "FORMAPG"
			If cF_ == "FORMAPG"
				oCab:LoadValue(cPrf + "BANCO", Posicione("Z14", 1, uParentV, "Z14_BANCO"))
				oCab:LoadValue(cPrf + "AGENCIA", Z14->Z14_AGENCI)
				oCab:LoadValue(cPrf + "CONTA", Z14->Z14_CONTA)
				lRet := _roda(cTab, {{cPrf + "BANCO", Z14->Z14_BANCO};
							,{cPrf + "AGENCIA", Z14->Z14_AGENCI} ;
							,{cPrf + "CONTA", Z14->Z14_CONTA};
						}, oIte, @dVencBase, oCab)
				If lRet .And. !oIte:IsEmpty()
					lRet := oCab:SetValue(cPrf + "PAGO", Z14->Z14_AUTOPG)
				EndIf
			EndIf
			If !Empty(cF := oCab:GetValue(cPrf + "COND"))
				If !oCab:SetValue(cPrf + "COND", cF, .T.) 
					lRet := oCab:SetValue(cPrf + "COND", "", .T.)
				Endif
			EndIf
		Else
			lRet := _roda(cTab, {{cF, uParentV}}, oIte, @dVencBase, oCab)
		EndIf
	ElseIf cF_ == "VENCTO"
		If !oIte:IsDeleted() .And. oIte:GetLine() == 1 .And. oCab:GetValue(cF) != oIte:GetValue(cF)
			oCab:SetValue(cF, oIte:GetValue(cF))
		EndIf
	Endif
EndIf

Return lRet


SmParcRepl(cF, uParentV)

Return SmParcRepl(cF, uParentV)

//Função auxiliar para replicar campos do cabeçalho nos itens corretamente
Static Function _roda(cTab, aFs, oIte, dVencBase, oCab)
Local nLen  := oIte:GetQtdLine()
Local nFLen := Len(aFs)
Local lRet  := .T.
Local nI, nF

If !oIte:IsEmpty()
	For nI := 1 To nLen
		oIte:GoLine(nI)
		If !oIte:IsDeleted()
			For nF := 1 To nFLen
				If !(lRet := ParcRepl(aFs[nF, 1], aFs[nF, 2], oIte, cTab,,,, .T.,, @dVencBase))
					Exit
				EndIf
			Next
		EndIf
	Next
	oIte:GoLine(1)
	lRet := .T.
	mvc2mem(oCab, .T.)
Endif

Return lRet

Static Function ParcRepl(cF, uParentV, oIte, cAlias, dVencto, nParcValue, cParc, lInItem, nTotal, dVencBase)
Local oModel  := oIte:GetModel()
Local lRet    := .T.
Local cF_     := SubStr(cF, 4)
Local oCab

If oIte != nil .And. !_ignore(cF_)
	//Preenche os filhos com os dados do pai, com exceção da parcela, vencimento e valor
	If cF_ == "PARCELA"
		If cParc == nil
			lRet := .F.
		Else
			cParc := Soma1(cParc)
			oIte:LoadValue(cF, cParc)
		EndIf
	ElseIf cF_ == "VENCTO"
		If dVencto == nil
			//Mudança do vencimento da primeira parcela
			If lInItem
				If oIte:GetLine() == 1
					dVencBase := oIte:GetValue(cF)
					oIte:SetValue(cF, uParentV)
				Else
					oIte:SetValue(cF, uParentV + (oIte:GetValue(cF) - dVencBase))
				EndIf
			EndIf
		ElseIf !oIte:SetValue(cF, dVencto)
			lRet := .F.
		EndIf
	ElseIf cF_ == "VALOR" .Or. cF_ == "VALIRRF" .or. cF_ == "VLRDESC"
		If nParcValue == nil
			//Se o valor for alterado no cabeçalho, então as parcelas tem que ser desfeitas
			//O usuário terá que escolher a condição de pagamento de novo
			oCab := oModel:GetModel(cAlias + "MASTER")
			oCab:SetValue(FPrefix(cAlias) + "_COND", "")
		ElseIf cF_ == "VALOR"
			lRet := oIte:SetValue(cF, nParcValue)
		ElseIf !oIte:SetValue(cF, Round(uParentV * (nParcValue / nTotal), 2))
			lRet := .F.
		EndIf
	ElseIf oIte:GetValue(cF) != uParentV
		If _setValue(cF_)
			If !oIte:SetValue(cF, uParentV)
				lRet := .F.
			EndIf
		Else
			oIte:LoadValue(cF, uParentV)
		EndIf
	EndIf
Endif

Return lRet

Static Function _setValue(cField)
Default _setValue := {"NUM", "TIPO", "PESSOA", "SERIE", "CNAB", "VALOR"}

Return aScan(_setValue, cField) > 0

Static Function _ignore(cField)
Default _ignore := {"COND", "SALDO", "SEUNUM", "TOTPARC", "VENCORI", "VENCREA", "PAGO"}

Return aScan(_ignore, cField) > 0

Function SmUpdTitParent(oCab, cTab, aValor)
Local aArea
Local cPrf := FPrefix(cTab) + "_"
Local nValor
Local cChave
Local cParc
Local dVenco

If !Empty(cParc := oCab:GetValue(cPrf + "PARCELA")) .And. oCab:GetValue(cPrf + "SUBTIT") == 1 ;
	.And. (aValor[1] != oCab:GetValue(cPrf + "VALOR") ;
		.Or. aValor[2] != oCab:GetValue(cPrf + "VALIRRF") ;
		.Or. aValor[3] != oCab:GetValue(cPrf + "VENCTO"))
	//
	aArea := (cTab)->(GetArea())
	dbSelectArea(cTab)
	dbSetorder(1)
	cChave := oCab:GetValue(cPrf + "FILIAL") + oCab:GetValue(cPrf + "NUM") + Space(TamSX3(cPrf + "PARCELA")[1])
	cChave += oCab:GetValue(cPrf + "TIPO") + oCab:GetValue(cPrf + "PESSOA") + oCab:GetValue(cPrf + "SERIE")
	If cTab == "SE1"
		cChave += oCab:GetValue(cPrf + "FILORIG")
	EndIf
	If SMSeek(cChave)
		RecLock(cTab, .F.)
		nValor := oCab:GetValue(cPrf + "VALOR") - aValor[1]
		SmField(cPrf + "VALOR", SmField(cPrf + "VALOR") + nValor)
		SmField(cPrf + "VALIRRF", SmField(cPrf + "VALIRRF") + oCab:GetValue(cPrf + "VALIRRF") - aValor[2])
		If aValor[3] != oCab:GetValue(cPrf + "VENCTO")
			SmField(cPrf + "VENCTO", oCab:GetValue(cPrf + "VENCTO"))
			SmField(cPrf + "VENCORI", oCab:GetValue(cPrf + "VENCORI"))
			SmField(cPrf + "VENCREA", oCab:GetValue(cPrf + "VENCREA"))
		EndIf
		MSUnlock()
	Endif
	RestArea(aArea)
EndIf

Return 

/*/{Protheus.doc} SmVldTit
Função para validação de campos da SE1 e SE2

@param cAlias, character, "SE1" ou "SE2"

@return boolean, se o valor do campo foi aceito

@author thiago.santos
@since 01/11/2016
@version 1.0
/*/
Function SmVldTit(cAlias)
Local cPrf   := FPrefix(cAlias) + "_"
Local cField := ReadVar()
Local oModel := FWModelActive()
Local lRet   := .T.
Local oIte

If Right(cField, 5) == "_PAGO"
	If M->(&(cPrf + "PAGO")) == "1" .and. (Empty(M->(&(cPrf + "BANCO"))) .Or. Empty(M->(&(cPrf + "AGENCIA"))) .Or. Empty(M->(&(cPrf + "CONTA"))))
		lRet := .F.
		SmHelp(2, "operationDenied", "Não é permitido incluir uma conta como paga sem a conta bancária selecionada" ;
			, "Informe a conta bancária que será usada antes de marcar para pago")
	EndIf
	If lRet .And. oModel != nil
		oIte := oModel:GetModel(cAlias + "DETAIL")
		If !oIte:IsEmpty()
			lRet := oIte:SetValue(cPrf + "_PAGO", &(cField), 1)
		EndIf
	EndIf
EndIf

Return lRet

Function SmVldTitParc(oModel, cTab)
Local cPrf := FPrefix(cTab) + "_"
Local oCab := oModel:GetModel(cTab + "MASTER")
Local oIte := oModel:GetModel(cTab + "DETAIL")
Local lHasParc := .F.
Local lRet := .T.
Local nValor := 0
Local nI

If !oIte:IsEmpty() //Caso tenha parcelas
	For nI := 1 To oIte:GetQTDLine()
		If !oIte:IsDeleted(nI)
			nValor += oIte:GetValue(cPrf + "VALOR", nI)
			lHasParc := .T.
		EndIf
	Next

	If lHasParc .And. nValor != oCab:GetValue(cPrf + "VALOR")
		SmHelp(2,"PARCELAS", STR0008 + ApplyPict(cPrf + "VALOR", cTab, nValor), STR0009)
		lRet := .F.
	EndIf
EndIf

Return lRet

Function SmBxSubTit(cTab, nSaldo)
Local cPrf := FPrefix(cTab) + "_"
Local cChave
Local aArea
Local aRet

If SmField(cPrf + "SUBTIT") == 1 //Se for subtítulo
	aArea := (cTab)->(GetArea())
	dbSelectArea(cTab)
	dbSetorder(1)
	cChave := SmField(cPrf + "FILIAL") + SmField(cPrf + "NUM") + Space(TamSX3(cPrf + "PARCELA")[1])
	cChave += SmField(cPrf + "TIPO") + SmField(cPrf + "PESSOA") + SmField(cPrf + "SERIE")
	If SMSeek(cChave)
		If cTab == "SE1"
			cChave += SmField(cPrf + "FILORIG")
		EndIf
		RecLock(cTab, .F.)
		If SmParcsOpen(cTab, @aRet)
			SmField(cPrf + "SUBTIT", 0)
		Else
			SmField(cPrf + "SUBTIT", IIF(aRet[2] > 0, 2, 3))
		EndIf
		MSUnlock()
	EndIf
	RestArea(aArea)
EndIf

Return

Function SmParcsOpen(cTab, aRet)
Local nSelect := Select()
Local cPrf := FPrefix(cTab) + "_"
Local lRet := .T.
Local cTmp
If (cTab)->(SmField(cPrf + "TOTPARC")) > 1
#IFDEF TOP
	cTmp := "SELECT SUM(" + cPrf + "VALOR) VALOR, SUM(" + cPrf + "SALDO) SALDO";
		+	" FROM " + cTab ;
		+	" WHERE " + SmSubRegFil(cTab, SmField(cPrf + "FILIAL")) ;
		+	" and " + cPrf + "NUM = " + Any2DBStr(SmField(cPrf + "NUM")) ;
		+	" and " + cPrf + "PARCELA != ''" ;
		+	" and " + cPrf + "TIPO = " + Any2DBStr(SmField(cPrf + "TIPO")) ;
		+	" and " + cPrf + "PESSOA = " + Any2DBStr(SmField(cPrf + "PESSOA")) ;
		+	" and " + cPrf + "SERIE = " + Any2DBStr(SmField(cPrf + "SERIE")) ;
		+	" and " + cPrf + "SUBTIT = 1"
	If cTab == "SE1"
		cTmp +=	" and " + cPrf + "FILORIG = " + Any2DBStr(SmField(cPrf + "FILORIG"))
	EndIf
	If !Empty(cTmp := SmSQLExec(cTmp, cTab))
		If SmHasResult()
			aRet := { VALOR, SALDO }
			lRet := VALOR == SALDO
		EndIf
		dbCloseArea()
	EndIf
#ELSE
	dbSelectArea(cTab)
	cTmp := cPrf + "FILIAL = ?" + cPrf + "FILIAL?" ;
		+	" .and. " + cPrf = "NUM = ?" + cPrf + "NUM?" ;
		+	" .and. " + cPrf = "PARCELA != ''" ;
		+	" .and. " + cPrf = "TIPO = ?" + cPrf + "TIPO?" ;
		+	" .and. " + cPrf = "PESSOA = ?" + cPrf + "PESSOA?" ;
		+	" .and. " + cPrf = "SERIE = ?" + cPrf + "SERIE?" ;
		+	" .and. " + cPrf = "SUBTIT = 1"
	If cTab == "SE1"
		cTmp +=	" .and. " + cPrf = "FILORIG = ?" + cPrf + "FILORIG?"
	EndIf
	aRet := XSELECT #SUM(SmField(cPrf + "VALOR")), #SUM(SmField(cPrf + "SALDO")) ;
				FROM ( TAB &cTab ;
					ORDER 1 ;
					WHERE &cTmp ;
				)
	If !Empty(aRet)
		lRet := aRet[1] == aRet[2]
	EndIf
#ENDIF
Endif
dbSelectArea(nSelect)

Return lRet

/*/{Protheus.doc} Z14SQLForm
Função para montar filtro de querystring entre Z14 e SE6, para obter condições de pagamento
que condizem com as restrições da forma de pagamento

@param cFormId, character, Id da forma de pagamento
@param cParent, character, tabela pai

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function Z14SQLForm(cFormId, cParent)
Local cRet := "EXISTS (SELECT * FROM Z15 "

cRet += "WHERE " + SmSubRegFil("Z15",, cParent)
cRet += " and Z15_CODIGO = " + Any2BDStr(cFormId)

If Type("value") != "C"
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Ao usar o parâmetro paymentFormId, é obrigatório usar também o value"
EndIf

cRet += " and Z15_MINVAL <= " + cValToChar(Val(value))
cRet += " and Z15_COND = E6_CODCND"
cRet += ")"

Return cRet

/*/{Protheus.doc} SmVldOldTit
Validações para que títulos lançados com o novo parcelamento não possam ser manipulados pela rotina antiga

@param cTab, character, Tabela: SE1 ou SE2
@return boolean, Se o registro pode ou não ser manipualdo

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmVldOldTit(cTab)
Local cPrf := FPrefix(cTab) + "_"
Local lRet := .F.

If (cTab)->(SmField(cPrf + "SUBTIT")) == 1 ;
	.Or. (cTab)->(SmField(cPrf + "TOTPARC")) > 1
	//
	SmHelp(2,"M020TudOk", STR0010, STR0011)
Else
	lRet := .T.
EndIf

Return lRet

/*/{Protheus.doc} SmJsnNextCode
Função para definir auto-numeração de contas a pagar e receber.
Esta função foi criada para não ser necessário definir a numeração a partir de chamadas REST

@param cTab, chracter, Tabela a se definir a auto numeração
@param cTipo, character ou object, Tipo da conta. Esse parâmetro tb pode receber um objeto que seria o JSON vindo do REST. neste caso, o valor dos outros parâmetros é calcualdo baseado nele
@param cPessoa, character, código da pessoa. Apenas se cTipo for caracter
@param cSerie, character Série da conta. Apenas se cTipo for caracter

@return character, nulo caso nenhum código tenha sido calculado, ou o próximo código de numeração de conta

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmJsnNextCode(cTab, cTipo, cPessoa, cSerie)
Local aArea
Local aContent
Local cPrf      := FPrefix(cTab)
Local nTamTipo  := TamSX3(cPrf + "_TIPO")[1]
Local nTamPess  := TamSX3(cPrf + "_PESSOA")[1]
Local nTamSeri  := TamSX3(cPrf + "_SERIE")[1]
Local cOper     := "post"
Local cInicial
Local cRet

If ValType(cTipo) == "O"
	aContent := cTipo
	cOper    := Lower(cPessoa)
	cTipo    := aContent[#"type"]
	cPessoa  := aContent[#"personId"]
	cSerie   := aContent[#"series"]
EndIf

If cOper == "post"
	Default cTipo  := "3"
	Default cSerie := ""
	cTipo    := PADR(cTipo, nTamTipo)
	cPessoa  := PADR(cPessoa, nTamPess)
	cSerie   := PADR(cSerie, nTamSeri)
	
	If (cTab == "SE1" .Or. cTab == "SE2") .And. !Empty(cTipo) .And. !Empty(cPessoa)
		aArea := GetAreas({"SE1"})
		cRet := cInicial := GetSX8Num(cTab, cPrf + '_NUM', xFilial(cTab) + cPrf + '_NUM')
		dbSelectArea(cTab)
		dbSetorder(1)
		//E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE+E1_FILORIG
		If dbSeek(xFilial(cTab) + cRet + cTipo + cPessoa + cSerie)
			ConfirmSX8()
			cRet := GetSX8Num(cTab, cPrf + '_NUM', xFilial(cTab) + cPrf + '_NUM')
			While cRet > cInicial .And. dbSeek(xFilial(cTab) + cRet + cTipo + cPessoa + cSerie)
				cRet := GetSX8Num(cTab, cPrf + '_NUM', xFilial(cTab) + cPrf + '_NUM')
				ConfirmSX8()
			EndDo
			If cRet > cInicial
				SMTHROW TYPE "CLIENTERROR" ERROR "Número máximo de títulos atingiso para esse tipo, pessoa e série"
			EndIf
		EndIf
		If !Empty(aContent)
			aContent[#'code'] := cRet
		EndIf
		RestAreas(aArea)
	EndIf
EndIf

Return cRet

/*/{Protheus.doc} SmGrvNextCode
Função para tratar a confirmação ou cancelamento de auto numeração
Esta função depende da existência da variável privada cNextCode. Caso ela não exista,
assume-se que não houve tratamento de auto-numeração

@param lConfirm, boolean, se deve confirmar ou cancelar a auto-numeração
@param cCode, character, Código que foi gravado. Se for diferente de cNextCode, a auto-numeração é cancelada

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmGrvNextCode(lConfirm, cCode)

If Type("cNextCode") != "U"
	If lConfirm .And. cNextCode == cCode
		ConfirmSX8()
	Else
		RollBackSX8()
	Endif
EndIf

Return

/*/{Protheus.doc} SMFILSE6
Função usada pela consulta padrão de condição de pagamento para filtrar registros
não compatíveis com a forma de pagamento selecionada

@return boolean, se a condição de pagamento é aceita

@author thiago.santos
@since 02/06/2016
@version 1.0
/*/
Function SMFILSE6()
Local lRet   := .T.
Local oModel := FWModelActive()
Local cForma
Local nTotal

If oModel != nil
	If oModel:GetId() == "SM4M030" .Or. oModel:GetId() == "SM4M010"
		cForma := oModel:GetValue(IIF(oModel:GetId() == "SM4M030", "SF2FINANC", "SC5FINANC"), "FIN_FORMA")
		nTotal := IIf(MafisFound("NF"), MaFisRet(,"NF_BASEDUP"), 0)
	ElseIf  oModel:GetId() == "SM1M010MVC"
		cForma := oModel:GetValue("SE1MASTER", "E1_FORMAPG")
		nTotal := oModel:GetValue("SE1MASTER", "E1_VALOR")
	ElseIf  oModel:GetId() == "SM1M020MVC"
		cForma := oModel:GetValue("SE2MASTER", "E2_FORMAPG")
		nTotal := oModel:GetValue("SE2MASTER", "E2_VALOR")
	EndIf
EndIf

If !Empty(cForma)
	//Cache para não prejudicar a performance
	If Empty(_LastForma) .or. _LastForma[1] != cForma
		FWFreeObj(_LastForma)
		_LastForma := {cForma, SmInfFPag(cForma)}
	EndIf

	lRet := (aScan(_LastForma[2], {|a| a[3] == SE6->E6_CODCND .And. a[4] <= nTotal}) > 0)
EndIf

Return lRet

/*/{Protheus.doc} SMFILZ1819
Função usada pela consulta padrão de condição de pagamento para filtrar registros
não compatíveis com a forma de pagamento selecionada

@return boolean, se a bandeira ou operadora é aceita, baseada no que foi pedido

@author paulo.barbosa
@since 26/07/2016
@version 1.0
/*/
Function SMFILZ1819(cTab, cCodigo, cForma, oDados)
Local lRet   := .T.
Local oModel := FWModelActive()

If oModel != nil .And. Empty(cForma)
	If oModel:GetId() == "SM4M030" .Or. oModel:GetId() == "SM4M010"
		cForma := oModel:GetValue(IIF(oModel:GetId() == "SM4M030", "SF2FINANC", "SC5FINANC"), "FIN_FORMA")
		cBandCa := oModel:GetValue(IIF(oModel:GetId() == "SM4M030", "SF2FINANC", "SC5FINANC"), "FIN_BANDCA")
		cOperPg := oModel:GetValue(IIF(oModel:GetId() == "SM4M030", "SF2FINANC", "SC5FINANC"), "FIN_OPERPG")
	ElseIf  oModel:GetId() == "SM1M010MVC"
		cForma := oModel:GetValue("SE1MASTER", "E1_FORMAPG")
		cBandCa := oModel:GetValue("SE1MASTER", "E1_BANDCA")
		cOperPg := oModel:GetValue("SE1MASTER", "E1_OPERPG")
	ElseIf  oModel:GetId() == "SM1M020MVC"
		cForma := oModel:GetValue("SE2MASTER", "E2_FORMAPG")
		cBandCa := oModel:GetValue("SE2MASTER", "E2_BANDCA")
		cOperPg := oModel:GetValue("SE2MASTER", "E2_OPERPG")
	ElseIf IsInCallStack("ParcelaReR")
		cForma := oDados[#"paymentFormId"]
		cBandCa := oDados[#"cardBrandId"]
		cOperPg := oDados[#"paymentProviderId"]
	EndIf
EndIf

If !Empty(cForma)
	//Cache para não prejudicar a performance - armazena bandeiras de cartão e operadoras de pagamento
	//para a forma de pagamento selecionada, até que ela seja alterada
	If Empty(_BandOper) .or. _BandOper[1] != cForma
		FWFreeObj(_BandOper)
		_BandOper := {cForma, SmBandOper(cForma)}
	EndIf
	
	If cTab == "Z18"
		If !Empty(cCodigo)
			lRet := aScan(_BandOper[2,1], cCodigo) > 0
		Else
			lRet := aScan(_BandOper[2,1], Z12_CODIGO) > 0
		EndIf
	ElseIf cTab == "Z19"
		If !Empty(cCodigo)
			lRet := aScan(_BandOper[2,2], cCodigo) > 0
		Else
			lRet := aScan(_BandOper[2,2], Z13_CODIGO) > 0
		EndIf
	EndIf
Else
	lRet := .F.
EndIf

Return lRet

Function SmBandOper(cForma)
Local aRet := {}
Local aAux := {}
Local cCursor
#IFDEF TOP
Local aArea := GetArea()
Local cSQL

cSQL := "SELECT Z18_BANDCA FROM Z18 WHERE Z18_FILIAL = '" + xFilial("Z18") + "' and Z18_CODIGO = " + Any2DBStr(cForma)

cCursor := SmSQLExec(cSQL, "Z18")

If !Empty(cCursor)
	If SmHasResult()
		aAux := {}
		SCAN
			aAdd(aAux, Z18_BANDCA)
		ENDSCAN
	EndIf
	dbCloseArea()
EndIf

aAdd(aRet, aAux)

cSQL := "SELECT Z19_OPERPG FROM Z19 WHERE Z19_FILIAL = '" + xFilial("Z19") + "' and Z19_CODIGO = " + Any2DBStr(cForma)

cCursor := SmSQLExec(cSQL, "Z18")

If !Empty(cCursor)
	If SmHasResult()
		aAux := {}
		SCAN
			aAdd(aAux, Z19_OPERPG)
		ENDSCAN
	EndIf
	dbCloseArea()
EndIf

aAdd(aRet, aAux)

RestArea(aArea)
#ELSE

aAux := XSELECT #(Z18->Z18_BANDCA) ;
		FROM (TAB Z18 ;
			ORDER 1 ;
			WHERE Z18_FILIAL == ?xFilial("Z18")? ;
				.AND. Z18_CODIGO == ?cForma? ;
		) PARAMS {{"cForma", cForma}}

aAdd(aRet, aAux)

aAux := XSELECT #(Z19->Z19_OPERPG) ;
		FROM (TAB Z19 ;
			ORDER 1 ;
			WHERE Z19_FILIAL == ?xFilial("Z19")? ;
				.AND. Z19_CODIGO == ?cForma? ;
		) PARAMS {{"cForma", cForma}}
#ENDIF

Return aRet