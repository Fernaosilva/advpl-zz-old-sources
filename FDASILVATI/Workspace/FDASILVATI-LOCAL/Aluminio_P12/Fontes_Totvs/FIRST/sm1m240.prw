#Include	"SM1M240.ch"
#Include	"PROTHEUS.Ch"
#INCLUDE "ISAMQry.ch" 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SM1M240  ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Envia titulo para bordero de Pagamento                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM1M240()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M240(cAlias, nReg, nOpcx, nOpcAuto)
Local lRet := .T.
Local bBlock
Local aAreaOld := GetArea()
Private aRot :=	{}
				  
If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	aRot :=	{ { STR0001	,"AxPesqui"		, 1 },;//"Pesquisar"
			  { STR0002	,"M240Borde"	, 2 },;//"Bordero"
			  { STR0003 ,"M240Canc"	 	, 3 },;//"Cancelar"
			  { STR0058 ,"M240SIS"	 	, 6 },;//"Gerar CNAB"
			  { STR0062 ,"SM1M210"	  	, 6 },;//"Retorno CNAB"							  
			  { STR0004	,"M240Legend"	, 4 },;//"Legenda"
  	          { STR0066 ,"M240Exclui"	, 5 }} //"Exc. Tit. Borderô"     

ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
	aRot	 :=	{ { STR0001	,"AxPesqui"		, 1 },;//"Pesquisar"
				  { STR0002	,"M240Borde"	, 2 },;//"Bordero"
				  { STR0003 ,"M240Canc"	  	, 3 },;//"Cancelar"
				  { STR0057 ,"M240IB"	  	, 5 },;//"IB Santander"
				  { STR0058 ,"M240SIS"	  	, 6 },;//"Gerar CNAB"  
	  			  { STR0062 ,"SM1M210"	  	, 6 },;//"Retorno CNAB"							  
				  { STR0004	,"M240Legend"	, 4 },;//"Legenda"
	  	          { STR0066 ,"M240Exclui"	, 5 }} //"Exc. Tit. Borderô"   
EndIf

If nOpcAuto <> Nil
	bBlock := &( "{ |a,b,c,d,e| " + aRot[ nOpcAuto,2 ] + "(a,b,c,d,e) }" )
	lRet := Eval( bBlock, cAlias, nReg, nOpcX, nOpcAuto)
Else 							
	mBrowse( "SE2",STR0005,aRot,,,,,M240Legend() )//"Bordero de Pagamentos"
Endif	
                                                                       
RestArea(aAreaOld)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura o parametros F12 para contabilizacao.               ³
//³ Rafael Almeida 26/12/2008         			 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("M1M020",.F.)						  

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240Legend³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240Legend( cAlias, nReg, nOpc, nTipo )

Local aLegenda := {	{ "BR_VERDE"		, STR0006 },;//"Bordero nao gerado"
					{ "BR_LARANJA"		, STR0007 },;//"Bordero Gerado"
					{ "BR_AZUL"			, STR0049 },;//"Bordero Enviado ao Banco"
					{ "BR_AMARELO"		, STR0048 },;//"Bordero Pendente"
					{ "BR_VERMELHO"	, STR0050 },;//"Bordero Rejeitado"
					{ "BR_PRETO"   	, STR0047 } }//"Bordero Encerrado"
Local uRetorno := .T.

If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
   	Aadd( uRetorno, { { ||	AllTrim(SE2->E2_NUMBOR) == "" .And. AllTrim(SE2->E2_STATUS) == "" .And.;
									AllTrim(SE2->E2_IDCNAB) == ""	 .And. AllTrim(SE2->E2_OCORREN) == "" }	, aLegenda[1][1] } )
	
	Aadd( uRetorno, { { ||	AllTrim(SE2->E2_NUMBOR) != "" .And. AllTrim(SE2->E2_STATUS) == "" .And.;
									AllTrim(SE2->E2_IDCNAB) == ""	 .And. AllTrim(SE2->E2_OCORREN) == "" }	, aLegenda[2][1] } )
									
	Aadd( uRetorno, { { ||	AllTrim(SE2->E2_NUMBOR) != "" .And. AllTrim(SE2->E2_STATUS) == "" .And.;
									AllTrim(SE2->E2_IDCNAB) != ""	 .And. AllTrim(SE2->E2_OCORREN) == "" }	, aLegenda[3][1] } )
	
	Aadd( uRetorno, { { ||	AllTrim(SE2->E2_NUMBOR) != "" .And. AllTrim(SE2->E2_STATUS) == "" .And.;
									AllTrim(SE2->E2_IDCNAB) != ""	 .And. AllTrim(SE2->E2_OCORREN) $ "BD/BE" }	, aLegenda[4][1] } )

	Aadd( uRetorno, { { ||	AllTrim(SE2->E2_NUMBOR) != "" .And. AllTrim(SE2->E2_STATUS) == "" .And.;
									AllTrim(SE2->E2_IDCNAB) != ""	 .And. !(AllTrim(SE2->E2_OCORREN) $ "00/03/BD/BE") }	, aLegenda[5][1] } )									

	Aadd( uRetorno, { { ||	AllTrim(SE2->E2_STATUS) != "" }	, aLegenda[6][1] } )                                    
	
	
	
									
Else
	BrwLegenda( STR0008 , STR0004 , aLegenda )//"Bordero Contas a Pagar" # "Legenda"
Endif

If !Empty(nTipo)
	If nTipo == 3
		uRetorno := aLegenda
	Else
		uRetorno := SmSubTitle(uRetorno, aLegenda, nTipo)
	EndIf
Endif

Return uRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240Borde ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Define os titulos a serem incluidos no bordero do pagamento³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240Borde( cAlias,nReg,nOpcx )

Local aAreaOld := GetArea()
Local cAg	 	:= ""
Local nOpc 		:= 0
Local nSavRec 	:= SE2->(RecNo())
Local aCpos		:= {}
Local lInverte 	:= .F.
Local lGrava	:= .T.
Local oDlg1,oDlg2,oMainWnd
Local oCbx
Local bWhile
Local bOk1
Local bOk2
Local bOk3
Local cSetFilter	:= SE2->(DBFILTER())
Local cRotBkp
Local oMainApp
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)
Local nX := 1
Local aChaveTit
Local cChaveTit
Local aConvId
Local lRet	   := .T.
Local cIndex

Private	cNumBor		:= ""
Private	cBanco		:= ""
Private	cConta		:= Criavar( "SA6" , "A6_CONTA" )
Private	cAgencia	:= Criavar( "SA6" , "A6_AGENCIA" )
Private	cContrato	:= "" 
Private	cMarca  	:= GetMark(,"SE2" , "E2_OK" )
Private  dVenIni240	:= CriaVar( "SE2","E2_VENCTO" )
Private	dVenFim240	:= CriaVar( "SE2","E2_VENCTO" )
Private  nLimite	:= 0
Private	cFilOrig	:= Space(TamSX3("E2_FILORIG")[1])

cBanco	:= Criavar( "SA6" , "A6_BANCO" )
cContrato	:= CriaVar( "SEN" , "EN_CONTRA" )

Aadd( aCpos, { "E2_OK"  	,, " "		, "@!"  })
Aadd( aCpos, { "E2_NUM"  	,, STR0063	, PesqPict("SE2","E2_NUM" )})			//"Numero"
Aadd( aCpos, { "E2_PARCELA"	,, STR0010	, PesqPict("SE2","E2_PARCELA" )})		//"Parcela"
Aadd( aCpos, { "E2_PESSOA"	,, STR0011	, PesqPict("SE2","E2_PESSOA" )})		//"Pessoa"
Aadd( aCpos, { "E2_NOME"	,, STR0012	, PesqPict("SE2","E2_NOME" )})			//"Nome"
Aadd( aCpos, { "E2_SERIE"	,, STR0013 	, PesqPict("SE2","E2_SERIE" )})		//"Serie"
Aadd( aCpos, { "E2_EMISSAO"	,, STR0014 	, PesqPict("SE2","E2_EMISSAO" )})		//"Emissao"
Aadd( aCpos, { "E2_CODCAT"	,, STR0015	, PesqPict("SE2","E2_CODCAT" )})		//"Categoria"
Aadd( aCpos, { "E2_VENCTO"	,, STR0016	, PesqPict("SE2","E2_VENCTO" )})		//"Vencimento"
Aadd( aCpos, { "E2_VENCREA"	,, STR0017	, PesqPict("SE2","E2_VENCREA" )})		//"Vencto Real"
Aadd( aCpos, { "E2_VALOR"	,, STR0018	, PesqPict("SE2","E2_VALOR" )})		//"Valor"
Aadd( aCpos, { "E2_SALDO"	,, STR0019	, PesqPict("SE2","E2_SALDO" )})		//"Saldo"

bWhile := { || !Eof() .And. SE2->E2_FILIAL == xFilial("SE2")}

BEGIN SEQUENCE

While .T.

	cNumBor := Soma1( Pad( GetMV( "MV_NUMBORP" ),Len( SE2->E2_NUMBOR ) ),Len( SE2->E2_NUMBOR ) )
	
	If !lRestCall
		Define MsDialog oDlg1 From  15,6 To 200,460 Title STR0005 Pixel //"Bordero de Pagamentos"
			@ 05, 010 Say   STR0009			Size 23, 07 Of oDlg1 Pixel		//"Bordero"
			@ 05, 045 Say   STR0020			Size 32, 07 Of oDlg1 Pixel		//"Vencto de"
			@ 05, 090 Say   STR0021			Size 32, 07 Of oDlg1 Pixel		//"Ate"
			@ 05, 140 Say   STR0023			Size 23, 07 Of oDlg1 Pixel		//"Banco"
			@ 35, 010 Say   STR0024			Size 32, 07 Of oDlg1 Pixel		//"Agencia"
			@ 35, 045 Say   STR0025			Size 32, 07 Of oDlg1 Pixel		//"Conta"     
	
			@ 35, 115 Say   STR0026			Size 53, 07 Of oDlg1 Pixel		//"Contrato"
			@ 35, 160 Say   STR0059			Size 32, 07 Of oDlg1 Pixel		//"Filial Origem"
			@ 15, 010 MsGet cNumBor			Size 32, 10 Of oDlg1 Pixel Picture "@!" Valid !Empty( cNumBor ) .And. M240Num( cNumBor )
			@ 15, 045 MsGet dVenIni240		Size 38, 10 Of oDlg1 Pixel
			@ 15, 090 MsGet dVenFim240		Size 38, 10 Of oDlg1 Pixel Valid   M240DATA( dVenIni240,dVenFim240 )
			@ 15, 140 MsGet oBanco VAR cBanco Size 10, 10 Of oDlg1 Pixel Valid ExistCpo( "SE4",cBanco ) .And. !Empty(cBanco)
			
			// --------------------------------------------------------------
			// Cria a consulta padrão para o objeto
			// --------------------------------------------------------------
			FstLookUp("SE4", cBanco, oBanco)
	
			@ 45, 010 MsGet cAgencia 		Size 26, 10 Of oDlg1 Pixel Valid ExistCpo( "SE4",cBanco+cAgencia ) .And. !Empty(cAgencia) When .F.
			@ 45, 045 MsGet cConta 			Size 65, 10 Of oDlg1 Pixel Valid ExistCpo( "SE4",cBanco+cAgencia+cConta ) .And. !Empty(cConta) When .F.
			@ 45, 115 MsGet cContrato 		Size 42, 10 Of oDlg1 Pixel Valid ExistCpo( "SE4",cBanco+cAgencia+cConta+cContrato ) .And. !Empty(cContrato) When .F.
			@ 45, 160 MsGet oFilOrig VAR cFilOrig Size 18, 10 Of oDlg1 Pixel Valid !Empty(cFilOrig) .And. VldFilial(cFilOrig)
			
			// --------------------------------------------------------------
			// Cria a consulta padrão para o objeto
			// --------------------------------------------------------------
			FstLookUp("CAD", cFilOrig, oFilOrig)
			
			Define SButton From 72,10 Type 1 Enable Of oDlg1 Action ( nOpc:=1,IIf( M240TudoOk( oDlg1 ),oDlg1:End(),nOpc:=0) )
			Define SButton From 72,45 Type 2 Enable Of oDlg1 Action oDlg1:End()
		
		Activate MsDialog oDlg1 Centered
	Else
		aConvId := SmParentKey(oDados[#"agreementBankBusinessId"], "agreementBankBusiness")
		
		If Len(aConvId) != 4
			Help(2, "BORDERO", "Tamanho da chave de BankId inválido", "")
			lRet := .F.
			BREAK
		Endif
		
		cBanco 	  := Pad(aConvId[1], Len(SE4->E4_BANCO))
		cAgencia  := Pad(aConvId[2], Len(SE4->E4_AGENCIA))
		cConta	  := Pad(aConvId[3], Len(SE4->E4_CONTA))
		cContrato := Pad(aConvId[4], Len(SE4->E4_CONTRA))
		
		If !(ExistCpo( "SE4",cBanco+cAgencia+cConta+cContrato ) .And. !Empty(cContrato))
			Help(2, "BORDERO", "Contrato inválido ou não existe", "")
			lRet := .F.
			BREAK
		Endif
		
		cFilOrig   := oDados[#"originBranch"]
		
		If !(!Empty(cFilOrig) .And. VldFilial(cFilOrig))
			Help(2, "BORDERO", "Filial origem inválida ou não existe", "")
			lRet := .F.
			BREAK
		Endif
		
		// Se enviar o número do borderô, usa ele, senão será gerado automaticamente
		If ValType(oDados[#"Number"]) == "C" .And. !Empty(oDados[#"Number"]) 
			cNumBor := oDados[#"Number"]
			If !(!Empty( cNumBor ) .And. M240Num( cNumBor, .T. ))
				Help(2, "BORDERO", "Borderô inválido ou já existe", "")
				lRet := .F.
				BREAK
			Endif
		Endif
			
		If ValType(oDados[#"AccountsPayableIds"]) != "A"
			Help(2, "BORDERO", "Títulos em branco, impossível gerar borderô. Verifique os parâmetros enviados", "")
			lRet := .F.
			BREAK
		Endif
		nLen := Len(oDados[#"AccountsPayableIds"])
		bWhile := { || nX <= nLen }
		nOpc := 1
	Endif
	cNumBor := IIf ( Len(Alltrim(cNumBor)) < 6, StrZero(Val(cNumBor),6), cNumBor )
		
	If nOpc != 1
		Set Filter to
		dbSetOrder(1)
		Exit
	Else

		nMoeda := 1
		nValor  := 0    // valor total dos titulos,mostrado no rodape do browse
		nQtdTit := 0    // quantidade de titulos,mostrado no rodape do browse
		nOpca   := 0
		dbSelectArea( "SE2" )
		
		If !lRestCall
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Filtra o arquivo                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cChave  := IndexKey()
	 		cFiltro := 'DTOS(E2_VENCTO) >= "'+ DTOS(dVenIni240)+ '" .and. '
			cFiltro += 'DTOS(E2_VENCTO) <= "'+ DTOS(dVenFim240)+ '" .and. '
			cFIltro += 'E2_SALDO > 0 .and. E2_NUMBOR = "'+space(Len(E2_NUMBOR))+'" .and. '
			cFiltro += '(E2_BANCO == "'+cBanco+'" .or. E2_BANCO == "'+space(Len(E2_BANCO))+'") .and. '
			cFiltro += '(E2_AGENCIA == "'+cAgencia+'" .or. E2_AGENCIA == "'+space(Len(E2_AGENCIA))+'") .and. '
			cFiltro += '(E2_CONTA == "'+cConta+'" .or. E2_CONTA == "'+space(Len(E2_CONTA))+'") .and. '
			cFiltro += 'E2_TIPO != "9" .and. E2_CNAB == "1" .And. E2_FILIAL == "'+xFilial("SE2")+'" .and. '
			cFiltro += 'E2_FILORIG == "'+cFilOrig+'"'
	
			cIndex := CriaTrab( Nil,.F. )
			IndRegua( "SE2",cIndex,cChave,,cFiltro,STR0030 ) //"Selecionando Registros..."
			dbSetOrder( 1 )
			dbGoTop()
				
			Define FONT oFnt NAME "Arial" Size 12,14 BOLD
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Faz o calculo automatico de dimensoes de objetos     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aSize := MSADVSize()
			
			Define MsDialog oDlg2 Title STR0005 From aSize[7],00 To aSize[6],aSize[5] OF oMainWnd Pixel //"Bordero de Pagamentos"
				oDlg2:lMaximized := .T.
				DBEVAL({ |a| M240DBEVA(nLimite,dVenIni240,dVenFim240)},bWhile)
				////////
				// Panel
				oPanel := TPanel():New( 0,0,'',oDlg2,, .T., .T.,, ,315,25,.T.,.T.  )
				oPanel:Align := CONTROL_ALIGN_TOP // Somente Interface MDI
				@ 003 , 005 Say STR0009 FONT oDlg2:oFont Pixel Of oPanel  //"Numero"
				@ 003 , 060 Say cNumbor	Picture "@!" FONT oFnt COLOR CLR_HBLUE Pixel Of oPanel
				@ 012 , 005 Say STR0031  Pixel Of oPanel  //"Valor Total:"
				@ 012 , 060 Say oValor Var nValor Picture "@E 999,999,999,999.99" Size 50,8  Pixel Of oPanel
				@ 012 , 150 Say STR0032 Pixel Of oPanel  //"Quantidade:"
				@ 012 , 200 Say oQtda Var nQtdTit Picture "@E 99999" Size 50,8  Pixel Of oPanel
				// Panel
				////////
				
				/////////////
				// MarkBrowse
				oMainApp := GetMainApp()
				cRotBkp := oMainApp:cFunName
				oMainApp:cFunName := "SM1M240"
				oMark:= MsSelect():New( cAlias,"E2_OK","!E2_SALDO",aCpos,@lInverte,@cMarca,{ 50,oDlg2:nLeft,oDlg2:nBottom,oDlg2:nRight } ,,,,{ || M240Inverte(cMarca,oValor,oQtda) } )
				oMainApp:cFunName := cRotBkp
				oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT // Somente Interface MDI
				oMark:bMark := {|| M240Disp(cMarca,lInverte,oValor,oQtda)}
				oMark:oBrowse:lhasMark = .T.
				oMark:oBrowse:lCanAllmark := .T.
				//oMark:oBrowse:bAllMark := { || M240Inverte(cMarca,oValor,oQtda) }
				oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
				oMark:oBrowse:Refresh(.T.)
				// MarkBrowse
				/////////////
				
				bOk1 := { || lVldAD := .T. }
				bOk2 := { || nOpca := 1,oDlg2:End() }
				bOk3 := { || MsgAlert( "Houve um erro na gravacao do Bordero! Tente novamente." ) }
				
			Activate MsDialog oDlg2 On Init ( EnchoiceBar( oDlg2,	{ || ( Eval( bOk1 ), IIf( lVldAd, Eval( bOk2 ), Eval( bOk3 ) ) ) },{|| nOpca := 2,oDlg2:End()},,)) CENTER
		Else
			cFiltro := 'E2_SALDO > 0 .and. E2_NUMBOR = "'+space(Len(E2_NUMBOR))+'" .and. '
			cFiltro += '(E2_BANCO == "'+cBanco+'" .or. E2_BANCO == "'+space(Len(E2_BANCO))+'") .and. '
			cFiltro += '(E2_AGENCIA == "'+cAgencia+'" .or. E2_AGENCIA == "'+space(Len(E2_AGENCIA))+'") .and. '
			cFiltro += '(E2_CONTA == "'+cConta+'" .or. E2_CONTA == "'+space(Len(E2_CONTA))+'") .and. '
			cFiltro += 'E2_TIPO != "9" .and. E2_CNAB == "1" .And. E2_FILIAL == "'+xFilial("SE2")+'" .and. '
			cFiltro += 'E2_FILORIG == "'+cFilOrig+'"'
			
			While Eval(bWhile)
				aChaveTit := SmParentKey(oDados[#"AccountsPayableIds"][nX], 'accountsPayable')
				If Len(aChaveTit) != 5
					Help(2, "BORDERO", "Tamanho da chave incorreta para o título enviado na posição " + Alltrim(Str(nX)), "")
					lRet := .F.
					BREAK
				Endif
				cChaveTit := Pad(aChaveTit[1], Len(SE2->E2_NUM))
				cChaveTit += Pad(aChaveTit[2], Len(SE2->E2_PARCELA))
				cChaveTit += Pad(aChaveTit[3], Len(SE2->E2_TIPO))
				cChaveTit += Pad(aChaveTit[4], Len(SE2->E2_PESSOA))
				cChaveTit += Pad(aChaveTit[5], Len(SE2->E2_SERIE))
				If !SE2->(MsSeek(xFilial("SE2")+cChaveTit)) 
					Help(2, "BORDERO", "Título enviado na posição " + Alltrim(Str(nX)) + " não foi encontrado", "")
					lRet := .F.
					BREAK
				Endif
				If !SE2->(&(cFiltro))
					Help(2, "BORDERO", "Título enviado na posição " + Alltrim(Str(nX)) + " Não atende aos requisitos de filtro para geração de borderô", "")
					lRet := .F.
					BREAK	
				Endif
				// Faz a marca do titulo para envio ao borderô e soma o valor e quantidade
				If SE2->(MsRLock())
					SE2->E2_OK := cMarca
					nValor   += SE2->E2_SALDO
					nQtdTit++
				Else
					Help(2, "BORDERO", "Título enviado na posição " + Alltrim(Str(nX)) + " está em uso por outra estação e não pode ser utilizado no borderô", "")
					lRet := .F.
					BREAK	
				Endif
				nX++
			End
			nOpcA := 1
		Endif
		
		If nOpcA == 1
			If nValor <= 0
				Help(2,"BORDERO", STR0033,"" )  //"O campo valor nao pode ser nulo! Selecione no minimo um registro"
				lRet := .F.
				If lRestCall
					BREAK
				Endif	
			EndIf
		EndIf
		
		If nOpcA == 2							// Redigita / Abandona
			dbSelectArea( "SE2" )
			dbSeek(xFilial("SE2"))
			While !EOF() .And. SE2->E2_FILIAL == xFilial("SE2")
				MsUnlock()
				dbSkip()
			Enddo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Restaura os indices                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea( "SE2" )
			dbSetOrder( 1 )
			dbGoTop()
			RetIndex( "SE2" )
			If !Empty( cIndex )
				Ferase( cIndex+OrdBagExt() )
			Endif
	
			dbSelectArea( "SE2" )
			// Restaura o filtro
			Set Filter To &cSetFilter
			dbSetOrder( 1 )
			Exit
		EndIf
		
		If nOpcA == 1							// Confirma
			nMoeda := 1
			If !lRestCall
				dbSelectArea( "SE2" )
				SE2->(dbSeek(xFilial("SE2")))
			Else
				nX := 1
			Endif
			
			While Eval(bWhile)
			
				// Reposiciona no titulo a pagar
				If lRestCall 
					aChaveTit := SmParentKey(oDados[#"AccountsPayableIds"][nX], 'accountsPayable')
					cChaveTit := Pad(aChaveTit[1], Len(SE2->E2_NUM))
					cChaveTit += Pad(aChaveTit[2], Len(SE2->E2_PARCELA))
					cChaveTit += Pad(aChaveTit[3], Len(SE2->E2_TIPO))
					cChaveTit += Pad(aChaveTit[4], Len(SE2->E2_PESSOA))
					cChaveTit += Pad(aChaveTit[5], Len(SE2->E2_SERIE))
					If !SE2->(MsSeek(xFilial("SE2")+cChaveTit))
						Help(2, "BORDERO", "Título enviado na posição " + Alltrim(Str(nX)) + " não foi encontrado", "")
						lRet := .F.
						BREAK
					Endif
				Endif
					
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se titulo marcado -> gera o bordero com ele.                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SE2->E2_OK == cMarca
					cChave := &(IndexKey())
					
					If SE2->E2_FORMA == "03700"
						If SE2->E2_SALDO >= 5000
							Help(2,"BORDERO", STR0051 + If(lRestCall, ". Título enviado na posição " + Alltrim(Str(nX)), ""), "" )
							lGrava := .F.
							lRet := .F.
							Exit
						EndIf
					EndIf
					
					If SE2->E2_FORMA == "03018"
						If SE2->E2_SALDO < 5000
							HELP(2,"BORDERO", STR0052 + If(lRestCall, ". Título enviado na posição " + Alltrim(Str(nX)), ""),"" )
							lGrava := .F.
							lRet := .F.
							Exit
						EndIf
					EndIf
					
					If SE2->E2_FORMA == "03700" .Or. SE2->E2_FORMA == "03018"
						If !Empty(SE2->E2_BANCO)
							If ( SE2->E2_BANCO == SE2->E2_BCOFAVO )
								HELP(2,"BORDERO", STR0053 + If(lRestCall, ". Título enviado na posição " + Alltrim(Str(nX)), ""), "" )
								lGrava := .F.
								lRet := .F.
								Exit
							EndIf
						Else
							If ( cBanco == SE2->E2_BCOFAVO )
								HELP(2,"BORDERO", STR0053 + If(lRestCall, ". Título enviado na posição " + Alltrim(Str(nX)), ""), "" )
								lGrava := .F.
								lRet := .F.
								Exit
							EndIf
						EndIf
					EndIf					
					
					If SE2->E2_FORMA == "01000" .Or. SE2->E2_FORMA == "05   " .Or. SE2->E2_FORMA == "10   "
						If !Empty(SE2->E2_BANCO)
							If !( SE2->E2_BANCO == SE2->E2_BCOFAVO )
								HELP(2,"BORDERO", STR0054 + If(lRestCall, ". Título enviado na posição " + Alltrim(Str(nX)), ""), "" )
								lGrava := .F.
								lRet := .F.
								Exit
							EndIf
						Else
							If !( cBanco == SE2->E2_BCOFAVO )
								HELP(2,"BORDERO", STR0054 + If(lRestCall, ". Título enviado na posição " + Alltrim(Str(nX)), ""), "" )
								lGrava := .F.
								lRet := .F.
								Exit
							EndIf					
						EndIf
					EndIf
						
					If SE2->E2_FORMA == "31   "
						If !Empty(SE2->E2_BANCO)
							If ( SE2->E2_BANCO == SE2->E2_BCOFAVO )
								HELP(2,"BORDERO", STR0056 + If(lRestCall, ". Título enviado na posição " + Alltrim(Str(nX)), ""), "" )
								lGrava := .F.
								lRet := .F.
								Exit
							EndIf
						Else
							If ( cBanco == SE2->E2_BCOFAVO )
								HELP(2,"BORDERO", STR0056 + If(lRestCall, ". Título enviado na posição " + Alltrim(Str(nX)), ""), "" )
								lGrava := .F.
								lRet := .F.
								Exit
							EndIf
						Endif
					EndIf

					If lGrava
						RecLock( "SE2",.F. )					
						If ALLTRIM(E2_BANCO) == "" .And. ALLTRIM(E2_AGENCIA) == "" .And. ALLTRIM(E2_CONTA) == ""
							Replace	E2_BANCO		With	cBanco,;
										E2_AGENCIA	With	cAgencia,;
										E2_CONTA		With	cConta
						EndIf
						Replace 	E2_NUMBOR 	With 	cNumBor
						MsUnlock()
			
						dbSelectArea( "SEN" )
						RecLock( "SEN",.T. )
						Replace  EN_NUM     	With SE2->E2_NUM,;
									EN_PARCELA 	With SE2->E2_PARCELA,;
									EN_TIPO    	With SE2->E2_TIPO,;
									EN_PESSOA  	With SE2->E2_PESSOA,;
									EN_NOME  	With SE2->E2_NOME,;
									EN_SERIE	With SE2->E2_SERIE,;
									EN_BANCO	With SE2->E2_BANCO,;
									EN_AGENCIA  With SE2->E2_AGENCIA,;
									EN_CONTA	With SE2->E2_CONTA,;
									EN_SALDO   	With SE2->E2_SALDO,;
									EN_NUMBOR  	With cNumBor,;
									EN_DATABOR 	With dDataBase,;
									EN_CART    	With "2",;
									EN_CONTRA	With cContrato,;
									EN_MODELO   With SE2->E2_FORMA,;
									EN_TIPOPAG 	With SE2->E2_FINALD,;
									EN_FILIAL   With xFilial("SEN"),;
									EN_FILORIG  With cFilOrig        
						MsUnlock()                                   

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Grava o numero do bordero atualizado                         ³
						//³ Utilize sempre GetMv para posicionar o SX6. N„o use SEEK !!! ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea( "SX6" )
						GetMv( "MV_NUMBORP" )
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
					If lRestCall
						nX++
					Else
						SE2->(dbGoTop())
					Endif		
				Else
					If lRestCall
						nX++
					Else
						SE2->(dbSkip())
					Endif	
				EndIf

				lGrava := .T.

			EndDo

		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Restaura os indices                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea( "SE2" )
		dbSetOrder( 1 )
		dbGoTop()
		RetIndex( "SE2" )
		If !Empty( cIndex )
			Ferase( cIndex+OrdBagExt() )
		Endif
	
		dbSelectArea( "SE2" )
		// Restaura o filtro
		Set Filter To &cSetFilter
		dbSetOrder( 1 )
	
		If nSavRec > 0
			dbGoTo( nSavRec )
		Endif
		Exit
	EndIf
End
	
END SEQUENCE

If lRestCall .And. lRet
	SmRestResponse('{"message":"Bordero gerado com sucesso!","id":"' + SmTrimJson(cNumBor) + '"}') 
Endif

RestArea(aAreaOld)
	
Return lRet
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M240Num  ³ Autor ³ Bianca Massarotto     ³ Data ³ 15/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o numero do bordero informado existe           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240Num(cNumBor, lRestCall)
Local lRetorna := .F.

Default lRestCall := .F.

cNumBor := IIf ( Len(Alltrim(cNumBor)) < 6, StrZero(Val(cNumBor),6), cNumBor )

dbSelectArea( "SEN" )
dbSetOrder( 3 )

If DbSeek(xFilial("SEN")+cNumBor)
	If !lRestCall
		MsgAlert( STR0034 ) //"Bordero ja existente! Use um numero valido."
	Endif	
		lRetorna := .F.
Else
	lRetorna := .T.
EndIf

Return lRetorna

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M240NumC ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o numero do bordero informado existe           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240NumC()
LOCAL lRetorna:=.F.,nSavRec,cAlias

cAlias:=Alias()
dbSelectArea( "SEN" )
nSavRec := SEN->( RecNo() )
SEN->( dbSetOrder(3) )
SEN->( dbSeek(xFilial("SEN")+ mv_par01,.T. ) )
While mv_par01 == EN_NUMBOR .and. !Eof() .And. SEN->EN_FILIAL == xFilial("SEN")
	If SEN->EN_CART == "2"
		lRetorna := .T.
		Exit
	Endif
	DbSkip()
EndDO
If !lRetorna
	Help(2, "BORDERO", STR0035, "" )  //"Bordero Invalido!"
EndIf

dbGoto( nSavRec )
dbSelectArea( cAlias )
Return lRetorna

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M240DATA ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se data final ‚ maior que data inicial            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240Data(dVenIni240,dVenFim240)
Local lRet:=.T.

If dVenFim240 < dVenIni240
	MsgAlert( STR0036 ) //"A data inicial nao pode ser maior que a data final!"
	lRet:=.F.
EndIf
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M240IB   ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do Internet Banking - Santander                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240IB()
  
ShellExecute( "open" , "https://www.santandernet.com.br/" , " " , " " , 1 )

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M240Canc ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cancela os borderos                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FA240Canc()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240Canc()
Local cChave
Local nSavRec 	:= SE2->( Recno() )
Local lDeleta 	:= .T.

Local aPerg 	:= { {"AMI240" ,"01","Numero do Bordero        ?","Numero do Bordero        ?","Numero do Bordero        ?","mv_ch1","C",6,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""} }
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CreateSX1( aPerg )
pergunte( "AMI240",.F. )

If !lRestCall .And. !pergunte( "AMI240",.T. )
	Return .F.
EndIf

If lRestCall
	MV_PAR01 := SEN->EN_NUMBOR
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se numero do bordero existe.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(M240NUMC())
	Return .F.
Endif

dbSelectArea( "SEN" )
dbSetOrder( 3 )
dbSeek(xFilial("SEN")+ mv_par01 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Procura os registros que compoem o bordero a ser cancelado   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. SEN->EN_NUMBOR == mv_par01 .And. SEN->EN_FILIAL == xFilial("SEN")
	If SEN->EN_CART == "2"
		
		// Borderos gerados em versao anterior
		cChave := SEN->EN_NUM+SEN->EN_PARCELA+SEN->EN_TIPO+SEN->EN_PESSOA
			
		dbSelectArea( "SE2" )
		dbSetOrder( 1 )
		dbSeek(xFilial("SE2")+ cChave )
		If SE2->E2_SALDO > 0
			lDeleta := .T.
			If lDeleta
				RecLock( "SE2" )
				Replace E2_NUMBOR With Space( 6 )
				Replace E2_IDCNAB With ""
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

dbSelectArea( "SE2" )
If nSavRec > 0
	dbGoTo( nSavRec )
Endif

If lRestCall
	SmRestResponse('{"result":"Borderô cancelado com sucesso"}', .T.)
Endif

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M240Sis  ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera‡„o do Arquivo de Envio de Titulos a Pagar             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M240Sis()    
Local aAreaOld := GetArea()
LOCAL aSays:={}
LOCAL aButtons:={}
LOCAL nOpca 	:= 0
Local	aPerg := {;
					{ "M1M240" ,"01","Bordero Inicial     ?","Bordero Inicial     ?","Bordero Inicial     ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","" },;
					{ "M1M240" ,"02","Bordero Final       ?","Bordero Final       ?","Bordero Final       ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","" },;
					{ "M1M240" ,"03","Filial de Origem    ?","Filial de Origem    ?","Filial de Origem    ?","mv_ch3","C",04,0,0,"G","","mv_par03","","","","  ","","","","","","","","","","","","","","","","","","","","","FIL" } }
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)
Local lRet := .F.

Private xConteudo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenho da tela WINDOWS         			 						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CreateSX1( aPerg )
Pergunte( "M1M240",.F. )
nOpca := 0
If !lRestCall
	AADD ( aSays, STR0037 ) //"   Esta opcao gera o Arquivo de  Comunicacao Bancaria      "
	AADD ( aSays, STR0038 ) //"para o  Bordero de Pagamentos. Devera ser  informado o  N§ do"
	AADD ( aSays, STR0039 ) //"Bordero que se quer enviar, o Nome do Arquivo de Configuracao"
	AADD ( aSays, STR0040 ) //"(CNAB     ) e o Nome do Arquivo a ser Gerado."
	
	AADD( aButtons, { 1,.T.,{ |o| nOpca:= 1,o:oWnd:End() } } )
	AADD( aButtons, { 2,.T.,{ |o| o:oWnd:End() } } )
	AADD( aButtons, { 5,.T.,{ || Pergunte("M1M240",.T. ) } } )
	FormBatch( STR0041, aSays, aButtons ) //"Geracao do Arquivo     "
Else
	/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/CNABEmision
{
	   initialborderoid     : "000001",
	   finalborderoid       : "000100",
	   originBranch         : "MDAxLDAxMjQ0LDAwMDAwNTI2MTcsMDAx" 
}
*/
	MV_PAR01 := oDados[#"initialborderoid"]
	MV_PAR02 := oDados[#"finalborderoid"]
	MV_PAR03 := oDados[#"originBranch"]
	nOpca 	 := 1
Endif

If nOpca == 1        
	If	VldFilial(MV_PAR03)
		If Empty(MV_PAR03)
			Help(2,"Arquivo Remessa de Pagamentos","Parametro de filial em branco.","Escolha uma filial.")
			lRet := .F.
		Else
			aCadFil := FWFilManut( mv_par03 )
			If AllTrim(aCadFil[3][1][4]) == ""
	  	 		Help(2,"Arquivo Remessa de Pagamentos",STR0060,STR0061+AllTrim(aCadFil[2][1]))
	  	 		lRet := .F.
		   Else
				//Processa( { || SisPagGer( "SE2" ) } )
				If lRestCall
					lRet := M240CnabPg(lRestCall, oDados)
				Else
					Processa( { || M240CnabPg()} )
				Endif	
			EndIf
		EndIf
	Else
		lRet := .F.	
	EndIf
Endif
	 
RestArea(aAreaOld)

Return lRet
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SisPagGer³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera Arquivo Remessa                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SisPagGer( cAlias )
Local lResp			:=.T.
Local lErro 		:= .F.
Local cHeadLote 	:= ""
Local cDeta     	:= ""
Local cDetab     	:= ""
Local cTraiLote 	:= ""
Local lFirst    	:= .T.
Local aAreaSEN  	:= SEN->( GetArea() )
Local aAreaSE2  	:= SE2->( GetArea() )
Local aArea		 	:= GetArea()
Local lAchou	 	:= .F.
Local cChave      := ""

Private cArqSaida		:= ""
Private cRLote			:= "000000"
Private cLote			:= "000000"
Private cRegArq		:= "000000"
Private cUltDisco		:= "000000"
Private cNroArq		:= ""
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

DbSelectArea( "SE2" )
dbSetOrder( 1 )
DbGoTop()

dbSelectArea( "SEN" )
dbSetOrder( 3 )
dbSeek(xFilial("SEN")+ mv_par01,.T. )
While !Eof() .And. SEN->EN_NUMBOR <= mv_par02 .And. SEN->EN_FILIAL == xFilial("SEN")
	If SEN->EN_FILORIG == mv_par03
		If SEN->EN_CART == "2"
			cBanco   := EN_BANCO
			cAgencia := EN_AGENCIA
			cConta   := EN_CONTA
			lAchou   := .T.
			lErro	   := .F.
			Exit
		Endif
	Endif
	dbSkip()
Enddo
If !lAchou
	MsgAlert( STR0035 )  //"Bordero Invalido!"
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
	SE2->(RestArea(aAreaSE2))
	RestArea(aArea)
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa o tipo de bordero e define quais headers, traillers e detalhes ³
//³ de lote que ser„o utilizados.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cHeadLote := ""
cDeta     := ""
cTraiLote := ""

lFirst := .T.
dbSelectArea("SEN")
dbSetOrder(3)
ProcRegua(SEN->(LastRec()))
While SEN->(!Eof()) .And. SEN->EN_NUMBOR <= mv_par02 .And. SEN->EN_FILIAL == xFilial("SEN") .And. SEN->EN_FILORIG == mv_par03
	
	cModelo	:= SEN->EN_MODELO
	cNumBor	:= SEN->EN_NUMBOR
	
	If SEN->(EN_BANCO + EN_AGENCIA + EN_CONTA) != cBanco+cAgencia+cConta
		// Despreza borderos de outros bancos
		SEN->(DbSkip())
		Loop
	Endif
	
	If SEN->EN_CART != "2"
		// Despreza borderos de outras carteiras
		SEN->(DbSkip())
		Loop
	Endif
	
	Do Case
		Case Left(SEN->EN_MODELO,2) $ "01#03#05#10"  // Seguimento A
			cHeadLote := "B"
			cDeta     := "G"
			cDetab    := "H"
			cTraiLote := "D"
		Case Left(SEN->EN_MODELO,2) $ "30#31"  //Seguimento J
			cHeadLote := "C"
			cDeta     := "J"
			cTraiLote := "E"
		Case Left(SEN->EN_MODELO,2) $ "11"  // Seguimento O
			cHeadLote := "P"
			cDeta     := "O"
			cTraiLote := "M"
		Case Left(SEN->EN_MODELO,2) $ "16#17#18#22"  // Seguimento N
			cHeadLote := "Q"
			cDeta     := "N"
			cTraiLote := "I"
	Endcase
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o Header do Arquivo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFirst
		cRegArq := Soma1( Pad( cRegArq , 6 ), 6 )
		M240Linha("A")
		lFirst := .F.
	Endif
	
	cLote			:= Soma1( Pad( cLote , 6 ), 6 )
	cRLote		:= Soma1( Pad( cRLote , 6 ), 6 )
	cRegArq		:= Soma1( Pad( cRegArq , 6 ), 6 )
	nSomValLot	:= 0
	M240Linha(cHeadLote)


	// Processa um bordero
	While SEN->(!Eof()) .And. SEN->EN_NUMBOR == cNumBor .And. SEN->EN_FILIAL == xFilial("SEN")
		
		If SEN->EN_CART != "2"
			// Despreza borderos de outras carteiras
			SEN->(DbSkip())
			Loop
		Endif
		
		cChave := SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE)
		
		SE2->(MsSeek(xFilial("SE2")+cChave))
		
		IncProc( STR0022 + SEN->EN_NUMBOR + STR0043 + SEN->EN_MODELO + STR0044 + SEN->(EN_NUM+EN_PARCELA+EN_TIPO)) //"Bord. num: " # " Mod: " # " Tit: "
		
		If SE2->(Eof())
			SEN->(MsSeek(xFilial("SEN")+IncLast(cNumBor),.T.))
			Exit
		Endif
		
		IF SE2->E2_SALDO == 0
			SEN->(dbSkip())
			Loop
		EndIF
		
		nSomValLot 	+= SE2->E2_SALDO
		nValor		:= SE2->E2_SALDO
		If Empty(SE2->E2_IDCNAB) 
			Reclock("SE2")
		  		SE2->E2_IDCNAB := cUltDisco
			MsUnlock()
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava as linhas de detalhe de acordo com o tipo do bordero ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cRLote	:= Soma1( Pad( cRLote , 6 ), 6 )
		cRegArq	:= Soma1( Pad( cRegArq , 6 ), 6 )
		M240Linha( cDeta )
		If Left(SEN->EN_MODELO,2) $ "01#02#03#05#10"
			cRLote	:= Soma1( Pad( cRLote , 6 ), 6 )
			cRegArq	:= Soma1( Pad( cRegArq , 6 ), 6 )
			M240Linha( cDetab )
		EndIf

		Reclock("SEN")
	  		SEN->EN_IDCNAB := cUltDisco
		MsUnlock()			
		SEN->(dbSkip())
		
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o trailler de lote ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cRLote	:= Soma1( Pad( cRLote , 6 ), 6 )
	cRegArq	:= Soma1( Pad( cRegArq , 6 ), 6 )
	M240linha(cTraiLote)
   
	cRLote		:= "000000"
	nSomValLot 	:= 0

	DbSelectArea("SX6")
	DbGoTop()
	GetMv( "MV_NUMREGL" )
	RecLock( "SX6",.F. )
		SX6->X6_CONTEUD := "00000"
	msUnlock()
   
EndDO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o trailler de arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRegArq		:= Soma1( Pad( cRegArq , 6 ), 6 )
M240linha("F")
M240linha("T")//Rafael Almeida 13/11/2008

GetMv( "MV_NUMLOTS" )
RecLock( "SX6",.F. )
SX6->X6_CONTEUD := "0000"
msUnlock()

GetMv("MV_NROARQ")
RecLock( "SX6",.F. )
SX6->X6_CONTEUD := cNroArq
msUnlock()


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
SE2->(RestArea(aAreaSe2))
RestArea(aArea)

MsgAlert( "O arquivo foi gravado na pasta: " + HtmlFName(cArqSaida) )

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240Linha ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava linha do Arquivo Remessa                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M240Linha( cParametro )
Local nLidos := 0
Local nTamArq := 0
Local nTam := 0
Local nDec := 0
Local cConteudo := ""
Local lTemConf := .F.        
Local aArea := GetArea()
Local aAreaSEN := SEN->( GetArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Lˆ Arquivo de Parametriza‡„o                                 ³
//³ Alterado para tratar o CNAB do First e do First Santander.	 ³                                         s
//³ Rafael Almeida 12/11/08                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLidos := 0
FSEEK(nHdlBco,0,0)
nTamArq := FSEEK(nHdlBco,0,2)
FSEEK(nHdlBco,0,0)
While nLidos <= nTamArq
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o tipo qual registro foi lido                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	xBuffer := Space(85)
	FREAD(nHdlBco,@xBuffer,85)
	
	If SubStr( xBuffer,1,1) == cParametro
		nTam := 1+(Val(SubStr(xBuffer,20,3))-Val(SubStr(xBuffer,17,3)))
		nDec := Val(SubStr(xBuffer,23,1))
		cConteudo := SubStr(xBuffer,24,60)
		
		lTemConf := .T.
		lGrava := M240Grava(nTam,nDec,cConteudo)

		IF !lGrava
			Exit
		Endif
	Endif
	nLidos += 85
EndDO

If lTemConf
	nHdlSaida:Write(CHR(13)+CHR(10))
EndIf

RestArea( aAreaSEN )
RestArea( aArea )

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AbrePar  ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Abre arquivo de Parametros                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AbrePar()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AbrePar(cBanco, lRestCall)

Local cDirCfg	:= "\CFG_CNAB\"
Local cDirEnvio	:= GetMv("MV_DRCNAB")+ IIF(EMPTY(GetMV("MV_LOCCNAB")), GetEnvServer() , Alltrim(GetMV("MV_LOCCNAB"))) +"\REMESSA\
Local cDirRet 	:= GetMv("MV_DRCNAB")+ IIF(EMPTY(GetMV("MV_LOCCNAB")), GetEnvServer() , Alltrim(GetMV("MV_LOCCNAB"))) +"\RETORNO\
Local cData		:= DtoC(Date()) 
Local cTipArq   := GetMv("MV_TIPCNAB")

Default cBanco  := cBcoPdr

Default lRestCall    := .F.

If  lRestCall
	cDirEnvio := "\system\tmptransfp\REMESSA\"
	cDirRet   := "\system\tmptransfp\RETORNO\"
EndIf

MakeDir2(cDirCfg)
MakeDir2(cDirEnvio)
MakeDir2(cDirRet)

//Deixa o caminho correto para qualquer SO.
cDirCfg 	:= GetSOPath(cDirCfg)
cDirEnvio 	:= GetSOPath(cDirEnvio)
cDirRet 	:= GetSOPath(cDirRet )

cNroArq	:= GetMv("MV_NROARQ")          
cNroArq	:= Soma1( Pad( cNroArq , 6 ), 6 )   
cNroArq	:= Iif(Val(cNroArq)==999999,"000001",cNroArq)
cNroArq	:= Alltrim(cNroArq)
RecLock( "SX6",.F. )
SX6->X6_CONTEUD := cNroArq
MsUnlock()
     
If !cTipArq $ "1|2|3|4|5"
	Help(2,STR0065,"")
	Return .F.
Endif

cArqSaida := cDirEnvio
cData := Left(cData,2) + SubStr(cData,4,2) + Right(cData,2)

Do Case
	Case cTipArq == "1" // Tipo + Data + Seqüencial.
		cArqSaida += "PG" + cData + cNroArq + ".REM"		
	Case cTipArq == "2" // Tipo + Seqüencial.
		cArqSaida += "PG" + cNroArq + ".REM"		
	Case cTipArq $ "3|4" // Tipo + Banco + Seqüencial.
        
		If cTipArq == "3"
			cArqSaida += "PG" + cBanco + cNroArq + ".REM"						
		Else
			cArqSaida += cBanco + cNroArq + ".REM"						
		Endif

	Case cTipArq == "5" // Seqüencial.
		cArqSaida += cNroArq + ".REM"		
EndCase
                                                
If !Empty(cBcoPdr)
	cArqEnt := cDirCfg+cBcoPdr+"PE.2PE"
Else
	If lRestCall
		cArqEnt := cDirCfg+cBanco+"PE.2PE"
	Else
		cArqEnt := cGetFile("*.2PE|*.2PE",OemToAnsi("Abrir Arquivo..."),,"SERVIDOR"+cDirCfg,.T.,GETF_NOCHANGEDIR,.T.)
	Endif	         
EndIf

IF !FILE(cArqEnt)
	Help(" ",1,"NOARQPAR")
	cArqSaida := ""
	Return .F.
Else
	nHdlBco:=FOPEN(cArqEnt,0+64)
EndIF                                        	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo Saida                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nHdlSaida := BufferedWriter():New(cArqSaida)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240Grava ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Rotina de Gera‡„o do Arquivo de Remessa de Comunica‡„o      ³±±
±±³          ³Banc ria p/ Contas a Receber                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M240Grava( nTam,nDec,cConteudo )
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
±±³Fun‡„o    ³M240DBEVA ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Trata o dbeval para marcar e desmarcar item                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M240DBEVA(ExpN1,ExpD1,ExpD2)                               ³±±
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
Function M240DbEva(nLimite,dVenIni240,dVenFim240)

DbSelectArea("SE2")
dbSeek(xFilial("SE2"))
While !Eof()  .And. SE2->E2_FILIAL == xFilial("SE2")
	If SE2->(MsRLock())
		SE2->E2_OK := cMarca
		nValor   += E2_SALDO
		nQtdTit++
	Endif
	DbSkip()
End
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240Inver ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inverte as marcacoes do arquivo SE2                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M240Inverte(cMarca,oValor,oQtda,lTudo)
Local nReg := SE2->(Recno())
Local lBxTit := .T.
Default lTudo := .T.

dbSelectArea("SE2")
dbSeek(xFilial("SE2"))

While !Eof() .And. SE2->E2_FILIAL == xFilial("SE2")
	If SE2->(MsRLock())
		IF E2_OK == cMarca
			SE2->E2_OK := "  "
			SE2->(MsUnlock())
			nValor   -= E2_SALDO
			nQtdTit--
		Else
			lBxTit := .T.
			SE2->E2_OK := cMarca
			If lBxTit
				nValor   += E2_SALDO
				nQtdTit++
			Else
				SE2->E2_OK := "  "
				SE2->(MsUnlock())
			Endif
		Endif
		If !lTudo
			Exit
		Endif
	Endif
	dbSkip()
Enddo

nQtdTit:= Iif(nQtdTit<0,0,nQtdTit)
SE2->(dbGoto(nReg))
oValor:Refresh()
oQtda:Refresh()
oMark:oBrowse:Refresh(.t.)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ M240Disp ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe Valores na tela        									 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SMALLERP																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240Disp(cMarca,lInverte,oValor,oQtda)
Local lBxTit := .T.

If IsMark("E2_OK",cMarca,lInverte)
	If lBxTit
		nValor   += E2_SALDO
		nQtdTit++
	Endif
Else
	nValor   -= E2_SALDO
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
±±³Fun‡„o	 ³M240TudoOk³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se dados essenciais foram digitados 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SMALLERP															   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M240TudoOk(oDlg)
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

//If AllTrim( cContrato ) == "" .OR. AllTrim( cBanco ) == "" .OR. AllTrim( cAgencia ) == "" .OR. AllTrim( cConta ) == ""
If AllTrim( cBanco ) == "" .OR. AllTrim( cAgencia ) == "" .OR. AllTrim( cConta ) == ""
	MsgAlert( STR0045 ) //"Preenchimento dos campos Banco/Agencia/Conta/Contrato e obrigatorio"
	lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GetMoedas ºAutor  ³ Bianca Massarotto     º Data ³  30/05/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Obter as moedas utilizadas pelo sistema                       º±±
±±º          ³ Parametros:                                                   º±±
±±º          ³ Nenhum                                                        º±±
±±º          ³ Retorno:                                                      º±±
±±º          ³ aRet[n] = Codigo da moeda + Descricao                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMALLERP                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*Static Function GetMoedas()
Local aRet     := {}       ,;
aArea    := GetArea(),;
aAreaSx6 := Sx6->(GetArea()),;
cFilSx6

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa array com as moedas existentes.						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GetMv("MV_MOEDA1")
cFilSx6 := SX6->X6_FIL
While Substr(SX6->X6_VAR,1,8) == "MV_MOEDA" .And. ;
	SX6->(!Eof()) .And. SX6->X6_FIL == cFilSx6
	If Substr(SX6->X6_VAR,9,1) != "P" .AND. Substr(SX6->X6_VAR,9,2) != "CM" // Desconsiderar plural e MV_MOEDACM
		Aadd( aRet, StrZero(Val(Substr(SX6->X6_VAR,9,2)),2) + " " + GetMv(SX6->X6_VAR) )
	Endif
	SX6->(DbSkip())
EndDo
ASort(aRet)
Sx6->(RestArea(aAreaSx6))
RestArea(aArea)

Return aRet
                                */


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcoes genericas para o Banco Santander Banespa    ³
//³                                                    ³
//³Essas funcoes irão preencher os campos "CONTEUDO"   ³
//³do arquivo de formatacao do CNAB - Contas a Pagar   ³
//³do BSB                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240BData ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca campos data SE2 comforme Bordero posicionado         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240BData(cCampo)
Local cRet	:= ""
Local cData	:= ""

cData		:= Dtos(Posicione("SE2",1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),cCampo))
cRet	 	:= Right(cData,2)+SubStr(cData,5,2)+Left(cData,4)

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240CaLtSr³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula lote de servico para o Header do Lote              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240CaLtSr(cTipo)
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
±±³Fun‡„o    ³M240CvBco ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta Convenio - Empresa / Banco                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240CvBco()
Local cContr := Alltrim(SEN->EN_CONTRA)
Local cRet   := "0033"+Alltrim(SEN->EN_AGENCIA)+"0049"+StrZero(Val(cContr),8)
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240DtGer ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula Data da geracao do arquivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240DtGer()
Local cData := Dtos(Date())
Local cRet  := Right(cData,2)+SubStr(cData,5,2)+Left(cData,4)
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240HraGer³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula Hora da geracao do arquivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240HraGer()
Local cHora := Time()
Local cRet  := SubStr(cHora,1,2)+SubStr(cHora,4,2)+SubStr(cHora,7,2)
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240NrArq ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula numero sequencial do arquivo                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240NrArq()
Local cAux

If Alltrim(SEN->EN_IDCNAB) == ""
	cAux 			:= Posicione( "SEG" , 1 , SEN->(EN_BANCO+EN_AGENCIA+EN_CONTA) , "EG_ULTDSK" )
	cUltDisco	:= Soma1( Pad( SEG->EG_ULTDSK , 6 ), 6 )
Else
	cUltDisco	:= SEN->EN_IDCNAB
Endif

Return cUltDisco

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240BcFav ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca Banco / Agencia / Conta                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240BcFav(cTipo)
Local cRet := ""
Local cAux := ""

If cTipo == "B"
	cRet := Posicione("SE2",1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),"E2_BCOFAVO")
ElseIf cTipo == "A"
	cAux := ALLTRIM(Posicione("SE2",1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),"E2_AGEFAVO"))
	cRet := StrZero(Val(cAux),5)
ElseIf cTipo == "DA"
	cBco := Posicione("SE2",1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),"E2_BCOFAVO")
	cAge := Posicione("SE2",1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),"E2_AGEFAVO")
	cCta := Posicione("SE2",1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),"E2_CTAFAVO")
	cRet := Alltrim(Posicione("SA6",1,cBco+cAge+cCta,"A6_DVAGE"))	
ElseIf cTipo == "C"
	cAux := ALLTRIM(Posicione("SE2",1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),"E2_CTAFAVO"))
	cRet := StrZero(Val(cAux),12)
ElseIf cTipo == "DC"
	cBco := Posicione("SE2",1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),"E2_BCOFAVO")
	cAge := Posicione("SE2",1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),"E2_AGEFAVO")
	cCta := Posicione("SE2",1,SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE),"E2_CTAFAVO")
	cRet := Alltrim(Posicione("SA6",1,cBco+cAge+cCta,"A6_DVCTA"))
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240NrRLot³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna numero de registro no lote                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240NrRLot()
Return cRLote

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240NrLot ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna numero de lotes no arquivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240NrLot()
Return cLote


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240NrRArq³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna numero de registro no arquivo                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240NrRArq()
Return cRegArq

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M240SVlLot³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna valor total do saldo do lote                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240SVlLot()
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
±±³Fun‡„o    ³M240VlTit ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna valor total do saldo do lote                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240VlTit()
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
±±³Fun‡„o    ³M240BCNPJ ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca CNJP Empresa / Fornecedor                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240BCNPJ(cTipo)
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
	cRet:= StrZero(Val(cAux),14)
ElseIf cTipo == "3"
	//cAux:= Alltrim(CompanyInfo("M0_CNPJ"))
	//cRet:= StrZero(Val(cAux),14)
	aCadFil := FWFilManut( mv_par03 )
	cAux:= AllTrim(aCadFil[3][1][4])
	cRet:= StrZero(Val(StrTran(StrTran(StrTran(cAux,".",""),"/",""),"-","")),15)	
EndIf
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M240BAC  ³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca Agencia e Conta do Bordero                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240BAC(cTipo)
Local cRet := ""
If cTipo == "A"
	cAux := AllTrim(SEN->EN_AGENCIA)
	cRet := StrZero(Val(cAux),5)
ElseIf cTipo == "C"
	cAux := Alltrim(SEN->EN_CONTA)
	cRet := StrZero(Val(cAux),12)
ElseIf cTipo == "DV"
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
±±³Fun‡„o    ³M240CodBar³ Autor ³ Bianca Massarotto     ³ Data ³ 30/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca Codigo de Barra do Titulo                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240CodBar()
Local cCodBar := ALLTRIM(Posicione( "SE2" , 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E2_CODBAR" ))
Local cAux := ""
Local cDgA := ""
Local cDgB := ""
Local cDgC := ""
Local cDgD := ""
Local cDgE := ""
Local cRet := ""

cCodBar := StrTran(cCodBar, '.', '' )
cCodBar := StrTran(cCodBar, ' ', '' )
cDgA		:= Left(cCodBar,3)
cDgB		:= SubStr(cCodBar,4,1)
cAux		:= SubStr(cCodBar,5,27)
cDgC		:= SubStr(cAux,1,5) + SubStr(cAux,7,10) + SubStr(cAux,18,10)
cDgD		:= SubStr(cCodBar,33,1)
cDgE		:= Right(cCodBar,14)

cRet	:= cDgA + cDgB + cDgD + cDgE + cDgC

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
Function M240NumBco()
Local cRet := Posicione( "SE2" , 1 , SEN->(EN_NUM+EN_PARCELA+EN_TIPO+EN_PESSOA+EN_SERIE) , "E2_NUMBCO" )
Return cRet
//////////////////////////////////////////////


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M240CnabPg³ Autor ³ Rafael O. de Almeida ³ Data ³ 15/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera Arquivo Remessa Pagamento                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/             
Function M240CnabPg(lRestCall, oDados)

Local aAreaOld 	:= GetArea()
Local aAreaSe2 	:= SE2->(GetArea())
Local aAreaSen 	:= SEN->(GetArea())
Local aAreaSe4 	:= SE4->(GetArea())
Local aMsgErr	:= {}      

Local cBanco 	:= ""
Local cAgencia	:= ""
Local cConta 	:= ""  
Local cSubConta := ""   
Local cNumBor	:= ""   
Local nXi 		:= 1

Local lFirst := .T.
Local aParamBankId
Local xBanco
Local xAgencia
Local xConta

Local cRetorno1   := ""
Local cRetorno2   := ""
Local cRetorno3   := ""
Local nHandle     := 0
Local nTam        := 0
Local cDadosArq   := ""
Local cBuffer     := ""
Local cJsonTitulo := ""
Local lRet        := .F.
Local aBordero    := {}
Local aIgnorados  := {}
Local cDrive      := ""
Local cDir        := ""
Local cNome       := ""
Local cExt        := ""
	
Default lRestCall := .F.

Private nHdlBco		:= 0
Private nHdlSaida	:= 0

Private cArqSaida   := ""
Private cUltDisco	:= "" 
Private nSeq       	:= 0
Private nSomaValor	:= 0
Private nSomaVlLote	:= 0
Private nQtdTotTit	:= 0
Private nQtdTitLote	:= 0
Private nSomaAcres	:= 0
Private nSomaDecre	:= 0
Private nBorderos	:= 0
Private nTotCnab2	:= 0 // Contador de Lay-out nao deletar 
Private nLinha		:= 0 // Contador de Linhas nao deletar 
Private nLinhaArq    := 1

/*Variaveis usadas no arquivo de configuração.*/
Private nNumLote	:= 1 //Numero do Lote.
Private nNumReg		:= 0 //Numero do registro.
Private nQtdLote	:= 0 //Quantidade de Lotes no arquivo.
Private nQtdRegLot	:= 0 //Quantidade de registros no lote.
Private nQtdRegArq	:= 1 //Quantidade de registros no arquivo.
Private nVlrTotLot	:= 0 //Valor total dos titulo no lote.
Private nVlrTotArq	:= 0 //Valor total dos titulo no arquivo.
Private aLinhasBlq  := {}//Array com as linhas que não devem ser processadas no arquivo.
Private aLinDet		:= {}
Private nNumRegLot	:= 0     
Private lCnabOk		:= .T.
Private cBcoPdr		:= AllTrim(GetMv("MV_BANCO"))
Private cArqEnt		:= ""   

If lRestCall
	aParamBankId := SmParentKey(oDados[#"parametersBankid"], "parametersBank")
	
	If ValType(aParamBankId) != "A" .Or. Len(aParamBankId) < 4
		Help(2,"Sub-Conta","Parametros referente a Sub-Conta nao recebidos!","")
		Return .F.
	Endif
	
	xBanco    := Pad(aParamBankId[1], Len(SEG->EG_CODIGO))
	xAgencia  := Pad(aParamBankId[2], Len(SEG->EG_AGENCIA))
	xConta    := Pad(aParamBankId[3], Len(SEG->EG_CONTA))
	cSubConta := Pad(aParamBankId[4], Len(SEG->EG_SUBCTA))
	
	If  Empty(xBanco) .Or. Empty(xAgencia) .Or. Empty(xConta) .Or. Empty(cSubConta)
		Help(2,"Sub-Conta","Parametros referente a Sub-Conta nao recebidos!","")
		Return .F.
	EndIf
	
Endif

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

dbSelectArea("SE2")
dbSetOrder(1)

dbSelectArea("SA6")
dbSetOrder(1)

dbSelectArea("SEN")
dbSetOrder(3)
dbSeek(xFilial("SEN")+ MV_PAR01,.T.)

If ! SEN->(Eof()) .And. SEN->EN_NUMBOR >= mv_par01 .And. SEN->EN_NUMBOR <= mv_par02
	While SEN->(!Eof()) .And. SEN->EN_NUMBOR <= mv_par02 .And. SEN->EN_FILIAL == xFilial("SEN")   
		
		/*Despreza borderos de outras carteiras*/
		If SEN->EN_CART != "2"
			SEN->(DbSkip())
			Loop
		Endif
		
		/*Na API, ignora bordero de banco diferente do parametro recebido.*/
		If  lRestCall .And. SEN->( (EN_BANCO <> xBanco) .And. (EN_AGENCIA <> xAgencia) .And. (EN_CONTA <> xConta) )
			SEN->(DbSkip())
			Loop
		EndIf            
		
			/*Verifica se o arquivo foi aberto corretamente.*/    
		If nHdlBco <= 0 .And. !AbrePar(SEN->EN_BANCO,lRestCall)
			aAdd(aMsgErr,"Erro ao abrir o arquivo de configuração.")
			SEN->(dbSkip())           
			lCnabOk := .F.
			Exit
		EndIf
		
		/*Valida o se o banco do bordero é o mesmo do layout escolhido*/
		If !(SubStr(cArqEnt,11,3) == SEN->EN_BANCO)
			Help(2,"CNABCONF",  "Arquivo de configuração diferente do banco do bordero:"+Chr(13)+Chr(10)+;
								"Arquivo para o banco: "+SubStr(cArqEnt,11,3)+;
								"Banco do bordero: "+SEN->EN_BANCO, "")
			
			If !lRestCall
				MsgStop("Não foi possível gerar o CNAB a partir do bordero: "+SEN->EN_NUMBOR+Chr(13)+Chr(10)+;
						"Os borderos anteriores foram gerados normamente")
				
				If !Empty(cBcoPdr)
					MsgStop("Verifique o parametro MV_BANCO")
				EndIf
			Endif				
			
			lCnabOk:= .F.
			Exit
			
		EndIf
	
		/*Ignora bordero de banco diferentes.*/
		If (cBanco <> SEN->EN_BANCO) .And. (cAgencia <> SEN->EN_AGENCIA) .And. (cConta <> SEN->EN_CONTA) 
	        If  (lRestCall .And. Empty(cBanco)) .Or.;
				(!lRestCall .And. MsgYesNo("Deseja gerar CNAB para a conta: "+SEN->EN_BANCO+SEN->EN_AGENCIA+SEN->EN_CONTA))
				cBanco		:= SEN->EN_BANCO
				cAgencia	:= SEN->EN_AGENCIA
				cConta		:= SEN->EN_CONTA 
	
				/*Escolhe a sub-conta no parametros de banco.*/
				If !lRestCall
					cSubConta := SmParBanco(cBanco,cAgencia,cConta)
					If Empty(cSubConta)
						Help(2,"Sub-Conta","Não existe sub-conta para esta conta: "+cBanco+"/"+cAgencia+"/"+cConta, "Cadastre a Sub-Conta!")
		
						nHdlSaida:Close(.T.)
						FClose(nHdlBco)
						
						RestArea(aAreaSe2)
						RestArea(aAreaSe4)
						RestArea(aAreaSen)
						RestArea(aAreaOld)
						Return .F.
					EndIf
				Endif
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
				If lRestCall .Or. MsgYesNo("Deseja continuar?")
					If  lRestCall .And. Empty(Ascan(aIgnorados, SEN->EN_NUMBOR))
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
		SA6->(dbSeek(xFilial("SA6")+SEN->EN_BANCO+SEN->EN_AGENCIA+SEN->EN_CONTA))
		If SA6->(Eof())
			aAdd(aMsgErr,"Banco não cadastrado: "+SEN->EN_BANCO+SEN->EN_AGENCIA+SEN->EN_CONTA)
			If  lRestCall .And. Empty(Ascan(aIgnorados, SEN->EN_NUMBOR))
				aadd(aIgnorados, SEN->EN_NUMBOR)  //Somente o numero dos borderos nao processados
			EndIf  
			SEN->(dbSkip())
			Loop		
		EndIf                                  
		
		/*Verifica se o arquivo foi aberto corretamente.*/    
		If nHdlBco <= 0 .And. !AbrePar(SEN->EN_BANCO)
			aAdd(aMsgErr,"Erro ao abrir o arquivo de configuração.")
			SEN->(dbSkip())   
			Exit
		EndIf
	
		SE2->(dbSeek(xFilial("SE2")+SEN->EN_NUM+SEN->EN_PARCELA+SEN->EN_TIPO+SEN->EN_PESSOA+SEN->EN_SERIE))
		If SE2->(!Eof()) .And. SE2->E2_SALDO > 0 
			SA1->(dbSeek(xFilial("SA1")+SE2->E2_PESSOA))
			If cNumBor <> SEN->EN_NUMBOR   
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
					nNumRegLot := 0
					SmGerCnab("1H")
					If !lCnabOK
						Exit
					EndIf
				EndIf
				cNumBor := SEN->EN_NUMBOR
				nSeq++                  
				nSomaVlLote += SE2->E2_SALDO
				nQtdTitLote++    
				nQtdLote++
				nNumReg := 0
				nQtdRegLot := 0     
				nVlrTotLot := 0
			EndIf
	
			nNumReg++
			//nQtdRegArq++
			nVlrTotLot += SE2->E2_SALDO
			nVlrTotArq += SE2->E2_SALDO
			
			nSomaValor += SE2->E2_SALDO
			nQtdTotTit++
			nTotCnab2++
			nLinha++
		
			/*nMult 	:= SE2->E2_TXMULTA
			nDesc	:= SE2->E2_VLRDESC  
			cMsgSac := SE2->E2_MSGSAC*/
	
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
			            
			If Empty(SE2->E2_IDCNAB) 
				Reclock("SE2",.F.)
			  		SE2->E2_IDCNAB := cUltDisco
				MsUnlock()
			Endif
			If  lRestCall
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
	
	If !lFirst      
		nLinha++
		SmGerCnab("1T")
		SmGerCnab("0T")
	EndIf
	                  
	If Type("nHdlSaida") == "O"
		nHdlSaida:Close()
	EndIf
	FClose(nHdlBco)   
	
	If  lRestCall 
		If !Empty(cArqSaida)
			cRetorno1 := '{ "fileName" : !fileName!, "fileContent" : "!fileContent!", "items" : [!items!], "ignoredBorderoIds" : !ignoredBorderoIds! }'
			cRetorno2 := '{ "borderoId" : !borderoId!, "accountsPayableIds" : !accountsPayableIds! }'
			cRetorno3 := ''
		
			For nXi := 1 to Len(aBordero)
				cRetorno3 += If(nXi > 1, ",", "") + cRetorno2
				cRetorno3 := StrTran(cRetorno3, "!borderoId!", SmTrimJSon(aBordero[nXi][1]))
				cRetorno3 := StrTran(cRetorno3, "!accountsPayableIds!", SmTrimJSon(aBordero[nXi][2]))
			Next nXi
		
			SplitPath( cArqSaida, @cDrive, @cDir, @cNome, @cExt )
		
			cRetorno1 := StrTran(cRetorno1, "!items!"            , cRetorno3)
			cRetorno1 := StrTran(cRetorno1, "!fileName!"         , SmTrimJSon(cNome+cExt))
			cRetorno1 := StrTran(cRetorno1, "!ignoredBorderoIds!", SmTrimJSon(aIgnorados))
		
			nHandle   := FOpen(cArqSaida)
			cDadosArq := ""
		
			If  (nHandle < 0)
				Help(2,"OPENERRO","Erro de reabertura do arquivo gerado!","")
				lRet := .F.
			Else
				//Leitura do arquivo CNAB e transmissão do conteudo via Json.
				nTam := FSEEK(nHandle, 0, 2)
				FSEEK(nHandle, 0) //Inicio do Arquivo
				Do  While .T.
					cBuffer := ""
		
					FRead(nHandle, @cBuffer, 600000)
		
					If  Empty(cBuffer)
						Exit
					EndIf
		
					cDadosArq += cBuffer
					
					If  (Len(cBuffer) < 600000)
						Exit
					EndIf
				EndDo
				FCLOSE(nHandle)
		
				cDadosArq := Encode64(cDadosArq)
		
				cRetorno1 := StrTran(cRetorno1, "!fileContent!", cDadosArq)
		
				SmRestResponse(cRetorno1)
		
				lRet := .T.
		
			EndIf
		Else
			Help(2,"CNAB","Nenhum título a pagar encontrado nos borderôs informados ou ñão foi encontrado arquivo de configuração para o banco dos títulos","")
			lRet := .F.
		Endif	
	Else
		If lCnabOk
			MsgAlert( "Foi gerado o arquivo: " + HtmlFName(cArqSaida) )
		Else       
			MsgAlert( "O arquivo gerado pode conter erros verifique seu arquivo de configuração de acordo com as mensagens infromadas: " + HtmlFName(cArqSaida) )
		EndIf
		lRet := .T.
	Endif
Else
	Help(2,"CNAB","Borderô inicial não encontrado","")
	lRet := .F.
Endif
	
RestArea(aAreaSe2)
RestArea(aAreaSe4)
RestArea(aAreaSen)
RestArea(aAreaOld)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM1M240   ºAutor  ³Microsiga           º Data ³  07/28/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui o Bordero selecionado                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Contas a Pagar/Bordero                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M240Exclui() 

Local cSeek 
Local cChave
Local lRet := .T.
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)

cSeek := SE2->E2_NUMBOR+SE2->E2_PESSOA+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_SERIE

dbSelectArea("SEN")
dbSetOrder(3)
dbSeek(xFilial("SEN")+cSeek)
If !EMPTY(SE2->E2_NUMBOR)
	If lRestCall .Or. MsgNoYes(STR0072,STR0073) //"Deseja excluir título do Borderô?"
		If SE2->E2_VALOR == SE2->E2_SALDO .And. SE2->E2_STATUS <> "1" 
			While !Eof() .And. EN_NUMBOR+EN_PESSOA+EN_NUM+EN_PARCELA+EN_TIPO+EN_SERIE == cSeek ;
								.And. SEN->EN_FILIAL == xFilial("SEN")
							
				// Borderos gerados em versao anterior
				cChave := SEN->EN_NUM+SEN->EN_PARCELA+SEN->EN_TIPO+SEN->EN_PESSOA
				Begin Transaction	
				dbSelectArea("SE2")
				dbSetOrder(1)
				dbSeek(xFilial("SE2")+cChave)
				If SE2->E2_SALDO > 0
					lDeleta := .T.
					If lDeleta
						RecLock("SE2")
						Replace E2_NUMBOR With Space(6)
						Replace E2_IDCNAB With ""
						MsUnlock()
							
						dbSelectArea("SEN")
						RecLock("SEN",.F.,.T.)
						dbDelete()
						MsUnlock()
					Endif
				Endif
				
				dbSelectArea("SEN")
			  	dbSkip()
				End Transaction	  	
			Enddo
			If lRestCall
				SmRestResponse( ' { "result": ' + SmTrimJson(STR0069+" "+SE2->E2_NUM+" "+STR0070) + '}'	)//"Título excluído com sucesso!"
			Else
				MsgInfo(STR0069+" "+SE2->E2_NUM+" "+STR0070	)//"Título excluído com sucesso!"
			Endif		 	 
		Else
			Help(2,"M240Exclui",STR0067,STR0068) //"Este título já foi encerrada, ou possui baixa parcial, ou Cheque gerado ou foi baixado por renegociação."
			Return .F.
		EndIf 
	EndIf
Else
	Help(2,"M240Exclui",STR0071)  //"Borderô não gerado para este título"
	lRet := .T.
EndIf 

Return lRet