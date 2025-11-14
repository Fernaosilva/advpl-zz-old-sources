#INCLUDE "ctba281.ch" 
#Include "PROTHEUS.Ch"

#Define CODIGOMOEDA 1
#Define SALDOATUA   1
#Define SALDOS      2


// 17/08/2009 -- Filial com mais de 2 caracteres

STATIC MAX_LINHA

STATIC __lCusto
STATIC __lItem
STATIC __lClVL

STATIC __lCT281Skip := EXISTBLOCK("CT281SKIP")
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ Ctba281  ณ Autor ณ Marcos S. Lobo        ณ Data ณ 04.12.03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Este programa calcula os rateios Off-Line cadastrados      ณฑฑ
ฑฑณ          ณ tomando por base a entidade do lan็amento se estiver       ณฑฑ
ฑฑณ          ณ em branco no rateio. (Rateio por combinacoes)	           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ctba281(void)                                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SigaCtb                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ctba281(lAutomato)

Local nOpc

Private aSays    := {}
Private aButtons := {}
Private cCadastro := STR0001  //"Rateios Off-Line"

Default lAutomato := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para parametros        ณ
//ณ mv_par01 // Data Inicial	                ณ
//ณ mv_par02 // Data Final			            ณ
//ณ mv_par03 // Numero do Lote			      	ณ
//ณ mv_par04 // Numero do SubLote		        ณ
//ณ mv_par05 // Numero do Documento             ณ
//ณ mv_par06 // Cod. Historico Padrao           ณ
//ณ mv_par07 // Do Rateio 		        		|
//ณ mv_par08 // Ate o Rateio               		ณ
//ณ mv_par09 // Moedas? Todas / Especifica      ณ
//ณ mv_par10 // Qual Moeda?                  	ณ
//ณ mv_par11 // Tipo de Saldo 				    ณ
//ณ mv_par12 // Conta Origem Inicial		    ณ
//ณ mv_par13 // Conta Origem Final 			    ณ
//ณ mv_par14 // C.Custo Origem Inicial		    ณ
//ณ mv_par15 // C.Custo Origem Final 			ณ
//ณ mv_par16 // Item Origem Inicial		    	ณ
//ณ mv_par17 // Item Origem Final 			    ณ
//ณ mv_par18 // Cl.Valor Origem Inicial		    ณ
//ณ mv_par19 // Cl.Valor Origem Final 			ณ
//ณ mv_par20 // Reprocessa Antes/Entre/Final ?  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

AJ281Pergs("CTB281")
Pergunte("CTB281",.F.)

If !lAutomato
	AADD(aSays,STR0002 ) //"Este programa tem o objetivo de efetuar os lanamentos referentes aos"
	AADD(aSays,STR0003 ) //"rateios off-line pre-cadastrados. Podera ser utilizado para ratear as"
	AADD(aSays,STR0004) //"despesas dos centros de custos improdutivos nos produtivos."
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Inicializa o log de processamento                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ProcLogIni( aButtons )
	
	AADD(aButtons, { 5,.T.,{|| Pergunte("CTB281",.T. ) } } )
	AADD(aButtons, { 1,.T.,{|| nOpc := 1, If( ConaOk(), FechaBatch(), nOpc:=0 ) }} )
	AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons ,,,430)
Else
	nOpc := 1
EndIf
	
IF nOpc == 1                                                     
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Atualiza o log de processamento   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ProcLogAtu("INICIO")
	
	If MAX_LINHA = Nil
		MAX_LINHA := GetMv("MV_NUMMAN")
	Endif

	If FindFunction("CTBSERIALI")
		If !CTBSerialI("CTBPROC","OFF")
			Return
		Endif
	EndIf

	Processa({|lEnd| CTB281Proc(lAutomato)},cCadastro)

	If FindFunction("CTBSERIALI")
		CTBSerialF("CTBPROC","OFF")
	EndIf

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Atualiza o log de processamento   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ProcLogAtu("FIM")
Endif
	
Return
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณCTB281Procณ Autor ณ Claudio D. de Souza   ณ Data ณ 20.02.02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Este programa calcula os rateios Off-Line cadastrados      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ CTB281Proc()                                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ctba281                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function CTB281Proc(lAutomato)
	
Local lRet 			:= .T.

Local aFormat 		:= {}
Local aSaldos		:= {}

Local aUSORI		:= {}	/// ARRAY INDICANDO O USO DAS ENTIDADES.
Local lRateou 		:= .F.
Local nX			:= 0

Local cFilCT1 := xFilial("CT1")
Local cFilCTT := xFilial("CTT")
Local cFilCTD := xFilial("CTD")
Local cFilCTH := xFilial("CTH")
Local cFilCTQ := xFilial("CTQ")

Local lCT1INI := !Empty(mv_par12)									/// INDICA QUE A CONTA INICIAL FOI PREENCHIDA (P/ O SEEK)
Local lCTTINI := !Empty(mv_par14)									/// INDICA QUE O C.CUSTO INICIAL FOI PREENCHIDO (P/ O SEEK)
Local lCTDINI := !Empty(mv_par16)									/// INDICA QUE O IT.CONTAB. INICIAL FOI PREENCHIDO (P/ O SEEK)
Local lCTHINI := !Empty(mv_par18)									/// INDICA QUE A CL.VALOR INICIAL FOI PREENCHIDA (P/ O SEEK)

Local aJaRatCTH := {}					//// CONTA,CUSTO,ITEM,CLVL,VALOR JA RATEADOS
Local aJaRatCTD := {}					//// CONTA,CUSTO,ITEM,VALOR JA RATEADOS
Local aJaRatCTT := {}					//// CONTA,CUSTO,VALOR JA RATEADOS
Local aJaRatCT1 := {}					//// CONTA,VALOR JA RATEADOS

Local nROriCTQ			:= 0			//// POSICAO (RECNO) DO REGISTRO ORIGEM NO RATEIO
Local nNxtRCTQ			:= 0			//// POSICAO (RECNO) DO PROXIMO RATEIO A PROCESSAR (DEPOIS DO CTQ2ARRAY())

Local lReprocA			:= .T.
Local lReprocE			:= .T.
Local lReprocF			:= .T.

Local l1StRat := .T.

Local lMSBLQL	:= IIF( CTQ->( FieldPos( "CTQ_MSBLQL" )) > 0,.T.,.F.)
Local lSTATUS 	:= IIF( CTQ->( FieldPos( "CTQ_STATUS" )) > 0,.T.,.F.)    


//Variavel lFirst criada para verificar se eh a primeira vez que esta incluindo o
//lancam. contabil. Se for a primeira vez (.T.),ira trazer 001 na linha. Se nao for
//a primeira vez e for para repetir o lancamento anterior, ira atualizar a linha
Private lFirst 		:= .T.
Private cLinha 		:= StrZero( 1, Len(CT2->CT2_LINHA) ) //"001"
Private nLinha 		:= 1
Private cSeqLan 	:= StrZero( 0, Len(CT2->CT2_SEQLAN) )  //"000"
Private cDoc
Private CTF_LOCK	:= 0
Private cHistCTQ 	:= ""
Private bHistCTQ

Private dDataIni	:= mv_par01
Private aRateio := {}
Private	lAtSldBase	:= Iif(GetMv("MV_ATUSAL")== "S",.T.,.F.)

PRIVATE aCols		:= {} // Utilizada na conversao das moedas
Private dDataLanc   := mv_par01 // Utilizada na funcao CRIACONV() em CTBA101.PRW

Default lAutomato := .F.

// Sub-Lote somente eh informado se estiver em branco
mv_par04 := If(Empty(GetMV("MV_SUBLOTE")), mv_par04, GetMV("MV_SUBLOTE"))

If Empty(mv_par13)		//// SE A CONTA ORIGEM FINAL NAO FOI INFORMADA
	mv_par13 := Replicate("Z",len(mv_par13))		/// PREENCHE COM "ZZZ"
Endif
If Empty(mv_par15)		//// SE O C.CUSTO ORIGEM FINAL NAO FOI INFORMADA
	mv_par15 := Replicate("Z",len(mv_par15))		/// PREENCHE COM "ZZZ"
Endif
If Empty(mv_par17)		//// SE O IT.CONTABIL ORIGEM FINAL NAO FOI INFORMADO
	mv_par17 := Replicate("Z",len(mv_par17))		/// PREENCHE COM "ZZZ"
Endif
If Empty(mv_par19)		//// SE A CL.VLR. ORIGEM FINAL NAO FOI INFORMADA
	mv_par19 := Replicate("Z",len(mv_par19))		/// PREENCHE COM "ZZZ"
Endif
If Empty(mv_par20)
	mv_par20 := "111"
EndIf

lReprocA			:= If(Substr(mv_par20,1,1) $ "1SY",.T.,.F.)
lReprocE			:= If(Substr(mv_par20,2,1) $ "1SY",.T.,.F.)
lReprocF			:= If(Substr(mv_par20,3,1) $ "1SY",.T.,.F.)

// rotina de critica dos parametros do processamento do rateio e das entidades bloqueadas
// RFC - Retirada do procesamento principal afim de organizar a rotina
If ! CT281CRTOK()
	Return
Endif

If !lAutomato
	If !lReprocA .or. !lReprocE .or. !lReprocF			
		cTexto := STR0021+CRLF//"O reprocessamento esta configurado para nใo atualizar saldos:"
		If !lReprocA
			cTexto += STR0022+CRLF//"Antes de processar os rateios."
		EndIf
		If !lReprocE
			cTexto += STR0023+CRLF//"Entre rateios."
		EndIf
		If !lReprocF
			cTexto += STR0024+CRLF//"Apos o Final dos rateios."
		EndIf
		cTexto += CRLF+STR0025//"Deseja processar mesmo assim ?"
	    If MsgYesNo(cTexto,STR0026)//"ATENวรO - Atualiza็ใo de saldos por reprocessamento !"
	    	lRet := .T.
	    Else
	    	lRet := .F.
	    EndIf
	EndIf
EndIf


If lRet // Parametros validos, posiciona o CT8 (Historico padrao)
	dbSelectArea("CT8")
	dbSetOrder(1)
	If dbSeek(xFilial("CT8")+mv_par06)
		cHistCTQ := ""
		If CT8->CT8_IDENT == 'C'
			cHistCTQ := CT8->CT8_DESC
			// Bloco para retornar a conta origem no historico
			bHistCTQ := {||Alltrim(cHistCTQ)+"-"+CTQ->CTQ_CTORI}
		Else
			aFormat := {}
			While !Eof() .And. CT8->CT8_HIST == mv_par06 .And. CT8->CT8_IDENT == 'I'
				Aadd(aFormat,CT8->CT8_DESC)
				dbSkip()
			Enddo
			cHistCTQ := MSHGetText(aFormat)
			bHistCTQ := {||AllTrim(cHistCTQ)}
		Endif
	Endif
Endif   

If __lCusto = Nil
	__lCusto 	:= CtbMovSaldo("CTT")
Endif
If __lItem = Nil
	__lItem	  	:= CtbMovSaldo("CTD")
Endif                                       
If __lCLVL = Nil
	__lCLVL	  	:= CtbMovSaldo("CTH")
Endif

If lRet
	CriaConv(.T.) // Para criar aCols que sera utilizada na conversao de moedas	
	DbSelectArea("CTO")
	dbSeek(xFilial()+"01",.T.)
	If Len(aCols) <= 0 .or. Empty(aCols[1][1])			/// SE TIVER SOMENTE UMA MOEDA RETORNA ARRAY[1][5] COM A 1ช POSICAO EM BRANCO
		aCols := {}										/// ENTAO ZERA O ARRAY
		aAdd(aCols , { "01", " ", 0.00, "2", .F. })		/// ENTAO ADICIONA A MOEDA 01 PARA O "FOR-NEXT" DE MOEDAS
	Endif												
	aSort(aCols,,,{|X,Y| x[1] < y[1] } )
	                                                                        
	For nX := 1 To Len(aCols)
		Aadd(aCols[nX], 0)
	Next      
	aSaldos	:= aClone(aCols)

	Private cSpCT1	:= SPACE(LEN(CT1->CT1_CONTA))
	Private cSpCTT	:= SPACE(LEN(CTT->CTT_CUSTO))
	Private cSpCTD	:= SPACE(LEN(CTD->CTD_ITEM))
	Private cSpCTH	:= SPACE(LEN(CTH->CTH_CLVL))
	
	ProcRegua(2)
	DbSelectarea("CTQ")
	MsSeek(cFilCTQ+mv_par07		,.T.)

	// Processa os rateios selecionados
	l1StRat := .T.
	While CTQ->(!Eof()) .And. CTQ->CTQ_FILIAL == cFilCTQ .And. CTQ->CTQ_RATEIO <= mv_par08

		DbSelectArea("CTQ")
		cCtq_Rateio	:= CTQ->CTQ_RATEIO
		
		If (l1StRat .and. lReprocA) .or. (!l1StRat .and. lReprocE)
			oProcess := MsNewProcess():New({|lEnd| CTBA190(.T.,dDataIni,mv_par02,xFilial("CT2"),xFilial("CT2"),mv_par11,mv_par09 == 2,mv_par10)		},"","",.F.)		
    	    oProcess:Activate()
			l1StRat := .F.
		EndIf

		lRateou := .F.
					
		lCt1Ori := !Empty(CTQ->CTQ_CTORI)
		lCttOri := !Empty(CTQ->CTQ_CCORI)
		lCtdOri := !Empty(CTQ->CTQ_ITORI)
		lCthOri := !Empty(CTQ->CTQ_CLORI)
		
		aUSORI	:= {lCT1ORI,lCTTORI,lCTDORI,lCTHORI}

		IncProc(STR0010+CTQ->CTQ_RATEIO)	//"Carregando Rateio..."

		nROriCTQ	:= CTQ->(Recno())			  /// REGISTRO COM A ORIGEM PARA O RATEIO
		aRateio 	:= Ctq2Array(CTQ->CTQ_RATEIO)/// CARREGA O ARRAY COM O RATEIO CADASTRADO.
		nNxtRCTQ	:= CTQ->(Recno())			  /// PROXIMO RATEIO A SER PROCESSADO
		
		CTQ->(dbGoTo(nROriCTQ))

		If __lCT281Skip
			If ! Execblock("CT281SKIP",.F.,.F.)
				CTQ->(dbGoTo(nNxtRCTQ))
				Loop
			Endif
		EndIf

		// restri็ใo de bloqueio ou pelo status
		If lMSBLQL .Or. lSTATUS
			IF ( lMSBLQL .AND. CTQ->CTQ_MSBLQL == '1' ) .Or. ( lSTATUS .AND. CTQ->CTQ_STATUS <> '1' )
				CTQ->(dbGoTo(nNxtRCTQ))
				Loop
			ENDIF
		Endif

		If Len(aRateio) > 0
			//// TRATA O PREENCHIMENTO DA  CONTRA-PARTIDA (USA O MESMO DA ORIGEM SE ESTIVER EM BRANCO)
			cCT1PAR := CTQ->CTQ_CTPAR
			cCTTPAR := CTQ->CTQ_CCPAR
			cCTDPAR := CTQ->CTQ_ITPAR
			cCTHPAR := CTQ->CTQ_CLPAR		 
			                          
			#IFDEF TOP
			If TcGetDb() <> "AS/400"
		
				ProcRegua(CTQ->(RecCount()))
				IncProc(STR0011)//"Analisando combinacoes de entidades..."
		
			cQry := ""                                                          
			If __lClvl
				cQry += " SELECT " 
				cQry += " CTI_CONTA CONTA,CTI_CUSTO CUSTO,CTI_ITEM ITEM,CTI_CLVL CLVL "
				cQry += " FROM "+RetSqlName("CTI")
				cQry += " WHERE CTI_FILIAL = '"+xFilial("CTI")+"' "
				cQry += "  AND CTI_DATA >= '"+DTOS(dDataIni)+"' "
				cQry += "  AND CTI_DATA <= '"+DTOS(mv_par02)+"' "
				////////////////////////////////////////////////////////////////////////////////////////////////////////////
				/// ADICIONA O FILTRO DOS PARAMETROS
				////////////////////////////////////////////////////////////////////////////////////////////////////////////
				If lCTHOri
					cQry += "  AND CTI_CLVL = '"+CTQ->CTQ_CLORI+"' "
				Else					
					If !Empty(mv_par18)
						cQry += "  AND CTI_CLVL >= '"+mv_par18+"' "						
					Endif
					If !Empty(mv_par19)  .and. Replicate("Z",Len(mv_par19)) <> UPPER(mv_par19)
						cQry += "  AND CTI_CLVL <= '"+mv_par19+"' "						
					Endif
				Endif
				////////////////////////////////////////////////////////////////////////////////////////////////////////////
				If mv_par09 == 2
					cQry += "  AND CTI_MOEDA = '"+mv_par10+"' "
				Endif
				cQry += "  AND CTI_TPSALD = '"+mv_par11+"' "
				If lCT1Ori
					cQry += "  AND CTI_CONTA = '"+CTQ->CTQ_CTORI+"' "
				Else
					If !Empty(mv_par12)
						cQry += "  AND CTI_CONTA >= '"+mv_par12+"' "						
					Endif
					If !Empty(mv_par13) .and.  Replicate("Z",Len(mv_par13)) <> UPPER(mv_par13)
						cQry += "  AND CTI_CONTA <= '"+mv_par13+"' "						
					Endif
				Endif
				If lCTTOri
					cQry += "  AND CTI_CUSTO = '"+CTQ->CTQ_CCORI+"' "
				Else
					If !Empty(mv_par14)
						cQry += "  AND CTI_CUSTO >= '"+mv_par14+"' "						
					Endif
					If !Empty(mv_par15) .and.  Replicate("Z",Len(mv_par15)) <> UPPER(mv_par15)
						cQry += "  AND CTI_CUSTO <= '"+mv_par15+"' "						
					Endif
				Endif
				If lCTDOri
					cQry += "  AND CTI_ITEM = '"+CTQ->CTQ_ITORI+"' "
				Else
					If !Empty(mv_par16)
						cQry += "  AND CTI_ITEM >= '"+mv_par16+"' "						
					Endif
					If !Empty(mv_par17) .and.  Replicate("Z",Len(mv_par17)) <> UPPER(mv_par17)
						cQry += "  AND CTI_ITEM <= '"+mv_par17+"' "						
					Endif
				Endif
				cQry += "  AND D_E_L_E_T_ <> '*' "
				cQry += " GROUP BY CTI_CONTA,CTI_CUSTO,CTI_ITEM,CTI_CLVL "
			Endif
			If __lItem .and. !lCTHOri
				If __lClVl
					cQry += " UNION "
				Endif
				cQry += " SELECT "
				cQry += " CT4_CONTA CONTA,CT4_CUSTO CUSTO,CT4_ITEM ITEM,'' CLVL "
				cQry += " FROM "+RetSqlName("CT4")
				cQry += " WHERE CT4_FILIAL = '"+xFilial("CT4")+"' "
				cQry += " AND CT4_DATA >= '"+DTOS(dDataIni)+"' "
				cQry += " AND CT4_DATA <= '"+DTOS(mv_par02)+"' "
				If lCTDOri
					cQry += " AND CT4_ITEM = '"+CTQ->CTQ_ITORI+"' "
				Else
					If !Empty(mv_par16)
						cQry += "  AND CT4_ITEM >= '"+mv_par16+"' "						
					Endif
					If !Empty(mv_par17) .and.  Replicate("Z",Len(mv_par17)) <> UPPER(mv_par17)
						cQry += "  AND CT4_ITEM <= '"+mv_par17+"' "						
					Endif
				Endif
				If mv_par09 == 2
					cQry += "  AND CT4_MOEDA = '"+mv_par10+"' "
				Endif
				cQry += " AND CT4_TPSALD = '"+mv_par11+"' "
				If lCT1Ori
					cQry += "  AND CT4_CONTA = '"+CTQ->CTQ_CTORI+"' "
				Else
					If !Empty(mv_par12)
						cQry += "  AND CT4_CONTA >= '"+mv_par12+"' "						
					Endif
					If !Empty(mv_par13) .and. Replicate("Z",Len(mv_par13)) <> UPPER(mv_par13)
						cQry += "  AND CT4_CONTA <= '"+mv_par13+"' "						
					Endif
				Endif
				If lCTTOri
					cQry += " AND CT4_CUSTO = '"+CTQ->CTQ_CCORI+"' "
				Else 
					If !Empty(mv_par14)
						cQry += "  AND CT4_CUSTO >= '"+mv_par14+"' "						
					Endif
					If !Empty(mv_par15) .and.  Replicate("Z",Len(mv_par15)) <> UPPER(mv_par15)
						cQry += "  AND CT4_CUSTO <= '"+mv_par15+"' "						
					Endif
				Endif
				cQry += "  AND D_E_L_E_T_ <> '*' "
				cQry += " GROUP BY CT4_CONTA,CT4_CUSTO,CT4_ITEM "
			Endif                     
			If __lCusto .and. !lCTDOri .and. !lCTHOri
				If __lItem .or. __lClVl
					cQry += " UNION "
				Endif
				cQry += " SELECT "
				cQry += " CT3_CONTA CONTA,CT3_CUSTO CUSTO,'' ITEM,'' CLVL "
				cQry += " FROM "+RetSqlName("CT3")
				cQry += " WHERE CT3_FILIAL = '"+xFilial("CT3")+"' "
				cQry += " AND CT3_DATA >= '"+DTOS(dDataIni)+"' "
				cQry += " AND CT3_DATA <= '"+DTOS(mv_par02)+"' "
				If lCTTOri
					cQry += " AND CT3_CUSTO = '"+CTQ->CTQ_CCORI+"' "
				Else
					If !Empty(mv_par14)
						cQry += "  AND CT3_CUSTO >= '"+mv_par14+"' "						
					Endif
					If !Empty(mv_par15) .and.  Replicate("Z",Len(mv_par15)) <> UPPER(mv_par15)
						cQry += "  AND CT3_CUSTO <= '"+mv_par15+"' "						
					Endif
				Endif
				If mv_par09 == 2
					cQry += "  AND CT3_MOEDA = '"+mv_par10+"' "
				Endif
				cQry += "  AND CT3_TPSALD = '"+mv_par11+"' "
				If lCT1Ori
					cQry += "  AND CT3_CONTA = '"+CTQ->CTQ_CTORI+"' "
				Else
					If !Empty(mv_par12)
						cQry += "  AND CT3_CONTA >= '"+mv_par12+"' "						
					Endif
					If !Empty(mv_par13) .and.  Replicate("Z",Len(mv_par13)) <> UPPER(mv_par13)
						cQry += "  AND CT3_CONTA <= '"+mv_par13+"' "						
					Endif
				Endif
				cQry += "  AND D_E_L_E_T_ <> '*' "
				cQry += " GROUP BY CT3_CONTA,CT3_CUSTO "
			Endif
		    /// SE NAO FOI INFORMADO SO CONTA (RATEIO DE CONTA)
		    If !lCTTOri .and. !lCTDOri .and. !lCTHOri
			   	If __lCusto .or. __lItem .or. __lClVl
					cQry += " UNION "		        	
	        	Endif
				cQry += " SELECT "                   
				cQry += " CT7_CONTA CONTA,'' CUSTO,'' ITEM,'' CLVL "
				cQry += " FROM "+RetSqlName("CT7")
				cQry += " WHERE CT7_FILIAL = '"+xFilial("CT7")+"' "
				cQry += " AND CT7_DATA >= '"+DTOS(dDataIni)+"' "
				cQry += " AND CT7_DATA <= '"+DTOS(mv_par02)+"' "					
				If lCT1Ori
					cQry += "  AND CT7_CONTA = '"+CTQ->CTQ_CTORI+"' "
				Else
					If !Empty(mv_par12)
						cQry += "  AND CT7_CONTA >= '"+mv_par12+"' " 						
					Endif
					If !Empty(mv_par13) .and.  Replicate("Z",Len(mv_par13)) <> UPPER(mv_par13)
						cQry += "  AND CT7_CONTA <= '"+mv_par13+"' "						
					Endif
				Endif
				If mv_par09 == 2
					cQry += "  AND CT7_MOEDA = '"+mv_par10+"' "
				Endif
				cQry += "  AND CT7_TPSALD = '"+mv_par11+"' " 
				cQry += "  AND D_E_L_E_T_ <> '*' "
				cQry += " GROUP BY CT7_CONTA "
			Endif
				///// DEFINE A ORDEM DE APRESENTACAO DOS REGISTROS (DEVE SER CRESCENTE DE CONTA E DECRESCENTE DAS DEMAIS ENTIDADES)
			cQry += " ORDER BY CONTA ASC,CLVL DESC,ITEM DESC,CUSTO DESC "
			
			cQry := ChangeQuery(cQry)                                     
			
			If Select("TRBCJ") > 0
				dbSelectArea("TRBCJ")
				TRBCJ->(dbCloseArea())
			Endif
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRBCJ",.T.,.F.)
			dbSelectArea("TRBCJ") 
			TRBCJ->(dbGoTop())        
			aJaRatCTH := {}					//// CONTA,CUSTO,ITEM,CLVL,VALOR JA RATEADOS
			aJaRatCTD := {}					//// CONTA,CUSTO,ITEM,VALOR JA RATEADOS
	        aJaRatCTT := {}					//// CONTA,CUSTO,VALOR JA RATEADOS
			aJaRatCT1 := {}					//// CONTA,VALOR JA RATEADOS
			While !TRBCJ->(Eof())
				IncProc(STR0005+ALLTRIM(TRBCJ->CONTA)+"/"+ALLTRIM(TRBCJ->CUSTO)+"/"+ALLTRIM(TRBCJ->ITEM)+"/"+ALLTRIM(TRBCJ->CLVL)) //"Combina็ใo:"				   		
                   If __lClVl .and. !Empty(TRBCJ->CLVL)
			   		  Rat281Class(TRBCJ->CONTA,TRBCJ->CUSTO,TRBCJ->ITEM,TRBCJ->CLVL,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
        		   ElseIf __lItem .and. !Empty(TRBCJ->ITEM)
				      Rat281Item(TRBCJ->CONTA,TRBCJ->CUSTO,TRBCJ->ITEM,TRBCJ->CLVL,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD)						
				   ElseIf __lCusto .and. !Empty(TRBCJ->CUSTO)
					  Rat281Custo(TRBCJ->CONTA,TRBCJ->CUSTO,TRBCJ->ITEM,TRBCJ->CLVL,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD,@aJaRatCTT)
				   ElseIf !Empty(TRBCJ->CONTA) .And. ( Empty(TRBCJ->CUSTO) .Or. Empty(TRBCJ->ITEM) .Or. Empty(TRBCJ->CLVL))
				      Rat281Conta(TRBCJ->CONTA,TRBCJ->CUSTO,TRBCJ->ITEM,TRBCJ->CLVL,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD,@aJaRatCTT,@aJaRatCT1)
                   Endif
 				   TRBCJ->(dbSkip())
			EndDo
		Else
        #ENDIF
			nTotRegua := 1                     
   		    If !lCt1Ori                         
				nTotRegua += CT1->(RecCount())
			Endif
	        If !lCtTOri
				If nTotRegua == 1
					nTotRegua += CTT->(RecCount())
				Else
					nTotRegua := nTotRegua * CTT->(RecCount())
				Endif
			Endif
	        If !lCtDOri
				If nTotRegua == 1
					nTotRegua += CTD->(RecCount())
				Else
					nTotRegua := nTotRegua * CTD->(RecCount())
				Endif
			Endif
   		     If !lCtHOri
				If nTotRegua == 1
					nTotRegua += CTH->(RecCount())       
				Else
					nTotRegua := nTotRegua * CTH->(RecCount())
				Endif                               
			Endif
			ProcRegua(nTotRegua)
		
			/////////////////////////////////////////////////////////////////////////////////////////////////////////////
			/// EFETUA A OBTENCAO DE SALDO/MOVIMENTO DE ACORDO COM AS ENTIDADES PREENCHIDAS NO RATEIO / EM USO NO SISTEMA 
			/////////////////////////////////////////////////////////////////////////////////////////////////////////////								
			IncProc(STR0011)
			If lCt1Ori .And. lCttOri .And. lCtdOri .And. lCthOri				/// 1 TODAS ENTIDADES INDICADAS NO RATEIO
				IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
				Rat281Class(CTQ->CTQ_CTORI,CTQ->CTQ_CCORI,CTQ->CTQ_ITORI,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
			ElseIf	lCt1Ori .And. lCttOri .And. lCtdOri .And. !lCthOri			/// 2 CONTA/CUSTO/ITEM INDICADAS NO RATEIO
				If __lCLVL
					dbSelectArea("CTH")
					dbSetOrder(2)              
					cKeySeek := cFilCTH+"2"
					If lCTHINI
						cKeySeek += mv_par18
					Endif
					MsSeek(cKeySeek,.T.)
					While !CTH->(Eof()) .and. cFilCTH == CTH->CTH_FILIAL .and. CTH->CTH_CLVL <= mv_par19
						IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTH->CTH_CLVL)) //"Combina็ใo:"
						Rat281Class(CTQ->CTQ_CTORI,CTQ->CTQ_CCORI,CTQ->CTQ_ITORI,CTH->CTH_CLVL,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
						CTH->(dbSkip())
					EndDo
				Endif           
				IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
				Rat281Item(CTQ->CTQ_CTORI,CTQ->CTQ_CCORI,CTQ->CTQ_ITORI,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD)

			ElseIf 	lCt1Ori .And. lCttOri .And. !lCtdOri .And. !lCthOri		/// 3 CONTA/CUSTO INDICADOS NO RATEIO
				If __lCLVL .and. __lItem			/// SE CLASSE E VALOR E ITEM ESTAO EM USO MAS NAO ESTAO NO RATEIO
					dbSelectArea("CTD")
					dbSetOrder(2)
					cKeySeek := cFilCTD+"2"
					If lCTDINI
						cKeySeek += mv_par16
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CTD->(Eof()) .and. cFilCTD == CTD->CTD_FILIAL .and. CTD->CTD_CLASSE == "2" .and. CTD->CTD_ITEM <= mv_par17
						dbSelectArea("CTH")
						dbSetOrder(2)
						cKeySeek := cFilCTH+"2"
						If lCTHINI
							cKeySeek += mv_par18
						Endif
						MsSeek(cKeySeek,.T.)
						While !CTH->(Eof()) .and. cFilCTH == CTH->CTH_FILIAL .and. CTH->CTH_CLASSE == "2" .and. CTH->CTH_CLVL <= mv_par19
							IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTD->CTD_ITEM)+"/"+ALLTRIM(CTH->CTH_CLVL)) //"Combina็ใo:"
							Rat281Class(CTQ->CTQ_CTORI,CTQ->CTQ_CCORI,CTD->CTD_ITEM,CTH->CTH_CLVL,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
							CTH->(dbSkip())
						EndDo
						CTD->(dbSkip())
					Enddo
				ElseIf __lItem 			// SE O ITEM ESTA EM USO / MAS NAO ESTA NO RATEIO
					dbSelectArea("CTD")// Saldo da conta/centro de custo/Item
					dbSetOrder(2)
					cKeySeek := cFilCTD+"2"
					If lCTDINI
						cKeySeek += mv_par16
					Endif                 
					MsSeek(cKeySeek,.T.)   
					While !CTD->(Eof()) .and. cFilCTD == CTD->CTD_FILIAL .AND. CTD->CTD_CLASSE == "2" .and. CTD->CTD_ITEM <= mv_par17
						IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTD->CTD_ITEM)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
						Rat281Item(CTQ->CTQ_CTORI,CTQ->CTQ_CCORI,CTD->CTD_ITEM,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD)
						CTD->(dbSkip())
					Enddo
				Endif
				IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
				Rat281Custo(CTQ->CTQ_CTORI,CTQ->CTQ_CCORI,CTQ->CTQ_ITORI,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD,@aJaRatCTT)
	
			ElseIf 	lCt1Ori .and.  !lCttOri .And. !lCtdOri .And. !lCthOri		/// 4 SO A CONTA INDICADA NO RATEIO
				If __lCLVL .and. __lItem .and. __lCusto							/// SE CL.VALOR/ITEM E CCUSTO ESTAO EM USO
					dbSelectArea("CTT")
					dbSetOrder(2)
					cKeySeek := cFilCTT+"2"
					If lCTTINI
						cKeySeek += mv_par14
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CTT->(Eof()) .and. cFilCTT == CTT->CTT_FILIAL .and. CTT->CTT_CLASSE == "2" .AND. CTT->CTT_CUSTO <= mv_par15
						dbSelectArea("CTD")
						dbSetOrder(2)
						cKeySeek := cFilCTD+"2"
						If lCTDINI
							cKeySeek += mv_par16
						Endif
						MsSeek(cKeySeek,.T.)   
						While !CTD->(Eof()) .and. cFilCTD == CTD->CTD_FILIAL .and. CTD->CTD_CLASSE == "2" .and. CTD->CTD_ITEM <= mv_par17
							dbSelectArea("CTH")
							dbSetOrder(2)
							cKeySeek := cFilCTH+"2"
							If lCTHINI
								cKeySeek += mv_par18
							Endif
							MsSeek(cKeySeek,.T.)
							While !CTH->(Eof()) .and. cFilCTH == CTH->CTH_FILIAL .and. CTH->CTH_CLASSE == "2" .and. CTH->CTH_CLVL <= mv_par19
								IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTT->CTT_CUSTO)+"/"+ALLTRIM(CTD->CTD_ITEM)+"/"+ALLTRIM(CTH->CTH_CLVL)) //"Combina็ใo:"
								Rat281Class(CTQ->CTQ_CTORI,CTT->CTT_CUSTO,CTD->CTD_ITEM,CTH->CTH_CLVL,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
								CTH->(dbSkip())
							EndDo
							CTD->(dbSkip())
						Enddo
						CTT->(dbSkip())
					Enddo
				ElseIf __lItem .and. __lCusto 								/// SE ITEM E C.CUSTO ESTAO EM USO
					dbSelectArea("CTT")
					dbSetOrder(2)
					cKeySeek := cFilCTT+"2"
					If lCTTINI
						cKeySeek += mv_par14
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CTT->(Eof()) .and. cFilCTT == CTT->CTT_FILIAL .and. CTT->CTT_CLASSE == "2" .AND. CTT->CTT_CUSTO <= mv_par15
						dbSelectArea("CTD")// Saldo da conta/centro de custo/Item
						dbSetOrder(2)
						cKeySeek := cFilCTD+"2"
						If lCTDINI
							cKeySeek += mv_par16
						Endif
						MsSeek(cKeySeek,.T.)   
						While !CTD->(Eof()) .and. cFilCTD == CTD->CTD_FILIAL .and. CTD->CTD_CLASSE == "2" .and. CTD->CTD_ITEM <= mv_par17
							IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTT->CTT_CUSTO)+"/"+ALLTRIM(CTD->CTD_ITEM)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
							Rat281Item(CTQ->CTQ_CTORI,CTT->CTT_CUSTO,CTD->CTD_ITEM,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD,@aJaRatCTH,@aJaRatCTD)
							CTD->(dbSkip())
						Enddo
						CTT->(dbSkip())
					EndDo
				ElseIf __lItem 			// SE O ITEM ESTA EM USO / MAS NAO ESTA NO RATEIO
					dbSelectArea("CTD")// Saldo da conta/centro de custo/Item
					dbSetOrder(2)
					cKeySeek := cFilCTD+"2"
					If lCTDINI
						cKeySeek += mv_par16
					Endif                 
					MsSeek(cKeySeek,.T.)   
					While !CTD->(Eof()) .and. cFilCTD == CTD->CTD_FILIAL .AND. CTD->CTD_CLASSE == "2" .and. CTD->CTD_ITEM <= mv_par17
						IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTD->CTD_ITEM)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
						Rat281Item(CTQ->CTQ_CTORI,CTQ->CTQ_CCORI,CTD->CTD_ITEM,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD)
						CTD->(dbSkip())
					Enddo
				ElseIF __lCusto												/// SE O C.CUSTO ESTA EM USO
					dbSelectArea("CTT")
					dbSetOrder(2)
					cKeySeek := cFilCTT+"2"
					If lCTTINI
						cKeySeek += mv_par14
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CTT->(Eof()) .and. cFilCTT == CTT->CTT_FILIAL .AND. CTT->CTT_CLASSE == "2" .AND. CTT->CTT_CUSTO <= mv_par15
					IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTT->CTT_CUSTO)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
						Rat281Custo(CTQ->CTQ_CTORI,CTT->CTT_CUSTO,CTQ->CTQ_ITORI,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD,@aJaRatCTT)
						CTT->(dbSkip())
					EndDo              
				Endif
				IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
				Rat281Conta(CTQ->CTQ_CTORI,CTQ->CTQ_CCORI,CTQ->CTQ_ITORI,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD,@aJaRatCTT,@aJaRatCT1)
				
			ElseIf lCt1Ori .And. !lCttOri .And. !lCtdOri .and. lCthOri		//// 5 CONTA/CLASSE DE VALOR INDICADOS NO RATEIO
				If __lCusto .and. __lItem                                  /// SE C.CUSTO E ITEM ESTAO EM USO
					dbSelectArea("CTT")
					dbSetOrder(2)
					cKeySeek := cFilCTT+"2"
					If lCTTINI     
						cKeySeek += mv_par14
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CTT->(Eof()) .and. cFilCTT == CTT->CTT_FILIAL .AND. CTT->CTT_CLASSE == "2" .AND. CTT->CTT_CUSTO <= mv_par15
						dbSelectArea("CTD")
						dbSetOrder(2)
						cKeySeek := cFilCTD+"2"
						If lCTDINI
							cKeySeek += mv_par16
						Endif
						MsSeek(cKeySeek,.T.)   
						While !CTD->(Eof()) .and. cFilCTD == CTD->CTD_FILIAL .AND. CTD->CTD_CLASSE == "2" .AND. CTD->CTD_ITEM <= mv_par17
							IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTT->CTT_CUSTO)+"/"+ALLTRIM(CTD->CTD_ITEM)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
							Rat281Class(CTQ->CTQ_CTORI,CTT->CTT_CUSTO,CTD->CTD_ITEM,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
							CTD->(dbSkip())
						EndDo				
						CTT->(dbSkip())
					EndDo				
				ElseIf __lItem												/// SE SO O ITEM ESTA EM USO
					dbSelectArea("CTD")
					dbSetOrder(2)
					cKeySeek := cFilCTD+"2"
					If lCTDINI
						cKeySeek += mv_par16
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CTD->(Eof()) .and. cFilCTD == CTD->CTD_FILIAL .AND. CTD->CTD_CLASSE == "2" .AND. CTD->CTD_ITEM <= mv_par17
						IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTD->CTD_ITEM)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
						Rat281Class(CTQ->CTQ_CTORI,cSpCTT,CTD->CTD_ITEM,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
						CTD->(dbSkip())
					EndDo				
				ElseIf __lCusto												/// SE SO O C.CUSTO ESTA EM USO
					dbSelectArea("CTT")
					dbSetOrder(2)
					cKeySeek := cFilCTT+"2"
					If lCTTINI
						cKeySeek += mv_par14
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CTT->(Eof()) .and. cFilCTT == CTT->CTT_FILIAL .AND. CTT->CTT_CLASSE == "2"	 .AND. CTT->CTT_CUSTO <= mv_par15
						IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTT->CTT_CUSTO)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
						Rat281Class(CTQ->CTQ_CTORI,CTT->CTT_CUSTO,cSpCTD,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
						CTT->(dbSkip())
					EndDo				
				Else
					IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
					Rat281Class(CTQ->CTQ_CTORI,cSpCTT,cSpCTD,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
				Endif
    	
			ElseIf	lCt1Ori .And. !lCttOri .And. lCtdOri .And. !lCthOri	/// 6 CONTA/ITEM INDICADOS NO RATEIO
				If __lCusto .and. __lClVl									/// SE C.CUSTO E ITEM ESTAO EM USO
					dbSelectArea("CTT")
					dbSetOrder(2)
					cKeySeek := cFilCTT+"2"
					If lCTTINI
						cKeySeek += mv_par14
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CTT->(Eof()) .and. cFilCTT == CTT->CTT_FILIAL .AND. CTT->CTT_CLASSE == "2" .AND. CTT->CTT_CUSTO <= mv_par15
						dbSelectArea("CTH")
						dbSetOrder(2)
						cKeySeek := cFilCTH+"2"	
						If lCTHINI
							cKeySeek += mv_par18
						Endif
						MsSeek(cKeySeek,.T.)                               
						While !CTH->(Eof()) .and. cFilCTH == CTH->CTH_FILIAL .AND. CTH->CTH_CLASSE == "2"	 .and. CTH->CTH_CLVL <= mv_par19
							IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTT->CTT_CUSTO)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTH->CTH_CLVL)) //"Combina็ใo:"
							Rat281Class(CTQ->CTQ_CTORI,CTT->CTT_CUSTO,CTQ->CTQ_ITORI,CTH->CTH_CLVL,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
							CTH->(dbSkip())
						EndDo
						Rat281Item(CTQ->CTQ_CTORI,CTT->CTT_CUSTO,CTQ->CTQ_ITORI,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD)
						CTT->(dbSkip())
					EndDo
				ElseIf __lClVl												/// SE SO A CL.VLR. ESTA EM USO.
					dbSelectArea("CTH")
					dbSetOrder(2)
					cKeySeek := cFilCTH+"2"
					If lCTHINI
						cKeySeek += mv_par18
					Endif
					MsSeek(cKeySeek,.T.) 
					While !CTH->(Eof()) .and. cFilCTH == CTH->CTH_FILIAL .AND. CTH->CTH_CLASSE == "2"	 .and. CTH->CTH_CLVL <= mv_par19
						IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTH->CTH_CLVL)) //"Combina็ใo:"
						Rat281Class(CTQ->CTQ_CTORI,cSpCTT,CTQ->CTQ_ITORI,CTH->CTH_CLVL,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
						CTH->(dbSkip())
					EndDo
				ElseIf __lCusto												/// SE SO O C.CUSTO ESTA EM USO
					dbSelectArea("CTT")
					dbSetOrder(2)
					cKeySeek := cFilCTT+"2"
					If lCTTINI
						cKeySeek += mv_par14
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CTT->(Eof()) .and. cFilCTT == CTT->CTT_FILIAL .AND. CTT->CTT_CLASSE == "2" .AND. CTT->CTT_CUSTO <= mv_par15
						IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTT->CTT_CUSTO)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
						Rat281Item(CTQ->CTQ_CTORI,CTT->CTT_CUSTO,CTQ->CTQ_ITORI,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD)
						CTH->(dbSkip())
					EndDo
				Endif														/// SE SO O ITEM ESTA EM USO.
				IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
				Rat281Item(CTQ->CTQ_CTORI,cSpCTT,CTQ->CTQ_ITORI,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD)
            
			ElseIf	lCt1Ori .And. !lCttOri .And. lCtdOri .And. lCthOri		/// 7 CONTA/ITEM/CL.VALOR INDICADOS NO RATEIO
				If __lCusto													/// SE O C.CUSTO ESTA EM USO.
					dbSelectArea("CTI")
					dbSetOrder(4)
					If mv_par09 == 2
						cKeySeek := xFilial("CTI")+CTQ->CTQ_CLORI+mv_par10+mv_par11+DTOS(dDataIni)+CTQ->CTQ_CTORI
					Else
						cKeySeek := xFilial("CTI")+CTQ->CTQ_CLORI+"  "+mv_par11+DTOS(dDataIni)+CTQ->CTQ_CTORI
					Endif
					MsSeek(cKeySeek,.T.)
					While !CTI->(Eof()) .and. xFilial("CTI") == CTI->CTI_FILIAL .AND. CTI->CTI_CLVL == CTQ->CTQ_CLORI .and. CTI->CTI_TPSALD == mv_par11 .and. CTI->CTI_DATA <= mv_par02 .AND. CTI->CTI_CONTA == CTQ->CTQ_CTORI
						If CTI->CTI_ITEM <> CTQ->CTQ_ITORI
							CTI->(dbSkip())
							Loop
						Endif

						If mv_par09 == 2
							If CTI->CTI_MOEDA <> mv_par10
								CTI->(dbSkip())
								Loop
							Endif   
						Endif

						IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTT->CTT_CUSTO)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
						Rat281Class(CTQ->CTQ_CTORI,CTI->CTI_CUSTO,CTQ->CTQ_ITORI,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
						CTI->(dbSkip())
					EndDo				
				Else                                 						/// SE O C.CUSTO NAO ESTA EM USO.
					IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
					Rat281Class(CTQ->CTQ_CTORI,cSpCTT,CTQ->CTQ_ITORI,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
				Endif

			ElseIf	lCt1Ori .And. lCttOri .And. !lCtdOri .And. lCthOri		/// 8 CONTA/CUSTO/CL.VALOR INDICADOS NO RATEIO
				If __lItem									/// SE O ITEM CONTABIL ESTA EM USO
					dbSelectArea("CTI")
					dbSetOrder(4)
					If mv_par09 == 2
						cKeySeek := xFilial("CTI")+CTQ->CTQ_CLORI+mv_par10+mv_par11+DTOS(dDataIni)+CTQ->CTQ_CTORI
					Else
						cKeySeek := xFilial("CTI")+CTQ->CTQ_CLORI+"  "+mv_par11+DTOS(dDataIni)+CTQ->CTQ_CTORI
					Endif
					MsSeek(cKeySeek,.T.)
					While !CTI->(Eof()) .and. xFilial("CTI") == CTI->CTI_FILIAL .AND. CTI->CTI_CLVL == CTQ->CTQ_CLORI .and. CTI->CTI_TPSALD == mv_par11 .and. CTI->CTI_DATA <= mv_par02 .AND. CTI->CTI_CONTA == CTQ->CTQ_CTORI
						If CTI->CTI_CUSTO <> CTQ->CTQ_CCORI
							CTI->(dbSkip())
							Loop
						Endif        

						If mv_par09 == 2
							If CTI->CTI_MOEDA <> mv_par10
								CTI->(dbSkip())
								Loop
							Endif
						Endif
                                                         
						IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTD->CTD_ITEM)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
						Rat281Class(CTQ->CTQ_CTORI,CTQ->CTQ_CCORI,CTI->CTI_ITEM,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
						CTI->(dbSkip())
					EndDo					
				Else											/// SE O ITEM CONTABIL NAO ESTA EM USO
					IncProc(STR0005+ALLTRIM(CTQ->CTQ_CTORI)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
					Rat281Class(CTQ->CTQ_CTORI,CTQ->CTQ_CCORI,cSpCTD,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
				Endif
                
			ElseIf !lCt1Ori .And. !lCttOri .And. !lCtdOri .and. lCthOri	/// 10 SO A CLASSE DE VALOR INDICADA NO RATEIO              
				If __lCusto .or. __lItem					/// SE C.CUSTO OU ITEM ESTIVEREM EM USO
					dbSelectArea("CTI")
					dbSetOrder(4)
					If mv_par09 == 2
						cKeySeek := xFilial("CTI")+CTQ->CTQ_CLORI+mv_par10+mv_par11+DTOS(dDataIni)+CTQ->CTQ_CTORI
					Else
						cKeySeek := xFilial("CTI")+CTQ->CTQ_CLORI+"  "+mv_par11+DTOS(dDataIni)+CTQ->CTQ_CTORI
					Endif
					MsSeek(cKeySeek,.T.)
					While !CTI->(Eof()) .and. xFilial("CTI") == CTI->CTI_FILIAL .AND. CTI->CTI_CLVL == CTQ->CTQ_CLORI .and. CTI->CTI_TPSALD == mv_par11 .and. CTI->CTI_DATA <= mv_par02
						If mv_par09 == 2
							If CTI->CTI_MOEDA <> mv_par10
								CTI->(dbSkip())
								Loop
							Endif
						Endif
						IncProc(STR0005+ALLTRIM(CT1->CT1_CONTA)+"/"+ALLTRIM(CTT->CTT_CUSTO)+"/"+ALLTRIM(CTD->CTD_ITEM)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
						Rat281Class(CTI->CTI_CONTA,CTI->CTI_CUSTO,CTI->CTI_ITEM,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
						CTI->(dbSkip())
					EndDo				
				Else											/// SE SO CL.VLR E CONTA ESTAO EM USO
					dbSelectArea("CT1")
					dbSetOrder(3)
					cKeySeek := cFilCT1+"2"
					If lCT1INI
						cKeySeek += mv_par12
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CT1->(Eof()) .and. cFilCT1 == CT1->CT1_FILIAL .and. CT1->CT1_CLASSE == "2" .and. CT1->CT1_CONTA <= mv_par13
						IncProc(STR0005+ALLTRIM(CT1->CT1_CONTA)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
						Rat281Class(CT1->CT1_CONTA,cSpCTT,cSpCTD,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
						CT1->(dbSkip())
					EndDo			   									
				Endif

			ElseIf !lCt1Ori .And. !lCttOri .And. lCtdOri .and. !lCthOri	/// 11 ITEM E CLASSE DE VALOR INDICADOS NO RATEIO
				If __lClVl												/// SE SO CL.VLR. ESTA EM USO
					dbSelectArea("CTI")
					dbSetOrder(3)
					If mv_par09 == 2
						cKeySeek := xFilial("CTI")+DTOS(dDataIni)+cSpCTH+mv_par10+mv_par11
					Else
						cKeySeek := xFilial("CTI")+DTOS(dDataIni)+cSpCTH+"  "+mv_par11
					Endif
					MsSeek(cKeySeek,.T.)
					While !CTI->(Eof()) .and. xFilial("CTI") == CTI->CTI_FILIAL .AND. CTI->CTI_DATA <= mv_par02
					
						If CTI->CTI_TPSALD <> mv_par11 .or. CTI->CTI_ITEM <> CTQ->CTQ_ITORI
							CTI->(dbSkip())
							Loop
						EndIf

						If mv_par09 == 2
							If CTI->CTI_MOEDA <> mv_par10
								CTI->(dbSkip())
								Loop
							Endif
						Endif
						
						IncProc(STR0005+ALLTRIM(CTI->CTI_CONTA)+"/"+ALLTRIM(CTI->CTI_CUSTO)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTI->CTI_CLVL)) //"Combina็ใo:"
						Rat281Class(CTI->CTI_CONTA,CTI->CTI_CUSTO,CTQ->CTQ_ITORI,CTI->CTI_CLVL,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
						CTI->(dbSkip())
					EndDo
				Endif          
				dbSelectArea("CT4")
				dbSetOrder(3)
				cKeySeek := xFilial("CT4")+DTOS(dDataIni)+CTQ->CTQ_ITORI+mv_par10+mv_par11
				MsSeek(cKeySeek,.T.)   
				While !CT4->(Eof()) .and. xFilial("CT4") == CT4->CT4_FILIAL .and. CT4->CT4_DATA <= mv_par02
					If CT4->CT4_CUSTO < mv_par14 .or. CT4->CT4_CUSTO > mv_par15 .or. CT4->CT4_TPSALD <> mv_par11
						CT4->(dbSkip())
						Loop
					Endif
					
 					If CT4->CT4_CONTA < mv_par12 .or. CT4->CT4_CONTA > mv_par13
						CT4->(dbSkip())
						Loop
					Endif
					
					If mv_par09 == 2
						If CT4->CT4_MOEDA <> mv_par10
							CT4->(dbSkip())
							Loop
						Endif
					Endif				
					
					IncProc(STR0005+ALLTRIM(CT4->CT4_CONTA)+"/"+ALLTRIM(CT4->CT4_CUSTO)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
					Rat281Item(CT4->CT4_CONTA,CT4->CT4_CUSTO,CTQ->CTQ_ITORI,cSpCTH,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD)
					CT4->(dbSkip())
				EndDo

			ElseIf !lCt1Ori .And. lCttOri .And. !lCtdOri .and. !lCthOri	/// 12 SO CCUSTO INDICADO NO RATEIO
				If __lItem .and. __lClVl									/// SE ITEM E CL. VLR ESTAO EM USO
					dbSelectArea("CT1")
					dbSetOrder(3)
					cKeySeek := cFilCT1+"2"
					If lCT1INI
						cKeySeek += mv_par12
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CT1->(Eof()) .and. cFilCT1 == CT1->CT1_FILIAL .AND. CT1->CT1_CLASSE == "2" .and. CT1->CT1_CONTA <= mv_par13
						dbSelectArea("CTD")
						dbSetOrder(2)
						cKeySeek := cFilCTD+"2"
						If lCTDINI
							cKeySeek += mv_par16
						Endif
						MsSeek(cKeySeek,.T.)   
						While !CTD->(Eof()) .and. cFilCTD == CTD->CTD_FILIAL .AND. CTD->CTD_CLASSE == "2" .and. CTD->CTD_ITEM <= mv_par17
							dbSelectArea("CTH")
							dbSetOrder(2)
							cKeySeek := cFilCTH+"2"
							If lCTHINI
								cKeySeek += mv_par18                 
							Endif
							MsSeek(cKeySeek,.T.)
							While !CTH->(Eof()) .and. cFilCTH == CTH->CTH_FILIAL .AND. CTH->CTH_CLASSE == "2"  .and. CTH->CTH_CLVL <= mv_par19
								IncProc(STR0005+ALLTRIM(CT1->CT1_CONTA)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTD->CTD_ITEM)+"/"+ALLTRIM(CTH->CTH_CLVL)) //"Combina็ใo:"
								Rat281Class(CT1->CT1_CONTA,CTQ->CTQ_CCORI,CTD->CTD_ITEM,CTH->CTH_CLVL,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
								CTH->(dbSkip())
							EndDo
							CTD->(dbSkip())
						EndDo				
						CT1->(dbSkip())
					EndDo					
				ElseIf __lItem												/// SE SO ITEM ESTA EM USO
					dbSelectArea("CT1")
					dbSetOrder(3)
					cKeySeek := cFilCT1+"2"
					If lCT1INI
						cKeySeek += mv_par12
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CT1->(Eof()) .and. cFilCT1 == CT1->CT1_FILIAL .AND. CT1->CT1_CLASSE == "2" .and. CT1->CT1_CONTA <= mv_par13
						dbSelectArea("CTD")
						dbSetOrder(2)
						cKeySeek := cFilCTD+"2"
						If lCTDINI
							cKeySeek += mv_par16
						Endif
						MsSeek(cKeySeek,.T.)   
						While !CTD->(Eof()) .and. cFilCTD == CTD->CTD_FILIAL .AND. CTD->CTD_CLASSE == "2" .and. CTD->CTD_ITEM <= mv_par17
							IncProc(STR0005+ALLTRIM(CT1->CT1_CONTA)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTD->CTD_ITEM)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
							Rat281Item(CT1->CT1_CONTA,CTQ->CTQ_CCORI,CTD->CTD_ITEM,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD)
							CTD->(dbSkip())
						EndDo				
						CT1->(dbSkip())
					EndDo					
				ElseIf __lClVl												/// SE SO CL.VLR. ESTA EM USO.
					dbSelectArea("CT1")
					dbSetOrder(3)
					cKeySeek := cFilCT1+"2"
					If lCT1INI
						cKeySeek += mv_par12
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CT1->(Eof()) .and. cFilCT1 == CT1->CT1_FILIAL .AND. CT1->CT1_CLASSE == "2" .and. CT1->CT1_CONTA <= mv_par13
						dbSelectArea("CTH")
						dbSetOrder(2)
						cKeySeek := cFilCTH+"2"
						If lCTHINI
							cKeySeek += mv_par18
						Endif
						MsSeek(cKeySeek,.T.)
						While !CTH->(Eof()) .and. cFilCTH == CTH->CTH_FILIAL .AND. CTH->CTH_CLASSE == "2" .and. CTH->CTH_CLVL <= mv_par19	
							IncProc(STR0005+ALLTRIM(CT1->CT1_CONTA)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTH->CTH_CLVL)) //"Combina็ใo:"
							Rat281Class(CT1->CT1_CONTA,CTQ->CTQ_CCORI,cSpCTD,CTH->CTH_CLVL,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
							CTH->(dbSkip())
						EndDo
						CT1->(dbSkip())
					EndDo					
				Endif														/// SE SO C.CUSTO ESTA EM USO.
				dbSelectArea("CT1")
				dbSetOrder(3)
				cKeySeek := cFilCT1+"2"
				If lCT1INI
					cKeySeek += mv_par12
				Endif
				MsSeek(cKeySeek,.T.)   
				While !CT1->(Eof()) .and. cFilCT1 == CT1->CT1_FILIAL .AND. CT1->CT1_CLASSE == "2" .and. CT1->CT1_CONTA <= mv_par13
					IncProc(STR0005+ALLTRIM(CT1->CT1_CONTA)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
					Rat281Custo(CT1->CT1_CONTA,CTQ->CTQ_CCORI,CTQ->CTQ_ITORI,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD,@aJaRatCTT)
					CT1->(dbSkip())
				EndDo					
			ElseIf !lCt1Ori .And. lCttOri .And. !lCtdOri .and. lCthOri		/// 13 CUSTO E CLASSE DE VALOR INDICADOS NO RATEIO
				If __lItem													/// SE O ITEM CONTABIL ESTA EM USO
					dbSelectArea("CT1")
					dbSetOrder(3)
					cKeySeek := cFilCT1+"2"
					If lCT1INI
						cKeySeek += mv_par12
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CT1->(Eof()) .and. cFilCT1 == CT1->CT1_FILIAL .AND. CT1->CT1_CLASSE == "2" .and. CT1->CT1_CONTA <= mv_par13
						dbSelectArea("CTD")
						dbSetOrder(2)
						cKeySeek := cFilCTD+"2"
						If lCTDINI
							cKeySeek += mv_par16
						Endif
						MsSeek(cKeySeek,.T.)   
						While !CTD->(Eof()) .and. cFilCTD == CTD->CTD_FILIAL .AND. CTD->CTD_CLASSE == "2" .and. CTD->CTD_ITEM <= mv_par17
							IncProc(STR0005+ALLTRIM(CTQ->CT1_CONTA)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTD->CTD_ITEM)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
							Rat281Class(CT1->CT1_CONTA,CTQ->CTQ_CCORI,CTD->CTD_ITEM,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
							CTD->(dbSkip())
						EndDo				
						CT1->(dbSkip())
					EndDo					           
				Endif														/// SE O ITEM NAO ESTA EM USO
				dbSelectArea("CT1")
				dbSetOrder(3)
				cKeySeek := cFilCT1+"2"
				If lCT1INI
					cKeySeek += mv_par12
				Endif
				MsSeek(cKeySeek,.T.)   
				While !CT1->(Eof()) .and. cFilCT1 == CT1->CT1_FILIAL .AND. CT1->CT1_CLASSE == "2" .and. CT1->CT1_CONTA <= mv_par13
					IncProc(STR0005+ALLTRIM(CT1->CT1_CONTA)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
					Rat281Class(CT1->CT1_CONTA,CTQ->CTQ_CCORI,cSpCTD,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
					CT1->(dbSkip())
				EndDo					           

			ElseIf !lCt1Ori .And. lCttOri .And. lCtdOri .And. !lCthOri		/// 14 SO C.CUSTO/ITEM CONTABIL INDICADO NO RATEIO
				If __lClVl													/// SE A CLASSE DE VALOR ESTA EM USO
					dbSelectArea("CT1")
					dbSetOrder(3)                                                         
					cKeySeek := cFilCT1+"2"
					If lCT1INI
						cKeySeek += mv_par12
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CT1->(Eof()) .and. cFilCT1 == CT1->CT1_FILIAL .AND. CT1->CT1_CLASSE == "2" .and. CT1->CT1_CONTA <= mv_par13
						dbSelectArea("CTH")
						dbSetOrder(2)
						cKeySeek := cFilCTH+"2"
						If lCTHINI
							cKeySeek += mv_par18
						Endif
						MsSeek(cKeySeek,.T.)
						While !CTH->(Eof()) .and. cFilCTH == CTH->CTH_FILIAL .AND. CTH->CTH_CLASSE == "2" .and. CTH->CTH_CLVL <= mv_par19
							IncProc(STR0005+ALLTRIM(CT1->CT1_CONTA)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTH->CTH_CLVL)) //"Combina็ใo:"
							Rat281Class(CT1->CT1_CONTA,CTQ->CTQ_CCORI,CTQ->CTQ_ITORI,CTH->CTH_CLVL,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
							CTH->(dbSkip())
						Enddo
						CT1->(dbSkip())
					EndDo           
				Endif 														/// SE A CLASSE DE VLR. NAO ESTA EM USO.
				dbSelectArea("CT1")
				dbSetOrder(3)
				cKeySeek := cFilCT1+"2"
				If lCT1INI
					cKeySeek += mv_par12
				Endif
				MsSeek(cKeySeek,.T.)   
				While !CT1->(Eof()) .and. cFilCT1 == CT1->CT1_FILIAL .AND. CT1->CT1_CLASSE == "2" .and. CT1->CT1_CONTA <= mv_par13
					IncProc(STR0005+ALLTRIM(CT1->CT1_CONTA)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
					Rat281Item(CT1->CT1_CONTA,CTQ->CTQ_CCORI,CTQ->CTQ_ITORI,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH,@aJaRatCTD)
					CT1->(dbSkip())
				EndDo
			ElseIf !lCt1Ori .And. lCttOri .And. lCtdOri .and. lCthOri		/// 15 CUSTO/ITEM/CL.VALOR INDICADOS NO RATEIO
				dbSelectArea("CT1")
				dbSetOrder(3)
				cKeySeek := cFilCT1+"2"
				If lCT1INI
					cKeySeek += mv_par12
				Endif
				MsSeek(cKeySeek,.T.)   
				While !CT1->(Eof()) .and. cFilCT1 == CT1->CT1_FILIAL .AND. CT1->CT1_CLASSE == "2" .and. CT1->CT1_CONTA <= mv_par13
					IncProc(STR0005+ALLTRIM(CT1->CT1_CONTA)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
					Rat281Class(CT1->CT1_CONTA,CTQ->CTQ_CCORI,CTQ->CTQ_ITORI,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
					CT1->(dbSkip())
				EndDo

			ElseIf !lCt1Ori .And. !lCttOri .And. lCtdOri .and. lCthOri		/// 16 ITEM/CL.VALOR INDICADOS NO RATEIO
				If __lCusto													/// SE O C.CUSTO ESTA EM USO
					dbSelectArea("CT1")
					dbSetOrder(3)
					cKeySeek := cFilCT1+"2"
					If lCT1INI
						cKeySeek += mv_par12
					Endif
					MsSeek(cKeySeek,.T.)   
					While !CT1->(Eof()) .and. cFilCT1 == CT1->CT1_FILIAL .AND. CT1->CT1_CLASSE == "2" .and. CT1->CT1_CONTA <= mv_par13
						dbSelectArea("CTT")
						dbSetOrder(2)
						cKeySeek := cFilCTT+"2"
						If lCTTINI
							cKeySeek += mv_par14
						Endif
						MsSeek(cKeySeek,.T.)   
						While !CTT->(Eof()) .and. cFilCTT == CTT->CTT_FILIAL .And. CTT->CTT_CLASSE == "2" .AND. CTT->CTT_CUSTO <= mv_par15
							IncProc(STR0005+ALLTRIM(CT1->CT1_CONTA)+"/"+ALLTRIM(CTT->CTT_CUSTO)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
							Rat281Class(CT1->CT1_CONTA,CTT->CTT_CUSTO,CTQ->CTQ_ITORI,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
							CTT->(dbSkip())
						EndDo				
						CT1->(dbSkip())
					EndDo				                                 
				Endif														/// SE O C.CUSTO NAO ESTA EM USO.
				dbSelectArea("CT1")
				dbSetOrder(3)
				cKeySeek := cFilCT1+"2"                                                                              
				If lCT1INI
					cKeySeek += mv_par12
				Endif
				MsSeek(cKeySeek,.T.)   
				While !CT1->(Eof()) .and. cFilCT1 == CT1->CT1_FILIAL .AND. CT1->CT1_CLASSE == "2" .and. CT1->CT1_CONTA <= mv_par13
					IncProc(STR0005+ALLTRIM(CT1->CT1_CONTA)+"/"+ALLTRIM(CTQ->CTQ_CCORI)+"/"+ALLTRIM(CTQ->CTQ_ITORI)+"/"+ALLTRIM(CTQ->CTQ_CLORI)) //"Combina็ใo:"
					Rat281Class(CT1->CT1_CONTA,cSpCTT,CTQ->CTQ_ITORI,CTQ->CTQ_CLORI,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,@aJaRatCTH)
					CT1->(dbSkip())
				EndDo				                                 
			Endif
   		#IFDEF TOP
   	    Endif			/// FECHA IF DO TOPCONNECT COM <> DE AS/400
		#ENDIF
		Endif        	/// FECHA IF DO O TAMANHO DO RATEIO MAIOR QUE ZERO
                    
		IncProc(STR0012+cCtq_Rateio+" "+Time())//"Localizando proximo rateio..."
		CTQ->(dbGoTo(nNxtRCTQ))
	Enddo
	If CTF_LOCK > 0					/// LIBERA O REGISTRO NO CTF COM A NUMERCAO DO DOC FINAL
		dbSelectArea("CTF")
		dbGoTo(CTF_LOCK)
		CtbDestrava(mv_par02,mv_par03,mv_par04,cDoc,@CTF_LOCK)
	Endif
	
	/// ATUALIZA OS SALDOS AO FINAL DO PROCESSAMENTO
	If lReprocF
	oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dDataIni,mv_par02,xFilial("CT2"),xFilial("CT2"),mv_par11,mv_par09 == 2,mv_par10)		},"","",.F.)
    oProcess:Activate()
	EndIf
	
Endif                                                   

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBA281   บAutor  ณMicrosiga           บ Data ณ  12/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Rat281Class(cCt1Ori,cCttOri,cCtdOri,cCthOri,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,aJaRatCTH)

// Saldo da conta/centro de custo/Item/Classe de Valor
Local cMoeda := mv_par10
Local lSaldo := .F.
Local nX	 := 0
Local nJaRat
Local aVlrs	 	:= {}
Local aVlrJaRat := {}
Local nJaRatCTH	:= 0
Local nVlrs

For nVlrs := 1 to Len(aSaldos)
	aAdd(aVlrs,0)
	aAdd(aVlrJaRat,0)	
Next

For nJaRat := 1 to Len(aJaRatCTH)
	If aJaRatCTH[nJaRat,1] == cCT1Ori .and. aJaRatCTH[nJaRat,2] == cCTTOri .and. aJaRatCTH[nJaRat,3] == cCTDOri .and. aJaRatCTH[nJaRat,4] == cCTHOri
 		For nX := 1 to Len(aJaRatCTH[nJaRat,5])
	 		aVlrJaRat[nX] += aJaRatCTH[nJaRat,5,nX]
	 	Next
 		nJaRatCTH := nJaRat
 	Endif
Next

For nX := 1 to Len(aSaldos)
	If mv_par09 == 2						/// SE O PARAMETRO DE MOEDAS ESTIVER PARA ESPECIFICA (2)
		nX := val(mv_par10)
	Else
		cMoeda := StrZero(nX,2)
	Endif
	If CTQ->CTQ_TIPO = "1"                                                   
		aSaldos[nX][3] := MovClass(cCt1Ori,cCttOri,cCtdOri,cCthOri,dDataIni,mv_par02,cMoeda,mv_par11, 3)
	Else
		aSaldos[nX][3] := SaldoCTI(cCt1Ori,cCttOri,cCtdOri,cCthOri,mv_par02,cMoeda,mv_par11)[1]
	Endif
                                               
	aSaldos[nX][3] := Round(NoRound(aSaldos[nX][3] * (CTQ->CTQ_PERBAS / 100),3),2)

   	If aVlrJaRat[nX] <> 0						/// SE HA DIFERENCA DE SALDO DE NIVEL MAIS BAIXO (ENTIDADE ABAIXO)
		If aVlrJaRat[nX] >= aSaldos[nX][3]
			aSaldos[nX][3] := 0
		Else
			aSaldos[nX][3] -= aVlrJaRat[nX]		/// SUBTRAI O SALDO REFERENTE A ESTAS ENTIDADES
		Endif
	Endif
			
   	If aSaldos[nX][3] <> 0 

		aVlrs[nX]		:= aSaldos[nX,3]
   		lSaldo := .T.
   		aCols[nX][Len(aCols[nX])] := 0
		aCols[nX][2] := If(cMoeda == "01", "1", "4")
   	Else                                  
		aCols[nX][2] := If(cMoeda == "01", "4", "5")
   	Endif
   	             
	If mv_par09 == 2						/// SE FOR MOEDA ESPECIFICA EXECUTA APENAS UMA VEZ
		Exit
	Endif
Next

If lSaldo  	              
	If GetNewPar( "MV_CT281CP" , .T. ) // verifica se utilizara a contra partida no lan็amento
		If Empty(cCT1PAR) .and. !Empty(cCT1ORI)
			cCT1PAR := cCT1ORI
		Endif
		If Empty(cCTTPAR) .and. !Empty(cCTTORI)
			cCTTPAR := cCTTORI
		Endif
		If Empty(cCTDPAR) .and. !Empty(cCTDORI)
			cCTDPAR := cCTDORI
		Endif
		If Empty(cCTHPAR) .and. !Empty(cCTHORI)
			cCTHPAR := cCTHORI
		Endif
    Endif
    
	If nJaRatCTH > 0
		For nX := 1 To Len(aJaRatCTH[nJaRatCTH,5])
			aJaRatCTH[nJaRatCTH,5,nX] += aVlrs[nX]
		Next
	Else	
		aAdd(aJaRatCTH,{cCt1Ori,cCttOri,cCtdOri,cCthOri,aVlrs})
	Endif

	GrvRatCtq(cCt1Ori,cCttOri,cCtdOri,cCthOri,cMoeda,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI)	
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBA281   บAutor  ณMicrosiga           บ Data ณ  12/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Rat281Item(cCt1Ori,cCttOri,cCtdOri,cCThOri,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,aJaRatCTH,aJaRatCTD)

Local cMoeda 	:= mv_par10
Local lSaldo 	:= .F.
Local nX	 	:= 0
Local aVlrs	 := {}
Local aVlrJaRat := {}
Local nJaRatCTD	:= 0   
Local nJaRat
Local nVlrs

For nVlrs := 1 to Len(aSaldos)
	aAdd(aVlrs,0)
	aAdd(aVlrJaRat,0)	
Next

For nJaRat := 1 to Len(aJaRatCTH)
	If aJaRatCTH[nJaRat,1] == cCT1Ori .and. aJaRatCTH[nJaRat,2] == cCTTOri .and. aJaRatCTH[nJaRat,3] == cCTDOri
 		For nX := 1 to Len(aJaRatCTH[nJaRat,5])
	 		aVlrJaRat[nX] += aJaRatCTH[nJaRat,5,nX]
	 	Next
 	Endif
Next
For nJaRat := 1 to Len(aJaRatCTD)
	If aJaRatCTD[nJaRat,1] == cCT1Ori .and. aJaRatCTD[nJaRat,2] == cCTTOri .and. aJaRatCTD[nJaRat,3] == cCTDOri
 		For nX := 1 to Len(aJaRatCTD[nJaRat,5])
	 		aVlrJaRat[nX] += aJaRatCTD[nJaRat,5,nX]
	 	Next
 		nJaRatCTD := nJaRat
 	Endif
Next

For nX := 1 to Len(aSaldos)
	If mv_par09 == 2						/// SE O PARAMETRO DE MOEDAS ESTIVER PARA ESPECIFICA (2)
		nX := val(mv_par10)
	Else
		cMoeda := StrZero(nX,2)
	Endif

	If CTQ->CTQ_TIPO = "1"
		aSaldos[nX][3] := MovItem(cCt1Ori,cCttOri,cCtdOri,dDataIni,mv_par02,cMoeda,mv_par11, 3)
	Else
		aSaldos[nX][3] := SaldoCT4(cCt1Ori,cCttOri,cCtdOri,mv_par02,cMoeda,mv_par11)[1]
	Endif

	aSaldos[nX][3] := Round(NoRound(aSaldos[nX][3] * (CTQ->CTQ_PERBAS / 100),3),2) 
    
   	If aVlrJaRat[nX] <> 0						/// SE HA DIFERENCA DE SALDO DE NIVEL MAIS BAIXO (ENTIDADE ABAIXO)
		If aVlrJaRat[nX] >= aSaldos[nX][3]
			aSaldos[nX][3] := 0
		Else
			aSaldos[nX][3] -= aVlrJaRat[nX]		/// SUBTRAI O SALDO REFERENTE A ESTAS ENTIDADES
		Endif
	Endif

   	If aSaldos[nX][3] <> 0  
		aVlrs[nX]		:= aSaldos[nX,3]
   		lSaldo := .T.
   		aCols[nX][Len(aCols[nX])] := 0
		aCols[nX][2] := If(cMoeda == "01", "1", "4")
   	Else                                  
		aCols[nX][2] := If(cMoeda == "01", "4", "5")
   	Endif

	If mv_par09 == 2						/// SE FOR MOEDA ESPECIFICA EXECUTA APENAS UMA VEZ
		Exit
	Endif
Next	

If lSaldo
	If GetNewPar( "MV_CT281CP" , .T. ) // verifica se utilizara a contra partida no lan็amento
		If Empty(cCT1PAR) .and. !Empty(cCT1ORI)
			cCT1PAR := cCT1ORI
		Endif
		If Empty(cCTTPAR) .and. !Empty(cCTTORI)
			cCTTPAR := cCTTORI
		Endif
		If Empty(cCTDPAR) .and. !Empty(cCTDORI)
			cCTDPAR := cCTDORI
		Endif
		If Empty(cCTHPAR) .and. !Empty(cCTHORI)
			cCTHPAR := cCTHORI
		Endif
	Endif

	If nJaRatCTD > 0
		For nX := 1 To Len(aJaRatCTD[nJaRatCTD,5])
			aJaRatCTD[nJaRatCTD,5,nX] += aVlrs[nX]
		Next
	Else	
		aAdd(aJaRatCTD,{cCt1Ori,cCttOri,cCtdOri,cCthOri,aVlrs})
	Endif

	GrvRatCtq(cCt1Ori,cCttOri,cCtdOri,cSpCTH,cMoeda,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBA281   บAutor  ณMicrosiga           บ Data ณ  12/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Rat281Custo(cCt1Ori,cCttOri,cCtdOri,cCthOri,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,aJaRatCTH,aJaRatCTD,aJaRatCTT)

Local cMoeda := mv_par10
Local lSaldo := .F.
Local nX	 := 0
Local aVlrs	 := {}
Local aVlrJaRat := {}
Local nJaRatCTT	:= 0      
Local nVlrs   
Local nJaRat

For nVlrs := 1 to Len(aSaldos)
	aAdd(aVlrs,0)
	aAdd(aVlrJaRat,0)	
Next

For nJaRat := 1 to Len(aJaRatCTH)
	If aJaRatCTH[nJaRat,1] == cCT1Ori .and. aJaRatCTH[nJaRat,2] == cCTTOri
 		For nX := 1 to Len(aJaRatCTH[nJaRat,5])
	 		aVlrJaRat[nX] += aJaRatCTH[nJaRat,5,nX]
	 	Next
 	Endif
Next
For nJaRat := 1 to Len(aJaRatCTD)
	If aJaRatCTD[nJaRat,1] == cCT1Ori .and. aJaRatCTD[nJaRat,2] == cCTTOri
 		For nX := 1 to Len(aJaRatCTD[nJaRat,5])
	 		aVlrJaRat[nX] += aJaRatCTD[nJaRat,5,nX]
	 	Next
 	Endif
Next
For nJaRat := 1 to Len(aJaRatCTT)
	If aJaRatCTT[nJaRat,1] == cCT1Ori .and. aJaRatCTT[nJaRat,2] == cCTTOri
 		For nX := 1 to Len(aJaRatCTT[nJaRat,5])
	 		aVlrJaRat[nX] += aJaRatCTT[nJaRat,5,nX]
	 	Next
		nJaRatCTT := nJaRat
 	Endif
Next

For nX := 1 to Len(aSaldos)
	If mv_par09 == 2						/// SE O PARAMETRO DE MOEDAS ESTIVER PARA ESPECIFICA (2)
		nX := val(mv_par10)
	Else
		cMoeda := StrZero(nX,2)
	Endif

	// Saldo da conta/centro de custo
	If CTQ->CTQ_TIPO = "1"          
		aSaldos[nX][3]	:= MovCusto(cCt1Ori,cCttOri,dDataIni,mv_par02,cMoeda,mv_par11, 3)
	Else
		aSaldos[nX][3]	:= SaldoCT3(cCt1Ori,cCttOri,mv_par02,cMoeda,mv_par11)[1]
	Endif				

	aSaldos[nX][3] := Round(NoRound(aSaldos[nX][3] * (CTQ->CTQ_PERBAS / 100),3),2)
   	   	
   	If aVlrJaRat[nX] <> 0							/// SE HA DIFERENCA DE SALDO NAS ENTIDADES ANTERIORES
		If Abs(aVlrJaRat[nX]) >= Abs(aSaldos[nX][3])
			aSaldos[nX][3] := 0
		Else                                        
			aSaldos[nX][3] -= aVlrJaRat[nX]		/// SUBTRAI O SALDO REFERENTE A ESTAS ENTIDADES
		Endif
	Endif
                                         
   	If aSaldos[nX][3] <> 0 
		aVlrs[nX]		:= aSaldos[nX,3]    			/// O VALOR RATEADO SERA O JA SUBTRAIDO DAS ENTIDADES ANTERIORES
   		lSaldo := .T.
   		aCols[nX][Len(aCols[nX])] := 0
		aCols[nX][2] := If(cMoeda == "01", "1", "4")
   	Else                                  
		aCols[nX][2] := If(cMoeda == "01", "4", "5")
   	Endif

	If mv_par09 == 2						/// SE FOR MOEDA ESPECIFICA EXECUTA APENAS UMA VEZ
		Exit
	Endif
Next	

If lSaldo
	If GetNewPar( "MV_CT281CP" , .T. ) // verifica se utilizara a contra partida no lan็amento
		If Empty(cCT1PAR) .and. !Empty(cCT1ORI)
			cCT1PAR := cCT1ORI
	    Endif
		If Empty(cCTTPAR) .and. !Empty(cCTTORI)
			cCTTPAR := cCTTORI
		Endif
		If Empty(cCTDPAR) .and. !Empty(cCTDORI)
			cCTDPAR := cCTDORI
		Endif
		If Empty(cCTHPAR) .and. !Empty(cCTHORI)
			cCTHPAR := cCTHORI
		Endif
	Endif

	If nJaRatCTT > 0
		For nX := 1 To Len(aJaRatCTT[nJaRatCTT,5])
			aJaRatCTT[nJaRatCTT,5,nX] += aVlrs[nX]
		Next
	Else	
		aAdd(aJaRatCTT,{cCt1Ori,cCttOri,cCtdOri,cCthOri,aVlrs})
	Endif

	GrvRatCtq(cCt1Ori,cCttOri,cSpCTD,cSpCTH,cMoeda,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBA281   บAutor  ณMicrosiga           บ Data ณ  12/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Rat281Conta(cCt1Ori,cCttOri,cCtdOri,cCthOri,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI,aJaRatCTH,aJaRatCTD,aJaRatCTT,aJaRatCT1)

Local cMoeda := mv_par10
Local lSaldo := .F.
Local nX	 := 0
Local aVlrs	 := {}
Local aVlrJaRat := {}
Local nJaRatCT1	:= 0
Local nVlrs
Local nJaRat

For nVlrs := 1 to Len(aSaldos)
	aAdd(aVlrs,0)
	aAdd(aVlrJaRat,0)	
Next

For nJaRat := 1 to Len(aJaRatCTH)
	If aJaRatCTH[nJaRat,1] == cCT1Ori
 		For nX := 1 to Len(aJaRatCTH[nJaRat,5])
	 		aVlrJaRat[nX] += aJaRatCTH[nJaRat,5,nX]
	 	Next
 	Endif
Next
For nJaRat := 1 to Len(aJaRatCTD)
	If aJaRatCTD[nJaRat,1] == cCT1Ori
 		For nX := 1 to Len(aJaRatCTD[nJaRat,5])
	 		aVlrJaRat[nX] += aJaRatCTD[nJaRat,5,nX]
	 	Next
 	Endif
Next
For nJaRat := 1 to Len(aJaRatCTT)
	If aJaRatCTT[nJaRat,1] == cCT1Ori
 		For nX := 1 to Len(aJaRatCTT[nJaRat,5])
	 		aVlrJaRat[nX] += aJaRatCTT[nJaRat,5,nX]
	 	Next
 	Endif
Next
For nJaRat := 1 to Len(aJaRatCT1)
	If aJaRatCT1[nJaRat,1] == cCT1Ori
 		For nX := 1 to Len(aJaRatCT1[nJaRat,5])
	 		aVlrJaRat[nX] += aJaRatCT1[nJaRat,5,nX]
	 	Next
	 	nJaRatCT1 := nJaRat
 	Endif
Next

For nX := 1 to Len(aSaldos)
	If mv_par09 == 2						/// SE O PARAMETRO DE MOEDAS ESTIVER PARA ESPECIFICA (2)
		nX := val(mv_par10)
	Else
		cMoeda := StrZero(nX,2)
	Endif

	// Saldo da conta/centro de custo
	If CTQ->CTQ_TIPO = "1"          
		aSaldos[nX][3]	:= MovConta(cCt1Ori,dDataIni,mv_par02,cMoeda,mv_par11, 3)
	Else
		aSaldos[nX][3]	:= SaldoCT7(cCt1Ori,mv_par02,cMoeda,mv_par11)[1]
	Endif				
    
	aSaldos[nX][3] := Round(NoRound(aSaldos[nX][3] * (CTQ->CTQ_PERBAS / 100),3),2)

   	If aVlrJaRat[nX] <> 0						/// SE HA DIFERENCA DE SALDO DE NIVEL MAIS BAIXO (ENTIDADE ABAIXO)
		If abs(aVlrJaRat[nX]) >= abs(aSaldos[nX][3])
			aSaldos[nX][3] := 0
		Else
			aSaldos[nX][3] -= aVlrJaRat[nX]		/// SUBTRAI O SALDO REFERENTE A ESTAS ENTIDADES
		Endif
	Endif

   	If aSaldos[nX][3] <> 0 
		aVlrs[nX]		:= aSaldos[nX,3]  
   		lSaldo := .T.
   		aCols[nX][Len(aCols[nX])] := 0
		aCols[nX][2] := If(cMoeda == "01", "1", "4")
   	Else                                  
		aCols[nX][2] := If(cMoeda == "01", "4", "5")
   	Endif
	
	If mv_par09 == 2						/// SE FOR MOEDA ESPECIFICA EXECUTA APENAS UMA VEZ
		Exit
	Endif
Next	
    
If lSaldo
	If GetNewPar( "MV_CT281CP" , .T. ) // verifica se utilizara a contra partida no lan็amento
		If Empty(cCT1PAR) .and. !Empty(cCT1ORI)
			cCT1PAR := cCT1ORI
		Endif
		If Empty(cCTTPAR) .and. !Empty(cCTTORI)
			cCTTPAR := cCTTORI
		Endif
		If Empty(cCTDPAR) .and. !Empty(cCTDORI)
			cCTDPAR := cCTDORI
		Endif
		If Empty(cCTHPAR) .and. !Empty(cCTHORI)
			cCTHPAR := cCTHORI
		Endif
	Endif
    
	If nJaRatCT1 > 0
		For nX := 1 To Len(aJaRatCT1[nJaRatCT1,5])
			aJaRatCT1[nJaRatCT1,5,nX] += aVlrs[nX]
		Next
	Else	
		aAdd(aJaRatCT1,{cCt1Ori,cCttOri,cCtdOri,cCthOri,aVlrs})
	Endif
   
	GrvRatCtq(cCt1Ori,cSpCTT,cSpCTD,cSpCTH,cMoeda,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI)
Endif
     
Return
                                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ                
ฑฑบPrograma  ณCTBA281   บAutor  ณMicrosiga           บ Data ณ  12/04/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ 
*/
Static Function GrvRatCTQ(cCt1Ori,cCttOri,cCtdOri,cCthOri,cMoeda,aSaldos,aCols,aRateio,cCT1PAR,cCTTPAR,cCTDPAR,cCTHPAR,aUSORI)

Local nRecnoCtq := 1
Local nRateio

If Len(aRateio) < 1															/// O RATEIO PRECISA PELO MENOS DE 1 PARTIDA.
	Return																	/// CANCELA
Endif

nRecnoCtq := CTQ->(Recno())			/// GUARDA A POSICAO DO ARQUIVO DE RATEIOS (PROXIMO RATEIO A SER PROCESSADO)

lCT1ORI := aUSORI[1]					/// INDICA QUE A CONTA FOI PREENCHIDA NA ORIGEM DO RATEIO
lCTTORI := aUSORI[2]					/// INDICA QUE O C.CUSTO FOI PREENCHIDO NA ORIGEM DO RATEIO
lCTDORI := aUSORI[3]					/// INDICA QUE ITEM CONTABIL FOI PREENCHIDO NA ORIGEM DO RATEIO
lCTHORI := aUSORI[4]					/// INDICA QUE A CLASSE DE VALORES FOI PREENCHIDA NA ORIGEM DO RATEIO
                                  
For nRateio := 1 to Len(aRateio)
	
	cCT1CPAR := aRateio[nRateio,1]		/// VARIAVEIS DE CONTRA-PARTIDO CORRESPONDEM AS LINHAS DO RATEIO.
	cCTTCPAR := aRateio[nRateio,2]
	cCTDCPAR := aRateio[nRateio,3]
	cCTHCPAR := aRateio[nRateio,4]
	nPERCEN  := aRateio[nRateio,5]

	lCT1CPAR	:= !Empty(cCT1CPAR)
	lCTTCPAR	:= !Empty(cCTTCPAR)                             
	lCTDCPAR	:= !Empty(cCTDCPAR)
	lCTHCPAR	:= !Empty(cCTHCPAR)	
    
	If GetNewPar( "MV_CT281CP" , .T. ) // verifica se utilizara a contra partida no lan็amento
	 	If !lCT1CPAR															/// SE A CONTA NAO FOI INFORMADA NO RATEIO
			cCT1CPAR := cCT1ORI	   												/// USA A CONTA CONTABIL ORIGEM
		Endif		
		If !lCTTCPAR/* .and. !lCTTORI*/												/// SE A CONTA NAO FOI INFORMADA NO RATEIO NEM NA C.PARTIDA
			cCTTCPAR := cCTTORI													/// USA O CENTRO DE CUSTO ORIGEM
		Endif		       
		If !lCTDCPAR/* .and. !lCTDORI*/												/// SE A CONTA NAO FOI INFORMADA NO RATEIO NEM NA C.PARTIDA
			cCTDCPAR := cCTDORI													/// USA O ITEM CONTABIL ORIGEM
		Endif		
		If !lCTHCPAR/* .and. !lCTHORI*/												/// SE A CONTA NAO FOI INFORMADA NO RATEIO NEM NA C.PARTIDA
			cCTHCPAR := cCTHORI													/// USA A CLASSE DE VALOR ORIGEM
		Endif		
	Endif
	                   
	If !Empty(cCT1PAR) .and. !Empty(cCT1CPAR)
		Ct281GerRat(@lFirst, @nLinha, @cLinha, @cDoc, @CTF_LOCK, @cSeqLan,;
		bHistCTQ, lAtSldBase, aSaldos,;
		cCT1CPAR,cCT1PAR,;
		cCTTCPAR,cCTTPAR,;
		cCTDCPAR,cCTDPAR,;
		cCTHCPAR,cCTHPAR,;
		nRateio = Len(aRateio),,nPERCEN)  	
	Endif
Next

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Grava tabela de historico de rateios off-line (CV9) ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CtbHistRat( CTQ->CTQ_RATEIO, mv_par03, mv_par04, cDoc, mv_par01, "CTBA281", "CTQ" )
        
CTQ->(dbGoTo(nRecnoCtq))				/// RESTAURA A POSICAO DO ARQUIVO DE RATEIOS (PROXIMO RATEIO A SER PROCESSADO)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBA281   บAutor  ณMicrosiga           บ Data ณ  12/08/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ctq2Array(cCodCTQ)

Local aRateio := {}
Local cFilCTQ := xFilial("CTQ")

dbSelectArea("CTQ")                                     
If Empty(cCodCTQ)
	cCodCTQ := CTQ->CTQ_RATEIO
Endif

While CTQ->(!Eof()) .And. CTQ->CTQ_FILIAL == cFilCTQ .And. CTQ->CTQ_RATEIO == cCodCTQ

	Aadd(aRateio, {CTQ->CTQ_CTCPAR,CTQ->CTQ_CCCPAR,CTQ->CTQ_ITCPAR,CTQ->CTQ_CLCPAR,CTQ->CTQ_PERCEN,CTQ->(Recno()) })
	
	CTQ->(dbSkip())
EndDo
       
Return(aRateio)
                                                                            
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณProgram   ณCt281GerRatณ Autor ณ Marcos S. Lobo       ณ Data ณ 13.11.02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Grava o lancamento de rateio no CT2                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณCt281GerRat(lFirst, nLinha, cLinha, cDoc, CTF_LOCK, cSeqLan,ณฑฑ
ฑฑณ          ณ            lUltimoLanc)                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ lFirst   = Indica se esta efetuando o 1o Lancto.           ณฑฑ
ฑฑณ          ณ nLinha   = Numero da linha atual que esta sendo gerado     ณฑฑ
ฑฑณ          ณ USADA PARA COMPARACAO COM O NUMERO MAXIMO DE LINHAS P/ DOC ณฑฑ
ฑฑณ          ณ cLinha   = Numero da linha atual utilizada para gravacao   ณฑฑ
ฑฑณ          ณ cDoc     = Numero do Documento utilizado para gravacao     ณฑฑ
ฑฑณ          ณ CTF_LOCK = Lock de semaforo do documento                   ณฑฑ
ฑฑณ          ณ cSeqLan  = Sequencia do lancamento atual                   ณฑฑ
ฑฑณ          ณ bHistCTQ = Historico do lancamento de rateio               ณฑฑ
ฑฑณ          ณ lAtSldBase = Indica se devera gerar saldos basicos (CT7 ..)ณฑฑ
ฑฑณ          ณ aSaldos  = Array com os saldos por moeda                   ณฑฑ
ฑฑณ          ณ cCt1CPar = Conta a debito do rateio						  ณฑฑ
ฑฑณ          ณ cCt1Par = Conta a credito do rateio						  ณฑฑ
ฑฑณ          ณ cCttCPar = Centro de custo a debito do rateio			  ณฑฑ
ฑฑณ          ณ cCttPar = Centro de custo a credito do rateio			  ณฑฑ
ฑฑณ          ณ cCtdCPar = Item Contabil a debito do rateio			  	  ณฑฑ
ฑฑณ          ณ cCtdPar = Item Contabil a credito do rateio			  	  ณฑฑ
ฑฑณ          ณ cCthCPar = Classe Valor a debito do rateio			  	  ณฑฑ
ฑฑณ          ณ cCthPar = Classe de Valor a credito do rateio			  ณฑฑ
ฑฑณ          ณ lUltimoL = Indica se eh a geracao do ultimo lancto rateio  ณฑฑ
ฑฑณ          ณ aPesos   = Array com os pesos para cada moeda              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Ct281GerRat(lFirst, nLinha, cLinha, cDoc, CTF_LOCK, cSeqLan, bHistCTQ,;
					 lAtSldBase, aSaldos, cCt1CPar, cCt1Par, cCttCPar, cCttPar,;
					 cCtdCPar, cCtdPar, cCthCPar, cCthPar, lUltimoL, aPesos,nPERCEN)
					 
Local nX		 := 0
Local nSaldo
Local nValorLanc := 0
Local lCT281Hist := ExistBlock("CT281HIST") 

//Chamar a multlock	
aTravas := {}
IF !Empty(cCT1PAR)
   AADD(aTravas,cCT1PAR)
Endif
IF !Empty(cCT1CPAR)
   AADD(aTravas,cCT1CPAR)
Endif

/// VERIFICA SE O SEMAFORO DE CONTAS PERMITE GRAVAวรO DOS LANวAMENTOS/SALDOS
If CtbCanGrv(aTravas,@lAtSldBase)

	BEGIN TRANSACTION                
  	If lFirst .Or. nLinha > MAX_LINHA
		Do While !ProxDoc(mv_par02,mv_par03,mv_par04,@cDoc,@CTF_LOCK)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Caso o Nง do Doc estourou, incrementa o lote         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cLote := strzero(Val(cLote)+1,6)
			DbSelectArea("SX5")
			MsSeek(xFilial("SX5")+"09"+If(cModulo=="CTB","CON",cModulo))
			RecLock("SX5")
			SX5->X5_DESCRI := Substr(cLote,3,4)
			MsUnlock()
		Enddo
		lFirst := .F.
		cLinha := StrZero( 1, Len(CT2->CT2_LINHA) ) //"001"
		nLinha := 1
	Endif		   	  			
	cSeqLan := Soma1(cSeqLan)
	
	For nX := 1 To Len(aCols)
		If mv_par09 == 2 .and. nX <> 1
			nX := Val(mv_par10)
		Endif
		If aSaldos[nX][3] == 0		/// SE O VALOR ESTIVER ZERADO
			If mv_par09 == 2 			/// SE FOR MOEDA ESPECIFICA
				If mv_par10 == "01"			/// SE FOR MOEDA 01
					Loop						/// NAO GRAVA
				Endif					/// SE FOR OUTRA MOEDA ESPECIFICA DEVE GERAR O REG. NA MOEDA 01 ZERADO
			Else						/// SE FOR PARA TODAS AS MOEDAS
				If nX <> 1					/// REGISTRO DE "OUTRA MOEDA" COM VALOR ZERADO
					Loop						/// NAO GRAVA
				Endif
			Endif
		Endif
		nSaldo := aSaldos[nX][3]
        
		If nSaldo < 0              
			nValorLanc := Round(NoRound((nSaldo*(-1))*(nPERCEN/100), 3), 2)
		Else
			nValorLanc := Round(NoRound(nSaldo*(nPERCEN/100), 3), 2)
		Endif
		
        If aPesos # Nil
			nValorLanc *= aPesos[nX] / aSaldos[nX][3]
		Endif

		// Calcula a diferenca de rateio e ajusta o valor do lancamento
		aCols[nX][Len(aCols[1])] += nValorLanc // Valor Lancamento
		nDif := Abs(nSaldo)-aCols[nX][Len(aCols[nX])]
  		If lUltimoL
  			If nDif < 0
 	  			If ABS(nDif) < nValorLanc							/// SO RETIRA SE A DIFERENCA FOR MENOR QUE O VALOR DO LANC.
	 	  			nValorLanc -= Abs(nDif)                        /// PARA NAO GERAR LANC. COM VLR NEGATIVO
	 	  		Endif											   /// CASO CONTRARIO NAO EFETUA AJUSTE DA DIFERENCA
  			Else
  				nValorLanc += nDif
  			Endif	
 		Endif	                                     
  		aCols[nX][3] := nValorLanc // Valor Lancamento           

		If lCT281Hist		/// P.E. PARA ALTERACAO DO HISTORICO
			cHistCTQ := ExecBlock("CT281HIST",.F.,.F.,{bHistCTQ})
			bHistCTQ := { || cHistCTQ }
		EndIf

		// Saldo origem negativo (saldo devedor), lanca a credito na partida e a debito na conta rateada (contra partida)
		If nSaldo < 0
	  		GravaLanc(	mv_par02,mv_par03,mv_par04,cDoc,cLinha,"3",aCols[nX][1],;
						mv_par06,cCt1CPar, cCt1Par, cCttCPar, cCttPar,;
					 	cCtdCPar, cCtdPar, cCthCPar, cCthPar,;
					 	nValorLanc,Eval(bHistCTQ),mv_par11,cSeqLan,3,lAtSldBase,;
					 	aCols,cEmpAnt,cFilAnt,0,,,,,"CTBA281")
	  	Else
			GravaLanc(	mv_par02,mv_par03,mv_par04,cDoc,cLinha,"3",aCols[nX][1],;
						mv_par06,cCt1Par, cCt1CPar, cCttPar, cCttCPar,;                
					 	cCtdPar, cCtdCPar, cCthPar, cCthCPar, nValorLanc,Eval(bHistCTQ),;
  					 	mv_par11,cSeqLan,3,lAtSldBase,aCols,cEmpAnt,cFilAnt,0,,,,,"CTBA281")
  		Endif

		If mv_par09 == 2 .and. (nX <> 1 .or. mv_par10 == "01")
			Exit
		Endif
	Next   	

  	cLinha 	:= Soma1(cLinha)
  	nLinha ++
	cSeqLan := CT2->CT2_SEQLAN // Sequencia dp lancamento
	END TRANSACTION
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCT280CRTOKบAutor  ณRenato F. Campos    บ Data ณ  08/18/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
FUNCTION CT281CRTOK()
Local aSaveArea	:= GetArea()
Local lRet 		:= .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Antes de iniciar o processamento, verifico os parametros ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Pergunte( "CTB281", .F. )

IF lRet .And. Empty(mv_par01) // Data de referencia Inicial nao preenchida.
	lRet := .F.
	Help(" ",1,"NOCTBDTLP")
	ProcLogAtu("ERRO","NOCTBDTLP",Ap5GetHelp("NOCTBDTLP"))
ENDIF

IF lRet .And. Empty(mv_par02) // Data de referencia Final nao preenchida.
	lRet := .F.
	Help(" ",1,"NOCTBDTLP")
	ProcLogAtu("ERRO","NOCTBDTLP",Ap5GetHelp("NOCTBDTLP"))
ENDIF

//Verificar se o calendario da data solicitada esta encerrado
IF lRet .And. ! CtbValiDt(1,mv_par01,,mv_par11)
	lRet := .F.
	ProcLogAtu("ERRO","CTBVALIDT","CTBVALIDT")
EndIf

//Verificar se o calendario da data solicitada esta encerrado
IF lRet .And. ! CtbValiDt(1,mv_par02,,mv_par11)
	lRet := .F.
	ProcLogAtu("ERRO","CTBVALIDT","CTBVALIDT")
EndIf

IF lRet .And. Empty(mv_par03)	// Lote nao preenchido
	lRet := .F.
	Help(" ",1,"NOCT280LOT")
	ProcLogAtu("ERRO","NOCT280LOT",Ap5GetHelp("NOCT280LOT"))
ENDIF

IF lRet .And. Empty(mv_par04) // Sub Lote nao preenchido
	lRet := .F.
	Help(" ",1,"NOCTSUBLOT")
	ProcLogAtu("ERRO","NOCTSUBLOT",Ap5GetHelp("NOCTSUBLOT"))
ENDIF

IF lRet .And. Empty(mv_par05)	// Documento nao preenchido.
	lRet := .F.
	Help(" ",1,"NOCT280DOC")
	ProcLogAtu("ERRO","NOCT280DOC",Ap5GetHelp("NOCT280DOC"))
ENDIF

IF lRet .And. Empty(mv_par06) // Historico Padrao nao preenchido
	lRet := .F.
	Help(" ",1,"CTHPVAZIO")
	ProcLogAtu("ERRO","CTHPVAZIO",Ap5GetHelp("CTHPVAZIO"))
ENDIF

If lRet 
	//Historico Padrao nao existe no cadastro.
	dbSelectArea("CT8")
	dbSetOrder(1)

	IF ! dbSeek( xFilial( "CT8" ) + mv_par06 )
		lRet := .F.
		Help(" ",1,"CT280NOHP")
		ProcLogAtu("ERRO","CT280NOHP",Ap5GetHelp("CT280NOHP"))
	Endif
Endif

IF lRet .And. Empty(mv_par07) .And. Empty(mv_par08)// Rateio inicial e final nao preenchidos.
	lRet := .F.
	Help(" ",1,"NOCT280RT")
	ProcLogAtu("ERRO","NOCT280RT",Ap5GetHelp("NOCT280RT"))
ENDIF

IF lRet .And. mv_par09 == 2 .And. Empty(mv_par10) // Moeda especifica nao preenchida
	lRet := .F.
	Help(" ",1,"NOCTMOEDA")
	ProcLogAtu("ERRO","NOCTMOEDA",Ap5GetHelp("NOCTMOEDA"))
ENDIF

IF lRet .And. Empty(mv_par11) // Tipo de saldo nao preenchido
	lRet := .F.
	Help(" ",1,"NO280TPSLD")
	ProcLogAtu("ERRO","NO280TPSLD",Ap5GetHelp("NO280TPSLD"))
ENDIF

// Efetua a valida็ใo do rateio
IF lRet .And. ! CT280RTOK( mv_par07 , mv_par08 )
	lRet := .F.
Endif

IF lRet .And. ExistBlock( "CT281MVOK" )
	lRet := ExecBlock( "CT281MVOK", .F., .F. )
Endif

RestArea(aSaveArea)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBA281   บAutor  ณMarcos S. Lobo      บ Data ณ  12/10/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria perguntas adicionais no SX1                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AJ281Pergs(cGRPSX1)

Local aPergs := {} /// ZERA O ARRAY PARA ADICIONAR AS NOVAS PERGUNTAS CTB281

aAdd(aPergs,{	"Data Inicial          ?","จFecha inicio         ?","Initial Date         ?","mv_ch1","D",8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTB28101."})
aAdd(aPergs,{	"Data Final            ?","จFecha fim            ?","Final Date           ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTB28102."})
aAdd(aPergs,{	"Numero do Lote        ?","จNumero de Lote       ?","Lot Number           ?","mv_ch3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTB28103."})
aAdd(aPergs,{	"Numero do Sub-Lote    ?","จNumero de Sub-Lote   ?","SubLot Number        ?","mv_ch4","C",3,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SB","","S",".CTB28104."})	
aAdd(aPergs,{	"Numero do Documento   ?","จNumero de Documento  ?","Document Number      ?","mv_ch5","C",6,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTB28105."})	
aAdd(aPergs,{	"Cod.Historico Padrao  ?","จCod.Hist.Estandar    ?","Standard Hist.Code   ?","mv_ch6","C",3,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","CT8","","S",".CTB28106."})	
aAdd(aPergs,{	"Rateio Inicial        ?","จProrateio Inicial    ?","Initial Apportionment?","mv_ch7","C",6,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","CTQ","","S",".CTB28107."})	
aAdd(aPergs,{	"Rateio Final          ?","จProrateio Final      ?","Final Apportionment  ?","mv_ch8","C",6,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","CTQ","","S",".CTB28108."})	
Aadd(aPergs,{	"Moedas                ?","จMonedas              ?","Currencies			  ?","mv_ch9","N",1,0,0,"C","","mv_par09","Todas","Todas","All","","","Especํfica","Especํfica","Specific","","","","","","","","","","","","","","","","","","","S",".CTB28109."})
aAdd(aPergs,{	"Moeda Base            ?","จMoneda base          ?","Currency base        ?","mv_chA","C",2,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","CTO","","S",".CTB28110."})
aAdd(aPergs,{	"Tipo de Saldo         ?","จTipo de Saldo        ?","Balance Type         ?","mv_chB","C",1,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","SLD","","S",".CTB28111."})			   
Aadd(aPergs,{   "Conta Origem Inicial:"  ,"จCuenta Origem Inicial?","Orig.Account Initial:"	,"mv_chC","C",20,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","CT1","003","S"})
Aadd(aPergs,{   "Conta Origem Final:"    ,"จCuenta Origem Final?"  ,"Orig.Account Final ?"	,"mv_chD","C",20,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","CT1","003","S"})
Aadd(aPergs,{   "C.Custo Origem Inicial:","จC.Costo Orig. Inicial?","Orig.C.Center Initial:","mv_chE","C",9,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","CTT","004","S"})
Aadd(aPergs,{   "C.Custo Origem Final:"	 ,"จC.Costo Orig. Final?"  ,"Orig.C.Center Final:" 	,"mv_chF","C",9,0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","CTT","004","S"})
Aadd(aPergs,{   "It.Contab.Orig.Inicial:","จIt.Contab.Orig.Inicial?","Orig.Acc.It. Initial:","mv_chG","C",9,0,0,"G","","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","CTD","005","S"})
Aadd(aPergs,{   "It.Contab.Orig. Final:" ,"จIt.Contab.Orig.Final?" ,"Orig. Acc.It. Final:" 	,"mv_chH","C",9,0,0,"G","","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","CTD","005","S"})
Aadd(aPergs,{   "Cl. Valor Orig.Inicial:","จCl.Valor Orig.Inicial?","Orig. V.Class Initial:","mv_chI","C",9,0,0,"G","","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","","CTH","006","S"})
Aadd(aPergs,{   "Cl. Valor Orig. Final:" ,"จCl.Valor Orig.Final?"  ,"Orig. V.Class Final:" 	,"mv_chJ","C",9,0,0,"G","","mv_par19","","","","","","","","","","","","","","","","","","","","","","","","","CTH","006","S"})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,STR0014)//"Informe 1 para SIM e 2 para NรO se"
Aadd(aHelpPor,STR0015)//"deseja executar Reprocessamento de saldos"
Aadd(aHelpPor,STR0016)//"Antes do processamento, Entre os rateios e "
Aadd(aHelpPor,STR0017)//"ao Final dos Rateios."
Aadd(aHelpPor,STR0018)//"Ex. 211 nใo ira executar reproc."
Aadd(aHelpPor,STR0019)//"no inํcio."

Aadd(aHelpEng,STR0014)//"Informe 1 para SIM e 2 para NรO se"
Aadd(aHelpEng,STR0015)//"deseja executar Reprocessamento de saldos"
Aadd(aHelpEng,STR0016)//"Antes do processamento, Entre os rateios e "
Aadd(aHelpEng,STR0017)//"ao Final dos Rateios."
Aadd(aHelpEng,STR0018)//"Ex. 211 nใo ira executar reproc."
Aadd(aHelpEng,STR0019)//"no inํcio."

Aadd(aHelpSpa,STR0014)//"Informe 1 para SIM e 2 para NรO se"
Aadd(aHelpSpa,STR0015)//"deseja executar Reprocessamento de saldos"
Aadd(aHelpSpa,STR0016)//"Antes do processamento, Entre os rateios e "
Aadd(aHelpSpa,STR0017)//"ao Final dos Rateios."
Aadd(aHelpSpa,STR0018)//"Ex. 211 nใo ira executar reproc."
Aadd(aHelpSpa,STR0019)//"no inํcio."
///"Reproc. Antes|Entre|Final?"		
Aadd(aPergs,{  STR0020 ,STR0020,STR0020 	,"mv_chK","C",03,0,0,"G","","mv_par20","","","","111","","","","","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})
AjustaSX1(cGRPSX1, aPergs)

dbSelectArea( "SX1" )
dbSetOrder(1)

cGRPSX1 := PadR(cGRPSX1 , Len(X1_GRUPO) , " " )
If  MsSeek( cGRPSX1 + "05" )
	RecLock("SX1",.F.)
	If SX1->X1_GSC == "G"
		SX1->X1_GSC = "S"
	Endif
	If SX1->X1_TAMANHO<10
		SX1->X1_TAMANHO = 10
	Endif
	If UPPER(SX1->X1_CNT01) !="AUTOMATICO"
		SX1->X1_CNT01 = "AUTOMATICO"
	Endif
	MsUnlock()
Endif
Return
