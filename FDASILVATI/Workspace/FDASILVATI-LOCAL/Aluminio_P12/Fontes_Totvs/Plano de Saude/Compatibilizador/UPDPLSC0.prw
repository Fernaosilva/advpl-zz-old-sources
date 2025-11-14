#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV 'þÀ'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSC0  ³ Autor ³ MICROSIGA             ³ Data ³ 30/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Criacao dos campos e parametros relacionados a rotina de    ³±±
±±³          ³ Protocolo de Negativas                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLSC0()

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
Private cCompat   := "UPDPLSC0"
Private cFNC      := "000000054072013 - TGUUH2"
Private cRef      := "Compatibilização para a Rotina de Protocolo de Negativas"

Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002)				//"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0003)				//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,STR0004 + cRef)		//"   Referência: "
aadd(aSays," ")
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
±±³Fun‡…o    ³ PLSProc  ³ Autor ³ MICROSIGA             ³ Data ³ 30/05/13 ³±±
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
		
		IncProc("Analisando Arquivo de Tabelas...")
		ProcessMessage()
		cTexto += PLSAtuSX2()
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX3()
		
		IncProc("Analisando Arquivo de Indice...")
		ProcessMessage()
		cTexto += PLSAtuSIX()
		
		IncProc("Atualizando Arquivo de consultas...")
		ProcessMessage()
	    cTexto += PlsAtuSXB()
			
		//IncProc("Analisando Arquivo de Parametros...")
		//ProcessMessage()		
		cTexto += PLSAtuSX6()
				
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
±±³Fun‡…o    ³PLSAtuSX2 ³ Autor ³ MICROSIGA             ³ Data ³ 30/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SX2                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX2()
LOCAL aSX2      := {}
LOCAL aEstrut   := {}
LOCAL i         := 0
LOCAL j         := 0
LOCAL lSX2	    := .F.
LOCAL cTexto    := ''
LOCAL cAlias    := ''
Local cPath    	:= ''
Local cEmpr     := ''

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA",;
						"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO",;
						"X2_DISPLAY","X2_SYSOBJ","X2_USROBJ"}

dbSelectArea( 'SX2' )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

aAdd(aSX2,{	'B00',; 										// X2_ALIAS 
			cPath,;											// X2_PATH
			'B00'+cEmpr,;									// X2_ARQUIVO
			'PROTOCOLOS DE NEGATIVAS',;				 		// X2_NOME 
			'PROTOCOLOS DE NEGATIVAS',;		 				// X2_NOMESPA
			'PROTOCOLOS DE NEGATIVAS',;						// X2_NOMEENG 
			'',;											// X2_ROTINA
			'C',;											// X2_MODO
			'C',;		 									// X2_MODOUN
			'C',;		                           			// X2_MODOEMP
			0,;												// X2_DELET
			'',;											// X2_TTS
			'B00_FILIAL+B00_COD',;			 				// X2_UNICO
			'N',;							 				// X2_PYME
			33,;						  					// X2_MODULO
			'',;								  			// X2_DISPLAY
			'',;								  			// X2_SYSOBJ
			''})											// X2_USROBJ
				
ProcRegua(Len(aSX2))

SX2->(DbSetOrder(1))
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !SX2->( MsSeek(aSX2[i,1]) )
			SX2->( RecLock("SX2",.T.) )
		Else
			SX2->( RecLock("SX2",.F.) )
		EndIf
		lSX2	:= .T.
		If !(aSX2[i,1]$cAlias)
			cAlias += aSX2[i,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX2[i,1])
		EndIf
		For j:=1 To Len(aSX2[i])
			If SX2->( FieldPos(aEstrut[j]) ) >0 .And. aSX2[i,j] != NIL
				SX2->( FieldPut(FieldPos(aEstrut[j]),aSX2[i,j]) )
			EndIf
		Next j
		SX2->( dbCommit() )
		SX2->( MsUnLock() )
		IncProc("Atualizando Dicionário de Dados..."+aSX2[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := "As seguintes tabelas foram criadas/alteradas no SX2 : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) // //"As seguintes tabelas foram criadas/alteradas no SX2 : "
EndIf

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSX3 ³ Autor ³ MICROSIGA             ³ Data ³ 30/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX3                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX3()

Local aArea 		:= GetArea()
Local aSX3        := {}
Local aEstrut     := {}
Local i           := 0
Local j           := 0
Local cTexto      := ""
Local cAlias      := ""
Local cOrdem		:= "00"    

aEstrut:= { 	"X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
				"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
				"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
				"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"	, "X3_PYME", "X3_HELP"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B00..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("B00"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B00"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B00_FILIAL')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B00_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B00_FILIAL"' + CHR(13) + CHR(10) 
EndIf

aAdd( aSX3, { ;
	'B00'										  				, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B00_FILIAL'												, ; //X3_CAMPO
	'C'															, ; //X3_TIPO
	FWSizeFilial()												, ; //X3_TAMANHO
	0															, ; //X3_DECIMAL
	'Filial'						  							, ; //X3_TITULO
	'Sucursal'					   								, ; //X3_TITSPA
	'Branch'													, ; //X3_TITENG
	'Filial do Sistema'											, ; //X3_DESCRIC
	'Sucursal'													, ; //X3_DESCSPA
	'Branch of the System'										, ; //X3_DESCENG
	'@!'														, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_NAOUSADO													, ; //X3_USADO
	''															, ; //X3_RELACAO
	''															, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'N'															, ; //X3_BROWSE
	''															, ; //X3_VISUAL
	''															, ; //X3_CONTEXT
	''															, ; //X3_OBRIGAT
	''															, ; //X3_VLDUSER
	''															, ; //X3_CBOX
	''															, ; //X3_CBOXSPA
	''															, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	'033'														, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Filial do Sistema'											} ) //X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B00_COD')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B00_COD"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B00_COD"' + CHR(13) + CHR(10) 
EndIf	

aAdd( aSX3, { ;
	'B00'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B00_COD'													, ; //X3_CAMPO
	'C'															, ; //X3_TIPO
	8															, ; //X3_TAMANHO
	0															, ; //X3_DECIMAL
	'Protocolo'													, ; //X3_TITULO
	''															, ; //X3_TITSPA
	''															, ; //X3_TITENG
	'Codigo de Protocolo'										, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''															, ; //X3_DESCENG
	'@!'														, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	''															, ; //X3_RELACAO	                                                                                                      
	''															, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'S'															, ; //X3_BROWSE
	'V'															, ; //X3_VISUAL
	'R'															, ; //X3_CONTEXT
	''															, ; //X3_OBRIGAT
	''															, ; //X3_VLDUSER
	''															, ; //X3_CBOX
	''															, ; //X3_CBOXSPA
	''															, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''											   				, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Código do Protocolo'										} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B00_CONTAT')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B00_CONTAT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B00_CONTAT"' + CHR(13) + CHR(10) 
EndIf
                                                       
aAdd( aSX3, { ;
	'B00'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B00_CONTAT'												, ; //X3_CAMPO
	'C'															, ; //X3_TIPO
	30															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Contato'													, ; //X3_TITULO
	''															, ; //X3_TITSPA
	''															, ; //X3_TITENG
	'Contato da Solicitação'									, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''															, ; //X3_DESCENG
	'@!'														, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	''															, ; //X3_RELACAO
	''															, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'S'															, ; //X3_BROWSE
	'A'															, ; //X3_VISUAL
	'R'															, ; //X3_CONTEXT
	'€'															, ; //X3_OBRIGAT
	''															, ; //X3_VLDUSER
	''											  				, ; //X3_CBOX
	''										 					, ; //X3_CBOXSPA
	''										 					, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Contato da solicitação do protocolo'						} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B00_DTPROT')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B00_DTPROT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B00_DTPROT"' + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	'B00'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B00_DTPROT'												, ; //X3_CAMPO
	'D'															, ; //X3_TIPO
	8															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Dt.Protocolo'												, ; //X3_TITULO
	''															, ; //X3_TITSPA
	''															, ; //X3_TITENG
	'Data do Protocolo'											, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''															, ; //X3_DESCENG
	''															, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	'If(Inclui,dDataBase,B00->B00_DTPROT)'						, ; //X3_RELACAO
	''															, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'S'															, ; //X3_BROWSE
	'V'															, ; //X3_VISUAL
	'R'															, ; //X3_CONTEXT
	''															, ; //X3_OBRIGAT
	''															, ; //X3_VLDUSER
	''													  		, ; //X3_CBOX
	''													 		, ; //X3_CBOXSPA
	''													 		, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Data da geração do protocolo' 								} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B00_HRPROT')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B00_HRPROT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B00_HRPROT"' + CHR(13) + CHR(10) 
EndIf

aAdd( aSX3, { ;
	'B00'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B00_HRPROT'												, ; //X3_CAMPO
	'C'															, ; //X3_TIPO
	4															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Hr.Protocolo'												, ; //X3_TITULO
	'' 															, ; //X3_TITSPA
	''															, ; //X3_TITENG
	'Hora do Protocolo'											, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''															, ; //X3_DESCENG
	'@R !!:!!'													, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	'If(Inclui,StrTran(Time(),":",""),B00->B00_HRPROT)'			, ; //X3_RELACAO
	''															, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'S'															, ; //X3_BROWSE
	'V'															, ; //X3_VISUAL
	'R'															, ; //X3_CONTEXT
	''															, ; //X3_OBRIGAT
	''															, ; //X3_VLDUSER
	''													  		, ; //X3_CBOX
	''													 		, ; //X3_CBOXSPA
	''													 		, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Hora da geração do protocolo' 								} ) //X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B00_NUMGUI')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B00_NUMGUI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B00_NUMGUI"' + CHR(13) + CHR(10) 
EndIf  

aAdd( aSX3, { ;
	'B00'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B00_NUMGUI'												, ; //X3_CAMPO
	'C'															, ; //X3_TIPO
	18															, ; //X3_TAMANHO
	0															, ; //X3_DECIMAL
	'Numero Guia'												, ; //X3_TITULO
	''															, ; //X3_TITSPA
	''											 				, ; //X3_TITENG
	'Numero da Guia'											, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''											 				, ; //X3_DESCENG
	'@R !!!!.!!!!.!!-!!!!!!!!'									, ; //X3_PICTURE
	'PLA773VAL()'												, ; //X3_VALID
	X3_USADO												 	, ; //X3_USADO
	''															, ; //X3_RELACAO
	'BEABA1'													, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'S'															, ; //X3_BROWSE
	'A'															, ; //X3_VISUAL
	'R'															, ; //X3_CONTEXT
	'€'															, ; //X3_OBRIGAT
	''															, ; //X3_VLDUSER
	''													  	 	, ; //X3_CBOX
	''													 		, ; //X3_CBOXSPA
	''													 		, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	'INCLUI'													, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Numero da guia de atendimento'								} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B00_TPENVI')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B00_TPENVI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B00_TPENVI"' + CHR(13) + CHR(10) 
EndIf
                                                       
aAdd( aSX3, { ;
	'B00'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B00_TPENVI'												, ; //X3_CAMPO
	'C'															, ; //X3_TIPO
	1															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Tipo Envio'												, ; //X3_TITULO
	''															, ; //X3_TITSPA
	''															, ; //X3_TITENG
	'Tipo de Envio'		  										, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''															, ; //X3_DESCENG
	'@!'														, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	''															, ; //X3_RELACAO
	''															, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'S'															, ; //X3_BROWSE
	'A'															, ; //X3_VISUAL
	'R'															, ; //X3_CONTEXT
	'€'															, ; //X3_OBRIGAT
	''															, ; //X3_VLDUSER
	'1=Correio;2=E-mail;3=Outros'			  					, ; //X3_CBOX
	''										 					, ; //X3_CBOXSPA
	''										 					, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Tipo de envio da justificativa'	  						} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B00_DTATEN')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B00_DTATEN"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B00_DTATEN"' + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	'B00'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B00_DTATEN'												, ; //X3_CAMPO
	'D'															, ; //X3_TIPO
	8															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Dt. Atendim.'												, ; //X3_TITULO
	''															, ; //X3_TITSPA
	''															, ; //X3_TITENG
	'Data do Atendimento'										, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''															, ; //X3_DESCENG
	''															, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	''															, ; //X3_RELACAO
	''															, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'S'															, ; //X3_BROWSE
	'V'															, ; //X3_VISUAL
	'R'															, ; //X3_CONTEXT
	''															, ; //X3_OBRIGAT
	''															, ; //X3_VLDUSER
	''													  		, ; //X3_CBOX
	''													 		, ; //X3_CBOXSPA
	''													 		, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Data atendimento que ocorreu a critica'					} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B00_HRATEN')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B00_HRATEN"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B00_HRATEN"' + CHR(13) + CHR(10) 
EndIf

aAdd( aSX3, { ;
	'B00'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B00_HRATEN'												, ; //X3_CAMPO
	'C'															, ; //X3_TIPO
	4															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Hr. Atendim.'												, ; //X3_TITULO
	'' 															, ; //X3_TITSPA
	''															, ; //X3_TITENG
	'Hora do Atendimento'										, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''															, ; //X3_DESCENG
	'@R !!:!!'													, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	''															, ; //X3_RELACAO
	''															, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'S'															, ; //X3_BROWSE
	'V'															, ; //X3_VISUAL
	'R'															, ; //X3_CONTEXT
	''															, ; //X3_OBRIGAT
	''															, ; //X3_VLDUSER
	''													  		, ; //X3_CBOX
	''													 		, ; //X3_CBOXSPA
	''													 		, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Hora atendimento que ocorreu a critica'					} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B00_STATUS')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B00_STATUS"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B00_STATUS"' + CHR(13) + CHR(10) 
EndIf
                                                       
aAdd( aSX3, { ;
	'B00'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B00_STATUS'												, ; //X3_CAMPO
	'C'															, ; //X3_TIPO
	1															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Status'													, ; //X3_TITULO
	''															, ; //X3_TITSPA
	''															, ; //X3_TITENG
	'Status do Protocolo'										, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''															, ; //X3_DESCENG
	'@!'														, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	'If(Inclui,"1",B00->B00_STATUS)'							, ; //X3_RELACAO
	''															, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'S'															, ; //X3_BROWSE
	'V'															, ; //X3_VISUAL
	'R'															, ; //X3_CONTEXT
	''															, ; //X3_OBRIGAT
	''															, ; //X3_VLDUSER
	'1=Pendente;2=Encerrado'					  				, ; //X3_CBOX
	''										 					, ; //X3_CBOXSPA
	''										 					, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Status do Protocolo'										} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B00_EMAILD')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B00_EMAILD"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B00_EMAILD"' + CHR(13) + CHR(10) 
EndIf
                                                       
aAdd( aSX3, { ;
	'B00'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B00_EMAILD'												, ; //X3_CAMPO
	'C'															, ; //X3_TIPO
	50															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Email Dest.'												, ; //X3_TITULO
	''															, ; //X3_TITSPA
	''															, ; //X3_TITENG
	'E-mail do Destinatário'									, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''															, ; //X3_DESCENG
	'@!'														, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	''															, ; //X3_RELACAO
	''															, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'S'															, ; //X3_BROWSE
	'A'															, ; //X3_VISUAL
	'R'															, ; //X3_CONTEXT
	''															, ; //X3_OBRIGAT
	''															, ; //X3_VLDUSER
	''											  				, ; //X3_CBOX
	''										 					, ; //X3_CBOXSPA
	''										 					, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'E-mail para envio da Justificativa'						} ) //X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B00_QTDGER')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B00_QTDGER"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B00_QTDGER"' + CHR(13) + CHR(10) 
EndIf
                                                       
aAdd( aSX3, { ;
	'B00'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B00_QTDGER'												, ; //X3_CAMPO
	'N'															, ; //X3_TIPO
	2															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Qtd.Gerados.'												, ; //X3_TITULO
	''															, ; //X3_TITSPA
	''															, ; //X3_TITENG
	'Quant. Justific. Geradas'									, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''															, ; //X3_DESCENG
	'@E 99'														, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	"0"															, ; //X3_RELACAO
	''															, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'S'															, ; //X3_BROWSE
	'V'															, ; //X3_VISUAL
	'R'															, ; //X3_CONTEXT
	''															, ; //X3_OBRIGAT
	''															, ; //X3_VLDUSER
	''											  				, ; //X3_CBOX
	''										 					, ; //X3_CBOXSPA
	''										 					, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Quantidade de justificativas Geradas'						} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B00_DTENCE')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B00_DTENCE"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B00_DTENCE"' + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	'B00'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B00_DTENCE'												, ; //X3_CAMPO
	'D'															, ; //X3_TIPO
	8															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Dt.Encerram.'												, ; //X3_TITULO
	''															, ; //X3_TITSPA
	''															, ; //X3_TITENG
	'Data do Encerramento'										, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''															, ; //X3_DESCENG
	''															, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	''															, ; //X3_RELACAO
	''															, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'S'															, ; //X3_BROWSE
	'V'															, ; //X3_VISUAL
	'R'															, ; //X3_CONTEXT
	''															, ; //X3_OBRIGAT
	''															, ; //X3_VLDUSER
	''													  		, ; //X3_CBOX
	''													 		, ; //X3_CBOXSPA
	''													 		, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Data do encerramento do protocolo' 						} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B00_HRENCE')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B00_HRENCE"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B00_HRENCE"' + CHR(13) + CHR(10) 
EndIf

aAdd( aSX3, { ;
	'B00'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B00_HRENCE'												, ; //X3_CAMPO
	'C'															, ; //X3_TIPO
	4															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Hr.Encerram.'												, ; //X3_TITULO
	'' 															, ; //X3_TITSPA
	''															, ; //X3_TITENG
	'Hora do Encerramento'										, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''															, ; //X3_DESCENG
	'@R !!:!!'													, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	''															, ; //X3_RELACAO
	''															, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'S'															, ; //X3_BROWSE
	'V'															, ; //X3_VISUAL
	'R'															, ; //X3_CONTEXT
	''															, ; //X3_OBRIGAT
	''															, ; //X3_VLDUSER
	''													  		, ; //X3_CBOX
	''													 		, ; //X3_CBOXSPA
	''													 		, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Hora do encerramento do protocolo' 						} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B00_OBSERV')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B00_OBSERV"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B00_OBSERV"' + CHR(13) + CHR(10) 
EndIf

aAdd( aSX3, { ;
	'B00'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B00_OBSERV'												, ; //X3_CAMPO
	'M'															, ; //X3_TIPO
	100															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Observacao'												, ; //X3_TITULO
	'' 															, ; //X3_TITSPA
	''															, ; //X3_TITENG
	'Observacao do Protocolo'									, ; //X3_DESCRIC
	''															, ; //X3_DESCSPA
	''															, ; //X3_DESCENG
	'@!'  														, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	''															, ; //X3_RELACAO
	''															, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'S'															, ; //X3_BROWSE
	'A'															, ; //X3_VISUAL
	'R'															, ; //X3_CONTEXT
	''															, ; //X3_OBRIGAT
	''															, ; //X3_VLDUSER
	''													  		, ; //X3_CBOX
	''													 		, ; //X3_CBOXSPA
	''													 		, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Observação do Protocolo' 	  								} ) //X3_HELP

ProcRegua(Len(aSX3))
SX3->( DbSetOrder(2) )	
dBSelectArea("SX3")	
cCampos := ""
For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			SX3->( RecLock("SX3",.T.) )
		Else
			SX3->( RecLock("SX3",.F.) )
		EndIf
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+' '
			aAdd(aArqUpd,aSX3[i,1])
		EndIf                      
		cCampos += aSX3[i,3]+CHR(13)+CHR(10)
		For j:=1 To Len(aSX3[i])
			If j <= 36
				If aSX3[i,j] != NIL
					FieldPut(j ,aSX3[i,j])
				EndIf
			Else
				If aSX3[i,j] != NIL
					// Grava Help
					cHelp1 := Iif(Len(aSX3[i])>36,aSX3[i,37],"")
					cHelp2 := Iif(Len(aSX3[i])>37,aSX3[i,38],"")
					cHelp3 := Iif(Len(aSX3[i])>38,aSX3[i,39],"")
					cHelp4 := Iif(Len(aSX3[i])>39,aSX3[i,40],"")
					cHelp5 := Iif(Len(aSX3[i])>40,aSX3[i,41],"")
					cHelp6 := Iif(Len(aSX3[i])>41,aSX3[i,42],"")  
					cCampo := aSX3[i,3]
					
					PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
											{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
											{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)	
				Endif	
			Endif
		Next j
				
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
next i  

If lSX3
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : " +CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) 
	cTexto += "Sendo criados/alterados os seguintes campos: " + CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10) 
EndIf

RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSIX ³ Autor ³ MICROSIGA             ³ Data ³ 30/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SIX                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PlsAtuSIX()

Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.
aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

    
aAdd(aSIX,{	'B00',;							 	   				// INDICE
			'1',;							 	   				// ORDEM
			'B00_FILIAL+B00_COD+B00_NUMGUI',; 	   				// CHAVE
			'Filial+Protocolo+Numero da Guia',;	   				// DESCRICAO 
			'',;	 							   				// DESCSPA
			'',;								   				// DESCENG
			'S',;								   				// PROPRI
			'',;								   				// F3
			'',;								 		 		// NICKNAME
			'S'})								 				// SHOWPESQ    
			 
aAdd(aSIX,{	'B00' ,;							  				// INDICE
			'2',;								   				// ORDEM
			'B00_FILIAL+B00_STATUS+B00_DTATEN+B00_HRATEN',; 	// CHAVE
			'Filial+Status+Data Atendimento+Hora Atendimento',;	// DESCRICAO 
			'',;									  			// DESCSPA
			'',;							   					// DESCENG
			'S',;					   							// PROPRI
			'',;												// F3
			'',;				  								// NICKNAME
			'S'})				   								// SHOWPESQ		
			
SIX->( dbSetorder(01) )
If SIX->( dbSeek("B00") )
	While !SIX->( Eof() ) .and. SIX->INDICE == "B00"
		SIX->( Reclock("SIX", .F.) )
			SIX->( dbDelete() )
		SIX->( MsUnlock() )
		                             	
		SIX->( dbSkip() )
	Enddo
Endif

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

cTexto += "Indices atualizados  : " +CHR(13)+CHR(10)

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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSXB  ³ Autor ³ MICROSIGA            ³ Data ³ 30/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local cTexto	:= ''
Local cAlias    := ''


aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

AADD(aSXB,{"BEABA1","1","01","DB","Guias de Atendimento","Guias de Atendimento","Guias de Atendimento",'BEA                                                                                                                                                                                                                                                       ',''})
AADD(aSXB,{"BEABA1","2","01","03","Nome do Usuario     ","Nome do Usuario     ","Nome do Usuario     ",'                                                                                                                                                                                                                                                          ',''})
AADD(aSXB,{"BEABA1","2","02","02","Matric. Usuario     ","Matric. Usuario     ","Matric. Usuario     ",'                                                                                                                                                                                                                                                          ',''})
AADD(aSXB,{"BEABA1","2","03","01","Numero da Guia      ","Numero da Guia      ","Numero da Guia      ",'                                                                                                                                                                                                                                                          ',''})
AADD(aSXB,{"BEABA1","4","01","01","Numero da Guia      ","Numero da Guia      ","Numero da Guia      ",'BEA->(BEA_OPEMOV+"-"+BEA_ANOAUT+"."+BEA_MESAUT+"."+BEA_NUMAUT)                                                                                                                                                                                            ',''})
AADD(aSXB,{"BEABA1","4","01","02","Data da Guia        ","Data da Guia        ","Data da Guia        ",'BEA->BEA_DATPRO                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BEABA1","4","01","03","Nome do Usuario     ","Nome do Usuario     ","Nome do Usuario     ",'Posicione("BA1",2,xFilial("BA1")+BEA->(BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG),"BA1_NOMUSR")                                                                                                                                                         ',''})
AADD(aSXB,{"BEABA1","4","01","04","Matric. Usuario     ","Matric. Usuario     ","Matric. Usuario     ",'BEA->(BEA_OPEUSR+"."+BEA_CODEMP+"."+BEA_MATRIC+"-"+BEA_TIPREG)                                                                                                                                                                                            ',''})
AADD(aSXB,{"BEABA1","4","01","05","CPF do Usuario      ","CPF  do Usuario     ","CPF  do Usuario     ",'BEA_CPFUSR                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"BEABA1","4","02","06","Matric. Usuario     ","Matric. Usuario     ","Matric. Usuario     ",'BEA->(BEA_OPEUSR+"."+BEA_CODEMP+"."+BEA_MATRIC+"-"+BEA_TIPREG)                                                                                                                                                                                            ',''})
AADD(aSXB,{"BEABA1","4","02","07","Nome do Usuario     ","Nome do Usuario     ","Nome do Usuario     ",'Posicione("BA1",2,xFilial("BA1")+BEA->(BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG),"BA1_NOMUSR")                                                                                                                                                         ',''})
AADD(aSXB,{"BEABA1","4","02","08","CPF do Usuario      ","CPF  do Usuario     ","CPF  do Usuario     ",'BEA_CPFUSR                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"BEABA1","4","02","09","Numero da Guia      ","Numero da Guia      ","Numero da Guia      ",'BEA->(BEA_OPEMOV+"-"+BEA_ANOAUT+"."+BEA_MESAUT+"."+BEA_NUMAUT)                                                                                                                                                                                            ',''})
AADD(aSXB,{"BEABA1","4","02","10","Data da Guia        ","Data da Guia        ","Data da Guia        ",'BEA->BEA_DATPRO                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BEABA1","4","03","11","Numero da Guia      ","Numero da Guia      ","Numero da Guia      ",'BEA->(BEA_OPEMOV+"-"+BEA_ANOAUT+"."+BEA_MESAUT+"."+BEA_NUMAUT)                                                                                                                                                                                            ',''})
AADD(aSXB,{"BEABA1","4","03","12","Data da Guia        ","Data da Guia        ","Data da Guia        ",'BEA->BEA_DATPRO                                                                                                                                                                                                                                           ',''})
AADD(aSXB,{"BEABA1","4","03","13","Nome do Usuario     ","Nome do Usuario     ","Nome do Usuario     ",'Posicione("BA1",2,xFilial("BA1")+BEA->(BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG),"BA1_NOMUSR")                                                                                                                                                         ',''})
AADD(aSXB,{"BEABA1","4","03","14","Matric. Usuario     ","Matric. Usuario     ","Matric. Usuario     ",'BEA->(BEA_OPEUSR+"."+BEA_CODEMP+"."+BEA_MATRIC+"-"+BEA_TIPREG)                                                                                                                                                                                            ',''})
AADD(aSXB,{"BEABA1","4","03","15","CPF do Usuario      ","CPF  do Usuario     ","CPF  do Usuario     ",'BEA_CPFUSR                                                                                                                                                                                                                                                ',''})
AADD(aSXB,{"BEABA1","5","01","  ","                    ","                    ","                    ",'BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT)                                                                                                                                                                                                        ',''})

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	If  !Empty(aSXB[i][1])
		If  SXB->(dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]))
			SXB->(RecLock("SXB",.F.))
		Else
			SXB->(RecLock("SXB",.T.))
		Endif
		
		lSXB	:= .T.
		If !(aSXB[i,1]$cAlias)
			cAlias += aSXB[i,1]+"/"
		EndIf

		For j:=1 To Len(aSXB[i])
			If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
			EndIf
		Next j

		dbCommit()
		SXB->(MsUnLock())
		IncProc("Atualizando Dicionario de Dados...("+aSXB[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSXB
	cTexto := 'Consultas criadas para as seguintes tabelas '+cAlias+CHR(13)+CHR(10)
EndIf

Return(cTexto)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX6  ³ Autor ³ MICROSIGA             ³ Data ³ 30/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSAtuSX6()
Local aArea  := GetArea()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''
Local nTamFil:= Len( SX6->X6_FIL )
Local nTamVar:= Len( SX6->X6_VAR )

aEstrut := { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}

DbSelectarea("SX6")
SX6->( DbSetOrder(1) )	

aAdd(aSX6,{ "  ",;                                      		// Filial
         "MV_PLDIRJN",;                                  		// Var
         "C",;                                           		// Tipo
         "Define path onde serao gravados os arquivos DOT na",;	// Desc Portugues
         "",;                                            		// Desc Espanhol
         "",;                                            		// Desc Ingles
         "estacao de trabalho referentes á rotina de Justi_ ",;	// Desc1 Portugues
         "",;                                            		// Desc1 Espanhol
         "",;                                            		// Desc1 Ingles
         "ficativa de Negativas.",; 	                		// Desc2 Portugues
         "",;                                            		// Desc2 Espanhol
         "",;                                            		// Desc2 Ingles
         '',;				                              		// Conteudo Portugues
         "",;                                            		// Conteudo Espanhol
         "",;                                            		// Conteudo Ingles
         "S" })                                          		// Proprietario

aAdd(aSX6,{ "  ",;                                      		// Filial
         "MV_RELBODY",;                                  		// Var
         "C",;                                           		// Tipo
         "Determina a mensagem padrao que irá no corpo do   ",;	// Desc Portugues
         "",;                                            		// Desc Espanhol
         "",;                                            		// Desc Ingles
         "e-mail.                                           ",;	// Desc1 Portugues
         "",;                                            		// Desc1 Espanhol
         "",;                                            		// Desc1 Ingles
         "                                                  ",;	// Desc2 Portugues
         "",;                                            		// Desc2 Espanhol
         "",;                                            		// Desc2 Ingles
         '',; 		                                       		// Conteudo Portugues
         "",;                                            		// Conteudo Espanhol
         "",;                                            		// Conteudo Ingles
         "S" })                                          		// Proprietario
			
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		lSX6 := .T.
		If !(aSX6[i,2]$cAlias)
			cAlias += aSX6[i,2]+"/"
		EndIf

		If !MsSeek( PadR(aSX6[i,1], nTamFil) + PadR(aSX6[i,2], nTamVar) )
			RecLock("SX6",.T.)  
			cTexto += "Incluído o parâmetro: " + aSX6[i,2] +CHR(13)+CHR(10)
		Else
			RecLock("SX6",.F.) 
			cTexto += "Alterado o parâmetro: " + aSX6[i,2] +CHR(13)+CHR(10)
		EndIf
		
		For j:=1 To Len(aSX6[i])
			If FieldPos(aEstrut[j])>0 .And. aSX6[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
			EndIf
		Next j

		dbCommit()
		MsUnLock()
	EndIf
Next i     

RestArea(aArea)
Return('SX6 : ' + cTexto  + CHR(13) + CHR(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³ MICROSIGA            ³ Data ³ 30/05/13 ³±±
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
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ MICROSIGA             ³ Data ³ 30/05/13 ³±±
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
Local oOk		:= LoadBitmap( GetResources() , "CHECKED" )
Local oNo		:= LoadBitmap( GetResources() , "UNCHECKED" )
Local oChk		:= Nil
Local bCode		:= {|| oDlg:End() , Processa( {|lEnd| PLSProc( @lEnd , aRecnoSM0 , lOpen ) } , STR0008 , STR0009 , .F. ) }
Local nI			:=0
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
	oLbx:bLine := {|| {Iif(	aRecnoSM0[oLbx:nAt,1],oOk,oNo)      ,;
                           aRecnoSM0[oLbx:nAt,2]               ,;
                           aRecnoSM0[oLbx:nAt,3]               ,;
                           aRecnoSM0[oLbx:nAt,4]               ,;
                           aRecnoSM0[oLbx:nAt,5]               ,;
                           aRecnoSM0[oLbx:nAt,6]               ,;
                           aRecnoSM0[oLbx:nAt,7]               ,;
                           aRecnoSM0[oLbx:nAt,8]               ,;
                           Alltrim(Str(aRecnoSM0[oLbx:nAt,9])) }}
     
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ON CLICK( aEval( aRecnoSM0 , {|x| x[1] := lChk } ) , oLbx:Refresh() )
 
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTER
	
Endif 

Return()	