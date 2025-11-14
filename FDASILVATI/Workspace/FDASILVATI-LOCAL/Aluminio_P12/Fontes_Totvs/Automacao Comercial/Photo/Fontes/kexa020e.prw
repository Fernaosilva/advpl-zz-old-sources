#INCLUDE "Rwmake.ch"
#INCLUDE "SIGA.CH"
#INCLUDE "KEXA020E.CH"
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "VKEY.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ KEXA020E   ³ Autor ³ Almeida               ³ Data ³ 16/12/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Prepara para emitir Autenticacao do Envelope                 ³ ±±
±±³          ³ Esta Funcao funciona como uma Interface para entrar no       ³ ±±
±±³          ³ Padrao de Impressao do Sigaloja.                             ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 											        ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA020E()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aHeaderAnt   := aClone(aHeader)
Local aColsAnt     := aClone(aCols)
Local Nant         := N

Local aAreaG      := GetArea()
Local _y          := 0
Local lRet        := .T.
Local nPosPA2P    := 0
Local nPosPA2Q    := 0
Local nPosPA2V    := 0
Local cProdKit    := CriaVar("B1_COD")
Local _cSX2Filtro := SX2->(DbFilter())

// Variaveis utilizada no posicionamento do Acols.
Private _nPosProd   := 0
Private _nPosQuant  := 0
Private _nPosValIpi := 0
Private _nPosUnit   := 0
Private _nPosDesU   := 0
Private _nPosDesc   := 0
Private _nPosValIcm := 0
Private _nPosTes	  := 0
Private _nPosValIss := 0
Private _nPosGrade  := 0
Private _nPosVlritem:= 0
Private _nPosDESCRI := 0
Private _nPosUM     := 0
Private _nPosCF     := 0
Private _nPosTABELA := 0
Private _nPosPRCTAB := 0
Private nUsado      := 0
Private cNumOrc     := ""
Private cCliente    := SA1->A1_COD
Private cVendLoja   := SA3->A3_COD
Private oget
Private cNumPdv	  := Space(10)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Caixa e de Cupom Fiscal  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTipoCopia   := 0
Private nTipoRevel   := 0
Private cTipoDefin   := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros utilizados para acionar a Rotina           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cImpressora  := Upper(LjGetStation("PORTICP"))  // Tras a porta da Impressora Fiscal.
Private cAutentic    := GetMv("MV_AUTENTI")          //  N  - Nao Autentica
//  C  - Emite Cupom e Autentica
//  A  - Apenas Autentica
Private cAutenticForm:= GetMv("MV_NFISAUT")         // Nome da forma de Pagamento utilizada na Impressora Fiscal.
Private cAutenticTipo:= ""                               // Verifica se a alguma impressora ativa

Private _cImpInicial	:= Alltrim(GetNewPar("MV_MICTINI",""))	//Comando inicial para habilitar autenticacao
Private _cImpFinal 	:= Alltrim(GetNewPar("MV_MICTFIM",""))	//Comando final para desabilitar autenticacao

If cAutentic = NIL
	
	//	#DEFINE OemtoAnsi(STR1045 "O parametro MV_AUTENTI nao foi criado no SX6.."
	//	#DEFINE OemtoAnsi(STR1046 "Este parametro e Caracter de 1 digito com as seguintes caracteristicas:"
	//	#DEFINE OemtoAnsi(STR1047 "<N> Nao Autentica,  <C> Emite Cupom e Autentica ou <A>  Executa a Autenticacao."
	
	MsgInfo(OemtoAnsi(STR1045)+chr(13)+;
	OemtoAnsi(STR1046)+chr(13)+;
	OemtoAnsi(STR1047))
	
	Return(.T.)
Endif

If !(cAutentic$"NCAE")
	//	#DEFINE STR1048 "O parametro MV_AUTENTI esta Preenchido Incorretamente"
	MsgInfo(OemtoAnsi(STR1048))
	MsgInfo(OemtoAnsi(STR1045)+chr(13)+;
	OemtoAnsi(STR1046)+chr(13)+;
	OemtoAnsi(STR1047))
Endif

If cAutentic = "N"
	Return(.t.)
Endif

If cAutentic = "E"
	ImprEtiq(PA1->PA1_ENVELO)
	Return(.T.)
Else
	Do Case
		Case ("COM" $ cImpressora) .OR. ("LPT" $ cImpressora)  // Autenticadora nao Fiscal esta ativa
			cAutenticTipo:="NAOFISCAL"
		Case lFiscal                                       // Autenticadora Fiscal esta Ativa
			cAutenticTipo:="FISCAL"                            // E o usuario esta abilitado
			If cAutenticForm = NIL
				//    #DEFINE OemtoAnsi(STR1049 "O parametro MV_NFISAUT nao foi criado no SX6.."
				//	#DEFINE OemtoAnsi(STR1050 "Este parametro e Caracter com as seguintes caracteristicas:"
				//      #DEFINE OemtoAnsi(STR1051 "Deve conter o Nome da Forma nao Fiscal Utilizaca para "
				//      #DEFINE OemtoAnsi(STR1052 "a Autenticacao do Envelope na Impressora Fiscal"
				MsgInfo(OemtoAnsi(STR1049)+chr(13)+;
				OemtoAnsi(STR1050)+chr(13)+;
				OemtoAnsi(STR1051)+chr(13)+;
				OemtoAnsi(STR1052))
				Return(.T.)
			Endif
		Otherwise
			// #DEFINE OemtoAnsi(STR1053 "Nenhuma Impressora foi Detectada para a Autenticacao do Documento..."
			// #DEFINE OemtoAnsi(STR1054 "Causas comuns do Erro:"
			// #DEFINE OemtoAnsi(STR1055 "      1) Configurar o Icone do Remote com o numero da Estacao C:\AP5\BIN\AP5RMT.EXE -A=001;"
			// #DEFINE OemtoAnsi(STR1056 "      2) Indicar uma impressora de Cupom ou Fiscal no seguinte caminho:   "
			// #DEFINE OemtoAnsi(STR1057 "         Miscelanea...Arquivos...Configuracoes...Estacao..."
			// #DEFINE OemtoAnsi(STR1058 "      3) No caso de Impressora Fiscal configurar o usuario no seguinte caminho: "
			// #DEFINE OemtoAnsi(STR1059 "         Miscelanea...Arquivos...Configuracoes...Caixa...Alterar...Permissao."
			Msginfo(OemtoAnsi(STR1053)+chr(13)+;
			OemtoAnsi(STR1054)+chr(13)+;
			OemtoAnsi(STR1055)+chr(13)+;
			OemtoAnsi(IIF(cPaisLoc=="SAL",STR1084,STR1056))+chr(13)+;
			OemtoAnsi(STR1057)+chr(13)+;
			OemtoAnsi(STR1058)+chr(13)+;
			OemtoAnsi(STR1059))
			Return(.T.)
	EndCase
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem Acols itens Vendidos       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosPA2P     := aScan (aHeaderAnt,{|x| Upper(Alltrim(x[2])) == "PA2_PRODUT" })
nPosPA2Q     := aScan (aHeaderAnt,{|x| Upper(Alltrim(x[2])) == "PA2_QUANT"  })
nPosPA2V     := aScan (aHeaderAnt,{|x| Upper(Alltrim(x[2])) == "PA2_VRUNIT" })


aHeader      :={}
Acols        :={}

dbSelectArea("SX2")
Set Filter to
dbSeek( "SL2" )
dbSelectArea("SX3")
Dbsetorder(1)
DBGOTOP()
dbSeek( "SL2" )

While SX3->(!Eof()) .And. (x3_arquivo == "SL2")
	If X3USO(X3_USADO) .And. alltrim(x3_campo)<>"L2_NUM"
		nUsado++
		
		cx3Valid:=X3_Valid
		If Alltrim(X3_Campo) == "L2_QUANT"
			cX3Valid:="LJWQTD()"
		Endif
		
		Aadd(aHeader,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, cx3valid,;
		x3_usado, x3_tipo, x3_arquivo } )
		
	EndIf
	SX3->(dbSkip())
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega posicoes dos campos do Acols ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_nPosProd   := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_PRODUTO"})
_nPosQuant  := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_QUANT"})
_nPosValIpi := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_VALIPI"})
_nPosUnit   := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_VRUNIT"})
_nPosDesU   := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_VALDESC"})
_nPosDesc   := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_DESC"})
_nPosValIcm := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_VALICM"})
_nPosTes	   := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_TES"})
_nPosValIss := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_VALISS"})
_nPosGrade  := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_GRADE"})
_nPosBaseIcm:= Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_BASEICM"})
_nPosVlritem:= Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_VLRITEM"})

_nPosDESCRI := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_DESCRI"})
_nPosUM     := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_UM"})
_nPosCF     := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_CF"})
_nPosTABELA := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_TABELA"})
_nPosPRCTAB := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_PRCTAB"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o Get para facilitar na Gravacao                ³
//³ Esta Matriz e um Espelho da Utilizada na Venda Balcao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For _y= 1 to len(AcolsAnt)
	if !AcolsAnt[_y,Len(aHeaderAnt)+1]
		DBSelectArea("SB1")
		DbSetorder(1)
		Dbseek(xFilial("SB1")+AcolsAnt[_Y][nPosPA2P])
		
		DBSelectArea("SB0")
		DbSetorder(1)
		Dbseek(xFilial("SB0")+AcolsAnt[_Y][nPosPA2P])
		
		n:=_Y
		AADD(aCols,Array(Len(aHeader)+1))
		nLin                        := Len(aCols)
		aCols[nLin,_nPosProd]       := AcolsAnt[_Y][nPosPA2P]
		aCols[nLin,_nPosQuant]      := AcolsAnt[_Y][nPosPA2Q]
		
		If _nPosValIpi > 0
			aCols[nLin,_nPosValIpi]     := 0
		Endif
		
		aCols[nLin,_nPosUnit]       := AcolsAnt[_Y][nPosPA2V]
		aCols[nLin,_nPosDesU]       := 0
		aCols[nLin,_nPosVlritem]    := AcolsAnt[_Y][nPosPA2V] * AcolsAnt[_Y][nPosPA2Q]
		aCols[nLin,_nPosDesc]       := 0
		
		If _nPosValIcm > 0
			aCols[nLin,_nPosValIcm]     := 0
		Endif
		
		aCols[nLin,_nPosTes]	       := ""
		aCols[nLin,_nPosGrade]      := "N"
		aCols[nLin,_nPosDESCRI]     := SUBSTR(SB1->B1_DESC,1,30)			//15)
		aCols[nLin,_nPosUM]         := SB1->B1_UM
		aCols[nLin,_nPosCF]         := ""			//SF4->F4_CF     //Classificacao FIscal
		aCols[nLin,_nPosTABELA]     := VerTab(1)    // Tabela Utilizada
		aCols[nLin,_nPosPRCTAB]     := VerTab(2)    // Valor da Tabela
		aCols[nLin,Len(aHeader)+1] := .F.
		
		If cPaisLoc == "BRA"
			aCols[nLin,_nPosBaseIcm]    := 0
			aCols[nLin,_nPosValIss]     := 0
		Endif
		
		//  aCols[nLin,_nPosValIpi]     := Lj010Ipi(,,,,"ACOLS",nLIN)  // Calcula Ipi
		//  aCols[nLin,_nPosValIcm]     := Lj010Icms(nLIN)               // Calcula ICM
		//  aCols[nLin,_nPosValIss]     := Lj010Iss()                    // Calcula ISS
		
		// Levanta as quantidades de Revelacao e Copia.
		cProdKit := SB1->B1_COD
		DbSelectArea("PB5")
		DbSetOrder(1)
		If DbSeek(xFilial("PB5")+cProdKit)		//Verifica se e um KIT
			While PB5->(!Eof()) .And.  xFilial("PB5") == PB5->PB5_FILIAL .and. PB5->PB5_CODKIT == cProdKit
				
				DbSelectArea("SB1")
				DbSetOrder(1)
				DbSeek(xFilial("SB1")+PB5->PB5_CODPRO)
				
				If alltrim(SB1->B1_PROD) = "C"
					nTipoCopia := nTipoCopia + IIF(PB5->PB5_FIXVAR=="V",PB5->PB5_QUANT*aCols[nLin,_nPosQuant],PB5->PB5_QUANT)
				EndIf
				
				If alltrim(SB1->B1_PROD) = "R"
					nTipoRevel := nTipoRevel + IIF(PB5->PB5_FIXVAR=="V",PB5->PB5_QUANT*aCols[nLin,_nPosQuant],PB5->PB5_QUANT)
				Endif
				
				DbSelectArea("PB5")
				PB5->(DbSkip())
			End
		Else		//Se nao for KIT
			
			If alltrim(SB1->B1_PROD) = "C"
				nTipoCopia := nTipoCopia + aCols[nLin,_nPosQuant]
			Endif
			
			if alltrim(SB1->B1_PROD) = "R"
				nTipoRevel := nTipoRevel + aCols[nLin,_nPosQuant]
			Endif
		EndIf
		
	Endif
Next _y

// Ja esta posicionando no Vendedor
// cVendLoja		  := Iif( Len(GetMv("MV_VENDPAD")) <= 6,GetMv( "MV_VENDPAD" )+Space(6-Len(GetMv("MV_VENDPAD"))),Space(6))
dbSelectArea("SA3")
dbSetOrder(1)
If !dbSeek(xFilial("SA3")+cVendLoja)
	ljCriaCli("vend")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Autenticacao                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ImpCupom()


aHeader   := aClone(aHeaderAnt)
aCols     := aClone(aColsAnt)
N         := Nant

RestArea(aAreaG)

DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ IMPCUPOM   ³ Autor ³ Almeida               ³ Data ³ 18/12/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Autenticacao do Envelope                                     ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 	              									          ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±

ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function IMPCUPOM()

Local iRetorno    := 0
Local cRetorno	  := ' '
Local _i          := 0
Local cConteudo   := ""
Local cConteudo2  := ""
Local lPrimeira   := .F.
Local sFormaPagto := ""
Local aConteudo   := {}
Local uu          := 0
Local lPrimVez    :=.T.

Private nLastKey    := 0
Private aReturn     := { "", 1, "" , 2, 1, cImpressora , "",IndexOrd() }
Private aReceb      := {}
Private nValorAcols := 0
Private nQteAcols   := 0
Private cWrel       :=""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega posicoes dos campos do Acols ³
//³ Sao Privates Declaradas no Kexa020   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_nPosProd   := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_PRODUTO"})
_nPosQuant  := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_QUANT"})
_nPosValIpi := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_VALIPI"})
_nPosUnit   := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_VRUNIT"})
_nPosDesU   := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_VALDESC"})
_nPosDesc   := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_DESC"})
_nPosValIcm := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_VALICM"})
_nPosTes	   := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_TES"})
_nPosValIss := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_VALISS"})
_nPosGrade  := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_GRADE"})
_nPosBaseIcm:= Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_BASEICM"})
_nPosVlritem:= Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_VLRITEM"})
_nPosDESCRI := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_DESCRI"})
_nPosUM     := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_UM"})
_nPosCF     := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_CF"})
_nPosTABELA := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_TABELA"})
_nPosPRCTAB := Ascan(aHeader,{|x| Upper(Alltrim(x[2])) == "L2_PRCTAB"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acumula total Precificado                                          ³
//³ Os deletados ja nao estao entrado nesta lista.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For _i= 1 to len(aCols)
	IF aCols[_i][_nPosVlritem] == NIL
		aCols[_i][_nPosVlritem] := 0
	Endif
	IF aCols[_i][_nPosQuant] == NIL
		aCols[_i][_nPosQuant]   := 0
	Endif
	nValorAcols:= nValorAcols + aCols[_i][_nPosVlritem]
	nQteAcols  := nQteAcols   + aCols[_i][_nPosQuant]
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A String abaixo possui todos os dados a serem impressos no Cupom   ³
//³ - Nome do Cliente.                                                 ³
//³ - Data da Autenticacao                                             ³
//³ - Numero do Envelope                                               ³
//³ - Quantidade de somente dos produtos R e C                         ³
//³ - Valor Total                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// String de Autenticacao de envelope

If cPaisLoc == "BRA"
	KDStrAutent(cNome,cEnvelope,nTipoRevel,nTipoCopia,nValorAcols,@cConteudo,@cConteudo2)	
Else
	cConteudo := cLoja+" "+cCodCli+" "+cEnvelope+" "+Transform(nTipoRevel,"@E 99")+"R"+Transform(nTipoCopia,"@E 999")+"C"+" "+Alltrim(Transform(nValorAcols,PesqPict("SL1","L1_VLRTOT")))+cTipoDefin+" "+Alltrim(Transform(nSinal,PesqPict("PA1","PA1_SINAL"))+" ")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa a autenticacao do Envelope.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  cAutenticTipo = "FISCAL"   // Utiliza Impressora fiscal Cupom Nao Fiscal para Autenticar
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³         Parametros utilizados para emissao do Cupom N Fiscal.      ³
	//³                                                                    ³
	//³[1]  nSinal -> Valor do Cupom                                       ³
	//³[2]  aReceb -> Forma de Pagamento (Matriz com as formas de pagamento³
	//³            [1,1]  ""                                               ³
	//³            [1,2]  valor                                            ³
	//³            [1,3]  Formas de Pagamento "CH,GetMv("MV_SIMB1")"       ³
	//³                                                                    ³
	//³[3]  Terceiro Pagamento -> 1 Concomitancia   KEXA580                ³
	//³                           2 Sinal           KEXA020                ³
	//³                           3 Autenticacao    KEXA020                ³
	//³[4]  Autenticacao      ->  "" nao Utiliza  ou o Conteudo da Autent. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	// Gera uma forma de Pagamento apenas para fechar o Cupom Nao fiscal.
	AADD(aReceb,{"",nValorAcols,GetMv("MV_SIMB1")})
	
	// #define STR1063 "Aguarde a impressao do Cupom Nao Fiscal..."
	LjMsgRun(OemToAnsi(STR1063),,{ || lRet := KEXF970(nValorAcols,aReceb,"3",cConteudo)})
	
Else                          // Utiliza Impressora nao Fiscal para Autenticar
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se Imprime Cupom antes de Autenticar      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAutentic  = "C"   // Emite Cupom e Autentica
		aConteudo:=Cont_Cupom()
		
		If SUBSTR(cImpressora,1,3) = "LPT"
			cWrel:=SetPrint(Alias(),"","","",,,,.F.,,,,,,,'EPSON.DRV',.T.,,cImpressora)
			if nLastKey == 27
				Return (.F.)
			EndIf
		Endif
		
		If	SUBSTR(cImpressora,1,3) # "COM"
			SetDefault(aReturn,Alias())
		Endif
		
		// Define o total de Linhas
		For UU = 1 to len(aConteudo)
			if SUBSTR(cImpressora,1,3) = "COM"
				
				//Alteracao efetuada para atender um cliente que nao trabalhava
				//com impressora homologada mas segundo foi constatado a impressora
				//Bematech tambem nao precisa de chr(15)
				//Somente foi tirado da COM visto nao termos no momento como
				//testar a porta paralela.
				//ImpCupImp(nHdlCupom,chr(15)+aConteudo[UU][1]+chr(10))
				ImpCupImp(nHdlCupom,aConteudo[UU][1])
				
			Else  // Porta Paralela
				//SetDefault(aReturn,Alias())
				//SetPrc(0,0)
				//@ Pcol(),00 pSay chr(15)+aConteudo[UU][1]
				@ UU,00 pSay chr(15)+aConteudo[UU][1]
			Endif
		Next
		
		//Comando para nao pular linhas apos impressao da ultima pagina 
		SetPgEject(.F.)    

		If SUBSTR(cImpressora,1,3) = "LPT"
			Set Printer To
			dbCommitAll()

			ourspool(cWrel)
		Endif
		ms_Flush()
		lPrimVez:=.T.  // Logo apos autenticacao.
	Endif
	
	If GetNewPar("MV_AUTUNIC",.F.)
			
		If SUBSTR(cImpressora,1,3) = "LPT"
			cWrel:=SetPrint(Alias(),"","","",,,,.F.,,,,,,,'EPSON.DRV',.T.,,cImpressora)
			if nLastKey == 27
				Return (.F.)
			EndIf
		Endif

		SetDefault(aReturn,Alias())
		SetPrc(0,0)
		
		//Envia comando de autenticacao para as impressoras que necessitam de comandos especiais
		@ Pcol(),00 pSay IIF(EMPTY(_cImpInicial),"",&(_cImpInicial)) + cConteudo + Space(60-len(cConteudo)) + IIF(EMPTY(_cImpFinal),"",&(_cImpFinal))
		
		//Comando para nao pular linhas apos impressao da ultima pagina 
		SetPgEject(.F.)    		
		ms_Flush()

		If !Empty(cConteudo2)
		
			MsgAlert(STR1085)
	
			SetDefault(aReturn,Alias())
			SetPrc(0,0)
			
			@ Pcol(),00 pSay IIF(EMPTY(_cImpInicial),"",&(_cImpInicial)) + cConteudo2 + Space(60-len(cConteudo2)) + IIF(EMPTY(_cImpFinal),"",&(_cImpFinal))
		
		EndIf

		//Comando para nao pular linhas apos impressao da ultima pagina 
		SetPgEject(.F.)    		
		ms_Flush()
		
		SetDefault(aReturn,Alias())
		SetPrc(0,0)
		@ Pcol(),00 pSay "" //IIF(EMPTY(_cImpInicial),"",&(_cImpInicial)) + chr(15) + cConteudo + Space(60-len(cConteudo)) + IIF(EMPTY(_cImpFinal),"",&(_cImpFinal))
		//Comando para nao pular linhas apos impressao da ultima pagina 
		SetPgEject(.F.)    		
		ms_Flush()
		
		If SUBSTR(cImpressora,1,3) = "LPT"
			SetDefault(aReturn,Alias())
			SetPrc(0,0)
		    //Comando para nao pular linhas apos impressao da ultima pagina 
		    SetPgEject(.F.)    			
			ms_Flush()
			ms_Flush()
			ms_Flush()
			ms_Flush()
			Set Printer To
			dbCommitAll()
			ourspool(cWrel)
		Endif
		
	Else
		do while .t.
			// #DEFINE OemtoAnsi(STR1061 "Posicione o Documento e Confirme a Autenticacao"
			// #DEFINE OemtoAnsi(STR1062 "Para Autenticar"
			IF !MsgYesNo(OemtoAnsi(STR1061),OemtoAnsi(STR1062))
				EXIT
			Endif
			
			If SUBSTR(cImpressora,1,3) = "LPT"
				cWrel:=SetPrint(Alias(),"","","",,,,.F.,,,,,,,'EPSON.DRV',.T.,,cImpressora)
				if nLastKey == 27
					Return (.F.)
				EndIf
			Endif
			
			// Porta Serial
			if SUBSTR(cImpressora,1,3) = "COM"
				
				//Alteracao efetuada para atender um cliente que nao trabalhava
				//com impressora homologada mas segundo foi constatado a impressora
				//Bematech tambem nao precisa de chr(15)
				//Somente foi tirado da COM visto nao termos no momento como
				//testar a porta paralela.
				//ImpCupImp(nHdlCupom,chr(15)+cConteudo+chr(10))
				ImpCupImp(nHdlCupom,cConteudo)
			Else  // Porta Paralela
				
				// Imprime a primeira vez

				SetDefault(aReturn,Alias())
				SetPrc(0,0)
				
				//Envia comando de autenticacao para as impressoras que necessitam de comandos especiais
				@ Pcol(),00 pSay IIF(EMPTY(_cImpInicial),"",&(_cImpInicial)) + cConteudo + Space(60-len(cConteudo)) + IIF(EMPTY(_cImpFinal),"",&(_cImpFinal))
				
				//Comando para nao pular linhas apos impressao da ultima pagina 
				SetPgEject(.F.)    		
				ms_Flush()

				If !Empty(cConteudo2)
				
					MsgAlert(STR1085) // "Posicione o envelope e confirme para impressão dos dados complemetares da autenticação."

					SetDefault(aReturn,Alias())
					SetPrc(0,0)
			
					@ Pcol(),00 pSay IIF(EMPTY(_cImpInicial),"",&(_cImpInicial)) + cConteudo2 + Space(60-len(cConteudo2)) + IIF(EMPTY(_cImpFinal),"",&(_cImpFinal))
				
				EndIf
		
		        SetPgEject(.F.)    				
				ms_Flush()

				IF lPrimVez
					SetDefault(aReturn,Alias())
					SetPrc(0,0)
					@ Pcol(),00 pSay IIF(EMPTY(_cImpInicial),"",&(_cImpInicial)) +"   " + IIF(EMPTY(_cImpFinal),"",&(_cImpFinal))
		            //Comando para nao pular linhas apos impressao da ultima pagina 
	 	            SetPgEject(.F.)    					
					ms_Flush()
					lPrimVez:=.F.
				Endif
				
			Endif
			
			If SUBSTR(cImpressora,1,3) = "LPT"
				SetDefault(aReturn,Alias())
				SetPrc(0,0)
				@ Pcol(),00 pSay "    "
		        //Comando para nao pular linhas apos impressao da ultima pagina 
		        SetPgEject(.F.)    				
				ms_Flush()
				
				Set Printer To
				dbCommitAll()
				ourspool(cWrel)
			Endif
			
		Enddo
	Endif
	
Endif

Return (.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ Cont_Cupom ³ Autor ³ Almeida               ³ Data ³ 18/12/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Gera uma Matriz com o conteudo do Cupom a ser Impresso.      ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 	              									          ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Cont_Cupom()

Local aMatriz:={}
Local UI     := 0
Local _nKAvCup:= GetNewPar("MV_KAVCUP",10)	//numero de linhas que ira avancar o cupom

AADD(aMatriz,{"        "+STR1080+cEnvelope+" "})		//"ENTRADA DE ENVELOPE:"
AADD(aMatriz,{"     "+DTOC(DATE())+" "+TIME()+"  "+STR(LEN(ACOLS),2)+"  "+STR1081+cCodCli+" " })		//"CLIENTE:"
AADD(aMatriz,{STR1082+" "})		//"CODIGO            QTDE     VR.UNIT.     VR.TOTAL"

For UI= 1 TO LEN(ACOLS)
	AADD(aMatriz,{aCols[UI][_nPosProd]+"  "+;
	STRZERO(aCols[UI][_nPosQuant],4)+"  "+;
	Transform(aCols[UI][_nPosUnit],"@E 999,999.99")+"    "+;
	Transform(aCols[UI][_nPosUnit] * aCols[UI][_nPosQuant],"@E 999,999.99")+" "})
	AADD(aMatriz,{aCols[UI][_nPosDESCRI]})
Next

AADD(aMatriz,{STR1083+Transform(nValorAcols,"@E 9,999.99")+" "})		//"          TOTAL==>            "
AADD(aMatriz,{cEnvelope+" "+DTOC(DATE())+" "+TIME()+" "+STR(LEN(ACOLS),2)+"        "+Transform(nValorAcols,"@E 9,999.99")+" "})

// Adiciona 10 Linhas em branco avanco do cupom
For UI= 1 TO _nKAvCup	//numero de linha que ira avancar o cupom MV_KAVCUP
	AADD(aMatriz,{"       "})
Next

Return(aMatriz)

