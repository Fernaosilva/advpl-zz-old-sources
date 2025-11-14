#Include 'totvs.ch'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDAGC01

Fonte criado para implementacao das regras de validacao da DIOPS quadro AGRUPAMENTO DE CONTRATOS

@return lRetorno	aRetorno - array com log de erros

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSVALAGCN(aItensRegras,nB8KRecno)
Local cFuncao				:=	"" 
Local nRegras				:= 0
Local aRetorno				:= {}
Default aItensRegras	:= {'1','2','3','4' }
Default nB8KRecno		:= 0

	If ExisteBalDIOPS(,,B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_CODIGO,B3D->B3D_ANO)

		For nRegras := 1 TO Len(aItensRegras)
		
			cFuncao := "PLVLDAGC0" + aItensRegras[nRegras] + "(" + AllTrim(Str(nB8KRecno)) + ")" 
			lRetorno := &cFuncao 
			aAdd(aRetorno,{aItensRegras[nRegras],lRetorno})
		
		Next nFor

	Else

		cMsgErro	:= "Balancete para o compromisso " + allTrim(B3D->B3D_CODIGO) + " do ano " + allTrim(B3D->B3D_ANO) + ", não encontrado. Por favor, enviar."
		aAdd(aRetorno,{cMsgErro,.F.})

	EndIf

Return aRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDAGC01

Funcao criada para validar Critica AC01
Somatório dos itens referente a Contraprestação Emitida em Planos Coletivos por Adesão não confere com o total da conta 31111104.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDAGC01()
Local lRetorno	:= .F.
Local cCampo	:= 'B8K_PLACE'		// Contraprestação Emitida em Planos Coletivos por Adesão
Local cConta	:= '31111104'

lRetorno	:= PlVldAGCGe(cCampo, cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDAGC02

Funcao criada para validar Critica AC02
Somatório dos itens referente a Planos IFPL não confere com o total da conta 41111102.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDAGC02()
Local lRetorno	:= .F.
Local cCampo	:= 'B8K_PLAEV'	// Eventos/Sinistros conhecidos em Planos Coletivos por Adesão
Local cConta	:= '41111104'

lRetorno	:= PlVldAGCGe(cCampo, cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDAGC03

Funcao criada para validar Critica CA03
Somatório dos itens referente a Contraprestação Emitida em Planos Coletivos Empresariais não confere com o total da conta 31111106.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDAGC03()
Local lRetorno	:= .F.
Local cCampo	:= 'B8K_PCECE'	// Contraprestação Emitida em Planos Coletivos Empresariais
Local cConta	:= '31111106'

lRetorno	:= PlVldAGCGe(cCampo, cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDAGC04

Funcao criada para validar Critica CA04
Somatório dos itens referente a Planos PLAP não confere com o total da conta 41111104.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 23/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDAGC04()
Local lRetorno	:= .F.
Local cCampo	:= 'B8K_PCEEV'	// Eventos/Sinistros conhecidos em Planos Coletivos Empresariais
Local cConta	:= '41111106'

lRetorno	:= PlVldAGCGe(cCampo, cConta)

Return lRetorno

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlVldAGCGe

Funcao criada para validar Critica CA03
Somatório dos itens referente a Cobertura Assitencial diverge do total da conta.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author Roger C
@since 22/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlVldAGCGe(cCampo, cConta, oModel)
	Local lRet := .T.
	Local cSql 	:= ""
	Local cCodOpe := ""
	Local cCodObr := ""
	Local cAnoCmp := ""
	Local cCdComp:= ""	
	Local nSldCob	:= 0

	Default oModel := Nil	
	Default cCampo	:= ''
	Default cConta	:= ''
	
	If Empty(cCampo+cConta)
		Return(.F.)
	EndIf	

	If oModel == Nil
		cCodOpe := AllTrim(B3D->B3D_CODOPE)
		cCodObr := AllTrim(B3D->B3D_CDOBRI)
		cAnoCmp := AllTrim(B3D->B3D_ANO)
		cCdComp := AllTrim(B3D->B3D_CODIGO)	
	Else
		cCodOpe	:= AllTrim(oModel:GetValue( 'B8KMASTER', 'B8K_CODOPE' )) 
		cCodObr	:= AllTrim(oModel:GetValue( 'B8KMASTER', 'B8K_CODOBR' )) 
		cAnoCmp	:= AllTrim(oModel:GetValue( 'B8KMASTER', 'B8K_ANOCMP' )) 
		cCdComp := AllTrim(oModel:GetValue( 'B8KMASTER', 'B8K_CDCOMP' ))
	EndIf

	cSql := " SELECT SUM(" + cCampo + ") VALOR " 
	cSql += "	FROM " + RetSqlName("B8K") 
	cSql += "	WHERE B8K_FILIAL = '" + xFilial("B8K") + "' " 
	cSql += "			AND B8K_CODOPE = '" + cCodOpe + "' "
	cSql += "			AND B8K_CODOBR = '" + cCodObr + "' "
	cSql += "			AND B8K_ANOCMP = '" + cAnoCmp + "' "
	cSql += "			AND B8K_CDCOMP = '" + cCdComp + "' "
	cSql += " 			AND D_E_L_E_T_ = ' ' " 	
	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCON",.F.,.T.)

	If !TRBCON->(Eof())	
		// Se há dados sobre o quadro, guarda valor para comparação com a conta	
		nSldCob	:= TRBCON->VALOR
		TRBCON->(dbCloseArea())
	
	Else
		// Se nao há dados sobre o quadro, aborta validação retornando Verdadeiro
		TRBCON->(dbCloseArea())
		Return(.T.)			

	EndIf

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
		lRet := ( TRBCON->B8A_SALFIN == nSldCob )
	Else
		lRet	:= Iif(nSldCob > 0,.F.,.T.)
	EndIf
	TRBCON->(dbCloseArea())
	 
Return lRet