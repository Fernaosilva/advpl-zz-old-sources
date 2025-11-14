#INCLUDE "smxvena.ch"
#INCLUDE "Protheus.ch"
#Include "TCBROWSE.CH"
#INCLUDE "SDIC.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ljGrava   ³ Autor ³ Sergio / Daniel       ³ Data ³02/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gravacao da Venda                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ljGrava( )                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA FIRST                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ DATA     ³ BOPS ³Prograd.³ALTERACAO                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³          ³      ³        ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                            
Function LjGrava(cCaixa,;
						cOrcam,;
						cNumSX8,;
						cProduto,;
						cDescrProd,;
						cTmpProd,;
						nVlrUnit,;
						nQuant,;
						nTmpQuant,;
						nDescItem,;
						nVlrTot,;
						nPreco,;
						nVlrTotItem,;
						nAltura,;
						nItem,;
						nPerDesItem,;
						oCaixa,;
						oOrcam,;
						oProduto,;
						oDescrProd,;
						oQuant,;
						oVlrTot,;
						oVlrUnit,;
						oVlrTotItem,;
						oTmpProd,;
						oTmpQuant,;
						aTroco,;
						nSaveSx8)


Local aTributos      := {}
Local aNotas         := {}
Local aCusto         := {}
Local aCM            := {}
Local aVendedor      := {}
Local aRegSE1        := {}
Local aTmpRegSE1     := {}
Local aCaixaFin      := {}
Local aIcmsSol       := {}
Local aLivro         := {} 
LOCAL aGetBook       := {} 
Local aCliente       := {}
Local aRecnosSL2     := {} 

Local cCategoria     := " "
Local cTelefone      := CriaVar("SA1","A1_FONE")
Local cRG            := Space( 15 ) 
Local cFirst
Local cTes           := ""
Local cBanco         := ""
Local cAgencia       := ""
Local cConta         := "" 
Local cNumCheque     := "" 
Local cComp          := ""
Local cParcela       := ""
Local cIteNf         := REPLICATE( "0", FieldDic("L2_ITEM",SD_FSIZE,"SL2"))
Local cIteNfSD2      := REPLICATE( "0", FieldDic("D2_ITEM",SD_FSIZE,"SD2"))
Local cMay
Local cNumAux
Local cTpSolPes      := "14"
Local cTipoDoc       := ""
Local cSerAtu        := ""
Local cProxNum       := ""
Local cAliasNF       := ""
Local cNumAnt        := Space(FieldDic("L1_DOC",SD_FSIZE,"SL1"))
Local cEspecie       := "NF "
Local cGRTRIB        := ""
Local cCampo         := "" 
Local cDocSerie      := ""    
Local cCatVend       := GetMv( "MV_CATVEND" ) // Categoria financeira generica 

Local dSajVencto     := CTOD( "" ) 
Local dSajDias       := CTOD( "" )  
Local dDataVencto    := CTOD( "" ) 
Local dVenctoOut     := CTOD( "" ) 

Local lRet           := .T.
Local lFirst         := .T.
Local lNoArredImp    := cPaisLoc == "CHI" .And. nMoedaCor == 1                                           

Local lTipFin        := .F.
Local lAbatDinh      := .T.
Local lCriaSerie     := .F.
Local lEntrou        := .F. // Quando multiplas notas s¢ pergunta uma vez se Imprime o CP fiscal
Local lImpCupFis     := .F. // Se .T. Imprimir  o Cupom na Impressora fiscal
Local lExiste        := .T.
Local lErrCupTEF     := .F.

Local lSeqEspecie    := GetMV("MV_SEQESPE",,.F.)
Local lTPAbISS       := .F.

Local nI             := 0
Local cc             := 0
Local co             := 0
Local va             := 0
Local nMaxItens      := 0
Local nValor         := 0
Local nValorCheque   := 0
Local nValorOut      := 0
Local nBsIcmRetF2    := 0
Local nVlIcmRetF2    := 0
Local nSmIcmRetF2    := 0
Local nVlmF2         := 0
Local nBsISSF2       := 0
Local nISSF2         := 0
Local nDescF2        := 0
Local nIcmF2         := 0
Local nBsIcmF2       := 0
Local nIPIF2         := 0
Local nBsIPIF2       := 0
Local nDif           := 0
Local nVend          := 0  
Local nQParcela      := 0
Local nPICMRET
Local nC             := 0
Local nX             := 0  
Local nY             := 0 
Local nE             := 0
Local nCA            := 0  
Local nImpostoFat    := 0
Local nRndFat        := MsDecimais(AllTrim(STR(nMoedaCor)))
Local nPerJur        := GetMV("MV_TXPER")
Local nRegCli
Local nDecs          := MsDecimais(AllTrim(STR(nMoedaCor)))
Local nDecs1         := MsDecimais("1")
Local nRndBco
Local nValMerc       := 0
Local nPrimeiro      := 0
Local nPerVend       := 0
Local nSomPerVen     := 0
Local nItensVenda    := 0
Local nQtdNotas      := 0
Local nNotaAtu       := 0
Local nPosAux        := 1
Local nCont          := 0
Local nTotVlrItem    := 0
Local nTmpDescPro    := 0 //Verifica diferenca do Rateio
Local nVlrItem       := 0
Local nDesct         := 0
Local nRndItem	      :=	If(nDecs==0,nDecs,FieldDic("L2_VRUNIT",SD_FSIZE,"SL2"))
Local nAcrAcum       := 0
Local nAcresc        := 0
Local nPosCpo        := 0
Local nAltera        := GetMV("MV_ALTNUM",,1)
Local nAliqIcms
Local nRegSX5        := 0
Local nItensRT       := 0
Local nPRT           := 0
Local nPorcRT        := 0
Local nValUnit       := 0
Local nValDescPro    := 0
Local nComisSE1      := 0
Local nTotNFISS      := 0
Local nRestISS       := 0
Local nRestDiv       := 0
Local nTotAbat       := 0
Local nLoop          := 0 
Local nItens         := 0

Private aAComis      := ARRAY(5,2)

Private aVendas      := {}
  

//Inicializa o array acumulador de comissäes dos vendedores
/*
For nLoop := 1 To 5
	aAComis[nLoop,1]:= 0
	aAComis[nLoop,2]:= 0
Next nLoop 
*/

nPerJur     := IIf( nPerJur==NIL, 0, nPerJur )
nCheques    := 0
nFinanciado := 0
nConvenio   := 0
nDinheiro   := 0
nVales      := 0
nValorDebi  := 0
nOutros     := 0
nCartao     := 0
nEntrada    := 0

nDecs       := MsDecimais(AllTrim(STR(nMoedaCor)))
nQParcela   := Len(aParcelas)	

//-- Caso tenha npValISS (Valor de ISS onde A1_RECISS == "1" e MV_DESCISS == .T.) e o parâmetro MV_TPABISS == "1"
//-- o título será gravado sem o valor do ISS, caso contrário, soma o valor do ISS nas parcelas e será gerado um
//-- título de abatimento desse ISS (-IS) para cada parcela.
If lTPAbISS .AND. npValISS > 0 .And. ;
   ( nQParcela != 1 .Or. ( nQParcela == 1 .And. aParcelas[1][2] > 0 ) )

	For nX := 1 to nQParcela

		aParcelas[nX][2] += NoRound(( npValISS / nQParcela ), 2)
		nRestDiv         += NoRound(( npValISS / nQParcela ), 2)

		If lAbatDinh
			lAbatDinh := .F.
		EndIf

	Next nX

	If nRestDiv < npValISS
		aParcelas[nQParcela][2] += ( npValISS - nRestDiv )
	EndIf

EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem os totais de cada forma de pagamento   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nLoop := 1 To Len(aParcelas)    

	cTipo := aParcelas[nLoop,3]
	
	If LjIsForma( cTipo, "CHEQ" ) 
		nCheques += Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	ElseIf LjIsForma( cTipo, "CCRD" ) 
		nCartao += Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	ElseIf LjIsForma( cTipo, "CONV" ) 
		nConvenio +=Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	ElseIf LjIsForma( cTipo, "VALE" ) 
		nVales += Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	ElseIf IsMoney(cTipo)
		nDinheiro +=Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	ElseIf LjIsForma( cTipo, "FINA" ) 
		nFinanciado += Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	ElseIf LjIsForma( cTipo, "CDEB" ) 
		nValorDebi += Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	Else
		nOutros +=Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	EndIf
	
	If aParcelas[nLoop][1] == dDatabase
		nEntrada += Round(xMoeda(aParcelas[nLoop][2],aParcelas[nLoop][11],nMoedaCor,dDatabase,nDecs+1,,nTaxaMoeda),nDecs)
	EndIf
	
Next nLoop

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega o numero da nota fiscal, se for o caso  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nItensVenda := Len(aItensVenda)
If (nCheck == 1 .Or. nCheck == 3 .Or. nCheck == 4) .And. !lFiscal
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o n£mero m ximo de itens para ser gerado na nota fiscal ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    nMaxItens := GetMV("MV_SER"+cSerie,.F.,GETMV("MV_NUMITEN"))					
	If nItensVenda > nMaxItens
		nQtdNotas := Int(nItensVenda/nMaxItens) + Iif(Mod(nItensVenda,nMaxItens)>0,1,0)
	Else
		nQtdNotas := 1
	Endif

	While .T.
		If lj220Nota(@lImpCupFis,@lEntrou,nQtdNotas,@aNotas,@lCriaSerie,@nRegSX5,;
		             nItensVenda,@nMaxItens, .F. ,@cDocSerie)
			Exit
		Else
			lRet := .F.
			Exit
		EndIf
	EndDo 
	
Else
	lFiscal := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atribuir a Serie da Factura com xNumCaixa() somente para o ³
	//³ Brasil, para outos paises muda-se o Conceito.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucas 30/06/99ÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFiscal
		nMaxItens := 9999
		cSerie := LjGetStation("LG_SERIE")
		aAdd(aNotas,{cSerie,cNumCupFis})
	Endif
EndIf

cNumNota := aNotas[1,2]
cSerie   := aNotas[1,1]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre a Gaveta de Dinheiro  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGaveta
	AbreGaveta()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza a Impressao do cupom fiscal ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFiscal
	lRet := LjMsgRun(OemtoAnsi(STR0001),,{ || Lj220Fisc(nVlrTot) },CLR_HRED ) // Aguarde a impress„o do Cupom Fiscal...
	If lRet
		lImpCupFis := .T.
	EndIf
EndIf

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Refaz a numeracao dos itens pois podem haver itens deletados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to Len( aItensVenda )
		aItensVenda[nI][nPosItem] := nI
		nValMerc += Round((aItensVenda[nI][nPosQuant]*aItensVenda[nI][nPosVlrUni]),nDecs)
	Next nI
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona na pessoa escolhida  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SA1->( dbSetOrder(1) )
	SA1->( MsSeek( cCliente ) ) 
	
/*	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no vendedor escolhido ³	Retirado não será tratado o vendedor
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA3")
	dbSetOrder(1)
	dbSeek( cVendLoja )
*/	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativa cursor de Espera ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CursorWait()
	
	//Se houver Desconto no Total, fazer o rateio
	nTmpDescPro := 0

	If nTotalDesc <> 0
	
		//-- Rateio de ISS - Inicio
		nItensRT := 0
		nPRT     := 0
		
		aEval(aItensVenda, { |x| iIf( Posicione("SF4", 1, x[nPosTES], "SF4->F4_ISS") == "1" .AND. LjAnalisaLeg(8)[1], ;
		                              nPRT += iIf( nTotalDesc > 0, NoRound(( ( x[nPosVlrTot] / nValMerc ) * 100 ), nDecs), 0 ), ;
                                      nItensRT ++ ) })
	
		If nPRT > 0 .AND. nItensRT > 0
			nPRT := NoRound(( nPRT / nItensRT ), nDecs)
		Else
			nPRT := 0
		EndIf
		//-- Rateio de ISS - Final
		
		nSomPerVen := 0

		For nI := 1 to Len(aItensVenda)

			If ! ( Posicione("SF4", 1, aItensVenda[nI,nPosTES], "SF4->F4_ISS") == "1" .AND. LjAnalisaLeg(8)[1] )

				nPorcRT    := Round(( ( ( aItensVenda[nI][nPosVlrTot] / nValMerc ) * 100 ) + nPRT ), nDecs)
				nSomPerVen += nPorcRT
				
				if nI == Len(aItensVenda) .AND. nSomPerVen <> 100
					nPorcRT += iIf( nSomPerVen < 100, ( 100 - nSomPerVen ), ( -1 * ( nSomPerVen - 100 ) ) )
				EndIf
				
				aItensVenda[nI][nPosVlRat] := Round(( ( nTotalDesc * nPorcRT ) / 100 ), 4)

			EndIf

			nTmpDescPro += aItensVenda[nI][nPosVlRat]

		Next nI

	EndIf
	        
	While nTmpDescPro < nTotalDesc

		For nI := 1 to Len(aItensVenda)

			If nTmpDescPro < nTotalDesc
				aItensVenda[nI][nPosVlRat] += iIf( aItensVenda[nI][nPosVlRat] > 0, ( 1 / ( 10^nDecs ) ), 0 )
				nTmpDescPro                += iIf( aItensVenda[nI][nPosVlRat] > 0, ( 1 / ( 10^nDecs ) ), 0 )
			EndIf

			If nTmpDescPro == nTotalDesc
				Exit
			EndIf

		Next nI

	EndDo
	      
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula os tributos para esta venda. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTributos := RetTributos()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia o controle se transa‡„o ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Begin Transaction
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o n£mero do Orcamento j  foi utilizado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cNumAux := cOrcam

 	SL1->( DbSetorder(1) ) 
	cMay := "SL1" + cNumAux
	While SL1->( dbSeek(cNumAux) ) .Or. !MayIUseCode(cMay)
		cNumAux := Soma1(cNumAux,Len(cNumAux))
		cMay    := "SL1" + cNumAux
	EndDo
	If ( cNumAux != cOrcam )
		cOrcam  := cNumAux
		cNumSX8 := cOrcam
	Endif
	
	ConfirmSX8()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao do SL1 - Cabecalho da Venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Reclock("SL1",.T.)
	SL1->L1_NUM       := cOrcam
	SL1->L1_PESSOA    := SA1->A1_PESSOA
	SL1->L1_EMISSAO   := dDataBase
	SL1->L1_TIPOCLI   := SA1->A1_TIPO
	SL1->L1_CODEST    := SLG->LG_CODEST 
	SL1->L1_VLRTOT    := NoRound(( nValorBase + nTotalDesc + npValISS ),2)
	SL1->L1_DESCONT   := NoRound(nTotalDesc,2)
	SL1->L1_VALMERC   := nVlrTot
	SL1->L1_VLRLIQ    := SL1->L1_VLRTOT - SL1->L1_DESCONT
	SL1->L1_DTLIM     := dDataBase
	SL1->L1_DOC       := cNumNota
	SL1->L1_SERIE     := cSerie
	SL1->L1_PDV       := cNumPdv
	SL1->L1_EMISNF    := dDataBase
	SL1->L1_VALBRUT   := SL1->L1_VLRTOT
	SL1->L1_TIPO      := "V"
	SL1->L1_DESCNF    := nTotalPerD
	SL1->L1_OPERADO   := xNumCaixa()
	SL1->L1_DINHEIR   := nDinheiro
	SL1->L1_CHEQUES   := nCheques
	SL1->L1_CARTAO    := nCartao
	SL1->L1_CONVENI   := nConvenio
	SL1->L1_VALES     := nVales
	SL1->L1_FINANC    := nFinanciado
	SL1->L1_OUTROS    := nOutros
	SL1->L1_ENTRADA   := nEntrada
	SL1->L1_JUROS     := nJuros
	SL1->L1_PARCELA   := nParcelas
	SL1->L1_INTERV    := 0
	SL1->L1_VALIPI    := NoRound(aTributos[1],2)
	SL1->L1_VALICM    := NoRound(aTributos[2],2)
	SL1->L1_VALISS    := NoRound(aTributos[3],2)
	SL1->L1_TXDESC    := 0
	SL1->L1_CONDPG    := cCondicao
	SL1->L1_CREDITO   := 0
	SL1->L1_CONFVEN   := If(lFiscal,"S","N")+If(!lFiscal.And.nCheck=1,"S","N")
	SL1->L1_MULTNOT   := ""
	SL1->L1_IMPRIME   := Str(nCheck,1) + Iif(lCheck,"S","N")
	SL1->L1_VLRDEBI   := nValorDebi
	SL1->L1_NUMCFIS   := Iif(lFiscal , SL1->L1_DOC, "")
	SL1->L1_HORA      := SubStr(Time(),1,5)

	MsUnLock()
	
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Estrutura aItensVenda	³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³nPosItem       --> 1   ³
³nPosQuant      --> 2   ³
³nPosProd       --> 3   ³
³nPosVlrTot     --> 4   ³
³nPosDescr      --> 5   ³
³nPosDesc       --> 6   ³
³nPosPerDes     --> 7   ³
³nPosVlrUni     --> 8   ³
³nPosLocal      --> 9   ³
³nPosTes        --> 10  ³
³nPosUM         --> 11  ³
³nPosTipo       --> 12  ³
³nPosIcms       --> 13  ³
³nPosIpi        --> 14  ³
³nPosIss        --> 15  ³
³nPosCF         --> 16  ³
³nPosTabela     --> 17  ³
³nPosBsIcms     --> 18  ³
³nPosPrcTab     --> 19  ³
³nPosBsIpi      --> 20  ³
³nPosBsIss      --> 21  ³
³Situcao Tributo -> 22  ³
³nPosVend     ----> 23  ³
³cBConta      ----> 24  ³
³nPosVlRat    ----> 25  ³
³nPosSubTrib  ----> 26  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
	
	aRecnosSL2 := {}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao do SL2 - Itens de venda. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to Len(aItensVenda)

		RecLock("SL2",.T.)
		
		cItenf          := Soma1(cIteNF)
		
		SL2->L2_NUM     := SL1->L1_NUM
		SL2->L2_PRODUTO := aItensVenda[nI][nPosProd]
		SL2->L2_ITEM    := cIteNF
		SL2->L2_DESCRI  := Upper(aItensVenda[nI][nPosDescr])
		SL2->L2_QUANT   := aItensVenda[nI][nPosQuant]
		SL2->L2_VRUNIT  := NoRound(aItensVenda[nI][nPosVlrUni] ,2)
		SL2->L2_VLRITEM := NoRound(aItensVenda[nI][nPosVlrTot] - aItensVenda[nI][nPosIpi] ,2)
		SL2->L2_LOCAL   := aItensVenda[nI][nPosLocal]
		SL2->L2_UM      := aItensVenda[nI][nPosUM]
		SL2->L2_DESC    := aItensVenda[nI][nPosPerDes]
		SL2->L2_VALDESC := NoRound(aItensVenda[nI][nPosDesc] ,2)
		SL2->L2_TES     := aItensVenda[nI][nPosTes]
		SL2->L2_CF      := aItensVenda[nI][nPosCF]
		SL2->L2_VENDIDO := "S"
				
		If lFiscal
			SL2->L2_DOC 	:= cNumNota
			SL2->L2_SERIE	:= cSerie
		Else
			SL2->L2_DOC 	:= aNotas[nNotaAtu+1][2]
			SL2->L2_SERIE	:= aNotas[nNotaAtu+1][1]
		Endif
		SL2->L2_PDV     := SL1->L1_PDV
		SL2->L2_VEND    := aItensVenda[nI][23]
		If ( nVend := ASCAN( aVendedor, { |x| x[1] = SL2->L2_VEND } ) ) == 0
			Aadd(aVendedor, {SL2->L2_VEND, 0, 0, 0, 0, "", "", 0, {} } )
		EndIf
		
		SL2->L2_VALIPI  := NoRound(aItensVenda[nI][nPosIpi],2)
		SL2->L2_VALICM  := NoRound(aItensVenda[nI][nPosIcms],2)
		SL2->L2_VALISS  := NoRound(aItensvenda[nI][nPosIss],2)
		SL2->L2_BASEICM := NoRound(aItensVenda[nI][nPosBsIcms],2)
		SL2->L2_TABELA  := aItensVenda[nI][nPosTabela]
		SL2->L2_STATUS  := ""
		SL2->L2_EMISSAO := dDatabase
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso tenha desconto no total proporcionaliza nos itens.     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SL1->L1_DESCONT > 0
		
			SL2->L2_DESCPRO := aItensVenda[nI][nPosVlRat]

			nVlrItem        := Round(( SL2->L2_VLRITEM - SL2->L2_DESCPRO ), 4)
			nValUnit        := Round(( nVlrItem / SL2->L2_QUANT ), 4)
			nVlrItem        := Round(( nValUnit * SL2->L2_QUANT ), 2)
			nValDescPro     := Round(( SL2->L2_VLRITEM - nVlrItem ), 4)
			
			If nI == Len(aItensVenda) .AND. ( nDif + nValDescPro ) > nTotalDesc

				nValDescPro				   := ( nTotalDesc - nDif )
				nVlrItem                   := Round(( SL2->L2_VLRITEM - nValDescPro ), 4)
				nValUnit                   := Round(( nVlrItem / SL2->L2_QUANT ), 4)
				nVlrItem                   := Round(( nValUnit * SL2->L2_QUANT ), 2)
				nValDescPro                := Round(( SL2->L2_VLRITEM - nVlrItem ), 4)

			EndIf

			aItensVenda[nI][nPosVlRat] := nValDescPro

			SL2->L2_DESCPRO := nValDescPro
			SL2->L2_VLRITEM := nVlrItem
			SL2->L2_VRUNIT  := nValUnit

			nDif            += SL2->L2_DESCPRO

		EndIf
		
		SL2->L2_CUSTO1 	:= 0
		SL2->L2_CUSTO2 	:= 0
		SL2->L2_PRCTAB 	:= aItensVenda[nI][nPosPrcTab]
		
		If nI == 1
			nPrimeiro := Recno()
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso tenha Acrescimo no total proporcionaliza nos itens.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nJuros > 0
			RecLock("SL2",.F.)   
			
			nAcresc := SL2->L2_VLRITEM * nJuros / 100
			
			SL2->L2_VLRITEM := NoRound(SL2->L2_VLRITEM + nAcresc,nDecs)
			SL2->L2_VRUNIT  := NoRound(SL2->L2_VRUNIT + (nAcresc / SL2->L2_QUANT),nDecs)
			MsUnLock()
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona localizadao ao SL2             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("SL2",.F.)
		SL2->L2_BCONTA := aItensVenda[nI,nPosBconta]
		SL2->L2_CUSTO1 := 0
		SL2->L2_CUSTO2 := 0
		SL2->L2_PRCTAB := aItensVenda[nI][nPosPrcTab]
		MsUnLock()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Soma os totais dos Itens no SL2 para    ³
		//³ acerto da Diferenca no ultimo produto.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTotVlrItem += SL2->L2_VLRITEM
		
		AAdd( aRecnosSL2, SL2->( Recno() ) )	
		
	Next nI
 
 	For nI := 1 to Len( aRecnosSL2 ) 
 		
		If SL1->L1_DESCONT <= nDif 
			Exit			
		EndIf 
		
		SL2->( dbGoto( aRecnosSL2[ nI ] ) ) 
		RecLock("SL2",.F.)
		If ((SL2->L2_VLRITEM - (SL1->L1_DESCONT - nDif))/SL2->L2_QUANT) < 0.01
			SL2->L2_VRUNIT  := 0.01
			nDif            -= (SL2->L2_VLRITEM - (SL2->L2_VRUNIT * SL2->L2_QUANT))
			SL2->L2_DESCPRO += (SL2->L2_VLRITEM - (SL2->L2_VRUNIT * SL2->L2_QUANT))
			SL2->L2_VLRITEM := (SL2->L2_VRUNIT * SL2->L2_QUANT)
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Acerto do totais dos itens considerando ³
			//³ a diferenca no desconto.                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nTotVlrItem     -= ( SL1->L1_DESCONT - nDif )
			
			SL2->L2_DESCPRO += ( SL1->L1_DESCONT - nDif )
			SL2->L2_VLRITEM -= ( SL1->L1_DESCONT - nDif )
			SL2->L2_BASEICM -= ( SL1->L1_DESCONT - nDif )
			SL2->L2_VRUNIT  := NoRound(L2_VLRITEM / L2_QUANT,nRndFat)
			nDif            := SL1->L1_DESCONT
		EndIf
		SL2->( MsUnLock()) 
 		
 		Next nI
	
	If SL1->L1_DESCONT > nDif
		RecLock("SL1",.F.)
		SL1->L1_DESCONT -= NoRound(SL1->L1_DESCONT - nDif ,nDecs)
		SL1->L1_VLRLIQ += NoRound(SL1->L1_DESCONT - nDif ,nDecs)
		If GetMV("MV_ARREFAT") == "S"
			SL1->L1_DESCNF := Round((SL1->L1_DESCONT / SL1->L1_VLRTOT)*100,nDecs)
		Else
			SL1->L1_DESCNF := NoRound((SL1->L1_DESCONT / SL1->L1_VLRTOT)*100,nDecs)
		EndIf
		MsUnLock()
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acerto do Valor unitario e base do ICM  ³
	//³ com base no arquivo SL1, somente nos    ³
	//³ casos em que ha acrescimo.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valores de Substituicao Tributaria nao podem ser rateados nos itens   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotSubTrib := 0
	aEval( aItensVenda,{|ExpA1| nTotSubTrib += ExpA1[nPosSubTrib]} )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao da forma de pagamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to Len(aParcelas)
		RecLock("SL4",.T.)
		SL4->L4_NUM 		:= SL1->L1_NUM
		SL4->L4_DATA		:= aParcelas[ni][1]
		SL4->L4_VALOR		:= aParcelas[nI][2]
      SL4->L4_CODFORM   := aParcelas[nI][3]
		SL4->L4_ADMINIS	:= aParcelas[nI][4]
		SL4->L4_AGENCIA	:= aParcelas[nI][6]
		SL4->L4_CONTA		:= aParcelas[nI][7]
		SL4->L4_RG			:= aParcelas[nI][8]
		SL4->L4_TELEFON	:= aParcelas[nI][9]
		SL4->L4_TERCEIR	:= aParcelas[nI][10]
		SL4->L4_OBS 		:= ""
		SL4->L4_COMP  := aParcelas[nI][12]
		MsUnLock()
	Next nI
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera vetor aVendas para atualizar o SD2 e SF2 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aVendas := {}
	nItens  := 0
	cFirst  := cNumNota
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Guarda o primeiro tes para utilizacao posterior ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTes := SL2->L2_TES
	
	For nI := 1 to Len( aRecnosSL2 ) 
	
		SL2->( dbGoto( aRecnosSL2[ nI ] ) ) 
	
		AADD(aVendas,{SL2->L2_PRODUTO,SL2->L2_DESCPRO,SL2->L2_VALDESC,SL2->L2_TES,SL2->L2_UM,;
			SL2->L2_QUANT,SL2->L2_VRUNIT,SL2->L2_VALICM,SL2->L2_CF,SL2->L2_DESC,SL2->L2_DOC,SL2->L2_EMISSAO,;
			SL2->L2_SERIE,SL2->L2_BASEICM,SL2->L2_LOCAL,SL2->L2_ITEM,SL2->L2_VALIPI,SL2->L2_VALISS,;
			SL2->L2_VLRITEM,SL2->(Recno()),0,SL2->L2_DESCPRO,;
			SL2->L2_PRCTAB,SL2->L2_TABELA})
			
	Next nI
	
	cItenf := Replicate("0",FieldDic("L2_ITEM",SD_FSIZE,"SL2"))
	For nI := 1 to Len(aVendas)
		SL2->( DBGoto( aVendas[ nI ][20] ) )

		SF4->( dbSetOrder( 1 ) ) 
		If SF4->( MsSeek( aVendas[ nI ][4] ) )
			nItens ++
			If nItens > nMaxItens
			
				cItenfSD2 := Repl("0",FieldDic("D2_ITEM",SD_FSIZE,"SD2"))
				If !lFiscal
					nNotaAtu ++
					cSerie := aNotas[nNotaAtu][1]
					cNumNota := aNotas[nNotaAtu][2]
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Chama a funcao de gravacao do SF2 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FechaSF2(nICMF2,nBsICMF2,nIPIF2,nBSIPIF2,nVlMF2,nBsISSF2,;
				nISSF2,nDESCF2,,@lEntrou,nVlIcmRetF2,nBsIcmRetF2,;
				@lImpCupFis,nImpostoFat,nMoedaCor,nSmIcmRetF2,aNotas,nNotaAtu,Nil)
				
				nSmIcmRetF2 := 0
				nBsIcmRetF2 := 0
				nVlIcmRetF2 := 0
				nIcmf2		:= 0
				nIssf2		:= 0
				nBsIcmF2 	:= 0
				nIPIF2		:= 0
				nBsIPIF2 	:= 0
				nVlmF2		:= 0
				nBsISSF2 	:= 0
				nISSF2		:= 0
				nDescF2		:= 0
				aLivro      := {}
				If lFirst
					RecLock("SL1",.F.)
					SL1->L1_MULTNOT := "S"
					MsUnlock()
				EndIf
				nItens := 1
				lFirst := .F.
			EndIf
			If !lFiscal
				Reclock("SL2")
				SL2->L2_DOC := aNotas[nNotaAtu+1][2]
				MsUnlock()
			Endif
			aCusto := {}
			

			SB1->( DbSetOrder(1) )
			SB1->( MsSeek( aVendas[ nI, 1 ] ) )
			
			SF2->(dbSetOrder( 1 ))
			If ! SF2->( dbSeek( cNumNota + SL1->L1_SERIE + SL1->L1_PESSOA  ) )
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava os campos chave do documento de saida ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock( "SF2", .T. )
				SF2->F2_DOC    := cNumNota
				SF2->F2_SERIE  := SL1->L1_SERIE
				SF2->F2_PESSOA := SL1->L1_PESSOA
				MsUnlock()
			EndIf
			
			RecLock( "SD2", .T. ) 	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Descricao dos Itens do Array (aVendas)  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			/*
			01 - Produto
			02 - Descricao
			03 - Valor desconto
			04 - Tes
			05 - Unidade de Medida
			06 - Quantidade
			07 - Valor Unitario
			08 - Valor do Icm
			09 - Cf
			10 - Desconto em %	
			11 - Numero da NF
			12 - Data de Emissao
			13 - Serie da nota
			14 - Base de Icm
			15 - Local
			16 - Item
			17 - Valor do Ipi
			18 - Valor do Iss
			19 - Valor total do item
			20 - recno do sl2
			21 - Zero
			22 - Desconto Proporcional
			23 - Preco de Tabela
			24 - Tabela de preco utilizada no item
			*/
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravacao do SD2 para integracao com outros m¢dulos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			cIteNfSD2 := Soma1(cIteNfSD2)
			
			cProxNum := ProxNum()
			SD2->D2_CODPROD   := aVendas[nI,1]
			SD2->D2_CODUM     := aVendas[nI,5]
			SD2->D2_QUANT     := aVendas[nI,6]
			SD2->D2_VALIPI    := aVendas[nI,17]
			
			If GetMv("MV_ARREFAT")== "S"
				SD2->D2_VALACRS := Round(((aVendas[nI,23]-(aVendas[nI,02]+aVendas[nI,03])) * nTxJuros)/100,nRndFat)
			Else
				SD2->D2_VALACRS := NoRound(((aVendas[nI,23]-(aVendas[nI,02]+aVendas[nI,03])) * nTxJuros)/100,nRndFat)
			EndIf				
						
			SD2->D2_TOTAL   := Round(aVendas[nI,19],nDecs)
			SD2->D2_VALICM  := aVendas[nI,8] + aVendas[nI,18]
			SD2->D2_TES     := aVendas[nI,4]
			SD2->D2_CFOP    := aVendas[nI,9]
			SD2->D2_PESSOA  := SL1->L1_PESSOA
			SD2->D2_DOC     := SL2->L2_DOC
			SD2->D2_PDV     := SL1->L1_PDV
			SD2->D2_EMISSAO := dDataBase
			SD2->D2_GRUPO   := SB1->B1_GRTRIB
			SD2->D2_PESO    := SB1->B1_PESO
			SD2->D2_SERIE   := SL1->L1_SERIE
			SD2->D2_PRCUNI  := aVendas[nI,23]
			SD2->D2_BASEICM := aVendas[nI,14]
			SD2->D2_LOCAL   := aVendas[nI,15]
			SD2->D2_TIPO    := "1"
			SD2->D2_ITEM    := cIteNfSD2
			SD2->D2_ITEMPV  := SL2->L2_ITEM
			SD2->D2_IPI     := If(SF4->F4_IPI == "1",SB1->B1_IPI,0) 
			SD2->D2_BASEIPI := aItensVenda[nI,20]
			SD2->D2_VALIPI  := aVendas[nI,17]
			SD2->D2_TP      := SB1->B1_TIPO
			SD2->D2_NUMSEQ  := cProxNum
			SD2->D2_VALDESC := aVendas[nI,3] + aVendas[nI,22]
			SD2->D2_CLASFIS := ( SubStr(SB1->B1_ORIGEM, 1, 1) + SF4->F4_SITTRIB )
			SD2->D2_DTDIGIT := dDatabase()  
			
			If SF4->F4_ISS = "1"
				SD2->D2_PICM   := IIF(SB1->B1_ALIQISS>0,SB1->B1_ALIQISS,GetMv("MV_ALIQISS"))
				SD2->D2_CODISS := SB1->B1_CODISS
				nBsISSF2 		+= SD2->D2_TOTAL
				nIssF2			+= SD2->D2_VALICM
				SD2->D2_ALIQISS := SD2->D2_PICM
				SD2->D2_BASEISS := SD2->D2_TOTAL
				SD2->D2_VALISS  := SD2->D2_VALICM
			Else
				nAliqIcms := lj220VerIcm( VAL( aVendas[ nI ][16] ) )
				SD2->D2_PICM := nAliqIcms
				nIcmF2       += SD2->D2_VALICM
				nBsIcmF2     += SD2->D2_BASEICM
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso Exista ICM Retido na Fonte e Cliente Tipo "S"olidario Grava ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPICMRET := SB1->B1_PICMRET
			cGRTRIB  := SB1->B1_GRTRIB
			If SA1->A1_TIPO $ cTpSolPes 
				aIcmsSol := LjIcmsSol( aVendas[ nI ][19], aVendas[ nI ][6], aVendas[ nI ][7] )
				
				SD2->D2_BRICMS  := aIcmsSol[1]
				SD2->D2_ICMSRET := aIcmsSol[2]
				nBsIcmRetF2 +=  SD2->D2_BRICMS
				nVlIcmRetF2 +=  SD2->D2_ICMSRET
			EndIf
			If !SF4->F4_INCSOL == "2"
				nSmIcmRetF2 +=  SD2->D2_ICMSRET
			EndIf
			
			IF SD2->D2_IPI > 0
				nBsIPIF2 += ( SD2->D2_TOTAL + SD2->D2_DESC )
				nIPIF2 += SD2->D2_VALIPI
			EndIf
			
			nVlmf2  += SD2->D2_TOTAL
			nDescF2 += SD2->D2_VALDESC
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso o TES atualize o estoque ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF4->F4_ESTOQUE == "1"
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza o saldo em estoque                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				M4M030AvalNF( 1, "SD2" ) 
				
			EndIf                  
			
		EndIf
		MsUnlockAll( )
	Next nI
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama a funcao de gravacao do SF2 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nItens > 0
		If !lFiscal
			nNotaAtu ++
			cSerie   := aNotas[nNotaAtu][1]
			cNumNota := aNotas[nNotaAtu][2]
		Endif     
		
		FechaSF2(nICMF2,nBsICMF2,nIPIF2,nBSIPIF2,nVlMF2,nBsISSF2,;
		nISSF2,nDESCF2,.t.,@lEntrou,nVlIcmRetF2,nBsIcmRetF2,;
		@lImpCupFis,nImpostoFat,nMoedaCor,nSmIcmRetF2,aNotas,nNotaAtu,Nil)
	EndIf

	If lTPAbISS .AND. npValISS > 0 .And. lAbatDinh
		nDinheiro += NoRound(( npValISS / Len(aParcelas) ), 2)
		lTipFin   := .F.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava‡ao da comissao do vendedor/ Gerente / Supervisor ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotNFISS := SL1->L1_VALISS
	nImpostos := iIf( ! lTipFin .AND. GetNewPar("MV_RTIPFIN",.F.), nQParcela, 1 )


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava‡ao das FORMAS DE PAGAMENTO                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizacao de Contas a Receber ja' baixado ( pagamento em dinheiro )  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nDinheiro > 0
	
		For nLoop := 1 To nQParcela
			If IsMoney(aParcelas[nLoop,3])

				nDecs := MsDecimais(AllTrim(STR(aParcelas[nLoop][11])))         
				
				cParcela := If( Empty( cParcela ), "01", SmParcela( cParcela ) )
				
				Reclock( "SE1",.T.)
				
				SE1->E1_SERIE   := SF2->F2_SERIE 
				SE1->E1_NUM     := SL1->L1_DOC
				SE1->E1_VALOR   := nDinheiro
				SE1->E1_MOEDA   := Alltrim(Str(aParcelas[nLoop][11]))
				SE1->E1_PARCELA := cParcela 
				SE1->E1_VENCTO  := aParcelas[1,1]
				SE1->E1_VENCREA := DataValida(SE1->E1_VENCTO,.T.)
				SE1->E1_EMISSAO := dDataBase
				SE1->E1_PESSOA  := SA1->A1_PESSOA
				SE1->E1_NOME    := SA1->A1_NOME
				SE1->E1_TIPO    := "2"
				SE1->E1_CODFORM := AllTrim(aParcelas[nLoop,3])
				SE1->E1_SITUACA := "0"
				SE1->E1_SALDO   := 0                       
				SE1->E1_CODCAT  := If( Empty( cCatVend ), GetMv("MV_CATDINH"), cCatVend ) 
				SE1->E1_NUMNOTA := SL1->L1_NUM
				SE1->E1_SERIE   := SL1->L1_SERIE
				SE1->E1_ORIGEM  := "SM5A220" 
				SE1->E1_DTDIGIT := dDatabase 				

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Marca a parcela como baixada         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SE1->E1_STATUS  := "1"
				

				/*
				For nVend := 1 To Len(aVendedor)	//RETIRADO - ñ estamos tratando vendedor
					If nVend < 6 //Pois s¢ tem 5 campos
						&("SE1->E1_VEND"+Str(nVend,1))   := aVendedor[nVend][1]
						nComisSE1 := 0
						aEval( aVendedor[nVend][9], { |x| nComisSE1 += x } )
						&("SE1->E1_COMIS"+Str(nVend,1))  := (nComisSE1 / SE1->E1_VALOR) * 100 // Media da comissao
					EndIf
				Next
				*/

				MsUnlock()
				aadd( aRegSE1, SE1->(Recno()) )
				 
				RecLock("SE5",.T.)
				
				SE5->E5_BANCO   := SE1->E1_BANCO 
				SE5->E5_AGENCIA := SE1->E1_AGENCIA 
				SE5->E5_CONTA   := SE1->E1_CONTA 
				SE5->E5_PESSOA  := SE1->E1_PESSOA
				SE5->E5_NUM     := SE1->E1_NUM
				SE5->E5_SERIE   := SE1->E1_SERIE
				SE5->E5_PARCELA := SE1->E1_PARCELA
				SE5->E5_TIPO    := SE1->E1_TIPO
				SE5->E5_DATA    := dDataBase()
				SE5->E5_DTDIGIT := dDataBase()
				SE5->E5_CODCAT  := SE1->E1_CODCAT
				SE5->E5_RECPAG  := "R"
				SE5->E5_MOVBCO  := "1"
				SE5->E5_HISTORI := STR0003
				SE5->E5_VALPAG  := SE1->E1_VALOR
				SE5->E5_CODFORM := "1" // FORMA DE PAGAMENTO - DINHEIRO 
				SE5->E5_DTDISPO := dDataBase()
			
				MsUnlock()     
				
    			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza o titulo a receber   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				RecLock("SE1",.F.)
				SE1->E1_STATUS := If(SE1->E1_SALDO>0," ","1")
				MsUnlock()                 

    			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza o saldo do banco     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALPAG, "+")
				
			EndIf
		Next nLoop
	EndIf
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava‡ao da forma de pagamento CHEQUES                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If nCheques > 0
		
		For nLoop := 1 To nQParcela
			If LjIsForma( AllTrim( aParcelas[nLoop, 3] ), "CHEQ" ) 

				nDecs := MsDecimais(Alltrim(Str(aParcelas[nLoop][11])))
				
				dDataVencto  := aParcelas[nLoop,1]
				nValorCheque := aParcelas[nLoop,2]
				cBanco		 := aParcelas[nLoop,4]
				cNumCheque	 := aParcelas[nLoop,5]
				cAgencia 	 := aParcelas[nLoop,6]
				cConta		 := aParcelas[nLoop,7]
				cRG			 := aParcelas[nLoop,8]
				cTelefone	 := aParcelas[nLoop,9]
				cComp        := aParcelas[nLoop,12]
				
				cParcela := If( Empty( cParcela ), "01", SmParcela( cParcela ) )

				Reclock( "SE1",.T.)
				
				SE1->E1_SERIE   := SF2->F2_SERIE 
				SE1->E1_NUM     := SL1->L1_DOC
				SE1->E1_PARCELA := cParcela 
				SE1->E1_VALOR   := Round(nValorCheque,nDecs)
				SE1->E1_SALDO   := Round(nValorCheque,nDecs)
				SE1->E1_MOEDA   := Alltrim(Str(aParcelas[nLoop][11]))
				SE1->E1_VENCTO  := dDataVencto
				SE1->E1_VENCREA := DataValida(dDataVencto,.T.)
				SE1->E1_EMISSAO := dDataBase
				SE1->E1_PESSOA  := SL1->L1_PESSOA
				SE1->E1_NOME    := SA1->A1_NOME 				
				SE1->E1_TIPO    := "2"
				SE1->E1_CODFORM := AllTrim(aParcelas[nLoop,3])
				SE1->E1_SITUACA := "0"
				SE1->E1_CODCAT  := If( Empty( cCatVend ), GetMv("MV_CATCHEQ"), cCatVend ) 
				SE1->E1_NUMNOTA := cNumCheque
				SE1->E1_SERIE   := SL1->L1_SERIE
				SE1->E1_STATUS  := " "
				SE1->E1_DTDIGIT := dDatabase 
				
				
/*		
 				For nVend := 1 To Len(aVendedor)	//RETIRADO - ñ estamos tratando vendedor
					If nVend < 6 //Pois s¢ tem 5 campos
						&("SE1->E1_VEND"+Str(nVend,1))   := aVendedor[nVend][1]
						nComisSE1 := 0
						aEval( aVendedor[nVend][9], { |x| nComisSE1 += x } )
						&("SE1->E1_COMIS"+Str(nVend,1))  := (nComisSE1 / SE1->E1_VALOR) * 100 // Media da comissao
					EndIf
				Next
				
*/
				SE1->E1_ORIGEM		:= FunName()

				msUnlock( )
				aadd( aRegSE1, SE1->(Recno()) )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava a tabela de CHEQUES                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				  
				If lInfCheq 
					
					Reclock( "SEQ" , .T. )
					SEQ->EQ_NUMCHEQ := cNumCheque
					SEQ->EQ_BANCO   := cBanco
					SEQ->EQ_AGENCIA := cAgencia
					SEQ->EQ_CONTA   := cConta
					SEQ->EQ_VALOR   := nValorCheque
					SEQ->EQ_DATA    := dDataBase
					SEQ->EQ_VENCTO  := dDataVencto
					SEQ->EQ_BENEF   := SA1->A1_NOME
					SEQ->EQ_CART    := "1" // Indica que o cheque esta em carteira 
					SEQ->EQ_TEL     := cTelefone
					SEQ->EQ_RG      := cRG
					SEQ->EQ_NUMNOTA := SL1->L1_DOC
					SEQ->EQ_SERIE   := SE1->E1_SERIE
					SEQ->EQ_TITULO  := SE1->E1_NUM
					SEQ->EQ_TIPO    := "2"
					SEQ->EQ_TERCEIR := aParcelas[nLoop][10]
					SEQ->EQ_PARCELA := SE1->E1_PARCELA 
					SEQ->EQ_COMP    := cComp
					SEQ->EQ_PESSOA  := SA1->A1_PESSOA
					SEQ->EQ_CPFCNPJ := SA1->A1_CGC
					SEQ->EQ_EMITENT := SA1->A1_NOME
					MsUnlock()
	
				EndIf 
				
			EndIf
		Next nLoop
	EndIf   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizacao de Contas a Receber          ³
	//³ Cartao de credito                        ³
   //³ Cartao de debito                         ³	
	//³ Vales                                    ³
	//³ Convenio                                 ³
	//³ Financiado                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nCartao > 0 .Or. nVales > 0 .Or. nConvenio > 0 .or. nValorDebi > 0 .Or. nFinanciado > 0 )
	
		cParcConv  := ""
		cParcVale  := ""
		cParcCart  := ""
	 
		SA1->( dbSetOrder( 4 ) ) 		
	
		For nLoop := 1 to nQParcela
		
			// Pesquisa a Administradora 		
		
			SA1->( dbSeek( "4"+aParcelas[nLoop,4] ) )  
			If Empty(SA1->A1_DIAS)
				dSajDias := dDataBase
			Else
				If Month(dDataBase) == 2 .and. SA1->A1_DIAS > 28
					dSajDias := LastDay(CtoD("01/02/"+Right(Strzero(Year(dDataBase),4),2),"ddmmyy"))
				Else
					dSajDias := CtoD(Strzero(SA1->A1_DIAS,2)+"/"+Strzero(Month(dDataBase),2)+"/"+Right(Strzero(Year(dDataBase),4),2),"ddmmyy")
				EndIf
			Endif
			If Empty(SA1->A1_VENCTO)
				dSajVencto := aParcelas[nLoop][1] + SA1->A1_DIAS
			Else
				If (Month(dDataBase) == 2 .and. SA1->A1_VENCTO > 28) .and. ! Empty(SA1->A1_VENCTO)
					dSajVencto := LastDay(CtoD("01/02/"+Right(Strzero(Year(dDataBase),4),2),"ddmmyy"))
				Else
					dSajVencto := CtoD(Strzero(SA1->A1_VENCTO,2)+"/"+Strzero(Month(dDataBase),2)+"/"+Right(Strzero(Year(dDataBase),4),2),"ddmmyy")
				EndIf
			Endif
			if dSajDias > dSajVencto .or. dDataBase > dSajDias .and. ! Empty(SA1->A1_VENCTO)
				If Month(lastday(dSajVencto)+1) == 2 .and. SA1->A1_VENCTO > 28
					dSajVencto := LastDay(CtoD("01/02/"+Right(Strzero(Year(lastday(dSajVencto)+1),4),2),"ddmmyy"))
				Else
					dSajVencto := CtoD(Strzero(SA1->A1_VENCTO,2)+"/"+Strzero(Month(lastday(dSajVencto)+1),2)+"/"+Right(Strzero(Year(lastday(dSajVencto)+1),4),2),"ddmmyy")
				EndIf
			Endif
			nValorBase -= (nDinheiro + nCheques)
			If LjIsForma( ALLTRIM( aParcelas[ nLoop,3] ), "VALE" ) 
				cTipo      := "VALE" 
				cCategoria := If( Empty( cCatVend ), GetMv("MV_CATVALE"), cCatVend ) 
			ElseIf LjIsForma( ALLTRIM( aParcelas[ nLoop,3] ), "CCRD" ) 
				cTipo      := "CCRD"
				cCategoria := If( Empty( cCatVend ), GetMv("MV_CATCCRD"), cCatVend ) 
			ElseIf LjIsForma( ALLTRIM( aParcelas[ nLoop, 3 ] ), "CONV" ) 
				cTipo      := "CONV"
				cCategoria := If( Empty( cCatVend ), GetMv("MV_CATCONV"), cCatVend ) 
			ElseIf LjIsForma( ALLTRIM( aParcelas[ nLoop, 3] ), "CDEB" ) 
				cTipo      := "CDEB"
				cCategoria := If( Empty( cCatVend ), GetMv("MV_CATCDEB"), cCatVend ) 
			ElseIf LjIsForma( ALLTRIM( aParcelas[ nLoop, 3] ), "FINA" ) 
				cTipo      := "FINA"
				cCategoria := If( Empty( cCatVend ), GetMv("MV_CATFIN"), cCatVend ) 
			Else
				Loop
			EndIf    
			
			nValor     := aParcelas[ nLoop ][2] - (aParcelas[ nLoop ][2] * SA1->A1_TAXA / 100)
			         
			cParcela := If( Empty( cParcela ), "01", SmParcela( cParcela ) ) 				         

			
			// REVISAR O CAMPO E6_JURCART
			
			If cTipo == "CCRD" .And. SE6->E6_JURCART == "1" .And. ;
				dbSeek(If(lImpCupFis,Substr(SL1->L1_PDV,2,3),SL1->L1_SERIE)+;
				SL1->L1_DOC+cParcela+cTipo)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gerar so um titulo, juros pago pela administradora ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Reclock( "SE1",.F.)
				SE1->E1_VALOR   += nValor - (nValor * SA1->A1_TAXA / 100)
				SE1->E1_SALDO   := SE1->E1_VALOR
				
				/*				
				For nVend := 1 To Len(aVendedor)	//RETIRADO - ñ estamos tratando vendedor
					If nVend < 6 //Pois s¢ tem 5 campos
						&("SE1->E1_VEND"+Str(nVend,1))   := aVendedor[nVend][1]
						nComisSE1 := 0
						aEval( aVendedor[nVend][9], { |x| nComisSE1 += x } )
						&("SE1->E1_COMIS"+Str(nVend,1))  := (nComisSE1 / SE1->E1_VALOR) * 100 // Media da comissao
					EndIf
				Next*/
				
			Else
				
				Reclock( "SE1",.T.)

				SE1->E1_NUM      := SL1->L1_DOC
				SE1->E1_SERIE    := SL1->L1_SERIE								
				SE1->E1_VALOR    := nValor 
				SE1->E1_PARCELA  := cParcela
				SE1->E1_VENCTO   := dSajVencto
				SE1->E1_VENCREA  := DataValida(dSajVencto,.T.)
				SE1->E1_EMISSAO  := dDataBase
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava como pessoa o codigo da Administradora       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SE1->E1_PESSOA   := aParcelas[nLoop,4]
				SE1->E1_NOME     := SA1->A1_NOME
				SE1->E1_TIPO     := "2"
				SE1->E1_CODFORM  := AllTrim(aParcelas[nLoop,3])
				SE1->E1_SITUACA  := "0"
				SE1->E1_SALDO    := SE1->E1_VALOR
				SE1->E1_MOEDA    := Alltrim(Str(aParcelas[1][11]))
				SE1->E1_CODCAT   := cCategoria
				SE1->E1_NUMNOTA  := SL1->L1_NUM
				SE1->E1_ORIGEM   := FunName()
				SE1->E1_DTDIGIT  := dDatabase 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Marca a parcela como nao baixada     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SE1->E1_STATUS  := " "
				
				
				/*				
				For nVend := 1 To Len(aVendedor) 	//RETIRADO - ñ estamos tratando vendedor
					If nVend < 6 //Pois s¢ tem 5 campos
						&("SE1->E1_VEND"+Str(nVend,1))  := aVendedor[nVend][1]
						nComisSE1 := 0
						aEval( aVendedor[nVend][9], { |x| nComisSE1 += x } )
						&("SE1->E1_COMIS"+Str(nVend,1))  := (nComisSE1 / SE1->E1_VALOR) * 100 // Media da comissao
					EndIf
				Next
				*/
			EndIf
			msUnlock( )
			AAdd( aRegSE1, SE1->(Recno()) )

		Next nLoop
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza tipo de pagamento Outros ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOutros > 0                    
	
		// cParcela := "" 
	
		For nLoop := 1 To nQParcela
			If ! (AllTrim(aParcelas[nLoop,3]) $ "FI;CO;VA;CH;CC;CD;" .Or. IsMoney(aParcelas[nLoop,3]))
				nValorOut:=aParcelas[nLoop][2]
				dVenctoOut:= aParcelas[nLoop][1]

				Reclock( "SE1",.T.)    
				
				cParcela := If( Empty( cParcela ), "01", SmParcela( cParcela ) )
				
				If round(nValorOut,2) > 0
					
					nDecs := MsDecimais(AllTrim(STR(aParcelas[nLoop][11])))

					SE1->E1_SERIE   := SF2->F2_SERIE
					SE1->E1_NUM     := SL1->L1_DOC
					SE1->E1_PARCELA := cParcela
					SE1->E1_VALOR   := nValorOut
					SE1->E1_VENCTO  := dVenctoOut
					SE1->E1_VENCREA := DataValida(dVenctoOut,.T.)
					SE1->E1_EMISSAO := If(cPaisLoc=="BRA",dDataBase,aParcelas[nLoop][13])
					SE1->E1_PESSOA  := SL1->L1_PESSOA
					SE1->E1_NOME    := SA1->A1_NOME
					SE1->E1_TIPO    := "2"
					SE1->E1_CODFORM := AllTrim(aParcelas[nLoop,3])
					SE1->E1_SITUACA := "0"
					SE1->E1_SALDO   := nValorOut
					SE1->E1_MOEDA   := Alltrim(Str(aParcelas[nLoop][11]))
					SE1->E1_CODCAT  := GetMv("MV_CATOUTR")
					SE1->E1_NUMNOTA := SL1->L1_DOC
					SE1->E1_SERIE   := SL1->L1_SERIE
					SE1->E1_STATUS  := " "
					SE1->E1_ORIGEM  := FunName()
					SE1->E1_DTDIGIT := dDatabase 
					
					
/*					For nVend := 1 To Len(aVendedor)	//RETIRADO - ñ estamos tratando vendedor
						If nVend < 6 //Pois s¢ tem 5 campos
							&("SE1->E1_VEND"+Str(nVend,1))   := aVendedor[nVend][1]
							nComisSE1 := 0
							aEval( aVendedor[nVend][9], { |x| nComisSE1 += x } )
							&("SE1->E1_COMIS"+Str(nVend,1))  := (nComisSE1 / SE1->E1_VALOR) * 100 // Media da comissao
						EndIf
					Next*/

					AAdd( aRegSE1, SE1->(Recno()) )
					
				EndIf
				msUnlock( )
			EndIf
		Next nLoop
	EndIf
/*	
	If GetMV("MV_TPCOMLJ") == "O" //Retirado - não estamos tratando vendedor
		For I:= 1 To Len(aRegSE1)
			DBSelectArea("SE1")
			SE1->( DBGoto(aRegSE1[I]) )
			Fa440CalcE("MATA460",,,,.T.)
		Next I
	endif
*/
	
	End Transaction		// Finaliza o controle de transacao
	FreeUsedCode()
	CursorArrow()
	
    If cPaisLoc == "SAL" .And. lCriaSerie
	   SX5->(DbGoto(nRegSX5))
       cTipoDoc := Substr(SX5->X5_CHAVE,1,1)		      
	   cSerAtu  := Substr(SX5->X5_CHAVE,2,2)		      		      		   
	   LjCriaSerie(@cSerAtu,cTipoDoc,nRegSX5)
	   //"Foi criada a serie "###" no arquivo de controle de numeracao do Documento de Saida." 				 		
	   MsgStop(OemToAnsi(STR0017)+cTipoDoc+cSerAtu+OemToAnsi(STR0018))
    EndIf		
EndIf
FreeUsedCode()
aColsItem := Aclone(aItensVenda)   // Usado na Funcao LjAdiLog()

Return lRet
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjExcVenda³ Autor ³ Sergio Silveira       ³ Data ³01/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de exclusao de notas fiscais                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³LjExcVenda(ExpC1,ExpN1,ExpN2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ljExcVenda(cAlias,nReg,nOpcx)

Local aPropImp     :={}
Local aArea        := GetArea() 

Local cNumPdv      := Space(10)
Local cNumPdvAtu   := Space(4)
Local cNumCupFis   := Space(FieldDic("L1_NUMCFIS",SD_FSIZE,"SL1"))
Local cRet         := space(10)
Local cSerie       := AllTrim(ljGetStation("SERIE"))
Local cDescMot     := ""         
Local cUserID      := GetUserID()
Local cCadastro	   := OemToAnsi(STR0131)

Local lVendido     := .F.                                          
Local lTitCarteira := .T.
Local lRet         := .T.

Local nCnt         := 0
Local nOpca        := 0 
Local nUsado       := 0
Local nDecs        := 0
Local nPosVlrTot   := 0
Local nPosDescPro  := 0
Local nPosVlrUni   := 0
Local nPosQuant    := 0
Local nY           := 0 
Local nImpostos    := 0
Local nImpsInc     := 0
Local nRet         := 0

Local oDlg
Local oCheckNFMan  
Local oGetDados  
Local oMainWnd   := GetMainWnd() 

Local xRet   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se e fiscal                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !lFiscal
	lRet := .F. 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o cupom fiscal está aberto              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lRet 
	nRet := IFStatus( nHdlECF, '5', @cRet ) // Verifica se o cupom está aberto
	If nRet == 7
		MsgInfo(OemToAnsi(STR0083)) //'Cupom nao foi finalizado'
		lRet := .F. 
	EndIf
EndIf 	

If lRet 		
	nRet := IFPegCupom( nHdlECF, @cNumCupFis)
	nRet := IFPegPDV( nHdlECF, @cNumPdvAtu )
	if Empty(cNumPdvatu).or.empty(cNumCupFis)
		MsgInfo(OemToAnsi(STR0084)) //'Erro de comunicacao com a impressora fiscal'
		lRet := .F. 	
	EndIf 
EndIf 	

If lRet      
	cNumCupFis := Replicate('0',FieldDic("L1_NUMCFIS",SD_FSIZE,"SL1")-Len(Alltrim(cNumCupFis))) + Alltrim(cNumCupFis)
	cSerie     := PadR( cSerie, FieldDic("L1_SERIE",SD_FSIZE,"SL1")) 

	SL1->( dbsetorder(2) ) 
	if !SL1->( MsSeek(cSerie+cNumCupFis+cNumPdvAtu)) 
		MsgInfo(OemToAnsi(STR0085)+cNumCupFis) //Nao foi encontrado registro do cupom :
		lRet := .F. 
	EndIf
EndIf 	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Confere a configuracao do caixa, verificando se o mesmo     ³
//³ possui permissao para o cancelamento do cupom.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

IF lRet .And. !LJProFile(6)
	lRet := .F. 
ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se Caixa esta Aberto  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lRet .And. !ljCxAberto()
	lRet := .F. 
EndIf

nOpcA		:= 0
lContinua	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a data da nota ‚ menor que a database, caso seja devera³
//³ fazer a devolu‡Æo da nota                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                
If lRet 
	If !Empty(SL1->L1_DOC)
		SF2->( dbSetOrder(1) )
		If SF2->( MsSeek( SL1->L1_DOC + SL1->L1_SERIE + SL1->L1_PESSOA ) )
		
			If (SF2->F2_EMISSAO) < (dDataBase)
				MsgInfo(OemToAnsi(STR0132))
				lRet := .F. 
			EndIf
		Else
			lRet := .F. 
		EndIf 	
			
	EndIf
EndIf 	                 

If lRet 	
	If Empty(SL1->L1_NUM)	// Verifica se Nao ‚ Devolucao
		Help(" ",1,"NFDEVOL")
		lRet := .F.
	Else
		If !Empty(SL1->L1_DOC)
			If Month(SF2->F2_EMISSAO) != Month(dDataBase) .or. Year(SF2->F2_EMISSAO) != Year(dDataBase)
				Help(" ",1,"FORA_MES")
				lRet := .F. 
			Endif
		Endif
	EndIf
EndIf 	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o caixa pode excluir a Nota Fiscal ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lRet .And. !Empty(SL1->L1_DOC)
	If !( cUserID == "000000" ) 		 //Se Administrador, pode excluir a nota
		If !( xNumCaixa() == SL1->L1_OPERADO ) 
			Help(" ",1,"OUTROCAIXA")
			lRet := .F. 					
		EndIf
	EndIf
EndIf

If lRet 
	SL2->(dbSetOrder(1))
	SL2->(dbSeek(SL1->L1_NUM))
	While  !SL2->(Eof()) .and. SL2->L2_NUM == SL1->L1_NUM
		If SL2->L2_VENDIDO == "S"
			lVendido:=.T.
		EndIf
		nCnt++
		If SL2->L2_STATUS == "D"
			Help(" ","1","JATROCADO")
			lRet := .F. 
			Exit 
		EndIf
		SL2->(dbSkip())
	EndDo
EndIf 	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi cupom fiscal e se ‚ a impressora que o emitiu ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//**

If !Empty(SL1->L1_PDV) .And. lVendido .And. FunName()<>'SM5A220'
	cNumPdv := SL1->L1_PDV
	// Usuario nao fiscal esta tentando excluir o cupom / venda
	If !lFiscal
		
		// Esta venda s¢ poder  ser exclu¡da pela impressora fiscal
		// que efetuou a mesma. Numero da impressora que registrou a venda:
		// Aten‡„o
		
		MsgStop(Oemtoansi(STR0103 + STR0104+cNumPdv),Oemtoansi(STR0105))
		Return( Nil )
	Else
		
		cNumPdvAtu := Space(10)
		iRet := IFPegPDV( nHdlECF, @cNumPdvAtu )
		
		
		If AllTrim(cNumPdv) != AllTrim(cNumPdvAtu)
			
			// Esta venda foi efetuada por outro caixa
			// O PDV que efetuou a venda foi:
			// Aten‡„o
			
			MsgStop(Oemtoansi(STR0106 + STR0107 + cNumPdv),Oemtoansi(STR0105))
			Return( Nil )
			
		EndIf
		
	EndIf
	
	If lFiscal
		
		cNumAnt := Space(10)  
		
		iRet := IFPegCupom( nHdlECF, @cNumAnt, "T" )
		cNumAnt := StrZero(Val(cNumAnt),FieldDic("L1_NUMCFIS",SD_FSIZE,"SL1"))
	
		If SL1->L1_NUMCFIS  == cNumAnt
			lOk := .T.
		Else
			// Por se tratar de impressora fiscal, s¢ poder  ser excluido o £ltimo
			// Cupom vendido. (Vide convˆnio ICMS - 156/96)
			
			MsgStop(Oemtoansi(STR0108)+Oemtoansi(STR0109))
			Return Nil
		EndIf
	EndIf
EndIf
//**

If lRet 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se os titulos estao em carteira para exclusão. Se algum titulo estiver³
	//³ com algum portador nao podera ser efetuada a exclusao do titulo.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lTitCarteira := .T.
	If !Empty(SL1->L1_DOC)
		SE1->( dbSetOrder(2) )	
		SE1->( dbSeek(SL1->L1_PESSOA+SL1->L1_SERIE+SL1->L1_DOC )) 
		While SE1->(!Eof()) .And. SE1->E1_PESSOA+SE1->E1_SERIE+SE1->E1_NUM == SL1->L1_PESSOA+SL1->L1_SERIE+SL1->L1_DOC				
			If !Empty(SE1->E1_BANCO)
				lTitCarteira := .F.
			Endif
			SE1->(dbSkip())	
		Enddo
	Endif
	
	If !lTitCarteira
		Help(" ",1,"FA040SITU")
		lRet := .F. 
	Endif          
EndIf 	
	
if lRet 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva a integridade dos campos de Bancos de Dados 			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	While .T.
		nImpostos := 0
		nImpsInc  := 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica nivel do desconto.							 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		dbSelectArea( "SL1" )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Aceita o cabe‡alho do Orcamento 					 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M->l1_num     := SPACE( FieldDic("L1_NUM",SD_FSIZE,"SL1") )
		M->l1_doc     := SL1->L1_DOC
		M->l1_vlrtot  := 0
		M->L1_PESSOA  := GetMv( "MV_CLIPAD" )
		M->l1_descont := 0
		//M->l1_vend	  := GetMv( "MV_VENDPAD" )
		M->l1_dtlim   := dDataBase
		M->l1_vlrliq  := 0
		M->l2_valdesc := 0
		m->l2_desc	  := 0
		
		M->l1_num     := SL1->L1_NUM

		M->L1_VLRTOT  := SL1->L1_VLRTOT
		M->L1_PESSOA  := SL1->L1_PESSOA 
		M->L1_DESCONT := SL1->L1_DESCONT
//		M->L1_VEND    := SL1->L1_VEND
		M->L1_DTLIM   := SL1->L1_DTLIM
		M->L1_VLRLIQ  := SL1->L1_VLRLIQ
		
		nDecs := MsDecimais("1")
		
		
		nOpca := 0
		If cPaisloc <> "BRA"
			M->l1_vlrliq := M->l1_vlrtot-nImpostos+M->L1_DESCONT
		Endif
	
		DEFINE MSDIALOG oDlg TITLE cCadastro From 9,0 TO 28,80 OF oMainWnd
		@1.4,.8 Say OemToAnsi(STR0110)	// Or‡amento:
		@1.4, 5 MSGet M->L1_NUM When .F.
		@1.4,10 Say OemToAnsi(STR0118)	// 'Documento    :'
		@1.4,15 MSGet M->L1_DOC When .F.
		
		@ 100, 005 TO 142, 125 OF oDlg PIXEL
		@ 100, 127 TO 142, 235 OF oDlg PIXEL
		@ 100, 237 TO 142, 317 OF oDlg PIXEL
		
		@ 117, 008 SAY OemToAnsi(STR0112) SIZE 30, 7 OF oDlg PIXEL	// Cliente:
		@ 117, 038 MSGET M->L1_PESSOA When .F. SIZE 85, 08 OF oDlg PIXEL
//		@ 129, 008 SAY PadL(OemToAnsi(STR0113), 31) SIZE 31, 7 OF oDlg PIXEL	// Vendedor:
//		@ 129, 038 MSGET M->l1_vend When .F. SIZE 30, 08 OF oDlg PIXEL
		
		@ 105, 130 SAY OemToAnsi(STR0114) SIZE 66, 7 OF oDlg PIXEL	// Total de Mercadorias:
		@ 117, 130 SAY OemToAnsi(STR0115) SIZE 36, 7 OF oDlg PIXEL	// Desconto:
	
		If cPaisLoc == "BRA"
			@ 117, 185 MSGET M->l1_descont When .F. Picture "@E 999,999.99" SIZE 46, 08 OF oDlg PIXEL
		Else
			@ 117, 185 MSGET M->l1_descont When .F. Picture PesqPict("SL1","L1_DESCONT") SIZE 50, 08 OF oDlg PIXEL
		EndIf
		
		If cPaisLoc == "BRA"
		
			@ 105, 240 SAY OemToAnsi(STR0116) SIZE 25, 7 OF oDlg PIXEL	// L¡quido:
			@ 117, 240 SAY OemToAnsi(STR0117) SIZE 25, 7 OF oDlg PIXEL	// Validade:
	
			@ 105, 185 MSGET M->L1_VLRTOT When .F. Picture "@E 999,999.99" SIZE 46, 08 OF oDlg PIXEL
			@ 105, 270 MSGET M->L1_VLRLIQ When .F. Picture "@E 999,999.99" SIZE 46, 08 OF oDlg PIXEL
			@ 117, 270 MSGET M->L1_DTLIM  When .F.                         SIZE 46, 08 OF oDlg PIXEL
	
		Else
	
			@ 105, 240 SAY OemToAnsi(STR0117) SIZE 28, 7 OF oDlg PIXEL	// Validade:
			@ 129, 130 SAY OemToAnsi(STR0116) SIZE 25, 7 OF oDlg PIXEL	// L¡quido:
	
			@ 105, 185 MSGET M->L1_VLRLIQ When .F. Picture PesqPict("SL1","L1_VLRLIQ") SIZE 50, 08 OF oDlg PIXEL
			@ 129, 185 MSGET M->L1_VLRTOT When .F. Picture PesqPict("SL1","L1_VLRTOT") SIZE 50, 08 OF oDlg PIXEL
			@ 105, 267 MSGET M->L1_DTLIM When .F. SIZE 49, 08 OF oDlg PIXEL
			
			@ 117, 240 SAY OemToAnsi(STR0119) SIZE 28, 7 OF oDlg PIXEL	// Imp. Inc.:
			@ 117, 267 MSGET nImpsInc When .F. Picture PesqPict("SL1","L1_VALIMP1") SIZE 49, 08 OF oDlg PIXEL
			
			@ 129, 240 SAY OemToAnsi(STR0120) SIZE 28, 7 OF oDlg PIXEL 	// Imp. Disc.:
			@ 129, 267 MSGET nImpostos When .F. Picture PesqPict("SL1","L1_VALIMP1") SIZE 49, 08 OF oDlg PIXEL
	
		Endif           

		oGetDados := MsGetDados():New(34,5,100,315,"SL2", nOpcx,,, /*"LINOK"*/,/*"TUDOOK"*/,,,,,,,,/*"DELOK"*/)
		aRecSL2   := BuildAcols("SL2",1,SL1->L1_NUM, oGetDados:aHeader,{ || SL2->L2_FILIAL == xFilial("SL2") .And. SL1->L1_NUM == SL2->L2_NUM .And. SL2->L2_STATUS != "D" }, .T.,oGetDados )

		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca := 1,oDlg:End()},{|| nOpca := 2,oDlg:End()})

		If nOpcA == 1
		
			Begin Transaction                                  '
			
			If lVendido
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Exclui a venda e cancela o cupom fiscal                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If LjGrvExcl(,cDescMot)
					lRet := LjMsgRun( "Aguardando o cancelamento...","Cancelamento do cupom",{ || Inkey(8) },CLR_HRED )
					MsgInfo(OemToAnsi(STR0133)) //"Cupom cancelado com sucesso!" 			   
				Else 					
					MsgInfo(OemToAnsi("Nao foi possivel cancelar o cupom fiscal !" )) 
				EndIf 	
			EndIf
			                   
			End Transaction
			
		EndIf
		Exit
	EndDo 

EndIf 	

RestArea( aArea ) 
	
Return nOpca

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjGrvExcl ³ Autor ³ Sergio Silveira       ³ Data ³14/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza‡„o de arquivos ( exclusao da venda )               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³LjGrvExcl( )                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FIRST LOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjGrvExcl(cDescMot)

Local aItensSD2  := {}
Local aItensSF2  := {}
Local aCheques   := {}
Local aRecnoSE1  := {} 
Local aRecnoSEQ  := {} 

Local cChave     := ""
Local cNumNota   := SL1->L1_DOC
Local cSerNota   := SL1->L1_SERIE
Local cNumVend   := SL1->L1_NUM 
  
Local lNfCup     := .F.
Local lMvFisNota := GetMv("MV_FISNOTA") 
Local lRet       := .T. 

Local nContador  := 0
Local nLoop      := 0

Default cDescMot := ""

cChave	:= SL1->L1_SERIE + SL1->L1_DOC

If lFiscal
	If Empty( SL1->L1_PDV ) .And. !lMvFisNota
		MsgInfo(OemToAnsi(STR0035)) //'Usuário não altorizado a excluir NF'
		lRet := .F.
	Endif
Else
	If !Empty( SL1->L1_PDV )
		MsgInfo(OemToAnsi(STR0036)) //'Usuário não altorizado a excluir Cupon Fiscal'
		lRet := .F.
	Endif
Endif  

If lRet 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida a exclusao dos titulos a receber                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SE1->( dbSetOrder(10) ) 
	If SE1->( dbSeek( cChave ) ) 
	
		While !SE1->( Eof() ) .and. cChave == SE1->E1_SERIE + SE1->E1_NUM
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inserido origem para evitar que selecione registro incluido  ³
			//³ por outro modulo                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If AllTrim(Upper(SE1->E1_ORIGEM))$"SM5A220"
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verificar se existe baixa para uma venda que nao seja em dinheiro ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Round(NoRound(SE1->E1_VALOR,3),2) != Round(NoRound(SE1->E1_SALDO,3),2) .AND. !IsMoney(SE1->E1_CODFORM)
							   
					HELP(2,"TITBX",STR0154,STR0155) // "Este documento nao podera ser excluido pois os titulos financeiros a receber gerados por este documento ja foram baixados.","Verifique os titulos gerados no contas a Receber."
					lRet := .F. 
					Exit 
				EndIf
				
				If SE1->E1_CODFORM == LjCodForma("CHEQ")
				
					If Empty( AScan( aCheques, SE1->E1_SERIE+SE1->E1_NUM ) ) 
						AAdd( aCheques , SE1->E1_SERIE+SE1->E1_NUM )
					EndIf	
						
				EndIf  
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Alimenta o array de registros do SE1                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AAdd( aRecnoSE1, SE1->( Recno() ) )  	
				
			EndIf 	
	
			SE1->( dbSkip( ) ) 
			
		EndDo
		
	EndIf            
	
EndIf 	
	
If lRet 

	dbSelectArea( "SF2" )
	dbSetOrder(1)
	
	dbSeek( cNumNota+SL1->L1_SERIE)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta o array de cheques e verifica se estao em carteira  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	For nLoop := 1 To Len( aCheques ) 

		SEQ->( dbSetOrder( 2 ) ) 		
		SEQ->( dbSeek(aCheques[nLoop]) ) 

		While !SEQ->( Eof() ) .and. SEQ->EQ_SERIE + SEQ->EQ_TITULO == aCheques[ nLoop ]
		  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se esta em carteira, alimenta o array de cheques             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SEQ->EQ_CART == "1"
				AAdd( aRecnoSEQ, SEQ->( Recno() ) ) 
			Else 
				HELP(2,"CHEQCART",STR0156) //"Este documento nao podera ser excluido pois existem cheques recebidos que nao estao em carteira."
				lRet := .F. 
				Exit 
			EndIf 

			SEQ->( dbSkip( ) ) 

		EndDo
		
		If !lRet 
			Exit
		Endif 	
		
	Next nLoop 	
	
	If lRet .And. lFiscal .And. (SF2->F2_ECF == "S")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cancelamento do £ltimo Cupom Fiscal                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If IFCancCup( nhdlECF ) != 0
			// "N„o foi possível efetuar a exclus„o"
			// "Existem problemas com a impressora fiscal"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se e possivel a exclusao do ultimo cupom fiscal ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MsgInfo(OemToAnsi(STR0029) + Chr(10) + Chr(13) + OemToAnsi(STR0030))
			lRet := .F.
		EndIf
	EndIf
	
EndIf 	
	
If lRet 	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza‡„o dos arquivos. 								           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cNumNota := SL1->L1_DOC
	cSerNota := SL1->L1_SERIE
	cPessoa  := SL1->L1_PESSOA 	
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza‡„o dos Arquivos do Faturamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclusao dos itens da NF                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	cSeekSD2 := cNumNota+cSerNota+cPessoa
	
	SD2->( dbSetOrder( 1 ) ) 
	
	If SD2->( dbSeek( cSeekSD2 ) ) 
		While !SD2->( Eof() ) .And. SD2->D2_DOC + SD2->D2_SERIE + SD2->D2_PESSOA == cSeekSD2 
			
			If lNfCup .Or. (SD2->D2_PDV == SL1->L1_PDV)

				If !lNfCup .And. SF4->(MsSeek(SD2->D2_TES))
					If SF4->F4_ESTOQUE == "1"
						If SB2->( DbSeek( SD2->D2_CODPROD + SD2->D2_LOCAL ) )
						
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Estorna os movimentos do estoque        ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
							RecLock("SD2",.F.)								
							M4M030AvalNF(1,"SD2")

							SB2->(MsUnLock())
						EndIf
					EndIf
				EndIf     
				
				dbSelectArea( "SD2" )
	 
				RecLock("SD2",.F.)
				SD2->( dbDelete() ) 
				SD2->( MsUnlock() ) 
			EndIf
			SD2->( dbSkip() ) 
		EndDo
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclusao do cabecalho                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

	dbSelectArea("SF2")
	dbSetOrder(1)
	If SF2->( dbSeek(cNumNota+cSerNota+cPessoa ) ) 
		cNumNota := SF2->F2_DOC
			
		RecLock("SF2",.F.)
		dbDelete()
		MsUnlock()
	EndIf
	  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclusao dos titulos a receber                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	For nLoop := 1 to Len( aRecnoSE1 ) 
	 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona no registro                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SE1->( dbGoto( aRecnoSE1[ nLoop ] ) ) 
		
  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Excluir os registros de movimentação bancaria     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSeekSE5 := SE1->E1_NUM + SE1->E1_SERIE + SE1->E1_PESSOA + SE1->E1_PARCELA + SE1->E1_TIPO + SE1->E1_CODFORM
	
		SE5->( dbSetOrder(10) )
		If SE5->( dbSeek( cSeekSE5 ) )
		
			While !SE5->( Eof() ) .And. cSeekSE5 == SE5->E5_NUM+SE5->E5_SERIE+SE5->E5_PESSOA+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CODFORM
		
				If IsMoney( SE1->E1_CODFORM ) 
			   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se for venda em dinheiro, atualiza o saldo do banco caixa ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					//AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,dDataBase,SE5->E5_VALOR,"-")
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Efetua a exclusao do registro ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RecLock("SE5",.F.)
					SE5->( dbDelete() ) 
					SE5->( MsUnlock() )   
					
				EndIf 	
				
				SE5->( dbSkip() ) 
				
			EndDo
			
		EndIf 					
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Efetua a exclusao do titulo                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Reclock("SE1")
		SE1->(dbDelete())
		SE1->( MSUnLock() ) 
	
	Next nLoop 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclusao dos cheques                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 
	For nLoop := 1 To Len( aRecnoSEQ ) 
	
		SEQ->( dbGoto( aRecnoSEQ[ nLoop ] ) ) 
		
		Reclock( "SEQ",.F.)
		SEQ->( dbDelete() ) 
		SEQ->( MSUnLock() ) 
		
	Next nLoop 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclusao da venda                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclusao da condicao negociada                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SL4->( dbSetOrder( 1 ) )
	If SL4->( dbSeek( cNumVend ) ) 
		
		While !SL4->( Eof() ) .And. SL4->L4_NUM == cNumVend 
			
		   RecLock( "SL4", .F. ) 
		   SL4->( dbDelete() ) 
		   SL4->( dbSkip() )
		   
		EndDo 
		
	EndIf 					

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclusao dos itens                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SL2->( dbSetOrder( 1 ) ) 
	If SL2->( dbSeek( cNumVend ) ) 
		
		While !SL2->( Eof() ) .And. SL2->L2_NUM == cNumVend 
			
		   RecLock( "SL2", .F. ) 
		   SL2->( dbDelete() ) 
		   SL2->( dbSkip() )
		   
		EndDo 
		
	EndIf 					
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclusao do cabecalho                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	RecLock( "SL1", .F. ) 
	SL1->( dbDelete()) 
	SL1->( MsUnlock())  
	
	SE1->(DbSetOrder(1))
	dbCommitAll()
	
EndIf 	

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³lj220Fisc ³ Autor ³ Fernando Godoy        ³ Data ³ 15/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Processa as impressoras fiscais homologadas.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³lj220Fisc()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA220                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Data      ³ Autor     ³    Alteracoes                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³           ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function lj220Fisc(nVlrTot)

Local aTotForm   := {}
Local aFormPag   := {}
Local aParcTemp  := {}

Local cMensag	  := AllTrim(GetMV("MV_LJFISMS"))
Local cMensagSLG := "" 
Local cVinculado := '0'
Local cOldCupFis := ""

Local lImprimiu  := .T.
Local lDinheiro  := .F.
Local lCVale     := GetMv("MV_CVALE")
Local lFound     := .f.

Local nI 		  := 1
Local nTrocoAux  := nTroco
Local nLoopParc  := 0
Local nRestDiv   := 0  
Local nLoop      := 0 

Local i

Local nOldOrder := nOldRecno := 0
Local sFormaPagto

Local cFormRet    := GetPvProfString("Condicao de Pagamento", "Retencoes", "RETENCOES", GetClientDir()+"SIGALOJA.INI")

lUsaDisplay := !Empty(LjGetStation("DISPLAY")) 

// If !File( GetClientDir()+"SIGALOJA.INI" )
// 	WritePProString("Condicao de Pagamento", "Retencoes", "RETENCOES", GetClientDir()+"SIGALOJA.INI")
// EndIf

aPgtos:={}

If (nDinheiro > 0)
	lDinheiro:= .T.
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o desconto e o acrescimo da venda             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTotalDesc > 0
// controla se ocorreu registro de itens de serviço - "N" nenhum item,
// "S" - so itens de servico, "T" - um ou mais itens de ICMS 
	iRet := IFDescTot( nHdlECF, Str(nTotalDesc,14,2) )
	If L010AskImp(.F.,iRet)
		If cRegISS == "S"
			//"Não foi possível aplicar o desconto. Verifique se o seu Estado permite desconto em cupons com " + ;
			// "ítens de ISS e se sua impressora está programada para aceitar esse tipo de operação."									
			Aviso(STR0019 , STR0025, {STR0021} )	//"Atencao"
		EndIf
		lImprimiu := .F. 
	EndIf

Elseif nJuros > 0
	iRet := IFAcresTot( nHdlECF, Strzero(nVlrTot*(nJuros/100),14,2) )
	If L010AskImp(.F.,iRet)
		lImprimiu := .F. 			
	EndIf
Endif

If lImprimiu 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe o ponto de entrada para montar a string com   ³
	//³as formas de pagamento.                                          ³
	//³O sistema vai verificar o parametro MV_LJPAGTO para verificar    ³
	//³qual a forma de pagamento sera registrada no ECF. O cliente      ³
	//³podera utilizar a descricao da tabela interna ou a descricao     ³
	//³cadastrada no arquivo de administradoras (SA1).                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica quais as formas de pagamento estão registradas no ECF   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MonFormPag( @aFormPag )
	                 
	aTotForm := Array(Len(aFormPag))
	AFill(aTotForm, 0)
	aParcTemp := aClone(aParcelas)
	nLoopParc := Len(aParcTemp)

	//Reajuste dos valores de Pis/COFInS nas parcelas
	
	/*
	
	If lTPAbISS .AND. npValISS > 0 .And. ;
	   ( nLoopParc != 1 .Or. ( nLoopParc == 1 .And. aParcTemp[01][02] > 0 ) )
		
		For nI := 1 to nLoopParc
			aParcTemp[nI][02] -= NoRound(( npValISS / nLoopParc ),2)
			nRestDiv          += NoRound(( npValISS / nLoopParc ),2)
		Next
		           
		If nRestDiv < npValISS
			aParcTemp[nLoopParc][02] -= ( npValISS - nRestDiv )
		EndIf
	EndIf
	
	*/
	
	For nLoop := 1 To Len(aParcTemp)         

		nPos := 	AScan(aFormPag, {|x| Upper(AllTrim(x[2]))==Upper(Alltrim(aParcTemp[nLoop][3]))})
		
		if IsMoney(aParcTemp[nLoop][3]) .Or. LjIsForma( AllTrim(aParcTemp[nLoop,3]), "VALE" ) 
			aTotForm[nPos] += aParcTemp[nLoop][2] + nTrocoAux
			nTrocoAux := 0
		else
			aTotForm[nPos] += aParcTemp[nLoop][2]
		Endif
		
	Next nLoop
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registra o pagamento da venda                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	sFormaPagto := ''
	For nLoop:=1 to Len(aFormPag)
		If aTotForm[nLoop] > 0
			sFormaPagto := sFormaPagto + AllTrim( Upper( aFormPag[nLoop,1] ) ) + '|' + Alltrim(Str(aTotForm[nLoop],14,2)) + '|'
		Endif
	Next nLoop

	If ( npValISS ) > 0
		sFormaPagto += cFormRet + '|' + Alltrim(Str(npValISS,14,2)) + '|'
	EndIf

	// Verifica se emite cupom vinculado ou nao.
	// Especifico para impressora Urano versao 3.00

	iRet := IFPagto( nHdlECF, sFormaPagto, cVinculado, nVlrTot)
	If L010AskImp(.F.,iRet)
		lImprimiu := .F. 
	EndIf
	
	
	If lImprimiu 
	
		// Guarda o n£mero do cupom que foi aberto
		cOldCupFis := cNumCupFis
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe um sinal de & (macro substituicao), dessa forma³
		//³possibilita ao usuario montar um parametro o qual seja executada  ³
		//³uma condicional.                                                  ³
		//³Foi necessario fazer dessa forma, pois caso contrario acarretaria ³
		//³erro na base de clientes ja implantada.                           ³
		//³Solicitado por: Geraldo Magela/Heraclito (Siga Minas)             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cMensag := if( Substr(cMensag, 1, 1) == "&", &( Substr( cMensag, 2, Len(cMensag) ) ), cMensag )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona  a mensagem do cadastro de estacoes               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cMensagSLG := LjGetStation( "LG_MSGCUP" )
		cMensag := cMensag + Chr(13) + Chr(10) + cMensagSLG
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Limita o tamanho da mensagem                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cMensag := Left( cMensag, 492 ) 		 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³armazena o numero da nota fiscal com o numero do cupom      ³
		//³e pega o numero do pdv													³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cNumNota   := cNumCupFis
		cNumPdv	  := Space(10)
		iRet := IFPegPDV( nHdlECF, @cNumPdv )
		If L010AskImp(.F.,iRet)
			lImprimiu := .F. 
		EndIf	
		
	EndIf 	              
	
	If lImprimiu 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Fecha o cupom e imprime a mensagem promocional              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		iRet := IFFechaCup( nHdlECF, cMensag )
		If L010AskImp(.F.,iRet)
			lImprimiu := .F. 
		EndIf	
	
	EndIf 	
		   
	If lImprimiu 	
		// Procura o cupom a ser gravado na base
		nOldOrder := SL1->(IndexOrd())
		nOldRecno := SL1->(Recno())
		SL1->(DbSetOrder(2))
		lFound := SL1->(Dbseek(xNumCaixa()+cNumCupFis+cNumPdv))
		SL1->(DbSetOrder(nOldOrder))
		SL1->(DbGoto(nOldRecno))
		
		// Faz Consistˆncia do cupom
		if ! cOldCupFis == cNumCupFis .OR. lFound
			lImprimiu := .f.
		endif
		
		If lUsaDisPlay
			MsgDisplay(7,{nTroco})
		EndIf
	EndIf 	
	
EndIf 		

//Imprime o Contra-Vale
if lImprimiu .And. (lCVale) .And. (!lDinheiro) .And. (nTroco > 0)
	ExecBlock(GetMV("MV_SCRVALE"),.F.,.F.,{nTroco})
Endif

Return lImprimiu

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MonFormPag³ Autor ³ Sergio Silveira       ³ Data ³17/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta array com as formas de pagamento cadastradas          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MonFormPag                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA FIRST                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Data      ³ Autor     ³    Alteracoes                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³           ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function MonFormPag(aItens,nTipo)
 
Local aFormas := LjGetForma() 
Local nScan   := 0                 

DEFAULT nTipo := 1  

aItens := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Percorre as administradoras. Para vendas em cartao de credito, debito e vales e necessaria uma administradora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SA1->( dbSetOrder(7))	
SA1->( dbSeek( "4" ))

While !SA1->( Eof() ) .And. SA1->A1_IDENT == "4"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa as formas de pagamento padrao                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( nScan := AScan( aFormas, { |x| x[1] == SA1->A1_TIPOADM } ) ) 
	
		If nTipo == 1 
			AAdd(aItens, {Alltrim(SA1->A1_NOME),SA1->A1_TIPOADM, aFormas[ nScan, 2 ] } ) 
		Else 	                                                         
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a forma ja existe no array de itens            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty( AScan( aItens, { |x| x[2] == aFormas[ nScan, 1 ] } ) ) 
				AAdd(aItens, { aFormas[ nScan, 2 ], aFormas[ nScan, 1 ] } ) 
			EndIf 	
				
		EndIf 			
						
	EndIf 	

	SA1->(dbSkip())
EndDo  

If nTipo == 1 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona cheques                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd(aItens, {"Cheques", "2", "Cheque" })

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona dinheiro                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd(aItens, {"Dinheiro", "1", "Dinheiro" })     
	
Else 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona cheques                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd(aItens, {"Cheques", "2" })
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona dinheiro                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd(aItens, {"Dinheiro", "1" })     
	      

EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena o array por codigo                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ASort( aItens, , , { |x,y| y[2] > x[2] } )
	
Return(NIL)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³L010AskImpºAutor  ³Edney S. Souza      º Data ³  28/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Solicita ao usuário confirmação para reimprimir cupom TEF. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ xOpt := Opcao escolhida (passar por referencia)            º±±
±±º          ³ xOpt := .F. - Nao faz a pergunta de tentar novamente.      º±±
±±º          ³ nRet := Resultado da ultima impressao                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA010T                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function L010AskImp(xOpt,nRet)
Local lRet := .F.
// Tudo o que for diferente de zero é erro antes o sistema so tratava nRet == 1
// Nao colocar opcao de espera para nao gerar "Sonda" no servidor das Administradoras
// Retornar somente se for sensor..
If nRet <> 0
	If ValType(xOpt) == "N" // .And. !lVer300
		xOpt := if(Aviso( STR0021, STR0026, {STR0005,STR0006},, STR0027 )=1,2,0)
	Else
        If ValType(xOpt) == "N"
           xOpt := 3
        EndIf   
		Aviso( STR0021, STR0028, {STR0007})
	EndIf
	lRet:=.T.
EndIf
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o	  ³ xCxLoja  ³ Autor ³ Fernando Godoy		   ³Data  ³ 27/02/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Retorna o Caixa/Agencia/Conta geral da Loja 	 			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ xCxLoja()																   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function xCxLoja()
Local cCaixa
Local aCaixaRet := {}
Local cAlias 	:= Alias()
Local nReg	 	:= Recno()
Local cOrder 	:= IndexOrd()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VeIfica a existencia do parametro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !GetMv("MV_CXLOJA", .T.)
	GetMv("MV_CXLOJA")
	cCaixa	 := " "
Else
	cCaixa	 := GetMv("MV_CXLOJA")
EndIf

If Substr(cCaixa,4,1) != "/" .or.;
	Substr(cCaixa,10,1) != "/" .or.;
	Empty(Substr(cCaixa,1,3)) .or.;
	Empty(Substr(cCaixa,5,5)) .or.;
	Empty(Substr(cCaixa,11,10))
	If GetMv("MV_CXLOJA", .T.)
		RecLock("SX6",.F.)
	Else
		RecLock("SX6", .T.)
		SX6->X6_FIL      := "  "
		SX6->X6_VAR      := "MV_CXLOJA"
		SX6->X6_TIPO     := "C"
	EndIf
	SX6->X6_CONTEUD := "CL1/00001/0000000001"
	SX6->(MsUnlock())
EndIf

cCaixa := GetMv("MV_CXLOJA")

Aadd(aCaixaRet, Substr(cCaixa,1,At("/",cCaixa) - 1))
Aadd(aCaixaRet, Substr(cCaixa,At("/",cCaixa) +1 ,(Rat("/",cCaixa)-At("/",cCaixa)-1)))
Aadd(aCaixaRet, Substr(cCaixa,Rat("/",cCaixa) +1,10))

DbSelectArea("SA6")
DbSetOrder(1)
If !DbSeek(aCaixaRet[1]+aCaixaRet[2]+aCaixaRet[3])
	RecLock("SA6",.T.)
	SA6->A6_BANCO		:= aCaixaRet[1]
	SA6->A6_AGENCIA	:= aCaixaRet[2]
	SA6->A6_CONTA		:= aCaixaRet[3]
	SA6->A6_NOME		:= STR0029 // CAIXA GERAL DA LOJA
	MsUnLock()
EndIf

DbSelectArea(cAlias)
DbSetOrder(cOrder)
DbGoTo(nReg)

Return aCaixaRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FisChkDt()   ³Autor ³    Marcos Simidu     ³Data³ 05/06/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Compara database com MV_DTFIS                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FisChkDt(dData,lHelp)
Local lRet:=.T.
lHelp:=(IIf(lHelp==NIL,.T.,lHelp))

If dData <= GetMV("MV_DATAFIS")
	lRet := .F.
	If lHelp
		Help(2,"MV_DATAFIS","Data do Último Fechamento não existente")
	Endif
Endif

Return(lRet)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³lj010Clien³ Autor ³ Sergio Silveira       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consistencia codigo do cliente.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ExpL1 := lj010Clien( ExpC1, ExpC2 )                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³LOJA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/ 

Function lj010Clien(cCliente,cCliAnt)

Local aArea  := GetArea() 

Local lRet := .T.  

If (cConfCli == "S")        
	// Busca a tabela de preco usada para os produtos do cliente
	If Empty(SA1->A1_TABELA)
		nTabela := 1
	Else
		nTabela := Val(SA1->A1_TABELA)
	EndIf
EndIf

If Empty(cCliente)
   cCliente := PadR( GetMv( "MV_CLIPAD"  ), Len( SA1->A1_PESSOA ) )
EndIf         

If !cCliente == cCliAnt .And. type("aNccItens") == "A"
 	// Ja declaradas como Private anteriormente
	nNccGerada := 0
	nNccUsada  := 0
	aNccItens  := {}
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VeIfica a existencia do cliente   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SA1->( dbSetOrder( 1 )) 
If !SA1->( MsSeek( cCliente ) )
	Help(2,"LJ010CLI","Codigo de cliente inválido","Efetuar o cadastro do cliente")
	lRet := .F. 
EndIf

RestArea( aArea ) 

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ LjSangria³Autor  ³ Thiago Cachello       ³ Data ³ 24/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transferencia entre caixas/bancos - Sangria.	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LjSangria()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA		                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjSangria(cAlias,nReg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Vari veis 											           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCxOrig		:= CriaVar("SLF","LF_COD")
Local cCxDest		:= CriaVar("SLF","LF_COD")
Local cBcoDest		:= CriaVar("SA6","A6_BANCO")
Local cAgenDest   := CriaVar("SA6","A6_AGENCIA")
Local cCtaDest		:= CriaVar("SA6","A6_CONTA")
Local cDocTran		:= CriaVar("SE5","E5_NUMCHEQ")
Local cHistorico  := CriaVar("SE5","E5_HISTORI")
Local cTipoTran   := "1" // dinheiro

Local nValorTran	:= 0
Local nOpcA			:= 0
Local nRadio      := 1 

Local aFormas     := LjGetForma() 	 
Local aCbTpTran 	:= {} 				

Local lEstorno		:= .F.
Local lCaixaGeral := ( GetMv("MV_INDCXGER")=="1" ) 

Local oDlg  
Local oBcoDest 
Local oRadio
Local oBmpTop   
Local oSayTop 
Local oGrp1
Local oFont 
Local oCxDest
Local oAgenDest
Local oCtaDest             

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Confere a configuracao do caixa, verificando se o mesmo     ³
//³ possui permissao para realizar a sangria.                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !LJProFile(3)                                 	
	MsgStop(OemToAnsi(STR0157) +" "+ AllTrim(cUsuario()) +" "+ OemToAnsi(STR0158))//Usuario "" sem permissao de realizar sangria
	return
ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as formas de pagamento no combobox                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AEval( aFormas, { |x| AAdd( aCbTpTran, x[2] ) } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A origem da sangria e sempre o caixa atual                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCxOrig := xNumCaixa()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa a descricao do caixa                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SLF->( dbSetOrder( 1 ) ) 

If SLF->( MsSeek( cCxOrig ) ) 
	cCxDesc := SLF->LF_NOME
EndIf 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se utiliza caixa central, o destino da Sangria eh sempre o caixa central ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCaixaGeral // indica uso do caixa geral
	If SA6->(DbSeek(Substr(GetMv("MV_CXLOJA"),1,3))) .and. SA6->(!eof())
		cCxDest	 	:= SA6->A6_BANCO		
		cBcoDest 	:= SA6->A6_BANCO		
		cAgenDest	:= SA6->A6_AGENCIA
		cCtaDest 	:= SA6->A6_CONTA
	EndIf
EndIf             

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre a Gaveta de Dinheiro  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGaveta
	AbreGaveta()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recebe dados a serem digitados                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ       

DEFINE FONT oFont NAME "Arial" BOLD SIZE 10,20   


oDlg := MSDIALOG():Create()
oDlg :cName 	:= "oDlg"
oDlg :cCaption	:= OemToAnsi(STR0086)+" / "+OemToAnsi(STR0088) // "Sangria / Entrada de Troco"
oDlg :nLeft 	:= 0
oDlg :nTop 		:= 0
oDlg :nWidth 	:= 352
oDlg :nHeight 	:= 462
oDlg :lShowHint := .F.
oDlg :lCentered := .F.

oBmpTop:= TBITMAP():Create(oDlg)
oBmpTop:cName 		:= "oBmpTop"
oBmpTop:cCaption	:= "oBmpTop"
oBmpTop:nLeft 		:= 10
oBmpTop:nTop 		:= 10
oBmpTop:nWidth 	:= 45
oBmpTop:nHeight 	:= 45
oBmpTop:lShowHint	:= .T.
oBmpTop:lReadOnly	:= .F.
oBmpTop:Align 		:= 0
oBmpTop:lVisibleControl := .T.
oBmpTop:cResName 	:= "SIMULACAO"
oBmpTop:lStretch 	:= .T.
oBmpTop:lAutoSize	:= .F.    

oSayTop:= TSAY():Create(oDlg)
oSayTop:cName 			:= "oSayTop"
oSayTop:cCaption 		:= OemToAnsi(STR0086) //"Sangria" 
oSayTop:nLeft 			:= 70
oSayTop:nTop 			:= 15
oSayTop:nWidth 			:= 200
oSayTop:nHeight 		:= 20
oSayTop:lShowHint 		:= .F.
oSayTop:lReadOnly 		:= .F.
oSayTop:Align 			:= 0
oSayTop:lVisibleControl	:= .T.
oSayTop:lWordWrap 		:= .F.                                            
oSayTop:lTransparent 	:= .F.
oSayTop:oFont 			:= oFont 
oSayTop:nClrText 		:= RGB( 160, 160, 160 )    

oGrp1:= TGROUP():Create(oDlg)
oGrp1:cName 	:= "oGrp3"
oGrp1:nLeft 	:= 68
oGrp1:nTop 		:= 40
oGrp1:nWidth 	:= 270
oGrp1:nHeight 	:= 5
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align		:= 0
oGrp1:lVisibleControl := .T.    


@ 35, 4 TO 067, 170 OF oDlg	PIXEL
@ 163,4 TO 196, 170 OF oDlg PIXEL

@  30,10 SAY STR0146 SIZE 42, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Tipo de destino"

@  40,10 Radio oRadio VAR nRadio ITEMS STR0147, STR0148 3D SIZE 60,13 OF oDlg PIXEL // "Banco","Caixa"

oRadio:bChange := { || LjChgTipo( nRadio, @oCxDest, @oBcoDest, @oAgenDest, @oCtaDest,; 
														@cCxDest , @cBcoDest, @cAgenDest, @cCtaDest,;
														@oSayCx  , @oSayBco , @oSayAgen , @oSayCta, Str(oCbx:nAt,1) ) } 


                                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Forma de pagamento e valor                                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ 77, 4 TO 110, 170 OF oDlg	PIXEL

@ 72, 10 SAY OemToAnsi(STR0038)	SIZE 41, 7 OF oDlg PIXEL COLOR CLR_HBLUE	//"Identificacao"
@ 84, 10 SAY OemToAnsi(STR0039)	SIZE 31, 7 OF oDlg PIXEL COLOR CLR_HBLUE	//"Tipo Movimento"
@ 84,103 SAY OemToAnsi(STR0041)	SIZE 17, 7 OF oDlg PIXEL COLOR CLR_HBLUE	//"Valor"

@ 92, 10 MSCOMBOBOX oCbx VAR cTipoTran Valid (!Empty(cTipoTran)) ITEMS aCbTpTran SIZE  85, 10 OF oDlg PIXEL

oCbx:bChange := { || LjSanChg( Str(oCbx:nAt,1), nRadio, @cCxDest, @cBcoDest, @cAgenDest, @cCtaDest,;
										@oCxDest, @oBcoDest, @oAgenDest, @oCtaDest ) }


@ 92,103 MSGET nValorTran			Picture FieldDic("E5_VALPAG",SD_FPICTURE,"SE5")	Valid POsitivo(nValorTran) SIZE  63, 10 OF oDlg PIXEL hasbutton

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caixa origem                                                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ 120,4 TO 153, 170 OF oDlg	PIXEL			
@ 115, 10 SAY OemToAnsi(STR0032)	SIZE 25, 7 OF oDlg PIXEL COLOR CLR_HBLUE	//"Origem"	
@ 127, 10 SAY OemToAnsi(STR0048)	SIZE 19, 7 OF oDlg PIXEL COLOR CLR_HBLUE	//"Caixa" 	
@ 127, 62 SAY FieldDic("LF_NOME",SD_FSIZE,"SLF")	SIZE 23, 7 OF oDlg PIXEL					//""

@ 135, 10 MSGET cCxOrig	Picture "@!" When .F. SIZE 10, 10 OF oDlg PIXEL hasbutton 
@ 135, 62 MSGET cCxDesc SIZE 70, 10  When .F. OF oDlg PIXEL hasbutton

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caixa destino                                                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  
@ 158, 10 SAY OemToAnsi(STR0037)	SIZE 25, 7 OF oDlg PIXEL COLOR CLR_HBLUE	//"Destino"

@ 170, 10 SAY oSayCx   PROMPT OemToAnsi(STR0048)	SIZE 19, 7 OF oDlg PIXEL               //"Caixa" 
@ 170, 10 SAY oSayBco  PROMPT OemToAnsi(STR0033)	SIZE 19, 7 OF oDlg PIXEL					//"Banco" 
@ 170, 50 SAY oSayAgen PROMPT OemToAnsi(STR0034)	SIZE 25, 7 OF oDlg PIXEL					//"Agencia"
@ 170, 83 SAY oSayCta  PROMPT OemToAnsi(STR0036)	SIZE 20, 7 OF oDlg PIXEL					//"Conta"
  
@ 178, 10 MSGET oCxDest    VAR cCxDest   F3 "SLF" Picture "@!" Valid Empty( cCxDest )  .Or. ExistCpo("SLF",cCxDest ) SIZE 10, 10 OF oDlg PIXEL hasbutton
@ 178, 10 MSGET oBcoDest   VAR cBcoDest  F3 "SA6" Picture "@!" Valid Empty( cBcoDest ) .Or. ExistCpo("SA6",cBcoDest ) SIZE 10, 10 OF oDlg PIXEL hasbutton

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se perder o foco para o radio button, zera o conteudo para impedir a validacao   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oCxDest:bLostFocus  := { |nHand| If( nHand == oRadio:hWnd, cCxDest  := CriaVar("SLF","LF_COD")  , ) } 
oBcoDest:bLostFocus := { |nHand| If( nHand == oRadio:hWnd, cBcoDest := CriaVar("SA6","A6_BANCO"), ) } 

@ 178, 50 MSGET oAgenDest  VAR cAgenDest	Picture "@!"	SIZE 20, 10 OF oDlg PIXEL hasbutton
@ 178, 83 MSGET oCtaDest   VAR cCtaDest	Picture "@!"	SIZE 45, 10 OF oDlg PIXEL hasbutton

/*         
If lCaixaGeral
	@  170, 10 SAY OemToAnsi(STR0048)	SIZE 19, 7 OF oDlg PIXEL COLOR CLR_HBLUE	//"Caixa" 	
	@  170, 62 SAY OemToAnsi(STR0033)	SIZE 23, 7 OF oDlg PIXEL					//"Banco"	
Else 	
	@  170, 10 SAY OemToAnsi(STR0033)	SIZE 23, 7 OF oDlg PIXEL					//"Banco"	
EndIf	

@  170, 87 SAY OemToAnsi(STR0034)	SIZE 27, 7 OF oDlg PIXEL					//"Agencia"
@  170,120 SAY OemToAnsi(STR0036)	SIZE 18, 7 OF oDlg PIXEL					//"Conta"	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se utiliza caixa central, faz a sangria para o caixa / banco central. Se nao, faz para um banco          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lCaixaGeral 
	@  177, 10 MSGET oCxDest   VAR cCxDest    F3 "SLF" Picture "@!" Valid AtuBanco(cCxDest,@cBcoDest,@cAgenDest,@cCtaDest).And.(Vazio(cCxDest).Or.ExistCpo("SLF",cCxDest)) SIZE 10, 10 When .F. OF oDlg PIXEL hasbutton
	@  177, 62 MSGET oBcoDest  VAR cBcoDest	Picture "@!"	SIZE 10, 10 When .F. OF oDlg PIXEL hasbutton
	@  177, 87 MSGET oAgenDest VAR cAgenDest	Picture "@!"	SIZE 20, 10 When .F. OF oDlg PIXEL hasbutton
	@  177,120 MSGET oCtaDest  VAR cCtaDest	Picture "@!"	SIZE 45, 10 When .F. OF oDlg PIXEL hasbutton
Else 		

	@  177, 10 MSGET oBcoDest VAR cBcoDest F3 "SA6" Picture "@!" Valid ExistCpo("SA6",cBcoDest) SIZE 10, 10 OF oDlg PIXEL hasbutton
	
	oBcoDest:bGotFocus := { || cAgenDest := CriaVar("SA6","A6_AGENCIA"), cCtaDest := CriaVar("SA6","A6_CONTA") }  
	
	@  177, 87 MSGET oAgenDest VAR cAgenDest	Picture "@!"	SIZE 20, 10 OF oDlg PIXEL hasbutton
	@  177,120 MSGET oCtaDest  VAR cCtaDest	Picture "@!"	SIZE 45, 10 OF oDlg PIXEL hasbutton
EndIf 
*/
              
DEFINE SBUTTON FROM 201, 102 TYPE 1 ENABLE ACTION If(LjVldBanco(nRadio,cCxDest,cBcoDest,cAgenDest,cCtaDest,Str(oCbx:nAt,1)) .And. ;
				LjVlSangr( nRadio, cCxOrig, cCxDest ),(cTipoTran := Str( oCbx:nAt, 1 ),nOpca:=1,oDLg:End()),) OF oDlg
DEFINE SBUTTON FROM 201, 135 TYPE 2 ENABLE ACTION (nOpca:=0,oDlg:End()) OF oDlg
                       
Eval( oRadio:bChange ) 

ACTIVATE MSDIALOG oDlg CENTERED

Begin Transaction                                          
   
	If nOpca == 1
		If Aviso( "Atencao !", "Confirma a efetivacao da Sangria do caixa ?", { "Sim", "Nao" }, 2 ) == 1 
			cHistorico := STR0089 + " " + xNumCaixa() //"Sangria do Caixa"
			LjTransfer( cCxOrig, NIL,NIL,NIL, cCxDest, cBcoDest,cAgenDest,cCtaDest,cTipoTran,nValorTran,cHistorico,"2")		 
		EndIf 		 	                                                                                                   
		
	EndIf 	
		
End Transaction
	
Return               


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ LjSanChg ³Autor  ³ Sergio Silveira       ³ Data ³15/10/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao disparada quando da alteracao da forma de pagamento ³±±
±±³          ³ da Sangria                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LjSangria()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA		                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjSanChg( cTipoTran, nRadio, cCxDest, cBcoDest, cAgenDest, cCtaDest,;
										oCxDest, oBcoDest, oAgenDest, oCtaDest )
										
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao for dinheiro, limpa os conteudos                                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipoTran == "1" 
   
	If nRadio == 1 
		oBcoDest:Enable() 		
		oAgenDest:Enable() 
		oCtaDest:Enable() 
	Else		         
		oCxDest:Enable() 
   EndIf

Else 
     
	If nRadio == 1 
		cBcoDest    := CriaVar("SA6","A6_BANCO")
		cAgenDest   := CriaVar("SA6","A6_AGENCIA")
		cCtaDest    := CriaVar("SA6","A6_CONTA")
	
		oAgenDest:Disable() 
		oCtaDest:Disable() 
		oBcoDest:Disable() 			
	Else	
		cCxDest := CriaVar("SLF","LF_COD")
		oCxDest:Disable() 
	EndIf 
	
Endif 

Return( .T. ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjEntTroco³Autor  ³ Thiago Cachello       ³ Data ³ 24/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transferencia entre caixas/bancos - Entrada de Troco. 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LjEntTroco()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA		                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjEntTroco(cAlias,nReg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Vari veis 											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCxOrig		:= CriaVar("SLF","LF_COD")
Local cCxDest		:= CriaVar("SLF","LF_COD")
Local cBcoOrig		:= CriaVar("SA6","A6_BANCO")
Local cAgenOrig	:= CriaVar("SA6","A6_AGENCIA")
Local cCtaOrig		:= CriaVar("SA6","A6_CONTA")
Local cDocTran		:= CriaVar("SE5","E5_NUMCHEQ")
Local cHistorico	:= CriaVar("SL5","L5_HISTORI")
Local cMoedaTx 
Local cTipoTran   := "1" // dinheiro
Local nA
Local nValorTran	:=0
Local nOpcA			:=0
Local oDlg
Local oBcoOrig  
Local oRadio   
Local aCbTpTran	:= {STR0091}

Local lEstorno		:= .F.            
Local lCaixaGeral := ( GetMv("MV_INDCXGER")=="1" ) 

Local nRadio      := 1 // Entrada de Troco
Private nTotal		:= 0

dbSelectArea("SA6")


nValorTran	:= 0
nOpcA 		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Confere a configuracao do caixa, verificando se o mesmo     ³
//³ possui permissao para realizar a entrada de troco           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !LJProFile(3)                                 	
	MsgStop(OemToAnsi(STR0157) +" "+ AllTrim(cUsuario()) +" "+ OemToAnsi(STR0159))//Usuario sem permissao de realizar entrada de troco
	return
ENDIF
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O destino da entrada de troco eh sempre o banco do caixa atual    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCxDest 	:= xNumCaixa()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa a descricao do caixa                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SLF->( dbSetOrder( 1 ) ) 

If SLF->( MsSeek( cCxDest ) ) 
	cCxDesc := SLF->LF_NOME
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se utiliza caixa central, a origem da entrada de troco eh sempre o caixa central ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetMv("MV_INDCXGER")=="1" // indica uso do caixa geral
	If SA6->(DbSeek(Substr(GetMv("MV_CXLOJA"),1,3))) .and. SA6->(!eof())
		cCxOrig	 	:= SA6->A6_BANCO		
		cBcoOrig 	:= SA6->A6_BANCO		
		cAgenOrig	:= SA6->A6_AGENCIA
		cCtaOrig 	:= SA6->A6_CONTA
	EndIf
EndIf
                

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre a Gaveta de Dinheiro  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGaveta
	AbreGaveta()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recebe dados a serem digitados 								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DEFINE FONT oFont NAME "Arial" BOLD SIZE 10,20   

oDlg := MSDIALOG():Create()
oDlg :cName 	:= "oDlg"
oDlg :cCaption	:= OemToAnsi(STR0086)+" / "+OemToAnsi(STR0088) // "Sangria / Entrada de Troco"
oDlg :nLeft 	:= 0
oDlg :nTop 		:= 0
oDlg :nWidth 	:= 352
oDlg :nHeight 	:= 462
oDlg :lShowHint := .F.
oDlg :lCentered := .F.

oBmpTop:= TBITMAP():Create(oDlg)
oBmpTop:cName 		:= "oBmpTop"
oBmpTop:cCaption	:= "oBmpTop"
oBmpTop:nLeft 		:= 10
oBmpTop:nTop 		:= 10
oBmpTop:nWidth 		:= 45
oBmpTop:nHeight 	:= 45
oBmpTop:lShowHint 	:= .T.
oBmpTop:lReadOnly 	:= .F.
oBmpTop:Align 		:= 0
oBmpTop:lVisibleControl := .T.
oBmpTop:cResName 	:= "SIMULACAO"
oBmpTop:lStretch 	:= .T.
oBmpTop:lAutoSize 	:= .F.    

oSayTop:= TSAY():Create(oDlg)
oSayTop:cName 			:= "oSayTop"
oSayTop:cCaption 		:= OemToAnsi(STR0088) // "Entrada de Troco"
oSayTop:nLeft 			:= 70
oSayTop:nTop 			:= 15
oSayTop:nWidth 			:= 200
oSayTop:nHeight 		:= 20
oSayTop:lShowHint 		:= .F.
oSayTop:lReadOnly 		:= .F.
oSayTop:Align 			:= 0
oSayTop:lVisibleControl	:= .T.
oSayTop:lWordWrap 		:= .F.                                            
oSayTop:lTransparent 	:= .F.
oSayTop:oFont 			:= oFont 
oSayTop:nClrText 		:= RGB( 160, 160, 160 )    

oGrp1:= TGROUP():Create(oDlg)
oGrp1:cName 	:= "oGrp3"
oGrp1:nLeft 	:= 68
oGrp1:nTop 		:= 40
oGrp1:nWidth 	:= 270
oGrp1:nHeight 	:= 5
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align		:= 0
oGrp1:lVisibleControl := .T.    
                                 
@ 35, 4 TO 067, 170 OF oDlg	PIXEL
@ 77, 4 TO 110, 170 OF oDlg	PIXEL
@ 120,4 TO 153, 170 OF oDlg	PIXEL
@ 163,4 TO 196, 170 OF oDlg PIXEL

@  30,10 SAY STR0149	SIZE 42, 7 OF oDlg PIXEL COLOR CLR_HBLUE //"Tipo de origem"

@  40,10 Radio oRadio VAR nRadio ITEMS STR0147, STR0148 3D SIZE 60,13 OF oDlg PIXEL  // "Banco","Caixa"

oRadio:bChange := { || LjChgTipo( nRadio, @oCxOrig, @oBcoOrig, @oAgenOrig, @oCtaOrig,; 
														@cCxOrig , @cBcoOrig, @cAgenOrig, @cCtaOrig,;
														@oSayCx  , @oSayBco , @oSayAgen , @oSayCta ) } 
														 
@  72, 10 SAY OemToAnsi(STR0032)	SIZE 25, 7 OF oDlg PIXEL COLOR CLR_HBLUE	//"Origem"	
       
/*
If lCaixaGeral 
	@  84, 10 SAY OemToAnsi(STR0048)	SIZE 19, 7 OF oDlg PIXEL COLOR CLR_HBLUE	//"Caixa" 
	@  84, 62 SAY OemToAnsi(STR0033)	SIZE 19, 7 OF oDlg PIXEL					//"Banco" 
Else
	@  84, 10 SAY OemToAnsi(STR0033)	SIZE 19, 7 OF oDlg PIXEL					//"Banco" 
EndIf 
*/		

@  84, 10 SAY oSayCx   PROMPT OemToAnsi(STR0048)	SIZE 19, 7 OF oDlg PIXEL               //"Caixa" 
@  84, 10 SAY oSayBco  PROMPT OemToAnsi(STR0033)	SIZE 19, 7 OF oDlg PIXEL					//"Banco" 
@  84, 50 SAY oSayAgen PROMPT OemToAnsi(STR0034)	SIZE 25, 7 OF oDlg PIXEL					//"Agencia"
@  84, 83 SAY oSayCta  PROMPT OemToAnsi(STR0036)	SIZE 20, 7 OF oDlg PIXEL					//"Conta"
  

@  92, 10 MSGET oCxOrig    VAR cCxOrig   F3 "SLF" Picture "@!" Valid Empty( cCxOrig )  .Or. ExistCpo("SLF",cCxOrig  ) SIZE 10, 10 OF oDlg PIXEL hasbutton
@  92, 10 MSGET oBcoOrig   VAR cBcoOrig  F3 "SA6" Picture "@!" Valid Empty( cBcoOrig ) .Or. ExistCpo("SA6",cBcoOrig ) SIZE 10, 10 OF oDlg PIXEL hasbutton

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se perder o foco para o radio button, zera o conteudo para impedir a validacao   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oCxOrig:bLostFocus  := { |nHand| If( nHand == oRadio:hWnd, cCxOrig  := CriaVar("SLF","LF_COD")  , ) } 
oBcoOrig:bLostFocus := { |nHand| If( nHand == oRadio:hWnd, cBcoOrig := CriaVar("SA6","A6_BANCO"), ) } 

@  92, 50 MSGET oAgenOrig  VAR cAgenOrig	Picture "@!"	SIZE 20, 10 OF oDlg PIXEL hasbutton
@  92, 83 MSGET oCtaOrig   VAR cCtaOrig	Picture "@!"	SIZE 45, 10 OF oDlg PIXEL hasbutton

@ 115, 10 SAY OemToAnsi(STR0037)	SIZE 25, 7 OF oDlg PIXEL COLOR CLR_HBLUE	//"Destino"
@ 127, 10 SAY OemToAnsi(STR0048)	SIZE 19, 7 OF oDlg PIXEL COLOR CLR_HBLUE	//"Caixa" 	
@ 127, 62 SAY FieldDic("LF_NOME",SD_FSIZE,"SLF")	SIZE 23, 7 OF oDlg PIXEL	//"NOME"

@ 135, 10 MSGET cCxDest	Picture "@!" When .F. SIZE 10, 10 OF oDlg PIXEL hasbutton 
@ 135, 62 MSGET cCxDesc SIZE 70, 10  When .F. OF oDlg PIXEL hasbutton

@ 158, 10 SAY OemToAnsi(STR0038)	SIZE 41, 7 OF oDlg PIXEL COLOR CLR_HBLUE	//"Identificacao"
@ 170, 10 SAY OemToAnsi(STR0039)	SIZE 31, 7 OF oDlg PIXEL COLOR CLR_HBLUE	//"Tipo Movimento"
@ 170,103 SAY OemToAnsi(STR0041)	SIZE 17, 7 OF oDlg PIXEL COLOR CLR_HBLUE	//"Valor"

@ 178, 10 MSCOMBOBOX oCbx VAR cTipoTran Valid (!Empty(cTipoTran)) ITEMS aCbTpTran SIZE  85, 10 OF oDlg PIXEL
@ 178,103 MSGET nValorTran	Picture FieldDic("E5_VALPAG",SD_FPICTURE,"SE5")	Valid POsitivo(nValorTran) SIZE  63, 10 OF oDlg PIXEL hasbutton
			
DEFINE SBUTTON FROM 201, 102 TYPE 1 ENABLE ACTION If( LjVldBanco(nRadio,cCxOrig,cBcoOrig,cAgenOrig,cCtaOrig) .And. ;
			LjVlEntTrc( nRadio, cCxOrig, cCxDest ),(nOpca:=1,oDLg:End()),) OF oDlg
			
DEFINE SBUTTON FROM 201, 135 TYPE 2 ENABLE ACTION (nOpca:=0,oDlg:End()) OF oDlg                                                                  

Eval( oRadio:bChange ) 

ACTIVATE MSDIALOG oDlg CENTERED 

Begin Transaction

	If nOpca == 1 
		cHistorico := STR0090+" "+xNumCaixa() // "Troco para o Caixa"
		LjTransfer( cCxOrig,cBcoOrig,cAgenOrig,cCtaOrig,cCxDest, NIL, NIL, NIL, cTipoTran,nValorTran,cHistorico,"1")
	EndIf 
	
End Transaction
	
Return                                                    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjVlEntTrc³Autor  ³ Sergio Silveira       ³ Data ³ 15/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a entrada de troco no caixa                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³LjVlEntTrc                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA		                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjVlEntTrc( nRadio, cCxOrig, cCxDest )

LOCAL lRet := .T. 

If nRadio == 2

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o caixa de origem e o mesmo de destino                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCxOrig == cCxDest 
		Help( "2", "CXIGUAL", STR0150 ) //"Operacao invalida. O caixa de origem deve ser diferente do destino !"
		lRet := .F. 
	EndIf 				
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o caixa de origem esta aberto                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. !LjCxAberto(.F.,cCxOrig)
		Help( "2", "CXFECHADO", STR0151 )  // "Operacao invalida. O caixa de origem nao esta aberto !"
		lRet := .F. 
	EndIf 				

EndIf 

Return( lRet )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjVlSangr ³Autor  ³ Sergio Silveira       ³ Data ³ 15/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a Sangria                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³LjVlSangr                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA		                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjVlSangr( nRadio, cCxOrig, cCxDest )

LOCAL lRet := .T. 

If nRadio == 2

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o caixa de origem e o mesmo de destino                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCxOrig == cCxDest 
		Help( "2", "CXIGUAL", STR0152 ) // "Operacao invalida. O caixa de origem deve ser diferente do destino !"
		lRet := .F. 
	EndIf 				
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o caixa de destino esta aberto                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. !LjCxAberto(.F.,cCxDest)
		Help( "2", "CXFECHADO", STR0153 ) //"Operacao invalida. O caixa de destino nao esta aberto !"    
		lRet := .F. 
	EndIf 				

EndIf 

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjChgTipo ³Autor  ³ Sergio Silvira        ³ Data ³ 24/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tratamento para alternar entre as entidades caixa e banco  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LjChgTipo()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA		                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjChgTipo( nRadio, oCxOrig, oBcoOrig, oAgenOrig, oCtaOrig,cCxOrig, cBcoOrig, cAgenOrig, cCtaOrig,;
				oSayCx, oSayBco , oSayAgen , oSayCta, cTipoTran )
				
				
DEFAULT cTipoTran := "1" 				 
														
If nRadio == 1 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Origem banco   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cCxOrig := CriaVar("SLF","LF_COD")
	oCxOrig:Refresh() 
	oCxOrig:Hide()  
	oSayCx:Hide() 
	
	oBcoOrig:Show()
	oAgenOrig:Show()	
	oCtaOrig:Show()										  
	
	oSayBco:Show() 
	oSayAgen:Show() 
	oSayCta:Show()  
	
	If cTipoTran <> "1" 
		oBcoOrig:Disable()
		oAgenOrig:Disable() 
		oCtaOrig:Disable() 
	Else		
		oBcoOrig:Enable()
		oAgenOrig:Enable()
		oCtaOrig:Enable()
	EndIf
	
Else 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Origem caixa   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cBcoOrig  := CriaVar("SA6","A6_BANCO")
	cAgenOrig := CriaVar("SA6","A6_AGENCIA")
	cCtaOrig  := CriaVar("SA6","A6_CONTA")
	
	oBcoOrig:Refresh() 
	oAgenOrig:Refresh() 
	oCtaOrig:Refresh() 		

	oBcoOrig:Hide()
	oAgenOrig:Hide()	
	oCtaOrig:Hide()

	oSayBco:Hide() 
	oSayAgen:Hide() 
	oSayCta:Hide() 					
	
	oCxOrig:Show()
	oSayCx:Show() 	
	
	If cTipoTran <> "1" 
		oCxOrig:Disable() 
	Else	
		oCxOrig:Enable() 		
	EndIf
	
EndIf 

Return( .t. ) 														

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjVldBanco³Autor  ³ Sergio Silveira       ³ Data ³ 24/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida o caixa ou o banco / agencia / conta digitados       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LjVldBanco()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA		                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjVldBanco(nRadio,cCaixa,cBanco,cAgencia,cConta,cTipoTran)

LOCAL lRet := .T.  

DEFAULT cTipoTran := "1"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ So valida o caixa ou banco quando for forma de pagamento dinheiro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cTipoTran == "1"
                              
	If nRadio == 1 
		SA6->( dbSetOrder( 1 ) ) 
		If !SA6->( MsSeek( cBanco + cAgencia + cConta ) ) 
			Help( "2", "BCOINVAL", "O banco / agencia / conta informado e invalido !" )
			lRet := .F.  	
		EndIf
	Else
		SLF->( dbSetOrder( 1 ) ) 
		If !SLF->( MsSeek( cCaixa ) ) 
			Help( "2", "CXINVAL", "O caixa informado e invalido !" )
			lRet := .F.  	
		EndIf
	EndIf 	

Endif
		
Return( lRet )                

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ValidTran³ Autor ³ J£lio Wittwer         ³ Data ³08.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida‡„o do banco / agencia / conta de destino na transf. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ValidTran(cTipo, @Banco, @agencia, @conta , @benef)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA100																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValidTran(cTip,cBco,cAge,cCta,nValTran,cBcoOrig,cAgenOrig,cCtaOrig)

Local lRet := .T.
Local nMoedaDes := 0
Local nMoedaOri := 0

If Empty(cTip) .or. nValTran <= 0
	lRet := .F.
Endif

//Verifica se Conta Origem = Conta Destino
If cBcoOrig+cAgenOrig+cCtaOrig == cBco+cAge+cCta
	Help(2,"BCO_TRF", STR0134 ) // Verifique o banco origem e o destino. As contas devem ser diferentes.
	lRet := .F.
Endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apenas deve obrigar a digita‡„o do destino da opera‡„o ³
//³ quando for movimenta‡„o em dinheiro                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If alltrim(cTip) $ "R$/DOC/TB"
		lRet := CarregaSa6(@cBco,@cAge,@cCta,.T.,.T.,.T.,,.T.)
	Else
		IF !Empty(cBco + cAge + cCta)
			lRet := CarregaSa6(@cBco,@cAge,@cCta,.T.,.T.,.T.,,.T.)
		Else 
			lRet := .F.
		Endif
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obrigar a digita‡Æo do nro do documento de transferenc.³
//³ quando for movimenta‡„o via Doc, Cheque ou Cheque TB   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
If alltrim(cTip) $ "DOC/TB/CH" .And. lRet
	lRet := !Empty(cDoc)
	If !lRet
		Help(" ",1,"NRODOC",,STR0046,1,0)	//"Numero de documento invalido"
	Endif
Endif
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se as taxas das moedas usadas estao cadastradas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .and. cPaisLoc <> "BRA"
	nMoedaOri := MoedaBco(cBcoOrig,cAgenOrig,cCtaOrig)
	nMoedaDes := MoedaBco(cBco,cAge,cCta)
	If (Len(aTxMoedas) < nMoedaOri .Or. (nMoedaOri > 1 .And. aTxMoedas[nMoedaOri,2] == 0)) .Or.;
		(Len(aTxMoedas) < nMoedaDes .Or. (nMoedaDes > 1 .And. aTxMoedas[nMoedaDes,2] == 0)) 
		lRet := .F. 			
		Help(" ",1,'NoMoneda')
	Endif
Endif	
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ ArrayTP8 ³ Autor ³ Rogerio F. Guimaraes  ³ Data ³ 31.10.97  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para trazer array com os itens da cond pagto tipo 9  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpA1 := ArrayTP8(ExpN1)									  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array contEndo os dias e percentuais de cada parcel ³±±
±±³			 ³ ExpN1 = E4_COND														   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico 																   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL. 						   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³	MOTIVO DA ALTERACAO						   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Rogerio F.G. ³24/11/97³B.HUR ³Alt Cond Pagto Tipo 8 - validacao		   ³±±
±±³ Rogerio/Edson³09/12/97³12551 ³Alt Validacao para o Percent. Digitado   ³±±
±±³ Edson  M.	  ³25/02/98³XXXXX ³Acerto da validacao da cond. Tipo 8.	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION ArrayTP8(cCond)
Local cString,cPercent,cDias
Local nPos1:=nPos2:=nx:=0
Local aTp8:={},aDias:={},aPercent:={},i:=0
Local nPerc:=0

cString:=cCond
nPos1:=Rat("[",cString)
nPos2:=Rat("]",cString)

cPercent := Substr(cString,nPos1+1,nPos2-(nPos1+1))
cString:=Stuff(cString,nPos1-1,(nPos2+1)-(nPos1-1),"")

nPos1:=Rat("[",cString)
nPos2:=Rat("]",cString)
cDias := Substr(cString,nPos1+1,nPos2-(nPos1+1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VeIfica nro de parcelas e percentuais ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While Len(cDias) > 0
	AAdd(aDias,Val(Parse(@cDias)))			// Adiciona os dias para pagamento
End

While Len(cPercent) > 0
	AAdd(aPercent,Val(Parse(@cPercent)))	// Adiciona os percentuais de pagamento
	If aPercent[Len(aPercent)] == 0
		Return aTp8 := {}
	EndIf
End

If Len(aDias) == 0 .Or. Len(aPercent) == 0
	Return aTp8:={}
EndIf

If Len(aDias) != Len(aPercent)					// VerIfica discrepancia
	Return aTP8:={}
EndIf

For i := 1 to Len(aDias)
	AAdd(aTp8,{aDias[i],aPercent[i]})			// Atualiza Retorno, acumula percentuais
	nPerc += aTp8[i][2]
Next

If nPerc < 100 .Or. nPerc > 100
	aTp8 := {}
EndIf
Return aTp8


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CalcCond  ³ Autor ³ Fernando Godoy        ³ Data ³ 20/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a condicao de Pagto quanto a desconto e acrescimo ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CalcCond                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function CalcCond( cItemCond,nTotal,nTmpJuros,nDescTotal,nDesPerTot,;
					oDescTotal, oDesPerTot,oTotal, nVlrTot, cOrigem)

//Localizacoes
Static nDescTotBkp
Static nDescPerBkp 
Static nTotPerDBkp
Static lDescFin   

Local aArea      := GetArea()
Local aPgtosAnt  := aPgtos   
Local aParc      := {}    

Local bLine      := { || .T. } 

Local cForma1    := "" 
Local cForma2    := "" 
Local cForma     := GetMv("MV_FORMPAD") // Forma de pagamento padrao 

Local lEntFin    := GetMv("MV_ENTFIN")
Local lRet       := .T. 

Local nI         := 0 
Local nSoma      := 0
Local nTxDescon  := 0
Local nTotVenc   := 0
Local nFinanc    := 0
Local nPosTipo	  := 0
Local nDif       := 0

nEntrada   	:= 0
nTxJuros 	:= 0        

SE6->( dbSetOrder(1) )
SE6->( MsSeek( cItemCond ) ) 
                                                                
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a forma esta preenchida, e nao e dinheiro ou cheque		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !Empty(SE6->E6_CODFORM) .and. !(IsMoney(SE6->E6_CODFORM) .Or. LjIsForma( SE6->E6_CODFORM, "CHEQ" ) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe administradora para a forma definida na condicao de pagamento selecionada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SA1->( dbSetOrder( 7 ) ) 
	If SA1->( MsSeek( "4"+SE6->E6_CODFORM ) ) 
		cForma1 := SE6->E6_CODFORM
		cForma2 := SE6->E6_CODFORM
	Else	
		cForma1 := cForma
		cForma2 := If(IsMoney(cForma), LjCodForma( "CHEQ" ), cForma )
	EndIf
	
Else
	cForma1 := If(Empty(SE6->E6_CODFORM),cForma,AllTrim(SE6->E6_CODFORM))
	If nMoedaCor > 1 .And. IsMoney(cForma1)
	   cForma1  := GetMv("MV_SIMB"+Str(nMoedaCor,1))
	EndIf
	
	If Empty(SE6->E6_CODFORM)
		cForma2 := If(IsMoney(cForma),LjCodForma( "CHEQ" ),cForma)
	Else
		cForma2 := If(IsMoney(SE6->E6_CODFORM),LjCodForma( "CHEQ" ),AllTrim(SE6->E6_CODFORM))
	EndIf
EndIf

If cPaisLoc == "BRA"
	aParc := Condicao( nVlrTot-nDescTotal-nDesconto-npValISS, cItemCond,,, nacRetICMS )
Else              
	If (lDescFin <> Nil) .And. lDescFin
		If 	(nDescPerBkp <> Nil) .And. (nDescTotBkp <> Nil)
			nDesPerTot := nDescPerBkp
			nDescTotal := nDescTotBkp
			nTotalPerD := nTotPerDBkp
		EndIf
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quando utilizar Roteiro de C lculo acrescentar o Array de impostos	³
	//³ para a chamada fun‡„o Condicao													³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCalcImpV == "S"
		aParc := Condicao( nTotal, cItemCond,0.00,,0.00,aImpVarDup )
	Else
		aParc := Condicao( nTotal, cItemCond )
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe acrescimo ou desconto na condicao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( SE6->E6_ACRSFIN )
	nTxJuros        := SE6->E6_ACRSFIN
ElseIf !Empty( SE6->E6_DESCFIN )
	nTxDescon       := SE6->E6_DESCFIN
EndIf

nTmpJuros := nTxJuros
nParcelas := Len(aParc)

If nTxJuros > 0 .or. nTxDescon > 0
	nTotal := ( nVlrTot - npValISS )
	aParc  := MontParcelas(aParc,Iif(nEntrada>0,.T.,.F.),@nTotal,@nEntrada,@nFinanc,nTxDescon,nParcelas,0,,nDescTotal,( nVlrTot - npValISS ),nDesPerTot)
EndIF

nTotal := 0
aEval( aParc, { |x| nTotal += x[2] } )

If NoRound(nTotal, 2) <> NoRound(( nVlrTot - npValISS - nDescTotal ), 2)

	nDif                  := ( nTotal - ( nVlrTot - npValISS - nDescTotal ) )
	aParc[Len(aParc)][02] -= nDif
	nTotal -= nDif

EndIf

aPgtos	 := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida o numero de parcelas								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Empty( nParcelas ) 
	HELP(2,"CONDICAO","Não existem parcelas cadastradas")
	lRet := .F.
Else 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega o Array PRIVATE aParcelas com as parcelas a pagar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "BRA"
		nEntrada  	:= 0
		nDinheiro 	:= 0
		nSoma 	 	:= 0
		nTotalAcrs	:= 0 
		nTotalDesc  := 0
	EndIf
	
	For nI := 1 to Len(aParc)
		If (aParc[nI][1] == dDataBase)
			nEntrada += aParc[nI][2]
			
			//Se a entrada n„o for "financiado" pela administradora for paga a vista, coloca-se
			//o símbolo da moeda1 na parcela
			If !lEntFin .and. cForma1 == "FI"
				cForma1:= GetMV("MV_SIMB1")
			EndIf
		Else
			nEntrada:= 0
		EndIf
		
		Aadd( aPgtos, {aParc[nI][1], Round(aParc[nI][2],2), if(dDataBase==aParc[nI][1],cForma1,cForma2), "", "", "","","","",.F.,nMoedaCor,""})
		iiF(cPaisLoc <> "BRA",Aadd(aPgtos[nI],dDataBase),Nil)
		//conservando a data e a adm. pgto. como no DESCONTO por exemplo
		If cOrigem == "DESCONTO"
			aPgtos[nI][1] := aPgtosAnt[nI][1]
			aPgtos[nI][3] := aPgtosAnt[nI][3]
			aPgtos[nI][4] := aPgtosAnt[nI][4]
		EndIf
		nSoma      += aPgtos[Len(aPgtos)][2]
		nTotalAcrs += aPgtos[Len(aPgtos)][2]
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona sempre a primeira Adm cadastrada para esta forma de pagamento como default ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SA1->( dbSetOrder( 7 ) ) 
		If SA1->( dbSeek( "4"+aPgtos[nI,3] ) )
			aPgtos[nI,4] := SA1->A1_PESSOA 
		Endif
		
	Next nI
	
	//-- O modo anterior estava impossibilitando o desconto no total da nota, o valor sempre ficava cheio,
	//-- foi colocado a rotina anterior a alteração e feito a adequação nas divisões das parcelas mais acima.
	If nTxJuros = 0 .And. Str(nTotal,15,2) <> Str(nSoma,15,2)
		aPgtos[Len(aPgtos)][2] -= nSoma - (nTotal)
		nTotalAcrs -= nSoma - (nTotal)
	EndIf
	
	nTotalAcrs := Round(nTotalAcrs - nTotal,nDecimais)
	If !Empty(SE6->E6_DESCFIN) .And. Type("nTotalDesc") == "N"
		nTotalDesc := nTotalDesc - nTotal
	EndIf
	
	If cPaisLoc <> "BRA"
	   If nDecimais == 0
		  For ni:=1 to Len(aPgtos)-1
			 aPgtos[ni][2] := Round(aPgtos[ni][2],nDecimais)
			 nTotVenc      += aPgtos[ni][2]
		  Next ni
		  aPgtos[nParcelas][2] := Round(nTotal - nTotVenc,nDecimais)
	   ElseIf nTxDescon > 0
		  //Determina que ocorreu um desconto financeiro...
		  lDescFin    := .T.
		  nDescPerBkp := nDesPerTot
		  nDescTotBkp := nDescTotal 
		  nTotPerDBkp := If(Type("nTotalPerD")=="N",nTotalPerD,0)
		
		  //Soma o percentual de desconto financeiro ao percentual de desconto
		  //no total da venda...
		  nDesPerTot += nTxDescon
		
		  //Valoriza a variavel nTotalPerD para que o campo L1_DESCNF seja
		  //gravado corretamente...
		  If Type("nTotalPerD")=="N"	
			 nTotalPerD += nTxDescon
		  EndIf
	
		  //Soma o desconto financeiro ao desconto no total da venda...	
		  nDescTotal += aDadosJur[9]
	   ElseIf nTxDescon == 0
		  lDescFin := .F.
	   EndIf	
	Endif
	
	If oTotal != nil
		oTotal:Refresh()
	Endif
	
	IF oDescTotal != nil
		oDescTotal:Refresh()
	Endif
	
	IF oDesPerTot != nil
		oDesPerTot:Refresh()
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Guarda o bline original, da o SetArray e depois retorna   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	bLine := oPgtos:bLine
	oPgtos:SetArray( aPgtos )
	oPgtos:bLine := bLine 
	
	oPgtos:Refresh()
	
EndIf	
	
RestArea( aArea )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o	 |LJAnalisaLegºAutor  ³Adrianne Furtado    º Data ³  15/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Retorna se ha uma exigencia Legal da Secretaria da Fazenda   º±±
±±º          ³ do Estado                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function LJAnalisaLeg(nItem, cEstCob)
Local aRet := {.F., ,{}, , }
Local cHelp             
Local lExistExig := .F.    
Local cEstados           
Local aRegra := {}
Local cDescRegra
Default cEstCob := "F"

If cPaisLoc == "BRA"
	// 1 - trava cadastro de estacoes - alguns Estados não permitem que seja alterada a impressora fiscal
	If nItem == 1                    
		If cEstCob $ "AL|AM|ES|MA|MG|SC"			   		
			lExistExig:=.T.
			cEstados  :="AL|AM|ES|MA|MG|SC"
			aRegra	  := {'ES - Decreto 1.090-R/2002 - Art.657, Inciso XVI A e B', ;
						  'MA - Decreto 19.140/2002 - Art.88, Inciso XVI A e B', ;
						  'MG - Port.3492/2002 - Art.115, Inciso XVI A e B', ;
						  'SC - Regulamento ICMS - Art.94, Inciso XVI A e B', ;
						  'Convenio ICMS 85/01 - Clausula octogesima sexta,  Inciso XVI A e B' }
						// Descricao conforme Convênio 85/01
			cDescRegra:= '- Não possuir "menus" de configuração que possibilitem a desativação do ECF'+Chr(10)+;
						 '- Não possuir tela de acesso ao usuário que possibilite configurar o ECF a ser utilizado, exceto quanto a porta de comunicação'
			cHelp     := 'Uma vez configurada a Estação não é permitido alterar os dados de Impressora Fiscal.'
		End                          
	// 2 - nao aceita produto sem preco	
	ElseIf nItem == 2
		If cEstCob $ "AM|ES|MA|MG|SC|SP"
			lExistExig:=.T.       
			cEstados  :="AM|ES|MA|MG|SC|SP"
			aRegra	  := {'ES - Decreto 1.090-R/2002 - Art.657, Inciso V', ;
						  'MA - Decreto 19.140/2002 - Art.88, Inciso V', ;
						  'MG - Port.3492/2002 - Art.115, Inciso VI', ;
						  'SC - Regulamento ICMS - Art.94, Inciso V', ;
						  'Convenio ICMS 85/01 - Clausula octogesima sexta,  Inciso V' }
						// Descricao conforme Convênio 85/01
			cDescRegra:= '- Não aceitar valor negativo ou nulo nos campos:'+Chr(10)+;
						 'a) valor unitário da mercadoria ou do serviço;'
			cHelp     := 'Cadastre um preco para o produto.'
		End                          
	// 3 - faz verificacao de data/hora
	ElseIf nItem == 3
		If cEstCob $ "AM|ES|MA|MG|SC|SP"
			lExistExig:=.T.   
			cEstados  :="AM|ES|MA|MG|SC|SP"
			aRegra	  := {'ES - Decreto 1.090-R/2002 - Art.657, Inciso XI', ;
						  'MA - Decreto 19.140/2002 - Art.88, Inciso XI', ;
						  'MG - Port.3492/2002 - Art.115, Inciso XIII', ;
						  'SC - Regulamento ICMS - Art.94, Inciso XI', ;
						  'Convenio ICMS 85/01 - Clausula octogesima sexta,  Inciso XI' }
						// Descricao conforme Convênio 85/01
			cDescRegra:= 'Manter a data e a hora do computador e do registro da movimentação sincronizada com a data e a hora ' +;
						 'do ECF, admitida tolerância de 15 minutos para a hora, devendo impossibilitar registro de operações ' +;
						 'no ECF até o ajuste'
			cHelp     := 'A diferenca entre a hora do computador e do ECF não pode ultrapassar 15 minutos.'
		End                          
	// 4 - o pagamento deve ser concomitante	
	ElseIf nItem == 4
		If cEstCob $ "AM"
			lExistExig:=.T.   
			cEstados  :="AM"				
			aRegra	  := '' // nao temos essa documentacao
			cDescRegra:= 'o pagamento deve ser concomitante	'
			cHelp     := ''
		End                          
	// 5 - Bloqueia alteracao de preco do produto (tabela de precos)	
	ElseIf nItem == 5
		If cEstCob $ "AM|MG|SP"
			lExistExig:=.T. 
			cEstados  :="AM|MG|SP"				
			aRegra	  := {'MG - Port.3492/2002 - Art.115, Parágrafo 3º - Item 2'}
		  // qdo for alterado o preco do produto, o sistema deve lancar um comando de desconto ou acrescimo, conforme o caso.
			cDescRegra:= 'O campo destinado ao valor unitário da mercadoria ou do serviço poderá ser acessado pelo contribuinte '+;
						 'usuário, desde que a diferença ente o valor capturado da tabela (de preços) e o valor informado '+;
						 'seja considerada, conforme o caso, como desconto ou  acréscimo, devendo ser enviado ao ECF o comando '+;
						 'exigido por seu software básico para o registro do desconto ou do acréscimo no documento fiscal.'
			cHelp     := 'Nao é permitido alterar o preco do produto sem enviar comando de acréscimo ou desconto para o ECF.'+Chr(10)+;
						 'Para alterar o preco utilize desconto ou acrescimo.'
		End                          
	// 6 - Deve imprimir e cancelar orçamentos
	// Validação para exclusão de orçamento. Nesses Estados quando houver cancelamento de 
	// orçamento, o sistema deverá obrigatoriamente emitir o Cupom Fiscal e cancelar.     
	// Se for um orçamento, o sistema imprime o cupom fiscal e o cancelamento, também apaga o orçamento da base.
	ElseIf nItem == 6
		If cEstCob $ "MA|MG"
			lExistExig:=.T.    
			cEstados  :="MA|MG"
			aRegra	  := {'MA - Decreto 19.140/2002 - Art.93, Parágrafo 1º', ;
						  'MG - Port.3492/2002 - Art.115, Parágrafo 5º'}
						// Descricao conforme Portaria de MG
			cDescRegra:= 'Na hipótese do inciso III do artigo 68, para o cancelamento de operação ou prestação já registrada'+;
						 'pelo programa aplicativo e para a qual ainda não tenha sido emitido o documento fiscal, o programa'+;
						 'deverá obrigatoriamente comandar a sua emissão e, imediatamente, a emissão do cancelamento.'
			cHelp     := 'No caso de cancelamento de orçamento, o sistema imprime o cupom fiscal, o cancelamento e apaga o orçamento da base.'
		End                          
	// 7 - Ao excluir a venda o orcamento deve ser eliminado.
	// Se for uma venda, cancela o cupom e apaga o orçamento da base, pra que não seja reutilizado.
	ElseIf nItem == 7
		If cEstCob $ "AM"
			lExistExig:=.T.    
			cEstados  :="AM"
			aRegra	  := ''   // nao temos essa documentacao
			cDescRegra:= 'Se for uma venda, cancela o cupom e apaga o orçamento da base, pra que não seja reutilizado.'			
			cHelp     := 'No caso de cancelamento de venda, o sistema cancela o cupom e apaga o orcamento da base, para que não seja reutilizado.'
		End                          
	// 8 - Ratear o desconto total da nota somente nos itens que não são de serviço.
	ElseIf nItem == 8
		If cEstCob $ "MG"
			lExistExig:=.T.    
			cEstados  :="MG"
			aRegra	  := ''  // nao foi encontrada documentacao, mesmo em consulta no IOB (521151 - 20040504143537-917608397 )
			cDescRegra:= 'Em algumas situações o ECF não permite efetuar descontos sobre serviço, '+;
						 'foi necessário bloquear essa operação.'			
			cHelp     := ''
		End                          
	// 9 - Codigo do produto preenchido com zeros(0) a esquerda
	ElseIf nItem == 9
		If cEstCob $ "AM"
			lExistExig:=.T.    
			cEstados  :="AM"
			aRegra	  := ''   // nao temos essa documentacao
			cDescRegra:= 'Codigo do produto preenchido com zeros(0) a esquerda'			
			cHelp     := ''
		End  
	// 10 - Na geração de NF para CF, zerar apenas os impostos
	/*Foi feita uma mudança no procedimento da geração da nota fiscal a 
	partir de um cupom fiscal, pois o mesmo era replicado e logo em seguida, 
	os valores da venda e dos impostos eram zerados, conforme retorno da 
	consulta do IOB para o estado do Maranhão, o que deve ser apenas zerado 
	é o valor dos impostos, sendo assim, foi feita a melhoria apenas para 
	o estado do Maranhao, para o estado de São Paulo, estamos aguardando 
	a posição dos consultores da IOB:*/		                        
	ElseIf nItem == 10
		If cEstCob $ "MA"
			lExistExig:=.T.    
			cEstados  :="MA"
			aRegra	  := 'Consulta IOB'
			cDescRegra:= 'Na geração de NF para CF, zerar apenas os impostos'			
			cHelp     := 'Na geração de NF para CF, são zerados apenas os impostos'
		End                          
	// 11 - Utiliza outro formato de numeracao de orçamento - "L1_NSO"
	ElseIf nItem == 11
		If cEstCob $ "AM"
			lExistExig:=.T.    
			cEstados  :="AM"
			aRegra	  := '' // não sabemos a descrição da lei/decreto/regra 
			cDescRegra:= '1. Autorizada a impressão, em equipamento não fiscal, de documento auxiliar de venda - orçamento '+;
						 'desde que:'+Chr(10)+;
						 'a) Seja emitido em papel de tamanho não inferior a 240 X 180 mm, com numeracao sequencial única '+;
						 'no formato nnn.nnn/xx, onde "n" será o número do orçamento e "x" o número do terminal que gerou a'+;
						 'informação, reiniciada a numeração quando atingir o limite.'
			cHelp     := 'Alguns estados exigem um formato de numeração diferenciada para orçamento.'
		End                          		
	// 12 - Efetuar o desconto no item somente após a impressão do mesmo.
	// não e permitido enviar comando de desconto junto com o registro de item
	ElseIf nItem == 12
		If cEstCob $ "AM"
			lExistExig:=.T.    
			cEstados  :="AM"
			aRegra	  := ''// nao temos essa documentacao
			cDescRegra:= 'Não e permitido enviar comando de desconto junto com o registro de item'			
			cHelp     := ''
		End                          		
	// 13 - Tratamento nas formas de pagamento específicas - Concomitancia.
	ElseIf nItem == 13
		If cEstCob $ "AM|MG"
			lExistExig:=.T.    
			cEstados  :="AM|MG"
			aRegra	  := ''  // nao temos essa documentacao
			cDescRegra:= 'Tratamento nas formas de pagamento específicas - Concomitancia.'
			cHelp     := ''
		End                          				
	// 14 - Impressao concomitante do desconto no total.
	ElseIf nItem == 14
		If cEstCob $ "AM/MG/SP"
			lExistExig:=.T.    
			cEstados  :="AM/MG/SP"
			aRegra	  := '' // nao temos essa documentacao		
			cDescRegra:= 'Impressao concomitante do desconto no total.'	
			cHelp     := ''
		End                          				
	// 15 - nao aceita cadastrar produto sem preco
	ElseIf nItem == 15
		If cEstCob $ "MG"
			lExistExig:=.T.       
			cEstados  :="MG"
			aRegra	  := {'MG - Port.3492/2002 - Art.115, Inciso VI' }
						// Descricao conforme Convênio 85/01
			cDescRegra:= '- Não aceitar valor negativo ou nulo nos campos:'+Chr(10)+;
						 'a) valor unitário da mercadoria ou do serviço;'
			cHelp     := 'Informe um preco para o produto.'
		End                          

	End

    aRet := {lExistExig, cEstados, aRegra, cDescRegra, cHelp}
EndIf    

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LJXRpl   ³ Autor ³ Marcos Alves          ³ Data ³31/07/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Replica as configuracoes de caixa e estacao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJXRpl                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA/FRONTLOJA (LOJA121.PRW/LOJA120.PRW)               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LJXRpl(cAlias,nOpc)

Local aItems1     :={}
Local aItems2     :={}

Local bItems      := { || .T. }  

Local cNome       := ""
Local cTipo       := ""         
Local cCodigo     := ""
Local cEstacao    := "" 

Local nList1		:=1
Local nList2		:=1 
Local nSizeX      := 30    
Local nCorBox     := RGB( 17, 31, 206 ) 

Local oDlgEst
Local oList1
Local oList2        
Local oBtn1 
Local oBtn2 
Local oBtn3 
Local oBtn4 

If Eof()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estacao                            			                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if cAlias="SLG"
		cNome     :=SLG->LG_NOME
		cCodigo   :=SLG->LG_CODEST
		cEstacao  :=SLG->LG_ESTACAO 
		bItems    :={|| if(SLG->LG_CODEST<>cCodigo,aadd(aItems1,LG_CODEST+" "+LG_NOME ),.t.)}
		cTipo     :=OemtoAnsi(STR0047) //"Estaçäo"
		nSizeX    := 100 
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caixa                               			                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if cAlias="SLF"
		cCodigo:=SLF->LF_COD
		cNome:=Posicione("SA6",1,cCodigo,"A6_NOME")
		bItems:={|| if(SLF->LF_COD<>cCodigo,aadd(aItems1,LF_COD+" "+Posicione( "SA6",1,SLF->LF_COD,"A6_NOME") ),.t.)}
		cTipo     :=OemtoAnsi(STR0048) //"Caixa"
	endif
	nReg:=Recno()
	dbselectarea(cAlias)
	dbGotop()
	dbEval(bItems)
	//dbGoto(nReg)
	DEFINE MSDIALOG oDlgEst TITLE OemtoAnsi(STR0049) FROM 0,0 TO 370,435 PIXEL // "Replicar"
	@05,05 TO 45,215 PROMPT OemtoAnsi(STR0050)PIXEL COLOR nCorBox 	//"Cadastro"  
	
	If cAlias == "SLF" 
	
		@15,09 SAY cTipo PIXEL SIZE 20,9 					               //'Estacao'/Caixa
		@13,50 MSGET cCodigo PIXEL SIZE nSizeX,9 WHEN .F.
		
		@30,09 SAY OemtoAnsi(STR0051)PIXEL SIZE 20,9 				     //"Nome"
		@28,50 MSGET cNome PIXEL SIZE 75,9 WHEN .F.
		
	ElseIf cAlias == "SLG 
	
		@ 14, 10 SAY OemtoAnsi("Codigo") PIXEL SIZE 20,9     // Estacao
		@ 12, 55 MSGET cCodigo  PIXEL SIZE 30,9 PICTURE PesqPict("SLG","LG_CODEST") WHEN .F.
		
		@ 30, 10 SAY OemtoAnsi("Estacao") PIXEL SIZE 20,9     // Estacao
		@ 28, 55 MSGET cEstacao PIXEL SIZE 100,9 PICTURE PesqPict("SLG","LG_ESTACAO") WHEN .F.
		
		@ 30,162 SAY OemtoAnsi(STR0051)PIXEL SIZE 20,9      // Nome
		@ 28,190 MSGET cNome PIXEL SIZE 75,9 PICTURE "@!" VALID !Empty(cNome) WHEN cTipo $ "AI"
	
	EndIf 	
		
	@ 50,05 SAY cTipo PIXEL SIZE 50,9                          //'Estacao'/Caixa
	@ 60,05  LISTBOX oList1 VAR nList1 ITEMS aItems1 SIZE 74,100 PIXEL
	
	@ 50,140 SAY OemtoAnsi(STR0052)PIXEL SIZE 50,9 // "Replicar para"
	@ 60,140 LISTBOX oList2 VAR nList2 ITEMS aItems2 SIZE 74,100 PIXEL
	
	@ 70,85 BUTTON oBtn1 PROMPT OemtoAnsi(STR0053) SIZE 50,11 WHEN LEN(aItems1)>0 PIXEL ACTION LJ121RPLI1(nList1,@aItems1,oList1,@aItems2,oList2)  //"Adicionar >"
	@ 85,85 BUTTON oBtn2 PROMPT OemtoAnsi(STR0054) SIZE 50,11 PIXEL WHEN LEN(aItems2)>0   ACTION LJ121RPLI1(nList2,@aItems2,oList2,@aItems1,oList1)       // "< Remover"
	
	@123,85 BUTTON oBtn3 PROMPT OemtoAnsi(STR0055) SIZE 50,11 PIXEL WHEN LEN(aItems1)>0 ACTION LJ121RPLI1(nList1,aItems1,oList1,aItems2,oList2,"T")  //"Adicionar todos >>"
	@138,85 BUTTON oBtn4 PROMPT OemtoAnsi(STR0056) SIZE 50,11 PIXEL WHEN LEN(aItems2)>0 ACTION LJ121RPLI1(nList2,aItems2,oList2,aItems1,oList1,"T")  // "<< Remover todos"
	
	DEFINE SBUTTON FROM	167,154 TYPE 1 ENABLE OF oDlgEst WHEN LEN(aItems2)>0 ACTION ( LJ121RPLIOK(aItems2,nReg,cAlias),oDlgEst:End())
	DEFINE SBUTTON FROM  167,185 TYPE 2 ENABLE OF oDlgEst ACTION oDlgEst:End()
	
	ACTIVATE DIALOG oDlgEst CENTER
	
EndIf 	
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LJ121RPLI1³ Autor ³ Marcos Alves          ³ Data ³31/07/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Selecao de caixa/estacoes para replicar                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJ121RPLI1(nL1,aIt1,oL1,aIt2,oL2,cTipo)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nL1  - Item do array das estacao/caixa selecionado.        ³±±
±±³          ³ aIt1 - Array com todas os estacoes/caixa disponiveis       ³±±
±±³          ³ oL1  - Objeto do array das estacoes/caixa disponiveis      ³±±
±±³          ³ aIt2 - Array com todas com as estacoes/caixa selecionadas  ³±±
±±³          ³ oL2  - Objeto do array das estacoes/caixa selecionadas     ³±±
±±³          ³ cTipo  - Tipo da operacao de selecao, sendo :              ³±±
±±³          ³         "T" - Tudo                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA/FRONTLOJA (LOJA121.PRW/LOJA120.PRW)               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LJ121RPLI1(nL1,aIt1,oL1,aIt2,oL2,cTipo)
nL1:=if(nL1=0,1,nL1)
if cTipo="T"
	aeval(aIt1,{|x| aadd(aIt2,x)})
	aIt1:={}
else
	aadd(aIt2,aIt1[nL1])
	adel(aIt1,nL1)
	asize(aIt1,len(aIt1)-1)
endif
asort(aIt1)
asort(aIt2)
oL1:SetItems(aIt1)
oL2:SetItems(aIt2)
oL1:select(1)

return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LJ121RPLIOK³ Autor ³ Marcos Alves         ³ Data ³31/07/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao das configuracoes nas estacao/caixa selecionada   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJ121RPLIOK(aItems2,nReg   )                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aItems2- array com as estacoes/caixa selecionada.          ³±±
±±³          ³ nReg   - Registro no SLG/SLF da estacao/caixa a ser copiada³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA/FRONTLOJA (LOJA121.PRW/LOJA120.PRW)               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LJ121RPLIOK(aItems2,nReg,cAlias)

Local aCpoNCopia := {} 

Local nI         := 0 
Local nA         := 0 
Local nInic      := if(cAlias="SLF",3,if(cAlias="SLG",4,0))
Local nTamChave  := 0

If cAlias == "SLF" 
	AAdd( aCpoNCopia, "LF_COD" )
	AAdd( aCpoNCopia, "LF_NOME" )
	AAdd( aCpoNCopia, "LF_USU" )

	nTamChave := Len( SLF->LF_COD ) 	
ElseIf cAlias == "SLG" 
	AAdd( aCpoNCopia, "LG_CODEST" ) 
	AAdd( aCpoNCopia, "LG_NOME" ) 	
	AAdd( aCpoNCopia, "LG_SERIE" ) 
	AAdd( aCpoNCopia, "LG_PDV" ) 
	
	nTamChave := Len( SLG->LG_CODEST ) 
EndIf 

dbselectarea(cAlias)
dbgoto(nReg)
for nI := 1 TO FCount()
	M->&(Field(nI)):= FieldGet(nI)
next nI

for nA:=1 to len(aItems2)
	if dbseek(Substr(aItems2[nA],1,nTamChave))
		Reclock( cAlias, .F. )
		for nI := 1 TO FCount()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o campo pode ser copiado                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   If Empty( AScan( aCpoNCopia, AllTrim( FieldName( nI ) ) ) ) 
				fieldPut(nI,M->&(Field(nI)))
			EndIf		
		next nI
		msUnlock( )
	endif
next nA

dbgoto(nReg)

return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³RetTributo³ Autor ³ Fernando Godoy        ³ Data ³ 18/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula os tributos dos produtos.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := RetTributo()                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExA1 - Array com 3 (Trˆs) dimensäes                        ³±±
±±³          ³ 1 - Valor do Icms total                                    ³±±
±±³          ³ 2 - Valor do Ipi total                                     ³±±
±±³          ³ 3 - Valor do Iss total                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LojA220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function RetTributos()

Local nI        := 1
Local nBsIcms   := 0
Local nBsIpi    := 0
Local nBsIss    := 0
Local nAliqIcms := 0
Local nAliqIpi  := 0
Local nAliqIss  := 0
Local aRetorno  := Array(3)
Local aArea     := GetArea()		// Salva a area atual
Local nDescPro  := 0
Local nSomaAliq := 0

Local nVlrTab   := 0
Local cCfo

aRetorno[1] := 0		// Retorno do Ipi
aRetorno[2] := 0		// Retorno do ICMs
aRetorno[3] := 0		// Retorno do Iss

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Estrutura aItensVenda	³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³nPosItem       --> 1   ³
³nPosQuant      --> 2   ³
³nPosProd       --> 3   ³
³nPosVlrTot     --> 4   ³
³nPosDescr      --> 5   ³
³nPosDesc       --> 6   ³
³nPosPerDes     --> 7   ³
³nPosVlrUni     --> 8   ³
³nPosLocal      --> 9   ³
³nPosTes        --> 10  ³
³nPosUM         --> 11  ³
³nPosTipo       --> 12  ³
³nPosIcms       --> 13  ³
³nPosIpi        --> 14  ³
³nPosIss        --> 15  ³
³nPosCF         --> 16  ³
³nPosTabela     --> 17  ³
³nPosBsIcms     --> 18  ³
³nPosPrcTab     --> 19  ³
³nPosBsIpi      --> 20  ³
³nPosBsIss      --> 21  ³
³Situcao Tributo -> 22  ³
³nPosVend     ----> 23  ³
³cLoteCtl     ----> 24  ³
³cNlote       ----> 25  ³
³cLocaliz     ----> 26  ³
³cNserie      ----> 27  ³
³cBConta      ----> 28  ³
³nPosVlRat    ----> 29  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recalcular total do ICMS              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to Len( aItensVenda )
	cCfo := aItensVenda[ nI ][ nPosCF ]
	aDadosCfo := {{"OPERNF",  "S"},;
				  {"TPCLIFOR",SA1->A1_TIPO},;
				  {"UFDEST",  SA1->A1_EST}}
	cCfo := MaFisCfo(nI, cCfo, aDadosCfo )
	aItensVenda[ nI ][ nPosCF ] := cCfo
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a tributa‡„o dos itens ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to Len( aItensVenda )
	
	// Posiciona no Produto.
	DBSelectArea("SB1")
	SB1->( DBSetOrder(1) )
	SB1->( MsSeek( aItensVenda[ nI ][ nPosProd ] ) )
	
	// Posiciona no TES do produto.
	DBSelectArea("SF4")
	SF4->( DBSetOrder(1) )
	SF4->( MsSeek( aItensVenda[ nI ][ nPosTes ] ) )
	
	nDescPro := 0
	
	// Valor total do item sem tributos.
	nVlrTab := Round(( aItensVenda[ nI ][ nPosPrcTab ] * aItensVenda[ nI ][ nPosQuant ]) - ;
	( aItensVenda[ nI ][ nPosDesc ] + aItensVenda[ nI ][ nPosVlRat ] ), nDecimais)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso exita IPI, calcula... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If UPPER( SF4->F4_IPI ) == "1"
		nAliqIpi := SB1->B1_IPI
		// Verifica se existe base Reduzida
		nBsIpi := Round(nVlrTab * IIF( SF4->F4_BASEIPI > 0, SF4->F4_BASEIPI/100, 1 ), nDecimais)
		
		aItensVenda[ nI ][ nPosBsIpi ] := nBsIpi
		aItensVenda[ nI ][ nPosIpi ]   := ( nBsIpi * nAliqIpi ) /100
		aRetorno[1] += aItensVenda[nI][nPosIpi]
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso exista ISS, calcula base de ISS... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If UPPER(SF4->F4_ISS) == "1" .AND. ( ( SA1->A1_RECISS == "1" .AND. GetNewPar("MV_DESCISS", .F.) ) .OR. SA1->A1_RECISS <> "1" )
		aItensVenda[ nI ][ nPosBsIcms ] := nVlrTab
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso exista Icms, calcula... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If UPPER( SF4->F4_ICM ) == "1"
		// Verifica se existe base Reduzida
		nBsIcms := nVlrTab
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acrescimo Financeiro         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nJuros > 0
			nBsIcms := Round(nBsIcms + (nBsIcms * nJuros / 100), nDecimais)
		EndIf
		
		// Caso o Ipi incida na Base de Icms incrementa.
		If UPPER( SF4->F4_INCIDE ) == "1"
			nBsIcms += aItensVenda[ nI ][ nPosIpi ]
		EndIf
		nBsIcms *= Round(IIF( SF4->F4_BASEICM > 0, SF4->F4_BASEICM/100, 1 ), nDecimais)
		nAliqIcms := Lj220VerIcm( nI )
		
		aItensVenda[ nI ][ nPosBsIcms ] := nBsIcms
		aItensVenda[ nI ][ nPosIcms ]   := NoRound(( nBsIcms * nAliqIcms ) /100,2)
		aRetorno[2] 					 += (nBsIcms * nAliqIcms ) /100
		nSomaAliq						 += aItensVenda[ nI ][ nPosIcms ]
		If aRetorno[2] - nSomaAliq >= Abs(0.01)
			aItensVenda[ nI ][ nPosIcms ] += NoRound(aRetorno[2] - nSomaAliq)
			nSomaAliq                     += NoRound(aRetorno[2] - nSomaAliq)
		EndIf
		If nI == LEN( aItensVenda ) //ultimo registro soma diferen‡a se houver
			If STR( aRetorno[2], 12, 2) <> STR( nSomaAliq, 12, 2)
				aItensVenda[ nI ][ nPosIcms ] += aRetorno[2] - nSomaAliq
			EndIf
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso exita Iss, calcula... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If UPPER( SF4->F4_ISS ) == "1" .AND. ( ( SA1->A1_RECISS == "1" .AND. GetNewPar("MV_DESCISS", .F.) ) .OR. SA1->A1_RECISS <> "1" )
		nAliqIss := IIF(SB1->B1_ALIQISS>0,SB1->B1_ALIQISS,GetMv("MV_ALIQISS"))
		nBsIss   := nVlrTab
		
		aItensVenda[ nI ][ nPosBsIss ] := nBsIss
		aItensVenda[ nI ][ nPosIss ]   := ( nBsIss * nAliqIss ) /100
		aRetorno[3] += aItensVenda[ nI ][ nPosIss ]
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso nao seja sujeito a tributo apenas zera os valores ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If UPPER( SF4->F4_IPI ) <> "1" .And. UPPER( SF4->F4_ICM ) <> "1"  .And.;
		UPPER( SF4->F4_ISS ) <> "1"
		aItensVenda[ nI ][ nPosBsIcms ] := 0
		aItensVenda[ nI ][ nPosIcms ]   := 0
		aRetorno[2] += aItensVenda[ nI ][ nPosIcms ]
	EndIf
Next nI

RestArea( aArea ) 		// Restaura a area atual

// Funcao colocada nesta funcao devido alteracao do aItensVenda
AcloaCols := Aclone(aItensVenda)
Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FechaSf2  ³ Autor ³Sergio Silveira        ³ Data ³14/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Fecha uma determinada Nota Fiscal                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FechaSF2(nICMF2,;
						nBsICMF2,;
						nIPIF2,;
						nBSIPIF2,;
						nVlMF2,;
						nBsISSF2,;
						nISSF2,;
						nDESCF2,;
						lFim,;
						lEntrou,;
						nVlIcmRetF2,;
						nBsIcmRetF2,;
						lImpCupFis,;
						nImpFat,;
						nMoedaCor,;
						nSmIcmRetF2,;
						aNotas,;
						nNotaAtu,;
						nVlrIcmFre,;
						nVlrFreNota,;
						nVlrSegNota,;
						nVlrDesNota,;
						nItens,;
						cDocSerie)

Local cTpSolPes    := "14"

Local nRegSf2
Local nRndFat      := MsDecimais(AllTrim(STR(nMoedaCor)))

Default nVlrFreNota := 0
Default nVlrSegNota := 0
Default nVlrDesNota := 0
Default nVlrIcmFre  := 0
Default nItens      := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a gravacao do SF2 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lEntrou := .T.
lFim := IIF(lFim==Nil,.f.,lFim)
Reclock( "SF2", .F. )

SF2->F2_DOC       := cNumNota
SF2->F2_SERIE     := SL1->L1_SERIE
SF2->F2_PESSOA    := SL1->L1_PESSOA
SF2->F2_PDV       := SL1->L1_PDV
SF2->F2_ECF       := If( lImpCupFis, "S", "" )
SF2->F2_EST       := SA1->A1_EST
SF2->F2_COND      := SL1->L1_CONDPG
SF2->F2_EMISSAO   := dDataBase
SF2->F2_VALICM    := nICMF2
SF2->F2_BASEICM   := nBsICMF2
SF2->F2_VALIPI    := nIPIF2
SF2->F2_BASEIPI   := nBsIPIF2+If(lVlrFSD, nVlrFreNota+nVlrSegNota+nVlrDesNota, 0)
SF2->F2_VALMERC   := Round(nVlmF2,nRndFat)
SF2->F2_VALBRUT   := nIPIF2 + nVlmF2 + If(SA1->A1_TIPO $ cTpSolPes,nSmIcmRetF2,0) + If( lVlrFSD, nVlrFreNota + nVlrSegNota + nVlrDesNota, 0 )
SF2->F2_BASEDUP   := nVlmF2 + nIPIF2 + If(SA1->A1_TIPO $ cTpSolPes,nSmIcmRetF2,0) + If( lVlrFSD, nVlrFreNota + nVlrSegNota + nVlrDesNota, 0 )
SF2->F2_TIPO		:= "1"
SF2->F2_ISS			:= nISSF2
SF2->F2_ICMSRET	:= nVlIcmRetF2
SF2->F2_BRICMS		:= nBsIcmRetF2
SF2->F2_VALDESC	:= nDescF2
SF2->F2_HORA		:= SubStr(Time(),1,5)
SF2->F2_DTDIGIT   := dDataBase() 
SF2->F2_TABELA    := "1" // Grava a tabela de precos 1 para compatibilizar com o faturamento 

// Grava o valor de acrescimo financeiro se existir o campo
If Type( "nVlrAcrs" ) # "U"
	SF2->F2_VALACRS := nVlrAcrs
EndIf	
// Grava dados do frete, ja esta posicionado.
SF2->F2_FRETE		:= nVlrFreNota
SF2->F2_PESLIQ		:= SL1->L1_PLIQUI
SF2->F2_PESBRUT	:= SL1->L1_PBRUTO
SF2->F2_QTDVOL		:= SL1->L1_QTDVOL
SF2->F2_ESPVOL		:= SL1->L1_ESPVOL
SF2->F2_TRANSP		:= SL1->L1_TRANSP
SF2->F2_DESPESA	:= nVlrDesNota
SF2->F2_ICMFRET	:= nVlrIcmFre

If !lFim
	nRegSf2	:= RecNo()
	cNumNota	:= aNotas[nNotaAtu+1][2]
	
	dbSelectArea("SF2")
	dbGoTo(nRegSf2)
	SF2->F2_NEXTDOC	:= cNumNota
EndIf
MsUnlock()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³lj220Imp  ³ Autor ³ Fernando Godoy        ³ Data ³ 09/12/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA220.PRW                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Lj220Imp()

Local aArea 	 := GetArea()
Local lImprimiu := .T.
Local lTemCheq  := .T.
Local cTipoImp
Local nI
Local cScrCup := GetMV( "MV_SCRCUP" )
Local cObs := ''
Local cVerso := ''
Local cFormaCheq := LjCodForma( "CHEQ" ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime o Cupom  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nCheck == 3 .And. !lFiscal
	If lj010InitPrint("C")
		// Aguarde, imprimindo o Cupom...
		LjMsgRun(OemtoAnsi(STR0054),,;
		{ || ExecBlock( cScrCup ,.f.,.f.,{nTroco} ) })
		lj010EndPrint("C")
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Nota Fiscal  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nCheck == 1 .And. !lFiscal
	If lj010InitPrint("N")
		// Aguarde, imprimindo a Nota Fiscal...
		MsgLojaRun(STR0055,,;
		{ || ExecBlock( GetMV("MV_SCRNOTA") ,.F.,.F.,{nTroco} )})
		lj010EndPrint("N")
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao de Cheques	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetMv("MV_CMC7CHQ") == 1
	If lCheck
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega SERIAL.DLL para impressora de cheques ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nI := 1 to Len(aParcelas)
			If AllTrim(aParcelas[nI][3]) == cFormaCheq
				lTemCheq := .T.
			EndIf
		Next nI
		
		If lTemCheq
			Private ndllSer := 0
			
			Set Printer To (LjGetStation("PORTCHQ"))
			
			cTipoImp := LjGetStation("IMPCHQ")
			
			If Empty(cTipoImp) .Or. cTipoImp == OemtoAnsi(STR0035)
				Help( " ", 1, "SEMDRIVE" )
			Else
				For nI := 1 To Len(aParcelas)
				If AllTrim(aParcelas[nI][3]) == cFormaCheq
						cBanco	 := Substr(aParcelas[nI][4],1,3)
						// Utiliza a Razao Social (M0_NOMECOM) como Nome do Favorecido, se estiver em branco utiliza o nome fantasia (M0_NOME)
						cFavorec  := If(Empty(SM0->M0_NOMECOM),SM0->M0_NOME,SM0->M0_NOMECOM)
						cCidade	 := if(Empty(Substr(SM0->M0_CIDCOB,1,15)),"Sao Paulo",Substr(SM0->M0_CIDCOB,1,15))
						nValor	 := aParcelas[nI][2]
						IF GetMV("MV_DATCHE") == "E"
							dEmissao := dDataBase
						Else
							dEmissao := aParcelas[nI][1]
						EndIf
						cCheque	 := aParcelas[nI][5]
						cAgencia  := aParcelas[nI][6]
						cConta	 := aParcelas[nI][7]
						
						lImprimiu := LjImpCheque( cBanco, cAgencia, cConta, cCheque, @nValor, @cFavorec, @cCidade, @dEmissao, @cObs, @cVerso )
					Endif
				Next nI
			EndIf
			
		EndIf
	EndIf
EndIf
Set Printer To

RestArea(aArea)

Return lImprimiu

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220ReIni³ Autor ³ Fernando Godoy        ³ Data ³ 09/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Re-inicializa as variaveis para continuar nova venda.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Lj220ReInit(cCaixa,;
							cOrcam,;
							cNumSX8,;
							cProduto,;
							cDescrProd,;
							cTmpProd,;
							nVlrUnit,;
							nQuant,;
							nTmpQuant,;
							nDescItem,;
							nVlrTot,;
							nPreco,;
							nVlrTotItem,;
							nAltura,;
							nItem,;
							nPerDesItem,;
							oCaixa,;
							oOrcam,;
							oProduto,;
							oDescrProd,;
							oQuant,;
							oVlrTot,;
							oVlrUnit,;
							oVlrTotItem,;
							oTmpProd,;
							oTmpQuant,;
							nPassos,;
							oFotoProd,;
							lTeclouF4,;
							lTeclouF5,;
							lTeclouF6,;
							lTeclouF7,;
							lTeclouF8,;
							lTeclouF9,;
							lTeclouF2,;
							lTeclouF11,;
							lTeclouF12,;
							nSaveSx8)

Local nTamProd    := Max(FieldDic("B1_CODPROD",SD_FSIZE,"SB1"),FieldDic("B1_CODBAR",SD_FSIZE,"SB1"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis Locais passadas por parƒmetro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aArea 	   := GetArea() // Grava a Area Atual
lContinua  := .T.
cProduto   := Space(nTamProd)
cDescrProd := Space(23)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se houver problemas na tentativa de pegar um novo numero para o Telemarketing³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SL1->(DbSetOrder(1))
While .T.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se o numero nao existe na base, utiliza na venda                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! SL1->(DbSeek(cOrcam))
		Exit
	Endif  
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso exista o numero na base, efetua a confirmacao                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ConfirmSX8() 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pega novo numero                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cOrcam := CriaVar("SL1","L1_NUM", .T. )

EndDo

cNumSX8     := cOrcam
cOrcamen    := cOrcam
cTmpProd    := CriaVar("SL2","L2_PRODUTO")
nVlrUnit    := 0.00
nQuant      := 1.00
nTmpQuant   := 1.00
nDescItem   := 0.00
nVlrTot     := 0.00
nPreco      := 0.00
nVlrTotItem := 0.00
nAltura     := 30
nPassos     := 1
nItem       := 0
nPerDesItem := 0

cCliente := PadR(GetMv("MV_CLIPAD"),FieldDic("A1_PESSOA",SD_FSIZE,"SA1")) 

SA1->(dbSetOrder(1))
SA1->(MsSeek(cCliente))
If cPaisLoc == "SAL"
   lCredFisc  := SA1->A1_TIPO $ "1|4"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis PRIVATE ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aItensTela	:= {}
aItensVenda := {}
aItensExc	:= {}
aParcelas	:= {}

If (nOrdProd < nOrdQtd)
	lQuant		:= .F.
Else
	lQuant		:= .T.
EndIf

//lEditaList	:= .F.
lGravou		:= .F.
lCheck		:= .F.
cItemFita	:= ""
nPago 		:= 0
nJuros		:= 0
nCheques 	:= 0
nFinanciado := 0
nConvenio	:= 0
nDinheiro	:= 0
nTroco		:= 0
nVales		:= 0
nValorDebi	:= 0
nOutros		:= 0
nCartao		:= 0
nValorBase	:= 0
nDesconto	:= 0
nPercent 	:= 0
lDescCond	:= .F.
nacRetICMS  := 0

// Reseta o listbox para imprimir novos itens

//oListFita:Move(255,350,221,0,.t.)

oListFita:Reset()
oListFita:Refresh()

/*If lUsaFoto	// Retirado - NÃO TEM a função showbitmap
	// Retorna a foto padrao
	ShowBitMap(oFotoProd,"LOJAWIN")
EndIf*/

oOrcam:Refresh()
oProduto:Refresh()
oDescrProd:Refresh()
oQuant:Refresh()
oVlrTot:Refresh()
oVlrUnit:Refresh()
oVlrTotItem:Refresh()
oTmpProd:Refresh()
oTmpQuant:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Teclas de acesso - Marca como "false"  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

lTeclouF4 := .F.
lTeclouF5 := .F.
lTeclouF6 := .F.
lTeclouF7 := .F.
lTeclouF8 := .F.
lTeclouF9 := .F.
lTeclouF2 := .F.
lTeclouF11:= .F.
lTeclouF12:= .F.

IF !CheckPaper()
	oDlgRapid:End()
ENDIF

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjTransfer³ Autor ³ Thiago / Sergio       ³ Data ³ 08/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Faz as atualizacoes para transferencia.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³LjTransfer()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ First-Loja                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjTransfer(cCxOrig,cBcoOrig,cAgenOrig,cCtaOrig,cCxDest,cBcoDest,cAgenDest,cCtaDest,;
							cTipoTran,nValorTran,cHistorico,cTipoMov)
         
Local lRet        := .T.
Local nMoedaOrig  := 1
Local nDecs1      := 2   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Registra a movimentacao no ECF                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipoMov == "1" 
	nRet := IFSupr( nHdlECF, 2, Str(nValorTran,14,2), '', '' )
Else 
	nRet := IFSupr( nHdlECF, 3, Str(nValorTran,14,2), '', '' )
EndIf 
                                                              
lRet := Empty( nRet ) 
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a origem e um caixa ou um banco                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        
If lRet 
	If Empty( cCxOrig )   
	
		If !(Empty(cBcoOrig+cAgenOrig+cCtaOrig))
			dbSelectArea( "SA6" )                
			SA6->( dbSetOrder( 1 ) ) 
			SA6->( MsSeek( cBcoOrig + cAgenOrig + cCtaOrig ) ) 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza movimentacao bancaria c/referencia a saida			  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reclock("SE5",.T.)
			SE5->E5_DATA    := dDataBase()
			SE5->E5_BANCO   := cBcoOrig
			SE5->E5_AGENCIA := cAgenOrig
			SE5->E5_CONTA   := cCtaOrig      
			SE5->E5_CODCAT  := GetMV( "MV_CATCXSA" ) 
			SE5->E5_RECPAG  := "P"
			SE5->E5_HISTORI := cHistorico
			SE5->E5_CODFORM := cTipoTran 
			SE5->E5_VALPAG  := Round(xMoeda(nValorTran,nMoedaOrig,1,,nDecs1+1),nDecs1)	
			SE5->E5_DTDIGIT := dDataBase()
			SE5->E5_DTDISPO := SE5->E5_DATA   
			
			MsUnLock()	                      
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o saldo do banco                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   SmAtuSalBco(cBcoOrig,cAgenOrig,cCtaOrig,dDataBase(),SE5->E5_VALPAG,"-")
		   
		Endif 
	
	Else
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza movimentacao de caixa referente a saida      		  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Reclock( "SL5",.T.)
		
		SL5->L5_CAIXA   := cCxOrig 
		SL5->L5_ENTSAI  := "2"      // Saida    
		SL5->L5_TIPOMOV := cTipoMov // Tipo de movimento 
		SL5->L5_EMISSAO := dDataBase 
		SL5->L5_CODFORM := cTipoTran
		SL5->L5_VALOR   := Round(xMoeda(nValorTran,nMoedaOrig,1,,nDecs1+1),nDecs1)	
		SL5->L5_HISTORI := cHistorico 
	
		SL5->( MsUnlock() ) 
		
	EndIf 	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o destino e um caixa ou um banco                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If Empty( cCxDest )   
	
		If !(Empty(cBcoDest+cAgenDest+cCtaDest))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza movimentacao bancaria c/referencia a entrada		 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea( "SA6" )
			SA6->( dbSetOrder( 1 ) ) 
			SA6->( MsSeek( cBcoDest + cAgenDest + cCtaDest ) ) 
			
			Reclock("SE5",.T.)
			SE5->E5_DATA    := dDataBase()
			SE5->E5_BANCO   := cBcoDest
			SE5->E5_AGENCIA := cAgenDest
			SE5->E5_CONTA   := cCtaDest               
			SE5->E5_CODCAT  := GetMV( "MV_CATCXEN" ) 		
			SE5->E5_RECPAG  := "R"
			SE5->E5_HISTORI := cHistorico    
			SE5->E5_CODFORM := cTipoTran 
			SE5->E5_VALPAG  := Round(xMoeda(nValorTran,nMoedaOrig,1,,nDecs1+1),nDecs1)
			SE5->E5_DTDIGIT := dDataBase()
			SE5->E5_DTDISPO := SE5->E5_DATA	
			
			MsUnLock()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o saldo do banco                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SmAtuSalBco(cBcoDest,cAgenDest,cCtaDest,dDataBase(),SE5->E5_VALPAG,"+")
		   
		Endif
	
	Else
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza movimentacao de caixa referente a saida      		  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Reclock( "SL5",.T.)
		
		SL5->L5_CAIXA   := cCxDest
		SL5->L5_ENTSAI  := "1"      // Entrada 
		SL5->L5_TIPOMOV := cTipoMov // Tipo de movimento 
		SL5->L5_EMISSAO := dDataBase 
		SL5->L5_CODFORM := cTipoTran
		SL5->L5_VALOR   := Round(xMoeda(nValorTran,nMoedaOrig,1,,nDecs1+1),nDecs1)	
		SL5->L5_HISTORI := cHistorico 
		
		SL5->( MsUnlock() ) 
	
	EndIf
	
EndIf 

If !lRet 
	Help( "2", "TRFNOT", STR0160 + If( cTipoMov == "1", STR0161, STR0162 ) ) 
	//"Nao foi possivel efetuar a seguinte operacao no ECF:" ,"Suprimento", "Sangria" 
EndIf 	
		
Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FA100Cheq ³ Autor ³ Wagner Xavier         ³ Data ³ 03/06/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o Cheque Emitido                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fa100Cheq()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nao tem                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fA100Cheq(cOrigem)
Local cAlias:=Alias()
Local nRegistro:=0
RecLock("SEQ",.T.)
SEQ->EQ_NUM 	:= SE5->E5_NUMCHEQ
SEQ->EQ_BANCO	:= SE5->E5_BANCO
SEQ->EQ_AGENCIA:= SE5->E5_AGENCIA
SEQ->EQ_BENEF	:= SE5->E5_BENEF
SEQ->EQ_VALOR	:= SE5->E5_VALPAG
SEQ->EQ_DATA	:= SE5->E5_DATA
SEQ->EQ_CONTA	:= SE5->E5_CONTA
SEQ->EQ_HIST	:= SE5->E5_HISTORI
SEQ->EQ_TIPO	:= SubStr( SE5->E5_TIPO,1,2 )
SEQ->EQ_SEQUENC:="01"
SEQ->EQ_LIBER:="S"
SEQ->EQ_ORIGEM := cOrigem
If "FINA100PAG" $ cOrigem
	SEQ->EQ_FORNECE	:= SE5->E5_PESSOA
Endif
nRegistro:=SEQ->(Recno())
MsUnLock()
dbSelectArea(cAlias)

Return nRegistro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220GetCh³ Autor ³ Fernando Godoy        ³ Data ³ 25/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Solicita os dados do Cheque.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Lj220GetCh(oDlgRapid,cOrcam,aCheques)

Local aArea     := GetArea()
Local aCmc7     := {}

Local cBanco    := ""
Local cAgencia  := ""
Local cConta    := ""
Local cCheque   := ""
Local cComp     := ""
Local cRg       := ""
Local cTelefone := ""

Local dDtVenc   := aCheques[1][1]
Local dEmissao  := dDataBase

Local lCheckTe  := .F.
Local lCheckCh  := .F.
Local lLeuCmc7  := .F.
Local lRet      := .F.  // Verifica se o Usuario voltou para as formas de pgto.
Local lVolta    := .F.  // Verica se precionou o botao para voltar // &Confirma / &Avan‡ar >
Local lUsaCmc7  := !Empty(LJGetStation("CMC7")) 
Local lPrimeiro := .T.

Local nVlrCheq  := aCheques[1][2]
Local nParc     := 1
Local nI        := 1
Local nVezes    := Len(aCheques)
Local nCMC7CHQ  := if(!lUsaCmc7,1,GetMV("MV_CMC7CHQ"))

Local cCapBut2 	:= If(nParc == nVezes,Oemtoansi(STR0058),Oemtoansi(STR0059))


// Utiliza a NOME (A1_NOME) como Nome do Favorecido
Local cFavorec  := If(Empty(SA1->A1_NOME),"",SA1->A1_NOME)
Local cCidade   := if(Empty(SA1->A1_MUN),"Sao Paulo",SA1->A1_MUN)
Local nValor    := 0                                   

Local nTamBanco := FieldDic("EQ_BANCO"  ,SD_FSIZE,"SEQ")
Local nTamAgenc := FieldDic("EQ_AGENCIA",SD_FSIZE,"SEQ")
Local nTamConta := FieldDic("EQ_CONTA"  ,SD_FSIZE,"SEQ")
Local nTamCheque:= FieldDic("EQ_NUMCHEQ",SD_FSIZE,"SEQ")
Local nTamComp  := FieldDic("EQ_COMP"   ,SD_FSIZE,"SEQ")
Local nTamRg    := FieldDic("EQ_RG"     ,SD_FSIZE,"SEQ")
Local nTamTelef := FieldDic("EQ_TEL"    ,SD_FSIZE,"SEQ")

Local cObs      := ''
Local cVerso    := ''
Local cLabelDoc := ""

Local oDlgTel

cBanco    := Space(nTamBanco) 
cAgencia  := Space(nTamAgenc)
cConta    := Space(nTamConta)
cCheque   := Space(nTamCheque)
cComp     := Space(nTamComp)
cRg       := Space(nTamRg)
cTelefone := Space(nTamTelef)

Static aDadosCheq := {}
Static cUltOrcam  := ""

If Empty(cUltOrcam) .Or. cUltOrcam <> cOrcam
	aDadosCheq := {}
	cUltOrcam  := cOrcam
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona na pessoa para buscar o Telefone e o RG  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA1")
dbSetOrder(1)
If MsSeek( cCliente )
	cTelefone := SA1->A1_FONE
Endif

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
				If !VerChDig(aCmc7[1],aCmc7[3],aCmc7[4],aCmc7[2],aDadosCheq,nParc)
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
				if(lUsaCH,LjImpCheque( aCmc7[1], aCmc7[3], aCmc7[4], aCmc7[2], @nValor, @cFavorec,;
				@cCidade, @dEmissao, @cObs, @cVerso ),.T.)
			EndIF
		Else
			// Erro ao tentar ler o cheque , Tentar novamente ou cancelar e informar manualmente?
			// Aten‡„o
			lRet := MsgYesNo(OemToAnsi(STR0060), Oemtoansi(STR0021))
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
			Do While !lVolta
				Lj220DCheq(@oDlgRapid,@nVlrCheq,@dDtVenc,@nParc,@nVezes,@cBanco,@cAgencia,@cConta,@cCheque,;
				@cRg,@cTelefone,@lCheckTe,@lVolta,@cCapBut2,@lPrimeiro,@lRet,@aDadosCheq,;
				@lCheckCh,@aCheques,nCMC7CHQ,@cComp)
				If lVolta == .F.
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se os campos obrigatorios foram digitados ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ValCampCh(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica quando a duplicidade de cheques na base e na venda atual. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If VerChDig(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)
							lRet		:= .T.
							Aadd( aDadosCheq, { lRet,cBanco,cCheque,cAgencia,cConta,cRg,;
							cTelefone,.F. })
							nValor	 := aParcelas[nParc][2]
							if(lUsaCH,LjImpCheque( cBanco, cAgencia, cConta, cCheque, @nValor, @cFavorec,;
							@cCidade, @dEmissao, @cObs, @cVerso ),.T.)
							lVolta := .T.
						EndIf
					Endif
				EndIf
			End
		Endif
		lVolta := .F.
	Next nParc
	
	If (Empty( cTelefone ) .Or. Empty( cRg )) .And. lLeuCmc7
		// Dados do Cliente
		DEFINE MSDIALOG oDlgTel FROM	69,140 TO 243,313 TITLE STR0061 PIXEL STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgRapid
		
		DEFINE FONT oFont NAME "ARIAL" SIZE 6,16 BOLD
		// &Telefone/Rg
		If cPaisLoc == "BRA"		
		   @	5,  6 TO 60, 77 LABEL STR0062 OF oDlgTel	PIXEL
		Else    
		   cLabelDoc  := STR0063+AllTrim(RetTitle("A1_RG"))  //"&Telefone/"	   	
		   @	5,  6 TO 60, 77 LABEL cLabelDoc OF oDlgTel	PIXEL		
		EndIf   		   
		@ 17, 15 MSGET oTelefone VAR cTelefone SIZE 54, 10 OF oDlgTel PIXEL PICTURE PesqPict("SA1","A1_FONE",15)
		@ 33, 15 MSGET oRg		 VAR cRG 		SIZE 54, 10 OF oDlgTel PIXEL PICTURE PesqPict("SA1","A1_RG",15)
		
		@ 50,8 CHECKBOX oCheckTe VAR lCheckTe PROMPT OEMTOANSI(STR0064) SIZE 66,8	OF oDlgtel FONT oFont PIXEL
		
		DEFINE SBUTTON FROM 64, 30 TYPE 1 ENABLE OF oDlgTel ACTION (oDlgTel:End()) PIXEL
		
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
If !lLeuCmc7 .and. nCMC7CHQ == 1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se mudou a condicao zera array ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len( aDadosCheq ) <> nVezes
		aDadosCheq := {}
		cBanco     := Space(nTamBanco)
		cAgencia   := Space(nTamAgenc)
		cConta     := Space(nTamConta)
		cCheque    := Space(nTamCheque)
		cRG        := iIf( Empty(cRG)      , Space(nTamRG)   , cRG       )
		cTelefone  := iIF( Empty(cTelefone), Space(nTamTelef), cTelefone )
		cComp 	   := Space(3)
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

	Lj220DCheq(@oDlgRapid,@nVlrCheq,@dDtVenc,@nParc,@nVezes,@cBanco,@cAgencia,@cConta,@cCheque,;
	@cRg,@cTelefone,@lCheckTe,@lVolta,@cCapBut2,@lPrimeiro,@lRet,@aDadosCheq,;
	@lCheckCh,@aCheques,nCMC7CHQ,@cComp)
EndIf

If lRet
	aDadosCheq[1][1] := .T.  // Tudo OK com os dados do cheque.
	// Pode ser utilizado para impressao de cheque e/ou consulta ao Serasa
	LJDadosCh( cBanco,cAgencia,cConta,cCheque )
EndIf

RestArea( aArea )

Return aDadosCheq

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj220DCheq³ Autor ³ Eduardo J. Zanardo    ³ Data ³ 22/01/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Entrada de Informacoes do Cheque                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Lj220DCheq(oDlgRapid,nVlrCheq,dDtVenc,nParc,nVezes,cBanco,cAgencia,cConta,cCheque,;
cRg,cTelefone,lCheckTe,lVolta,cCapBut2,lPrimeiro,lRet,aDadosCheq,lCheckCh,;
aCheques,nCMC7CHQ,cComp)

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

DEFINE FONT oFont  NAME "ARIAL" SIZE 6,16 BOLD
DEFINE FONT oFont1 NAME "ARIAL" SIZE 5,15 BOLD
DEFINE FONT oFont2 NAME "ARIAL" SIZE 10,15 BOLD

lUsaDisplay := !Empty(LjGetStation("DISPLAY")) 

If lUsaDisplay
	DisplayEnv(StatDisplay(), "1C" + Upper(STR0061))  
	DisplayEnv(StatDisplay(), "2E"+ STR0033+": ")
EndIf

// Dados do Cheque
DEFINE MSDIALOG oDlgGetCh FROM 12, 13 TO 315,428 TITLE OemToAnsi(STR0061) OF oDlgRapid PIXEL

@ 3,5 TO 36,205 OF oDlgGetCh PIXEL

// Valor do Cheque:
@ 11,11 SAY OemToAnsi(STR0065) of oDlgGetCh SIZE 50,9 PIXEL
@ 11,55 SAY oVlrCheq VAR "R$ "+AllTrim(Transform(nVlrCheq,PesqPict("SL1","L1_VLRTOT",14,nMoedaParc))) of oDlgGetCh FONT oFont COLOR CLR_HBLUE SIZE 55,8 PIXEL

// Vencimento:
@ 11,144 SAY OemToAnsi(STR0066) OF oDlgGetCh SIZE 55,9 PIXEL
@ 11,177 SAY oDtVenc VAR dDtVenc OF oDlgGetCh FONT oFont COLOR CLR_HRED SIZE 55,8 PIXEL

// Cheque 999 de 999:
@ 23,144 SAY OemToAnsi(STR0067) OF oDlgGetCh SIZE 25,9 PIXEL
@ 23,171 SAY oParc VAR StrZero(nParc,3)+" "+OemToAnsi(STR0068)+" "+StrZero(nVezes,3) OF oDlgGetCh FONT oFont COLOR CLR_HRED SIZE 60,9 PIXEL

@ 38,5  TO 64,205 OF oDlgGetCh PIXEL

// Banco:
@ 47,11 Say OemToAnsi(STR0033+": ") OF oDlgGetCh SIZE 20,9 PIXEL
@ 46,31 MSGET oBanco VAR cBanco OF oDlgGetCh Picture PesqPict("SEQ","EQ_BANCO",3) SIZE 25,9 PIXEL
oBanco:bGotFocus  := {|| If(lUsaDisplay, (DisplayEnv(StatDisplay(), "2E"+ STR0033+": "), DisplayEnv(StatDisplay(), "1C" + Upper(STR0061))) ,)}  
oBanco:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0033+": " + " " + cBanco ),)}

// Agencia:
@ 47,75 Say OemToAnsi(STR0034+": ") OF oDlgGetCh SIZE 30,9 PIXEL
@ 46,100 MSGET oAgencia VAR cAgencia OF oDlgGetCh Picture PesqPict("SEQ","EQ_AGENCIA",5) SIZE 18, 9 PIXEL
oAgencia:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0034+": "),)}  
oAgencia:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0034+": " + " " + cAgencia ),)}

// Conta:
@ 47,145 Say OemToAnsi(STR0036+": ") OF oDlgGetCh SIZE 25,9 PIXEL
@ 46,165 MSGET oConta VAR cConta OF oDlgGetCh Picture PesqPict("SEQ","EQ_CONTA",10) SIZE 25,9 PIXEL
oConta:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0036+": "),)}  
oConta:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0036+": " + " " + cConta ),)}

@ 66,5  TO 130,205 OF oDlgGetCh PIXEL

// Num Cheque:
@ 75,11 Say OemToAnsi(STR0069) OF oDlgGetCh SIZE 40,9 PIXEL
@ 74,47 MSGET oCheque VAR cCheque OF oDlgGetCh Picture PesqPict("SEQ","EQ_NUM",15) SIZE 30, 9 PIXEL
oCheque:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0069),)}  
oCheque:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0069 + " " + cCheque ),)}

// Compensacao
@ 75,114 Say STR0078 OF oDlgGetCh SIZE 40,9 PIXEL
@ 74,155 MSGET oComp VAR cComp OF oDlgGetCh Picture PesqPict("SEQ","EQ_COMP",3) SIZE 25,9 PIXEL 
oComp:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0078),)}  
oComp:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0078 + " " + cComp ),)}

// RG:
If cPaisLoc == "BRA"
	@ 92,11 Say OemToAnsi(STR0070) OF oDlgGetCh SIZE 10,9 PIXEL
Else
    cLabelDoc  := AllTrim(RetTitle("A1_RG"))+":"  
	@ 92,11 Say cLabelDoc OF oDlgGetCh SIZE 10,9 PIXEL	
EndIf
@ 91,47 MSGET oRg VAR cRg OF oDlgGetCh Picture PesqPict("SEQ","EQ_RG",15) SIZE 40,9 PIXEL
oRg:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0070),)}  
oRg:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0070 + " " + cRg ),)}

// Telefone:
@ 92,114 Say OemToAnsi(STR0071) OF oDlgGetch SIZE 40,9 PIXEL
@ 91,155 MSGET oTelefone VAR cTelefone OF oDlgGetCh Picture PesqPict("SEQ","EQ_TEL",15) SIZE 40,9 PIXEL
oTelefone:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0071),)}  
oTelefone:bLostFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0071 + " " + cTelefone ),)}

// Numero de Cheque Sequencial
@ 115,110 CHECKBOX oCheckCh VAR lCheckCh PROMPT OemToAnsi(STR0072) SIZE 90,8 PIXEL ;
When Len(aCheques) > 1 OF oDlgGetCh ON CHANGE (If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0072 + ": " + (If(lCheckCh,"<SIM>","<NAO>")) ),),; 
if(lCheckCh .And.;
nVezes <> nParc,(cCapBut2 := Oemtoansi(STR0058),;     //"&Confirma"
oButton2:cTitle := cCapBut2),(if(nParc <> nVezes,;
(cCapBut2 := Oemtoansi(STR0059),oButton2:cTitle := cCapBut2),))),;  //"&Avan‡ar >"
oButton2:Refresh()) FONT oFont
oCheckCh:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0072  + ": " + (If(lCheckCh,"<SIM>","<NAO>")) ),)}  

//Cheque de Terceiros
@ 115,11 CHECKBOX oCheckTe VAR lCheckTe PROMPT OEMTOANSI(STR0064) SIZE 90,8 PIXEL FONT oFont OF oDlgGetCh;
ON CHANGE (If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0064 + ": " + (If(lCheckTe,"<SIM>","<NAO>")) ), ))
oCheckTe:bGotFocus  := {|| If(lUsaDisplay, DisplayEnv(StatDisplay(), "2E"+ STR0064 + ": " + (If(lCheckTe,"<SIM>","<NAO>"))),)}

If nCMC7CHQ == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para retornar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	@ 135,120 BUTTON oButton1 PROMPT OEMTOANSI(STR0073) SIZE 40,13 PIXEL ACTION (lVolta := .T. ,;
	if(NextCheq(oCheckCh,@nParc,@lVolta,@cBanco,@cCheque,@cAgencia,;
	@cConta,@cRG,@cTelefone,@aDadosCheq,@cCapBut2,@lCheckCh,@nVezes,;
	oParc,oBanco,oAgencia,oConta,oCheque,oRg,oTelefone,oButton1,;
	oButton2,@lRet,@lPrimeiro,@lCheckTe,oCheckTe,cComp,oVlrCheq,;
    @nVlrCheq,oDtVenc,@dDtVenc,@nMoedaParc,aCheques),,),if(nParc == 1 .And. lPrimeiro,;
	(lRet := .F.,oDlgGetch:End()),)) OF oDlgGetCh
	oButton1:bGotFocus :={|| If (lUsaDisplay,(If(!lCheckCh .And. nVezes <> nParc     ;
							,(DisplayEnv(StatDisplay(), "1C" + Upper(STR0074) ),DisplayEnv(StatDisplay(), "2C" + Upper(STR0075) )  );  //"Pressione a tecla <AVANCA> e preencha""os dados do proximo cheque" 
							,(DisplayEnv(StatDisplay(), "1C" + Upper(STR0076) ),DisplayEnv(StatDisplay(), "2C" + Upper(STR0077) )  );  //"Pressione a tecla <CONFIRMA> para""finalizar os dados do cheque"
							)),)  } 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para Avan‡ar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 135,165 BUTTON oButton2 PROMPT cCapBut2 SIZE 40,13 PIXEL ACTION ( lVolta := .F.,;
	Go_Button(@cBanco,@cAgencia,@cConta,@cCheque,@aDadosCheq,@nParc,;
	oCheckCh,@lVolta,@cRG,@cTelefone,@cCapBut2,@lCheckCh,@nVezes,;
	oParc,oBanco,oAgencia,oConta,oCheque,oRg,oTelefone,oButton1,;
	oButton2,@lRet,@lPrimeiro,oDlgGetCh,@lCheckTe,oCheckTe,cComp,;
	oVlrCheq,@nVlrCheq,oDtVenc,@dDtVenc,@nMoedaParc,aCheques)) OF oDlgGetCh
	ACTIVATE MSDIALOG oDlgGetCh CENTERED
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para retornar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	@ 135,125 BUTTON oButton1 PROMPT OEMTOANSI(STR0073) SIZE 40,13 PIXEL ACTION (if(nParc > 1,lVolta := .T.,lVolta := .F.),;
	lRet := .F.,oDlgGetch:End()) OF oDlgGetCh
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bot„o para Avan‡ar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 135,160 BUTTON oButton2 PROMPT cCapBut2 SIZE 40,13 PIXEL ACTION (lVolta:=.F.,oDlgGetCh:End()) OF oDlgGetCh
	ACTIVATE MSDIALOG oDlgGetCh CENTERED
	
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Go_Button ³ Autor ³ Fernando Godoy        ³ Data ³ 11/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida Botao de Avan‡ar.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Go_Button                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Go_Button(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc,;
oCheckCh,lVolta,cRG,cTelefone,cCapBut2,lCheckCh,nVezes,oParc,oBanco,;
oAgencia,oConta,oCheque,oRg,oTelefone,oButton1,oButton2,lRet,lPrimeiro,;
oDlgGetCh,lCheckTe,oCheckTe,cComp,oVlrCheq,nVlrCheq,oDtVenc,dDtVenc,nMoedaParc,aCheques)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se os campos obrigatorios foram digitados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValCampCh(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica quando a duplicidade de cheques na base e na venda atual. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If VerChDig(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza a tela para a pr¢xima parcela ou para o encerramento da mesma  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If NextCheq(oCheckCh,@nParc,@lVolta,@cBanco,@cCheque,@cAgencia,;
			@cConta,@cRG,@cTelefone,@aDadosCheq,@cCapBut2,@lCheckCh,@nVezes,;
			oParc,oBanco,oAgencia,oConta,oCheque,oRg,oTelefone,oButton1,;
			oButton2,@lRet,@lPrimeiro,@lCheckTe,oCheckTe,cComp,oVlrCheq,;
	        @nVlrCheq,oDtVenc,@dDtVenc,@nMoedaParc,aCheques)
			oDlgGetCh:End()
		EndIf
	EndIf
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ValCampCh ³ Autor ³ Fernando Godoy        ³ Data ³ 11/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se os campos obrigat¢rios foram digitados.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValCampCh                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ValCampCh(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)

Local lRet		:= .T.
Local aArea 	:= GetArea()

If Empty(cBanco)
	Tone(3000,1)
	// O Banco do cheque n„o foi informado. Informe-o / Aten‡Æo
	MsgStop(Oemtoansi(STR0079),Oemtoansi(STR0021))
	lRet := .F.
ElseIf Empty(cAgencia)
	Tone(3000,1)
	// A Agˆncia do cheque n„o foi informada. Informe-a / Aten‡Æo
	MsgStop(Oemtoansi(STR0080),Oemtoansi(STR0021))
	lRet := .F.
ElseIf Empty(cConta)
	Tone(3000,1)
	// A Conta do cheque n„o foi informada. Informe-a
	MsgStop(Oemtoansi(STR0081),Oemtoansi(STR0021))
	lRet := .F.
ElseIf Empty(cCheque)
	Tone(3000,1)
	// O N£mero do cheque n„o foi informado. Informe-o
	MsgStop(Oemtoansi(STR0082),Oemtoansi(STR0021))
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
±±³Fun‡„o    ³VerChDig  ³ Autor ³ Fernando Godoy        ³ Data ³ 18/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o cheque ja esta cadastrado                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VerChDig                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VerChDig(cBanco,cAgencia,cConta,cCheque,aDadosCheq,nParc)

Local cCheqCad := ""
Local nI       := 1
Local lRet     := .T.
Local aArea    := GetArea()
Local cCheqSEQ := cBanco + cAgencia + cConta + cCheque
Local cCheqDig := Alltrim(cBanco) + Alltrim(cAgencia) + Alltrim(cConta) +;
Alltrim(cCheque)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa se o cheque ja existe. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SEQ->( dbSetOrder(1) )
If SEQ->( dbSeek( cCheqSEQ ) ) 
	Tone(3000,1)
	// Este cheque j  se encontra no Sistema, verifique e informe novamente.
	// Aten‡Æo
	MsgStop(Oemtoansi(STR0143),Oemtoansi(STR0144))
	lRet := .F.
Else
	For nI := 1 to Len(aDadosCheq)
		cCheqCad := Alltrim(aDadosCheq[nI][2]) + Alltrim(aDadosCheq[nI][4]) +;
		Alltrim(aDadosCheq[nI][5]) + Alltrim(aDadosCheq[nI][3])
		If cCheqDig == cCheqCad .And. nParc <> nI
			Tone(3000,1)
			// Este cheque j  foi informado nesta venda, verifique e informe novamente.
			// Aten‡„o
			MsgStop(Oemtoansi(STR0145),Oemtoansi(STR0144))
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
±±³Fun‡„o    ³NextCheq  ³ Autor ³ Fernando Godoy        ³ Data ³ 28/02/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Avan‡a ou retrocede um Cheque.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Loja220                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function NextCheq(oCheckCh,nParc,lVolta,cBanco,cCheque,cAgencia,;
cConta,cRG,cTelefone,aDadosCheq,cCapBut2,lCheckCh,nVezes,oParc,oBanco,;
oAgencia,oConta,oCheque,oRg,oTelefone,oButton1,oButton2,lRet,lPrimeiro,;
lCheckTe,oCheckTe,cComp,oVlrCheq,nVlrCheq,oDtVenc,dDtVenc,nMoedaParc,aCheques)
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
		cBanco	:= aDadosCheq[nParc,2]
		cCheque	:= aDadosCheq[nParc,3]
		cAgencia := aDadosCheq[nParc,4]
		cConta	:= aDadosCheq[nParc,5]
		cRG		:= aDadosCheq[nParc,6]
		cTelefone:= aDadosCheq[nParc,7]
		lCheckTe := aDadosCheq[nParc,8]
		cComp := aDadosCheq[nParc,9]
		nVlrCheq   := aCheques[nParc,2]
		dDtVenc    := aCheques[nParc,1]
		nMoedaParc := aParcelas[nParc,11]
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
			cBanco	:= aDadosCheq[nParProx,2]
			cCheque	:= aDadosCheq[nParProx,3]
			cAgencia := aDadosCheq[nParProx,4]
			cConta	:= aDadosCheq[nParProx,5]
			cRG		:= aDadosCheq[nParProx,6]
			cTelefone:= aDadosCheq[nParProx,7]
			lCheckTe := aDadosCheq[nParProx,8]
			cComp := aDadosCheq[nParProx,9]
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
	cCapBut2   := STR0058					// &Confirma
	oButton2:cTitle := cCapBut2
Else
	cCapBut2   := Oemtoansi(STR0059) 	// "&Avan‡ar >"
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³LJDadosCh    ³ Autor ³ Mauro Mancio       ³ Data ³ 14/08/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Armazena os dados do cheque                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := LJDadosCh( [ <ExpA1> ] )                      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parâmetros³ [ <ExpA1> ] - Elemento 1 -> Número do Banco                ³±±
±±³Opcionais ³             - Elemento 2 -> Número da Agência              ³±±
±±³          ³             - Elemento 3 -> Número da Conta Corrente       ³±±
±±³          ³             - Elemento 4 -> Número do Cheque               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna       ³ ExpL1 -> Retorna um array com os dados armazenados...  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso          ³ LOJA010T                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJDadosCh( cBan,cAge,cCon,cChe )
Static aRetorno
if cBan<>Nil .AND. cAge<>Nil .AND. cCon<>Nil .AND. cChe<>Nil
	aRetorno:={}
	aadd(aRetorno,cBan)
	aadd(aRetorno,cAge)
	aadd(aRetorno,cCon)
	aadd(aRetorno,cChe)
else
	if aRetorno==Nil
		aRetorno:={}
		aadd(aRetorno,Space(FieldDic("EQ_BANCO",SD_FSIZE,"SEQ")))
		aadd(aRetorno,Space(FieldDic("EQ_AGENCIA",SD_FSIZE,"SEQ")))
		aadd(aRetorno,Space(FieldDic("EQ_CONTA",SD_FSIZE,"SEQ")))
		aadd(aRetorno,Space(FieldDic("EQ_NUM",SD_FSIZE,"SEQ")))
	endif
endif
Return aRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjGetForma³ Autor ³ Sergio Silveira       ³ Data ³16/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna um array com as formas de pagamento validas         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpA1 := LjGetForma( ExpC1 )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA140                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjGetForma( cModelo ) 

Local aFormas    := {} 
Local aFormasRet := {} 

DEFAULT cModelo  := "2" 
                       
AAdd( aFormas, { "1", STR0135        , "DINH" } )  // "Dinheiro" 
AAdd( aFormas, { "2", STR0136        , "CHEQ" } )  // "Cheque" 
AAdd( aFormas, { "3", STR0137        , "CCRD" } )  // "Cartao de credito"
AAdd( aFormas, { "4", STR0138        , "CDEB" } )  // "Cartao de debito"
AAdd( aFormas, { "5", STR0139        , "VALE" } )  // "Vale"
AAdd( aFormas, { "6", STR0140        , "FINA" } )  // "Financiado"
AAdd( aFormas, { "7", STR0141        , "CONV" } )  // "Convenio"

If cModelo == "1" 
	aFormasRet := aFormas 
ElseIf cModelo == "2" 	  
	AEval( aFormas, { |x| AAdd( aFormasRet, { x[1],x[2] } ) } ) 
EndIf 	

Return( aFormasRet ) 
 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjDescForm³ Autor ³ Sergio Silveira       ³ Data ³16/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Traz a descricao de uma forma de pagamento                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³LjDescForm( )                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA140                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjDescForm(cForma)

Local aFormas := LjGetForma("1") 
Local cDesc   := "Forma de pagamento invalida" 
Local nScan   := 0 

If !Empty( nScan := AScan( aFormas, { |x| x[1] == cForma } ) ) 
	cDesc := aFormas[ nScan, 2 ] 
EndIf 		

Return( cDesc )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjIsForma ³ Autor ³ Sergio Silveira       ³ Data ³16/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se o codigo da forma e o mnemonico conferem        ³±±
±±³          ³Ex : codigo forma "2" e mnemonico "CHEQ" ( cheques )        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := LjIsForma( ExpC1, ExpC2 )                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 -> Codigo da forma de pagamento     Ex: "2"           ³±±
±±³          ³ExpC2 -> Menmonico da forma de pagamento. Ex: "CHEQ"        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 -> .T. ou .F.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FIRST LOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjIsForma( cForma, cMneo ) 

Local aFormas := LjGetForma("1") 
Local lRet    := .F.  
Local nScan   := 0 

If !Empty( nScan := AScan( aFormas, { |x| x[1] == cForma } ) ) 
	lRet := aFormas[ nScan, 3 ] == cMneo 
EndIf 

Return( lRet ) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjCodForma³ Autor ³ Sergio Silveira       ³ Data ³23/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Traz o codigo da forma a partir do mnemonico                ³±±
±±³          ³Exemplo : Passa "CHEQ" e recebe "2"                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpC1 := LjDescForm( ExpC2 )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC2 -> Mnemonico da forma de pagamento. Ex: "CCRD"        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1 -> Codigo da forma de pagamento                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA140                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjCodForma(cMne)

Local aFormas    := LjGetForma("1") 
Local cCodForma  := "" 
Local nScan      := 0 

If !Empty( nScan := AScan( aFormas, { |x| x[3] == cMne } ) ) 
	cCodForma := aFormas[ nScan, 1 ] 
EndIf 		

Return( cCodForma )

