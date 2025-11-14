#include "rwmake.ch"
#IFNDEF WINDOWS
	#DEFINE PSAY SAY
#ENDIF

User Function NOTAEIC()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP6 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CBTXT,CBCONT,NORDEM,ALFA,TAMANHO,LIMITE")
SetPrvt("TITULO,CDESC1,CDESC2,CDESC3,CNATUREZA,CSTRING")
SetPrvt("ARETURN,NOMEPROG,CPERG,NLASTKEY,LCONTINUA,NLIN")
SetPrvt("WNREL,NTAMNF,XCGC_EMIT,XINSC_EST,XEST_EMIT,NLININI")
SetPrvt("XTIPO,XCLIENTE,XLOJA,XNUM_NF,XSERIE,XEMISSAO")
SetPrvt("XTOT_FAT,XFRETE,XSEGURO,XBASE_ICMS,XBASE_IPI,XVALOR_ICMS")
SetPrvt("XVALOR_IPI,XVALOR_MERC,XCOND_PAG,XTES,XCF,XPESO")
SetPrvt("XPESOL,XCOD_MSG,XCOD_STRIB,XCOD_TRANSP,XESPECIE,XVOLUME")
SetPrvt("XMARCA,XMSGNF,XMACRCA,XNF_ORI,XSERIE_ORI,XNATUREZA")
SetPrvt("XCOD_PRO,XQTD_PRO,XPRE_UNI,XVAL_IPI,XVAL_MERC,XIPI")
SetPrvt("XICMS,NTOTDET,_NVALUNIT,XDESC_PRO,XDESC_PRO2,XDESC_PRO3")
SetPrvt("XDESC_PRO4,XDESC_PRO5,XDESC_PRO6,XDESC_PRO7,XDESC_PRO8,XDESC_PRO9")
SetPrvt("XUNID_PRO,XALIQISS,XISS,XTIPO_PRO,XLUCRO,XPOS")
SetPrvt("XPOSIPI,XPOS2,XPOSC,NCONTAR,NCONTADOR,I")
SetPrvt("NCONTAS,NCONTAS1,NCONTAS2,XDESC_PAG,XNOME_CLI,XEND_CLI")
SetPrvt("XBAIRRO,XCEP,XCOB_CLI,XREC_CLI,XMUN_CLI,XEST_CLI")
SetPrvt("XCGC_CLI,XINSC_CLI,XTEL,XFAX,XDATA_ORI,XA4NOME")
SetPrvt("XA4EST,XA4CGC,XA4END,XA4MUN,XEXTENSO,XEXTENSO1")
SetPrvt("XEXTENSO2,BB,NCOL,NOPC,CCOR,NTAMDET")
SetPrvt("_NCONT,NINIIMP,J,Q,M,XB_ICMS_SOL")
SetPrvt("XV_ICMS_SOL,_NVALIPI,AA,")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  N1-ADVPL   ³ Autor ³ Haroldo V. Guimaraes  ³ Data ³ 20/07/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Nota Fiscal de entrada-Importacao                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico SigaFatAdv N1-ADVPL                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracoes³                                                            ³±±
±±³realizadas³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01             // Da Nota Fiscal                       ³
//³ mv_par02             // Ate a Nota Fiscal                    ³
//³ mv_par03             // Da Serie                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

CbTxt    := ""
CbCont   := ""
nOrdem   := 0
Alfa     := 0
tamanho  := "G"
limite   := 220
titulo   := PADC("Nota Fiscal",74)
cDesc1   := PADC("Este programa ira emitir a Nota Fiscal de entrada de importacao N1-ADVPL.",74)
cDesc2   := ""
cDesc3   := ""
cNatureza:= ""
cString  := "SF1"
aReturn := { "Especial", 1,"Administracao", 1, 2, 1,"",1 }
nomeprog := "NFIMNOK"
cPerg    := "MTR740"
nLastKey := 0
lContinua:= .T.
nLin     := 0
wnrel    := "NFEIC    "
process	 :=""
xPo_Num	 :={}
xFabric	 :={}
xPartNumber:={}
xFornece	 :={}
invoice	 :=""
ainvoice :={}
di		 :=""
xCodTrib := ""

_aCLASFIS:={}
_aCLASFIS1:={}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tamanho do Formulario de Nota Fiscal (em Linhas)          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTamNf:=72

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas, busca o padrao da SAGA        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.T.)

If nLastKey == 27
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Posicao do Formulario na Impressora                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

VerImp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                                                              ³
//³ Inicio do Processamento da Nota Fiscal                       ³
//³                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RptDetail()})
Return

Static Function RptDetail()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados do Emitente                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

xCGC_EMIT := SM0 -> M0_CGC     // Cgc do Emitente
xINSC_EST := SM0 -> M0_INSC    // Insc Estadual do Emitente
xEST_EMIT := SM0 -> M0_ESTCOB  // Estado do Emitente

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Guarda Empresa que esta sendo emitido nota fiscal            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SF1")                	// * Cabecalho da Nota Fiscal
dbSetOrder(1) 						//F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
DbSeek( xFilial("SF1") + mv_par01 + mv_par03 + mv_par04 + mv_par05,.F.)
While ( !eof()                    .and.;
	SF1->F1_DOC <= mv_par02   .and.;
	SF1->F1_SERIE == mv_par03 .and.;
	lContinua == .T. )
	
	SetRegua(Val(mv_par02)-Val(mv_par01))
	IncRegua()
	
	#IFNDEF WINDOWS
		IF LastKey()==286
			@ 00,01 PSAY "** CANCELADO PELO OPERADOR **"
			lContinua := .F.
			Exit
		Endif
	#ELSE
		IF lAbortPrint
			@ 00,01 PSAY "** CANCELADO PELO OPERADOR **"
			lContinua := .F.
			Exit
		Endif
	#ENDIF
	
	nLinIni:=nLin                         // Linha Inicial da Impressao
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicio de Levantamento dos Dados da Nota Fiscal              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	xTIPO       := SF1->F1_TIPO            // Tipo da N.F.
	xCLIENTE    := SF1->F1_FORNECE         // Codigo do fornecedor
	xLOJA       := SF1->F1_LOJA            // Loja do fornecedor
	xNUM_NF     := SF1->F1_DOC             // Numero
	xSERIE      := SF1->F1_SERIE           // Serie
	xEMISSAO    := SF1->F1_EMISSAO         // Data de Emissao
	xTOT_FAT    := SF1->F1_VALBRUT         // Valor Total da Fatura
	xFRETE      := SF1->F1_FRETE           // Frete
	xSEGURO     := SF1->F1_DESPESA         // Seguro
	xBASE_ICMS  := SF1->F1_BASEICM         // Base   do ICMS
	xBASE_IPI   := SF1->F1_BASEIPI         // Base   do IPI
	xVALOR_ICMS := SF1->F1_VALICM          // Valor  do ICMS
	xVALOR_IPI  := SF1->F1_VALIPI          // Valor  do IPI
	xVALOR_MERC := SF1->F1_VALMERC         // Valor  da Mercadoria
	xCOND_PAG   := SF1->F1_COND            // Condicao de Pagamento
	
	dbSelectArea("SD1")                    // * Itens de vendas da NF (Somente a primeira classificacao)
	dbSetOrder(1)
	dbSeek(xFilial("SD1")+xNUM_NF+xSERIE+xCLIENTE+xLOJA)
	
	xTES       := {}                         // TES
	xCF        := {}                         // Classificacao quanto natureza da Operacao
	//	xPESO      := 0                          // Peso do Produto
	xPESOL     := 0                          // Peso liquido do Produto
	xCOD_MSG   := {}                        // Codigo das Mensagens Padroes
	xCOD_STRIB := {}                        // Codigo de Situacao Tributaria
	xCOD_TRANSP:= {}                        // Codigo do Transportador
	xESPECIE   := {}                        // Especie
	xVOLUME    := {}                        // Volume
	xMARCA     := {}                        // Marca
	xMSGNF     := ""
	xCOD_TRIB  := {}
	xMEN_TRIB := {}
	
	
	Do While !eof() .and. SD1->D1_DOC==xNUM_NF .and. MV_PAR03==SD1->D1_SERIE
		
		AADD( xTES       , SD1->D1_TES )
		
		dbSelectArea( "SD1" )
		AADD(xCF       , SD1->D1_CF)
		dbskip()
		
	Enddo
	
	dbSelectArea("SWN")                // * Itens de entrada gerado no sigaeic
	dbSetOrder(1)
	dbSeek(xFilial("SWN")+xNUM_NF+xSERIE)
	
	xCOD_PRO   := {}                         // Codigo  do Produto
	xQTD_PRO   := {}                         // Peso/Quantidade do Produto
	xPRE_UNI   := {}                         // Preco Unitario de Venda
	xVAL_IPI   := {}                         // Valor do IPI
	xVAL_MERC  := {}                         // Valor da Mercadoria
	//xMSGNF     := ""
	xIPI       := {}                         // Porcentagem do IPI
	xICMS      := {}                         // Porcentagem do ICM
	nTotDet    := 0
	pesol	   := 0
	PosIpi	   := {}
	xCLAS_FIS  := {}			      // Classificacao Fiscal
	
	AADD(ainvoice,SWN->WN_INVOICE)
	xCLFISCAL:={}
	xCOD_FIS   := {}
	
	while !eof() .and. SWN->WN_DOC==xNUM_NF .and. MV_PAR03 == SWN->WN_SERIE .and. SWN->WN_FORNECE==mv_par04 .and. SWN->WN_LOJA == mv_par05
		
		If EMPTY(SWN->WN_PRODUTO)
			dbSkip()
			Loop
		Endif
		
		process	:=SWN->WN_HAWB
		npInv := ascan(ainvoice,SWN->WN_INVOICE)
		
		If npInv==0
			AADD(ainvoice,SWN->WN_INVOICE)
		Endif
		
		pesol	+=SWN->WN_PESOL
		AADD( PosIpi   ,SWN->WN_TEC )
		
		npElem := ascan(xCLAS_FIS,SWN->WN_TEC)//PosIpi
		If npElem==0
			AADD(xCLAS_FIS,SWN->WN_TEC)
		Endif

		_nValUnit := SWN->WN_VALOR / SWN->WN_QUANT      // Aguardar V.4.07 para ter valor do Item no SWN
				
		AADD( xCOD_PRO  , SWN->WN_PRODUTO )
		AADD( xFornece	, SWN->WN_FORNECE )
		AADD( xPo_Num	, SWN->WN_PO_NUM )
		AADD( xQTD_PRO  , SWN->WN_QUANT )
		AADD( xPRE_UNI  , _nValUnit )
		AADD( xVAL_IPI  , SWN->WN_VALIPI )
		AADD( xVAL_MERC , SWN->WN_VALOR )
		AADD( xICMS 	, SWN->WN_ICMS_A )
		
		dbSelectArea("SW6")
		dbSetOrder(1)
		dbSeek(xFilial("SW6")+SWN->WN_HAWB)
		di		:=	SW6->W6_DI_NUM
		pesob	:=	SW6->W6_PESO_BR
		
		_Vol:=""
		_Vol2:=""
//		_Vol:=E_Field2(xFilial("SW6")+SWN->WN_HAWB,"SW6","1","W6_VOLUMES")
		_Vol2:=MSMM(W6_VOLUMES)
		
		dbSelectArea("SYD")
		dbSetOrder(1)
		dbSeek(xfilial("SYD")+SWN->WN_TEC+SWN->WN_EX_NCM+SWN->WN_EX_NBM)
		
		//       AADD( xICMS , IIf(Empty(SYD->YD_ICMS_RE),0,SYD->YD_ICMS_RE ) )
		AADD( xIPI  , SYD ->YD_PER_IPI )
		
		nTotDet := nTotDet + 1
		
		_CLASFIS:=""
		npElem := ascan(xCLAS_FIS,SWN->WN_TEC)//PosIpi
		
		DO CASE
			CASE npElem == 1
				_CLASFIS := "A"				
			CASE npElem == 2
				_CLASFIS := "B"				
			CASE npElem == 3
				_CLASFIS := "C"				
			CASE npElem == 4
				_CLASFIS := "D"				
			CASE npElem == 5
				_CLASFIS := "E"				
			CASE npElem == 6
				_CLASFIS := "F"
			CASE npElem == 7
				_CLASFIS := "G"
			CASE npElem == 8
				_CLASFIS := "H"
			CASE npElem == 9
				_CLASFIS := "I"												
			CASE npElem == 10
				_CLASFIS := "J"				
		EndCase
		
		nPteste := Ascan(xCLFISCAL,_CLASFIS)
		If nPteste == 0
			AADD(xCLFISCAL,_CLASFIS)
		Endif
		
		
		
		AADD(xCOD_FIS ,_CLASFIS)
		
		dbSelectArea( "SWN" )
		dbskip()
		
	EndDo
	
	xDESC_PRO  := {}      // Descricao do produto
	xDESC_PRO2 := {}
	xDESC_PRO3 := {}
	xUNID_PRO  := {}      // Unidade do Produto
	xALIQISS   := {}
	xISS       := {}      // Aliquota de ISS
	xTIPO_PRO  := {}      // Tipo do Produto
	xLUCRO     := {}      // Margem de Lucro p/ ICMS Solidario
	xPos       := 0
	xPOSIPI    := {}      // Posicao do IPI
	xPOS2      := {}      // Posicao real do IPI
	xPOSC      := {}      // Posicao da classificacao fiscal
	nContar    := 0
	nContador  := 0
	DESCRICAO	:=""        
	
	For I := 1 to Len( xCOD_PRO )	
	
		dbSelectArea("SW3")		
		dbSetOrder(1) //W3_FILIAL+W3_PO_NUM+W3_CC+W3_SI_NUM+W3_COD_I                                                                                                                    
		If dbSeek(xFilial("SW3")+xPo_Num[i])
			Do While !EOF() .and. xPo_Num[i] == SW3->W3_PO_NUM
				If SW3->W3_COD_I == xCOD_PRO[ I ]
					AADD(xFabric , SW3->W3_FABR)
					exit
				Endif
				DbSkip()				
			Enddo					
		Endif                                           
		dbCloseArea("SW3")
		
		dbSelectArea("SA5")		
		dbSetOrder(3) //A5_FILIAL+A5_PRODUTO+A5_FABR+A5_FORNECE+A5_LOJA                                                                                                                 
		If dbSeek(xFilial("SA5")+xCOD_PRO[ I ] + xFabric[i] + xFornece[i])
			AADD(xPartNumber , SA5->A5_PARTOPC)
		Endif
		dbCloseArea("SA5")

		
		dbSelectArea( "SB1" ) // Descricao Generica do Produto
		dbSetOrder( 1 )
		If DbSeek( xFilial( "SB1" ) + xCOD_PRO[ I ] )
			DESCRICAO:=MSMM(SB1 -> B1_DESC_P)+ Space(1) + xPartNumber[i]
			AADD( xDESC_PRO,  substr(DESCRICAO , 001 , 49 ))
			AADD( xDESC_PRO2, substr(DESCRICAO , 050 , 49 ))
			AADD( xDESC_PRO3, substr(DESCRICAO , 099 , 49 ))
			AADD( xALIQISS  , SB1 -> B1_ALIQISS )
			AADD( xUNID_PRO , SB1 -> B1_UM )
			AADD( xPOSIPI   , SB1 -> B1_POSIPI )
			AADD( xISS      , SB1 -> B1_ALIQISS )
			AADD( xTIPO_PRO , SB1 -> B1_TIPO )
			AADD( xLUCRO    , SB1 -> B1_PICMRET )
			xCodTrib := SUBSTR(SB1->B1_ORIGEM,1,1)
		Endif
		
		dbSelectArea( "SF4" )                // * Tipos de Entrada e Saida
		dbSetOrder(1)
		dbSeek(xFilial( "SF4" ) + SD1->D1_TES )
		
		xNATUREZA := SF4->F4_TEXTO             // Natureza da Operacao
		
		xCodTrib := xCodTrib + SF4->F4_SITTRIB
		AADD(xCOD_TRIB,xCodTrib)
		If Ascan(xMEN_TRIB,xCodTrib)==0
			AADD(xMEN_TRIB,xCodTrib)
		Endif
		
	Next
	
	//Alimenta variaveis para posicionar o IPI
	nContar:=I-1
	for nContas:=1 to nContar
		AADD(xPosc,0)
		AADD(xPos2,".")
	next nContas
	
	//Acerta posicionamento do IPI
	For nContas1:=1 to nContar
		If ( xPosc[nContas1]==0 )
			nContador:=nContador+1
		Endif
		For nContas2:=1 to nContar
			If ( xPosipi[nContas1]==xPosipi[nContas2] .and. xPosc[nContas2]==0 )
				xPosc[nContas2]:=nContador
			Endif
		Next nContas2
	next nContas1
	
	//Acerta IPI para impressao
	nContador:=1
	For nContas1:=1 to nContar
		If ( xPosc[nContas1]==nContador )
			xPos2[nContador]:=xPosipi[nContas1]
			nContador:=nContador+1
		Endif
	Next nContas1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa da Condicao de Pagto               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("SE4")
	dbSetOrder(1)
	dbSeek(xFilial("SE4")+xCOND_PAG)
	
	xDESC_PAG := SE4->E4_DESCRI
	
	If xTIPO == "D"
		
		dbSelectArea("SA1")                // * Cadastro de Clientes
		dbSetOrder(1)
		dbSeek(xFilial()+xCLIENTE)
		
		xNOME_CLI := SA1->A1_NOME               // Nome
		xEND_CLI  := SA1->A1_END                // Endereco
		xBAIRRO   := SA1->A1_BAIRRO             // Bairro
		xCEP      := SA1->A1_CEP                // CEP
		xCOB_CLI  := ""                         // Endereco de Cobranca
		xREC_CLI  := ""                         // Endereco de Entrega
		xMUN_CLI  := SA1->A1_MUN                // Municipio
		xEST_CLI  := SA1->A1_EST                // Estado
		xCGC_CLI  := SA1->A1_CGC                // CGC
		xINSC_CLI := SA1->A1_INSCR              // Inscricao estadual
		xTEL      := SA1->A1_TEL                // Telefone
		xFAX      := SA1->A1_FAX                // Fax
		xDATA_ORI := ""
		
		If xTIPO == "D"
			
			dbSelectArea("SF2")
			dbSetOrder(1)
			dbSeek(xFilial()+xNF_ORI+xSERIE_ORI)
			
			If Found()
				xDATA_ORI := SF2->F2_EMISSAO
			Else
				xDATA_ORI := CTOD("")
			EndIf
			
		EndIf
		
	Else
		
		dbSelectArea("SA2")                     // Cadastro de Fornecedores
		dbSetOrder(1)
		dbSeek(xFilial()+xCLIENTE)
		
		xNOME_CLI := SA2->A2_NOME               // Nome
		xEND_CLI  := SA2->A2_END                // Endereco
		xBAIRRO   := SA2->A2_BAIRRO             // Bairro
		xCEP      := SA2->A2_CEP                // CEP
		xCOB_CLI  := ""                         // Endereco de Cobranca
		xREC_CLI  := ""                         // Endereco de Entrega
		xMUN_CLI  := SA2->A2_MUN                // Municipio
		xEST_CLI  := SA2->A2_EST                // Estado
		xCGC_CLI  := SA2->A2_CGC                // CGC
		xINSC_CLI := SA2->A2_INSCR              // Inscricao estadual
		xTEL      := SA2->A2_TEL                // Telefone
		xFAX      := SA2->A2_FAX                // Fax
		xCOD_TRANSP:= SA2->A2_TRANSP            // Codigo do Transportador
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona o SA4 para buscar a Transportadora                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DbSelectArea("SA4")
	DbSetOrder(1)
	DbSeek(xFilial("SA4")+xCOD_TRANSP)
	xA4Nome := SA4->A4_NOME
	xA4Est  := SA4->A4_EST
	xA4CGC  := SA4->A4_CGC
	xA4End  := SA4->A4_END
	xA4Mun  := SA4->A4_MUN
	xA4Est  := SA4->A4_EST
	
	dbSelectArea("SF4")                        // Tipos de Entrada e Saida
	dbSetOrder(1)
	dbSeek(xFilial()+xTES[1])
	
	xNATUREZA:=SF4->F4_TEXTO                   // Natureza da Operacao
	
	Imprime()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Termino da Impressao da Nota Fiscal                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	IncRegua()                    // Termometro de Impressao
	
	//	nLin:=nLinIni+nTamNF    // Posiciona proximo formulario
	
	//	SetPrc(0,0)
	
	dbSelectArea("SF1")     //
	dbSetOrder(1)           // Reestabelece Area Principal de Pesquisa
	dbSkip()                // e passa para a proxima Nota Fiscal
	
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                                                              ³
//³                      FIM DA IMPRESSAO                        ³
//³                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fechamento do Programa da Nota Fiscal                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ nLin, 000 PSAY " "

dbSelectArea("SF1")
Retindex("SF1")
dbSelectArea("SD1")
Retindex("SD1")
Set Device To Screen

If aReturn[5] == 1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IMPRIME  ³ Autor ³   Marcos Simidu       ³ Data ³ 20/12/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime a Nota Fiscal de Entrada e de Saida                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico RDMAKE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Imprime()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                                                              ³
//³              IMPRESSAO DA N.F. DA Nfiscal                    ³
//³                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ nLin, 00  PSAY Chr(15)
@ 02,106 PSAY "X"
@ 02,129 PSAY xNUM_NF
@ 07, 004 PSAY xNATUREZA
@ 07, 047 PSAY xCF[1] Picture "@R 9.999"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao dos Dados do Cliente      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ 10, 004  PSAY xNOME_CLI

If !EMPTY(xCGC_CLI)
	@ 10, 085  PSAY xCGC_CLI Picture "@R 99.999.999/9999-99"
Else
	@ 10, 085  PSAY "  "
Endif

@ 10, 124 PSAY xEMISSAO

@ 12,004 PSAY xEND_CLI
@ 12,073 PSAY xBAIRRO
If len(xCEP)>5
	@ 12, 100  PSAY xCEP Picture "@R 99999-999"
Else
	@ 12, 100  PSAY xCEP Picture "@R 99999"
Endif

@ 14, 004  PSAY xMUN_CLI

@ 14, 076  PSAY xEST_CLI
@ 14, 085  PSAY xINSC_CLI

nLin := 20

ImpDet()                // Imprime linhas de detalhe da Nota Fiscal
IncRegua()              // Termometro de Impressao


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao de Calculos de Impostos  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 41, 012  PSAY xBASE_ICMS  Picture "@E 99,999,999.99"
@ 41, 040  PSAY xVALOR_ICMS Picture "@E 999,999.99"
@ 41, 120  PSAY xVALOR_MERC Picture "@E 99,999,999.99"

@ 43, 012 PSAY xFRETE          Picture "@E 9,999.99"
@ 43, 040 PSAY xSEGURO         Picture "@E 999,999.99"
@ 43, 095 PSAY xVALOR_IPI      Picture "@E 999,999.99"
@ 43, 120 PSAY xTOT_FAT        Picture "@E 99,999,999.99"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao Dados da Transportadora  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ 46, 003 PSAY xA4NOME

@ 48, 003 PSAY xA4END
@ 48, 075 PSAY xA4MUN
@ 48, 105 PSAY xA4EST
//volume
@ 50, 097 PSAY pesob  Picture "@e 999,999.999" //074
@ 50, 120 PSAY pesol Picture "@e 999,999.9999"       //097


/**********POSICAO 6
If ( Len( xPOS2 ) > 5 )
@ nLin, 01 PSAY If( !Empty( xPOS2[ 6 ] ),;
Transf( xPOS2[ 6 ], "@r 9999.99.9999" ), "" )
EndIf
nLin := nLin + 1
*/

nLin := 53
nCol := 4

For nCont := 1 to Len(xCLFISCAL)
/*	If  nCont >= 8
//		nCol:=20
		nlin:=53
	Endif*/
	@ nLin, nCol   PSAY xCLFISCAL[nCont] + "-"
	@ nLin, nCol+ 02 PSAY Transform(xCLAS_FIS[nCont],"@r 9999.99.99")
	nLin++
Next

@ 063, 126 PSAY xNUM_NF
@ 064, 000 PSAY " "

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                                                              ³
//³                   FUNCOES ESPECIFICAS                        ³
//³                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VERIMP   ³ Autor ³   Marcos Simidu       ³ Data ³ 20/12/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica posicionamento de papel na Impressora             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Nfiscal                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da Funcao    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Static Function VerImp()

nLin:= 0                // Contador de Linhas
nLinIni:=0
If aReturn[5]==2
	
	nOpc       := 1
	#IFNDEF WINDOWS
		cCor       := "B/BG"
	#ENDIF
	While .T.
		
		SetPrc(0,0)
		dbCommitAll()
		
		@ nLin ,000 PSAY " "
		@ nLin ,004 PSAY "*"
		@ nLin ,022 PSAY "."
		#IFNDEF WINDOWS
			Set Device to Screen
			DrawAdvWindow(" Formulario ",10,25,14,56)
			SetColor(cCor)
			@ 12,27 Say "Formulario esta posicionado?"
			nOpc:=Menuh({"Sim","Nao","Cancela Impressao"},14,26,"b/w,w+/n,r/w","SNC","",1)
			Set Device to Print
		#ELSE
			IF MsgYesNo("Fomulario esta posicionado ? ")
				nOpc := 1
			ElseIF MsgYesNo("Tenta Novamente ? ")
				nOpc := 2
			Else
				nOpc := 3
			Endif
		#ENDIF
		
		Do Case
			Case nOpc==1
				lContinua:=.T.
				Exit
			Case nOpc==2
				Loop
			Case nOpc==3
				lContinua:=.F.
				Return
		EndCase
	End
Endif

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IMPDET   ³ Autor ³ Luis Guilherme B.R.O. ³ Data ³ 11/11/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de Linhas de Detalhe da Nota Fiscal              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SAGA                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da Funcao    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Static Function IMPDET()

nLin    := 20
nTamDet := 17 //16           // Tamanho da Area de Detalhe
_nCont  := 0
//nIniImp := nLin + 2     // Linha de Inicio de Impressao de Detalhe
I:= 0
J:= 0
Q:= 0
M:= 1

xB_ICMS_SOL:=0          // Base  do ICMS Solidario
xV_ICMS_SOL:=0          // Valor do ICMS Solidario

For I:=1 to nTamDet
	
	If I<=Len(xCOD_PRO)
		
		@ nLin, 004  PSAY xCOD_PRO[I] //1
		@ nLin, 015  PSAY xDESC_PRO[I] //21
		
		If !Empty( xDESC_PRO2[I] )
			nlin := nlin + 1
			@ nLin, 004  PSAY Space(15)
			@ nLin, 015  PSAY xDESC_PRO2[I] //21
			
		EndIf
		
		If !Empty( xDESC_PRO3[I] )
			nlin := nlin + 1
			@ nLin, 004  PSAY Space(15)
			@ nLin, 015  PSAY xDESC_PRO3[I] //21
			
		EndIf
		
		//		@ nLin, 069  PSAY _aCLASFIS[I]
		@ nLin, 069  PSAY xCOD_FIS[I]
		@ nLin, 071  PSAY xCOD_TRIB[I]
		@ nLin, 075  PSAY xUNID_PRO[I]
		@ nLin, 077  PSAY xQTD_PRO[I]    Picture "@ez 9999999.999"
		@ nLin, 092  PSAY xPRE_UNI[I]    Picture "@ez 999,999.999"
		@ nLin, 108  PSAY xVAL_MERC[I]   Picture "@e 99,999,999.99"
		@ nLin, 123  PSAY xICMS[I]       Picture "@e 99"
		@ nLin, 127  PSAY xIPI[I]        Picture "@e 99"
		_nValIPI := (xVAL_MERC[I] * xIPI[I]) /100
		@ nLin, 130  PSAY _nValIPI       Picture "@e 99,999,999.99"
		J:=J+1
		
	Endif
	nlin := nlin + 1
	_nCont := _nCont + 1
	
Next

@ 038,001 PSAY "Processo: " + process + Space(2) + "DI: " + di //+ Space(2) + "Envoice : " //+ invoice

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DUPLIC   ³ Autor ³ Luis Guilherme B.R.O. ³ Data ³ 10/11/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Parcelamento das Duplicacatas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFAT SAGA                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da Funcao    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Static Function DUPLIC()

@ nLin, nCol  PSAY xVENC_DUP[AA]
AA:=AA+1

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DUP1     ³ Autor ³ Luis Guilherme B.R.O. ³ Data ³ 10/11/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Parcelamento das Duplicacatas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFAT SAGA                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da Funcao    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Static Function DUP1()

@ nLin, nCol  PSAY xVALOR_DUP[AA]
AA:=AA+1
Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

