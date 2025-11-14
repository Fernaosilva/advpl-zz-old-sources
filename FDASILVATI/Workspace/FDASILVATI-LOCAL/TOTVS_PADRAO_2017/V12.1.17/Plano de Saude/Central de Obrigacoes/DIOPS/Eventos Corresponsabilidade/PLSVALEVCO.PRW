#Include 'totvs.ch'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDEVC01

Fonte criado para implementacao das regras de validacao da DIOPS quadro Eventos Corresponsabilidade

@return lRetorno	aRetorno - array com log de erros

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSVALEVCO(aItensRegras,nB5RRecno)
	Local cFuncao				:=	""
	Local nRegras				:= 0
	Local aRetorno				:= {}
	Default aItensRegras	:= {'1','2','3','4','5','6' }
	Default nB5RRecno		:= 0

	If ExisteBalDIOPS(,,B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO)

		For nRegras := 1 TO Len(aItensRegras)
		
			cFuncao := "PLVLDEVC0" + aItensRegras[nRegras] + "(" + AllTrim(Str(nB5RRecno)) + ")"
			lRetorno := &cFuncao
			aAdd(aRetorno,{aItensRegras[nRegras],lRetorno})
		
		Next nFor

	Else

		cMsgErro	:= "Balancete para o compromisso " + allTrim(B3D->B3D_CODIGO) + " do ano " + allTrim(B3D->B3D_ANO) + ", não encontrado. Por favor, enviar."
		aAdd(aRetorno,{cMsgErro,.F.})

	EndIf

Return aRetorno


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDEVC01

Funcao criada para validar Critica CA01
Somatório dos itens referente a Planos IFAL não confere com o total da conta 41111101.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDEVC01()
	Local lRetorno	:= .F.
	Local cPlano	:= 'IFAL'
	Local cConta	:= '41111101'

	lRetorno	:= PlVldEVCGe(cPlano, cConta)

Return lRetorno


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDEVC02

Funcao criada para validar Critica CA02
Somatório dos itens referente a Planos IFPL não confere com o total da conta 41111102.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDEVC02()
	Local lRetorno	:= .F.
	Local cPlano	:= 'IFPL'
	Local cConta	:= '41111102'

	lRetorno	:= PlVldEVCGe(cPlano, cConta)

Return lRetorno


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDEVC03

Funcao criada para validar Critica CA03
Somatório dos itens referente a Planos PLAL não confere com o total da conta 41111103.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDEVC03()
	Local lRetorno	:= .F.
	Local cPlano	:= 'PLAL'
	Local cConta	:= '41111103'

	lRetorno	:= PlVldEVCGe(cPlano, cConta)

Return lRetorno


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDEVC04

Funcao criada para validar Critica CA04
Somatório dos itens referente a Planos PLAP não confere com o total da conta 41111104.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDEVC04()
	Local lRetorno	:= .F.
	Local cPlano	:= 'PLAP'
	Local cConta	:= '41111104'

	lRetorno	:= PlVldEVCGe(cPlano, cConta)

Return lRetorno


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDEVC05

Funcao criada para validar Critica CA05
Somatório dos itens referente a Planos PCEA não confere com o total da conta 41111105.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDEVC05()
	Local lRetorno	:= .F.
	Local cPlano	:= 'PCEA'
	Local cConta	:= '41111105'

	lRetorno	:= PlVldEVCGe(cPlano, cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDEVC06

Funcao criada para validar Critica CA06
Somatório dos itens referente a Planos PCEL não confere com o total da conta 41111106.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDEVC06()
	Local lRetorno	:= .F.
	Local cPlano	:= 'PCEL'
	Local cConta	:= '41111106'

	lRetorno	:= PlVldEVCGe(cPlano, cConta)

Return lRetorno



//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlVldEVCGe

Funcao criada para validar Critica CA03
Somatório dos itens referente a Cobertura Assitencial diverge do total da conta do tipo de Produto Saúde.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author Roger C
@since 22/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlVldEVCGe(cPlano, cConta, oModel)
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
		cCodOpe	:= AllTrim(oModel:GetValue( 'B5RMASTER', 'B5R_CODOPE' ))
		cCodObr	:= AllTrim(oModel:GetValue( 'B5RMASTER', 'B5R_CODOBR' ))
		cAnoCmp	:= AllTrim(oModel:GetValue( 'B5RMASTER', 'B5R_ANOCMP' ))
		cCdComp := AllTrim(oModel:GetValue( 'B5RMASTER', 'B5R_CDCOMP' ))
	EndIf

	cSql := " SELECT SUM(B5R_CONSUL) CONSULTAS,"
	cSql += " SUM(B5R_EXAMES) EXAMES,"
	cSql += " SUM(B5R_TERAPI) TERAPI,"
	cSql += " SUM(B5R_INTERN) INTERN,"
	cSql += " SUM(B5R_OUTROS) OUTROS,"
	cSql += " SUM(B5R_DEMAIS) DEMAIS "
	cSql += "	FROM " + RetSqlName("B5R")
	cSql += "	WHERE B5R_FILIAL = '" + xFilial("B5R") + "' "
	cSql += "			AND B5R_CODOPE = '" + cCodOpe + "' "
	cSql += "			AND B5R_CODOBR = '" + cCodObr + "' "
	cSql += "			AND B5R_ANOCMP = '" + cAnoCmp + "' "
	cSql += "			AND B5R_CDCOMP = '" + cCdComp + "' "
	cSql += "			AND B5R_PLANO  = '" + cPlano + "' "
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