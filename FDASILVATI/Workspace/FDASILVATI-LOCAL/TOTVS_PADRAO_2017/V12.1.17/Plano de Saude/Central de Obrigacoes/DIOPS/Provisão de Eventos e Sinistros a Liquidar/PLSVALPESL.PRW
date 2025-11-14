#Include 'totvs.ch'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDPES01

Fonte criado para implementacao das regras de validacao da DIOPS quadro PROV EVENTOS SINISTROS A LIQ

@return lRetorno	aRetorno - array com log de erros

@author Roger C
@since 15/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLSVALPESL(aItensRegras,nB8JRecno)
Local cFuncao				:=	"" 
Local nRegras				:= 0
Local aRetorno				:= {}
Default aItensRegras	:= { }		// No momento nao foi encontrada uma forma de validar as regras, portanto ficamos aguardando posicionamento da Marcia - 12/12/2017.
Default nB8JRecno		:= 0

	If ExisteBalDIOPS(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO)

		For nRegras := 1 TO Len(aItensRegras)
			cFuncao := "PLVLDPES0" + aItensRegras[nRegras] + "(" + AllTrim(Str(nB8JRecno)) + ")" 
			lRetorno := &cFuncao 
			aAdd(aRetorno,{aItensRegras[nRegras],lRetorno})
		Next nFor

	Else
		cMsgErro	:= "Balancete para o compromisso " + allTrim(B3D->B3D_CODIGO) + " do ano " + allTrim(B3D->B3D_ANO) + ", não encontrado. Por favor, enviar."
		aAdd(aRetorno,{cMsgErro,.F.})

	EndIf

Return aRetorno


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDPES01

Funcao criada para validar Critica PE01
Somatório dos totais não confere com o total da conta 21111903.

@return lRetorno	.F. registro criticado ou .T. registro nao criticado

@author Roger C
@since 15/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLVLDPES01()
Local lRetorno	:= .F.
Local cConta	:= '21111903'

lRetorno	:= PlVldPESGe(cConta)

Return lRetorno



//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlVldPESGe

Funcao criada para validar Critica CA03
Somatório dos itens referente a Cobertura Assitencial diverge do total da conta do tipo de Produto Saúde.

@return lRetorno	.F. registro criticao ou .T. registro nao criticao

@author Roger C
@since 22/11/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlVldPESGe(cConta,oModel)
	Local lRet := .T.
	Local cSql 	:= ""
	Local cCodOpe := ""
	Local cCodObr := ""
	Local cAnoCmp := ""
	Local cCdComp:= ""	
	Local nSldCob	:= 0

	Default oModel := Nil	
	Default cConta	:= ''
	
	If Empty(cConta)
		Return(.F.)
	EndIf	

	If oModel == Nil
		cCodOpe := AllTrim(B3D->B3D_CODOPE)
		cCodObr := AllTrim(B3D->B3D_CDOBRI)
		cAnoCmp := AllTrim(B3D->B3D_ANO)
		cCdComp := AllTrim(B3D->B3D_CODIGO)	
	Else
		cCodOpe	:= AllTrim(oModel:GetValue( 'B8JMASTER', 'B8J_CODOPE' )) 
		cCodObr	:= AllTrim(oModel:GetValue( 'B8JMASTER', 'B8J_CODOBR' )) 
		cAnoCmp	:= AllTrim(oModel:GetValue( 'B8JMASTER', 'B8J_ANOCMP' )) 
		cCdComp := AllTrim(oModel:GetValue( 'B8JMASTER', 'B8J_CDCOMP' ))
	EndIf

	// Normativa RN 430 insere campos a partir da competencia 2018
	If B3D->B3D_ANO >= '2018'
		cSql := " SELECT SUM(B8J_EVULTI+B8J_EVMAIS+B8J_CAULTI+B8J_CAMAIS) TOTAL " 
	Else
		cSql := " SELECT SUM(B8J_EVULTI+B8J_EVMAIS) TOTAL " 
	EndIf
	cSql += "	FROM " + RetSqlName("B8J") 
	cSql += "	WHERE B8J_FILIAL = '" + xFilial("B8J") + "' " 
	cSql += "			AND B8J_CODOPE = '" + cCodOpe + "' "
	cSql += "			AND B8J_CODOBR = '" + cCodObr + "' "
	cSql += "			AND B8J_ANOCMP = '" + cAnoCmp + "' "
	cSql += "			AND B8J_CDCOMP = '" + cCdComp + "' "
	cSql += " 			AND D_E_L_E_T_ = ' ' " 	
		
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCON",.F.,.T.)

	If !TRBCON->(Eof())	
		// Se há dados sobre o quadro, guarda valor para comparação com a conta	
		nSldCob	:= TRBCON->TOTAL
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
		lRet	:= .F.			
	EndIf
	TRBCON->(dbCloseArea())
	 
Return lRet

