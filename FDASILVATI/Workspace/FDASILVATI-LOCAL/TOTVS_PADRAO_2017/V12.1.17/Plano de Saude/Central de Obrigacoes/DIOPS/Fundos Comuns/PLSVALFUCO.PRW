#Include 'totvs.ch'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDFUC01

Fonte criado para implementacao das regras de validacao da DIOPS quadro PROV EVENTOS SINISTROS A LIQ

@return lRetorno	aRetorno - array com log de erros

@author Roger C
@since 15/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLSVALFUCO(aItensRegras,nB6RRecno)
Local cFuncao				:=	"" 
Local nRegras				:= 0
Local aRetorno				:= {}
Default aItensRegras	:= { }		// No momento nao foi encontrada uma forma de validar as regras, portanto ficamos aguardando posicionamento da Marcia - 12/12/2017.
Default nB6RRecno		:= 0

	If ExisteBalDIOPS(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO)

		For nRegras := 1 TO Len(aItensRegras)
			cFuncao := "PLVLDFUC0" + aItensRegras[nRegras] + "(" + AllTrim(Str(nB6RRecno)) + ")" 
			lRetorno := &cFuncao 
			aAdd(aRetorno,{aItensRegras[nRegras],lRetorno})
		Next nFor

	Else
		cMsgErro	:= "Balancete para o compromisso " + allTrim(B3D->B3D_CODIGO) + " do ano " + allTrim(B3D->B3D_ANO) + ", não encontrado. Por favor, enviar."
		aAdd(aRetorno,{cMsgErro,.F.})

	EndIf

Return aRetorno


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDFUC01

Funcao criada para validar Critica PE01
Somatório dos totais não confere com o total da conta 21111903.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 15/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDFUC01()
Local lRetorno	:= .F.
Local cCampo	:= 'B6R_SLDCRD'
Local cConta	:= "'123911088','123912088','123921088','123922088'"
Local cWhere	:= " AND B6R_TIPO = 'FCP' "
lRetorno	:= PlVldFUCGe(cCampo, cConta, cWhere)

If lRetorno
	cCampo	:= 'B6R_SLDDEB'
	cConta	:= "'213819081','213829081'"
	cWhere	:= " AND B6R_TIPO = 'FCP'  "
	lRetorno	:= PlVldFUCGe(cCampo, cConta, cWhere)
EndIf

Return lRetorno


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDFUC03

Funcao criada para validar Critica PE01
Somatório dos totais não confere com o total da conta 21111903.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 15/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDFUC03()
Local lRetorno	:= .F.
Local cCampo	:= 'B6R_SLDCRD'
Local cConta	:= "'124119088','124129088'"
Local cWhere	:= " AND B6R_TIPO = 'FCA'  "
lRetorno	:= PlVldFUCGe(cCampo, cConta, cWhere)

If lRetorno
	cCampo	:= 'B6R_SLDDEB'
	cConta	:= "'214889081'"
	cWhere	:= " AND B6R_TIPO = 'FCA'  "
	lRetorno	:= PlVldFUCGe(cCampo, cConta, cWhere)
EndIf

Return lRetorno


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlVldFUCGe

Funcao criada para validar Critica CA03
Somatório dos itens referente a Cobertura Assitencial diverge do total da conta do tipo de Produto Saúde.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author Roger C
@since 22/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlVldFUCGe(cCampo,cConta,cWhere,oModel)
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
	Default cWhere	:= ''
	
	If Empty(cConta) .or. Empty(cCampo) .or. Empty(cWhere)
		Return(.F.)
	EndIf	

	If oModel == Nil
		cCodOpe := AllTrim(B3D->B3D_CODOPE)
		cCodObr := AllTrim(B3D->B3D_CDOBRI)
		cAnoCmp := AllTrim(B3D->B3D_ANO)
		cCdComp := AllTrim(B3D->B3D_CODIGO)	
	Else
		cCodOpe	:= AllTrim(oModel:GetValue( 'B6RMASTER', 'B6R_CODOPE' )) 
		cCodObr	:= AllTrim(oModel:GetValue( 'B6RMASTER', 'B6R_CODOBR' )) 
		cAnoCmp	:= AllTrim(oModel:GetValue( 'B6RMASTER', 'B6R_ANOCMP' )) 
		cCdComp := AllTrim(oModel:GetValue( 'B6RMASTER', 'B6R_CDCOMP' ))
	EndIf

	cSql := " SELECT SUM(" + cCampo + ") TOTAL, COUNT(" + cCampo + ") NREGS " 
	cSql += "	FROM " + RetSqlName("B6R") 
	cSql += "	WHERE B6R_FILIAL = '" + xFilial("B6R") + "' " 
	cSql += "			AND B6R_CODOPE = '" + cCodOpe + "' "
	cSql += "			AND B6R_CODOBR = '" + cCodObr + "' "
	cSql += "			AND B6R_ANOCMP = '" + cAnoCmp + "' "
	cSql += "			AND B6R_CDCOMP = '" + cCdComp + "' "
	cSql += " 			AND D_E_L_E_T_ = ' ' " 	
	cSql += cWhere
			
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCON",.F.,.T.)

	If !TRBCON->(Eof()) .and. TRBCON->NREGS > 0	
		// Se há dados sobre o quadro, guarda valor para comparação com a conta	
		nSldCob	:= TRBCON->TOTAL
		TRBCON->(dbCloseArea())
	
	Else
		// Se nao há dados sobre o quadro, aborta validação retornando Verdadeiro
		TRBCON->(dbCloseArea())
		Return(.T.)			

	EndIf

	cSql := " SELECT SUM(B8A_SALFIN) TOTAL "
	cSql += "	FROM " + RetSqlName("B8A") 
	cSql += "	WHERE B8A_FILIAL = '" + xFilial("B8A") + "' " 
	cSql += "			AND B8A_CODOPE = '" + cCodOpe + "' "
	cSql += "			AND B8A_CODOBR = '" + cCodObr + "' "
	cSql += "			AND B8A_ANOCMP = '" + cAnoCmp + "' "
	cSql += "			AND B8A_CDCOMP = '" + cCdComp + "' "
	cSql += "			AND B8A_CONTA IN (" + cConta  + ") "
	cSql += " 			AND D_E_L_E_T_ = ' ' " 	
		
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCON",.F.,.T.)

	If !TRBCON->(Eof())	
		lRet := ( TRBCON->TOTAL == nSldCob )
	Else
		lRet	:= .F.			
	EndIf
	TRBCON->(dbCloseArea())
	 
Return lRet

