#INCLUDE "SM1M280.CH"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SM1M280  ³ Autor ³ Bianca Massarotto     ³ Data ³ 01/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorno do arquivo CNAB Cobranca                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM1M280()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM1M280()
Private cFiltro   := ""
Private cSetFilter:= SE1->(DBFILTER())
Private aRotina	:= {	{ STR0001, "AxPesqui"   , 1} ,; //"Pesquisar"
						{ STR0002, "AxVisual"   , 2} ,; //"Visualiza"
		  				{ STR0003, "M240Sis"    , 3} ,; //"Gerar Arquivo"
                  		{ STR0004, "M280Ret"    , 4} ,; //"Recebe Arquivo"
                  		{ STR0021, "M240IB"	   , 6} ,; //"IB Santander"
                  		{ STR0011, "M280Legend" , 5}  } //"Legenda"
Private cCadastro	:= STR0005  //"Retorno Arq. CNAB-Pagar"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra o arquivo                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "SE1" )

cFiltro := 'E1_SALDO > 0 .and. E1_NUMBOR != "'+space(Len(E1_NUMBOR))+'" .and. E1_STATUS != "1" .And. SE1->E1_FILIAL == "'+xFilial("SE1")+'"'

Set Filter To &cFiltro
/*
cChave  := IndexKey()
cIndex  := CriaTrab( Nil,.F. )
IndRegua( "SE1",cIndex,cChave,,cFiltro,STR0008 ) //"Selecionando Registros..."
*/

dbSetOrder( 1 )
dbGoTop()

mBrowse( "SE1",STR0005,aRotina,,,,,M280Legend() )

dbSelectArea( "SE1" )
Set Filter To

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M280Ret  ³ Autor ³ Bianca Massarotto     ³ Data ³ 01/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Comunica‡„o Banc ria - Retorno Cobranca                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M280Ret()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M280Ret(cAlias)
Local nOpca		:= 0
Local aSays		:={}
Local aButtons	:={}

nOpca := 0

AADD( aSays, STR0006 ) //"   Esta opção processa o Arquivo de retorno de Comunicação Bancária SisPag"
AADD( aSays, STR0007 )  //"Deverão ser verificados os parâmetros para correto processamento"

AADD(aButtons, { 1,.T.,{|o| nOpca:= 1,o:oWnd:End()}} )
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
AADD(aButtons, { 5,.T.,{|| SM1M280PAR() } } )
FormBatch( STR0005, aSays, aButtons )  //"Retorno Arq. CNAB-Pagar"

IF nOpca == 1
	Processa({|lEnd| M280Processa()})
EndIF
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M280Proces³ Autor ³ Bianca Massarotto     ³ Data ³ 01/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Comunica‡„o Banc ria - Retorno Cobranca                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M280Processa()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M280Processa()

Local cArqEnt	:= ""
Local cArqConf	:= ""
Local cBanco	:= ""
Local cAgencia	:= ""
Local cConta	:= ""
Local cSubCta	:= ""
Local cRegistro	:= ""
Local cSegmento	:= ""
Local cNumTit	:= ""
Local cValPag	:= ""
Local cData		:= ""
Local cUltSeg	:= ""
Local dBaixa	:= dDataBase
Local nHdlConf	:= 0
Local nTamArq	:= 0
Local nBytes	:= 0
Local nHdlBco	:= 0
Local nLidos	:= 0
Local nJuros	:= 0
Local nMulta	:= 0
Local nDescont	:= 0
Local nTamTit	:= 18
Local nRecTit	:= 0
Local nMoeda	:= Max(Val(SE1->E1_MOEDA),1)
Local nDecs1    := 2 
Local nDecsBco  := 2
Local nValPag	:= 0
Local nX		:= 0
Local nI		:= 0
Local aHeadA	:= {}
Local aHead1	:= {}
Local aDet		:= {}
Local aTrai1	:= {}
Local aTraiA	:= {}
Local cDirCNAB	:= ""

Private	aBaixa		:= {}
Private cRetorno	:= ""
Private cTpMov		:= ""
Private	cCdIns		:= ""
Private lBaixa		:= .F.

cDirCNAB += GetEnvServer() + "\RETORNO\"
cArqEnt := cGetFile("*.Ret|*.Ret",OemToAnsi("Abrir Arquivo..."),,"SERVIDOR\cnab\Receber\Retorno\",.T.,GETF_NOCHANGEDIR,.T.)         

cBanco  := mv_par02
cAgencia:= mv_par03
cConta  := mv_par04
cSubCta := mv_par05

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no Banco indicado                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//SA6->( dbSeek(xFilial("SA6")+cBanco+cAgencia+cConta) )
SEG->( dbSeek(cBanco+cAgencia+cConta+cSubCta) )
If !SA6->( found() )
	MsgAlert( STR0012 )
	Return .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre arquivo de configura‡„o ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqConf := cGetFile("*.2RR|*.2RR",OemToAnsi("Abrir Arquivo..."),,"SERVIDOR\cnab\cfg\",.T.,GETF_NOCHANGEDIR,.T.)         

IF !FILE(cArqConf)
	MsgAlert( STR0013 )
	Return .F.
Else
	nHdlConf := FOPEN(cArqConf,0)
EndIF

nTamArq := FSEEK(nHdlConf,0,2)
FSEEK(nHdlConf,0,0)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preenche os arrays de acordo com a Identificador             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While nBytes < nTamArq

	xBuffer := Space(85)
	FREAD(nHdlConf,@xBuffer,85)

	IF SubStr(xBuffer,1,1) == "A"
		AADD(aHeadA,{  SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60 ) } )

	ElseIf SubStr(xBuffer,1,1) == "B"
		AADD(aHead1,{  SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60 ) } )

	Elseif SubStr(xBuffer,1,1) == "G"
		AADD(aDet,{   SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60) } )
			
	Elseif SubStr(xBuffer,1,1) == "H"
		AADD(aDet,{   SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60) } )
			
	Elseif SubStr(xBuffer,1,1) == "D"
		AADD(aTrai1,{  SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60) } )

	Elseif SubStr(xBuffer,1,1) == "F"
		AADD(aTraiA,{  SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60) } )

	EndIF

	nBytes += 85

EndDO

IF Len(aHeadA) == 0  .And. Len(aHead1) == 0 ;
		.And. Len(aTrai1) == 0 .And. Len(aTraiA) == 0 ;
		.And. Len(aDet)  == 0
	MsgAlert( STR0014 )
	Return
ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ fecha arquivo de configura‡„o ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fclose(nHdlConf)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre arquivo enviado pelo banco ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !FILE(cArqEnt)
	Help(2,STR0031,STR0013,STR0032+ cDirCNAB)//"Arquivo de Retorno de Cobrança"###"Arquivo nao encontrado."###"O arquivo de Retorno de Cobrança deverá estar no caminho "
	Return .F.
Else
	nHdlBco := FOPEN(cArqEnt,0)
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Lˆ arquivo enviado pelo banco ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLidos := 0
FSEEK(nHdlBco,0,0)
nTamArq := FSEEK(nHdlBco,0,2)
FSEEK(nHdlBco,0,0)

ProcRegua(nTamArq/242,24,06)
While nLidos <= nTamArq

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Lˆ linha do arquivo retorno ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	xBuffer := Space(242)
	FREAD(nHdlBco,@xBuffer,242)
	nLidos += 242

	IncProc(24,6)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registro:ÚÄ0 - Header de Arquivo     ³
	//³          ³ÚÄÄ1 - Header de Lote      ³
	//³          ³³    3 - Detalhes Variados ³
	//³          ³ÀÄÄ5 - Trailler de Lote    ³
	//³          ÀÄ9 - Trailler de Arquivo   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cRegistro := Subst( xBuffer , Val(aHeadA[3,2]) , 1+Val(aHeadA[3,3])-Val(aHeadA[3,2]))
	IF cRegistro == "0"
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Final do lote e arquivo - Sai da leitura ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF cRegistro $ "9"
		Exit
	Endif
	IF cRegistro # "3"
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Segmentos opcionais : B                               ³
	//³ Obs: Segmentos A e J possuem informa‡”es sobre o      ³
	//³ retorno.                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSegmento:= Subst( xBuffer , Val(aDet[5,2]) , 1+Val(aDet[5,3])-Val(aDet[5,2]) )
	nJuros 	:= 0
	nMulta	:= 0
	nDescont	:= 0
	If cSegmento == "T"
		cUltSeg := cSegmento
		cMovT   := Subst( xBuffer, Val(aDet[07,2]) 		  , 1+Val(aDet[07,3] )-Val(aDet[07,2]))
		cRetT   := Subst( xBuffer, Val(aDet[28,2]) 		  , 1+Val(aDet[28,3] )-Val(aDet[28,2]))
		cNumTit := Subst( xBuffer, Val(aDet[21,2])       , 1+Val(aDet[21,3] )-Val(aDet[21,2]))
		cBcoReb := Subst( xBuffer, Val(aDet[18,2])       , 1+Val(aDet[18,3] )-Val(aDet[18,2]))
		cAgeReb := Subst( xBuffer, Val(aDet[19,2])       , 1+Val(aDet[19,3] )-Val(aDet[19,2]))
		cDVAReb := Subst( xBuffer, Val(aDet[20,2])       , 1+Val(aDet[20,3] )-Val(aDet[20,2]))
		cAgeReb := Alltrim(cAgeReb) + Alltrim(cDVAReb)
		cCtaReb := Alltrim(Subst( xBuffer, Val(aDet[26,2]) , 1+Val(aDet[26,3] )-Val(aDet[26,2])))
	ElseIf cSegmento == "U"
		cUltSeg 	:= cSegmento
		cMovU   	:= Subst( xBuffer, Val(aDet[07,2]) 		  , 1+Val(aDet[07,3] )-Val(aDet[07,2]))
		cRetU   	:= Subst( xBuffer, Val(aDet[21,2])       , 1+Val(aDet[21,3] )-Val(aDet[21,2]))
		cValPag 	:= Subst( xBuffer, Val(aDet[13,2])       , 1+Val(aDet[13,3] )-Val(aDet[13,2]))
		nValPag 	:= Val(cValPag)/100
		cMulta  	:= Subst( xBuffer, Val(aDet[08,2])       , 1+Val(aDet[08,3] )-Val(aDet[08,2]))
		nMulta  	:= Val(cMulta)/100
		cDescont	:= Subst( xBuffer, Val(aDet[09,2])       , 1+Val(aDet[09,3] )-Val(aDet[09,2]))
		nDescont	:= Val(cDescont)/100
		cData      	:= Substr( xBuffer,Val(aDet[17,2])       , 1+Val(aDet[17,3] )-Val(aDet[17,2]))
		cData		:= Left(cData,2)+"/"+SubStr(cData,3,2)+"/"+Right(cData,2)
		dBaixa		:= CtoD(cData)
	Else
		Loop
	Endif
	
	If cUltSeg == "U"
		aAdd( aBaixa , { cMovT , cRetT , cMovU , cRetU , cNumTit , cBcoReb , cAgeReb , cCtaReb , nValPag , nMulta , nDescont , dBaixa } )
	EndIf
End
	
Begin Transaction	
For nI := 1 to Len(aBaixa)	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe o titulo no SE1. Caso este titulo n„o seja  ³
	//³ localizado, passa-se/ para a proxima linha do arquivo retorno. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE1")
	nRecTit := Recno()
	dbSetOrder(1)
	dbGoTop()
	If !dbSeek(xFilial("SE1")+Pad(aBaixa[nI][5],nTamTit))
		MsgAlert( STR0015 + aBaixa[nI][5] + STR0016 )//"Titulo "###"invalido."
		dbGoTo(nRecTit)
		Loop
	Endif  

	If SE1->E1_SALDO = 0 
		dbGoTo(nRecTit)
		Loop
	EndIf

	If !MI280Rejei(nI) .And. lBaixa
		RecLock("SE5",.T.)
			SE5->E5_FILIAL 	:= xFilial("SE5")
			SE5->E5_RECPAG	:= "R"
			SE5->E5_DATA	:= aBaixa[nI][12]
			SE5->E5_CODCAT 	:= SE1->E1_CODCAT
			SE5->E5_HISTORI	:= SE1->E1_DESCRI
			SE5->E5_VALPAG	:= Round(xMoeda(aBaixa[nI][9],nMoeda,1,aBaixa[nI][12],nDecs1+1),nDecs1)
			SE5->E5_BANCO	:= aBaixa[nI][6]
			SE5->E5_AGENCIA	:= aBaixa[nI][7]
			SE5->E5_CONTA	:= aBaixa[nI][8]
			SE5->E5_PESSOA	:= SE1->E1_PESSOA
			SE5->E5_JUROS	:= Round(xMoeda(nJuros,nMoeda,1,dBaixa,nDecs1+1),nDecs1)
			SE5->E5_MULTA	:= aBaixa[nI][10]
			SE5->E5_DESC	:= Round(xMoeda(nDescont,nMoeda,1,dBaixa,nDecs1+1),nDecs1)
			SE5->E5_DTDIGIT	:= dDatabase
			SE5->E5_MOVBCO	:= "1"
			SE5->E5_ARQCNAB	:= SE1->E1_IDCNAB
			SE5->E5_SERIE	:= SE1->E1_SERIE
			SE5->E5_NUM		:= SE1->E1_NUM
			SE5->E5_PARCELA	:= SE1->E1_PARCELA
			SE5->E5_TIPO	:= SE1->E1_TIPO
			SE5->E5_FILORIG := SE1->E1_FILORIG
			SE5->E5_DTCRED	:= aBaixa[nI][12]

			If cPaisLoc != "BRA"
				SE5->E5_VALBCO	:= Round(xMoeda(aBaixa[nI][9],nMoeda,Val(cMoedaBco),aBaixa[nI][12],nDecsBco+1),nDecsBco)
			EndIf
		MsUnlock()			

		dbSelectArea ("SF2")
		SF2->(dbSetOrder (1))
		SF2->(dbGotop())
		If SF2->(dbSeek(xFilial("SF2")+SE1->E1_NUM)) .AND. !Empty(SF2->F2_VEND1)
			RecLock("SE3",.T.)
				SE3->E3_FILIAL	:= xFilial("SE3")
				SE3->E3_PESSOA	:= SF2->F2_VEND1
				SE3->E3_PORC	:= SF2->F2_COMIS1
				SE3->E3_NUM 	:= SE1->E1_NUM
				SE3->E3_PARCELA := SE1->E1_PARCELA
				SE3->E3_SERIE   := SE1->E1_SERIE
				SE3->E3_DTCOMIS := SE5->E5_DATA
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se gera a comissão a partir do Valor Pago no Lançamento Financeiro ou somente do Valor das Mercadorias ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (GetMv("MV_GERCOM") == "1")
					SE3->E3_BASE 	:= SE5->E5_VALPAG
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Calcula a proporcionalidade no caso da baixa seja parcial, para comissão sob o Valor das Mercadorias ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
					SE3->E3_BASE 	:= Round(SE1->E1_VALMERC*(SE5->E5_VALPAG/SE1->E1_VALOR),2)				
				EndIf					
				SE3->E3_COMISS  := SE3->E3_PORC*SE3->E3_BASE/100
				SE3->E3_FILORIG := SE1->E1_FILORIG
			MsUnlock()
			SF2->(dbSkip())
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza a Baixa do Titulo                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nSaldo:= SE1->E1_SALDO - aBaixa[nI][9]
		RecLock( "SE1" , .F. )
			Replace 	E1_SALDO   	With nSaldo,;
						E1_OCORREN	With Alltrim(aBaixa[nI][2])+Alltrim(aBaixa[nI][4]) ,;
						E1_STATUS  	With IIf( E1_SALDO <= 0 , "1" , "" )
		MsUnlock()
	             
		If cPaisLoc == "BRA"		    		    
			SmAtuSalBco(aBaixa[nI][6], aBaixa[nI][7], aBaixa[nI][8], aBaixa[nI][12], aBaixa[nI][9]  , "+")
		Else 
			SmAtuSalBco(aBaixa[nI][6], aBaixa[nI][7], aBaixa[nI][8], aBaixa[nI][12], SE5->E5_VALPAG, "+")
		EndIf
		
	Else
		
		RecLock( "SE1" , .F. )
//			Replace 	E1_OCORREN	With Alltrim(aBaixa[nI][1])+Alltrim(aBaixa[nI][4])       //Troca feita em 11/12/2007 - Raphael Zampieri
			Replace 	E1_OCORREN	With Alltrim(aBaixa[nI][3])+Alltrim(aBaixa[nI][4])
		MsUnlock()
		
	EndIf
	
	nX := 1
	While nX <= 10
		cMotiv1	:= aBaixa[nI][1]
		cOcorr1 	:= SubStr( Alltrim(aBaixa[nI][2]) , nX , 2 )
//		If cOcorr1 $ "00|90"
//			Exit
//		Else
			cDescr1	:= IIf( Alltrim(cOcorr1) == "" , "" , Posicione( "SEI",1,"2"+cMotiv1+cOcorr1 ,"EI_DESCRI"))
			cMotiv2	:= aBaixa[nI][3]
			cOcorr2 	:= SubStr( Alltrim(aBaixa[nI][4]) , nX , 2 )
			cDescr2	:= IIf( Alltrim(cOcorr2) == "" , "" , Posicione( "SEI",1,"2"+cMotiv2+cOcorr2 ,"EI_DESCRI"))
			cItem		:= GetSx8Num( "SEQ" , "EQ_ITEM" )
			
			If __lSx8              
				ConfirmSx8()
			Else
				RollBackSx8()
			EndIf                                                                             
		
			RecLock( "SEQ" , .T. )
					SEQ->EQ_FILIAL		:= xFilial("SEQ")
					SEQ->EQ_NUM			:= SE1->E1_NUM
					SEQ->EQ_PARCELA	:= SE1->E1_PARCELA
					SEQ->EQ_TIPO		:= SE1->E1_TIPO
					SEQ->EQ_PESSOA		:= SE1->E1_PESSOA
					SEQ->EQ_NOME		:= SE1->E1_NOME
					SEQ->EQ_SERIE		:= SE1->E1_SERIE
					SEQ->EQ_ITEM		:= cItem
					SEQ->EQ_VENCTO		:= SE1->E1_VENCREA
					SEQ->EQ_VALOR 		:= SE1->E1_SALDO
					SEQ->EQ_FILORIG		:= SE1->E1_FILORIG
					SEQ->EQ_MOTIV1		:= cMotiv1
					SEQ->EQ_DESCM1		:= Posicione( "SEH" , 1 , "2" + cMotiv1 , "EH_DESCRI" )
					SEQ->EQ_OCORR1		:= cOcorr1
					SEQ->EQ_DESCO1		:= cDescr1
					SEQ->EQ_MOTIV2		:= cMotiv2
					SEQ->EQ_DESCM2		:= Posicione( "SEH" , 1 , "2" + cMotiv2 , "EH_DESCRI" )
					SEQ->EQ_OCORR2		:= cOcorr2
					SEQ->EQ_DESCO2		:= cDescr2
					SEQ->EQ_DTDIGIT		:= dDataBase()
			MsUnlock()
		//EndIf			
		If cOcorr1 $ "00|90"
			Exit
		EndIf		
		nX += 2
	End
Next nI
End Transaction

FCLOSE(nHdlBco)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MI280Rejei³ Autor ³ Bianca Massarotto     ³ Data ³ 01/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Trata titulo rejeitado.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MI280Rejei                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MI280Rejei(nI)
Local 	lRet 		:= .T.

//Titulo Liquidado / Baixado
If aBaixa[nI][3] $ "17|25"
	lRet := .F.
	lBaixa := .T.
//Titulo em Aberto / Pendente
ElseIf aBaixa[nI][1] $ "02|11|23"
	lRet := .F.
	lBaixa := .F.
//Titulo Rejeitado
Else
	lBaixa := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M280Legend³ Autor ³ Bianca Massarotto     ³ Data ³ 01/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M280Legend( cAlias, nReg )
Local aLegenda := {	{ "BR_VERDE"		, STR0010 },;//"Arquivo nao Enviado"
							{ "BR_VERMELHO"	, STR0009 } }//"Arquivo Enviado"
Local uRetorno := .T.

If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
	Aadd( uRetorno, { { || AllTrim(SE1->E1_IDCNAB) == "" }	, aLegenda[1][1] } )
	Aadd( uRetorno, { { || AllTrim(SE1->E1_IDCNAB) != "" }	, aLegenda[2][1] } )
Else
	BrwLegenda( STR0005 , STR0011 , aLegenda )//"Retorno Arq. CNAB-Pagar" # "Legenda"
Endif

Return uRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM1M280PARºAutor  ³Fluvio              º Data ³  04/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M280PAR()

Local cArq		:= SPACE(100)
Local cBco		:= CriaVar('SA6','A6_BANCO') 
Local cAgencia	:= CriaVar('SA6','A6_AGENCIA')
Local cConta	:= CriaVar('SA6','A6_CONTA')
Local oDlg
Local oCombo
Local nOpc       := 0
Local inx        := 0

Private oMainWnd := GetMainWnd()

DEFINE MSDIALOG oDlg FROM 140,60 TO 390,450 TITLE STR0023 Of oMainWnd PIXEL //"Tratar Retorno Cobrança"
   DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD

   @ 10, 8 TO 96,190 Label '' Of oDlg PIXEL
   @ 20,17 SAY STR0024 Of oDlg PIXEL  //"Arquivo" 
   @ 20,44 MSGET cArq Picture '@' Of oDlg PIXEL SIZE 106,9
   @ 20,151 BUTTON STR0025 SIZE 30 ,11   FONT oDlg:oFont ACTION (cArq:=cGetFile(STR0006,STR0007,,,.F.))  OF oDlg PIXEL  //'&Procurar'######
   @ 39,17 SAY STR0026 Of oDlg PIXEL //"Banco"
   //@ 39,44 MSGET cBco F3 'SA6' VALID ExistCpo('SA6',cBco+cAgencia+cConta) SIZE 20,9 PIXEL of oDlg HASBUTTON
   @ 39,44 MSGET oBco VAR cBco VALID ExistCpo('SA6',cBco+cAgencia+cConta) SIZE 20,9 PIXEL of oDlg
   // --------------------------------------------------------------
   // Cria a consulta padrão para o objeto
   // --------------------------------------------------------------
   FstLookUp("SAL", cBco, oBco)
      
   @ 59,17 SAY STR0027 Of oDlg PIXEL //"Agencia"
   @ 59,44 MSGET cAgencia SIZE 30,9 VALID Vazio(cAgencia).Or.ExistCpo('SA6',cBco+cAgencia+cConta) PIXEL of oDlg
   @ 79,17 SAY STR0028 Of oDlg PIXEL //"Conta"
   @ 79,44 MSGET cConta SIZE 30,9 VALID Vazio(cConta).Or.ExistCpo('SA6',cBco+cAgencia+cConta) PIXEL of oDlg

   @105,153 BUTTON STR0029 SIZE 35 ,13   FONT oDlg:oFont ACTION (nOpc := 1, oDlg:End())  OF oDlg PIXEL  //"Ok"
   @105,115 BUTTON STR0030 SIZE 35 ,13   FONT oDlg:oFont ACTION (oDlg:End())  OF oDlg PIXEL  //"Cancela"
	
ACTIVATE MSDIALOG oDlg CENTERED

If nOpc == 1

   //Tira o path do arquivo, deixando somente o nome do arquivo
	For inx:= 1 TO LEN(Alltrim(cArq))
		IF SubStr(cArq,inx,1) == "\"
			cArq := Alltrim(SubStr(cArq,inx+1,Len(cArq)))
			inx := 0
		EndIf
	Next inx

	Mv_Par01 := cArq
	Mv_Par02 := cBco
	Mv_Par03 := cAgencia
	Mv_Par04 := cConta
EndIf

Return

///////////////////////////////////////////