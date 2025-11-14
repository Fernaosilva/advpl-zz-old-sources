#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CRWM01	³AUTOR: ³ Alessandro Freire     ³DATA: ³ 20/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Importação das notas fiscais de entrada via EDI		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - EDI  	     			                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 		      ³		   ³Definido nlinha como private, pois ao passar  ³±±
±±³               ³        ³como parametro da funcao VldReg0, o conteudo  ³±±
±±³               ³        ³da mesma era alterado.                        ³±±
±±³ Alberto       ³        ³Tratar a varivel cnota com 9 digitos em funcao³±±
±±³               ³        ³do Protheus 10.                               ³±±
±±³ Alberto       ³        ³Preencher o numero da nota com zeros para     ³±±
±±³               ³        ³totalizar os 9 digit. em funcao do protheus 10³±±
±±³Allan Bonfim   ³21/09/10³Puxar a conta contábil do cadastro do produto ³±±
±±³               ³        ³e criar diretório de Log - Chamado 204885	  ³±±
±±³Michele Silva  ³07/03/12³Chamado 234318 referente a modificacao do tipo³±±
±±³               ³        ³de documento para CTR-e.                      ³±±
±±³               ³        ³                                              ³±±
±±³Felipe Geraldo ³31/05/12³Projeto Protheus 11 - Substituicao do SetOrder³±±
±±³               ³        ³por Nickname                                  ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User Function CRWM01()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private oLeTxt
Private cString := "SF1"
Private nLinha	:= 0 // Katia - (JMJ) 09/11/2005
CriaSx1()
Pergunte("CRWM01",.F.)

dbSelectArea("SF1")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da tela de processamento.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ 200,1 TO 390,390 DIALOG oLeTxt TITLE OemToAnsi("EDI - Documentos de Entrada")
@ 02,10 TO 080,190
@ 10,018 Say " Este programa ira ler o conteudo de um arquivo texto, conforme   "
@ 18,018 Say " os parametros definidos pelo usuario, com os registros do arquivo"
@ 26,018 Say " SF1 - Documentos de entrada                                      "

@ 80,098 BMPBUTTON TYPE 01 ACTION OkLeTxt()
@ 80,128 BMPBUTTON TYPE 02 ACTION Close(oLeTxt)
@ 80,158 BMPBUTTON TYPE 05 ACTION Pergunte("CRWM01",.T.)

Activate Dialog oLeTxt Centered

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ OKLETXT  º Autor ³ Alessandro Freire  º Data ³  20/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao chamada pelo botao OK na tela inicial de processamenº±±
±±º          ³ to. Executa a leitura do arquivo texto.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function OkLeTxt()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abertura do arquivo texto                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nDocs		:= 0
Private nHdl   := fOpen(mv_par01,68)
Private cEOL   := "CHR(13)+CHR(10)"

If Empty(cEOL)
	cEOL := CHR(13)+CHR(10)
Else
	cEOL := Trim(cEOL)
	cEOL := &cEOL
Endif

If nHdl == -1
	MsgAlert("O arquivo de nome "+mv_par01+" nao pôde ser aberto! Verifique os parâmetros.","Atenção!")
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa a regua de processamento                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Processa({|| RunCont() },"Processando...")
Return(.t.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ RUNCONT  º Autor ³ Alessandro Freire  º Data ³  20/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela PROCESSA.  A funcao PROCESSA  º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunCont()

Local nTamFile, nTamLin, cBuffer, nBtLidos
Local aErros := {}, nDocs := 0

Local cReg0		:= ""
Local cQtdDoc	:= ""
Local dData		:= ""
Local cSeq		:= ""
Local cCnpj		:= ""
Local cBrancos	:= ""
//Local nLinha	:= 0 - Katia (JMJ) - 09/11/2005
Local lDifReg1	:= .f.
Local lDifReg2	:= .f.
Local cTipo     := ''
nLinha := 0 // Katia (JMJ) - 09/11/2005
nTamFile := fSeek(nHdl,0,2) // Tamanho do arquivo em bytes
nTamLin  := 147+Len(cEOL)   // Tamanho de cada linha em bytes
cBuffer  := Space(nTamLin)  // Variavel para criacao da linha do registro para leitura
fSeek(nHdl,0,0)             // Retorna ao 1o. byte do arquivo
ProcRegua(nTamFile/nTamLin) // Numero de registros a processar

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Lê o registro 0 - Header do Arquivo                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nBtLidos	:= fRead(nHdl,@cBuffer,nTamLin)      // Leitura da primeira linha do arquivo texto

cReg0		:= SubStr( cBuffer, 001, 001 )       // Número do Registro
cQtdDoc	    := SubStr( cBuffer, 002, 006 )       // Quantidade de Documentos
dData		:= SubStr( cBuffer, 008, 002 ) + "/"
dData		+= SubStr( cBuffer, 010, 002 ) + "/"
dData		+= SubStr( cBuffer, 012, 002 )
dData		:= CtoD(dData)					     		 // Data de Geração do Arquivo
cSeq		:= SubStr( cBuffer, 014, 009 )       // Sequencia de Envio
cCnpj		:= SubStr( cBuffer, 023, 014 )       // CNPJ do Emissor da Nota Fiscal
cBrancos	:= SubStr( cBuffer, 037, 147 )       // Brancos
nLinha 	+= 1
cFornece	:= ""
cLoja		:= ""
cCliente    := ""
cAeSitc     := ""
cAeSiti     := ""
cPreco      := 0
cQtdeAe     := 0
cProdAe     := ""
cCond       := ""
cQuje       := 0
cPedCom     := ""
cIteCom     := ""
cNumPed     := ""
cItePed     := ""

If ! VldReg0( cReg0, cQtdDoc, dData, cSeq, cCnpj, cBrancos, @cFornece, @cLoja )
	Return(.f.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Lê os registros 1 - Header da Nota e 2 - Detalhe da Nota³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRegAnt		:= " "
aTempHead   := {}
aTempDet	:= {}
aHead		:= {}
aDet		:= {}
cCliente    := ""
cAeSitc     := ""
cAeSiti     := ""
cPreco      := 0
cQtdeAe     := 0
cProdAe     := ""
cCond       := ""
cQuje       := 0

While nBtLidos >= nTamLin

    nBtLidos	:= fRead(nHdl,@cBuffer,nTamLin)
	nLinha		+= 1
	cRegAtu		:= SubStr(cBuffer,1,1) <> "1"
	
	IncProc( "Processando Linha " + AllTrim(Str(nLinha)) )
	
	// Caso o cabeçalho ou os itens da nota apresentem algum problema, vai para o próximo cabeçalho
	If lDifReg1 .or. lDifReg2
		aTempHead	    := {}
		aTempDet		:= {}
		If SubStr(cBuffer,1,1) <> "1" .and. SubStr(cBuffer,1,1) <> "3"
			Loop
		Else
			lDifReg1	:= .f.
			lDifReg2	:= .f.
		EndIf
	EndIf
	
	// executa a gravação no array definitivo da nota e dos itens da nota que foram validados como OK
	If ! Empty(aTempHead) .and. ! Empty(aTempDet) .and. (SubStr(cBuffer,1,1) == "1" .or. SubStr(cBuffer,1,1) == "3")
		
		// Carrego o begin transaction para haver a possibilidade de rollback
        // Begin Transaction
		
		// Grava o header da nota fiscal
		dbSelectArea("SF1")
		RecLock("SF1",.T.)
		SF1->F1_FILIAL		:= xFilial()
		SF1->F1_DOC			:= cNota
		SF1->F1_TIPO		:= cTipo
		SF1->F1_SERIE		:= cSerie
		SF1->F1_FORNECE	    := cFornece
		SF1->F1_LOJA		:= cLoja
		SF1->F1_COND		:= cCondPag
		SF1->F1_EMISSAO	    := dEmissao
		SF1->F1_EST			:= SA2->A2_EST
		SF1->F1_DTDIGIT	    := dDataBase
		SF1->F1_ESPECIE	    := "CTE"    //Michele Silva | 07/03/2012 | Chamado 234318: alteração para tipo de documento
//		SF1->F1_ESPECIE	    := "CTR"
		SF1->F1_SCDOCF1	    := cNota1
		SF1->F1_SCSERF1	    := cSerie1
		SF1->F1_SCDOCF2	    := cNota2
		SF1->F1_SCSERF2	    := cSerie2
		SF1->F1_SCDOCF3	    := cNota3
		SF1->F1_SCSERF3  	:= cSerie3
		SF1->F1_SCDOCF4	    := cNota4
		SF1->F1_SCSERF4	    := cSerie4
		SF1->F1_SCDOCF5	    := cNota5
		SF1->F1_SCSERF5	    := cSerie5
		MsUnlock()
		
		// Grava os itens da nota fiscal
		dbSelectArea("SD1")
		For nI := 1 to Len( aTempDet )
			RecLock("SD1",.T.)
			SD1->D1_FILIAL		:= xFilial()
			SD1->D1_COD			:= aTempDet[nI,1]
			SD1->D1_LOCAL		:= "01"
			SD1->D1_CDESCRI	    := SB1->B1_DESC
			SD1->D1_UM			:= SB1->B1_UM
			SD1->D1_TP			:= SB1->B1_TIPO
			SD1->D1_NFORI		:= iif( empty(cNota1) , 'XXXXXX', cNota1  )
			SD1->D1_SERIORI	    := iif( empty(cSerie1), 'XXX'   , cSerie1 )
			//			SD1->D1_CLASFIS	:= '000'  RB
*-----------------------------------------------------------------------------------*
* Allan Bonfim - 21/09/2010                                                                   * 
*-----------------------------------------------------------------------------------*		   
			If EMPTY (SB1->B1_CONTA)
				SD1->D1_CONTA		:= aTempDet[nI,1]
    		Else
				SD1->D1_CONTA		:= SB1->B1_CONTA
			EndIf                                                                              
*-----------------------------------------------------------------------------------*			
			SD1->D1_FORNECE     := cFornece
			SD1->D1_LOJA		:= cLoja
			SD1->D1_DTDIGIT	    := dDataBase
			SD1->D1_EMISSAO	    := dEmissao
			SD1->D1_GRUPO		:= SB1->B1_GRUPO
			SD1->D1_TIPO		:= cTipo
			SD1->D1_CC			:= aTempDet[nI,2]
			SD1->D1_QUANT		:= aTempDet[nI,3] //RB
			SD1->D1_VUNIT		:= aTempDet[nI,4]
			SD1->D1_TOTAL		:= aTempDet[nI,5]
			//			SD1->D1_TES			:= aTempDet[nI,6]
			//			SD1->D1_CF			:= aTempDet[nI,7]
			SD1->D1_DOC			:= aTempDet[nI,8]
			SD1->D1_SERIE		:= aTempDet[nI,9]
			SD1->D1_ITEM		:= aTempDet[nI,10]
			SD1->D1_PICM		:= 12
			SD1->D1_PEDIDO      := cNumPed
			SD1->D1_ITEMPC      := cItePed
			MsUnlock()        
		Next nI

		cCliente    := ""
		cDocFor     := ""
		cAeSitc     := ""
		cAeSiti     := ""
		cPreco      := 0
		cQtdeAe     := 0
		cProdAe     := ""
		cCond       := ""
		cQuje       := 0

	EndIf
	
	// Lê o Header da Nota Fiscal
	If SubStr(cBuffer,1,1) == "1"
		aTempHead	:= {}
		aTempDet	:= {}
		cReg1 		:= SubStr(cBuffer,001,001)
		cTipo 		:= SubStr(cBuffer,002,001)
        *----------------*
        * Alberto 19/09/08 *
        *----------------*
		cNota		:= "000"+SubStr(cBuffer,003,006)
        *----------------*
		cSerie		:= SubStr(cBuffer,009,003)
		cCondPag	:= SubStr(cBuffer,012,003)
		cEmissao	:= SubStr(cBuffer,015,006)
        *----------------*
        * Alberto 19/09/08 *
        *----------------*
		cNota1		:= SubStr(cBuffer,021,006)
        If !empty(cNota1)
			cNota1		:= "000"+SubStr(cBuffer,021,006)
        Endif
        *----------------*
		cSerie1		:= SubStr(cBuffer,027,003)
        *----------------*
        * Alberto 19/09/08 *
        *----------------*
		cNota2		:= SubStr(cBuffer,030,006)
        If !empty(cNota2)
			cNota2		:= "000"+SubStr(cBuffer,030,006)
        Endif
        *----------------*
		cSerie2		:= SubStr(cBuffer,036,003)
        *----------------*
        * Alberto 19/09/08 *
        *----------------*
    	cNota3		:= SubStr(cBuffer,039,006)
        If !empty(cNota3)
			cNota3		:= "000"+SubStr(cBuffer,039,006)
        Endif
        *----------------*
		cSerie3		:= SubStr(cBuffer,045,003)
        *----------------*
        * Alberto 19/09/08 *
        *----------------*
		cNota4		:= SubStr(cBuffer,048,006)
        If !empty(cNota4)
			cNota4		:= "000"+SubStr(cBuffer,048,006)
        Endif
        *----------------*
		cSerie4		:= SubStr(cBuffer,054,003)
        *----------------*
        * Alberto 19/09/08 *
        *----------------*
		cNota5		:= SubStr(cBuffer,057,006)
        If !empty(cNota5)
			cNota5		:= "000"+SubStr(cBuffer,057,006)
        Endif 
        *----------------*
		cSerie5		:= SubStr(cBuffer,063,003)
		nDocs		+= 1
		dEmissao	:= SubStr(cEmissao,1,2) + "/"
		dEmissao	+= SubStr(cEmissao,3,2) + "/"
		dEmissao	+= SubStr(cEmissao,5,2)
		dEmissao	:= cTod(dEmissao)
		
		// Verifica se o documento de entrada já existe
		dbSelectArea("SF1")
		dbSetOrder(1)
		If dbSeek(xFilial() + cNota + cSerie + cFornece + cLoja + cTipo ) .and. SubStr(cBuffer,1,1) == "1"
           lDifReg1		:= .t.
		   nDocs		-= 1
		   cMsg			:= "Linha " + AllTrim(Str(nLinha)) + ". "
		   cMsg 		+= "Documento " + Trim(cNota + " " + cSerie) + " já existe. "
		   cMsg			+= "Esta nota não será importada."
		   MsgInfo(cMsg,"Docto. já existe")
		   AAdd(aErros, cMsg + cEOL )
           lDifReg2 := .t.
		   Loop
        Else
		   *-----------------------------------------------------------------------------------*
		   * Alberto - 19/09/08                                                                          * 
		   * pesquisar se existe a nf com 6 digitos em funcao da alteracao do campo F1_DOC no protheus 10* 
		   *-----------------------------------------------------------------------------------*
           If dbSeek(xFilial() + substr(cNota,4,6)+space(3) + cSerie + cFornece + cLoja + cTipo ) .and. SubStr(cBuffer,1,1) == "1"
	           lDifReg1		:= .t.
			   nDocs		-= 1
			   cMsg			:= "Linha " + AllTrim(Str(nLinha)) + ". "
			   cMsg 		+= "Documento " + Trim(substr(cNota,4,6) + " " + cSerie) + " já existe. "
			   cMsg			+= "Esta nota não será importada."
			   MsgInfo(cMsg,"Docto. já existe")
			   AAdd(aErros, cMsg + cEOL )
    	       lDifReg2 := .t.
			   Loop
           Endif
		EndIf
		
		
	Endif

    // Se for conhecimento de transporte, verifica se as 5 notas fiscais de saída existem. Caso não existam,
	// a nota fiscal não é importada

	If cTipo == "C"
	
	   DbSelectArea("SF2")
	   DbGotop()
       DbSetOrder(8)
	   
	   If DbSeek(xFilial("SF2")+cNota+cSerie+cFornece+cLoja)
          nDocs	-= 1
	      cMsg	:= "Linha " + AllTrim(Str(nLinha)) + ". "
		  cMsg	+= "A nota de conhecimento " + AllTrim(cNota + " " + cSerie)
		  cMsg	+= " Já existe em nosso cadastro, por favor verificar "
		  MsgInfo(cMsg)
		  AAdd(aErros, cMsg + cEOL )
		  lDifReg2 := .t.
		  Loop
	   *-----------------------------------------------------------------------------------*
	   * Alberto - 19/09/08                                                                          * 
	   * pesquisar se existe a nf com 6 digitos em funcao da alteracao do campo F1_DOC no protheus 10* 
	   *-----------------------------------------------------------------------------------*
       Else 
		   If DbSeek(xFilial("SF2")+substr(cNota,4,6)+space(3)+cSerie+cFornece+cLoja)
    	      nDocs	-= 1
	    	  cMsg	:= "Linha " + AllTrim(Str(nLinha)) + ". "
			  cMsg	+= "A nota de conhecimento " + AllTrim(substr(cNota,4,6) + " " + cSerie)
			  cMsg	+= " Já existe em nosso cadastro, por favor verificar "
			  MsgInfo(cMsg)
			  AAdd(aErros, cMsg + cEOL )
			  lDifReg2 := .t.
			  Loop
           Endif
	   *-----------------------------------------------------------------------------------*
       Endif	  
	   
       DbSetOrder(1)
			
	   If ! Empty(cNota1)
	      If ! dbSeek( xFilial() + cNota1 + cSerie1 )
			   *-----------------------------------------------------------------------------------*
			   * Alberto - 19/09/08                                                                          * 
			   * pesquisar se existe a nf com 6 digitos em funcao da alteracao do campo F1_DOC no protheus 10* 
			   *-----------------------------------------------------------------------------------*
		       If ! dbSeek( xFilial() + substr(cNota1,4,6)+space(3) + cSerie1 )
	              nDocs	-= 1
			      cMsg	:= "Linha " + AllTrim(Str(nLinha)) + ". "
			      cMsg	+= "A nota de saída " + AllTrim(cNota1 + " " + cSerie1)
			      cMsg	+= " atrelada ao conhecimento de transporte não existe em nosso cadastro. "
			      cMsg	+= "A nota não será importada."
			      MsgInfo(cMsg)
			      AAdd(aErros, cMsg + cEOL )
			      lDifReg2 := .t.
			      Loop
               Else
	              cCliente := SF2->F2_CLIENTE+SF2->F2_LOJA	
    	          cDocFor  := SF2->F2_SCDOCFR+SF2->F2_SCSERFR+SF2->F2_SCFORFR+SF2->F2_SCLOJFR

        	      If !Empty(cDocFor)
    	    	     nDocs	-= 1
		            	cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
			         cMsg 	+= " A nossa nota já esta amarrada ao conhecimento No. " 
			         cMsg     += cDocFor
			         MsgInfo(cMsg)
		    	     AAdd(aErros, cMsg + cEOL )
		        	 lDifReg2 := .t.
			         Loop
    	          Endif

               Endif
          Else
             cCliente := SF2->F2_CLIENTE+SF2->F2_LOJA	
             cDocFor  := SF2->F2_SCDOCFR+SF2->F2_SCSERFR+SF2->F2_SCFORFR+SF2->F2_SCLOJFR

             If !Empty(cDocFor)
    	        nDocs	-= 1
		        cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
		        cMsg 	+= " A nossa nota já esta amarrada ao conhecimento No. " 
		        cMsg     += cDocFor
		        MsgInfo(cMsg)
		        AAdd(aErros, cMsg + cEOL )
		        lDifReg2 := .t.
		        Loop
             Endif

		  EndIf
	   EndIf
			
	   If ! Empty(cNota2)
		  If ! dbSeek( xFilial() + cNota2 + cSerie2 )
			   *-----------------------------------------------------------------------------------*
			   * Alberto - 19/09/08                                                                          * 
			   * pesquisar se existe a nf com 6 digitos em funcao da alteracao do campo F1_DOC no protheus 10* 
			   *-----------------------------------------------------------------------------------*
			  If ! dbSeek( xFilial() + substr(cNota2,4,6)+space(3) + cSerie2 )
				 nDocs	-= 1
				 cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
				 cMsg	+= "A nota de saída " + AllTrim(cNota2 + " " + cSerie2)
				 cMsg 	+= " atrelada ao conhecimento de transporte não existe em nosso cadastro. "
				 cMsg	+= "A nota não será importada."
				 MsgInfo(cMsg)
				 AAdd(aErros, cMsg + cEOL )
				 lDifReg2 := .t.
				 Loop
              Else
	             cCliente := SF2->F2_CLIENTE+SF2->F2_LOJA	
    	         cDocFor  := SF2->F2_SCDOCFR+SF2->F2_SCSERFR+SF2->F2_SCFORFR+SF2->F2_SCLOJFR             

        	     If !Empty(cDocFor)
    	    	    nDocs	-= 1
		        	cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
			        cMsg 	+= " A nossa nota já esta amarrada ao conhecimento No. " 
			        cMsg     += cDocFor
			        MsgInfo(cMsg)
		    	    AAdd(aErros, cMsg + cEOL )
		        	lDifReg2 := .t.
			        Loop
    	         Endif

              Endif 
          Else
             cCliente := SF2->F2_CLIENTE+SF2->F2_LOJA	
             cDocFor  := SF2->F2_SCDOCFR+SF2->F2_SCSERFR+SF2->F2_SCFORFR+SF2->F2_SCLOJFR             

             If !Empty(cDocFor)
    	        nDocs	-= 1
		        cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
		        cMsg 	+= " A nossa nota já esta amarrada ao conhecimento No. " 
		        cMsg     += cDocFor
		        MsgInfo(cMsg)
		        AAdd(aErros, cMsg + cEOL )
		        lDifReg2 := .t.
		        Loop
             Endif


		  EndIf
		  
	   EndIf
	
       If ! Empty(cNota3)
	      If ! dbSeek( xFilial() + cNota3 + cSerie3 )
			   *-----------------------------------------------------------------------------------*
			   * Alberto - 19/09/08                                                                          * 
			   * pesquisar se existe a nf com 6 digitos em funcao da alteracao do campo F1_DOC no protheus 10* 
			   *-----------------------------------------------------------------------------------*
		      If ! dbSeek( xFilial() + substr(cNota3,4,6)+space(3) + cSerie3 )
			     nDocs	-= 1
				 cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
				 cMsg 	+= "A nota de saída " + AllTrim(cNota3 + " " + cSerie3)
				 cMsg 	+= " atrelada ao conhecimento de transporte não existe em nosso cadastro. "
				 cMsg	+= "A nota não será importada."
				 MsgInfo(cMsg)
				 AAdd(aErros, cMsg + cEOL )
				 lDifReg2 := .t.
				 Loop
              Else
	            cCliente := SF2->F2_CLIENTE+SF2->F2_LOJA	
    	        cDocFor  := SF2->F2_SCDOCFR+SF2->F2_SCSERFR+SF2->F2_SCFORFR+SF2->F2_SCLOJFR

	  		     If !Empty(cDocFor)
       	    	    nDocs	-= 1
		        	cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
			        cMsg 	+= " A nossa nota já esta amarrada ao conhecimento No. " 
			        cMsg     += cDocFor
			        MsgInfo(cMsg)
		    	    AAdd(aErros, cMsg + cEOL )
		        	lDifReg2 := .t.
			        Loop
    	         Endif
              Endif 
		  Else
            cCliente := SF2->F2_CLIENTE+SF2->F2_LOJA	
            cDocFor  := SF2->F2_SCDOCFR+SF2->F2_SCSERFR+SF2->F2_SCFORFR+SF2->F2_SCLOJFR

	  	     If !Empty(cDocFor)
       	        nDocs	-= 1
		        cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
		        cMsg 	+= " A nossa nota já esta amarrada ao conhecimento No. " 
		        cMsg     += cDocFor
		        MsgInfo(cMsg)
		        AAdd(aErros, cMsg + cEOL )
		        lDifReg2 := .t.
		        Loop
             Endif

		  EndIf

	   EndIf
			
	   If ! Empty(cNota4)
		  If ! dbSeek( xFilial() + cNota4 + cSerie4 )
			   *-----------------------------------------------------------------------------------*
			   * Alberto - 19/09/08                                                                          * 
			   * pesquisar se existe a nf com 6 digitos em funcao da alteracao do campo F1_DOC no protheus 10* 
			   *-----------------------------------------------------------------------------------*
			  If ! dbSeek( xFilial() + substr(cNota4,4,6)+space(3) + cSerie4 )
			     nDocs -= 1
				 cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
				 cMsg	+= "A nota de saída " + AllTrim(cNota4 + " " + cSerie4)
				 cMsg 	+= " atrelada ao conhecimento de transporte não existe em nosso cadastro. "
				 cMsg	+= "A nota não será importada."
				 MsgInfo(cMsg)
				 AAdd(aErros, cMsg + cEOL )
				 lDifReg2 := .t.
				 Loop
              Else
	             cCliente := SF2->F2_CLIENTE+SF2->F2_LOJA	
    	         cDocFor  := SF2->F2_SCDOCFR+SF2->F2_SCSERFR+SF2->F2_SCFORFR+SF2->F2_SCLOJFR

        	     If !Empty(cDocFor)
    	    	    nDocs	-= 1
			        cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
			        cMsg 	+= " A nossa nota já esta amarrada ao conhecimento No. " 
			        cMsg     += cDocFor
		    	    MsgInfo(cMsg)
		        	AAdd(aErros, cMsg + cEOL )
			        lDifReg2 := .t.
			        Loop
        	     Endif
              Endif
		  Else
             cCliente := SF2->F2_CLIENTE+SF2->F2_LOJA	
             cDocFor  := SF2->F2_SCDOCFR+SF2->F2_SCSERFR+SF2->F2_SCFORFR+SF2->F2_SCLOJFR

             If !Empty(cDocFor)
    	        nDocs	-= 1
		        cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
		        cMsg 	+= " A nossa nota já esta amarrada ao conhecimento No. " 
		        cMsg     += cDocFor
		        MsgInfo(cMsg)
		        AAdd(aErros, cMsg + cEOL )
		        lDifReg2 := .t.
		        Loop
             Endif

		  EndIf

  	   EndIf
			
	   If ! Empty(cNota5)
		  If ! dbSeek( xFilial() + cNota5 + cSerie5 )
			   *-----------------------------------------------------------------------------------*
			   * Alberto - 19/09/08                                                                          * 
			   * pesquisar se existe a nf com 6 digitos em funcao da alteracao do campo F1_DOC no protheus 10* 
			   *-----------------------------------------------------------------------------------*
			  If ! dbSeek( xFilial() + substr(cNota5,4,6)+space(3) + cSerie5 )
				 nDocs	-= 1
				 cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
				 cMsg 	+= "A nota de saída " + AllTrim(cNota5 + " " + cSerie5)
				 cMsg 	+= " atrelada ao conhecimento de transporte não existe em nosso cadastro. "
				 cMsg	+= "A nota não será importada."
				 MsgInfo(cMsg)
				 AAdd(aErros, cMsg + cEOL )
				 lDifReg2 := .t.
				 Loop
	          Else
	             cCliente := SF2->F2_CLIENTE+SF2->F2_LOJA	
    	         cDocFor  := SF2->F2_SCDOCFR+SF2->F2_SCSERFR+SF2->F2_SCFORFR+SF2->F2_SCLOJFR             
             
	  		     If !Empty(cDocFor)
       	    	    nDocs	-= 1
		        	cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
			        cMsg 	+= " A nossa nota já esta amarrada ao conhecimento No. " 
			        cMsg     += cDocFor
			        MsgInfo(cMsg)
		    	    AAdd(aErros, cMsg + cEOL )
		        	lDifReg2 := .t.
			        Loop
    	         Endif

	          Endif 
		  Else
             cCliente := SF2->F2_CLIENTE+SF2->F2_LOJA	
             cDocFor  := SF2->F2_SCDOCFR+SF2->F2_SCSERFR+SF2->F2_SCFORFR+SF2->F2_SCLOJFR             
             
	  	     If !Empty(cDocFor)
       	        nDocs	-= 1
		        cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
		        cMsg 	+= " A nossa nota já esta amarrada ao conhecimento No. " 
		        cMsg     += cDocFor
		        MsgInfo(cMsg)
		        AAdd(aErros, cMsg + cEOL )
		        lDifReg2 := .t.
		        Loop
             Endif

	      EndIf
	    EndIf
	    		
		If Empty(cCliente)
       	   nDocs	-= 1
		   cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
		   cMsg 	+= " Não foi possível localizar o contrato - Cliente " +cCliente
		   cMsg	+= " A nota não será importada."
		   MsgInfo(cMsg)
		   AAdd(aErros, cMsg + cEOL )
		   lDifReg2 := .t.
		   Loop
		Endif
		
	//EndIf
		
	AAdd(aTempHead, {	cTipo , cNota  , cSerie, cCondPag, cEmissao, cNota1 , cSerie1, cNota2, cSerie2,;
	cNota3, cSerie3, cNota4, cSerie4 , cNota5  , cSerie5 } )
	
   EndIf
		
	// Leu o registro 1 - Header e agora pode ler o detalhe
	
   If SubStr(cBuffer,1,1) == "2" .and. ( cRegAnt == "1" .or. cRegAnt == "2" )
		cReg2		:= SubStr(cBuffer,01,01)
		cCodProd	:= SubStr(cBuffer,02,15)
		cCCusto		:= SubStr(cBuffer,17,09)
		cQuant		:= SubStr(cBuffer,26,13)
		cVUnit		:= SubStr(cBuffer,39,16)
		cVTotal		:= SubStr(cBuffer,55,14)
		cTES		:= SubStr(cBuffer,69,03)
		cCF			:= SubStr(cBuffer,72,05)
        *-------------------*
        * Alberto - 19/09/08  *
        *-------------------*
//		cINota		:= SubStr(cBuffer,77,06)
		cINota		:= "000"+SubStr(cBuffer,77,06)
        *-------------------*
		cISerie		:= SubStr(cBuffer,83,03)
		cItem		:= SubStr(cBuffer,86,02)
		AAdd( aTempDet, {cCodProd,cCcusto,Val(cQuant),Val(cVUnit),Val(cVTotal),cTES,cCF,cINota,cISerie,cItem} )
	ElseIf SubStr(cBuffer,1,1) == "2" .and. ! ( cRegAnt == "1" .or. cRegAnt == "2" )
		nDocs		-= 1
		cMsg		:= "Linha " + AllTrim(Str(nLinha)) + ". "
		cMsg		+= "Item de nota sem cabeçalho."
		lDifReg2	:= .t.
		Loop
	EndIf
	
	If SubStr(cBuffer,1,1) == "2"
		// Valida o TES
		dbSelectArea("SF4")
		dbSetOrder(1)
		If ! dbSeek( xFilial("SF4") + cTes )
			nDocs	-= 1
			cMsg	:= "Linha " + AllTrim(Str(nLinha)) + ". "
			cMsg	+= " TES não encontrado. NF " +cInota+cIserie
			MsgInfo(cMsg,"Divergência")
			AAdd(aErros, cMsg + cEOL )
            lDifReg2 := .t.
			Loop
		EndIf
		
		// Valida o código do produto
		dbSelectArea("SB1")
		dbSetOrder(1)
		If ! dbSeek(xFilial("SB1") + cCodProd)
			nDocs	-= 1
			cMsg	:= "Linha " + AllTrim(Str(nLinha)) + ". "
			cMsg	+= " Produto não encontrado. NF "+cInota+cIserie
			MsgInfo(cMsg,"Divergência")
			AAdd(aErros, cMsg + cEOL )
            lDifReg2 := .t.
			Loop
		EndIf
		
		// Valida o centro de custos
		dbSelectArea("CT3")  //Katia - 16/09/2005 - Alteração SI3 p/ CT3
		dbSetOrder(4)
		If ! dbSeek(xFilial("CT3") + cCCusto)
			nDocs	-= 1
			cMsg	:= "Linha " + AllTrim(Str(nLinha)) + ". "
			cMsg	+= " Centro de custos não encontrado. NF "+cInota+cIserie
			MsgInfo(cMsg,"Divergência")
			AAdd(aErros, cMsg + cEOL )
            lDifReg2 := .t.
			Loop
		EndIf
	
	    // Valida AE    

	    DbSelectArea("SA1")
	    DbSetOrder(1)
	    If ! DbSeek(xFilial("SA1")+cCliente)
       	   nDocs	-= 1
		   cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
		   cMsg 	+= " Não foi possível localizar o contrato - Cliente " + cCliente
		   cMsg	    += "A nota não será importada."
		   MsgInfo(cMsg)
		   AAdd(aErros, cMsg + cEOL )
		   lDifReg2 := .t.
		   Loop
		Else
		   cAESitc := SA1->A1_CRWCSIC       
		   cAESiti :=  SA1->A1_CRWCSTI
		Endif   

	    DbSelectArea("SC3")
	    DbSetOrder(1)
	    If ! dbSeek(xFilial("SC3")+cAESitc+cAESiti)
	    
       	   nDocs	-= 1
		   cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
		   cMsg 	+= " Não foi possível localizar o contrato Cliente - " +cCliente 
		   cMsg	+= " A nota não será importada."
		   MsgInfo(cMsg)
		   AAdd(aErros, cMsg + cEOL )
		   lDifReg2 := .t.		   
		   Loop
		Else
		  cPreco := SC3->C3_PRECO
		  cQtdeAe:= SC3->C3_QUANT
		  cProdAe:= SC3->C3_PRODUTO
		  cCond  := SC3->C3_COND
	    Endif
	    
        // Valida Produto
        
        If cCodProd <> cProdAE
       	   nDocs	-= 1
		   cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
		   cMsg 	+= " O produto, não esta de acordo com o contrato " 
		   cMsg	    += "A nota não será importada. NF "+cInota+cIserie
		   MsgInfo(cMsg)
		   AAdd(aErros, cMsg + cEOL )
		   lDifReg2 := .t.		   
		   Loop
		Endif   

        // Valida Quantidade

        cQuje := 0
        
        DbSelectArea("SC7")
		//Felipe Geraldo - 31/05/12 - Projeto Protheus 11 - Substituicao do SetOrder por Nickname
		//DbSetOrder(21)
		dbOrderNickName("C7NUMSC")
        If DbSeek(xFilial("SC7")+cAeSitc+cAeSiti)   
        
           If SC7->C7_CONAPRO <> 'L'
         	  nDocs	-= 1
		      cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
		      cMsg 	+= " A AE não está de autorizada "+SC7->C7_NUM  
		      cMsg  += " A nota não será importada. NF "+cInota+cIserie
		      MsgInfo(cMsg)
		      AAdd(aErros, cMsg + cEOL )
		      lDifReg2 := .t.		   
		      Loop
		   Endif   
        
           While ! SC7->(Eof()) .and. SC7->C7_FILIAL = xFilial("SC7") .and. SC7->C7_NUMSC = cAeSitc .and.;
                 SC7->C7_ITEMSC = cAeSiti
                 
                 If SC7->C7_QUJE < SC7->C7_QUANT .and. SC7->C7_ENCER <> 'E'
                    cNumPed := SC7->C7_NUM
                    cItePed := SC7->C7_ITEM
                 Endif   

                 cQuje+=SC7->C7_QUJE
                 SC7->(DbSkip())
           Enddo
        Else
           
     	   nDocs	-= 1
		   cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
		   cMsg 	+= " A AE não existe "
		   cMsg  += " A nota não será importada. NF "+cInota+cIserie
		   MsgInfo(cMsg)
		   AAdd(aErros, cMsg + cEOL )
		   lDifReg2 := .t.		   
		   Loop

        Endif   
        
        If Val(cQuant)+cQuje > cQtdeAE
       	   nDocs	-= 1
		   cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
		   cMsg 	+= " A quantidade não está de acordo com o contrato " 
		   cMsg  	+= " A nota não será importada. NF "+cInota+cIserie
		   MsgInfo(cMsg)
		   AAdd(aErros, cMsg + cEOL )
		   lDifReg2 := .t.		   
		   Loop
		Endif   
                
        // Valida Preco
        
        If Val(cVUnit) <> cPreco
       	   nDocs	-= 1
		   cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
		   cMsg 	+= " O valor unitário, não esta de acordo com o contrato " 
		   cMsg	    += "A nota não será importada. NF "+cInota+cIserie
		   MsgInfo(cMsg)
		   AAdd(aErros, cMsg + cEOL )
		   lDifReg2 := .t.		   
		   Loop
		Endif   
        
        // Valida Cond.Pgto
        
        If cCondPag <> cCond
       	   nDocs	-= 1
		   cMsg 	:= "Linha " + AllTrim(Str(nLinha)) + ". "
		   cMsg 	+= " A condição de pagamento, não esta de acordo com o contrato " 
		   cMsg	    += "A nota não será importada. NF"+cInota+cIserie
		   MsgInfo(cMsg)
		   AAdd(aErros, cMsg + cEOL )
		   lDifReg2 := .t.		   
		   Loop
		Endif   

	EndIf
	
	If SubStr(cBuffer,1,1) == "3" // Registro trailler - Fim de arquivo
		If nDocs <> Val(cQtdDoc)
			cMsg := "A quantidade de documentos processados corretamente (" + AllTrim(Str(nDocs)) +") "
			cMsg += " difere da quantidade informada no registro zero ("+AllTrim(cQtdDoc) +") "
			MsgInfo(cMsg,"Divergência")
			AAdd(aErros, cMsg + cEOL )
		EndIf
		Exit
	EndIf
	
	cRegAnt	:= SubStr(cBuffer,1,1)
	
EndDo

fClose(nHdl)

RecLock("SA2",.F.)
SA2->A2_ULTREC	:= cSeq
MsUnlock()

If ! Empty( aErros )
*-----------------------------------------------------------------------------------*
* Allan Bonfim - 21/09/2010                                                                   * 
*-----------------------------------------------------------------------------------*	
	MAKEDIR("C:\EDILOG")
*-----------------------------------------------------------------------------------*	
	cArq := "C:\EDILOG\EDI"+StrTran(Time(), ":", "" ) + ".LOG"
	nHdl := fCreate(cArq)
	If nHdl < 0
		MsgInfo("Não foi possível criar o arquivo de log de Erros "+cArq+". Erro: " + AllTrim(Str(fError())) )
	Else
		For nI := 1 to Len( aErros )
			fWrite(nHdl, aErros[nI], Len(aErros[ni]))
		Next nI
		fClose(nHdl)
		MsgInfo("Ocorreram alguns erros no processamento do EDI. Veja o arquivo de LOG " + cArq + ". ")
	EndIf
EndIf

Close(oLeTxt)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³vldreg0   ºAutor  ³ Alessandro Freire  º Data ³  20/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o registro zero do EDI                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldReg0(cReg, cQtdDoc, dData, cSeq, cCnpj, cBrancos)

Local lRet := .t.

If cReg != "0"
	MsgInfo("Registro zero não existe no arquivo de EDI.")
	lRet := .f.
EndIf

dbSelectArea("SA2")
dbSetOrder(3)
If ! dbSeek(xFilial()+cCnpj)
	cMsg := "Linha " + AllTrim(Str(nLinha))+". "
	cMsg += "Não existe fornecedor com o CNPJ " + Transform( cCnpj, "@R 99.999.999/9999-99" )
	MsgInfo(cMsg, "CNPJ Incorreto")
	lRet := .f.
	/*Else
	If Val(cSeq) != Val(SA2->A2_ULTREC) + 1
	cMsg	:= "A sequência correta a receber é " + AllTrim( Str(Val(SA2->A2_ULTREC) + 1) )+". "
	cMsg	+= "Neste arquivo, a sequência é " + AllTrim( cSeq ) + ". "
	MsgInfo(cMsg,"Ver campo A2_ULTREC")
	lRet := .f.
	EndIf
	*/
EndIf

If ! lRet
	fClose(nHdl)
	Close(oLeTxt)
EndIf

cFornece := SA2->A2_COD
cLoja		:= SA2->A2_LOJA

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaSX1   ºAutor  ³ Alessandro Freire  º Data ³  09/29/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria os registros no SX1                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function CriaSx1()

dbSelectArea("SX1")
dbSetOrder(1)
If ! dbSeek("CRWM01")
	RecLock("SX1",.T.)
	SX1->X1_GRUPO		:= "CRWM01"
	SX1->X1_ORDEM		:= "01"
	SX1->X1_PERGUNT	:= "Arquivo a Receber"
	SX1->X1_VARIAVL	:= "mv_ch1"
	SX1->X1_TIPO		:= "C"
	SX1->X1_TAMANHO	:= 50
	SX1->X1_DECIMAL	:= 0
	SX1->X1_PRESEL		:= 0
	SX1->X1_GSC			:= "G"
	MsUnlock()
EndIf
