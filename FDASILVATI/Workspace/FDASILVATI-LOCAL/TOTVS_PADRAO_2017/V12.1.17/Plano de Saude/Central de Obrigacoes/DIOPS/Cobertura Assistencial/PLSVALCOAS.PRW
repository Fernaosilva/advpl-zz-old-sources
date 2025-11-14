#Include 'totvs.ch'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDCOA01

Fonte criado para implementacao das regras de validacao da DIOPS quadro COBERTURA ASSISTENCIAL

@return lRetorno	aRetorno - array com log de erros

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSVALCOAS(aItensRegras,nB8IRecno)
	Local cFuncao				:=	""
	Local nRegras				:= 0
	Local aRetorno				:= {}
	Default aItensRegras	:= {'1','2','3','4','5','6' }
	Default nB8IRecno		:= 0

	If ExisteBalDIOPS(,,B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO)

		For nRegras := 1 TO Len(aItensRegras)
		
			cFuncao := "PLVLDCOA0" + aItensRegras[nRegras] + "(" + AllTrim(Str(nB8IRecno)) + ")"
			lRetorno := &cFuncao
			aAdd(aRetorno,{aItensRegras[nRegras],lRetorno})
		
		Next nFor

	Else

		cMsgErro	:= "Balancete para o compromisso " + allTrim(B3D->B3D_CODIGO) + " do ano " + allTrim(B3D->B3D_ANO) + ", não encontrado. Por favor, enviar."
		aAdd(aRetorno,{cMsgErro,.F.})

	EndIf

Return aRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDCOA01

Funcao criada para validar Critica CA01
Somatório dos itens referente a Planos IFAL não confere com o total da conta 41111101.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDCOA01()
	Local lRetorno	:= .F.
	Local cPlano	:= 'IFAL'
	Local cConta	:= '41111101'

	lRetorno	:= PlVldCoAGe(cPlano, cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDCOA02

Funcao criada para validar Critica CA02
Somatório dos itens referente a Planos IFPL não confere com o total da conta 41111102.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDCOA02()
	Local lRetorno	:= .F.
	Local cPlano	:= 'IFPL'
	Local cConta	:= '41111102'

	lRetorno	:= PlVldCoAGe(cPlano, cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDCOA03

Funcao criada para validar Critica CA03
Somatório dos itens referente a Planos PLAL não confere com o total da conta 41111103.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDCOA03()
	Local lRetorno	:= .F.
	Local cPlano	:= 'PLAL'
	Local cConta	:= '41111103'

	lRetorno	:= PlVldCoAGe(cPlano, cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDCOA04

Funcao criada para validar Critica CA04
Somatório dos itens referente a Planos PLAP não confere com o total da conta 41111104.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDCOA04()
	Local lRetorno	:= .F.
	Local cPlano	:= 'PLAP'
	Local cConta	:= '41111104'

	lRetorno	:= PlVldCoAGe(cPlano, cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDCOA05

Funcao criada para validar Critica CA05
Somatório dos itens referente a Planos PCEA não confere com o total da conta 41111105.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDCOA05()
	Local lRetorno	:= .F.
	Local cPlano	:= 'PCEA'
	Local cConta	:= '41111105'

	lRetorno	:= PlVldCoAGe(cPlano, cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDCOA06

Funcao criada para validar Critica CA06
Somatório dos itens referente a Planos PCEL não confere com o total da conta 41111106.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDCOA06()
	Local lRetorno	:= .F.
	Local cPlano	:= 'PCEL'
	Local cConta	:= '41111106'

	lRetorno	:= PlVldCoAGe(cPlano, cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlVldCoAGe

Funcao criada para validar Critica CA03
Somatório dos itens referente a Cobertura Assitencial diverge do total da conta do tipo de Produto Saúde.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author Roger C
@since 22/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlVldCoAGe(cPlano, cConta, oModel)
	Local lRet := .T.
	Local cSql 	:= ""
	Local cCodOpe := ""
	Local cCodObr := ""
	Local cAnoCmp := ""
	Local cCdComp:= ""
	Local nSldCob	:= 0
	Local nAlia1	:= GetNextAlias()
	Local nAlia2	:= GetNextAlias()

	Default oModel := Nil
	Default cPlano	:= ''
	Default cConta	:= ''
	
	If Empty(cPlano+cConta)
		Return(.F.)
	EndIf

	If oModel == Nil
		cCodOpe := AllTrim(B3D->B3D_CODOPE)
		cCodObr := AllTrim(B3D->B3D_CDOBRI)
		cAnoCmp := AllTrim(B3D->B3D_ANO)
		cCdComp := AllTrim(B3D->B3D_CODIGO)
	Else
		cCodOpe	:= AllTrim(oModel:GetValue( 'B8IMASTER', 'B8I_CODOPE' ))
		cCodObr	:= AllTrim(oModel:GetValue( 'B8IMASTER', 'B8I_CODOBR' ))
		cAnoCmp	:= AllTrim(oModel:GetValue( 'B8IMASTER', 'B8I_ANOCMP' ))
		cCdComp := AllTrim(oModel:GetValue( 'B8IMASTER', 'B8I_CDCOMP' ))
	EndIf

	cSql := " SELECT SUM(B8I_CONSUL) CONSULTAS,"
	cSql += " SUM(B8I_EXAMES) EXAMES,"
	cSql += " SUM(B8I_TERAPI) TERAPI,"
	cSql += " SUM(B8I_INTERN) INTERN,"
	cSql += " SUM(B8I_OUTROS) OUTROS,"
	cSql += " SUM(B8I_DEMAIS) DEMAIS "
	cSql += "	FROM " + RetSqlName("B8I")
	cSql += "	WHERE B8I_FILIAL = '" + xFilial("B8I") + "' "
	cSql += "			AND B8I_CODOPE = '" + cCodOpe + "' "
	cSql += "			AND B8I_CODOBR = '" + cCodObr + "' "
	cSql += "			AND B8I_ANOCMP = '" + cAnoCmp + "' "
	cSql += "			AND B8I_CDCOMP = '" + cCdComp + "' "
	cSql += "			AND B8I_PLANO  = '" + cPlano + "' "
	cSql += " 			AND D_E_L_E_T_ = ' ' "
		
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),nAlia1,.F.,.T.)

	If !(nAlia1)->(Eof())
		// Se há dados sobre o quadro, guarda valor para comparação com a conta	
		nSldCob	:= (nAlia1)->( CONSULTAS + EXAMES + TERAPI + INTERN + OUTROS + DEMAIS )
	
	Else
		// Se nao há dados sobre o quadro, aborta validação retornando Verdadeiro
		Return(.T.)

	EndIf
	
	(nAlia1)->(dbCloseArea())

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
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),nAlia2,.F.,.T.)

	If !(nAlia2)->(Eof())
		lRet := ( (nAlia2)->B8A_SALFIN == nSldCob )
	Else
		lRet	:= .F.
	EndIf
	(nAlia2)->(dbCloseArea())
	 
Return lRet