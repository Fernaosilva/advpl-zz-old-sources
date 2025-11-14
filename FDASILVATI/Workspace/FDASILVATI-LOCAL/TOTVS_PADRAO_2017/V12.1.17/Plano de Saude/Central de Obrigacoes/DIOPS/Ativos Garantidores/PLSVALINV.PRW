#Include 'totvs.ch'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSVALINV

Funcao de validacao das regras do quadro ativos de investimento da DIOPS

@author timoteo.bega
@since 24/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSVALINV()
	Local cFuncao				:=	""
	Local cMsgErro				:= ""
	Local nRegras				:= 0
	Local aRetorno				:= {}
	Default aItensRegras	:= {'A'}

	If existeBalDIOPS(,,B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO)

		For nRegras := 1 TO Len(aItensRegras)

			cFuncao := "AtvGarInv" + aItensRegras[nRegras] + "()"
			lRetorno := &cFuncao
			aAdd(aRetorno,{aItensRegras[nRegras],lRetorno})

		Next nFor
	
	Else

		cMsgErro	:= "Balancete para o compromisso " + allTrim(B3D->B3D_CODIGO) + " do ano " + allTrim(B3D->B3D_ANO) + ", não encontrado. Por favor, enviar."
		aAdd(aRetorno,{cMsgErro,.F.})

	EndIf

Return aRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AtvGarInvA

Funcao de validacao item A: Verifica se o valor do quadro bate com a conta 1221 do Balancete 

@author timoteo.bega
@since 27/10/2017
/*/
//--------------------------------------------------------------------------------------------------
Function AtvGarInvA()
	Local cConta	:= ""
	Local cSql		:= ""
	Local cAliTrb	:= GetNextAlias()
	Local nVlrBal	:= 0//Valor conta no balancete
	Local nVlrAtv	:= 0//Valor da idade do saldo ativo

//Pega o valor do balancete
	cConta	:= "'1221'"
	cSql := RetornaConsulta(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO,1,'A',cConta)
	nVlrBal := RetornaValor(cAliTrb,cSql)

//Pega o valor do ativo de investimento
	cConta	:= ""
	cSql := RetornaConsulta(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO,2,'A',cConta)
	nVlrAtv := RetornaValor(cAliTrb,cSql)

	If nVlrBal = nVlrAtv
		lRetorno := .T.
	Else
		lRetorno := .F.
	EndIf

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetornaValor

Funcao criada para executar a query e retornar o valor do balancete ou do evento da idade de saldo

@author timoteo.bega
@since 27/10/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function RetornaValor(cAliTrb,cSql)
	Local nValor		:= 0
	Default cAliTrb	:= GetNextAlias()
	Default cSql		:= ''

	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAliTrb,.F.,.T.)

	If !(cAliTrb)->(Eof())
		nValor := (cAliTrb)->VALOR
	EndIf

	(cAliTrb)->(dbCloseArea())

Return nValor

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetornaConsulta

Funcao criada montar as consultas de validacao 

@author timoteo.bega
@since 27/10/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function RetornaConsulta(cCodOpe,cCodObr,cAnoCmp,cCdComp,nOpcTab,cTeste,cConta)
	Local cSql			:= ""
	Local cCampo		:= ""
	Local cTabela		:= ""
	Local cFilTab		:= ""
	Default cCodOpe	:= ""
	Default cCodObr	:= ""
	Default cAnoCmp	:= ""
	Default cCdComp	:= ""
	Default nOpcTab	:= 1//1 - Balancete - B8A, 2 - Ativos de Investimento - B8D
	Default cTeste	:= "A"
	Default cConta	:= ""

//Opcao da tabela
	If nOpcTab == 1
		cTabela	:= RetSqlName('B8A')
		cFilTab	:= xFilial('B8A')
	ElseIf nOpcTab == 2
		cTabela	:= RetSqlName('B8D')
		cFilTab	:= xFilial('B8D')
	EndIf

//Definicao de campos 
	If nOpcTab == 1//Campos do Balancete - B8A

		cCampo := "SUM(B8A_SALFIN)"

	ElseIf nOpcTab == 2//Campos da Idade do Saldo Ativo - B3D

		Do Case
		Case cTeste == "A"
			cCampo	:= "SUM(B8D_VLRCON)"
		OtherWise
			cCampo	:= ""
		EndCase

	EndIf

//Montagem da consulta
	If nOpcTab == 1
		cSql := "SELECT " + cCampo + " VALOR FROM " + cTabela + " WHERE B8A_FILIAL='" + cFilTab + "' AND B8A_CODOPE='" + cCodOpe + "' AND B8A_CODOBR='" + cCodObr + "' AND B8A_ANOCMP='" + cAnoCmp + "' AND B8A_CDCOMP='" + cCdComp + "' AND B8A_CONTA IN (" + cConta + ") AND D_E_L_E_T_=' '"
	Else
		cSql := "SELECT " + cCampo + " VALOR FROM " + cTabela + " WHERE B8D_FILIAL='" + cFilTab + "' AND B8D_CODOPE='" + cCodOpe + "' AND B8D_CODOBR='" + cCodObr + "' AND B8D_ANOCMP='" + cAnoCmp + "' AND B8D_CDCOMP='" + cCdComp + "' AND D_E_L_E_T_=' ' "
	EndIf
	cSql := ChangeQuery(cSql)

Return cSql