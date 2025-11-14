#INCLUDE "SM1M250.CH"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SM1M250  ³ Autor ³ Bianca Massarotto     ³ Data ³ 01/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorno do arquivo CNAB Pagamentos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM1M250()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM1M250()
Private cFiltro   := ""
Private cSetFilter:= SE2->(DBFILTER())
Private aRotina	:= {	{ STR0001, "AxPesqui"  , 1} ,; //"Pesquisar"
						{ STR0002, "AxVisual"  , 2} ,; //"Visualiza"
		  				{ STR0003, "M240Sis"   , 3} ,; //"Gerar Arquivo"
                  		{ STR0004, "M250Ret"   , 4} ,; //"Recebe Arquivo"
                  		{ STR0021 ,"M240IB"	   , 6},;  //"IB Santander"
                  		{ STR0011, "M250Legend", 5}}   //"Legenda"
                  		
Private cCadastro	:= STR0005  //"Retorno Arq. CNAB-Pagar"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra o arquivo                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea( "SE2" )

cFiltro := 'E2_SALDO > 0 .and. E2_NUMBOR != "'+space(Len(E2_NUMBOR))+'" .and. E2_STATUS != "1" .And. SE2->E2_FILIAL == "'+xFilial("SE2")+'"'

Set Filter To &cFiltro

dbSetOrder( 1 )
dbGoTop()

mBrowse( "SE2",STR0005,aRotina,,,,,M250Legend() )

dbSelectArea( "SE2" )
Set Filter To

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M250Ret  ³ Autor ³ Bianca Massarotto     ³ Data ³ 01/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Comunica‡„o Banc ria - Retorno Pagamentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M250Ret()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M250Ret(cAlias)
Local nOpca		:= 0
Local aSays		:={}
Local aButtons	:={}

nOpca := 0

AADD( aSays, STR0006 ) //"   Esta opção processa o Arquivo de retorno de Comunicação Bancária SisPag"
AADD( aSays, STR0007 )  //"Deverão ser verificados os parâmetros para correto processamento"

AADD(aButtons, { 1,.T.,{|o| nOpca:= 1,o:oWnd:End()}} )
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
AADD(aButtons, { 5,.T.,{|| SM1M250PAR() } } )
FormBatch( STR0005, aSays, aButtons )  //"Retorno Arq. CNAB-Pagar"

IF nOpca == 1
	Processa({|lEnd| M250Processa()})
EndIF
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M250Proces³ Autor ³ Bianca Massarotto     ³ Data ³ 01/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Comunica‡„o Banc ria - Retorno Pagamento                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M250Processa()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M250Processa()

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
Local cValJur	:= ""
Local cValDes	:= ""
Local cRet		:= ""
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
Local nMoeda	:= Max(Val(SE2->E2_MOEDA),1)
Local nDecs1    := 2 
Local nDecsBco  := 2
Local nValPag	:= 0
Local nX		:= 0
Local aDet		:= {}
Local aHeadA	:= {}
Local aHead1	:= {}
Local aTrai1	:= {}
Local aHead2	:= {}
Local aTrai2	:= {}
Local aHead3	:= {}
Local aTrai3	:= {}
Local aHead4	:= {}
Local aTrai4	:= {}
Local aTraiA	:= {}
Local cDirCNAB	:= ""

Private	aRel	:= {}
Private cRetorno:= ""
Private cTpMov	:= ""
Private	cCdIns	:= ""
Private lBaixa	:= .F.

cArqEnt := cArqEnt := cGetFile("*.Ret|*.Ret",OemToAnsi("Abrir Arquivo..."),,"SERVIDOR\cnab\Pagar\Retorno\",.T.,GETF_NOCHANGEDIR,.T.)         

cBanco  := mv_par02
cAgencia:= mv_par03
cConta  := mv_par04
cSubCta := mv_par05


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no Banco indicado                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//SA6->( dbSeek(xFilial("SA6")+cBanco+cAgencia+cConta) )
//SEG->( dbSeek(cBanco+cAgencia+cConta+cSubCta) )     
SEG->( dbSeek(xFilial("SEG")+Padr(cBanco,10)+cAgencia+cConta+cSubCta) )
If !SEG->( found() )
	MsgAlert( STR0012 )
	Return .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre arquivo de configura‡„o ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqConf := cGetFile("*.2PR|*.2PR",OemToAnsi("Abrir Arquivo..."),,"SERVIDOR\cnab\CFG\",.T.,GETF_NOCHANGEDIR,.T.)         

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
	
	Elseif SubStr(xBuffer,1,1) == "D"
		AADD(aTrai1,{  SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60) } )

	ElseIf SubStr(xBuffer,1,1) == "C"
		AADD(aHead2,{  SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60 ) } )

	Elseif SubStr(xBuffer,1,1) == "J"
		AADD(aDet,{   SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60) } )

	Elseif SubStr(xBuffer,1,1) == "E"
		AADD(aTrai2,{  SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60) } )

	ElseIf SubStr(xBuffer,1,1) == "Q"
		AADD(aHead3,{  SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60 ) } )

	Elseif SubStr(xBuffer,1,1) == "N"
		AADD(aDet,{   SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60) } )

	Elseif SubStr(xBuffer,1,1) == "I"
		AADD(aTrai3,{   SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60) } )

	ElseIf SubStr(xBuffer,1,1) == "9"
		AADD(aHead4,{  SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60 ) } )

	Elseif SubStr(xBuffer,1,1) == "O"
		AADD(aDet,{   SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60) } )

	Elseif SubStr(xBuffer,1,1) == "M"
		AADD(aTrai4,{   SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60) } )

	Elseif SubStr(xBuffer,1,1) == "F"
		AADD(aTraiA,{  SubStr(xBuffer,02,15) ,SubStr(xBuffer,17,03),;
			SubStr(xBuffer,20,03) ,SubStr(xBuffer,23,01),;
			SubStr(xBuffer,24,60) } )

	EndIF

	nBytes += 85

EndDO

IF Len(aHeadA) == 0  .And. Len(aHead1) == 0 .And. Len(aHead2) == 0 ;
		.And. Len(aTrai1) == 0 .And. Len(aTrai2) == 0 ;
		.And. Len(aTrai3) == 0 .And. Len(aTrai4) == 0 ;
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
	Help(2,STR0030,STR0013,STR0031+ cDirCNAB)//""Arquivo de Retorno de Pagamentos""###"Arquivo nao encontrado."###"O arquivo de Retorno de Pagamentos deverá estar no caminho "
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

Begin Transaction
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
	If cSegmento == "A"
		cRetorno   := Subst( xBuffer, Val(aDet[Len(aDet),2]) , 1+Val(aDet[Len(aDet),3] )-Val(aDet[Len(aDet),2]))
		cNumTit    := Subst( xBuffer, Val(aDet[16,2])         , 1+Val(aDet[16,3] )-Val(aDet[16,2]))
		cValPag    := Subst( xBuffer, Val(aDet[20,2])         , 1+Val(aDet[20,3] )-Val(aDet[20,2]))
		nValPag    := Val(cValPag)/100
		cData      := Substr( xBuffer,Val(aDet[17,2])         , 1+Val(aDet[17,3] )-Val(aDet[17,2]))
		cData		  := Left(cData,2)+"/"+SubStr(cData,3,2)+"/"+Right(cData,2)
		dBaixa	  := CtoD(cData)
	ElseIf cSegmento == "J"
		cRetorno   := Subst( xBuffer, Val(aDet[Len(aDet),2]) , 1+Val(aDet[Len(aDet),3])-Val(aDet[Len(aDet),2]))
		cNumTit    := Subst( xBuffer, Val(aDet[17,2])         , 1+Val(aDet[17,3] )-Val(aDet[17,2]))
		cValPag    := Subst( xBuffer, Val(aDet[15,2])         , 1+Val(aDet[15,3] )-Val(aDet[15,2]))
		cValJur    := Subst( xBuffer, Val(aDet[13,2])         , 1+Val(aDet[13,3] )-Val(aDet[13,2]))
		cValDes	  := Subst( xBuffer, Val(aDet[12,2])         , 1+Val(aDet[12,3] )-Val(aDet[12,2]))
		nValPag    := Val(cValPag)/100
		nJuros	  := Val(cValJur)/100
		nDescont   := Val(cValDes)/100
		cData      := Substr( xBuffer,Val(aDet[14,2])         , 1+Val(aDet[14,3] )-Val(aDet[14,2]))
		cData		  := Left(cData,2)+"/"+SubStr(cData,3,2)+"/"+Right(cData,2)
		dBaixa	  := CtoD(cData)
	ElseIf cSegmento == "N"
		cRetorno   := Subst( xBuffer, Val(aDet[Len(aDet),2]) , 1+Val(aDet[Len(aDet),3])-Val(aDet[Len(aDet),2]))
		cNumTit    := Subst( xBuffer, Val(aDet[8,2])          , 1+Val(aDet[8,3] )-Val(aDet[8,2]))		
		cValPag    := Subst( xBuffer, Val(aDet[12,2])         , 1+Val(aDet[12,3] )-Val(aDet[12,2]))
		nValPag    := Val(cValPag)/100
		cData      := Substr( xBuffer,Val(aDet[11,2])         , 1+Val(aDet[11,3] )-Val(aDet[11,2]))
		cData		  := Left(cData,2)+"/"+SubStr(cData,3,2)+"/"+Right(cData,2)
		dBaixa	  := CtoD(cData)
	ElseIf cSegmento == "O"
		cRetorno   := Subst( xBuffer, Val(aDet[Len(aDet),2]) , 1+Val(aDet[Len(aDet),3])-Val(aDet[Len(aDet),2]))
		cNumTit    := Subst( xBuffer, Val(aDet[13,2])         , 1+Val(aDet[13,3] )-Val(aDet[13,2]))
		cValPag    := Subst( xBuffer, Val(aDet[12,2])         , 1+Val(aDet[12,3] )-Val(aDet[12,2]))
		nValPag    := Val(cValPag)/100
		cData      := Substr( xBuffer,Val(aDet[11,2])         , 1+Val(aDet[11,3] )-Val(aDet[11,2]))
		cData		  := Left(cData,2)+"/"+SubStr(cData,3,2)+"/"+Right(cData,2)
		dBaixa	  := CtoD(cData)
	Else
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe o titulo no SE2. Caso este titulo n„o seja ³
	//³ localizado, passa-se para a proxima linha do arquivo retorno. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE2")
	nRecTit := Recno()
	dbSetOrder(1)
	dbGoTop()
	If !dbSeek(xFilial("SE2")+Pad(cNumTit,nTamTit))
		MsgAlert( STR0015 + cNumTit + STR0016 )//"Titulo "###"invalido."
		dbGoTo(nRecTit)
		Loop
	Endif  

	If SE2->E2_SALDO = 0 
		dbGoTo(nRecTit)
		Loop
	EndIf
   
	If !MI250Rejei() .And. lBaixa
		RecLock("SE5",.T.)
			SE5->FILIAL		:= xFilial("SE5")
			SE5->E5_RECPAG	:= "P"
			SE5->E5_DATA	:= dBaixa
			SE5->E5_CODCAT 	:= SE2->E2_CODCAT
			SE5->E5_HISTORI	:= SE2->E2_DESCRI
			SE5->E5_VALPAG	:= Round(xMoeda(nValPag,nMoeda,1,dBaixa,nDecs1+1),nDecs1)
			SE5->E5_BANCO	:= cBanco
			SE5->E5_AGENCIA	:= cAgencia
			SE5->E5_CONTA	:= cConta
			SE5->E5_PESSOA	:= SE2->E2_PESSOA
			SE5->E5_JUROS	:= Round(xMoeda(nJuros,nMoeda,1,dBaixa,nDecs1+1),nDecs1)
			SE5->E5_MULTA	:= nMulta
			SE5->E5_DESC	:= Round(xMoeda(nDescont,nMoeda,1,dBaixa,nDecs1+1),nDecs1)
			SE5->E5_DTDIGIT	:= dDatabase
			SE5->E5_MOVBCO	:= "1"
			SE5->E5_ARQCNAB	:= SE2->E2_IDCNAB
			SE5->E5_SERIE	:= SE2->E2_SERIE
			SE5->E5_NUM		:= SE2->E2_NUM
			SE5->E5_PARCELA	:= SE2->E2_PARCELA
			SE5->E5_TIPO	:= SE2->E2_TIPO
			SE5->E5_FILORIG := SE2->E2_FILORIG
			SE5->E5_DTCRED	:= dBaixa
			
			If cPaisLoc != "BRA"
				SE5->E5_VALBCO	:= Round(xMoeda(nValPag,nMoeda,Val(cMoedaBco),dBaixa,nDecsBco+1),nDecsBco)
			EndIf			
		MsUnlock()
		
      
	    nSaldo:= SE2->E2_SALDO - nValPag
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza a Baixa do Titulo                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock( "SE2" , .F. )
			Replace 	E2_SALDO   	With nSaldo,;
						E2_OCORREN	With cRetorno ,;
						E2_STATUS  	With IIf( E2_SALDO <= 0 , "1" , "" )
		MsUnlock()
	             
		If cPaisLoc == "BRA"		    		    
			SmAtuSalBco(cBanco, cAgencia, cConta, dBaixa, nValPag  , "-")
		Else 
			SmAtuSalBco(cBanco, cAgencia, cConta, dBaixa, SE5->E5_VALPAG, "-")
		EndIf
		   
	Else 
	
		RecLock( "SE2" , .F. )
			Replace 	E2_OCORREN	With cRetorno
		MsUnlock()
		
	EndIf
	
	nX := 1
	While nX <= 10
		cRet := SubStr( cRetorno, nX , 2 )
		If AllTrim(cRet) != ""
			cItem		:= GetSx8Num( "SER" , "ER_ITEM" )
			
			If __lSx8
				ConfirmSx8()
			Else
				RollBackSx8()
			EndIf
		
			RecLock( "SER" , .T. )
					SER->ER_FILIAL  := xFilial("SER")
					SER->ER_NUM		:= SE2->E2_NUM
					SER->ER_PARCELA	:= SE2->E2_PARCELA
					SER->ER_TIPO	:= SE2->E2_TIPO
					SER->ER_PESSOA	:= SE2->E2_PESSOA
					SER->ER_NOME	:= SE2->E2_NOME
					SER->ER_SERIE	:= SE2->E2_SERIE
					SER->ER_ITEM	:= cItem
					SER->ER_VENCTO	:= SE2->E2_VENCREA
					SER->ER_VALOR 	:= SE2->E2_SALDO
					SER->ER_MOTIV1	:= cRet
					SER->ER_DESCM1	:= Posicione( "SEH" , 1 , "3" + cRet , "EH_DESCRI" )
					SER->ER_DTDIGIT	:= dDataBase()
			MsUnlock()
		EndIf
	   nX += 2
	End
End
End Transaction

FCLOSE(nHdlBco)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MI250Rejei³ Autor ³ Bianca Massarotto     ³ Data ³ 01/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Trata titulo rejeitado.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MI250Rejei                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MI250Rejei()
Local 	lRet := .T.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 00-Cr‚dito efetuado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If "00" $ cRetorno .Or. "03" $ cRetorno
	lRet := .F.
	lBaixa := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ BD-Inclusao efetuada com sucesso  ³
	//³ BE-Alteracao efetuada com sucesso ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf ("BD" $ cRetorno .or. "BE" $ cRetorno .or. "BF" $ cRetorno )
	lRet := .F.
	lBaixa := .F.
Else
	lBaixa := .F.
EndIf      

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M250Legend³ Autor ³ Bianca Massarotto     ³ Data ³ 01/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M250Legend( cAlias, nReg )
Local aLegenda := {	{ "BR_VERDE"		, STR0010 },;//"Arquivo nao Enviado"
							{ "BR_VERMELHO"	, STR0009 } }//"Arquivo Enviado"
Local uRetorno := .T.

If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
	Aadd( uRetorno, { { || AllTrim(SE2->E2_IDCNAB) == "" }	, aLegenda[1][1] } )
	Aadd( uRetorno, { { || AllTrim(SE2->E2_IDCNAB) != "" }	, aLegenda[2][1] } )
Else
	BrwLegenda( STR0005 , STR0011 , aLegenda )//"Retorno Arq. CNAB-Pagar" # "Legenda"
Endif

Return uRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM1M250PARºAutor  ³Fluvio              º Data ³  04/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M250PAR()
Local cArq		:= SPACE(100)
Local cBco		:= CriaVar('SA6','A6_BANCO') 
Local cAgencia	:= CriaVar('SA6','A6_AGENCIA')
Local cConta	:= CriaVar('SA6','A6_CONTA')
Local oDlg
Local oCombo
Local nOpc		:= 0
Local inx		:= 0

Private oMainWnd := GetMainWnd()

DEFINE MSDIALOG oDlg FROM 140,60 TO 390,450 TITLE STR0022 Of oMainWnd PIXEL //"Tratar Retorno Pagamentos"
   DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD

   @ 10, 8 TO 96,190 Label '' Of oDlg PIXEL
   @ 20,17 SAY STR0023 Of oDlg PIXEL  //"Arquivo"
   @ 20,44 MSGET cArq Picture '@' Of oDlg PIXEL SIZE 106,9
   @ 20,151 BUTTON STR0024 SIZE 30 ,11   FONT oDlg:oFont ACTION (cArq:=cGetFile(STR0006,STR0007,,,.F.))  OF oDlg PIXEL  //'&Procurar'######
   @ 39,17 SAY STR0025 Of oDlg PIXEL //"Banco"
   //@ 39,44 MSGET cBco F3 'SA6' VALID ExistCpo('SA6',cBco+cAgencia+cConta) SIZE 20,9 PIXEL of oDlg HASBUTTON
   @ 39,44 MSGET oBco VAR cBco VALID ExistCpo('SA6',cBco+cAgencia+cConta) SIZE 20,9 PIXEL of oDlg
   // --------------------------------------------------------------
   // Cria a consulta padrão para o objeto
   // --------------------------------------------------------------
   FstLookUp("SA6", cBco, oBco)

   @ 59,17 SAY STR0026 Of oDlg PIXEL //"Agencia"
   @ 59,44 MSGET cAgencia SIZE 30,9 VALID Vazio(cAgencia).Or.ExistCpo('SA6',cBco+cAgencia+cConta) PIXEL of oDlg
   @ 79,17 SAY STR0027 Of oDlg PIXEL //"Conta"
   @ 79,44 MSGET cConta SIZE 30,9 VALID Vazio(cConta).Or.ExistCpo('SA6',cBco+cAgencia+cConta) PIXEL of oDlg

   @105,153 BUTTON STR0028 SIZE 35 ,13   FONT oDlg:oFont ACTION (nOpc := 1, oDlg:End())  OF oDlg PIXEL  //"Ok"
   @105,115 BUTTON STR0029 SIZE 35 ,13   FONT oDlg:oFont ACTION (oDlg:End())  OF oDlg PIXEL  //"Cancela"
	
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
