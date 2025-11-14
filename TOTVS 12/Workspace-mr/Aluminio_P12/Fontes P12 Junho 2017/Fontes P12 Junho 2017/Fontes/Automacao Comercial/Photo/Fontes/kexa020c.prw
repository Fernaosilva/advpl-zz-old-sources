#Include "Fivewin.ch"
#Include "KEXA020C.CH"                      
   
/*                                         
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ KEXA020C   ³ Autor ³ Almeida               ³ Data ³ 04/07/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Apenas gera todas Informacoes Necessarias para Impressao     ³ ±±
±±³          ³ de Um Cupom Nao Fiscal                                       ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³          ³ Funcao Chamda pelo Kexa020                                   ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 											                   ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA020C(aParcelas)
                                  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local _nPosProd   := 0
Local _nPosQuant  := 0
Local _nPosValIpi := 0
Local _nPosUnit   := 0
Local _nPosDesU   := 0
Local _nPosDesc   := 0
Local _nPosValIcm := 0
Local _nPosTes	  := 0
Local _nPosValIss := 0
Local _nPosGrade  := 0
Local _y          := 0 
Local _nPosVlritem := 0
Local _nPosDESCRI := 0
Local _nPosUM     := 0
Local _nPosCF     := 0
Local _nPosTABELA := 0
Local _nPosPRCTAB := 0
Local _nPosBaseIcm:= 0 
Local lRet        := .T.    
Local nY
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem Acols itens Vendidos       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nPosPA2P := aScan (aHeaderAnt,{|x| Upper(Alltrim(x[2])) == "PA2_PRODUT" })                        
Local nPosPA2Q := aScan (aHeaderAnt,{|x| Upper(Alltrim(x[2])) == "PA2_QUANT"  }) 
Local nPosPA2V := aScan (aHeaderAnt,{|x| Upper(Alltrim(x[2])) == "PA2_VRUNIT" })                        
              
Private aReceb   := Aclone(aParcelas)
Private aPosicoes:={}
Private aTELA[0][0],aGETS[0],aHeader[0],nUsado:=0,oGet,aCols:={},aCampos:={}
Private nPco     :=0
Private lFirst2  :=.F.
Private cOrcam   :="10000"  // teste
Private nVlracrs := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fechamento da Venda                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cNumOrc     := ""
Private cCliente    := SA1->A1_COD
Private cVendLoja   := SA3->A3_COD
Private nVlrTot     := nSinal
Private nDescloj    := 0
Private nVlrLiq     := nSinal
Private dDtlim      := dDataBase
Private nCondicao   := 1 
Private nIntervalo  := 0
Private nValorBase  := nSInal
Private cForma	    := GetMv( "MV_FORMPAD")
Private cCondicao   := GetMv( "MV_CONDPAD")+Space(3-Len(GetMv("MV_CONDPAD")))

Private cLoja       := SA1->A1_LOJA
Private lFinalVend  := .t.
Private lInclui     := .T.
Private lAltera     := .F.
Private nNumParcelas:= 1
Private nTxDescon   := 0
Private aCondicoes  := {}
Private cNroPCli    := CriaVar("L1_NROPCLI")
Private lgrade      := .F.
Private lPedido     := .F.
Private lTroca      := .F.
Private nFator      := 0
Private lUsouFator  := .f.
Private cAdmFator   := ""
Private nDescPer    := 0
Private nLiq        := 0
Private cNumSx8     := ""
Private cCombo      := "" 
Private n           := 0 
Private nTent       := 0
Private aItensGeral := {}     
Private cNumNota    := ""
Private cSerie      := xNumCaixa()
Private nNCCUSADA   := 0    
Private nNCCGERADA  := 0   
Private aImpVarSD2  := {} 
Private nTotalDesc  := 0
Private oEntrada,oNumParcelas,oFinanciado,oTxJuros,oComboAnt,oTxDescon,oget,oPgtos
Private nMoedacor   := 1
Private nDecs       := MsDecimais(nMoedaCor)
Private nValMerc    := 0
Private nTotalPerD  := 0
Private nCartao     := 0 
Private nConvenio   := 0
Private nVales      := 0
Private nJuros      := 0
Private cFormaPg	  := ""
Private nTaxaMoeda  := 0

// Extrutura Avendas
Private nPosItem	  := 1
Private nPosQuant   := 2
Private nPosProd	  := 3
Private nPosVlrTot  := 4
Private nPosDescr   := 5
Private nPosDesc	  := 6
Private nPosPerDes  := 7
Private nPosVlrUni  := 8
Private nPosLocal   := 9
Private nPosTes	  := 10
Private nPosUM 	  := 11
Private nPosTipo	  := 12
Private nPosIcms	  := 13
Private nPosIpi	  := 14
Private nPosIss	  := 15
Private nPosCF 	  := 16
Private nPosTabela  := 17
Private nPosBsIcms  := 18
Private nPosPrcTab  := 19
Private nPosBsIpi   := 20
Private nPosBsIss   := 21
Private aReceb      := Aclone(aParcelas)

Private nPosLoteCtl := 24
Private nPosNLote	  := 25
Private nPosLocaliz := 26
Private nPosnSerie  := 27
Private nPosBConta  := 28

Private nPosCols    := 0  //MARISOL
Private nPosRow     := 0   //MARISOL
Private cProdArg    := CriaVar("L2_PRODUTO") //MARISOL
Private cNFiscal    := Space(8)
Private aTributos   := {}
Private nVlrDesc    :=0   


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Caixa e de Cupom Fiscal  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lGaveta := !empty(LjGetStation("GAVETA"))
Private cConcomit 		:= "N" // Utilizada no como pagar e recebimento direto.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Caixa usa o CMC7	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lUsaCmc7:= !empty(LjGetStation("CMC7"))
Private aTabelas:= {{"1",0},;
{"2",0},;
{"3",0},;
{"4",0},;
{"5",0},;
{"6",0},;
{"7",0},;
{"8",0},;
{"9",0} }



If lFiscal .and. cPaisLoc == "BRA"
	// STR0003 "Aguarde, verificando a impressora fiscal..."
	LjMsgRun(OemToAnsi(STR0003),,{|| aIcms :=  LjSetAliq(),CLR_HRED } ) // Aguarde, verificando a impressora fiscal...
EndIf

Private nEntrada    :=nSinal 
Private nFinanciado :=0
Private nTxJuros    :=0
Private nTxDesc     :=0
Private cComboAnt2  :="" 
Private nParcelas   := len(aParcelas)
Private nTroco      := 0


/* se habilitar este trecho sera necessario tirar o filtro do SX2 como e feito no KEXA020D
dbSelectArea("Sx2")
dbSeek("SL2")
dbSelectArea("Sx3")
dbSeek( "SL2" )
While !Eof() .And. (x3_arquivo == "SL2")
	If X3USO(X3_USADO) .And. cNivel >= x3_nivel .And. alltrim(x3_campo)<>"L2_NUM"
		nUsado++
		
		cx3Valid:=X3_Valid
		If Alltrim(X3_Campo) == "L2_QUANT"
			cX3Valid:="LJWQTD()"
		Endif
		
		Aadd(aHeader,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, cx3valid,;
		x3_usado, x3_tipo, x3_arquivo } )

		Aadd( aCampos, x3_campo )
	EndIf
	dbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega posicoes dos campos do Acols ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(aPosicoes,{"L2_VRUNIT"  ,Ascan(aCampos,"L2_VRUNIT")})   //  1
AADD(aPosicoes,{"L2_VLRITEM" ,Ascan(aCampos,"L2_VLRITEM")})  //  2
AADD(aPosicoes,{"L2_VALDESC" ,Ascan(aCampos,"L2_VALDESC")})  //  3
AADD(aPosicoes,{"L2_DESC"    ,Ascan(aCampos,"L2_DESC   ")})  //  4
AADD(aPosicoes,{"L2_TES"     ,Ascan(aCampos,"L2_TES")})      //  5
AADD(aPosicoes,{"L2_VALICM"  ,Ascan(aCampos,"L2_VALICM")})   //  6
AADD(aPosicoes,{"L2_VALIPI"  ,Ascan(aCampos,"L2_VALIPI")})   //  7
AADD(aPosicoes,{"L2_VALISS"  ,Ascan(aCampos,"L2_VALISS")})   //  8
AADD(aPosicoes,{"L2_PRODUTO" ,Ascan(aCampos,"L2_PRODUTO")})  //  9
AADD(aPosicoes,{"L2_TABELA"  ,Ascan(aCampos,"L2_TABELA")})   // 10
AADD(aPosicoes,{"L2_QUANT"   ,Ascan(aCampos,"L2_QUANT")})    // 11
AADD(aPosicoes,{"L2_BASEICM" ,Ascan(aCampos,"L2_BASEICM")})  // 12
AADD(aPosicoes,{"L2_PRCTAB"  ,Ascan(aCampos,"L2_PRCTAB")})   // 13
AADD(aPosicoes,{"L2_LOCAL"   ,Ascan(aCampos,"L2_LOCAL" )})   // 14
AADD(aPosicoes,{"L2_ITEM"    ,Ascan(aCampos,"L2_ITEM"  )})   // 15
AADD(aPosicoes,{"L2_GRADE"   ,Ascan(aCampos,"L2_GRADE" )})   // 16

AADD(aPosicoes,{"L2_DESCRI"   ,Ascan(aCampos,"L2_DESCRI" )}) // 17
AADD(aPosicoes,{"L2_UM"       ,Ascan(aCampos,"L2_UM" )})     // 18
AADD(aPosicoes,{"L2_CF"       ,Ascan(aCampos,"L2_CF" )})     // 19
AADD(aPosicoes,{"L2_TABELA"   ,Ascan(aCampos,"L2_TABELA" )})     // 20
AADD(aPosicoes,{"L2_PRCTAB"   ,Ascan(aCampos,"L2_PRCTAB" )})     // 21
nPco                          := aPosicoes[13][2]


_nPosProd   := aPosicoes[ 9][2]
_nPosQuant  := aPosicoes[11][2]
_nPosValIpi := aPosicoes[ 7][2]
_nPosUnit   := aPosicoes[ 1][2]
_nPosDesU   := aPosicoes[ 3][2]
_nPosDesc   := aPosicoes[ 4][2]
_nPosValIcm := aPosicoes[ 6][2]
_nPosTes  	:= aPosicoes[ 5][2]
_nPosValIss := aPosicoes[ 8][2]
_nPosGrade  := aPosicoes[16][2]
_nPosBaseIcm:= aPosicoes[12][2]
_nPosVlritem:= aPosicoes[ 2][2]

_nPosDESCRI := aPosicoes[17][2]
_nPosUM     := aPosicoes[18][2]
_nPosCF     := aPosicoes[19][2]
_nPosTABELA := aPosicoes[20][2]
_nPosPRCTAB := aPosicoes[21][2]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o Get para facilitar na Gravacao                ³
//³ Esta Matriz e um Espelho da Utilizada na Venda Balcao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aItensVenda:={}
For _y = 1 to len(AcolsAnt) 
    DBSelectArea("SB1")
    DbSetorder(1)
    Dbseek(xFilial("SB1")+AcolsAnt[_Y][nPosPA2P])

    DBSelectArea("SB0")
    DbSetorder(1)
    Dbseek(xFilial("SB0")+AcolsAnt[_Y][nPosPA2P])

    DBSelectArea("SF4")
    DbSetorder(1)
    Dbseek(xFilial("SF4")+cTes)   // 

    n:=_Y 
    AADD(aCols,Array(Len(aHeader)+1))
    nLin                         := Len(aCols)
    aCols[nLin,_nPosProd]       := AcolsAnt[_Y][nPosPA2P]
    aCols[nLin,_nPosQuant]      := AcolsAnt[_Y][nPosPA2Q]
    aCols[nLin,_nPosValIpi]     := 0
    aCols[nLin,_nPosUnit]       := Iif(len(aNovoValor)= 0,0,aNovoValor[_Y]/AcolsAnt[_Y][nPosPA2Q])
    aCols[nLin,_nPosDesU]       := 0
    aCols[nLin,_nPosVlritem]    := Iif(len(aNovoValor)= 0,0,aNovoValor[_Y])
    aCols[nLin,_nPosDesc]       := 0
    aCols[nLin,_nPosTes]	      := cTes 
    aCols[nLin,_nPosGrade]      := "N" 

    aCols[nLin,Len(aHeader)+1] := .F.

    aCols[nLin,_nPosDESCRI]     := SUBSTR(SB1->B1_DESC,1,15)
    aCols[nLin,_nPosUM]         := SB1->B1_UM
    aCols[nLin,_nPosCF]         := SF4->F4_CF   //Classificacao FIscal
    aCols[nLin,_nPosTABELA]     := VERTAB(1)  // Numero da Tabela 
    aCols[nLin,_nPosPRCTAB]     := VERTAB(2)  // Valor da Tabela

    aCols[nLin,_nPosValIss]     := 0 
    aCols[nLin,_nPosValIcm]     := 0

    If cpaisloc == "BRA"
       aCols[nLin,_nPosBaseIcm]    := 0                
       aCols[nLin,_nPosValIpi]     := Lj010Ipi(,,,,"ACOLS",nLIN)  // Calcula IPI
       aCols[nLin,_nPosValIcm]     := Lj010Icms(nLIN)               // Calcula ICM
       aCols[nLin,_nPosValIss]     := Lj010Iss()                    // Calcula ISS
    Else
       aCols[nLin,_nPosValIpi]     := 0                             // Calcula IPI
       aCols[nLin,_nPosValIcm]     := 0                             // Calcula ICM
       aCols[nLin,_nPosValIss]     := 0                             // Calcula ISS
    Endif
     
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Array para acumular os itens para os calculos e grava‡oes ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    //Aadd( aItensVenda, { nItem, nQuant, Substr(cProduto,1,15), nVlrTotItem, cDescrProd,;
    //nDescItem, nPerDesItem, nVlrUnit, cLocal, cTes, cUm, cTipo,;  
    //nIcms, nIpi, nIss, cCF, cTabPad, nBsIcms, nVlrUnit, nBsIcms, nBsIcms, cSituacao, cVendLoja,;
    //cLoteCtl, cNLote, cLocaliz, cNSerie, cBConta  })

    Aadd( aItensVenda, { _y, aCols[nLin,_nPosQuant], Substr(SB1->B1_DESC,1,15), aCols[nLin,_nPosVlritem], Substr(SB1->B1_DESC,1,15),;
    0, 0, aCols[nLin,_nPosUnit], "", cTes, "", "",;  
    0, 0,0, "", aCols[nLin,_nPosTABELA], 0,0, 0,0, "", "",;
    "", "", "", "", "" })

Next _y


   if Len(aCols) = 0
     Return(.t.) 
   Endif   
*/


// Se o Parametro MV_IMFISC == "B" - Imprime Cupom Nao Fiscal, mas nao tiver sido incluido
// nenhum item no Envelope, nao e permitido imprimir um cupom fiscal sem item, portanto,
// sera emitido um cupom nao fiscal. - Kelly Christine.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³         Parametros utilizados para emissao do Cupom N Fiscal.      ³
//³                                                                    ³
//³[1]  nSinal -> Valor do Cupom                                       ³
//³[2]  aReceb -> Forma de Pagamento (Matriz com as formas de pagamento³
//³            [1,1]  ""                                               ³
//³            [1,2]  valor                                            ³
//³            [1,3]  Formas de Pagamento "CH,GetMv("MV_SIMB1")        ³
//³                                                                    ³
//³[3]  Terceiro Pagamento -> 1 Concomitancia   KEXA580                ³
//³                           2 Sinal           KEXA020                ³
//³                           3 Autenticacao    KEXA020                ³
//³                                                                    ³
//³[4]  Autenticacao      ->  "" nao Utiliza  ou o Conteudo da Autent. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// #define STR0011 "Aguarde a impressao do Cupom Nao Fiscal..."
LjMsgRun(OemToAnsi(STR0011),,{ || lRet := KEXF970(nSinal,aReceb,"2","",cEnvelope,SA1->A1_COD+" - "+SA1->A1_NREDUZ)})

return(lRet)



