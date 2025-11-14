#Include 'totvs.ch'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDINT01

Fonte criado para implementacao das regras de validacao da DIOPS quadro Intercâmbio Eventual

@return lRetorno	aRetorno - array com log de erros

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSVALINEV(aItensRegras,nB8URecno)
	Local cFuncao			:= ""
	Local nRegras			:= 0
	Local aRetorno			:= {}
	Default aItensRegras	:= {'1','2','3','4' }
	Default nB8URecno		:= 0

	If ExisteBalDIOPS(,,B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_CODIGO, B3D->B3D_ANO)

		For nRegras := 1 TO Len(aItensRegras)
		
			cFuncao := "PLVLDINT0" + aItensRegras[nRegras] + "(" + AllTrim(Str(nB8URecno)) + ")"
			lRetorno := &cFuncao
			aAdd(aRetorno,{aItensRegras[nRegras],lRetorno})
		
		Next nFor

	Else

		cMsgErro	:= "Balancete para o compromisso " + allTrim(B3D->B3D_CODIGO) + " do ano " + allTrim(B3D->B3D_ANO) + ", não encontrado. Por favor, enviar."
		aAdd(aRetorno,{cMsgErro,.F.})

	EndIf

Return aRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDINT01

Funcao criada para validar Critica IE01
Somatório dos itens (a) A Receber de Operadora de Planos - Médico-Hospitalar - Conta 124119022

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDINT01()
	Local lRetorno	:= .F.
	Local cTipCob	:= '1'		// Med/Hosp
	Local cTipo		:= '1'		// a Receber
	Local cConta	:= '124119029'

	lRetorno	:= PLVLDINTGe(cTipCob, cTipo, cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDINT02

Funcao criada para validar Critica IE02
Somatório dos itens (b) A Receber de Operadora de Planos - Odontológica - Conta 124119029

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDINT02()
	Local lRetorno	:= .F.
	Local cTipCob	:= '2'		// Odonto
	Local cTipo		:= '1'		// a Receber
	Local cConta	:= '124129029'

	lRetorno	:= PLVLDINTGe(cTipCob, cTipo, cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDINT03

Funcao criada para validar Critica IE03
Somatório dos itens (c) A pagar para Operadora de Planos - Médico-Hospitalar - 211129033

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDINT03()
	Local lRetorno	:= .F.
	Local cTipCob	:= '1'		// Med/Hosp
	Local cTipo		:= '2'		// a Pagar
	Local cConta	:= '211119033'

	lRetorno	:= PLVLDINTGe(cTipCob, cTipo, cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDINT04

Funcao criada para validar Critica IE04
Somatório dos itens (d) A pagar para Operadora de Planos - Odontológica - 211119033

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDINT04()
	Local lRetorno	:= .F.
	Local cTipCob	:= '2'		// Odonto
	Local cTipo		:= '2'		// a Pagar
	Local cConta	:= '211129033'

	lRetorno	:= PLVLDINTGe(cTipCob, cTipo, cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDINTGe

Funcao criada para validar Critica CA03
Somatório dos itens referente a Cobertura Assitencial diverge do total da conta do tipo de Produto Saúde.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author Roger C
@since 22/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDINTGe(cTipCob, cTipo, cConta, oModel)
	Local lRet := .T.
	Local cSql 	:= ""
	Local cCodOpe := ""
	Local cCodObr := ""
	Local cAnoCmp := ""
	Local cCdComp:= ""
	Local nSldCob	:= 0

	Default oModel := Nil
	Default cTipo	:= ''
	Default cTipCob	:= ''
	Default cConta	:= ''
	
	If Empty(cTipCob+cTipo+cConta)
		Return(.F.)
	EndIf

	If oModel == Nil
		cCodOpe := AllTrim(B3D->B3D_CODOPE)
		cCodObr := AllTrim(B3D->B3D_CDOBRI)
		cAnoCmp := AllTrim(B3D->B3D_ANO)
		cCdComp := AllTrim(B3D->B3D_CODIGO)
	Else
		cCodOpe	:= AllTrim(oModel:GetValue( 'B8UMASTER', 'B8U_CODOPE' ))
		cCodObr	:= AllTrim(oModel:GetValue( 'B8UMASTER', 'B8U_CODOBR' ))
		cAnoCmp	:= AllTrim(oModel:GetValue( 'B8UMASTER', 'B8U_ANOCMP' ))
		cCdComp := AllTrim(oModel:GetValue( 'B8UMASTER', 'B8U_CDCOMP' ))
	EndIf

	cSql := " SELECT SUM(B8U_SALDO) SALDO "
	cSql += "	FROM " + RetSqlName("B8U")
	cSql += "	WHERE B8U_FILIAL = '" + xFilial("B8U") + "' "
	cSql += "			AND B8U_CODOPE = '" + cCodOpe + "' "
	cSql += "			AND B8U_CODOBR = '" + cCodObr + "' "
	cSql += "			AND B8U_ANOCMP = '" + cAnoCmp + "' "
	cSql += "			AND B8U_CDCOMP = '" + cCdComp + "' "
	cSql += "			AND B8U_TIPO   = '" + cTipo   + "' "
	cSql += "			AND B8U_TIPCOB = '" + cTipCob + "' "
	cSql += " 			AND D_E_L_E_T_ = ' ' "
		
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCON",.F.,.T.)

	If !TRBCON->(Eof()) .And. TRBCON->SALDO > 0
		// Se há dados sobre o quadro, guarda valor para comparação com a conta	
		nSldCob	:= TRBCON->SALDO
	
	Else
		// Se nao há dados sobre o quadro, aborta validação retornando Verdadeiro
		TRBCON->(dbCloseArea())
		Return(.T.)

	EndIf
	TRBCON->(dbCloseArea())

	cSql := " SELECT B8A_SALFIN "
	cSql += "	FROM " + RetSqlName("B8A")
	cSql += "	WHERE B8A_FILIAL = '" + xFilial("B8A") + "' "
	cSql += "			AND B8A_CODOPE = '" + cCodOpe + "' "
	cSql += "			AND B8A_CODOBR = '" + cCodObr + "' "
	cSql += "			AND B8A_ANOCMP = '" + cAnoCmp + "' "
	cSql += "			AND B8A_CDCOMP = '" + cCdComp + "' "
	cSql += "			AND B8A_CONTA  = '" + cConta + "' "
	cSql += " 			AND D_E_L_E_T_ = ' ' "
		
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCON",.F.,.T.)

	If !TRBCON->(Eof())
		lRet := ( ABS(TRBCON->B8A_SALFIN) == nSldCob )
	Else
		lRet	:= Iif(nSldCob > 0,.F.,.T.)
	EndIf
	TRBCON->(dbCloseArea())
	 
Return lRet