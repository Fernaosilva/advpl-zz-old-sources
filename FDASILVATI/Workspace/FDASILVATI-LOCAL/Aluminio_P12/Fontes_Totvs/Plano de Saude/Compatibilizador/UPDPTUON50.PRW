#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³UPDPTUON50 ³ Autor ³ Microsiga		     ³ Data ³ 16/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 	                                                           ³±±
±±³          ³ 															   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPTUON50()
Local nOpca       := 0
Local aSays       := {}, aButtons := {}   
Local aRecnoSM0   := {}  
Local lOpen       := .F.

Private nModulo   := 33 // modulo SIGAPLS
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {} 
Private oMainWnd 
Private cCadastro := STR0001 //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := ""
Private cFNC      := "TILZUQ" 
Private cRef      := "PTU Online Versão 5.0"
Private cRef1     := ""
Private cAlias    := ''

Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002)				//"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0003)				//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   Chamado: " + cFnc)
aadd(aSays,STR0004 + cRef)		//"   Referência: "
aadd(aSays,cRef1)
aadd(aSays,STR0005)   			//"Atenção: efetuar backup dos dicionários e do banco de dados previamente "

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
	If  Aviso(STR0006, STR0007, {"Sim","Não"}) == 1
          Processa( {|| UpdEmp( aRecnoSM0 , lOpen ) } , STR0008 , STR0009 , .F. ) //"Processando", "Aguarde , processando preparação dos arquivos"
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

		IncProc("Atualizando dicionário de índices...")
		ProcessMessage()

		loadGloPTU()
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()  

	    cTexto += PlsAtuSX3() 
	    cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		
		cTexto += PlsAtuSIX()
	    cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSIX ³ Autor ³ Totvs			       ³ Data ³ 16/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos indices SIX		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSIX()
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.
aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

aAdd(aSIX,{	'B4C',; 								// INDICE
			'3',;		   							// ORDEM
			'B4C_FILIAL + B4C_OPEMOV + B4C_ANOAUT + B4C_MESAUT + B4C_NUMAUT + B4C_CODPAD + B4C_CODPRO',;	// CHAVE
			"Operadora + Numero da Autorizacao + CodPad + CodPro",;		// DESCRICAO
			"Operadora + Numero da Autorizacao + CodPad + CodPro",;		// DESCSPA
			"Operadora + Numero da Autorizacao + CodPad + CodPro",;		// DESCENG
			'S',;									// PROPRI
			'',;									// F3
			'',;									// NICKNAME
			'S'})//SHOWPESQ
			
AADD(aSIX ,{"BEA",;                                    // INDICE
			"P",;                                      // ORDEM 
			"BEA_FILIAL + BEA_NRTROS + BEA_OPESOL",;   // CHAVE
			"Nr.Tr.Ordem Serv. + Ope. Solicitante",;   // DESCRICAO
			"Nr.Tr.Ordem Serv. + Ope. Solicitante",;   // DESCSPA
			"Nr.Tr.Ordem Serv. + Ope. Solicitante",;   // DESCENG
			"S",;                                      // PROPRI
			"",;                                       // F3
			"",;                                       // NICKNAME
			"S"})                                      //SHOWPESQ 
			
AADD(aSIX,{"BE4",;
			"I",;
			"BE4_FILIAL + BE4_NRTROS + BE4_OPESOL",;
			"Nr.Tr.Ordem Serv. + Ope. Solicitante",;
			"Nr.Tr.Ordem Serv. + Ope. Solicitante",;
			"Nr.Tr.Ordem Serv. + Ope. Solicitante",;
			"S",;
			"",;
			"",;
			"S"})

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

cTexto += STR0047+CHR(13)+CHR(10)  //"Indices atualizados  : "

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If PadR(UPPER(AllTrim(CHAVE)),160) != PadR(UPPER(Alltrim(aSIX[i,3])),160)
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias := aSIX[i,1]
				cTexto += +CHR(13)+CHR(10)+("Alias - "+cAlias)+CHR(13)+CHR(10)
			EndIf
			
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			
			cTexto  += ("Índice " + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		Else
			MsUnLock()
		Endif
		IncProc("Atualizando dicionário de indices...")
	EndIf
Next i

Return(cTexto+CHR(13)+CHR(10))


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
Local cUsado         := ""   
Local cReserv        := ""   
Local nNivel         := 0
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



DbSelectArea("SX3")     
SX3->(DbSetOrder(1))

SX3->(MsSeek("BE1"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE1"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BE1                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BE1",;							// Arquivo
			cOrdem,;							// Ordem
			"BE1_CANEDI",;					    // Campo
			"C",;								// Tipo
			 250,;								// Tamanho
			 0,;								// Decimal
			"Desc.Can.Edi",;			   	    // Titulo
			"Desc.Can.Edi",; 					// Titulo SPA
			"Desc.Can.Edi",; 					// Titulo ENG
			"Descr.Cancelam.EDI",;	 	        // Descricao
			"Descr.Cancelam.EDI",;			    // Descricao SPA
			"Descr.Cancelam.EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			'If(Inclui,"",BEA->BEA_CANEDI)',;   // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"V",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"2",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Descricao do cancelamento do",;
			"atendimento PTU Online."}})	// HELP 
    cTexto += 'Foi incluído o campo "BE1_CANEDI" com sucesso' + CHR(13) + CHR(10)    
    
    cOrdem := Soma1(cOrdem)
  
    aAdd(aSX3,{	"BE1",;							// Arquivo
			cOrdem,;							// Ordem
			"BE1_NRTROS",;					    // Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Nr.Tr.Or.Sev",;			   	    // Titulo
			"Nr.Tr.Or.Sev",; 					// Titulo SPA
			"Nr.Tr.Or.Sev",; 					// Titulo ENG
			"Nº Tr Ordem Serviço",;	 	        // Descricao
			"Nº Tr Ordem Serviço",;			    // Descricao SPA
			"Nº Tr Ordem Serviço",;     	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			'If(Inclui,"",BEA->BEA_NRTROS)',;   // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"V",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Número da transação da ",;
			"Ordem de Servço PTU Online."}})	// HELP 
    cTexto += 'Foi incluído o campo "BE1_NRTROS" com sucesso' + CHR(13) + CHR(10)   
     
EndIf  


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B4C                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX3,{	"B4C",;							// Arquivo
		NIL,;							// Ordem
		"B4C_DESPRO",;					    // Campo
		NIL,;								// Tipo
		NIL,;								// Tamanho
		NIL,;								// Decimal
		NIL,;			   	    // Titulo
		NIL,; 					// Titulo SPA
		NIL,; 					// Titulo ENG
		NIL,;	 	        // Descricao
		NIL,;			    // Descricao SPA
		NIL,;     	   	    // Descricao ENG
		NIL,;        						// Picture           			
		NIL,;             					// Valid
		NIL,;							// Usado
		NIL,;   // Relacao
		NIL,;    					  		// F3
		NIL,;		 				   	// Nivel
   		NIL,;	   	 					// Reserv
		NIL,;								// Check
		NIL,;								// Trigger
		NIL,;								// Propri
		NIL,;								// Browse
		'A',;								// Visual
		NIL,;								// Context
		NIL,;								// Obrigat
		NIL,;								// VldUser
		NIL,;			 			// CBox
		NIL,; 								// CBox SPA
		NIL,;		 						// CBox ENG
		NIL,;							    // PictVar
		'P090PTUGEN()',;								// When
		NIL,;								// IniBrw
		NIL,;								// SXG
		NIL,;				   				// Folder			
		NIL,;                        		// PYME    
		NIL,;                               // X3_IDXSRV
		NIL,;                               // X3_ORTOGRA 
		NIL})	// HELP 
cTexto += 'Foi alterado o campo "B4C_DESPRO" com sucesso' + CHR(13) + CHR(10)     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BE2                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX3,{	"BE2",;							// Arquivo
		NIL,;							// Ordem
		"BE2_PACOTE",;					    // Campo
		NIL,;								// Tipo
		NIL,;								// Tamanho
		NIL,;								// Decimal
		NIL,;			   	  				 // Titulo
		NIL,; 				  				// Titulo SPA
		NIL,; 				   				// Titulo ENG
		NIL,;	 	       					 // Descricao
		NIL,;			 				   // Descricao SPA
		NIL,;     	   	    				// Descricao ENG
		NIL,;        						// Picture           			
		'(Pertence("01") .Or. Vazio()) .And. PL090EDPAC("BE2")',;// Valid
		cUsado,;							// Usado
		NIL,;   							// Relacao
		NIL,;    					  		// F3
		nNivel,;		 				   	// Nivel
   		cReserv,;	   	 					// Reserv
		NIL,;								// Check
		NIL,;								// Trigger
		NIL,;								// Propri
		NIL,;								// Browse
		NIL,;								// Visual
		NIL,;								// Context
		NIL,;								// Obrigat
		NIL,;								// VldUser
		"1=Sim;0=Nao",;			 			// CBox
		NIL,; 								// CBox SPA
		NIL,;		 						// CBox ENG
		NIL,;							    // PictVar
		NIL,;								// When
		NIL,;								// IniBrw
		NIL,;								// SXG
		NIL,;				   				// Folder			
		NIL,;                        		// PYME    
		NIL,;                               // X3_IDXSRV
		NIL,;                               // X3_ORTOGRA 
		NIL,;                                // X3_IDXFLD  
		{"Pacote",;
		""}})	// HELP 
cTexto += 'Foi alterado o campo "BR2_PACOTE" com sucesso' + CHR(13) + CHR(10)     

DbSelectArea("SX3")     
SX3->(DbSetOrder(1))

SX3->(MsSeek("BEJ"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BEJ"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BE1                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BEJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BEJ_PACOTE",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Pacote?",;			   	   			 // Titulo
			"Pacote?",; 						// Titulo SPA
			"Pacote?",; 			   			// Titulo ENG
			"Pacote?",;	 	     			    // Descricao
			"Pacote?",;		   		 		    // Descricao SPA
			"Pacote?",;     	   			    // Descricao ENG
			"@!",;        						// Picture           			
			'Pertence("01") .Or. Vazio()',; 	// Valid
			cUsado,;							// Usado
			'',;   // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=Sim;0=Nao",;			 			// CBox
			"1=Sim;0=Nao",; 					// CBox SPA
			"1=Yes;0=No",;		 				// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Pacote",;
			""}})	// HELP 
    cTexto += 'Foi incluído o campo "BEJ_PACOTE" com sucesso' + CHR(13) + CHR(10)     
EndIf  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B44                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX3,{	"B44",;							// Arquivo
		NIL,;							// Ordem
		"B44_GRPINT",;					    // Campo
		NIL,;								// Tipo
		NIL,;								// Tamanho
		NIL,;								// Decimal
		NIL,;			   	    // Titulo
		NIL,; 					// Titulo SPA
		NIL,; 					// Titulo ENG
		NIL,;	 	        // Descricao
		NIL,;			    // Descricao SPA
		NIL,;     	   	    // Descricao ENG
		NIL,;        						// Picture           			
		NIL,;             					// Valid
		NIL,;							// Usado
		NIL,;   // Relacao
		NIL,;    					  		// F3
		NIL,;		 				   	// Nivel
   		NIL,;	   	 					// Reserv
		NIL,;								// Check
		NIL,;								// Trigger
		NIL,;								// Propri
		NIL,;								// Browse
		NIL,;								// Visual
		NIL,;								// Context
		NIL,;								// Obrigat
		NIL,;								// VldUser
		"1=Clinica;2=Cirurgica;3=Obstetrica;4=Pediatrica;5=Psiquiatrica",;			 			// CBox
		NIL,; 								// CBox SPA
		NIL,;		 						// CBox ENG
		NIL,;							    // PictVar
		NIL,;								// When
		NIL,;								// IniBrw
		NIL,;								// SXG
		NIL,;				   				// Folder			
		NIL,;                        		// PYME    
		NIL,;                               // X3_IDXSRV
		NIL,;                               // X3_ORTOGRA 
		NIL})	// HELP 
cTexto += 'Foi alterado o campo "B44_GRPINT" com sucesso' + CHR(13) + CHR(10)     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BD5                                                                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX3,{	"BD5",;							// Arquivo
		NIL,;							// Ordem
		"BD5_GRPINT",;					    // Campo
		NIL,;								// Tipo
		NIL,;								// Tamanho
		NIL,;								// Decimal
		NIL,;			   	    // Titulo
		NIL,; 					// Titulo SPA
		NIL,; 					// Titulo ENG
		NIL,;	 	        // Descricao
		NIL,;			    // Descricao SPA
		NIL,;     	   	    // Descricao ENG
		NIL,;        						// Picture           			
		NIL,;             					// Valid
		NIL,;							// Usado
		NIL,;   // Relacao
		NIL,;    					  		// F3
		NIL,;		 				   	// Nivel
   		NIL,;	   	 					// Reserv
		NIL,;								// Check
		NIL,;								// Trigger
		NIL,;								// Propri
		NIL,;								// Browse
		NIL,;								// Visual
		NIL,;								// Context
		NIL,;								// Obrigat
		NIL,;								// VldUser
		"1=Clinica;2=Cirurgica;3=Obstetrica;4=Pediatrica;5=Psiquiatrica",;			 			// CBox
		NIL,; 								// CBox SPA
		NIL,;		 						// CBox ENG
		NIL,;							    // PictVar
		NIL,;								// When
		NIL,;								// IniBrw
		NIL,;								// SXG
		NIL,;				   				// Folder			
		NIL,;                        		// PYME    
		NIL,;                               // X3_IDXSRV
		NIL,;                               // X3_ORTOGRA 
		NIL})	// HELP 
cTexto += 'Foi alterado o campo "BD5_GRPINT" com sucesso' + CHR(13) + CHR(10)  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BE4                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
SX3->(MsSeek("BE4"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE4"
	cOrdem := Soma1(SX3->X3_ORDEM)
    aAdd(aSX3,{	"BE4",;							// Arquivo
			cOrdem,;							// Ordem
			"BE4_NRTROS",;					    // Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Nr.Tr.Or.Sev",;			   	    // Titulo
			"Nr.Tr.Or.Sev",; 					// Titulo SPA
			"Nr.Tr.Or.Sev",; 					// Titulo ENG
			"Nº Tr Ordem Serviço",;	 	        // Descricao
			"Nº Tr Ordem Serviço",;			    // Descricao SPA
			"Nº Tr Ordem Serviço",;     	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Número da transação da ",;
			"Ordem de Servço PTU Online."}})	// HELP 
    cTexto += 'Foi incluído o campo "BE4_NRTROS" com sucesso' + CHR(13) + CHR(10)   
EndIf    
    
aAdd(aSX3,{	"BE4",;							// Arquivo
		NIL,;							// Ordem
		"BE4_GRPINT",;					    // Campo
		NIL,;								// Tipo
		NIL,;								// Tamanho
		NIL,;								// Decimal
		NIL,;			   	    // Titulo
		NIL,; 					// Titulo SPA
		NIL,; 					// Titulo ENG
		NIL,;	 	        // Descricao
		NIL,;			    // Descricao SPA
		NIL,;     	   	    // Descricao ENG
		NIL,;        						// Picture           			
		NIL,;             					// Valid
		NIL,;							// Usado
		NIL,;   // Relacao
		NIL,;    					  		// F3
		NIL,;		 				   	// Nivel
   		NIL,;	   	 					// Reserv
		NIL,;								// Check
		NIL,;								// Trigger
		NIL,;								// Propri
		NIL,;								// Browse
		NIL,;								// Visual
		NIL,;								// Context
		NIL,;								// Obrigat
		NIL,;								// VldUser
		"1=Clinica;2=Cirurgica;3=Obstetrica;4=Pediatrica;5=Psiquiatrica",;			 			// CBox
		NIL,; 								// CBox SPA
		NIL,;		 						// CBox ENG
		NIL,;							    // PictVar
		NIL,;								// When
		NIL,;								// IniBrw
		NIL,;								// SXG
		NIL,;				   				// Folder			
		NIL,;                        		// PYME    
		NIL,;                               // X3_IDXSRV
		NIL,;                               // X3_ORTOGRA 
		NIL})	// HELP 
cTexto += 'Foi alterado o campo "BE4_GRPINT" com sucesso' + CHR(13) + CHR(10)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BQR                                                                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX3,{	"BQR",;							// Arquivo
		NIL,;							// Ordem
		"BQR_GRPINT",;					    // Campo
		NIL,;								// Tipo
		NIL,;								// Tamanho
		NIL,;								// Decimal
		NIL,;			   	    // Titulo
		NIL,; 					// Titulo SPA
		NIL,; 					// Titulo ENG
		NIL,;	 	        // Descricao
		NIL,;			    // Descricao SPA
		NIL,;     	   	    // Descricao ENG
		NIL,;        						// Picture           			
		NIL,;             					// Valid
		NIL,;							// Usado
		NIL,;   // Relacao
		NIL,;    					  		// F3
		NIL,;		 				   	// Nivel
   		NIL,;	   	 					// Reserv
		NIL,;								// Check
		NIL,;								// Trigger
		NIL,;								// Propri
		NIL,;								// Browse
		NIL,;								// Visual
		NIL,;								// Context
		NIL,;								// Obrigat
		NIL,;								// VldUser
		"1=Clinica;2=Cirurgica;3=Obstetrica;4=Pediatrica;5=Psiquiatrica",;			 			// CBox
		NIL,; 								// CBox SPA
		NIL,;		 						// CBox ENG
		NIL,;							    // PictVar
		NIL,;								// When
		NIL,;								// IniBrw
		NIL,;								// SXG
		NIL,;				   				// Folder			
		NIL,;                        		// PYME    
		NIL,;                               // X3_IDXSRV
		NIL,;                               // X3_ORTOGRA 
		NIL})	// HELP 
cTexto += 'Foi alterado o campo "BQR_GRPINT" com sucesso' + CHR(13) + CHR(10)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos BYK                                                              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX3,{	"BYK",;							// Arquivo
		NIL,;							// Ordem
		"BYK_GRPINT",;					    // Campo
		NIL,;								// Tipo
		NIL,;								// Tamanho
		NIL,;								// Decimal
		NIL,;			   	    // Titulo
		NIL,; 					// Titulo SPA
		NIL,; 					// Titulo ENG
		NIL,;	 	        // Descricao
		NIL,;			    // Descricao SPA
		NIL,;     	   	    // Descricao ENG
		NIL,;        						// Picture           			
		NIL,;             					// Valid
		NIL,;							// Usado
		NIL,;   // Relacao
		NIL,;    					  		// F3
		NIL,;		 				   	// Nivel
   		NIL,;	   	 					// Reserv
		NIL,;								// Check
		NIL,;								// Trigger
		NIL,;								// Propri
		NIL,;								// Browse
		NIL,;								// Visual
		NIL,;								// Context
		NIL,;								// Obrigat
		NIL,;								// VldUser
		"1=Clinica;2=Cirurgica;3=Obstetrica;4=Pediatrica;5=Psiquiatrica",;			 			// CBox
		NIL,; 								// CBox SPA
		NIL,;		 						// CBox ENG
		NIL,;							    // PictVar
		NIL,;								// When
		NIL,;								// IniBrw
		NIL,;								// SXG
		NIL,;				   				// Folder			
		NIL,;                        		// PYME    
		NIL,;                               // X3_IDXSRV
		NIL,;                               // X3_ORTOGRA 
		NIL})	// HELP 
cTexto += 'Foi alterado o campo "BYK_GRPINT" com sucesso' + CHR(13) + CHR(10)

SX3->(MsSeek("BEA"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BEA"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BEA                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BEA",;							// Arquivo
			cOrdem,;							// Ordem
			"BEA_CANEDI",;					    // Campo
			"C",;								// Tipo
			 250,;								// Tamanho
			 0,;								// Decimal
			"Desc.Can.Edi",;			   	    // Titulo
			"Desc.Can.Edi",; 					// Titulo SPA
			"Desc.Can.Edi",; 					// Titulo ENG
			"Descr.Cancelam.EDI",;	 	        // Descricao
			"Descr.Cancelam.EDI",;			    // Descricao SPA
			"Descr.Cancelam.EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"2",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Descricao do cancelamento do",;
			"atendimento PTU Online."}})	// HELP 
    cTexto += 'Foi incluído o campo "BEA_CANEDI" com sucesso' + CHR(13) + CHR(10)   
    
    
   	cOrdem := Soma1(cOrdem)
  
    aAdd(aSX3,{	"BEA",;							// Arquivo
			cOrdem,;							// Ordem
			"BEA_NRTROS",;					    // Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Nr.Tr.Or.Sev",;			   	    // Titulo
			"Nr.Tr.Or.Sev",; 					// Titulo SPA
			"Nr.Tr.Or.Sev",; 					// Titulo ENG
			"Nº Tr Ordem Serviço",;	 	        // Descricao
			"Nº Tr Ordem Serviço",;			    // Descricao SPA
			"Nº Tr Ordem Serviço",;     	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Número da transação da ",;
			"Ordem de Servço PTU Online."}})	// HELP 
    cTexto += 'Foi incluído o campo "BEA_NRTROS" com sucesso' + CHR(13) + CHR(10)   
    
      
EndIf  
          
SX3->(MsSeek("BE4"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE4"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BE4                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BE4",;							// Arquivo
			cOrdem,;							// Ordem
			"BE4_CANEDI",;					    // Campo
			"C",;								// Tipo
			 250,;								// Tamanho
			 0,;								// Decimal
			"Desc.Can.Edi",;			   	    // Titulo
			"Desc.Can.Edi",; 					// Titulo SPA
			"Desc.Can.Edi",; 					// Titulo ENG
			"Descr.Cancelam.EDI",;	 	        // Descricao
			"Descr.Cancelam.EDI",;			    // Descricao SPA
			"Descr.Cancelam.EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"2",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Descricao do cancelamento do",;
			"atendimento PTU Online."}})	// HELP 
    cTexto += 'Foi incluído o campo "BE4_CANEDI" com sucesso' + CHR(13) + CHR(10)     
EndIf  
  
SX3->(MsSeek("BE2"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE2"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BE2                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BE2",;							// Arquivo
			cOrdem,;							// Ordem
			"BE2_CANEDI",;					    // Campo
			"C",;								// Tipo
			 250,;								// Tamanho
			 0,;								// Decimal
			"Desc.Can.Edi",;			   	    // Titulo
			"Desc.Can.Edi",; 					// Titulo SPA
			"Desc.Can.Edi",; 					// Titulo ENG
			"Descr.Cancelam.EDI",;	 	        // Descricao
			"Descr.Cancelam.EDI",;			    // Descricao SPA
			"Descr.Cancelam.EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"2",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Descricao do cancelamento do",;
			"atendimento PTU Online."}})	// HELP 
    cTexto += 'Foi incluído o campo "BE2_CANEDI" com sucesso' + CHR(13) + CHR(10)     
EndIf  


SX3->(MsSeek("BEJ"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BEJ"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BEJ                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BEJ",;							// Arquivo
			cOrdem,;							// Ordem
			"BEJ_CANEDI",;					    // Campo
			"C",;								// Tipo
			 250,;								// Tamanho
			 0,;								// Decimal
			"Desc.Can.Edi",;			   	    // Titulo
			"Desc.Can.Edi",; 					// Titulo SPA
			"Desc.Can.Edi",; 					// Titulo ENG
			"Descr.Cancelam.EDI",;	 	        // Descricao
			"Descr.Cancelam.EDI",;			    // Descricao SPA
			"Descr.Cancelam.EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"2",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Descricao do cancelamento do",;
			"atendimento PTU Online."}})	// HELP 
    cTexto += 'Foi incluído o campo "BEJ_CANEDI" com sucesso' + CHR(13) + CHR(10)     
EndIf  

SX3->(MsSeek("BQV"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BQV"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BQV                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BQV",;							// Arquivo
			cOrdem,;							// Ordem
			"BQV_CANEDI",;					    // Campo
			"C",;								// Tipo
			 250,;								// Tamanho
			 0,;								// Decimal
			"Desc.Can.Edi",;			   	    // Titulo
			"Desc.Can.Edi",; 					// Titulo SPA
			"Desc.Can.Edi",; 					// Titulo ENG
			"Descr.Cancelam.EDI",;	 	        // Descricao
			"Descr.Cancelam.EDI",;			    // Descricao SPA
			"Descr.Cancelam.EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"2",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Descricao do cancelamento do",;
			"atendimento PTU Online."}})	// HELP 
    cTexto += 'Foi incluído o campo "BQV_CANEDI" com sucesso' + CHR(13) + CHR(10)    
      
    
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"BQV",;							// Arquivo
			cOrdem,;							// Ordem
			"BQV_PACOTE",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Pacote?",;			   	 		    // Titulo
			"Pacote?",; 		   				// Titulo SPA
			"Pacote?",; 		  				// Titulo ENG
			"Pacote?",;	 	     			    // Descricao
			"Pacote?",;		   					// Descricao SPA
			"Pacote?",;    	 				    // Descricao ENG
			"@!",;        						// Picture           			
			'Pertence("01") .Or. Vazio()',; 	// Valid
			cUsado,;							// Usado
			'',;   								// Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=Sim;0=Nao",;			 			// CBox
			"1=Sim;0=Nao",; 					// CBox SPA
			"1=Yes;0=No",;						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Indica que o evento é um Pacote",;
			""}})	// HELP 
    cTexto += 'Foi incluído o campo "BQV_PACOTE" com sucesso' + CHR(13) + CHR(10)   
     
EndIf  

SX3->(MsSeek("BEG"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BEG"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BEG                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BEG",;							// Arquivo
			cOrdem,;							// Ordem
			"BEG_CODEDI",;					    // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Cód.Cri.Edi",;			   	 	    // Titulo
			"Cód.Cri.Edi",; 					// Titulo SPA
			"Cód.Cri.Edi",; 					// Titulo ENG
			"Código.Crítica.EDI",;	 	        // Descricao
			"Código.Crítica.EDI",;			    // Descricao SPA
			"Código.Crítica.EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Código da critica da operadora",;
			"origem no processo intercâmbio."}})	// HELP 
     cTexto += 'Foi incluído o campo "BEG_CODEDI" com sucesso' + CHR(13) + CHR(10) 
     
     cOrdem := Soma1(cOrdem)
     aAdd(aSX3,{	"BEG",;							// Arquivo
			cOrdem,;							// Ordem
			"BEG_DMANED",;					    // Campo
			"C",;								// Tipo
			 150,;								// Tamanho
			 0,;								// Decimal
			"Desc.Man.Edi",;			   	    // Titulo
			"Desc.Man.Edi",; 					// Titulo SPA
			"Desc.Man.Edi",; 					// Titulo ENG
			"Descr.Manual.EDI",;	 	        // Descricao
			"Descr.Manual.EDI",;			    // Descricao SPA
			"Descr.Manual.EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			'Posicione("SX5",1,xFilial("SX5")+"CM"+BEG->BEG_CODEDI,"X5_DESCRI")',; // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"V",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Descricao da critica da operadora",;
			"origem no manual de intercâmbio."}})	// HELP 
    cTexto += 'Foi incluído o campo "BEG_DMANED" com sucesso' + CHR(13) + CHR(10)   
    
    
     cOrdem := Soma1(cOrdem)
     aAdd(aSX3,{	"BEG",;							// Arquivo
			cOrdem,;							// Ordem
			"BEG_CRIEDI",;					    // Campo
			"C",;								// Tipo
			 250,;								// Tamanho
			 0,;								// Decimal
			"Desc.Cri.Edi",;			   	    // Titulo
			"Desc.Cri.Edi",; 					// Titulo SPA
			"Desc.Cri.Edi",; 					// Titulo ENG
			"Descr.Crítica.EDI",;	 	        // Descricao
			"Descr.Crítica.EDI",;			    // Descricao SPA
			"Descr.Crítica.EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Descricao da critica da operadora",;
			"origem no processo intercâmbio."}})	// HELP 
    cTexto += 'Foi incluído o campo "BEG_CRIEDI" com sucesso' + CHR(13) + CHR(10)   
    
        
    
EndIf  

SX3->(MsSeek("BQZ"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BQZ"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BQZ                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      aAdd(aSX3,{	"BQZ",;							// Arquivo
			cOrdem,;							// Ordem
			"BQZ_CODEDI",;					    // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Cód.Cri.Edi",;			   	 	    // Titulo
			"Cód.Cri.Edi",; 					// Titulo SPA
			"Cód.Cri.Edi",; 					// Titulo ENG
			"Código.Crítica.EDI",;	 	        // Descricao
			"Código.Crítica.EDI",;			    // Descricao SPA
			"Código.Crítica.EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Código da critica da operadora",;
			"origem no processo intercâmbio."}})	// HELP 
     cTexto += 'Foi incluído o campo "BQZ_CODEDI" com sucesso' + CHR(13) + CHR(10) 
    
     cOrdem := Soma1(cOrdem)
     aAdd(aSX3,{	"BQZ",;							// Arquivo
			cOrdem,;							// Ordem
			"BQZ_DMANED",;					    // Campo
			"C",;								// Tipo
			 150,;								// Tamanho
			 0,;								// Decimal
			"Desc.Man.Edi",;			   	    // Titulo
			"Desc.Man.Edi",; 					// Titulo SPA
			"Desc.Man.Edi",; 					// Titulo ENG
			"Descr.Manual.EDI",;	 	        // Descricao
			"Descr.Manual.EDI",;			    // Descricao SPA
			"Descr.Manual.EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			'Posicione("SX5",1,xFilial("SX5")+"CM"+BQZ->BQZ_CODEDI,"X5_DESCRI")',;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"V",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Descricao da critica da operadora",;
			"origem no manual de intercâmbio."}})	// HELP 
    cTexto += 'Foi incluído o campo "BQZ_DMANED" com sucesso' + CHR(13) + CHR(10)   
    
    
    cOrdem := Soma1(cOrdem)
    aAdd(aSX3,{	"BQZ",;							// Arquivo
			cOrdem,;							// Ordem
			"BQZ_CRIEDI",;					    // Campo
			"C",;								// Tipo
			 250,;								// Tamanho
			 0,;								// Decimal
			"Desc.Cri.Edi",;			   	    // Titulo
			"Desc.Cri.Edi",; 					// Titulo SPA
			"Desc.Cri.Edi",; 					// Titulo ENG
			"Descr.Crítica.EDI",;	 	        // Descricao
			"Descr.Crítica.EDI",;			    // Descricao SPA
			"Descr.Crítica.EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Descricao da critica da operadora",;
			"origem no processo intercâmbio."}})	// HELP 
    cTexto += 'Foi incluído o campo "BQZ_CRIEDI" com sucesso' + CHR(13) + CHR(10)    
    
       
EndIf  


SX3->(MsSeek("BEL"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BEL"
     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	 //³ Campos BEL                                                                 |
     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      cOrdem := Soma1(SX3->X3_ORDEM)              
	
	  aAdd(aSX3,{	"BEL",;							// Arquivo
			cOrdem,;							// Ordem
			"BEL_CODEDI",;					    // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Cód.Cri.Edi",;			   	 	    // Titulo
			"Cód.Cri.Edi",; 					// Titulo SPA
			"Cód.Cri.Edi",; 					// Titulo ENG
			"Código.Crítica.EDI",;	 	        // Descricao
			"Código.Crítica.EDI",;			    // Descricao SPA
			"Código.Crítica.EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Código da critica da operadora",;
			"origem no processo intercâmbio."}})	// HELP 
     cTexto += 'Foi incluído o campo "BEL_CODEDI" com sucesso' + CHR(13) + CHR(10) 
    
     cOrdem := Soma1(cOrdem)
     aAdd(aSX3,{	"BEL",;							// Arquivo
			cOrdem,;							// Ordem
			"BEL_DMANED",;					    // Campo
			"C",;								// Tipo
			 150,;								// Tamanho
			 0,;								// Decimal
			"Desc.Man.Edi",;			   	    // Titulo
			"Desc.Man.Edi",; 					// Titulo SPA
			"Desc.Man.Edi",; 					// Titulo ENG
			"Descr.Manual.EDI",;	 	        // Descricao
			"Descr.Manual.EDI",;			    // Descricao SPA
			"Descr.Manual.EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			'Posicione("SX5",1,xFilial("SX5")+"CM"+BEL->BEL_CODEDI,"X5_DESCRI")',;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"V",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Descricao da critica da operadora",;
			"origem no manual de intercâmbio."}})	// HELP 
    cTexto += 'Foi incluído o campo "BEL_DMANED" com sucesso' + CHR(13) + CHR(10)  
    
    
    cOrdem := Soma1(cOrdem)              
    aAdd(aSX3,{	"BEL",;							// Arquivo
			cOrdem,;							// Ordem
			"BEL_CRIEDI",;					    // Campo
			"C",;								// Tipo
			 250,;								// Tamanho
			 0,;								// Decimal
			"Desc.Cri.Edi",;			   	    // Titulo
			"Desc.Cri.Edi",; 					// Titulo SPA
			"Desc.Cri.Edi",; 					// Titulo ENG                                                                                  
			"Descr.Crítica.EDI",;	 	        // Descricao
			"Descr.Crítica.EDI",;			    // Descricao SPA
			"Descr.Crítica.EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Descricao da critica da operadora",;
			"origem no processo intercâmbio."}})	// HELP 
    cTexto += 'Foi incluído o campo "BEL_CRIEDI" com sucesso' + CHR(13) + CHR(10)   
    
        
EndIf  

SX3->(MsSeek("B4A"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B4A"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos B4A                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
    aAdd(aSX3,{	"B4A",;							// Arquivo
			cOrdem,;							// Ordem
			"B4A_COMUNI",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"On-Line?",;			   	    	// Titulo
			"On-Line",; 						// Titulo SPA
			"On-Line?",; 						// Titulo ENG
			"On-Line?",;	 				    // Descricao
			"On-Line",;		 				    // Descricao SPA
			"On-Line?",;    	 			    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;  						   		// Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=Sim;0=Nao",;						// CBox
			"1=Si;0=No",;						// CBox SPA
			"1=Yes;0=No",;				 		// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Indica se houve transação online.",;
			""}})	// HELP 
    cTexto += 'Foi incluído o campo "B4A_COMUNI" com sucesso' + CHR(13) + CHR(10)   
    
    cOrdem := Soma1(cOrdem) 
    aAdd(aSX3,{	"B4A",;							// Arquivo
			cOrdem,;							// Ordem
			"B4A_NRTROL",;					    // Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Nr.Tr.OnLine",;			   	    // Titulo
			"Nr.Tr.OnLine",; 					// Titulo SPA
			"Nr.Tr.OnLine",; 					// Titulo ENG
			"Num. Trans. On-Line",;	 	        // Descricao
			"Num. Trans. On-Line",;			    // Descricao SPA
			"Num. Trans. On-Line",;    	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;  								// Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;					 			// CBox
			"",;								// CBox SPA
			"",;				 				// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Número da transação PTU Online",;
			""}})	// HELP 
    cTexto += 'Foi incluído o campo "B4A_NRTROL" com sucesso' + CHR(13) + CHR(10)   
    
    cOrdem := Soma1(cOrdem) 
    aAdd(aSX3,{	"B4A",;							// Arquivo
			cOrdem,;							// Ordem
			"B4A_NRAOPE",;					    // Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Nr Aut Oper.",;			   	    // Titulo
			"Num.Aut.Oper",; 					// Titulo SPA
			"Oper.Auth.Nb",; 					// Titulo ENG
			"Numero Aut. Operadora",;	 	    // Descricao
			"Numero Aut.Operadora",;		    // Descricao SPA
			"Operator author. number",;    	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;  								// Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;					 			// CBox
			"",;								// CBox SPA
			"",;				 				// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Número da transação PTU Online",;
			""}})	// HELP 
    cTexto += 'Foi incluído o campo "B4A_NRAOPE" com sucesso' + CHR(13) + CHR(10)   
    
EndIf  

SX3->(MsSeek("B4C"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B4C"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos B4C                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
    aAdd(aSX3,{	"B4C",;							// Arquivo
			cOrdem,;							// Ordem
			"B4C_COMUNI",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"On-Line?",;			   	    	// Titulo
			"On-Line",; 						// Titulo SPA
			"On-Line?",; 						// Titulo ENG
			"On-Line?",;	 				    // Descricao
			"On-Line",;		 				    // Descricao SPA
			"On-Line?",;    	 			    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;  						   		// Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=Sim;0=Nao",;						// CBox
			"1=Si;0=No",;						// CBox SPA
			"1=Yes;0=No",;				 		// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Indica se houve transação online.",;
			""}})	// HELP 
    cTexto += 'Foi incluído o campo "B4C_COMUNI" com sucesso' + CHR(13) + CHR(10)   
    
    cOrdem := Soma1(cOrdem) 
    aAdd(aSX3,{	"B4C",;							// Arquivo
			cOrdem,;							// Ordem
			"B4C_NRTROL",;					    // Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Nr.Tr.OnLine",;			   	    // Titulo
			"Nr.Tr.OnLine",; 					// Titulo SPA
			"Nr.Tr.OnLine",; 					// Titulo ENG
			"Num. Trans. On-Line",;	 	        // Descricao
			"Num. Trans. On-Line",;			    // Descricao SPA
			"Num. Trans. On-Line",;    	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;  								// Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;					 			// CBox
			"",;								// CBox SPA
			"",;				 				// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Número da transação PTU Online",;
			""}})	// HELP 
    cTexto += 'Foi incluído o campo "B4C_NRTROL" com sucesso' + CHR(13) + CHR(10)   
    
    cOrdem := Soma1(cOrdem) 
    aAdd(aSX3,{	"B4C",;							// Arquivo
			cOrdem,;							// Ordem
			"B4C_NRAOPE",;					    // Campo
			"C",;								// Tipo
			 20,;								// Tamanho
			 0,;								// Decimal
			"Nr Aut Oper.",;			   	    // Titulo
			"Num.Aut.Oper",; 					// Titulo SPA
			"Oper.Auth.Nb",; 					// Titulo ENG
			"Numero Aut. Operadora",;	 	    // Descricao
			"Numero Aut.Operadora",;		    // Descricao SPA
			"Operator author. number",;    	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;  								// Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;					 			// CBox
			"",;								// CBox SPA
			"",;				 				// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Número da transação PTU Online",;
			""}})	// HELP 
    cTexto += 'Foi incluído o campo "B4C_NRAOPE" com sucesso' + CHR(13) + CHR(10)   
EndIf  

SX3->(MsSeek("BR8"+"ZZ",.T.))
SX3->(DbSkip(-1))   
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BR8"
	cOrdem := Soma1(SX3->X3_ORDEM)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BR8                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BR8",;							// Arquivo
			cOrdem,;							// Ordem
			"BR8_OBSEDI",;					    // Campo
			"C",;								// Tipo
			 250,;								// Tamanho
			 0,;								// Decimal
			"Observ.EDI",;			   	    // Titulo
			"Observ.EDI",; 					// Titulo SPA
			"Observ.EDI",; 					// Titulo ENG
			"Observação EDI",;	 	        // Descricao
			"Observação EDI",;			    // Descricao SPA
			"Observação EDI",;     	   	    // Descricao ENG
			"@!",;        						// Picture           			
			'',;             					// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",; 								// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Informe uma observação a ser",;
			"retornada na solicitação PTu Online."}})	// HELP 
    cTexto += 'Foi incluído o campo "BR8_OBSEDI" com sucesso' + CHR(13) + CHR(10)   
    
   	cOrdem := Soma1(cOrdem)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Campos BR8                                                                 |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    aAdd(aSX3,{	"BR8",;							// Arquivo
			cOrdem,;							// Ordem
			"BR8_ANEEDI",;					    // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Anexo.EDI",;			   	        // Titulo
			"Anexo.EDI",; 					    // Titulo SPA
			"Anexo.EDI",; 					    // Titulo ENG
			"Anexo EDI",;	 	                // Descricao
			"Anexo EDI",;			            // Descricao SPA
			"Anexo EDI",;     	   	            // Descricao ENG
			"@!",;        						// Picture           			
			'Pertence("1234") .Or. Vazio()',;   // Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=Quimioterapia;2=Radioterapia;3=OPME;4=Não anexo",;// CBox
			"1=Quimioterapia;2=Radioterapia;3=OPME;4=Não anexo",;// CBox SPA
			"1=Quimioterapia;2=Radioterapia;3=OPME;4=Não anexo",;// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                                // X3_IDXFLD  
			{"Informe se o evento e um anexo ",;
			"para transações de intercâmbio online."}})	// HELP 
    cTexto += 'Foi incluído o campo "BR8_ANEEDI" com sucesso' + CHR(13) + CHR(10)   

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos Alterados BVX                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If SX3->(MsSeek("BVX_MOTIVO",.T.))

 aAdd(aSX3,{	"BVX",;							// Arquivo
			nil,;							// Ordem
			"BVX_MOTIVO",;					    // Campo
			nil,;								// Tipo
			nil,;								// Tamanho
			nil,;								// Decimal
			nil,;			   	    // Titulo
			nil,; 					// Titulo SPA
			nil,; 					// Titulo ENG
			nil,;	 	        // Descricao
			nil,;			    // Descricao SPA
			nil,;     	   	    // Descricao ENG
			nil,;        						// Picture           			
			'BCT->( ExistCpo("BCT",PLSINTPAD()+M->BVX_MOTIVO,1) ) .And. PL790CRIPT()',;             					// Valid
			nil,;							// Usado
			nil,;                                // Relacao
			nil,;    					  		// F3
			nil,;		 				   	// Nivel
	   		nil,;	   	 					// Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;			 					// CBox
			nil,; 								// CBox SPA
			nil,;		 						// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME    
			nil,;                               // X3_IDXSRV
			nil,;                               // X3_ORTOGRA 
			nil})	// HELP 
    cTexto += 'Alterado o campo "BVX_MOTIVO" com sucesso' + CHR(13) + CHR(10)  
EndIf 	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos Alterados BCT                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->(MsSeek("BCT_CODED2",.T.))

 aAdd(aSX3,{	"BCT",;							// Arquivo
			nil,;							// Ordem
			"BCT_CODED2",;					    // Campo
			nil,;								// Tipo
			nil,;								// Tamanho
			nil,;								// Decimal
			nil,;			   	    // Titulo
			nil,; 					// Titulo SPA
			nil,; 					// Titulo ENG
			nil,;	 	        // Descricao
			nil,;			    // Descricao SPA
			nil,;     	   	    // Descricao ENG
			nil,;        						// Picture           			
			nil,;             					// Valid
			nil,;							// Usado
			nil,;                                // Relacao
			"CM",;    					  		// F3
			nil,;		 				   	// Nivel
	   		nil,;	   	 					// Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;			 					// CBox
			nil,; 								// CBox SPA
			nil,;		 						// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME    
			nil,;                               // X3_IDXSRV
			nil,;                               // X3_ORTOGRA 
			nil})	// HELP 
    cTexto += 'Alterado o campo "BCT_CODED2" com sucesso' + CHR(13) + CHR(10)  
EndIf 		   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos Alterados B4A                                                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->(MsSeek("B4A_ESPMAT",.T.))

 aAdd(aSX3,{	"B4A",;							// Arquivo
			nil,;							// Ordem
			"B4A_ESPMAT",;					    // Campo
			nil,;								// Tipo
			nil,;								// Tamanho
			nil,;								// Decimal
			nil,;			   	    // Titulo
			nil,; 					// Titulo SPA
			nil,; 					// Titulo ENG
			nil,;	 	        // Descricao
			nil,;			    // Descricao SPA
			nil,;     	   	    // Descricao ENG
			nil,;        						// Picture           			
			nil,;             					// Valid
			cUsado,;							// Usado
			nil,;                                // Relacao
			nil,;    					  		// F3
			nil,;		 			    	   	// Nivel
	   		"ƒ€",;	   	 					   // Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;			 					// CBox
			nil,; 								// CBox SPA
			nil,;		 						// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME    
			nil,;                               // X3_IDXSRV
			nil,;                               // X3_ORTOGRA 
			nil})	// HELP 
    cTexto += 'Alterado o campo "B4A_ESPMAT" com sucesso' + CHR(13) + CHR(10)  
EndIf 	
       
If SX3->(MsSeek("B4A_JUSTTE",.T.))

 aAdd(aSX3,{	"B4A",;							// Arquivo
			nil,;							// Ordem
			"B4A_JUSTTE",;					    // Campo
			nil,;								// Tipo
			nil,;								// Tamanho
			nil,;								// Decimal
			nil,;			   	    // Titulo
			nil,; 					// Titulo SPA
			nil,; 					// Titulo ENG
			nil,;	 	        // Descricao
			nil,;			    // Descricao SPA
			nil,;     	   	    // Descricao ENG
			nil,;        						// Picture           			
			nil,;             					// Valid
			cUsado,;							// Usado
			nil,;                                // Relacao
			nil,;    					  		// F3
			nil,;		 				   	// Nivel
	   		"ƒ€",;	     	 					// Reserv
			nil,;								// Check
			nil,;								// Trigger
			nil,;								// Propri
			nil,;								// Browse
			nil,;								// Visual
			nil,;								// Context
			nil,;								// Obrigat
			nil,;								// VldUser
			nil,;			 					// CBox
			nil,; 								// CBox SPA
			nil,;		 						// CBox ENG
			nil,;							    // PictVar
			nil,;								// When
			nil,;								// IniBrw
			nil,;								// SXG
			nil,;				   				// Folder			
			nil,;                        		// PYME    
			nil,;                               // X3_IDXSRV
			nil,;                               // X3_ORTOGRA 
			nil})	// HELP 
    cTexto += 'Alterado o campo "B4A_JUSTTE" com sucesso' + CHR(13) + CHR(10)  
EndIf 	  

If SX3->(MsSeek("B4A_IDADE",.T.))

	aAdd(aSX3,{	"B4A",;							// Arquivo
			NIL,;							// Ordem
			"B4A_IDADE",;					    // Campo
			NIL,;								// Tipo
			NIL,;								// Tamanho
			NIL,;								// Decimal
			NIL,;			   	    // Titulo
			NIL,; 					// Titulo SPA
			NIL,; 					// Titulo ENG
			NIL,;	 	        // Descricao
			NIL,;			    // Descricao SPA
			NIL,;     	   	    // Descricao ENG
			NIL,;        						// Picture           			
			'PLB4AValid()',;             					// Valid
			NIL,;							// Usado
			NIL,;   // Relacao
			NIL,;    					  		// F3
			NIL,;		 				   	// Nivel
	   		NIL,;	   	 					// Reserv
			NIL,;								// Check
			NIL,;								// Trigger
			NIL,;								// Propri
			NIL,;								// Browse
			'',;								// Visual
			NIL,;								// Context
			NIL,;								// Obrigat
			NIL,;								// VldUser
			NIL,;			 				// CBox
			NIL,; 								// CBox SPA
			NIL,;		 						// CBox ENG
			NIL,;							    // PictVar
			'PLB4AWhen()',;								// When
			NIL,;								// IniBrw
			NIL,;								// SXG
			NIL,;				   				// Folder			
			NIL,;                        		// PYME    
			NIL,;                               // X3_IDXSRV
			NIL,;                               // X3_ORTOGRA 
			NIL,;                                // X3_IDXFLD  
			{NIL,NIL}})							// HELP 
	cTexto += 'Alterado o campo "B4A_IDADE" com sucesso' + CHR(13) + CHR(10)                                                                     
EndIf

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
Local bCode		:= {|| oDlg:End() , Processa( {|lEnd| PLSProc( @lEnd , aRecnoSM0 , lOpen ) } , STR0008 , STR0009 , .F. ) }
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³loadGloPTU³ Autor ³ Microsiga             ³ Data ³ 29.07.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega criticas PTU Online                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function loadGloPTU()

Local aGlosasPTU := CargGlosPTU()
Local cTabela := "CM" //INFORMAR A TABELA GENÉRICA QUE SERÁ UTILIZADA
Local var

dbSelectArea("SX5")   
SX5->(DbSetOrder(1))//X5_FILIAL+X5_TABELA+X5_CHAVE

For var:= 1 to Len(aGlosasPTU)
	If !SX5->(DbSeek(SX5->X5_FILIAL+cTabela+aGlosasPTU[var][1]))
		SX5->(Reclock("SX5",.T.))
		SX5->X5_TABELA 	:= cTabela
		SX5->X5_CHAVE 	:= aGlosasPTU[var][1]
		SX5->X5_DESCRI 	:= aGlosasPTU[var][2]
		SX5->X5_DESCSPA 	:= aGlosasPTU[var][2]
		SX5->X5_DESCENG 	:= aGlosasPTU[var][2]
		SX5->(MsUnlock())
	 EndIf
Next var

Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CargGlosPTU³ Autor ³ Microsiga            ³ Data ³ 29.07.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega criticas PTU Online                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CargGlosPTU()

Local aRet := {}

aadd(aRet,{"2001","Unimed Solic. igual a Unimed Req"})
aadd(aRet,{"2002","Beneficiário não pertence a Unimed destino"})
aadd(aRet,{"2003","Quant. Serviço deve ser maior 0"})
aadd(aRet,{"2004","Cadastro beneficiário com problemas"})
aadd(aRet,{"2005","Serviço Solicitado é de pré-existência"})
aadd(aRet,{"2006","Idade Benefic. acima idade limite"})
aadd(aRet,{"2007","Problemas com financeiro do cliente"})
aadd(aRet,{"2008","Benef. com atendimento Suspenso"})
aadd(aRet,{"2009","Serviço informado inválido"})
aadd(aRet,{"2010","Procedimento sem cobertura: exclusão legal ou contratural"})
aadd(aRet,{"2011","Serviço inválido para o sexo do beneficiário"})
aadd(aRet,{"2012","Procedimento solicitado inválido para a faixa etária do cliente"})
aadd(aRet,{"2013","Cobertura Benef. com idade inferior"})
aadd(aRet,{"2014","Quant. Serv. Solic. acima da permitida"})
aadd(aRet,{"2015","Quant. Serv. solic. acima coberta"})
aadd(aRet,{"2016","Beneficiário está cumprindo período de carência para o procedimento"})
aadd(aRet,{"2017","Cartão Vencido"})
aadd(aRet,{"2021","Hospital não informado"})
aadd(aRet,{"2022","Código do CID inválido"})
aadd(aRet,{"2023","Acomodação não Informada"})
aadd(aRet,{"2024","Cliente não possui cobertura para acomodação solicitada"})
aadd(aRet,{"2028","Cartão do beneficiário com problemas"})
aadd(aRet,{"2030","Procedimentos mutuamente excludentes"})
aadd(aRet,{"2031","Serviço não informado"})
aadd(aRet,{"2038","Beneficiário c/data inclusão futura"})
aadd(aRet,{"2039","Autorização não é válida para complemento"})
aadd(aRet,{"2041","Situação da transação inválida"})
aadd(aRet,{"2042","Transação não pertence Unimed Solicit."})
aadd(aRet,{"2044","Beneficiário Inativo"})
aadd(aRet,{"2045","Cliente sem cobertura para prestador da rede Máster"})
aadd(aRet,{"2046","Empresa na modalidade de Custo Operacional – Necessita de autorização prévia da contratante"})
aadd(aRet,{"2047","Beneficiário está cumprindo período de Cobertura Parcial Temporária para o procedimento"})
aadd(aRet,{"2049","Beneficiário não está cadastrado na operadora. Requer conferência de dados"})
aadd(aRet,{"2050","Não existem evidências científicas que o indique para o caso específico do paciente"})
aadd(aRet,{"2051","Existem evidências científicas que não o indicam para o caso específico do paciente"})
aadd(aRet,{"2052","Existem evidências científicas que o reconhecem como ineficaz para o caso específico do paciente"})
aadd(aRet,{"2053","O medicamento solicitado não está registrado e autorizado para o uso pela Agência de vigilância Sanitária (ANVISA)"})
aadd(aRet,{"2054","O medicamento solicitado não está autorizado. A prática médica usual não recomenda o uso medicamento para o caso específico do"})
aadd(aRet,{"2055","O material médico não está registrado e autorizado para o uso pela Agência de vigilância Sanitária (ANVISA)"})
aadd(aRet,{"2056","O material médico solicitado não está autorizado. A prática médica usual não recomenda o uso material para o caso específico do paciente"})
aadd(aRet,{"2057","Procedimento não previsto no rol de procedimentos editado pela Agência Nacional de Saúde Suplementar – ANS, vigente na data do atendimento"})
aadd(aRet,{"2058","Procedimento considerado experimental"})
aadd(aRet,{"2059","Transação original não autorizada"})
aadd(aRet,{"2060","Transação original não encontrada"})
aadd(aRet,{"2061","Negado por ausência de autorização da empresa contratante"})
aadd(aRet,{"2062","Negado por ausência de informação técnica suficiente para análise da Auditoria Médica"})
aadd(aRet,{"2063","Procedimento incluso no evento principal"})
aadd(aRet,{"2064","Ausência de justificativa técnica"})
aadd(aRet,{"2065","Conforme deliberação do Colégio Nacional de Auditores"})
aadd(aRet,{"2066","Material não imprescindível ao evento"})
aadd(aRet,{"2067","Material de uso permanente"})
aadd(aRet,{"2068","Sem cobertura para o prestador informado ou prestador de alto custo"})
aadd(aRet,{"2069","Limite contratual excedido para terapias"})
aadd(aRet,{"2070","Cliente sem cobertura para a rede Especial."})
aadd(aRet,{"2071","Cliente fora da área de abrangência contratual"})
aadd(aRet,{"2072","Via do cartão inválida"})

Return aRet
                    

