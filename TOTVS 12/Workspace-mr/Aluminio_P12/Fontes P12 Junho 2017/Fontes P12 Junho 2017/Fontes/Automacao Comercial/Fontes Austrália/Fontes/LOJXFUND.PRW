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
#DEFINE _NUMLAUDO	"POL2492011" 						// Numero do laudo da homologacao
#DEFINE _NOMEXEC	"SIGAPAF11"	  						// Nome do executavel da homologacao Protheus 11
#DEFINE _NOMOUTEXEC "Smartclient.exe"					// Outros aplicativos
#DEFINE _VERPAFECF	"0107"							   	// Versao da Especificacao de Requisitos do PAF-ECF
#DEFINE _MD5PAFECF	"2F59409EA6A84895E09977C353F85542"	// MD5 PAFEC

                             
#DEFINE F_NAME					1
Static cModPaf  := "Protheus 11"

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

STATIC cSenha		:= "******"			//Variavel apagada pelo Framework
STATIC cPlaca	:= ""  					//Placa do veiculo abastecido para Emissao no Cupom Fiscal - PAC ECF/Bloco II - REQUISITO XXXIV - Template de Posto
STATIC cKm		:= ""  					//Quilometragem do hodometro do veiculo abastecido para Emissao no Cupom Fiscal - PAC ECF/Bloco II - REQUISITO XXXIV - Template de Posto
Static aMd5Paf	:= {}					//Armazena Arquivo + MD5, separados por asterisco no formato: NomedoArquivo.XXX*MD5


#DEFINE LOG_TEF LjLogTef()		// Log do TEF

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
±±³Fun‡…o	 ³ljxDCondP ³ Autor ³ Vendas Clientes       ³ Data ³		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta Array com as condi‡”es de pagamento. 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ExpA1:=ljxDCondP( )										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Retorna array com as condi‡”es cadastradas.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³LOJA010												      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function ljxDCondP( )
Local aCondicoes := {}
Local lLj010Cond := ExistBlock("LJ010CON")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega com as condi‡”es gravadas no SE4 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !lLayAway
	If !lLj010Cond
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
		aCondicoes:= ExecBlock("LJ010CON",.F.,.F.)  
	EndIf 													  
Else
	Aadd(aCondicoes,"LAY - "+ STR0040 )  //"Lay-Away"
EndIf

Return aCondicoes
                            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxDFill  ºAutor  ³Vendas Clientes      º Data ³  21/11/05   º±±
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
Function LjxDFill(	oComboPag	, cComboPag		, aItens		, dDataForm	,;
					lCheckPag	, nValor		, nEntrada		, oEntrada	,;
					nFinanciado	, oFinanciado	, cNomeMoeda	, aTmpPgtos	,;
					nTipoJur	, nValFat		, nMoedaCor		, oPgtosAna	,;
					oPgtos		, aPgtos 		, lVendaRapida	, nTxJuros	,;
					nValorBase	, nTaxaMoeda  	, nLinha 		, lMvJurCc	,;
					cForma		, cComboAdm		, nQtParc		, aTxJurAdm	)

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
Local nTxJurAdm	:= 0 		//Taxa de Juros Adm Financeira
Local nVrJuros	:= 0

DEFAULT nLinha    := 0
DEFAULT lMvJurCc  := .F.
DEFAULT cForma    := ""
DEFAULT cComboAdm := ""
DEFAULT nQtParc   := 0
DEFAULT aTxJurAdm := {0,0,0}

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
	LjxDReFill( nPosObj, nValTPed, aPgtos	, nMoedaCor )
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Se o parametro de juros da adm estiver ativo... |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMvJurCc .AND. Len(aPgtos) > 0 .AND. nLinha > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Se a forma de pagamento for CC ou CD... |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("Fr272ATxAd") .AND. (cForma $ _FORMATEF)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Pesquisando a taxa de juros cobrada pela adm financeira |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Fr272ATxAd( SubStr(cComboAdm,1,3), nQtParc, @nTxJurAdm, cForma,;
			 	 	lMvJurCc)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Se a funcao retornou uma taxa maior que zero |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nTxJurAdm > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//| Caso nao esteja marcado para utilizar nas proximas parcelas, entao |
			//| atualiza o valor somente na linha que o usuario selecionou         |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				             
			aTxJurAdm[2] += nTxJurAdm
			If !lCheckPag
				nVrJuros 			:= A410Arred(aPgtos[nLinha][2] * nTxJurAdm / 100, "L2_VRUNIT")
				aTxJurAdm[3]		+= nVrJuros
				aPgtos[nLinha][2] 	+= nVrJuros
			Else 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//| Atualizando todas as parcelas abaixo da que o usuario selecionou |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				For nI := nLinha to Len(aPgtos)
					aTxJurAdm[3]	+= A410Arred(aPgtos[nI][2] * nTxJurAdm / 100, "L2_VRUNIT")	
					aPgtos[nI][2] 	+= A410Arred(aPgtos[nI][2] * nTxJurAdm / 100, "L2_VRUNIT")	
				Next nI
			EndIf				
		EndIf
	EndIf	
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
±±ºPrograma  ³LjxDReFillºAutor  ³Vendas Clientes      º Data ³  21/11/05   º±±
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
Function LjxDReFill( nParcAlt, nTotParc, aParcelas	, nMoedaCor )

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
±±³Fun‡„o	 ³LjxDRecVB     ³ Autor ³Vendas Clientes        ³ Data ³ 23/04/01   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz o recalculo do valor base da venda para que o                ³±± 
±±³          ³ acrescimo seja aplicado corretamente. Especifico para            ³±± 
±±³          ³ localizacoes.                                                    ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³  LjxDRecVB(Expn1,Expn2,Expn3,Expn4,Expn5,Expn6,Expn7,Expn8,Expn9)³±±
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
Function LjxDRecVB(nValorBase,nTxJuros,nTxDesc,nDescLoj,nLiq,nDescPer,nTipoJur,;
                    nNumParcelas,nEntrada,lJurEntrada)

Local lExpress    := .F.
Local lCalcFin    := Iif(SuperGETMV("MV_TXVISTA") == "S",.F.,.T.)
Local nI:=0,nX:=0,nK:=0,nA:=0,nY:=0,nC:=0
Local nAcresItem:=0,nDescItem:=0
Local nValImps:=0
Local cProg       := FunName()
Local nPosDescPro := Iif(cProg<>"LOJA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_DESCPRO"}),aPosCpoDet[10][2]) 
Local nPosValItem := Iif(cProg<>"LOJA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_VLRITEM"}),aPosCpo[6][2])
Local nPosValUnit := Iif(cProg<>"LOJA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_VRUNIT"}),aPosCpo[5][2])
Local nPosQtdItem := Iif(cProg<>"LOJA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_QUANT"}),aPosCpo[4][2])
Local nPosTes     := Iif(cProg<>"LOJA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_TES"}),aPosCpoDet[03][2])
Local nPosProd    := Iif(cProg<>"LOJA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_PRODUTO"}),aPosCpo[2][2]) 
Local nPosItem    := Iif(cProg<>"LOJA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_ITEM"}),aPosCpo[1][2]) 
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Localizacoes        ³
//³Paises:CHILE, COLOMBIA - F1CHI     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lLocR5		:=	GetRpoRelease ("R5") .AND. 	cPaisLoc$"CHI|COL|AUS"
Local cMvDescSai	:= SuperGetMV("MV_DESCSAI",,"1")		// Desconto tratamento localizacoes

DEFAULT lJurEntrada := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Localizacoes        ³
//³Posicao do desconto no array eh 9  ³
//³Paises:CHILE, COLOMBIA - F1CHI     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLocR5
	nPosDescPro:= Iif(cProg<>"LOJA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_DESCPRO"}),aPosCpoDet[9][2])	
Else
	nPosDescPro:= Iif(cProg<>"LOJA701",Ascan(aHeader,{|x|Trim(x[2])=="L2_DESCPRO"}),aPosCpoDet[10][2])
EndIf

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
If cProg <> "FRTA010" .OR. cProg <> "LOJA701"
	nTipoJur := Iif(nTipoJur==Nil,1,nTipoJur)
	If nTipoJur == 2                                             
		nNumParcelas := Iif(lCalcFin,nNumParcelas-1,nNumParcelas)
	EndIf
Else 
	nNumParcelas -= If(nEntrada == 0,0,1)
EndIf

If (cProg <> "FRTA010" .AND. cProg <> "LOJA701") .AND. (Empty(aImpsTmp) .OR. (nLiq <> nTmpLiq))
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
ElseIf (cProg == "FRTA010" .OR. cProg == "LOJA701") .AND. ((Empty(aImpTmpSL1) .AND. Empty(aImpTmpSL2)) .OR. (nLiq <> nTmpLiq))
	aImpTmpSL1 := aClone(aImpsSL1) 
	aImpTmpSL2 := aClone(aImpsSL2)
EndIf

//Armazena o valor Liquido Original da Venda
aDadosJur[2] := nLiq
nTmpLiq      := nLiq

//Verfica se o imposto eh incluido ou descriminado e calcula o novo
//valor base.
If (cProg <> "FRTA010") .AND. (cProg <> "LOJA701")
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
		nValorBase  := (nValorBase - Lj7T_ImpsV("1",2)) - nValJurOri + nValDescOri
		aDadosJur[6]+= Lj7T_ImpsV("1",2)
	EndIf	       
EndIf

aDadosJur[3] := nValorBase

//Aqui sera realizado o calculo do acrescimo e tb do desconto, caso o mesmo 
//exista.         
If (nTxJuros == 0) .AND. (nTxDesc == 0)          
	If (cProg <> "FRTA010") .AND. (cProg <> "LOJA701")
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
	If cProg == "FRTA010" .OR. cProg == "LOJA701"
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
			If (nDescPer > 0) .AND. (cProg <> "FRTA010") .AND. (cProg <> "LOJA701")      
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
				If cProg <> "FRTA010" .AND. cProg <> "LOJA701"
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
			aTmpAcols[nI][nPosValUnit] := Round(MaFisRet(nI,"IT_PRCUNI"),If(cProg=="FRTA010".OR.cProg=="LOJA701",nDecimais+1,nDecimais))
	        
			If cProg <> "FRTA010" .AND. cProg <> "LOJA701"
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
            		If lLocR5 .AND. cMvDescSai == "1"  
            			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Release 11.5 - Localizacoes                             ³
						//³Executa o recalculo dos impostos variaveis              ³
						//³Necessario verificar o parametro MV_DESCSAI.Se estiver  ³
						//³igual a 1,sera utilizado o valor do item sem o desconto ³
						//³para os calculos da MATXFIS 							   ³
						//³Paises: Chile/Colombia - F1CHI                          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Lj7RecalImp(nI,6,"IT_VALMERC",(aTmpAcols[nI][nPosValUnit]*aTmpAcols[nI][nPosQtdItem])+aTmpAcols[nI][nPosDescPro])            		
            		Else
            			Lj7RecalImp(nI,6,"IT_VALMERC",aTmpAcols[nI][nPosValUnit]*aTmpAcols[nI][nPosQtdItem])
            		EndIf
									                       
					If nI == Len(aTmpAcols)						
						nValImps := Lj7T_ImpsV("1",2)           

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Ajusta os valores de desconto (valor e percentual)           ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If aDadosJur[9] <> 0
						    Lj7T_DescV( 2, aDadosJur[9] )
						    LJ7T_DescP( 2, nTxDesc )
						    aDesconto[1] := 2
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	Next nI      
	       
	If cProg <> "FRTA010" .AND. cProg <> "LOJA701"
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
±±³Sintaxe   ³ljxDLerCarta(aReceb[nPos,3])                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³1 - Tipo de Administrador - Ex: CC, CO, VA                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ljxDLerCarta(cTipo, lFator)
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
±±³Fun‡„o	 ³LjxDRetVConv ³ Autor ³Vendas Clientes        ³Data  ³29/01/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retornar o valor da parcela convertido para a moeda           ³±±
±±³          ³ selecionada.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ LjxDRetVConv(ExpC1,ExpO1,ExpN1,ExpO2,ExpA1,ExpA2)             ³±±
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
Function LjxDRetVConv( cMoedaTit	,	oComboMoeda	,nValor	,		oValor,;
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
		If (nValParc*RecMoeda(dDataBase,nI)) < nValor
			nValParc	+=	0.01
		EndIf		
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
oLBx:bLDblClick	:= {|| LjxDMkBrw(@aVal,@oLbx)}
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
±±³Fun‡„o    ³ljxDFirst ³ Autor ³ Vendas Clientes       ³ Data ³    07/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica a Entrada na condicao negociada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ljxDFirst( )                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ljxDFirst(	nValorBase	, nEntNeg	, nFinanciado	, nParcelas,;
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
±±³Fun‡„o	 ³LjxDCbFor ³ Autor ³ Vendas Clientes       ³ Data ³ 31.07.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida forma do ComboBox 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SigaLoja													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDCbFor(	oCheckPag	, lCheckPag	, aMatriz	, cComboPag	,;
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
±±³Fun‡„o	 ³LjxDDtVcto ³ Autor ³Vendas Clientes        ³Data  ³12/11/02   ±±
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
Function LjxDDtVcto(	dDataEmis,		dDataForm,		cComboPag,		oPgtos,;
						aPgtos	)
Local lRet := .T.

If FunName() == "LOJA220" .AND.  ExistBlock("LJ220DATE")
	lRet := ExecBlock("LJ220DATE",.F.,.F.,{dDataEmis,dDataForm,cComboPag,"DDATAEMIS",oListForma,aFormas})
ElseIf FunName() == "LOJA010" .AND. ExistBlock("Lj010DATE")
	lRet := ExecBlock("Lj010DATE",.F.,.F.,{dDataEmis,dDataForm,cComboPag,"DDATAFORM",oPgtos,aPgtos})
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
±±³Fun‡„o	 ³LjxDMkBrw    ³ Autor ³Vendas Clientes        ³Data  ³29/01/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Controla a marca/desmarca realizada na selecao do valor da    ³±±
±±³          ³ parcela convertido.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ LjxDMkBrw(ExpA1,ExpO1)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 := Matriz com o valor da parcela em diversas moedas     ³±±
±±³          ³ ExpO1 := Objeto referente ao TWBrowse                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Venda Balcao  	     									     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LjxDMkBrw(aVal,oLbx)
Local nPosCol := oLBx:ColPos 
Local nValParc:= aVal[oLBx:nAt,1]
                                    
If nPosCol == 1
	aEval(aVal,{|x,y| x[1]:=IIF(y <> oLBx:nAt,-1,1)})
ElseIf aVal[oLBx:nAt,1] == 1
	oLBx:ColPos := 2
	MaFisEditCell(@nValParc,oLBx,PesqPict("SL4","L4_VALOR",_PICTURE,oLBx:nAt),2,'LjxDVldGet()') 
EndIf

oLBx:ColPos := 1
SysRefresh()
oLBx:Refresh()

Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjxDGetCh ³ Autor ³ Vendas Clientes       ³ Data ³ 25/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Solicita os dados do Cheque.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Loja220                                                     ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDGetCh(	oDlgRapid	, cOrcam	, aCheques		, cCliente	,; 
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
Local nTamCpfCnpj	:= TamSX3("EF_CPFCNPJ")[1] 
Local cBanco    	:= Space(nTamBanco)
Local cAgencia  	:= Space(nTamAgencia)
Local cConta    	:= Space(nTamConta)
Local cCheque   	:= Space(nTamCheque)
Local cComp     	:= Space(nTamComp)
Local cRg       	:= Space(nTamRg)
Local cCpfCnpj		:= Space(nTamCpfCnpj)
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
Local xRetChq		// Variavel que recebe o retorno do ponto de entrada LJIMPCHQ
Local lGCpfCnpj     := .F. //Retorna se o CPF/CNPJ do cliente informado na tela de cheque será gravado.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel que verifica se o sistema está configurado para trabalhar com Comunicacao direta no CMC7³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lComCMC7Dir	:= IIF(FindFunction("LJCOMCMC7D"),LjComCMC7D(),.F.) //Caso a funcao LjComCMC7D() existe verifico ela, caso contrario retorno .F.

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
	cCpfCnpj  := SA1->A1_CGC	
EndIf

If (lUsaCmc7 .OR. lComCMC7Dir)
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
				If !LjxDVerChDig(	aCmc7[1]	, aCmc7[3]	, aCmc7[4]	, aCmc7[2]	,;
									aDadosCheq	, nParc)
					nParc --
					Loop
				EndIf
			EndIf
			
			Aadd( 	aDadosCheq	, {.T.		,aCmc7[1]	, aCmc7[2]	, ;
					aCmc7[3]	, aCmc7[4]	,cRg	 	, cTelefone	, ;
					.F. 		, aCmc7[5]	,cCpfCnpj } )
			
			lLeuCmc7 := .T.
			lRet		:= .T.
			If nCMC7CHQ == 2
				nValor	 := aParcelas[nParc][2]
				If(lUsaCH,LjImpCheque( aCmc7[1], aCmc7[3], aCmc7[4], aCmc7[2], @nValor, @cFavorec,;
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
				If ExistBlock("LJ020CHQ")
					aDadosCheq := AClone(Execblock("LJ020CHQ",.F.,.F.,aDadosCheq))
				Else
					
					LjxDCheq(	@oDlgRapid	, @nVlrCheq		, @dDtVenc		, @nParc	,;
								@nVezes		, @cBanco		, @cAgencia		, @cConta	,;
								@cCheque	, @cRg			, @cTelefone	, @lCheckTe	,;
								@lVolta		, @cCapBut2		, @lPrimeiro	, @lRet		,;
								@aDadosCheq	, @lCheckCh		, @aCheques		, nCMC7CHQ	,;
								@cComp		, @aParcelas	, @lUsaDisplay	, @cCpfCnpj ,;
								@cCliente	, @cLojaCli		, @lGCpfCnpj)
				EndIf
				If lVolta == .F.
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se os campos obrigatorios foram digitados ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If LjxDValCampCh(	cBanco		, cAgencia	, cConta	, cCheque	,;
										aDadosCheq	, nParc)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica quando a duplicidade de cheques na base e na venda atual. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If LjxDVerChDig(	cBanco		, cAgencia	, cConta	, cCheque	,;
											aDadosCheq	, nParc)
							lRet		:= .T.
							Aadd( 	aDadosCheq	, 	{ lRet	,cBanco	,cCheque	,;
									cAgencia	,	cConta	,cRg	,cTelefone 	,;
									.F.			,	NIL		,cCpfCnpj })
							nValor	 := aParcelas[nParc][2]
							If(lUsaCH,LjImpCheque( cBanco, cAgencia, cConta, cCheque, @nValor, @cFavorec,;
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
    If ExistBlock("LJCMC7TC")
    	aCMC7 := Execblock("LJCMC7TC", .T., .T.)
		aAdd( 	aDadosCheq	, {.T.		,aCmc7[1]	,aCmc7[2]	,;
				aCmc7[3]	,aCmc7[4]	, cRg		, cTelefone	,;
				.F. 		,aCmc7[5]	,cCpfCnpj } )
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
		If Len(aDadosCheq[nParc]) >= 10 
			cCpfCnpj  := aDadosCheq[nParc,10] 
		EndIf
	EndIf

	If ExistBlock("LJ020CHQ")
		aDadosCheq := AClone(Execblock("LJ020CHQ",.F.,.F.,aDadosCheq))
	Else
		LjxDCheq(	@oDlgRapid	, @nVlrCheq		, @dDtVenc		, @nParc	,;
					@nVezes		, @cBanco		, @cAgencia		, @cConta	,;
					@cCheque	, @cRg			, @cTelefone	, @lCheckTe	,;
					@lVolta		, @cCapBut2		, @lPrimeiro	, @lRet		,;
					@aDadosCheq	, @lCheckCh		, @aCheques		, nCMC7CHQ	,;
					@cComp		, @aParcelas	, @lUsaDisplay	, @cCpfCnpj ,;
					@cCliente	, @cLojaCli		, @lGCpfCnpj)                
	EndIf
EndIf

If lRet
	aDadosCheq[1][1] := .T.  // Tudo OK com os dados do cheque.
	
	// Pode ser utilizado para impressao de cheque e/ou consulta ao Serasa
	LJDadosCh( cBanco,cAgencia,cConta,cCheque )
	If ExistBlock("LJIMPCHQ")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Envia os dados do cheque para o ponto de entrada e recebe ³
		//³os dados novamente.                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xRetChq := ExecBlock("LJIMPCHQ",.F.,.F.,{aDadosCheq})
		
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
±±³Fun‡„o    ³LjxDChkVenda³ Autor ³ Vendas Clientes     ³ Data ³ 09/02/98 ³±±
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
Function LjxDChkVenda(lChkCXAber,lFrontExe)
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
	If !ljCxAberto() .AND. lRet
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
Function LjxDChoicAdm( aAdm, cAdm, oComboAdm, cComboAdm, oCheckPag )
Local lRet  := .F.
Local aArea := GetArea()

DbSelectArea("SAE")
DbSetOrder(1)
MsSeek( xfilial("SAE") )

aAdm := {}
While !Eof() .AND. xFilial("SAE") == SAE->AE_FILIAL
	If AllTrim(SAE->AE_TIPO) == AllTrim(cAdm)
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
±±³Fun‡„o	 ³LjxDDtPag ³ Autor ³ Vendas Clientes       ³ Data ³		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se parcelas correspondem ao tipo de pagamento 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³LOJA010													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function LjxDDtPag( cComboPag  , nParcela  , aItens   , dDataForm   ,;
                     lCheckPag , lValidParc, cCliente , cLojaCli  )

Local lRet 			:= .T.													//Retorno da funcao
Local cForma		:= ""													//Forma de pagamento
Local nEl 			:= Ascan( aItens, { |x| x[1] = cComboPag } )
Local cMV_FORMCRD	:= SuperGetMV("MV_FORMCRD")								// Conteudo do parametro "MV_FORMCRD"

DEFAULT lValidParc  := .T.
DEFAULT cComboPag	:= ""        
DEFAULT nParcela	:= 0
DEFAULT aItens		:= {}
DEFAULT dDataForm	:= CTOD("") 
DEFAULT lCheckPag	:= .F.
DEFAULT cCliente	:= ""
DEFAULT cLojaCli	:= ""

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
±±³Fun‡„o    ³LjxDDinV  ³ Autor ³ Vendas Clientes       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se a tela pode ou nÆo ser fechada                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDDinV(	nValor,		lOk,	oDlgLojaPag,	cComboPag,;
					dDataForm )
Local lLj010Val  := ExistBlock("Lj010Val")			// verifica a existencia do PE LJ010Val
Local lRet:=.T.										// retorno da funcao

If lLj010Val
	lRet := ExecBlock("Lj010Val",.F.,.F.,{nValor,cComboPag,dDataForm})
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
±±³Fun‡„o    ³LjxDCheq  ³ Autor ³ Vendas Clientes       ³ Data ³ 22/01/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Entrada de Informacoes do Cheque                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDCheq(	oDlgRapid	, nVlrCheq	, dDtVenc		, nParc		,;
					nVezes		, cBanco	, cAgencia		, cConta	,;
					cCheque		, cRg		, cTelefone		, lCheckTe	,;
					lVolta		, cCapBut2	, lPrimeiro		, lRet		,;
					aDadosCheq	, lCheckCh	, aCheques		, nCMC7CHQ	,;
					cComp		, aParcelas	, lUsaDisplay	, cCpfCnpj  ,;
					cCliente	, cLojaCli	, lGCpfCnpj)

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
Local oCpfCnpj
Local oTelefone
Local oCheckCh
Local oCheckTe
Local oButton1
Local oButton2
Local nMoedaParc := aParcelas[1][11]
Local cLabelDoc  := ""
Local oKeyb											// Objeto Teclado para Touch Screen
Local lTouch	:= If( LJGetStation("TIPTELA") == "2", .T., .F. )

Default cCpfCnpj := ""
Default cCliente := ""
Default cLojaCli := ""
Default lGCpfCnpj := .F.


   DEFINE FONT oFont NAME "Arial"  SIZE 6,16 BOLD
   DEFINE FONT oFont1 NAME "Arial"  SIZE 5,15 BOLD
   DEFINE FONT oFont2 NAME "Arial"  SIZE 10,15 BOLD

If lUsaDisplay
	DisplayEnv(StatDisplay(), "1C" + Upper(STR0058))  
	DisplayEnv(StatDisplay(), "2E"+ STR0059) 	 
EndIf

// Dados do Cheque
If lTouch
	DEFINE MSDIALOG oDlgGetCh FROM 12,13 TO 520,510 TITLE STR0058 OF oDlgRapid PIXEL
Else
	DEFINE MSDIALOG oDlgGetCh FROM 12, 13 TO 300,510 TITLE STR0058 OF oDlgRapid PIXEL
EndIf

// Definindo o Objeto Teclado
If lTouch
	oKeyb := TKeyboard():New( 150, 10, 2, oDlgGetCh )     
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

@ 43,15  TO 125,240 OF oDlgGetCh PIXEL

// Banco:
@ 49,40 Say STR0064 OF oDlgGetCh SIZE 20,9 PIXEL
@ 48,75 MSGET oBanco VAR cBanco OF oDlgGetCh Picture PesqPict("SEF","EF_BANCO",3) SIZE 25,9 PIXEL
If lTouch
	oBanco:bGotFocus  := {|| If(lUsaDisplay, (DisplayEnv(StatDisplay(), "2E"+ STR0064), DisplayEnv(StatDisplay(), "1C" + Upper(STR0017))) ,),oKeyb:SetVars(oBanco,TamSX3("EF_BANCO")[1])}  
Else
	oBanco:bGotFocus  := {|| If(lUsaDisplay, (DisplayEnv(StatDisplay(), "2E"+ STR0064), DisplayEnv(StatDisplay(), "1C" + Upper(STR0058))) ,)}  
EndIf
oBanco:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0064 + " " + cBanco ),)}

// Agencia:
@ 49,105 Say STR0065 OF oDlgGetCh SIZE 30,9 PIXEL
@ 48,130 MSGET oAgencia VAR cAgencia OF oDlgGetCh Picture PesqPict("SEF","EF_AGENCIA",5) SIZE 18, 9 PIXEL
If lTouch
	oAgencia:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0065),),oKeyb:SetVars(oAgencia,TamSX3("EF_AGENCIA")[1])}  
Else
	oAgencia:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0065),)}  
EndIf
oAgencia:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0065 + " " + cAgencia ),)}

// Conta:
@ 49,165 Say STR0066 OF oDlgGetCh SIZE 25,7 PIXEL
@ 48,185 MSGET oConta VAR cConta OF oDlgGetCh Picture PesqPict("SEF","EF_CONTA",10) SIZE 35,7 PIXEL
If lTouch
	oConta:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0066),),oKeyb:SetVars(oConta,TamSX3("EF_CONTA")[1])}  
Else
	oConta:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0066),)}  
EndIf
oConta:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0066 + " " + cConta ),)}

// Num Cheque:
@ 66,40 Say STR0067 OF oDlgGetCh SIZE 40,9 PIXEL
@ 65,75 MSGET oCheque VAR cCheque OF oDlgGetCh Picture PesqPict("SEF","EF_NUM",15) SIZE 50, 9 PIXEL  
If lTouch
	oCheque:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0067),),oKeyb:SetVars(oCheque,TamSX3("EF_NUM")[1])}  
Else
	oCheque:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0067),)}  
EndIf
oCheque:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0067 + " " + cCheque ),)}

// Compensacao
@ 66,143 Say STR0068 OF oDlgGetCh SIZE 40,9 PIXEL
@ 65,185 MSGET oComp VAR cComp OF oDlgGetCh Picture PesqPict("SEF","EF_COMP",3) SIZE 25,9 PIXEL 
If lTouch
	oComp:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0068),),oKeyb:SetVars(oComp,TamSX3("EF_COMP")[1])}  
Else
	oComp:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0068),)}  
EndIf
oComp:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0068 + " " + cComp ),)}



// Telefone:
@ 81,40 Say STR0070 OF oDlgGetch SIZE 40,9 PIXEL
@ 80,75 MSGET oTelefone VAR cTelefone OF oDlgGetCh Picture PesqPict("SEF","EF_TEL",15) SIZE 40,9 PIXEL
If lTouch
	oTelefone:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0070),),oKeyb:SetVars(oTelefone,TamSX3("EF_TEL")[1])}  
Else
	oTelefone:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0070),)}  
EndIf
oTelefone:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0070 + " " + cTelefone ),)}



// RG:
If cPaisLoc == "BRA"
	@ 81,145 Say STR0069 OF oDlgGetCh SIZE 10,9 PIXEL   
Else
    cLabelDoc  := AllTrim(RetTitle("A1_RG"))+":"  
	@ 81,145 Say cLabelDoc OF oDlgGetCh SIZE 10,9 PIXEL	
EndIf
@ 80,160 MSGET oRg VAR cRg OF oDlgGetCh Picture PesqPict("SEF","EF_RG",15) SIZE 50,9 PIXEL
If lTouch
	oRg:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0069),),oKeyb:SetVars(oRg,TamSX3("EF_RG")[1])}  
Else
	oRg:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0069),)}  
EndIf
oRg:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0069 + " " + cRg ),)}


// CPF                                              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SERA EXIBIDO O CAMPO PARA DIGITACAO DO CPF/CNPJ QUANDO O PARAMETRO MV_LJCPFCH FOR VERDADEIRO³
//³SOMENTE CLIENTE PADRAO DEVERA INFORMAR O CPF/CNPJ OU PARA OUTROS CLIENTES 				   ³
//³QUE NAO TENHAM O CPF/CNPJ CADASTRADO DE CLIENTE     						                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If SuperGetmv("MV_LJCPFCH",,.F.)
	
	If (SuperGetmv("MV_CLIPAD",,"") + SuperGetmv("MV_LOJAPAD",,"")) = (cCliente + cLojaCli) .OR. ;
		 (((SuperGetmv("MV_CLIPAD",,"") + SuperGetmv("MV_LOJAPAD",,"")) <> (cCliente + cLojaCli)) .AND. AllTrim(cCpfCnpj) = "") 			
		 	
		lGCpfCnpj     := .T.
		
		If cPaisLoc == "BRA"
			@ 96,40 Say STR0200 OF oDlgGetCh SIZE 25,15 PIXEL   
		Else
		    cLabelDoc  := AllTrim(RetTitle("EF_CGCCPF"))+":"  
			@ 96,40 Say cLabelDoc OF oDlgGetCh SIZE 25,15 PIXEL	
		EndIf
		
		@ 95,75 MSGET oCpfCnpj VAR cCpfCnpj OF oDlgGetCh Picture PesqPict("SEF","EF_CPFCNPJ",15) SIZE 60,9 PIXEL
		
		If lTouch
			oCpfCnpj:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0200),),oKeyb:SetVars(oCpfCnpj,TamSX3("EF_CPFCNPJ")[1])}  
		Else
			oCpfCnpj:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0200),)}  
		EndIf
		
		oCpfCnpj:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0200 + " " + cCpfCnpj ),)}	
		
	EndIf
Else
	lGCpfCnpj     := .F.	
EndIf

// Numero de Cheque Sequencial
@ 110,145 CHECKBOX oCheckCh VAR lCheckCh PROMPT STR0071 SIZE 90,8 PIXEL ;
When Len(aCheques) > 1 OF oDlgGetCh ON CHANGE (If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0071 + ": " + (If(lCheckCh,"<SIM>","<NAO>")) ),),; 
If(lCheckCh .AND.;
nVezes <> nParc,(cCapBut2 := STR0072,;     //"&Confirma"
oButton2:cTitle := cCapBut2),(If(nParc <> nVezes,;
(cCapBut2 := STR0073, oButton2:cTitle := cCapBut2),))),;  //"&Avan‡ar >"
oButton2:Refresh()) FONT oFont1
oCheckCh:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0071  + ": " + (If(lCheckCh,"<SIM>","<NAO>")) ),)}  

//Cheque de Terceiros
@ 110,40 CHECKBOX oCheckTe VAR lCheckTe PROMPT STR0074 SIZE 90,8 PIXEL FONT oFont OF oDlgGetCh;
ON CHANGE (If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0074 + ": " + (If(lCheckTe,"<SIM>","<NAO>")) ), ))
oCheckTe:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0074 + ": " + (If(lCheckTe,"<SIM>","<NAO>"))),)}

If nCMC7CHQ == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para retornar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	@ 130,160 BUTTON oButton1 PROMPT STR0075 SIZE 40,13 PIXEL ACTION (lVolta := .T. ,;
	If(	LjxDNextCheq(	oCheckCh	, @nParc		, @lVolta	, @cBanco		,;
						@cCheque	, @cAgencia		, @cConta	, @cRG			,;
						@cTelefone	, @aDadosCheq	, @cCapBut2	, @lCheckCh		,;
						@nVezes		, oParc			, oBanco	, oAgencia		,;
						@oConta		, oCheque		, oRg		, oTelefone		,;
						oButton1	, oButton2		, @lRet		, @lPrimeiro	,;
						@lCheckTe	, oCheckTe		, cComp		, oVlrCheq		,;
		    			@nVlrCheq	, oDtVenc		, @dDtVenc	, @nMoedaParc	,;
		    			@aCheques	, @aParcelas	, lGCpfCnpj, oCpfCnpj		,;
		    			@cCpfCnpj),,),If(nParc == 1 .AND. lPrimeiro,;
						(lRet := .F.,oDlgGetch:End()),)) OF oDlgGetCh
						
	oButton1:bGotFocus :={|| If (lUsaDisplay,(If(!lCheckCh .AND. nVezes <> nParc     ;
							,(DisplayEnv(StatDisplay(), "1C" + Upper(STR0076) ),DisplayEnv(StatDisplay(), "2C" + Upper(STR0077) )  );  //"Pressione a tecla <AVANCA> e preencha""os dados do proximo cheque" 
							,(DisplayEnv(StatDisplay(), "1C" + Upper(STR0075) ),DisplayEnv(StatDisplay(), "2C" + Upper(STR0079) )  );  //"Pressione a tecla <CONFIRMA> para""finalizar os dados do cheque"
							)),)  } 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para Avan‡ar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 130,200 BUTTON oButton2 PROMPT cCapBut2 SIZE 40,13 PIXEL ACTION ( lVolta := .F.,;
	LjxDGo_Button(	@cBanco		, @cAgencia		, @cConta		, @cCheque		,;
					@aDadosCheq	, @nParc		, oCheckCh		, @lVolta		,;
					@cRG		, @cTelefone	, @cCapBut2		, @lCheckCh		,;
					@nVezes		, oParc			, oBanco		, oAgencia		,;
					oConta		, oCheque		, oRg			, oTelefone		,;
					oButton1	, oButton2		, @lRet			, @lPrimeiro	,;
					oDlgGetCh	, @lCheckTe		, oCheckTe		, cComp		   	,;
					oVlrCheq	, @nVlrCheq		, oDtVenc		, @dDtVenc		,;
					@nMoedaParc	, @aCheques		, @aParcelas	, oCpfCnpj		,;
		   			@cCpfCnpj	, lGCpfCnpj)) OF oDlgGetCh

	// Definindo a Acao da tecla ENTER do Teclado oKeyb
	// Definindo onde o Foco deve iniciar na Dialog
	If lTouch
		oKeyb:bEsc:={|| oDlgGetCh:End()}
		oKeyb:SetEnter({|| ( lVolta := .F.,;
		Go_Button(@cBanco,@cAgencia,@cConta,@cCheque,@aDadosCheq,@nParc,;
		oCheckCh,@lVolta,@cRG,@cTelefone,@cCapBut2,@lCheckCh,@nVezes,;
		oParc,oBanco,oAgencia,oConta,oCheque,oRg,oTelefone,oButton1,;
		oButton2,@lRet,@lPrimeiro,oDlgGetCh,@lCheckTe,oCheckTe,cComp,;
		oVlrCheq,@nVlrCheq,oDtVenc,@dDtVenc,@nMoedaParc,aCheques,;
		oCpfCnpj,@cCpfCnpj,lGCpfCnpj))})	
		oBanco:SetFocus()
    EndIf
					
	ACTIVATE MSDIALOG oDlgGetCh CENTERED
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para retornar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	@ 130,120 BUTTON oButton1 PROMPT STR0075 SIZE 40,13 PIXEL ACTION (If(nParc > 1,lVolta := .T.,lVolta := .F.),;
	lRet := .F.,oDlgGetch:End()) OF oDlgGetCh
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para Avan‡ar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 130,160 BUTTON oButton2 PROMPT cCapBut2 SIZE 40,13 PIXEL ACTION (lVolta:=.F.,oDlgGetCh:End()) OF oDlgGetCh
	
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
±±³Sintaxe   ³ LjxDGo_Button                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDGo_Button(	cBanco		, cAgencia	, cConta	, cCheque	,;
						aDadosCheq	, nParc		, oCheckCh	, lVolta	,;
						cRG			, cTelefone	, cCapBut2	, lCheckCh	,;
						nVezes		, oParc		, oBanco	, oAgencia	,;
						oConta		, oCheque	, oRg		, oTelefone	,;
						oButton1	, oButton2	, lRet		, lPrimeiro	,;
						oDlgGetCh	, lCheckTe	, oCheckTe	, cComp		,;
						oVlrCheq	, nVlrCheq	, oDtVenc	, dDtVenc	,;
						nMoedaParc	, aCheques	, aParcelas	, oCpfCnpj	,;
						cCpfCnpj	, lGCpfCnpj)
						
Default oCpfCnpj := Nil
Default cCpfCnpj := ""
Default lGCpfCnpj := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se os campos obrigatorios foram digitados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If LjxDValCampCh(	cBanco		, cAgencia	, cConta	, cCheque	,;
					aDadosCheq	, nParc		, cCpfCnpj	, lGCpfCnpj)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica quando a duplicidade de cheques na base e na venda atual. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LjxDVerChDig(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza a tela para a pr¢xima parcela ou para o encerramento da mesma  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If LjxDNextCheq(oCheckCh	, @nParc		, @lVolta	, @cBanco		,;
						@cCheque	, @cAgencia		, @cConta	, @cRG			,;
						@cTelefone	, @aDadosCheq	, @cCapBut2	, @lCheckCh		,;
						@nVezes		, oParc			, oBanco	, oAgencia		,;
						oConta		, oCheque		, oRg		, oTelefone		,;
						oButton1	, oButton2		, @lRet		, @lPrimeiro	,;
						@lCheckTe	, oCheckTe		, cComp		, oVlrCheq		,;
				       	@nVlrCheq	, oDtVenc		, @dDtVenc	, @nMoedaParc	,;
				        @aCheques	, @aParcelas	, lGCpfCnpj , oCpfCnpj		,;
				        @cCpfCnpj)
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
Function LjxDNextCheq(	oCheckCh	, nParc			, lVolta	, cBanco		,;
						cCheque		, cAgencia		, cConta	, cRG			,;
						cTelefone	, aDadosCheq	, cCapBut2	, lCheckCh		,;
						nVezes		, oParc			, oBanco	, oAgencia		,;
						oConta		, oCheque		, oRg		, oTelefone		,;
						oButton1	, oButton2		, lRet		, lPrimeiro		,;
						lCheckTe	, oCheckTe		, cComp		, oVlrCheq		,;
						nVlrCheq	, oDtVenc		, dDtVenc	, nMoedaParc	,;
						aCheques	, aParcelas		, lGCpfCnpj , oCpfCnpj  	,;
						cCpfCnpj )
Local nI
Local lConfirma := .F.
Local cDadoAtu  := ""
Local cDadoProx := ""
Local nParProx  := 0  


Default lGCpfCnpj := .F.
Default oCpfCnpj  := Nil
Default cCpfCnpj  := ""

If lVolta
	If nParc == 1
		lPrimeiro := .T.
	Else
		lPrimeiro := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Guarda os dados atuais ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDadosCheq[nParc] := { lRet			,cBanco		,cCheque	,cAgencia	,;
							cConta		,cRg		,cTelefone	,lCheckTe	,;
							cComp		,cCpfCnpj}
	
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
		If Len(aDadosCheq[nParc]) >= 10 
			cCpfCnpj	:= aDadosCheq[nParc,10]
		Endif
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
			cTelefone,lCheckTe ,cComp,cCpfCnpj}
			cCheque := Soma1(AllTrim(cCheque), Len(AllTrim(cCheque)))
		Next nI
		lConfirma := .T.
		lPrimeiro := .T.
		lRet		 := .T. // Operacao Ok
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Dados da parcela atual ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDadoAtu  := cBanco + cCheque + cAgencia + cConta + cRg + cTelefone + cCpfCnpj
		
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
								cTelefone,lCheckTe ,cComp,cCpfCnpj}
		
		If Empty(cDadoProx)
			aDadosCheq[nParc] := { lRet,cBanco,cCheque,cAgencia,cConta,cRg,;
									cTelefone,lCheckTe,cComp,cCpfCnpj } 
			cCheque := Soma1(AllTrim(cCheque), Len(AllTrim(cCheque)))
		Else
			cBanco		:= aDadosCheq[nParProx,2]
			cCheque		:= aDadosCheq[nParProx,3]
			cAgencia 	:= aDadosCheq[nParProx,4]
			cConta		:= aDadosCheq[nParProx,5]
			cRG			:= aDadosCheq[nParProx,6]
			cTelefone	:= aDadosCheq[nParProx,7]
			lCheckTe 	:= aDadosCheq[nParProx,8]
			cComp 		:= aDadosCheq[nParProx,9]
			If Len(aDadosCheq[nParProx]) >= 10
				cCpfCnpj    := aDadosCheq[nParProx,10]   
			EndIf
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

If lGCpfCnpj 
	oCpfCnpj:Refresh()
EndIf

Return lConfirma


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjxDVerChD³ Autor ³ Vendas Clientes       ³ Data ³ 18/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o cheque ja esta cadastrado                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LjxDVerChDig                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDVerChDig(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)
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
//³ aDadosCheq[nI][10]  //cCpfCnpj  ³ 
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
±±³Sintaxe   ³ LjxDValCampCh                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDValCampCh(	cBanco		,cAgencia	,cConta		,cCheque	,;
						aDadosCheq	,nParc		,cCpfCnpj	,lGCpfCnpj)
Local lRet		:= .T.
Local aArea 	:= GetArea()


Default cCpfCnpj := ""
Default lGCpfCnpj := .F.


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
ElseIf lGCpfCnpj
	If Empty(cCpfCnpj)
		Tone(3000,1)
		//"O CPF/CNPJ do cliente não foi informado. Informe-o"
		MsgStop(STR0234, STR0002 )
		lRet := .F.
	Endif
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
±±³Sintaxe   ³ ExN1 - LjxDGetTroco()                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Se Confirmar   -> ExpN1 - Valor do troco                   ³±±
±±³          ³ Caso Contr rio -> ExpL1 - .F. Volta para a janela anterior ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDGetTroco(	oDlgRapid	, lDinheiro	, nDinMoedaCor	, nDinheiro	,;
						nVales		, nTroco, lUsaDisplay)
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
Local lTouch	:= If( LJGetStation("TIPTELA") == "2", .T., .F. ) 
Local nMoedaCor	:= 1 														//Moeda Corrente

Default lUsaDisplay	:= .F.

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
	DisplayEnv(StatDisplay(), "1C"  + Upper( STR0086 ) )         //"Confira o valor pago e"	
	DisplayEnv(StatDisplay(), "2C"  + Upper( STR0087 ) )  //"PRESSIONE <ENTER>  P/ FECHAR A VENDA"	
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
@ 13, 07 MSGET oPago VAR nVlrPag PICTURE PesqPict("SL1","L1_VLRTOT",,nMoedaCor) SIZE 120,14 FONT oFonte PIXEL;
OF oDlgTroco  VALID LjxDAtuTroco(	@nVlrPag	, @nValor	, oSay	, lDinheiro	,;
									@nDinheiro	, @nVales)

// Valor a Pagar
@ 43, 04 TO 69,130 LABEL STR0090 OF oDlgTroco PIXEL
@ 52, 07 SAY oSay_2 PROMPT nPagar PICTURE PesqPict("SL1","L1_VLRTOT",,nMoedaCor) PIXEL OF oDlgTroco SIZE 120,14;
COLOR CLR_HBLUE FONT oFonte RIGHT

// Troco ao Consumidor
@ 81, 04 TO 107,130 LABEL STR0088 OF oDlgTroco PIXEL
@ 90, 07 SAY oSay PROMPT nValor PICTURE PesqPict("SL1","L1_VLRTOT",,nMoedaCor)PIXEL OF oDlgTroco SIZE 120,14;
COLOR CLR_HRED FONT oFonte RIGHT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botoes para confirmacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTouch                                    
	// Definindo a Acao do teclado quando o foco for para o Troco
	// Definindo a Acao da tecla ENTER do Teclado oKeyb
	// Definindo onde o Foco deve iniciar na Dialog
	oPago:bGotFocus  := {|| If(lUsaDisplay, (DisplayEnv(StatDisplay(), "2E"+ STR0091), DisplayEnv(StatDisplay(), "1C" + Upper(STR0058))) ,),oKeyb:SetVars(oPago,TamSX3("L1_VLRTOT")[1])}  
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
	If ExistBlock("LJGetTrc")
		nValor := ExecBlock("LJGetTrc",.F.,.F.,{nValor,lDinheiro})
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
±±³Fun‡„o	 ³LjxDCalcF³ Autor ³ Vendas Clientes        ³ Data ³ 08/04/98 ³±±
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
Function LjxDCalcFator(	oDlgLojaJur	, aLbxFator	, oLbxFator	, lUsaAdmFin	,;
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
Function LjxDAtuTroco(	nVlrPag 	, nValor ,	oSay	, lDinheiro	,;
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

If lRet .AND. ExistBlock("LJ220TRC")
   lRet:=ExecBlock("Lj220TRC",.F.,.F.,{nVlrPag,nPagar,lDinheiro})
EndIf
If lRet
	If nVlrPag == 0
		nVlrPag := nPagar
	EndIf
	nValor := nVlrPag - nPagar
	oSay:Refresh()
EndIf

If lUsaDisplay                   
	DisplayEnv(StatDisplay(), "1E"  + Upper( STR0103 + Str(nVlrPag,8,2)) )      	//"VALOR RECEBIDO: "	
	DisplayEnv(StatDisplay(), "2E"  + Upper( STR0104 + ': ' + Str(nValor,8,2)))  	//"Troco ao Consumidor"	
EndIf  

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjxDVerCx ³ Autor ³ Vendas Clientes       ³ Data ³ 23/12/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se caixa existe(tratamento multi-moeda).O portador³±±
±±³          ³do titulo(caixa) e definido pela moeda                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := LjxDVerCx (ExpN1,ExpC2,ExpC3,ExpC4)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Moeda do titulo                                    ³±±
±±³          ³ ExpC2 - Codigo do Caixa logado                             ³±±
±±³          ³ ExpC3 - Codigo da agencia do Caixa                         ³±±
±±³          ³ ExpC4 - Codigo da conta do Caixa                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LjxDVerCx(nMoeda,cCodigo,cAgencia,cConta)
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
±±³Fun‡„o    ³LjxDImps  ³ Autor ³ Vendas Clientes       ³ Data ³ 24/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula impostos variaveis (Localizacoes)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := LjxDImps()                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LjxDImps(cCliente,cLoja,nVlrTot,cNumOrc,aDadosCli)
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
±±³Fun‡„o    ³ljxDProd  ³ Autor ³ Vendas Clientes       ³ Data ³ 13.11.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consulta ao Produto                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ljxDProd(cProduto,cLocal)
Local oEstoque
Local nPreco	:= 0
Local lR5		:= GetRpoRelease("R5")    	// Indica se o release e 11.5



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O objeto oBtnEst nao sera criado no release 11.5³  
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If !lR5
	If !Empty( cProduto)
		oBtnEst:SetDisable(.T.)
		SetKey(5,Nil)	
	EndIf
EndIf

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

If SuperGetMv("MV_LJCNVDA",,.F.)
	LjxeValPre(@nPreco, cProduto, M->LM_CLIENTE, M->LM_LOJA)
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O objeto oBtnEst nao sera criado no release 11.5³  
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If !lR5
	oBtnEst:SetDisable(.F.)
	SetKey(5,oBtnEst:bAction)	
EndIf
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ljxDIcms  ³ Autor ³ Vendas Clientes       ³ Data ³ 09/09/94 ³±±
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
Function ljxDIcms( nEl,		nDif,		nBase,	cOrigem,;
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
	nPerRet := LjxDVerIcm( nEl )
ElseIf Upper(cOrigem) == "CONDPAG"
	If SF4->F4_INCIDE == "S"
		nBase += nVlrIpi
	EndIf
	nBase *= Iif(SF4->F4_BASEICM>0,SF4->F4_BASEICM/100,1)
	nPerRet := LjxDVerIcm( nEl,nBase,SF4->F4_CODIGO )
Else
	nBase *= Iif(SF4->F4_BASEICM>0,SF4->F4_BASEICM/100,1)
	nPerRet := LjxDVerIcm( nEl,nBase,SF4->F4_CODIGO )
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
±±³Fun‡„o    ³LjxDVerIcm³ Autor ³ Vendas Clientes       ³ Data ³ 09/09/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Rotina de Verifica‡„o da Porcentagem de ICM                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Sigaloja                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDVerIcm( nEl,	nBase,	cTes,	cProduto )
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
±±³Fun‡„o    ³LjxDNota  ³ Autor ³ Vendas Clientes       ³ Data ³ 11.02.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Achoice para numero e serie da nota fiscal                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observa‡Æo³ Incluido o controle de TTS solicitado pelo Wilson 14/01/98 ³±±
±±³          ³ para tratamento do SQL. (Aline)                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDNota(	cMvSerie	, nCheck		, lImpCupFis	, nQtdNotas		,;
					aNotas		, cNumFiscal	, lCriaSerie	, nItensVenda	,;
     				nMaxItens	, lTicket		, cDocSerie		, lVendaCup		,;
     				nTamDoc 	, lDavPre		, cDocFo)  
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
Local cMV_TPNRNFS	:= LjTpNrNFS()	 		// Retorno do parametro MV_TPNRNFS, utilizado pela Sx5NumNota() de onde serah controlado o numero da NF  1=SX5  2=SXE/SXF  3=SD9
Local cFilSx5		:= If(FindFunction("LjFilSX5"),LjFilSX5(),xFilial("SX5")) // Retorna Filial SX5
Local lContrFol		:= .F.					// Controle de Folios 
Local lLJXNUMDOC 	:= ExistBlock("LJXNUMDOC")	//Controla se o ponto de entrada LJXNUMDOC existe (Loc. PAR)
Local lSelNumPadrao := .T.                    	//Controla se a selecao do numero do documento e pela forma padrao(.T.) ou pelo PE LJXNUMDOC  
Local xRet		 								//Retorno do PE LJXNUMDOC


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Controle de Formularios ³
//³Localizacoes: Chile,Colombia  - F1CHI  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCFolLocR5:= GetRpoRelease ("R5") .AND. ;
                   	SuperGetMv("MV_CTRLFOL",,.F.) .AND. ;
                    cPaisLoc$"CHI|COL" .AND.;                                                                       
                    !lFiscal


DEFAULT nTamDoc		:= TamSx3("L1_DOC")[1]		// Tamanho do campo L1_DOC - melhorar performance
DEFAULT lTicket     := .F.
DEFAULT lVendaCup	:= .T.
DEFAULT lDavPre		:= .F.						// Informa se foi chamada de uma Pre Venda ou Dav                             

If lFiltSer == Nil
	lFiltSer	:=	ExistBlock("LJ010FILT")
Endif

DEFAULT cNumFiscal  := Space(TamSX3("L1_DOC")[1])
DEFAULT lCriaSerie  := .F.                               

DEFAULT cDocFo		:= ""						//Numero de Nota definida pelo usuário no inicio da venda - Release 11.5 - Chile - F1CHI 

lContrFol	:= 	!IsInCallStack("LJ7PREPORC") .AND. SF1->(FieldPos("F1_NUMAUT")) > 0 .And.;
				SF1->(FieldPos("F1_CODCTR")) > 0 .And.	SF2->(FieldPos("F2_NUMAUT")) > 0 .And.;
				SF2->(FieldPos("F2_CODCTR")) > 0 .And. SF2->(FieldPos("F2_LIMEMIS")) > 0 .And.;
				SF3->(FieldPos("F3_NUMAUT")) > 0 .And. SF3->(FieldPos("F3_CODCTR")) > 0 .And.;
				GetNewPar("MV_CTRLFOL",.F.)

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
If SuperGetMV("MV_LJNFSXE") .AND. !lDavPre 
	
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
	If !(nModulo == 12  .AND. cMV_TPNRNFS == "3") 
		//Quebra de Notas
		For nX := 1 to nQtdNotas                  
			If cMV_TPNRNFS == "3" .And. nModulo == 5
				cNumNota := MA461NumNf( .T., cSerie )
	    	Else		
				cNumNota := NxtSX5Nota( cMvSerie,, SuperGetMV("MV_LJNRNFS",.F.,"2"))
	        Endif
	        				
            cNumNota := PadR( cNumNota , nTamDoc )           							// --> Incluso  LAVOR  (Tratamento tamanho Nota Fiscal)
			If LjValNota(cSerie,cNumNota) // Validar as Bases
				cNumNota := PadR( cNumNota, nTamDoc )       							// --> Alterado LAVOR  (Tratamento tamanho Nota Fiscal)
				aAdd(aNotas,{cMvSerie,cNumNota})
			EndIf
		Next nX 
	Else
		For nX := 1 to nQtdNotas 
            cNumNota := PadR( MA461NumNf( .T., cMvSerie ) , nTamDoc )           							// --> Incluso  LAVOR  (Tratamento tamanho Nota Fiscal)
			aAdd(aNotas,{cMvSerie,cNumNota})
		Next nX
	Endif
	
	// Controle de Folios
	If lContrFol
		lRetorno := ChkFolURU(	cFilAnt	, cSerie	, cNumNota, 	Nil,;
								.F.		, Nil		 )
	Else
		lRetorno := .T.
	EndIf
	
ElseIf cPaisLoc == "BRA" .OR. !SuperGetMV("MV_SEQESPE",,.F.)	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para Decreto 8345 - Localizacao Paraguai			  ³
	//³ IMPORTANTE: Nao habilitar para outros paises 						  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If cPaisLoc == "PAR" .AND. lLJXNUMDOC
	    xRet  := ExecBlock("LJXNUMDOC",.F.,.F., {cMvSerie})
	    If ValType(xRet) == "A" .AND. Len(xRet) > 0 .AND. Len(xRet[1]) == 2   
	       aNotas  := AClone(xRet)
	       
		   cSerie 	:= aNotas[1,1]
		   cNumNota := aNotas[1,2]
			
		   lRetorno := LjValNota(cSerie,cNumNota)	   	       
		   
		   lSelNumPadrao  := .F.
	    Else
	       lSelNumPadrao  := .T.
	    EndIf
	EndIf
	
	If lSelNumPadrao	
		If Empty(cMvSerie)
			If lFiltSer
				cFiltSer :=	ExecBlock("LJ010FILT",.F.,.F.)
			Endif  
			
			While .T.
				DbSelectArea("SX5")
				DbSeek( cFilSx5+"01" )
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
						DbSeek( cFilSx5+"01" )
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
					oQual:bLDblClick := {|| aSerNF:=LjxDx5Troca(oQual:nAt,@aSerNF),oQual:Refresh() }
				EndIf
				oQual:SetArray(aSerNF)
				oQual:bLine := { || {aSerNf[oQual:nAT,1],aSerNf[oQual:nAT,2]}}
				DEFINE SBUTTON FROM 51,78 TYPE 1 ACTION (lRetorno := LjValNota(aSerNf[oQual:nAt,1],aSerNf[oQual:nAt,2]),nOpca := 1,;
				Iif(iif(lRetorno,ljxDANf(oQual,aSernf),Iif(SuperGetMV("MV_LJSGNUM"),LjxDSugNum(@aSerNF,oQual:nAt,oQual),.F.)),;
				oDlgLojaNota:End(),nOpca:=0)) ENABLE OF oDlgLojaNota
				DEFINE SBUTTON FROM 51,107 TYPE 2 ACTION (lRetorno := .F.,oDlgLojaNota:End()) ENABLE OF oDlgLojaNota
				ACTIVATE MSDIALOG oDlgLojaNota CENTERED
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Cancelada a escolha da Serie³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lRetorno
					lVendaCup := .F.
				EndIf
			Else
				If !Empty(cFiltSer)
					SX5->(DbSetFilter({|| Trim(X5_CHAVE)$cFiltSer },"Trim(X5_CHAVE)$'"+cFiltSer+"'"))
				Endif
				DEFINE MSDIALOG oDlgLojaNota TITLE STR0113 From 10,30 To 17,58; // Numeracao N.Fiscal
				STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF If(cProg == "LOJA701",oDlgVA,oDlgLojaNota)
				
				DEFINE TIMER oTimer INTERVAL nTimeOut*1000 ACTION (lTimeOut:=.T.,oTimer:End(),oDlgLojaNota:End())  OF oDlgLojaNota
				@ 1, 2 TO 30, 108 OF oDlgLojaNota PIXEL
				
				@ 7, 5 SAY STR0114 SIZE 22, 7 OF oDlgLojaNota PIXEL //N.Fiscal
			
				@ 6, 25 MSGET cSerie  PICTURE "!!!";
				VALID IIf(lTimeout,.T.,LjxDVlSer(cSerie,@cNumNota)) F3 "01";
				SIZE 15, 10 OF oDlgLojaNota PIXEL
			
				@ 6, 55 MSGET oNFClie VAR cNumNota PICTURE PesqPict("SF2","F2_DOC");
				VALID LjxDZera(@cNumNota) ;
				SIZE 47, 10 OF oDlgLojaNota PIXEL
			
				DEFINE SBUTTON FROM 31,42 TYPE 1 ACTION If(LjxDNFisca(@cNumNota,,,@cSerie).AND. LjValNota(cSerie,cNumNota),;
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
			If lRetorno .AND. ExistBlock("LJ010SNF")
				lRetorno := ExecBlock("LJ010SNF",.F.,.F.)
			EndIf
		
		Else
			If lCFolLocR5 .AND. !Empty(cDocFo)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Release 11.5 - Controle de Formularios ³
				//³Se o numero da nota foi definida		  ³
				//³pelo usuario no inicio da venda 		  ³
				//³via controle de formularios .   		  ³
				//³Paises:Chile/Colombia  - F1CHI 		  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cNumNota:=cDocFo
			Else
				DbSelectArea("SX5")
				DbSeek(cFilSx5+"01"+cMVSerie)
				IF Eof()
					HELP(" ",1,"ERROSERIE")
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
			EndIf			
			cSerie := cMvSerie
			lRetorno := LjValNota(cSerie,cNumNota)
		EndIf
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
	
	// Controle de Folios
	If lRetorno .AND. lContrFol 
		lRetorno := ChkFolURU(	cFilAnt	, cSerie	, cNumNota, 	Nil,;
								.F.		, Nil	)
	EndIf
	
	IF lRetorno
		DbSeek( cFilSx5+"01"+cSerie )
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
			cFiltSer :=	ExecBlock("LJ010FILT",.F.,.F.)
		Endif  
		If !lNFManual		
		   While .T.
			  DbSelectArea("SX5")
			  DbSeek( xFilial("SX5")+"AC"+"NF " )
			  aSerNf	:= {}
			  lTudo   := .T.
			  While xFilial("SX5")+"AC" == X5_FILIAL+X5_TABELA			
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
					DbSeek( xFilial("SX5")+"AC"+"NF " )
					While xFilial("SX5")+"AC"+"NF " == X5_FILIAL+X5_TABELA+Substr(X5_CHAVE,1,3)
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
		   VALID   If(lTimeout,.T.,LjxDVlSer(cSerie,@cNumNota, .T.));
		   SIZE 15, 10 OF oDlgLojaNota PIXEL		
		Else		   
		   @ 6, 25 MSGET cSerie  PICTURE "!!!";
		   VALID   If(lTimeout,.T.,LjxDVlSer(cSerie,@cNumNota, .T.)) F3 "CHA";
		   SIZE 15, 10 OF oDlgLojaNota PIXEL
		EndIf
			
		@ 6, 55 MSGET oNFClie VAR cNumNota	 PICTURE PesqPict("SF2","F2_DOC");
		VALID LjxDZera(@cNumNota) ;
		SIZE 47, 10 OF oDlgLojaNota PIXEL
			
		DEFINE SBUTTON FROM 31,42 TYPE 1 ACTION If(LjxDNFisca(@cNumNota,,,@cSerie).AND. LjValNota(cSerie,cNumNota),;
		(lRetorno := .T.,nOpca := 1, cDocSerie := "NF "+ cSerie,oDlgLojaNota:End()),;
		nOpca:=0);
		ENABLE OF oDlgLojaNota
		
		DEFINE SBUTTON FROM 31,73 TYPE 2 ACTION (lRetorno := .F.,oDlgLojaNota:End()) ENABLE OF oDlgLojaNota
			
		ACTIVATE TIMER oTimer
		ACTIVATE MSDIALOG oDlgLojaNota CENTERED
				
		If lRetorno .AND. ExistBlock("LJ010SNF")
			lRetorno := ExecBlock("LJ010SNF",.F.,.F.)
		EndIf
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se o tamanho da serie for menor ou igual a 3, assume-se que nao foi  ³
		//³ gravado o tipo do documento(NF ,NFO, NFR, etc).Assumir NF como padrao³		
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	    cDocSerie  := "NF " + Padr(cMVSerie,nTamSerie)   
		DbSelectArea("SX5")
		DbSeek(xFilial()+"AC"+cDocSerie)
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
		
		lRetorno := LjValNota(cSerie,cNumNota)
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
	
	// Controle de Folios
	If lRetorno .AND. lContrFol
		lRetorno := ChkFolURU(	cFilAnt	, cSerie	, cNumNota, 	Nil,;
								.F.		, Nil		 )
	EndIf

	IF lRetorno
		If DbSeek( xFilial("SX5")+"AC"+cDocSerie )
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
±±³Fun‡„o    LjxDX5Troca³ Autor ³Vendas Clientes        ³ Data ³26/03/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Da get no numero da nota fiscal e na serie                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDX5Troca(nIt,aSerNF)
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
±±³Fun‡Æo    ³ljxDSugNum³ Autor ³ Vendas Clientes       ³ Data ³ 12/08/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Sugere proximo numero de nota corretamente                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ljxDSugNum                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Array com numero e serie                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Sigaloja                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ljxDSugNum(aSerNf,nItem,oQual)
Local nTamL1_DOC	:= TamSx3("L1_DOC")[1]		// Tamanho do campo L1_DOC
Local cNota 		:= STRZERO(0,nTamL1_DOC)	// Inicializacao do numero da nota
Local cFilSx5		:= If(FindFunction("LjFilSX5"),LjFilSX5(),xFilial("SX5"))  // Retorna Filial SX5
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
±±³ Fun‡…o   ³LjxDVlSer ³ Autor ³ Vendas Clientes       ³ Data ³ 11.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Validar a serie da Fatura                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LjxDVlSer( cSerie, cNumNota, lSeqEspecie )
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
	   Help(" ",1,"LJ010SERIE")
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
±±³Fun‡…o    ³ LjxDZera    ³ Autor ³ Vendas Clientes    ³ Data ³ 12/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Agrega ceros a la izquierda de la variable que se ingresa  ³±±
±±³          ³ como parametro. Para ser usada en las entradas de ciertos  ³±±
±±³          ³ campos                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  LjxDZera ( @cCaptura )                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDZera(cCaptura)

If !Empty(cCaptura)
	cCaptura:=StrZero(val(cCaptura),LEN(cCaptura))
Endif

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ LjxDNFisca  ³ Autor ³ Vendas Clientes    ³ Data ³ 11.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Validar o n£mero da Fatura                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LjxDNFisca(cNFiscal,cPreNF,cSecNF,cSerie)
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
	If (ExistBlock("LJ010SER"))
		lRet := ExecBlock("LJ010SER",.F.,.F.,{cSerie,cNFiscal})
	EndIf
Endif

RestArea(aArea)

Return( lRet )     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ljxDANf   ³ Autor ³ Vendas Clientes       ³ Data ³ 18/08/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Atualiza numero de nota e serie                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ljxDANf                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Sigaloja                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ljxDANf(oQual,aSerNf,cSer,cNot)
Local lRet := .F.											//Retorno da funcao

If LjValNota(aSerNf[oQual:nAT,1],aSerNf[oQual:nAT,2])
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
±±³Fun‡ao    ³LJxDImpCli  ³ Autor ³Vendas Clientes        ³ Data ³ 12/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprimir o codigo, descricao e status da analise de credito  ³±±
±±³          ³ do cliente no rodape da tela da Venda Balcao.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJxDImpCli(ExpC1,ExpC2,ExpN3,ExpC4,ExpL5)                    ³±±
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
Function LJxDImpCli( cCodCli, cCodLoj, nFolder, cMotivo )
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
// sendo chamada da funcao LjCreCli, e nao chama a mesma novamente.
@ 136,02 SAY oNomeCli VAR SA1->( RTrim( A1_COD ) + ' - ' + RTrim( A1_NOME ) ) + ' - ' +;
 IIf( cMotivo == NIL, SA1->( LJxDImpStatus( A1_COD, A1_LOJA ) ), cMotivo )  ;
SIZE 290,08 OF oFolder:aDialogs[nFolder] PIXEL FONT oFonte COLOR CLR_HBLUE

oNomeCli:Show()

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³LJxDImpStatus  ³ Autor ³Vendas Clientes     ³ Data ³ 02/07/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Buscar o status da analise de credito do cliente.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJxDImpStatus(ExpC1,ExpC2)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do cliente para criterio da analise de credito³±±
±±³          ³ ExpC2 = Codigo da loja do cliente para analise de credito    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJxDImpStatus( cCliente, cLoja )
Local cStatus												//Status

cStatus := ""

LjCreCli( cCliente, cLoja, , , , @cStatus )

Return( cStatus )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ljxDIss	³ Autor ³ Vendas Clientes       ³ Data ³ 06/05/9  ³±±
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
Function ljxDIss(nVlrTot,lRecalcula,nTxDescIss,nTxJurIss,lDifer)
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
±±ºPrograma  ³LjxDIPI   ºAutor  ³ Vendas Clientes     º Data ³  11/04/97   º±±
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
Function LjxDIPI(	nPrcTab		, nQuant	, nDesc		, nDescNF	,;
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
						LjxeValPre(@nPrcTab, cProduto, /*cCliente*/, /*cLoja*/)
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
±±³Fun‡„o    ³LjxDPreco ³ Autor ³ Vendas Clientes       ³ Data ³ 06.06.94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega preco de venda de acordo com tabela.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDPreco(cOrigem)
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
           If (Len(aTesImpInf) == 0 .OR. !lCalcImp .OR. LjxDImpZero(aTesImpInf)) .AND.;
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
±±³Fun‡„o    ³LjxDCbPag ³ Autor ³ Vendas Clientes       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta Combo-Box com as opcoes de pagamento                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³LjxDCbPag()                               	          	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Array com as condicoes cadastradas                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Sigaloja                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDCbPag(aCondicoes)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a condicao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCondicoes := LjxDCondP(aCondicoes)

If !(cPaisLoc $ "EUA|POR") .OR. !lLayAway
	AAdd(aCondicoes, ("CN " + " - " + STR0116 ))  //"Condicao Negociada"
Endif
Return aCondicoes

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjxDValP  ³ Autor ³ Vendas Clientes       ³ Data ³ 16.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida a parcela digitada considerando multi-moeda          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDValP(nValor,nValAteP,nValTot,cMoedaTit)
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
±±³Fun‡„o	 ³LjxDCbFrm ³ Autor ³Vendas Clientes        ³Data  ³ 12.11.02 ³±±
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
Function LjxDCbFrm(cComboPag,		oPgtos,		aPgtos,		dDataEmis,;
					dDataForm,		aTmpPgtos)

Local lRet     := .T.					// Retorno da funcao

If FunName() == "LOJA220" .AND. ExistBlock("LJ220DATE")
	lRet := ExecBlock("LJ220DATE",.F.,.F.,{dDataEmis,dDataForm,cComboPag,"COMBOPAG",oListForma,aFormas})
	If lRet
		aFormas[oListForma:nAT][01] := dDataForm	 
		aFormas[oListForma:nAT][12] := dDataEmis
	Else
		aFormas[oListForma:nAT][01] := aTmpFormas[oListForma:nAT][01]
		aFormas[oListForma:nAT][12] := aTmpFormas[oListForma:nAT][12]
		dDataForm := aTmpFormas[oListForma:nAT][01]
		dDataEmis := aTmpFormas[oListForma:nAT][12]
	Endif
ElseIf FunName() == "LOJA010" .AND. ExistBlock("Lj010DATE")
	lRet := ExecBlock("Lj010DATE",.F.,.F.,{dDataEmis,dDataForm,cComboPag,"COMBOPAG",oPgtos,aPgtos})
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
±±³Fun‡„o	 ³LjxDDtEmis ³ Autor ³Vendas Clientes        ³Data  ³12/11/02   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da data de emissao do cheque                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := LjxDDtEmis(ExpD1,ExpD2,ExpC1,ExpO1,ExpA1)          ³±±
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
Function LjxDDtEmis(	dDataEmis,		dDataForm,		cComboPag,		oPgtos,;
						aPgtos	)

Local lRet := .T.						// Retorno da funcao


If FunName() == "LOJA220" .AND.  ExistBlock("LJ220DATE")
	lRet := ExecBlock("LJ220DATE",.F.,.F.,{dDataEmis,dDataForm,cComboPag,"DDATAEMIS",oListForma,aFormas})
ElseIf FunName() == "LOJA010" .AND. ExistBlock("Lj010DATE")
	lRet := ExecBlock("Lj010DATE",.F.,.F.,{dDataEmis,dDataForm,cComboPag,"DDATAEMIS",oPgtos,aPgtos})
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
±±³Fun‡„o	 ³LjxDVldGet   ³ Autor ³Vendas Clientes        ³Data  ³29/01/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza a validacao do valor informado pelo usuario no        ³±±
±±³          ³ TWBrowse.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := LjxDVldGet()                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 := .T. para o dado valido e .F. para o dado invalido    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja      	     									     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function LjxDVldGet()
Local lRet := .T.						// Retorno da funcao

If M->CELL <= 0
	lRet := .F.
EndIf
Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³LjxDSerArg   ³ Autor ³Vendas Clientes        ³Data  ³03/02/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Indica a serie da fatura/cupom fiscal dependendo do tipo de   ³±±
±±³          ³ cliente(Loc. Argentina)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := LjxDSerArg()                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1 := Serie                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja      	     									     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LjxDSerArg()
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
±±³ Função    ³ LjxDAbISS   ³ Autor ³ Vendas Clientes    ³ Data ³ 09/12/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descrição ³ Faz a verificação se o valor do ISS deve ser abatido no      ³±±
±±³           ³ valor total da venda.                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function LjxDAbISS()
Local cBCliente := ""				// Cliente
Local cBLoja    := ""				// Loja

If FunName() == "LOJA220"
	cBCliente := cCliente
	cBLoja    := cLojaCli
ElseIf FunName() == "LOJA701"
	cBCliente := M->LQ_CLIENTE
	cBLoja    := M->LQ_LOJA
ElseIf FunName() == "LOJA020"
	cBCliente := SL1->L1_CLIENTE
	cBLoja    := SL1->L1_LOJA
Else
	Return .F.
EndIf

SA1->(DbSetOrder(1))
SA1->(MsSeek(xFilial("SA1") + cBCliente + cBLoja))

Return ( SA1->A1_RECISS == "1" .AND. GetNewPar("MV_DESCISS", .F.) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³LjxDImpZero    ³ Autor ³Vendas Clientes     ³ Data ³ 02/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica se o TES possui imposto com aliquota 0%             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LjxDImpZero (aTesImpInf)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJXFUND                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDImpZero(aTesImpInf)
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
±±³Fun‡„o    ³LjxDSer   ³ Autor ³ Vendas Clientes       ³ Data ³ 25.05.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consistencia de Localizacao / Numero de Serial              ³±±
±±³          ³utilizado na consistencia do L2_Nserie                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±                                     
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDSer()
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
±±ºPrograma  ³LjSenSupTEFºAutor  ³Vendas Clientes     º Data ³  27/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se solcita senha para cancelamento TEF, no meio da  º±±
±±º          ³impressao do comprovante TEF.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjSenSupTEF()
Local lSenhaSup := SuperGetMV("MV_LJCSETE",,.F.)			// Defise se solcita senha para cancelar TEF
Local lRet		:= .T.										// Retorno da Funcao
Local cSenhaSup	:= Space(20)								// Senha digitada do supervisor
Local cBitMap	  := "LOGIN"								// Bitmap utilizado na caixa de dialogo
Local oDlgSenha												// Objeto de tela
Local oBmp1													// Objedo de imagem
Local cCaixaAtu	:= cUserName								// Caixa Atual
Local aArea		:= GetArea()								// Guarda a area
Local cCaixaSup	:= ""										// Caixa superior
Local cSenhaAnt	:= cSenha									// Senha do caixa atual
Local cUserIDOld:= ""

If lSenhaSup

	LjWriteLog( LOG_TEF + SL1->L1_NUM + '.TXT', "Parametro MV_LJCSETEF esta habilitado. Usuario: " + cUserName )

	If GetRpoRelease ("R5")

		cUserIDOld := __cUserID

		If FWAuthSuper(@cCaixaSup)

			LJSenhaSup( 	cSenhaSup, Nil, @cCaixaSup, Nil, ;
							Nil		 , Nil, .T.	,		.T. )
		Else
			lRet := .F.
		EndIf
                                                                                    
		__cUserID := cUserIDOld
		PswOrder( 2 )
		PswSeek( __cUserID )

	Else

		cCaixaSup := PadR( cCaixaSup, 15, " " )
	                                                                                                
		cTitle := STR0129 		// Autorizacao: Cancelamento TEF
	
		DEFINE DIALOG oDlgSenha TITLE cTitle FROM 20, 20 TO 225,310 PIXEL 
	
			@ 0, 0 BITMAP oBmp1 RESNAME cBitMap oF oDlgSenha SIZE 50,140 NOBORDER WHEN .F. PIXEL
			
			@ 05,55 SAY STR0130	PIXEL						                   // Caixa Atual
			@ 15,55 MSGET cCaixaAtu WHEN .F. PIXEL SIZE 80,08
			
			@ 30,55 SAY STR0131 PIXEL							               // Caixa Superior
			@ 40,55 MSGET oGetSup VAR cCaixaSup WHEN .T. PIXEL SIZE 80,08
			
			@ 55,55 SAY STR0132 PIXEL                                          // Senha Superior
			@ 65,55 MSGET oGetSenha VAR cSenhaSup PASSWORD PIXEL SIZE 40,08 Valid LJSenhaSup( 	cSenhaSup, Nil, @cCaixaSup, Nil, ;
																								Nil		 , Nil, .T. ) .AND. LjConfSup( cCaixaSup, cCaixaAtu )
																								
			
			DEFINE SBUTTON FROM 85,75  TYPE 1 ACTION ( IIF( !lRet .OR. Empty(cSenhaSup), lRet := LJSenhaSup( 	cSenhaSup, Nil, @cCaixaSup, Nil, ;
																												Nil		 , Nil, .T. ), .T. ), ;
																												oDlgSenha:End() ) ENABLE OF oDlgSenha
			DEFINE SBUTTON FROM 85,105 TYPE 2 ACTION { || lRet := .F., oDlgSenha:End() } ENABLE OF oDlgSenha
		
		ACTIVATE MSDIALOG oDlgSenha CENTERED ON INIT ( IIf( Type( "lUsaLeitor" ) == "L" .AND. lUsaLeitor, LeitorFoco( nHdlLeitor, .T. ), NIL ) )
	
		cUserName := cCaixaAtu
	EndIf
Else
	LjWriteLog( LOG_TEF + SL1->L1_NUM + '.TXT', "Parametro MV_LJCSETEF NAO esta habilitado. Usuario: " + cUserName )
EndIf
RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjConfSup ºAutor  ³Vendas Clientes     º Data ³  30/08/07   º±±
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
Static Function LjConfSup( cCaixaSup, cCaixaAtu )
Local lRet 		:= .F.				// Retorno da funcao
Local nPos1		:= 0				// Posicao do array
Local nPos2 	:= 0				// Posicao da array
Local aUsers    := NIL				// Retorna todos os usuarios   
Local cCodCxSup := ""		        // Codigo do caixa superior informado no parametro cCaixaSup
Local cCodCxSpA := ""               // Codigo do superior do caixa atual (parametro cCaixaAtu)

If GetRpoRelease ("R5")
	aUsers := NIL   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³OBTER CODIGO DO USUARIO CAIXA SUPERIOR³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	PswOrder(2)
	If PswSeek (cCaixaSup,.T.)
		cCodCxSup := PswId () 
	Endif
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³OBTER CODIGO DE CAIXA SUPERIOR DO USUARIO CAIXA ATUAL³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	PswOrder(1)   		
	If PswSeek (cCaixaAtu,.T.)
		cCodCxSpA := StrToKArr(PswRet(1)[1][11],"|")[1]
		If cCodCxSup == cCodCxSpA .OR. cCodCxSup == "000000"		
			If !Empty(LOG_TEF)
				LjWriteLog( LOG_TEF + SL1->L1_NUM + ".TXT", "Usuario: " + cCaixaAtu + " Cancelou a transacao TEF. Autorizado por: " + cCaixaSup)
			EndIf
			lRet := .T.			
		Endif			
	EndIf	
	
Else
    aUsers:= AllUsers()			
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

Endif


Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxDInfCGCºAutor  ³  Vendas Clientes   º Data ³  26/10/07   º±±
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
Function LjxDInfCGC(cCliente, cLojaCli,	lDadosInf)
Local cRet 		:= ""					// String de Retorno da funcao
Local aRetCli 	:= {}					// Codigo e Loja do cliente
Local cParCgc	:= ""					// Variavel criada para enviar cgc

DEFAULT lDadosInf	:= .F.
DEFAULT cCliente  := SuperGetMV("MV_CLIPAD")
DEFAULT cLojaCli  := SuperGetMV("MV_LOJAPAD")
aRetCli 	:= LjxDCliente(cCliente, cLojaCli)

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
		cRet := LjxDTelaCGC()
		lDadosInf	:= .T.
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso tenha cliente cadastrado, pega o CGC do cadastro³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SA1")
		DbSetOrder(1)
		If DbSeek( xFilial("SA1") + aRetCli[1] + aRetCli[2] )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Executa a tela para perguntar o CGC³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cNomeCli 	:= IF(Empty(SA1->A1_NOME)  	,SPACE(TamSX3("A1_NOME")[1])   ,AllTrim(SA1->A1_NOME))
			cEndCli  	:= IF(Empty(SA1->A1_ENDENT)	,SPACE(TamSX3("A1_ENDENT")[1]) ,AllTrim(SA1->A1_ENDENT))
			cParCgc		:= IF(Empty(SA1->A1_CGC)	,SPACE(TamSX3("A1_CGC")[1]) 	,AllTrim(SA1->A1_CGC))						
				
			cRet := LjxDTelaCGC(cParCgc,cNomeCli,cEndCli)
				
			lDadosInf	:= .T. 	
		EndIf
	EndIf
EndIf

Return (cRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjRetNomeCºAutor  ³  Vendas Clientes   º Data ³  26/10/07   º±±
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
Function LjRetNomeC()
Return( cNomeCli )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjRetEndCliº Autor³  Vendas Clientes   º Data ³  17/03/09   º±±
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
Function LjRetEndCli()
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
Function LjxDTelaCGC( cCgcCli, cNome, cEnd )
Local lCont	:= .F.						// Continua apos digitar CGC
Local oDlg								// Objeto da Tela
Local oCgc								// Objeto para digitar o CGC
Local oNome								// Objeto para digitar o Nome do Cliente
Local oEnd								// Objeto para digitar o Endereço do Cliente
Local oTPanel                           // Cria o Panel para digitacao dos dados
Local oFontText							// Fonte do texto
Local oPlaca								// Objeto para digitar a Placa
Local oKm									// Objeto para digitar a Quilometragem
Local nTamTela	:= 420						// Tamanho padrão da tela
Local nAltBotao	:= 35						// Altura padrão do botão
Local lUsaPaf	:= LjNfPafEcf(SM0->M0_CGC)	//sinaliza se utiliza PAF-ECF 

DEFAULT cCgcCli  := SPACE(TamSX3("A1_CGC")[1])
DEFAULT cNome    := SPACE(TamSX3("A1_NOME")[1])
DEFAULT cEnd     := SPACE(TamSX3("A1_ENDENT")[1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre tela para digitar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oBold	BOLD
DEFINE FONT oFontText NAME "Courier New" SIZE 09,20

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta Tamanho da Tela e posicao do botao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaPaf 
	nTamTela 	:= 540
	nAltBotao	:= 97
EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³"INFORME O CPF / CNPJ PARA IMPRESSÃO"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg TITLE STR0136 FROM 323,412 TO nTamTela,738 PIXEL STYLE DS_MODALFRAME STATUS
	
	oTPanel := TPanel():New(0,0,"",oDlg,NIL,.T.,.F.,NIL,NIL,170,060,.T.,.F.)
	oTPanel:Align := CONTROL_ALIGN_ALLCLIENT
	
	//"Digite abaixo:"
	@ 003,007 SAY   STR0200            SIZE 050, 007 OF oTPanel PIXEL //"CPF/CNPJ"            
	@ 010,007 MSGET oCgc  VAR cCgcCli  SIZE 150,10 FONT oFontText OF oTPanel PIXEL
              
If lUsaPaf
	@ 023,007 SAY   STR0201            SIZE 050, 007 OF oTPanel PIXEL //"Cliente"
	@ 030,007 MSGET oNome VAR cNome    SIZE 150,10 FONT oFontText OF oTPanel PIXEL
	
	@ 043,007 SAY   STR0202            SIZE 050, 007 OF oTPanel PIXEL //"Endereco" 	
	@ 051,007 MSGET oEnd  VAR cEnd     SIZE 150,10 FONT oFontText OF oTPanel PIXEL
	
	//PAF-ECF: Quando template de Posto deve imprimir Placa/Km no Cupom Fiscal 
	If HasTemplate("PCL")
		cPlaca   := SPACE(7)
		cKm	     := SPACE(15) 

		@ 063,007 SAY   STR0247            	SIZE 050, 007 OF oTPanel PIXEL //"Placa:" 	
		@ 071,007 MSGET oPlaca  VAR cPlaca 	SIZE 050,10 FONT oFontText OF oTPanel PIXEL			
		
		@ 063,077 SAY   STR0248            	SIZE 050, 007 OF oTPanel PIXEL //"Quilometragem(KM):" 	
		@ 071,077 MSGET oKm  	VAR cKm		SIZE 050,10 FONT oFontText OF oTPanel PIXEL				
	EndIf				
	
	@ 085,007 SAY   STR0238  SIZE 150, 007 COLOR CLR_RED FONT oBold OF oTPanel PIXEL //"Imprime dados no cupom fiscal?"			
EndIf

DEFINE SBUTTON FROM nAltBotao, 104 TYPE 1 ENABLE OF OTPANEL ACTION (LCONT := .T. , IIF(LJXDVALCGC(@CCGCCLI) .AND. LJXDVACAMP(CCGCCLI, CNOME, CEND),ODLG:END(),NIL))
DEFINE SBUTTON FROM nAltBotao, 134 TYPE 2 ENABLE OF OTPANEL ACTION (LCONT := .F. , ODLG:END())						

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
±±ºPrograma  ³LjxDValCGCºAutor  ³  Vendas Clientes   º Data ³  26/10/07   º±±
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
Static Function LjxDValCGC(cCgc)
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
		Else
			lRet := .F.
			cCgc := Space(18)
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
±±ºPrograma  ³LjxDClientºAutor  ³  Vendas Clientes   º Data ³  26/10/07   º±±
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
Static Function LjxDCliente(cCliente, cLojaCli)
Local aRet 		:= {"",""}			// Array com o retorno do cliente e loja
Local aRetPE 	:= {}				// Retorno do ponto de entrada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Sendo Venda Assistida, alimenta as variaveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If		Alltrim(FunName()) $ "LOJA701|LOJA720"    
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
	//³LJRETCLI.                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock( "LJRETCLI" )
		aRetPE := ExecBlock( "LJRETCLI",.F.,.F. )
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
±±³Funcao    ³LjInfoKit ³ Autor ³ Vendas Clientes       ³ Data ³ 26/12/07 ³±±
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
Function LjInfoKit(cCodProd) 
Local aItensKit  := {}										//Array com os produtos do kit (acessorios)
Local nPProd     := 0 										//Posicao do Codigo do produto                        
Local lExecuta	 := .F.										//Indica se sera' ou nao realizado o processamento		
Local xRet		 											//Retorno da funcao		
Local lParm		 := .F.										//Parametro a ser utilizado na funcao LjSB1SLK()
Local lMV_LOJKIT := SuperGetMV("MV_LOJKIT", ,.F.)			//Para,etro que indica se ira' utilizar ou nao o Kit de produtos

If nModulo == 12 .OR. nModulo == 5 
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
Else                                                   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializando as variaveis³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	xRet	 := {} 
	nPProd   := 0
	cProduto := cCodProd
	lParm    := .T.
Endif

If lMV_LOJKIT
	lExecuta := LjSB1SLK( @cProduto, NIL, lParm )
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
				LjAtuAcols(aItensKit)	
			Endif
		Endif	
	Endif
Endif
Return (xRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LjAtuAcols³ Autor ³ Vendas Clientes       ³ Data ³ 26/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Efetua as atualizacoes no aCols                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Funcao: LjInfoKit()                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL														  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjAtuAcols (aItensKit,lGarant)
Local nLinha  		:= 0																		// Utilizada como auxiliar no For
Local nColuna 		:= 0 																		// Utilizada como auxiliar no For
Local nAtual  		:= 0																		// Linha atual do aCols
Local cItem   		:= ""																		// Contem o item que eh mostrado no aCols
Local nPItem  		:= aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LR_ITEM"})                 // Posição item 
Local nPProd  		:= aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LR_PRODUTO"})              // Posição Produto
Local nPQtd   		:= aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LR_QUANT"})                // Posição Quantidade
Local nGarant       := 0
Local lProdOk 		:= .T.																		// Flag que verifica se o item foi deletado	
Local lVAssConc	 	:= If( !lFiscal,.F.,SuperGetMV("MV_LJVACC",,.F.) )							// Indica se o cliente utiliza a Vda Assistida Concomitante
Local lR5			:= GetRpoRelease("R5")    													// Indica se o release e 11.5
Local lSugVen		:= .F.                 														// Utilizada para abrir o form de sugestao de venda
Default lGarant     := .F.

If lR5
	If aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LR_GARANT"}) > 0  				            // Posição Garantia > 0
		nGarant	:= aScan(aHeader,{|x| Upper(Alltrim(x[2])) == "LR_GARANT"})
	EndIf
EndIf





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
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se for Release 11.5  Insere dados da Garantia Estendida no Acols    ³                       
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lR5 .AND. (nGarant > 0) .AND. lGarant
			aCols[nAtual][nGarant]	:= Nil
			aCols[nAtual-1][nGarant]:= aCols[nAtual][nPProd]
        EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizar a variavel n, pois as funcoes fiscais usam ela como referencia                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		n := nAtual
        oGetVA:oBrowse:nAt	:= n
        lSugVen             := IIF(lR5,IIF(Len(aItensKit) > 0,.F.,.T.),.F.)
		
		// Executa funcao padrao para incluir ou alterar o produto
		If !Lj7Prod( .T.,,,,lSugVen )
			If ValType(lVAssConc)=="L" .AND. lVAssConc 
				aCols[nAtual][nPProd] := aItensKit[nLinha][1]
				aCols[nAtual][nPQtd]  := aItensKit[nLinha][2]
			EndIf		 
			If Lj7ValDel()
				lProdOk := .F.
				aCols[nAtual][Len( aHeader )+1]	:= .T.
			EndIf
		Else
			lProdOk := .T.	
		EndIf			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizar a variavel n, pois a funcao LJ7Prod() e' chamada automaticamente como sendo a ultima     ³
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
±±³Funcao    ³LjVldKIT  ³ Autor ³ Vendas Clientes       ³ Data ³ 26/12/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Valida se o produto digitado e' um KIT                      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Funcao: Lj7MontaGD)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL														  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjVldKIT()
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

lRet := LjSB1SLK( @cProduto, NIL, .F. )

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
±±ºPrograma  ³LjxDSelNCCºAutor  ³Venda Clientes      º Data ³  03/05/08   º±±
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
Function LjxDSelNCC(aNCCItens,cModCall,nVTotFrt,nNCCSel  ,;
					aPgtos	)
Local oNCCWindow									// Objetos de telas
Local oFntNCC										// Objetos de telas
Local oFntNCCL										// Objetos de telas
Local oNCCUsada										// Objeto da NCC Usada
Local oNCC											// Objeto da NCC
Local oOk       := LoadBitmap( GetResources(), "LBOK" )		// Objeto do botao OK
Local oNo       := LoadBitmap( GetResources(), "LBNO" )		// Objeto do botao cancela
Local nVlrParc	:= 0 								// Valor das parcelas
Local lLJ7038   := FindFunction("U_LJ7038")			// Ponto de entrada para validar a tela de selecao de NCC
Local lR5		:= GetRpoRelease("R5")    			// Indica se o release e 11.5
Local lAddNCC	:= SuperGetMv("MV_LJLOCNC",,.F.)   // Indica se utiliza funcionalidade para adicionar NCC no momento da Venda
Local oPrefixo										// Objetos de telas
Local oNumero										// Objetos de telas
Local cPrefixo 	:= Space(TamSx3("E1_PREFIXO")[1])  //Prefixo do Título de Crédito 
Local cNumero 	:= Space(TamSx3("E1_NUM")[1])      //Nıunero do Tìtulo de Crèdito
Local aBkpNCC	:= {}                              // Array Backup do aNCCItens
Local aNCCUse	:= {}                              // Array utilizado para montar a tela de Créditos 
Local nX		:= 0                               // Variavél utilizado para montagem dos Arrays
Local oBtn		:= Nil 								// Objetos de telas
Local nAction	:= 0 								// Variavel utilizada para definir validação e 
Local nPos		:= 0								// Variavel utilizada para identificar posicao do Array

DEFAULT cModCall 	:= "LOJ"
DEFAULT aNCCItens 	:= {}
DEFAULT nVTotFrt 	:= 0 
DEFAULT nNCCSel  	:= 0    
DEFAULT aPgtos		:= {}

If cModCall == "FRT"
	nVlrTotal := nVTotFrt
Else
	nVlrTotal := Lj7T_Total(2)
EndIf

If Len(aNCCItens) > 0 
	Aadd(aNCCUse, Array(Len(aNCCItens[1])))
	For nX:=1 to Len(aNCCItens[1])
	
		If ValType(aNCCItens[1][nX]) == "L"
			aNCCUse[1][nX] := .F. 			
		Elseif ValType(aNCCItens[1][nX]) == "N"	
			aNCCUse[1][nX] := 	0				
		Elseif ValType(aNCCItens[1][nX]) == "C"			
			aNCCUse[1][nX] := 	""				
		Elseif ValType(aNCCItens[1][nX]) == "D"			
			aNCCUse[1][nX] := CTOD("")							     
        Endif 

	
	Next nX 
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
                                                    
	If lR5 .AND. lAddNCC 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a tela para selecao das notas de credito                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE MSDIALOG oNCCWindow TITLE STR0141 FROM 10,15 TO 350,580 OF GetWndDEFAULT() PIXEL //"Créditos em aberto"
		
	
			DEFINE FONT oFntNCC  NAME "Ms Sans Serif" BOLD
			DEFINE FONT oFntNCCL NAME "Arial" SIZE 15,20 BOLD
			
			@ 10,02 Say RetTitle("E1_PREFIXO")	OF oNCCWindow SIZE 40,9 PIXEL
			@ 10,40 Say RetTitle("E1_NUM") 		OF oNCCWindow SIZE 40,9 PIXEL			
			@ 20,02 MSGET oPrefixo VAR cPrefixo OF oNCCWindow  SIZE 25,9 PIXEL
			@ 20,40 MSGET oNumero  VAR cNumero  VALID ( If( LjAddNcc(@cPrefixo,@cNumero,@aNCCUse,aNCCItens,@nNCCSel),(oNCC:Refresh(),oNCCUsada:Refresh()),Nil)) OF oNCCWindow  	SIZE 50,9 PIXEL			
			
			oBtn := TBtnBmp2():New( 35,200,26,26,'pmssetabot',,,,{||},oNCCWindow,STR0261,,.T. )  //Informe o Prefixo e Número do título de crédito para utiliza-lo na venda.
			
	
			@ 138,02 TO 159,132 LABEL STR0142 OF oNCCWindow PIXEL //"Total selecionado"
			@ 146,30 SAY oNCCUsada VAR nNCCSel   SIZE 99,10 PIXEL OF oNCCWindow PICTURE PesqPict("SE1","E1_SALDO") RIGHT COLOR CLR_HRED Font oFntNCCL
	
	        If cPaisLoc == "BRA"
			   @ 40,2 LISTBOX oNCC FIELDS HEADER "",STR0143,RetTitle("E1_PREFIXO"),STR0144,STR0145 FIELDSIZES 14, 40,20, 30, 40 SIZE 280,90  PIXEL OF oNCCWindow //"Valor"###"Número"###"Emissão"
	 		Else
			   @ 40,2 LISTBOX oNCC FIELDS HEADER "",STR0146,RetTitle("E1_PREFIXO"),STR0144,STR0145,STR0147,RetTitle("E1_MOEDA") ;
			   FIELDSIZES 14, 45, 20,30, 30, 40, 40 SIZE 280,90  PIXEL OF oNCCWindow //"Vlr. Moeda Venda"###"Valor"###"Número"###"Valor Orig."###"Emissão"###"Moeda Orig."    			
			EndIf   
			
			oNCC:SetArray(aNCCUse)
				
			
			oNCC:bLDblClick := { || If((!aNCCUse[oNCC:nAt,1].AND.nVlrParc<=nVlrTotal).OR.aNCCUse[oNCC:nAt,1],(aNCCUse[oNCC:nAt,1] := ! aNCCUse[oNCC:nAt,1]),),;
									nNCCSel   := 0,;
									If(nVlrParc <= nVlrTotal, aEval(aNCCUse,{|x| nNCCSel   += If(x[1],x[2],0)}), MsgStop(STR0148)) ,; //"Essa NCC não poderá ser selecionada pois a somatória das parcelas já atingiu o valor da venda, verifique as parcelas de pagamento" 
									oNCCUsada:Refresh() }
		    If cPaisLoc == "BRA"									
				oNCC:bLine := { || {If(aNCCUse[oNCC:nAt,1],oOk,oNo),;
									   Transform(aNCCUse[oNCC:nAt,2],PesqPict("SE1","E1_SALDO")),;
									   aNCCUse[oNCC:nAt,9],;
									   aNCCUse[oNCC:nAt,3],;
									   aNCCUse[oNCC:nAt,4]}}

	   		Else
				oNCC:bLine := { || {If(aNCCUse[oNCC:nAt,1],oOk,oNo),;
									   Transform(aNCCUse[oNCC:nAt,2],PesqPict("SE1","E1_SALDO")),;
									   aNCCUse[oNCC:nAt,9],;
									   aNCCUse[oNCC:nAt,3],;               
									   aNCCUse[oNCC:nAt,4],;
									   Transform(aNCCUse[oNCC:nAt,6],PesqPict("SE1","E1_SALDO")),;								               
						               aNCCUse[ oNcc:nAt ][7]}}                                                                               
	   		EndIf								   
	
		DEFINE SBUTTON FROM 145,195 TYPE 1 ACTION ( nAction:=1,oNCCWindow:End()) ENABLE PIXEL OF oNCCWindow
	
		ACTIVATE DIALOG oNCCWindow CENTERED VALID If(lLJ7038,U_LJ7038(),.T.)	
		                                               
		If nAction == 1 

			For nX:=1 to Len(aNCCUse)			
			
				If ( nPos := aScan( aNccItens, { |x| x[9]+x[3] == aNCCUse[nX][9]+ aNCCUse[nX][3] })) > 0 			
			
					aNccItens[nPos][1]:= aNCCUse[nX][1]
			    
				Endif 
		
			Next nX
					
		Endif 
	
	Else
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
			If GetRpoRelease ("R5") .AND.     cPaisLoc$"CHI|COL"
			   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Release 11.5 - Localizacoes ³
				//³Paises:Chile/Colombia-F1CHI ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				@ 2,2 LISTBOX oNCC FIELDS HEADER "",STR0147,STR0144,STR0145,STR0143,STR0010 ;
				FIELDSIZES 14, 40, 55, 30, 40, 25 SIZE 130,83  PIXEL OF oNCCWindow //"Vlr. Moeda Venda"###"Valor"###"Número"###"Valor Orig."###"Emissão"###"Moeda Orig."    					   
			Else
				@ 2,2 LISTBOX oNCC FIELDS HEADER "",STR0147,STR0143,STR0145,STR0147,STR0010 ;
				FIELDSIZES 14, 40, 55, 30, 40, 25 SIZE 130,83  PIXEL OF oNCCWindow //"Vlr. Moeda Venda"###"Valor"###"Número"###"Valor Orig."###"Emissão"###"Moeda Orig."    			
			EndIf	  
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
	
		ACTIVATE DIALOG oNCCWindow CENTERED VALID If(lLJ7038,U_LJ7038(),.T.)

	Endif 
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
±±³Fun‡„o    ³LJTemGeraNOrc ³ Autor ³ Vendas Clientes     ³ Data ³ 24.01.08 ³±±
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
Function LJTemGeraNOrc()

Local lRet     := .F.		//Variavel de Retorno na Funcao
Local cFuncX3  := ""

dbSelectArea("SX3") 
dbSetOrder(2)
If dbSeek("LQ_NUM")
   cFuncX3 := SX3->X3_RELACAO
EndIf

If !Empty(cFuncX3) .AND. "GERANUMORC()" $ UPPER(cFuncX3)
	lRet := .T.
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GeraNumOrc  ³ Autor ³ Vendas Clientes     ³ Data ³ 24.01.08 ³±±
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
Function GeraNumOrc()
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
±±³Fun‡„o    |LjxExcecao  ³ Autor ³ Vendas Clientes     ³ Data ³ 16.12.08 ³±±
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

Function LjxExcecao(lCancel, cAliasTRB)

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
±±³Fun‡„o    |LjxPesqDesc ³ Autor ³ Vendas Clientes     ³ Data ³ 29.01.09 ³±±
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

Function LjxPesqDesc(cAlias2)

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
±±³Fun‡„o    | LjxPosSA1  ³ Autor ³ Vendas Clientes     ³ Data ³ 03.02.09 ³±±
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

Function LjxPosSA1()

Local lRet := .F.

lRet := SA1->(dbSeek(M->A1_FILIAL+M->A1_COD+M->A1_LOJA))

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | LjxMenFis  ³ Autor ³ Vendas Clientes     ³ Data ³ 23/03/09 ³±±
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
FUNCTION LjxMenFis(lFrontMenu)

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
Local lAto1704	:= .F.				//Gera Ato Cotepe
Local cTipo 	:= ""				// indica o filtro por data ou COO
Local lRet		:= .F.
Local cPortaMenu:= ""
Local cPath		:= ""
Local cFile		:= ""    
Local aFile     := {}
Local nCont     := 1
Local lMd5File	:= FindFunction("Md5File") // Verifica se usa Md5 novo
Local lTplAbPend := HasTemplate("PCL") .AND. FindFunction("T_TpPclAPend")   //Indica que esta utilizando o template de posto e a Rotina de Abastecimentos Pendentes 
Local nRet		:= 0
Local cRetorno	:= ""
Local nOpcao	:= 0
Local cChPriv	:= ""
Local cChPubl 	:= ""
Local lEcfOk	:= .T.
Local cSeriePDV	:= ""
Local nHdl 		:= 0
Local nTamanho	:= 0
Local cFileTmp	:= "c:\tmp.txt"
Local nHandle	:= 0   
Local nLnMenu	:= 0					//Controle de Linha dos itens do Menu Fiscal


If !(lMd5File)
	//"O binário está desatualizado. Por favor, realize o update da referência 090818P ou atualize o binário para a referência igual ou superior a 100601A."
	MsgStop(STR0236)
	Return NIL
EndIf

If !AliasInDic( "MDZ" ) .OR. SL1->(FieldPos("L1_PAFMD5")) == 0 .OR. SL1->(FieldPos("L1_SERPDV")) == 0 .OR. ; //Verifica a existencia de alguns campos para validar se aplicou o U_UPDLOJ72 
	SL2->(FieldPos("L2_SERPDV")) == 0 .OR. SL2->(FieldPos("L2_PAFMD5")) == 0
	Alert(STR0257) //"Necessário realizar os procedimentos para execução do U_UPDLOJ72 conforme o Boletim Técnico: Adequação do PAF-ECF para o Roteiro de Análise Funcional"
	Return
EndIf

//PAF-ECF: Não permitir abrir menu fiscal quando cupom fiscal aberto
nRet     := IFStatus(nHdlECF, '5', @cRetorno)
If nRet = 7
	Alert(STR0255) //"Não é permitido acessar o Menu Fiscal durante a emissão de Cupom Fiscal"
	Return Nil
EndIf
          
lEcfOk := !(!LJValGT() .OR. !LjVldSerie())

Default lFrontMenu := .F.

If !(lFrontMenu) .AND. LJProfile(3) .AND. !(nModulo == 12)

	LjMsgRun( STR0155,, { || lRet := LjxMenAbrECF(@cPortaMenu) } ) //"Aguarde. Abrindo a Impressora Fiscal..."

	If !(lRet)
		Return NIL
	EndIf

EndIf

	DEFINE MSDIALOG oDlg TITLE STR0156 FROM 0,0 TO 290,255 PIXEL //"Menu Fiscal" //COM SPEDFISCAL, DEIXAR O TAMANHO DEFAULT E O MENU FIXO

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
	
	nLnMenu := 066
	
	If !SuperGetMv("MV_LJPRVEN",,.T.) 
		nLnMenu := nLnMenu + 8		
		@ nLnMenu,004 SAY   STR0166    SIZE 100, 008 OF oTPane1 PIXEL //"10 - DAV Emitidos"
	EndIf

	nLnMenu := nLnMenu + 8
    @ nLnMenu,004 	SAY	STR0167    SIZE 100, 008 OF oTPane1 PIXEL //"11 - Identificação do PAF-ECF"	
	nLnMenu := nLnMenu + 8
	@ nLnMenu,004 		SAY	STR0241    SIZE 100, 008 OF oTPane1 PIXEL //"12 - Vendas do Periodo"
	nLnMenu := nLnMenu + 8
	@ nLnMenu,004		SAY	STR0242    SIZE 100, 008 OF oTPane1 PIXEL //"13 - Tab.Ind.Tec.Producao"


	If lTplAbPend
		nLnMenu := nLnMenu + 8
		@ nLnMenu,004 SAY	STR0239		SIZE 100, 008 OF oTPane1 PIXEL //"14 - Abastecimentos Pendentes"
		nLnMenu := nLnMenu + 8
		@ nLnMenu,004 SAY 	STR0240		SIZE 100, 008 OF oTPane1 PIXEL //"15 - Encerrantes" 
	EndIf
	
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
				If lEcfOk
					FR271CPrintLeitX()
					
					If lTplAbPend
						T_TpPclEcfTo()
					EndIf				
				EndIf
								
			Case cOpcao == "02"  // LMFC
			
				 If lEcfOk
					If LjxTelMenFis( STR0169, cOpcao, @dDataIni, @dDataFim, @cContIni, @cContFim,,@lArqTxt, @lAto1704 ) //"Memoria Fiscal Completa"
					    
						If lAto1704 .AND. FindFunction("IFArqMFD")
							cChPriv := 'CHAVEPUBLICA'
							cChPubl	:= 'CHAVEPRIVADA'
							
							LjxGerPath( @cPath )
							IFPegSerie(nHdlECF, @cSeriePDV)
							
							cFile := cSeriePDV
							cFile += "_" + SubStr(DTOS(dDataIni),7,2) + SubStr(DTOS(dDataIni),5,2) + SubStr(DTOS(dDataIni),3,2)
							cFile += "_" + SubStr(DTOS(dDataFim),7,2) + SubStr(DTOS(dDataFim),5,2) + SubStr(DTOS(dDataFim),3,2)

							//Gera arquivo pelo ECF	
							LjMsgRun( STR0170,, { || lRet := IFArqMFD(nHdlECF, DTOC(dDataIni), DTOC(dDataFim), cContIni, cContFim, cChPriv, cChPubl, cPath, cFile + '.TXT') } ) //"Gerando Arquivo..."
																																			
							nHandle := fOpen(cFileTmp)
							FSeek(nHandle, 0, 2)
							fWrite(nHandle,Chr(10) )							
							fClose(nHandle)
							                                  
							FErase(cFile)
							If !MSCOPYFILE(cFileTmp, cPath + cFile + ".txt")
								MsgStop(STR0191 + cFile) //"Erro ao criar o arquivo "
								lRet := .F.  
							EndIf
                                                     
							cFile := cPath + cFile + ".txt"
							
							LjxDSignPaf(cFile) 									
						Else				    
							If lArqTxt
								LjMsgRun( STR0170,, { || lRet := IFMemFisc(nHdlECF, DTOC(dDataIni), DTOC(dDataFim), cContIni, cContFim, 'AC') } ) //"Gerando Arquivo..."
								LjxGerPath( @cPath ) 
								LjxDSignPaf(cPath + "LMFC.TXT")
							Else
								IFMemFisc( nHdlECF, DTOC(dDataIni), DTOC(dDataFim), cContIni, cContFim, 'IC')
							EndIf	
                        EndIf
                    EndIf    
				 EndIf
				
			Case cOpcao == "03"  // LMFS

				If lEcfOk			
					If LjxTelMenFis( STR0171, cOpcao, @dDataIni, @dDataFim, @cContIni, @cContFim,,@lArqTxt ) //"Memoria Fiscal Simplificada"

						If lArqTxt
    				   		LjMsgRun( STR0170,, { || lRet := IFMemFisc(nHdlECF, DTOC(dDataIni), DTOC(dDataFim), cContIni, cContFim, 'AS') } ) //"Gerando Arquivo"
							LjxGerPath( @cPath ) 
							LjxDSignPaf(cPath + "LMFS.TXT")
    			   		Else	
							IFMemFisc( nHdlECF, DTOC(dDataIni), DTOC(dDataFim), cContIni, cContFim, 'IS')    				
						EndIf
						
					EndIf
				EndIf	
			
			Case cOpcao == "04"  // Espelho MFD
				
				If lEcfOk			
					If LjxTelMenFis( STR0172, cOpcao, @dDataIni, @dDataFim, @cContIni, @cContFim ) //"Memoria Fita Detalhe"
						If DTOC(dDataIni) <> "  /  /  " .AND. DTOC(dDataFim) <> "  /  /  "
							cTipo := "1"
						Else
							cTipo := "2"
						EndIf

						LjMsgRun( STR0170,, { || lRet := IFDownMFD( nHdlECF, cTipo, If(cTipo == "1",DTOC(dDataIni),cContIni), If(cTipo == "1",DTOC(dDataFim),cContFim)) } ) //"Gerando Arquivo"

						LjxGerPath( @cPath ) 
						LjxDSignPaf(cPath + "DOWNLOAD.TXT")

					EndIf
				EndIf	
			
			Case cOpcao == "05"  // Arq. MFD
				If lEcfOk
					If LjxTelMenFis( STR0173, cOpcao, @dDataIni, @dDataFim, @cContIni, @cContFim ) //"Arquivo MFD"
						If DTOC(dDataIni) <> "  /  /  " .AND. DTOC(dDataFim) <> "  /  /  "
							cTipo := "1"
						Else
							cTipo := "2"
						EndIf

						LjMsgRun( STR0170,, { || lRet := IFGerRegTipoE( nHdlECF, cTipo, If(cTipo == "1",DTOC(dDataIni),cContIni), If(cTipo == "1",DTOC(dDataFim),cContFim)) } ) //"Gerando Arquivo"

						LjxGerPath( @cPath ) 
						aFile := Directory(cPath + "ARQ MFD\" + "*.*")
						For nCont:= 1 To Len(aFile)
							LjxDSignPaf(cPath + "ARQ MFD\" + aFile[nCont][F_NAME]) //Se alterado o nome do arquivo tera que ser alterado na Sigaloja.Dll
						Next nCont
                    EndIf
				EndIf    
				
			Case cOpcao == "06"  // Tab. Prod.
				LjxImpTabProd()
							
			Case cOpcao == "07"  // Estoque
				LjxImpEst()
							
			Case cOpcao == "08"  // Mov por ECF
			
				If LjxTelMenFis( STR0174, cOpcao, @dDataIni, @dDataFim, /* Nil */, /* Nil */, @cPDV ) //"Movimento por ECF"
					LjxImpECF( dDataIni, dDataFim, cPDV, .F. )
				EndIf
			
			Case cOpcao == "09"   // Meios de Pagtos.
			    If lEcfOk
					If LjxTelMenFis( STR0175, cOpcao, @dDataIni, @dDataFim ) //"Meios de Pagamento"
						LjxMeiPgto( @dDataIni, @dDataFim )
					EndIf	
				EndIf
				
			Case cOpcao == "10"   // DAV Emitidos
				If !SuperGetMv("MV_LJPRVEN",,.T.)
					If LjxTelMenFis( STR0176, cOpcao, @dDataIni, @dDataFim, /*cContIni*/, /*cContFim*/, /*cPDV*/, @lArqTxt  ) //"DAV Emitidos"
						LjxDavEmt(@dDataIni, @dDataFim, @lArqTxt, @cFile)
	
						If lArqTxt
							LjxGerPath( @cPath )   
							LjxDSignPaf(cPath + cFile)
	                    EndIf
					EndIf
				Else 
					MsgAlert(STR0227) // "Opção indisponivel para Pr- Venda"
				EndIf
			Case cOpcao == "11"   // Identificação do PAF-ECF
				If lEcfOk
					LjxImpIdPE()
				EndIf

			Case cOpcao == "12"   // Vendas no período *Não busca dados na retaguarda sendo necessário conectar direto na retaguarda para processar
				If LjxTipArq(STR0249, @nOpcao) //Selecione o Relatório

					If nOpcao == 1
						LjxSinteg()
					Else 
						LjxSpedPaf()
					EndIf
				
				EndIf

			Case cOpcao == "13"   // Identificação do PAF-ECF
				MsgAlert(STR0250) //"Estabelecimento nao trabalha com producao propria."
			

			Case cOpcao == "14"   // TPL Posto: Abastecimentos Pendentes
				If lEcfOk .AND. lTplAbPend
					T_TpPclAPend()
				EndIf
				
			Case cOpcao == "15"   // TPL Posto: Encerrantes
				If lEcfOk
					T_TpPclEcfTo()
				EndIf					
			
		EndCase
		
	EndIf
						
	If !(lFrontMenu) .AND. LJProfile(3) .AND. nHdlECF >= 0 .AND. !(nModulo == 12)
		IFFechar( nHdlECF, cPortaMenu )
	EndIf
Return( Nil )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |LjxMenAbrECF³ Autor ³ Vendas Clientes     ³ Data ³ 25/06/09 ³±±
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
Function LjxMenAbrECF(cPortaMenu)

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

cImpMenu	:= LjGetStation("IMPFISC")
cPortaMenu	:= LjGetStation("PORTIF")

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
±±³Fun‡„o    |LjxTelMenFis³ Autor ³ Vendas Clientes     ³ Data ³ 14/04/09 ³±±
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
FUNCTION LjxTelMenFis(	cTitulo	, cOpcao	, dDataIni	, dDataFim	,;
						cContIni, cContFim	, cPDV		, lArqTxt	,;
						lAto1704)

Local oDlg
Local oDataIni                     // Objeto para a Data Inicial
Local oDataFim                     // Objeto para a Data Final
Local oContIni                     // Objeto para o Contador Inicial
Local oContFim                     // Objeto para o Contador Final
Local oPDV                         // Objeto para o PDV
Local oChkBox					   // Objeto para o Checkbox
Local oChkBoxAto				   // Objeto para o Checkbox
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
DEFAULT lAto1704 := .F.				// Indica se gera Ato Cotepe 17/04 para LMFC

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

			If cOpcao == "02"
				@ 105,008 CheckBox oChkBoxAto Var lAto1704 Prompt STR0243 Size 105,008 PIXEL OF oDlg //"Ato Cotepe 17/04" 
			EndIf			
			
		Case cOpcao == "04" .Or. cOpcao == "05"
			
			cContIni := space(6)
			cContFim := space(6)
			@ 053,008 SAY   STR0185		          		SIZE 035, 007 OF oDlg PIXEL //"COO Ini"
			@ 051,050 MSGET oContIni VAR cContIni       PICTURE "@K 999999" SIZE 050, 10 OF oDlg PIXEL
			
			@ 073,008 SAY   STR0186		            	SIZE 035, 007 OF oDlg PIXEL //"COO Final"
			@ 071,050 MSGET oContFim VAR cContFim       PICTURE "@K 999999" SIZE 050, 10 OF oDlg PIXEL
			
		Case cOpcao == "08"
			
			oWS 		:= WsFrtPafEcf():New()
			cWSServer	:= AllTrim(LJGetStation("WSSRV"))

			//Ajusta o caminho do servico
			oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Executa o web service³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			LJMsgRun(STR0154,,{||lRet := oWs:LstPdvs(cEmpAnt, cFilAnt)}) //"Executando consulta na retaguarda"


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
±±³Fun‡„o    | LjxGerPath ³ Autor ³ Vendas Clientes     ³ Data ³ 09/04/09 ³±±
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
FUNCTION LjxGerPath( cPath ) 

Local lRetValue := .T.

DEFAULT cPath := ""        	// Define o Caminho onde serao gravados os arquivos do PAF-ECF

// Monta o path do arquivo de acordo com o SIGALOJA.INI
cPath := GetPvProfString("paf-ecf", "patharquivo", "C:\TOTVS PAF-ECF", GetClientDir() + "SIGALOJA.INI") 
cPath := AllTrim(cPath)  

If cPath == ""
	lRetValue := .F. 
Else
    If SubStr(cPath, Len(cPath), 1) <> "\"
    	cPath += "\"
    EndIf 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria pasta para salvar arquivos Paf-Ecf.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If !ExistDir(cPath)
    	lRetValue := (MakeDir(cPath) == 0)
    EndIf
    
EndIf

Return( lRetValue )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |LjxGerFile  ³ Autor ³ Vendas Clientes     ³ Data ³ 09/04/09 ³±±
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
FUNCTION LjxGerFile( cTipo )

Local cPDV := ""           // Armazena o numero do PDV

DEFAULT cTipo := ""        // Define a posicao inicial na geração do nome do arquivo

IFPegPDV(nHdlECF, @cPDV)

Return( cTipo + Dtos( dDataBase ) + Right( cPDV, 2 ) + SM0->M0_CODIGO + SM0->M0_CODFIL + ".TXT" )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |LjxImpTabProd³Autor ³ Vendas Clientes     ³ Data ³ 09/04/09 ³±±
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
Function LjxImpTabProd()

Local nHandle   := 0
Local nTotRecno := 0
Local cConteudo	:= ""                            	// Variavel Para a Foracao da Linha.
Local cPath     := ""                            	// Variavel contendo o Caminho para os arquivos do PAF-ECF
Local cFile		:= ""                            	// Variavel contendo o Nome do Arquivo que sera gerado
Local cTabela	:= ""								// Monta tabela Front/Loja
Local cPreco    := ""								// Campo do Preco Front/Loja
Local bPrefixo	:= Nil                       	 	// Bloco de codigo pra gerar sb1/sbi
Local cCodBusca	:= ""	                         	// Codigo de Busca
Local cCodBar	:= ""								// codigo de barra
Local lFindSLK  := FindFunction("Lj701DSLK")    	// se nova func existes                      
Local cPafMd5	:= "" 								// Chave MD5
Local cPafMd5Prd:= "" 								// Chave MD5 utilizada no cadastro do produto
Local cFieldMd5	:= ""								// Campo para armazenar a chave MD5
Local lFieldPAFMD5 := .F.							// Se existe campo PAFMD5

If nModulo == 12 
	cTabela 	:= "SB1"                                                                  	
	cPreco		:= "_PRV1"	                                                              
	cFieldMd5	:= "B1_PAFMD5"	
Else
	cTabela 	:= "SBI"
	cPreco		:= "_PRV"         
	cFieldMd5	:= "BI_PAFMD5"		
EndIf

bPrefixo := { |x| &(cTabela + "->" + SubStr(cTabela,2,2) + x ) }


	cFile := LjxGerFile( "P" ) // TROCADO DE "T" PARA "P"

	If LjxGerPath( @cPath )
	
		If ( nHandle := FCREATE( cPath + cFile, FC_NORMAL ) ) > 0
			
			cConteudo := "P1"
			cConteudo += PADR( SM0->M0_CGC, 14 ) 		// CNPJ
			cConteudo += PADR( SM0->M0_INSC, 14 )	 	// Incricao Estadual                      
			cConteudo += PADR( SM0->M0_INSCM, 14 ) 		// Incricao Municipal
			cConteudo += PADR( SM0->M0_NOMECOM, 50 ) 	// Razao Social
			
			cConteudo += CHR(13) + CHR(10)
			
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			
		DBSelectArea(cTabela)                        
                                                     			
		lFieldPAFMD5 := IIF(&(cTabela)->(FieldPos(cFieldMd5)) > 0,.T.,.F.)
					
		&(cTabela)->( DBSetOrder(1) )
		&(cTabela)->( DBSeek( xFilial(cTabela) ) )
		
		While &(cTabela)->( !Eof() ) .AND. Eval(bPrefixo, "_FILIAL") == xFilial(cTabela)
			            
			cConteudo := "P2"
			cConteudo += PADR( SM0->M0_CGC, 14 ) // CNPJ
				
			If lFindSLK
				cCodBusca := Eval(bPrefixo, "_COD")
				cCodBar := Eval(bPrefixo, "_CODBAR")
				cConteudo += PADR( Lj701DSLK(cCodBusca,cCodBar,"S"), 14 )
			Else
				cConteudo += PADR( Eval(bPrefixo, "_COD"), 14 )
			EndIf 
			              
			
			cConteudo += PADR( Eval(bPrefixo, "_DESC"), 50 )
			
			//PAF-ECF: Gera chave MD5
			cPafMd5 := Eval(bPrefixo, "_COD") + Eval(bPrefixo, "_DESC") + Eval(bPrefixo, "_SITTRIB") + cValToChar(Eval(bPrefixo, "_PICM")) + cValToChar(Eval(bPrefixo, cPreco))			
			cPafMd5 := MD5(cPafMd5,2)
			
			cPafMd5Prd	:= AllTrim(Eval(bPrefixo, "_COD")) + AllTrim(Eval(bPrefixo, "_DESC")) + AllTrim(Eval(bPrefixo, "_SITTRIB")) + AllTrim(cValToChar(Eval(bPrefixo, "_PICM"))) + AllTrim(cValToChar(Eval(bPrefixo, cPreco)))
			cPafMd5Prd 	:= MD5(cPafMd5Prd,2)			
            
			cPafMd52	:= AllTrim(Eval(bPrefixo, "_COD")) + AllTrim(Eval(bPrefixo, "_DESC")) 
			cPafMd52 	:= MD5(cPafMd52,2)				
			
			//Atualiza campo PAFMD5 quando vazio
			If lFieldPAFMD5 .AND. Empty(Eval(bPrefixo, "_PAFMD5"))
				RecLock(cTabela, .F.)  
 				REPLACE &(cTabela + "->" + SubStr(cTabela,2,2) + "_PAFMD5") WITH cPafMd52
				MsUnlock()		
			EndIf
              
            If lFieldPAFMD5 .AND. ( (Eval(bPrefixo, "_PAFMD5") == cPafMd5 .OR. Eval(bPrefixo, "_PAFMD5") == cPafMd52 .OR. Eval(bPrefixo, "_PAFMD5") == cPafMd5Prd))
				cConteudo += PADR( Eval(bPrefixo, "_UM"), 6 )                                 
			Else 
				cConteudo += Replicate("?",6)
			EndIf
			
			cConteudo += PADR( Eval(bPrefixo, "_IAT"), 1 )
			cConteudo += PADR( Eval(bPrefixo, "_IPPT"), 1 )
	
			// Situacao tributaria
			cSitTrib := LjxSitTrib( Eval(bPrefixo, "_COD" )	)
            
			If PadL( cSitTrib , 1 ) <> Eval(bPrefixo, "_SITTRIB" )
				RecLock(cTabela, .F.)  
 				REPLACE &(cTabela + "->" + SubStr(cTabela,2,2) + "_SITTRIB") WITH PadL( cSitTrib , 1 )			
				MsUnlock()		
			EndIf
			
			cConteudo += PadL( cSitTrib , 1 ) // sit tributaria         
			
			// aliquota
			If SubStr(cSitTrib,1,1) == "T" .OR. SubStr(cSitTrib,1,1) == "S"
				cSitTrib := StrZero(Val(SubStr(cSitTrib,2,5)),5,2)
				cSitTrib := StrTran(cSitTrib,".")
				cSitTrib := StrTran(cSitTrib,",")		
				cConteudo += PadL(cSitTrib, 4 )    	// aliquota
       		Else        
				cConteudo += "0000"       			// aliquota                
            EndIf

	    	cPrv := StrZero(Eval(bPrefixo, cPreco),13,2)
			cPrv := StrTran(cPrv,".")
			cPrv := StrTran(cPrv,",")		
			cConteudo += PadR( cPrv, 12 )						
			
			cConteudo += CHR(13) + CHR(10)
			nTotRecno++
			
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			
			&(cTabela)->( DBSkip() )
			
		EndDo	
		
		cConteudo := "P9"
		cConteudo += PADR( SM0->M0_CGC, 14 ) 	// CNPJ
		cConteudo += PADL( SM0->M0_INSC, 14 )  	// Incricao Estadual
		cConteudo += ALLTRIM( StrZero(nTotRecno,6) ) 	// Total de Registros
	
		
		cConteudo += CHR(13) + CHR(10)
		
		FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
		
		FCLOSE( nHandle )
	EndIf

	LjxDSignPaf(cPath + cFile)
EndIf

Return( Nil )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |LjxSitTrib  ³ Autor ³ Vendas Clientes     ³ Data ³ 29/04/09 ³±±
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
Function LjxSitTrib( cProduto, cTipo )

LOCAL cRetValue := ""        // Contem a situação tributaria do produto
Local cTabela	:= ""
Local bPrefixo	:= Nil
Local cTpSolCf	:= SuperGetMv("MV_TPSOLCF")                //Parametro para validacao do tipo de cliente para o calculo do solidario

If nModulo == 12 
	cTabela := "SB1"
Else
	cTabela := "SBI"
EndIf

	bPrefixo := { |x| &(cTabela + "->" + SubStr(cTabela,2,2) + x ) }

	cFile := LjxGerFile( "P" ) // TROCADO DE "T" PARA "P"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SA1   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SA1->(DbSeek( xFilial("SA1") + SuperGetmv("MV_CLIPAD") + SuperGetmv("MV_LOJAPAD") ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SB1   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	&(cTabela)->(DbSeek( xFilial(cTabela) + cProduto ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SB0   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SB0->(DbSeek(xFilial("SB0")+SB1->B1_COD))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SF4   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SF4->(DbSeek(xFilial("SF4")+Eval(bPrefixo, "_TS")))
	
	If SF4->F4_ISS == "S" .AND. ( ( ( SA1->A1_RECISS == "1" .AND. SuperGetMv("MV_DESCISS",,.F.) ) .OR. ( SA1->A1_RECISS <> "1" ) ) )
		If Eval(bPrefixo, "_ALIQISS") > 0
			cRetValue := "S" + AllTrim (Str( Eval(bPrefixo, "_ALIQISS"),5,2 ))
		Else
			cRetValue := "S" + AllTrim (Str( SuperGetMv("MV_ALIQISS"),5,2 ))
		EndIf
	ElseIf Eval(bPrefixo, "_PICMRET") > 0 .AND. SA1->A1_TIPO $ cTpSolCf .AND. SF4->F4_BSICMST <> 100 
		cRetValue := "F"										// Substituicao tributaria (Icms Solidario)				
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
±±³Fun‡„o    | LjxImpEst  ³ Autor ³ Vendas Cliente      ³ Data ³ 26/03/09 ³±±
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
Function LjxImpEst()

Local nHandle	:= 0
Local nTotRecno := 0
Local cConteudo                                  // Variavel Para a Foracao da Linha.
Local cPath                                      // Variavel contendo o Caminho para os arquivos do PAF-ECF
Local cFile                                      // Variavel contendo o Nome do Arquivo que sera gerado
Local cTabela	:= ""
Local bPrefixo	:= Nil
Local cCodBusca	:= ""           				// Codigo de barras
Local cCodBar	:= ""                   		// Campo do Sb1 codigo de barras
Local lFindSLK 	:= FindFunction("Lj701DSLK")  	// Se existe funcao para buscar informacoes do slk
Local aRetEst  	:= {}							// Amazenma estoque
Local nSb		:= 0                           	// Contador do estoque
Local aSB 		:= {}							// Amazena informacoes dos Produtos
Local cSinalQtd := ""							// Armazena sinal de + ou -
Local cPafMd5	:= ""							//Chave MD5

If nModulo == 12 
	cTabela := "SB1"
Else
	cTabela := "SBI"
EndIf

	bPrefixo := { |x| &(cTabela + "->" + SubStr(cTabela,2,2) + x ) }

	cFile := LjxGerFile( "P" ) // TROCADO DE "T" PARA "P"
                              
	cFile := LjxGerFile( "E" )

	If LjxGerPath( @cPath )
	
		If ( nHandle := FCREATE( cPath + cFile, FC_NORMAL ) ) > 0
			
			cConteudo := "E1"

			cConteudo += PADR( SM0->M0_CGC, 14 ) 		// CNPJ
			cConteudo += PADR( SM0->M0_INSC, 14 )	 	// Incricao Estadual
			cConteudo += PADR( SM0->M0_INSCM, 14 ) 		// Incricao Municipal
			cConteudo += PADR( SM0->M0_NOMECOM, 50 ) 	// Razao Social

			cConteudo += CHR(13) + CHR(10)
			
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			
			DBSelectArea(cTabela)
			&(cTabela)->( DBSetOrder(1) )
			&(cTabela)->( DBSeek( xFilial(cTabela) ) )
			
		While &(cTabela)->( !Eof() ) .AND. Eval(bPrefixo, "_FILIAL") == xFilial(cTabela)

				
			Aadd(aSb,{Eval(bPrefixo, "_COD"), Eval(bPrefixo, "_CODBAR"), Eval(bPrefixo, "_DESC"),;
						Eval(bPrefixo, "_UM"), Eval(bPrefixo, "_LOCPAD"),    StrZero(Val("0"),10,2),"","" })
				
				&(cTabela)->( DBSkip() )
			
		End
        If Len(aSb) > 0

			aRet := FR271CMyCall("LjConPrEst", {"SB2"}, aSb )
                
			If  ValType(aRet[1]) == 'A'
				
					aSb := aClone(aRet[1])				
						
			EndIf
  		   	          
   		EndIf
           	
		For nSb := 1 To   Len(aSb) 
				
			cConteudo := "E2"
				cConteudo += PADR( SM0->M0_CGC, 14 ) // CNPJ	
  
				If lFindSLK
					cCodBusca 	:= aSb[nSb, 1 ]    	// Codigo  Eval(bPrefixo, "_COD")
					cCodBar 	:= aSb[nSb, 2 ]   	// Codigo de barras 
					cConteudo += PADR( Lj701DSLK(cCodBusca,cCodBar,"S"), 14 )
				Else
					cConteudo += PADR( aSb[nSb, 1 ], 14 )
				EndIf

				cConteudo += PADR( aSb[nSb, 3 ], 50 ) 		// Descricao				
			cQATU := StrZero(Val(aSb[nSb][6]),10,2) 	//Unidade
				          
		    //Monta Chave MD5 
			cPafMd5 := aSb[nSb, 1 ] //SB2->B2_COD
			cPafMd5 += aSb[nSb, 3 ] //SB1->B1_DESC                                                                  
			cPafMd5 += aSb[nSb, 6 ] //cValToChar(SB2->B2_QATU)
			cPafMd5 += aSb[nSb, 7 ] //cValToChar(SB2->B2_USAI)
			cPafMd5 := MD5(cPafMd5,2)			

			cConteudo += If(aSb[nSb, 8 ] = cPafMd5 .OR. Empty(aSb[nSb, 8 ]),PADR( aSb[nSb, 4 ], 6 ),Replicate( "?", 6) ) 	//Unidade
			cConteudo += If(Val(cQATU) < 0,"-","+")    //Mensuração do estoque				
				
			cQATU 		:= StrTran(cQATU,".")
			cQATU 		:= StrTran(cQATU,",")		                				
			cQATU 		:= StrTran(cQATU,"-")						
															
			cConteudo 	+= StrZero( Val(cQATU), 9 )						
				
			//PAF-ECF: Data do Estoque, caso não possua, envia data atual para evitar problemas de LayOut na Homologação
			If Empty(aSb[nSb, 7 ])
				cConteudo += PadR( DTOS(dDataBase), 8 ) // Total do Estoque						
			Else
				cConteudo += PadR( DTOS(cTod(aSb[nSb, 7 ])), 8 )
			EndIf
				
			// Linha de baixo				
			cConteudo += CHR(13) + CHR(10)
				
			// soma uma registro 
			nTotRecno++
				
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
				
			&(cTabela)->( DBSkip() )
				
		Next nSb
			
		cConteudo := "E9"
		cConteudo += PADR( SM0->M0_CGC, 14 ) 	// CNPJ
		cConteudo += PADL( SM0->M0_INSC, 14 ) 	// Incricao Estadual
		cConteudo += ALLTRIM( StrZero(nTotRecno,6) ) // Total de Registros
			
		cConteudo += CHR(13) + CHR(10)
			
		FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			
		FCLOSE( nHandle )
	EndIf

	LjxDSignPaf(cPath + cFile)

EndIf
				
Return( Nil )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | LjxImpECF  ³ Autor ³ Vendas Clientes     ³ Data ³ 27/03/09 ³±±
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
Function LjxImpECF( dDataIni, dDataFim, cPDV, lReducao )


Local lRet		:= .F.
Local nHandle	:= 0
Local nX		:= 0   
Local nY        := 0  
Local cPath                        	        // Variavel contendo o Caminho para os arquivos do PAF-ECF
Local cFile                             	// Variavel contendo o Nome do Arquivo que sera gerado
Local cConteudo	:= ""
Local cSeriePDV	:= ""
Local cVersao	:= ""			        	// Versao corrente do sistema
Local cWSServer	:= AllTrim(LJGetStation("WSSRV"))
Local cDataAtu	:= Dtos(dDataBase) 
Local cECF		:= LJGetStation("IMPFISC")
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
Local cModeloAux	:= ""		   	//Modelo do ECF auxiliar para validação de alteração no Banco
Local cCnpjTotvs	:= ""			//CNPJ totvs
Local cNomeCom    	:= ""			//Nome comercial do Aplicativo PAF-ECF
Local cMd5Master  	:= ""			//Modelo do ECF auxiliar para validação de alteração no Banco
Local cMd5Exe		:= ""			//Modelo do ECF auxiliar para validação de alteração no Banco
Local cCnpjCli    	:= ""			//Modelo do ECF auxiliar para validação de alteração no Banco
Local cHora			:= "" 			//Verificar se precisa mesmo de uma variavel para isso, não consegui manipular os dados de outra forma
Local nTotOpNFis	:= 0 			//totaliza operação não fiscal
Local cSerieR01		:= ""
Local cPafMd5		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Recupera marca e modelo do ECF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := At(" ",cECF)
cMarca := SubStr(cECF,1,nX-1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera o nome da versao, substituindo a letra 'P' pela palavra ³
//³'Protheus '. Ex: 'P10' -> 'Protheus 10'                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cVersao := LjxModPaf() 

DBSelectArea("SFI")
DbSetOrder(1) //FI_FILIAL+DTOS(FI_DTMOVTO)+FI_PDV+FI_NUMREDZ
DbSeek(xFilial("SFI") + DTOS(dDataIni),.T.)

//PAF-ECF: Atualiza dados do ECF para ser utilizado no Movimento por ECF
LjDadosEcf()

cPDV	:= AllTrim(cPDV)
LJMsgRun(STR0190,,{||lRet := LjBuscaDados(@cMfAdic, @cTipoEcf, @cModelo, @cVerSB, @cDtInsSB, @cHrInsSB, @cCodECF, @nUsuEcf, @cSeriePDV )}) //"Executando consulta"         

If !lRet 
	Return .F.
EndIf

cSeriePDV := AllTrim(cSeriePDV) // 14 (quatorze) ultimos dígitos do numero de fabricação do ECF
	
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
If !LjxGerPath( @cPath )
	Return Nil
EndIf

nHandle := FCREATE( cPath + cFile, FC_NORMAL )

If nHandle <= 0
	MsgStop(STR0191 + cFile) //"Erro ao criar o arquivo "
	Return Nil
EndIf

cModeloAux := cModelo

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
	LJMsgRun(STR0154,,{||lRet := oWs:LstRedZ(dDataIni, dDataFim, cPDV, cEmpAnt,cFilAnt)}) // "Executando consulta na retaguarda"
	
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

//PAF-ECF: Atualiza com dados do ECF, devendo funcionar com o ECF desligado
LjxArqIdEmp(@cCnpjTotvs, @cNomeCom, @cMd5Master, @cCnpjCli)

cMd5Exe  := _MD5PAFECF
  
//PAF-ECF: Valida se houve modificações:
If (cModeloAux == cModelo) .AND. ;
 ( (cCnpjTotvs <> _CNPJTOT) .OR. (cNomeCom <> cVersao) .OR. (cMd5Master <> cMd5Exe) .OR. (cCnpjCli <> SM0->M0_CGC) )
	cModeloAux := Replicate("?", 20)
EndIf        

//PAF-ECF: Valida se houve modificações na SLG Serie
If (cModeloAux == cModelo) .AND. Upper(cSeriePDV) <> LjGetStation("SERPDV")
	cModeloAux := Replicate("?", 20)
EndIf

//PAF-ECF: Atualiza cSeriePDV para a serie armazenada no banco SLG, devido a validação do Movimento por ECF
cSerieR01 := LjGetStation("SERPDV")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO TIPO R01 - IDENTIFICACAO DO ECF,³
//³DO USUARIO, DO PAF-ECF E DA EMPRESA      ³
//³DESENVOLVEDORA E DADOS DO ARQUIVO        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cConteudo := "R01"
cConteudo += PADR( cSerieR01 			, 20 ) // Numero de fabricacao do ECF
cConteudo += PADR( cMfAdic				, 01 ) // Letra indicativa de MF adicional 
cConteudo += PADR( cTipoEcf				, 07 ) // Tipo de ECF
cConteudo += PADR( cMarca				, 20 ) // Marca do ECF
cConteudo += PADR( cModeloAux			, 20 ) // Modelo do ECF já validado com o PAFMD5
cConteudo += PADR( cVerSB				, 10 ) // Versão atual do Software Basico do ECF gravada na MF
cConteudo += PADR( cDtInsSB 			, 08 ) // Data de instalacao da versao atual do Software Basico do ECF
cConteudo += PADR( cHrInsSB 			, 06 ) // Horario de instalacao da versao atual do Software Basico do ECF
cConteudo += StrZero(Val(cPDV)			, 03 ) // No. de ordem sequencial do ECF no estabelecimento usuario - Num do PDV
cConteudo += StrZero(Val(cCnpjCli)	, 14 ) // CNPJ do estabelecimento usuario do ECF - Sigamat
cConteudo += PADR( SM0->M0_INSC		, 14 ) // Inscricao Estadual do estabelecimento usuario - Sigamat
cConteudo += StrZero(Val(cCnpjTotvs)	, 14 ) // CNPJ da empresa desenvolvedora do PAF-ECF - Totvs
cConteudo += StrZero(Val(_INSCEST)		, 14 ) // Inscricao Estadual da empresa desenvolvedora do PAF-ECF, se houver - Totvs
cConteudo += StrZero(Val(_INSCMUN)		, 14 ) // Inscricao Municipal da empresa desenvolvedora do PAF-ECF, se houver - Totvs
cConteudo += PADR( _RAZSOC				, 40 ) // Denominacao da empresa desenvolvedora do PAF-ECF - Razao social
cConteudo += PADR( cNomeCom				, 40 ) // Nome Comercial do PAF-ECF - GetVersao
cConteudo += PADR( StrTran(GetVersao(.F.),"P","")	, 10 ) // Versão atual do PAF-ECF -  homolog
cConteudo += PADR( cMd5Master				, 32 ) // Codigo MD5 do principal arquivo executavel do PAF-ECF - Lojxecf - Ljxmd5
cConteudo += PADR( DtoS(dDataIni)		, 08 ) // Data do inicio do periodo informado no arquivo
cConteudo += PADR( DtoS(dDataFim)		, 08 ) // Data do fim do periodo informado no arquivo
cConteudo += PADR( _VERPAFECF			, 04 ) // Versão da Especificacao de Requisitos do PAF-ECF

cConteudo += CHR(13) + CHR(10)

FWRITE( nHandle, cConteudo, LEN( cConteudo ) )

For nX := 1 to Len(aRetWs)  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGISTRO TIPO R02 - RELACAO DE REDUCOES Z³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cConteudo := "R02"
	cConteudo += PADR( cSeriePDV		  	  	   		, 20 )		// Numero de fabricacao do ECF
	cConteudo += PADR( cMfAdic			  	  	   		, 01 )		// Letra indicativa de MF adicional

	//PAF-ECF: Validação chave MD5, quando redução Z não precisa validar
	If !lReducao	

		If aRetWs[nX]:LPAFMD5OK
			cModeloAux := PADR( cModelo, 20)			// Modelo do ECF			
		Else 
			cModeloAux := REPLICATE("?",20)  // Modelo do ECF quando ocorre modificação nos registros TESTE 103
		EndIf
		
	Else 
		cModeloAux := PADR( cModelo, 20)			// Modelo do ECF				
	EndIf
		
	cConteudo += cModeloAux 										// Modelo do ECF	
	cConteudo += StrZero( nUsuEcf		   	   	   		, 02 ) 		// No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
	cConteudo += StrZero(aRetWs[nX]:nContRedZ  	   		, 06 ) 		// No. do Contador de Reducao Z relativo a respectiva reducao
	cConteudo += StrZero(aRetWs[nX]:nContOrdOp 	  		, 06 ) 		// No. do Contador de Ordem de Operacao relativo a respectiva Reducao Z
	cConteudo += StrZero(aRetWs[nX]:nContReinic	   		, 06 ) 		// No. do Contador de Reinício de Operacao relativo a respectiva Reducao Z
	cConteudo += PADR(DtoS(aRetWs[nX]:dDataMovto)		, 08 ) 		// Data das operacoes relativas a respectiva Reducao Z
	cConteudo += PADR(DtoS(aRetWs[nX]:dDataRedZ)		, 08 ) 		// Data de emissão da Reducao Z
	cConteudo += PADR(StrTran(aRetWs[nX]:cHoraRedZ,":"), 06 ) 		// Hora de emissão da Reducao Z 
	cConteudo += StrTran(StrZero(aRetWs[nX]:nTotBrutDia,15,2),'.')	// Valor acumulado no totalizador relativo a respectiva Reducao Z, com 2 decimais
	cConteudo += PADR( "N"				   	   	  		, 01 )		// Parametro do ECF para incidencia de desconto sobre itens sujeitos ao ISSQN conforme item 7.2.1.4 (abaixo) *** DEFINIR
	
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
		   
		If !lReducao	
	
			If aRetWs[nX]:LPAFMD5OK
				cModeloAux := PADR( cModelo, 20)			// Modelo do ECF			
			Else 
				cModeloAux := REPLICATE("?",20)  // Modelo do ECF quando ocorre modificação nos registros TESTE 103
			EndIf
			
		Else 
			cModeloAux := PADR( cModelo, 20)			// Modelo do ECF				
		EndIf
							
		cConteudo += cModeloAux 										// Modelo do ECF	
		cConteudo += StrZero( nUsuEcf		   	   	   		, 02 ) 		     // No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
		cConteudo += StrZero(aRetWs[nX]:nContRedZ  	   		, 06 ) 		     // No. do Contador de Reducao Z relativo a respectiva reducao
		cConteudo += PADR( "", 07 )                                         // Codigo do totalizador
		cConteudo += StrTran(StrZero(0 , 14, 2), '.')                       // Valor acumulado no totalizador
		
		cConteudo += CHR(13) + CHR(10)
		
		FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
	Else
	
		For nY := 1 To Len(aRetImps)

	    	//Busca o Codigo do Totalizador ICMS
			If !lReducao 
				cRet := LjBuscaTot( aRetImps[nY]:cCodigo )
			Else
				cRet := LjBuscaTot( aRetImps[nY][1])
			EndIf                             
			
			//PAF-ECF: 
			If !lReducao	
		
				If aRetWs[nX]:LPAFMD5OK
					cModeloAux := If( aRetImps[nY]:cCodigo == aRetImps[nY]:cCodSfi, cModelo, Replicate("?",20))
				Else 
					cModeloAux := REPLICATE("?",20)  // Modelo do ECF quando ocorre modificação nos registros TESTE 103
				EndIf
				
			Else 
				cModeloAux := PADR( cModelo, 20)			// Modelo do ECF				
			EndIf			

			cConteudo := "R03"
			cConteudo += PADR( cSeriePDV		  	  	   		, 20 )		     // Numero de fabricacao do ECF
			cConteudo += PADR( cMfAdic			  	  	   		, 01 )		     // Letra indicativa de MF adicional 
			cConteudo += PADR( cModeloAux		  	   	   		, 20 ) 		     // Modelo do ECF
			cConteudo += StrZero( nUsuEcf		   	   	   		, 02 ) 		     // No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
			cConteudo += StrZero(aRetWs[nX]:nContRedZ  	   		, 06 ) 		     // No. do Contador de Reducao Z relativo a respectiva reducao
			cConteudo += PADR( cRet , 07 )                                      // Codigo do totalizador
			
			If !lReducao 
				cConteudo += StrTran(StrZero(aRetImps[nY]:nValor , 14, 2), '.')  						   // Valor acumulado no totalizador
			Else
				cConteudo += StrTran(StrZero(aRetImps[nY][2] , 14, 2), '.')  						   // Valor acumulado no totalizador			
			EndIf
			
			cConteudo += CHR(13) + CHR(10)                   
			
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
		Next nY
	EndIf

	//PAF-ECF: Cancelamentos
    If aRetWs[nX]:nTotCancDia > 0
   
		cConteudo := "R03"
		cConteudo += PADR( cSeriePDV		  	  	   		, 20 )		     // Numero de fabricacao do ECF
		cConteudo += PADR( cMfAdic			  	  	   		, 01 )		     // Letra indicativa de MF adicional 			
		cConteudo += PADR( cModeloAux			  	   	   	, 20 ) 		     // Modelo do ECF			
		cConteudo += StrZero( nUsuEcf		   	   	   		, 02 ) 		     // No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
		cConteudo += StrZero(aRetWs[nX]:nContRedZ  	   		, 06 ) 		     // No. do Contador de Reducao Z relativo a respectiva reducao
		cConteudo += PADR( 'Can-T' , 07 )                                    // Codigo do totalizador
		cConteudo += StrTran(StrZero(aRetWs[nX]:nTotCancDia , 14, 2), '.')   // Valor acumulado no totalizador
		
		cConteudo += CHR(13) + CHR(10)                   
		
		FWRITE( nHandle, cConteudo, LEN( cConteudo ) )

    EndIf
      
	//PAF-ECF: Op. não fiscal
    If aRetWs[nX]:nTotOpNFis > 0
   
		cConteudo := "R03"
		cConteudo += PADR( cSeriePDV		  	  	   		, 20 )		     // Numero de fabricacao do ECF
		cConteudo += PADR( cMfAdic			  	  	   		, 01 )		     // Letra indicativa de MF adicional 			
		cConteudo += PADR( cModeloAux			  	   	   	, 20 ) 		     // Modelo do ECF			
		cConteudo += StrZero( nUsuEcf		   	   	   		, 02 ) 		     // No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
		cConteudo += StrZero(aRetWs[nX]:nContRedZ  	   		, 06 ) 		     // No. do Contador de Reducao Z relativo a respectiva reducao
		cConteudo += PADR( 'OPNF' , 07 ) 	                                 // Codigo do totalizador
		cConteudo += StrTran(StrZero(aRetWs[nX]:nTotOpNFis , 14, 2), '.')   // Valor acumulado no totalizador
		
		cConteudo += CHR(13) + CHR(10)                   
		
		FWRITE( nHandle, cConteudo, LEN( cConteudo ) )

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
LJMsgRun(STR0154,,{||lRet := oWs:LstVendas(dDataIni, dDataFim, cPDV, cEmpAnt,cFilAnt)}) //"Executando consulta na retaguarda"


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
	
	If !lReducao	

		If oWs:oWsLstVendasResult:oWsVendaList[nX]:LPAFMD5OK
			cModeloAux := PADR( cModelo, 20)			// Modelo do ECF			
		Else 
			cModeloAux := REPLICATE("?",20)  // Modelo do ECF quando ocorre modificação nos registros TESTE 103
		EndIf
		
	Else 
		cModeloAux := PADR( cModelo, 20)			// Modelo do ECF				
	EndIf
		
	cConteudo += cModeloAux							// 04 - Modelo do ECF	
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
LJMsgRun(STR0154,,{||lRet := oWs:LstItens(dDataIni, dDataFim, cPDV, cEmpAnt,cFilAnt)}) //"Executando consulta na retaguarda"

If (lRet == Nil) .OR. (!lRet)
	MsgStop(STR0193) //"Erro na execução do WebService"
	FCLOSE( nHandle )
	Return .F.
EndIf

For nX := 1 to Len(oWs:oWsLstItensResult:oWsItVndList)  

   	//Busca o Codigo do Totalizador ICMS
	cRet := LjBuscaTot( oWs:oWsLstItensResult:oWsItVndList[nX]:cTotParc )
	
	cConteudo := "R05"											 								// 01 - Tipo
	cConteudo += PADR( cSeriePDV		  	  	   		, 20 ) 									// 02 - Numero de fabricacao do ECF
	cConteudo += PADR( cMfAdic			  	  	   		, 01 )	   								// 03 - Letra indicativa de MF adicional
	
	//Verificar conteudo da chave
	cModeloAux := PADR( cModelo, 20)			// Modelo do ECF				  

	If !lReducao	

		If oWs:oWsLstItensResult:oWsItVndList[nX]:LPAFMD5OK
			cModeloAux := PADR( cModelo, 20)			// Modelo do ECF			
		Else 
			cModeloAux := REPLICATE("?",20)  // Modelo do ECF quando ocorre modificação nos registros TESTE 103
		EndIf
		
	Else 
		cModeloAux := PADR( cModelo, 20)			// Modelo do ECF				
	EndIf
		
	cConteudo += cModeloAux							// 04 - Modelo do ECF	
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
    aAux := LjxTipoDoc( aRetWs, nX )
                             
    For nY := 1 To Len( aAux )
                               
		cConteudo := "R06"											 								// 01 - Tipo
		cConteudo += PADR( cSeriePDV		  	  	   		, 20 ) 									// 02 - Número de fabricação do ECF
		cConteudo += PADR( cMfAdic			  	  	   		, 01 )	   								// 03 - Letra indicativa de MF adicional

		//Verificar conteudo da chave
		cModeloAux := PADR( cModelo, 20)			// Modelo do ECF				  
	
		If !lReducao	
	
			If oWs:oWsLstItensResult:oWsItVndList[nX]:LPAFMD5OK
				cModeloAux := PADR( cModelo, 20)			// Modelo do ECF			
			Else 
				cModeloAux := REPLICATE("?",20)  // Modelo do ECF quando ocorre modificação nos registros TESTE 103
			EndIf
			
		Else 
			cModeloAux := PADR( cModelo, 20)	// Modelo do ECF				
		EndIf
			
		cConteudo += cModeloAux						   												// 04 - Modelo do ECF	
		cConteudo += StrZero( nUsuEcf		   	   	   		, 02 ) 									// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
		cConteudo += StrZero(aRetWs[nX]:nContOrdOp       	, 06 )									// 06 - COO (Contador de Ordem de Operacao) 
		cConteudo += StrZero(aAux[nY][1]					, 06 )									// 07 - Número do GNF relativo ao respectivo documento, quando houver
		cConteudo += StrZero(aAux[nY][2] 					, 06 )									// 08 - Número do GRG relativo ao respectivo documento (vide item 7.6.1.2)
		cConteudo += StrZero(aAux[nY][3]					, 04 )  								// 09 - Número do CDC relativo ao respectivo documento (vide item 7.6.1.3)
		cConteudo += PADR( aAux[nY][4]		  	   	   		, 02 ) 	  								// 10 - Símbolo referente à denominação do documento fiscal, conforme tabela abaixo
		cConteudo += PADR( aAux[nY][5]			  	   		, 08 ) 	  								// 11 - Data final de emissão (impressa no rodape do documento)
		cConteudo += PADR( StrTran(aAux[nY][6] , ":")   	, 06, "0" )   							// 12 - Hora final de emissão (impressa no rodape do documento)
		
		cConteudo += CHR(13) + CHR(10)
		
		FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
		
	Next nY
	
Next nX	
aRetWs := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGISTRO TIPO R06 - DEMAIS DOCUMENTOS EMITIDOS PELO ECF Tabela de apoio MDZ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Ajusta o caminho do servico
oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa o web service³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJMsgRun(STR0154,,{||lRet := oWs:LstDocEmit(dDataIni,dDataFim, cEmpAnt, cFilAnt)}) // "Executando consulta na retaguarda"

If (lRet == Nil) .OR. (!lRet)
	MsgStop(STR0193) //"Erro na execução do WebService"
	FCLOSE( nHandle )
	Return .F.
EndIf

For nX := 1 to Len(oWs:oWsLstDocEmitRESULT:oWsDocList)
                       	
	cConteudo := "R06"											 				 									// 01 - Tipo
	cConteudo += PADR( cSeriePDV		 	  	   		, 20 ) 					  				  					// 02 - Numero de fabricação do ECF
	cConteudo += PADR( cMfAdic			  	  	   		, 01 )	   				 				  					// 03 - Letra indicativa de MF adicional
	
	If oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:LPAFMD5OK
		cModeloAux := PADR( cModelo, 20)			// Modelo do ECF			
	Else 
		cModeloAux := REPLICATE("?",20)  // Modelo do ECF quando ocorre modificação nos registros TESTE 103
	EndIf
	
	cConteudo += cModeloAux							// 04 - Modelo do ECF			
	cConteudo += StrZero( nUsuEcf		   	   	   		, 02 ) 														// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
	
	cConteudo += StrZero(Val(oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:CCOO)		       	, 06 )									// 06 - COO (Contador de Ordem de Operacao) 
	cConteudo += StrZero(Val(oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:CGNF)				, 06 )									// 07 - Número do GNF relativo ao respectivo documento, quando houver
	cConteudo += StrZero(Val(oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:CGRG)				, 06 )									// 08 - Número do GRG relativo ao respectivo documento (vide item 7.6.1.2)
	cConteudo += StrZero(Val(oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:CCDC)				, 04 )  								// 09 - Número do CDC relativo ao respectivo documento (vide item 7.6.1.3)
	cConteudo += PADR( oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:CSIMBOL	  	   	   		, 02 ) 	  								// 10 - Símbolo referente à denominação do documento fiscal, conforme tabela abaixo	
	cConteudo += PADR( DtoS(oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:DDATAEMISS)	   		, 08 ) 	  								// 11 - Data final de emissão (impressa no rodape do documento)	
	cHora := RTrim(StrTran(oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:CHORAEMISS, ":")) + "00"	
	cConteudo += cHora	  	  													// 12 - Hora final de emissão (impressa no rodape do documento)		
	cConteudo += CHR(13) + CHR(10)		
	FWRITE( nHandle, cConteudo, LEN( cConteudo ) )	

Next nX	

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
LJMsgRun(STR0154,,{||lRet := oWs:LstMePagto(dDataIni,dDataFim,cPDV, cEmpAnt, cFilAnt)}) //  "Executando consulta na retaguarda"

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
		
		//Verificar conteudo da chave
		cModeloAux := PADR( cModelo, 20)			// Modelo do ECF				  

		If !lReducao	
	
			If oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:LPAFMD5OK
				cModeloAux := PADR( cModelo, 20)			// Modelo do ECF			
			Else 
				cModeloAux := REPLICATE("?",20)  // Modelo do ECF quando ocorre modificação nos registros TESTE 103
			EndIf
			
		Else 
			cModeloAux := PADR( cModelo, 20)			// Modelo do ECF				
		EndIf
			
		cConteudo += cModeloAux							// 04 - Modelo do ECF	
		cConteudo += StrZero( nUsuEcf		   	   	   		, 02 ) 																// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
		cConteudo += StrZero( oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:nContOrdOp , 06 )			// 06 - COO (Contador de Ordem de Operacao) 
		cConteudo += StrZero( oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:nNumContDoc, 06 )			// 07 - Numero do Contador de Cupom Fiscal relativo ao respectivo Cupom Fiscal emitido
		cConteudo += StrZero( oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:nNumContOnf, 06 )			// 08 - Numero do Contador Geral Não Fiscal relativo ao respectivo Comprovante Não Fiscal emitido
		cConteudo += PADR( cRet								, 15 )										   						// 09 - Descricao do totalizador parcial de meio de pagamento
		cConteudo += StrTran(StrZero( oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:nValor, 14, 2),'.')	// 10 - Valor do pagamento efetuado, com duas casas decimais
		cConteudo += PADR(If(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:lCancelado,"S","N"), 01 )	    // 11 - Informar "S" ou "N", conforme tenha ocorrido ou não, o estorno do pagamento, ou “P” para estorno parcial do pagamento
		cConteudo += StrZero( 0				  	   	   		, 13 ) 	  									 						// 12 - Valor do estorno efetuado, com duas casas decimais		
		cConteudo += CHR(13) + CHR(10)
		
		FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
		
	Next nY
	
Next nX	

RestArea(aArea)
aRetWs := {}

FCLOSE( nHandle )   

LjxDSignPaf(cPath + cFile)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | LjxMeiPgto ³ Autor ³ Vendas Clientes     ³ Data ³ 27/03/09 ³±±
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
FUNCTION LjxMeiPgto( dDataIni, dDataFim )

Local aArea		:= GetArea()			// Armazena o Status da tabela atual
Local oWs 		:= WsFrtPafEcf():New() 
Local cWSServer	:= AllTrim(LJGetStation("WSSRV"))  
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
LJMsgRun(STR0154,,{||lRet := oWs:LstMePagto(dDataIni,dDataFim,cPDV,cEmpAnt,cFilAnt)}) //"Executando consulta na retaguarda"

cConteudo := PadC(STR0203, 30, "-") + CRLF + CRLF //"MEIOS DE PAGAMENTO"
cConteudo += STR0256 + DtoC(dDataIni) + " a " + DtoC(dDataFim) + CRLF + CRLF //"Período: "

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
cConteudo += PadC( Replicate( "-", 30 ), 30, "-") + CRLF
cConteudo += PadC(STR0204, 30, "-") + CRLF //"Totalizacao das formas"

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
±±³Fun‡„o    | LjxIdenPAF ³ Autor ³ Vendas Crm          ³ Data ³ 29/04/09 ³±±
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
Function LjxIdenPAF() 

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
±±ºPrograma  ³LJTELACHEQºAutor  ³Vendas Clientes     º Data ³  16/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tela de dados do cheque                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjTelaCheq(	oDlgChq	, cTitulo	, oDlgVA	, aDadosChq	, ;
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
			
	@ 95,17 CHECKBOX aDadosChq[2][12] VAR aDadosChq[1][12] PROMPT aDadosChq[4][12] ON CHANGE Lj7EmitTer(@aDadosChq, @oDlgChq) SIZE 70,7 OF oDlgChq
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
±±ºPrograma  ³LjxDavEmt ºAutor  ³Vendas Clientes     º Data ³  24/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a lista de DAV's emitidos para a data selecionada   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJXFUND                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjxDavEmt(dDataIni, dDataFim, lArqTxt, cFile)

Local cListaDAV	:= ""
Local cWSServer	:= AllTrim(LJGetStation("WSSRV"))   
Local cECF		:= LJGetStation("IMPFISC")
Local cPictTot	:= "@E 99,999,999.99"  
Local cMarca	:= ""
Local cModelo	:= ""          
Local cModeloAux:= "" 
Local cTipoEcf	:= "ECF-IF" 
Local cCabec	:= "" 
Local cPath		:= ""
Local cConteudo	:= ""
Local cNumSerie	:= "" 
Local cTotalDAV	:= ""      
Local cCOO		:= ""       
Local cCOODAV	:= "" 
Local nTotDAV	:= 0
Local nVias		:= 1 
Local nX		:= 0         
Local nY		:= 0  
Local oWs 		:= WsFrtPafEcf():New() 
Local lRet		:= .F.    
Local nHandle   := 0

Default dDataIni	:= dDataBase
Default dDataFim	:= dDataBase
Default cFile		:= ""

//PAF-ECF: Remove a versão e envia apenas o modelo
nX := At(" ",cECF)            
nY := At("-",cECF) 
cMarca := SubStr(cECF,1,nX-1)
cModelo:= SubStr(cECF,nX+1,nY-nX-2)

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
LJMsgRun(STR0154,,{||lRet := oWs:LstDavEmit(dDataIni,dDataFim, cEmpAnt, cFilAnt)}) // "Executando consulta na retaguarda"

If !lRet
	Alert(STR0150 + GetWSCError()) //"Falha no Web Service: "
	Return .F.
EndIf

If !lArqTxt
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Prepara o texto a ser impresso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to Len(oWs:oWsLstDavEmitResult:oWsDavList)
		cListaDAV += oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCodigo
		cListaDAV += " " + DtoC(oWs:oWsLstDavEmitResult:oWsDavList[nX]:dEmissao)
		cListaDAV += " "+STR0205+" " + AllTrim(Transform(oWs:oWsLstDavEmitResult:oWsDavList[nX]:nValor,cPictTot)) //"R$"	
		cListaDAV += "    " + oWs:oWsLstDavEmitResult:oWsDavList[nX]:cTitulo
		cListaDAV += " " 	+ oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCCF		
		cListaDAV += CRLF
	Next nX
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o cabecalho e imprime, se houver itens. Caso contrario³
	//³notifica o usuario                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cListaDAV)
		cCabec	:= PadC(STR0151,40) + CRLF //"D A V   E M I T I D O S"
		cCabec	+= STR0152 + CRLF //"Identificação  Emissão  Vlr.Total Doc.     CCF"
		IFRelGer( nHdlECF, cCabec+cListaDAV, nVias )
	Else
		MsgInfo(STR0153) //"Não foram encontrados registros de DAV para o período solicitado"
	EndIf

Else 
	
	If Len(oWs:oWsLstDavEmitResult:oWsDavList) == 0
		MsgInfo(STR0153) //"Não foram encontrados registros de DAV para o período solicitado"
		Return .F.
	EndIf                                          
	
	If LjxGerPath(@cPath)
		
		cFile := LjxGerFile( "D" )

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
			cCOODAV	  := oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCOODAV
                                     
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Quando possui alteração na DAV, conforme legislação PAF,³
			//³ deverá ser evidenciada.                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If oWs:oWsLstDavEmitResult:oWsDavList[nX]:LPAFMD5OK
				cModeloAux := PADR( If(Empty(cCOODAV),"",cModelo), 20)			// Modelo do ECF			
			Else 
				cModeloAux := REPLICATE("?",20)  // Modelo do ECF quando ocorre modificação nos registros TESTE 103
			EndIf			

			cTotalDAV := StrZero(oWs:oWsLstDavEmitResult:oWsDavList[nX]:nValor,9,2)
			cTotalDAV := StrTran(cTotalDAV,".")
			cTotalDAV := StrTran(cTotalDAV,",")
			
			cConteudo := "D2"
			cConteudo += PADL( SM0->M0_CGC, 14 ) 						 					// CNPJ
			cConteudo += PADR( If(Empty(cCOODAV),"",cNumSerie), 20 )						// Num. de fabricação do ECF  
			cConteudo += Space(1)								  							// Letra indicativa de MF adicional 
			cConteudo += PADR( If(Empty(cCOODAV),"",cTipoEcf), 7)							// Tipo do ECF 								
			cConteudo += PADR( If(Empty(cCOODAV),"",cMarca), 20)	  						// Marca do ECF		
			cConteudo += cModeloAux															// Modelo do ECF		
			cConteudo += PADL( If(Empty(cCOODAV),"000000",cCOODAV), 6)						// COO DA IMPRESSÃO DA DAV por ECF
			cConteudo += PADR( oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCodigo, 13)			// DAV
			cConteudo += PADR( DtoS(oWs:oWsLstDavEmitResult:oWsDavList[nX]:dEmissao),8)		// Data da operacao
			cConteudo += PADR( oWs:oWsLstDavEmitResult:oWsDavList[nX]:cTitulo,30)			// Titulo atribuido ao DAV
			cConteudo += PADL( cTotalDAV,8)													// Valor total do DAV  
			cConteudo += PADL( If(Empty(cCOO),"000000",cCOO), 6)							// COO DA IMPRESSÃO do Cupom Fiscal			
			cConteudo += CHR(13) + CHR(10)
			
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )

		Next nX

		cConteudo := "D9"
		cConteudo += PADL( SM0->M0_CGC, 14 )  			// CNPJ
		cConteudo += PADR( SM0->M0_INSC, 14 ) 			// Incricao Estadual
		cConteudo += PADL( StrZero(nTotDAV,6,0), 6) 	// Total de Registros
		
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
±±ºPrograma  ³LjxImpIdPEºAutor  ³Vendas CRM          º Data ³  25/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressão do Relatório Gerencial (via ECF) "IDENTIFICACAO DOº±±
±±º          ³PAF-ECF", com informacoes do Laudo de Analise Funcional     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJXFUND                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxImpIdPE()

Local cConteudo	:= ""					// Texto a ser impresso pelo ECF
Local lRet		:= .T.					// Retorno da funcao
Local cNomCom	:= ""					// Versao corrente do sistema
Local cArquivo	:= ""					//Nome do Arquivo que foi realizado o MD5
Local cMd5Paf	:= ""					//MD5 do Arquivo
Local nX		:= 0					//For
Local nPos		:= 0					//Posicao do Caracter separador(asterisco)
Local cNumSerie	:= "" 					//Nr. de Serie da Impressora

//Verifica se usa Md5 novo 
If !(FindFunction("Md5File"))
	MsgStop(STR0236) //"O binário está desatualizado. Por favor, realize o update da referência 090818P ou atualize o binário para a referência igual ou superior a 100601A."
	Return NIL
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera o nome da versao, substituindo a letra 'P' pela palavra ³
//³'Protheus '. Ex: 'P10' -> 'Protheus 10'                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNomCom := LjxModPaf()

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

//Pega MD5 da Array aMd5Paf, alimentada na Function LjxArqIdPaf(), função da LIB MD5FILE não funciona quando arquivo em Uso ou Somente Leitura
For nX := 1 To Len(aMd5Paf)
	nPos		:= At("*",aMd5Paf[nX])
	cArquivo 	:= Substr(aMd5Paf[nX],1,nPos-1)
	cMd5Paf		:= Substr(aMd5Paf[nX],nPos+1,Len(aMd5Paf[nX])-nPos)
	
	If nX = 1 
		cConteudo +=  STR0252 + cArquivo + CRLF //"Principal Arquivo:"
	Else 
		cConteudo += cArquivo + CRLF	
	EndIf
	
	cConteudo += "MD5:" + cMd5Paf + CRLF
Next nX
//MD5 do PafLista ** Consta no Ato Cotepe
cMd5Paf	  := LjxMd5CF()
cConteudo += "paflista.txt" + CRLF	   

cConteudo += "MD5:" + cMd5Paf + CRLF

cConteudo += STR0251 + _VERPAFECF + CRLF // "VERSAO DA ER PAF-ECF 0107" (Versão do Ato Cotepe)

If IFPegSerie(nHdlECF, @cNumSerie) <> 0
	MsgStop(STR0177) //"Erro ao conectar com a Impressora Fiscal "
	Return .F.
EndIf

cConteudo += STR0253 + cNumSerie + CRLF //"Nr. Serie:" 
                                         
If IFRelGer( nHdlECF, cConteudo, 1) <> 0
	MsgStop(STR0177) //"Erro ao conectar com a Impressora Fiscal "
	lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxImpIdPEºAutor  ³Vendas CRM          º Data ³  29/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define i Tipo do Documento usado no registro R06           Oº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±   
±±ºUso       ³LOJXFUND                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjxTipoDoc( aRetWs, nX )
Local aRet := {}
//aRet[1] - Contador de Comprovante Nao Fiscal
//aRet[2] - Contador de Relatorio Gerencial
//aRet[3] - Contador de Comprovante de Credito ou Debito
//aRet[4] - Tipo de Documento
//aRet[5] - Data de Impressao 
//aRet[6] - Hora de Impressoao dDataEmiss
     
   If aRetWs[nX]:nNumContRg  > 0
     AADD( aRet, {0, aRetWs[nX]:nNumContRg, 0, "RG", aRetWs[nX]:cDataTef, aRetWs[nX]:cHoraTef} )  //Relatorio Gerencial RG
   EndIf  
             
   If aRetWs[nX]:nNumContCdc > 0
     AADD( aRet, {aRetWs[nX]:nNumContOnf, 0, aRetWs[nX]:nNumContCdc, "CC", aRetWs[nX]:cDataTef, aRetWs[nX]:cHoraTef} ) //Comprovante de Credito ou Debito CC
   EndIf

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjSignPaf ºAutor  ³Vendas CRM          º Data ³  22/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de geracao de chave RSA sobre o MD5 do conteudo do   º±±
±±º          ³arquivo passado via parametro.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJXFUND                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDSignPaf(cFile, lMensagem)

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
Local cMd5File	:= "Md5File"				// Nome do MD5
Local lMd5File	:= FindFunction("Md5File")	// Verifica se usa MD5 novo

Default cFile := ""
Default lMensagem := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza o MD5 utilizando o novo metodo do binário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMd5File
	cTexto := chr(16) + &cMd5File.(cFile,1) + Space(111)
EndIf

nHdl := FOpen(Upper(cFile),FO_READWRITE+FO_EXCLUSIVE) //Exclusivo

If nHdl <=0 
	MsgStop(STR0194 + cFile + STR0195) //"Problemas ao tentar abrir o arquivo " //" para gravação"
	lRet := .F.
EndIf

If lRet
	//Calcula o tamanho a ser lido             
	nTamanho := FSeek(nHdl,0,FS_END) 
	
	If !(lMd5File)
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
	cAssinat += LjAsc2Hex(cAssRSA)
	FWRITE( nHdl, cAssinat, LEN(cAssinat) )
	lRet := .T.
Else
	If !(lArqAssinado)
		MsgStop(STR0198 + cFile) //"Problema na geração da assinatura EAD do arquivo "
	EndIf
EndIf

If nHdl > 0 
	FClose(nHdl)
EndIf

If lRet
	If lMensagem 
		MsgAlert(STR0199 + cFile) //"Arquivo gerado com sucesso: "
	Else 
		Sleep(3000) //Para mostrar a mensagem
	EndIf
EndIf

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
Local cXml		:= "TotvsSA.xml"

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
	cTxtCh	+= '	<nome>TOTVSSA</nome>'+CRLF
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
±±ºPrograma  ³LjHex2Asc ºAutor  ³Vendas CRM          º Data ³  22/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte um texto com caracteres HEXA em texto com carac-   º±±
±±º          ³teres HEXA.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJXFUND                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjHex2Asc(cString)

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
±±ºPrograma  ³LjAsc2Hex ºAutor  ³Vendas CRM          º Data ³  22/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte um texto com caracteres ASCII em texto com carac-  º±±
±±º          ³teres HEXA.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJXFUND                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjAsc2Hex(cString)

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
±±ºPrograma  ³LjBuscaTotºAutor  ³Vendas CRM          º Data ³  22/05/09   º±±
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
Static Function LjBuscaTot( cImposto )
Local cRet := ""
Local aAux := {}
Local nPos := 0
Local nAux := 0

If "T" $ cImposto
	nAux := Val( SubStr(cImposto, 2, 2) + "." + SubStr(cImposto, 4, 2) )
 	aAux := LjSetAliq( "ICMS" )
 	nPos := aScan( aAux, {|x| x[1] == nAux } )   
	cImposto := StrZero( nPos, 2 ) + cImposto
EndIf

Return(cImposto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjBuscaDadosºAutor  ³Vendas CRM          º Data ³  22/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca os Dados na ECF 									  	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJXFUND                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjBuscaDados(cMfAdic , cTipoEcf, cModelo, cVerSB, ;
                             cDtInsSB, cHrInsSB, cCodECF, nUsuEcf,;
                             cSeriePDV)
Local lRet := .T. 

// Recupera letra indicativa de MF adicional
LjGetInfEcf("24",@cMfAdic)

// Recupera Tipo de ECF 
LjGetInfEcf("25",@cTipoEcf)

// Recupera Modelo do ECF  
LjGetInfEcf("27",@cModelo)

// Recupera Versão atual do Software Basico do ECF gravada na MF 
LjGetInfEcf("28",@cVerSB)

// Recupera Data de instalacao da versao atual do Software Basico do ECF
LjGetInfEcf("29",@cDtInsSB)

// Recupera Horario de instalacao da versao atual do Software Basico do ECF
LjGetInfEcf("30",@cHrInsSB)

// Recupera Codigo Nacional do ECF
LjGetInfEcf("40",@cCodECF)

// Recupera N de ordem do usuario do ECF relativo respectiva Reducao Z
LjGetInfEcf("PDV",@nUsuEcf)
LjGetInfEcf("SERIE",@cSeriePDV)

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³LJVerHomolºAutor  ³Microsiga           º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao utilizada exclusivamente para homologacao           º±± 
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
Function LJVerHomol(nHnd, nComando, cBuffer, nTipo, nVias, nRet, nImpHnd)

Local lRet			:= .F.							// Retorno da função
Local cTipTef		:= LjGetStation("TIPTEF")		// Tipo de tef utilizado 
Local lUsaTef		:= LJProFile(2)            		// Configuracao do caixa
Local cSalvBuff		:= ""							// Salva o conteudo para nao perder depois que enviar para impressora
Local cTrataText	:= ""							// Variável para tratamento do texto para impressora, mandar de 3 em 3 linhas
Local cEnviaText	:= ""							// Variável para enviar o texto para impressora de 3 em 3 linhas
Local nRemp			:= 0                                    // Contador do cFim
Local cFim 			:= STR0235								// "ANOTE TELEFONE E ENDERECO NO VERSO"

Default nHnd		:= -1
Default nComando	:= 0
Default cBuffer		:= ""
Default nTipo		:= 0
Default nVias		:= 1
Default nRet		:= -1
Default nImpHnd 	:= 0

If cTipTef == TEF_CLISITEF .AND. lUsaTEF .AND. oTEF:lHomolog	
	lRet := .T.
	If nTipo == 1	// fechamento do cupom - Loop quando não existe comunicação do sistema com a impressora no momento
		cSalvBuff := cBuffer
		While nRet <> 0
			If MsgYesNo(STR0224, STR0050)		//"Deseja imprimir novamente?"#"Atenção"
				Sleep(4000) 
				nRet := ExecDLLRet( nHnd, nComando, cBuffer )
				If nRet <> 0
					cBuffer := cSalvBuff
				Endif
			Else
				oTEF:FinalTrn(0)
				Sleep(4000)
				MsgInfo(STR0225)				//"Transação TEF não foi efetuada. Favor reter o Cupom!"				
				exit
			EndIf
		End
	ElseIf nTipo == 2	// condicao de pagamento - Loop quando não existe comunicação do sistema com a impressora no momento
		While nRet <> 0

			If MsgYesNo(STR0224 , STR0050)		//"Deseja imprimir novamente?"#"Atenção"
				cSalvBuff := cBuffer 			
				Sleep(5000) 				
				nRet := ExeDLLRun2(nHnd, nComando, cBuffer)				
				If nRet <> 0					
					cBuffer := cSalvBuff
				Endif
			Else
				oTEF:FinalTrn(0)                                  								
				Sleep(4000)
				MsgInfo(STR0225)				//"Transação TEF não foi efetuada. Favor reter o Cupom!"				
				IFCancCup( nHdlECF )
				nRet := 1
				exit
			EndIf
		End
	ElseIf nTipo == 3	// comprovante vinculado - Loop de tratamento para enviar no maximo 3 linhas por vez para impressora		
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
	ElseIf  nTipo == 4	// relatorio gerencial - Loop de tratamento para enviar no maximo 3 linhas por vez para impressora
		nRet := ExeDLLRun2(nHnd, nComando, Str(nImpHnd)+'|'+'FechaRelatorioGerencial|'+Str(nVias)+'|') 
		nRet := 0                       
		cTrataText := cBuffer
		While nRet == 0
			cEnviaText := ""
			cEnviaText := SUBSTR(cTrataText,1,60)
			cTrataText := SUBSTR(cTrataText,61)			
		
			If cFim $ cEnviaText  
				nRemp +=	1	
				cEnviaText := SubStr(cEnviaText, 1, RAT("O", cEnviaText))
			EndIf
			If nRemp == 1
				cTrataText := ""
			EndIf       
			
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
±±ºPrograma  ³LOJXGERCFDºAutor  ³Microsiga           º Data ³  05/13/09   º±±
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

Function LOJXGERCFD(lFisc , lConf , aMsgCert)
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
±±ºPrograma  |LJXListFolºAutor  ³Microsiga           º Data ³  05/27/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta tela com dodos dos CFDs gerados                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SigaLoja - Mexico                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJXListFol(aMsgCert)
Local oDlg
Local oBrowse

Default	aMsgCert := {}
                      
If Len(aMsgCert) > 0
	DEFINE MSDIALOG oDlg FROM 0,0 TO 230,410 PIXEL TITLE STR0229	// # "Foram gerados os seguintes CFDs"

	oBrowse := TSBrowse():New(03,03,200,90,oDlg,,16,,1)
	oBrowse:AddColumn( TcColumn():New(STR0230,,,,) )		// #"Aprovacao"
	oBrowse:AddColumn( TcColumn():New(STR0231,,,,) )   	// #"Certificado"
	oBrowse:AddColumn( TcColumn():New(STR0232,,,,) )	    // #"Folio"
	oBrowse:SetArray(aMsgCert)
	DEFINE SBUTTON FROM 95,155  TYPE 1 ACTION oDlg:End() ENABLE OF oDlg                             

	ACTIVATE MSDIALOG oDlg CENTERED
EndIf
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxDVaCampºAutor  ³  Vendas Clientes   º Data ³  19/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida campos, obrigando CPF/CNPJ quando informa Nome/End  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ ExpC1 - CGC do cliente                                     º±±
±±º			 ³ ExpC2 - Nome do cliente                                    º±±
±±º 		 ³ ExpC2 - Endereco do cliente                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpL1 - Retorno da funcao T ou F                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjxDVaCamp(cCgc, cNome, cEnd)

Local lRet := .T. // Retorno da Função

DEFAULT cCgc  := ""
DEFAULT cNome := "" 
DEFAULT cEnd  := ""

//Quando PAF, verifica Nome e/ou Endereço infomado, obriga informar o CPF/CNPJ
If LjNfPafEcf(SM0->M0_CGC) 
	lRet := !( Empty(cCgc) .AND. (!Empty(cNome) .OR. !Empty(cEnd)) )

	If !lRet 
		MsgStop( STR0139 ) 		// "CPF/CNPJ inválido!"
	EndIf 
EndIf
	
Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxModPaf ºAutor  ³  Vendas & CRM      º Data ³  28/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza o retorno do Modulo Usado no PafEcf                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ Nil                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpC1 - Modulo                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SigaLoja/FrontLoja                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxModPaf()
Return "PROTHEUS"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxDMoney ºAutor  ³  Vendas & CRM      º Data ³  11/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se a forma passada e dinheiro utilizando o campo  º±±
±±º          ³ E5_FORMAPG caso exista na base.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SigaLoja/FrontLoja                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxDMoney( cAlias, cE5Moeda, cE5FormaPg)

Local lRet			:= .F.
Local cForma		:= ""

If cE5FormaPg == NIL
	If (cAlias)->(FieldPos("E5_FORMAPG")) > 0
		cForma := AllTrim((cAlias)->E5_FORMAPG)
	Else
		cForma := AllTrim(cE5Moeda)
	EndIf
Else
	cForma := AllTrim(cE5FormaPg)
EndIf

lRet := IsMoney( cForma )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjConPrEstºAutor  ³  Vendas & CRM      º Data ³  28/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ Nil                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpC1 - Modulo                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SigaLoja/FrontLoja                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjConPrEst(aSb)

Local aRet	:= {} 		// Retorno
Local nSb 	:=   1		// Contador

For nSb := 1 To   Len(aSb) 

	DBSelectArea("SB2")
	DBSetOrder(1)
	If DBSeek( xFilial("SB2") + aSb[nSb][1] + aSb[nSb][5] )
		aSb[nSb][6]	:= cValToChar(SB2->B2_QATU)
		//PAF-ECF: Chave MD5
		aSb[nSb][7]	:= cValToChar(SB2->B2_USAI)
		If SB2->(FieldPos("B2_PAFMD5")) > 0
			aSb[nSb][8]	:= SB2->B2_PAFMD5
		EndIf                      		
	Else
		aSb[nSb][6]	:= "0"
	EndIf

Next nSb

Aadd(aRet, aSb)

Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxGetMid ºAutor  ³  Vendas Clientes   º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Possibilita a consulta de Midias e retorna o codigo        º±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±³Sintaxe	 ³ LjxGetMid(ExpC1)                                     	  º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºParametro ³ ExpC1 - Codigo da Midia                                    º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±± 
±±ºRetorno   ³ ExpC1 - Retorno da funcao Codigo da Midia                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SigaLoja/FrontLoja                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 										         
Function LjxGetMid(cCodMidia)				    

Local oCodMidia			:= Nil								  // Objeto para digitar o codigo da midia
Local oDescMidia 	    := Nil 								  // Objeto para mostrar descrição da midia 
Local cDescMidia 		:= Subst(Posicione("SUH",1,xFilial("SUH")+cCodMidia,"UH_DESC"),1,30) // Descricao da midia
Local cCodMidIni		:= cCodMidia                      // Codigo inicial da Midia
DEFAULT cCodMidia  		:= Space(TamSX3("UH_MIDIA")[1])  // Codigo da Midia 
		
DEFINE MSDIALOG oWindMid FROM 47,130 TO 200,550 TITLE STR0244 PIXEL OF GetWndDefault() // Alteracao de Midia
     
	@ 04, 05 TO 28, 85 LABEL STR0245 OF oWindMid PIXEL   // Midia
	@ 13, 15 MSGET oCodMidia VAR cCodMidia F3 "SUH" SIZE 40,10  OF oWindMid PIXEL Valid !Empty(cCodMidia) .AND. ExistCpo("SUH",cCodMidia) .And. SUH->UH_VALIDO=="1"  	 	      	            
	oCodMidia:cSx1Hlp:="UH_MIDIA"	
	oCodMidia:bLostFocus := { || cDescMidia := Subst(Posicione("SUH",1,xFilial("SUH")+cCodMidia,"UH_DESC"),1,30), oCodMidia:Refresh() }
	
	@ 30, 05 TO 54, 210 LABEL STR0246 OF oWindMid PIXEL	  // " Descricao da Midia 		
   	@ 39, 15 MSGET oDescMidia VAR cDescMidia WHEN .F. PIXEL   
	 				  
	DEFINE SBUTTON FROM 060,007 TYPE 1 ACTION (oWindMid:End()) ENABLE OF oWindMid 	
	DEFINE SBUTTON FROM 060,037 TYPE 2 ACTION (oWindMid:End(),cCodMidia := cCodMidIni) ENABLE OF oWindMid

ACTIVATE MSDIALOG oWindMid CENTER
Return(cCodMidia)  
     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxValMid ºAutor  ³  Vendas Clientes   º Data ³  22/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida cadastro de Midia, verifica se conten registros     º±±
±±º          ³ e se estao validos    					        		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpL1 - Retorno da validação funcao		                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SigaLoja/FrontLoja                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 										         
Function LjxValMid()							    

Local lRet := .F. // Retorno
  
DbSelectArea("SUH")
DbSetOrder(1)    

If DbSeek(xFilial("SUH"),.T.)  
	While !Eof()
    	If SUH->UH_VALIDO=="1"
			lRet := .T.
			Exit
		EndIf
		DbSkip()
	End	
Else
	lRet := .F.
EndIf

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxGetGar ºAutor  ³  Vendas Clientes   º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Possibilita a consulta de Garantia e retorna o codigo      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpC1 - Retorno da funcao Codigo da Midia                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SigaLoja/FrontLoja                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 										         
Function LjxGetGar(cCodProd)				    

Local oCodMidia			:= Nil								  // Objeto para digitar o codigo do produto
Local oDescMidia 	    := Nil 								  // Objeto para mostrar descrição do produto
Local cDescMidia 		:= ""								  // Descricao do produto
Local cCodMidIni		:= "X"                                // Inicial X
Local cRetSerie         := ""              					  // Codigo inicial 

DEFAULT cCodProd  		:= Space(TamSX3("BF_NUMSERI")[1])    // Codigo Produto

If !GetRpoRelease ("R5")
	Return Nil 
EndIf          
			
DEFINE MSDIALOG oWindMid FROM 47,130 TO 150,550 TITLE STR0253 PIXEL OF GetWndDefault() // Alteracao
     
	@ 04, 05 TO 28, 180 LABEL STR0253 OF oWindMid PIXEL   // Produto
	@ 13, 15 MSGET oCodMidia VAR cCodProd F3 "SBF1" SIZE 150,10  OF oWindMid PIXEL Valid !Empty(cCodProd)
	oCodMidia:cSx1Hlp:="BF_NUMSERI"	
	 				  
	DEFINE SBUTTON FROM 030,007 TYPE 1 ACTION (oWindMid:End()) ENABLE OF oWindMid 	
	DEFINE SBUTTON FROM 030,037 TYPE 2 ACTION (oWindMid:End(),cCodProd := cCodMidIni) ENABLE OF oWindMid

ACTIVATE MSDIALOG oWindMid CENTER
Return(cCodProd)  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ LjAddNcc    ³ Autor ³ Vendas Clientes    ³ Data ³ 11.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Adiciona a NCC no Array para ser utilizado na Venda        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Prefixo do Título                                  ³±±
±±³          ³ ExpC2 - Numero do Título                                   ³±±
±±³          ³ ExpA3 - Notas de Crédito Utilizadas                        ³±±
±±³          ³ ExpA4 - Notas de Crédito Disponiveis                       ³±±
±±³          ³ ExpN5 - Valor dos Creditos Utilizados                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExL1 - True ou False                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Uso      ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/              
Static Function LjAddNcc(cPrefixo,cNumero,aNCCUse,aNCCItens,nNCCSel) 

Local lRet 		:= .T. 	// Retorno
Local nPosNCC   := 0    // Pos Ncc 
Local nX		:= 0 	// COntador
                                                                                                
DEFAULT cPrefixo	:= ""
DEFAULT cNumero		:= ""
DEFAULT aNCCUse 	:= {}
DEFAULT aNCCItens 	:= {}
DEFAULT nNCCSel		:= 0

If Empty(cPrefixo) .AND. Empty(cNumero)

	MsgStop(STR0260)	//"Informe o Prefixo e Número correspondente ao título de crédito"
	lRet := .F. 

Else
	If ( nPosNCC := aScan( aNccItens, { |x| x[9]+x[3] == cPrefixo+cNumero })) > 0 		
	    If aScan( aNCCUse, {|x| x[9]+x[3] == cPrefixo+cNumero}) == 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Será utilizada a primeira posição do Array.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(aNCCUse[1][9]) .AND. Empty(aNCCUse[1][3]) .AND. Empty(aNCCUse[1][4]) .AND. aNCCUse[1][2] == 0
				For nX:= 1 To Len(aNCCItens[nPosNCC])
						aNCCUse[1][nX] := aNCCItens[nPosNCC][nX]						
				Next nX							
			Else
			    Aadd( aNCCUse, aNccItens[nPosNCC] )
			Endif 	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Marca titulo de crédito.                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aNCCUse[Len(aNCCUse)][1]:= .T.	    			
		Else
			MsgStop(STR0258)	//"O título de crédito já foi adicionado a lista para seleção."
			lRet := .F. 						
		Endif 	    
	Else	
		MsgStop(STR0259)	//"Não foi encontrad0 o título de crédito connforme prefixo e número informado."
		lRet := .F. 
	Endif       
Endif 	
If lRet
	cPrefixo 	:= Space(TamSx3("E1_PREFIXO")[1])
	cNumero 	:= Space(TamSx3("E1_NUM")[1])	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza Valor ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nNCCSel := 0
	For nX:=1 To Len(aNCCUse)
		If aNCCUse[nX][1] 
			nNCCSel	+= aNCCUse[nX][2]
		Endif 			
	Next nX	
Endif
Return lRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJXTotalCFºAutor  ³Vendas CRM          º Data ³  08/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula total liquido do Cupom Fiscal        	  			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LJXTotalCF                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJXTotalCF(nItem, lDescAcr)
Local nCont			:= 0
Local nTotal		:= 0
Local nPosVlrItem	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VLRITEM"})][2]	// Posicao do valor do item
Local nPosEntrega   := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_ENTREGA"})][2]	// Posicao da Entrega
Local nPosDelet		:= Len(aHeader)+1															// Posicao do controle de delecao de linha
Local cEntrega		:= ""																		// Tipo de Entrega do item

DEFAULT nItem 		:= -1																		// Posicao do itens no aCols que nao sera totalizado
DEFAULT lDescAcr	:= .F.																		// Considerar desconto e acrescimo da nota

For nCont := 1 To Len(aCols)
	If !aCols[nCont][nPosDelet] .AND. !(nCont == nItem)
		cEntrega := ""
		If nPosEntrega > 0
			If ValType(aCols[nCont][nPosEntrega]) == "C"
				cEntrega := aCols[nCont][nPosEntrega]
			EndIf
		EndIf
		
		If LJXTpRetira(cEntrega)
			nTotal += aCols[nCont][nPosVlrItem]
		EndIf
	EndIf
Next

//Subtrai valor de desconto no total
If lDescAcr
	nTotal -= Lj7T_DescV(2)		// Subtrai desconto total 
	nTotal += Lj7CalcFrete()	// Soma com o valor total de Frete
	nTotal += aAcrescimo[1]		// Calculo do valor de acrescimo total
EndIf

Return nTotal

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJXTpRetira     ºAutor  ³Vendas Clientes º Data ³  08/07/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna se o tipo de entrega eh retirada imediata			º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cEntrega : Tipo de entrega a ser analisado.    				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Loja701                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/									
Function LJXTpRetira(cEntrega)     
Local lRet := .F.

DEFAULT	cEntrega	:= ""

cEntrega := AllTrim(cEntrega)

lRet :=	(	Empty(cEntrega)		) .OR.	;
		(	cEntrega == "2"		)
		
Return lRet               

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjPclIdCar ºAutor  ³  Vendas & CRM      º Data ³  24/05/10  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna Mensagem para Template de Posto de Combustivel     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpC1 - Mensagem: Placa/KM                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TPL - Postos de Combustiveis e Lubrificantes               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjPclIdCar()                 
Local cTexto := ""
                             
If !Empty(cPlaca)
	cTexto := STR0247 + cPlaca //"Placa:" 
EndIf

If !Empty(cKm)
	cTexto += STR0254 + cKm //" Km:"
EndIf

Return( cTexto )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |LjxTipArq	  ³ Autor ³ Vendas Clientes     ³ Data ³ 14/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza a montagem da tela para que possa ser informado	  ³±±
±±³          ³ o tipo de arquivo que sera gerado 1=Sintegra 2=Sped	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. Se for precionado o botao de Ok.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT\SIGALOJA                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxTipArq(	cTitulo	, nOpcao )	

Local oDlg          := Nil
Local oTipoRel		:= Nil			   // Objeto para o tipo de arquivo a ser gerado
Local nTipoRel		:= 1			   // Variavel que tera o tipo de relatorio 1= Sintegra 2=Sped
Local lRetValue     := .F.

	DEFINE MSDIALOG oDlg FROM  15,6 TO 260,300 TITLE cTitulo PIXEL
	
	@ 013,008 Radio oTipoRel Var nTipoRel Items "CONVENIO 57/95", "ATO COTEPE 09/08" 3D Size 85,10 PIXEL OF oDlg 
	
	nOpcao := nTipoRel	
				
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
	
nOpcao := nTipoRel

Return( lRetValue )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |LjxNomeArq  ³ Autor ³ Vendas Clientes     ³ Data ³ 14/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza a montagem do nome do arquivo para opcao 12 no menu³±±
±±³          ³ fiscal													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cNomeArq - retorna o nome do arquivo					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT\SIGALOJA                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxNomeArq()	
Local cDiaMes   := SubStr(StrTran(DtoC(Date()), "/"), 1 , Len(StrTran(DtoC(Date()), "/")) - 2) 
Local cAno      := cValToChar(Year(Date())) 
Local cNomeArq  := ""

cNomeArq := _NUMLAUDO + cDiaMes + cAno + StrTran( Time(), ":") + ".txt"

Return(cNomeArq)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |LjxArqIdPaf ³ Autor ³ Vendas Clientes     ³ Data ³ 30/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera Arquivo PAFLISTA									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ 														      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT\SIGALOJA                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function LjxArqIdPaf()
Local cChaveMd5 	:= ""
Local nHandle 		:= 0 						// Handle para tratamento do arquivo a ser criado
Local cPath			:= ""                                
Local cLinhaArq		:= ""						// Nome do arquivo da Lista
Local cLinha		:= ""						// Conteudo do arquivo de Identificação do PAF, no formato definido no Ato Cotepe
Local cNomeCom    	:= ""						// Nome comercial do Aplicativo PAF-ECF
Local nCountN3		:= 0						// Contados Registros tipo N3

//Verifica se usa Md5 novo
If !(FindFunction("Md5File"))
	//"O binário está desatualizado. Por favor, realize o update da referência 090818P ou atualize o binário para a referência igual ou superior a 100601A."
	MsgStop(STR0236)
	Return NIL
EndIf

//Path do client
cPath := GetClientDir()

//Sempre deverá gerar um novox arquivo na inicialização do PAF
fErase(cPath + "PAFLISTA.TXT")

//Cria o arquivo
nHandle := fCreate(cPath + "PAFLISTA.TXT")

//REGISTRO TIPO N1 - IDENTIFICAÇÃO DO DESENVOLVEDOR DO PAFECF:
cLinha	:= "N1"						// 01 - Tipo de registro 
cLinha	+= PADL( _CNPJTOT, 	14)		// 02 - CNPJ
cLinha 	+= PADR( _INSCEST,	14)		// 03 - Inscrição Estadual
cLinha	+= PADR( _INSCMUN, 	14)		// 04 - Inscrição Municipal 	
cLinha	+= PADR( _RAZSOC,	50)		// 05 - Razão Social
fWrite(nHandle,cLinha + Chr(10) )

//REGISTRO TIPO N2 - IDENTIFICAÇÃO DO PAF-ECF
cNomeCom    := LjxModPaf() + " 11"
cLinha	:= "N2"							// 01 - Tipo de registro 
cLinha	+= PADR( _NUMLAUDO, 	10)		// 02 - Laudo do PAFECF
cLinha	+= PADR( cNomeCom, 		50)		// 03 - Nome do PAF-ECF
cLinha	+= PADR( '11',	10)		// 04 - Versão do PAFECF
fWrite(nHandle,cLinha + Chr(10) )

//REGISTRO TIPO N3 - Principal programa     
cChaveMd5 	:= "B300947472D4C482B759DDE8BC07B828"
cLinhaArq	:= "SIGAPAF11.EXE"
cLinha		:= "N3"						// 01 - Tipo de registro 
cLinha		+= PADR(cLinhaArq,	50)		// 02 - Nome do arquivo "executavel" * Conforme orientação Polimg, arquivos DLL´s deverão ser listados
cLinha		+= PADR(cChaveMd5,	32)		// 03 - Código de autenticação (MD-5)		
fWrite(nHandle,cLinha + Chr(10) )
Aadd(aMd5Paf,cLinhaArq+"*"+cChaveMd5) 	// Armazena Arquivo + MD5
nCountN3++

//REGISTRO TIPO N3 - Executavel Rataguarda
cChaveMd5 	:= "31411A99CE43A4FF9985011D543916C6"
cLinhaArq	:= "SmartClient.exe"
cLinha		:= "N3"						// 01 - Tipo de registro 
cLinha		+= PADR(cLinhaArq,	50)		// 02 - Nome do arquivo "executavel" * Conforme orientação Polimg, arquivos DLL´s deverão ser listados
cLinha		+= PADR(cChaveMd5,	32)		// 03 - Código de autenticação (MD-5)		
fWrite(nHandle,cLinha + Chr(10) )
Aadd(aMd5Paf,cLinhaArq+"*"+cChaveMd5) 	// Armazena Arquivo + MD5
nCountN3++

//REGISTRO TIPO N3 - Demais Arquivos utilizados na aplicação - DLL´s de Fabricantes dos ECF´s Homologados
cLinha := "N3ATO17.DLL                                         BCF5ECBBCE4B2B2FD00FFCFE876CB99A"
fWrite(nHandle,cLinha + Chr(10) )
Aadd(aMd5Paf,"ATO17.DLL*BCF5ECBBCE4B2B2FD00FFCFE876CB99A") 	// Armazena Arquivo + MD5
nCountN3++

cLinha := "N3BEMAFI32.DLL                                      E891CD33369AF71645D48F466A848E7F"
fWrite(nHandle,cLinha + Chr(10) )
Aadd(aMd5Paf,"BEMAFI32.DLL*E891CD33369AF71645D48F466A848E7F") 	// Armazena Arquivo + MD5
nCountN3++

cLinha := "N3BEMAMFD.DLL                                       483F9FF94D16D45FF3C216187B3C153C"
fWrite(nHandle,cLinha + Chr(10) )
Aadd(aMd5Paf,"BEMAMFD.DLL*483F9FF94D16D45FF3C216187B3C153C") 	// Armazena Arquivo + MD5
nCountN3++

cLinha := "N3BEMAMFD2.DLL                                      2F53EAC58CF3029A7D41B136FF2BB032"
fWrite(nHandle,cLinha + Chr(10) )
Aadd(aMd5Paf,"BEMAMFD2.DLL*2F53EAC58CF3029A7D41B136FF2BB032") 	// Armazena Arquivo + MD5
nCountN3++

cLinha := "N3CONVECF.DLL                                       64A64AEE06E70E22B0685B2640ECB302"
fWrite(nHandle,cLinha + Chr(10) )
Aadd(aMd5Paf,"CONVECF.DLL*64A64AEE06E70E22B0685B2640ECB302") 	// Armazena Arquivo + MD5
nCountN3++

cLinha := "N3DARUMA32.DLL                                      AC45BABBE46C6821E6F828C2AEBE2A4B"
fWrite(nHandle,cLinha + Chr(10) )
Aadd(aMd5Paf,"DARUMA32.DLL*AC45BABBE46C6821E6F828C2AEBE2A4B") 	// Armazena Arquivo + MD5
nCountN3++

cLinha := "N3DLLG2.DLL                                         60842965EF2F33DE1A6B053794D7F946"
fWrite(nHandle,cLinha + Chr(10) )
Aadd(aMd5Paf,"DLLG2.DLL*60842965EF2F33DE1A6B053794D7F946") 	// Armazena Arquivo + MD5
nCountN3++

cLinha := "N3INTERFACEEPSON.DLL                                B3FF2972603BAD50C23D6BA9AF1129A7"
fWrite(nHandle,cLinha + Chr(10) )
Aadd(aMd5Paf,"INTERFACEEPSON.DLL*B3FF2972603BAD50C23D6BA9AF1129A7") 	// Armazena Arquivo + MD5
nCountN3++

cLinha := "N3SWMFD.DLL                                         61B0206C94A4AC338D748A8C38B18A96"
fWrite(nHandle,cLinha + Chr(10) )
Aadd(aMd5Paf,"SWMFD.DLL*61B0206C94A4AC338D748A8C38B18A96") 	// Armazena Arquivo + MD5
nCountN3++


// REGISTRO TIPO N9 - TOTALIZAÇÃO DO ARQUIVO 
cLinha	:= "N9"								// 01 - Tipo de registro 
cLinha	+= PADL( _CNPJTOT, 	14)				// 02 - CNPJ
cLinha 	+= PADR( _INSCEST,	14)				// 03 - Inscrição Estadual
cLinha	+= ALLTRIM( StrZero(nCountN3,6) )	// 04 - Total de registros tipo N3 

fWrite(nHandle,cLinha + Chr(10) )
             
fClose(nHandle)                           

//Assina Arquivo
LjMsgRun( "Arquivo PAFLISTA.TXT gerado com sucesso",, { || LjxDSignPaf(cPath + "PAFLISTA.TXT",.F.)} ) 

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |LjxCooDav   ³ Autor ³ Vendas Clientes     ³ Data ³ 30/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza COO quando emite DAV por ECF					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ 														      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT\SIGALOJA                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function LjxCooDav(cL1Num, cCoo)
Local cPafMd5 := ""
   
DbSelectArea("SL1")
DbSetOrder(1)      // L1_FILIAL + L1_NUM
     
If DbSeek(xFilial("SL1")+cL1Num) 
	//Gera chave MD5
	cPafMd5 := LjxPAFMD5("SL1")     
		
	Reclock("SL1",.F.)
	SL1->L1_COODAV	:= cCoo
	SL1->L1_PAFMD5	:= cPafMd5
	SL1->(MsUnlock())
EndIf
   
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |LjxArqIdEmp ³ Autor ³ Vendas Clientes     ³ Data ³ 30/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria arquivo PAFLISTA.TXT								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ 														      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT\SIGALOJA                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function LjxArqIdEmp(cCnpjTotvs, cNomeCom, cMd5Master, cCnpjCli )
Local cArquivo		:= ""
Local nHandle 		:= 0 						// Handle para tratamento do arquivo a ser utilizado
Local cPath			:= ""
Local cLinha		:= ""						//Conteúdo da linha
Local cBuffer		:= ""						//Conteúdo do arquivo
Local nSize 		:= 0						// Tamanho do arquivo a ser lido
Local nPos			:= 0						//Posição de leitura do conteúdo do arquivo
Local cVariavel		:= ""						//Variavel que será atualizada

Default	cCnpjTotvs 	:= ""
Default	cNomeCom    := ""
Default	cMd5Master  := ""
Default	cCnpjCli    := ""    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PAF-ECF teste 106 do Roteiro 1.4 Ato Cotepe 0106: Armazenar CNPJ da TOTVS, nome comercial do PAF-ECF e MD5 do principal.³
//³arquivo executável, para não alterar a estrutura do SIGAMAT.EMP a validação será através do arquivo PAFEMP.TXT.		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                             
//Path do Clent                                                               
cPath 		:= GetClientDir()

//Caminho completo do arquivo(Path do client + nome do arquivo)
cArquivo 	:= cPath + "PAFEMP.TXT"
                                             
//PAF-ECF: Arquivo deverá ser criado quando não existir
If !File( cArquivo )
	cCnpjTotvs 	:= _CNPJTOT
	cNomeCom    := LjxModPaf()
	cMd5Master  := _MD5PAFECF
	cCnpjCli    := SM0->M0_CGC	
	
	//Cria o arquivo
	nHandle := fCreate(cArquivo)

	cLinha 		:=  "CnpjTotvs:" + Encript(cCnpjTotvs) 
	fWrite(nHandle,cLinha + Chr(10) )
	
	cLinha 		:=  "NomeCom:" + Encript(cNomeCom) 
	fWrite(nHandle,cLinha + Chr(10) )

	cLinha 		:=  "Md5Master:" + Encript(cMd5Master) 
	fWrite(nHandle,cLinha + Chr(10) )

	cLinha 		:=  "CnpjCli:" + Encript(cCnpjCli) 
	fWrite(nHandle,cLinha + Chr(10) )
	
	fClose(nHandle)                           	
Else
	//Abre arquivo com dados CNPJTOTVS, NomeComercial, MD5Principal, CNPJCliente
	nHandle := fOpen(cArquivo)
	
	If nHandle == -1
		MsgStop("Ocorreu um erro ao ler o arquivo criptografado:"+cArquivo)
	EndIf
	
	nSize 	:= FSeek( nHandle, 0, 2 )
	FSeek( nHandle, 0 )
	cBuffer := Space( nSize )	
	FRead( nHandle, @cBuffer, nSize )
	fClose(nHandle)		
	  
	//Atualiza Posicao a ser lida
	nPos := At(Chr(10), cBuffer)
	
	While nPos > 0
		//Atualiza Linha
		cLinha := SubStr(cBuffer,1,nPos)
		
		//Atualiza Conteudo do arquivo
		cBuffer := SubStr(cBuffer,nPos+1,Len(cBuffer)-nPos)

		//Atualiza Posicao a ser lida na linha
		nPos := At(":", cLinha)

		//Atualiza o nome da Variavel
		cVariavel := "c" + SubStr(cLinha,1,nPos-1)
		                                                  		
		cLinha	:= SubStr(cLinha,nPos+1,Len(cLinha))
		cLinha	:= Encript(cLinha,0)					//Decript do conteúdo
		cLinha 	:= SubStr(cLinha,1,Len(cLinha)-1) 		//PH -> Estava retornando um caracter a mais no final

		If cVariavel == "cCnpjTotvs"
        	cCnpjTotvs 	:= cLinha
		ElseIf cVariavel == "cNomeCom"
			cNomeCom	:= cLinha
		ElseIf cVariavel == "cMd5Master"		
			cMd5Master	:= cLinha
		ElseIf cVariavel == "cCnpjCli"		
			cCnpjCli	:= cLinha
		EndIf
		
		//Atualiza Posicao a ser lida
		nPos := At(Chr(10), cBuffer)
	End	
EndIf
	
Return Nil                   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |LjxGrvMdz	  ³ Autor ³ Vendas Clientes     ³ Data ³ 30/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava tabela de apoio MDZ								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ 														      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT\SIGALOJA                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function LjxGrvMdz(cSimbol, nValor, cTipo, cNomeCli, cCgcCli)
Local cCoo 		:= ""
Local cGnf 		:= "000000"
Local cGrg		:= "000000"
Local cCdc		:= "000000"
Local cCCF		:= "000000"
Local cSerPdv	:= LjGetStation("SERPDV")
Local cPafMd5	:= ""
Local cPDV 		:= ""

Default cSimbol 	:= ""                   
Default cTipo		:= ""
Default nValor  	:= 0
Default cNomeCli	:= ""
Default cCgcCli		:= ""

If AliasInDic( "MDZ" )

	IfPegCupom( nHdlECF, @cCoo ) 
	IFPegPDV(nHdlECF, @cPDV)

	If cSimbol == "R4"
		IFStatus(nHdlECF, "35", @cCCF)
	ElseIf cSimbol <> "NC"
			
		IFStatus(nHdlECF, "36", @cGnf)		
		
		If cSimbol == "RG"
			IFStatus(nHdlECF, "37", @cGrg)		
		EndIf		
	EndIf
	
	
	DbSelectArea("MDZ")
	RecLock("MDZ" , .T.)
	MDZ->MDZ_FILIAL	:= xFilial("MDZ")
	MDZ->MDZ_PDV	:= cPDV
	MDZ->MDZ_COO 	:= cCoo
	MDZ->MDZ_GNF 	:= cGnf
	MDZ->MDZ_Grg 	:= cGrg
	MDZ->MDZ_CDC	:= cCdc
	MDZ->MDZ_CCF	:= cCCF
	MDZ->MDZ_SIMBOL	:= cSimbol
	MDZ->MDZ_TIPO	:= cTipo
	MDZ->MDZ_VALOR	:= nValor
	MDZ->MDZ_SERPDV	:= cSerPdv
	MDZ->MDZ_DATA	:= dDataBase
	MDZ->MDZ_HORA	:= Left(Time(),5)
	MDZ->MDZ_NOMCLI	:= cNomeCli
	MDZ->MDZ_CGCCLI	:= cCgcCli
	cPafMd5 		:= LjxPAFMD5("MDZ")     //Chave MD5
	MDZ->MDZ_PAFMD5	:= cPafMd5       
	MDZ->MDZ_SITUA	:= "00"
	MDZ->(MsUnlock())
	
EndIf
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxMd5CF   ºAutor  ³  Vendas & CRM      º Data ³  30/12/10  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna MD5 da PAFLISTA.TXT para emissao de cupom fiscal   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Chave MD5                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFRT\SIGALOJA                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxMd5CF()
Local cMd5Paf 	:= ""              
//MD5 PAFLISTA.TXT
cMd5Paf	:= "2F59409EA6A84895E09977C353F85542"

Return cMd5Paf


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxPAFMD5  ºAutor  ³  Vendas & CRM      º Data ³  16/12/10  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PAF-ECF													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpC1 - valor(PAFMD5) para validacao do Registro(PAF-ECF)  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFRT\SIGALOJA                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxPAFMD5(cAlias)    

Local cPafMd5	:= ""	//Conteudo MD5 para retorno da function 

Default cAlias 	:= ""	

	If SubStr( cAlias, 1, 3 ) == "SL1"          
	
        cPafMd5 := AllTrim((cAlias)->L1_DOC)
        cPafMd5 += AllTrim((cAlias)->L1_NUMCFIS)
        cPafMd5 += AllTrim((cAlias)->L1_NUMORC)
        cPafMd5 += AllTrim(cValToChar((cAlias)->L1_EMISSAO)) 
        cPafMd5 += AllTrim(cValToChar((cAlias)->L1_VLRTOT))
        cPafMd5 += AllTrim((cAlias)->L1_CONTDOC)
        cPafMd5 += AllTrim((cAlias)->L1_SERPDV)
        cPafMd5 += AllTrim((cAlias)->L1_STORC)
        cPafMd5 := MD5(cPafMd5,2)        		
        
	ElseIf 	SubStr( cAlias, 1, 3 ) == "SL2"
	
		cPafMd5 := AllTrim((cAlias)->L2_SERPDV)
		cPafMd5 += AllTrim((cAlias)->L2_DOC)
		cPafMd5 += AllTrim((cAlias)->L2_CONTDOC)
		cPafMd5 += AllTrim((cAlias)->L2_PRODUTO)    
		cPafMd5 += AllTrim(cValToChar((cAlias)->L2_QUANT))
		cPafMd5 += AllTrim(cValToChar((cAlias)->L2_VRUNIT))
		cPafMd5 += AllTrim(cValToChar((cAlias)->L2_VLRITEM))
		If SL2->(FieldPos("L2_SITTRIB")) > 0
			cPafMd5 += AllTrim((cAlias)->L2_SITTRIB)
   		EndIf
    	cPafMd5 += AllTrim((cAlias)->L2_VENDIDO)
		cPafMd5 := MD5(cPafMd5,2)	 

	ElseIf 	SubStr( cAlias, 1, 3 ) == "SL4"

		cPafMd5 := AllTrim((cAlias)->L4_SERPDV)
		cPafMd5 += AllTrim((cAlias)->L4_DOC)    	//COO
		cPafMd5 += AllTrim((cAlias)->L4_CONTDOC)  //CCF
		cPafMd5 += AllTrim((cAlias)->L4_CONTONF)  //GNF
		cPafMd5 := MD5(cPafMd5,2) 

	ElseIf 	SubStr( cAlias, 1, 3 ) == "SFI"

		cPafMd5 := AllTrim((cAlias)->FI_SERPDV)
		cPafMd5 += AllTrim((cAlias)->FI_NUMREDZ)
		cPafMd5 += AllTrim((cAlias)->FI_COO)
		cPafMd5 += AllTrim((cAlias)->FI_CRO)
		cPafMd5 += AllTrim(cValToChar((cAlias)->FI_DTMOVTO))
		cPafMd5	+= AllTrim(cValToChar((cAlias)->FI_DTREDZ))
		cPafMd5 += AllTrim(cValToChar((cAlias)->FI_HRREDZ))
		cPafMd5 += AllTrim(cValToChar((cAlias)->FI_VALCON))
		cPafMd5	+= AllTrim(cValToChar((cAlias)->FI_DESC))
		cPafMd5 := MD5(cPafMd5,2)

	ElseIf 	SubStr( cAlias, 1, 3 ) == "SB1"
			
			//Envia em branco para ser atualizado no PDV
			cPafMd5	:= "" 
			
	ElseIf 	SubStr( cAlias, 1, 3 ) == "SFI"
			
			cPafMd5 := AllTrim((cAlias)->FI_SERPDV)
			cPafMd5 += AllTrim((cAlias)->FI_NUMREDZ)
			cPafMd5 += AllTrim((cAlias)->FI_COO)
			cPafMd5 += AllTrim((cAlias)->FI_CRO)
			cPafMd5 += AllTrim(cValToChar((cAlias)->FI_DTMOVTO))
			cPafMd5	+= AllTrim(cValToChar((cAlias)->FI_DTREDZ))
			cPafMd5 += AllTrim(cValToChar((cAlias)->FI_HRREDZ))
			cPafMd5 += AllTrim(cValToChar((cAlias)->FI_VALCON))
			cPafMd5	+= AllTrim(cValToChar((cAlias)->FI_DESC))
			cPafMd5 := MD5(cPafMd5,2)

	ElseIf 	SubStr( cAlias, 1, 3 ) == "MDZ"			
	
			cPafMd5 := AllTrim((cAlias)->MDZ_COO)
			cPafMd5 += AllTrim((cAlias)->MDZ_GNF)
			cPafMd5 += AllTrim((cAlias)->MDZ_GRG)
			cPafMd5 += AllTrim((cAlias)->MDZ_CDC)
			cPafMd5 += AllTrim(cValToChar((cAlias)->MDZ_VALOR))
			cPafMd5 += AllTrim((cAlias)->MDZ_SERPDV)
			cPafMd5 += AllTrim(cValToChar((cAlias)->MDZ_HORA))
			cPafMd5 += AllTrim(cValToChar((cAlias)->MDZ_DATA))
			cPafMd5 += AllTrim((cAlias)->MDZ_CCF)
			cPafMd5 := MD5(cPafMd5,2)          
				
	EndIf          
	
Return cPafMd5    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxSinteg º Autor  ³  Vendas & CRM      º Data ³  04/08/11  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera arquivo CONVENIO 57/95(Sintegra) para o PAF-ECF		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFRT\SIGALOJA                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjxSinteg()
Local aParamPerg	:= {}   
Local aItem			:= {}
Local cTitulo		:= STR0264 	//"SINTEGRA"
Local cText1		:= STR0262 	//"Esta rotina tem como objetivo gerar o arquivo pre-formatado de acordo com os"
Local cText2		:= STR0263 	//"Convenios ou Portarias indicado nos parametros"
Local cPerg			:= "MTA940"
Local aSays			:= {}
Local aButtons		:= {}
Local nOpca			:= 0
Local nTamSX1		:= 0
Local cPathSrv		:= ""	
Local cFileSrv		:= ""
Local cPathLocal	:= ""	
Local cFileLocal	:= ""  

//Chama Rotina Static de Atualizacao SX1 do Mata940
StaticCall(MATA940,AjustaSX1)

Pergunte(cPerg,.F.)

AADD(aSays,OemToAnsi( cText1 ) )
AADD(aSays,OemToAnsi( cText2 ) )
AADD(aButtons, {17,.T.,{|| A940Filtro(1,@cFilA940,"SF3") } } )
AADD(aButtons, { 1,.T.,{|o| nOpca:= 1,o:oWnd:End()}} )
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
FormBatch( cTitulo, aSays, aButtons )

    
If nOpca == 1 
	//Nao deve informar diretorio, adotando dessa forma StartPath como default
	MV_PAR13 := ""                  
	
	//Emite Alerta e permite ajuste caso não tenha selecionado o Lay-Out esperado para essa rotina, 	
	If !("SINTEG05"$Upper(ALLTRIM(MV_PAR03))) .AND. MsgYesNo( STR0269 + AllTrim(MV_PAR03) + STR0270,STR0002) //"LayOut informado:" //" não é o padrão esperado para o PAF-ECF. Deseja ajustar defindo o LayOut para SINTEG05 ?" //"Atenção"
		MV_PAR03 := "SINTEG05"
	EndIf
	
	//Alimenta Parametros no Array para passar como parametro no CallProc
	DbSelectArea("SX1")
	DbSetOrder(1)
	nTamSX1   := Len(SX1->X1_GRUPO)
	
	DbSeek(Padr(cPerg,nTamSX1))
	
	While !EOF() .AND. AllTrim(SX1->X1_GRUPO) == cPerg
		aItem := {}

		Aadd(aItem,SX1->X1_VAR01)
		Aadd(aItem,&("MV_PAR" + SX1->X1_ORDEM))

		Aadd(aParamPerg,aItem)
		DbSkip()
	EndDo 
	
	//Chama rotina(RPC) para gerar arquivo na Retaguarda
	LjMsgRun( STR0265,, { || FR271CMyCall( "MATA940",Nil,aParamPerg)} ) //"Processando dados..."
	               
	//StartPath no servidor(RPC), local onde eh gerado o arquivo
	cPathSrv := LjxPathSrv()
	
	//Arquivo que será gerado no servidor(RPC)
	cFileSrv := AllTrim(MV_PAR04)	
	
	//Path local padrao PAF-ECF para armazenar o arquivo
	LjxGerPath( @cPathLocal )
	
	//Nome do arquivo padrao PAF-ECF
	cFileLocal := LjxNomeArq()  	
				
	//Chama rotina(RPC) para copiar o conteudo do arquivo na pasta padrao do PAF-ECF
	LjxGetFile( cPathSrv,	cFileSrv,	cPathLocal,	cFileLocal,; 
				.T. )	
	
	//Assina arquivo conforme previsto no PAF-ECF
	If File(cPathLocal + cFileLocal)
		LjxDSignPaf( cPathLocal + cFileLocal  )
	Else 
		MsgStop( STR0266 + cPathLocal + cFileLocal) //"Não foi possível gerar o arquivo:"
	EndIf
EndIf

Return(Nil)      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxReadFileºAutor  ³  Vendas & CRM      º Data ³  04/08/11  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza leitura de arquivo texto e armazena em Array		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpA1 - Array com conteudo do arquivo texto limitado a 32Kbº±±
±±³          ³         Retorna Len() = 1 com mensagm de falha na leitura  º±±
±±³          ³         Retorna Recno da leitura na ultima posicao do Arrayº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1: Path do arquivo                                     º±±
±±º          ³ ExpC2: Nome do arquivo	                                  º±±
±±º          ³ ExpN3: Recno para leitura a partir de uma posicao          º±±
±±º          ³ ExpL3: Deleta arquivo apos leitura finalizada(nRecno==0)	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFRT\SIGALOJA                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxReadFile( cPath, cFile, nRecNo, lDelFile )
Local aRet	 		:= {}		//array de retorno 
Local nHandle		:= 0		//handle do arquivo
Local cLine			:= ""		//conteudo a ser adicionado no array
Local nLength		:= 0        //bytes lidos
Local nMaxLength	:= 32768	//bytes(32kb)
Local nBytesCrLf	:= 2      	//bytes
Local lProcessa		:= .T.		//sinaliza erro na leitura
                        
DEFAULT cPath		:= "" 		//Path do arquivo
DEFAULT cFile		:= ""       //Nome do arquivo
DEFAULT nRecNo		:= 0		//Recno para leitura a partir de uma posicao, quando 0(zero) inicio do arquivo
DEFAULT lDelFile	:= .F.		//Delete arquivo apos leitura finalizada(nRecno==0)

Conout("TESTE...LjxReadFile")
    
//Verifica se o arquivo existe
If !File(cPath + cFile)
	lProcessa := .F.                   
	cLine	:= STR0267 + cPath + cFile 											//"Arquivo não encontrado:"
	Aadd(aRet,cLine) 
EndIf
     
//Abre o arquivo
If lProcessa
	nHandle := FT_FUse(cPath + cFile)
	If nHandle = -1
		lProcessa 	:= .F.	
		cLine		:= STR0268 + cPath + cFile		//"Não foi possível abrir o arquivo:"
		Aadd(aRet,cLine) 
	EndIf
EndIf
  
//Realiza leitura do arquivo texto
If lProcessa
	//Posiciona o cursor no inicio ou no ponto onde parou
	If nRecNo == 0
		FT_FGoTop() 	
	Else
		FT_FGoto( nRecNo )
	EndIf
	
	While !FT_FEOF() .AND. nLength < nMaxLength
		 
		cLine 	:= FT_FReadLn() // Retorna dados da linha corrente
		        
		nLength += Len(cLine) + nBytesCrLf //Soma 2 bytes da linha
		
		Aadd(aRet,cLine) //Inclui linha na Array
		
		//Proxima linha
		FT_FSKIP()
		
		nRecNo	:= FT_FRecno() // Retorna o ponteiro da linha atual
	End              
	
	//Se final de arquivo(EOF), sinaliza que terminou a leitura
	If FT_FEOF()                        
		nRecNo := 0
	EndIf
	
	//Sinaliza na ultima posicao do array se finalizou leitura do arquivo(nRecNo=0) ou (nRecNo=Recno onde parou)
	Aadd(aRet,Str(nRecNo))
	
	// Fecha o Arquivo
	FT_FUSE()
	
	//Remove arquivo lido
	If nRecNo == 0 .AND. lDelFile
		FErase(cPath + cFile)
	EndIf
EndIf	

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxGetFile  ºAutor  ³  Vendas & CRM      º Data ³  16/12/10  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PAF-ECF													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpC1 - Path do arquivo no server que sera acessado via RPCº±±
±±º			   ExpC2 - Nome do arquivo no server que sera acessado via RPCº±±
±±º			   ExpC3 - Path local onde sera gerado o arquivo			  º±±
±±º			   ExpC4 - Nome do arquivo que ser gerado 					  º±±
±±º			   ExpL5 - Apos a leitura se deve excluir o arquivo origem	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFRT\SIGALOJA                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxGetFile( cPathOri, cFileOri, cPathDest, cFileDest, lDelOri )
Local lRet 			:= .F.                      
Local aRet			:= {}
Local aBuffer		:= {}
Local lContinua		:= .T.
Local oRPCServer
Local cRPCServer	:= ""
Local nRPCPort      := 0
Local cRPCEnv       := ""
Local nPos			:= 0
Local nHandle		:= 0
Local nX			:= 0      
Local nMaxLength	:= 1022	//Tamanho máximo da linha

Local cRPCEmp       := ""
Local cRPCFil       := ""

DEFAULT cFileOri	:= ""	//Nome do arquivo no server que sera acessado via RPC
DEFAULT cPathOri	:= ""	//Path do arquivo no server que sera acessado via RPC

DEFAULT cFileDest	:= ""	//Nome do arquivo local que gerado
DEFAULT cPathDest	:= ""	//Path do arquivo local                    

DEFAULT lDelOri		:= .F.	//Sinaliza se apos a leitura devera excluir o arquivo no server

aRet := LjGetStation({"RPCSRV", "RPCPORT", "RPCENV", "RPCEMP","RPCFIL" })
                 
//Apaga destino caso já exista
If File(cFileDest)
	FErase(cFileDest)
EndIf                  

cRPCServer	:= aRet[1]
nRPCPort	:= Val(aRet[2])
cRPCEnv		:= aRet[3]	

cRPCEmp     := aRet[4]	
cRPCFil     := aRet[5]	

oRPCServer:=FwRpc():New( cRPCServer, nRPCPort , cRpcEnv ) 
                                
oRPCServer:SetRetryConnect(1)   

If !oRPCServer:Connect( cRPCServer, nRPCPort )
	lContinua := .F.
EndIf 

While lContinua
	oRPCServer:CallProc("RPCSetType", 3 ) 
	
	//oRPCServer:CallProc("RPCSetEnv", cRPCEmp, cRPCFil,,,,,Nil)
	oRPCServer:SetEnv(cRPCEmp, cRPCFil)
	
	aBuffer := oRPCServer:CallProc( 'LjxReadFile', cPathOri, cFileOri, nPos, lDelOri )
	
	//Grava conteudo de aBuffer no arquivo destino
	If Len(aBuffer) > 1 
		If nHandle == 0
			nHandle := FCREATE(cPathDest + cFileDest)
		EndIf
	    
		For nX := 1 To Len(aBuffer)-1       
			//Escreve linha e adiciona caracter de fim de linha quando for o caso
			If Len(aBuffer[nX]) <= nMaxLength 
				fWrite(nHandle,aBuffer[nX]+Chr(13)+Chr(10))
			Else 
				fWrite(nHandle,aBuffer[nX]) 
			EndIf
	
		Next nX         		
	ElseIf Len(aBuffer) == 1 //Retorna uma posicao com a mensagem de erro no Server(RPC)
		MsgStop(aBuffer[1])
	EndIf
	                                           
	nPos		:= Val(aBuffer[Len(aBuffer)])
	lContinua 	:= IIF( nPos > 0, .T., .F. )  //Quando arquivo maior que 32kb, realiza leitura em partes
End

//Fecha arquivo 
If nHandle > 0
	fClose(nHandle)   
	lRet := .T.
EndIf

Return lRet      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxSpedPafº Autor  ³  Vendas & CRM      º Data ³  04/08/11  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera arquivo "ATO COTEPE 09/08"(SpedFiscal) para o PAF-ECF º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFRT\SIGALOJA                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjxSpedPaf()    
Local cNomWiz	:=	"SPEDFIS"
Local cPerfil	:=	SuperGetMv("MV_PRFSPED",.F.,"")
Local aWizard	:=	{}  
Local aRet		:= 	{}
Local cPathSrv		:= ""	
Local cFileSrv		:= ""
Local cPathLocal	:= ""	
Local cFileLocal	:= ""
         
//Monta Wizard 
If SpedMntWiz(cNomWiz,cPerfil) 
	If !xMagLeWiz(cNomWiz,@aWizard,.T.)
		Return	//Se por algum motivo a leitura do CFP falhar aborta a rotina.
	EndIf                         
	
	//Limpa diretorio destino, mantendo como default a mesma pasta onde eh gerado o arquivo CTRAB do Sped(StarPath)
	aWizard[1][4]	:= ""
		
	//Deve informar o arquivo destino, caso nao tenha informado adota nome Default
	If Empty(AllTrim(aWizard[1][5]))                         	
		aWizard[1][5] := "SPEDFISPAF.TXT"
	EndIf

	LjMsgRun( STR0265 ,, { || FR271CMyCall( "SPEDFISCAL",Nil,aWizard)} ) //"Processando dados..."
	                           
	//StartPath no servidor(RPC), local onde eh gerado o arquivo
	cPathSrv := LjxPathSrv()
		
	//Arquivo que sera gerado no servidor(RPC)
	cFileSrv := AllTrim(aWizard[1][5])	
	
	//Path local padrao PAF-ECF para armazenar o arquivo
	LjxGerPath( @cPathLocal )
	
	//Nome do arquivo padrao PAF-ECF
	cFileLocal := LjxNomeArq()  	
				
	//Chama rotina(RPC) para copiar o conteudo do arquivo na pasta padrao do PAF-ECF
	LjxGetFile( cPathSrv,	cFileSrv,	cPathLocal,	cFileLocal,; 
				.T. )	
	
	//Assina arquivo conforme previsto no PAF-ECF
	If File(cPathLocal + cFileLocal)
		LjxDSignPaf( cPathLocal + cFileLocal  )
	Else 
		MsgStop( STR0266 + cPathLocal + cFileLocal) //"Não foi possível gerar o arquivo:"
	EndIf		
EndIf

Return(nil) 
                                                              
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxPathSrvº Autor  ³  Vendas & CRM      º Data ³  04/08/11  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna  StatrPath do Servidor RPC						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFRT\SIGALOJA                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjxPathSrv()    
Local aRet	:= {}  
Local cRet	:= ""

//StartPath no servidor(RPC)
aRet :=	FR271CMyCall( "GetSrvProfString",Nil,"StartPath","") 
If Len(aRet) > 0
	cRet := aRet[1]
	
	//Tratamento para Linux onde a barra e invertida
	If GetRemoteType()==2 // REMOTE_LINUX  
		If (SubStr(cRet,1,1)<>"/")
			cRet	:=	"/"+cRet
		EndIf
		
		If (SubStr(cRet,Len(cRet),1)<>"/")
			cRet	+=	"/"
		EndIf
	Else
		If (SubStr(cRet,1,1)<>"\")
			cRet	:=	"\"+cRet
		EndIf
		
		If (SubStr(cRet,Len(cRet),1)<>"\")
			cRet	+=	"\"
		EndIf	
	EndIf
EndIf
                 
Return (cRet)
