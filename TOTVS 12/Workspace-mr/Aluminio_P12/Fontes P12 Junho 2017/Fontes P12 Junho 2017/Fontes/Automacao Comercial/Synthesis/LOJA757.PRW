#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJA757.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA757
Grava Informacoes da conferencia do caixa

@param cWebService	WebService para a importacao                 
@param cMetodo 		Metodo para a importacao                         
@param cXML 		XML que ira gerar o cadastro
@param aMatriz 		Array com os campos para processamento
@param cXML 		String XML de processamento
@param cMensagem	Mensagem de erro no processo.                  

@author Leandro.Moura
@since 03/04/2014
@version P11.80
*/
//-------------------------------------------------------------------		
Function LOJA757(cWebService, cMetodo, oXML, aMatriz,cXML, cMensagem)

Local aArea			:= GetArea()   		// Armazena ultima area utilizada
Local dDtAbrt		:= CtoD("")			// Data da Abertura
Local dDtFech		:= CtoD("")			// Data do Fechamento
Local cPDV			:= ""				// Cod. do PDV
Local cEstac		:= ""				// Cod. da Estacao
Local cNumMov		:= ""				// Num. do Movimento
Local cFilSLW		:= ""				// Filial da tabela SLW
Local cCaixa		:= ""				// Cod. do Caixa
Local xAux			:= ""				// variavel auxiliar
Local lAchouLW		:= .F.				// Informa se encontrou a SLW
Local lGrvSLT		:= .F.				// Informa se gravou SLT
Local nX			:= 0				// Contador
Local nY			:= 0				// Contador

ConOut("[LOJA757] - " + STR0001 ) 	// "Iniciando processamento..." 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento das informacoes  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilSLW	:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LT_FILIAL"} )][2]
cFilSLW	:=  LJ755Fil(cFilSLW,"SLT")

//cPDV 	:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LT_PDV"} )][2]
cPDV 	:= ""
cPDV	:= PadR(cPDV,TamSx3("LT_PDV")[1])

cEstac := aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LT_ESTACAO"} )][2]
cEstac := PadR(cEstac,TamSx3("LT_ESTACAO")[1])

cCaixa := aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LT_OPERADO"} )][2]
cCaixa := PadR(cCaixa,TamSx3("LT_OPERADO")[1])

xAux := aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LT_DTFECHA"} )][2]
If ValType(xAux) == "C"
	dDtFech :=	CtoD(xAux)
Else
	dDtFech :=	xAux
EndIf

xAux := aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LT_DTMOV"} )][2]
If ValType(xAux) == "C"
	dDtAbrt :=	CtoD(xAux)
Else
	dDtAbrt :=	xAux
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca numero do movimento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ConOut("[LOJA757] - " + STR0002 ) 	// "Buscando ultimo movimento do caixa..." 
cNumMov := GetLstMov(cFilSLW,cPDV,cCaixa,dDtAbrt,dDtFech,cEstac)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na SLW  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SLW")
SLW->(dbSetOrder(3))	//LW_FILIAL+LW_PDV+LW_OPERADO+DTOS(LW_DTABERT)+LW_ESTACAO+LW_NUMMOV
lAchouLW := SLW->(dbSeek(cFilSLW + cPDV + cCaixa + DtoS(dDtAbrt) + cEstac))

If lAchouLW

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava informacoes do fechamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("SLW",.F.)

		SLW->LW_TIPFECH		:= "2"	//Fechamento completo
	
		If SLW->(FieldPos("LW_CONFERE")) > 0
			Replace LW_CONFERE With "2"
   		EndIf

	SLW->( MsUnlock() )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//			³Monta array para gravacao ³
	//	Começa da segunda posição pois as formas estão 
	//	somente a partir da segunda posição de aMatriz
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 2 to Len(aMatriz)
		aConfer		:= {} 
		cMensagem	:= ""
		aADD(aConfer,cCaixa																	)		// Cond. do Caixa
		aADD(aConfer,aMatriz[nX][3][aScan(aMatriz[nX][3],{ |x| x[1] == "LT_MOEDA"} )][2]	)		// Moeda
		aADD(aConfer,aMatriz[nX][3][aScan(aMatriz[nX][3],{ |x| x[1] == "LT_FORMPG"} )][2]	)		// Forma de Pagamento
		aADD(aConfer,cCaixa																	)		// Operador
		aADD(aConfer,dDtFech																)		// Data de Fechamento
		aADD(aConfer,aMatriz[nX][3][aScan(aMatriz[nX][3],{ |x| x[1] == "LT_VLRDIG"} )][2]	)		// Valor Digitado
		aADD(aConfer,aMatriz[nX][3][aScan(aMatriz[nX][3],{ |x| x[1] == "LT_SANPAR"} )][2]	)		// Sangria Parcial
		aADD(aConfer,cNumMov																)		// Movimento
		aADD(aConfer,dDtAbrt																)		// Data de Abertura
		aADD(aConfer,cEstac																	)		// Estacao
		aADD(aConfer,cPDV																	)		// PDV
		aADD(aConfer,aMatriz[nX][3][aScan(aMatriz[nX][3],{ |x| x[1] == "LT_ADMIFIN"} )][2]	)		// Adm. Financeira
		aADD(aConfer,aMatriz[nX][3][aScan(aMatriz[nX][3],{ |x| x[1] == "LT_QTDE"} )][2]		)		// Quantidade
		aADD(aConfer,aMatriz[nX][3][aScan(aMatriz[nX][3],{ |x| x[1] == "LT_VLRDIG"} )][2]	)		// Valor Digitado		

		ConOut("[LOJA757] - " + STR0003 ) 	// "Gravando a conferencia no sistema..." 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gravar a conferencia SLT  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lGrvSLT := LJ757GRVLT(aConfer,@cMensagem)
		
		If !lGrvSLT
			Exit
		EndIf
	Next nX
Else
	lGrvSLT := .F.
	cMensagem := STR0005		//"Movimento de Caixa (SLW) nao encontrado"		
EndIf

If !lGrvSLT

	ConOut("[LOJA755] - " + cMensagem )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera log de erro na tabela MEZ ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ741LgEr(.T., AllTrim(cWebService), AllTrim(cMetodo), "", cMensagem)
Else
	ConOut("[LOJA757] - " + STR0007 ) 	// "Conferencia gravaca com sucesso."
EndIf

ConOut("[LOJA757] - " + STR0004 ) 	// "Fim de processamento."
RestArea(aArea)

Return

//-------------------------------------------------------------------
/*{Protheus.doc} GetLstMov
Retorna o ultimo movimento da SLW com base nos parametros informados

@param cFilSLW		Filial da tabela SLW
@param cPDV 		Numero do PDV
@param cCaixa 		Cod. do Caixa
@param dDtAbert 	Data de Abertura
@param dDtFech 		Data de Fechamento
@param cEstacao		Estacao

@author Leandro.Moura
@since 15/04/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function GetLstMov(cFilSLW,cPDV,cCaixa,dDtAbert,dDtFech,cEstacao)

Local aArea			:= GetArea()		// Armazena ultima area
Local cMoviment		:= ""				// Numero do Movimento
Local cQry			:= ""	  			// Query para buscar o movimento
Local cAlias		:= GetNextAlias()	// Alias da query
Local dDataIni		:= Stod('')
Local dDataFim		:= Stod('')

If ValType(dDtAbert) == "C"
	dDataIni := StoD(dDtAbert)
Else
	dDataIni := dDtAbert
EndIf

If ValType(dDtFech) == "C"
	dDataFim := StoD(dDtFech)
Else
	dDataFim := dDtFech
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta query para buscar o movimento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQry := " SELECT MAX(LW_NUMMOV) AS NUMMOV "
cQry += " FROM " + RetSQLName("SLW") + " SLW "
cQry += " WHERE "
cQry += " 		SLW.LW_FILIAL = '" + cFilSLW + "' "
cQry += "  AND 	SLW.LW_PDV = '" + cPDV + "' "
cQry += "  AND 	SLW.LW_OPERADO = '" + cCaixa + "' "
cQry += "  AND 	SLW.LW_DTABERT = '" + DtoS(dDataIni) + "' "
cQry += "  AND 	SLW.LW_DTFECHA = '" + DtoS(dDataFim) + "' "
cQry += "  AND 	SLW.LW_ESTACAO = '" + cEstacao + "' "
cQry += "  AND 	SLW.D_E_L_E_T_ = ' ' "

dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), cAlias, .F., .T. )

If (cAlias)->( !EOF() )
	cMoviment := (cAlias)->NUMMOV
EndIf

(cAlias)->( dbCloseArea() )

RestArea(aArea)

Return cMoviment


//-------------------------------------------------------------------
/*{Protheus.doc} LJ757GRVLT
Grava informacoes na tabela SLT

@param aConfCx		Array com os dados da conferencia
					[1]  - Cod. do Caixa
					[2]  - Moeda
					[3]  - Forma de Pagamento
					[4]  - Operador
					[5]  - Data de Fechamento
					[6]  - Valor Digitado
					[7]  - Valor da Sangria
					[8]  - Movimento
					[9]  - Data de Abertura
					[10]  - Cod. da Estacao
					[11] - Cod. do PDV
					[12] - Adm. Financeira
					[13] - Quantidade
					[14] - Valor da Conf. Cega

@author Leandro.Moura
@since 15/04/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ757GRVLT(aConfCx,cMensagem)

Local aArea			:= GetArea()	  				// Armazena ultima area utilizada
Local aCaixaC		:= {}			   				// Array com as informacoes do caixa
Local aLstCxAb		:= {}			   				// Lista de caixas abertos - Agencias (moedas)
Local lOK			:= .F.			  				// Informa se o processamento esta OK
Local lMoedaC		:= .F.			  				// Moeda corrente
Local cFP			:= ""			  				// Forma de pagamento
Local cAgencia		:= ""							// Agencia
Local nTamAgen		:= TamSX3("A6_AGENCIA")[1]		// Tamanho da agencia	
Local lDetADMF		:= .F.							// Verifica se utiliza fechamento por adm. financeira
Local lConfCega		:= .F.							// Verifica se utiliza a conferencia cega
Local cCaixa		:= "" 							// Cod. do Caixa
Local cFPgto		:= ""							// Forma de Pagamento
Local cOperad		:= ""							// Operador
Local cNumMov		:= ""							// Numeto do Movimento
Local cEstac		:= ""							// Cod. da Estacao
Local cPDV			:= ""							// Cod. do PDV
Local cAdmFin		:= ""							// Adm. Financeira
Local dDtFech		:= CtoD("")						// Data de Fechamento
Local dDtAbt		:= CtoD("")						// Data da Abertura
Local nMoeda		:= 0							// Moeda
Local nVlrDig		:= 0							// Valor digitado
Local nSangr		:= 0							// Valor da sangria
Local nQtde 		:= 0							// Quantidade da venda
Local nConfCeg		:= 0							// Valor da Conf. Cega
Local lDesForm		:= .F.							// Informa se deve gravar a desc. da F.Pagto

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os parametros da conferencia ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lDetADMF 	:= SuperGetMV("MV_LJDESM",.T.,.F.) .AND. SLT->(FieldPos("LT_ADMIFIN")) > 0
lConfCega	:= SuperGetMV("MV_LJEXAPU",.T.,.F.) == .F.	//Utiliza a conferencia cega?
lDesForm	:= SLT->(FieldPos("LT_DESFORM")) > 0 .AND. !X3NaoUsa("LT_DESFORM",.F.,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega as variaveis conforme array ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCaixa		:= aConfCx[1]
nMoeda		:= aConfCx[2]
cFPgto		:= aConfCx[3]
cOperad		:= aConfCx[4]
dDtFech		:= aConfCx[5]
nVlrDig		:= aConfCx[6]
nSangr		:= aConfCx[7]
cNumMov		:= aConfCx[8]
dDtAbt		:= aConfCx[9]
cEstac		:= aConfCx[10]
cPDV		:= aConfCx[11]
cAdmFin		:= aConfCx[12]
nQtde 		:= aConfCx[13]
nConfCeg	:= aConfCx[14]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona o caixa da SA6  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA6")
SA6->( dbSetOrder(1) )
If SA6->( dbSeek( FWXFilial("SA6") + cCaixa ) )

	aADD(aCaixaC,SA6->A6_FILIAL )
	aADD(aCaixaC,SA6->A6_COD)
	aADD(aCaixaC,SA6->A6_AGENCIA)
	aADD(aCaixaC,SA6->A6_DATAABR)
	aADD(aCaixaC,IIf(Empty(SA6->A6_DATAABR),.F.,.T.))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pesquisar se o movimento do caixa foi aberto em mais de ³
	//³uma moeda (localizadas). Para criar o array de moedas   ³
	//³utilizadas no processo de abertura de caixa.            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc # "BRA"
	  
		While !SA6->(Eof()) .AND. SA6->(A6_FILIAL + A6_COD) == (aCaixaC[1] + aCaixaC[2])
	
			If SA6->A6_AGENCIA == aCaixaC[3]
				SA6->(dbSkip())
				Loop
			Endif
	
			If IsMoney(SA6->A6_AGENCIA)
				aAdd(aLstCxAb,SA6->A6_AGENCIA)
			Endif
		End
	EndIf 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento F.Pgto x Moedas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lMoedaC := IIf( aScan( aLstCxAb,{|x| AllTrim(x) == AllTrim(nMoeda ) } ) == 0,.T.,.F.)	
	
	If cPaisLoc # "BRA"		

		If lMoedaC
			cFP := cFPgto
			cAgencia := PadR(".",nTamAgen)
		Else
			cFP := cFPgto + cValToChar(RetMoeda(nMoeda) )
			cAgencia := PadR(AllTrim(nMoeda),nTamAgen)
		Endif

	Else
	
		lMoedaC := .T.
		cFP := cFPgto
		cAgencia := PadR(".",nTamAgen)		
	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravar a conferencia SLT  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	DbSelectArea("SLT")
	SLT->(DbSetOrder(1)) //LT_FILIAL + LT_OPERADO + LT_DTFECHA + LT_FORMPG
	If !SLT->(DbSeek(FWxFilial("SLT") + PadR(cOperad,TamSx3("LT_OPERADO")[1]) + DtoS(dDtFech) + PadR(cFP,TamSX3("LT_FORMPG")[1])))
		
		RecLock("SLT",.T.)
	
			SLT->LT_FILIAL		:= FWXFilial("SLT")
			SLT->LT_OPERADO		:= cOperad
			SLT->LT_DTFECHA		:= dDtFech
			SLT->LT_FORMPG		:= cFP
			SLT->LT_VLRDIG		:= nVlrDig
			SLT->LT_SANPAR		:= nSangr
			SLT->LT_AGENCIA		:= cAgencia
			SLT->LT_NUMMOV		:= cNumMov
			SLT->LT_DTMOV		:= dDtAbt
			SLT->LT_MOEDA		:= RetMoeda(nMoeda,1,1)
			SLT->LT_ESTACAO		:= cEstac
			SLT->LT_PDV			:= cPDV  
			SLT->LT_CONFERE		:= "1"
			SLT->LT_QTDE		:= nQtde
			SLT->LT_SITUA		:= "RX"
	
			If lDesForm
				SLT->LT_DESFORM		:= Posicione("SX5",1, FWXFilial("SX5")+"24"+ AllTrim(cFP) )
			Endif	
		
			If lDetADMF
				SLT->LT_ADMIFIN	:= cAdmFin
			Endif
		
			If !lConfCega
				SLT->LT_VLRAPU	:= nConfCeg
			Else
				SLT->LT_VLRAPU	:= 0
			Endif
		
		SLT->( MsUnlock() )
	EndIf
	
	lOk := .T.
Else
	cMensagem := STR0006		//"Banco nao encontrado."
	lOk := .F.
EndIf

RestArea(aArea)

Return lOk
