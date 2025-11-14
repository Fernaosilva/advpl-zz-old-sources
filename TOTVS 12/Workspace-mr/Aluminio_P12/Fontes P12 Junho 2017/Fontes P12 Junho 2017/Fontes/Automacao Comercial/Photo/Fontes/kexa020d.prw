#Include "Fivewin.ch"
#Include "KEXA020D.CH"                      
/*                                         
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ KEXA020D   ³ Autor ³ Almeida               ³ Data ³ 04/07/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Grava todos os arquivos necessarios para impressao           ³ ±±
±±³          ³ do Cupom Fiscal                                              ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³          ³ Funcao Chamada pelo Kexa020                                  ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Parametro ³ ExpA1 - array com as parcelas                                ³ ±±
±±³          ³ ExpC2 - numero do orcamento do sinal                         ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 											        ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA020D(  aParcelas    ,cNumOrcam  )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local  ny  := 0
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

Local nPosPA2P 	  := aScan (aHeaderAnt,{|x| Upper(Alltrim(x[2])) == "PA2_PRODUT" })                        
Local nPosPA2Q    := aScan (aHeaderAnt,{|x| Upper(Alltrim(x[2])) == "PA2_QUANT"  }) 
Local nPosPA2V    := aScan (aHeaderAnt,{|x| Upper(Alltrim(x[2])) == "PA2_VRUNIT" })                        

Local cNumOrc	  := CriaVar("L1_NUM")
Local cMay
//Local cNumOrcAnt  := CriaVar("L1_NUM")
Local nTent       := 0
Local _nPosEnvelo:= 0, _nPosCliEnv := 0, _nPosLojEnv := 0
Local _cSX2Filtro := SX2->(DbFilter())
Local ny , nI

Private cTes      := GetMv("MV_SINATES")
Private cProduto  := GetMv("MV_SINAPRO")
Private aReceb    := Aclone(aParcelas)
Private aPosicoes := {}
Private nPco      := 0
Private lFirst2   := .F.
Private nVlracrs  := 0
Private aTELA[0][0],aGETS[0],aHeader[0],nUsado:=0,oGet,aCols:={},aCampos:={}
Private cCliente  := SA1->A1_COD
Private cVendLoja := cVend // cVend eh a variavel do GET da captacao de envelopes. //SA3->A3_COD
Private nVlrTot   := nSinal
Private nDescloj  := 0
Private nVlrLiq   := nSinal
Private dDtlim    := dDataBase
Private nCondicao := 1 
Private nIntervalo:= 0
Private nValorBase:= nSInal
Private cForma	  := SE4->E4_FORMA				 //	GetMv( "MV_FORMPAD") - Marcelo L. Hruschka
Private cCondicao := SE4->E4_CODIGO               // GetMv( "MV_CONDPAD")+Space(3-Len(GetMv("MV_CONDPAD"))) - Marcelo L. Hruschka
Private cLoja     := SA1->A1_LOJA
Private lFinalVend:= .T.
Private lInclui   := .T.
Private lAltera   := .F.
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
Private aItensGeral := {}     
Private cNumNota    := ""
Private cSerie      := xNumCaixa()
Private nNCCUSADA   := 0    
Private nNCCGERADA  := 0   
Private aImpVarSD2  := {} 
Private nTotalDesc  := 0
Private nMoedacor   := 1
Private nDecs       := MsDecimais(nMoedaCor)
Private nValMerc    := 0
Private nTotalPerD  := 0
Private nCartao     := 0 
Private nConvenio   := 0
Private nVales      := 0
Private nJuros      := 0
Private cFormaPg	  := ""
Private nTaxaMoeda  := Criavar("M2_MOEDA1")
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
Private aPgtos      := Aclone(aParcelas)
Private nAliqIcms   := 0
Private nEl         := 0
Private n           := 0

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
Private nVlrDesc    := 0   
Private oEntrada,oNumParcelas,oFinanciado,oTxJuros,oComboAnt,oTxDescon,oget,oPgtos
Private aImpVarSF2  := {}, aImpVarSD2 := {0,0,0,0,0,{}}
Private aHeaderSL2  := {}
Private aHeaderSL1  := {}
Private aHeaderSF2  := {}
Private aHeaderSD2  := {}
Private aColsSL2    := Array(99,10)
Private aImpCusto   := {}, aImpVarDup := {}
Private nValTotIV   := 0, nValBaseIV := 0, nTotBaseImp := 0, nItemIV := 0


Private cTipo        := "N"
Private aDescontos   := {}
Private cSerie       := xNumCaixa()
Private cEspecie     := CriaVar("L2_SERIE")
Private lExibeNF     := .T.
	
PRIVATE lLancPad10 := lLancPad20 := .F.
PRIVATE nHdlPrv    := 1, cLoteFat := "", nTotal := 0
PRIVATE lGeraLanc, lDigita, lJunta
Private cNumNota     := CriaVar("L2_DOC")    
Private cNumPdv	:= Space(10)
Private aIcms		:= { }
Private lGaveta := !empty(LjGetStation("GAVETA"))
Private cConcomit 		:= "N" // Utilizada no como pagar e recebimento direto.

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
Private cCalcImpV  := GetMV("MV_GERIMPV")
Private nEntrada    :=nSinal 
Private nFinanciado :=0
Private nTxJuros    :=0
Private nTxDesc     :=0
Private cComboAnt2  :="" 
Private nParcelas   := len(aParcelas)
Private nTroco      := 0
If Upper(Alltrim(FunName())) # "LOJA010"		//variaveis para controle do frete que devem ser inicializadas qdo nao for venda balcao
	Private L1_TRANSP
	Private L1_ENDCOB
	Private L1_ENDENT
	Private L1_TPFRET
	Private L1_BAIRROC
	Private L1_CEPC
	Private L1_MUNC
	Private L1_ESTC
	Private L1_BAIRROE
	Private L1_CEPE
	Private L1_MUNE
	Private L1_ESTE
	Private L1_FRETE
	Private L1_SEGURO
	Private L1_PLIQUI
	Private L1_PBRUTO
	Private L1_DESPESA
	Private L1_ESPECIE
	Private L1_VOLUME
	Private L1_MARCA
	Private L1_NUMERO
	Private L1_PLACA
	Private L1_UFPLACA
EndIf             
Private L1_FRETE:=0
Private L1_SEGURO:=0
Private L1_DESPESA:=0
Private cCliEntrega := ""
Private cLojEntrega := ""

DEFAULT cNumOrcam   := Space(TamSX3("L1_NUM")[1])
  
cNumSX8 := cNumOrc

// Caso o SXE e o SXF estejam corrompidos cNumOrc estava se repetindo.
cMay := Alltrim(xFilial("SL1"))+cNumOrc
FreeUsedCode()
SL1->(dbSetOrder(1))
// Se dois orcamentos iniciam ao mesmo tempo a MayIUseCode impede que ambos utilizem o mesmo numero.
While SL1->(dbSeek(xFilial("SL1")+cNumOrc)) .Or. !MayIUseCode(cMay)
	if ++nTent > 20
		MsgStop(OemToAnsi(STR0046))  //"Impossivel gerar numero sequencial de orcamento correto."		
		exit
	Endif
	ConfirmSx8()
	cNumOrc    := CriaVar("L1_NUM")
	cNumOrcAnt := cNumOrc                      	
	cNumSX8    := cNumOrc
	FreeUsedCode()
	cMay := Alltrim(xFilial("SL1"))+cNumOrc
Enddo

For nY = 1 to len(aPgtos)
    aPgtos[nY][4] := aPgtos[nY][11]  //Moeda da parcela
    If cPaisLoc != "BRA"
       aPgtos[nY][5] := dDatabase       //Data de emissao dos recebimentos
    EndIf   
Next


If cPaisLoc != "BRA"
   aImpVarSF2 := {}
   aImpVarSD2 := {0,0,0,0,0,{}}
	
   aHeaderSL2 := { "L2_BASIMP1", "L2_VALIMP1", "L2_BASIMP2", "L2_VALIMP2",;
					"L2_BASIMP3", "L2_VALIMP3", "L2_BASIMP4", "L2_VALIMP4",;
					"L2_BASIMP5", "L2_VALIMP5", "L2_BASIMP6", "L2_VALIMP6",;
					"L2_BASIMP7", "L2_VALIMP7", "L2_BASIMP8", "L2_VALIMP8",;
					"L2_BASIMP9", "L2_VALIMP9" }
	
    aHeaderSL1 := { "L1_BASIMP1", "L1_VALIMP1", "L1_BASIMP2", "L1_VALIMP2",;
	 				 "L1_BASIMP3", "L1_VALIMP3", "L1_BASIMP4", "L1_VALIMP4",;
					 "L1_BASIMP5", "L1_VALIMP5", "L1_BASIMP6", "L1_VALIMP6",;
					 "L1_BASIMP7", "L1_VALIMP7", "L1_BASIMP8", "L1_VALIMP8",;
					 "L1_BASIMP9", "L1_VALIMP9" }

	aHeaderSF2 := { "F2_BASIMP1", "F2_VALIMP1", "F2_BASIMP2", "F2_VALIMP2",;
				 	 "F2_BASIMP3", "F2_VALIMP3", "F2_BASIMP4", "F2_VALIMP4",;
					 "F2_BASIMP5", "F2_VALIMP5", "F2_BASIMP6", "F2_VALIMP6",;
					 "F2_BASIMP7", "F2_VALIMP7", "F2_BASIMP8", "F2_VALIMP8",;
					 "F2_BASIMP9", "F2_VALIMP9" }
	
	aHeaderSD2 := { "D2_BASIMP1", "D2_VALIMP1", "D2_BASIMP2", "D2_VALIMP2",;
					 "D2_BASIMP3", "D2_VALIMP3", "D2_BASIMP4", "D2_VALIMP4",;
					 "D2_BASIMP5", "D2_VALIMP5", "D2_BASIMP6", "D2_VALIMP6",;
					 "D2_BASIMP7", "D2_VALIMP7", "D2_BASIMP8", "D2_VALIMP8",;
					 "D2_BASIMP9", "D2_VALIMP9" }
	
	aColsSL2   := Array(99,10)
	aImpCusto  := {}
	aImpVarDup := {}
	nValTotIV  := 0
	nValBaseIV := 0
	nTotBaseImp:= 0
	nItemIV    := 0


EndIf


iF alltrim(cTes) = "" 
   MsgInfo(OemToAnsi(STR0004))     // "Favor criar o parametro MV_SINATES antes de Prosseguir"
   return .F.
Endif   
iF alltrim(cProduto) = "" 
   MsgInfo(OemToAnsi(STR0013))     // "Favor criar o parametro MV_SINAPRO antes de Prosseguir"
   return .F.
Endif   

If	cTipoi == "R" 
	DbSelectArea("PA1")
	DbSetOrder(1)
	If dbSeek(xFilial("PA1") + cEnvelope + cCodCli + cLoja)
		MsgAlert(OemToAnsi(STR0036))
		//"Este envelope esta sendo precificado em outra estacao. Verifique!"
		_lNaoGer := .F.
		Return(.F.)
	EndIf
EndIf

If ! cPaisLoc == "BRA"			//Chile e Mexico

	nPosCols := 0  //MARISOL
	nPosRow  := 0   //MARISOL
	
	cProdArg  := CriaVar("L2_PRODUTO") //MARISOL
	cNFiscal  := Space(8)


    nTaxaMoeda:=SL1->L1_TXMOEDA
    
    If SL1->(FieldPos("L1_TXMOEDA")) > 0
		nTaxa     := nTaxamoeda
	Else
		nTaxa     := 1
	EndIf
	Private cTipo        := "N"
	Private aDescontos   := {}
	Private cSerie       := xNumCaixa()
	Private cEspecie     := CriaVar("L2_SERIE")
	Private lExibeNF     := .T.
	
	PRIVATE lLancPad10 := lLancPad20 := .F.
	PRIVATE nHdlPrv    := 1, cLoteFat := "", nTotal := 0
	PRIVATE lGeraLanc, lDigita, lJunta
    
    If cPaisLoc == "ARG"
	   Private cNumNota     := CriaVar("L2_DOC")    
    EndIf

    AjustaSX1()
    pergunte("LJA010",.F.)
    lDigita   := (mv_par01==1)
    lJunta    := (mv_par02==1)
    lGeraLanc := (mv_par03==1)
    lFiscal   := (mv_par04==2)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Credito de Estoque / Debito de C.M.V.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lLancPad10:=VerPadrao("610")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Credito de Impuestos                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lLancPad20:=VerPadrao("620")
	
	If !lGeraLanc
		lLancPad10 := .F.
		lLancPad20 := .F.
	Endif
	
	If lLancPad10 .or. lLancPad20
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  Posiciona numero do lote para lancamentos do fatur. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SX5")
		dbSeek(cFilial+"09FAT")
		
		cLoteFat:=IIF(Found(),Trim(X5Descri()),"FAT ")
		nHdlPrv :=HeadProva(cLoteFat,"LOJA010",Subs(cUsuario,7,6),@cArquivo)
	Endif
	
	If nHdlPrv <= 0
		HELP(" ",1,"HDLNAOGERA")
		Return( .T. )
	Endif
endif


Private cNumPdv	:= Space(10)
Private aIcms		:= { }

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

If cPaisLoc != "BRA"			//Chile e Mexico
	Private cCalcImpV  := GetMV("MV_GERIMPV")
	cEspecie := "NF"
	lFiscal := .F.
EndIf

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


dbSelectArea("Sx2") 
Set Filter to
DbSetOrder(1)
dbSeek("SL2")
dbSelectArea("Sx3")
DbSetOrder(1)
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
AADD(aPosicoes,{"L2_ENVELO"   ,Ascan(aCampos,"L2_ENVELO" )})     // 22
AADD(aPosicoes,{"L2_CLIENV"   ,Ascan(aCampos,"L2_CLIENV" )})     // 23
AADD(aPosicoes,{"L2_LOJENV"   ,Ascan(aCampos,"L2_LOJENV" )})     // 24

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
_nPosEnvelo := aPosicoes[22][2]
_nPosCliEnv := aPosicoes[23][2]
_nPosLojEnv := aPosicoes[24][2]


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o Get para facilitar na Gravacao                ³
//³ Esta Matriz e um Espelho da Utilizada na Venda Balcao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aItensVenda:={}

DBSelectArea("SF4")
DbSetorder(1)
If !Dbseek(xFilial("SF4")+cTes)  
	//	#define STR0016 "O Tes "
	//	#define STR0017 " indicado no Parametro MV_SINATES nao esta cadastrado no Cadastro de Tes..."
	MsgInfo(STR0016+" "+cTes+" "+STR0017)
   DbSelectArea("SX2")
   Set Filter to &(_cSX2Filtro)	
   Return(.f.)
Endif

DBSelectArea("SB1")
DbSetorder(1)
If !Dbseek(xFilial("SB1")+cProduto)
	//	#define STR0014 "O produto "
	//	#define STR0015 " indicado no Parametro MV_SINAPROD nao esta cadastrado no Cadastro de Produtos..."
	MsgInfo(STR0014+" "+cProduto+" "+STR0015)
	DbSelectArea("SX2")
	Set Filter to &(_cSX2Filtro)	
   Return(.f.)
Endif

/* RETIRADO JA QUE O CAMPO B1_TS PODERA ESTAR VAZIO, MAS SEMPRE SERA CONSIDERADO O TES DO MV_SINATES
If SB1->B1_TS # cTes
	//#define STR0018 "O Tes utilizado pelo sinal esta Incorreto conforme informado pelo parametro MV_SINATES.."
  MsgInfo(STR0018)
	DbSelectArea("SX2")
	Set Filter to &(_cSX2Filtro)  
   Return(.f.)
Endif
*/

DBSelectArea("SB0")
DbSetorder(1)
Dbseek(xFilial("SB0")+cProduto)
	
dbSelectArea("SA3")
dbSetOrder(1)
If !dbSeek(xFilial("SA3")+cVend)
	ljCriaCli("vend")
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao e preciso se preocupar com o calculo de impostos para ³
//³ os outros paises.  Pois o imposto e calculado pelo Tes    ³
//³ durante o processo gravacao                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    

// Verifico se o valor do sinal e diferente de Zero
if nGMatriz # 0

	AADD(aCols,Array(Len(aHeader)+1))
	nLin                         := Len(aCols)
	aCols[nLin,Len(aHeader)+1] := .F.
	aCols[nLin,_nPosProd]       := cProduto
	aCols[nLin,_nPosQuant]      := 1
	aCols[nLin,_nPosUnit]       := nGMatriz
	aCols[nLin,_nPosDesU]       := 0
	aCols[nLin,_nPosVlritem]    := nGMatriz
	aCols[nLin,_nPosDesc]       := 0
	aCols[nLin,_nPosTes]	        := cTes
	aCols[nLin,_nPosGrade]      := "N"
	
	aCols[nLin,_nPosDESCRI]     := cEnvelope+"-"+SB1->B1_DESC
	aCols[nLin,_nPosUM]         := SB1->B1_UM
	aCols[nLin,_nPosCF]         := SF4->F4_CF             //Classificacao FIscal
	aCols[nLin,_nPosTABELA]     := "0"         //VERTAB(1)  // Numero da Tabela
	aCols[nLin,_nPosPRCTAB]     := nGMatriz    //VERTAB(2)  // Valor da Tabela
	
	aCols[nLin,_nPosEnvel]	 	  := cEnvelope
	aCols[nLin,_nPosCliEnv] 	  := cCodCli
	aCols[nLin,_nPosLojEnv] 	  := cLoja
	
	
	If cPaisLoc == "BRA"		               //Brasil
		aCols[nLin,_nPosBaseIcm] := nGMatriz
		aCols[nLin,_nPosValIpi]  := Lj010Ipi(,,,,"ACOLS",nLIN)  // Calcula IPI
		nEl         := nLIN
		n           := nLin
		aCols[nLin,_nPosValIcm]  := Lj010Icms(nEl)              // Calcula ICM
		aCols[nLin,_nPosValIss]  := Lj010Iss()                  // Calcula ISS
	Endif
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Array para acumular os itens para os calculos e grava‡oes ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aItensVenda, { 1 , 1 , aCols[nLin,_nPosDESCRI] , aCols[nLin,_nPosVlritem], aCols[nLin,_nPosDESCRI],;
	0, 0, nSinal , "", cTes, "", "",;
	0, 0, 0, "", aCols[nLin,_nPosTABELA], 0, 0, 0, 0, "", "",;
	"", "", "", "", "", 0, 0 })
Endif


If lGMatriz
	For ny:= 1 to len(aEnvelope)
		AADD(aCols,Array(Len(aHeader)+1))
		nLin                         := Len(aCols)
		nEl                          := Len(aCols)
		n                            := Len(aCols)
		aCols[nLin,Len(aHeader)+1] := .F.
		aCols[nLin,_nPosProd]       := cProduto
		aCols[nLin,_nPosQuant]      := 1
		aCols[nLin,_nPosUnit]       := aEnvelope[ny,9]
		aCols[nLin,_nPosDesU]       := 0
		aCols[nLin,_nPosVlritem]    := aEnvelope[ny,9]
		aCols[nLin,_nPosDesc]       := 0
		aCols[nLin,_nPosTes]	        := cTes
		aCols[nLin,_nPosGrade]      := "N"
		
		aCols[nLin,_nPosDESCRI]     := aEnvelope[ny,1]+"-"+SB1->B1_DESC
		aCols[nLin,_nPosUM]         := SB1->B1_UM
		aCols[nLin,_nPosCF]         := SF4->F4_CF          //Classificacao FIscal
		aCols[nLin,_nPosTABELA]     := "0"                 //VERTAB(1)  // Numero da Tabela
		aCols[nLin,_nPosPRCTAB]     := aEnvelope[ny,9]    //VERTAB(2)  // Valor da Tabela

		aCols[nLin,_nPosEnvel]	 	  := aEnvelope[ny,1]
		aCols[nLin,_nPosCliEnv] 	  := aEnvelope[ny,6]
		aCols[nLin,_nPosLojEnv] 	  := aEnvelope[ny,10]
		
		If cPaisLoc == "BRA"		                  //Brasil
			aCols[nLin,_nPosBaseIcm] := aEnvelope[ny,9]
			aCols[nLin,_nPosValIpi]  := Lj010Ipi(,,,,"ACOLS",nLIN)  // Calcula IPI
			aCols[nLin,_nPosValIcm]  := Lj010Icms(nEl)             // Calcula ICM
			aCols[nLin,_nPosValIss]  := Lj010Iss()                  // Calcula ISS
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Array para acumular os itens para os calculos e grava‡oes ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aadd( aItensVenda, { 1 , 1 , aCols[nLin,_nPosDESCRI] , aCols[nLin,_nPosVlritem], aCols[nLin,_nPosDESCRI],;
		0, 0, nSinal , "", cTes, "", "",;
		0, 0, 0, "", aCols[nLin,_nPosTABELA], 0, 0, 0, 0, "", "",;
		"", "", "", "", "", 0, 0 })
	Next ny
Endif

	

if cPaisloc == "BRA"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a tributa‡„o dos itens ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to Len( aItensVenda )
		// Posiciona no TES do produto.
		SF4->( dbSeek( xFilial("SF4") + aItensVenda[nI][nPosTes] ) )
		
		// Proporcionaliza o desconto no total
		If nTotalDesc > 0
			nDescPro  := NoRound(nTotalDesc*(aItensVenda[nI][nPosVlrTot] /(nValorBase+nTotalDesc)),2)
			nSomaDesc += nDescPro
			If nI == Len( aItensVenda ) //ultimo registro soma diferen‡a se houver
				If Str(nTotalDesc,12,2) <> Str(nSomaDesc,12,2)
					nDescPro += nTotalDesc - nSomaDesc
				EndIf
			EndIf
		Else
			nDescPro := 0
		EndIf
		
		// Valor total do item sem tributos.
		nVlrTab := (aItensVenda[nI][nPosPrcTab] * aItensVenda[nI][nPosQuant]) - ;
		aItensVenda[nI][nPosDesc]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso exita IPI, calcula... ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If Upper(SF4->F4_IPI) == "S"
			SB1->(dbSeek( xFilial("SB1") + aItensVenda[nI][nPosProd] ))
			nAliqIpi 	:= SB1->B1_IPI
			// Verifica se existe base Reduzida
			nBsIpi := nVlrTab * Iif(SF4->F4_BASEIPI > 0,SF4->F4_BASEIPI/100,1)
			If nDescPro > 0 .And. cIpiBrut == "N"
				nBsIpi -= nDescPro
			EndIf
			aItensVenda[nI][nPosBsIpi] := nBsIpi
			aItensVenda[nI][nPosIpi]	:= ( nBsIpi * nAliqIpi ) /100
			//aRetorno[1] += aItensVenda[nI][nPosIpi]
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso exista ISS, calcula base de ISS... ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Upper(SF4->F4_ISS) == "S"
			aItensVenda[nI][nPosBsIcms] := nVlrTab
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso exista Icms, calcula... ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Upper(SF4->F4_ICM) == "S"
			// Verifica se existe base Reduzida
			nBsIcms := nVlrTab
			If nDescPro > 0
				nBsIcms -= nDescPro
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Acrescimo Financeiro         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nJuros > 0
				nBsIcms := nBsIcms + (nBsIcms * nJuros / 100)
			EndIf
			
			// Caso o Ipi incida na Base de Icms incrementa.
			If Upper(SF4->F4_INCIDE) == "S"
				nBsIcms += aItensVenda[nI][nPosIpi]
			EndIf
			nBsIcms *= Iif(SF4->F4_BASEICM > 0,SF4->F4_BASEICM/100,1)
			
         nEl         := nI
         n           := nI
			/*
			nAliqIcms	:= Lj220VerIcm( nEl )
			aItensVenda[nI][nPosBsIcms] := nBsIcms
			aItensVenda[nI][nPosIcms]	 := NoRound(( nBsIcms * nAliqIcms ) /100,2)
			aRetorno[2] 					 += (nBsIcms * nAliqIcms ) /100
			nSomaAliq						 += aItensVenda[nI][nPosIcms]
			If aRetorno[2] - nSomaAliq >= Abs(0.01)
				aItensVenda[nI][nPosIcms] += NoRound(aRetorno[2] - nSomaAliq)
				nSomaAliq					  += NoRound(aRetorno[2] - nSomaAliq)
			EndIf
			If nI == Len( aItensVenda ) //ultimo registro soma diferen‡a se houver
				If Str(aRetorno[2],12,2) <> Str(nSomaAliq,12,2)
					aItensVenda[nI][nPosIcms] += aRetorno[2] - nSomaAliq
				EndIf
			EndIf
         */

		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso exita Iss, calcula... ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Upper(SF4->F4_ISS) == "S"
			SB1->(dbSeek( xFilial("SB1") + aItensVenda[nI][nPosProd] ))
			nAliqIss   := SB1->B1_ALIQISS
			nBsIss := nVlrTab
			If nDescPro > 0
				nBsIss -= nDescPro
			EndIf
			aItensVenda[nI][nPosBsIss] := nBsIss
			aItensVenda[nI][nPosIss]	:= ( nBsIss * nAliqIss ) /100
			//aRetorno[3] += aItensVenda[nI][nPosIss]
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso nao seja sujeito a tributo apenas zera os valores ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Upper(SF4->F4_IPI) <> "S" .And. Upper(SF4->F4_ICM) <> "S"  .And.;
			Upper(SF4->F4_ISS) <> "S"
			aItensVenda[nI][nPosBsIcms] := 0
			aItensVenda[nI][nPosIcms]	 := 0
			//aRetorno[2] += aItensVenda[nI][nPosIcms]
		EndIf
	Next nI
Endif
           

Lj010CbPag(@aCondicoes)


lRet:= Kx020DGrLoj(cNumOrc,cCliente,cVendLoja,nVlrTot,nDescloj,;
                  nVlrLiq,dDtlim,nCondicao,nEntrada,nFinanciado,nTxJuros,nTxDesc,;
                  nParcelas,nIntervalo,nValorBase,cForma,cCondicao,aPgtos,nCheck,;
                  lCheck3,cLoja,oGet,lFinalVend,lInclui,lAltera,aCondicoes,oPgtos,;
                  cCombo,oEntrada,oNumParcelas,oFinanciado,nNumParcelas,oTxJuros,;
                  cComboAnt2,nTxDescon,oTxDescon,cNroPCli,nFator,lUsouFator,cAdmFator,;
                  nDescPer,nLiq,nTroco,cNumSx8,,,,,,,,,,,,,,,,,@cNumOrcam)

DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)
                                        
Return (lRet)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Kx020DGrLo³ Autor ³ Wagner Xavier 	    ³ Data ³    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chama todas as funcoes de gravacao						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Kx020DGrLoj() 								    		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³LOJA010									    			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Function Kx020DGrLoj(cNumOrc,cCliente,cVendLoja,nVlrTot,nDescloj,;
nVlrLiq,dDtlim,nCondicao,nEntrada,nFinanciado,nTxJuros,nTxDesc,;
nParcelas,nIntervalo,nValorBase,cForma,cCondicao,aPgtos,nCheck,;
lCheck3,cLoja,oGet,lFinalVend,lInclui,lAltera,aCondicoes,oPgtos,;
cCombo,oEntrada,oNumParcelas,oFinanciado,nNumParcelas,oTxJuros,;
cComboAnt2,nTxDescon,oTxDescon,cNroPCli,nFator,lUsouFator,cAdmFator,;
nDescPer,nLiq,nTroco,cNumSx8,oGetOrca,aCpoEnchoice,lKEXF540,oVlrImpos,nTipoJur,;
oTipoJuros,cTipoJuros,oCombo,oIntervalo,cLJDTORC,lLJDTOrc,aMoedas,oVlrTotVen,;
cLjArq,aCloaCols,nHandle,cNumOrcam)

Local lOk		:= .T.
Local lSL4Ok	:= .F.
Local lContinua:= .T.
Local i					  //tef
Local nTEfCh	:= 0	  //tef
Local nTefCD	:= 0	  //tef
Local nTefCC	:= 0	  //tef
Local nTefCCb	:= 0	  //tef
Local aTEfCh	:= {}  //tef
Local aTefCD	:= {}  //tef
Local aTefCC	:= {}  //tef
Local aTefCCb	:= {}  //tef
Local cTefCard := ""   //tef
Local cTefAdm	:= ""   //tef
Local lCartao	:= .F. //tef
Local lRet		:= .T.
Local lInfChq  := GetMv("MV_INFCHEQ")
Local nTaxaMoeda := 1
Local cLjDtOrc := "N"
Local lLjDtOrc := .F.
Local aMoedas  := {}
Local nTipoJur  := 1

Local cTipoDocCF:= ""  
Local cNumDocCF := ""
Local cClienteCF:= ""
Local cEnderCF  := ""
Local cTipoCI   := ""  
Local _nX

Private lTefOk := .F. //tef
Private nLjValPis := 0 // Inicializada somente porque esta sendo usada na rotina Lj010Grava()
Private nLjValCof := 0 // Inicializada somente porque esta sendo usada na rotina Lj010Grava()
Private nLjValCSL := 0 // Inicializada somente porque esta sendo usada na rotina Lj010Grava()
Private aPisCofCsl := {} // Inicializada somente porque esta sendo usada na rotina Lj010Dados()

/*
  Padrao --> LOJA010B.PRW
  nVlrLiq := Round(nTotItem  - nDescloj,nDecs)
  nVlrTot := nTotItem
  aImps   :=      RoteiroCalc(oVlrTotVen,oVlrLiq,nVlrTot,nVlrLiq,nValorBase,nDescLoj)
*/

If cPaisLoc <> "BRA"
   Private lVendaRapida := .T.
   Private aImps := RoteiroCalc(nVlrTot)     
   Private aImpsSF2 := {}  //Compatibilizacao com FechaSF2(LojxFuna)
   For _nX := 1 to Len(aImps) 
      AAdd(aImpsSF2,aClone(aImps[_nX]))  
   Next _nX
   Private nDecimais := MsDecimais(nMoedaCor)   
Endif

Private aCpoEnchoiche := {}
Private cBlCred

//Essa funcao será utilizada dentro da funcao LjGrava() logo abaixo
Private L1_VEND := cVendLoja

DEFAULT cNumOrcam   := Space(TamSX3("L1_NUM")[1])

//Compatililizacao com LOJA010D - BOPS 78876
For _nX := 1 to Len(aReceb)
   If Len(aReceb[_nX]) <= 11 
      Aadd(aReceb[_nX],CriaVar("L4_MESACTA"))
      Aadd(aReceb[_nX],CriaVar("L4_ANOACTA"))
      Aadd(aReceb[_nX],CriaVar("L4_TIPOCHQ"))
      Aadd(aReceb[_nX],CriaVar("L4_CGC"))
      Aadd(aReceb[_nX],CriaVar("L4_NOMECLI"))
      Aadd(aReceb[_nX],CriaVar("L4_SERCHQ"))
      Aadd(aReceb[_nX],CriaVar("L4_COMP"))      
   EndIf
Next _nX
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava  SL1 e SL2  - informacoes do Orcamento            	 ³
//³ Recalcula os Impostos em Funcao do TES - Vindo do parametro ³
//³ MV_SINATES                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  !Lj010Grava(@cNumOrc,cCliente,cVendLoja,nVlrTot,nDescloj,nVlrLiq,;
	dDtlim,cLoja,nCheck,lCheck3,cNroPCli, nValorBase,nDescPer,nLiq,;
	lFinalVend,lInclui,aCpoEnchoiche,cLJDTORC,lLJDTOrc,aMoedas,0)
	Return .f.
Endif

                   

If ALLTRIM(cIMFISC) $ "D|E|F"  //  Somente efetuar a Gravacao do SL1/SL2
   If __lSX8
      ConfirmSX8()
   EndIf	     	
   
   //Grava o numero do orcamento do sinal para mostrar a mensagem ao usuario
   cNumOrcam  := SL1->L1_NUM
                   
   RETURN(.T.)    			//  NAO FAZ A GRAVACAO DOS OUTROS ARQUIVOS.
Endif   


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava SL1 - Informacoes da condicao negociada	         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lj010GrCond(nCondicao,nEntrada,nFinanciado,nTxDesc,;
            nParcelas,nIntervalo,nValorBase,cForma,cCondicao,;
            nDescloj,nFator,lUsouFator,cAdmFator,nTipoJur)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava  SL4 - informacoes do arquivo de forma de pagamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lSL4Ok := Kx020DGrSL4(aPgtos,cNumOrc)


If !lSL4Ok
	lFinanlVend := .F.
EndIf

//Verifica se algumas das parcelas ‚ cartÆo de cr‚dito ou cartÆo de d‚bito
For i:= 1 To Len(aPgtos)
	If AllTrim(aPgtos[i][3]) $ "CC;CD" .or. ((cTipTEF == "DISCADO" .or. GETMV("MV_TEFVERS")=="03.00") .and. AllTrim(aPgtos[i][3]) == "CH" .and. GetMv("MV_TEFGRT") == "S")
		lCartao:= .T.
		Exit
	EndIf
Next i

If lUsaTef .and. lFinalVend .And. lCartao .And. cTipTEF $ "DEDICADO;DISCADO"
	
	aParcTef := aClone(aPgtos)
	lTefOk := LOJA010T( "V" , ,aReceb)
	If ! Valtype(lTefOK) == "L"
		lTefOK := .F.
	ElseIf ! lTefOK
		LOJA010T("F","N")
		lFinalVend := .F.
		Return (.F.)
	Endif
	If ! lTefOk
		lContinua := LojaOk("Continua Manualmente?")
		SetKEY(15,oBtOk:bAction)
		SetKEY(24,oBtCan:bAction)
	EndIf
EndIf

lOk := lj010Dados(nEntrada,nFinanciado,nDescloj,cForma,nValorBase,;
        nCheck,lUsouFator,cNumOrc,nTxDescon,nDescPer,nLiq,nTroco,cCombo,cTipoDocCF,;
		cNumDocCF,cClienteCF,cEnderCF,cTipoCI,cCliente,cLoja,cLjArq,aCloaCols,nHandle,;
		cCondicao)
		
If !lOk
	lFirst3 := .T.
	If __lSx8
		ConfirmSx8()
	EndIf
	//"Atencao! Os dados referentes ao recebimento do sinal nao foram gravados " 	
	//"devido ao cancelamento da tela de numeracao do documento. Estorne o envelope " 		
	//"e cadastre novamente!" 	
	MsgStop(STR0037+chr(13)+STR0038+chr(13)+STR0039)
	Return .F.
ElseIf __lSX8
   ConfirmSX8()
EndIf
FreeUsedCode()
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a funcao de impressao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk .And. lFinalVend
	Kx020DImp(nCheck,lCheck3,cCondicao,nValorBase,nTroco)
EndIf

Return lContinua
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Kx020DGrSL³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 18/09/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Grava informacoes da forma de pagamento - arq SL4			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³LOJA010																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   
Function Kx020DGrSL4(aPgtos,cNumOrc)

Local nCont := 1
Local nDecs 

dbSelectArea( "SL4" )
dbsetorder( 1 )
dbSeek(cFilial + cNumOrc)

If Empty(Len(aPgtos))
	Return .F.
EndIf

While .T.
    nDecs := MsDecimais(aPgtos[nCont][4])
	If cFilial == SL4->L4_FILIAL .And. cNumOrc == SL4->L4_NUM .And. !Eof()
		Reclock("SL4")
	Else
		Reclock("SL4",.T.)
		Replace L4_NUM With cNumOrc
	EndIf
	Replace SL4->L4_FILIAL	 With cFilial
	Replace SL4->L4_DATA 	 With aPgtos[nCont][1]
	Replace SL4->L4_VALOR	 With Round(aPgtos[nCont][2],nDecs)
	Replace SL4->L4_FORMA	 With aPgtos[nCont][3]
	If cPaisLoc <> "BRA" .And. SL4->(FieldPos("L4_MOEDA")) > 0			//Chile e Mexico
	   Replace SL4->L4_MOEDA  with aPgtos[nCont][4]
	EndIf

	Replace SL4->L4_ADMINIST With aReceb[nCont][4]
	Replace SL4->L4_NUMCART  With aReceb[nCont][5]
	Replace SL4->L4_AGENCIA  With aReceb[nCont][6]
	Replace SL4->L4_CONTA	 With aReceb[nCont][7]
	Replace SL4->L4_RG		 With aReceb[nCont][8]
	Replace SL4->L4_TELEFON  With aReceb[nCont][9]
	Replace SL4->L4_TERCEIR  with aReceb[nCont][10]
	MsUnlock()
	nCont++
	dbSkip()
	If nCont > Len(aPgtos)
		Exit
	EndIf
EndDo

While !Eof() .And. cFilial == SL4->L4_FILIAL .And. cNumOrc == SL4->L4_NUM
	RecLock("SL4",.F.,.T.)
	dbDelete()
	dbSkip()
EndDo

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSX1 ³ Autor ³Fernando Machima       ³ Data ³ 22/03/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta Grupo de Perguntas                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local aArea:=GetArea()
Local i:=0,j:=0
Local aRegistros:={}

AADD(aRegistros,{"LJA010","01","Mostra Lancamentos ?","¨Muestra Asientos  ?","Show Entries       ?","mv_ch1","N",1,0,2,"C","","mv_par01","Sim","Si ","Yes","","","Nao","No ","No ","","","","","","","","","","","","","","","","","",""})  
AADD(aRegistros,{"LJA010","02","Aglut. Lancamentos ?","¨Aglomera Asientos ?","Group Entries      ?","mv_ch2","N",1,0,2,"C","","mv_par02","Sim","Si ","Yes","","","Nao","No ","No ","","","","","","","","","","","","","","","","","",""})  
AADD(aRegistros,{"LJA010","03","Lancamentos On-Line?","¨Asientos On-Line  ?","Entries On-Line    ?","mv_ch3","N",1,0,2,"C","","mv_par03","Sim","Si ","Yes","","","Nao","No ","No ","","","","","","","","","","","","","","","","","",""})  
AADD(aRegistros,{"LJA010","04","Geracao por        ?","¨Generacion por    ?","Generation by      ?","mv_ch4","N",1,0,1,"C","","mv_par04","Nota Fiscal","Factura","Invoice","","","Cupom Fiscal","Comprobante Fiscal","Fiscal Voucher","","","","","","","","","","","","","","","","","",""})  
dbSelectArea("SX1")
For i:=1 to Len(aRegistros)
	If !dbSeek(aRegistros[i,1]+aRegistros[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
         If j <= Len(aRegistros[i])		
				FieldPut(j,aRegistros[i,j])
			EndIf
		Next j
		MsUnlock()
	EndIf
Next i
RestArea(aArea)

Return(NIL)

// Tive que copiar retirar do Fonte esta funcao em Funcao da Mesma tratar
// funcname LOJA010 e eu neste momento estou chamando a mesma do #KEXA010.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Kx020DImp	³ Autor ³ Wagner Xavier 		  ³ Data ³		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Processa impress„o de cheques e boletos.					     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³Kx020DImp()												              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³LOJA010													              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function Kx020DImp(nCheck,lCheck3,cCondicao,nValorBase,nTroco)

Local lOk	  := .T.
Local lFator  := ( SL1->L1_FATOR > 0 )
Local nI
Local cBanco
Local cFavorecid
Local cCidCobran
Local dDataVencto
Local nNumCheque
Local cHist_1
Local cHist_2
Local cHist_3
Local cAgencia
Local cConta
Local cRG
Local cTelefone
Local nValorCheque
Local nTemCheq := 0
Local cScrCup:= GetMV("MV_SCRCUP")
Local cObs := ''
Local cVerso := ''
Local lImprime
Local dEmissao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre a Gaveta de Dinheiro  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGaveta
	AbreGaveta()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime ou n„o comprovante de Financiamento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFator
	ImpFatWin( cCondicao, nValorbase )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime o Cupom	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nCheck == 3
	If lj010InitPrint("C")
		ExecBlock( cScrCup ,.f.,.f.,{nTroco} )
		lj010EndPrint("C")
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Nota Fiscal  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nCheck == 2
	Kx020DRNF()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao de Cheques	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCheck3
	For nI := 1 to Len(aReceb)
		If AllTrim(aReceb[nI][3]) == "CH"
			nTemCheq := 1
		EndIf
	Next nI
	
	If nTemCheq == 1
		
		Private ndllSer := 0
		
		Set Printer To (LjGetStation("PORTCHQ"))
		Set Device To Printer
		
		cTipoImp:=LjGetStation("IMPCHQ")
		If Empty(cTipoImp) .Or. cTipoImp == "Nenhum Drive"
			Help( " ", 1, "SEMDRIVE" )
			lOk:=.F.
		Else
			For nI := 1 To Len(aReceb)
				If AllTrim(aReceb[nI][3]) == "CH"
					cBanco	 := Substr(aReceb[nI][4],1,3)
					cFavorec  := SM0->M0_NOME
					cCidade	 := IIf(Empty(Substr(SM0->M0_CIDCOB,1,15)),"Sao Paulo",Substr(SM0->M0_CIDCOB,1,15))
					nValor	 := aReceb[nI][2]
					dEmissao  := dDataBase
					cCheque	 := aReceb[nI][5]
					cAgencia  := aReceb[nI][6]
					cConta	 := aReceb[nI][7]
					
					lOk := LjImpCheque( cBanco, cAgencia, cConta, cCheque, @nValor, @cFavorec, @cCidade, @dEmissao, @cObs, @cVerso )
					
				Endif
			Next
		EndIf
		
	EndIf
EndIf

Set Printer To

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Kx020DRNF ³ Autor ³ Vendas Clientes       ³ Data ³ 12.01.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Reemissao de Nota Fiscal		     					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Kx020DRNF(void)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Kx020DRNF(cNfEntrada,cSerEntrada)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 										     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lOk	 := .t.
LOCAL CbTxt,cbcont,cabec1,cabec2,wnrel
     //	#define STR0019 "Reemiss„o de Notas Fiscais"
     //	#define STR0020 "Este programa tem a fun‡„o de reemitir Notas Fiscais que nao"
     //	#define STR0021 "foram Geradas quando da Venda. Para tanto, ser  utilizado o "
     //	#define STR0022 "Programa "
LOCAL titulo := IIF(cPaisLoc=="SAL",STR0040,STR0019)
LOCAL cDesc1 := IIF(cPaisLoc=="SAL",STR0041,STR0020)
LOCAL cDesc2 := STR0021
LOCAL cDesc3 := STR0022 + GetMv("MV_SCRNOTA") + ")"
LOCAL tamanho:= " "
LOCAL limite := 132
LOCAL cString:= "SL1"
Local nReg	 := 0
Local nOrd   := 0
Local cPorta := IIf(ExistBlock("LJPORTNF"),ExecBlock("LJPORTNF",.F.,.F.),GetMv("MV_PORTNOT"))
LocaL lTroca := .F.

If Empty(cNfEntrada)
    lTroca:=.T.
	cNfEntrada  := "ZZZZZZ"
	cSerEntrada := "ZZZ"
Endif

DbSelectArea('SL1')
nOrd := IndexOrd()
nReg := Recno()

IF Upper(Alltrim(funname())) $ "LOJA010|LOJA220" .Or. lTroca .or.;
   Upper(Alltrim(funname())) $ "KEXA010"
	//#define STR0023 "Emiss„o de Notas Fiscais"
	//#define STR0024 "Este programa tem a fun‡„o de emitir Notas Fiscais."
	titulo := IIF(cPaisLoc=="SAL",STR0042,STR0023)
	cDesc1 := IIF(cPaisLoc=="SAL",STR0043,STR0024)
	cDesc2 :=""
	cDesc3 :=""
Endif

IF Upper(Alltrim(funname())) $ "LOJA020|LOJA021"
	// #define STR0025 "Emiss„o de Notas de Entrada"
	// #define STR0026 "Este programa tem a fun‡„o de emitir Notas Fiscais."
	titulo := IIF(cPaisLoc=="SAL",STR0044,STR0025)
	cDesc1 := IIF(cPaisLoc=="SAL",STR0045,STR0026)
	cDesc2 :=""
	cDesc3 :=""
Endif

//	#define STR0027 "Especial"
//	#define STR0028 "Administracao"
PRIVATE aReturn := { STR0027 , 1, STR0028 , 2, 2, 1, "",1 }
PRIVATE nomeprog:="LOJR110"
PRIVATE aLinha  := { },nLastKey := 0
PRIVATE cPerg	 :="LJR110"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt 	:= SPACE(10)
cbcont	:= 0
li 		:= 80
m_pag 	:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas 							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("LJR110",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					    ³
//³ mv_par01				// Nota Fiscal 						³
//³ mv_par02				// Serie 							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT 				          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "NFISCAL"            //Nome Default do relatorio em Disco
If ( Upper(Alltrim(funname())) $ "LOJA010|LOJA220" ) .or. ( Upper(Alltrim(funname())) $ 'LOJA020|LOJA021' ) .or.;
     Upper(Alltrim(funname())) = "KEXA010"
	SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F. ,,,,,,,'EPSON.DRV',.T.,,cPorta)
Else
	SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F. )
EndIf

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString,,.T.)

If nLastKey == 27
	Return
Endif

IF (Upper(Alltrim(funname()))) <> "LOJA010" .and. (Upper(Alltrim(funname()))) <> "LOJA020" .and.;
    Upper(Alltrim(funname())) <> "KEXA010" .And. Upper(Alltrim(funname())) <> "LOJA021" .And. ;
    Upper(Alltrim(funname())) <> "LOJA220"
	dbSelectArea("SL1")
	dbSetOrder( 2 )
	dbSeek(cFilAnt+mv_par02+mv_par01)
	If !Empty( SL1->L1_PDV )
		Set Device To Screen
		Help(" ","1","CUPFISCAL")
		Set Device to Print
		lOk := .F.
	EndIf
Else
	DbSelectArea('SL1')
	DbSetOrder(nOrd)
	DbGoTo(nReg)
EndIf

If lOk
	IF !(Upper(Alltrim(funname())) $ "LOJA020|LOJA021") .or. lTroca
	   ExecBlock( Getmv("MV_SCRNOTA"), .F., .F.,{cNfEntrada,cSerEntrada})
	ELSE
	   ExecBlock( Getmv("MV_SCRTROC"), .F., .F.,{cNfEntrada,cSerEntrada})
	EndIf
EndIf

Set Device To Screen

IF Upper(Alltrim(funname())) <> "LOJA010" .and. Upper(Alltrim(funname())) <> "LOJA020" .and.;
    Upper(Alltrim(funname())) <> "KEXA010" .And. Upper(Alltrim(funname())) <> "LOJA021" .And.;
    Upper(Alltrim(funname())) <> "LOJA220"
	dbSelectArea("SL1")
	dbSetOrder(1)
	Set Filter To
Endif

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

/*                    
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o    ³Kx020DMsgOrc³ Autor ³ Almeida               ³ Data ³ 01/07/01 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Mensagem para o Usuario quando orcamento do sinal gerado     ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Parametro ³ ExpC1 - numero do orcamento do sinal                         ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    					                                ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/              
Function Kx020DMsgOrc(  cNumOrcam  )

Local oFntFecha
Local oFntFecha1
Local oDlg2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de Fontes para esta janela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFntFecha  NAME "TIMES NEW ROMAN" SIZE 8,34 BOLD   //Largura x Altura
DEFINE FONT oFntFecha1 NAME "Ms Sans Serif" BOLD

//		#define STR0030 "Atencao"
DEFINE MSDIALOG oDlg2 TITLE OemToAnsi(STR0030) FROM 10,15 TO 280,300 OF GetWndDefault() PIXEL
		
	@  20,02 TO 111,140 OF oDlg2 PIXEL
	
	//		#define STR0031 "Senhor Usuario favor encaminhar o Cliente"
	//		#define STR0032 "ate o caixa mais proximo com  o numero do"
	//		#define STR0033 "orcamento para que o mesmo possa efetuar "
	//		#define STR0034 "o pagamento.                             "
	@  25,06 SAY OemToAnsi(STR0031) SIZE 135,08 FONT oFntFecha1 PIXEL OF oDlg2
	@  35,06 SAY OemToAnsi(STR0032) SIZE 135,08 FONT oFntFecha1 PIXEL OF oDlg2
	@  45,06 SAY OemToAnsi(STR0033) SIZE 135,08 FONT oFntFecha1 PIXEL OF oDlg2
	@  55,06 SAY OemToAnsi(STR0034) SIZE 135,08 FONT oFntFecha1 PIXEL OF oDlg2
	                      
	@  80,06 SAY SPACE(20)+cNumOrcam  SIZE 125,30 FONT oFntFecha PIXEL OF oDlg2
	
DEFINE SBUTTON FROM 115,105 TYPE 1 ACTION oDlg2:End() ENABLE PIXEL OF oDlg2
		
ACTIVATE DIALOG oDlg2 CENTERED

Return(.T.)
