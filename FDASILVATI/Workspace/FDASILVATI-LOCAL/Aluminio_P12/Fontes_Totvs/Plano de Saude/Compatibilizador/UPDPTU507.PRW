#Include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPTU507 ³ Autor ³ Microsiga		     ³ Data ³ 26/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 	                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPTU507()
Local nOpca       := 0
Local aSays       := {}, aButtons := {}   
Local aRecnoSM0   := {}  
Local lOpen       := .F.

Private nModulo   := 33 // modulo SIGAPLS
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {} 
Private oMainWnd 
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cFNC      := "TTIEDT"
Private cRef      := "Atualização PTUA 500 com criação registro R507 - Cobrança de "
Private cRef1     := "Reembolso de Anestesista - versão 6.3"
Private cAlias    := ''

Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")	
aadd(aSays,"e demais ajustes referentes a FNC abaixo:")				
aadd(aSays,"   Chamado: " + cFnc)
aadd(aSays,"   Referência: " + cRef)	
aadd(aSays,cRef1)
aadd(aSays,"Atenção: efetuar backup dos dicionários e do banco de dados previamente ")   	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro , aSays , aButtons ,, 230 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?" , {"Sim","Não"}) == 1
          Processa( {|| UpdEmp( aRecnoSM0 , lOpen ) } , "Processando " , "Aguarde , processando preparação dos arquivos" , .F. ) 
    Endif
Endif

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSProc  ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 08.01.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PLSProc( lEnd , aRecnoSM0 , lOpen )

Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local lSel      := .T.
Local cCodigo:= ""
	
ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
ProcessMessage()

If lOpen

	lSel:=.F.

	For nI := 1 To Len(aRecnoSM0)
	
		DbSelectArea("SM0")
  		DbGotop()
 		SM0->(dbGoto(aRecnoSM0[nI,9]))
		 			
		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		Endif 
		lSel:=.T.   
		
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		cCodigo := SM0->M0_CODIGO
 		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Grupo Empresa: " + aRecnoSM0[nI][2] + CHR(13) + CHR(10)
		
		ProcRegua(8)
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()  

		IncProc("Atualizando dicionário de campos...")
		ProcessMessage()    
	
	    cTexto += GeraSX2()
	    cTexto += Replicate("-",50)+CHR(13)+CHR(10)
		
		cTexto += PlsAtuSX3()
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)  
		
  	    cTexto += GeraSIX()
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)
	
		cCodigo := SM0->M0_CODIGO
		__SetX31Mode(.F.)
		
		For nX := 1 To Len(aArqUpd)
		
			IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
			
			ProcessMessage()
			
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			
			X31UpdTable(aArqUpd[nx])
			
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atenção!", "Ocorreu um erro desconhecido durante a atualização da tabela: "+ aArqUpd[nx] + ". Verifique a integridade do dicionário e da tabela.",{"Continuar"},2)
				cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "+aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf
			
			dbSelectArea(aArqUpd[nx])
	  			  		
		Next nX

		RpcClearEnv()
		
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
		
	Next nI 
	   
	If lOpen
	
		cTexto := "Log da atualização "+CHR(13)+CHR(10)+cTexto 
		
		if !lSel 
			cTexto+= "Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		
		DEFINE MSDIALOG oDlg TITLE "Atualização concluída." From 3,0 to 340,417 PIXEL
		
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		
		oMemo:bRClicked := {||AllwaysTrue() } 
		
		oMemo:oFont:=oFont
		
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
	
EndIf
		
Return(.T.)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSX3 ³ Autor ³ Diogo Ximenes         ³ Data ³ 01.01.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX3                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSX3           := {}
Local ni              := 0
Local nj              := 0
Local lSX3	         := .F.
Local cTexto         := ""
Local cAlias         := ""   
Local cOrdem         := ""
Local aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
                   "X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
                   "X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                   "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
                   "X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
                   "X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME",;
                   "X3_IDXSRV","X3_ORTOGRA" ,"X3_IDXFLD"}     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Usado, Reservado e Nivel                                                   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                       
DbSelectarea("SX3")
SX3->(DbSetOrder(2))
// Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek("BA1_CODEMP")) // Este campo nao eh obrigatorio e permite alterar
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cReserv := "şA"//SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_NIVEL"  $ SX3->(FieldName(nI))
			nNivel  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next
EndIf    

If SX3->(MsSeek("BA1_FILIAL")) // campo filial
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cResfil := "†A" //SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_NIVEL"  $ SX3->(FieldName(nI))
			nNivFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next
EndIf        

SX3->(DbSetOrder(1))
SX3->(MsSeek("B44"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B44"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"B44",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"B44_REEANE",; // X3_CAMPO
			"C",; // X3_TIPO
			1,; // X3_TAMANHO
			0,; // X3_DECIMAL
			"Anestesista?",; // X3_TITULO
			"Anestesista?",; // X3_TITSPA
			"Anestesista?",; // X3_TITENG
			"Reembolso de Anestesista?",; // X3_DESCRIC
			"Reembolso de Anestesista?",; // X3_DESCSPA
			"Reembolso de Anestesista?",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"Pertence('01') .Or. Vazio()",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO			
			'"0"',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"1=Sim;0=Não",; // X3_CBOX
			"1=Sim;0=Não",; // X3_CBOXSPA
			"1=Sim;0=Não",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"2",; // X3_FOLDER
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD     
			{"Informa se é Reembolso de Anestesista"}})	// HELP 
	cTexto += 'Foi incluído o campo "B44_REEANE" com sucesso' + CHR(13) + CHR(10) 
EndIf

SX3->(MsSeek("BD5"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD5"
	cOrdem := Soma1(SX3->X3_ORDEM,2)


	AADD(aSX3,{"BD5",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BD5_REEANE",; // X3_CAMPO
			"C",; // X3_TIPO
			1,; // X3_TAMANHO
			0,; // X3_DECIMAL
			"Anestesista?",; // X3_TITULO
			"Anestesista?",; // X3_TITSPA
			"Anestesista?",; // X3_TITENG
			"Reembolso de Anestesista?",; // X3_DESCRIC
			"Reembolso de Anestesista?",; // X3_DESCSPA
			"Reembolso de Anestesista?",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"Pertence('01') .Or. Vazio()",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO			
			'"0"',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"1=Sim;0=Nao ",; // X3_CBOX
			"1=Sim;0=Não",; // X3_CBOXSPA
			"1=Sim;0=Não",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD     
			{"Informa se é Reembolso de Anestesista"}})	// HELP 
	cTexto += 'Foi incluído o campo "BD5_REEANE" com sucesso' + CHR(13) + CHR(10) 
	
	cOrdem := soma1(cOrdem)
	AADD(aSX3,{"BD5",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BD5_ENV507",; // X3_CAMPO
			"C",; // X3_TIPO
			1,; // X3_TAMANHO
			0,; // X3_DECIMAL
			"Envio R507?",; // X3_TITULO
			"Envio R507?",; // X3_TITSPA
			"Envio R507?",; // X3_TITENG
			"Envio Arquivo R507?",; // X3_DESCRIC
			"Envio Arquivo R507?",; // X3_DESCSPA
			"Envio Arquivo R507?",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"Pertence('01') .Or. Vazio()",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO			
			'"0"',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"1=Sim;0=Não",; // X3_CBOX
			"1=Sim;0=Não",; // X3_CBOXSPA
			"1=Sim;0=Não",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD     
			{"Informa se já foi enviado o PTU 500 Registro R507"}})	// HELP

    cTexto += 'Foi incluído o campo "BD5_ENV507" com sucesso' + CHR(13) + CHR(10)  
    
	cOrdem := soma1(cOrdem)
	AADD(aSX3,{"BD5",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BD5_PRE507",; // X3_CAMPO
			"C",; // X3_TIPO
			3,; // X3_TAMANHO
			0,; // X3_DECIMAL
			"Prefixo R507",; // X3_TITULO
			"Prefixo R507",; // X3_TITSPA
			"Prefixo R507",; // X3_TITENG
			"Prefixo Titulo R507",; // X3_DESCRIC
			"Prefixo Titulo R507",; // X3_DESCSPA
			"Prefixo Titulo R507",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO			
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD     
			{"Informa a Prefixo do titulo do PTU R507"}})	// HELP
	
	cTexto += 'Foi incluído o campo "BD5_PRE507" com sucesso' + CHR(13) + CHR(10)  

	cOrdem := soma1(cOrdem)
	AADD(aSX3,{"BD5",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BD5_NUM507",; // X3_CAMPO
			"C",; // X3_TIPO
			9,; // X3_TAMANHO
			0,; // X3_DECIMAL
			"Num Tit R507",; // X3_TITULO
			"Num Tit R507",; // X3_TITSPA
			"Num Tit R507",; // X3_TITENG
			"Numero Titulo R507",; // X3_DESCRIC
			"Numero Titulo R507",; // X3_DESCSPA
			"Numero Titulo R507",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO			
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"018",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD     
			{"Informa o Numero do titulo do PTU R507"}})	// HELP
	
	cTexto += 'Foi incluído o campo "BD5_NUM507" com sucesso' + CHR(13) + CHR(10)  

	cOrdem := soma1(cOrdem)
	AADD(aSX3,{"BD5",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BD5_PAR507",; // X3_CAMPO
			"C",; // X3_TIPO
			1,; // X3_TAMANHO
			0,; // X3_DECIMAL
			"Parc R507",; // X3_TITULO
			"Parc R507",; // X3_TITSPA
			"Parc R507",; // X3_TITENG
			"Parcela Titulo R507",; // X3_DESCRIC
			"Parcela Titulo R507",; // X3_DESCSPA
			"Parcela Titulo R507",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO			
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"011",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD     
			{"Informa a Parcela do titulo do PTU R507"}})	// HELP
	
	cTexto += 'Foi incluído o campo "BD5_PAR507" com sucesso' + CHR(13) + CHR(10)  

	cOrdem := soma1(cOrdem)
	AADD(aSX3,{"BD5",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BD5_TIP507",; // X3_CAMPO
			"C",; // X3_TIPO
			3,; // X3_TAMANHO
			0,; // X3_DECIMAL
			"Tip R507",; // X3_TITULO
			"Tip R507",; // X3_TITSPA
			"Tip R507",; // X3_TITENG
			"Tipo Titulo R507",; // X3_DESCRIC
			"Tipo Titulo R507",; // X3_DESCSPA
			"Tipo Titulo R507",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO			
			'',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD     
			{"Informa o Tipo do Título do PTU R507"}})	// HELP
	
	cTexto += 'Foi incluído o campo "BD5_TIP507" com sucesso' + CHR(13) + CHR(10)  

EndIf

SX3->(MsSeek("BK6"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BK6"
	cOrdem := Soma1(SX3->X3_ORDEM,2)

	AADD(aSX3,{"BK6",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BK6_CODBAU",; // X3_CAMPO
			"C",; // X3_TIPO
			6,; // X3_TAMANHO
			0,; // X3_DECIMAL
			"Rede Ref",; // X3_TITULO
			"Rede Ref",; // X3_TITSPA
			"Rede Ref",; // X3_TITENG
			"Rede Referênciada",; // X3_DESCRIC
			"Rede Referênciada",; // X3_DESCSPA
			"Rede Referênciada",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO			
			'',; // X3_RELACAO
			"BAUPLS",; // X3_F3
			0,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD     
			{"Informe Codigo Prestador Referenciado"}})	// HELP 
	cTexto += 'Foi incluído o campo "BK6_CODBAU" com sucesso' + CHR(13) + CHR(10)     
EndIf

SX3->(MsSeek("BTF"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BTF"
	cOrdem := Soma1(SX3->X3_ORDEM,2)

	AADD(aSX3,{"BTF",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BTF_REEANE",; // X3_CAMPO
			"C",; // X3_TIPO
			1,; // X3_TAMANHO
			0,; // X3_DECIMAL
			"Anestesista?",; // X3_TITULO
			"Anestesista?",; // X3_TITSPA
			"Anestesista?",; // X3_TITENG
			"Reembolso de Anestesista?",; // X3_DESCRIC
			"Reembolso de Anestesista?",; // X3_DESCSPA
			"Reembolso de Anestesista?",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO			
			'"0"',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"1=Sim;0=Nao ",; // X3_CBOX
			"1=Sim;0=Nao",; // X3_CBOXSPA
			"1=Sim;0=Nao",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD     
			{"Indica se é Reembolso de Anestesista"}})	// HELP 
	
	cTexto += 'Foi incluído o campo "BTF_REEANE" com sucesso' + CHR(13) + CHR(10)  
Endif

SX3->(MsSeek("BTO"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BTO"
	cOrdem := Soma1(SX3->X3_ORDEM,2)

	AADD(aSX3,{"BTO",; // 1 - X3_ARQUIVO
			cOrdem,; // X3_ORDEM
			"BTO_REEANE",; // X3_CAMPO
			"C",; // X3_TIPO
			1,; // X3_TAMANHO
			0,; // X3_DECIMAL
			"Anestesista?",; // X3_TITULO
			"Anestesista?",; // X3_TITSPA
			"Anestesista?",; // X3_TITENG
			"Reembolso de Anestesista?",; // X3_DESCRIC
			"Reembolso de Anestesista?",; // X3_DESCSPA
			"Reembolso de Anestesista?",; // X3_DESCENG
			"@!",; // X3_PICTURE
			"",; // X3_VALID
			"€€€€€€€€€€€€€€ ",; // X3_USADO			
			'"0"',; // X3_RELACAO
			"",; // X3_F3
			0,; // X3_NIVEL
			"€€",; // X3_RESERV
			"",; // X3_CHECK
			"",; // X3_TRIGGER
			"S",; // X3_PROPRI
			"N",; // X3_BROWSE
			"A",; // X3_VISUAL
			"R",; // X3_CONTEXT
			"",; // X3_OBRIGAT
			"",; // X3_VLDUSER
			"1=Sim;0=Nao ",; // X3_CBOX
			"",; // X3_CBOXSPA
			"",; // X3_CBOXENG
			"",; // X3_PICTVAR
			"",; // X3_WHEN
			"",; // X3_INIBRW
			"",; // X3_GRPSXG
			"",; // X3_FOLDER
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD     
			{"Indica se é Reembolso de Anestesista"}})	// HELP 

	cTexto += 'Foi incluído o campo "BTO_REEANE" com sucesso' + CHR(13) + CHR(10)  

Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BRJ                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(MsSeek("BRJ"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BRJ"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	
	aAdd(aSX3,{	"BRJ",;						  	// Arquivo
			cOrdem,;							// Ordem
			"BRJ_TIPLOT",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Tipo Lote",;		    	 	 	// Titulo
			"Tipo Lote",; 						// Titulo SPA
			"Tipo Lote",; 			 			// Titulo ENG
			"Tipo Lote",;	 	    			// Descricao
			"Tipo Lote",;						// Descricao SPA
			"Tipo Lote",;		 		 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=Fatura Normal;2=Reembolso Anestesista",;// CBox 
			"1=Fatura Normal;2=Reembolso Anestesista",;// CBox SPA
			"1=Fatura Normal;2=Reembolso Anestesista",;// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Tipo do lote importado."}})			// HELP 
    cTexto += 'Foi incluído o campo "BRJ_TIPLOT" com sucesso' + CHR(13) + CHR(10)      
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BR8                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(MsSeek("BR8"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BR8"
	cOrdem := Soma1(SX3->X3_ORDEM,2)

	aAdd(aSX3,{	"BR8",;						  	// Arquivo
			cOrdem,;							// Ordem
			"BR8_VLRANE",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"Vlr.Reemb.Ane",;		    	  	// Titulo
			"Vlr.Reemb.Ane",; 					// Titulo SPA
			"Vlr.Reemb.Ane",; 			 		// Titulo ENG
			"Valor Reembolso Anestesista",;	 	// Descricao
			"Valor Reembolso Anestesista",;		// Descricao SPA
			"Valor Reembolso Anestesista",;	    // Descricao ENG
			"@E 999,999,999.99",; 				// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox 
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Valor do reembolso de anestesista"}})// HELP   
	cTexto += 'Foi incluído o campo "BR8_VLRANE" com sucesso' + CHR(13) + CHR(10) 

Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B7Q                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_FILIAL",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Filial",;		     	    		// Titulo
			"Filial",; 							// Titulo SPA
			"Filial",; 			 				// Titulo ENG
			"Filial",;	 	    	    		// Descricao
			"Filial",;						    // Descricao SPA
			"Filial",; 	   			 	    	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResfil,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Filial do sistema."}})	// HELP 
    cTexto += 'Foi incluído o campo "B7Q_FILIAL" com sucesso' + CHR(13) + CHR(10)   
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_CODBRJ",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Cód.Import.",;		    	 	 	// Titulo
			"Cód.Import.",; 					// Titulo SPA
			"Cód.Import.",; 			 		// Titulo ENG
			"Código Importação",;	 	    	// Descricao
			"Código Importação",;				// Descricao SPA
			"Código Importação",; 		 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResfil,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Código da importação realizada."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_CODBRJ" com sucesso' + CHR(13) + CHR(10)     
    
 
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_SEQGUI",;					    // Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Seq.Guia",;		    	 	 	// Titulo
			"Seq.Guia",; 					// Titulo SPA
			"Seq.Guia",; 			 		// Titulo ENG
			"Sequencial Guia",;	 	    	// Descricao
			"Sequencial Guia",;				// Descricao SPA
			"Sequencial Guia",; 		 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResfil,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Sequencial da guia."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_SEQGUI" com sucesso' + CHR(13) + CHR(10)    
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_NRSEQ",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Seq.Arquiv",;		    	 	 	// Titulo
			"Seq.Arquiv",; 				  		// Titulo SPA
			"Seq.Arquiv",; 			 			// Titulo ENG
			"Número Seq.Arquivo",;	 	   		// Descricao
			"Número Seq.Arquivo",;				// Descricao SPA
			"Número Seq.Arquivo",; 		 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Sequencial do arquivo."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_NRSEQ" com sucesso' + CHR(13) + CHR(10)  
       
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_LOTE",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Lote",;		    	 	  		// Titulo
			"Lote",; 				  			// Titulo SPA
			"Lote",; 			 	  			// Titulo ENG
			"Lote",;	 	      				// Descricao
			"Lote",;			 				// Descricao SPA
			"Lote",; 		 	  				 // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Lote informado no arquivo."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_LOTE" com sucesso' + CHR(13) + CHR(10)  
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_NOTA",;					    // Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Nota",;		    	 	  		// Titulo
			"Nota",; 				  			// Titulo SPA
			"Nota",; 			 	  			// Titulo ENG
			"Nota",;	 	      				// Descricao
			"Nota",;			 				// Descricao SPA
			"Nota",; 		 	  				 // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Nota informada no arquivo."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_NOTA" com sucesso' + CHR(13) + CHR(10)   
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_CODOPE",;					    // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Cód.Oper.",;		    	 		// Titulo
			"Cód.Oper.",; 				  		// Titulo SPA
			"Cód.Oper.",; 			 	  		// Titulo ENG
			"Código Operadora",;	 	      	// Descricao
			"Código Operadora",;			 	// Descricao SPA
			"Código Operadora",; 		 	  	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Código da Operadora"}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_CODOPE" com sucesso' + CHR(13) + CHR(10) 

cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_MATRIC",;					    // Campo
			"C",;								// Tipo
			 17,;								// Tamanho
			 0,;								// Decimal
			"Matric.",;		    	 			// Titulo
			"Matric.",; 				  		// Titulo SPA
			"Matric.",; 			 	  		// Titulo ENG
			"Matrícula",;	 	    		  	// Descricao
			"Matrícula",;			 			// Descricao SPA
			"Matrícula",; 		 	  			// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Código da Operadora"}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_MATRIC" com sucesso' + CHR(13) + CHR(10)


cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_NOMUSR",;					    // Campo
			"C",;								// Tipo
			 25,;								// Tamanho
			 0,;								// Decimal
			"Nome Usuario",;		   			// Titulo
			"Nome Usuario.",; 			  		// Titulo SPA
			"Nome Usuario",; 		 	  		// Titulo ENG
			"Nome Usuario",;	 	   		  	// Descricao
			"Nome Usuario",;		 			// Descricao SPA
			"Nome Usuario",; 			  			// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Nome do usuário"}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_NOMUSR" com sucesso' + CHR(13) + CHR(10)     
    
    
cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_DATNAS",;					    // Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Data Nasc.",;		   		 		// Titulo
			"Data Nasc.",; 			  			// Titulo SPA
			"Data Nasc.",; 		 	  			// Titulo ENG
			"Data de nascimento",;	 	   		// Descricao
			"Data de nascimento",;		 		// Descricao SPA
			"Data de nascimento",; 			 	// Descricao ENG
			"",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Data de nascimento"}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_DATNAS" com sucesso' + CHR(13) + CHR(10)  
    
    
cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_SEXO",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Sexo",;		   		 			// Titulo
			"Sexo",; 			  				// Titulo SPA
			"Sexo",; 		 	  				// Titulo ENG
			"Sexo",;	 	   					// Descricao
			"Sexo",;		 					// Descricao SPA
			"Sexo",; 						 	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=Masculino;2=Feminino",;			// CBox
			"1=Masculino;2=Femenino",;			// CBox SPA
			"1=Male;2=Female",;		 			// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Sexo do paciente"}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_SEXO" com sucesso' + CHR(13) + CHR(10)     
    
 
cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_ATERNA",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Recem-Nasc.",;		   	 			// Titulo
			"Recien Nacid",; 					// Titulo SPA
			"Newborn",; 		 	  			// Titulo ENG
			"Atendimento Recem Nascido",;			// Descricao
			"Atencion Recien Nacido",;			// Descricao SPA
			"Attenddance to newborn",; 		 	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=Sim;0=Nao",;		  				// CBox
			"1=Si;0=No",;		   				// CBox SPA
			"1=Yes;0=No",;		 	 			// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Indica se é atendimento recém-nato"}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_ATERNA" com sucesso' + CHR(13) + CHR(10)  
                                                                                   
           
cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_DATSER",;					    // Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Data Serv.",;		   		 		// Titulo
			"Data Serv.",; 			  			// Titulo SPA
			"Data Serv.",; 		 	  			// Titulo ENG
			"Data do Serviço",;		 	   		// Descricao
			"Data do Serviço",;		 			// Descricao SPA
			"Data do Serviço",; 			 	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Data do serviço"}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_DATSER" com sucesso' + CHR(13) + CHR(10)    
    
    
cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_DATREE",;					    // Campo
			"D",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Data Reemb.",;		   		 		// Titulo
			"Data Reemb.",; 			  			// Titulo SPA
			"Data Reemb.",; 		 	  			// Titulo ENG
			"Data do Reembolso",;		 	   		// Descricao
			"Data do Reembolso",;		 			// Descricao SPA
			"Data do Reembolso",; 			 	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Data do serviço"}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_DATREE" com sucesso' + CHR(13) + CHR(10)  
    

cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_CARATE",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Caráter At.",;		   	 			// Titulo
			"Caráter At.",; 					// Titulo SPA
			"Caráter At.",; 		 	  			// Titulo ENG
			"Caráter Atendimento",;			// Descricao
			"Caráter Atendimento",;			// Descricao SPA
			"Caráter Atendimento",; 		 	// Descricao ENG
			"@!",;        						// Picture           			
			"Pertence('12') .Or. Vazio()",;		// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=Eletivo;2=Urgência/Emergência",;	// CBox
			"1=Eletivo;2=Urgência/Emergência",;	// CBox SPA
			"1=Eletivo;2=Urgência/Emergência",; // CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Indica o caráter de atendimento."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_CARATE" com sucesso' + CHR(13) + CHR(10)  
    
    
cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_CODRDA",;					    // Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Codigo RDA",;		   	 			// Titulo
			"Codigo RDA",; 						// Titulo SPA
			"Codigo RDA",; 		 	  			// Titulo ENG
			"Codigo RDA",;						// Descricao
			"Codigo RDA",;						// Descricao SPA
			"Codigo RDA",; 					 	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;   								// CBox
			"",;   								// CBox SPA
			"",; 								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Codigo da Rede de Atendimento."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_CODRDA" com sucesso' + CHR(13) + CHR(10)  

cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_NOMRDA",;					    // Campo
			"C",;								// Tipo
			 40,;								// Tamanho
			 0,;								// Decimal
			"Nome RDA",;		   	 			// Titulo
			"Nombre RDA",; 						// Titulo SPA
			"RDA Name",; 		 	  			// Titulo ENG
			"Nome RDA",;						// Descricao
			"Nombre RDA",;						// Descricao SPA
			"RDA Name",; 					 	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;   								// CBox
			"",;   								// CBox SPA
			"",; 								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Nome da Rede de Atendimento."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_NOMRDA" com sucesso' + CHR(13) + CHR(10)
    
cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_CPFCGC",;					    // Campo
			"C",;								// Tipo
			 14,;								// Tamanho
			 0,;								// Decimal
			"Cpf/Cpnj",;		   	 			// Titulo
			"Cpf/Cpnj",; 						// Titulo SPA
			"Cpf/Cpnj",; 		 	  			// Titulo ENG
			"Cpf/Cpnj",;						// Descricao
			"Cpf/Cpnj",;						// Descricao SPA
			"Cpf/Cpnj",; 					 	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;   								// CBox
			"",;   								// CBox SPA
			"",; 								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Cpf/Cpnj da Rede de Atendimento."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_CPFCGC" com sucesso' + CHR(13) + CHR(10)    


cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7Q",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7Q_NUMAUT",;					    // Campo
			"C",;								// Tipo
			 10,;								// Tamanho
			 0,;								// Decimal
			"Número Aut.",;		   	 			// Titulo
			"Número Aut.",; 						// Titulo SPA
			"Número Aut.",; 		 	  			// Titulo ENG
			"Número Autorização",;						// Descricao
			"Número Autorização",;						// Descricao SPA
			"Número Autorização",; 					 	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;   								// CBox
			"",;   								// CBox SPA
			"",; 								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Cpf/Cpnj da Rede de Atendimento."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7Q_NUMAUT" com sucesso' + CHR(13) + CHR(10)  
            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B7R                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_FILIAL",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Filial",;		     	    		// Titulo
			"Filial",; 							// Titulo SPA
			"Filial",; 			 				// Titulo ENG
			"Filial",;	 	    	    		// Descricao
			"Filial",;						    // Descricao SPA
			"Filial",; 	   			 	    	// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResfil,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Filial do sistema."}})	// HELP 
    cTexto += 'Foi incluído o campo "B7R_FILIAL" com sucesso' + CHR(13) + CHR(10)   
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_CODBRJ",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Cód.Import.",;		    	 	 	// Titulo
			"Cód.Import.",; 					// Titulo SPA
			"Cód.Import.",; 			 		// Titulo ENG
			"Código Importação",;	 	    	// Descricao
			"Código Importação",;				// Descricao SPA
			"Código Importação",; 		 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResfil,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Código da importação realizada."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7R_CODBRJ" com sucesso' + CHR(13) + CHR(10)   


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_SEQGUI",;					    // Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Seq.Guia",;		    	 	 	// Titulo
			"Seq.Guia",; 						// Titulo SPA
			"Seq.Guia",; 			 			// Titulo ENG
			"Sequencial Guia",;	 	    		// Descricao
			"Sequencial Guia",;					// Descricao SPA
			"Sequencial Guia",; 		 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResfil,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Sequencial da guia."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7R_SEQGUI" com sucesso' + CHR(13) + CHR(10)     
                   
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_NRSEQ",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Seq.Arquiv",;		    	 	 	// Titulo
			"Seq.Arquiv",; 				  		// Titulo SPA
			"Seq.Arquiv",; 			 			// Titulo ENG
			"Número Seq.Arquivo",;	 	   		// Descricao
			"Número Seq.Arquivo",;				// Descricao SPA
			"Número Seq.Arquivo",; 		 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Sequencial do arquivo."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7R_NRSEQ" com sucesso' + CHR(13) + CHR(10)  
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_CODPAD",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Cd.Tp.Tabela",;		    	  	// Titulo
			"Cd.Tp.Tabla",; 				   	// Titulo SPA
			"TableTpCode",; 			 		// Titulo ENG
			"Cod Tipo Tabela",;	 	    		// Descricao
			"Cod Tipo Tabla",;				 	// Descricao SPA
			"Table type code",; 		   	   // Descricao ENG
			"@!",;        		  				// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"B41PLS",;    					  	// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Código da tabela padrão do evento."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7R_CODPAD" com sucesso' + CHR(13) + CHR(10)       
    
            
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_CODPRO",;					    // Campo
			"C",;								// Tipo
			 16,;								// Tamanho
			 0,;								// Decimal
			"Cd.Proc.",;		    	  		// Titulo
			"Cd.Proc.",; 				   		// Titulo SPA
			"Proced. code",; 			 		// Titulo ENG
			"Cd.Proc",;	 	    	  			// Descricao
			"Cd.Proc",;				 	 		// Descricao SPA
			"Proced. code",; 		   		    // Descricao ENG
			"@!",;        		  				// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"BBIPLS",;    					  	// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Código do evento."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7R_CODPRO" com sucesso' + CHR(13) + CHR(10)  
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_DESPRO",;					    // Campo
			"C",;								// Tipo
			 50,;								// Tamanho
			 0,;								// Decimal
			"Desc. Proc.",;		    	  		// Titulo
			"Desc. Proc.",; 				  	// Titulo SPA
			"Proc. Descr.",; 			 		// Titulo ENG
			"Desc Proc.",;	 	    	  		// Descricao
			"Desc Proc.",;				 	 	// Descricao SPA
			"Description of procedure",; 	    // Descricao ENG
			"@!",;        		  				// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"BBIPLS",;    					  	// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Código do evento."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7R_DESPRO" com sucesso' + CHR(13) + CHR(10)       


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_QTDAPR",;					    // Campo
			"N",;								// Tipo
			 9,;								// Tamanho
			 2,;								// Decimal
			"Qtd Apresen.",;		    	 	// Titulo
			"Ct.Presentad",; 					// Titulo SPA
			"Qty. displ.",; 			 		// Titulo ENG
			"Qtd Apresentada",;	 	    		// Descricao
			"Ctd.Presentada",;					// Descricao SPA
			"Quantity displayed",; 		 	    // Descricao ENG
			"999999999.99",;        			// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Quantidade apresentada do evento."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7R_QTDAPR" com sucesso' + CHR(13) + CHR(10)   
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_VLRDIF",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"Valor Dif.",;		    	 	// Titulo
			"Valor Dif.",; 					// Titulo SPA
			"Valor Dif.",; 			 		// Titulo ENG
			"Valor Diferença",;	 	    		// Descricao
			"Valor Diferença",;					// Descricao SPA
			"Valor Diferença",; 		 	    // Descricao ENG
			"@E 999,999,999.99",;        			// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Valor da diferença de reembolso."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7R_VLRDIF" com sucesso' + CHR(13) + CHR(10)  
    
    
   cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_VLRSER",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"Valor Serv.",;		    	      	// Titulo
			"Valor Serv.",; 					// Titulo SPA
			"Valor Serv..",; 			 		// Titulo ENG
			"Valor Serviço",;	 	    		// Descricao
			"Valor Serviço",;					// Descricao SPA
			"Valor Serviço",; 		 	        // Descricao ENG
			"@E 999,999,999.99",;        	    // Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Valor pago ao beneficiário."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7R_VLRSER" com sucesso' + CHR(13) + CHR(10)     
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_VLRBPG",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"Valor Cont.",;		    	   		// Titulo
			"Valor Cont.",; 					// Titulo SPA
			"Valor Cont.",; 			 		// Titulo ENG
			"Valor Contratado",;	 	    	// Descricao
			"Valor Contratado",;				// Descricao SPA
			"Valor Contratado",; 		 	    // Descricao ENG
			"@E 999,999,999.99",;        		// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Valor de reembolso contratado."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7R_VLRBPG" com sucesso' + CHR(13) + CHR(10)    
        

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_VLRGLO",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"Valor Glosa",;		    	   		// Titulo
			"Valor Glosa",; 					// Titulo SPA
			"Valor Glosa",; 			 		// Titulo ENG
			"Valor Glosa",;	 	    			// Descricao
			"Valor Glosa",;						// Descricao SPA
			"Valor Glosa",; 			 	    // Descricao ENG
			"@E 999,999,999.99",;        		// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Valor de glosa calculado."}})			// HELP 
    cTexto += 'Foi incluído o campo "B7R_VLRGLO" com sucesso' + CHR(13) + CHR(10)   
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_VLRPNE",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"Vlr.Pag.Neg",;		    	   		// Titulo
			"Vlr.Pag.Neg",; 					// Titulo SPA
			"Vlr.Pag.Neg",; 			 		// Titulo ENG
			"Valor Pag. Negociado",;	 	// Descricao
			"Valor Pag. Negociado",;		// Descricao SPA
			"Valor Pag. Negociado",; 	    // Descricao ENG
			"@E 999,999,999.99",;        		// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Valor do pagamento negociado"}})			// HELP 
    cTexto += 'Foi incluído o campo "B7R_VLRPNE" com sucesso' + CHR(13) + CHR(10)   
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_VLRGNE",;					    // Campo
			"N",;								// Tipo
			 16,;								// Tamanho
			 2,;								// Decimal
			"Vlr.Glo.Neg",;		    	   		// Titulo
			"Vlr.Glo.Neg",; 					// Titulo SPA
			"Vlr.Glo.Neg",; 			 		// Titulo ENG
			"Valor Glosa Negociada",;		 	// Descricao
			"Valor Glosa Negociada",;			// Descricao SPA
			"Valor Glosa Negociada",; 	   		 // Descricao ENG
			"@E 999,999,999.99",;        		// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Valor do pagamento negociado"}})			// HELP 
    cTexto += 'Foi incluído o campo "B7R_VLRGNE" com sucesso' + CHR(13) + CHR(10)   
            
cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_SIGEXE",;					    // Campo
			"C",;								// Tipo
			 7,;								// Tamanho
			 0,;								// Decimal
			"Sigla Exec.",;		   	 			// Titulo
			"Sigla Ejecut",; 					// Titulo SPA
			"Executor Acr",; 		 	  		// Titulo ENG
			"Sigla Executante",;					// Descricao
			"Sigla del Ejecutante",;			// Descricao SPA
			"Executor acronym",; 		 		// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",; 								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Sigla do Conselho Profissional do Executante"}})// HELP 
    cTexto += 'Foi incluído o campo "B7R_SIGEXE" com sucesso' + CHR(13) + CHR(10)    
    
cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_REGEXE",;					    // Campo
			"C",;								// Tipo
			 15,;								// Tamanho
			 0,;								// Decimal
			"C.R. Execut.",;		   	 			// Titulo
			"C.R. Ejecut",; 					// Titulo SPA
			"Perf. SMB",;	 		 	  		// Titulo ENG
			"C.R Executante",;					// Descricao
			"C.R Ejecutante",;			// Descricao SPA
			"Performer's SMB",; 		 		// Descricao ENG
			"@R !!!!!!!!!!!!!!!",;        					// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",; 								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Registro do Conselho Profissional do Executante"}})// HELP 
    cTexto += 'Foi incluído o campo "B7R_REGEXE" com sucesso' + CHR(13) + CHR(10)  


cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_ESTEXE",;					    // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"UF execut.",;		   	 			// Titulo
			"Est.Ejecutan",; 					// Titulo SPA
			"Exec. State",;	 		 	  		// Titulo ENG
			"Est. Executante",;					// Descricao
			"Est.Ejecutante",;		 			// Descricao SPA
			"Executor state",; 		  			// Descricao ENG
			"@!",;        				  		// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"12",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",; 								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Unidade Federativa do Profissional do Executante"}})// HELP 
    cTexto += 'Foi incluído o campo "B7R_ESTEXE" com sucesso' + CHR(13) + CHR(10)    
    
    
cOrdem := Soma1(cOrdem)    
aAdd(aSX3,{	"B7R",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B7R_NOMEXE",;					    // Campo
			"C",;								// Tipo
			 40,;								// Tamanho
			 0,;								// Decimal
			"Executante",;		   	 			// Titulo
			"Ejecutante",; 					// Titulo SPA
			"Ejecutante",;	 		 	  		// Titulo ENG
			"Executante",;					// Descricao
			"Ejecutante",;					// Descricao SPA
			"Ejecutante",; 			 		// Descricao ENG
			"@!",;	        					// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",; 								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Nome do Profissional Executante"}})// HELP 
    cTexto += 'Foi incluído o campo "B7R_NOMEXE" com sucesso' + CHR(13) + CHR(10)   
    
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos B7R                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"B7R",;							// Arquivo
			cOrdem,;							// Ordem
			"B7R_CONPRE",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Pref Tit Con",;			     	// Titulo
			" ",;    				   			// Titulo SPA
			"",;    			  				// Titulo ENG
			"Prefixo Titulo Contestacao",;	   	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;					// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Prefixo Titulo Contestacao"}})   	// HELP 
		    cTexto += 'Foi incluído o campo "B7R_CONPRE" com sucesso' + CHR(13) + CHR(10)     
    
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos B7R                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aSX3,{	"B7R",;							// Arquivo
			cOrdem,;							// Ordem
			"B7R_CONTIT",;						// Campo
			"C",;								// Tipo
			 9,;								// Tamanho
			 0,;								// Decimal
			"Num Tit Cont",;			     	// Titulo
			"",;    							// Titulo SPA
			"",;    				   			// Titulo ENG
			"Numero Titulo Contestacao",;	 	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;								// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME   
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Numero Titulo Contestacao"}})   	// HELP 
	    	cTexto += 'Foi incluído o campo "B7R_CONTIT" com sucesso' + CHR(13) + CHR(10)      


	cOrdem := Soma1(cOrdem)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos B7R                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aSX3,{	"B7R",;							// Arquivo
			cOrdem,;							// Ordem
			"B7R_CONPAR",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Parc Tit Con",;			     	// Titulo
			"",;    							// Titulo SPA
			"",;    				   			// Titulo ENG
			"Parcela Titulo Contestacao",;	 	// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;								// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder  
			"N",;                        		// PYME
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  			
			{"Parcela Titulo Contestacao"}})   	// HELP 
	    	cTexto += 'Foi incluído o campo "B7R_CONPAR" com sucesso' + CHR(13) + CHR(10)      	 
	    	
	cOrdem := Soma1(cOrdem)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos B7R                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aSX3,{	"B7R",;							// Arquivo
			cOrdem,;							// Ordem
			"B7R_CONTIP",;						// Campo
			"C",;								// Tipo
			 3,;								// Tamanho
			 0,;								// Decimal
			"Tipo Tit Con",;			     	// Titulo
			"",;    							// Titulo SPA
			"",;    				   			// Titulo ENG
			"Tipo Titulo Contestacao",;	   		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;								// Picture           			
			"",;                    			// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Tipo Titulo Contestacao"}})   	// HELP 
	    	cTexto += 'Foi incluído o campo "B7R_CONTIP" com sucesso' + CHR(13) + CHR(10)       
        
ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
For nI:= 1 To Len(aSX3)
		
	If !Empty(aSX3[nI][1])
		If !dbSeek(aSX3[nI,3])
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		EndIf
		lSX3	:= .T.
		If !(aSX3[nI,1]$cAlias)
			cAlias += CHR(13)+CHR(10)+aSX3[nI,1]+CHR(13)+CHR(10)                                            
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 40
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,40],aSX3[nI,40],aSX3[nI,40],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...") 
	EndIf
next nI        

Return(cTexto)       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
LOCAL lOpen 	:= .F. 
LOCAL nLoop 	:= 0       

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If !lOpen
	Aviso("Atenção !", "Não foi possível a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
EndIf            

Return( lOpen )
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function UpdEmp( aRecnoSM0 , lOpen )
		
Local cVar		:= Nil
Local oDlg		:= Nil
Local cTitulo	:= "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark		:= .F.
Local oOk		:= LoadBitmap( GetResources() , "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo		:= LoadBitmap( GetResources() , "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk		:= Nil
Local bCode		:= {|| oDlg:End() , Processa( {|lEnd| PLSProc( @lEnd , aRecnoSM0 , lOpen ) } , "Processando " , "Aguarde , processando preparação dos arquivos" , .F. ) }
Local nI		:=0
Local aRecSM0	:={}

Private lChk	:= .F.
Private oLbx	:= Nil


If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
		
	aRecSM0:=FWLoadSM0()		

	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI 

	If Len( aRecnoSM0 ) == 0
   		Aviso( cTitulo, "Não existem bancos a consultar...", {"Ok"} )
	   	Return()
	Endif

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
   
	@ 10,10	LISTBOX oLbx VAR cVar FIELDS HEADER " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" SIZE 430,095 OF oDlg PIXEL ;
			ON dblClick( aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1] , oLbx:Refresh() )

	oLbx:SetArray( aRecnoSM0 )
	oLbx:bLine := {|| {Iif(	aRecnoSM0[oLbx:nAt,1],oOk,oNo)			,;
    	                   	aRecnoSM0[oLbx:nAt,2]					,;
        	               	aRecnoSM0[oLbx:nAt,3]					,;
            	           	aRecnoSM0[oLbx:nAt,4]					,;
                	       	aRecnoSM0[oLbx:nAt,5]					,;
                    	   	aRecnoSM0[oLbx:nAt,6]					,;
	                       	aRecnoSM0[oLbx:nAt,7]					,;
    	                   	aRecnoSM0[oLbx:nAt,8]					,;
        	               	Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))	}}
     
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ON CLICK( aEval( aRecnoSM0 , {|x| x[1] := lChk } ) , oLbx:Refresh() )
 
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTER
	
Endif 

Return()         

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun?ao    ³ GeraSX2  ³ Autor ³ Saude                 ³ Data ³04/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri?ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GeraSX2(cTexto)
LOCAL cPath	:= ''		
LOCAL aSX2	:= {}
LOCAL aEstrut	:= {}
LOCAL I		:= 0
LOCAL J		:= 0
LOCAL lSX2	:= .F.
LOCAL cAlias	:= ''

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
            "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
            "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea("SX2")

SX2->(dbSetOrder(1))
SX2->(dbGoTop())

cPath := SX2->X2_PATH
cEmpr := Substr(SX2->X2_ARQUIVO,4)


aAdd( aSX2,{	'B7Q',; //X2_CHAVE
				cPath,; //X2_PATH
				'B7Q'+cEmpr,; //X2_ARQUIVO
				'Guia Reemb.Anestesista Interc.',; //X2_NOME
				'Guia Reemb.Anestesista Interc.',; //X2_NOMESPA
				'Guia Reemb.Anestesista Interc.',; //X2_NOMEENG
				NIL,; //X2_DELET
				'C',; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				'N',; //X2_PYME
				'',; //X2_UNICO
				NIL,; //X2_MODOEMP
				NIL,; //X2_MODOUN
				33} ) //X2_MODULO


aAdd( aSX2,{	'B7R',; //X2_CHAVE
				cPath,; //X2_PATH
				'B7R'+cEmpr,; //X2_ARQUIVO
				'Guia Reemb.Anest.Interc - Itens',; //X2_NOME
				'Guia Reemb.Anest.Interc - Itens',; //X2_NOMESPA
				'Guia Reemb.Anest.Interc - Itens',; //X2_NOMEENG
				NIL,; //X2_DELET
				'C',; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				'N',; //X2_PYME
				'',; //X2_UNICO
				NIL,; //X2_MODOEMP
				NIL,; //X2_MODOUN
				33} ) //X2_MODULO
				
				
dbSelectArea( "SX2" )
dbSetOrder( 1 )

SX2->(DbSetOrder(1))
For i:= 1 To Len(aSX2)
	
	If !Empty(aSX2[i][1])
		
		If !MsSeek(aSX2[i,1])
			RecLock("SX2",.T.)
		Else
			RecLock("SX2",.F.)
		EndIf
		
		lSX2	:= .T.
		
		If !(aSX2[i,1]$cAlias)
			cAlias += aSX2[i,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX2[i,1])
		EndIf
		
		For j:=1 To Len(aSX2[i])
			If FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
			EndIf
		Next j
		
		dbCommit()
		MsUnLock()
	EndIf
Next i

if lSX2
	cTexto := "As seguintes tabelas foram criadas/alteradas no SX2 : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
endIf

Return (cTexto)          

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSIX  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSIX()
Local aArea 		:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"B7Q","1","B7Q_FILIAL+B7Q_CODBRJ+B7Q_SEQGUI","Cód.Import.+Seq.Interno","Cód.Import.+Seq.Interno","Cód.Import.+Seq.Interno","U"," ","          ","S"})
AADD(aRegs,{"B7Q","2","B7Q_FILIAL+B7Q_CODBRJ+B7Q_NRSEQ","Cód.Import.+Seq.Arquivo","Cód.Import.+Seq.Arquivo","Cód.Import.+Seq.Arquivo","U"," ","          ","S"})

AADD(aRegs,{"B7R","1","B7R_FILIAL+B7R_CODBRJ+B7R_SEQGUI","Cód.Import.+Seq.Interno","Cód.Import.+Seq.Interno","Cód.Import.+Seq.Interno","U"," ","          ","S"})
AADD(aRegs,{"B7R","2","B7R_FILIAL+B7R_CODBRJ+B7R_NRSEQ","Cód.Import.+Seq.Arquivo","Cód.Import.+Seq.Arquivo","Cód.Import.+Seq.Arquivo","U"," ","          ","S"})


dbSelectArea("SIX")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 	aAdd(aArqUpd, aRegs[i,1])
 EndIf

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2])
 If !lInclui
  TcInternal(60,RetSqlName(aRegs[i, 1]) + "|" + RetSqlName(aRegs[i, 1]) + aRegs[i, 2])
 Endif

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SIX", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i


RestArea(aArea)
Return('SIX : ' + cTexto  + CHR(13) + CHR(10))