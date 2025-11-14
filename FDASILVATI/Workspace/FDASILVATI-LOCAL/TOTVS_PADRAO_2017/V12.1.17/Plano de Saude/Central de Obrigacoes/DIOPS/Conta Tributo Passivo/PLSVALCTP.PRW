#Include 'totvs.ch'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CtaTrPas01

Funcao de validacao do quadro conta tributo passivo verifica se a conta existe no balancte

@author timoteo.bega
@since 27/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Function CtaTrPas01(cConta)
    Local lRetorno  := .T.
    Local cSql      := ""
    Default cConta  := ""
    
    If Empty(cConta)
    	cConta := BUY->BUY_CONTA
    EndIf

    lRetorno := ExisteContaBal(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO,cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CtaTrPas02

Funcao de validacao do quadro conta tributo passivo verifica se o saldo bate com o saldo da conta no balancete

@author timoteo.bega
@since 27/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Function CtaTrPas02(cConta)
	Local cSql		:= ""
	Local cAliTrb	:= GetNextAlias()
	Local nVlrBal	:= 0//Valor conta no balancete
	Local nVlrCTP	:= 0//Valor da Conta Tributo Passivo
    Local lRetorno  := .F.
	Default cConta	:= ""
    
    If Empty(cConta)
    	cConta := BUY->BUY_CONTA
    EndIf

    If ExisteContaBal(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO,cConta)

	    //Pega o valor do balancete
    	cSql := RetornaConsulta(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO,1,'A',cConta)
	    nVlrBal := RetornaValor(cAliTrb,cSql)

    	//Pega o valor do quadro conta tributo passivo
	    cSql := RetornaConsulta(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO,2,'A',cConta)
    	nVlrCTP := RetornaValor(cAliTrb,cSql)

    	If nVlrBal = nVlrCTP
	    	lRetorno := .T.
    	Else    
	    	lRetorno := .F.
    	EndIf

    EndIf

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CtaTrPas03

Funcao de validacao do quadro conta tributo verifica se a somatoria dos saldos bate com a conta 1319

@author timoteo.bega
@since 27/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Function CtaTrPas03(cConta)
	Local cSql		:= ""
	Local cAliTrb	:= GetNextAlias()
	Local nVlrBal	:= 0//Valor conta no balancete
	Local nVlrCTP	:= 0//Valor da Conta Tributo Passivo
    Local lRetorno  := .F.
	Default cConta	:= ""
    
    If Empty(cConta)
    	cConta := BUY->BUY_CONTA
    EndIf

    If ExisteContaBal(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO,cConta)

    	//Pega o valor do balancete
	    cSql := RetornaConsulta(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO,1,'A',cConta)
    	nVlrBal := RetornaValor(cAliTrb,cSql)

	    //Pega o valor do quadro tributo passivo
    	cSql := RetornaConsulta(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO,2,'A',"")
	    nVlrCTP := RetornaValor(cAliTrb,cSql)

	    If nVlrBal = nVlrCTP
		    lRetorno := .T.
    	Else
	    	lRetorno := .F.
	    EndIf

    EndIf

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExisteContaBal

Funcao de validacao do quadro conta tributo verifica se a conta existe no balancete

@author timoteo.bega
@since 27/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ExisteContaBal(cCodOpe,cCodObr,cAnoCmp,cCdComp,cConta)
	Local cSql	:= ""
	Local lRet	:= .F.
	Local cAliasN := getNextAlias()

	cSql := "SELECT B8A_CONTA FROM " + RetSqlName("B8A") + " WHERE B8A_FILIAL='" + xFilial("B8A") + "' AND B8A_CODOPE='" + cCodOpe + "' AND B8A_CODOBR='" +cCodObr+ "' AND B8A_ANOCMP='" +cAnoCmp+ "' "
	cSql += "AND B8A_CDCOMP='" +cCdComp+ "' AND B8A_CONTA='" +cConta+ "' AND D_E_L_E_T_ = ''"
	cSql := ChangeQuery(cSql)
	
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAliasN,.F.,.T.)
	
	lRet := !(cAliasN)->(Eof())

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetornaConsulta

Funcao criada montar as consultas de validacao 

@author timoteo.bega
@since 27/10/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function RetornaConsulta(cCodOpe,cCodObr,cAnoCmp,cCdComp,nOpcTab,cTeste,cConta)
	Local cSql		:= ""
	Local cCampo	:= ""
	Local cTabela	:= ""
	Local cFilTab	:= ""
	Default cCodOpe	:= ""
	Default cCodObr	:= ""
	Default cAnoCmp	:= ""
	Default cCdComp	:= ""
	Default nOpcTab	:= 1//1 - Balancete - B8A, 2 - Conta Tributo Passivo - BUY
	Default cTeste	:= "A"
	Default cConta	:= ""

	//Opcao da tabela
	If nOpcTab == 1
		cTabela	:= RetSqlName('B8A')
		cFilTab	:= xFilial('B8A')
	ElseIf nOpcTab == 2
		cTabela	:= RetSqlName('BUY')
		cFilTab	:= xFilial('BUY')
	EndIf

	//Definicao de campos 
	If nOpcTab == 1//Campos do Balancete - B8A

		cCampo := "SUM(B8A_SALFIN)"

	ElseIf nOpcTab == 2//Campos da Idade do Saldo Ativo - B3D

		Do Case
		Case cTeste == "A"
			cCampo	:= "SUM(BUY_SLDFIN)"
		OtherWise
			cCampo	:= ""
		EndCase

	EndIf

	//Montagem da consulta
	If nOpcTab == 1
		cSql := "SELECT " + cCampo + " VALOR FROM " + cTabela + " WHERE B8A_FILIAL='" + cFilTab + "' AND B8A_CODOPE='" + cCodOpe + "' AND B8A_CODOBR='" + cCodObr + "' AND B8A_ANOCMP='" + cAnoCmp + "' AND B8A_CDCOMP='" + cCdComp + "' AND B8A_CONTA IN (" + cConta + ") AND D_E_L_E_T_=' '"
	Else
		cSql := "SELECT " + cCampo + " VALOR FROM " + cTabela + " WHERE BUY_FILIAL='" + cFilTab + "' AND BUY_CODOPE='" + cCodOpe + "' AND BUY_CODOBR='" + cCodObr + "' AND BUY_ANOCMP='" + cAnoCmp + "' AND BUY_CDCOMP='" + cCdComp + "' "
        If !Empty(cConta)
            cSql += " AND BUY_CONTA = '" + cConta + "'"
        EndIf
        cSql += " AND D_E_L_E_T_=' ' "
	EndIf
	cSql := ChangeQuery(cSql)

Return cSql

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetornaValor

Funcao criada para executar a query e retornar o valor do balancete ou da conta corrente do cooperado

@author timoteo.bega
@since 27/10/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function RetornaValor(cAliTrb,cSql)
	Local nValor	:= 0
	Default cAliTrb	:= GetNextAlias()
	Default cSql	:= ''

	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAliTrb,.F.,.T.)

	If !(cAliTrb)->(Eof())
		nValor := (cAliTrb)->VALOR
	EndIf

	(cAliTrb)->(dbCloseArea())

Return nValor