#INCLUDE "PROTHEUS.CH" 
#INCLUDE "LOJXFUND.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "AUTODEF.CH"

#DEFINE _PICTURE	16
#DEFINE _FORMATEF	"CC;CD"								//Formas de pagamento que utilizam operação TEF para validação
#DEFINE _RAZSOC 	"TOTVS S.A."	  					// Denominacao da empresa desenvolvedora do PAF-ECF - Razao social
#DEFINE _CNPJTOT	"53113791000122"					// CNPJ da empresa desenvolvedora do PAF-ECF - Totvs
#DEFINE _ENDTOTVS	"Av Braz Leme,1631 - Sao Paulo-SP"	// Endereco da empresa desenvolvedora do PAF-ECF - Totvs
#DEFINE _CEPTOTVS	"02511-000"							// Endereco da empresa desenvolvedora do PAF-ECF - Totvs
#DEFINE _TELTOTVS	"0800 709 8100"						// Telefone da empresa desenvolvedora do PAF-ECF - Totvs
#DEFINE _CONTOTVS	"Wilson de Godoy"	   				// Contato da empresa desenvolvedora do PAF-ECF - Totvs
#DEFINE _INSCEST	"111010945111"	  					// Inscricao Estadual da empresa desenvolvedora do PAF-ECF, se houver
#DEFINE _INSCMUN	"90814274"		   					// Inscricao Municipal da empresa desenvolvedora do PAF-ECF, se houver
#DEFINE _NUMLAUDO	"9999999999"						// Numero do laudo da homologacao *** ajustar
#DEFINE _NOMEXEC	"totvsclient_PAF.exe"		      	// Numero do laudo da homologacao 
#DEFINE _VERPAFECF	"0102"								// Versao da Especificacao de Requisitos do PAF-ECF

#DEFINE F_NAME					1

STATIC lFiltSer					               			// Define se filtra as series de documento por ponto de entrada
//ÚÄÄÄÄÄÄÄÄ¿
//³SigaLoja³
//ÀÄÄÄÄÄÄÄÄÙ
STATIC aImpsTmp    
STATIC aImpSF2Tmp                       
STATIC aImpDupTmp 
STATIC nTmpLiq         
STATIC nValTotTmp
STATIC nValBaseTmp
STATIC lCenVenda 	:= SuperGetMv("MV_LJCNVDA",,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Front Office³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
STATIC aImpTmpSL1 
STATIC aImpTmpSL2 

STATIC cNomeCli   // Nome do Cliente para Emissao no Cupom Fiscal - PAC ECF
STATIC cEndCli    // Endereco do cliente para Emissao no Cupom Fiscal - PAC ECF

Static cSenha := "******"

#DEFINE LOG_TEF FTVDLogTef()		// Log do TEF

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ LojxFund ³ Autor ³ Vendas Clientes       ³ Data ³15/08/06   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Contem fun‡”es genericas de vendas.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja e FrontLoja                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³FTVDCondP ³ Autor ³ Vendas Clientes       ³ Data ³		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta Array com as condi‡”es de pagamento. 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ExpA1:=FTVDCondP( )										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Retorna array com as condi‡”es cadastradas.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³LOJA010												      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function FTVDCondP( )
Local aCondicoes := {}
Local lFTVD010CONd := ExistBlock("FTVD010CON")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega com as condi‡”es gravadas no SE4 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !lLayAway
	If !lFTVD010CONd
		DbSelectArea("SE4")
		MsSeek(xFilial("SE4"))
		While !Eof() .AND. SE4->E4_FILIAL == xFilial("SE4")
		    If cPaisLoc $ "EUA|POR"
		       If SE4->E4_CODIGO == "LAY"
		          DbSkip()
		          Loop
		       EndIf
		    EndIf
		
			Iif(SE4->E4_TIPO <> "9",Aadd(aCondicoes ,SE4->E4_CODIGO + " - " + SubStr( E4_DESCRI, 1, 20 )),.T.)
			dbSkip()
		End
	Else                                             
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de Entrada para condi‡äes de pagamento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCondicoes:= ExecBlock("FTVD010CON",.F.,.F.)  
	EndIf 													  
Else
	Aadd(aCondicoes,"LAY - "+ STR0040 )  //"Lay-Away"
EndIf

Return aCondicoes
                            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDFill  ºAutor  ³Vendas Clientes      º Data ³  21/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Preenche matriz de pagamentos com a forma escolhida.        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Balcao                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDFill(	oComboPag	, cComboPag		, aItens		, dDataForm	,;
					lCheckPag	, nValor		, nEntrada		, oEntrada	,;
					nFinanciado	, oFinanciado	, cNomeMoeda	, aTmpPgtos	,;
					nTipoJur	, nValFat		, nMoedaCor		, oPgtosAna	,;
					oPgtos		, aPgtos 		, lVendaRapida	, nTxJuros	,;
					nValorBase	, nTaxaMoeda  )

Local cSimb		:= ""											// Simbolo da moeda utilizada na venda

Local nEl 		:= AScan( aItens, { |x| x[1] = cComboPag } )	// Posicao do conteudo cComboPag no aItens
Local nI		:= 0											// Variavel utilizada no For... Next
Local nZ		:= 0											// Variavel utilizada no For... Next
Local nValTot	:= 0											// Valor total
Local nValDif	:= 0											// Valor da diferenca
Local nValPar	:= 0											// Valor da parcela
Local nValTPed	:= 0											// Valor total do pedido
Local nPosMoeda := 0											// Posicao do campo moeda no aPgtos
Local nTmpEntr  := 0											// Valor de entrada
Local nTmpFinan := 0											// Valor do financiamento
Local nValTaxa	:= 0											// Valor da taxa
Local nDivisor1	:= 0											// Divisor
Local nParcelas	:= 0											// Quantidade de parcelas
Local nTmpJuros	:= 0											// Valor de Juros
Local nMoedaParc:= 0											// Moeda da parcela
Local nDecs     := MsDecimais(nMoedaCor)						// Casas decimais
Local nValParc  := 0											// Valor da parcela
Local nValNCC   := 0											// Valor da NCC
Local nTrocoTot := 0											// Valor total do troco

Local lSintVisu := IIF(SL4->( FieldPos( "L4_FORMAID" ) ) > 0, .T., .F. )	// Verifica se a visualizacao sintetica esta ativa
Local nPosObj	:= IIF( lSintVisu .AND. ValType(oPgtosAna) == "O", oPgtosAna:nAt, oPgtos:nAt )								// Linha que esta pintada

Local lRecalc   := .T.											// Verifica se deve recalcular os valores
Local lUsaTroco := ( SuperGetMV( "MV_LJTROCO",, .F. ) .AND. SL1->( FieldPos( "L1_TROCO1" ) ) > 0 .AND. cPaisLoc == "BRA" )  // Determina se usa troco para diversas formas de pagamento
Local lLjtrcloc := ( cPaisLoc <> "BRA" .AND. SuperGetMV("MV_LJTRLOC",, .F.)  .AND. SL1->( FieldPos( "L1_TROCO1" ) ) > 0 )   // Determina se usa troco localizado para diversas formas de pagamento
Local lAltera   := .F.

If lVendaRapida
	nPosMoeda := 11
Else
	nPosMoeda := 4
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Calcula o Total do Pedido  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nValTPed := 0
For nI := 1 To Len(aPgtos)
	If cPaisLoc == "BRA"
		nValTPed := nValTPed + aPgtos[nI][2]
	Else
		nValTPed := nValTPed + xMoeda(aPgtos[nI][2],aPgtos[nI][nPosMoeda],nMoedaCor,dDatabase,,,nTaxaMoeda)
	EndIf
Next nI

If cPaisLoc <> "BRA"
	For nI := 1 To MoedFin()
		If(!(Empty(SuperGetMv("MV_MOEDA"+Ltrim(STR(nI))))))
			If SuperGetMv("MV_MOEDA"+Ltrim(STR(nI))) == cNomeMoeda
				aPgtos[nPosObj][nPosMoeda] := nI
				Exit
			EndIf
		Else
			Exit
		EndIf
	Next nI
EndIf

aPgtos[nPosObj][1]	:= dDataForm

If cPaisLoc <> "BRA"
	If lLjtrcloc .AND. aPgtos[nPosObj][2] <> nValor
		aPgtos[nPosObj][2] := nValor	
		lAltera := .T.
	Else
		If (nPosObj <> Len( aPgtos ) .OR. Len( aPgtos ) == 1) .AND. aPgtos[nPosObj][2] <> nValor
			aPgtos[nPosObj][2] := nValor	
			lAltera := .T.
		EndIf
	EndIf	
Else
	If lUsaTroco .AND. aPgtos[nPosObj][2] <> nValor
		aPgtos[nPosObj][2] := nValor	
		lAltera := .T.
	Else
		If (nPosObj <> Len( aPgtos ) .OR. Len( aPgtos ) == 1) .AND. aPgtos[nPosObj][2] <> nValor
			aPgtos[nPosObj][2] := nValor	
			lAltera := .T.
		EndIf
	EndIf
EndIf

aPgtos[nPosObj][3]	:= aItens[nEl][2]
nMoedaParc 			:= aPgtos[nPosObj][nPosMoeda]

If lAltera
	FTVDDReFill( nPosObj, nValTPed, aPgtos	, nMoedaCor )
EndIf

If cPaisLoc <> "BRA" .AND. nMoedaParc > 1  //Mostra o simbolo da moeda correspondente para a parcela
	If IsMoney(aPgtos[nPosObj,3])
		cSimb := "MV_SIMB"+AllTrim(Str(nMoedaParc))
		aPgtos[nPosObj,3] := SuperGetMv(cSimb)
	EndIf
EndIf

nTmpEntr    := nEntrada
nTmpFinan   := nFinanciado

If cPaisLoc == "BRA"
	nEntrada := A410Arred( aPgtos[1][2], "L4_VALOR", nMoedaCor )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Caso utilize troco, nao retirar a entrada, caso contrario ficara com financiamento negativo   |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUsaTroco .AND. lVendaRapida .AND. FunName() <> "LOJA220"
		nFinanciado := 0
		aEval( aPgtos, { |ExpA1,nCnt| nFinanciado += IIF(nCnt == 1,0,ExpA1[2]) })
	Else                                        
		nFinanciado := Round(nValTPed - nEntrada, 2)
	EndIf                                       
	
	If nFinanciado < 0
		nFinanciado := 0
	EndIf

	If !lVendaRapida
		oEntrada:Refresh()
		oFinanciado:Refresh()
	EndIf

Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Calcular a entrada e o valor financiado considerando multi-moeda                    |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nEntrada    := 0
	nFinanciado := 0
	For nI := 1 To Len(aPgtos)
		If aPgtos[nI,1] == dDataBase
			nEntrada    += xMoeda(aPgtos[nI][2],aPgtos[nI][nPosMoeda],nMoedaCor,dDatabase,,,nTaxaMoeda)
		EndIf
		nValParc += xMoeda(aPgtos[nI][2],aPgtos[nI][nPosMoeda],nMoedaCor,dDatabase,,,nTaxaMoeda)
	Next nI
	nFinanciado := Max(Round(nValParc - nEntrada, nDecs),0)
	If !lVendaRapida
		oEntrada:Refresh()
		oFinanciado:Refresh()
	EndIf
EndIf

If Len(aPgtos) > nPosObj .AND. !(lUsaTroco .AND. lVendaRapida .AND. FunName() <> "LOJA220")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Calcula quanto ‚ o Valor Total at‚ a parcela alterada.                              |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nValTot := 0
	For nI := 1 To nPosObj
		If cPaisLoc == "BRA"
			nValTot := nValTot + aPgtos[nI][2]
		Else
			nValTot := nValTot + xMoeda(aPgtos[nI][2],aPgtos[nI][nPosMoeda],nMoedaCor,dDatabase,,,nTaxaMoeda)
		EndIf
	Next nI
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Calcula a diferen‡a    |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nValDif := Max(nValTPed - nValTot,0)     //Localizacoes - permite valores das parcelas maior que valor da fatura
	nParcelas := (Len(aPgtos) - nPosObj) // Parcelas Restantes

	If nTxJuros == 0 .AND. nValorBase < nValTPed
		nTmpJuros := SE4->E4_ACRSFIN
	Else
		nTmpJuros := nTxJuros
	EndIf
	
	If !SuperGetMv("MV_TXVISTA") == "S" .AND. !nTmpEntr == nEntrada .AND. nTmpJuros > 0
		nValDif := nValorBase - nEntrada
		nValTaxa := nTmpJuros / 100
		If SuperGetMv("MV_PRICE")   == "S"
			nDivisor1 := (1 + nValTaxa) ^ nParcelas
			nValDif := (nValDif * ((nDivisor1 * nValTaxa) / (nDivisor1 -1))) * nParcelas
		Else
			nValDif := nValorBase - nEntrada
			If nTipoJur = 1
				nValDif  := Round(nValDif + (nValDif * nValTaxa),2)
			ElseIf nTipoJur = 2
				nValDif  := Round(nValDif * (( 1 + nValTaxa ) ^ nParcelas) ,2)
			EndIf
		EndIf
		nFinanciado := nValDif
		nValTPed := nEntrada + nFinanciado
		nVlrAcrs := nValTPed - nValorBase
	EndIf
	
	If Type("nParcAtual") == "N" 
		If nParcAtual == nValor
			lRecalc := .F.
		EndIf
	EndIf
	
	If lRecalc
		nValPar := NoRound(nValDif / nParcelas,nDecs)
		
		For nI := nPosObj+1 To Len(aPgtos)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//| Atualiza o valor da parcela considerando a moeda correspondente                     |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aPgtos[nI][2] := xMoeda(nValPar,nMoedaCor,aPgtos[nI][nPosMoeda],dDatabase,,nTaxaMoeda)
		Next nI
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Calcula o Valor Total atual    |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nValTot := 0
		For nI := 1 To Len(aPgtos)
			If cPaisLoc == "BRA"
				nValTot := nValTot + NoRound(aPgtos[nI][2])
			Else
				nValTot := nValTot + xMoeda(aPgtos[nI][2],aPgtos[nI][nPosMoeda],nMoedaCor,dDatabase,,,nTaxaMoeda)
			EndIf
		Next nI
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//|  Soma a diferen‡a na £ltima parcela   |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "BRA"
			aPgtos[Len(aPgtos)][2] := aPgtos[Len(aPgtos)][2] + (nValTPed - nValTot)
		Else
			nValNCC := IIF(Type("nNccUsada") <> "N",0,nNccUsada)
			aPgtos[Len(aPgtos)][2] += xMoeda((nValTPed - nValNCC - nValTot),nMoedaCor,aPgtos[Len(aPgtos)][nPosMoeda],dDatabase,,nTaxaMoeda)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//| Apos o ajuste dos valores de acordo com a fatura atualizar os valores de entrada e financiado   |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nEntrada    := 0
			nFinanciado := 0
			nValParc    := 0
			For nI := 1 To Len(aPgtos)
				If aPgtos[nI,1] == dDataBase
					nEntrada    += xMoeda(aPgtos[nI][2],aPgtos[nI][nPosMoeda],nMoedaCor,dDatabase,,,nTaxaMoeda)
				EndIf
				nValParc += xMoeda(aPgtos[nI][2],aPgtos[nI][nPosMoeda],nMoedaCor,dDatabase,,,nTaxaMoeda)
			Next nI
			nFinanciado := Max(Round(nValParc - nEntrada, nDecs),0)
		EndIf
	EndIf
ElseIf lUsaTroco .AND. lVendaRapida .AND. FunName() <> "LOJA220" //Alimento a variavel nTroco, pois no front loja, eh responsavel pela impressao do troco.
	aEval(aPgtos,{|x| nTrocoTot += x[2]} )
	If Type("nTroco") == "N" .AND. Type("nTroco2") == "N"
		nTroco := nTroco2 := Abs( nTrocoTot - nValFat )
	EndIf
EndIf

If lCheckPag
	For nI := nPosObj To Len(aPgtos)
		aPgtos[nI][3] := aItens[nEl][2]
	Next nI
EndIf

If cPaisLoc <> "BRA"
	For nI := 1 to Len(aPgtos)
		If aPgtos[nI][2] <= 0
			MsgStop( STR0041 )  //"Nenhuma parcela pode ser menor ou igual a zero."
			For nZ:= nPosObj to Len(aPgtos)
				aPgtos[nZ][1] := aTmpPgtos[nZ][1]
				aPgtos[nZ][2] := aTmpPgtos[nZ][2]
				aPgtos[nZ][3] := aTmpPgtos[nZ][3]
				aPgtos[nZ][nPosMoeda] := aTmpPgtos[nZ][nPosMoeda]
			Next nZ
			nEntrada    := nTmpEntr
			nFinanciado := nTmpFinan
			If !lVendaRapida
				oEntrada:Refresh()
				oFinanciado:Refresh()
			EndIf
			Exit
		EndIf
	Next nI
EndIf

oPgtos:Refresh()
aParcTef := aClone(aPgtos)

If ValType(oPgtosAna) == "O"
	oPgtosAna:Refresh()
EndIf

Return .T.
                                 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDDReFillºAutor ³Vendas Clientes      º Data ³  21/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Altera os valores das parcelas para que nao haja inconsis-  º±±
±±º          ³ tencia nessas parcelas.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpN1: Parcela Alterada                                     º±±
±±º          ³ ExpN2: Total das parcelas                                   º±±
±±º          ³ ExpA3: Array de parcelas                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Balcao                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDDReFill( nParcAlt, nTotParc, aParcelas	, nMoedaCor )

Local nI		:= 0											//Variavel de apoio
Local nTotTemp 	:= 0											//Total das parcelas menos o valor da parcela alterada e das anteriores
Local nVlrTemp	:= 0											//Valor das parcelas que nao foram alteradas
Local nNumParc	:= Len( aParcelas ) - nParcAlt					//Numero de parcelas que serao alteradas (Somente a partir da parcela atual)
Local lLenaPgots:= If(Type("aPgtos")=="A" ,Len(aPgtos)==1 ,.F.)	//Verifica se o tamanho do aPgtos e igual a 1

If nParcAlt <> Len( aParcelas ) .OR. lLenaPgots
	nTotTemp := nTotParc
	For nI := 1 To nParcAlt
	
		nTotTemp -= aParcelas[nI][2]					//Soma o valor das parcelas que nao sofrerao alteracao
	Next nI
	
	nVlrTemp	:= nTotTemp / nNumParc					//Calcula o novo valor das parcelas
	
	For nI := nParcAlt+1 To Len( aParcelas )
	
		aParcelas[nI][2] 	:= A410Arred( nVlrTemp, "L4_VALOR", nMoedaCor )
		nTotTemp 			-= A410Arred( nVlrTemp, "L4_VALOR", nMoedaCor )
	Next nI
EndIf
Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FTVDRecVB     ³ Autor ³Vendas Clientes        ³ Data ³ 23/04/01   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz o recalculo do valor base da venda para que o                ³±± 
±±³          ³ acrescimo seja aplicado corretamente. Especifico para            ³±± 
±±³          ³ localizacoes.                                                    ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³  FTVDRecVB(Expn1,Expn2,Expn3,Expn4,Expn5,Expn6,Expn7,Expn8,Expn9)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Expn1 = Valor base da venda               				        ³±± 
±±³          ³ Expn2 = Taxa de juros               				                ³±±
±±³          ³ Expn3 = Desconto atribuido no total da venda                     ³±±
±±³          ³ Expn4 = Taxa de desconto            				                ³±±
±±³          ³ Expn5 = Valor liquido da venda                                   ³±±
±±³          ³ Expn6 = Percentual de desconto      				                ³±±
±±³          ³ Expn7 = Tipo de juros (1=>Simples / 2=>Composto)                 ³±±
±±³          ³ Expn8 = Numero de parcelas do orcamento/venda                    ³±±
±±³          ³ Expn9 = Valor recebido na entrada                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDRecVB(nValorBase,nTxJuros,nTxDesc,nDescLoj,nLiq,nDescPer,nTipoJur,;
                    nNumParcelas,nEntrada,lJurEntrada)

Local lExpress    := .F.
Local lCalcFin    := Iif(SuperGETMV("MV_TXVISTA") == "S",.F.,.T.)
Local nI:=0,nX:=0,nK:=0,nA:=0,nY:=0,nC:=0
Local nAcresItem:=0,nDescItem:=0
Local nValImps:=0
Local cProg       := FunName()
Local nPosDescPro := Iif(cProg<>"FATA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_DESCPRO"}),aPosCpoDet[10][2]) 
Local nPosValItem := Iif(cProg<>"FATA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_VLRITEM"}),aPosCpo[6][2])
Local nPosValUnit := Iif(cProg<>"FATA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_VRUNIT"}),aPosCpo[5][2])
Local nPosQtdItem := Iif(cProg<>"FATA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_QUANT"}),aPosCpo[4][2])
Local nPosTes     := Iif(cProg<>"FATA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_TES"}),aPosCpoDet[03][2])
Local nPosProd    := Iif(cProg<>"FATA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_PRODUTO"}),aPosCpo[2][2]) 
Local nPosItem    := Iif(cProg<>"FATA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_ITEM"}),aPosCpo[1][2]) 
Local nDecs       := MsDecimais(nMoedaCor)
Local nArredIt	  := If(nDecs==0,nDecs,TAMSX3("L2_VRUNIT")[2])
Local nValIT      := 0
Local nDifIT      := 0
Local aTmpAcols   := aClone(aCols)
Local aImposto    := {}
Local aProdSL2    := {}
Local aSL2        := {}
Local aInfImp     := {}
Local cCodProd    := ""
Local lItem		  := (nArredIt > TAMSX3("L2_VLRITEM")[2])
Local nValJurOri  := aDadosJur[1]
Local nValDescOri := aDadosJur[9]
Local nValTaxa    := 0
Local nDivisor    := 0
Local nAcresTot   := 0
Local nPerAcrs    := 0
Local nValImp     := 0
Local cIndImp     := ""
Local cCampoVal   := ""
Local cCampoAlq   := ""

DEFAULT lJurEntrada := .T.

If Type("nDecimais")=="U"
   nDecimais  := 2
EndIf
nDecs		:= If(lItem,nArredIt,nDecimais)
nArredImp   := nDecs

If cPaisLoc == "ARG" .AND. !(SA1->A1_TIPO $ "NI")
	nArredImp	:=	nDecs
EndIf

If ((aImpsTmp   == Nil) .OR. (aImpTmpSL1 == Nil) .OR. (aImpTmpSL2 == Nil) .OR.;
	(aImpSF2Tmp == Nil) .OR. (aImpDupTmp == Nil))
   
	aImpsTmp   := {}
   	aImpSF2Tmp := {}                            
 	aImpDupTmp := {}
   	aImpTmpSL1 := {}
   	aImpTmpSL2 := {}
	nValTotTmp := 0
	nValBaseTmp:= 0
EndIf

If (nTmpLiq == Nil)
	nTmpLiq := 0
EndIf

//Zera o array aDadosJur
AEval(aDadosJur,{|x,y| aDadosJur[y]:=0 })

//Caso a taxa de juros seja igual a Zero a rotina nao eh executada.
If ((nTxjuros == 0) .AND. (nTxDesc == 0)) .AND. ((cProg <> "LOJA010") .AND. (cProg <> "FRTA010"))
	Return(0)
EndIf
                                          
//Variavel que determina a formula para calculo dos juros
If cProg <> "FRTA010" .OR. cProg <> "FATA701"
	nTipoJur := Iif(nTipoJur==Nil,1,nTipoJur)
	If nTipoJur == 2                                             
		nNumParcelas := Iif(lCalcFin,nNumParcelas-1,nNumParcelas)
	EndIf
Else 
	nNumParcelas -= If(nEntrada == 0,0,1)
EndIf

If (cProg <> "FRTA010" .AND. cProg <> "FATA701") .AND. (Empty(aImpsTmp) .OR. (nLiq <> nTmpLiq))
	aImpsTmp := {}
	aImpsTmp := aClone(aImps)
	aImps    := {}
	                              
	aImpSF2Tmp:= {} 
	aImpSF2Tmp:= aClone(aImpVarSF2)
	aImpVarSF2:= {}
	                              
	aImpDupTmp:= {} 
	aImpDupTmp:= aClone(aImpVarDup)
	aImpVarDup:= {}
	
	nValTotTmp:= 0
	nValTotTmp:= nValTotIV 
	nValTotIV := 0
	              
	nValBaseTmp:= 0
	nValBaseTmp:= nValBaseIV 
	nValBaseIV := 0
ElseIf (cProg == "FRTA010" .OR. cProg == "FATA701") .AND. ((Empty(aImpTmpSL1) .AND. Empty(aImpTmpSL2)) .OR. (nLiq <> nTmpLiq))
	aImpTmpSL1 := aClone(aImpsSL1) 
	aImpTmpSL2 := aClone(aImpsSL2)
EndIf

//Armazena o valor Liquido Original da Venda
aDadosJur[2] := nLiq
nTmpLiq      := nLiq

//Verfica se o imposto eh incluido ou descriminado e calcula o novo
//valor base.
If (cProg <> "FRTA010") .AND. (cProg <> "FATA701")
	For nI := 1 To Len(aImpsTmp)
		For nX := 1 To Len(aImpsTmp[nI][06])
			If Substr(aImpsTmp[nI,6,nX,5],2,1) == "1"
				nValorBase   -= aImpsTmp[nI,6,nX,4]
				aDadosJur[6] += aImpsTmp[nI,6,nX,4]
			EndIf
		Next nX
	Next nI                          
Else
	If cProg == "FRTA010"
		For nI := 1 To Len(aImpTmpSL1)
			If aImpTmpSL1[nI,6] == "1"
				nValorBase  -= aImpTmpSL1[nI,3]
				aDadosJur[6]+= aImpTmpSL1[nI,3]
			EndIf
		Next nI
	Else 
		nValorBase  := (nValorBase - FTVDT_ImpsV("1",2)) - nValJurOri + nValDescOri
		aDadosJur[6]+= FTVDT_ImpsV("1",2)
	EndIf	       
EndIf

aDadosJur[3] := nValorBase

//Aqui sera realizado o calculo do acrescimo e tb do desconto, caso o mesmo 
//exista.         
If (nTxJuros == 0) .AND. (nTxDesc == 0)          
	If (cProg <> "FRTA010") .AND. (cProg <> "FATA701")
		aImps     := aClone(aImpsTmp)
		aImpVarSF2:= aClone(aImpSF2Tmp)
		aImpVarDup:= aClone(aImpDupTmp)
		nValTotIV := nValTotTmp
		nValBaseIV:= nValBaseTmp
	Else        
		aImpsSL1 := aClone(aImpTmpSL1)	 
		aImpsSL2 := aClone(aImpTmpSL2)	
	EndIf
Else
	If cProg == "FRTA010" .OR. cProg == "FATA701"
	    aImpsSL1 := {}
	    aImpsSL2 := {}
	Else
		aImps     := {}
		aImpVarSF2:= {}
		aImpVarDup:= {}        
		nValTotIV := 0
		nValBaseIV:= 0
	EndIf       
	
	For nI := 1 To Len(aTmpAcols)
		lExpress := IIf(cProg=="LOJA010",!aTmpAcols[nI][Len(aHeader)+1],.T.)
		If lExpress
			//Calcula o novo valor do item - Desconto no Total
			If (nDescPer > 0) .AND. (cProg <> "FRTA010") .AND. (cProg <> "FATA701")      
				nDescItem    := Round((aTmpAcols[nI][nPosValItem] * nDescPer)/100,nDecimais)
				aDadosJur[5] += nDescItem
				aTmpAcols[nI][nPosValItem] := aTmpAcols[nI][nPosValItem]-nDescItem
			Else
				nDescItem := 0		
			EndIf 
			
			//Calcula o novo valor do item - Desconto na condicao de pagamento
			If nTxDesc > 0 
				nDescItem    := Round((aTmpAcols[nI][nPosValItem] * nTxDesc)/100,nDecimais)
				aDadosJur[9] += nDescItem
				aTmpAcols[nI][nPosValItem] := aTmpAcols[nI][nPosValItem]-nDescItem
				//A posicao so existe qdo a venda esta sendo realizada no 
				//modulo Front Office.
				If nPosDescPro > 0
					If cProg $ "FRTA010|LOJA010"
						aTmpAcols[nI][nPosDescPro] := nDescItem	
					Else
						aColsDet[nI][nPosDescPro] := nDescItem	
					EndIf
				EndIf		
			Else
				nDescItem := 0		
			EndIf
			
			//Verificacao do tipo de juros aplicado.
			//Tipo 1 => Juros Simples
			//Tipo 2 => Juros Composto	
			//Tipo 3 => Tabela Price				
			If nTipoJur == 1
				If cProg <> "FRTA010" .AND. cProg <> "FATA701"
					If lJurEntrada
						nAcresItem := Round((aTmpAcols[nI][nPosValItem] * nTxJuros)/100,nDecimais)
					Else
						If aTmpAcols[nI][nPosValItem] < nEntrada
							nValIT   := 0
							nEntrada -=	aTmpAcols[nI][nPosValItem]
						Else
							nValIT   := aTmpAcols[nI][nPosValItem] - nEntrada
							nEntrada := 0
						EndIf							
							
						If nValIT > 0 
							nAcresItem := Round((nValIT * nTxJuros)/100,nDecimais)
						EndIf
					EndIf
				Else
					//So calcula acrescimo para itens que nao foram excluidos da venda...
					If !aTmpAcols[nI][Len(aHeader)+1]
						If lJurEntrada
							nAcresItem := NoRound((MaFisRet(nI,"IT_TOTAL") * nTxJuros)/100,nDecimais)
						Else
							If aTmpAcols[nI][nPosValItem] < nEntrada
								nValIT   := 0
								nEntrada -=	aTmpAcols[nI][nPosValItem]
							Else
								nValIT   := aTmpAcols[nI][nPosValItem] - nEntrada
								nEntrada := 0
							EndIf							
								
							If nValIT > 0 
								nAcresItem := NoRound((nValIT * nTxJuros)/100,nDecimais)
							EndIf								
						EndIf
			   		EndIf
				EndIf
			ElseIf nTipoJur == 2
				If lJurEntrada				             
					nAcresItem := Round((aTmpAcols[nI][nPosValItem] * (( 1 + (nTxJuros/100)) ^ nNumParcelas)) - aTmpAcols[nI][nPosValItem],nDecimais)
				Else 
					If aTmpAcols[nI][nPosValItem] < nEntrada
						nValIT   := 0
						nEntrada -=	aTmpAcols[nI][nPosValItem]
					Else
						nValIT   := aTmpAcols[nI][nPosValItem] - nEntrada
						nEntrada := 0
					EndIf							
								
					If nValIT > 0 
						nAcresItem := Round((nValIT * (( 1 + (nTxJuros/100)) ^ nNumParcelas)) - nValIT,nDecimais)
					EndIf								
				EndIf				
			ElseIf nTipoJur == 3
				If nI == 1
					nValTaxa   := nTxJuros / 100
					nDivisor   := (1 + nValTaxa) ^ nNumParcelas
					nPrestacao := Round((nValorBase-nEntrada) * ((nDivisor * nValTaxa) / (nDivisor -1)),nDecimais)
					nAcresTot  := (nPrestacao * nNumParcelas) - nValorBase
					nDifer     := nAcresTot
				EndIf	
				
				nPerAcrs   := Round((aTmpAcols[nI][nPosValItem] * 100) / nValorBase,2)
				nAcresItem := Round((nAcresTot * nPerAcrs) / 100,nDecimais)
				nDifer     -= nAcresItem
				If (nI == Len(aTmpAcols)) .AND. (nDifer <> 0)
					nAcresItem += nDifer
				EndIf
			EndIf

			aDadosJur[1] += nAcresItem
	        aDadosJur[7] := nTxJuros
			aTmpAcols[nI][nPosValItem] := Round(MaFisRet(nI,"IT_TOTAL"),nDecimais)	
	
			//Calcula o novo valor unitario considerando o acrescimo proporcional
			aTmpAcols[nI][nPosValUnit] := Round(MaFisRet(nI,"IT_PRCUNI"),If(cProg=="FRTA010".OR.cProg=="FATA701",nDecimais+1,nDecimais))
	        
			If cProg <> "FRTA010" .AND. cProg <> "FATA701"
				SF4->( DbSetOrder(1) )
				SF4->( MsSeek( xFilial("SF4")+aTmpAcols[nI][nPosTes]) )
			
				aImpVarSD2[1] := aTmpAcols[nI][nPosQtdItem]
				aImpVarSD2[2] := aTmpAcols[nI][nPosValUnit]
				aImpVarSD2[3] := aTmpAcols[nI][nPosValItem]
				If (cProg == "LOJA010") .AND. (M->L1_FRETE > 0 .OR. M->L1_SEGURO > 0 .OR. M->L1_DESPESA > 0) .AND. lVlrFSD
					aImpVarSD2[4] := LjRatFrete(If(nI==1,.T.,.F.),nI)
				Else
					aImpVarSD2[4] := 0.00			
				EndIf
				aImpVarSD2[5] := 0.00
				aImpVarSD2[6] := {}
				If cPaisLoc == "COL"
					aImpVarSD2[7] := SA1->A1_CGC // NIT Terceros
				EndIf
				cCodProd := aTmpAcols[nI][nPosProd]
				CalcTesxIp( "S", (aTmpAcols[nI][nPosValItem]-nAcresItem)+nDescItem, aTmpAcols[nI][nPosValItem],cCodProd,0,nI,"BALCAO",0)
				AADD(aImps,aClone(aImpVarSD2))
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava Base de c lculo e Valor do impostos obtidos atrav‚s do ³
				//³ Roteiro da Amarra‡„o Tes X Impostos no array aCols...        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nC := 1 To Len( aImps[nI,6] )
					If aImps[nI,6,nC,4] <> 0.00 .AND. !Empty( aImps[nI,6,nC,6] )
						If ( nE := ASCAN( aImpVarSF2,{ |x| x[1] == aImps[ nI ][6][ nC ][8] } ) ) == 0
							AADD( aImpVarSF2, { aImps[ nI ][6][ nC ][8], 0.00 , aImps[ nI ][6][ nC ][2]  } )
							nE := Len( aImpVarSF2 )
						EndIf

						aImpVarSF2[ nE ][2] += Round( NoRound( aImps[ nI ][6][ nC ][4], nDecs+1), nDecs)

						If ( nE := ASCAN( aImpVarSF2,{ |x| x[1] == aImps[ nI ][6][ nC ][9]  } ) ) == 0
							AADD( aImpVarSF2, { aImps[ nI ][6][ nC ][9], 0.00 , aImps[ nI ][6][ nC ][2]  } )
							nE := Len( aImpVarSF2 )
						EndIf

						aImpVarSF2[ nE,2 ] += Round(NoRound(aImps[nI,6,nC,3],nDecs+1),nDecs)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Acumula em "aImpVarDup" os Impostos que Incidem no Valor  ³
						//³ Total Base da Duplicata...                                ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If SubStr( aImps[nI,6,nC,5],1,1 ) == "1"
							AAdd(aImpVarDup,{aImps[nI,6,nC,1],aImps[nI,6,nC,4]})
						EndIf
					EndIf
				Next nC
				
				//Acertar arredondamentos se calculou algum imposto
				If Len(aImpVarSF2) > 0
					aRedo := {}
					For nX	:=	1	To Len(aImps)
						For nY	:=	1	To Len(aImps[ nX ][6])
							If aImps[ nX ][6][ nY ][4] <> 0
								aImps[ nX ][6][ nY ][4] := Round( NoRound( aImps[ nX ][6][ nY ][4], nDecs+1),nDecs)
								aImps[ nX ][6][ nY ][3] := Round( NoRound( aImps[ nX ][6][ nY ][3], nDecs+1),nDecs)
								If ( nPosImp := ASCAN( aRedo,{ |x| x[1]== aImps[ nX ][6][ nY ][8] .AND. x[2]== aImps[ nX ][6][ nY ][9] } ) ) == 0
									AADD( aRedo,{ aImps[ nX ][6][ nY ][8], aImps[ nX ][6][ nY ][9], aImps[ nX ][6][ nY ][4],aImps[ nX ][6][ nY ][3]})
								Else
									aRedo[ nPosImp ][3] += aImps[ nX ][6][ nY ][4]
									aRedo[ nPosImp ][4] += aImps[ nX ][6][ nY ][3]
								EndIf
							EndIf
						Next nY
					Next nX
				   
					For nX	:=	1	To Len(aRedo)
						//Acertar el redondeo en la base del impuesto
						nPosImp	:=	Ascan( aImpVarSF2,{ |x| x[1] == aRedo[ nX ][1]})
						aImpVarSF2[ nPosImp ][2] := Round( NoRound( aImpVarSF2[ nPosImp ][2], nDecs+1), nDecs)
						nDif	:=	aImpVarSF2[ nPosImp ][2] - aRedo[ nX ][3]
						lAchou	:=	.F.
						While !lAchou
							For nY	:=	1	To Len(aImps)
								If ( nPosIt := ASCAN( aImps[ nY ][6],{ |X| x[8] == aRedo[ nX ][1] } ) ) > 0
									aImps[ nY ][6][ nPosIt ][4] += nDif
									lAchou	:=	.T.
									nY	:=	Len(aImps)+1
								EndIf
							Next nY
						End
						//Acertar el redondeo en el valor del impuesto
						nPosImp	:=	Ascan(aImpVarSF2,{|x| x[1]==aRedo[nX][2]})
						aImpVarSF2[ nPosImp ][2] := Round( NoRound( aImpVarSF2[ nPosImp ][2], nDecs+1), nDecs)
						nDif	:=	aImpVarSF2[ nPosImp ][2] - aRedo[ nX ][4]
						lAchou	:=	.F.
						While !lAchou
							For nY	:=	1	To Len(aImps)
								If ( nPosIt := ASCAN( aImps[ nY ][6],{|X| x[9] == aRedo[ nX ][2] } ) ) > 0
									aImps[ nY ][6][ nPosIt ][3] += nDif
									lAchou	:=	.T.
									nY	:=	Len(aImps)+1
								EndIf
							Next nY
						End
					Next nX
				EndIf
			Else                         
				If cProg == "FRTA010"
					If !aTmpAcols[nI][Len(aHeader)+1]
						lRecalImp := .T. //Determina que ocorreu um calculo de acrescimo...
						//Calcula o novo valor do item
						nValIT    := (aTmpAcols[nI][nPosQtdItem] * aTmpAcols[nI][nPosValUnit])
						nDifIT    += nValIT - NoRound(aTmpAcols[nI][nPosQtdItem]*aTmpAcols[nI][nPosValUnit],nDecimais)              
						nVlrTotIT := NoRound(aTmpAcols[nI][nPosQtdItem]*aTmpAcols[nI][nPosValUnit],nDecimais)
						If nI == Len(aTmpAcols)
							nVlrTotIT += nDifIT				
							aTmpAcols[nI][nPosValItem] := nVlrTotIT
						EndIf
						nTotImp   := 0
					    aInfImp   := TesImpInf(aTmpAcols[nI][nPosTes])
						MaFisIni(SA1->A1_COD, SA1->A1_LOJA, "C", "S", SA1->A1_TIPO,,, .F., "SBI")
						MaFisAdd(aTmpAcols[nI][nPosProd],aTmpAcols[nI][nPosTes],aTmpAcols[nI][nPosQtdItem],aTmpAcols[nI][nPosValUnit], 0, "", "",, 0, 0, 0, 0, nVlrTotIT, 0)
					    Aadd(aImpsSL2,{aTmpAcols[nI][nPosProd],aTmpAcols[nI][nPosTes],{}})
					    For nA := 1 to Len(aInfImp)
					       	If ( nE := ASCAN( aImpsSL1,{ |x| x[1] == aInfImp[ nA ][1] } ) ) == 0
					        	Aadd( aImpsSL1,{ aInfImp[ nA ][1], "L1_" + SUBSTR( aInfImp[ nA ][6], 4, 7), 0, "L1_" + SUBSTR( aInfImp[ nA ][8], 4, 7), 0, aInfImp[ nA ][3], aInfImp[ nA ][9] } )
					        	nE := Len(aImpsSL1)
					       	EndIf   
					       	cIndImp   := SUBSTR( aInfImp[ nA ][2], 10, 1)               
					       	cCampoVal := "IT_VALIV"  + cIndImp		    
					       	cCampoAlq := "IT_ALIQIV" + cIndImp
					       	nValImp   := Round(MaFisRet(nI,cCampoVal),nDecimais) 
					       	FRTGeraImp(@aImposto,aInfImp[nA],nValImp,aTmpAcols[nI][nPosQtdItem],aTmpAcols[nI][nPosValUnit],nI,cIndImp)			   
						   	AAdd(aImpsSL2[nI][3],aClone(aImposto))
						   	nTotImp += (nValImp * aImposto[10,Val(Subs(aImposto[5],2,1))])			   
						   	aImpsSL1[ nE,3 ] += aImpsSL2[len(aImpsSL2)][3][nA][4]	//Valor do imposto no cabecalho		   			   
						   	aImpsSL1[ nE,5 ] += aImpsSL2[len(aImpsSL2)][3][nA][3]	//Base do imposto no cabecalho		   			   		   
					    Next nA      
					    AAdd(aImpsSL2[nI],aTmpAcols[nI][nPosItem])
					    AAdd(aImpsSL2[nI],.F.)
					                         
						aTmpAcols[nI][nPosValUnit] := Round(aTmpAcols[nI][nPosValUnit],nDecimais)			    
						aProdSL2 := {	{"L2_VRUNIT" , aTmpAcols[nI][nPosValUnit]},;
						             	{"L2_VLRITEM", nVlrTotIT},;
									    {"L2_ITEM"   , aTmpAcols[nI][nPosItem]},;
	   								    {"L2_DESCPRO", aTmpAcols[nI][nPosDescPro]}}
					
						For nK := 1 to Len(aImpsSL2[nI][3])
					    	Aadd(aProdSL2,{aImpsSL2[nI][3][nK][6],aImpsSL2[nI][3][nK][4]})   //Valor do imposto
				            Aadd(aProdSL2,{aImpsSL2[nI][3][nK][7],aImpsSL2[nI][3][nK][3]})   //Base do imposto         
				            Aadd(aProdSL2,{"L2_ALQIMP"+Substr(aImpsSL2[nI][3][nK][7],10,1),aImpsSL2[nI][3][nK][2]})   //Aliquota do imposto                           
				        Next nK   
						AAdd(aSL2,aClone(aProdSL2))
						nValImps += Round(nTotImp,nDecimais) 
					Else                                     
						//Insere linha original no aImpsSL2 para que ele permaneca
						//com o mesmo tamanho...
					    AAdd(aImpsSL2,aClone(aImpTmpSL2[nI]))
					EndIf
				Else
					nValIT    := (aTmpAcols[nI][nPosQtdItem] * aTmpAcols[nI][nPosValUnit])
					nDifIT    += nValIT - NoRound(aTmpAcols[nI][nPosQtdItem]*aTmpAcols[nI][nPosValUnit],nDecimais)              
					nVlrTotIT := NoRound(aTmpAcols[nI][nPosQtdItem]*aTmpAcols[nI][nPosValUnit],nDecimais)
					If nI == Len(aTmpAcols)
						nVlrTotIT += nDifIT				
						aTmpAcols[nI][nPosValItem] := nVlrTotIT
					EndIf
					aTmpAcols[nI][nPosValUnit] := Round(aTmpAcols[nI][nPosValUnit],nDecimais)			    

					// Acerta o valor unitario nas funcoes fiscais...
					MaFisAlt("IT_PRCUNI",aTmpAcols[nI][nPosValUnit],nI)
					
					aCols[nI][nPosValUnit] := aTmpAcols[nI][nPosValUnit]
					aCols[nI][nPosValItem] := aTmpAcols[nI][nPosValUnit]*aTmpAcols[nI][nPosQtdItem]
					
					// Executa o recalculo dos impostos variaveis...
					FTVDRecalImp(nI,6,"IT_VALMERC",aTmpAcols[nI][nPosValUnit]*aTmpAcols[nI][nPosQtdItem])
					                       
					If nI == Len(aTmpAcols)						
						nValImps := FTVDT_ImpsV("1",2)           

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Ajusta os valores de desconto (valor e percentual)           ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If aDadosJur[9] <> 0
						    FTVDT_DscV( 2, aDadosJur[9] )
						    FTVDT_DscP( 2, nTxDesc )
						    aDesconto[1] := 2
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	Next nI      
	       
	If cProg <> "FRTA010" .AND. cProg <> "FATA701"
		//Verifica se o imposto eh incluido ou descriminado
		For nI := 1 To Len(aImps)
			For nX := 1 To Len(aImps[nI][06])
				If Substr(aImps[nI,6,nX,5],2,1) == "1"
					nValImps += Round(aImps[nI,6,nX,4],nDecimais)
				EndIf
			Next nX
		Next nI
		
		For nX	:= 1 To Len(aImps)
			aInfImp	:=	TesImpInf(aTmpAcols[nX][nPosTes])
			For nY	:=	1	To Len(aImps[nX][6])
				If ( aInfImp[nY][3]=="1" )
					nValTotIV	+= aImps[nX][6][nY][4]
				EndIf
			Next nY
		Next nX
		nValTotIV  := Round(NoRound(nValTotIV,nArredImp+1),nArredImp )
		nValBaseIV := Round(NoRound(nValTotIV,nArredImp+1),nArredImp )	
	Else 
		If cProg == "FRTA010"
			MaFisEnd()
			FRTGravaSL2(aSL2) //Função para atulizar o arquivo SL2 -  Localizações			   
		EndIf
	EndIf
	aDadosJur[4] := nValImps
	aDadosJur[7] := nTxJuros  
	aDadosJur[8] := nDescLoj
EndIf

If nValImps == 0
	nValImps := aDadosJur[6]
	If cProg == "FRTA010"
		For nI := 1 To Len(aTmpAcols)
			If !aTmpAcols[nI][Len(aHeader)+1]
	   			aProdSL2  := {}
				nVlrTotIT := aTmpAcols[nI][nPosQtdItem] * aTmpAcols[nI][nPosValUnit]
				aProdSL2 := {	{"L2_VRUNIT" , aTmpAcols[nI][nPosValUnit]},;
				             	{"L2_VLRITEM", nVlrTotIT},;
							    {"L2_ITEM"   , aTmpAcols[nI][nPosItem]}}	
				
				For nK := 1 to Len(aImpTmpSL2[nI][03])
		    		Aadd(aProdSL2,{aImpTmpSL2[nI][03][nK][6],aImpTmpSL2[nI][03][nK][4]})   //Valor do imposto
	            	Aadd(aProdSL2,{aImpTmpSL2[nI][03][nK][7],aImpTmpSL2[nI][03][nK][3]})   //Base do imposto         
	            	Aadd(aProdSL2,{"L2_ALQIMP"+Substr(aImpTmpSL2[nI][03][nK][7],10,1),aImpTmpSL2[nI][03][nK][2]})   //Aliquota do imposto                           
		        Next nK   
	   			AAdd(aSL2,aClone(aProdSL2))
	   		EndIf						    
		Next nI
		FRTGravaSL2(aSL2)
		
		//Zera o array aDadosJur
		If (nTxjuros == 0) .AND. (nTxDesc == 0)
			AEval(aDadosJur,{|x,y| aDadosJur[y]:=0 })
		EndIf 
	EndIf
EndIf

Return(nValImps)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ljxDLerCar³ Autor ³ Vendas Clientes       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Le os cartoes de credito                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FTVDLerCarta(aReceb[nPos,3])                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³1 - Tipo de Administrador - Ex: CC, CO, VA                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDLerCarta(cTipo, lFator)
Local aCartoes  := {}

DEFAULT lFator  := .F.

DbSelectArea("SAE")
MsSeek(xFilial("SAE"))

While !Eof() .AND. xFilial("SAE") == SAE->AE_FILIAL
	If Alltrim(SAE->AE_TIPO) == AllTrim(cTipo)
		If lFator
			If Alltrim(Upper(SAE->AE_USAFATO)) == "S"
				Aadd(aCartoes , SAE->AE_COD + " - " + Capital(SubStr(SAE->AE_DESC,1,25)))
			EndIf
		Else
			Aadd(aCartoes , SAE->AE_COD + " - " + Capital(SubStr(SAE->AE_DESC,1,25)))
		EndIf
	EndIf
	dbSkip()
End

If Empty(aCartoes) //.AND. !lFator
	// Admin. n„o Cadastrada
	Aadd(aCartoes, Capital( STR0042 ))
EndIf

Return aCartoes
                           
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FTVDRetVConv ³ Autor ³Vendas Clientes        ³Data  ³29/01/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retornar o valor da parcela convertido para a moeda           ³±±
±±³          ³ selecionada.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FTVDRetVConv(ExpC1,ExpO1,ExpN1,ExpO2,ExpA1,ExpA2)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Moeda da parcela     				                 ³±±
±±³          ³ ExpO1 := Objeto referente ao combo da moeda da parcela        ³±±
±±³          ³ ExpN1 := Valor da parcela				                     ³±±
±±³          ³ ExpO2 := Objeto do get do valor da parcela                    ³±±
±±³          ³ ExpA1 := Matriz utilizada no combo da moeda da parcela        ³±±
±±³          ³ ExpA2 := Matriz com o valor da parcela em diversas moedas     ³±±
±±³          ³ ExpC2 := origem da chamada da rotina("BALCAO" ou "FRONT")     ³±±
±±³          ³ ExpC3 := tipo da venda("0"-Balcao, "1"-Front, "2"-Rapida)     ³±±
±±³          ³ ExpC4 := Forma de pagamento ($, US$, R$...)                   ³±±
±±³          ³ ExpO5 := Objeto para exibir o oComboMoeda (FRTA271)			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Venda Balcao  	     									     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDRetVConv( cMoedaTit	,	oComboMoeda	,nValor	,		oValor,;
						aCbxMoeda	,	aVal		,cOrigem,	cTipoVenda,;
						cSimbMoeda 	,	oDlgFRT)
Local oDlgConv
Local oLbx
Local oOk  	  := LoadBitMap(GetResources(), "LBOK")
Local oNo	  := LoadBitMap(GetResources(), "LBNO")
Local aSizes  := {05,40,25}
Local aFields := {" ", STR0043, STR0044 }  //Valor###Moeda
Local nI      := 0
Local nOpc    := 0  
Local nValParc:= 0
Local lIgual  := .F.

DEFAULT cOrigem  := "BALCAO"

If Empty(aVal)
	For nI := 1 To Len(aCbxMoeda)
		nValParc := Round(xMoeda(nValor,oComboMoeda:nAt,nI,dDataBase,MsDecimais(nI)+1),MsDecimais(nI))
		AAdd(aVal,{-1,nValParc,aCbxMoeda[nI],MsDecimais(nI),nValParc,SuperGetMV("MV_SIMB"+AllTrim(Str(nI)))})
	Next nI
Else
	If aVal[ AScan( aVal, { |x| TRIM(x[3]) == TRIM(cMoedaTit)})][5] == nValor
		lIgual := .T.
	EndIf

	For nI := 1 To Len(aCbxMoeda)
		If lIgual
			aVal[nI,1] := -1
			aVal[nI,2] := aVal[nI,5]
		Else                             
			nValParc := Round(xMoeda(nValor,oComboMoeda:nAt,nI,dDataBase,MsDecimais(nI)+1),MsDecimais(nI))
			aVal[nI,1] := -1
			aVal[nI,2] := nValParc
			aVal[nI,5] := nValParc
		EndIf
	Next nI
EndIf

If cOrigem == "BALCAO"
   DEFINE MSDIALOG oDlgConv FROM 12,65 TO 25,95 TITLE STR0045 ;  //"Selecao do Valor e da Moeda" 
   STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgLoja
ElseIf cTipoVenda == "1"  //Front
   DEFINE MSDIALOG oDlgConv FROM 12,65 TO 25,95 TITLE STR0045 ;  //"Selecao do Valor e da Moeda" 
   STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgFRT
ElseIf cTipoVenda == "2"  //Rapida
   DEFINE MSDIALOG oDlgConv FROM 12,65 TO 25,95 TITLE STR0045 ;  //"Selecao do Valor e da Moeda" 
   STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgRapid
EndIf
//                      LS  CE  CD  LI
oLBx := TWBrowse():New(010,004,110,060,,aFields,aSizes,oDlgConv,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
oLBx:SetArray(aVal)       
oLBx:bLDblClick	:= {|| FTVDMkBrw(@aVal,@oLbx)}
oLBx:bLine := {|| {IIF(aVal[oLBx:nAt,1]==-1,oNo,oOk),TransForm(aVal[oLBx:nAt,2],Tm(aVal[oLBx:nAt,2],16,aVal[oLBx:nAt,4])),aVal[oLBx:nAt,3]}}

DEFINE SBUTTON FROM 075,058 TYPE 1 ACTION (nOpc:=1,oDlgConv:End()) ENABLE OF oDlgConv
DEFINE SBUTTON FROM 075,088 TYPE 2 ACTION (nOpc:=2,oDlgConv:End()) ENABLE OF oDlgConv

ACTIVATE MSDIALOG oDlgConv

If nOpc == 1
	If ( nI := AScan( aVal, { |x| x[1] == 1 } ) ) > 0
		nValor := aVal[nI,2]
		oValor:Refresh()
			
		cMoedaTit  := aVal[nI,3]
		oComboMoeda:nAt := AScan( oComboMoeda:aItems, { |x| TRIM(x) == TRIM(cMoedaTit) } )
		oComboMoeda:Refresh()
		
		cSimbMoeda := aVal[nI,6]
	EndIf
EndIf

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDFirst ³ Autor ³ Vendas Clientes       ³ Data ³    07/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica a Entrada na condicao negociada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FTVDFirst( )                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDFirst(	nValorBase	, nEntNeg	, nFinanciado	, nParcelas,;
					nParNeg		, oParNeg	, oEntNeg	)

Local lRet := .T.

If nEntNeg > nValorBase
	Help( " ", 0, "ENTRADA" )
	lRet := .F.
EndIf
If lRet
	If nEntNeg <> 0 .AND. nParcelas==1 .AND. nEntNeg < nValorBase .AND.;
		nEntNeg > 0
		nParcelas++
	EndIf
	If nEntNeg == nValorBase
		nParcelas := 1
	EndIf
	
	nFinanciado := nValorBase - nEntNeg
	
	If nEntNeg == nValorBase
		nParNeg := 1
		oParNeg:Refresh()
	ElseIf nEntNeg < nValorBase .AND. nParNeg < 2
		nParNeg := 2
		oParNeg:Refresh()
	EndIf
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FTVDCbFor ³ Autor ³ Vendas Clientes       ³ Data ³ 31.07.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida forma do ComboBox 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SigaLoja													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDCbFor(	oCheckPag	, lCheckPag	, aMatriz	, cComboPag	,;
					aItens		, aPgtos)

Local cEspecie := "DINHEIRO"

If cPaisLoc <> "BRA" .AND. SX5->(MsSeek( cFilial+"24"+Alltrim(SuperGetMV("MV_SIMB1"))))
	cEspecie := AllTrim(X5Descri())
EndIf
If Len(aPgtos) > 1
	
	If Upper(cComboPag) == cEspecie
		lCheckPag := .F.
		oCheckPag:Disable()
		oCheckPag:Refresh()
	Else
		// Verifica se o CheckBox "Utiliza nas próximas parcelas" vira marcado ou desmarcado
		lCheckPag := (AllTrim(aItens[Ascan( aItens, { |x| x[1] = cComboPag } )][2]) $ SuperGetMV("MV_PRXPARC"))
		oCheckPag:Enable()
		oCheckPag:Refresh()
	EndIf
Else
	lCheckPag := .F.
	oCheckPag:Disable()
	oCheckPag:Refresh()
EndIf

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FTVDDDtVcto³ Autor ³Vendas Clientes        ³Data  ³12/11/02   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da data de vencimento do cheque.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := Lj010Imps(ExpD1,ExpD2,ExpC1,ExpO1,ExpA1)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 := Data de Vencimento  				               ³±±
±±³          ³ ExpD1 := Data              				                   ³±±
±±³          ³ ExpC1 := Combo de pagamento				                   ³±±
±±³          ³ ExpO1 := Tela de pagamentos				                   ³±±
±±³          ³ ExpA1 := Matriz contendo as datas e valores para pagamentos ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Venda Balcao  											   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDDDtVcto(	dDataEmis,		dDataForm,		cComboPag,		oPgtos,;
						aPgtos	)
Local lRet := .T.

If FunName() == "LOJA220" .AND.  ExistBlock("FTVD220DATE")
	lRet := ExecBlock("FTVD220DATE",.F.,.F.,{dDataEmis,dDataForm,cComboPag,"DDATAEMIS",oListForma,aFormas})
ElseIf FunName() == "LOJA010" .AND. ExistBlock("FTVD010DATE")
	lRet := ExecBlock("FTVD010DATE",.F.,.F.,{dDataEmis,dDataForm,cComboPag,"DDATAFORM",oPgtos,aPgtos})
Else
	If dDataBase <= dDataForm .AND. dDataForm >= dDataEmis
		lRet := .T.
	Else
		MsgStop(STR0046)
		lRet := .F.
	EndIf
EndIf			  

Return( lRet )	

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FTVDMkBrw    ³ Autor ³Vendas Clientes        ³Data  ³29/01/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Controla a marca/desmarca realizada na selecao do valor da    ³±±
±±³          ³ parcela convertido.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FTVDMkBrw(ExpA1,ExpO1)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 := Matriz com o valor da parcela em diversas moedas     ³±±
±±³          ³ ExpO1 := Objeto referente ao TWBrowse                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Venda Balcao  	     									     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FTVDMkBrw(aVal,oLbx)
Local nPosCol := oLBx:ColPos 
Local nValParc:= aVal[oLBx:nAt,1]
                                    
If nPosCol == 1
	aEval(aVal,{|x,y| x[1]:=IIF(y <> oLBx:nAt,-1,1)})
ElseIf aVal[oLBx:nAt,1] == 1
	oLBx:ColPos := 2
	MaFisEditCell(@nValParc,oLBx,PesqPict("SL4","L4_VALOR",_PICTURE,oLBx:nAt),2,'FTVDEVldGet()') 
EndIf

oLBx:ColPos := 1
SysRefresh()
oLBx:Refresh()

Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDGetCh ³ Autor ³ Vendas Clientes       ³ Data ³ 25/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Solicita os dados do Cheque.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Loja220                                                     ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGetCh(	oDlgRapid	, cOrcam	, aCheques		, cCliente	,; 
					cLojaCli	, aParcelas	, lUsaDisplay )

Local oDlgTel
Local lCheckTe  	:=.F.
Local nVlrCheq  	:= aCheques[1][2]
Local dDtVenc   	:= aCheques[1][1]
Local nParc     	:= 1 
Local nTamBanco     := TamSX3("EF_BANCO")[1]
Local nTamAgencia	:= TamSX3("EF_AGENCIA")[1]
Local nTamConta		:= TamSX3("EF_CONTA")[1]
Local nTamCheque	:= TamSX3("EF_NUM")[1]
Local nTamComp		:= TamSX3("EF_COMP")[1] 
Local nTamRg		:= TamSX3("EF_RG")[1] 
Local nTamTel		:= TamSX3("EF_TEL")[1] 
Local cBanco    	:= Space(nTamBanco)
Local cAgencia  	:= Space(nTamAgencia)
Local cConta    	:= Space(nTamConta)
Local cCheque   	:= Space(nTamCheque)
Local cComp     	:= Space(nTamComp)
Local cRg       	:= Space(nTamRg)
Local cTelefone		:= Space(nTamTel)
Local lCheckCh 	  	:= .F.
Local nI        	:= 1
Local nVezes   	 	:= Len(aCheques)
Local aArea     	:= GetArea()
Local lLeuCmc7 		:= .F.
Local lRet      	:= .F.  // Verifica se o Usuario voltou para as formas de pgto.
Local lVolta    	:= .F.  // Verica se precionou o botao para voltar // &Confirma / &Avan‡ar >
Local cCapBut2 		:= If(nParc == nVezes, STR0047, STR0048 )
Local aCmc7     	:= {}
Local lPrimeiro		:= .T.
// Utiliza a Razao Social (M0_NOMECOM) como Nome do Favorecido, se estiver em branco utiliza o nome fantasia (M0_NOME)
Local cFavorec  	:= If(Empty(SM0->M0_NOMECOM),SM0->M0_NOME,SM0->M0_NOMECOM)
Local cCidade   	:= If(Empty(Substr(SM0->M0_CIDCOB,1,15)),"Sao Paulo",Substr(SM0->M0_CIDCOB,1,15))
Local nValor    	:= 0
Local dEmissao  	:= dDataBase
Local nCMC7CHQ 		:= If(!lUsaCmc7,1,SUPERGETMV("MV_CMC7CHQ"))
Local cObs      	:= ''
Local cVerso    	:= ''
Local cLabelDoc 	:= ""
Local xRetChq		// Variavel que recebe o retorno do ponto de entrada FTVDIMPCHQ

Static aDadosCheq := {}
Static cUltOrcam  := ""

If Empty(cUltOrcam) .OR. cUltOrcam <> cOrcam
	aDadosCheq := {}
	cUltOrcam  := cOrcam
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no cliente para buscar o Telefone e o RG ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SA1")
DbSetOrder(1)
If MsSeek( xFilial("SA1") + cCliente + cLojaCli )
	cTelefone := SA1->A1_TEL
	cRg       := SA1->A1_RG
EndIf

If lUsaCmc7
	aDadosCheq := {}
	For nParc := 1 to Len(aCheques)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama a funcao para ler o Cmc7 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCmc7 := LjLeCmc7(nParc)
		If Len(aCmc7) > 0
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o cheque j  foi digitado ou gravado ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len( aDadosCheq ) > 0
				If !FTVDVerChDig(	aCmc7[1]	, aCmc7[3]	, aCmc7[4]	, aCmc7[2]	,;
									aDadosCheq	, nParc)
					nParc --
					Loop
				EndIf
			EndIf
			
			Aadd( aDadosCheq, {.T.,aCmc7[1],aCmc7[2],aCmc7[3],aCmc7[4],;
			cRg, cTelefone, .F. ,aCmc7[5] } )
			
			lLeuCmc7 := .T.
			lRet		:= .T.
			If nCMC7CHQ == 2
				nValor	 := aParcelas[nParc][2]
				If(lUsaCH,FTVDImpCheque( aCmc7[1], aCmc7[3], aCmc7[4], aCmc7[2], @nValor, @cFavorec,;
				@cCidade, @dEmissao, @cObs, @cVerso ),.T.)
			EndIF
		Else
			// Erro ao tentar ler o cheque , Tentar novamente ou cancelar e informar manualmente?
			// Aten‡„o
			lRet := MsgYesNo( STR0049, STR0050 )
			If lRet
				nParc --
				Loop
			Else
				lLeuCmc7 := .F.
				lRet		:= .F.
				If nCMC7CHQ == 1
					Exit
				EndIF
			EndIf
		EndIf
		If nCMC7CHQ == 2
			While !lVolta
				If ExistBlock("FTVD020CHQ")
					aDadosCheq := AClone(Execblock("FTVD020CHQ",.F.,.F.,aDadosCheq))
				Else
					FTVDCheq(	@oDlgRapid	, @nVlrCheq		, @dDtVenc		, @nParc	,;
								@nVezes		, @cBanco		, @cAgencia		, @cConta	,;
								@cCheque	, @cRg			, @cTelefone	, @lCheckTe	,;
								@lVolta		, @cCapBut2		, @lPrimeiro	, @lRet		,;
								@aDadosCheq	, @lCheckCh		, @aCheques		, nCMC7CHQ	,;
								@cComp		, @aParcelas	, @lUsaDisplay)
				EndIf
				If lVolta == .F.
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se os campos obrigatorios foram digitados ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If FTVDValCampCh(	cBanco		, cAgencia	, cConta	, cCheque	,;
										aDadosCheq	, nParc)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica quando a duplicidade de cheques na base e na venda atual. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If FTVDVerChDig(	cBanco		, cAgencia	, cConta	, cCheque	,;
											aDadosCheq	, nParc)
							lRet		:= .T.
							Aadd( aDadosCheq, { lRet,cBanco,cCheque,cAgencia,cConta,cRg,;
							cTelefone,.F. })
							nValor	 := aParcelas[nParc][2]
							If(lUsaCH,FTVDImpCheque( cBanco, cAgencia, cConta, cCheque, @nValor, @cFavorec,;
							@cCidade, @dEmissao, @cObs, @cVerso ),.T.)
							lVolta := .T.
						EndIf
					EndIf
				EndIf
			End
		EndIf
		lVolta := .F.
	Next nParc
	
	If (Empty( cTelefone ) .OR. Empty( cRg )) .AND. lLeuCmc7
		// Dados do Cliente
		DEFINE MSDIALOG oDlgTel FROM	69,140 TO 243,313 TITLE STR0051 PIXEL;
		STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgRapid
		
		DEFINE FONT oFont NAME "TIMES NEW ROMAN" SIZE 6,16 BOLD
		// &Telefone/Rg
		If cPaisLoc == "BRA"		
		   @	5,  6 TO 60, 77 LABEL STR0052 OF oDlgTel	PIXEL
		Else    
		   cLabelDoc  := STR0053+AllTrim(RetTitle("A1_RG"))  //"&Telefone/"	   	
		   @	5,  6 TO 60, 77 LABEL cLabelDoc OF oDlgTel	PIXEL		
		EndIf   		   
		@ 17, 15 MSGET oTelefone VAR cTelefone SIZE 54, 10 OF oDlgTel PIXEL;
		PICTURE PesqPict("SA1","A1_TEL",15)
		@ 33, 15 MSGET oRg		 VAR cRG 		SIZE 54, 10 OF oDlgTel PIXEL;
		PICTURE PesqPict("SA1","A1_RG",15)
		
		@ 50,8 CHECKBOX oCheckTe VAR lCheckTe PROMPT STR0054 SIZE 66,8	OF oDlgtel FONT oFont PIXEL
		
		DEFINE SBUTTON FROM 64, 30 TYPE 1 ENABLE OF oDlgTel;
		ACTION (oDlgTel:End()) PIXEL
		
		ACTIVATE MSDIALOG oDlgTel CENTERED
		For nI := 1 to Len(aDadosCheq)
			aDadosCheq[nI][6] := cRg
			aDadosCheq[nI][7] := cTelefone
			aDadosCheq[nI][8] := lCheckTe
		Next nI
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Solicita a digita‡Æo manual do cheque caso o operador nao utilize ³
//³ o leitor Cmc7 ou se ocorreu algum error na leitura.					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lLeuCmc7 .AND. nCMC7CHQ == 1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Permitir a utilizacao de leitores de CMC7 conectados diretamente no teclado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If ExistBlock("FTVDCMC7TC")
    	aCMC7 := Execblock("FTVDCMC7TC", .T., .T.)
		aAdd( aDadosCheq, {.T.,aCmc7[1],aCmc7[2],aCmc7[3],aCmc7[4], cRg, cTelefone, .F. ,aCmc7[5] } )
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se mudou a condicao zera array ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len( aDadosCheq ) <> nVezes
		aDadosCheq := {}
		cBanco	   := Space(nTamBanco)
		cAgencia   := Space(nTamAgencia)
		cConta	   := Space(nTamConta)
		cCheque	   := Space(nTamCheque)
		cRG        := IIf( Empty(cRG)      , Space(nTamRg), cRG       )
		cTelefone  := IIF( Empty(cTelefone), Space(nTamTel), cTelefone )
		cComp 	   := Space(nTamComp)
		lCheckTe   := .F.
		For nParc := 1 to nVezes
			Aadd( aDadosCheq , { lRet,cBanco, cCheque, cAgencia, cConta,;
			cRg, cTelefone, lCheckTe ,cComp} )
		Next nParc
		nParc := 1
	Else
		cBanco	  := aDadosCheq[nParc,2]
		cCheque	  := aDadosCheq[nParc,3]
		cAgencia  := aDadosCheq[nParc,4]
		cConta	  := aDadosCheq[nParc,5]
		cRG		  := aDadosCheq[nParc,6]
		cTelefone := aDadosCheq[nParc,7]
		lCheckTe  := aDadosCheq[nParc,8]
		cComp 	  := aDadosCheq[nParc,9]
	EndIf

	If ExistBlock("FTVD020CHQ")
		aDadosCheq := AClone(Execblock("FTVD020CHQ",.F.,.F.,aDadosCheq))
	Else
		FTVDCheq(	@oDlgRapid	, @nVlrCheq		, @dDtVenc		, @nParc	,;
					@nVezes		, @cBanco		, @cAgencia		, @cConta	,;
					@cCheque	, @cRg			, @cTelefone	, @lCheckTe	,;
					@lVolta		, @cCapBut2		, @lPrimeiro	, @lRet		,;
					@aDadosCheq	, @lCheckCh		, @aCheques		, nCMC7CHQ	,;
					@cComp		, @aParcelas	, @lUsaDisplay)
	EndIf
EndIf

If lRet
	aDadosCheq[1][1] := .T.  // Tudo OK com os dados do cheque.
	
	// Pode ser utilizado para impressao de cheque e/ou consulta ao Serasa
	LJDadosCh( cBanco,cAgencia,cConta,cCheque )
	If ExistBlock("FTVDIMPCHQ")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Envia os dados do cheque para o ponto de entrada e recebe ³
		//³os dados novamente.                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xRetChq := ExecBlock("FTVDIMPCHQ",.F.,.F.,{aDadosCheq})
		
		If Valtype(xRetChq) == "A"
			aDadosCheq := AClone(xRetChq)
		EndIf		
	EndIf	
EndIf

RestArea( aArea )

Return aDadosCheq

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDChkVenda³ Autor ³ Vendas Clientes     ³ Data ³ 09/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica diversas atributos para liberar o acesso a venda   ³±±
±±³          ³para o caixa que esta tentando entrar na rotina de venda	  ³±±
±±³          ³R pida.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Exl1 - True ou False                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDChkVenda(lChkCXAber,lFrontExe)
Local lRet 			:= .T.
Local lAchouSX5  	:= .F.
Local lAchouSA6  	:= .T.

DEFAULT lChkCXAber 	:= .T.			// Usado pelo Front Loja (Nao checar o CX, pois eh feito posteriormente)
DEFAULT lFrontExe	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for administrador nao deixa fazer a venda ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If __cUserID == "000000"
	
	// O administrador n„o poder  efetuar vendas. Utilize a op‡„o"
	// Senhas/Caixas no Menu Miscelƒnea para incluir um Caixa. Caso"
	// j  exista um cadastrado, re-entre no sistema com a senha de Caixa
	MsgInfo( STR0055 + STR0056 + STR0057 )
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A ocorrencia 25 (ACS), verifica se o usu rio ³
//³ poder  ou n„o efetuar um Atendimento.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If !ChkPsw(25)
		lRet := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usuario esta cadastrado como caixa. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(lFrontExe)
	If lRet
		DbSelectArea( "SX5" )
		SX5->(MsSeek( xFilial("SX5") + "23" ))
		While SX5->(!Eof()) .AND. xFilial("SX5") == SX5->X5_FILIAL .AND.;
			SX5->X5_TABELA == "23"
			If Upper(Trim(X5Descri())) == AllTrim(Upper(cUserName))
				lAchouSx5 := .T.
				Exit
			EndIf
			SX5->( DBSkip() )
		End
	EndIf
	If lAchouSx5 .AND. lRet
		DbSelectArea( "SA6" )
		If !(SA6->(MsSeek( xFilial("SA6") + SubStr( SX5->X5_CHAVE, 1, 3 ) ) ) )
			lAchouSa6 := .F.
		EndIf
	EndIf
	If !lAchouSx5 .AND. lRet
		Help( " ", 1, "NOCAIXASX5" )
		lRet := .F.
	EndIf
	If !lAchouSA6 .AND. lRet
		Help( " ", 1, "NOCAIXASA6" )
		lRet := .F.
	EndIf
Else
	If Empty(xNumCaixa())
		lRet := .F.
	EndIf
EndIf

If lChkCXAber.AND. lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Caixa esta Aberto. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !FTVDCxAberto() .AND. lRet
		lRet := .F.
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjxDChoicA³ Autor ³ Vendas Clientes       ³ Data ³ 28/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Solicita a escolha da Administradora da forma de pagto.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpC1 - Forma de pagamento. Ex: CC                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDChoicAdm( aAdm, cAdm, oComboAdm, cComboAdm, oCheckPag )
Local lRet  := .F.
Local aArea := GetArea()

DbSelectArea("SAE")
DbSetOrder(1)
MsSeek( xfilial("SAE") )

aAdm := {}
While !Eof() .AND. xFilial("SAE") == SAE->AE_FILIAL
	If SAE->AE_TIPO == cAdm
		Aadd( aAdm, SAE->AE_COD + " - " + SAE->AE_DESC )
	EndIf
	dbSkip()
End

If Len(aAdm) > 0
	lRet := .T.
	oComboAdm:SetITems( aAdm )
	oComboAdm:Enable()
	cComboAdm := aAdm[1]
Else
	aAdm := {}
	oComboAdm:SetITems( aAdm )
	oComboAdm:Disable()
	cComboAdm := ""
EndIf
If IsMoney(cAdm)
	oComboAdm:Disable()
	oCheckPag:Disable()
	oCheckPag:Refresh()
EndIf

oComboAdm:Refresh()

RestArea( aArea )

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FTVDDDtPag³ Autor ³ Vendas Clientes       ³ Data ³		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se parcelas correspondem ao tipo de pagamento 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³LOJA010													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function FTVDDDtPag( cComboPag  , nParcela  , aItens   , dDataForm   ,;
                     lCheckPag , lValidParc, cCliente , cLojaCli  )

Local lRet 			:= .T.													//Retorno da funcao
Local cForma		:= ""													//Forma de pagamento
Local nEl 			:= Ascan( aItens, { |x| x[1] = cComboPag } )
Local cMV_FORMCRD	:= SuperGetMV("MV_FORMCRD")								// Conteudo do parametro "MV_FORMCRD"

DEFAULT lValidParc  := .T.

cForma := aItens[nEl][2]

If lValidParc
   If (IsMoney(cForma) .AND. nParcela <> 1 .AND. IIf(cPaisLoc == "BRA",.T.,dDataForm > dDataBase)) .OR.;
	  (IsMoney(cForma) .AND. dDataForm > dDataBase .AND. nParcela == 1)
	  Help( " ", 1, "LJNODINHEI" )
	  lRet := .F.
   EndIf	  
Else
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Validacao acionada quando muda a forma de pagamento de uma parcela ³
   //³quando uma das transacoes TEF eh rejeitada. Nao valida se a parcela³
   //³em Dinheiro eh a primeira porque, neste momento, ainda nao re-orde-³   
   //³nou  as parcelas													 ³      
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If (IsMoney(cForma) .AND. dDataForm > dDataBase)   
	  Help( " ", 1, "LJNODINHEI" )
	  lRet := .F.      
   EndIf
EndIf 

If HasTemplate("DRO")
	If lRet
		If (cCliente+cLojaCli == SuperGetmv("MV_CLIPAD")+SuperGetmv("MV_LOJAPAD"))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso o cliente seja cliente padrao, não sera permitido ³
			//³alterar a forma de pagamento contida no parametro      ³
			//³MV_FORCRD                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cForma $ cMV_FORMCRD
				MsgStop(STR0140)	//"Forma de pagamento não permitida para o cliente padrão"
				lRet := .F.
			EndIf	
		EndIf
    EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDDDinV  ³ Autor ³ Vendas Clientes       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se a tela pode ou nÆo ser fechada                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDDDinV(	nValor,		lOk,	oDlgLojaPag,	cComboPag,;
					dDataForm )
Local lFTVD010Val  := ExistBlock("FTVD010Val")			// verifica a existencia do PE FTVD010Val
Local lRet:=.T.										// retorno da funcao

If lFTVD010Val
	lRet := ExecBlock("FTVD010Val",.F.,.F.,{nValor,cComboPag,dDataForm})
EndIf

IF lRet
	lOk:=.T.
	oDlgLojaPag:End()
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDCheq  ³ Autor ³ Vendas Clientes       ³ Data ³ 22/01/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Entrada de Informacoes do Cheque                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDCheq(	oDlgRapid	, nVlrCheq	, dDtVenc		, nParc		,;
					nVezes		, cBanco	, cAgencia		, cConta	,;
					cCheque		, cRg		, cTelefone		, lCheckTe	,;
					lVolta		, cCapBut2	, lPrimeiro		, lRet		,;
					aDadosCheq	, lCheckCh	, aCheques		, nCMC7CHQ	,;
					cComp		, aParcelas	, lUsaDisplay)

Local oDlgGetCh
Local oFont
Local oFont1
Local oFont2
Local oVlrCheq
Local oDtVenc
Local oParc
Local oBanco
Local oAgencia
Local oConta
Local oCheque
Local oRg
Local oTelefone
Local oCheckCh
Local oCheckTe
Local oButton1
Local oButton2
Local nMoedaParc := aParcelas[1][11]
Local cLabelDoc  := ""
Local oKeyb											// Objeto Teclado para Touch Screen
Local lTouch	:= If( FTVDGetStation("TIPTELA") == "2", .T., .F. )

   DEFINE FONT oFont NAME "Arial"  SIZE 6,16 BOLD
   DEFINE FONT oFont1 NAME "Arial"  SIZE 5,15 BOLD
   DEFINE FONT oFont2 NAME "Arial"  SIZE 10,15 BOLD

If lUsaDisplay
	DisplayEnv(FTVDStDspl(), "1C" + Upper(STR0058))  
	DisplayEnv(FTVDStDspl(), "2E"+ STR0059) 	 
EndIf

// Dados do Cheque
If lTouch
	DEFINE MSDIALOG oDlgGetCh FROM 12,13 TO 480,510 TITLE STR0058 OF oDlgRapid PIXEL
Else
DEFINE MSDIALOG oDlgGetCh FROM 12, 13 TO 270,510 TITLE STR0058 OF oDlgRapid PIXEL
EndIf

// Definindo o Objeto Teclado
If lTouch
	oKeyb := TKeyboard():New( 130, 10, 2, oDlgGetCh )     
EndIf
@ 2,15 TO 41,240 OF oDlgGetCh PIXEL 

// Valor do Cheque:
@ 10,40 SAY STR0060 of oDlgGetCh SIZE 50,9 PIXEL
@ 10,90 SAY oVlrCheq VAR Transform(nVlrCheq,PesqPict("SL1","L1_VLRTOT",14,nMoedaParc)) of oDlgGetCh FONT oFont COLOR CLR_HBLUE SIZE 55,8 PIXEL

// Data do Vencimento:
@ 23,40 SAY STR0061 OF oDlgGetCh SIZE 55,9 PIXEL
@ 23,95 SAY oDtVenc VAR dDtVenc OF oDlgGetCh FONT oFont COLOR CLR_HRED SIZE 55,8 PIXEL

// Cheque:
@ 23,130 SAY STR0062 OF oDlgGetCh SIZE 25,9 PIXEL
@ 23,155 SAY oParc VAR StrZero(nParc,3) OF oDlgGetCh FONT oFont COLOR CLR_HRED SIZE 25,9 PIXEL PICTURE "999"

// "de"
@ 23,170 SAY STR0063           OF oDlgGetCh FONT oFont COLOR CLR_HRED SIZE 10,9 PIXEL
@ 23,190 SAY StrZero(nVezes,3) OF oDlgGetCh FONT oFont COLOR CLR_HRED SIZE 25,9 PIXEL PICTURE "999"

@ 43,15  TO 105,205 OF oDlgGetCh PIXEL

// Banco:
@ 49,40 Say STR0064 OF oDlgGetCh SIZE 20,9 PIXEL
@ 48,75 MSGET oBanco VAR cBanco OF oDlgGetCh Picture PesqPict("SEF","EF_BANCO",3) SIZE 25,9 PIXEL
If lTouch
	oBanco:bGotFocus  := {|| If(lUsaDisplay, (DisplayEnv(FTVDStDspl(), "2E"+ STR0064), DisplayEnv(FTVDStDspl(), "1C" + Upper(STR0017))) ,),oKeyb:SetVars(oBanco,TamSX3("EF_BANCO")[1])}  
Else
	oBanco:bGotFocus  := {|| If(lUsaDisplay, (DisplayEnv(FTVDStDspl(), "2E"+ STR0064), DisplayEnv(FTVDStDspl(), "1C" + Upper(STR0058))) ,)}  
EndIf
oBanco:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0064 + " " + cBanco ),)}

// Agencia:
@ 49,105 Say STR0065 OF oDlgGetCh SIZE 30,9 PIXEL
@ 48,130 MSGET oAgencia VAR cAgencia OF oDlgGetCh Picture PesqPict("SEF","EF_AGENCIA",5) SIZE 18, 9 PIXEL
If lTouch
	oAgencia:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0065),),oKeyb:SetVars(oAgencia,TamSX3("EF_AGENCIA")[1])}  
Else
	oAgencia:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0065),)}  
EndIf
oAgencia:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0065 + " " + cAgencia ),)}

// Conta:
@ 49,165 Say STR0066 OF oDlgGetCh SIZE 25,7 PIXEL
@ 48,185 MSGET oConta VAR cConta OF oDlgGetCh Picture PesqPict("SEF","EF_CONTA",10) SIZE 35,7 PIXEL
If lTouch
	oConta:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0066),),oKeyb:SetVars(oConta,TamSX3("EF_CONTA")[1])}  
Else
	oConta:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0066),)}  
EndIf
oConta:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0066 + " " + cConta ),)}

// Num Cheque:
@ 66,40 Say STR0067 OF oDlgGetCh SIZE 40,9 PIXEL
@ 65,75 MSGET oCheque VAR cCheque OF oDlgGetCh Picture PesqPict("SEF","EF_NUM",15) SIZE 50, 9 PIXEL  
If lTouch
	oCheque:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0067),),oKeyb:SetVars(oCheque,TamSX3("EF_NUM")[1])}  
Else
	oCheque:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0067),)}  
EndIf
oCheque:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0067 + " " + cCheque ),)}

// Compensacao
@ 66,143 Say STR0068 OF oDlgGetCh SIZE 40,9 PIXEL
@ 65,185 MSGET oComp VAR cComp OF oDlgGetCh Picture PesqPict("SEF","EF_COMP",3) SIZE 25,9 PIXEL 
If lTouch
	oComp:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0068),),oKeyb:SetVars(oComp,TamSX3("EF_COMP")[1])}  
Else
	oComp:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0068),)}  
EndIf
oComp:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0068 + " " + cComp ),)}

// RG:
If cPaisLoc == "BRA"
	@ 81,40 Say STR0069 OF oDlgGetCh SIZE 10,9 PIXEL   
Else
    cLabelDoc  := AllTrim(RetTitle("A1_RG"))+":"  
	@ 81,40 Say cLabelDoc OF oDlgGetCh SIZE 10,9 PIXEL	
EndIf
@ 80,75 MSGET oRg VAR cRg OF oDlgGetCh Picture PesqPict("SEF","EF_RG",15) SIZE 50,9 PIXEL
If lTouch
	oRg:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0069),),oKeyb:SetVars(oRg,TamSX3("EF_RG")[1])}  
Else
	oRg:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0069),)}  
EndIf
oRg:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0069 + " " + cRg ),)}

// Telefone:
@ 81,145 Say STR0070 OF oDlgGetch SIZE 40,9 PIXEL
@ 80,170 MSGET oTelefone VAR cTelefone OF oDlgGetCh Picture PesqPict("SEF","EF_TEL",15) SIZE 40,9 PIXEL
If lTouch
	oTelefone:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0070),),oKeyb:SetVars(oTelefone,TamSX3("EF_TEL")[1])}  
Else
	oTelefone:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0070),)}  
EndIf
oTelefone:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0070 + " " + cTelefone ),)}

// Numero de Cheque Sequencial
@ 95,145 CHECKBOX oCheckCh VAR lCheckCh PROMPT STR0071 SIZE 90,8 PIXEL ;
When Len(aCheques) > 1 OF oDlgGetCh ON CHANGE (If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0071 + ": " + (If(lCheckCh,"<SIM>","<NAO>")) ),),; 
If(lCheckCh .AND.;
nVezes <> nParc,(cCapBut2 := STR0072,;     //"&Confirma"
oButton2:cTitle := cCapBut2),(If(nParc <> nVezes,;
(cCapBut2 := STR0073, oButton2:cTitle := cCapBut2),))),;  //"&Avan‡ar >"
oButton2:Refresh()) FONT oFont1
oCheckCh:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0071  + ": " + (If(lCheckCh,"<SIM>","<NAO>")) ),)}  

//Cheque de Terceiros
@ 95,40 CHECKBOX oCheckTe VAR lCheckTe PROMPT STR0074 SIZE 90,8 PIXEL FONT oFont OF oDlgGetCh;
ON CHANGE (If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0074 + ": " + (If(lCheckTe,"<SIM>","<NAO>")) ), ))
oCheckTe:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(FTVDStDspl(), "2E"+ STR0074 + ": " + (If(lCheckTe,"<SIM>","<NAO>"))),)}

If nCMC7CHQ == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para retornar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	@ 110,160 BUTTON oButton1 PROMPT STR0075 SIZE 40,13 PIXEL ACTION (lVolta := .T. ,;
	If(	FTVDNextCheq(	oCheckCh	, @nParc		, @lVolta	, @cBanco		,;
						@cCheque	, @cAgencia		, @cConta	, @cRG			,;
						@cTelefone	, @aDadosCheq	, @cCapBut2	, @lCheckCh		,;
						@nVezes		, oParc			, oBanco	, oAgencia		,;
						@oConta		, oCheque		, oRg		, oTelefone		,;
						oButton1	, oButton2		, @lRet		, @lPrimeiro	,;
						@lCheckTe	, oCheckTe		, cComp		, oVlrCheq		,;
		    			@nVlrCheq	, oDtVenc		, @dDtVenc	, @nMoedaParc	,;
		    			@aCheques	, @aParcelas),,),If(nParc == 1 .AND. lPrimeiro,;
	(lRet := .F.,oDlgGetch:End()),)) OF oDlgGetCh
	oButton1:bGotFocus :={|| If (lUsaDisplay,(If(!lCheckCh .AND. nVezes <> nParc     ;
							,(DisplayEnv(FTVDStDspl(), "1C" + Upper(STR0076) ),DisplayEnv(FTVDStDspl(), "2C" + Upper(STR0077) )  );  //"Pressione a tecla <AVANCA> e preencha""os dados do proximo cheque" 
							,(DisplayEnv(FTVDStDspl(), "1C" + Upper(STR0075) ),DisplayEnv(FTVDStDspl(), "2C" + Upper(STR0079) )  );  //"Pressione a tecla <CONFIRMA> para""finalizar os dados do cheque"
							)),)  } 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para Avan‡ar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 110,200 BUTTON oButton2 PROMPT cCapBut2 SIZE 40,13 PIXEL ACTION ( lVolta := .F.,;
	FTVDGo_Button(	@cBanco		, @cAgencia		, @cConta		, @cCheque		,;
					@aDadosCheq	, @nParc		, oCheckCh		, @lVolta		,;
					@cRG		, @cTelefone	, @cCapBut2		, @lCheckCh		,;
					@nVezes		, oParc			, oBanco		, oAgencia		,;
					oConta		, oCheque		, oRg			, oTelefone		,;
					oButton1	, oButton2		, @lRet			, @lPrimeiro	,;
					oDlgGetCh	, @lCheckTe		, oCheckTe		, cComp			,;
					oVlrCheq	, @nVlrCheq		, oDtVenc		, @dDtVenc		,;
					@nMoedaParc	, @aCheques		, @aParcelas)) OF oDlgGetCh

	// Definindo a Acao da tecla ENTER do Teclado oKeyb
	// Definindo onde o Foco deve iniciar na Dialog
	If lTouch
		oKeyb:bEsc:={|| oDlgGetCh:End()}
		oKeyb:SetEnter({|| ( lVolta := .F.,;
		Go_Button(@cBanco,@cAgencia,@cConta,@cCheque,@aDadosCheq,@nParc,;
		oCheckCh,@lVolta,@cRG,@cTelefone,@cCapBut2,@lCheckCh,@nVezes,;
		oParc,oBanco,oAgencia,oConta,oCheque,oRg,oTelefone,oButton1,;
		oButton2,@lRet,@lPrimeiro,oDlgGetCh,@lCheckTe,oCheckTe,cComp,;
		oVlrCheq,@nVlrCheq,oDtVenc,@dDtVenc,@nMoedaParc,aCheques))})
		oBanco:SetFocus()
    EndIf
					
	ACTIVATE MSDIALOG oDlgGetCh CENTERED
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para retornar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	@ 110,120 BUTTON oButton1 PROMPT STR0075 SIZE 40,13 PIXEL ACTION (If(nParc > 1,lVolta := .T.,lVolta := .F.),;
	lRet := .F.,oDlgGetch:End()) OF oDlgGetCh
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para Avan‡ar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 110,160 BUTTON oButton2 PROMPT cCapBut2 SIZE 40,13 PIXEL ACTION (lVolta:=.F.,oDlgGetCh:End()) OF oDlgGetCh
	
	// Definindo a Acao da tecla ENTER do Teclado oKeyb
	// Definindo onde o Foco deve iniciar na Dialog
	If lTouch
		oKeyb:bEsc:={|| oDlgGetCh:End()}
		oKeyb:SetEnter({|| (lVolta:=.F.,oDlgGetCh:End()) })
		oPercDesc:SetFocus()
    EndIf

	
	ACTIVATE MSDIALOG oDlgGetCh CENTERED
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjxDGo_But³ Autor ³ Vendas Clientes       ³ Data ³ 11/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida Botao de Avan‡ar.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDGo_Button                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGo_Button(	cBanco		, cAgencia	, cConta	, cCheque	,;
						aDadosCheq	, nParc		, oCheckCh	, lVolta	,;
						cRG			, cTelefone	, cCapBut2	, lCheckCh	,;
						nVezes		, oParc		, oBanco	, oAgencia	,;
						oConta		, oCheque	, oRg		, oTelefone	,;
						oButton1	, oButton2	, lRet		, lPrimeiro	,;
						oDlgGetCh	, lCheckTe	, oCheckTe	, cComp		,;
						oVlrCheq	, nVlrCheq	, oDtVenc	, dDtVenc	,;
						nMoedaParc	, aCheques	, aParcelas)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se os campos obrigatorios foram digitados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FTVDValCampCh(	cBanco		, cAgencia	, cConta	, cCheque	,;
					aDadosCheq	, nParc)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica quando a duplicidade de cheques na base e na venda atual. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FTVDVerChDig(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza a tela para a pr¢xima parcela ou para o encerramento da mesma  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTVDNextCheq(oCheckCh	, @nParc		, @lVolta	, @cBanco		,;
						@cCheque	, @cAgencia		, @cConta	, @cRG			,;
						@cTelefone	, @aDadosCheq	, @cCapBut2	, @lCheckCh		,;
						@nVezes		, oParc			, oBanco	, oAgencia		,;
						oConta		, oCheque		, oRg		, oTelefone		,;
						oButton1	, oButton2		, @lRet		, @lPrimeiro	,;
						@lCheckTe	, oCheckTe		, cComp		, oVlrCheq		,;
				       	@nVlrCheq	, oDtVenc		, @dDtVenc	, @nMoedaParc	,;
				        @aCheques	, @aParcelas)
			oDlgGetCh:End()
		EndIf
	EndIf
EndIf

Return Nil

/*

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjxDNextCh³ Autor ³ Vendas Clientes       ³ Data ³ 28/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Avan‡a ou retrocede um Cheque.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDNextCheq(	oCheckCh	, nParc			, lVolta	, cBanco		,;
						cCheque		, cAgencia		, cConta	, cRG			,;
						cTelefone	, aDadosCheq	, cCapBut2	, lCheckCh		,;
						nVezes		, oParc			, oBanco	, oAgencia		,;
						oConta		, oCheque		, oRg		, oTelefone		,;
						oButton1	, oButton2		, lRet		, lPrimeiro		,;
						lCheckTe	, oCheckTe		, cComp		, oVlrCheq		,;
						nVlrCheq	, oDtVenc		, dDtVenc	, nMoedaParc	,;
						aCheques	, aParcelas)
Local nI
Local lConfirma := .F.
Local cDadoAtu  := ""
Local cDadoProx := ""
Local nParProx  := 0

If lVolta
	If nParc == 1
		lPrimeiro := .T.
	Else
		lPrimeiro := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Guarda os dados atuais ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDadosCheq[nParc] := { lRet,cBanco,cCheque,cAgencia,cConta,cRg,;
	cTelefone,lCheckTe ,cComp}
	
	If nParc > 1
		nParc --
		cBanco		:= aDadosCheq[nParc,2]
		cCheque		:= aDadosCheq[nParc,3]
		cAgencia 	:= aDadosCheq[nParc,4]
		cConta		:= aDadosCheq[nParc,5]
		cRG			:= aDadosCheq[nParc,6]
		cTelefone	:= aDadosCheq[nParc,7]
		lCheckTe 	:= aDadosCheq[nParc,8]
		cComp 		:= aDadosCheq[nParc,9]
		nVlrCheq   	:= aCheques[nParc,2]
		dDtVenc    	:= aCheques[nParc,1]
		nMoedaParc 	:= aParcelas[nParc,11]
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso confirme todos os dados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lCheckCh
		For nI := 1 to Len(aDadosCheq)
			aDadosCheq[nI] := { lRet,cBanco,cCheque,cAgencia,cConta,cRg,;
			cTelefone,lCheckTe ,cComp}
			cCheque := Soma1( cCheque ,Len(cCheque) )
		Next nI
		lConfirma := .T.
		lPrimeiro := .T.
		lRet		 := .T. // Operacao Ok
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Dados da parcela atual ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDadoAtu  := cBanco + cCheque + cAgencia + cConta + cRg + cTelefone
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pr¢xima parcela ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nParProx := nParc + 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se est  na £ltima parcela. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nParProx > Len( aDadosCheq )
			nParProx := Len( aDadosCheq )
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Dados da pr¢xima parcela ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDadoProx := aDadosCheq[nParProx,2] + aDadosCheq[nParProx,3] +;
		aDadosCheq[nParProx,4] + aDadosCheq[nParProx,5] +;
		aDadosCheq[nParProx,6] + aDadosCheq[nParProx,7]
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atribui ao Array os dados atuais ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDadosCheq[nParc] := { lRet,cBanco,cCheque,cAgencia,cConta,cRg,;
		cTelefone,lCheckTe ,cComp}
		
		If Empty(cDadoProx)
			aDadosCheq[nParc] := { lRet,cBanco,cCheque,cAgencia,cConta,cRg,;
			cTelefone,lCheckTe,cComp }
			cCheque := Soma1( cCheque, Len(cCheque) )
		Else
			cBanco		:= aDadosCheq[nParProx,2]
			cCheque		:= aDadosCheq[nParProx,3]
			cAgencia 	:= aDadosCheq[nParProx,4]
			cConta		:= aDadosCheq[nParProx,5]
			cRG			:= aDadosCheq[nParProx,6]
			cTelefone	:= aDadosCheq[nParProx,7]
			lCheckTe 	:= aDadosCheq[nParProx,8]
			cComp 		:= aDadosCheq[nParProx,9]
		EndIf
		nVlrCheq   := aCheques[nParProx,2]
		dDtVenc    := aCheques[nParProx,1]
		nMoedaParc := aParcelas[nParProx,11]
	EndIf
	nParc ++
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Muda o caption dependendo da parcela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nParc == nVezes
	cCapBut2   := STR0072					// &Confirma
	oButton2:cTitle := cCapBut2
Else
	cCapBut2   := STR0073 	// "&Avan‡ar >"
	oButton2:cTitle := cCapBut2
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso clicar no botao na ultima parcela, confirma... ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nParc > nVezes
	lRet		 := .T.
	lConfirma := .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Refresh dos dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oParc:Refresh()
oBanco:Refresh()
oAgencia:Refresh()
oConta:Refresh()
oCheque:Refresh()
oRg:Refresh()
oTelefone:Refresh()
oButton1:Refresh()
oButton2:Refresh()
oCheckTe:Refresh()
oVlrCheq:Refresh()
oDtVenc:Refresh()

Return lConfirma


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjxDVerChD³ Autor ³ Vendas Clientes       ³ Data ³ 18/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o cheque ja esta cadastrado                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDVerChDig                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVerChDig(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)
Local cCheqCad := ""
Local nI       := 1
Local lRet     := .T.
Local aArea    := GetArea()
Local cCheqSEF := cBanco + cAgencia + cConta + cCheque
Local cCheqDig := Alltrim(cBanco) + Alltrim(cAgencia) + Alltrim(cConta) +;
Alltrim(cCheque)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa se o cheque ja existe. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SEF")
DbSetOrder(1)
If MsSeek( xFilial("SEF") + cCheqSEF )
	Tone(3000,1)
	// Este cheque j  se encontra no Sistema, verifique e informe novamente.
	// Aten‡Æo
	MsgStop( STR0080, STR0002 )
	lRet := .F.
Else
	For nI := 1 to Len(aDadosCheq)
		cCheqCad := Alltrim(aDadosCheq[nI][2]) + Alltrim(aDadosCheq[nI][4]) +;
		Alltrim(aDadosCheq[nI][5]) + Alltrim(aDadosCheq[nI][3])
		If cCheqDig == cCheqCad .AND. nParc <> nI
			Tone(3000,1)
			// Este cheque j  foi informado nesta venda, verifique e informe novamente.
			// Aten‡„o
			MsgStop(STR0081 ,STR0002 )
			lRet := .F.
			Exit
		EndIf
	Next nI
EndIf

//ÚÄÄÄÄÄÄÄ Array aDadosCheq ÄÄÄÄÄÄÄÄ¿
//³ aDadosCheq[nI][2]  // Banco     ³
//³ aDadosCheq[nI][3]  // Cheque    ³
//³ aDadosCheq[nI][4]  // Agencia   ³
//³ aDadosCheq[nI][5]  // cConta    ³
//³ aDadosCheq[nI][6]  // cRg       ³
//³ aDadosCheq[nI][7]  // cTelefone ³
//³ aDadosCheq[nI][9]  // cComp     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a Area anterior ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aArea )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjxDValCam³ Autor ³ Vendas Clientes       ³ Data ³ 11/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se os campos obrigat¢rios foram digitados.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDValCampCh                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDValCampCh(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)
Local lRet		:= .T.
Local aArea 	:= GetArea()

If Empty(cBanco)
	Tone(3000,1)
	// O Banco do cheque n„o foi informado. Informe-o / Aten‡Æo
	MsgStop(STR0082, STR0002 )
	lRet := .F.
ElseIf Empty(cAgencia)
	Tone(3000,1)
	// A Agˆncia do cheque n„o foi informada. Informe-a / Aten‡Æo
	MsgStop(STR0083, STR0002 )
	lRet := .F.
ElseIf Empty(cConta)
	Tone(3000,1)
	// A Conta do cheque n„o foi informada. Informe-a
	MsgStop( STR0084, STR0002 )
	lRet := .F.
ElseIf Empty(cCheque)
	Tone(3000,1)
	// O N£mero do cheque n„o foi informado. Informe-o
	MsgStop(STR0085, STR0002 )
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a Area anterior ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aArea )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjxDGetTro³ Autor ³ Vendas Clientes       ³ Data ³ 05/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Solicita a digita‡Æo do troco por parte do operador        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExN1 - FTVDGetTroco()                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Se Confirmar   -> ExpN1 - Valor do troco                   ³±±
±±³          ³ Caso Contr rio -> ExpL1 - .F. Volta para a janela anterior ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGetTroco(	oDlgRapid	, lDinheiro	, nDinMoedaCor	, nDinheiro	,;
						nVales		, nTroco)
Local nValor := 0.00
Local nPagar := 0.00
Local lRet := .F.
Local nVlrPag := 0
Local oFonte
Local oDlgTroco
Local oButton2
Local oButton1
Local oPago
Local oSay
Local oSay_2
Local uRet
Local lTouch	:= If( FTVDGetStation("TIPTELA") == "2", .T., .F. )

If cPaisLoc <> "BRA" .AND. Type("nDinMoedaCor") == "N"
   nDinheiro  := nDinMoedaCor 
EndIf

//Verifico se ‚ dinheiro ou vale
If lDinheiro
	nPagar:= nDinheiro
Else
	nPagar:= nVales
EndIf

If lUsaDisplay                   
	DisplayEnv(FTVDStDspl(), "1C"  + Upper( STR0086 ) )         //"Confira o valor pago e"	
	DisplayEnv(FTVDStDspl(), "2C"  + Upper( STR0087 ) )  //"PRESSIONE <ENTER>  P/ FECHAR A VENDA"	
EndIf  

// Troco ao Consumidor
If lTouch
	DEFINE MSDIALOG oDlgTroco FROM  47,130 TO 500,450 TITLE STR0088 PIXEL OF oDlgRapid

// Definindo o Objeto Teclado
	oKeyb   := TKeyboard():New( 130, 10, 1, oDlgTroco ) // Definindo o Objeto Teclado
	nVlrPag := nPagar + nTroco  // Valor Pago Pelo Cliente
	nValor  := nTroco // Valor do Troco

Else
	DEFINE MSDIALOG oDlgTroco FROM  47,130 TO 300,400 TITLE STR0088 PIXEL OF oDlgRapid
EndIf
           
If lTouch
	DEFINE FONT oFonte NAME "Arial" BOLD     
Else
   DEFINE FONT oFonte	NAME "TIMES NEW ROMAN" SIZE 12.5,20 Bold
EndIf   

@ 05, 04 TO 31,130 LABEL STR0089 OF oDlgTroco	PIXEL //"Valor pago pelo cliente"
@ 13, 07 MSGET oPago VAR nVlrPag PICTURE PesqPict("SL1","L1_VLRTOT") SIZE 120,14 FONT oFonte PIXEL;
OF oDlgTroco  VALID FTVDAtuTroco(	@nVlrPag	, @nValor	, oSay	, lDinheiro	,;
									@nDinheiro	, @nVales)

// Valor a Pagar
@ 43, 04 TO 69,130 LABEL STR0090 OF oDlgTroco PIXEL
@ 52, 07 SAY oSay_2 PROMPT nPagar PICTURE PesqPict("SL1","L1_VLRTOT") PIXEL OF oDlgTroco SIZE 120,14;
COLOR CLR_HBLUE FONT oFonte RIGHT

// Troco ao Consumidor
@ 81, 04 TO 107,130 LABEL STR0088 OF oDlgTroco PIXEL
@ 90, 07 SAY oSay PROMPT nValor PICTURE PesqPict("SL1","L1_VLRTOT")PIXEL OF oDlgTroco SIZE 120,14;
COLOR CLR_HRED FONT oFonte RIGHT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botoes para confirmacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTouch                                    
	// Definindo a Acao do teclado quando o foco for para o Troco
	// Definindo a Acao da tecla ENTER do Teclado oKeyb
	// Definindo onde o Foco deve iniciar na Dialog
	oPago:bGotFocus  := {|| If(lUsaDisplay, (DisplayEnv(FTVDStDspl(), "2E"+ STR0091), DisplayEnv(FTVDStDspl(), "1C" + Upper(STR0058))) ,),oKeyb:SetVars(oPago,TamSX3("L1_VLRTOT")[1])}  
	oKeyb:SetEnter({|| (lRet := .T.,oDlgTroco:End())})
	oKeyb:bEsc:={|| oDlgTroco:End()}
	oPago:SetFocus()	
Else
	DEFINE SBUTTON FROM 112, 65 oButton2 TYPE 1 ENABLE OF oDlgTroco ;
	ACTION (lRet := .T.,oDlgTroco:End()) PIXEL
	
	DEFINE SBUTTON FROM 112, 101 oButton1 TYPE 2 ENABLE OF oDlgTroco ;
	ACTION (lRet := .F.,oDlgTroco:End()) PIXEL	
EndIf

ACTIVATE MSDIALOG oDlgTroco CENTERED

If nValor >= 0 .AND. lRet
	If ExistBlock("FTVDGetTrc")
		nValor := ExecBlock("FTVDGetTrc",.F.,.F.,{nValor,lDinheiro})
	EndIf
	lRet := LjEnvSup(nValor,nDinheiro)
	If nVlrPag > 0
		nPago := nVlrPag					// Carrega a Var nPago com o valor pago
	Else
		nPago := 0							// Carrega a Var nPago com o valor pago
	EndIf
	uRet := nValor
Else
	uRet := .F.
EndIf

Return uRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FTVDECalcFator³ Autor ³ Vendas Clientes   ³ Data ³ 08/04/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta Array com Parcelas de acordo com o digitado			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Calcula e mostra as parcelas com fator financeiro. 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDECalcFator(	oDlgLojaJur	, aLbxFator	, oLbxFator	, lUsaAdmFin	,;
						cComboAdm	, cCondicao)
/*
Local aCoors
Local aArea   := GetArea( )
Local lRet	  := .T.
Local cCodFin := Substr( cComboAdm, 1,3 )
Static nDlgHeight
Static nVezes := 1

oDlgLojaJur:CoorsUpdate( ) 	// Atualiza as coordenadas da janela
aCoors:= GetClientRect( oDlgLojaJur:hWnd )	// Pega as coordenadas

If nVezes == 1
nDlgHeight := oDlgLojaJur:nHeight	// pega a altura da janela
Endif

nVezes ++

If lUsaAdmFin
oDlgLojaJur:nHeight := nDlgHeight + 100
oLbxFator:Enable( )
WndCenter( oDlgLojaJur:hWnd ) // Centraliza a janela

nFAtorCond := 0.36035
nTotalFat  := 100
nParceFat  := 3
nUnitFat   := 0
nParc 	  := 3
nEnt		  := 0
aParcel	  := { "   ","1121"}

//lRet := RetFator( cCodFin, @nFatorCond, cCondicao )

If lRet
aParFator := l010CalcFat(@nFatorCond,@nTotalFat,@nParceFat, @nUnitFat,;
aParcel,nParc,nEnt)
Endif
Else
oDlgLojaJur:nHeight := nDlgHeight
oLbxFator:Disable( )
WndCenter( oDlgLojaJur:hWnd ) // Centraliza a janela
Endif

RestArea( aArea )
*/
Return .T.
            


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjAtuTroco³ Autor ³ Vendas Clientes       ³ Data ³ 20/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza o valor do troco ao consumidor                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LjatuTroco                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 - Opera‡Æo OK ou Nao                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDAtuTroco(	nVlrPag 	, nValor ,	oSay	, lDinheiro	,;
						nDinheiro	, nVales	)
Local lRet	:= .T.
Local nPagar:= 0.00

If lDinheiro
	nPagar:= nDinheiro
Else
	nPagar:= nVales
EndIf

If (Val(Str(nVlrPag)) < Val(Str(nPagar))) .AND. (nVlrPag <> 0)
	Tone(3000,1)
	// Valor menor que o da compra. Informe um valor maior ou igual.
	MsgStop(STR0102, STR0002 )
	lRet := .F.
EndIf

If lRet .AND. ExistBlock("FTVD220TRC")
   lRet:=ExecBlock("FTVD220TRC",.F.,.F.,{nVlrPag,nPagar,lDinheiro})
EndIf
If lRet
	If nVlrPag == 0
		nVlrPag := nPagar
	EndIf
	nValor := nVlrPag - nPagar
	oSay:Refresh()
EndIf

If lUsaDisplay                   
	DisplayEnv(FTVDStDspl(), "1E"  + Upper( STR0103 + Str(nVlrPag,8,2)) )      	//"VALOR RECEBIDO: "	
	DisplayEnv(FTVDStDspl(), "2E"  + Upper( STR0104 + ': ' + Str(nValor,8,2)))  	//"Troco ao Consumidor"	
EndIf  

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDVerCx ³ Autor ³ Vendas Clientes       ³ Data ³ 23/12/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se caixa existe(tratamento multi-moeda).O portador³±±
±±³          ³do titulo(caixa) e definido pela moeda                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := FTVDVerCx (ExpN1,ExpC2,ExpC3,ExpC4)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Moeda do titulo                                    ³±±
±±³          ³ ExpC2 - Codigo do Caixa logado                             ³±±
±±³          ³ ExpC3 - Codigo da agencia do Caixa                         ³±±
±±³          ³ ExpC4 - Codigo da conta do Caixa                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDVerCx(nMoeda,cCodigo,cAgencia,cConta)
Local cNome
Local cNReduz
Local cAlias := Alias()
Local nOrd   := IndexOrd()
Local nRec   := Recno()

DEFAULT cAgencia := "."
DEFAULT cConta   := "."

cNome   := SA6->A6_NOME
cNReduz := SA6->A6_NREDUZ

DbSelectArea("SA6")
DbSetOrder(1)
//Se banco nao encontrado, cria um novo caixa para a moeda do titulo
//O codigo desta caixa sera igual ao corrente com a diferenca de que
//sua agencia eh o MV_SIMB da moeda
If !DbSeek(xFilial("SA6")+cCodigo+GetMV("MV_SIMB"+AllTrim(Str(nMoeda))))
	Reclock( "SA6", .T. )
	Replace A6_FILIAL  with xFilial("SA6")
	Replace A6_COD 	  with cCodigo
	Replace A6_AGENCIA with GetMV("MV_SIMB"+AllTrim(Str(nMoeda)))
	Replace A6_NUMCON  with cConta
	Replace A6_NOME	   with cNome
	Replace A6_NREDUZ  with cNReduz
	Replace A6_MOEDA   with nMoeda
	Replace A6_DATAABR With dDatabase
	Replace A6_HORAABR With Substr(Time(),1,5)
	Replace A6_DATAFCH With CtoD("  /  /  ")
	Replace A6_HORAFCH With "  :  "
	MsUnlock()
EndIf

DbSelectArea(cAlias)
DbSetOrder(nOrd)
DbGoto(nRec)

Return( Nil )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDImps  ³ Autor ³ Vendas Clientes       ³ Data ³ 24/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula impostos variaveis (Localizacoes)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := FTVDImps()                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDImps(cCliente,cLoja,nVlrTot,cNumOrc,aDadosCli)
Local aArea := GetArea()
Local nH := 0
Local nC := 0
Local cCpoTrigger := ""
Local cVarGet := ReadVar()
Local aColsProd := {}
Local nPosPrcTab := Ascan(aHeader,{|x| AllTrim(x[2]) == "L2_PRCTAB"})
Local nPosVrUnit := Ascan(aHeader,{|x| AllTrim(x[2]) == "L2_VRUNIT"})
Local nSaveN	:=	n
Local lRet      := .T.

DEFAULT cCliente  := GetMV("MV_CLIPAD")
DEFAULT cLoja     := GetMV("MV_LOJAPAD")
DEFAULT aDadosCli := {}

If Len(aDadosCli) == 0
   aDadosCli  := {cCliente,cLoja}
   lRet       := .F.
Else
   lRet  := aDadosCli[1]+aDadosCli[2] != cCliente+cLoja 
EndIf  

//Somente executa as rotinas abaixo caso o cliente tenha sido alterado
If lRet .AND. AllTrim(cVarGet) == "CLOJA"                              
    aDadosCli[1]  := cCliente
    aDadosCli[2]  := cLoja   
	
	SA1->(DbSetOrder(1))
	SA1->(DbSeek(xFilial("SA1")+cCliente+cLoja))
	lCredFisc  := SA1->A1_TIPO $ "1|4"	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Zerar elementos do aCols correspondente a Impostos e Bases, quando  ³
	//³ altera-se Codigo de Cliente e Loja.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nH := 1 to Len(aHeader)
		
		If Substr(aHeader[nH][2],1,9) == "L2_VALIMP"
			For nC := 1	to Len(aCols)
				aCols[nC][nH] := 0.00
			Next nC
		EndIf
		
		If Substr(aHeader[nH][2],1,9) == "L2_BASIMP"
			For nC := 1	to Len(aCols)
				aCols[nC][nH] := 0.00
			Next nC
		EndIf
		
		If Substr(aHeader[nH][2],1,9) == "L2_ALQIMP"
			For nC := 1	to Len(aCols)
				aCols[nC][nH] := 0.00
			Next nC
		EndIf
	Next nH
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processar Gatilhos para atualizar Precos e elementos do aCols.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nC := 1 To Len(aCols)
		If ! Empty(aCols[nC][1])
			n	:=	nC
			AADD(aColsProd,aCols[nC][1])
			For nH := 1 To Len(aHeader)
				M->&(aHeader[nH][2]) := aCols[nC][nH]
			Next nH
			DbSelectArea("SX7")
			DbSetOrder(1)
			If DbSeek("L2_PRODUTO")
				cCpoTrigger := SX7->X7_CAMPO
				RunTrigger(2,nC,,,cCpoTrigger)
				DbSelectArea("SX7")
			EndIf
			For nH := 1 To Len(aHeader)
				M->&(aHeader[nH][2]) := aCols[nC][nH]
			Next nH
			DbSelectArea("SX7")
			DbSetOrder(1)
			If DbSeek("L2_QUANT")
				cCpoTrigger := SX7->X7_CAMPO
				RunTrigger(2,nC,,,cCpoTrigger)
				DbSelectArea("SX7")
			EndIf
			If nPosPrcTab > 0 .AND. nPosVrUnit > 0
				aCols[nC][nPosPrcTab] := aCols[nC][nPosVrUnit]
			EndIf	
		EndIf
	Next nC
		
	For nC := 1 To Len(aColsProd)
		aCols[nC][1] := aColsProd[nC]
	Next nC
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Valor da entrada para recompor aReceb e aPgtos             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nEntrada := nVlrLiq
EndIf
RestArea(aArea)
n	:=	nSaveN
lDetalhe := .F.
//Forcar o recalculo dos impostos variaveis pela chamada da funcao Lj010Liq
Eval(oGet:oBrowse:bGotFocus)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDEProd ³ Autor ³ Vendas Clientes       ³ Data ³ 13.11.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consulta ao Produto                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDEPROD(cProduto,cLocal)
Local oEstoque
Local nPreco	:= 0

If !Empty( cProduto)
	oBtnEst:SetDisable(.T.)
	SetKey(5,Nil)	
EndIF

If Empty( cProduto )
	Return .T.
EndIf

DbSelectArea( "SB1" )
DbSeek( xFilial() + cProduto )

DbSelectArea( "SB2" )
DbSeek( xFilial() + cProduto + cLocal )

DbSelectArea( "SB0" )
DbSeek( xFilial() + cProduto )

DbSelectArea( "SB9" )
DbSeek( xFilial() + cProduto + cLocal )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra dados do Produto.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oEstoque FROM 10, 16 TO 29, 73.5 TITLE STR0092;  // Consulta Estoque
STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgLoja

//ÚÄÄÄÄÄÄÄÄ¿
//³ Dados  ³
//ÀÄÄÄÄÄÄÄÄÙ
@	8, 2 TO	43, 187 OF oEstoque PIXEL
@ 51, 2 TO	70, 187 OF oEstoque PIXEL
@ 76, 2 TO 135, 187 OF oEstoque PIXEL

@ 4,    2 SAY STR0093 SIZE	80, 7 OF oEstoque PIXEL  // Dados do Produto:
@ 16,   4 SAY STR0094 SIZE	21, 7 OF oEstoque PIXEL  // C¢digo
@ 15,  26 MSGET SB1->B1_COD      SIZE	49, 9 OF oEstoque PIXEL When .F.
@ 16,  83 SAY STR0095 SIZE	25, 7 OF oEstoque PIXEL  // Unidade
@ 15, 110 MSGET SB1->B1_UM       SIZE	14, 9 OF oEstoque PIXEL When .F.
@ 16, 137 SAY STR0096 SIZE	18, 7 OF oEstoque PIXEL  // Grupo
@ 15, 158 MSGET SB1->B1_GRUPO    SIZE	14, 9 OF oEstoque PIXEL When .F.
@ 30,   4 SAY STR0097 SIZE	35, 7 OF oEstoque PIXEL // Descri‡Æo
@ 29,  40 MSGET SB1->B1_DESC     SIZE  130, 9 OF oEstoque PIXEL When .F.
@ 40, 335 TO 40, 335 OF oEstoque PIXEL
@ 46,   3 SAY STR0098 SIZE	28, 7 OF oEstoque PIXEL // Estoque:

//ÚÄÄÄÄÄÄÄÄ¿
//³ Saldo  ³
//ÀÄÄÄÄÄÄÄÄÙ
@ 57,   4 SAY STR0099 SIZE 21, 7 OF oEstoque PIXEL  // Inicial
@ 56,  25 MSGET SB9->B9_QINI Picture PesqPict("SB9","B9_QINI") SIZE 49, 9 OF oEstoque PIXEL When .F.
@ 57,  82 SAY STR0100 SIZE 21, 7 OF oEstoque PIXEL  // Atual
@ 56, 107 MSGET SaldoSB2() Picture PesqPict("SB2","B2_QATU") SIZE 49, 9 OF oEstoque PIXEL When .F.

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³ Precos	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
@ 71,  3 SAY STR0101 SIZE 53, 7 OF oEstoque PIXEL // Pre‡os de Venda:
@ 82,  6 SAY "1 -"   SIZE 11, 7 OF oEstoque PIXEL

If lCenVenda
	FTVDxeValPre(@nPreco, cProduto, M->LM_CLIENTE, M->LM_LOJA)
	@ 82,  18 MSGET nPreco Picture PesqPict("SB0","B0_PRV1",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
Else
	@ 93,  6 SAY "2 -"   SIZE 11, 7 OF oEstoque PIXEL
	@ 103, 6 SAY "3 -"   SIZE 11, 7 OF oEstoque PIXEL
	@ 122, 6 SAY "5 -"   SIZE 11, 7 OF oEstoque PIXEL
	@ 83, 93 SAY "6 -"   SIZE 11, 7 OF oEstoque PIXEL
	@ 103,93 SAY "8 -"   SIZE 11, 7 OF oEstoque PIXEL
	@ 93, 93 SAY "7 -"   SIZE 11, 7 OF oEstoque PIXEL
	@ 112,93 SAY "9 -"   SIZE 11, 7 OF oEstoque PIXEL
	@ 112, 6 SAY "4 -"   SIZE 11, 7 OF oEstoque PIXEL
	
	@ 82,  18 MSGET SB0->B0_PRV1 Picture PesqPict("SB0","B0_PRV1",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
	@ 91,  18 MSGET SB0->B0_PRV2 Picture PesqPict("SB0","B0_PRV2",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
	@ 101, 18 MSGET SB0->B0_PRV3 Picture PesqPict("SB0","B0_PRV3",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
	@ 111, 18 MSGET SB0->B0_PRV4 Picture PesqPict("SB0","B0_PRV4",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
	@ 121, 18 MSGET SB0->B0_PRV5 Picture PesqPict("SB0","B0_PRV5",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
	@ 82, 106 MSGET SB0->B0_PRV6 Picture PesqPict("SB0","B0_PRV6",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
	@ 91, 106 MSGET SB0->B0_PRV7 Picture PesqPict("SB0","B0_PRV7",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
	@ 101,106 MSGET SB0->B0_PRV8 Picture PesqPict("SB0","B0_PRV8",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
	@ 111,106 MSGET SB0->B0_PRV9 Picture PesqPict("SB0","B0_PRV9",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
EndIf                  

DEFINE SBUTTON FROM 010,192 TYPE 1 ACTION oEstoque:End() ENABLE OF oEstoque

ACTIVATE MSDIALOG oEstoque

oBtnEst:SetDisable(.F.)
SetKey(5,oBtnEst:bAction)	
	
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FTVDIcms  ³ Autor ³ Vendas Clientes       ³ Data ³ 09/09/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Verifica‡„o da Porcentagem de ICM                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Sigaloja                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ DATA     ³ BOPS ³Prograd.³ALTERACAO                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³21/07/06  ³103030³Cleber M³Implementacao do calculo do ICMS Diferido.  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDIcms( nEl,		nDif,		nBase,	cOrigem,;
				   nVlrIpi,	aDespFrete	)
Local nI										//Usada em lacos For...Next
Local aArea 		:= GetArea()				//Guarda a area atual
Local nPosTes		:= aPosicoes[5][2]			//Posicao do campo TES
Local nPosTotal		:= aPosicoes[2][2]			//Posicao do campo Total
Local nPosBsIcms	:= aPosicoes[12][2]			//Posicao do campo Base Icms
Local nPosValIpi	:= aPosicoes[7][2]			//Posicao do campo Valor IPI
Local nPosProd   	:= aPosicoes[9][2]			//Posicao do campo Produto
Local nPosValFre	:= aScan( aHeader, { |x| Alltrim(Upper(x[2]))=="L2_VALFRE" } )		//Posicao do campo Frete
Local nPosSeguro 	:= aScan( aHeader, { |x| Alltrim(Upper(x[2]))=="L2_SEGURO" } )		//Posicao do campo Seguro
Local nPosDespesa	:= aScan( aHeader, { |x| Alltrim(Upper(x[2]))=="L2_DESPESA" } )	//Posicao do campo Despesa
Local nValIcms 		:= 0						//Valor final do Icms
Local nElemFiscal 	:= 0						//Indica se encontrou o elemento fiscal
Local nPerRet									//Percentual de Icms
Local nGrade	  	:= Ascan(aCampos,"L2_GRADE")//Posicao do campo Grade
Local cGrade                                    //Conteudo do campo Grade no aCols
Local nValDiferido	:= 0						//Valor do Diferimento de ICMS

DEFAULT nEl         := n
DEFAULT nDif        := 0
DEFAULT cOrigem     := ""
DEFAULT aDespFrete  := {}

If cPaisLoc <> "BRA"
	Return( 0.00 )
EndIf

SF4->(DbSeek(xFilial("SF4")+aCols[nEl][nPosTes]))

If !__lPyme
	cGrade	:= aCols[nEl][nGrade]
EndIf

DbSelectArea( "SB0" )
DbSeek( cFilial+aCols[nEl][nPosProd])
If nBase == NIl
	DbSelectArea( "SF4" )
	DbSeek( cFilial+aCols[nEl][nPosTes])
	
	// Faz esse controle para quando carregar um orcamento na "Finaliza Venda"
	If nPosValFre > 0 .AND. nPosSeguro > 0 .AND. nPosDespesa > 0 .AND. ;
		aCols[nEl][nPosValFre] <> Nil .AND. aCols[nEl][nPosSeguro] <> Nil .AND. aCols[nEl][nPosDespesa] <> Nil .AND. ;
		( lVlrFSD )

		nBase := aCols[nEl][nPosTotal] + aCols[nEl][nPosValFre] + aCols[nEl][nPosSeguro] + aCols[nEl][nPosDespesa]

	ElseIf !Empty( aDespFrete ) .AND. ( lVlrFSD )

		nBase := aCols[nEl][nPosTotal] + aDespFrete[nEl][1] + aDespFrete[nEl][2] + aDespFrete[nEl][3]

	Else

		nBase := aCols[nEl][nPosTotal]

	EndIf
	
	If SF4->F4_INCIDE == "S"
		nBase += Iif(nPosValIpi >0,aCOLS[nEl][nPosValIpi],0)
	EndIf
	nBase *= Iif(SF4->F4_BASEICM>0,SF4->F4_BASEICM/100,1)
	aCOLS[nEl][nPosBsIcms] := nBase
	nPerRet := FTVDVerIcm( nEl )
ElseIf Upper(cOrigem) == "CONDPAG"
	If SF4->F4_INCIDE == "S"
		nBase += nVlrIpi
	EndIf
	nBase *= Iif(SF4->F4_BASEICM>0,SF4->F4_BASEICM/100,1)
	nPerRet := FTVDVerIcm( nEl,nBase,SF4->F4_CODIGO )
Else
	nBase *= Iif(SF4->F4_BASEICM>0,SF4->F4_BASEICM/100,1)
	nPerRet := FTVDVerIcm( nEl,nBase,SF4->F4_CODIGO )
EndIf

If lFiscal
	// Verifica se a aliquota esta no array aIcms previamente carregado
	// com as aliquotas de Icms
	For nI := 1 to Len(aIcms)
		If nPerRet = aIcms[nI][1]
			nElemFiscal := 1
			Exit
		EndIf
	Next nI
	If cGrade <> "S"
		If SB0->B0_ALIQRED > 0	  //Aliquota de Reducao de Icms
			nElemFiscal := 0
			For nI := 1 to Len(aIcms)
				If SB0->B0_ALIQRED = aIcms[nI][1]
					nElemFiscal := 1
					Exit
				EndIf
			Next nI
		EndIf
	EndIf
	If nElemFiscal == 0 .AND. SF4->F4_ICM == "S"
		
		// A al¡quota de Icms utilizada neste produto n„o est 
		// cadastrada na Impressora fiscal. utilize a op‡„o adiciona Aliquota
		// no menu Miscelƒnea, M¢dulo fiscal, para cadastr -la na Impressora.
		// a al¡quota n„o cadastrada ‚ :
		// Aten‡„o
		
		MsgStop(STR0105	+;
				STR0106	+;
				STR0107 +;
				STR0108 + Transform(If(SB0->B0_ALIQRED>0,SB0->B0_ALIQRED,nPerRet),"@E 99.99") + "%",;
				STR0109 )
		nPerRet := 0
	EndIf
EndIf
If SF4->F4_ICM <> "S" .AND. SF4->F4_ISS <> "S"
	nBase := 0
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Base do ICMS com o valor correto ou com zero, conforme condicoes acima. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCols[nEl ] [nPosBsIcms ] := nBase

If nPerRet > 0
	nValIcms := NoRound(nBase * nPerRet / 100,2,@nDif)
	If Abs(nDif) >= 0.01
		nValIcms += NoRound(nDif)
		nDif		-= NoRound(nDif)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula ICMS Diferido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SF4->F4_ICMSDIF == "3" .AND. SF4->F4_PICMDIF > 0
		nValDiferido := NoRound(nValIcms * SF4->F4_PICMDIF / 100,2,@nDif)
		nValIcms 	 := nValIcms - nValDiferido
		If Abs(nDif) >= 0.01
			nValIcms += NoRound(nDif)
			nDif -= NoRound(nDif)
		EndIf
	EndIf
	
Else
	nValIcms := 0
EndIf

RestArea( aArea )

Return nValIcms           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDVerIcm³ Autor ³ Vendas Clientes       ³ Data ³ 09/09/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Rotina de Verifica‡„o da Porcentagem de ICM                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Sigaloja                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVerIcm( nEl,	nBase,	cTes,	cProduto )
Local nPerRet      	:= 0						// Percentual de retorno
Local nPosProd     	:= aPosicoes[9][2]
Local nPosTes      	:= aPosicoes[5][2]
Local cAlias       	:= Alias( )
Local nRecnoA1     	:= 0

//ÚÄÄÄÄÄÄÄ¿
//| Grade |
//ÀÄÄÄÄÄÄÄÙ
Local nGrade
Local cGrade

DEFAULT cTes 		:= SL2->L2_TES
DEFAULT cProduto 	:= SL2->L2_PRODUTO

If cAlias == "SD1" .OR. __lPyme
	nGrade := 0
Else
	nGrade := AScan(aCampos,"L2_GRADE")
EndIf
If nGrade <> 0
	cGrade := aCols[n][nGrade]
Else
	cGrade := ""
EndIf
If cPaisLoc <> "BRA"
	Return( 0 )
Endif
If nEl == Nil
	nE1 := n
EndIf
If nBase == NIl
	If cGrade == "S"
		SB4->(DbSeek(xFilial("SB4")+aCols[nEl][nPosProd]))
	Else
		SB1->(DbSeek(xFilial("SB1")+aCols[nEl][nPosProd]))
	Endif
	DbSelectArea( "SF4" )
	DbSeek( cFilial+aCols[nEl][nPosTes])
	DbSelectArea( cAlias )
Else
	If cGrade == "S"
		SB4->(DbSeek(xFilial("SB4") + cProduto ))
	Else
		SB1->(DbSeek(xFilial("SB1") + cProduto ))
	Endif
	DbSelectArea( "SF4" )
	DbSeek( cFilial + cTes )
	DbSelectArea( cAlias )
Endif

If !Empty( cCliEntrega ) .AND. !Empty( cLojEntrega )
	nRecnoA1 := SA1->( RecNo() )
	SA1->( DbSetOrder( 1 ) )
	SA1->( DbSeek( xFilial( "SA1" ) + cCliEntrega + cLojEntrega ) )
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso Calcule Icms  Chama a Fun‡„o do FISXFUN.PRX para retornar ³
//³ a Aliquota correta para c lculo do Icms                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF SF4->F4_ICM == "S"
	nPerRet := AliqIcms("N","S",SA1->A1_TIPO,"I")
Endif

If !Empty( cCliEntrega ) .AND. !Empty( cLojEntrega )
	SA1->( DbGoto( nRecnoA1 ) )
Endif

Return(nPerRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDENota ³ Autor ³ Vendas Clientes       ³ Data ³ 11.02.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Achoice para numero e serie da nota fiscal                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observa‡Æo³ Incluido o controle de TTS solicitado pelo Wilson 14/01/98 ³±±
±±³          ³ para tratamento do SQL. (Aline)                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDENota(	cMvSerie,	nCheck,			lImpCupFis,		nQtdNotas,;
					aNotas,		cNumFiscal,		lCriaSerie,		nItensVenda,;
     				nMaxItens,	lTicket,		cDocSerie,      lVendaCup,;
     				nTamDoc,    lDavPre,        cDocFo, 		cParamSeri,;
     				cFilSx5Aux )  
Local aArea 	:= GetArea()
Local aSerNf	:= {}
Local oDlgLojaNota
Local lTudo 	:= .T.
Local nContErr 	:= 0
Local oQual
Local cVarQ 	:= "  "
Local nOpcA 	:= 0
Local lRetorno  := .F.
Local aRecnos	:= {}
Local cFiltSer  :=      ""
Local oTimer
Local nTimeout	:=	SuperGetMV("MV_NOTAOUT")
Local lTimeOut	:=	.F.
Local lLojaNum  := SuperGetMV("MV_LOJANUM")
Local nI, nX    := 0
Local cProg     := AllTrim(FunName())
Local lLimMax   := .F.
Local lQtdeNotas:= ValType(nItensVenda)=="N"
Local cTipoDoc  := ""
Local cSerAtu   := ""
Local nRegSX5   := 0
Local nTamSerie := TamSx3("L1_SERIE")[1]	// Tamanho do campo L1_SERIE - melhorar performance
Local cMV_TPNRNFS	:= FTVDTpNrNFS()	 		// Retorno do parametro MV_TPNRNFS, utilizado pela Sx5NumNota() de onde serah controlado o numero da NF  1=SX5  2=SXE/SXF  3=SD9
Local cFilSx5		:= If(FindFunction("FTVDFilSX5"),FTVDFilSX5(),xFilial("SX5")) // Retorna Filial SX5

DEFAULT nTamDoc		:= TamSx3("L1_DOC")[1]		// Tamanho do campo L1_DOC - melhorar performance
DEFAULT lTicket     := .F.
DEFAULT lVendaCup	:= .T.

If lFiltSer == Nil
	lFiltSer	:=	ExistBlock("FTVD010FILT")
Endif

DEFAULT cNumFiscal  := Space(TamSX3("L1_DOC")[1])
DEFAULT lCriaSerie  := .F.
DEFAULT cParamSeri  := "" 						//Nome do parametro relacionado a serie que foi configurada
DEFAULT cFilSx5Aux	:= xFilial("SX5")

cFilSx5Aux := cFilSx5

cNumNota  := IIf(Type("cNumNota")#"U",cNumNota,cNumFiscal)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for impr. fiscal utiliza o parametro MV_FISNOTA para verificar se per-³
//³ gunta ou nao se imprime Cupom Fiscal									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFiscal .AND. nCheck == 1
	lImpCupFis := .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o tratamento de pegar o numero da nota fiscal via semaforo ou via    ³
//³ SX5 (tabela 1)                                                           ³
//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³ Foi feito dessa forma devido as alteracoes feitas para o cliente Cepar   ³
//³ de Joinville e para nao alterar o que ja temos em campo ja que estamos   ³
//³ terminando o desenvolvimento da versao 7.10                              ³
//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³ Foi incluido o tratamento do parametro MV_TPNRNFS para fazer o controle  ³
//³ da numeracao da NF por SD9                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SuperGetMV("MV_LJNFSXE")
	
	// Se a serie estiver em branco abre a tela para a escolha do usuario
	If Empty(cMvSerie)
		If !Sx5NumNota(,SuperGetMv("MV_LJNRNFS",.F.,cMV_TPNRNFS))

			// Volta o padrão da variavel, pois o SX5NUMNOTA ao ser cancelado colocar NIL na variavel
			// cSerie.
			cSerie 		:= Space(nTamSerie)
			lVendaCup   := .F.
			Return .F.

		Endif
		cMvSerie := cSerie
	ElseIf Type("cSerie") == "U"
		cSerie := cMvSerie		// Caso esteja nula recebe o conteudo do parametro	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se o MV_TPNRNFS for igual a "3" nao pega o numero da NF aqui e deixa  ³
	//³ para fazer o controle do numero dentro da transacao pelo SD9          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cMV_TPNRNFS <> "3"	
		//Quebra de Notas
		For nX := 1 to nQtdNotas
			cNumNota := NxtSX5Nota( cMvSerie,, SuperGetMV("MV_LJNRNFS",.F.,"2")) 
            cNumNota := PadR( cNumNota , nTamDoc )           							// --> Incluso  LAVOR  (Tratamento tamanho Nota Fiscal)
			If FTVDValNota(cSerie,cNumNota) // Validar as Bases
				cNumNota := PadR( cNumNota, nTamDoc )       							// --> Alterado LAVOR  (Tratamento tamanho Nota Fiscal)
				aAdd(aNotas,{cMvSerie,cNumNota})
			EndIf
		Next nX
	Elseif IsInCallStack("FTVDImpCNF") .And. cMV_TPNRNFS == "3" 
			aAdd( aNotas, { cSerie,  MA461NumNf( .T., cSerie ) } )	
	Endif
	
	lRetorno := .T.
	
ElseIf cPaisLoc == "BRA" .OR. !SuperGetMV("MV_SEQESPE",,.F.)

	If Type("cSerie") == "U"
		cSerie := cMvSerie		// Caso esteja nula recebe o conteudo do parametro	
	EndIf
	
	If Empty(cMvSerie)
		If lFiltSer
			cFiltSer :=	ExecBlock("FTVD010FILT",.F.,.F.)
		Endif  
		
		While .T.
			DbSelectArea("SX5")
			SX5->(DbSeek( cFilSx5+"01" ))
			aSerNf	:= {}
			lTudo := .T.
			While cFilSx5+"01" == X5_FILIAL+X5_TABELA
				If !Empty(cFiltSer) .AND. !(Alltrim(X5_CHAVE) $ cFiltSer)
					dbSkip()
					Loop
				Endif
				IF !MSRLock() .OR. SubStr(X5Descri(),1,1) = "*"
					lTudo := .F.
					Exit
				Endif
				
				Aadd(aRecnos,Recno())
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se a S‚rie for CPF, n„o mostra no aChoice, pois ‚ utilizada ³
				//³ internamente para emissao de Cupom Fiscal.					³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Alltrim(SX5->X5_TABELA) == "01" .AND. Alltrim(SX5->X5_CHAVE) == "CPF"
					dbSkip()
					Loop
				ElseIf nCheck == 2 .AND. Alltrim(SX5->X5_TABELA) == "01" .AND. Alltrim(SX5->X5_CHAVE) == "CP"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Caso seja Nota fiscal n„o exibe a s‚rie CP ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSkip()
					Loop
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Caso seja Nota fiscal n„o exibe a s‚rie CP ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nCheck == 3 .AND. Alltrim(SX5->X5_TABELA) == "01" .AND. Alltrim(SX5->X5_CHAVE) == "CP"
					aSerNF := {}
					Aadd(aSerNF,{Padr(X5_CHAVE,nTamSerie),Trim(X5Descri())})
					Exit
				EndIf
				
				Aadd(aSerNF,{Padr(X5_CHAVE,nTamSerie),Trim(X5Descri())})
				dbSkip()
			End
			
			If !lTudo
				nContErr ++
				If nContErr > 10
					SX5->(DbSeek( cFilSx5+"01" ))
					While cFilSx5+"01" == X5_FILIAL+X5_TABELA
						MsUnLock()
						dbSkip()
					End
					Help(" ",1,"NOTAPRESA")
					nCOntErr := 0
				EndIf
				Inkey(1)
				Loop
			EndIf
			Exit
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Trata s‚rie e numero da nota fiscal  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// S‚rie/NF
		If cPaisLoc == "BRA"
			DEFINE MSDIALOG oDlgLojaNota TITLE STR0110 From 10,30 To 19.7,68;
			STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF GetWndDEFAULT()
			// S‚rie / N£mero /
			@ .5,.80 LISTBOX oQual VAR cVarQ Fields HEADER STR0111,;
			STR0112 SIZE 130,42 NOSCROLL
			If lLojaNum
				oQual:bLDblClick := {|| aSerNF:=FTVDX5Troca(oQual:nAt,@aSerNF),oQual:Refresh() }
			EndIf
			oQual:SetArray(aSerNF)
			oQual:bLine := { || {aSerNf[oQual:nAT,1],aSerNf[oQual:nAT,2]}}
			DEFINE SBUTTON FROM 51,78 TYPE 1 ACTION (lRetorno := FTVDValNota(aSerNf[oQual:nAt,1],aSerNf[oQual:nAt,2]),nOpca := 1,;
			Iif(iif(lRetorno,FTVDANf(oQual,aSernf),Iif(SuperGetMV("MV_LJSGNUM"),FTVDSugNum(@aSerNF,oQual:nAt,oQual),.F.)),;
			oDlgLojaNota:End(),nOpca:=0)) ENABLE OF oDlgLojaNota
			DEFINE SBUTTON FROM 51,107 TYPE 2 ACTION (lRetorno := .F.,oDlgLojaNota:End()) ENABLE OF oDlgLojaNota
			ACTIVATE MSDIALOG oDlgLojaNota CENTERED
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cancelada a escolha da Serie³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lRetorno
				lVendaCup := .F.
			EndIf
		Else
			If !Empty(cFiltSer)
				SX5->(DbSetFilter({|| Trim(X5_CHAVE)$cFiltSer },"Trim(X5_CHAVE)$'"+cFiltSer+"'"))
			Endif
			DEFINE MSDIALOG oDlgLojaNota TITLE STR0113 From 10,30 To 17,58; // Numeracao N.Fiscal
			STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF If(cProg == "FATA701",oDlgVA,oDlgLoja)
			
			DEFINE TIMER oTimer INTERVAL nTimeOut*1000 ACTION (lTimeOut:=.T.,oTimer:End(),oDlgLojaNota:End())  OF oDlgLojaNota
			@ 1, 2 TO 30, 108 OF oDlgLojaNota PIXEL
			
			@ 7, 5 SAY STR0114 SIZE 22, 7 OF oDlgLojaNota PIXEL //N.Fiscal
			
			@ 6, 25 MSGET cSerie  PICTURE "!!!";
			VALID IIf(lTimeout,.T.,FTVDVlSer(cSerie,@cNumNota)) F3 "01";
			SIZE 15, 10 OF oDlgLojaNota PIXEL
			
			@ 6, 55 MSGET oNFClie VAR cNumNota PICTURE PesqPict("SF2","F2_DOC");
			VALID FTVDZera(@cNumNota) ;
			SIZE 47, 10 OF oDlgLojaNota PIXEL
			
			DEFINE SBUTTON FROM 31,42 TYPE 1 ACTION If(FTVDNFisca(@cNumNota,,,@cSerie).AND. FTVDValNota(cSerie,cNumNota),;
			(lRetorno := .T.,nOpca := 1, oDlgLojaNota:End()),;
			nOpca:=0);
			ENABLE OF oDlgLojaNota
			DEFINE SBUTTON FROM 31,73 TYPE 2 ACTION (lRetorno := .F.,oDlgLojaNota:End()) ENABLE OF oDlgLojaNota
			
			ACTIVATE TIMER oTimer
			ACTIVATE MSDIALOG oDlgLojaNota CENTERED
			If !Empty(cFiltSer)
				SX5->(DbClearFilter())
			Endif
		EndIf
		If lRetorno .AND. ExistBlock("FVD10SNF")
			lRetorno := ExecBlock("FVD10SNF",.F.,.F.)
		EndIf
	Else
		DbSelectArea("SX5")
		SX5->(DbSeek(cFilSx5+"01"+cMVSerie))  
		IF Eof()
			HELP(" ",1,"SERIEPEDIDO")
			If !Empty(cParamSeri)
				Help( " ", 1, "Help",, STR0272 + cParamSeri + STR0273, 1, 0 ) //"Ocorreu um erro ao recuperar a série da Nota Fiscal na Tabela 01 do SX5, verificar o parâmetro da série (" ### "). Informe esta ocorrencia ao Administrador do Sistema."
				ConOut(STR0272 + cParamSeri + STR0273) //"Ocorreu um erro ao recuperar a série da Nota Fiscal na Tabela 01 do SX5, verificar o parâmetro da série (" ### "). Informe esta ocorrencia ao Administrador do Sistema."
			EndIf
			Return .F.
		Endif
		
		While !MsrLock()
			InKey(1)
			nContErr++
			IF nContErr > 10
				Help(" ",1,"NOTAPRESA")
				nCOntErr := 0
			End
		End
		aAdd(aRecnos,Recno())
		cNumNota := Substr(X5Descri(),1,nTamDoc)
		cSerie := cMvSerie
		
		lRetorno := FTVDValNota(cSerie,cNumNota)
	EndIf
	//Caso o numero maximo de itens seja determinado pelo parametro MV_SER+<serie>
	//calcular novamente a quantidade de notas a serem emitidas apos a selecao da serie
	//do documento
	If cPaisLoc <> "BRA" .AND. lRetorno .AND. lQtdeNotas
	   nMaxItens := LjGetMaxIt(cSerie) 
	   If nItensVenda > nMaxItens
	      nQtdNotas := Int(nItensVenda/nMaxItens) + Iif(Mod(nItensVenda,nMaxItens)>0,1,0)
	   Else
	      nQtdNotas := 1
	   Endif					   
	   //A impressao de ticket nao tem limitacao de itens - Loc. Guatemala	   
	   If lTicket 
	      nMaxItens := 999
	      nQtdNotas := 1  	      
	   EndIf	   
	EndIf
	
	nX := 1
	While nX <= nQtdNotas
		aAdd(aNotas,{cSerie,cNumNota})
		If nX < nQtdNotas
            cNumNota := PadR( strzero(val(cNumNota)+1,len(AllTrim(cNumNota))) , nTamDoc )         // --> Alterado LAVOR  (Tratamento tamanho Nota Fiscal)
		Endif
		nX ++
	End
	
	//Acertando o numero da nota no Sx5
	DbSelectArea("SX5")
	IF lRetorno
		SX5->(DbSeek( cFilSx5+"01"+cSerie ))
		If cPaisLoc == "SAL"
		   //Verifica se atingiu numeracao maxima
		   lLimMax  := AllTrim(X5Descri()) == Repl("9",nTamDoc)
		   nRegSX5  := Recno()
		EndIf		
		RecLock("SX5")
        SX5->X5_DESCRI  := PadR( strzero(val(cNumNota)+1,len(AllTrim(cNumNota))) , nTamDoc )      // --> Alterado LAVOR  (Tratamento tamanho Nota Fiscal)   
		SX5->X5_DESCSPA := PadR( strzero(val(cNumNota)+1,len(AllTrim(cNumNota))) , nTamDoc )      // --> Alterado LAVOR  (Tratamento tamanho Nota Fiscal)
		SX5->X5_DESCENG := PadR( strzero(val(cNumNota)+1,len(AllTrim(cNumNota))) , nTamDoc )      // --> Alterado LAVOR  (Tratamento tamanho Nota Fiscal)
		MsUnlock()
	Endif
	
	//Liberando registros locados
	For nI := 1 to Len(aRecnos)
		dbGoto(aRecnos[nI])
		MsUnLock()
	Next nI
	
	If cPaisLoc == "SAL" .AND. lLimMax
	   //Tipo do documento: 0=Credito Fiscal;1=Fatura;2=Nota de Remissao		      
	   DbGoto(nRegSX5)
	   cTipoDoc := Substr(SX5->X5_CHAVE,1,1)		      
	   cSerAtu  := Substr(SX5->X5_CHAVE,2,2)		      		      
	   lCriaSerie  := LjCriaSerie(cSerAtu,cTipoDoc)	
	EndIf	
//Controle da numeracao por especie de documento. Cada tipo de documento(NF, NCC, NDC, etc.)
//tera uma numeracao independente mesmo que utilizem a mesma serie
Else
	If Empty(cMvSerie)
		If lFiltSer
			cFiltSer :=	ExecBlock("FTVD010FILT",.F.,.F.)
		Endif  
		If !lNFManual		
		   While .T.
			  DbSelectArea("SX5")
			  SX5->(DbSeek( cFilSx5+"AC"+"NF " ))
			  aSerNf	:= {}
			  lTudo   := .T.
			  While cFilSx5+"AC" == X5_FILIAL+X5_TABELA			
				 If !Empty(cFiltSer) .AND. !(Alltrim(X5_CHAVE) $ cFiltSer)
					dbSkip()
					Loop
				 EndIf
				 If Substr(X5_CHAVE,1,3) <> "NF "
				    DbSkip()
				    Loop
				 EndIf				
				 If !MSRLock()
				  	lTudo := .F.
					Exit
				 EndIf
				
				 Aadd(aRecnos,Recno())				
				 Aadd(aSerNF,{Substr(X5_CHAVE,4,nTamSerie),Trim(X5Descri())})
				 dbSkip()
			  End
			
			  If !lTudo
				 nContErr++
				 If nContErr > 10
					SX5->(DbSeek( cFilSx5+"AC"+"NF " ))
					While cFilSx5+"AC"+"NF " == X5_FILIAL+X5_TABELA+Substr(X5_CHAVE,1,3)
						MsUnLock()
						dbSkip()
					End
					Help(" ",1,"NOTAPRESA")
					nContErr := 0
				 EndIf
				 Inkey(1)
				 Loop
			  EndIf
			  Exit
		   End
		EndIf   
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Trata s‚rie e numero da nota fiscal  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// S‚rie/NF
        DEFINE MSDIALOG oDlgLojaNota TITLE STR0113 From 10,30 To 17,58; // Numeracao N.Fiscal
        STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF GetWndDEFAULT()
			
		DEFINE TIMER oTimer INTERVAL nTimeOut*1000 ACTION (lTimeOut:=.T.,oTimer:End(),oDlgLojaNota:End())  OF oDlgLojaNota
		@ 1, 2 TO 30, 108 OF oDlgLojaNota PIXEL
			
		@ 7, 5 SAY STR0114 SIZE 22, 7 OF oDlgLojaNota PIXEL //N.Fiscal
		
		If lNFManual	
		   @ 6, 25 MSGET cSerie  PICTURE "!!!";
		   VALID   If(lTimeout,.T.,FTVDVlSer(cSerie,@cNumNota, .T.));
		   SIZE 15, 10 OF oDlgLojaNota PIXEL		
		Else		   
		   @ 6, 25 MSGET cSerie  PICTURE "!!!";
		   VALID   If(lTimeout,.T.,FTVDVlSer(cSerie,@cNumNota, .T.)) F3 "CHA";
		   SIZE 15, 10 OF oDlgLojaNota PIXEL
		EndIf
			
		@ 6, 55 MSGET oNFClie VAR cNumNota	 PICTURE PesqPict("SF2","F2_DOC");
		VALID FTVDZera(@cNumNota) ;
		SIZE 47, 10 OF oDlgLojaNota PIXEL
			
		DEFINE SBUTTON FROM 31,42 TYPE 1 ACTION If(FTVDNFisca(@cNumNota,,,@cSerie).AND. FTVDValNota(cSerie,cNumNota),;
		(lRetorno := .T.,nOpca := 1, cDocSerie := "NF "+ cSerie,oDlgLojaNota:End()),;
		nOpca:=0);
		ENABLE OF oDlgLojaNota
		
		DEFINE SBUTTON FROM 31,73 TYPE 2 ACTION (lRetorno := .F.,oDlgLojaNota:End()) ENABLE OF oDlgLojaNota
			
		ACTIVATE TIMER oTimer
		ACTIVATE MSDIALOG oDlgLojaNota CENTERED
				
		If lRetorno .AND. ExistBlock("FVD10SNF")
			lRetorno := ExecBlock("FVD10SNF",.F.,.F.)
		EndIf
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se o tamanho da serie for menor ou igual a 3, assume-se que nao foi  ³
		//³ gravado o tipo do documento(NF ,NFO, NFR, etc).Assumir NF como padrao³		
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	    cDocSerie  := "NF " + Padr(cMVSerie,nTamSerie)   
		DbSelectArea("SX5")
		SX5->(DbSeek(cFilSx5+"AC"+cDocSerie))
		IF Eof()
			HELP(" ",1,"ERROSERIE")
			Return .F.
		EndIf
		
		While !MsrLock()
			InKey(1)
			nContErr++
			IF nContErr > 10
				Help(" ",1,"NOTAPRESA")
				nContErr := 0
			EndIf
		End
		aAdd(aRecnos,Recno())
		cNumNota := Substr(X5Descri(),1,nTamDoc)
		cSerie   := cMvSerie
		
		lRetorno := FTVDValNota(cSerie,cNumNota)
	EndIf
	//Caso o numero maximo de itens seja determinado pelo parametro MV_SER+<serie>
	//calcular novamente a quantidade de notas a serem emitidas apos a selecao da serie
	//do documento
	If lRetorno .AND. lQtdeNotas
	   nMaxItens := LjGetMaxIt(cSerie) 
	   If nItensVenda > nMaxItens
	      nQtdNotas := Int(nItensVenda/nMaxItens) + Iif(Mod(nItensVenda,nMaxItens)>0,1,0)
	   Else
	      nQtdNotas := 1
	   Endif					   
	   //A impressao de ticket nao tem limitacao de itens - Loc. Guatemala	   
	   If lTicket 
	      nMaxItens := 999
	      nQtdNotas := 1  	      
	   EndIf
	EndIf
	nX := 1
	While nX <= nQtdNotas
		aAdd(aNotas,{cSerie,cNumNota})
		If nX < nQtdNotas
            cNumNota := PadR( strzero(val(cNumNota)+1,len(AllTrim(cNumNota))) , nTamDoc )         // --> Alterado LAVOR  (Tratamento tamanho Nota Fiscal)
		Endif
		nX ++
	End
	
	//Acertando o numero da nota no Sx5
	DbSelectArea("SX5")
	IF lRetorno
		If SX5->(DbSeek( cFilSx5+"AC"+cDocSerie ))
		   RecLock("SX5",.F.)
           SX5->X5_DESCRI  := PadR( strzero(val(cNumNota)+1,len(AllTrim(cNumNota))) , nTamDoc )   // --> Alterado LAVOR  (Tratamento tamanho Nota Fiscal)
		   SX5->X5_DESCSPA := PadR( strzero(val(cNumNota)+1,len(AllTrim(cNumNota))) , nTamDoc )   // --> Alterado LAVOR  (Tratamento tamanho Nota Fiscal)
		   SX5->X5_DESCENG := PadR( strzero(val(cNumNota)+1,len(AllTrim(cNumNota))) , nTamDoc )   // --> Alterado LAVOR  (Tratamento tamanho Nota Fiscal)
		   MsUnlock()
		EndIf   
	EndIf
	
	//Liberando registros locados
	For nI := 1 to Len(aRecnos)
		dbGoto(aRecnos[nI])
		MsUnLock()
	Next nI	
Endif

RestArea(aArea)
Return(lRetorno)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    FTVDX5Troca³ Autor ³Vendas Clientes        ³ Data ³26/03/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Da get no numero da nota fiscal e na serie                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDX5Troca(nIt,aSerNF)
Local oDlgLojaNf
Local oBtn
Local cSerie	:= aSerNf[nIt,1]
Local cNumero	:= aSerNf[nIt,2]

// S‚rie/NF
DEFINE MSDIALOG oDlgLojaNf TITLE STR0110 From 13,50 To 18,65 ;
STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF GetWndDEFAULT()
@ .8,.8 MSGET cNumero Picture "@!" Font oDlgLojaNf:oFont Valid oDlgLojaNf:End()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botao invisivel para poder exibir help na validacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Sair
@ 2000, 2000 BUTTON oBtn Prompt STR0115 SIZE 44, 11 ACTION oDlgLojaNf:End() OF oDlgLojaNf PIXEL

ACTIVATE MSDIALOG oDlgLojaNf
aSerNf[nIt,2] := cNumero
cSerie :=aSerNf[nIt,1]

Return aSerNf

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³FTVDSugNum³ Autor ³ Vendas Clientes       ³ Data ³ 12/08/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Sugere proximo numero de nota corretamente                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDSugNum                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Array com numero e serie                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Sigaloja                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDSugNum(aSerNf,nItem,oQual)
Local nTamL1_DOC	:= TamSx3("L1_DOC")[1]		// Tamanho do campo L1_DOC
Local cNota 		:= STRZERO(0,nTamL1_DOC)	// Inicializacao do numero da nota
Local cFilSx5		:= If(FindFunction("FTVDFilSX5"),FTVDFilSX5(),xFilial("SX5"))  // Retorna Filial SX5
Local cNumSx5									// Numero no SX5

DbSelectArea("SX5")
DbSeek( cFilSx5+"01" )
While !Eof() .AND. x5_Tabela == "01"
	If Alltrim(X5_Chave) == Alltrim(aSerNf[nItem,1])
		cNumSx5 := X5Descri()
		Exit
	Endif
	dbSkip()
End
If Val(aSerNf[nItem,2]) >= Val(cNumSx5)
	aSerNf[nItem,2]:= StrZero(Val(cNumSx5),nTamL1_DOC)
	oQual:Refresh()
	Return .F.
Endif
DbSelectArea("SF2")
DbSetOrder(4)
DbSeek(xFilial()+aSerNf[nItem,1],.T.)
IF Eof()
	cNota := STRZERO(0,nTamL1_DOC)
Else
	While F2_Filial+F2_Serie == xFilial()+aSernF[nItem,1] .AND. !Eof()
		cNota:=SF2->F2_Doc
		dbSkip()
	End
Endif
aSerNf[nItem,2] := PadR( strzero(val(cNota)+1,len(AllTrim(cNota))) , nTamL1_DOC )       // --> Alterado LAVOR  (Tratamento tamanho Nota Fiscal)   Era: aSerNf[nItem,2]:=      StrZero(Val(cNota)+1,nTamL1_DOC)
oQual:Refresh()
DbSelectArea("SF2")
DbSetOrder(1)

Return .F.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³FTVDVlSer ³ Autor ³ Vendas Clientes       ³ Data ³ 11.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Validar a serie da Fatura                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FTVDVlSer( cSerie, cNumNota, lSeqEspecie )
Local lRet := .T.													//Retorno da funcao
Local aArea:=   GetArea()											//Area 
Local lNotaManual  := IIf(Type("lNFManual")#"U",lNFManual,.F.)		//Nota manual

DEFAULT lSeqEspecie  := .F.

If !lNotaManual
   DbSelectArea("SX5")
   DbSetOrder(1)
	If lSeqEspecie
	   DbSeek(xFilial()+"AC"+"NF "+cSerie)
	Else   
       DbSeek(xFilial()+"01"+cSerie)
    EndIf   
    If ! Found()
	   Help(" ",1,"FTVD010SERIE")
	   lRet:=.F.
	EndIf   
    cNumNota := AllTrim(X5Descri())
    RestArea(aArea)	
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FTVDZera    ³ Autor ³ Vendas Clientes    ³ Data ³ 12/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Agrega ceros a la izquierda de la variable que se ingresa  ³±±
±±³          ³ como parametro. Para ser usada en las entradas de ciertos  ³±±
±±³          ³ campos                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  FTVDZera ( @cCaptura )                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDZera(cCaptura)

If !Empty(cCaptura)
	cCaptura:=StrZero(val(cCaptura),LEN(cCaptura))
Endif

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ FTVDNFisca  ³ Autor ³ Vendas Clientes    ³ Data ³ 11.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Validar o n£mero da Fatura                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FTVDNFisca(cNFiscal,cPreNF,cSecNF,cSerie)
Local lRet 			:= .T.        															//Retorno da funcao
Local lReutiliza    := SuperGetMV("MV_USAMNUM",,.T.)										//Conteudo do parametro MV_USAMNUM
Local cTipContNF	:= Iif(lFiscal,SuperGetMV("MV_CONTNFI",,"I"),SuperGetMV("MV_CONTNF"))	//Tipo de controlo NFiscal
Local aArea			:= GetArea()															//Area local
Local nTamL1_SERIE	:= TamSx3("L1_SERIE")[1]												//Tamanho do campo L1_SERIE

cNFiscal := PadR( cNFiscal , TamSx3("F2_DOC")[1] )           								// --> Incluso  LAVOR  (Tratamento tamanho Nota Fiscal)

cNFiscal := IIf(cNFiscal==Nil ,"",cNFiscal)
cPreNF := IIf(cPreNF==Nil ,"",cPreNF)
cSecNF := IIf(cSecNF==Nil ,"",cSecNF)
cSerie := IIf(cSerie==Nil ,Space(nTamL1_SERIE),cSerie)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Consiste duplicidade de digitacao de Nota Fiscal.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SF2")
DbSetOrder(1)

If Empty( cNFiscal)
	Help(" ",1,"A467VAZIO")
	lRet := .F.
Else
	DbSeek(xFilial("SF2")+cNFiscal+cSerie)
	If Found()
		Help(" ",1,"A467EXIST")
		lRet := .F.
	EndIf
EndIf

If lRet
   DbSelectArea("SF3")
   DbSetOrder(5)
   If DbSeek( xFilial("SF3")+cSerie+cNFiscal)
	  While !Eof() .AND. (xFilial("SF3")+cSerie+cNFiscal) == (SF3->F3_FILIAL+SF3->F3_SERIE+SF3->F3_NFISCAL)
		If IIf(cTipContNF=="I",Alltrim(SF3->F3_ESPECIE)$"NF|FT",.T.)
		   If !Empty(SF3->F3_DTCANC) .AND. !lReutiliza
		      Help(" ",1,"EXISTSF3")  //Ja existe um registro no Livro Fiscal com
		      lRet  := .F.            //mesmo numero e serie. Pelo parametro MV_USAMNUM
		   EndIf                      //nao eh possivel reutilizar este mesmo numero.
		Endif
		dbSkip()
	  End
   EndIf
EndIf

If lRet
	If (ExistBlock("FTVD010SER"))
		lRet := ExecBlock("FTVD010SER",.F.,.F.,{cSerie,cNFiscal})
	EndIf
Endif

RestArea(aArea)

Return( lRet )     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³FTVDANf   ³ Autor ³ Vendas Clientes       ³ Data ³ 18/08/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Atualiza numero de nota e serie                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDANf                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Sigaloja                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDANf(oQual,aSerNf,cSer,cNot)
Local lRet := .F.											//Retorno da funcao

If FTVDValNota(aSerNf[oQual:nAT,1],aSerNf[oQual:nAT,2])
	If cSer == Nil .AND. cNot == Nil
		cSerie := aSerNf[oQual:nAT,1]
		cNumNota := aSerNf[oQual:nAT,2]
	Else
		cSer := aSerNf[oQual:nAT,1]
		cNot := aSerNf[oQual:nAT,2]
	Endif
	lRet := .T.
Endif

Return lRet  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³FTVDImpCli  ³ Autor ³Vendas Clientes        ³ Data ³ 12/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprimir o codigo, descricao e status da analise de credito  ³±±
±±³          ³ do cliente no rodape da tela da Venda Balcao.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDImpCli(ExpC1,ExpC2,ExpN3,ExpC4,ExpL5)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do cliente para busca/exibicao no rodape      ³±±
±±³          ³ ExpC2 = Codigo da loja para buscar no cadastro de cliente    ³±±
±±³          ³ ExpN3 = Numero do folder que a funcao esta sendo chamada     ³±±
±±³          ³ ExpC4 = Descricao da analise de credito do cliente           ³±±
±±³          ³ ExpL5 = Indica se eh um novo orcamento para buscar a status  ³±±
±±³          ³         de analise de credito do cliente padrao.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDImpCli( cCodCli, cCodLoj, nFolder, cMotivo )
Local oFonte											//Fonte

SA1->( DbSetOrder(1) )
SA1->( DbSeek( xFilial( "SA1" ) + cCodCli + cCodLoj ) )

DEFINE FONT oFonte NAME "Arial" BOLD

If oNomeCli # NIL
	oNomeCli:Hide()
EndIf

// Se o motivo nao esta preenchido, chama a funcao de analise
// de credito para preenchelo.
// Caso o motivo esteja preenchido, quer dizer que esta funcao jah esta
// sendo chamada da funcao FTVDCreCli, e nao chama a mesma novamente.
@ 136,02 SAY oNomeCli VAR SA1->( RTrim( A1_COD ) + ' - ' + RTrim( A1_NOME ) ) + ' - ' +;
 IIf( cMotivo == NIL, SA1->( FTVDImpstatus( A1_COD, A1_LOJA ) ), cMotivo )  ;
SIZE 290,08 OF oFolder:aDialogs[nFolder] PIXEL FONT oFonte COLOR CLR_HBLUE

oNomeCli:Show()

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³FTVDImpstatus  ³ Autor ³Vendas Clientes     ³ Data ³ 02/07/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Buscar o status da analise de credito do cliente.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDImpstatus(ExpC1,ExpC2)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do cliente para criterio da analise de credito³±±
±±³          ³ ExpC2 = Codigo da loja do cliente para analise de credito    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDImpstatus( cCliente, cLoja )
Local cStatus												//Status

cStatus := ""

FTVDCreCli( cCliente, cLoja, , , , @cStatus )

Return( cStatus )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FTVDIss	³ Autor ³ Vendas Clientes       ³ Data ³ 06/05/9  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calcula valor do ISS										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 1 - Valor total do item 									  ³±±
±±³			 ³ 2 - Recalcula ou Nao o ISS 								  ³±±
±±³			 ³ 3 - Taxa de Desconto para o Iss							  ³±±
±±³			 ³ 4 - Taxa de Juros para o Iss								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDIss(nVlrTot,lRecalcula,nTxDescIss,nTxJurIss,lDifer)
Local aArea 	  := GetArea()								//Area corrente
Local nValIss	  := 0										//Valor Iss
Local nPosTes	  := aPosicoes[5][2]						//Posicao TES
Local nPosValIss  := aPosicoes[8][2]						//Posicao Valor Iss
Local nPosTotal   := aPosicoes[2][2]						//Posicao Total
Local nGrade	  := Ascan(aCampos,"L2_GRADE")				//Campo L2_GRADE
Local cGrade	  := If(!__lPyme,aCols[n][nGrade],"N")		//Grade

If cPaisLoc <> "BRA"
	Return( 0.00 )
Endif

//-- Utilizando o mesmo conceito do MATXFIS (funções fiscais).
If ( SA1->A1_RECISS == "1" .AND. GetNewPar("MV_DESCISS", .F.) ) .OR. ( SA1->A1_RECISS <> "1" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se os parametros existem ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrTot	   := Iif(nVlrTot    == NIL, 0   , nVlrTot	  )
	lRecalcula := Iif(lRecalcula == NIL, .F. , lRecalcula )
	nTxDescIss := Iif(nTxDescIss == NIL, 0   , nTxDescIss )
	nTxJurIss  := Iif(nTxJurIss  == NIL, 0   , nTxJurIss  )
	lDifer     := Iif(lDifer     == NIL, .F. , lDifer     )
	
	If lRecalcula
		DbSelectArea("SF4")
		MsSeek( xFilial("SF4")+SL2->L2_TES)
		nValIss := 0
		If SF4->F4_ISS == "S"
			If nTxJurIss > 0
				If !lDifer
					nVlrTot += (nVlrTot * nTxJurIss) /100
				Endif
				If cGrade == "S"
					nValIss := nVlrTot * Iif(SB4->B4_ALIQISS > 0,SB4->B4_ALIQISS/100,SuperGetMv("MV_ALIQISS")/100)
				Else
					nValIss := nVlrTot * Iif(SB1->B1_ALIQISS > 0,SB1->B1_ALIQISS/100,SuperGetMv("MV_ALIQISS")/100)
				Endif
			ElseIf nTxDescIss > 0
				nVlrTot -= (nVlrTot * nTxDescIss) /100
				If cGrade  == "S"
					nValIss := nVlrTot * Iif(SB4->B4_ALIQISS > 0,SB4->B4_ALIQISS/100,SuperGetMv("MV_ALIQISS")/100)
				Else
					nValIss := nVlrTot * Iif(SB1->B1_ALIQISS > 0,SB1->B1_ALIQISS/100,SuperGetMv("MV_ALIQISS")/100)
				Endif
			Else
				If cGrade  == "S"
					nValIss := nVlrTot * Iif(SB4->B4_ALIQISS > 0,SB4->B4_ALIQISS/100,SuperGetMv("MV_ALIQISS")/100)
				Else
					nValIss := nVlrTot * Iif(SB1->B1_ALIQISS > 0,SB1->B1_ALIQISS/100,SuperGetMv("MV_ALIQISS")/100)
				Endif
			Endif
		Endif
	Else
		DbSelectArea( "SF4" )
		MsSeek( xFilial("SF4")+aCols[n][nPosTes])
		nValIss := 0
		If SF4->F4_ISS == "S"
			If cGrade == "S"
				nValIss := aCols[n][nPosTotal] * Iif(SB4->B4_ALIQISS>0,SB4->B4_ALIQISS/100,SuperGetMv("MV_ALIQISS")/100)
			Else
				nValIss := aCols[n][nPosTotal] * Iif(SB1->B1_ALIQISS>0,SB1->B1_ALIQISS/100,SuperGetMv("MV_ALIQISS")/100)
			Endif
		Endif
		If nPosValIss > 0
			aCols[n][nPosValIss] := nValIss
		Endif
	Endif

Endif

RestArea( aArea )

Return nValIss

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDIPI   ºAutor  ³ Vendas Clientes     º Data ³  11/04/97   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de verificacao e calculo de IPI.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EnxpN1: Valor do Preco de Tabela                            º±±
±±º          ³ EnxpN2: Quantidade                                          º±±
±±º          ³ EnxpN3: Desconto                                            º±±
±±º          ³ EnxpN4: Valor de Acresicmo ou Decrescimo                    º±±
±±º          ³ EnxpC5: Tipo de Entrada e Saida                             º±±
±±º          ³ EnxpN6: Linha                                               º±±
±±º          ³ EnxpC7: Produto                                             º±±
±±º          ³ EnxpC8: Tipo de Retorno a ser utilizado                     º±±
±±º          ³ EnxpN9: Valor do Frete                                      º±±
±±º          ³ EnxpN10: Valor do Seguro                                    º±±
±±º          ³ EnxpN11: Valor do Desconto                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Sigaloja                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDIPI(	nPrcTab		, nQuant	, nDesc		, nDescNF	,;
					cTes		, nLinha	, cProduto	, cRet		,;
					nValFrete	, nValSeg	, nValDes )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³No microterminal nao exites aCampos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cTipoCalc   := SuperGetMv( "MV_IPIBRUT" )																					//Captura o parametro MV_IPIBRUT
Local cGrade																													//Grade
Local cTabela																													//Tabela
Local nGrade      := IIF( Alias() == "SD1" .OR. ! Type( "aCampos" ) == "A" .OR. __lPyme, 0, AScan( aCampos, "L2_GRADE" ) )	//Grade
Local nAliq																														//Aliquota
Local nBasIpiUni																												//Base IPI
Local nValDesc																													//Valor desconto
Local nValIpi     := 0																											//Valor IPI
Local nPPrcTab																													//Preco trabalhado
Local nPQuant																													//Quantidade
Local nPDesc																													//Desconto
Local nPTes																														//Tes
Local nPProduto																													//Produto
Local nPValIpi																													//Valor Ipi
Local nPValDesc																													//Valor desconto
Local nPTabela																													//Tabela
Local nPValFrete																												//Valor Frete
Local nPValSeg																													//Valor seguro
Local nPValDes																													//Valor despesa
Local lLinha      := ( nLinha == NIL )																							//Linha
Local nTamL2_PRC  := TamSX3( "L2_PRCTAB" )[2]	// Tamanho do campo L2_PRCTAB													//Tamanho campo L2_PRCTAB
Local nTamL2_VAL  := TamSX3( "L2_VALIPI" )[2]	// Tamanho do campo L2_VALIPI													//Tamanho campo L2_VALIPI

DEFAULT cRet      := "V" 																										//Parametro utilizado para retornar "V"ALOR ou "B"ASE do IPI
DEFAULT nValFrete := 0																											//Valor frete
DEFAULT nValSeg   := 0																											//Valor seguro
DEFAULT nValDes   := 0																											//Valor desconto

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fora do Brasil nao possui IPI³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³aPosicoes nao existe no Microterminal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If TYPE( "aPosicoes" ) == "A"
		nPPrcTab   	:= aPosicoes[13][2]
		nPQuant    	:= aPosicoes[11][2]
		nPDesc		:= aPosicoes[4][2]
		nPTes    	:= aPosicoes[5][2]
		nPProduto   := aPosicoes[9][2]
		nPValIpi	:= aPosicoes[7][2]
		nPValDesc 	:= aPosicoes[3][2]
		nPTabela    := aPosicoes[10][2]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o campo do IPI nao eh usado entao nao calcula³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPValIpi == 0
			Return ( 0 )
		Endif
	Endif
	
	If VALTYPE( nLinha ) == "U" .OR. VALTYPE( nLinha ) <> "N"
		nLinha := n
	Endif
	
	If TYPE( "aCampos" ) == "A" .AND. ( nPValFrete := AScan( aCampos, "L2_VALFRE" ) ) > 0
		nValFrete := IIF( ValType( aCols[nLinha][nPValFrete] ) <> "N", nValFrete, aCols[nLinha][nPValFrete] )
	Endif
	
	If TYPE( "aCampos" ) == "A" .AND. ( nPValSeg := AScan( aCampos, "L2_SEGURO" ) ) > 0
		nValSeg := IIF( ValType( aCols[nLinha][nPValSeg] ) <> "N", nValFrete, aCols[nLinha][nPValSeg] )
	Endif
	
	If TYPE( "aCampos" ) == "A" .AND. ( nPValDes := AScan( aCampos, "L2_DESPESA" ) ) > 0
		nValDes := IIF( ValType( aCols[nLinha][nPValDes] ) <> "N", nValFrete, aCols[nLinha][nPValDes] )
	Endif
	
	If VALTYPE( nQuant ) == "U" .OR. VALTYPE( nQuant ) <> "N"
		nQuant := aCols[nLinha][nPQuant]
	Endif
	
	If VALTYPE( nDesc ) == "U" .OR. VALTYPE( nDesc ) <> "N"
		nDesc := aCols[nLinha][nPDesc]
	Endif
	
	If VALTYPE( nDescNF ) == "U" .OR. VALTYPE( nDescNF ) <> "N"
		nDescNF := 0
	Endif
	
	If VALTYPE( cTes ) == "U" .OR. VALTYPE( cTES ) <> "C" .OR. VAL( cTES ) == 0
		cTes := aCols[nLinha][nPTES]
	Endif
	
	If VALTYPE( cProduto ) == "U" .OR. VALTYPE( cProduto ) <> "C"
		cProduto := aCols[nLinha][nPProduto]
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³No Microterminal nao possui aCols³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! Type( "aCols" ) == "A" .OR. VALTYPE( aCols[nLinha][nPTabela] ) == "U" .OR. EMPTY( aCols[nLinha][nPTabela] )
		cTabela := "1"
	Else
		cTabela := aCols[nLinha][nPTabela]
	Endif
	
	If VALTYPE( nPrcTab ) == "U" .OR. VALTYPE( nPrcTab ) <> "N"
		If lLinha
			If ( "L2_VRUNIT" $ ReadVar() )
				nPrcTab := Eval( MemVarBlock( ReadVar() ) )
			Else
				If aCols[nLinha][nPPrcTab] == 0
					If LjNfPafEcf(SM0->M0_CGC) 
						FTVDxeValPre(@nPrcTab, cProduto, /*cCliente*/, /*cLoja*/)
	                Else
						SB0->( DbSetOrder( 1 ) )
						SB0->( DbSeek( xFilial( "SB0" ) + cProduto ) )
						nPrcTab := Eval( FieldBlock( "SB0->B0_PRV" + cTabela ) )
					EndIf	
				Else
					nPrcTab := aCols[nLinha][nPPrcTab]
				Endif
			Endif
		Else
			nPrcTab := aCols[nLinha][nPPrcTab]
		Endif
	Endif
	
	If ! nGrade == 0
		cGrade := aCols[nLinha][nGrade]
	Else
		cGrade := "N"
	Endif

	If Empty(cTipoCalc)
		cTipoCalc := "S"
	EndIf

	SF4->( DbSetOrder( 1 ) )

	If SF4->( DbSeek( xFilial( "SF4" ) + cTes ) ) .AND. SF4->F4_IPI == "S"
		If !Empty(SF4->F4_TPIPI)
			cTipoCalc := SF4->F4_TPIPI
		EndIf
		
		If cGrade == "S"
			SB4->( DbSetOrder( 1 ) )
			SB4->( DbSeek( xFilial( "SB4" ) + cProduto ) )

			nAliq := SB4->B4_IPI
		Else
			SB1->( DbSetOrder( 1 ) )
			SB1->( DbSeek( xFilial( "SB1" ) + cProduto ) )

			nAliq	:= SB1->B1_IPI
			nValIPI	:= SB1->B1_VLR_IPI * nQuant
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se é IPI de Pauta³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nAliq <> 0 .OR. nValIPI > 0
			nBasIpiUni := Round( ( nPrcTab * nQuant ) * IIF( SF4->F4_BASEIPI > 0, SF4->F4_BASEIPI / 100, 1 ), nTamL2_PRC )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³O Frete, o seguro e o desconto deve ser somado ao valor da base do IPI, e não ao preço de venda e ³
			//³depois multiplicado a qtde.                                                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF4->F4_IPIFRET == "S"
				nBasIPIUni += ( nValFrete + nValSeg + nValDes )
			Endif
			
			If !( cTipoCalc $ "SB" )
				If nDesc > 0 .AND. nDesc < 100
					nBasIpiUni *= ( 1 - ( nDesc / 100 ) )
				Endif
				If nDescNF > 0 .AND. nDescNF < 100
					nBasIpiUni *= ( 1 - ( nDescNF / 100 ) )
				Endif
				nBasIpiUni := NoRound( nBasIpiUni, nDecimais )
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³No Microterminal nao possui aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If TYPE( "aCols" ) == "A"
				nValDesc := aCols[nLinha][nPValDesc]
			Else
				nValDesc := 0
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se nao for IPI de Pauta, faz o calculo ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nValIPI == 0	
				nValIPI := NoRound( ( nBasIpiUni * nAliq ) / 100, nTamL2_VAL )
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o valor do IPI do produto no aCols se o mesmo estiver diferente do valor atual calculado.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If 	TYPE( "aCols" ) == "A" .AND. TYPE( "aPosicoes" ) == "A" .AND.;
				VALTYPE( aCols[nLinha][nPValIPI] ) <> "U" .AND. aCols[nLinha][nPValIPI] <> nValIPI
				
				aCols[nLinha][nPValIPI] := nValIPI

				oGet:oBrowse:Refresh()
			Endif
		Else
			Return ( 0 )
		Endif
	Else
		Return ( 0 )
	Endif
Else
	Return ( 0 )
Endif

Return IIF( cRet == "V", nValIPI, nBasIpiUni )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDPreco ³ Autor ³ Vendas Clientes       ³ Data ³ 06.06.94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega preco de venda de acordo com tabela.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDPreco(cOrigem)
Local cAlias      := Alias()
Local nPosValDesc := aPosicoes[3][2]			// Armazena o valor do desconto
Local nPosDesc    := aPosicoes[4][2]			// Armazena o desconto do item
Local nPosProd    := aPosicoes[9][2]			// Armazena o codigo do produto
Local nPosTabela  := aPosicoes[10][2]			// Armazana a tabela de preco
Local nPosQuant   := aPosicoes[11][2]			// Armazena a qtde vendida
Local nPosPreco   := aPosicoes[1][2]			// Armazena valor unitario
Local nPosTotal   := aPosicoes[2][2]			// Armazena valor do item
Local nPosTES     := aPosicoes[5][2]			// Armazema o tipo de entrada e saida
Local nPosPrTab   := aPosicoes[13][2]			// Armazena o preco da tabela de produtp
Local lTrcMoeda   := SuperGetMv("MV_TRCMOED")	// Armazena o conteudo do parametro MV_TRCMOED 
Local lCalcImp    := .T.						// Calcula imposto
Local nMoedaPrv   := 0							// Moeda privada
Local nPreco									// Preco
Local aTesImpInf  := {}							// TES
Local nAliqImp    := 0							// Aliquota
Local cProc       := " "						// Processamento
Local nX          := 0							// Contador de For

*** Grade

If !lGradProd
	DbSelectArea( "SB1" )
	DbSetOrder( 1 )
	DbSeek( cFilial + m->l2_produto )
	
	DbSelectArea( "SB0" )
	DbSetOrder( 1 )
	
	If !(DbSeek( cFilial + m->l2_produto ) )
		Help( " ", 1, "NOPRECO" )
		DbSelectArea( cAlias )
		Return 0
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a rotina esta sendo chamada da Lj010FRETE ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nX    := 0
	cProc := Upper(AllTrim(ProcName(nX)))
	While ! ( cProc == "" ) .AND. !("Lj010FRETE" $ cProc)
		nX++
		cProc := Upper(AllTrim(ProcName(nX)))
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se a chamada veio da rotina de frete então pega a tabela ³
	//³ de precos da aCols                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If "Lj010FRETE" $ cProc
		cTabela := If(ValType(aCols[n][nPosTabela])=="N",Str(aCols[n][nPosTabela]),aCols[n][nPosTabela])
	Else
		cTabela := Str(nTabela,1)
	Endif
	
	If Empty(&("SB0->B0_DATA" + cTabela)) .OR. dDatabase <= &("SB0->B0_DATA" + cTabela)
		aCols[n][nPosTabela] := cTabela
		If lTrcMoeda
			If SB0->&("B0_MOEDA" + cTabela)==0
				nMoedaPrv := 1
			Else
				nMoedaPrv := SB0->&("B0_MOEDA" + cTabela)
			EndIf
			If lTroca                                                                         
			   nPreco := Round(xMoeda(&("SB0->B0_PRV" + cTabela),nMoedaPrv,nMoedaTr,dDataBase,nDecimais+1,,If(cPaisLoc<>"BRA",nTxMoedaTr,0)),nDecimais)			
			Else			
			   nPreco := Round(xMoeda(&("SB0->B0_PRV" + cTabela),nMoedaPrv,nMoedaCor,dDataBase,nDecimais+1,,nTaxaMoeda),nDecimais)
			Endif   
		Else
			nPreco := &("SB0->B0_PRV" + cTabela)
		Endif
        If cPaisLoc == "SAL"
           lCalcImp    := SA1->A1_TIPO $ "1|2"
           aTesImpInf  := TesImpInf(aCols[n][nPosTES])
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //| TES isento de imposto ou IVA 0%  |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           If (Len(aTesImpInf) == 0 .OR. !lCalcImp .OR. FTVDImpZero(aTesImpInf)) .AND.;
              aCols[n][nPosPrTab] > 0 
              
              SFB->(DbSetOrder(1))
              If SFB->(DbSeek(xFilial("SFB")+"IVA"))
                 nAliqImp  := SFB->FB_ALIQ
              Endif
              aCols[n][nPosPreco]  := Round((nPreco/(1+(nAliqImp/100))),nDecimais)
              aCols[n][nPosTotal]  := aCols[n][nPosPreco] * aCols[n][nPosQuant]
           Endif   
        Endif				
	Else
		nPreco := 0
	Endif
Else
	IF cOrigem == Nil
		DbSelectArea( "SB4" )
		DbSetOrder( 1 )
		If !(DbSeek( cFilial + m->l2_produto ) )
			Help( " ", 1, "NOPRECO" )
			DbSelectArea( cAlias )
			Return 0
		Endif
	Else
		DbSelectArea( "SB4" )
		DbSetOrder( 1 )
		If !(DbSeek( cFilial + aCols[n][nPosProd] ) )
			Help( " ", 1, "NOPRECO" )
			DbSelectArea( cAlias )
			Return 0
		End
	Endif
	
	cTabela := Str(nTabela,1)
	aCols[n][nPosTabela] := cTabela
	If lTrcMoeda
		nMoedaPrv := IIF(SB4->&("B4_MOEDA" + cTabela)==0,1,SB4->&("B4_MOEDA" + cTabela))
		If lTroca                                                                         
		   nPreco := Round(xMoeda(&("SB4->B4_PRV" + cTabela),nMoedaPrv,nMoedaTr,dDataBase,nDecimais+1,,If(cPaisLoc<>"BRA",nTxMoedaTr,0)),nDecimais)
		Else					
		   nPreco := Round(xMoeda(&("SB4->B4_PRV" + cTabela),nMoedaPrv,nMoedaCor,dDataBase,nDecimais+1,,nTaxaMoeda),nDecimais)
		Endif   
	Else
		nPreco := &("SB4->B4_PRV" + cTabela)
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//|  Se a balanca trabalha por preco  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPrecoBal
	M->L2_QUANT := NoRound(Val(cInfProBal) / 100 / nPreco, 3)
	aCols[n][nPosQuant]:= M->L2_QUANT
Endif

If lUsaDisplay
	MsgDisplay(5, {SB1->B1_COD, SB1->B1_CODBAR, SB1->B1_DESC, 1, nPreco, 0, ""})
Endif

DbSelectArea( cAlias )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Só podemos zerar o desconto se a Venda Balcão não trabalhar com concomitância³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("lVendConc") == "L" .AND. !lVendConc
	IF aCols[n][nPosDesc] > 0 .OR. aCols[n][nPosValDesc] > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| O desconto desse produto foi zerado.   |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsgStop(STR0060)
		aCols[n][nPosDesc] := 0
		aCols[n][nPosValDesc] := 0
	Endif
Endif	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se a chamada veio da rotina de frete então pega a tabela ³
//³ de precos da aCols                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPreco == 0 .AND. aCols[n,nPosPreco] <> 0 .AND. "Lj010FRETE" $ cProc 
	nPreco 	:= aCols[n,nPosPreco]
Endif   
                
Return nPreco

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDCbPag ³ Autor ³ Vendas Clientes       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta Combo-Box com as opcoes de pagamento                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FTVDCbPag()                               	          	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Array com as condicoes cadastradas                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Sigaloja                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDCbPag(aCondicoes)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a condicao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCondicoes := FTVDCondP(aCondicoes)

If !(cPaisLoc $ "EUA|POR") .OR. !lLayAway
	AAdd(aCondicoes, ("CN " + " - " + STR0116 ))  //"Condicao Negociada"
Endif
Return aCondicoes

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDValP  ³ Autor ³ Vendas Clientes       ³ Data ³ 16.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida a parcela digitada considerando multi-moeda          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDValP(nValor,nValAteP,nValTot,cMoedaTit)
Local lRet       := .F.							// Retorno da funcao
Local lAchou     := .F.							// Se achou a busca
Local nI         := 0							// Contador de For
Local nMoedaOrig := 1							// Moeda Origem
Local nNumMoeda  := MoedFin()					// Numero da Moeda
Local nDif       := 0							// Diferenca
Local nValorDig  := 0							// Valor digitado
Local nDifValor  := 0							// Diferenca de valor

nI++
While !lAchou .AND. nI <= nNumMoeda
	If cMoedaTit == SuperGetMV("MV_MOEDA"+LTrim(Str(nI)))
		nMoedaOrig  := nI
		lAchou := .T.
	Endif
	nI++
End

nValorDig := Round(xMoeda(nValor,nMoedaOrig,nMoedaCor,dDatabase,nDecimais+1,,nTaxaMoeda),nDecimais)

nDif := (1/(10**nDecimais))   //Intervalo de tolerancia para diferencas de arredondamento na conversao de valores
nDifValor := Abs(nValorDig+nValAteP - nValTot)
If nDifValor <= nDif  .AND. nDifValor > 0
	nValTot := nValorDig+nValAteP             //Ha uma diferenca de arredondamento
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Compara o valor digitado e as demais parcelas com o total da fatura, considerando multimoeda  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := (nValorDig+nValAteP) <= nValTot

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FTVDCbFrm ³ Autor ³Vendas Clientes        ³Data  ³ 12.11.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida forma do ComboBox 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 := Data de Emissao     				              ³±±
±±³          ³ ExpD1 := Data              				                  ³±±
±±³          ³ ExpC1 := Combo de pagamento				                  ³±±
±±³          ³ ExpO1 := Tela de pagamentos				                  ³±±
±±³          ³ ExpA1 := Matriz contendo as datas e valores para pagamentos³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SigaLoja													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDCbFrm(cComboPag,		oPgtos,		aPgtos,		dDataEmis,;
					dDataForm,		aTmpPgtos)

Local lRet     := .T.					// Retorno da funcao

If FunName() == "LOJA220" .AND. ExistBlock("FTVD220DATE")
	lRet := ExecBlock("FTVD220DATE",.F.,.F.,{dDataEmis,dDataForm,cComboPag,"COMBOPAG",oListForma,aFormas})
	If lRet
		aFormas[oListForma:nAT][01] := dDataForm	 
		aFormas[oListForma:nAT][12] := dDataEmis
	Else
		aFormas[oListForma:nAT][01] := aTmpFormas[oListForma:nAT][01]
		aFormas[oListForma:nAT][12] := aTmpFormas[oListForma:nAT][12]
		dDataForm := aTmpFormas[oListForma:nAT][01]
		dDataEmis := aTmpFormas[oListForma:nAT][12]
	Endif
ElseIf FunName() == "LOJA010" .AND. ExistBlock("FTVD010DATE")
	lRet := ExecBlock("FTVD010DATE",.F.,.F.,{dDataEmis,dDataForm,cComboPag,"COMBOPAG",oPgtos,aPgtos})
	If lRet
		aPgtos[oPgtos:nAT][1] := dDataForm	 
		aPgtos[oPgtos:nAT][5] := dDataEmis
	Else	
		aPgtos[oPgtos:nAT][1] := aTmpPgtos[oPgtos:nAT][1]
		aPgtos[oPgtos:nAT][5] := aTmpPgtos[oPgtos:nAT][5]
		dDataForm := aTmpPgtos[oPgtos:nAT][1]
		dDataEmis := aTmpPgtos[oPgtos:nAT][5]
	Endif
Endif

Return( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FTVDDDtEmis³ Autor ³Vendas Clientes        ³Data  ³12/11/02   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da data de emissao do cheque                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := FTVDDDtEmis(ExpD1,ExpD2,ExpC1,ExpO1,ExpA1)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 := Data de Emissao     				               ³±±
±±³          ³ ExpD1 := Data              				                   ³±±
±±³          ³ ExpC1 := Combo de pagamento				                   ³±±
±±³          ³ ExpO1 := Tela de pagamentos				                   ³±±
±±³          ³ ExpA1 := Matriz contendo as datas e valores para pagamentos ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja      											   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDDDtEmis(	dDataEmis,		dDataForm,		cComboPag,		oPgtos,;
						aPgtos	)

Local lRet := .T.						// Retorno da funcao


If FunName() == "LOJA220" .AND.  ExistBlock("FTVD220DATE")
	lRet := ExecBlock("FTVD220DATE",.F.,.F.,{dDataEmis,dDataForm,cComboPag,"DDATAEMIS",oListForma,aFormas})
ElseIf FunName() == "LOJA010" .AND. ExistBlock("FTVD010DATE")
	lRet := ExecBlock("FTVD010DATE",.F.,.F.,{dDataEmis,dDataForm,cComboPag,"DDATAEMIS",oPgtos,aPgtos})
Else
	If dDataBase <= dDataEmis .AND. dDataForm >= dDataEmis
		lRet := .T.
	Else
		MsgStop(STR0117) //"A data de emissao nao pode ser menor do que a data do sistema!"
		lRet := .F.
	Endif
Endif			  

Return( lRet )	          

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FTVDEVldGet  ³ Autor ³Vendas Clientes        ³Data  ³29/01/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza a validacao do valor informado pelo usuario no        ³±±
±±³          ³ TWBrowse.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := FTVDEVldGet()                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 := .T. para o dado valido e .F. para o dado invalido    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja      	     									     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function FTVDEVldGet()
Local lRet := .T.						// Retorno da funcao

If M->CELL <= 0
	lRet := .F.
EndIf
Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FTVDSerArg   ³ Autor ³Vendas Clientes        ³Data  ³03/02/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Indica a serie da fatura/cupom fiscal dependendo do tipo de   ³±±
±±³          ³ cliente(Loc. Argentina)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := FTVDSerArg()                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1 := Serie                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja      	     									     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDSerArg()
Local cTipoCli   := ""					// Tipo cliente
Local cSerieDoc  						// Serie do cliente

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Relacao Tipo de Cliente x Serie  ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³Tipo Cliente      ³ Serie        ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³E(Exportacao)   	 ³ E		    ³
//³F(Cons. Final)    ³ B            ³
//³M(Monotrib.)      ³ B            ³
//³N(Resp.Nao Insc.) ³ B            ³
//³S(Nap Sujeito)    ³ B            ³
//³X(Isento) 	     ³ B            ³
//³I(Inscrito)       ³ A            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTipoCli  := SA1->A1_TIPO 
If cTipoCli == "E"	        
   cSerieDoc := "E"	   
ElseIf cTipoCli $ "F|M|N|S|X"
   cSerieDoc := "B"	   
Else
   cSerieDoc := "A"	   	      
Endif   

Return (cSerieDoc)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Função    ³ FTVDAbISS   ³ Autor ³ Vendas Clientes    ³ Data ³ 09/12/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descrição ³ Faz a verificação se o valor do ISS deve ser abatido no      ³±±
±±³           ³ valor total da venda.                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FTVDAbISS(cCondPgto,cFormaPg)

Local cBCliente 	:= ""
Local cBLoja    	:= ""
Local cFormaPgto    := ""
Local cCodNatur		:= ""
Local lRet		 	:= .F.

Default cCondPgto   := ""
Default cFormaPg	:= ""

If FunName() == "LOJA220"
	cBCliente := cCliente
	cBLoja    := cLojaCli
ElseIf FunName() == "FATA701"
	cBCliente := M->LQ_CLIENTE 
	cBLoja    := M->LQ_LOJA
	If Empty(cCondPgto) .And. Type("M->LQ_CONDPG") <> "U"
		cCondPgto  := M->LQ_CONDPG //Condicao de Pagamento informada na tela de Venda
	EndIf
ElseIf FunName() == "LOJA020"
	cBCliente := SL1->L1_CLIENTE
	cBLoja    := SL1->L1_LOJA
Else
	Return .F.
EndIf

SA1->(DBSetOrder(1))                             
If xFilial("SA1")+cBCliente+cBLoja <> SA1->A1_FILIAL+SA1->A1_COD+SA1->A1_LOJA //Apenas executa o Seek caso ainda nao estiver posicionado no Cliente na tabela SA1
	SA1->(DbSeek(xFilial("SA1") + cBCliente + cBLoja) )
EndIf

lRet := SA1->A1_RECISS == "1" .AND. GetNewPar("MV_DESCISS", .F.)

If lRet
	If !Empty(cCondPgto) .And. AllTrim(cCondPgto) <> "CN"
		
		cFormaPgto := Posicione("SE4",1,xFilial("SE4")+cCondPgto, "E4_FORMA")
		
		cCodNatur  := FTVDRetForma(cFormaPgto) //Busca o codigo da Natureza
		
		lRet := Posicione("SED",1,xFilial("SED")+cCodNatur, "ED_CALCISS") == "S" //Verifica se a Natureza esta configurada para calcular ISS
		
	ElseIf !Empty(cFormaPg)

		cCodNatur  := FTVDRetForma(cFormaPg) //Busca o codigo da Natureza
		
		lRet := Posicione("SED",1,xFilial("SED")+cCodNatur, "ED_CALCISS") == "S" //Verifica se a Natureza esta configurada para calcular ISS	

	Endif
EndIf
    
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³FTVDImpZero    ³ Autor ³Vendas Clientes     ³ Data ³ 02/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica se o TES possui imposto com aliquota 0%             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDImpZero (aTesImpInf)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJXFUND                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDImpZero(aTesImpInf)
Local lRet  := .F.					// Retorno da funcao
Local nX	:= 0					// Contador							

For nX := 1 to Len(aTesImpInf)
   SFB->(DbSetOrder(1))
   If SFB->(DbSeek(xFilial("SFB")+aTesImpInf[nX][1]))
      If lRet := SFB->FB_ALIQ == 0
         Exit
      EndIf   
   EndIf
Next nX

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDSer   ³ Autor ³ Vendas Clientes       ³ Data ³ 25.05.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consistencia de Localizacao / Numero de Serial              ³±±
±±³          ³utilizado na consistencia do L2_Nserie                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±                                     
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDSer()
Local cProduto   := ""
Local cTes       := ""
Local nQtdVen    := 0
Local cLocal     := ""
Local cLoteCtl   := ""
Local cNlote     := ""
Local cLocaliza  := ""
Local nPosSerial := 0
Local ii         := 0
Local cProcName  := UPPER(ALLTRIM(ProcName(ii)))
Local cNSerie    := M->L2_NSERIE
Local ny, w1
Local lRet       := .T.
Local nX					//Controle de Loop
Local lDeletados			//Verifica se item esta deletado no aCols.

For ny := 1 to Len(aHeader)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta chave do registro. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Trim(aHeader[ny][2]) == "L2_PRODUTO"
		cProduto := aCols[n][ny]
	End
	If Trim(aHeader[ny][2]) == "L2_QUANT"
		nQtdVen  := aCols[n][ny]
	End
	If Trim(aHeader[ny][2]) == "L2_TES"
		cTES  := aCols[n][ny]
	End
	If Trim(aHeader[ny][2]) == "L2_LOCAL"
		cLocal   := aCols[n][ny]
	End
	If Trim(aHeader[ny][2]) == "L2_LOTECTL"
		cLoteCtl := aCols[n][ny]
	End
	If Trim(aHeader[ny][2]) == "L2_NLOTE"
		cNLote   := aCols[n][ny]
	End
	If Trim(aHeader[ny][2]) == "L2_LOCALIZ"
		cLocaliza := aCols[n][ny]
	End
	If Trim(aHeader[ny][2]) == "L2_NSERIE"
		nPosSerial:=ny
	EndIf
Next nY

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A rotina abaixo apenas verifica na pilha de chamda se estamos          ³
//³ utilizando o "LJ010ATE" pois esta rotina e chamada em todos os momemtos³
//³ da venda e devolucao. A nao ser no caso em que a serial devolvida      ³
//³ venha a perterncer a outra loja, neste caso pode ser qualquer numero de³
//³ serie e localizacao existente.                                         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Empty(cProcName)
	If cProcName $ "LJ010ATE"
		Exit
	Else
		ii++
		cProcName := UPPER(AllTrim(ProcName(ii)))
	Endif
End

do case
	case acols[n][(len(aHeader)+1)]
		lRet = .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Caso o parametro MV_LOCALIZ (localiza) estiver Sim |
	//³	entende-se que trabalha com o conceito			   ³
	//³	de Localizacao.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Case !localiza(cProduto)                        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Legislacao El Salvador:                     ³
		//³Na mesma venda, nao repete o numero de serie³
		//³ja registrado no aCols                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If cPaisLoc == "SAL" .AND. SB1->(FieldPos("B1_CONTSER")) > 0
			If !Empty(cNSerie) 
				If SB1->B1_CONTSER == "1"
					For nX := 1 TO Len(aCols)    // Serial ja utilizaca
						lDeletados := aCols[nX][(Len(aHeader)+1)]
						If !(lDeletados) .AND. (nX <> n)
							If aCols[nX][nPosSerial] == cNSerie   
								//Numero de Serie ja utilizada nesta venda
								MsgAlert(STR0118)
								lRet := .F.
							EndIf                               
						EndIf
					Next nX
	            Else
					M->L2_NSERIE:=space(20)
	            EndIf
	        EndIf		
		Else    		
			M->L2_NSERIE:=space(20)           
   		EndIf

	case Empty(cLocal)                                 // Não Esta preenchido
		// "Digitaçäo do Almoxarifado e Obrigatória..."
		MsgAlert(STR0119)
		lRet = .F.
	case !A410ValTES(cTes)                             // Tes incorreto
		//A funcao Acima ja traz a mensagem
		//MsgAlert("TES nao permite baixa do estoque...",)
		lRet = .F.
	case ! Empty(cNSerie) .AND. nQtdVen <> 1       // Quantidade = 1
		// "A Quantidade por serial deve ser igual a 1..."
		MsgAlert(STR0120)
		lRet = .F.
	case ! Empty(cNSerie)
		for w1 = 1 to len(aCols)    // Serial ja utilizaca
			lDeletados := acols[w1][(len(aHeader)+1)]
			If !(lDeletados) .AND. (w1 <> n)
				If aCols[w1][nPosSerial] == cNSerie   // Deve validar com relacao aos outros campos
					// esta validacao sobre o mesmo campo causa erro pois o vesmo somente e atualizado apos o valid
					// "Numero de Serial já foi utilizada...em outro item deste mesmo Pedido..."
					MsgAlert(STR0121)
					lRet = .F.
				endif
			endif
		next w1
		
		// Se for Troca de Outra Loja
		If cProcName # "LJ010ATE"
			
			DbSelectArea("SBF")
			DbSetOrder(3)
			If DbSeek(xFilial()+cNSerie)
				// "Serial Pertence a outro Produto da Loja..."
				MsgAlert(STR0122)
				lRet = .F.
			endif
			
		Else	// Caso contrario
			
			DbSelectArea("SBF")
			DbSetOrder(3)
			// Serial esta Disponivel
			If DbSeek(xFilial()+cNSerie)
				do case
					case SBF->BF_PRODUTO  <> cProduto
						// "N£mero de s‚rie pertence a outro produto... Produto: "
						MsgAlert(STR0123+SBF->BF_PRODUTO)
					case SBF->BF_LOCAL    <> cLocal
						// "Rever Localizaçäo do Produto... Local: "
						MsgAlert(STR0124+SBF->BF_LOCAL)
					case SBF->BF_LOCALIZ  <> clocaliza
						// str0103 "Rever Localizaçäo do Produto... Localizaçäo: "
						MsgAlert(STR0125+SBF->BF_LOCALIZ)
					case SBF->BF_NUMLOTE  <> cNLote .AND. Rastro(cProduto, 'S')
						// str0104 "Rever Localizaçäo do Produto... Lote: "
						MsgAlert(STR0126+SBF->BF_NUMLOTE)
					case SBF->BF_LOTECTL  <> cLotectl
						// str0105 "Rever Localizaçäo do Produto... Sub-Lote: "
						MsgAlert(STR0127+SBF->BF_LOTECTL)
				endcase
			Else
				// str0106 "Näo existe este Numero de Serial disponivel p/ uso..."
				MsgAlert(STR0128)
				lRet = .F.
			endif
		EndIf
Endcase

Return (lRet)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDSenSupTEFºAutor  ³Vendas Clientes   º Data ³  27/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se solcita senha para cancelamento TEF, no meio da  º±±
±±º          ³impressao do comprovante TEF.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDSenSupTEF()
Local lSenhaSup := SuperGetMV("MV_LJCSETEF",,.F.)			// Defise se solcita senha para cancelar TEF
Local lRet		:= .T.										// Retorno da Funcao
Local cSenhaSup	:= Space(20)								// Senha digitada do supervisor
Local cBitMap	  := "LOGIN"								// Bitmap utilizado na caixa de dialogo
Local oDlgSenha												// Objeto de tela
Local oBmp1													// Objedo de imagem
Local cCaixaAtu	:= cUserName								// Caixa Atual
Local aArea		:= GetArea()								// Guarda a area
Local cCaixaSup	:= ""										// Caixa superior
Local cSenhaAnt	:= cSenha									// Senha do caixa atual 
Local lVersao10 := Left(GetVersao(.F.),3) == "P10"

If lSenhaSup
	
	LjWriteLog( LOG_TEF + SL1->L1_NUM + '.TXT', "Parametro MV_LJCSETEF esta habilitado. Usuario: " + cUserName )

	If lVersao10
		If aConfig()[4]
			cCaixaSup := PadR( cCaixaSup, 15, " " )
		EndIf
	Else      
		cCaixaSup := PadR( cCaixaSup, 15, " " )
	Endif
                                                                                                
	cTitle := STR0129 		// Autorizacao: Cancelamento TEF

	DEFINE DIALOG oDlgSenha TITLE cTitle FROM 20, 20 TO 225,310 PIXEL 

		@ 0, 0 BITMAP oBmp1 RESNAME cBitMap oF oDlgSenha SIZE 50,140 NOBORDER WHEN .F. PIXEL
		
		@ 05,55 SAY STR0130	PIXEL						                   // Caixa Atual
		@ 15,55 MSGET cCaixaAtu WHEN .F. PIXEL SIZE 80,08
		
		@ 30,55 SAY STR0131 PIXEL							               // Caixa Superior  
		
	    If lVersao10
			@ 40,55 MSGET oGetSup VAR cCaixaSup WHEN aConfig()[4] PIXEL SIZE 80,08
		Else
			@ 40,55 MSGET oGetSup VAR cCaixaSup WHEN .T. PIXEL SIZE 80,08		
		Endif
		
		@ 55,55 SAY STR0132 PIXEL                                          // Senha Superior
		@ 65,55 MSGET oGetSenha VAR cSenhaSup PASSWORD PIXEL SIZE 40,08 Valid FTVDSenhaSup( 	cSenhaSup, Nil, @cCaixaSup, Nil, ;
																							Nil		 , Nil, .T. ) .AND. FTVDConfSup( cCaixaSup, cCaixaAtu )
																							
		
		DEFINE SBUTTON FROM 85,75  TYPE 1 ACTION ( IIF( !lRet .OR. Empty(cSenhaSup), lRet := FTVDSenhaSup( 	cSenhaSup, Nil, @cCaixaSup, Nil, ;
																											Nil		 , Nil, .T. ), .T. ), ;
																											oDlgSenha:End() ) ENABLE OF oDlgSenha
		DEFINE SBUTTON FROM 85,105 TYPE 2 ACTION { || lRet := .F., oDlgSenha:End() } ENABLE OF oDlgSenha
	
	ACTIVATE MSDIALOG oDlgSenha CENTERED ON INIT ( IIf( Type( "lUsaLeitor" ) == "L" .AND. lUsaLeitor, LeitorFoco( nHdlLeitor, .T. ), NIL ) )

	cUserName := cCaixaAtu
	
Else
	LjWriteLog( LOG_TEF + SL1->L1_NUM + '.TXT', "Parametro MV_LJCSETEF NAO esta habilitado. Usuario: " + cUserName )
EndIf
RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDConfSup ºAutor³Vendas Clientes     º Data ³  30/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se o supperior informado eh o superior do caixa.  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ ExpC1 - Indica qual o caixa a ser pesquisado               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDConfSup( cCaixaSup, cCaixaAtu )
Local lRet 		:= .F.				// Retorno da funcao
Local aUsers    := AllUsers()		// Retorna todos os usuarios
Local nPos1		:= 0				// Posicao do array
Local nPos2 	:= 0				// Posicao da array

nPos1 := aScan(aUsers, { |X|  X[1,2] = cCaixaSup  } )
nPos2 := aScan(aUsers, { |X|  X[1,2] = cCaixaAtu  } )

If nPos1 > 0 .AND. nPos2 > 0
	If aUsers[nPos1, 1, 1] $ aUsers[nPos2, 1, 11] .OR. aUsers[nPos1, 1, 1] == "000000"
		If !Empty(LOG_TEF)
			LjWriteLog( LOG_TEF + SL1->L1_NUM + ".TXT", "Usuario: " + cCaixaAtu + " Cancelou a transacao TEF. Autorizado por: " + cCaixaSup)
		EndIf
		lRet := .T.
	EndIf
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDInfCGCºAutor  ³  Vendas Clientes   º Data ³  26/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tela para informar o CGC do cliente no momento da venda,de º±±
±±º          ³ acordo com as CATs 52 e 85 do estado de Sao Paulo.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ Nil                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpC1 - CGC do cliente                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDInfCGC(cCliente, cLojaCli,	lDadosInf)
Local cRet 		:= ""					// String de Retorno da funcao
Local aRetCli 	:= {}					// Codigo e Loja do cliente
DEFAULT lDadosInf	:= .F.
DEFAULT cCliente  := SuperGetMV("MV_CLIPAD")
DEFAULT cLojaCli  := SuperGetMV("MV_LOJAPAD")
aRetCli 	:= FTVDCliente(cCliente, cLojaCli)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O cliente tem que vir informado - Premissa³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aRetCli[1]) .AND. !Empty(aRetCli[2])
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for cliente padrao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Alltrim(aRetCli[1]) == Alltrim(SuperGetMV("MV_CLIPAD")) .AND. Alltrim(aRetCli[2]) == Alltrim(SuperGetMV("MV_LOJAPAD"))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa a tela para perguntar o CGC³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cNomeCli := SPACE(TamSX3("A1_NOME")[1])
		cEndCli  := SPACE(TamSX3("A1_ENDENT")[1])
		cRet := FTVDTelaCGC()
		lDadosInf	:= .T.
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso tenha cliente cadastrado, pega o CGC do cadastro³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SA1")
		DbSetOrder(1)
		If DbSeek( xFilial("SA1") + aRetCli[1] + aRetCli[2] )
			If !Empty(SA1->A1_CGC)
				cNomeCli := AllTrim(SA1->A1_NOME)
				cEndCli  := AllTrim(SA1->A1_ENDENT)
				cRet := Alltrim(SA1->A1_CGC)
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executa a tela para perguntar o CGC³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cNomeCli := SPACE(TamSX3("A1_NOME")[1])
				cEndCli  := SPACE(TamSX3("A1_ENDENT")[1])
				cRet := FTVDTelaCGC()
				lDadosInf	:= .T.
			EndIf
		EndIf
	EndIf
EndIf

Return (cRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDRetNomeCºAutor  ³  Vendas Clientes º Data ³  26/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza o retorno do nome do cliente onde a mesma é        º±±
±±º          ³ alimentada em uma variavel estatica.                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ Nil                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpC1 - Nome do Cliente                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FRONTLOJA                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDRetNomeC()
Return( cNomeCli )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDRetEndCliº Autor³  Vendas Clientes º Data ³  17/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza o retorno do endereco do cliente onde a mesma é    º±±
±±º          ³ alimentada em uma variavel estatica.                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ Nil                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpC1 - Endereco do Cliente                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FRONTLOJA                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDRetEndCli()
Return( cEndCli )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxDTelaCGºAutor  ³  Vendas Clientes   º Data ³  26/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Apresenta tela para digitar CGC do cliente                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ Nil                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpC1 - CGC do cliente                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDTelaCGC( cCgcCli, cNome, cEnd )
Local lCont	:= .F.						// Continua apos digitar CGC
Local oDlg								// Objeto da Tela
Local oCgc								// Objeto para digitar o CGC
Local oNome								// Objeto para digitar o Nome do Cliente
Local oEnd								// Objeto para digitar o Endereço do Cliente
Local oTPanel                           // Cria o Panel para digitacao dos dados
Local oFontText							// Fonte do texto

DEFAULT cCgcCli  := SPACE(TamSX3("A1_CGC")[1])
DEFAULT cNome    := SPACE(TamSX3("A1_NOME")[1])
DEFAULT cEnd     := SPACE(TamSX3("A1_ENDENT")[1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre tela para digitar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFontText NAME "Courier New" SIZE 09,20
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³"INFORME O CPF / CNPJ PARA IMPRESSÃO"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg TITLE STR0136 FROM 323,412 TO 520,738 PIXEL STYLE DS_MODALFRAME STATUS
	
	oTPanel := TPanel():New(0,0,"",oDlg,NIL,.T.,.F.,NIL,NIL,170,060,.T.,.F.)
	oTPanel:Align := CONTROL_ALIGN_ALLCLIENT
	
	//"Digite abaixo:"
	@ 003,007 SAY   STR0200            SIZE 050, 007 OF oTPanel PIXEL //"CPF/CNPJ"            
	@ 010,007 MSGET oCgc  VAR cCgcCli  SIZE 150,10 FONT oFontText OF oTPanel PIXEL
              
	If LjNfPafEcf(SM0->M0_CGC) 
		@ 023,007 SAY   STR0201            SIZE 050, 007 OF oTPanel PIXEL //"Cliente"
		@ 030,007 MSGET oNome VAR cNome    SIZE 150,10 FONT oFontText OF oTPanel PIXEL
		
		@ 043,007 SAY   STR0202            SIZE 050, 007 OF oTPanel PIXEL //"Endereco" 	
		@ 051,007 MSGET oEnd  VAR cEnd     SIZE 150,10 FONT oFontText OF oTPanel PIXEL
	EndIf
	
	DEFINE SBUTTON FROM 77, 104 TYPE 1 ENABLE OF oTPanel ACTION (lCont := .T. , IIf(FTVDValCGC(@cCgcCli),oDlg:End(),NIL)) 
	DEFINE SBUTTON FROM 77, 134 TYPE 2 ENABLE OF oTPanel ACTION (lCont := .F. , oDlg:End())

ACTIVATE MSDIALOG oDlg CENTERED

If lCont
	cCgcCli  := Alltrim(cCgcCli)
	cNomeCli := Alltrim(cNome)
	cEndCli  := Alltrim(cEnd)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso seja Venda Assistida, alimenta variavel de memoria³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("M->LQ_CGCCLI") <> "U"
		M->LQ_CGCCLI := cCgcCli
	EndIf
Else
	cCgcCli  := ""
	cNomeCli := ""
	cEndCli  := ""
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso seja Venda Assistida, alimenta variavel de memoria³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("M->LQ_CGCCLI") <> "U"
		M->LQ_CGCCLI := cCgcCli
	EndIf
EndIf 

Return( cCgcCli )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDValCGCºAutor  ³  Vendas Clientes   º Data ³  26/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o CGC digitado se existe.                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ ExpC1 - CGC do cliente                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpL1 - Retorno da funcao T ou F                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDValCGC(cCgc)
Local lRet 		:= .F.									// Retorno da funcao
Local cVerCgc 	:= cCgc									// CGC do cliente
Local cNumCNPJ  := Space(TamSX3("A1_CGC")[1]) 			//varivel para armazenar o retorno da funcao CGC

DEFAULT cCgc := ""

If !Empty(cVerCgc)         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retira caracteres que nao sao usados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerCgc := StrTran(cVerCgc,".","")
	cVerCgc := StrTran(cVerCgc,"-","")
	cVerCgc := StrTran(cVerCgc,"/","")
	cVerCgc := Alltrim(cVerCgc)
	
	If Len(cVerCgc) == 11 .OR. Len(cVerCgc) == 14
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valida se o CGC digitado eh valido³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If CGC(cVerCgc, @cNumCNPJ)
			lRet := .T.
			cCgc := cVerCgc
		EndIf
	Else
		MsgStop( STR0139 ) 		// "CPF/CNPJ inválido!"
		cCgc := Space(18)
	EndIf	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se estiver em branco, valida a insercao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := .T.
EndIf

Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDRETCLIºAutor  ³  Vendas Clientes   º Data ³  26/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Alimenta variaveis de Cliente e Loja, dependendo da interf.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ Nil                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpA1 - Array com [1] Codigo do Cliente - [2] Loja         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDCliente(cCliente, cLojaCli)
Local aRet 		:= {"",""}			// Array com o retorno do cliente e loja
Local aRetPE 	:= {}				// Retorno do ponto de entrada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Sendo Venda Assistida, alimenta as variaveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If		Alltrim(FunName()) $ "FATA701|FATA720"    
	aRet[1] := M->LQ_CLIENTE
	aRet[2] := M->LQ_LOJA
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Sendo Front Loja, verifica o posicionado do SL1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf 	AllTrim(FunName()) == "FRTA010"
	aRet[1] := SL1->L1_CLIENTE
	aRet[2] := SL1->L1_LOJA
ElseIf	AllTrim(FunName()) == "FRTA271"
	aRet[1] := cCliente
	aRet[2] := cLojaCli
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso exista customizacao utilizando alguma internace de Venda,³
	//³necessario que retorne o cliente e loja pelo Ponto de Entrada ³
	//³FTVDRETCLI.                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock( "FTVDRETCLI" )
		aRetPE := ExecBlock( "FTVDRETCLI",.F.,.F. )
		If ValType(aRetPE) == "A"
			If Len(aRetPE) == 2
				If ValType(aRet[1])== "C" .AND. ValType(aRet[2])== "C"
					aRet[1] := aRetPE[1]
					aRet[2] := aRetPE[2]
				EndIf
			EndIf
		EndIf
    EndIf
EndIf

Return aRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDInfoKit ³ Autor ³ Vendas Clientes     ³ Data ³ 26/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se o produto informado e' um KIT, em caso         ³±± 
±±³          ³ afirmativo, registras os itens atrelados ao KIT            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ X3_VALID                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL														  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDInfoKit(cCodProd) 
Local aItensKit  := {}										//Array com os produtos do kit (acessorios)
Local nPProd     := 0 										//Posicao do Codigo do produto                        
Local lExecuta	 := .F.										//Indica se sera' ou nao realizado o processamento		
Local xRet		 											//Retorno da funcao		
Local lParm		 := .F.										//Parametro a ser utilizado na funcao FTVDSB1SLK()
Local lMV_LOJKIT := SuperGetMV("MV_LOJKIT", ,.F.)			//Para,etro que indica se ira' utilizar ou nao o Kit de produtos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializando as variaveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
xRet    := .T.
nPProd  := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LR_PRODUTO"})	//Posicao do Codigo do produto                        
lParm   := .F. 
If "LR_PRODUTO" $ ReadVar()
	cProduto := &(ReadVar())
Else
	cProduto := aCols[n][nPosProd]
Endif

If lMV_LOJKIT
	lExecuta := FTVDSB1SLK( @cProduto, NIL, lParm )
	If lExecuta
		DbSelectArea("SUG")
		DbSetOrder(2)
		If DbSeek(xFilial("SUG")+cProduto)
			If nModulo == 23
				Aadd(xRet,{	cProduto,;			//Codigo do Acessorio
							1})					//Quantidade
			Endif
			DbSelectArea("SU1")
			DbSetOrder(1)
			If DbSeek(xFilial("SU1")+SUG->UG_CODACE)  	
				While !Eof() .AND. U1_FILIAL == xFilial("SU1") .AND. U1_CODACE == SUG->UG_CODACE
					Aadd(aItensKit,{	SU1->U1_ACESSOR,;			//Codigo do Acessorio
										SU1->U1_QTD})				//Quantidade
					If nModulo == 23
						Aadd(xRet,{	SU1->U1_ACESSOR,;			//Codigo do Acessorio
									SU1->U1_QTD})				//Quantidade
					Endif
					SU1->(DbSkip())
				End
			Endif	
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para a Venda Assistida, atualiza o aCols³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nModulo == 12
			If Len(aItensKit) > 0
				FTVDAtuAcols(aItensKit)	
			Endif
		Endif	
	Endif
Endif
Return (xRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDAtuAcols³ Autor ³ Vendas Clientes     ³ Data ³ 26/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Efetua as atualizacoes no aCols                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Funcao: FTVDInfoKit()                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL														  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDAtuAcols (aItensKit)
Local nLinha  		:= 0					// Utilizada como auxiliar no For
Local nColuna 		:= 0 					// Utilizada como auxiliar no For
Local nAtual  		:= 0					// Linha atual do aCols
Local cItem   		:= ""					// Contem o item que eh mostrado no aCols
Local nPItem  		:= aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LR_ITEM"}) 
Local nPProd  		:= aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LR_PRODUTO"}) 
Local nPQtd   		:= aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LR_QUANT"}) 
Local lProdOk 		:= .T.					// Flag que verifica se o item foi deletado	
Local lVAssConc	 	:= If( !lFiscal,.F.,SuperGetMV("MV_LJVACC",,.F.) )							// Indica se o cliente utiliza a Vda Assistida Concomitante

nAtual := Len( aCols )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega o conteudo o ultimo item (Valor)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cItem := aCols[nAtual][nPItem]

For nLinha := 1 to Len( aItensKit )
	DbSelectArea( "SB1" )
	DbSetOrder( 1 )
	If DbSeek( xFilial( "SB1" ) + aItensKit[nLinha][1] )
		If lProdOk 
			nAtual ++
    	
			AADD(aCols,Array( Len( aHeader ) + 1 ) )              
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³x3_titulo   1³
			//³x3_campo    2³
			//³x3_picture  3³
			//³x3_tamanho  4³
			//³x3_decimal  5³
			//³x3_valid    6³
			//³x3_usado    7³
			//³x3_tipo     8³
			//³x3_arquivo  9³
			//³x3_context 10³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³Inicializa as variaveis da aCols (tratamento para    ³
		    //³campos criados pelo usu rio)							³
		    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        For nColuna := 1 TO Len( aHeader )
	        
		       If aHeader[nColuna][8]		== "C"
	 	 	      aCols[nAtual][nColuna]	:= SPACE(aHeader[nColuna][4])
	
	 		   ElseIf aHeader[nColuna][8]	== "D" 
			      aCols[nAtual][nColuna]	:= dDataBase
	
			   ElseIf aHeader[nColuna][8]	== "M"
			      aCols[nAtual][nColuna]	:= ""
	
			   ElseIf aHeader[nColuna][8]	== "N"
			  	   aCols[nAtual][nColuna]	:= 0
	
			   Else
			      aCols[nAtual][nColuna]	:= .F.	  
			   Endif
			   
		  	Next nColuna
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza a variavel Item do aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cItem					:= Soma1( cItem )
			aCols[nAtual][nPItem]	:= cItem
        Endif
		
		aCols[nAtual][Len( aHeader )+1] := .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o aCols com o codigo do acessorio e a quantidade inicial para os calculos fiscais         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M->LR_PRODUTO			:= aItensKit[nLinha][1]
		aCols[nAtual][nPProd]	:= aItensKit[nLinha][1]

		M->LR_QUANT				:= aItensKit[nLinha][2]
		aCols[nAtual][nPQtd]	:= aItensKit[nLinha][2]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizar a variavel n, pois as funcoes fiscais usam ela como referencia                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		n := nAtual
        oGetVA:oBrowse:nAt := n
		
		// Executa funcao padrao para incluir ou alterar o produto
		If !FTVDProd( .T. )
			If ValType(lVAssConc)=="L" .AND. lVAssConc 
				aCols[nAtual][nPProd] := aItensKit[nLinha][1]
				aCols[nAtual][nPQtd]  := aItensKit[nLinha][2]
			Endif		 
			If FTVDValDel()
				lProdOk := .F.
				aCols[nAtual][Len( aHeader )+1]	:= .T.
			Endif
		Else
			lProdOk := .T.	
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizar a variavel n, pois a funcao FTVDProd() e' chamada automaticamente como sendo a ultima    ³
		//³validacao a ser realizada no produto digitado                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		n := nAtual
		oGetVA:oBrowse:nAt := n
		
	Endif
Next nLinha

Return( .T. )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDVldKIT³ Autor ³ Vendas Clientes       ³ Data ³ 26/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Valida se o produto digitado e' um KIT                      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Funcao: FTVDMontGD                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL														  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVldKIT()
Local cProduto := ""	//Codigo do produto
Local nPProd   := aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LR_PRODUTO"})	//Posicao do Codigo do produto                        
Local lRet     := .T.	//Retorno da funcao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializando as variaveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If "LR_PRODUTO" $ ReadVar()
	cProduto := &(ReadVar())
Else
	cProduto := aCols[n][nPosProd]
Endif

lRet := FTVDSB1SLK( @cProduto, NIL, .F. )

If lRet
	DbSelectArea("SUG")
	DbSetOrder(2)
	If DbSeek(xFilial("SUG")+cProduto)
		If Len(aCols) > n 
			MsgInfo(STR0138)//"O Produto informado é um Kit. Para incluir um Kit, inclua uma linha em branco e posteriormente informe o código do produto"
			lRet := .F.
		EndIf      
	Endif	
Endif

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDSelNCCºAutor  ³Venda Clientes      º Data ³  03/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se no determinado endereco possui diversas se'ries º±±
±±º          ³para montar uma tela de escolha, existindo apenas um        º±±
±±º          ³faz o preenchimento do campo se'rie automata'co.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 - Serie do produto                                   º±±
±±º          ³ ExpC2 - Armazem (Local) em que o produto foi vendido       º±±
±±º          ³ ExpC3 - Endereço selecionado		                          º±±
±±º          ³ ExpN4 - Produto Selecionado                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±  
±±ºRetorno   ³ Nulo                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDSelNCC(aNCCItens,cModCall,nVTotFrt,nNCCSel  ,;
					aPgtos	)
Local oNCCWindow									// Objetos de telas
Local oFntNCC										// Objetos de telas
Local oFntNCCL										// Objetos de telas
Local oNCCUsada										// Objeto da NCC Usada
Local oNCC											// Objeto da NCC
Local oOk       := LoadBitmap( GetResources(), "LBOK" )		// Objeto do botao OK
Local oNo       := LoadBitmap( GetResources(), "LBNO" )		// Objeto do botao cancela
Local nVlrParc	:= 0 								// Valor das parcelas
Local lLJ7038   := FindFunction("U_FTVD7038")			// Ponto de entrada para validar a tela de selecao de NCC

DEFAULT cModCall 	:= "LOJ"
DEFAULT aNCCItens 	:= {}
DEFAULT nVTotFrt 	:= 0 
DEFAULT nNCCSel  	:= 0    
DEFAULT aPgtos		:= {}

If cModCall == "FRT"
	nVlrTotal := nVTotFrt
Else
	nVlrTotal := FTVDT_Total(2)
EndIf

If Len(aNCCItens) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o valor das parcelas que ja foram informadas. Nao permite       ³
	//³ selecionar uma NCC que somando com as parcelas exceda o valor da venda   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrParc := 0
	If cPaisLoc == "BRA"
	   aEval( aPgtos, {|x| nVlrParc += x[2] } )
    Else 
    	aEval( aPgtos, {|x| nVlrParc += Round(xMoeda(x[2],x[_MOEDA],nMoedaCor,dDatabase,nDecimais+1,,nTxMoeda),nDecimais)})
    EndIf      		   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a tela para selecao das notas de credito                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oNCCWindow TITLE STR0141 FROM 10,15 TO 270,280 OF GetWndDEFAULT() PIXEL //"Créditos em aberto"

		DEFINE FONT oFntNCC  NAME "Ms Sans Serif" BOLD
		DEFINE FONT oFntNCCL NAME "Arial" SIZE 15,20 BOLD

		@ 90,02 TO 111,132 LABEL STR0142 OF oNCCWindow PIXEL //"Total selecionado"
		@ 98,30 SAY oNCCUsada VAR nNCCSel   SIZE 99,10 PIXEL OF oNCCWindow PICTURE PesqPict("SE1","E1_SALDO") RIGHT COLOR CLR_HRED Font oFntNCCL

        If cPaisLoc == "BRA"
		   @ 2,2 LISTBOX oNCC FIELDS HEADER "",STR0143,STR0144,STR0145 FIELDSIZES 14, 40, 30, 30 SIZE 130,83  PIXEL OF oNCCWindow //"Valor"###"Número"###"Emissão"
 		Else
		   @ 2,2 LISTBOX oNCC FIELDS HEADER "",STR0146,STR0143,STR0144,STR0147,STR0145 ;
		   FIELDSIZES 14, 40, 55, 30, 40, 25 SIZE 130,83  PIXEL OF oNCCWindow //"Vlr. Moeda Venda"###"Valor"###"Número"###"Valor Orig."###"Emissão"###"Moeda Orig."    			
		EndIf   
		
		oNCC:SetArray(aNCCItens)
		oNCC:bLDblClick := { || If((!aNCCItens[oNCC:nAt,1].AND.nVlrParc<=nVlrTotal).OR.aNCCItens[oNCC:nAt,1],(aNCCItens[oNCC:nAt,1] := ! aNCCItens[oNCC:nAt,1]),),;
								nNCCSel   := 0,;
								If(nVlrParc <= nVlrTotal, aEval(aNCCItens,{|x| nNCCSel   += If(x[1],x[2],0)}), MsgStop(STR0148)) ,; //"Essa NCC não poderá ser selecionada pois a somatória das parcelas já atingiu o valor da venda, verifique as parcelas de pagamento" 
								oNCCUsada:Refresh() }
        If cPaisLoc == "BRA"									
			oNCC:bLine := { || {If(aNCCItens[oNCC:nAt,1],oOk,oNo),;
								   Transform(aNCCItens[oNCC:nAt,2],PesqPict("SE1","E1_SALDO")),;
								   aNCCItens[oNCC:nAt,3],;
								   aNCCItens[oNCC:nAt,4]}}
   		Else
			oNCC:bLine := { || {If(aNCCItens[oNCC:nAt,1],oOk,oNo),;
								   Transform(aNCCItens[oNCC:nAt,2],PesqPict("SE1","E1_SALDO")),;
								   aNCCItens[oNCC:nAt,3],;
								   aNCCItens[oNCC:nAt,4],;
								   Transform(aNCCItens[oNCC:nAt,6],PesqPict("SE1","E1_SALDO")),;								               
					               aNccItens[ oNcc:nAt ][7]}}
   		EndIf								   

	DEFINE SBUTTON FROM 115,105 TYPE 1 ACTION oNCCWindow:End()ENABLE PIXEL OF oNCCWindow

	ACTIVATE DIALOG oNCCWindow CENTERED VALID If(lLJ7038,U_FTVD7038(),.T.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³tratamento para finalizacao da venda quando selecionado³
	//³a partir de um orcamento, para recuperar a negociação  ³
	//³que foi previamente definida                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cModCall == "LOJ"
		If nNCCSel   > 0 .AND. (nVlrParc + nNCCSel  ) <> nVlrTotal
			aPgtos := {}                                               
			
			aAdd( aPgtos, {Ctod(Space(8)),	 0,		Space(2),;
						   {},	     	   NIL,		If(cPaisLoc <> "BRA",nMoedaCor, Nil ),;
						   NIL,		If(SL4->(FieldPos("L4_FORMAID"))>0,"",Space(01)),Space(01),0 } )
			oPgtos:SetArray( aPgtos )
			oPgtos:Refresh()                      
		EndIf
		nNCCUsada := nNCCSel                              
	EndIf	
EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDTemGeraNOrc³ Autor³ Vendas Clientes     ³ Data ³ 24.01.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna se a funcao de geração de numero de orcamento e    ´±±
±±³          ³ diferenciada                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aExp1 = Array com os CNPJs autorizados.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGALOJA                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDTemGeraNOrc()

Local lRet     := .F.		//Variavel de Retorno na Funcao
Local cFuncX3  := ""

dbSelectArea("SX3") 
dbSetOrder(2)
If dbSeek("LQ_NUM")
   cFuncX3 := SX3->X3_RELACAO
EndIf

If !Empty(cFuncX3) .AND. "FTVDGNumOrc()" $ UPPER(cFuncX3)
	lRet := .T.
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDGNumOrc  ³ Autor ³ Vendas Clientes    ³ Data ³ 24.01.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o Numero do Orcamento para os Estados que tem      ´±±
±±³          ³ exigencia legal                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aExp1 = Array com os CNPJs autorizados.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGNumOrc()
Local cNumOrc	:= Space(TamSX3("L1_NUM")[1])			//Numero do Orcamento
Local lPegaOrc  := LJAnalisaLeg(37)[1]                //Se existe a legislacao para o Estado

If LjNfPafEcf(SM0->M0_CGC)           
   cNumOrc := GetSxENum("SL1","L1_NUM")
Else   
	If !lPegaOrc
	   cNumOrc := GetSxENum("SL1","L1_NUM")
	EndIf
EndIf

Return(cNumOrc)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |FTVDExcecao ³ Autor ³ Vendas Clientes     ³ Data ³ 16.12.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna array com as exececoes fiscais cadastradas para o  ´±±
±±³          ³ produto                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lCancel   - Indica se e uma devolucao                      ³±±
±±³          ³ cAliasTRB - Alias para busca de informacoes sobre a NF     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aExcecao = Array com as excecoes fiscais.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FTVDExcecao(lCancel, cAliasTRB)

Local aArea	   := GetArea()
Local aAreaSF7 := SF7->(GetArea())
Local aExcecao := {}
Local cGRTrib  := ""

DEFAULT lCancel   := .F.
DEFAULT cAliasTRB := "SD2"

// Estrutura do Array aExcecao
// [01] - Aliq. de ICMS Interna
// [02] - Aliq. de ICMS Externa
// [03] - Margem de Lucro Presumida
// [04] - Grupo de Tributacao
// [05] - "S"
// [06] - Aliq. de ICMS Destino
// [07] - Refere-se ao ISS "S/N"
// [08] - Valor do Solidario de Pauta
// [09] - Valor do IPI de Pauta
// [10] - Valor do PIS
// [11] - Valor Cofins
// [12] - Aliquota do PIS
// [13] - Aliquota do Cofins                           
// [14] - Reducao da base de calculo do ICMS 
// [15] - Reducao da base de calculo do IPI 
// [16] - Icms Pauta
// [17] - Aliquota de IPI
// [18] - Reducao da base de calculo do PIS
// [19] - Reducao da base de calculo da COFINS
// [20] - Pauta Produto "S/N"

cGrTrib := SB1->B1_GRTRIB

If ( !Empty(cGRTrib) )
	dbSelectArea("SF7")
	dbSetOrder(1)
	DbSeek(xFilial()+cGRTrib+SA1->A1_GRPTRIB)
	
	While ( !Eof() .AND.SF7->F7_FILIAL == xFilial("SF7") .AND.;
		SF7->F7_GRTRIB == cGRTrib .AND. ;
		SF7->F7_GRPCLI == SA1->A1_GRPTRIB )
		
		If !lCancel .AND. (cAliasTRB)->D2_TIPO == "D" .AND.;
			( SA1->A1_EST == SF7->F7_EST .OR. SF7->F7_EST == "**") .AND. ;
			( SA1->A1_TIPO == SF7->F7_TIPOCLI .OR. SF7->F7_TIPOCLI == "*")
			aadd(aExcecao,SF7->F7_ALIQINT)
			aadd(aExcecao,SF7->F7_ALIQEXT)
			aadd(aExcecao,SF7->F7_MARGEM)
			aadd(aExcecao,SF7->F7_GRTRIB)
			aadd(aExcecao,"S")
			aadd(aExcecao,SF7->F7_ALIQDST)
			aadd(aExcecao,SF7->F7_ISS)
			If cPaisLoc == "BRA"
				aadd(aExcecao,SF7->F7_VLR_ICM)
				aadd(aExcecao,SF7->F7_VLR_IPI)
				aadd(aExcecao,SF7->F7_VLR_PIS)
				aadd(aExcecao,SF7->F7_VLR_COF)				
				aadd(aExcecao,SF7->F7_ALIQPIS)
				aadd(aExcecao,SF7->F7_ALIQCOF)				
				aadd(aExcecao,SF7->F7_BASEICM)
				aadd(aExcecao,SF7->F7_BASEIPI)
				aadd(aExcecao,SF7->F7_VLRICMP)						
				aadd(aExcecao,SF7->F7_ALIQIPI)
				aadd(aExcecao,SF7->F7_REDPIS)
				aadd(aExcecao,SF7->F7_REDCOF)
				aadd(aExcecao,SF7->F7_ICMPAUT)
			Else
				aadd(aExcecao,0)
				aadd(aExcecao,0)
				aadd(aExcecao,0)
				aadd(aExcecao,0)
				aadd(aExcecao,0)
				aadd(aExcecao,0)
				aadd(aExcecao,0)
				aadd(aExcecao,0)
				aadd(aExcecao,0)
				aadd(aExcecao,0)
				aadd(aExcecao,0)
				aadd(aExcecao,0)
				aadd(aExcecao,0)					
	   		EndIf
		Else
			If (cAliasTRB)->D2_TIPO != "D" .And.;
				( SA1->A1_EST == SF7->F7_EST .OR. SF7->F7_EST == "**") .AND. ;
				( SA1->A1_TIPO == SF7->F7_TIPOCLI .OR. SF7->F7_TIPOCLI == "*")
				aadd(aExcecao,SF7->F7_ALIQINT)
				aadd(aExcecao,SF7->F7_ALIQEXT)
				aadd(aExcecao,SF7->F7_MARGEM)
				aadd(aExcecao,SF7->F7_GRTRIB)
				aadd(aExcecao,"S")
				aadd(aExcecao,SF7->F7_ALIQDST)
				aadd(aExcecao,SF7->F7_ISS)
				If cPaisLoc == "BRA"
					aadd(aExcecao,SF7->F7_VLR_ICM)
					aadd(aExcecao,SF7->F7_VLR_IPI)
					aadd(aExcecao,SF7->F7_VLR_PIS)
					aadd(aExcecao,SF7->F7_VLR_COF)				
					aadd(aExcecao,SF7->F7_ALIQPIS)
					aadd(aExcecao,SF7->F7_ALIQCOF)				
					aadd(aExcecao,SF7->F7_BASEICM)
					aadd(aExcecao,SF7->F7_BASEIPI)
					aadd(aExcecao,SF7->F7_VLRICMP)						
					aadd(aExcecao,SF7->F7_ALIQIPI)
					aadd(aExcecao,SF7->F7_REDPIS)
					aadd(aExcecao,SF7->F7_REDCOF)
					aadd(aExcecao,SF7->F7_ICMPAUT)						
		   		Else
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)
					aadd(aExcecao,0)						
					aadd(aExcecao,0)
				EndIf
				Exit
			EndIf
		EndIf
		dbSelectArea("SF7")
		dbSkip()
	End
EndIf

RestArea(aAreaSF7)
RestArea(aArea)

Return(aExcecao)
  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |FTVDPesqDesc³ Autor ³ Vendas Clientes     ³ Data ³ 29.01.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa o valor do desconto proporcional rateado aos itens´±±
±±³          ³ quando aplicado desconto no total                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ nDesc = Valor do desconto proporcional rateado no item.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FTVDPesqDesc(cAlias2)

Local nDesc := 0

dbSelectArea("SL2")
dbSetOrder(3)
dbSeek(xFilial()+(cAlias2)->D2_SERIE+(cAlias2)->D2_DOC+(cAlias2)->D2_COD)

While !EOF()
	If (cAlias2)->D2_ITEMPV == SL2->L2_ITEM
		nDesc := SL2->L2_DESCPRO
		Exit
	EndIF
	dbSkip()
End

Return(nDesc)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | FTVDPosSA1 ³ Autor ³ Vendas Clientes     ³ Data ³ 03.02.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Reposiciona a tabela SA1 de acordo com os dados em memoria.³±±
±±³          ³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. se conseguiu reposicionar.							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FTVDPosSA1()

Local lRet := .F.

lRet := SA1->(dbSeek(M->A1_FILIAL+M->A1_COD+M->A1_LOJA))

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | FTVDMenFis ³ Autor ³ Vendas Clientes     ³ Data ³ 23/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza a montagem do Menu Fical, conforme solicitação do  ³±±
±±³          ³ requisito VII do PAF-ECF.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. se conseguiu reposicionar.							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION FTVDMenFis(lFrontMenu)

Local oDlg
Local oTPane1
Local oTPane2
Local oOpcao                       // Objeto para as Opções Disponiveis para o Usuário
Local lConfirma
Local cOpcao    := SPACE(02)       // Opção a ser selecionada pelo usuário
Local dDataIni  := CTOD("")        // Data Inicial da Memoria Fiscal
Local dDataFim  := CTOD("")        // Data Final da Memoria Fiscal
Local cContIni  := SPACE(04)       // Contador Inicial da Memoria Fiscal
Local cContFim  := SPACE(04)       // Contador Final da Memoria Fiscal
Local cPDV      := SPACE(04)       // Numero do PDV 
Local lArqTxt	:= .F.             // Indica se sera gerado arquivo texto
Local cTipo 	:= ""				// indica o filtro por data ou COO
Local lRet		:= .F.
Local cPortaMenu:= ""
Local cPath		:= ""
Local cFile		:= ""    
Local aFile     := {}
Local nCont     := 1

Default lFrontMenu := .F.

If !(lFrontMenu) .AND. FTVDProfile(3)

	LjMsgRun( STR0155,, { || lRet := FTVDMenAbrECF(@cPortaMenu) } ) //"Aguarde. Abrindo a Impressora Fiscal..."

	If !(lRet)
		Return NIL
	EndIf

EndIf

	DEFINE MSDIALOG oDlg TITLE STR0156 FROM 0,0 TO 230,255 PIXEL //"Menu Fiscal"
	
	oTPane1 := TPanel():New(0,0,"",oDlg,NIL,.T.,.F.,NIL,NIL,170,070,.T.,.F.)
	oTPane1:Align := CONTROL_ALIGN_ALLCLIENT
	
	oTPane2 := TPanel():New(0,0,"",oDlg,NIL,.T.,.F.,NIL,NIL,170,020,.T.,.F.)
	oTPane2:Align := CONTROL_ALIGN_BOTTOM
	
	@ 002,004 SAY   STR0157    SIZE 100, 008 OF oTPane1 PIXEL //"01 - LX"                   
	@ 010,004 SAY   STR0158    SIZE 100, 008 OF oTPane1 PIXEL //"02 - LMFC"             
	@ 018,004 SAY   STR0159    SIZE 100, 008 OF oTPane1 PIXEL //"03 - LMFS"   
	@ 026,004 SAY   STR0160    SIZE 100, 008 OF oTPane1 PIXEL //"04 - Espelho MFD"        
	@ 034,004 SAY   STR0161    SIZE 100, 008 OF oTPane1 PIXEL //"05 - Arq. MFD"            
	@ 042,004 SAY   STR0162    SIZE 100, 008 OF oTPane1 PIXEL //"06 - Tab. Prod."          
	@ 050,004 SAY   STR0163    SIZE 100, 008 OF oTPane1 PIXEL //"07 - Estoque"                 
	@ 058,004 SAY   STR0164    SIZE 100, 008 OF oTPane1 PIXEL //"08 - Movimento por ECF"      
	@ 066,004 SAY   STR0165    SIZE 100, 008 OF oTPane1 PIXEL //"09 - Meios de Pagtos."        
	@ 074,004 SAY   STR0166    SIZE 100, 008 OF oTPane1 PIXEL //"10 - DAV Emitidos"
	@ 082,004 SAY   STR0167    SIZE 100, 008 OF oTPane1 PIXEL //"11 - Identificação do PAF-ECF"
	
	@ 004,004 SAY   STR0168                        SIZE 050, 008 OF oTPane2 PIXEL //"Opcao:"
	@ 002,024 MSGET oOpcao VAR cOpcao PICTURE "99" SIZE 040, 010 OF oTPane2 PIXEL VALID VAL( cOpcao ) >= 1 .AND. VAL( cOpcao ) <= 16
	
	DEFINE 	SBUTTON   oBtnOk     ;
            FROM      003, 072   ;
            TYPE      1          ;
            ENABLE OF oTPane2    ;
            ACTION    ( lConfirma := .T., oDlg:End() )
	
	DEFINE 	SBUTTON   oBtnCancel ;
            FROM      003, 100   ;
            TYPE      2          ;
            ENABLE OF oTPane2    ;
            ACTION    ( lConfirma := .F., oDlg:End() )
	
	ACTIVATE MSDIALOG oDlg CENTERED
		
	If lConfirma
		
		cOpcao := STRZERO( VAL( cOpcao ), 2 )
		Do Case
			Case cOpcao == "01"  // LX
				FR271CPrintLeitX()
				
			Case cOpcao == "02"  // LMFC
			
				If FTVDTelMenFis( STR0169, cOpcao, @dDataIni, @dDataFim, @cContIni, @cContFim,,@lArqTxt ) //"Memoria Fiscal Completa"
				    
					If lArqTxt
						LjMsgRun( STR0170,, { || lRet := IFMemFisc(nHdlECF, DTOC(dDataIni), DTOC(dDataFim), cContIni, cContFim, 'AC') } ) //"Gerando Arquivo..."
						FTVDGerPath( @cPath ) 
						FTVDSignPaf(cPath + "LMFC.TXT")
					Else
						IFMemFisc( nHdlECF, DTOC(dDataIni), DTOC(dDataFim), cContIni, cContFim, 'IC')
					EndIf	

				EndIf
				
			Case cOpcao == "03"  // LMFS
			
				If FTVDTelMenFis( STR0171, cOpcao, @dDataIni, @dDataFim, @cContIni, @cContFim,,@lArqTxt ) //"Memoria Fiscal Simplificada"

					If lArqTxt
    			   		LjMsgRun( STR0170,, { || lRet := IFMemFisc(nHdlECF, DTOC(dDataIni), DTOC(dDataFim), cContIni, cContFim, 'AS') } ) //"Gerando Arquivo"
						FTVDGerPath( @cPath ) 
						FTVDSignPaf(cPath + "LMFS.TXT")
    			   	Else	
						IFMemFisc( nHdlECF, DTOC(dDataIni), DTOC(dDataFim), cContIni, cContFim, 'IS')    				
					EndIf
					
				EndIf
			
			Case cOpcao == "04"  // Espelho MFD
				
				If FTVDTelMenFis( STR0172, cOpcao, @dDataIni, @dDataFim, @cContIni, @cContFim ) //"Memoria Fita Detalhe"
					If DTOC(dDataIni) <> "  /  /  " .AND. DTOC(dDataFim) <> "  /  /  "
						cTipo := "1"
					Else
						cTipo := "2"
					EndIf

					LjMsgRun( STR0170,, { || lRet := IFDownMFD( nHdlECF, cTipo, If(cTipo == "1",DTOC(dDataIni),cContIni), If(cTipo == "1",DTOC(dDataFim),cContFim)) } ) //"Gerando Arquivo"

					FTVDGerPath( @cPath ) 
					FTVDSignPaf(cPath + "DOWNLOAD.TXT")

				EndIf
			
			Case cOpcao == "05"  // Arq. MFD
				If FTVDTelMenFis( STR0173, cOpcao, @dDataIni, @dDataFim, @cContIni, @cContFim ) //"Arquivo MFD"
					If DTOC(dDataIni) <> "  /  /  " .AND. DTOC(dDataFim) <> "  /  /  "
						cTipo := "1"
					Else
						cTipo := "2"
					EndIf

					LjMsgRun( STR0170,, { || lRet := IFGerRegTipoE( nHdlECF, cTipo, If(cTipo == "1",DTOC(dDataIni),cContIni), If(cTipo == "1",DTOC(dDataFim),cContFim)) } ) //"Gerando Arquivo"

					FTVDGerPath( @cPath ) 
					aFile := Directory(cPath + "ARQ MFD\" + "*.*")
					For nCont:= 1 To Len(aFile)
						FTVDSignPaf(cPath + "ARQ MFD\" + aFile[nCont][F_NAME]) //Se alterado o nome do arquivo tera que ser alterado na Sigaloja.Dll
					Next nCont

				EndIf
			Case cOpcao == "06"  // Tab. Prod.
				FTVDImpTabProd()
							
			Case cOpcao == "07"  // Estoque
				FTVDImpEst()
							
			Case cOpcao == "08"  // Mov por ECF
			
				If FTVDTelMenFis( STR0174, cOpcao, @dDataIni, @dDataFim, /* Nil */, /* Nil */, @cPDV ) //"Movimento por ECF"
					FTVDImpECF( dDataIni, dDataFim, cPDV, .F. )
				EndIf
			
			Case cOpcao == "09"   // Meios de Pagtos.
			
				If FTVDTelMenFis( STR0175, cOpcao, @dDataIni, @dDataFim ) //"Meios de Pagamento"
					FTVDMeiPgto( @dDataIni, @dDataFim )
				EndIf
				
			Case cOpcao == "10"   // DAV Emitidos
				If !SuperGetMv("MV_LJPRVEN",,.T.)
					If FTVDTelMenFis( STR0176, cOpcao, @dDataIni, @dDataFim, /*cContIni*/, /*cContFim*/, /*cPDV*/, @lArqTxt  ) //"DAV Emitidos"
						FTVDavEmt(@dDataIni, @dDataFim, @lArqTxt, @cFile)
	
						If lArqTxt
							FTVDGerPath( @cPath )   
							FTVDSignPaf(cPath + cFile)
	                    EndIf
					EndIf
				Else 
					MsgAlert(STR0227) // "Opção indisponivel para Pr- Venda"
				EndIf
			Case cOpcao == "11"   // Identificação do PAF-ECF
				FTVDImpIdPE()
			
		EndCase
		
	EndIf
						
	If !(lFrontMenu) .AND. FTVDProfile(3) .AND. nHdlECF >= 0
		IFFechar( nHdlECF, cPortaMenu )
	EndIf
Return( Nil )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |FTVDMenAbrECF³ Autor ³ Vendas Clientes     ³ Data ³ 25/06/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Abre comunicao com a impressora qdo o menu fiscal for      ³±±
±±³          ³ executado pelo menu do protheus.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. se conseguiu reposicionar.							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDMenAbrECF(cPortaMenu)

Local nRet		:= 0				
Local cImpMenu	:= ""

If Empty(cEstacao)
	Help(" ",1,"NOESTACAO")
	cEstacao := "001"
EndIf
DbSelectArea("SLG")
If !DbSeek(xFilial("SLG")+cEstacao)
	Help(" ",1,"NOESTACAO")
	Return .F.
EndIf

cImpMenu	:= FTVDGetStation("IMPFISC")
cPortaMenu	:= FTVDGetStation("PORTIF")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abertura da Impressora Fiscal ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nHdlECF := IFAbrir(cImpMenu, cPortaMenu)
If nHdlECF == -1
	// "Erro ao conectar com a Impressora Fiscal " ### " na porta ", "Atenção"
	MsgStop(STR0177 + AllTrim(cImpMenu) + STR0178 +cPortaMenu+".", STR0179) 
	Return(.F.)
EndIf

nRet := IFAbrECF(nHdlECF)
If nRet <> 0
	// "Não consegui abrir o ECF. É possível que esteja desligado. Erro: " ###, "Atenção"
	MsgStop(STR0180 +Str(nRet,2,0), STR0179) 

	If nHdlECF >= 0
		IFFechar( nHdlECF, cPortaMenu )
	EndIf

	Return(.F.)

EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |FTVDTelMenFis³ Autor ³ Vendas Clientes    ³ Data ³ 14/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza a montagem da tela para que possa ser solicitado os³±±
±±³          ³ dados para o usuário.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. Se for precionado o botao de Ok.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION FTVDTelMenFis(	cTitulo	, cOpcao	, dDataIni	, dDataFim	,;
						cContIni, cContFim	, cPDV		, lArqTxt	)

Local oDlg
Local oDataIni                     // Objeto para a Data Inicial
Local oDataFim                     // Objeto para a Data Final
Local oContIni                     // Objeto para o Contador Inicial
Local oContFim                     // Objeto para o Contador Final
Local oPDV                         // Objeto para o PDV
Local oChkBox					   // Objeto para o Checkbox
Local oWS						   // Objeto do WebService
Local lRetValue
Local cWsServer					   // Server do WS configurado 
Local lRet						   // Retorno no WS

DEFAULT dDataIni := CTOD("")        // Data Inicial da Memoria Fiscal
DEFAULT dDataFim := CTOD("")        // Data Final da Memoria Fiscal
DEFAULT cContIni := SPACE(04)       // Contador Inicial da Memoria Fiscal
DEFAULT cContFim := SPACE(04)       // Contador Final da Memoria Fiscal
DEFAULT cPDV     := SPACE(04)       // Numero do PDV
DEFAULT lArqTxt	 := .F.             // Indica se gera arquivo texto

	DEFINE MSDIALOG oDlg FROM  15,6 TO 260,300 TITLE cTitulo PIXEL
	
	@ 013,008 SAY   STR0181			   			SIZE 035, 007 OF oDlg PIXEL //"Periodo De"
	@ 011,050 MSGET oDataIni VAR dDataIni       PICTURE "@E 99/99/99" SIZE 050, 10 OF oDlg PIXEL
	
	@ 033,008 SAY   STR0182			    		SIZE 035, 007 OF oDlg PIXEL //"Periodo Ate"
	@ 031,050 MSGET oDataFim VAR dDataFim       PICTURE "@E 99/99/99" SIZE 050, 10 OF oDlg PIXEL
	
	Do Case
		Case cOpcao == "02" .Or. cOpcao == "03"
			
			@ 053,008 SAY   STR0183		       			SIZE 035, 007 OF oDlg PIXEL //"Contador Ini"
			@ 051,050 MSGET oContIni VAR cContIni       PICTURE "@K 9999" SIZE 050, 10 OF oDlg PIXEL
			
			@ 073,008 SAY   STR0184		  				SIZE 035, 007 OF oDlg PIXEL //"Contador Final"
			@ 071,050 MSGET oContFim VAR cContFim       PICTURE "@K 9999" SIZE 050, 10 OF oDlg PIXEL
			
			@ 093,008 CheckBox oChkBox Var lArqTxt Prompt STR0187 Size 105,008 PIXEL OF oDlg //"Saida em disco"
			
		Case cOpcao == "04" .Or. cOpcao == "05"
			
			@ 053,008 SAY   STR0185		          		SIZE 035, 007 OF oDlg PIXEL //"COO Ini"
			@ 051,050 MSGET oContIni VAR cContIni       PICTURE "@K 9999" SIZE 050, 10 OF oDlg PIXEL
			
			@ 073,008 SAY   STR0186		            	SIZE 035, 007 OF oDlg PIXEL //"COO Final"
			@ 071,050 MSGET oContFim VAR cContFim       PICTURE "@K 9999" SIZE 050, 10 OF oDlg PIXEL
			
		Case cOpcao == "08"
			
			oWS 		:= WsFrtPafEcf():New()
			cWSServer	:= AllTrim(FTVDGetStation("WSSRV"))

			//Ajusta o caminho do servico
			oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Executa o web service³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			LJMsgRun(STR0154,,{||lRet := oWs:LstPdvs()}) //"Executando consulta na retaguarda"

			If !lRet 
				MsgStop(STR0193) //"Erro na execução do WebService"
				oWs := Nil  
				Return Nil
			EndIf
			
			@ 053,008 SAY   STR0189		           		  SIZE 035, 007 OF oDlg PIXEL //"PDV"
			//@ 051,050 MSGET oPDV     VAR cPDV           PICTURE "@E 9999" SIZE 050, 10 OF oDlg PIXEL
			@ 051,050 COMBOBOX oPDV VAR cPDV ITEMS oWS:oWsLstPdvsResult:cString  SIZE 50,10 OF oDlg PIXEL
			

		Case cOpcao == "10"
			
			@ 053,008 CheckBox oChkBox Var lArqTxt Prompt STR0188 Size 105,008 PIXEL OF oDlg //"Geração de arquivo texto"

	EndCase
				
	DEFINE 	SBUTTON   oBtnOk     ;
            FROM      100, 087   ;
            TYPE      1          ;
            ENABLE OF oDlg       ;
            ACTION    ( lRetValue := .T., oDlg:End() )
	
	DEFINE 	SBUTTON   oBtnCancel ;
            FROM      100, 115   ;
            TYPE      2          ;
            ENABLE OF oDlg       ;
            ACTION    ( lRetValue := .F., oDlg:End() )
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	If !lRetValue
		dDataIni := CTOD("")
		dDataFim := CTOD("")
		cContIni := SPACE(04)
		cContFim := SPACE(04)
		cPDV     := SPACE(04)
	EndIf    
	
Return( lRetValue )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | FTVDGerPath ³ Autor ³ Vendas Clientes     ³ Data ³ 09/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza o retorno do caminho onde serão gerados os arquivos³±±
±±³          ³ para o PAF-ECF.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION FTVDGerPath( cPath ) 

Local lRetValue := .T.

DEFAULT cPath := ""        // Define o Caminho onde sera gravados os arquivos do PAF-ECF

	// Monta o path do arquivo de acordo com o SIGALOJA.INI
	cPath := GetPvProfString("paf-ecf", "patharquivo", "C:\TOTVS PAF-ECF", GetClientDir() + "SIGALOJA.INI") 
	cPath := AllTrim(cPath)  
	
	If cPath == ""
		lRetValue := .F. 
	Else
	    If SubStr(cPath, Len(cPath), 1) <> "\"
	    	cPath += "\"
	    EndIf 
	EndIf

Return( lRetValue )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |FTVDGerFile  ³ Autor ³ Vendas Clientes     ³ Data ³ 09/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza a montagem do nome do arquivo que sera gerado para ³±±
±±³          ³ o PAF-ECF.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION FTVDGerFile( cTipo )

Local cPDV := ""           // Armazena o numero do PDV

DEFAULT cTipo := ""        // Define a posicao inicial na geração do nome do arquivo

IFPegPDV(nHdlECF, @cPDV)

Return( cTipo + Dtos( dDataBase ) + Right( cPDV, 2 ) + SM0->M0_CODIGO + SM0->M0_CODFIL + ".TXT" )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |FTVDImpTabProd³Autor ³ Vendas Clientes     ³ Data ³ 09/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza a Criação e a Gravação dos dados relacionados ao   ³±±
±±³          ³ tabela de Produtos e servicos para PAF-ECF.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                            							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDImpTabProd()

Local nHandle
Local nTotRecno := 0
Local cConteudo	:= ""                            // Variavel Para a Foracao da Linha.
Local cPath     := ""                            // Variavel contendo o Caminho para os arquivos do PAF-ECF
Local cFile		:= ""                            // Variavel contendo o Nome do Arquivo que sera gerado

	cFile := FTVDGerFile( "P" ) // TROCADO DE "T" PARA "P"

	If FTVDGerPath( @cPath )
	
		If ( nHandle := FCREATE( cPath + cFile, FC_NORMAL ) ) > 0
			
			cConteudo := "P1"
			cConteudo += PADR( SM0->M0_CGC, 14 ) 		// CNPJ
			cConteudo += PADR( SM0->M0_INSC, 14 )	 	// Incricao Estadual
			cConteudo += PADR( SM0->M0_INSCM, 14 ) 		// Incricao Municipal
			cConteudo += PADR( SM0->M0_NOMECOM, 50 ) 	// Razao Social
			
			cConteudo += CHR(13) + CHR(10)
			
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			
			DBSelectArea("SBI")                        
			SBI->( DBSetOrder(1) )
			SBI->( DBSeek( xFilial("SBI") ) )
			
			While SBI->( !Eof() ) .AND. SBI->BI_FILIAL == xFilial("SBI")
				
				cConteudo := "P2"
				cConteudo += PADR( SM0->M0_CGC, 14 ) // CNPJ	
				cConteudo += PADR( SBI->BI_COD, 14 )
				cConteudo += PADR( SBI->BI_DESC, 50 )
				cConteudo += PADR( SBI->BI_UM, 6 )
				cConteudo += PADR( SBI->BI_IAT, 1 )
				cConteudo += PADR( SBI->BI_IPPT, 1 )
		
				// Situacao tributaria
				cSitTrib := FTVDESitTrib( SBI->BI_COD )	
				cConteudo += PadL( cSitTrib , 1 ) // sit tributaria         
				
				// aliquota
				If SubStr(cSitTrib,1,1) == "T" .OR. SubStr(cSitTrib,1,1) == "S"
					cSitTrib := StrZero(Val(SubStr(cSitTrib,2,5)),5,2)
					cSitTrib := StrTran(cSitTrib,".")
					cSitTrib := StrTran(cSitTrib,",")		
					cConteudo += PadL(cSitTrib, 4 )       // aliquota
        		Else        
					cConteudo += "0000"       // aliquota                
                EndIf

		    	cPrv := StrZero(SBI->BI_PRV,13,2)
				cPrv := StrTran(cPrv,".")
				cPrv := StrTran(cPrv,",")		
				cConteudo += PadR( cPrv, 12 )						
				
				cConteudo += CHR(13) + CHR(10)
				nTotRecno++
				
				FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
				
				SBI->( DBSkip() )
				
			EndDo
			
			
			cConteudo := "P9"
			cConteudo += PADR( SM0->M0_CGC, 14 ) 	// CNPJ
			cConteudo += PADL( SM0->M0_INSC, 14 ) 	// Incricao Estadual
			cConteudo += ALLTRIM( StrZero(nTotRecno,6) ) // Total de Registros
		
			
			cConteudo += CHR(13) + CHR(10)
			
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			
			FCLOSE( nHandle )
		EndIf

		FTVDSignPaf(cPath + cFile)
EndIf

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |FTVDESitTrib³ Autor ³ Vendas Clientes     ³ Data ³ 29/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realizao o retorno da situação tributaria do produto.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                            							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDESitTrib( cProduto, cTipo )

LOCAL cRetValue := ""        // Contem a situação tributaria do produto

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SA1   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SA1->(DbSeek( xFilial("SA1") + SuperGetmv("MV_CLIPAD") + SuperGetmv("MV_LOJAPAD") ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SB1   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SBI->(DbSeek( xFilial("SBI") + cProduto ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SB0   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SB0->(DbSeek(xFilial("SB0")+SB1->B1_COD))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SF4   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SF4->(DbSeek(xFilial("SF4")+SBI->BI_TS))
	
	If SF4->F4_ISS == "S" .AND. ( ( ( SA1->A1_RECISS == "1" .AND. SuperGetMv("MV_DESCISS",,.F.) ) .OR. ( SA1->A1_RECISS <> "1" ) ) )
		If SBI->BI_ALIQISS > 0
			cRetValue := "S" + AllTrim (Str( SBI->BI_ALIQISS,5,2 ))
		Else
			cRetValue := "S" + AllTrim (Str( SuperGetMv("MV_ALIQISS"),5,2 ))
		EndIf
	ElseIf SF4->F4_BASEICM > 0 .AND. SF4->F4_BASEICM < 100 // Com redução de Icms na Base de Cálculo do Imposto
		cRetValue := "T" + AllTrim( Str( SB0->B0_ALIQRED, 5, 2 ) )		
	ElseIf SF4->F4_LFICM == "I"								// Isento
		cRetValue := "I"
	ElseIf SF4->F4_LFICM == "N" .OR. SF4->F4_LFICM == "O"	// N„o sujeito a ICMS
		cRetValue := "N"
	Else													// Com ICMS
		cRetValue := "T" + AllTrim( Str( AliqIcms(	"N"	,"S",SA1->A1_TIPO,"I", NIL, .T.), 5, 2 ) )
	ENDIF
	
    If cTipo == "P"
    	cRetValue := SubStr(cRetValue,1,1)
    EndIf
    
Return( cRetValue )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | FTVDImpEst ³ Autor ³ Vendas Cliente      ³ Data ³ 26/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza a Criação e a Gravação dos dados relacionados ao   ³±±
±±³          ³ Estoque para PAF-ECF.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                             							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDImpEst()

Local nHandle
Local nTotRecno := 0
Local cConteudo                                  // Variavel Para a Foracao da Linha.
Local cPath                                      // Variavel contendo o Caminho para os arquivos do PAF-ECF
Local cFile                                      // Variavel contendo o Nome do Arquivo que sera gerado
                              
	cFile := FTVDGerFile( "E" )

	If FTVDGerPath( @cPath )
	
		If ( nHandle := FCREATE( cPath + cFile, FC_NORMAL ) ) > 0
			
			cConteudo := "E1"

			cConteudo += PADR( SM0->M0_CGC, 14 ) 		// CNPJ
			cConteudo += PADR( SM0->M0_INSC, 14 )	 	// Incricao Estadual
			cConteudo += PADR( SM0->M0_INSCM, 14 ) 		// Incricao Municipal
			cConteudo += PADR( SM0->M0_NOMECOM, 50 ) 	// Razao Social

			cConteudo += CHR(13) + CHR(10)
			
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			
			DBSelectArea("SBI")
			SBI->( DBSetOrder(1) )
			SBI->( DBSeek( xFilial("SBI") ) )
			
			WHILE SBI->( !EOF() ) .AND. SBI->BI_FILIAL == xFilial("SBI")
				
				cConteudo := "E2"
				cConteudo += PADR( SM0->M0_CGC, 14 ) // CNPJ	
				cConteudo += PADR( SBI->BI_COD, 14 )
				cConteudo += PADR( SBI->BI_DESC, 50 )
				cConteudo += PADR( SBI->BI_UM, 6 )
				
				// Calcula estoque
				DBSelectArea("SB2")
				DBSetOrder(1)
				If DBSeek( xFilial("SB2") + SBI->BI_COD)
		    		cQATU 	:= StrZero(SB2->B2_QATU,10,2)
				Else
					cQATU	:= "0"
					cQATU 	:= StrZero(Val(cQATU),10,2)
				EndIf
				cQATU 	:= StrTran(cQATU,".")
				cQATU 	:= StrTran(cQATU,",")		
				cConteudo += PadR( cQATU, 9 )						
				
				// Data dp Estoque
				cConteudo += PadR( DTOS(dDataBase), 8 )						
				
				// Linha de baixo				
				cConteudo += CHR(13) + CHR(10)
				
				// soma uma registro 
				nTotRecno++
				
				FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
				
				SBI->( DBSkip() )
				
			ENDDO
			
			cConteudo := "E9"
			cConteudo += PADR( SM0->M0_CGC, 14 ) 	// CNPJ
			cConteudo += PADL( SM0->M0_INSC, 14 ) 	// Incricao Estadual
			cConteudo += ALLTRIM( StrZero(nTotRecno,6) ) // Total de Registros
			
			cConteudo += CHR(13) + CHR(10)
			
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			
			FCLOSE( nHandle )
		ENDIf

		FTVDSignPaf(cPath + cFile)

	ENDIf
				
Return( Nil )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | FTVDImpECF ³ Autor ³ Vendas Clientes     ³ Data ³ 27/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza a Criação e a Gravação dos dados relacionados ao   ³±±
±±³          ³ Movimento por ECF para o PAF-ECF.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                           							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDImpECF( dDataIni, dDataFim, cPDV, lReducao )


Local lRet		:= .F.
Local nHandle
Local nX		:= 0   
Local nY        := 0  
Local cPath                        	        // Variavel contendo o Caminho para os arquivos do PAF-ECF
Local cFile                             	// Variavel contendo o Nome do Arquivo que sera gerado
Local cConteudo	:= ""
Local cSeriePDV	:= ""
Local cVersao	:= ""			        	// Versao corrente do sistema
Local cWSServer	:= AllTrim(FTVDGetStation("WSSRV"))
Local cDataAtu	:= Dtos(dDataBase) 
Local cECF		:= FTVDGetStation("IMPFISC")
Local cCodECF	:= ""                      //***Codigo Nacional de Identificação de ECF 
Local cMarca    := ""
Local cModelo   := ""
Local aRetWs	:= {}  
Local oWS		:= Nil 
Local cMfAdic   := ""              // Letra indicativa de MF adicional 
Local cTipoEcf  := ""              // Tipo de ECF 
Local cVerSB    := ""              // Versão atual do Software Basico do ECF gravada na MF 
Local cDtInsSB  := ""              // Data de instalacao da versao atual do Software Basico do ECF
Local cHrInsSB  := ""              // Horario de instalacao da versao atual do Software Basico do ECF
Local nUsuEcf   := 0               // N de ordem do usuario do ECF relativo respectiva Reducao Z
Local cRet      := ""
Local aAux      := {}   
Local aArea     := {}  
local oRetSFI   := Nil             //Objeto que contem o retorno dos dados da SFI Local
Local aRetImps  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Recupera marca e modelo do ECF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := At(" ",cECF)
cMarca := SubStr(cECF,1,nX-1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera o nome da versao, substituindo a letra 'P' pela palavra ³
//³'Protheus '. Ex: 'P10' -> 'Protheus 10'                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cVersao := StrTran(GetVersao(.F.),"P",STR0218) //"Protheus "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Recupera a serie do PDV³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//***Pegar do SLG
//***gerar um arquivo por data
//***Lista no combo os PDV's disponiveis
If IFPegSerie(nHdlECF, @cSeriePDV) <> 0  
	MsgStop(STR0177) //"Erro ao conectar com a Impressora Fiscal "
	Return .F.
EndIf

cSeriePDV := AllTrim(cSeriePDV) // 14 (quatorze) ultimos dígitos do numero de fabricação do ECF

DBSelectArea("SFI")
SFI->(DbSetOrder(1)) //FI_FILIAL+DTOS(FI_DTMOVTO)+FI_PDV+FI_NUMREDZ
SFI->(DbSeek(xFilial("SFI") + DTOS(dDataIni),.T.))

cPDV	:= AllTrim(cPDV)

LJMsgRun(STR0190,,{||lRet := FTVDBuscaDados(@cMfAdic, @cTipoEcf, @cModelo, @cVerSB, @cDtInsSB, @cHrInsSB, @cCodECF, @nUsuEcf )}) //"Executando consulta"         
If !lRet 
	Return .F.
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera Arquivo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFile	:= PadR(cCodECF  , 6, "0")
cFile	+= PadL(Right(cSeriePDV,14) , 14, "_")  
If lReducao
	cRet    := Dtos( dDataIni )
	cFile	+= SubStr(cRet,7,2)+SubStr(cRet,5,2)+SubStr(cRet,1,4)
Else
	cFile	+= SubStr(cDataAtu,7,2)+SubStr(cDataAtu,5,2)+SubStr(cDataAtu,1,4)
EndIf
cFile	+= ".TXT"

//Pega Path e verifica se o Arquivo ja existe
If !FTVDGerPath( @cPath )
	Return Nil
EndIf

nHandle := FCREATE( cPath + cFile, FC_NORMAL )

If nHandle <= 0
	MsgStop(STR0191 + cFile) //"Erro ao criar o arquivo "
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO TIPO R01 - IDENTIFICACAO DO ECF,³
//³DO USUARIO, DO PAF-ECF E DA EMPRESA      ³
//³DESENVOLVEDORA E DADOS DO ARQUIVO        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cConteudo := "R01"
cConteudo += PADR( cSeriePDV 			, 20 ) // Numero de fabricacao do ECF
cConteudo += PADR( cMfAdic				, 01 ) // Letra indicativa de MF adicional 
cConteudo += PADR( cTipoEcf				, 07 ) // Tipo de ECF
cConteudo += PADR( cMarca				, 20 ) // Marca do ECF
cConteudo += PADR( cModelo				, 20 ) // Modelo do ECF
cConteudo += PADR( cVerSB				, 10 ) // Versão atual do Software Basico do ECF gravada na MF
cConteudo += PADR( cDtInsSB 			, 08 ) // Data de instalacao da versao atual do Software Basico do ECF
cConteudo += PADR( cHrInsSB 			, 06 ) // Horario de instalacao da versao atual do Software Basico do ECF
cConteudo += StrZero(Val(cPDV)			, 03 ) // No. de ordem sequencial do ECF no estabelecimento usuario - Num do PDV
cConteudo += StrZero(Val(SM0->M0_CGC)	, 14 ) // CNPJ do estabelecimento usuario do ECF - Sigamat
cConteudo += PADR( SM0->M0_INSC			, 14 ) // Inscricao Estadual do estabelecimento usuario - Sigamat
cConteudo += StrZero(Val(_CNPJTOT)		, 14 ) // CNPJ da empresa desenvolvedora do PAF-ECF - Totvs
cConteudo += StrZero(Val(_INSCEST)		, 14 ) // Inscricao Estadual da empresa desenvolvedora do PAF-ECF, se houver - Totvs
cConteudo += StrZero(Val(_INSCMUN)		, 14 ) // Inscricao Municipal da empresa desenvolvedora do PAF-ECF, se houver - Totvs
cConteudo += PADR( _RAZSOC				, 40 ) // Denominacao da empresa desenvolvedora do PAF-ECF - Razao social
cConteudo += PADR( cVersao				, 40 ) // Nome Comercial do PAF-ECF - GetVersao
cConteudo += PADR( GetRpoRelease()		, 10 ) // Versão atual do PAF-ECF - GetRpoRelease
cConteudo += PADR( LjxMD5()				, 32 ) // Codigo MD5 do principal arquivo executavel do PAF-ECF - Lojxecf - Ljxmd5
cConteudo += PADR( DtoS(dDataIni)		, 08 ) // Data do inicio do periodo informado no arquivo
cConteudo += PADR( DtoS(dDataFim)		, 08 ) // Data do fim do periodo informado no arquivo
cConteudo += PADR( _VERPAFECF			, 04 ) // Versão da Especificacao de Requisitos do PAF-ECF

cConteudo += CHR(13) + CHR(10)

FWRITE( nHandle, cConteudo, LEN( cConteudo ) )

If lReducao

	oRetSFI := LJCRetSFI():New()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa consulta SFI base local³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJMsgRun(STR0190,,{||lRet := oRetSFI:BuscaDados(dDataIni, dDataFim, cPDV)}) //"Executando consulta"
	
	If (lRet == Nil) .OR. (!lRet)
		MsgStop(STR0192) //"Erro na execução da Consulta"
		Return .F.
	Else 
		aRetWs  := aClone(oRetSFI:aRedZRet)
		oRetSFI := Nil
	EndIf
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa a consulta no WebService³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWS := WsFrtPafEcf():New()
	
	//Ajusta o caminho do servico
	oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa o web service³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJMsgRun(STR0154,,{||lRet := oWs:LstRedZ(dDataIni, dDataFim, cPDV)}) //"Executando consulta na retaguarda"
	
	If (lRet == Nil) .OR. (!lRet)
		MsgStop(STR0193) //"Erro na execução do WebService"
		FCLOSE( nHandle )
		Return .F.
	Else
		aRetWs := aClone(oWs:oWsLstRedZResult:oWsRedZList)
		oWs:RESET()
		oWs := Nil
	EndIf
EndIf

For nX := 1 to Len(aRetWs)  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGISTRO TIPO R02 - RELACAO DE REDUCOES Z³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cConteudo := "R02"
	cConteudo += PADR( cSeriePDV		  	  	   		, 20 )		// Numero de fabricacao do ECF
	cConteudo += PADR( cMfAdic			  	  	   		, 01 )		// Letra indicativa de MF adicional
	cConteudo += PADR( cModelo			  	   	   		, 20 ) 		// Modelo do ECF
	cConteudo += StrZero( nUsuEcf		   	   	   		, 02 ) 		// No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
	cConteudo += StrZero(aRetWs[nX]:nContRedZ  	   		, 06 ) 		// No. do Contador de Reducao Z relativo a respectiva reducao
	cConteudo += StrZero(aRetWs[nX]:nContOrdOp 	  		, 06 ) 		// No. do Contador de Ordem de Operacao relativo a respectiva Reducao Z
	cConteudo += StrZero(aRetWs[nX]:nContReinic	   		, 06 ) 		// No. do Contador de Reinício de Operacao relativo a respectiva Reducao Z
	cConteudo += PADR(DtoS(aRetWs[nX]:dDataMovto)		, 08 ) 		// Data das operacoes relativas a respectiva Reducao Z
	cConteudo += PADR(DtoS(aRetWs[nX]:dDataRedZ)		, 08 ) 		// Data de emissão da Reducao Z
	cConteudo += PADR(StrTran(aRetWs[nX]:cHoraRedZ,":"), 06 ) 		// Hora de emissão da Reducao Z 
	cConteudo += StrTran(StrZero(aRetWs[nX]:nTotBrutDia,15,2),'.')	// Valor acumulado no totalizador relativo a respectiva Reducao Z, com 2 decimais
	cConteudo += PADR( ""				   	   	  		, 01 )		// Parametro do ECF para incidencia de desconto sobre itens sujeitos ao ISSQN conforme item 7.2.1.4 (abaixo) *** DEFINIR
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³7.2.1.4  - Campo 13:  Informar apenas quando o ECF            ³
	//³possibilitar ao PAF-ECF  ler estas  informacoes,  utilizando  ³
	//³'S'  caso  o  ECF  esteja  parametrizado  para  aceitar  ou   ³
	//³ratear desconto  sobre  item  sujeito  ao  ISSQN  ou  'N' caso³
	//³o  ECF  esteja  parametrizado  para  nao aceitar ou ratear    ³
	//³desconto sobre item sujeito ao ISSQN.                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	
	cConteudo += CHR(13) + CHR(10)
	
	FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
	
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO TIPO R03 - DETALHE DA REDUCAO Z³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aRetWs)   

	If lReducao 
		aRetImps := aClone(aRetWs[nX]:aImpsSFI)
	Else
		aRetImps := aClone(aRetWs[nX]:oWsImpsSFI:oWsImpList)
	EndIf   

	If !Len(aRetImps) > 0
		
		cConteudo := "R03"
		cConteudo += PADR( cSeriePDV		  	  	   		, 20 )		     // Numero de fabricacao do ECF
		cConteudo += PADR( cMfAdic			  	  	   		, 01 )		     // Letra indicativa de MF adicional 
		cConteudo += PADR( cModelo			  	   	   		, 20 ) 		     // Modelo do ECF
		cConteudo += StrZero( nUsuEcf		   	   	   		, 02 ) 		     // No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
		cConteudo += StrZero(aRetWs[nX]:nContRedZ  	   		, 06 ) 		     // No. do Contador de Reducao Z relativo a respectiva reducao
		cConteudo += PADR( "", 07 )                                         // Codigo do totalizador
		cConteudo += StrTran(StrZero(0 , 14, 2), '.')                       // Valor acumulado no totalizador
		
		cConteudo += CHR(13) + CHR(10)
		
		FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
	Else
	
		For nY := 1 To Len(aRetImps)

	    	//Busca o Codigo do Totalizador ICMS
			cRet := FTVDBuscaTot( aRetImps[nY]:cCodigo )

			cConteudo := "R03"
			cConteudo += PADR( cSeriePDV		  	  	   		, 20 )		     // Numero de fabricacao do ECF
			cConteudo += PADR( cMfAdic			  	  	   		, 01 )		     // Letra indicativa de MF adicional 
			cConteudo += PADR( cModelo			  	   	   		, 20 ) 		     // Modelo do ECF
			cConteudo += StrZero( nUsuEcf		   	   	   		, 02 ) 		     // No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
			cConteudo += StrZero(aRetWs[nX]:nContRedZ  	   		, 06 ) 		     // No. do Contador de Reducao Z relativo a respectiva reducao
			cConteudo += PADR( cRet , 07 )                                                            // Codigo do totalizador
			cConteudo += StrTran(StrZero(aRetImps[nY]:nValor , 14, 2), '.')  						   // Valor acumulado no totalizador
			
			cConteudo += CHR(13) + CHR(10)                   
			
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
		Next nY
	EndIf

Next nX    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO  TIPO  R04  -  CUPOM  FISCAL,  NOTA  FISCAL  DE  VENDA³
//³A CONSUMIDOR E BILHETE DE PASSAGEM                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa a consulta no WebService³  
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
aRetWs 	 := {}
aRetImps := {}
oWS := WsFrtPafEcf():New()

//Ajusta o caminho do servico
oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa o web service³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJMsgRun(STR0154,,{||lRet := oWs:LstVendas(dDataIni, dDataFim, cPDV)}) //"Executando consulta na retaguarda"


If (lRet == Nil) .OR. (!lRet)
	MsgStop(STR0193) //"Erro na execução do WebService"
	FCLOSE( nHandle )
	Return .F.
Else
	aRetWs := aClone(oWs:oWsLstVendasResult:oWsVendaList)
EndIf


For nX := 1 to Len(oWs:oWsLstVendasResult:oWsVendaList)

	cConteudo := "R04"											 								// 01 - Tipo
	cConteudo += PADR( cSeriePDV		  	  	   		, 20 ) 									// 02 - Numero de fabricacao do ECF
	cConteudo += PADR( cMfAdic			  	  	   		, 01 )	   								// 03 - Letra indicativa de MF adicional
	cConteudo += PADR( cModelo			  	   	   		, 20 ) 	  								// 04 - Modelo do ECF
	cConteudo += StrZero( nUsuEcf		   	   	   		, 02 ) 									// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
	cConteudo += StrZero(oWs:oWsLstVendasResult:oWsVendaList[nX]:nNumContDoc , 06 )			// 06 - CCF, CVC ou CBP, conforme o documento
	cConteudo += StrZero(oWs:oWsLstVendasResult:oWsVendaList[nX]:nContOrdOp , 06 )  			// 07 - COO (Contador de Ordem de Operacao) 
	cConteudo += PADR(DtoS(oWs:oWsLstVendasResult:oWsVendaList[nX]:dDataEmiss)	, 08 ) 	   		// 08 - Data de inicio da emissao 
	cConteudo += StrTran(StrZero(oWs:oWsLstVendasResult:oWsVendaList[nX]:nSubTotal,15,2),'.')	// 09 - Subtotal do Documento 
	cConteudo += StrTran(StrZero(oWs:oWsLstVendasResult:oWsVendaList[nX]:nDescTotal,14,2),'.')	// 10 - Desconto sobre subtotal 
	cConteudo += PADR( oWs:oWsLstVendasResult:oWsVendaList[nX]:cTpDescon, 01 )	   				// 11 - Indicador do Tipo de Desconto sobre subtotal
	cConteudo += StrTran(StrZero(oWs:oWsLstVendasResult:oWsVendaList[nX]:nAcreTotal,14,2),'.')	// 12 - Acrescimo sobre subtotal 
	cConteudo += PADR(oWs:oWsLstVendasResult:oWsVendaList[nX]:cTpAcresc, 01 )	   				// 13 - Indicador do Tipo de Acrescimo sobre subtotal 
	cConteudo += StrTran(StrZero(oWs:oWsLstVendasResult:oWsVendaList[nX]:nTotLiquido,15,2),'.')//14 - Valor Total Liquido
	cConteudo += PADR(If(oWs:oWsLstVendasResult:oWsVendaList[nX]:lCancelado,"S","N"), 01 )	     // 15 - Indicador de Cancelamento 
	cConteudo += StrTran(StrZero(oWs:oWsLstVendasResult:oWsVendaList[nX]:nValCancTot,14,2),'.')//16 - Cancelamento de Acrescimo no Subtotal 
	cConteudo += PADR( oWs:oWsLstVendasResult:oWsVendaList[nX]:cOrdAplDesc, 01 )				// 17 - Ordem de aplicacao de Desconto e Acrescimo 
	cConteudo += PADR( oWs:oWsLstVendasResult:oWsVendaList[nX]:cNomeClient, 40 )				// 18 - Nome do adquirente
	cConteudo += StrZero(Val(oWs:oWsLstVendasResult:oWsVendaList[nX]:cCNPJClient),14)			// 19 - CPF/CNPJ do adquirente 

	cConteudo += CHR(13) + CHR(10)
	
	FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
	
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO TIPO R05 - DETALHE DO CUPOM FISCAL, DA NOTA FISCAL ³
//³DE VENDA A CONSUMIDOR OU DO BILHETE DE PASSAGEM             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa a consulta no WebService³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWs:RESET()
oWs := Nil
oWS := WsFrtPafEcf():New()

//Ajusta o caminho do servico
oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa o web service³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJMsgRun(STR0154,,{||lRet := oWs:LstItens(dDataIni, dDataFim, cPDV)}) //"Executando consulta na retaguarda"

If (lRet == Nil) .OR. (!lRet)
	MsgStop(STR0193) //"Erro na execução do WebService"
	FCLOSE( nHandle )
	Return .F.
EndIf

For nX := 1 to Len(oWs:oWsLstItensResult:oWsItVndList)  

   	//Busca o Codigo do Totalizador ICMS
	cRet := FTVDBuscaTot( oWs:oWsLstItensResult:oWsItVndList[nX]:cTotParc )
	
	cConteudo := "R05"											 								// 01 - Tipo
	cConteudo += PADR( cSeriePDV		  	  	   		, 20 ) 									// 02 - Numero de fabricacao do ECF
	cConteudo += PADR( cMfAdic			  	  	   		, 01 )	   								// 03 - Letra indicativa de MF adicional
	cConteudo += PADR( cModelo			  	   	   		, 20 ) 	  								// 04 - Modelo do ECF
	cConteudo += StrZero( nUsuEcf		   	   	   		, 02 ) 									// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
	cConteudo += StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nContOrdOp	,06 )				// 06 - COO (Contador de Ordem de Operacao) 
	cConteudo += StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nNumContDoc,06 )				// 07 - CCF, CVC ou CBP, conforme o documento
	cConteudo += StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nItemNum	,03 )				// 08 - Numero do item
	cConteudo += PADR( oWs:oWsLstItensResult:oWsItVndList[nX]:cCodProd		,14 )				// 09 - Codigo do Produto ou Servico
	cConteudo += PADR( oWs:oWsLstItensResult:oWsItVndList[nX]:cDescricao	,100)				// 10 - Descricao
	cConteudo += StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nQuantidade,07 )				// 11 - Quantidade
	cConteudo += PADR( oWs:oWsLstItensResult:oWsItVndList[nX]:cUnMedida	,03 )				// 12 - Unidade
	cConteudo += StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nVlrUnit	,08 )				// 13 - Valor unitario
	cConteudo += StrTran(StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nDescItem,9,2),'.')	// 14 - Desconto sobre item 
	cConteudo += StrTran(StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nAcreItem,9,2),'.')	// 15 - Acrescimo sobre item 
	cConteudo += StrTran(StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nVlrLiq,15,2),'.')		// 16 - Valor total liquido
	cConteudo += PADR( cRet													,07 )				// 17 - Totalizador parcial 
	cConteudo += PADR(If(oWs:oWsLstItensResult:oWsItVndList[nX]:lItCancel,"S","N"), 01 )		// 18 - Indicador de cancelamento 
	cConteudo += StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nQtdCanc	,07 )				// 19 - Quantidade cancelada
	cConteudo += StrTran(StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nValCanc,14,2),'.')	// 20 - Valor cancelado
	cConteudo += StrTran(StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nCancAcrIt,14,2),'.')	// 21 - Cancelamento de acrescimo no item 
	cConteudo += PADR(oWs:oWsLstItensResult:oWsItVndList[nX]:cIndArrTru	,01 )	   			// 22 - Indicador de Arredondamento ou Truncamento(IAT) 
	cConteudo += PADR(oWs:oWsLstItensResult:oWsItVndList[nX]:cIPPT	   		,01 )	   			// 23 - Indicador de Producao Propria ou de Terceiro(IPPT) 
	cConteudo += StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nQtdDecQtd	,01 )				// 24 - Casas decimais da quantidade
	cConteudo += StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nQtdDecVUn	,01 )				// 25 - Casas decimais de valor unitario 

	cConteudo += CHR(13) + CHR(10)
	
	FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
	
Next nX  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO TIPO R06 - DEMAIS DOCUMENTOS EMITIDOS PELO ECF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aRetWs)          
    
    //Define Tipos dos Documentos
    aAux := FTVDTipoDoc( aRetWs, nX )
                             
    For nY := 1 To Len( aAux )
                               
		cConteudo := "R06"											 								// 01 - Tipo
		cConteudo += PADR( cSeriePDV		  	  	   		, 20 ) 									// 02 - Número de fabricação do ECF
		cConteudo += PADR( cMfAdic			  	  	   		, 01 )	   								// 03 - Letra indicativa de MF adicional
		cConteudo += PADR( cModelo			  	   	   		, 20 ) 	  								// 04 - Modelo do ECF
		cConteudo += StrZero( nUsuEcf		   	   	   		, 02 ) 									// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
		cConteudo += StrZero(aRetWs[nX]:nContOrdOp       	, 06 )									// 06 - COO (Contador de Ordem de Operacao) 
		cConteudo += StrZero(aAux[nY][1]					, 06 )									// 07 - Número do GNF relativo ao respectivo documento, quando houver
		cConteudo += StrZero(aAux[nY][2] 					, 06 )									// 08 - Número do GRG relativo ao respectivo documento (vide item 7.6.1.2)
		cConteudo += StrZero(aAux[nY][3]					, 04 )  								// 09 - Número do CDC relativo ao respectivo documento (vide item 7.6.1.3)
		cConteudo += PADR( aAux[nY][4]		  	   	   		, 02 ) 	  								// 10 - Símbolo referente à denominação do documento fiscal, conforme tabela abaixo
		cConteudo += PADR( aAux[nY][5]			  	   		, 08 ) 	  								// 11 - Data final de emissão (impressa no rodape do documento)
		cConteudo += PADR(StrTran(aAux[nY][6] , ":")   	, 06, "0" ) 	  						// 12 - Hora final de emissão (impressa no rodape do documento)
		
		cConteudo += CHR(13) + CHR(10)
		
		FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
		
	Next nY
	
Next nX	
aRetWs := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO TIPO R07 - DETALHE DO CUPOM FISCAL E DO DOCUMENTO³
//³NAO FISCAL - MEIO DE PAGAMENTO                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa a consulta no WebService³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
oWs:RESET()
oWs := Nil
oWS := WsFrtPafEcf():New()

//Ajusta o caminho do servico
oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa o web service³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJMsgRun(STR0154,,{||lRet := oWs:LstMePagto(dDataIni,dDataFim,cPDV)}) //"Executando consulta na retaguarda"

If (lRet == Nil) .OR. (!lRet)
	MsgStop(STR0193) //"Erro na execução do WebService"
	FCLOSE( nHandle )
	Return .F.
EndIf

aArea:= GetArea()  

For nX := 1 to Len(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList)
                      
  	For nY := 1 to Len(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList)
  	
	    //Pega a descricao do Totalizador (Forma de Pagamento)
	    cRet := Posicione("SX5", 1, xFilial("SX5")+ "24" + SubStr(AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:cTipoPag), 1, 2), "X5_DESCRI") 
	
		cConteudo := "R07"											 				 									// 01 - Tipo
		cConteudo += PADR( cSeriePDV		 	  	   		, 20 ) 					  				  					// 02 - Numero de fabricação do ECF
		cConteudo += PADR( cMfAdic			  	  	   		, 01 )	   				 				  					// 03 - Letra indicativa de MF adicional
		cConteudo += PADR( cModelo			  	   	   		, 20 ) 	  				   				   					// 04 - Modelo do ECF
		cConteudo += StrZero( nUsuEcf		   	   	   		, 02 ) 														// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
		cConteudo += StrZero( oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:nContOrdOp , 06 )	// 06 - COO (Contador de Ordem de Operacao) 
		cConteudo += StrZero( oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:nNumContDoc, 06 )	// 07 - Numero do Contador de Cupom Fiscal relativo ao respectivo Cupom Fiscal emitido
		cConteudo += StrZero( oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:nNumContOnf, 06 )	// 08 - Numero do Contador Geral Não Fiscal relativo ao respectivo Comprovante Não Fiscal emitido
		cConteudo += PADR( cRet								, 15 )										   				// 09 - Descricao do totalizador parcial de meio de pagamento
		cConteudo += StrTran(StrZero( oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:nValor, 14, 2),'.')// 10 - Valor do pagamento efetuado, com duas casas decimais
		cConteudo += PADR( "N"			  	   	  			, 01 )				  				   		  				// 11 - Informar "S" ou "N", conforme tenha ocorrido ou não, o estorno do pagamento, ou “P” para estorno parcial do pagamento
		cConteudo += StrZero( 0				  	   	   		, 13 ) 	  									 				// 12 - Valor do estorno efetuado, com duas casas decimais
		
		cConteudo += CHR(13) + CHR(10)
		
		FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
		
	Next nY
	
Next nX	

RestArea(aArea)
aRetWs := {}

FCLOSE( nHandle )   

FTVDSignPaf(cPath + cFile)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | FTVDMeiPgto³ Autor ³ Vendas Clientes     ³ Data ³ 27/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza a impressao de um relatorio gerencial onde passa a ³±±
±±³          ³ ser Movimento por ECF para o PAF-ECF.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                           							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION FTVDMeiPgto( dDataIni, dDataFim )

Local aArea		:= GetArea()			// Armazena o Status da tabela atual
Local oWs 		:= WsFrtPafEcf():New() 
Local cWSServer	:= AllTrim(FTVDGetStation("WSSRV"))  
Local cConteudo	:= ""
Local cPDV		:= ""
Local nPos		:= 0
Local nRet		:= 0  
Local nX		:= 0 
Local nY		:= 0
Local nTamDesc	:= 15
Local cPictVal	:= "@E 9,999,999.99"
Local aTotais	:= {{},{}}  

If IFPegPDV(nHdlECF, @cPDV) <> 0  
	MsgStop(STR0177) //"Erro ao conectar com a Impressora Fiscal "
	Return .F.
EndIf

//Ajusta o caminho do servico
oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa o web service³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJMsgRun(STR0154,,{||lRet := oWs:LstMePagto(dDataIni,dDataFim,cPDV)}) //"Executando consulta na retaguarda"

cConteudo := PadC(STR0203, 30) +CRLF+CRLF //"MEIOS DE PAGAMENTO"

For nX := 1 to Len(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList)
	
	cConteudo += Replicate( "-", 30 ) + CRLF
	cConteudo += DtoC( oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:dEmissao) + CRLF
	
	For nY := 1 to Len(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsTipos:cString)
		cConteudo += PadR(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsTipos:cString[nY],nTamDesc)
		cConteudo += STR0205+Transform( oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsTotais:nFloat[nY], cPictVal ) //"R$"
		cConteudo += CRLF
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	   
		//³Totaliza formas de pagamento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPos := aScan(aTotais[1],AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsTipos:cString[nY]))
		If nPos == 0
			AAdd(aTotais[1],AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsTipos:cString[nY]))
			AAdd(aTotais[2],oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsTotais:nFloat[nY])
		Else
			aTotais[2][nPos] += oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsTotais:nFloat[nY]
		EndIf
				
	Next nY
	
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao dos totais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cConteudo += PadC( Replicate( "-", 30 ), 30 )+CRLF
cConteudo += PadC(STR0204, 30) + CRLF //"Totalizacao das formas"

For nX := 1 to Len(aTotais[1])
	cConteudo += PadR(aTotais[1][nX],nTamDesc)
	cConteudo += STR0205 + Transform( aTotais[2][nX], cPictVal ) //"R$"
	cConteudo += CRLF
Next nX

If IFRelGer( nHdlECF, cConteudo, 1) <> 0
	MsgStop(STR0177) //"Erro ao conectar com a Impressora Fiscal "
	Return .F.
EndIf

RestArea( aArea )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | FTVDIdenPAF³ Autor ³ Vendas Crm          ³ Data ³ 29/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime o Relatorio Gerencial de identificacao do PAF-ECF. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                            							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDIdenPAF() 

Local cConteudo                                  // Variavel Para a Foracao da Linha.
			
	cConteudo := PadC(STR0206, 40) //"IDENTIFICACAO DO PAF-ECF"
	cConteudo += CHR(13) + CHR(10)
	cConteudo += PadC( Replicate( "-", 40 ), 40 )
	cConteudo += CHR(13) + CHR(10)
	
	cConteudo += PadC(STR0207, 40) //"Identif  da Emp Desenvolvedora"
	cConteudo += CHR(13) + CHR(10)
	cConteudo += STR0208 //"No do Laudo:"
	cConteudo += CHR(13) + CHR(10)
	cConteudo += "11111111111111111111111"
	cConteudo += CHR(13) + CHR(10)
	cConteudo += STR0209 //"CNPJ:"
	cConteudo += CHR(13) + CHR(10)
	cConteudo += _CNPJTOT
	cConteudo += CHR(13) + CHR(10)
	cConteudo += STR0210 //"Razao Social:"
	cConteudo += CHR(13) + CHR(10)
	cConteudo += _RAZSOC
	cConteudo += CHR(13) + CHR(10)
	
	cConteudo += STR0202 + ":" //"Endereco"
	cConteudo += CHR(13) + CHR(10)
	cConteudo += _ENDERECO
	cConteudo += CHR(13) + CHR(10)
	
	cConteudo += STR0070 //"Telefone:"
	cConteudo += CHR(13) + CHR(10)
	cConteudo += _TELEFONE
	cConteudo += CHR(13) + CHR(10)
	cConteudo += STR0211 //"Contato:"
	cConteudo += CHR(13) + CHR(10)
	cConteudo += _CONTATO
	cConteudo += CHR(13) + CHR(10)

	cConteudo += PadC(STR0212, 40) //"Identif  do PAF-ECF"
	cConteudo += CHR(13) + CHR(10)
	cConteudo += STR0213 //"Nome Comercial:"
	cConteudo += CHR(13) + CHR(10)
	cConteudo += STR0217 //"PROTHEUS 10"
	cConteudo += CHR(13) + CHR(10)
	
	cConteudo += STR0214 //"Versao:"
	cConteudo += CHR(13) + CHR(10)
	cConteudo += _VERSAO
	cConteudo += CHR(13) + CHR(10)
	
	cConteudo += STR0215 //"Executavel:"
	cConteudo += CHR(13) + CHR(10)
	cConteudo += _EXECUTAVEL
	cConteudo += CHR(13) + CHR(10)

	cConteudo += STR0216 //"Codigo de Autenticacao:"
	cConteudo += CHR(13) + CHR(10)
	cConteudo += LjxMD5()
	cConteudo += CHR(13) + CHR(10)

	nRet := IFRelGer( nHdlECF, cConteudo, 1)    

Return( Nil )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDTelaCheqºAutor  ³Vendas Clientes   º Data ³  16/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tela de dados do cheque                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDTelaCheq(	oDlgChq	, cTitulo	, oDlgVA	, aDadosChq	, ;
						aFontes, lBotaoOK	, lCancela 	, nVezes 	, ;
						nCont )


	DEFINE MSDIALOG oDlgChq FROM 12, 13 TO 32, 66 TITLE cTitulo OF oDlgVA //"Dados do Cheque"
		
	@ .3,1 TO 2.9,25.2 OF oDlgChq
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valor do título:³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 01.0, 02.0 SAY aDadosChq[4][1] SIZE 17,1 FONT aFontes[1] OF oDlgChq 
	@ 01.0, 12.0 SAY aDadosChq[2][1] VAR aDadosChq[1][1] SIZE 10,1 PICTURE PesqPict("SL1","L1_VLRTOT") RIGHT COLOR CLR_HRED FONT aFontes[1] OF oDlgChq
	If cPaisLoc <> "BRA"
	   @ 01.0, 22.0 SAY "("+aDadosChq[1][13]+")" SIZE 06,1 COLOR CLR_HRED FONT aFontes[1] OF oDlgChq 					
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Data do Vencimento:³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
	@ 02.0, 02.0 SAY aDadosChq[4][2] SIZE 17,1 FONT aFontes[1] OF oDlgChq
	@ 02.0, 10.0 SAY aDadosChq[2][2] VAR aDadosChq[1][2] SIZE 8,1 COLOR CLR_HRED FONT aFontes[1] OF oDlgChq
	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³ Parcela:³
	//ÀÄÄÄÄÄÄÄÄÄÙ
	@ 02.0, 15.0 SAY aDadosChq[4][3] SIZE 8,1 FONT aFontes[1] OF oDlgChq
	@ 02.0, 20.0 SAY aDadosChq[2][3] VAR aDadosChq[1][3] SIZE 5,1 RIGHT COLOR CLR_HRED FONT aFontes[1] OF oDlgChq
			
	@ 3,1 TO 9.3,25.2 OF oDlgChq
	//ÚÄÄÄÄÄÄÄ¿
	//³ Banco:³
	//ÀÄÄÄÄÄÄÄÙ
	@ 4.0,02 Say aDadosChq[4][4] SIZE 10,1 OF oDlgChq
	@ 4.0,05 MSGET aDadosChq[2][4] VAR aDadosChq[1][4] Picture PesqPict("SEF","EF_BANCO",3) SIZE 15, 1 OF oDlgChq
	aDadosChq[2][4]:cSx1Hlp:="EF_BANCO"					
	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³ Agência:³
	//ÀÄÄÄÄÄÄÄÄÄÙ
			
	@ 4.0,08 Say aDadosChq[4][5] SIZE 10,1 OF oDlgChq
	@ 4.0,11 MSGET aDadosChq[2][5] VAR aDadosChq[1][5] Picture PesqPict("SEF","EF_AGENCIA",5) SIZE 18, 1 OF oDlgChq
	aDadosChq[2][5]:cSx1Hlp:="EF_AGENCIA"
	//ÚÄÄÄÄÄÄÄ¿
	//³ Conta:³
	//ÀÄÄÄÄÄÄÄÙ
	@ 4.0,16 Say aDadosChq[4][6] SIZE 5,1
	@ 4.0,18 MSGET aDadosChq[2][6] VAR aDadosChq[1][6] Picture PesqPict("SEF","EF_CONTA",10) SIZE 36, 1 OF oDlgChq
	aDadosChq[2][6]:cSx1Hlp:="EF_CONTA"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Num Cheque:³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
	@ 5.0,02 Say aDadosChq[4][7] SIZE 15,1 OF oDlgChq
	@ 5.0,07 MSGET aDadosChq[2][7] VAR aDadosChq[1][7] Picture PesqPict("SEF","EF_NUM",15) SIZE 51, 1 OF oDlgChq
	aDadosChq[2][7]:cSx1Hlp:="EF_NUM"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Compensação:³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
	@ 5.0,14 Say aDadosChq[4][8] SIZE 10,1 OF oDlgChq
	@ 5.0,19 MSGET aDadosChq[2][8] VAR aDadosChq[1][8] Picture PesqPict("SL4","L4_COMP",3) SIZE 10,1 OF oDlgChq
	aDadosChq[2][8]:cSx1Hlp:="L4_COMP"
	//ÚÄÄÄÄ¿
	//³ RG:³
	//ÀÄÄÄÄÙ
			
	@ 6.0,02 Say aDadosChq[4][9] SIZE 10,1 OF oDlgChq
	@ 6.0,04 MSGET aDadosChq[2][9] VAR aDadosChq[1][9] Picture PesqPict("SEF","EF_RG",15) SIZE 51, 1 OF oDlgChq
	aDadosChq[2][9]:cSx1Hlp:="EF_RG"
	//ÚÄÄÄÄÄÄÄÄÄÄ¿
	//³ Telefone:³
	//ÀÄÄÄÄÄÄÄÄÄÄÙ
			
	@ 6.0,11 Say aDadosChq[4][10] SIZE 10,1 OF oDlgChq
	@ 6.0,14 MSGET aDadosChq[2][10] VAR aDadosChq[1][10] Picture PesqPict("SEF","EF_TEL",15) SIZE 51,1 OF oDlgChq
	aDadosChq[2][10]:cSx1Hlp:="EF_TEL"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cheque de Terceiro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
	@ 95,17 CHECKBOX aDadosChq[2][12] VAR aDadosChq[1][12] PROMPT aDadosChq[4][12] ON CHANGE FTVDEmitTer(@aDadosChq, @oDlgChq) SIZE 70,7 OF oDlgChq
	//ÚÄÄÄÄÄÄÄÄ¿
	//³Emitente³
	//ÀÄÄÄÄÄÄÄÄÙ
	@ 8,2 Say aDadosChq[4][14] SIZE 10,1 OF oDlgChq 
	@ 8,5 MSGET aDadosChq[2][14] VAR aDadosChq[1][14] Picture PesqPict("SEF","EF_EMITENT",15) SIZE 130,1 OF oDlgChq
	aDadosChq[2][14]:cSx1Hlp:="EF_EMITENT"                                                         
			  
	aDadosChq[2][14]:Disable()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Utiliza nas próximas parcelas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 120,17 CHECKBOX aDadosChq[2][11] VAR aDadosChq[1][11] PROMPT aDadosChq[4][11] SIZE 90,7 WHEN (nVezes>1.AND.nVezes>nCont) OF oDlgChq
			
	
	DEFINE SBUTTON FROM 132,137 TYPE 1 ACTION (lBotaoOk := .T.,oDlgChq:End()) ENABLE OF oDlgChq
		
	DEFINE SBUTTON FROM 132,171.1 TYPE 2 ACTION (lCancela:=.T.,oDlgChq:End()) ENABLE OF oDlgChq
	
	ACTIVATE MSDIALOG oDlgChq CENTERED
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDavEmt ºAutor  ³Vendas Clientes     º Data ³  24/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a lista de DAV's emitidos para a data selecionada   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJXFUND                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDavEmt(dDataIni, dDataFim, lArqTxt, cFile)

Local cListaDAV	:= ""
Local cWSServer	:= AllTrim(FTVDGetStation("WSSRV"))   
Local cECF		:= FTVDGetStation("IMPFISC")
Local cPictTot	:= "@E 99,999,999.99"  
Local cMarca	:= ""
Local cModelo	:= ""
Local cCabec	:= "" 
Local cPath		:= ""
Local cConteudo	:= ""
Local cNumSerie	:= "" 
Local cTotalDAV	:= ""      
Local cCOO		:= ""
Local nTotDAV	:= 0
Local nVias		:= 1 
Local nX		:= 0
Local oWs 		:= WsFrtPafEcf():New() 
Local lRet		:= .F.    
Local nHandle   := 0

Default dDataIni	:= dDataBase
Default dDataFim	:= dDataBase
Default cFile		:= ""

nX := At(" ",cECF)
cMarca := SubStr(cECF,1,nX-1)
cModelo:= SubStr(cECF,nX+1,Len(cECF))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o servidor de WS esta configurado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cWSServer)
	MsgStop(STR0149) //"O servidor de Web Services não está configurado nesta estação"
	Return .F.
EndIf

//Ajusta o caminho do servico
oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa o web service³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJMsgRun(STR0154,,{||lRet := oWs:LstDavEmit(dDataIni,dDataFim)}) //"Executando consulta na retaguarda"

If !lRet
	Alert(STR0150 + GetWSCError()) //"Falha no Web Service: "
	Return .F.
EndIf

If !lArqTxt
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Prepara o texto a ser impresso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to Len(oWs:oWsLstDavEmitResult:oWsDavList)
		cListaDAV += oWs:oWsLstDavEmitResult:oWsDavList[nX]:cTitulo
		cListaDAV += " " + oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCodigo
		cListaDAV += " " + DtoC(oWs:oWsLstDavEmitResult:oWsDavList[nX]:dEmissao)
		cListaDAV += " "+STR0205+" " + AllTrim(Transform(oWs:oWsLstDavEmitResult:oWsDavList[nX]:nValor,cPictTot)) //"R$"
		cListaDAV += CRLF
	Next nX
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o cabecalho e imprime, se houver itens. Caso contrario³
	//³notifica o usuario                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cListaDAV)
		cCabec	:= PadC(STR0151,40) + CRLF //"D A V   E M I T I D O S"
		cCabec	+= STR0152 + CRLF //"Identificação  Emissão  Vlr.Total"
		IFRelGer( nHdlECF, cCabec+cListaDAV, nVias )
	Else
		MsgInfo(STR0153) //"Não foram encontrados registros de DAV para o período solicitado"
	EndIf

Else 
	
	If Len(oWs:oWsLstDavEmitResult:oWsDavList) == 0
		MsgInfo(STR0153) //"Não foram encontrados registros de DAV para o período solicitado"
		Return .F.
	EndIf                                          
	
	If FTVDGerPath(@cPath)
		
		cFile := FTVDGerFile( "D" )

		nHandle := FCREATE( cPath + cFile, FC_NORMAL )
		
		If nHandle < 0
			MsgStop(STR0191 + cPath + cFile) //"Erro ao criar arquivo "
			Return .F.
		EndIf

		cConteudo := "D1"
		cConteudo += PADL( SM0->M0_CGC, 14 ) // CNPJ
		cConteudo += PADR( SM0->M0_INSC, 14 ) // Incricao Estadual
		cConteudo += PADR( SM0->M0_INSCM, 14 ) // Incricao Municipal
		cConteudo += PADR( SM0->M0_NOMECOM, 50 ) // Razao Social
		
		cConteudo += CHR(13) + CHR(10)
		
		FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
	
		nRet := IFPegSerie(nHdlECF, @cNumSerie)
		If nRet <> 0  
			MsgStop(STR0177) //"Erro ao conectar com a Impressora Fiscal "
			Return .F.
		EndIf
		
		For nX := 1 to Len(oWs:oWsLstDavEmitResult:oWsDavList)
			
			nTotDav++              
			cCOO	  := oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCOO
			cTotalDAV := StrZero(oWs:oWsLstDavEmitResult:oWsDavList[nX]:nValor,9,2)
			cTotalDAV := StrTran(cTotalDAV,".")
			cTotalDAV := StrTran(cTotalDAV,",")
			
			cConteudo := "D2"
			cConteudo += PADL( SM0->M0_CGC, 14 ) 						 					// CNPJ
			cConteudo += PADR( If(Empty(cCOO),"",cNumSerie), 20 )		   					// Num. de fabricação do ECF  
			cConteudo += Space(1)								  							// Letra indicativa de MF adicional 
			cConteudo += Space(7)								   							// Tipo do ECF
			cConteudo += PADR( If(Empty(cCOO),"",cMarca), 20)								// Marca do ECF
			cConteudo += PADR( If(Empty(cCOO),"",cModelo), 20)								// Modelo do ECF
			cConteudo += PADL( If(Empty(cCOO),"",cCOO), 6)				  			   		// COO
			cConteudo += PADR( oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCodigo, 13)			// DAV
			cConteudo += PADR( DtoS(oWs:oWsLstDavEmitResult:oWsDavList[nX]:dEmissao),8)	// Data da operacao
			cConteudo += PADR( oWs:oWsLstDavEmitResult:oWsDavList[nX]:cTitulo,30)			// Titulo atribuido ao DAV
			cConteudo += PADL( cTotalDAV,8)													// Valor total do DAV
			
			cConteudo += CHR(13) + CHR(10)
			
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )

		Next nX

		cConteudo := "D9"
		cConteudo += PADL( SM0->M0_CGC, 14 )  // CNPJ
		cConteudo += PADR( SM0->M0_INSC, 14 ) // Incricao Estadual
		cConteudo += PADL( StrZero(nTotDAV,6,0), 6) // Total de Registros
		
		cConteudo += CHR(13) + CHR(10)
		
		FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
		
		FCLOSE( nHandle )
		
	EndIf

EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDImpIdPEºAutor  ³Vendas CRM          º Data ³  25/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressão do Relatório Gerencial (via ECF) "IDENTIFICACAO DOº±±
±±º          ³PAF-ECF", com informacoes do Laudo de Analise Funcional     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJXFUND                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDImpIdPE()

Local cConteudo	:= ""					// Texto a ser impresso pelo ECF
Local lRet		:= .T.					// Retorno da funcao
Local cNomCom	:= ""					// Versao corrente do sistema

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera o nome da versao, substituindo a letra 'P' pela palavra ³
//³'Protheus '. Ex: 'P10' -> 'Protheus 10'                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNomCom := STR0219 //"FrontLoja"

cConteudo := STR0206 + CRLF + CRLF //"IDENTIFICAÇÃO DO PAF-ECF" 

cConteudo += STR0221 + CRLF 							//"---EMPRESA DESENVOLVEDORA---"
cConteudo += STR0208 + _NUMLAUDO	+ CRLF 				//"Numero do laudo: "
cConteudo += STR0209 + _CNPJTOT 	+ CRLF 				//"CNPJ: "
cConteudo += STR0210 + _RAZSOC 		+ CRLF				//"Razão Social: "
cConteudo += STR0202 + _ENDTOTVS	+ CRLF 				//"Endereço: "
cConteudo += STR0223 + _CEPTOTVS	+ CRLF				//"CEP: "
cConteudo += STR0070 + _TELTOTVS	+ CRLF				//"Telefone: "
cConteudo += STR0211 + _CONTOTVS	+ CRLF + CRLF 		//"Contato: "

cConteudo += STR0220 + CRLF 				   	 				//"---IDENTIFICAçãO DO PAF-ECF---" 
cConteudo += STR0213 + cNomCom 			+ CRLF 					//"Nome comercial: "
cConteudo += STR0214 + StrTran(GetVersao(.F.),"P","")	+ CRLF 	//"Versão: "
cConteudo += STR0215 + _NOMEXEC			+ CRLF 					//"Arquivo executável: "
cConteudo += STR0222 + LjxMD5()			+ CRLF 					//"MD5: "

If IFRelGer( nHdlECF, cConteudo, 1) <> 0
	MsgStop(STR0177) //"Erro ao conectar com a Impressora Fiscal "
	lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDImpIdPEºAutor ³Vendas CRM          º Data ³  29/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define i Tipo do Documento usado no registro R06           Oº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±   
±±ºUso       ³LOJXFUND                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDTipoDoc( aRetWs, nX )
Local aRet := {}
//aRet[1] - Contador de Comprovante Nao Fiscal
//aRet[2] - Contador de Relatorio Gerencial
//aRet[3] - Contador de Comprovante de Credito ou Debito
//aRet[4] - Tipo de Documento
//aRet[5] - Data de Impressao 
//aRet[6] - Hora de Impressoao dDataEmiss

   If aRetWs[nX]:nNumContOnf > 0
     AADD( aRet, {aRetWs[nX]:nNumContOnf, 0, 0, "CN", aRetWs[nX]:cDataTef, aRetWs[nX]:cHoraTef} ) //Comprovante Nao-Fiscal CN
   EndIf  
     
   If aRetWs[nX]:nNumContRg  > 0
     AADD( aRet, {0, aRetWs[nX]:nNumContRg, 0, "RG", aRetWs[nX]:cDataTef, aRetWs[nX]:cHoraTef} )  //Relatorio Gerencial RG
   EndIf  
             
   If aRetWs[nX]:nNumContCdc > 0
     AADD( aRet, {0, 0, aRetWs[nX]:nNumContCdc, "CC", aRetWs[nX]:cDataTef, aRetWs[nX]:cHoraTef} ) //Comprovante de Credito ou Debito CC
   EndIf  
   
   If aRetWs[nX]:nNumContDoc > 0
	 AADD( aRet, {0, 0, 0, "RV", DtoS(aRetWs[nX]:dDataEmiss), aRetWs[nX]:cHoraEmiss} )                   //Registro de Venda RV  
   EndIf

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FTVDSignPaf ºAutor³Vendas CRM          º Data ³  22/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de geracao de chave RSA sobre o MD5 do conteudo do   º±±
±±º          ³arquivo passado via parametro.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJXFUND                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDSignPaf(cFile)

Local lRet		:= .T.
Local nHdl 		:= 0
Local nTamanho	:= 0
Local cTexto	:= ""
Local cAssinat	:= "EAD"  
Local cErro		:= ""
Local cArqChPri	:= ""
Local cArqChPub	:= ""
Local cAssRSA	:= ""
Local lArqAssinado := .F.

Default cFile := ""

nHdl := FOpen(cFile,FO_READWRITE+FO_EXCLUSIVE) //Exclusivo

If nHdl <=0 
	MsgStop(STR0194 + cFile + STR0195) //"Problemas ao tentar abrir o arquivo " //" para gravação"
	lRet := .F.
EndIf

If lRet
	//Calcula o tamanho a ser lido             
	nTamanho := FSeek(nHdl,0,FS_END) 
	
	//Retorna ao comeco do arquivo
	FSeek(nHdl,0,FS_SET) 
	
	cTexto := FReadStr(nHdl,nTamanho)

	If At(Chr(10)+cAssinat,cTexto) > 0
  		lRet := .F.
		MsgStop(STR0196 + " " + cFile) //"Arquivo já assinado!"
		lArqAssinado := .T.
	EndIf 
	
	cTexto := chr(16) + MD5(cTexto,1) + Space(111)
EndIf

If lRet
	lRet := GrChPubRSA(@cArqChPri,@cArqChPub)
EndIf

If lRet
	cAssRSA	:= PrivSignRSA(cArqChPri,cTexto,1,"",@cErro,3)
Else
	If !(lArqAssinado)
		MsgStop(STR0197 + cFile) //"Problemas na geração da chave RSA para assinatura do arquivo "
	EndIf
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O arquivo sempre deve ser apagado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cArqChPri) .AND. File(cArqChPri)
	FErase(cArqChPri)
EndIf

If lRet .AND. PrivVeryRSA(cArqChPub,cTexto,1,cAssRSA,"",3)
	cAssinat += FTVDAsc2Hex(cAssRSA)
	FWRITE( nHdl, cAssinat, LEN(cAssinat) )
	lRet := .T.
Else
	If !(lArqAssinado)
		MsgStop(STR0198 + cFile) //"Problema na geração da assinatura EAD do arquivo "
	EndIf
EndIf

If lRet
	MsgAlert(STR0199 + cFile) //"Arquivo gerado com sucesso: "
EndIf

FClose(nHdl)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GrChPubRSAºAutor  ³Vendas CRM          º Data ³  20/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera a chave publica e privada para assinatura digital      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJXFUND                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrChPubRSA(cChPriv,cChPubl)

Local cTxtCh 	:= ""			// Conteudo do arquivo
Local nHandle	:= 0			// Handler para manipulacao do arquivo
Local lRet		:= .T.			// Retorno da rotina
Local cXml		:= "Totvs SA.xml"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³########################### I M P O R T A N T E ############################³
//³As chaves publica e privada de 1024 bits foram geradas utilizando o OpenSSL.³
//³As duas chaves devem sempre ser geradas em conjunto.                        ³
//³Comandos para geracao das chaves no OpenSSL:                                ³
//³                                                                            ³
//³1) Chave privada (1024 bits):                                               ³
//³openssl genrsa -out chvpriv.pem 1024                                        ³
//³                                                                            ³
//³2) Chave publica:                                                           ³
//³openssl rsa -in chvpriv.pem -pubout -out chvpubl.pem                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para a chave publica, o nome pode ser fixo.                                ³
//³Para a chave privada, o arquivo recebera um nome aleatorio e sera apagado  ³
//³em seguida, por seguranca. A rotina PrivSignRSA exige um arquivo fisico com³
//³a chave privada RSA.                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cChPubl := "ljpafpub.pem"
cChPriv	:= GetNextAlias()+".dbf"

//Chave privada
cTxtCh := "-----BEGIN RSA PRIVATE KEY-----"+CHR(10)
cTxtCh += "MIICXQIBAAKBgQDBRrRlwN41DhPma3uQx6XGhIKGgoMQop3yg3760q0jOoUcPJzS"+CHR(10)
cTxtCh += "Yb6Ab7MZewBuXec1jHIX6TakTiUQDDy/SLZ4RtNfa7utYTd8rvRWOxF4oYlUOoZd"+CHR(10)
cTxtCh += "gFwEJ8lWDk76qLxLtsir4aqQQ6Q6xYGc3qkiGwrfGZTrVBlKv8aKCUdJewIDAQAB"+CHR(10)
cTxtCh += "AoGAEn8xxIswuOMgBG1E5hY1R0pnM3hKEs19UDhFbru61iRDmPA0Ee5IzQHjogyj"+CHR(10)
cTxtCh += "fex+tCE8yg0HrbHM2jxRk/zheXZX3uR3LyzoavWk9rnp8/1UcGbR0EvJ1BSAFRYn"+CHR(10)
cTxtCh += "eYW+l63HciCpwfRq8VtMcmiw21287HXpgPq+CVVivLwYyAECQQD+aIYZkV1qMCMD"+CHR(10)
cTxtCh += "aRcosX8O3Gekj/0AyvyT8fCHXZ8mxWABJxNAvVlFAJQHMsw5twh23/XrRKKsVm/m"+CHR(10)
cTxtCh += "WD9FsFUjAkEAwnxEkpIAH9yUhlKUA/rWAqhyAPlaEMkyv201mV5uj1j8LyLn+JrS"+CHR(10)
cTxtCh += "f2tAnHA29xkeRSKoaX+tDa3KYhS8cbtbyQJATpPWJ3uAkNXBWsJQxt7b0ak90dQv"+CHR(10)
cTxtCh += "XtlTXhayJf1CtOTtnC2Hgs15Dxj4n6iO75ya3qyZ9krCu9wOv+St1kZ6ZQJBAJ8q"+CHR(10)
cTxtCh += "WmhlympI+NixTmevamREfQClEXu5Xanic8Iv0WXJmqHs/FGuS2VyXi9peuJhES/d"+CHR(10)
cTxtCh += "fFzS28rdF0uL0ul1P1kCQQDL5ChSsIcmhirHeAJtcp0Ylz6NXDyD3uOsaTlZee2d"+CHR(10)
cTxtCh += "fAgvlAHKFQY0B2gBZhpLFTTmvuKI6+xb5DTzifLchwsg"+CHR(10)
cTxtCh += "-----END RSA PRIVATE KEY-----"+CHR(10)

//Cria o arquivo
If ( nHandle := FCREATE( cChPriv, FC_NORMAL+FC_HIDDEN ) ) > 0 
	FWRITE( nHandle, cTxtCh, LEN( cTxtCh ) )
	FClose(nHandle)
Else
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se ja existe a chave publica. Se nao existir, esta sera gerada.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File(cChPubl)

	nHandle:= 0

	cTxtCh := "-----BEGIN PUBLIC KEY-----"+CHR(10)
	cTxtCh += "MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDBRrRlwN41DhPma3uQx6XGhIKG"+CHR(10)
	cTxtCh += "goMQop3yg3760q0jOoUcPJzSYb6Ab7MZewBuXec1jHIX6TakTiUQDDy/SLZ4RtNf"+CHR(10)
	cTxtCh += "a7utYTd8rvRWOxF4oYlUOoZdgFwEJ8lWDk76qLxLtsir4aqQQ6Q6xYGc3qkiGwrf"+CHR(10)
	cTxtCh += "GZTrVBlKv8aKCUdJewIDAQAB"+CHR(10)
	cTxtCh += "-----END PUBLIC KEY-----"+CHR(10)
	
	If  ( nHandle := FCREATE( cChPubl, FC_NORMAL ) ) > 0 
		FWRITE( nHandle, cTxtCh, LEN( cTxtCh ) )
		FClose(nHandle)	
	Else
		lRet := .F.
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o arquivo xml com informacoes da empresa, conforme o³
//³ATO COTEPE/ICMS Nº 9, DE 19 DE MARÇO DE 2009             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File(cXml)

	nHandle := 0

	cTxtCh 	:= '<?xml version="1.0"?>'+CRLF
	cTxtCh 	+= '<empresa_desenvolvedora>'+CRLF
	cTxtCh	+= '	<nome>TOTVS SA</nome>'+CRLF
	cTxtCh	+= '	<chavC146B465C0DE350E13E66B7B90C7A5C6848286828310A29DF2837EFAD2AD233A851C3C9CD261BE806FB3197B006E5DE7358C7217E936A44E25100C3CBF48B67846D35F6BBBAD61377CAEF4563B1178A189543A865D805C0427C9560E4EFAA8BC4BB6C8ABE1AA9043A43AC5819CDEA9221B0ADF1994EB54194ABFC68A0947497Be>'+CRLF
	cTxtCh	+= '		<modulo>C146B465C0DE350E13E66B7B90C7A5C6848286828310A29DF2837EFAD2AD233A851C3C9CD261BE806FB3197B006E5DE7358C7217E936A44E25100C3CBF48B67846D35F6BBBAD61377CAEF4563B1178A189543A865D805C0427C9560E4EFAA8BC4BB6C8ABE1AA9043A43AC5819CDEA9221B0ADF1994EB54194ABFC68A0947497B</modulo>'+CRLF
	cTxtCh	+= '		<expoente_publico>0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010001</expoente_publico>'+CRLF
	cTxtCh	+= '	</chave>'+CRLF
	cTxtCh 	+= '</empresa_desenvolvedora>'

	If  ( nHandle := FCREATE( cXml, FC_NORMAL ) ) > 0 
		FWRITE( nHandle, cTxtCh, LEN( cTxtCh ) )
		FClose(nHandle)	
	Else
		lRet := .F.
	EndIf
		
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDHex2Asc ºAutor³Vendas CRM          º Data ³  22/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte um texto com caracteres HEXA em texto com carac-   º±±
±±º          ³teres HEXA.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJXFUND                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDHex2Asc(cString)

Local nX     := 1 
Local cHex   := ""
Local nDec   := 0
Local cList  := "0123456789abcdef"
Local cResult:= ""

cString := Lower(cString)

For nX := 1 to Len(cString) Step 2
	cHex    := SubStr(cString,nX,1)
	nDec    := (At(cHex,cList)-1)*16
	cHex    := SubStr(cString,nX+1,1)
	nDec    := nDec+At(cHex,cList)-1
	cResult += Chr(nDec)
Next nX

Return(cResult)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDAsc2Hex ºAutor³Vendas CRM          º Data ³  22/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte um texto com caracteres ASCII em texto com carac-  º±±
±±º          ³teres HEXA.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJXFUND                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDAsc2Hex(cString)

Local nX     	:= 1 
Local cResult	:= ""
Local nVal		:= 0

For nX := 1 to Len(cString)
	nVal 	:= Asc(SubStr(cString,nX,1))
	cResult += Dec2Hex(nVal)
Next nX     

cResult := Lower(cResult)

Return(cResult)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDBuscaTotºAutor³Vendas CRM          º Data ³  22/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca o codigo do Totalizador no ECF                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParm.     ³Codigo do Imposto                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJXFUND                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDBuscaTot( cImposto )
Local cRet := ""
Local aAux := {}
Local nPos := 0
Local nAux := 0

If "T" $ cImposto
	nAux := Val( SubStr(cImposto, 2, 2) + "." + SubStr(cImposto, 4, 2) )
 	aAux := FTVDSetAliq( "ICMS" )
 	nPos := aScan( aAux, {|x| x[1] == nAux } )   
	cImposto := StrZero( nPos, 2 ) + cImposto
EndIf

Return(cImposto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDBuscaDadosºAutor³Vendas CRM          º Data ³  22/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca os Dados na ECF 									  	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJXFUND                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDBuscaDados(cMfAdic , cTipoEcf, cModelo, cVerSB, ;
                             cDtInsSB, cHrInsSB, cCodECF, nUsuEcf )
Local lRet := .T. 
Local cRet := ""

// Recupera letra indicativa de MF adicional
If IFStatus(nHdlECF, "24", @cMfAdic) <> 0  
	MsgStop(STR0177) //"Erro ao conectar com a Impressora Fiscal "
	Return .F.
EndIf                                      

// Recupera Tipo de ECF 
If IFStatus(nHdlECF, "25", @cTipoEcf) <> 0  
	MsgStop(STR0177) //"Erro ao conectar com a Impressora Fiscal "
	Return .F.
EndIf  

// Recupera Modelo do ECF 
If IFStatus(nHdlECF, "27", @cModelo) <> 0  
	MsgStop(STR0177) //"Erro ao conectar com a Impressora Fiscal "
	Return .F.
EndIf  

// Recupera Versão atual do Software Basico do ECF gravada na MF 
If IFStatus(nHdlECF, "28", @cVerSB) <> 0  
	MsgStop(STR0177) //"Erro ao conectar com a Impressora Fiscal "
	Return .F.
EndIf 

// Recupera Data de instalacao da versao atual do Software Basico do ECF
If IFStatus(nHdlECF, "29", @cDtInsSB) <> 0  
	MsgStop(STR0177) //"Erro ao conectar com a Impressora Fiscal "
	Return .F.
EndIf  

// Recupera Horario de instalacao da versao atual do Software Basico do ECF
If IFStatus(nHdlECF, "30", @cHrInsSB) <> 0  
	MsgStop(STR0177) //"Erro ao conectar com a Impressora Fiscal "
	Return .F.
EndIf    

// Recupera Codigo Nacional do ECF
If IFStatus(nHdlECF, "40", @cCodECF) <> 0  
	MsgStop(STR0177) //"Erro ao conectar com a Impressora Fiscal "
	Return .F.
EndIf    

// Recupera N de ordem do usuario do ECF relativo respectiva Reducao Z
If IFPegPDV(nHdlECF, @cRet) <> 0 
	MsgStop(STR0177) //"Erro ao conectar com a Impressora Fiscal "
	Return .F.
EndIf  
nUsuEcf := Val(cRet) 

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FTVDVerHomolºAutor  ³Microsiga         º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza teste para qunado for homologação                  º±± 
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPn1 - Handle de uso da DLL                               º±± 
±±º          ³ EXPn2 - Comando para ser enviado para DLL                  º±± 
±±º          ³ EXPc1 - Texto para ser impresso                            º±± 
±±º          ³ EXPn3 - Tipo para realizar os testes                       º±± 
±±º          ³ EXPn4 - Numero de vias                                     º±± 
±±º          ³ EXPn5 - Retorno da DLL                                     º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ EXPl1 - Retorna verdadeiro seu for homologacao			  º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA / FRONTLOJA                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVerHomol(nHnd, nComando, cBuffer, nTipo, nVias, nRet)

Local lRet			:= .F.							// Retorno da função
Local cTipTef		:= FTVDGetStation("TIPTEF")		// Tipo de tef utilizado 
Local lUsaTef		:= FTVDProfile(2)            		// Configuracao do caixa
Local cSalvBuff		:= ""							// Salva o conteudo para nao perder depois que enviar para impressora
Local cTrataText	:= ""							// Variável para tratamento do texto para impressora, mandar de 3 em 3 linhas
Local cEnviaText	:= ""							// Variável para enviar o texto para impressora de 3 em 3 linhas

Default nHnd		:= -1
Default nComando	:= 0
Default cBuffer		:= ""
Default nTipo		:= 0
Default nVias		:= 1
Default nRet		:= -1

If cTipTef == TEF_CLISITEF .AND. lUsaTEF .AND. oTEF:lHomolog
	lRet := .T.
	If nTipo == 1	// Loop quando não existe comunicação do sistema com a impressora no momento do fechamento do cupom
		cSalvBuff := cBuffer
		While nRet <> 0
			If MsgYesNo(STR0224, STR0050)		//"Deseja imprimir novamente?"#"Atenção"
				Sleep(3000)
				nRet := ExecDLLRet( nHnd, nComando, cBuffer )
				If nRet <> 0
					cBuffer := cSalvBuff
				Endif
			Else
				oTEF:FinalTrn(0)
				MsgInfo(STR0225)				//"Transação TEF não foi efetuada. Favor reter o Cupom!"
				Sleep(3000)
				exit
			EndIf
		End
	ElseIf nTipo == 2	// Loop quando não existe comunicação do sistema com a impressora no momento da condicao de pagamento
		While nRet <> 0
			If MsgYesNo(STR0224 , STR0050)		//"Deseja imprimir novamente?"#"Atenção"
				Sleep(3000)
				nRet := ExeDLLRun2(nHnd, nComando, cBuffer)
			Else
				oTEF:FinalTrn(0)
				MsgInfo(STR0225)				//"Transação TEF não foi efetuada. Favor reter o Cupom!"
				Sleep(3000)
				nRet := IFCancCup( nHdlECF )
				exit
			EndIf
		End
	ElseIf nTipo == 3	// Loop de tratamento para enviar no maximo 3 linhas por vez para impressora no comprovante vinculado
		//IfTxtNFis
		nRet := 0
		cTrataText := cBuffer
		While nRet == 0
			cEnviaText := ""
			cEnviaText := SUBSTR(cTrataText,1,30)
			cTrataText := SUBSTR(cTrataText,31)
			If Empty(cTrataText)
				nRet := ExeDLLRun2(nHnd, nComando, Str(nImpHnd)+'|'+cEnviaText+'|'+Str(nVias)+'|')
				Exit
			EndIf
			nRet := ExeDLLRun2(nHnd, nComando, Str(nImpHnd)+'|'+cEnviaText+'|'+Str(nVias)+'|')
			nRet := IFStatus(nHdlECF, "20", @cRet)			// Verifico o Status do ECF
		End
	ElseIf  nTipo == 4	// Loop de tratamento para enviar no maximo 3 linhas por vez para impressora no relatorio gerencial
		nRet := 0
		cTrataText := cBuffer
		While nRet == 0
			cEnviaText := ""
			cEnviaText := SUBSTR(cTrataText,1,60)
			cTrataText := SUBSTR(cTrataText,61)
			If Empty(cTrataText)
				nRet := ExeDLLRun2(nHnd, nComando, Str(nImpHnd)+'|'+cEnviaText+'|'+Str(nVias)+'|')
				nRet := ExeDLLRun2(nHnd, nComando, Str(nImpHnd)+'|'+'FechaRelatorioGerencial|'+Str(nVias)+'|')
				Exit
			EndIf
			nRet := ExeDLLRun2(nHnd, nComando, Str(nImpHnd)+'|'+cEnviaText+'|'+Str(nVias)+'|')
			nRet := IFStatus(nHdlECF, "20", @cRet)			// Verifico o Status do ECF
		End
	ElseIf nTipo == 5	// Envia Sleep para garantir que a impressora ja esta on-line
		Sleep(3000)
	EndIf
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDXGERCFDºAutor ³Microsiga           º Data ³  05/13/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Nota fiscal eletronica Mexico                              º±±
±±º          ³ Exp1: Se é usuario fiscal, pois nao gera cfd para usuario  º±±
±±º		     |	fiscal no momento da venda.                               º±±
±±º		     | Exp2: Indica se deseja perguntar pela geração do CFD.      º±±
±±º		     | Exp3: Array que será alimentado com as informacoes dos     º±± 
±±º		     |  CFDs gerados                                 			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SigaLoja                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FTVDXGERCFD(lFisc , lConf , aMsgCert)
Local aGerarCFD		:= {}									// Array com retorno da funcao CFDVerific ( MEXICO )
Local lGerarCFD		:= .F.									// Indica se gera CFD ( MEXICO )
Local aCFD			:= {"",""}							
Local cMsgCFD		:= ""
Local nX			:= 0   
Local cHora			:= ""

DEFAULT lFisc		:= .F.
DEFAULT lConf		:= .T.
DEFAULT	aMsgCert	:= {}

If cPaisLoc == "MEX" .AND. !lFisc

	If FindFunction("CFDVerific")
		aGerarCFD := CFDVerific()
	Else
		aGerarCFD := {"0"}
	Endif
			
	If aGerarCFD[1] > "0" .And. Empty(aGerarCFD[2])
		lGerarCFD := (CFDChkFol(xFilial("SF2"),SF2->F2_SERIE,SF2->F2_DOC,@aCFD,.F.,.T.) == 0)
	Else
	    If !Empty(aGerarCFD[2])
    			lGerarCFD := .F.
			cMsgCFD := ""
			For nX := 1 To Len(aGerarCFD[2])
				cMsgCFD += aGerarCFD[2][nX][2] + CRLF
			Next nX
			MsgAlert(cMsgCFD,STR0228) 	// ## "Comprovantes Fiscais Digitais"
		EndIf
	EndIf						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava campos referentes ao certificado e numero de aprovacao - comprovantes fiscais digitais ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
	If lGerarCFD
			cHora	:=	Time()
			RecLock("SF2" , .F.)
			REPLACE F2_APROFOL With aCFD[1]
			REPLACE F2_CERTFOL With aCFD[2]
			REPLACE F2_HORA	   With cHora
			SF2->(MsUnlock())
            
            DBSelectArea("SL1")
            DBSetOrder(2)
			If 	DbSeek(xFilial("SL1") + SF2->F2_SERIE + SF2->F2_DOC + SF2->F2_PDV)
				RecLock("SL1" , .F.)			
				REPLACE L1_HORA	   With cHora
				SL1->(MsUnlock())			
            EndIf
            
            DBSelectArea("SF3")
            DBSetOrder(6)
            If	DbSeek(xFilial("SF3") + SF2->F2_DOC + SF2->F2_SERIE)
				RecLock("SF3" , .F.)			
				REPLACE F3_APROFOL With aCFD[1]
				REPLACE F3_CERTFOL With aCFD[2]
				REPLACE F3_HORA	   With cHora
				SF3->(MsUnlock())			
			EndIf
			
			AADD(aMsgCert , {aCFD[1] , aCFD[2] , SF2->F2_DOC})
			If !CFDGerXML(SF2->F2_ESPECIE,SF2->F2_CLIENTE,SF2->F2_LOJA,SF2->F2_DOC,SF2->F2_SERIE,lConf,.T.)
				RecLock("SF2" , .F.)
				REPLACE F2_APROFOL With ""
				REPLACE F2_CERTFOL With ""
				SF2->(MsUnlock())
				ADel(aMsgCert , Len(aMsgCert))			
				ASize(aMsgCert , Len(aMsgCert) -1 )							
			EndIf
	Endif
EndIf
Return lGerarCFD


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FTVDListFolºAutor  ³Microsiga           º Data ³  05/27/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta tela com dodos dos CFDs gerados                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SigaLoja - Mexico                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDListFol(aMsgCert)
Local oDlg
Local oBrowse

Default	aMsgCert := {}
                      
If Len(aMsgCert) > 0
	DEFINE MSDIALOG oDlg FROM 0,0 TO 230,370 PIXEL TITLE STR0229	// # "Foram gerados os seguintes CFDs"

	oBrowse := TSBrowse():New(03,03,180,90,oDlg,,16,,1)
	oBrowse:AddColumn( TcColumn():New(STR0230,,,,) )		// #"Aprovacao"
	oBrowse:AddColumn( TcColumn():New(STR0231,,,,) )   	// #"Certificado"
	oBrowse:AddColumn( TcColumn():New(STR0232,,,,) )	    // #"Folio"
	oBrowse:SetArray(aMsgCert)
	DEFINE SBUTTON FROM 95,155  TYPE 1 ACTION oDlg:End() ENABLE OF oDlg                             

	ACTIVATE MSDIALOG oDlg CENTERED
EndIf
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |FTVDRetForma³ Autor ³ Vendas Clientes     ³ Data ³05/06/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o codigo da NATUREZA de acordo com a Forma de Pagto³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Descricao da forma de pagamento padrao			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDRetForma(cForma) 

Local cDescrForma := ""
Local cSimbMoeda  := Alltrim(SuperGetMv("MV_SIMB1"))

Do Case 
	Case AllTrim(cForma) == cSimbMoeda
		cDescrForma	:= 	&(SuperGetMV("MV_NATDINH"))
	Case AllTrim(cForma) == "VA"
		cDescrForma	:= &(SuperGetMV("MV_NATVALE"))
	Case AllTrim(cForma) == "CC"
		cDescrForma	:= &(SuperGetMV("MV_NATCART"))
	Case AllTrim(cForma) == "CH"
		cDescrForma	:= &(SuperGetMV("MV_NATCHEQ"))							
	Case AllTrim(cForma) == "CD"
		cDescrForma	:= SuperGetMV("MV_NATTEF")
	    If SubStr(cDescrForma,1,1) == "&"
	    	cDescrForma := SubStr(cDescrForma,2,Len(cDescrForma))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se MV_NATTEF Iniciar com & passo o conteudo apartir do segundo byte para ser expandido via macro,  ³
			//³ senao passo o label para na expansao pegar o conteudo                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						    	
	    	cDescrForma	:= &(cDescrForma)
	    ElseIf SubStr(cDescrForma, 1, 1) == "'"
    		cDescrForma	:= &(SuperGetMV("MV_NATTEF"))
	    EndIf											

	Case AllTrim(cForma) == "CO"
		cDescrForma	:= &(SuperGetMV("MV_NATCONV"))
	Case AllTrim(cForma) == "FI"
		cDescrForma := &(SuperGetMV("MV_NATFIN"))
	Otherwise
		cDescrForma := &(SuperGetMV("MV_NATOUTR"))
EndCase					   					
							
Return(cDescrForma)
