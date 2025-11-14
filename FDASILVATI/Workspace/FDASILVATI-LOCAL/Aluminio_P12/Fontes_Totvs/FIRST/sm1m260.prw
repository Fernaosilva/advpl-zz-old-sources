#Include	"SM1M260.ch"
#Include	"PROTHEUS.Ch"
#INCLUDE 	"ISAMQry.ch"
#Include 	"FWMVCDEF.CH"
#Define 	cEol CHR(13)+CHR(10)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SM1M260  ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Envia titulo para bordero de Cobranca                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM1M260()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M260( nCallOpcx )   

Local aAreaOld := GetArea()
Private 	aRot := {}                  

If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	aRot	 :=	{ { STR0001	,"AxPesqui"		, 1 },;//"Pesquisar"
				  { STR0002	,"M260Borde"	, 2 },;//"Bordero"
				  { STR0003 ,"M260Canc"	  	, 3 },;//"Cancelar"
				  { STR0054 ,"M260SIS"	  	, 6 },;//"Gerar CNAB"							  
  				  { STR0058 ,"SM1M200"	  	, 6 },;//"Retorno CNAB"							  
				  { STR0004	,"M260Legend"	, 4 },;//"Legenda"
  				  { STR0061 ,"M260Exclui"	, 5 }} //"Exc. Tit. Borderô"
ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
	aRot	 :=	{ { STR0001	,"AxPesqui"		, 1 },;//"Pesquisar"
				  { STR0002	,"M260Borde"	, 2 },;//"Bordero"
				  { STR0003 ,"M260Canc"	  	, 3 },;//"Cancelar"
				  { STR0053 ,"M240IB"	  	, 5 },;//"IB Santander"	                          
				  { STR0054 ,"M260SIS"	  	, 6 },;//"Gerar CNAB"							  
   				  { STR0058 ,"SM1M200"	  	, 6 },;//"Retorno CNAB"							  
				  { STR0004	,"M260Legend"	, 4 },;//"Legenda"
  				  { STR0061 ,"M260Exclui"	, 5 }} //"Exc. Tit. Borderô"
EndIf							  								  

mBrowse( "SE1",STR0005,aRot,,,,,M260Legend() )//"Bordero de Cobranca"

RestArea(aAreaOld)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura o parametros F12 para contabilizacao.               ³
//³ Rafael Almeida 26/12/2008         			 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("M1M010",.F.)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260Legend³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260Legend( cAlias, nReg, nOpc, nTipo)                          
 
Local aLegenda := {	{ "BR_VERDE"	, STR0006 },;//"Bordero nao gerado"
					{ "BR_LARANJA"	, STR0007 },;//"Bordero Gerado"
					{ "BR_AZUL"		, STR0008 },;//"Bordero Enviado ao Banco"
					{ "BR_AMARELO"	, STR0009 },;//"Bordero Pendente"
					{ "BR_VERMELHO"	, STR0052 },;//"Bordero Rejeitado"
					{ "BR_PRETO"   	, STR0010 } }//"Bordero Encerrado"

Local uRetorno := .T.

If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
   	Aadd( uRetorno, { { ||	NaoGerado()  }	, aLegenda[1][1] } )
	
	Aadd( uRetorno, { { ||	AllTrim(SE1->E1_NUMBOR) != "" .And. (AllTrim(SE1->E1_STATUS) == "" .Or. AllTrim(SE1->E1_STATUS)=="B") .And.;
									AllTrim(SE1->E1_IDCNAB) == ""	 .And. AllTrim(SE1->E1_OCORREN) == "" }	, aLegenda[2][1] } )
									
	Aadd( uRetorno, { { ||	AllTrim(SE1->E1_NUMBOR) != "" .And. (AllTrim(SE1->E1_STATUS) == "" .Or. AllTrim(SE1->E1_STATUS)=="B") .And.;
									AllTrim(SE1->E1_IDCNAB) != ""	 .And. AllTrim(SE1->E1_OCORREN) == "" }	, aLegenda[3][1] } )
	
	Aadd( uRetorno, { { ||	AllTrim(SE1->E1_NUMBOR) != "" .And. (AllTrim(SE1->E1_STATUS) == "" .Or. AllTrim(SE1->E1_STATUS)=="B") .And.;
									AllTrim(SE1->E1_IDCNAB) != ""	 .And. AllTrim(SE1->E1_OCORREN) $ "02/11/23" }	, aLegenda[4][1] } )

	Aadd( uRetorno, { { ||	AllTrim(SE1->E1_NUMBOR) != "" .And. (AllTrim(SE1->E1_STATUS) == "" .Or. AllTrim(SE1->E1_STATUS)=="B") .And.;
									AllTrim(SE1->E1_IDCNAB) != ""	 .And. !(AllTrim(SE1->E1_OCORREN) $ "02/11/23/17/25" ) }	, aLegenda[5][1] } )									

	Aadd( uRetorno, { { ||	AllTrim(SE1->E1_STATUS) != "" .And. AllTrim(SE1->E1_STATUS)<>"B" }	, aLegenda[6][1] } )

Else
	BrwLegenda( STR0008 , STR0004 , aLegenda )//"Bordero Contas a Pagar" # "Legenda"
Endif

uRetorno := SmSubTitle(uRetorno, aLegenda, nTipo)

Return uRetorno


Static Function NaoGerado()
Local lRet       := .F.

lRet := AllTrim(SE1->E1_NUMBOR) == "" .And. (AllTrim(SE1->E1_STATUS) == "" .Or. AllTrim(SE1->E1_STATUS)=="B") .And.;
									AllTrim(SE1->E1_IDCNAB) == ""	 .And. AllTrim(SE1->E1_OCORREN) == ""

If !lRet
	lRet := Empty(SE1->E1_NUMBOR) .And. (Empty(SE1->E1_STATUS) .Or. AllTrim(SE1->E1_STATUS)=="B") .And.;
									 Empty(SE1->E1_OCORREN)
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260Borde ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Define os titulos a serem incluidos no bordero do pagamento³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260Borde( cAlias,nReg,nOpcx )

Local aAreaOld  :=  GetArea()
Local aSize     := {}
Local aObjects  := {}
Local aInfo     := {}
Local aPosObj   := {}
Local cAg	 	:= " "
Local nOpc 		:= 0
Local nSavRec	:= SE1->(RecNo())
Local nLimite	:= 0
Local aCpos		:= {}
Local lInverte	:= .F.
Local oDlg1,oDlg2,oMainWnd
Local oCbx1
Local oCbx2
Local bWhile
Local bOk1
Local bOk2
Local bOk3
Local cSetFilter	:= SE1->(DBFILTER())
Local lOk			:= .T.
Local lCobDesc	:= .F.
Local cHistorico	:= ""
Local dDataMov	:= dDatabase()
Local nValCred	:= 0
Local cRotBkp
Local oMainApp



Private	cNumBor		:= " "
Private	cBanco		:= Criavar( "SA6" , "A6_BANCO" )//GetMv( "MV_BANCO" )
Private	cConta		:= Criavar( "SA6" , "A6_CONTA" )
Private	cAgencia	:= Criavar( "SA6" , "A6_AGENCIA" )
Private	cContrato	:= CriaVar( "SEN" , "EN_CONTRA" )
Private	cMarca  	:= GetMark(,"SE1","E1_MARCA")
Private  cTipoCob	:= " "
Private  cFormCad	:= " "
Private  cCodMov	:= "01"
Private  dVenIni260	:= CriaVar( "SE1","E1_VENCTO" )
Private	dVenFim260	:= CriaVar( "SE1","E1_VENCTO" )
Private	cFilOrig	:= Space(TamSX3("E1_FILORIG")[1])

Aadd( aCpos, { "E1_MARCA"	,, " "			, "@!"  } )
Aadd( aCpos, { "E1_NUM"  	,, STR0012		, PesqPict("SE1","E1_NUM" ) } )			//"Numero"
Aadd( aCpos, { "E1_PARCELA"	,, STR0013 		, PesqPict("SE1","E1_PARCELA" ) } )		//"Parcela"
Aadd( aCpos, { "E1_PESSOA"	,, STR0014		, PesqPict("SE1","E1_PESSOA" ) } )		//"Pessoa"
Aadd( aCpos, { "E1_NOME"	,, STR0015		, PesqPict("SE1","E1_NOME" ) } )		//"Nome"
Aadd( aCpos, { "E1_SERIE"	,, STR0016  	, PesqPict("SE1","E1_SERIE" ) } )		//"Serie"
Aadd( aCpos, { "E1_EMISSAO"	,, STR0017	  	, PesqPict("SE1","E1_EMISSAO" ) } )		//"Emissao"
Aadd( aCpos, { "E1_CODCAT"	,, STR0018		, PesqPict("SE1","E1_CODCAT" ) } )		//"Categoria"
Aadd( aCpos, { "E1_VENCTO"	,, STR0019		, PesqPict("SE1","E1_VENCTO" ) } )		//"Vencimento"
Aadd( aCpos, { "E1_VENCREA"	,, STR0020		, PesqPict("SE1","E1_VENCREA" ) } )		//"Vencto Real"
Aadd( aCpos, { "E1_VALOR"	,, STR0021		, PesqPict("SE1","E1_VALOR" ) } )		//"Valor"
Aadd( aCpos, { "E1_SALDO"	,, STR0022		, PesqPict("SE1","E1_SALDO" ) } )		//"Saldo"

bWhile := { || !Eof() .And. SE1->E1_FILIAL == xFilial("SE1")}

While .T.
	
	cNumBor := Soma1( Pad( GetMV( "MV_NUMBORP" ),Len( SE1->E1_NUMBOR ) ),Len( SE1->E1_NUMBOR ) )
	
	DEFINE MSDIALOG oDlg1 FROM  15,6 TO 200,460 TITLE STR0005 PIXEL //"Bordero de Pagamentos"
	@ 05, 010 SAY   STR0011			SIZE 23, 07 OF oDlg1 PIXEL		//"Bordero"
	@ 15, 010 MSGET cNumBor			SIZE 32, 10 OF oDlg1 PIXEL Picture "@!" Valid !Empty( cNumBor ) .And. M260Num( cNumBor )
	@ 05, 045 SAY   STR0023			SIZE 32, 07 OF oDlg1 PIXEL		//"Vencto de"
	@ 15, 045 MSGET dVenIni260		SIZE 38, 10 OF oDlg1 PIXEL
	@ 05, 090 SAY   STR0024			SIZE 32, 07 OF oDlg1 PIXEL		//"Ate"
	@ 15, 090 MSGET dVenFim260		SIZE 38, 10 OF oDlg1 PIXEL Valid   M260DATA( dVenIni260,dVenFim260 )	

	@ 05, 140 SAY   STR0025			SIZE 23, 07 OF oDlg1 PIXEL		//"Banco"
	@ 15, 140 MSGET oBanco VAR cBanco SIZE 10, 10 OF oDlg1 PIXEL Valid ExistCpo( "SE4",cBanco ) .And. !Empty(cBanco)
	
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SE4", cBanco, oBanco)
	
	@ 35, 010 SAY   STR0026			SIZE 32, 07 OF oDlg1 PIXEL		//"Agencia"
	@ 45, 010 MSGET cAgencia 		SIZE 26, 10 OF oDlg1 PIXEL Valid ExistCpo( "SE4",cBanco+cAgencia ) .And. !Empty(cAgencia) When .F.
	@ 35, 045 SAY   STR0027			SIZE 32, 07 OF oDlg1 PIXEL		//"Conta"
	@ 45, 045 MSGET cConta 			SIZE 65, 10 OF oDlg1 PIXEL Valid ExistCpo( "SE4",cBanco+cAgencia+cConta ) .And. !Empty(cConta) When .F.
	@ 35, 115 SAY   STR0028			SIZE 53, 07 OF oDlg1 PIXEL		//"Contrato"
	@ 45, 115 MSGET cContrato 		SIZE 42, 10 OF oDlg1 PIXEL Valid ExistCpo( "SE4",cBanco+cAgencia+cConta+cContrato ) .And. !Empty(cContrato) When .F.
	
	@ 35, 160 SAY   STR0031			SIZE 32, 07 OF oDlg1 PIXEL		//"Movimento"

	@ 45, 160 MSGET cCodMov  		SIZE 18, 10 OF oDlg1 PIXEL Valid ExistCpo( "SX5", "60" + cCodMov ) .And. !Empty(cCodMov) When .F.

	@ 35, 190 SAY   STR0055 		SIZE 32, 07 OF oDlg1 PIXEL		//"Filial Origem"
	@ 45, 190 MSGET oFilOrig VAR cFilOrig SIZE 18, 10 OF oDlg1 PIXEL Valid !Empty(cFilOrig) .And. VldFilial(cFilOrig)
	
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("CAD", cFilOrig, oFilOrig)

	DEFINE SBUTTON FROM 72,10 TYPE 1 ENABLE OF oDlg1 ACTION ( nOpc:=1,IIf( M260TudoOk( oDlg1 ),oDlg1:End(),nOpc:=0) )
	DEFINE SBUTTON FROM 72,45 TYPE 2 ENABLE OF oDlg1 ACTION oDlg1:End()
	
	ACTIVATE MSDIALOG oDlg1 CENTERED
	
	cNumBor := IIf ( Len(Alltrim(cNumBor)) < 6, StrZero(Val(cNumBor),6), cNumBor )
	
	If nOpc != 1
		Set Filter to
		dbSetOrder(1)
		Exit
	Else
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Filtra o arquivo                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea( "SE1" )
		cChave  := IndexKey()
		cFiltro := 'DTOS(E1_VENCTO) >= "'+ DTOS(dVenIni260)+ '" .and. '
		cFiltro += 'DTOS(E1_VENCTO) <= "'+ DTOS(dVenFim260)+ '" .and. '
		cFIltro += 'E1_SALDO > 0 .and. E1_NUMBOR == "'+space(Len(E1_NUMBOR))+'" .and. '
		cFiltro += '(E1_BANCO == "'+cBanco+'" .or. E1_BANCO == "'+space(Len(E1_BANCO))+'") .and. '
		cFiltro += '(E1_AGENCIA == "'+cAgencia+'" .or. E1_AGENCIA == "'+space(Len(E1_AGENCIA))+'") .and. '
		cFiltro += '(E1_CONTA = "'+cConta+'" .or. E1_CONTA == "'+space(Len(E1_CONTA))+'") .and. '
		cFiltro += 'E1_TIPO != "9" .and. E1_PROST != " " .and. E1_BAIXA != " " .and. E1_CART != " " .and. '
		cFiltro += 'E1_TIPO != "9" .and.  E1_BAIXA != " " .and. E1_CART != " " .and. '
		cFiltro += 'E1_TIPO != "9" .and.'
		cFiltro += 'E1_CNAB == "1" .And. E1_FILIAL == "'+xFilial("SE1")+'" .and. '
		cFiltro += 'E1_FILORIG == "'+cFilOrig+'" .And. '	
		cFiltro += 'E1_STATUS <> "B"' //Não Inclui Títulos em cobrança descontada
		cIndex := CriaTrab( Nil,.F. )
		IndRegua( "SE1",cIndex,cChave,,cFiltro,STR0033 ) //"Selecionando Registros..."
		dbSetOrder( 1 )
		dbGoTop()
		
		nValor  := 0    // valor total dos titulos,mostrado no rodape do browse
		nQtdTit := 0    // quantidade de titulos,mostrado no rodape do browse
		nOpca   := 0
		
		DEFINE FONT oFnt NAME "Arial" SIZE 12,14 BOLD
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o calculo automatico de dimensoes de objetos     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSize := MSADVSIZE(.F.) 
		AAdd( aObjects, { 100, 5, .T., .T. } ) 
		AAdd( aObjects, { 100, 80, .T., .T. } )
		aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
		aPosObj := MsObjSize( aInfo, aObjects,.T.) 
		
		If SE1->(Eof())		
			MsgStop("Nenhum titulo encontrado!") 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Restaura a apresentação do MBrowse                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			dbSelectArea( "SE1" )
			dbSetOrder( 1 )
			dbGoTop()
			RetIndex( "SE1" )
			If !Empty( cIndex )
				Ferase( cIndex+OrdBagExt() )
			Endif
	
			dbSelectArea( "SE1" )
			// Restaura o filtro
			Set Filter To &cSetFilter
			dbSetOrder( 1 )
		
			If nSavRec > 0
				dbGoTo( nSavRec )
			Endif
			Exit
			Return
		EndIf
		
		DEFINE MSDIALOG oDlg2 TITLE STR0005 From aSize[7],00 To aSize[6],aSize[5] OF oMainWnd PIXEL //"Bordero de Pagamentos"
		oDlg2:lMaximized := .T.
		DBEVAL({ |a| M260DBEVA(nLimite,dVenIni260,dVenFim260)},bWhile)
		////////
		// Panel
		oPanel := TPanel():New( aPosObj[1,1],aPosObj[1,2],'',oDlg2,, .T., .T.,, ,aPosObj[1,3],aPosObj[1,4],.T.,.T.  )
		oPanel:Align := CONTROL_ALIGN_TOP // Somente Interface MDI
		@ 003 , 005 SAY STR0002 FONT oDlg2:oFont PIXEL Of oPanel  //"Numero"
		@ 003 , 060 Say cNumbor	Picture "@!" FONT oFnt COLOR CLR_HBLUE PIXEL Of oPanel
		@ 012 , 005 Say STR0034  PIXEL Of oPanel  //"Valor Total:"
		@ 012 , 060 Say oValor VAR nValor Picture "@E 999,999,999,999.99" SIZE 50,8  PIXEL Of oPanel
		@ 012 , 150 Say STR0035  PIXEL Of oPanel  //"Quantidade:"
		@ 012 , 200 Say oQtda VAR nQtdTit Picture "@E 99999" SIZE 50,8  PIXEL Of oPanel
		// Panel
		////////
		
		/////////////
		// MarkBrowse
		oMainApp := GetMainApp()
		cRotBkp := oMainApp:cFunName
		oMainApp:cFunName := "SM1M260"
		oMark:= MsSelect():New( cAlias,"E1_MARCA","!E1_SALDO",aCpos,@lInverte,@cMarca,{aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4] } ,,,,{ || M260Inverte(cMarca,oValor,oQtda) } )
		oMainApp:cFunName := cRotBkp
		oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT // Somente Interface MDI
		oMark:bMark := {|| M260Disp(cMarca,lInverte,oValor,oQtda)}
		oMark:oBrowse:lhasMark = .T.
		oMark:oBrowse:lCanAllmark := .T.
		//oMark:oBrowse:bAllMark := { || M260Inverte(cMarca,oValor,oQtda) }
		oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oMark:oBrowse:Refresh(.T.)
		// MarkBrowse
		/////////////
		
		bOk1 := { || lVldAD := .T. }
		bOk2 := { || nOpca := 1,oDlg2:End() }
		bOk3 := { || MsgAlert( STR0036 ) }
		
		ACTIVATE MSDIALOG oDlg2 ON INIT ( EnchoiceBar( oDlg2,	{ || ( Eval( bOk1 ), IIf( lVldAd, Eval( bOk2 ), Eval( bOk3 ) ) ) },{|| nOpca := 2,oDlg2:End()},,)) CENTER
		
		If nOpcA == 1
			If nValor <= 0
				MsgAlert( STR0037 )  //"O campo valor nao pode ser nulo! Selecione no minimo um registro"
			EndIf
		EndIf
		
		#IFDEF TOP
			//Para TOP esta perdendo o filtro após este dialogo, provavelmente MsSelect() esta limpando o filtro.
			IndRegua( "SE1",cIndex,cChave,,cFiltro,STR0033 ) //"Selecionando Registros..."
		#ENDIF
		DbGoTop()
		
		If nOpcA == 2							// Redigita / Abandona
			dbSelectArea( "SE1" )
			dbSeek(xFilial("SE1"))
			While !EOF() .And. SE1->E1_FILIAL == xFilial("SE1")
				MsUnlock()
				dbSkip()
			Enddo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Restaura os indices                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea( "SE1" )
			dbSetOrder( 1 )
			dbGoTop()
			RetIndex( "SE1" )
			If !Empty( cIndex )
				Ferase( cIndex+OrdBagExt() )
			Endif
			
			dbSelectArea( "SE1" )
			// Restaura o filtro
			Set Filter To &cSetFilter
			dbSetOrder( 1 )
			Exit
		EndIf

		If (nOpcA == 1)
			M260PBorde(cMarca, .F./*Nao API*/, cBanco, cAgencia, cConta, cContrato, cHistorico, cCodMov, dDataMov, nValCred, cFilOrig, @cNumBor)
		EndIf

		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Restaura os indices                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea( "SE1" )
		dbSetOrder( 1 )
		dbGoTop()
		RetIndex( "SE1" )
		If !Empty( cIndex )
			Ferase( cIndex+OrdBagExt() )
		Endif
		
		dbSelectArea( "SE1" )
		// Restaura o filtro
		Set Filter To &cSetFilter
		dbSetOrder( 1 )
		
		If nSavRec > 0
			dbGoTo( nSavRec )
		Endif
		Exit
	EndIf
End

RestArea(aAreaOld)

Return


/*/{Protheus.doc} M260PBorde
Processa a gravacao do bordero, adaptado para API Rest, SE1 ja com filtro configurado

@author Antonio C Ferreira
@since 08/10/2015
@version 1.0

/*/
Function M260PBorde(cMarca, lAPI, cBanco, cAgencia, cConta, cContrato, cHistorico, cCodMov, dDataMov, nValCred, cFilOrig, cNumBor)

Local lRet      := .T.
Local lCobDesc  := .F.
Local nValTotCD := 0
Local nValTit   := 0
Local lGerou    := .F.

Default lAPI := .F.  //API Rest

cNumBor := "" //Zera para obter a numeracao antes do reclock() das tabelas para garantir a ultima numeracao.



//Verifica se os títulos marcados para geração estão com o mesmo conteúdo
//indicando cobrança descontada na situação de cobrança
If !( VeriCDBord(cMarca, @lCobDesc) )
	Help(2,"COBDESC",STR0069,STR0070)//"Existem títulos com opções diferente para cobrança descontada"#"Verifique o cadastro de Situação de Cobrança"
	lRet := .F.
EndIf

//Cobrança descontada.
If  lRet .And. lCobDesc
	nValTotCD := CalcVTotCD(cMarca)
	If  lCobDesc
		//Evita o dialogo para o API
		If  !( lAPI ) .And. !( GetDadoCob(cBanco,cAgencia,cConta,,@cHistorico,@dDataMov,@nValCred,nValTotCD,.T.) )
			lRet := .F.
		EndIf
	EndIf
EndIf	

dbSelectArea( "SE1" )
SE1->(dbSeek(xFilial("SE1")))

While lRet .And. SE1->( !( Eof() ) .And. (E1_FILIAL == xFilial("SE1")) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se titulo marcado -> gera o bordero com ele.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  !( lAPI .Or. (AllTrim(SE1->E1_MARCA) == cMarca) )
		SE1->(dbSkip())
		Loop
	EndIf

	//Verifica qual é o valor de crédito devido para este título(apenas para cobrança descontada)
	If  lCobDesc
		nValTit := TitVlrCred(nValTotCD, nValCred)
	EndIf

	If  Empty(SE1->E1_LOCIMP)
		Help(2,"LOCIMP", STR0041, )
		lRet := .F.
	EndIf	
	
	If !Empty(SE1->E1_BANCO) .And. SE1->E1_BANCO != cBanco
		Help(2, "BANCO", "Banco do borderô difere do banco do título")
		lRet := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o numero do bordero atualizado                         ³
	//³ Utilize sempre GetMv para posicionar o SX6. N„o use SEEK !!! ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  lRet .And. Empty(cNumBor)
		dbSelectArea( "SX6" )
		cNumBor := Soma1( Pad( GetMV( "MV_NUMBORP" ),Len( SE1->E1_NUMBOR ) ),Len( SE1->E1_NUMBOR ) )
		cNumBor := IIf ( Len(Alltrim(cNumBor)) < 6, StrZero(Val(cNumBor),6), cNumBor )

		// Garante que o numero do bordero seja sempre superior ao numero anterior
		If SX6->X6_CONTEUD < cNumbor
			If IsAceCentr(1)
				GrvSX6Emp(cEmpAnt,"MV_NUMBORP",cNumbor)
			Else
				RecLock( "SX6",.F. )
				SX6->X6_CONTEUD := cNumbor
				msUnlock()
			EndIf	
		Endif
	EndIf

	If lRet
		RecLock( "SE1",.F. )
		If  Empty(E1_BANCO) .And. Empty(E1_AGENCIA) .And. Empty(E1_CONTA)
			Replace	E1_BANCO	With cBanco,;
						E1_AGENCIA	With cAgencia,;
						E1_CONTA	With cConta
		EndIf
		Replace 	E1_NUMBOR 	With cNumBor
		//Se for Cobrança Descontada, grava movimento do título
		If  lCobDesc
			Replace	E1_STATUS	With "B"
		EndIf
		MsUnlock()
		If(lCobDesc)
			If lAPI
				If Empty(dDataMov)
					Help("Cobrança Descontada","A data da operação não foi informada")
					lRet := .F.
				EndIf
			EndIf
			If lRet
				//Gera movimento bancário e atualiza saldo
				GeraE5CD(cBanco,cAgencia,cConta,dDataMov,cHistorico,nValTit,.T.)
				SmAtuSalBco(cBanco, cAgencia, cConta, dDataMov, nValTit, "+")
			EndIf
		EndIf
	EndIf
	
	If lRet
		dbSelectArea( "SEN" )
		RecLock( "SEN",.T. )
		Replace EN_NUM     	With SE1->E1_NUM,;
				EN_PARCELA 	With SE1->E1_PARCELA,;
				EN_TIPO    	With SE1->E1_TIPO,;
				EN_PESSOA  	With SE1->E1_PESSOA,;
				EN_NOME  	With SE1->E1_NOME,;
				EN_SERIE	With SE1->E1_SERIE,;
				EN_BANCO	With SE1->E1_BANCO,;
				EN_AGENCIA  With SE1->E1_AGENCIA,;
				EN_CONTA	With SE1->E1_CONTA,;
				EN_SALDO   	With SE1->E1_SALDO,;
				EN_NUMBOR  	With cNumBor,;
				EN_DATABOR 	With dDataBase,;
				EN_CART    	With "1",;
				EN_CONTRA	With cContrato,;
				EN_MODELO   With cCodMov,;
				EN_FILIAL   With xFilial("SEN"),;
				EN_FILORIG  With cFilOrig,;
				EN_VALCRED  With nValCred //EN_TIPOPAG 	With 	SE1->E1_ESPEC,;
		MsUnlock()
	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ	¿
		//³Uso o dbGoTop para ir para o proximo registro do filtro        	³
		//³o registro atual foi alterado e não pertence mais ao filtro    	³
		//³Rafael Almeida 23/12/2008											³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SE1->(dbGoTop())
		
		lGerou := .T.
	EndIf
EndDo

If !lGerou .And. lAPI
	UserException("Nenhum bordero foi gerado")
EndIf

Return lRet


/*/{Protheus.doc} M260API001
Processa a gravacao do bordero do API Rest

@author Antonio C Ferreira
@since 09/10/2015
@version 1.0

/*/
Function M260API001()

Local nA         := 0
Local lRet       := .T.
Local aJson      := SmRestContent()
Local lAPI       := !( Empty(aJson) )
Local cNumBor    := ""
Local cMarca     := ""
Local aBancoId   := {}
Local cBanco     := ""
Local cAgencia   := ""
Local cConta     := ""
Local cFilOrig   := ""
Local dVencIni   := CtoD(Space(8))
Local dVencFim   := CtoD(Space(8))
Local cTpDesc
Local nValDesc
Local dDtDesc
Local cHistorico := ""
Local cContrato  := ""
Local cCodMov    := ""
Local dDataMov   := CtoD(Space(8))
Local nValCred   := 0
Local aTitulos   := aJson[#"accountreceivableids"]
Local aTitulo1   := {}
Local cRegs      := ""
Local cMensagem  := ""
Local cChave     := ""
Local oModel     := FWLoadModel("SM1M010MVC")
Local oCab       := oModel:GetModel("SE1MASTER")
Local oErr
Local cSituation
Local cPrimInst
Local cSegInst
Local cLocImp
Local cCarteira
Local cEspecie
Local cTpJuros
Local cTpProt
Local nProtDias
Local nPercJuros
Local nDiasJuros
Local nPercMulta
Local nDiasMulta
Local cSacado
Local cCGC
Local cMsgSac
Local cMsgFCom

PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI
PRIVATE aHeadSDE := CriaAhead('SDE','DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5')
PRIVATE aColsSDE := {}
//Carrega variaveis com a definicao default dos tipos de titulos financeiro
CarTpTit()

//VarInfo("aJson",aJson)

//cMarca, lAPI, cBanco, cAgencia, cConta, cHistorico, dDataMov, nValCred, nValTotCD, cNumBor

/*
{
   bankid                   : "MDAxLDAxMjQ0LDAwMDAwNTI2MTc=",
   contract                 : "BANCO DO BRASIL",
   transactioncode          : "01",
   historical               : "Teste de historico",
   operatingdate            : "20151009",
   creditValue             : 50.45,
   accountreceivableids : [
       "MDAwMDA5NjEwLCwyLDAwMDAwMywxLDAxMDE=","MDAwMDA5NjExLCwyLDAwMDM2MCwxLDAxMDE="
   ]
}
*/
ChkFile("SE1")
cMarca   := GetMark(,"SE1","E1_MARCA")

aBancoId := SmParentKey(aJson[#"bankid"], "bank")

cBanco   := aBancoId[1]
cAgencia := aBancoId[2]
cConta   := aBancoId[3]

cContrato  := aJson[#"contract"]
cCodMov    := aJson[#"transactioncode"]
cHistorico := aJson[#"historical"]

cTpDesc  := aJson[#"discountType"]
nValDesc := aJson[#"discountValue"]
dDtDesc  := aJson[#"discountDate"]
If Valtype(dDtDesc) == "C"
	If !Empty(dDtDesc)
		dDtDesc := SToD(dDtDesc)
	EndIf
EndIf

dDataMov   := aJson[#"operatingdate"]

If Valtype(dDataMov) == "C"
	If !Empty(dDataMov)
		dDataMov := SToD(dDataMov)
	EndIf
EndIf

nValCred   := aJson[#"creditValue"]
If nValCred == nil
	nValCred := 0
EndIf

If ValType(nValCred) != "N"
	SMTHROW TYPE "INVALIDREQUEST" ERROR "tipo de creditValue deve ser numérico"
EndIf

cSituation := aJson[#"CNABsituation"]
cPrimInst := aJson[#"1CNABInstruction"]
cSegInst := aJson[#"2CNABInstruction"]
cLocImp := aJson[#"printingLocation"]
cCarteira := aJson[#"wallet"]
cEspecie := aJson[#"kind"]
cTpJuros := aJson[#"typeOfInterest"]
cTpProt := aJson[#"typeOfProtest"]
nProtDias := aJson[#"daysOfProtest"]
nPercJuros := aJson[#"percentageInterestRate"]
nDiasJuros := aJson[#"interestDays"]
nPercMulta := aJson[#"percentageRateFine"]
nDiasMulta := aJson[#"daysRateFine"]
cSacado := aJson[#"drawerGuarantor"]
cCGC := aJson[#"cnpjCpf"]
cMsgSac := aJson[#"receiptWithdrawnMessage"]
cMsgFCom := aJson[#"messageFormCompensation"]



TRY
	If ValType(aTitulos) != "A" .Or. Len(aTitulos) < 1
		cMensagem := "Necessário informar ao menos um título (accountReceivableIds)."
		UserException(cMensagem)
	EndIf

	If Empty(aBancoId[1])
		cMensagem := "Banco (bankId) não informado."
		UserException(cMensagem)
	EndIf
	DbSelectArea("SE1")
	DbSetOrder(1)  //E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE+E1_FILORIG

	For nA := 1 to Len(aTitulos)
		aTitulo1 := SmParentKey(aTitulos[nA],"AccountsReceivable")
		
		DbSelectArea("SE1")

		cChave := xFilial("SE1")+PadR(aTitulo1[1],Len(E1_NUM))+PadR(aTitulo1[2],Len(E1_PARCELA))+PadR(aTitulo1[3],Len(E1_TIPO))+PadR(aTitulo1[4],Len(E1_PESSOA))+PadR(aTitulo1[5],Len(E1_SERIE))+PadR(aTitulo1[6],Len(E1_FILORIG))

		If  !( DbSeek(cChave) )
			cMensagem := STR0071 + cChave  //"Titulo nao encontrado! Chave: "
			UserException(cMensagem)
		EndIf

		If  !( Empty(E1_NUMBOR) )
			cMensagem := STR0072 + cChave //"Bordero ja gerado! Titulo: "
			UserException(cMensagem)
		EndIf

		oModel:SetOperation(MODEL_OPERATION_UPDATE)
		If oModel:Activate()
			If oCab:GetValue("E1_CNAB") != "1" ;
				.Or. oCab:GetValue("E1_BANCO") != cBanco ;
				.Or. oCab:GetValue("E1_AGENCIA") != cAgencia ;
				.Or. oCab:GetValue("E1_CONTA") != cConta
				//
				SetValue(oModel, oCab, "E1_BANCO", cBanco)
				SetValue(oModel, oCab, "E1_AGENCIA", cAgencia)
				SetValue(oModel, oCab, "E1_CONTA", cConta)
				
				If !oCab:SetValue("E1_CNAB", "1", .T.)
					aError := oModel:GetErrorMessage()
					UserException(aError[6] + ". " + aError[7])
				EndIf
			EndIf
			
			SetValue(oModel, oCab, "E1_INSTDES", cTpDesc)
			SetValue(oModel, oCab, "E1_VLRDESC", nValDesc)
			SetValue(oModel, oCab, "E1_DTADESC", dDtDesc)
			SetValue(oModel, oCab, "E1_SITUACA", cSituation)
			SetValue(oModel, oCab, "E1_INSTR1", cPrimInst)
			SetValue(oModel, oCab, "E1_INSTR2", cSegInst)
			SetValue(oModel, oCab, "E1_LOCIMP", cLocImp)
			SetValue(oModel, oCab, "E1_CART", cLocImp)
			SetValue(oModel, oCab, "E1_CART", cCarteira)
			SetValue(oModel, oCab, "E1_ESPEC", cEspecie)
			SetValue(oModel, oCab, "E1_TPJUROS", cTpJuros)
			SetValue(oModel, oCab, "E1_PROST", cTpProt)
			SetValue(oModel, oCab, "E1_DPROST", nProtDias)
			SetValue(oModel, oCab, "E1_TXJUROS", nPercJuros)
			SetValue(oModel, oCab, "E1_DJUROS", nDiasJuros)
			SetValue(oModel, oCab, "E1_TXMULTA", nPercMulta)
			SetValue(oModel, oCab, "E1_DMULTA", nDiasMulta)
			SetValue(oModel, oCab, "E1_SACADO", cSacado)
			SetValue(oModel, oCab, "E1_CGC", cCGC)
			SetValue(oModel, oCab, "E1_MSGSAC", cMsgSac)
			SetValue(oModel, oCab, "E1_MSGFCOM", cMsgFCom)
			
			If oModel:VldData()
				oModel:CommitData()
			Else
				aError := oModel:GetErrorMessage()
				UserException(aError[6] + ". " + aError[7])
				lRet := .F.
				Exit
			EndIf
			oModel:Deactivate()
		Else
			aError := oModel:GetErrorMessage()
			UserException(aError[6] + ". " + aError[7])
			lRet := .F.
			Exit
		Endif
		
		If  !( DbRLock(Recno()) )
			cMensagem := STR0073 //"Nao foi possivel travar o registro para alteracao!"
			UserException(cMensagem)
		EndIf
	
		If  Empty(cFilOrig)
			cFilOrig := E1_FILORIG
		EndIf
	
		dVencIni := If(Empty(dVencIni) .Or. (E1_VENCTO < dVencIni), E1_VENCTO, dVencIni)
		dVencFim := If(Empty(dVencFim) .Or. (E1_VENCTO > dVencFim), E1_VENCTO, dVencFim)
	
		cRegs += StrZero(Recno(),10) + '|'
	
		SE1->E1_MARCA := cMarca
		DbUnLock()

		If  !( DbRLock(Recno()) )  //Mantem travado
			cMensagem := STR0073 //"Nao foi possivel travar o registro para alteracao!"
			UserException(cMensagem)
		EndIf

	Next nA
	
	If lRet
		cRegs := Left(cRegs,Len(cRegs)-1)
	
		DbSelectArea("SE1")
		DbSetOrder(1)  //E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE+E1_FILORIG
	
		cChave  := IndexKey()
		cArqIndex := CriaTrab( Nil,.F. )
	
			cFiltro := 'DTOS(E1_VENCTO) >= "'+ DTOS(dVencIni)+ '" .and. '
			cFiltro += 'DTOS(E1_VENCTO) <= "'+ DTOS(dVencFim)+ '" .and. '
			cFIltro += 'E1_SALDO > 0 .and. E1_NUMBOR == "'+space(Len(E1_NUMBOR))+'" .and. '
			cFiltro += '(E1_BANCO == "'+cBanco+'" .or. E1_BANCO == "'+space(Len(E1_BANCO))+'") .and. '
			cFiltro += '(E1_AGENCIA == "'+cAgencia+'" .or. E1_AGENCIA == "'+space(Len(E1_AGENCIA))+'") .and. '
			cFiltro += '(E1_CONTA = "'+cConta+'" .or. E1_CONTA == "'+space(Len(E1_CONTA))+'") .and. '
			cFiltro += 'E1_TIPO != "9" .and. E1_PROST != " " .and. E1_BAIXA != " " .and. E1_CART != " " .and. '
			cFiltro += 'E1_CNAB == "1" .And. E1_FILIAL == "'+xFilial("SE1")+'" .and. '
			cFiltro += 'E1_FILORIG == "'+cFilOrig+'" .And. '	
			cFiltro += 'E1_STATUS <> "B" .And. ' //Não Inclui Títulos em cobrança descontada
			cFiltro += 'E1_MARCA == "'+cMarca+'" '	
	
		//Filtra conforme o padrao pra utilizar a mesma rotina do padrao.
		IndRegua( "SE1",cArqIndex,cChave,,cFiltro,STR0033) //"Selecionando Registros..."
		If  !( M260PBorde(cMarca, .T./*API*/, cBanco, cAgencia, cConta, cContrato, cHistorico, cCodMov, dDataMov, nValCred, cFilOrig, @cNumBor) )
			cMensagem := STR0074 //"Problema na geracao do bordero"
			UserException(cMensagem)
		Else
			SmRestResponse('{"message":"' + STR0075 + '","id":' + SmTrimJson(cNumBor) + '}') //"Bordero gerado com sucesso!"
		EndIf
	EndIf

CATCH TO oErr
	If IsUserError(oErr)
		Help(2, "Bordero", oErr:Description)
	Else
		ConOut(oErr:ErrorStack)
		SMTHROW TYPE "SERVERERROR" ERROR oErr:Description
	EndIf
	lRet := .F.
ENDTRY

DbSelectArea("SE1")
DbUnLockAll()
Set Filter to

Return lRet


/*/{Protheus.doc} M260API002
Processa a exclusao do bordero pelo API Rest

@author Antonio C Ferreira
@since 15/10/2015
@version 1.0

/*/
Function M260API002(cNumBor)

Local lRet     := .T.
Local cAlias   := ""  //Parametros da mBrowse() como estou reaproveitando o fonte do padrao tenho que passa-los.
Local nReg     := 0
Local nOpcx    := 0
Local lAPI     := .T.
//Local cNumBor  := aJson[#"borderocode"]

/*
{ API
   borderocode              : "000009",
}
*/

lRet := M260Canc(cAlias, nReg, nOpcx, lAPI, cNumBor)

If  lRet
	SmRestResponse('{"message":"' + STR0076 + '"}') //"Bordero excluido com sucesso!"
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M260Num  ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o numero do bordero informado existe           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA260                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260Num(cNumBor)
Local lRetorna := .F.

cNumBor := IIf ( Len(Alltrim(cNumBor)) < 6, StrZero(Val(cNumBor),6), cNumBor )

dbSelectArea( "SEN" )
dbSetOrder( 3 )

If DbSeek(xFilial("SEN")+cNumBor)
		MsgAlert( STR0038 ) //"Bordero ja existente! Use um numero valido."
		lRetorna := .F.
Else
	lRetorna := .T.
EndIf

Return lRetorna

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M260NumC ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o numero do bordero informado existe           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA260                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260NumC(lAPI)
LOCAL lRetorna:= IIF(lAPI, .T., .F.) ,nSavRec,cAlias

Default lAPI := .F.

cAlias:=Alias()
dbSelectArea( "SEN" )
nSavRec := SEN->( RecNo() )
SEN->( dbSetOrder(3) )
SEN->( dbSeek(xFilial("SEN")+ mv_par01,.T. ) )
While mv_par01 == EN_NUMBOR .and. !Eof() .And. SEN->EN_FILIAL == xFilial("SEN")
	If lAPI
		If !M260ChkBor()
			lRetorna := .F.
		EndIf
	Else
	If SEN->EN_CART == "1"
		lRetorna := .T.
		Exit
	Endif
	EndIf
	DbSkip()
EndDO
If !lRetorna .And. !lAPI
	Help(2,"INVBORDERO",STR0039,) //"Bordero Invalido!"
EndIf

dbGoto( nSavRec )
dbSelectArea( cAlias )
Return lRetorna

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M260DATA ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se data final ‚ maior que data inicial            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260Data(dVenIni260,dVenFim260)
Local lRet:=.T.

If dVenFim260 < dVenIni260
	MsgAlert( STR0040 ) //"A data inicial nao pode ser maior que a data final!"
	lRet:=.F.
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M260Canc ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cancela os borderos                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FA260Canc()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260Canc(cAlias, nReg, nOpcx, lAPI, cNumBor)
Local cChave
Local nSavRec 	:= SE1->( Recno() )
Local lDeleta 	:= .F.
Local	aPerg 	:= { {"AMI260" ,"01","Numero do Bordero        ?","Numero do Bordero        ?","Numero do Bordero        ?","mv_ch1","C",6,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""} }

DEFAULT lAPI    := .F.
DEFAULT cNumBor := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CreateSX1( aPerg )
pergunte( "AMI260",.F. )

If  lAPI
	mv_par01 := cNumBor
Else	
	If !( pergunte("AMI260",.T.) )
		Return .T.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se numero do bordero existe.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !( M260NUMC(lAPI) )
	Return .F.
Endif

dbSelectArea( "SEN" )
dbSetOrder( 3 )
dbSeek(xFilial("SEN")+ mv_par01 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Procura os registros que compoem o bordero a ser cancelado   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. SEN->EN_NUMBOR == mv_par01 .And. SEN->EN_FILIAL == xFilial("SEN")
	If SEN->EN_CART == "1"
		
		// Borderos gerados em versao anterior
		cChave := SEN->EN_NUM+SEN->EN_PARCELA+SEN->EN_TIPO+SEN->EN_PESSOA
			
		dbSelectArea( "SE1" )
		dbSetOrder( 1 )
		dbSeek(xFilial("SE1")+ cChave )
		If SE1->E1_SALDO > 0
			lDeleta := .T.
			If lDeleta
				//Exclui movimento e atualiza saldo de Cobrança Descontada
				If(SE1->E1_STATUS=="B")
					DelTitCD()
				EndIf
				RecLock( "SE1" )
				Replace E1_NUMBOR With Space( 6 )
				Replace E1_IDCNAB With ""
				//Para o caso de cobrança descontada
				If(SE1->E1_STATUS=="B")
					SE1->E1_STATUS := " "
				EndIf							
				MsUnlock()
					
				dbSelectArea( "SEN" )
				RecLock( "SEN",.F.,.T. )
				dbDelete()
				MsUnlock()
			Endif
		Endif
	Endif
	dbSelectArea( "SEN" )
  	dbSkip()
 Enddo

If lApi .And. !lDeleta
	Help(2,"INVBORDERO","Não há títulos a serem excluídos para este borderô",) //"Não há títulos a serem excluídos para este borderô"
	Return .F.
EndIf

dbSelectArea( "SE1" )
If nSavRec > 0
	dbGoTo( nSavRec )
Endif

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M260Sis  ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera‡„o do Arquivo de Envio de Titulos a Pagar             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M260Sis()    
Local aAreaOld := GetArea()
LOCAL aSays:={}
LOCAL aButtons:={}
LOCAL nOpca 	:= 0
Local	aPerg := {;
					{ "M1M260" ,"01","Bordero Inicial     ?","Bordero Inicial     ?","Bordero Inicial     ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","" },;
					{ "M1M260" ,"02","Bordero Final       ?","Bordero Final       ?","Bordero Final       ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","" },;
					{ "M1M260" ,"03","Filial de Origem    ?","Filial de Origem    ?","Filial de Origem    ?","mv_ch3","C",04,0,0,"G","","mv_par03","","","","  ","","","","","","","","","","","","","","","","","","","","","FIL" } }

Private xConteudo



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenho da tela WINDOWS         			 						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CreateSX1( aPerg )
Pergunte( "M1M260",.F. )
nOpca := 0
AADD ( aSays, STR0043 ) //"   Esta opcao gera o Arquivo de Comunicacao Bancaria para"
AADD ( aSays, STR0044 ) //"Bordero de Cobranca. Devera ser  informado o  numero do"
AADD ( aSays, STR0045 ) //"Bordero que se quer enviar.
AADD ( aSays, STR0046 ) //""

AADD( aButtons, { 1,.T.,{ |o| nOpca:= 1,o:oWnd:End() } } )
AADD( aButtons, { 2,.T.,{ |o| o:oWnd:End() } } )
AADD( aButtons, { 5,.T.,{ || Pergunte("M1M260",.T. ) } } )
FormBatch( STR0047, aSays, aButtons ) //"Geracao do Arquivo Remessa de Cobranca"

If nOpca == 1         
	If	VldFilial(MV_PAR03)
		If Empty(MV_PAR03)
			Help(2,"Arquivo Remessa de Pagamentos","Parametro de filial em branco.","Escolha uma filial.")
		Else
			aCadFil := FWFilManut( mv_par03 )
			If AllTrim(aCadFil[3][1][4]) == ""
		  		Help(2,"Arquivo Remessa de Cobranca",STR0056,STR0057+AllTrim(aCadFil[2][1]))
			Else
				//Processa( { ||M260GrCbr( "SE1" ) } )
				Processa({||M260CnabRe()} )
			EndIf
		EndIf
	EndIf
Endif
RestArea(aAreaOld)	
Return
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GerCobr  ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera Arquivo Remessa Cobranca                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M260GrCbr( cAlias )
Local aAreaOld := GetArea()
Local lResp		:= .T.
Local lErro 	:= .F.
Local cHeadLote := ""
Local	cDetP   := ""
Local	cDetQ	:= ""
Local	cDetR	:= ""
Local	cDetSA	:= ""
Local	cDetSB	:= ""
Local cTraiLote := ""
Local lFirst    := .T.
Local aAreaSEN  := SEN->( GetArea() )
Local aAreaSE1  := SE1->( GetArea() )
Local aAreaSE4  := {}
Local aArea		:= GetArea()
Local lAchou	:= .F.
Local cChave    := ""
Local nI		:= 0
Local aAreaBord := {}    

Private cArqSaida	:= ""
Private cRLote		:= "000000"
Private cLote		:= "000000"
Private cRegArq		:= "000000"
Private cUltDisco	:= "000000"
Private cNroArq		:= ""
Private cMsgSac		:= ""
Private cMsgFCo		:= ""
Private aMsgSac		:= {}
Private aMsgFCo		:= {}
Private nA				:= 0
Private nSomValLot	:= 0 
Private nValor			:= 0
Private nHdlBco 		:= 0
Private nHdlSaida 	:= 0
Private cBanco,cAgencia,cConta

PRIVATE nSeq       	:= 0
PRIVATE nSomaValor	:= 0
PRIVATE nSomaVlLote	:= 0
PRIVATE nQtdTotTit	:= 0
PRIVATE nQtdTitLote	:= 0
PRIVATE nSomaAcres	:= 0
PRIVATE nSomaDecre	:= 0
PRIVATE nBorderos	:= 0
PRIVATE nTotCnab2	:= 0 // Contador de Lay-out nao deletar 
PRIVATE nLinha		:= 0 // Contador de Linhas nao deletar 
Private nLinhaArq    := 1 

aAreaSE4 := SE4->( GetArea() )
DbSelectArea( "SE4" )
dbSetOrder( 1 )
DbGoTop()

dbSelectArea( "SX6" )
GetMv( "MV_NUMLOTS" )
RecLock( "SX6",.F. )
SX6->X6_CONTEUD := "0000"
msUnlock()

GetMv( "MV_NUMREGL" )
RecLock( "SX6",.F. )
SX6->X6_CONTEUD := "00000"
msUnlock()

DbSelectArea( "SEG" )
dbSetOrder( 1 )
DbGoTop()

DbSelectArea( "SA1" )
dbSetOrder( 1 )
DbGoTop()

DbSelectArea( "SE1" )
dbSetOrder( 1 )
DbGoTop()


dbSelectArea( "SEN" )
dbSetOrder( 3 )
dbSeek(xFilial("SEN")+ mv_par01,.T. )
While !Eof() .And. SEN->EN_NUMBOR <= mv_par02 .And. SEN->EN_FILIAL == xFilial("SEN")
	If SEN->EN_FILORIG == mv_par03
		If SEN->EN_CART == "1"
			cBanco   := EN_BANCO
			cAgencia := EN_AGENCIA
			cConta   := EN_CONTA
			lAchou   := .T.
			lErro	 := .F.
			Exit
		Endif
	Endif
	dbSkip()
Enddo
If !lAchou
	MsgAlert( STR0039 )  //"Bordero Invalido!"
	lErro := .T.
EndIf

//Verifico e posiciono SA6
If !lErro .and. !ExistCpo( "SA6",cBanco+cAgencia+cConta )
	lErro := .T.
Endif

If !lErro
	lResp := AbrePar()  //Abertura Arquivo ASC II
	If !lResp
		lErro := .T.
	Endif
EndIf

If lErro
	SEN->(RestArea(aAreaSEN))
	SE1->(RestArea(aAreaSE1))
	SE4->(RestArea(aAreaSE4))
	RestArea(aArea)
	RestArea(aAreaOld)
	Return .F.
EndIf

lFirst := .T.
dbSelectArea("SEN")
dbSetOrder(3)
ProcRegua(SEN->(LastRec()))
While SEN->(!Eof()) .And. SEN->EN_NUMBOR <= mv_par02 .And. SEN->EN_FILIAL == xFilial("SEN") .And. SEN->EN_FILORIG == mv_par03
	
	cNumBor	:= SEN->EN_NUMBOR
	
	If SEN->(EN_BANCO + EN_AGENCIA + EN_CONTA) != cBanco+cAgencia+cConta
		// Despreza borderos de outros bancos
		SEN->(DbSkip())
		Loop
	Endif
	
	If SEN->EN_CART != "1"
		// Despreza borderos de outras carteiras
		SEN->(DbSkip())
		Loop
	Endif
	
	cHeadLote	:= "B"
	cDetP    	:= "G"
	cDetQ	 	:= "H"
	cDetR	 	:= "J"
	cDetSA	 	:= "N"
	cDetSB	 	:= "O"
	cTraiLote	:= "D"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o Header do Arquivo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFirst
		cRegArq := Soma1( Pad( cRegArq , 6 ), 6 )
		M260Linha("A")
		lFirst := .F.
	Endif
	
	cLote		:= Soma1( Pad( cLote , 6 ), 6 )
	cRLote		:= Soma1( Pad( cRLote , 6 ), 6 )
	cRegArq		:= Soma1( Pad( cRegArq , 6 ), 6 )
	nSomValLot	:= 0
	M260Linha(cHeadLote)


	// Processa um bordero
	While SEN->(!Eof()) .And. SEN->EN_NUMBOR == cNumBor .And. SEN->EN_FILIAL == xFilial("SEN")
		
		aAreaBord := SEN->( GetArea() )      
		
		If SEN->EN_CART != "1"
			// Despreza borderos de outras carteiras
			SEN->(DbSkip())
			Loop
		Endif
		
		cChave := SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE)
		
		SE1->(MsSeek(xFilial("SE1")+cChave))
		
		IncProc( STR0048 + SEN->EN_NUMBOR + STR0049 + SEN->EN_MODELO + STR0050 + SEN->(EN_NUM+EN_PARCELA+EN_TIPO)) //"Bord. num: " # " Mod: " # " Tit: "
		
		If SE1->(Eof())
			SEN->(MsSeek(xFilial("SEN")+IncLast(cNumBor),.T.))
			Exit
		Endif
		
		IF SE1->E1_SALDO == 0
			SEN->(dbSkip())
			Loop
		EndIF
		
		nSomValLot 	+= SE1->E1_SALDO
		nValor		:= SE1->E1_SALDO
		If Empty(SE1->E1_IDCNAB) 
			Reclock("SE1")
		  		SE1->E1_IDCNAB := cUltDisco
			MsUnlock()
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava as linhas de detalhe de acordo com o tipo do bordero ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cRLote	:= Soma1( Pad( cRLote , 6 ), 6 )
		cRegArq	:= Soma1( Pad( cRegArq , 6 ), 6 )
		M260Linha( cDetP )
		cRLote	:= Soma1( Pad( cRLote , 6 ), 6 )
		cRegArq	:= Soma1( Pad( cRegArq , 6 ), 6 )
		M260Linha( cDetQ )
		
		nMult 	:= Posicione("SE1" , 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_TXMULTA")
		nDesc	:= Posicione("SE1" , 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_VLRDESC")
		
     	cRLote	:= Soma1( Pad( cRLote , 6 ), 6 )
		cRegArq	:= Soma1( Pad( cRegArq , 6 ), 6 )
		M260Linha( cDetR )                      

		cMsgSac  := ALLTRIM(Posicione( "SE1" , 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_MSGSAC" ))

		If cMsgSac != ""
			aMsgSac := QuebraEnter( cMsgSac, 100)				
			For nI := 1 To Min( Len( aMsgSac ), 22 )
				nA := nI
				cRLote	:= Soma1( Pad( cRLote , 6 ), 6 )
				cRegArq	:= Soma1( Pad( cRegArq , 6 ), 6 )
				M260Linha( cDetSA )
			Next nI
		EndIf

		cMsgFCo := ALLTRIM(Posicione( "SE1" , 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_MSGFCOM" ))
		
		If cMsgFCo != ""
			aMsgFCo := QuebraEnter( cMsgFCo, 40)
	    	cRLote	:= Soma1( Pad( cRLote , 6 ), 6 )
			cRegArq	:= Soma1( Pad( cRegArq , 6 ), 6 )
			M260Linha( cDetSB )
		EndIf
	
		Reclock("SEN")
	  		SEN->EN_IDCNAB := cUltDisco
		MsUnlock()			
		
		RestArea( aAreaBord )
		
		SEN->(dbSkip())
		
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o trailler de lote ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cRLote	:= Soma1( Pad( cRLote , 6 ), 6 )
	cRegArq	:= Soma1( Pad( cRegArq , 6 ), 6 )
	M260linha(cTraiLote)

	cRLote		:= "000000"
	nSomValLot 	:= 0

	DbSelectArea("SX6")
	DbGoTop()
	GetMv( "MV_NUMREGL" )
	RecLock( "SX6",.F. )
		SX6->X6_CONTEUD := "00000"
	msUnlock()
   
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o trailler de arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRegArq		:= Soma1( Pad( cRegArq , 6 ), 6 )
M260linha("F")   
M260Linha("T")// Rafael Almeida 13/11/2008

GetMv( "MV_NUMLOTS" )
RecLock( "SX6",.F. )
SX6->X6_CONTEUD := "0000"
MsUnlock()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza N£mero do ultimo Disco                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SEG")
dbSetOrder( 1 )
DbGoTop()
If DbSeek(xFilial("SEG")+ cBanco + cAgencia + cConta )
	Reclock("SEG" , .f. )
	Replace EG_ULTDSK With cUltDisco
	MsUnlock()
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha os arquivos Ascii ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("nHdlSaida") == "O"
	nHdlSaida:Close()
EndIf
FCLOSE( nHdlBco )

SEN->(RestArea(aAreaSEN))
SE1->(RestArea(aAreaSE1))
SE4->(RestArea(aAreaSE4))

RestArea(aArea)

MsgAlert( STR0051 + HtmlFName(cArqSaida) )

RestArea(aAreaOld)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260Linha ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava linha do Arquivo Remessa                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M260Linha( cParametro )
Local nLidos := 0
Local nTamArq := 0
Local nTam := 0
Local nDec := 0
Local cConteudo := ""
Local lTemConf := .F.
Local aArea := GetArea()
Local aAreaSEN := SEN->( GetArea() )
Local nPosIni := 1
Local nPosFim := 1
Local cBuffer := ""           
Local cIdLinAtu := ""// 3 Primeiros caracteres para identificar a quebra de linha. Rafael Almeida 01/11/08
Local lGrava    := .F.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Lˆ Arquivo de Parametriza‡„o                                 ³
//³ Alterado para tratar o CNAB do First e do First Santander.	 ³                                         s
//³ Rafael Almeida 12/11/08                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLidos := 0
FSEEK(nHdlBco,0,0)
nTamArq := FSEEK(nHdlBco,0,2)
FSEEK(nHdlBco,0,0)   
FREAD(nHdlBco,@cBuffer,nTamArq)
While nLidos <= nTamArq
	nPosFim := At(CHR(13)+CHR(10),SubStr(cBuffer,nPosIni,nTamArq))
	xBuffer := AllTrim(SubStr(cBuffer,nPosIni,nPosFim-1))
	nPosIni += nPosFim+1  //Descosidera caracter de quebra de linha. Rafael Almeida 07/11/08
	
	If SubStr(xBuffer,3,1) == cParametro  
		nTam := 1+(Val(SubStr(xBuffer,23,3))-Val(SubStr(xBuffer,20,3)))
		nDec := Val(SubStr(xBuffer,26,1))
		cConteudo := SubStr(xBuffer,27,80)
		
		lTemConf := .T.
		
		If Left(xBuffer,3) <> cIdLinAtu .And. !Empty(cIdLinAtu) .And. !(ValType(&cConteudo) == "L") .And. nHdlSaida:nCount > 0
			nHdlSaida:Write(CHR(13)+CHR(10)) 
   		EndIf

		lGrava := M260Grava(nTam,nDec,cConteudo)
		If !lGrava
			Exit
		Endif
		
	Endif
	cIdLinAtu := Left(xBuffer,3)
      
	If nPosFim > 0
		nLidos += nPosFim
	Else      
		nLidos	:= nTamArq + 1
	EndIf
EndDo

RestArea( aAreaSEN )
RestArea( aArea )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AbrePar  ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Abre arquivo de Parametros                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AbrePar()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AbrePar(cBanco, cAgencia, cConta, oWriter)
   
Local aArea      := GetArea()
Local cDirCfg	:= "\CFG_CNAB\"
Local cDirEnvio	:= GetMv("MV_DRCNAB")+ IIF(EMPTY(GetMV("MV_LOCCNAB")), GetEnvServer() , Alltrim(GetMV("MV_LOCCNAB"))) +"\REMESSA\
Local cDirRet 	:= GetMv("MV_DRCNAB")+ IIF(EMPTY(GetMV("MV_LOCCNAB")), GetEnvServer() , Alltrim(GetMV("MV_LOCCNAB"))) +"\RETORNO\
Local cData		:= DtoC(Date()) 
Local cTipArq   := GetMv("MV_TIPCNAB")
Local lAPI      := !Empty(oWriter)

Default cBanco  := cBcoPdr


If  lAPI
	cDirEnvio := "\system\tmptransf\REMESSA\"
	cDirRet   := "\system\tmptransf\RETORNO\"
EndIf

MakeDir2(cDirCfg)
MakeDir2(cDirEnvio)
MakeDir2(cDirRet)

//Deixa o caminho correto para qualquer SO.
cDirCfg 	:= GetSOPath(cDirCfg)
cDirEnvio 	:= GetSOPath(cDirEnvio)
cDirRet 	:= GetSOPath(cDirRet )

If !cTipArq $ "1|2|3|4|5"
	Help(2,"ABREARQ", STR0060,nil)
	Return .F.
Endif

// Obtenção do número sequencial do CNAB, se ultrapassar 999999 retorna ao 000001
cNroArq	:= Posicione("SA6", 1, cBanco + cAgencia + cConta, "A6_NUMCNAB")
If Empty(cNroArq)
	cNroArq	:= GetMv("MV_NROARQ")
EndIF
cNroArq	:= Iif(Val(cNroArq)==999999,"000001",cNroArq)
cNroArq	:= Alltrim(cNroArq)

cArqSaida := cDirEnvio
cData := Left(cData,2) + SubStr(cData,4,2) + Right(cData,2)

Do Case
	Case cTipArq == "1" // Tipo + Data + Seqüencial.
		cArqSaida += "RC" + cData + cNroArq + ".REM"		
	Case cTipArq == "2" // Tipo + Seqüencial.
		cArqSaida += "RC" + cNroArq + ".REM"		
	Case cTipArq $ "3|4" // Tipo + Banco + Seqüencial.
        
		If cTipArq == "3"
			cArqSaida += "RC" + cBanco + cNroArq + ".REM"						
		Else
			cArqSaida += cBanco + cNroArq + ".REM"						
		Endif

	Case cTipArq == "5" // Seqüencial.
		cArqSaida += cNroArq + ".REM"		
EndCase

If !Empty(cBcoPdr)
	cArqEnt := cDirCfg+cBcoPdr+"CE.2RE"
Else
	If  lAPI
		cArqEnt := cDirCfg+cBanco+"CE.2RE"
	Else
		cArqEnt := cGetFile("*.2RE|*.2RE",OemToAnsi(STR0077),,"SERVIDOR"+cDirCfg,.T.,GETF_NOCHANGEDIR,.T.) //"Abrir Arquivo..."
	EndIf
EndIf

IF !FILE(cArqEnt)
	If GetRemoteType() == -1
		SmHelp(2, "NOARQPAR", "Geração de CNAB não suportada para banco " + cBanco + " - " + Posicione("SA6", 1, cBanco + cAgencia + cConta, "A6_NOME"))
	ElseIf !Empty(cBcoPdr)
		Help(2,"NOARQPAR",STR0094,nil)
	Else
		Help(2,"NOARQPAR",STR0095,nil)
	EndIf
	Return .F.
Else
	//Atualização do campo A6_NUMCNAB
	DbSelectArea("SA6")
	dbSetOrder(1)
	If DbSeek(xFilial("SA6")+ cBanco + cAgencia + cConta)
		RECLOCK("SA6", .F.)
		A6_NUMCNAB := Soma1(cNroArq)
		MsUnlock()
	EndIf
	nHdlBco:=FOPEN(cArqEnt,0+64)	
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo Saida                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nHdlSaida := BufferedWriter():New(NVL(oWriter, cArqSaida))

RestArea(aArea)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260Grava ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Rotina de Gera‡„o do Arquivo de Remessa de Comunica‡„o      ³±±
±±³          ³Banc ria p/ Contas a Receber                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260Grava( nTam,nDec,cConteudo )
Local lConteudo := .T., cCampo

While .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Analisa conte£do                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF Empty(cConteudo)
		cCampo := Space(nTam)
	Else
		lConteudo := fa150Orig( cConteudo )
		IF !lConteudo .Or. ValType(xConteudo) == "L"
			Exit
		Else
			IF ValType(xConteudo)="D"
				cCampo := GravaData(xConteudo,.F.)
			Elseif ValType(xConteudo)="N"
				cCampo := Substr(Strzero(xConteudo,nTam,nDec),1,nTam)
			Else
				cCampo := Substr(xConteudo,1,nTam)
			Endif
		Endif
	Endif
	IF Len(cCampo) < nTam  //Preenche campo a ser gravado, caso menor
		cCampo := cCampo+Space(nTam-Len(cCampo))
	Endif
	nHdlSaida:Write(Left(cCampo, nTam))
	Exit
Enddo
Return lConteudo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260DBEVA ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Trata o dbeval para marcar e desmarcar item                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M260DBEVA(ExpN1,ExpD1,ExpD2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Limite de valor para marcar titulos                ³±±
±±³          ³ ExpD1 = Data de vencimento inicial a considerar            ³±±
±±³          ³ ExpD2 = Data de vencimento final a considerar              ³±±
±±³          ³ ExpN1 = Verifica se titulo entrara marcado ou nao          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M260DbEva(nLimite,dVenIni260,dVenFim260)

DbSelectArea("SE1")
dbSeek(xFilial("SE1"))
While !Eof() .And. SE1->E1_FILIAL == xFilial("SE1")
	If SE1->(MsRLock())
		SE1->E1_MARCA := cMarca
		nValor   += E1_SALDO
		nQtdTit++
	Endif
	DbSkip()
End
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260Inver ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inverte as marcacoes do arquivo SE1                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M260Inverte(cMarca,oValor,oQtda,lTudo)
Local nReg := SE1->(Recno())
Local lBxTit := .T.
Default lTudo := .T.

dbSelectArea("SE1")
dbSeek(xFilial("SE1"))

While !Eof() .And. SE1->E1_FILIAL == xFilial("SE1")
	If SE1->(MsRLock())
		IF AllTrim(E1_MARCA) == cMarca
			SE1->E1_MARCA := "  "
			SE1->(MsUnlock())
			nValor   -= E1_SALDO
			nQtdTit--
		Else
			lBxTit := .T.
			SE1->E1_MARCA := cMarca
			If lBxTit
				nValor   += E1_SALDO
				nQtdTit++
			Else
				SE1->E1_MARCA := "  "
				SE1->(MsUnlock())
			Endif
		Endif
		If !lTudo
			Exit
		Endif
	Endif
	dbSkip()
Enddo

nQtdTit:= Iif(nQtdTit<0,0,nQtdTit)
SE1->(dbGoto(nReg))
oValor:Refresh()
oQtda:Refresh()
oMark:oBrowse:Refresh(.t.)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ M260Disp ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe Valores na tela        									 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SMALLERP												   				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260Disp(cMarca,lInverte,oValor,oQtda)
Local lBxTit := .T.

If IsMark("E1_MARCA",cMarca,lInverte)
	If lBxTit
		nValor   += E1_SALDO
		nQtdTit++
	Endif
Else
	nValor   -= E1_SALDO
	nQtdTit--
	nQtdTit:= Iif(nQtdTit<0,0,nQtdTit)
End
oValor:Refresh()
oQtda:Refresh()
oMark:oBrowse:Refresh(.t.)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M260TudoOk³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se dados essenciais foram digitados 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SMALLERP															   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M260TudoOk(oDlg)
Local nX
Local lRet := .T.

For nX := 1 To Len(oDlg:aControls)
	If ValType(oDlg:aControls[nX]) == "O" .And. !Empty(oDlg:aControls[nX]:bValid)
		lRet:=Eval(oDlg:aControls[nX]:bValid)
		If ValType(lRet) != "L"
			lRet := .T.
		Endif
		If !lRet
			Exit // Sai no primeiro campo invalido
		Endif
	Endif
Next

If AllTrim( cBanco ) == "" .OR. AllTrim( cAgencia ) == "" .OR. AllTrim( cConta ) == "" //.or. AllTrim( cContrato ) == ""
	MsgAlert( STR0042 ) //"Preenchimento dos campos Banco/Agencia/Conta e obrigatorio"
	lRet := .F.
EndIf


Return lRet


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcoes genericas para o Banco Santander Banespa    ³
//³                                                    ³
//³Essas funcoes irão preencher os campos "CONTEUDO"   ³
//³do arquivo de formatacao do CNAB - Cobranca do BSB  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260BData ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca campos data SE1 comforme Bordero posicionado         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260BData(cCampo)
Local cRet	:= ""
Local cData	:= ""

cData		:= Dtos(Posicione("SE1",1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),cCampo))
cRet	 	:= Right(cData,2)+SubStr(cData,5,2)+Left(cData,4)

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260CaLtSr³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula lote de servico para o Header do Lote              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260CaLtSr(cTipo)
Local cRet := ""

If cTipo == "H"
	cRet := 	Soma1( Pad( GetMv("MV_NUMLOTS"), 4 ), 4 )
	dbSelectArea( "SX6" )
	DbGoTop()
	GetMv( "MV_NUMLOTS" )
	RecLock( "SX6",.F. )
		SX6->X6_CONTEUD := cRet                                                         
	msUnlock()
ElseIf cTipo == "A"
	cRet := 	GetMv("MV_NUMLOTS")
ElseIf cTipo == "D"
	cRet := 	Soma1( Pad( GetMv("MV_NUMREGL"), 5 ), 5 )
	dbSelectArea( "SX6" )
	DbGoTop()
	GetMv( "MV_NUMREGL" )
	RecLock( "SX6",.F. )
		SX6->X6_CONTEUD := cRet
	msUnlock()
EndIf

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260CvBco ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta Convenio - Empresa / Banco                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260CvBco()
//Local cBco := Posicione( "SE1" , 1 , SEN->( EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE ) , "E1_BANCO" )
Local cAge := Posicione( "SE1" , 1 , SEN->( EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE ) , "E1_AGENCIA" )
//Local cCta := Posicione( "SE1" , 1 , SEN->( EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE ) , "E1_CONTA") 
Local cConv := ""
cConv := Posicione( "SEN" , 1 , SEN->( EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE ) , "EN_CONTRA") 

//Local cDA  := Alltrim( Posicione( "SA6" , 1 , cBco+cAge+cCta , "A6_DVAGE" ) )
//Local cDC  := Alltrim( Posicione( "SA6" , 1 , cBco+cAge+cCta , "A6_DVCTA" ) )
//Local cConv := Posicione( "SE4" , 1 , cBco+cAge+cCta , "E4_CONTRA" )

cAge := StrZero( Val( Alltrim( cAge ) ), 4 )
//cDA  := IIf( cDA == "" , "0" , cDA )
//cCta := STrZero( Val( Alltrim( cCta ) ), 9 )
//cDC  := IIf( cDC == "" , "0" , cDC ) 

cRet := cAge+padl(AllTrim(cConv),11,"0")

Return cRet

///
Function M260SeuNro()
Local cNro  := Alltrim ( SEN->EN_NUM )
Local cParc := Alltrim ( SEN->EN_PARCELA )
Local cTipo := Alltrim ( SEN->EN_TIPO )
Local cPess := Alltrim ( SEN->EN_PESSOA )
Local cSeri := Alltrim ( SEN->EN_SERIE )

cRet := cNro + cParc + cTipo + cPess + cSeri

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260DtGer ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula Data da geracao do arquivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260DtGer()
Local cData := Dtos(Date())
Local cRet  := Right(cData,2)+SubStr(cData,5,2)+Left(cData,4)
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260NrArq ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula numero sequencial do arquivo                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260NrArq(cTipo)
Local cAux
Local cRet
      
cAux := Posicione( "SEG" , 1 , SEN->(EN_BANCO+EN_AGENCIA+EN_CONTA) , "EG_ULTDSK" )

If cTipo == "1"
	If Alltrim(SEN->EN_IDCNAB) == ""
		cUltDisco	:= Soma1( Pad( cAux , 6 ), 6 )
		cRet			:= cUltDisco
	Else
		cUltDisco	:= SEN->EN_IDCNAB
		cRet			:= cUltDisco
	Endif
Else
	If Alltrim(SEN->EN_IDCNAB) == ""
		//cRet	:= Soma1( Pad( cAux , 8 ), 8 )
		cRet	:= Soma1( Padl( cAux , 8, "0" ), 8 ) 
	Else
		cRet	:= StrZero(Val(SEN->EN_IDCNAB),8)
	Endif
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260NrRLot³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna numero de registro no lote                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260NrRLot()
Return cRLote

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260NrLot ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna numero de lotes no arquivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260NrLot()
Return cLote


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260NrRArq³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna numero de registro no arquivo                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260NrRArq()
Return cRegArq

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260SVlLot³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna valor total do saldo do lote                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260SVlLot()
Local cVal := Transform(nSomValLot,"@E 9999999999999999.99")
Local cDes := ""
Local cRet := ""

cDes := Right(cVal,2)
cRet := Left(cVal,16) + cDes
cRet := StrZero(Val(cRet),18)

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260VlTit ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna valor total do saldo do lote                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260VlTit()
Local cVal := Transform(nValor,"@E 9999999999999.99")
Local cDes := ""
Local cRet := ""

cDes := Right(cVal,2)
cRet := Left(cVal,13) + cDes
cRet := StrZero(Val(cRet),15)


Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260BCNPJ ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca CNJP Empresa / Cliente                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260BCNPJ(cTipo)
Local cRet := ""
If cTipo == "1"
	cAux:= Posicione( "SA1" , 1 , SEN->EN_PESSOA , "A1_CGC" )
	cAux:= Alltrim(cAux)
	If Len(cAux) < 14
		cRet := "1"
	Else
		cRet := "2"
	EndIf
ElseIf cTipo == "2"
	cAux:= Posicione( "SA1" , 1 , SEN->EN_PESSOA , "A1_CGC" )
	cAux:= Alltrim(cAux)
	cRet:= StrZero(Val(cAux),15)
ElseIf cTipo == "3"
   //cAux:= Alltrim(CompanyInfo("M0_CNPJ"))
   //cRet:= StrZero(Val(cAux),15)
	aCadFil := FWFilManut( mv_par03 )
	cAux:= AllTrim(aCadFil[3][1][4])
	cRet:= StrZero(Val(StrTran(StrTran(StrTran(cAux,".",""),"/",""),"-","")),15)
EndIf
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M260BAC  ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca Agencia e Conta do Bordero                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260BAC(cTipo)
Local cRet := ""
If cTipo == "A"
	cAux := AllTrim(SEN->EN_AGENCIA)
	cRet := StrZero(Val(cAux),4)
ElseIf cTipo == "DVA"
	cBco := SEN->EN_BANCO
	cAge := SEN->EN_AGENCIA
	cCta := SEN->EN_CONTA
	cRet := Alltrim(Posicione("SA6",1,cBco+cAge+cCta,"A6_DVAGE"))
ElseIf cTipo == "C"
	cAux := AllTrim(SEN->EN_CONTA)
	cRet := StrZero(Val(cAux),9)
ElseIf cTipo == "DVC"
	cBco := SEN->EN_BANCO
	cAge := SEN->EN_AGENCIA
	cCta := SEN->EN_CONTA
	cRet := Alltrim(Posicione("SA6",1,cBco+cAge+cCta,"A6_DVCTA"))
EndIf
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260BcoCob³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca Agencia e Conta de cobranca                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260BcoCob(cTipo)
Local cRet := ""
If cTipo == "A"
	cAge := Posicione( "SE1" , 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_AGENCIA" )
	cRet := StrZero(Val(cAge),4)
ElseIf cTipo == "DVA"
	cBco := Posicione("SE1" ,1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),"E1_BANCO")
	cAge := Posicione("SE1" ,1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),"E1_AGENCIA")
	cCta := Posicione("SE1" ,1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),"E1_CONTA")
	cDV  := Alltrim(Posicione("SA6",1,cBco+cAge+cCta,"A6_DVAGE"))
	cRet := IIf( cDV == "" , "0" , StrZero(Val(cDV),1) )
ElseIf cTipo == "C"
	cCta := Alltrim(Posicione( "SE1" , 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_CONTA" ))
	cRet := StrZero(Val(cCta),9)
ElseIf cTipo == "DVC"
	cBco := Posicione("SE1" ,1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),"E1_BANCO")
	cAge := Posicione("SE1" ,1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),"E1_AGENCIA")
	cCta := Posicione("SE1" ,1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),"E1_CONTA")
	cDV := Alltrim(Posicione("SA6",1,cBco+cAge+cCta,"A6_DVCTA"))
	cRet := IIf( cDV == "" , "0" , StrZero(Val(cDV),1) )
EndIf
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260EndSac³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca Endereco do Sacado da cobranca                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260EndSac(cTipo)
Local cRet := ""
If cTipo == "1"
	cRet := Posicione( "SA1" , 1 , SEN->EN_PESSOA , "A1_END" )
ElseIf cTipo == "2"
	cRet := Posicione( "SA1" , 1 , SEN->EN_PESSOA , "A1_BAIRRO" )
ElseIf cTipo == "3"
	cRet := Posicione( "SA1" , 1 , SEN->EN_PESSOA , "A1_CEP" )
	cRet := Left(cRet,5)
ElseIf cTipo == "4"
	cRet := Posicione( "SA1" , 1 , SEN->EN_PESSOA , "A1_CEP" )
	cRet := Right(cRet,3)
ElseIf cTipo == "5"
	cRet := Posicione( "SA1" , 1 , SEN->EN_PESSOA , "A1_MUN" )
ElseIf cTipo == "6"
	cRet := Posicione( "SA1" , 1 , SEN->EN_PESSOA , "A1_EST" )
EndIf
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260Descto³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca informacoes de descontos da cobranca                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260Descto(cTipo)
Local cRet
Local cData
Local cVal
Local cDes
Local nVal

If cTipo == "1"
	cRet := Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_INSTDES" )
	cRet := IIf( Alltrim(cRet) == "" , "0" , cRet )
ElseIf cTipo == "2"
	cTip := Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_INSTDES" )
	nVal := Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_VLRDESC" )
	If cTip $ "1|3|4"
		cVal := Transform(nVal,"@E 9999999999999.99")
		cDes := Right(cVal,2)
		cRet := Left(cVal,13) + cDes
		cRet := StrZero(Val(cRet),15)	
	ElseIf cTip == "2"
		cVal := Transform(nVal,"@E 9999999999.99999")
		cDes := Right(cVal,5)
		cRet := Left(cVal,10) + cDes
		cRet := StrZero(Val(cRet),15)	
	Else
		cRet := "000000000000000"
	EndIf
ElseIf cTipo == "3"
	cTip := Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_INSTDES" )
	If cTip == "0"
		cRet		:= Iif( Alltrim(cRet) == "" , "00000000" , cRet )
	Else
		cData		:= Dtos(Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_DTADESC" ))
		cRet	 	:= Right(cData,2)+SubStr(cData,5,2)+Left(cData,4)
		cRet		:= Iif( Alltrim(cRet) == "" , "00000000" , cRet )
	EndIf
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260Juros ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260Juros(cTipo)
Local cRet
Local cVal
Local cDes
Local cTip
Local nVal
Local nVlT

If cTipo == "1"
	cAux := Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_TPJUROS" )
	If Alltrim(cAux) == ""
		cRet := "3"
	Else
		cRet := "1"
	EndIf
ElseIf cTipo == "2"
	cTip := Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_TPJUROS" )
	nVal := Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_TXJUROS" )
	nVlT := Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_SALDO"   )
	If cTip $ "1"
		nVal := nVal / 100
		nVal := nVlT * nVal
		cVal := Transform(nVal,"@E 9999999999999.99")
		cDes := Right(cVal,2)
		cRet := Left(cVal,13) + cDes
		cRet := StrZero(Val(cRet),15)	
	ElseIf cTip == "2"
		nVal := ( nVal / 100 ) / 30
		nVal := nVlT * nVal
		cVal := Transform(nVal,"@E 9999999999999.99")
		cDes := Right(cVal,2)
		cRet := Left(cVal,13) + cDes
		cRet := StrZero(Val(cRet),15)	
	Else
		cRet := "000000000000000"
	EndIf
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260VlrIOF³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260VlrIOF()
Local nVal := Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_VLRIOF" )
Local cVal := Transform(nVal,"@E 9999999999999.99")
Local cDes := Right(cVal,2)
Local cRet := Left(cVal,13) + cDes

cRet := StrZero(Val(cRet),15)	

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260VlrAbt³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260VlrAbt()
Local nVal := Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_VLRABAT" )
Local cVal := Transform(nVal,"@E 9999999999999.99")
Local cDes := Right(cVal,2)
Local cRet := Left(cVal,13) + cDes

cRet := StrZero(Val(cRet),15)	

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260CodPro³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260CodPro()
Local cRet := ""//Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_PROST" )
Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260CodBx ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260CodBx()
Local cRet := Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_BAIXA" )
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260SacAva³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260SacAva(cTipo)
Local cRet := ""

If cTipo == "1"
	cCNPJ := ALLTRIM(Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_CGC" ))
	If Len(cCNPJ) > 0 .and. Len(cCNPJ) < 14
		cRet := "1"
	ElseIf Len(cCNPJ) == 14
		cRet := "2"
	Else
		cRet := "0"
	EndIf
ElseIf cTipo == "2"
	cRet := ALLTRIM(Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_CGC" ))
	cRet := StrZero( Val( cRet ) , 15 )
	If Alltrim(cRet) == ""
		cRet := "000000000000000"
	EndIf
ElseIf cTipo == "3"
	cRet := ALLTRIM(Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_SACADO" ))
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M260Multa ³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca Informacoes de valores da multa da cobranca           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260Multa(cTipo)
Local cRet
Local cData
Local cVal
Local cDes
Local dData
Local nDias
Local nVal

If cTipo == "1"
	nVal := Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_TXMULTA" )
	If nVal == 0
		cRet := "0"
	Else
		cRet := "1"
	EndIf
ElseIf cTipo == "2"
	nVlT := Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_SALDO"   )
	nVal := Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_TXMULTA" )
	nVal := nVal / 100
	nVal := nVlt * nVal
	cVal := Transform(nVal,"@E 9999999999999.99")
	cDes := Right(cVal,2)
	cRet := Left(cVal,13) + cDes
	cRet := StrZero(Val(cRet),15)	
ElseIf cTipo == "3"
	nDias		:= Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_DTADESC" )
	dData		:= Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_VENCREA" )
	dData		:= dData + nDias
	CData		:= DtoS(dData)
	cRet	 	:= Right(cData,2)+SubStr(cData,5,2)+Left(cData,4)
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240NumBco³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca Codigo de Barra do Titulo                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260Dias(cTipo)
Local nDias := 0
Local cRet	:= ""

If cTipo == "2"
	nDias := Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_DBAIXA" )
	cAux	:= Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_BAIXA" )
	If cAux == "2"
		cRet := "000"
	Else
		cRet	:= StrZero( nDias, 3 )
	Endif
ElseIf cTipo == "1"
	nDias := 0 //Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_DPROST" )
	cAux  := "0" //Posicione( "SE1", 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_PROST" )
	If cAux == "0"
		cRet := "00"
	Else
		cRet	:= StrZero( nDias, 2 )
	EndIf
EndIf

Return cRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260LinImp³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Soma linha a ser impressa nas mensagens do Seg.S           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260LinImp()
Local cRet:= StrZero(nA,2)
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260TipCob³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Soma linha a ser impressa nas mensagens do Seg.S           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260TipCob()
Local cTipoCob := "" //Posicione( "SE1" , 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_CART" )
Local cRet 		:= ""

If cTipoCob $ "1/2"
	cRet := "1"
Else
	cRet := "3"
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M260ForCob³ Autor ³ Bianca Massarotto     ³ Data ³ 03/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Soma linha a ser impressa nas mensagens do Seg.S           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260ForCob()
Local cTipoCob := ""//Posicione( "SE1" , 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_CART" )
Local cRet 		:= ""

If cTipoCob == "1"
	cRet := "2"
Else
	cRet := "1"
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240NumBco³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Nosso Numero (numero banco)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260NumBco()
Local cNum := ALLTRIM(Posicione( "SE1" , 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E1_NUMBCO" ))
Local cDig := ""
Local cRet := ""
Local nI   := 0
Local nTam := Len(cNum)
Local nNum := 0
Local nMul := 0
Local nResp:= 0
Local nMod := 0

If cNum != ""
	nI := 2
	While nTam >= 1
		nNum := Val(SubStr(cNum,nTam,1))
		nMul := nNum * nI
		nResp += nMul
		
		nTam--
		nI++
	End
	nMod := Mod(nResp,11)
	If nMod == 1 .Or. nMod == 0
		cDig := "0"
	Else
		nDig := 11 - nMod
		cDig := Transform(nDig,"@E 9")
	EndIf
	cRet := cNum + cDig
	cRet := StrZero(Val(cRet),13)
Else
	cRet := StrZero( 0 , 13 )
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240MsgBol³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Mensagens Boleto (Ficha de compensacao e Ficha Sacado)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240MsgBol(cTipo, nB)
Local cRet := ""

If cTipo == "1"
	cRet := aMsgSac[nA]
ElseIf cTipo == "2"
	If Len( aMsgFCo )  >= nB
		cRet := aMsgFCo[nB]
	Else
		cRet := ""
	EndIf
EndIf
                     
Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³   IncLast³ Autor ³ Rodrigo Aquino        ³ Data ³ 20/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Criacao da nova funcao para o First - replica do padrao     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION IncLast( cString )                              

Local cLeft    := LEFT(cString, LEN(cString)-1)
Local cLastChr := CHR(ASC(RIGHT(cString,1))+1)

If ! ( CHR(ASC(RIGHT(cString,1))) $ "Z/z/9" )	//	Se o ultimo caracter nao for "Z", "z" e "9"
	cLeft	+= cLastChr							//	Incrementa um
Else
	If CHR(ASC(RIGHT(cString,1))) == "9"
		cLeft	+= "A"
	ElseIf CHR(ASC(RIGHT(cString,1))) == "Z"
		cLeft	+= "a"
	ElseIf CHR(ASC(RIGHT(cString,1))) == "z"
		cLeft	:= Soma1(cString)
	Endif
EndIf	

RETURN(cLeft)     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QuebraEnter ºAutor ³Raphael Zampieri   º Data ³  31/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Quebra o Texto de acordo com tamanho informado 				  º±±
±±º          ³devolvendo um array com a string quebrada                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QuebraEnter(cTexto, nTamanho)
Local aString := {}
Local cTexto2 := cTexto
Local nPosAnt
Local lret := .T. 
Local nPosEspaco := 0

While lret 
	If (At(chr(13),Substr(cTexto2,1,nTamanho)) <= nTamanho) .And. (At(chr(13),Substr(cTexto2,1,nTamanho)) > 0)
		nPosAnt := At(chr(13),cTexto2)
		aAdd(aString,Substr(cTexto2,1,nPosAnt-1))
		cTexto2 := Substr(cTexto2,nPosAnt+1,Len(cTexto2)-1)
	Else                                       
		If Len(cTexto2) < nTamanho
			//aAdd(aString,Substr(cTexto2,1,Len(cTexto2)))
		Else
			If Substr(cTexto2,nTamanho,1) == " "
				aAdd(aString,Substr(cTexto2,1,nTamanho))
				cTexto2 := Substr(cTexto2,nTamanho+1,Len(cTexto2))
			Else
				nPosEspaco := Rat(" ",Substr(cTexto2,1,nTamanho))
			   	If nPosEspaco > 0
					aAdd(aString,Substr(cTexto2,1,nPosEspaco))
					cTexto2 := Substr(cTexto2,nPosEspaco+1,Len(cTexto2))
			   	Else  
			   	aAdd(aString,Substr(cTexto2,1,nTamanho))  //linha modificada
					if Substr(cTexto2,nTamanho+1,1) == chr(13)
						cTexto2 := Substr(cTexto2,nTamanho+3,Len(cTexto2))			   						
					Else
						cTexto2 := Substr(cTexto2,nTamanho+1,Len(cTexto2))			   	
					End if
	   	   		EndIf	
			EndIf
		EndIf		
	EndIf
   	If (At(chr(13),cTexto2) == 0 .and. Len(cTexto2) <= nTamanho) 
		aAdd(aString,Substr(cTexto2,1,Len(cTexto2)))
      	lret := .F.
	Else
		lret := .T.   		
	EndIf
EndDo
Return aString  
  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QuebraEnter ºAutor ³Raphael Zampieri   º Data ³  31/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Quebra o Texto de acordo com tamanho informado 				  º±±
±±º          ³devolvendo um array com a string quebrada                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Importante: A função quebraentrer deste arquivo nao está contemplando a quebra de 
linha no espaço antes do centesimo ou quadragezimo caractere - passado pela variavel nTamanho.
A funcao pega um texto e quebra o mesmo em 100 linhas de 100, ou 40 em 40 a nao ser que o usuário 
tenha dado um enter antes disso... nesse caso ele quebra exatamente no enter.

Function QuebraEnter(cTexto, nTamanho)
Local aString := {}
Local cTexto2 := cTexto
Local nPosAnt
Local lret := .T.

While lret 
	If (At(chr(13),Substr(cTexto2,1,nTamanho)) <= nTamanho) .And. (At(chr(13),Substr(cTexto2,1,nTamanho)) > 0)
		nPosAnt := At(chr(13),cTexto2)
		aAdd(aString,Substr(cTexto2,1,nPosAnt-1))
		cTexto2 := Substr(cTexto2,nPosAnt+1,Len(cTexto2)-1)
	Else                                       
		If Len(cTexto2) < nTamanho
			aAdd(aString,Substr(cTexto2,1,Len(cTexto2)))
			cTexto2 := 0
		Else
			aAdd(aString,Substr(cTexto2,1,nTamanho))
			cTexto2 := Substr(cTexto2,nTamanho+1,Len(cTexto2))
		EndIf		
	EndIf
   If (At(chr(13),cTexto2) == 0 .and. Len(cTexto2) <= nTamanho) 
		aAdd(aString,Substr(cTexto2,1,Len(cTexto2)))
      lret := .F.
   else
		lret := .T.   		
	EndIf
EndDo
Return aString
*/


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M260CnabRe³ Autor ³ Rafael O. de Almeida ³ Data ³ 13/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera Arquivo Remessa Cobranca                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/             
Function M260CnabRe()

Local aAreaOld    := GetArea()
Local aAreaSe1    := SE1->(GetArea())
Local aAreaSen    := SEN->(GetArea())
Local aAreaSe4    := SE4->(GetArea())
Local aAreaSA2    := SA2->(GetArea())
Local aMsgErr     := {}

Local cBanco      := ""
Local cAgencia    := ""
Local cConta      := ""
Local cSubConta   := ""
Local xBanco      := ""  //Variveis utilizadas pela API
Local xAgencia    := ""
Local xConta      := ""
Local cNumBor     := ""
Local nXi         := 1
Local nXj         := 0

Local lFirst      := .T.

Local aJson       := SmRestContent()
Local lAPI        := !( Empty(aJson) )
Local aBordero    := {}
Local aIgnorados  := {}
Local cDrive      := ""
Local cDir        := ""
Local cNome       := ""
Local cExt        := ""

Local cRetorno1   := ""
Local cRetorno2   := ""
Local cRetorno3   := ""
Local cTitulos    := ""
Local cBorderos   := ""
Local nHandle     := 0
Local nTam        := 0
Local cDadosArq   := ""
Local cBuffer     := ""
Local cJsonTitulo := ""
Local lRet        := .F.
Local oMemWriter
Local aHelp

Private nHdlBco     := 0
Private nHdlSaida   := 0

Private cArqSaida   := ""
Private cUltDisco   := "" 
Private nSeq        := 0
Private nSomaValor  := 0
Private nSomaVlLote := 0
Private nQtdTotTit  := 0
Private nQtdTitLote := 0
Private nSomaAcres  := 0
Private nSomaDecre  := 0
Private nBorderos   := 0
Private nTotCnab2   := 0 // Contador de Lay-out nao deletar
Private nLinha      := 0 // Contador de Linhas nao deletar
Private nLinhaArq   := 1

/*Variaveis usadas no arquivo de configuração.*/
Private nNumLote    := 1 //Numero do Lote.
Private nNumReg     := 0 //Numero do registro.
Private nQtdLote    := 0 //Quantidade de Lotes no arquivo.
Private nQtdRegLot  := 0 //Quantidade de registros no lote.
Private nQtdRegArq  := 1 //Quantidade de registros no arquivo.
Private nVlrTotLot  := 0 //Valor total dos titulo no lote.
Private nVlrTotArq  := 0 //Valor total dos titulo no arquivo.
Private aLinhasBlq  := {}//Array com as linhas que não devem ser processadas no arquivo.
Private aLinDet     := {}
Private nNumRegLot  := 0
Private lCnabOk     := .T.
Private cBcoPdr     := AllTrim(GetMv("MV_BANCO"))
Private cArqEnt     := ""

If  lAPI

	Private xConteudo  //Declara para a API funcionar

	//Repassa os parametros da API
	mv_par01     := aJson[#"initialborderoid"]
	mv_par02     := aJson[#"finalborderoid"]
	aParamBankId := SmParentKey(aJson[#"parametersBankid"], "parametersBank")

	xBanco    := aParamBankId[1]
	xAgencia  := aParamBankId[2]
	xConta    := aParamBankId[3]
	cSubConta := aParamBankId[4]
	
	/* API
	
	Parametros:
	{
	   initialborderoid         : "000001",
	   finalborderoid           : "000100",
	   parametersBankid         : "MDAxLDAxMjQ0LDAwMDAwNTI2MTcsMDAx"  //001,01244,0000052617,001
	}
	Resultado:
	{
		filaName: "",
		fileCOntent: "",
		items:[
			{
				borderoId: "",
				accountReceivableIds: [
					"", "", ""
				]
			}
		],
		ignoredBorderoIds:["", ""]
	}
*/

	If  Empty(xBanco) .Or. Empty(xAgencia) .Or. Empty(xConta) .Or. Empty(cSubConta)
		Help(2,"Sub-Conta",STR0078,nil) //"Parametros referente a Sub-Conta nao recebidos!"
		Return .F.
	EndIf
	
EndIf

dbSelectArea("SX6")
GetMv( "MV_NUMLOTS")
RecLock("SX6",.F.)
SX6->X6_CONTEUD := "0000"
MsUnlock()

GetMv("MV_NUMREGL")
RecLock("SX6",.F.)
SX6->X6_CONTEUD := "00000"
MsUnlock()

dbSelectArea("SAZ")
dbSetOrder(1)

dbSelectArea("SE4")
dbSetOrder(1)

dbSelectArea("SEG")
dbSetOrder(1)

dbSelectArea("SA1")
dbSetOrder(1)

dbSelectArea("SE1")
dbSetOrder(1)

dbSelectArea("SA6")
dbSetOrder(1)

dbSelectArea("SEN")
dbSetOrder(3)
dbSeek(xFilial("SEN")+ mv_par01,.T.)

If lApi
	oMemWriter  := MemoryWriter():New()
EndIf

While SEN->( !Eof() .And. (EN_NUMBOR <= mv_par02) .And. (EN_FILIAL == xFilial("SEN")) )   

	/*Despreza borderos de outras carteiras*/
	If  (SEN->EN_CART != "1")
		SEN->(DbSkip())
		Loop
	Endif

	/*Na API, ignora bordero de banco diferente do parametro recebido.*/
	If  lAPI .And. SEN->( (EN_BANCO <> xBanco) .And. (EN_AGENCIA <> xAgencia) .And. (EN_CONTA <> xConta) )
		SEN->(DbSkip())
		Loop
	EndIf

	/*Verifica se o arquivo foi aberto corretamente.*/    
	If  (nHdlBco <= 0) .And. !( SEN->(AbrePar(EN_BANCO, EN_AGENCIA, EN_CONTA, oMemWriter)) )
		aAdd(aMsgErr,STR0079) //"Erro ao abrir o arquivo de configuração."

		lCnabOk := .F.  
		Exit
	EndIf

	/*Valida o se o banco do bordero é o mesmo do layout escolhido*/
	If !(SubStr(cArqEnt,11,3) == SEN->EN_BANCO)
		Help(2,"CNABCONF", STR0080+Chr(13)+Chr(10)+; //"Arquivo de configuração diferente do banco do bordero:"
							  STR0081+SubStr(cArqEnt,11,3)+; //"Arquivo para o banco: "
							  STR0082+SEN->EN_BANCO, nil) //"Banco do bordero: "

		If  !( lAPI )
			MsgStop(STR0083+SEN->EN_NUMBOR+Chr(13)+Chr(10)+; //"Não foi possível gerar o CNAB a partir do bordero: "
					 STR0084) //"Os borderos anteriores foram gerados normamente"

			If !( Empty(cBcoPdr) )
				MsgStop(STR0085+"MV_BANCO") //"Verifique o parametro "
			EndIf
		EndIf

		lCnabOk:= .F.
		Exit
	EndIf

	/*Ignora bordero de banco diferentes.*/
	If  SEN->( (cBanco <> EN_BANCO) .And. (cAgencia <> EN_AGENCIA) .And. (cConta <> EN_CONTA) )
		If  lAPI .And. Empty(cBanco) .Or.;
			!( lAPI ) .And. MsgYesNo(STR0086+SEN->(EN_BANCO+EN_AGENCIA+EN_CONTA)) //"Deseja gerar CNAB para a conta: "
			cBanco		:= SEN->EN_BANCO
			cAgencia	:= SEN->EN_AGENCIA
			cConta		:= SEN->EN_CONTA 

			If  !( lAPI ) //Nao executa o dialogo de subconta para a API
				/*Escolhe a sub-conta no parametros de banco.*/
				cSubConta := SmParBanco(cBanco,cAgencia,cConta)
				If  Empty(cSubConta)
					Help(2,"Sub-Conta",STR0087+cBanco+"/"+cAgencia+"/"+cConta, STR0088) //"Não existe sub-conta para esta conta: "##"Cadastre a Sub-Conta!"

					nHdlSaida:Close(.T.)
					FClose(nHdlBco)
				
					RestArea(aAreaSe1)
					RestArea(aAreaSe4)
					RestArea(aAreaSen)
					RestArea(aAreaOld)
					Return .F.
				EndIf
			EndIf

			/*Atualiza o ultimo disco.*/
			dbSelectArea("SEG")
			dbSeek(xFilial("SEG")+cBanco+cAgencia+cConta+cSubConta)
			If SEG->(!Eof())			
				cUltDisco := StrZero(Val(SEG->EG_ULTDSK)+1,6)
				RecLock("SEG",.F.)  
				SEG->EG_ULTDSK := cUltDisco
				SEG->(MsUnlock())
			EndIf

		Else
			If  lAPI .Or. MsgYesNo(STR0089) //"Deseja continuar?"
				If  lAPI .And. Empty(Ascan(aIgnorados, SEN->EN_NUMBOR))
					aadd(aIgnorados, SEN->EN_NUMBOR)  //Somente o numero dos borderos nao processados
				EndIf
				SEN->(dbSkip())
				Loop
			Else
				Exit
			EndIf
		EndIf
	
	EndIf

	/*Verifica se existe o banco cadastrado*/
	SA6->( dbSeek(xFilial("SA6")+SEN->(EN_BANCO+EN_AGENCIA+EN_CONTA)) )
	If SA6->(Eof())
		aAdd(aMsgErr,STR0090+SEN->(EN_BANCO+EN_AGENCIA+EN_CONTA)) //"Banco não cadastrado: "
		If  lAPI .And. Empty(Ascan(aIgnorados, SEN->EN_NUMBOR))
			aadd(aIgnorados, SEN->EN_NUMBOR)  //Somente o numero dos borderos nao processados
		EndIf
		SEN->(dbSkip())
		Loop
	EndIf

	SE1->( dbSeek(xFilial("SE1")+SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE)) )

	If  SE1->( !Eof() .And. (E1_SALDO > 0) ) 
		SA1->( dbSeek(xFilial("SA1")+SE1->E1_PESSOA) )
		If  (cNumBor <> SEN->EN_NUMBOR)
			If lFirst
				SmGerCnab("0H")
				SmGerCnab("1H")
				lFirst := .F.
				nLinha++
				If !lCnabOK
					Exit
				EndIf
			Else
				SmGerCnab("1T")
				nNumLote++
				nNumRegLot:=0
				SmGerCnab("1H")
				If !lCnabOK
					Exit
				EndIf
			EndIf
			cNumBor := SEN->EN_NUMBOR
			nSeq++
			nSomaVlLote += SE1->E1_SALDO
			nQtdTitLote++
			nQtdLote++
			nNumReg := 0
			nQtdRegLot := 0
			nVlrTotLot := 0
		EndIf

		nNumReg++
		nQtdRegLot++
		//nQtdRegArq++
		nVlrTotLot += SE1->E1_SALDO
		nVlrTotArq += SE1->E1_SALDO

		nSomaValor += SE1->E1_SALDO
		nQtdTotTit++
		nTotCnab2++
		nLinha++

		nMult   := SE1->E1_TXMULTA
		nDesc   := SE1->E1_VLRDESC
		cMsgSac := SE1->E1_MSGSAC

		/*Grava as linhas de detalhe. Rafael Almeida*/
		For nXi:= 1 To Len(aLinDet)
			If aScan(aLinhasBlq,aLinDet[nXi])== 0
				nNumRegLot++
			EndIf
			SmGerCnab(aLinDet[nXi])
			If !lCnabOK
				Exit
			EndIf
			nQtdRegLot++
		Next
		If !lCnabOK
			Exit
		EndIf

		If  Empty(SE1->E1_IDCNAB)
			Reclock("SE1",.F.)
			SE1->E1_IDCNAB := cUltDisco
			MsUnlock()
		Endif

		If  lAPI
			nXi := Ascan(aBordero, {|x| x[1] == SEN->EN_NUMBOR })
			cJsonTitulo := SEN->( SmRestKeyId({'EN_NUM','EN_PARCELA','EN_TIPO','EN_PESSOA','EN_SERIE','EN_FILORIG'}) )
			If  (nXi <= 0)
				aadd(aBordero, {SEN->EN_NUMBOR, {cJsonTitulo}})
			Else
				aadd(aBordero[nXi][2], cJsonTitulo)
			EndIf
		EndIf
	EndIf

	SEN->(dbSkip())
EndDo

If  !( lFirst )
	nLinha++
	SmGerCnab("1T")
	SmGerCnab("0T")
EndIf

If  (Type("nHdlSaida") == "O")
	nHdlSaida:Close()
EndIf
FClose(nHdlBco)

If  lAPI
	cRetorno1 := '{ "fileName" : !fileName!, "fileContent" : "!fileContent!", "fileMD5" : "!fileMD5!", "items" : [!items!], "ignoredBorderoIds" : !ignoredBorderoIds! }'
	cRetorno2 := '{ "borderoId" : !borderoId!, "accountReceivableIds" : !accountReceivableIds! }'
	cRetorno3 := ''

	For nXi := 1 to Len(aBordero)
		cRetorno3 += If(nXi > 1, ",", "") + cRetorno2
		cRetorno3 := StrTran(cRetorno3, "!borderoId!", SmTrimJSon(aBordero[nXi][1]))
		cRetorno3 := StrTran(cRetorno3, "!accountReceivableIds!", SmTrimJSon(aBordero[nXi][2]))
	Next nXi

	SplitPath( cArqSaida, @cDrive, @cDir, @cNome, @cExt )

	cRetorno1 := StrTran(cRetorno1, "!items!"            , cRetorno3)
	cRetorno1 := StrTran(cRetorno1, "!fileName!"         , SmTrimJSon(cNome+cExt))
	cRetorno1 := StrTran(cRetorno1, "!ignoredBorderoIds!", SmTrimJSon(aIgnorados))

	cDadosArq := oMemWriter:GetData()

	If  Empty(cDadosArq)
		aHelp := FWGetUltHlp()
		If Empty(aHelp) .or. Len(aHelp) < 3
			FWFreeObj(aHelp)
		Help(2,"OPENERRO","Arquivo não pôde ser gerado!",nil) //"Erro de reabertura do arquivo gerado!"
		EndIf
	Else
		//Leitura do arquivo CNAB e transmissão do conteudo via Json.
		cDadosArq := Encode64(cDadosArq)

		cRetorno1 := StrTran(cRetorno1, "!fileMD5!", MD5(cDadosArq, 2))
		cRetorno1 := StrTran(cRetorno1, "!fileContent!", cDadosArq)

		SmRestResponse(cRetorno1)

		lRet := .T.

	EndIf
Else
	If  lCnabOk
		MsgAlert( STR0051 + HtmlFName(cArqSaida) )
	Else
		MsgAlert( STR0091 + HtmlFName(cArqSaida) ) //"O arquivo gerado pode conter erros verifique seu arquivo de configuração de acordo com as mensagens informadas: "
	EndIf
	lRet := .T.
EndIf


RestArea(aAreaSA2)
RestArea(aAreaSe1)
RestArea(aAreaSe4)
RestArea(aAreaSen)
RestArea(aAreaOld)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM1M260   ºAutor  ³Microsiga           º Data ³  07/28/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui o Bordero selecionado                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Contas a Receber/Bordero                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M260Exclui() 

Local lAPI   := !( Empty(SmRestContent()) )
Local lRet   := .F.
Local cChave := ""
Local cSeek  := SE1->(E1_NUMBOR+E1_PESSOA+E1_NUM+E1_PARCELA+E1_TIPO+E1_SERIE+E1_FILORIG)
Local lDelInfBor := .F.

dbSelectArea("SEN")
dbSetOrder(3)
dbSeek(xFilial("SEN")+cSeek)

If  !( Empty(SE1->E1_NUMBOR) )

	If  lAPI .Or. MsgNoYes(STR0067,STR0068) //"Deseja excluir título do Borderô?"

		If  SE1->( (E1_VALOR == E1_SALDO) .And. (E1_STATUS <> "1") .And. !( Empty(E1_NUMBOR) ) )
			If !lAPI
				lDelInfBor := MsgNoYes("Deseja excluir as informações do banco " + SE1->E1_BANCO + " do título?",STR0068)
			EndIf
			While !( Eof() ) .And. (EN_NUMBOR+EN_PESSOA+EN_NUM+EN_PARCELA+EN_TIPO+EN_SERIE+EN_FILORIG == cSeek) .And. ;
									  (EN_FILIAL == xFilial("SEN"))

				// Borderos gerados em versao anterior
				cChave := (EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE+EN_FILORIG)

				Begin Transaction	
				dbSelectArea("SE1")
				dbSetOrder(1)
				dbSeek(xFilial("SE1")+cChave)

				If  (SE1->E1_SALDO > 0)

					lDeleta := .T.

					//Exclui movimento e atualiza saldo de Cobrança Descontada
					If  (SE1->E1_STATUS=="B")
						DelTitCD()
					EndIf

					If lDeleta
						RecLock("SE1")
						Replace E1_NUMBOR With Space(6)
						Replace E1_IDCNAB With ""
						If lDelInfBor
							SE1->E1_CNAB	  := "2"
							SE1->E1_BANCO   := Space(3)
							SE1->E1_AGENCIA := Space(5)
							SE1->E1_CONTA   := Space(10)
							SE1->E1_NUMBCO  := Space(15)
							SE1->E1_SITUACA := Space(1)
							SE1->E1_INSTR1  := Space(2)
							SE1->E1_INSTR2  := Space(2)
							SE1->E1_LOCIMP  := Space(1)
							SE1->E1_CART    := Space(2)
							SE1->E1_ESPEC   := Space(2)
							SE1->E1_DTADESC := CTOD("  /  /  ")
							SE1->E1_VLRABAT := 0
							SE1->E1_VLRIOF  := 0
							SE1->E1_INSTDES := Space(1)
							SE1->E1_VLRDESC := 0
							SE1->E1_TPJUROS := Space(1)
							SE1->E1_TXJUROS := 0
							SE1->E1_DJUROS  := 0
							SE1->E1_TXMULTA := 0
							SE1->E1_DMULTA  := 0
							SE1->E1_BAIXA   := Space(2)
							SE1->E1_DBAIXA  := 0
							SE1->E1_PROST   := Space(1)
							SE1->E1_DPROST  := 0
						EndIf
						MsUnlock()

						If  (SE1->E1_STATUS=="B")
							SE1->E1_STATUS := " "
						EndIf

						dbSelectArea("SEN")
						RecLock("SEN",.F.,.T.)
						dbDelete()
						MsUnlock()
					EndIf
				EndIf
				End Transaction

				dbSelectArea("SEN")
				dbSkip()

			EndDo

			Help(2,"M240Excluido",STR0064+" "+SE1->E1_NUM+" "+STR0065,nil)//"Título: "##"excluído com sucesso!"	 	 
			lRet := .T.
			
			If  lAPI
				SmRestResponse('{"message":"' + STR0092 + '"}') //"Titulo excluido com sucesso!"
			EndIf
		Else
			Help(2,"M240Exclui",STR0062,STR0063) //"Este título já foi encerrado, ou possui baixa parcial, ou Cheque gerado ou foi baixado por renegociação."
		EndIf 
	EndIf
Else
	Help(2,"M240Exclui",STR0066,nil)//"Borderô não gerado para este título"
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CalcVTotCD
Calcula qual é o valor total de saldo de todos os títulos marcados
para a geração de bordero.
@author Felipe Leno
@since 08/10/2012

/*/
//-------------------------------------------------------------------
Static Function CalcVTotCD(cMarca)
Local nTotal := 0

Local aArea     := GetArea()
Local aAreaE1   := SE1->(GetArea())
SE1->(DBGoTop())
While !SE1->(EOF())
	//Verifica se está marcado
	If AllTrim(SE1->E1_MARCA) == cMarca
		nTotal += SE1->E1_SALDO
	EndIf
	SE1->(DBSkip())
EndDo
RestArea(aAreaE1)
RestArea(aArea)
Return nTotal


//-------------------------------------------------------------------
/*/{Protheus.doc} VeriCDBord
Procura na situação de cobrança do título se está marcado para gerar
cobrança descontada ou nao, caso haja títulos com essa opção preenchida
com valores diferentes, irá retornar falso.
@author Felipe Leno
@since 08/10/2012

/*/
//-------------------------------------------------------------------
Static Function VeriCDBord(cMarca,lCobDesc)
Local lOk        := .T.
Local cCodDesc   := ""
Local cLastCod   := ""

Local aArea     := GetArea()
Local aAreaE1   := SE1->(GetArea())

SE1->(DBGoTop())
While !SE1->(EOF()) .And. lOk
	//Verifica se está marcado
	If AllTrim(SE1->E1_MARCA) == cMarca
		//Posiciona na Situação tributária
		SEO->(DBSeek(xFilial("SEO")+SE1->E1_SITUACA))
		cCodDesc := SEO->EO_DESCONT
		//Verifica se há títulos com situações diferentes.
		If(cCodDesc<>cLastCod .And. !Empty(cLastCod))
			lOk := .F.
		Else
			cLastCod := cCodDesc
		EndIf
	EndIf
	SE1->(DBSkip())
EndDo

lCobDesc := cCodDesc=="1" //Verifica se controla cobrança descontada.


RestArea(aAreaE1)
RestArea(aArea)
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} SmBorSubti
Retorna o status do Bordero

@author Paulo Barbosa
@since 06/09/2016

/*/
//-------------------------------------------------------------------
Function SmBorSubti(cValor)
Local cRet := ""

If PCount() == 0
	cRet := "(CASE WHEN E1_NUMBOR = '' and (E1_STATUS = '' or E1_STATUS = 'B') and E1_OCORREN = '' THEN 1 "
	cRet += "WHEN E1_NUMBOR != '' and (E1_STATUS = '' or E1_STATUS = 'B') and E1_IDCNAB = '' and E1_OCORREN = '' THEN 2 "
	cRet += "WHEN E1_NUMBOR != '' and (E1_STATUS = '' or E1_STATUS = 'B') and E1_IDCNAB != '' and E1_OCORREN = '' THEN 3 "
	cRet += "WHEN E1_NUMBOR != '' and (E1_STATUS = '' or E1_STATUS = 'B') and E1_IDCNAB = '' and E1_OCORREN IN ('02','11','23','17','25') THEN 4 "
	cRet += "WHEN E1_NUMBOR != '' and (E1_STATUS = '' or E1_STATUS = 'B') and E1_IDCNAB != '' and NOT E1_OCORREN IN ('02','11','23','17','25') THEN 5 "
	cRet += "WHEN E1_STATUS != '' and E1_STATUS != 'B' THEN 6 "
	cRet += "END)"
ElseIf cValor == "1"
	cRet := "E1_NUMBOR = '' and (E1_STATUS = '' or E1_STATUS = 'B') and E1_OCORREN = ''"
ElseIf cValor == "2"
	cRet := "E1_NUMBOR != '' and (E1_STATUS = '' or E1_STATUS = 'B') and E1_IDCNAB = '' and E1_OCORREN = ''"
ElseIf cValor == "3"
	cRet := "E1_NUMBOR != '' and (E1_STATUS = '' or E1_STATUS = 'B') and E1_IDCNAB != '' and E1_OCORREN = ''"
ElseIf cValor == "4"
	cRet := "E1_NUMBOR != '' and (E1_STATUS = '' or E1_STATUS = 'B') and E1_IDCNAB = '' and E1_OCORREN IN ('02','11','23','17','25')"
ElseIf cValor == "5"
	cRet := "E1_NUMBOR != '' and (E1_STATUS = '' or E1_STATUS = 'B') and E1_IDCNAB != '' and !(E1_OCORREN IN ('02','11','23','17','25'))"
ElseIf cValor == "6"
	cRet := "E1_STATUS != '' and E1_STATUS != 'B'"
Else
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido de querystring"
Endif

Return cRet

Static Function SetValue(oModel, oCab, cCampo, uValor)
Local aError

If uValor != nil .And. !Empty(uValor)
	If !oCab:SetValue(cCampo, uValor)
		aError := oModel:GetErrorMessage()
		UserException(aError[6] + ". " + aError[7])
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M260ChkBor
Verifica se o borderô tem algum título encerrado.

@author Paulo Barbosa
@since 04/10/2016

/*/
//-------------------------------------------------------------------
Function M260ChkBor()
Local cQuery     := ""
Local lRet       := .T.

cQuery := "SELECT (SUM(E1_VALOR) - SUM(E1_SALDO)) VALOR FROM  SE1" + ;
			" WHERE D_E_L_E_T_ = '' and E1_NUMBOR = " + any2dbStr(EN_NUMBOR)
		
smSQLExec(cQuery, "SE1")
If !smhasresult() .oR. VALOR <> 0
	SmHelp(2,"BORDERO","Esse borderô não pode ser excluido pois ja recebeu retorno")
	lRet := .F.
EndIf

Return lRet