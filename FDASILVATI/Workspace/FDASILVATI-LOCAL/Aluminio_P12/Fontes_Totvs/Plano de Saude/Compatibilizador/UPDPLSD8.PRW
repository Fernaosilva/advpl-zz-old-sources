#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV 'þÀ'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSD8  ³ Autor ³ MICROSIGA             ³ Data ³ 30/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Criacao dos campos e parametros relacionados a rotina de    ³±±
±±³          ³ Protocolo de Negativas                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLSD8()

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
Private cCompat   := "UPDPLSD8"
Private cFNC      := "TPRQTV"
Private cRef      := "Criação da Tabela B1M - De/Para Intercâmbio"

Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002)				//"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0003)				//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   Chamado: " + cFnc)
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
Local lB1MVazio := .T.   
	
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
		
		If PLSALIASEX("B1M")
			DbSelectarea("B1M") 
			If !B1M->(Eof())
				lB1MVazio := .F.
			EndIf	
	    EndIf       
	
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
		
		//IncProc("Atualizando Arquivo de consultas...")
		//ProcessMessage()
	    //cTexto += PlsAtuSXB()
			
		//IncProc("Analisando Arquivo de Parametros...")
		//ProcessMessage()		
		//cTexto += PLSAtuSX6()
				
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
		
		IncProc("Analisando Base de Dados...")
		ProcessMessage()
		cTexto += PLSPopBase(lB1MVazio)

		RpcClearEnv();
					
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

aAdd(aSX2,{	'B1M',; 										// X2_ALIAS 
			cPath,;											// X2_PATH
			'B1M'+cEmpr,;									// X2_ARQUIVO
			'De/Para Intercambio',;					 		// X2_NOME 
			'De/Para Intercambio',;							// X2_NOMESPA
			'De/Para Intercambio',;							// X2_NOMEENG 
			'',;											// X2_ROTINA
			'C',;											// X2_MODO
			'C',;		 									// X2_MODOUN
			'C',;		                           			// X2_MODOEMP
			0,;												// X2_DELET
			'',;											// X2_TTS
			'B1M_FILIAL+B1M_CODPAD+B1M_CODPSA+B1M_DATINI+B1M_DATFIN',;// X2_UNICO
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
//³Campos da tabela recém criada B1M..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("B1M"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B1M"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B1M_FILIAL')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B1M_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B1M_FILIAL"' + CHR(13) + CHR(10) 
EndIf

aAdd( aSX3, { ;
	'B1M'										  				, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B1M_FILIAL'												, ; //X3_CAMPO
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
If  ! SX3->(MsSeek('B1M_CODPAD')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B1M_CODPAD"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B1M_CODPAD"' + CHR(13) + CHR(10) 
EndIf	

aAdd( aSX3, { ;
	'B1M'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B1M_CODPAD'												, ; //X3_CAMPO
	'C'															, ; //X3_TIPO
	2															, ; //X3_TAMANHO
	0															, ; //X3_DECIMAL
	'Tp.Pad.Saude'												, ; //X3_TITULO
	'Tp.Est.Salud'												, ; //X3_TITSPA
	'Hlth StndrTp'												, ; //X3_TITENG
	'Cod. Tipo Tabela'											, ; //X3_DESCRIC
	'Cod.Tipo de Tabla'											, ; //X3_DESCSPA
	'Table type code'											, ; //X3_DESCENG
	'@!'														, ; //X3_PICTURE
	'' 															, ; //X3_VALID
	X3_NAOUSADO												, ; //X3_USADO
	''															, ; //X3_RELACAO	                                                                                                      
	'B41PLS'													, ; //X3_F3
	1															, ; //X3_NIVEL
	X3_RESERV													, ; //X3_RESERV
	''															, ; //X3_CHECK
	''															, ; //X3_TRIGGER
	'S'															, ; //X3_PROPRI
	'S'															, ; //X3_BROWSE
	'V'															, ; //X3_VISUAL
	'R'															, ; //X3_CONTEXT
	'€'															, ; //X3_OBRIGAT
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
	'Código da tabela'									  		} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B1M_CODPSA')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B1M_CODPSA"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B1M_CODPSA"' + CHR(13) + CHR(10) 
EndIf
                                                       
aAdd( aSX3, { ;
	'B1M'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B1M_CODPSA'												, ; //X3_CAMPO
	'C'															, ; //X3_TIPO
	16															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Cod.Tab.Pad.'												, ; //X3_TITULO
	'Cod.Tab.Est.'												, ; //X3_TITSPA
	'StndrTbCode '												, ; //X3_TITENG
	'Cod. Tabela Padrao'										, ; //X3_DESCRIC
	'Cod. Tabla Estandar'										, ; //X3_DESCSPA
	'Standard table code'										, ; //X3_DESCENG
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
	'S'															, ; //X3_BROWSE
	'V'															, ; //X3_VISUAL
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
	'Código do Evento'											} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B1M_CODEDI')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B1M_CODEDI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B1M_CODEDI"' + CHR(13) + CHR(10) 
EndIf   

aAdd( aSX3, { ;
	'B1M'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B1M_CODEDI'												, ; //X3_CAMPO
	'C'															, ; //X3_TIPO
	16															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Codigo EDI'												, ; //X3_TITULO
	'Codigo EDI'												, ; //X3_TITSPA
	'EDI code'													, ; //X3_TITENG
	'Codigo EDI'												, ; //X3_DESCRIC
	'Codigo EDI'												, ; //X3_DESCSPA
	'EDI code'													, ; //X3_DESCENG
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
	''													  		, ; //X3_CBOX
	''													 		, ; //X3_CBOXSPA
	''													 		, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Informe o codigo De/Para o evento.' 						} ) //X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B1M_DATINI')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B1M_DATINI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B1M_DATINI"' + CHR(13) + CHR(10) 
EndIf

aAdd( aSX3, { ;
	'B1M'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B1M_DATINI'												, ; //X3_CAMPO
	'D'															, ; //X3_TIPO
	8															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Data Inicial'												, ; //X3_TITULO
	'De Fecha' 													, ; //X3_TITSPA
	'Initial date'												, ; //X3_TITENG
	'Data Inicial Vigencia'	    								, ; //X3_DESCRIC
	'De Fecha de Version'										, ; //X3_DESCSPA
	'Version initial date'										, ; //X3_DESCENG
	'@D'														, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	''	  														, ; //X3_RELACAO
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
	''													  		, ; //X3_CBOX
	''													 		, ; //X3_CBOXSPA
	''													 		, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Informe a data início da vigência.' 						} ) //X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B1M_DATFIN')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B1M_DATFIN"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B1M_DATFIN"' + CHR(13) + CHR(10) 
EndIf  

aAdd( aSX3, { ;
	'B1M'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B1M_DATFIN'												, ; //X3_CAMPO
	'D'															, ; //X3_TIPO
	8															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Data Final'												, ; //X3_TITULO
	'A Fecha' 													, ; //X3_TITSPA
	'Final date'												, ; //X3_TITENG
	'Data Final da Vigência'							  			, ; //X3_DESCRIC
	'A Fecha de Version'										, ; //X3_DESCSPA
	'Version final date'										, ; //X3_DESCENG
	'@D'														, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	''	  														, ; //X3_RELACAO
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
	'Informe a data final da vigência.' 							} ) //X3_HELP
	

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek('B1M_ATIVO')) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B1M_ATIVO"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B1M_ATIVO"' + CHR(13) + CHR(10) 
EndIf  

aAdd( aSX3, { ;
	'B1M'														, ; //X3_ARQUIVO
	cOrdem														, ; //X3_ORDEM
	'B1M_ATIVO'												, ; //X3_CAMPO
	'C'															, ; //X3_TIPO
	1															, ; //X3_TAMANHO
	0 															, ; //X3_DECIMAL
	'Ativo'													, ; //X3_TITULO
	'Ativo' 													, ; //X3_TITSPA
	'Ativo'													, ; //X3_TITENG
	'Ativo'									  				, ; //X3_DESCRIC
	'Ativo'													, ; //X3_DESCSPA
	'Ativo'													, ; //X3_DESCENG
	'@!'														, ; //X3_PICTURE
	''															, ; //X3_VALID
	X3_USADO													, ; //X3_USADO
	'"1"'	  														, ; //X3_RELACAO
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
	'0=Nao;1=Sim'										  		, ; //X3_CBOX
	'0=Nao;1=Sim'										 		, ; //X3_CBOXSPA
	'0=Nao;1=Sim'										 		, ; //X3_CBOXENG
	''															, ; //X3_PICTVAR
	''															, ; //X3_WHEN
	''															, ; //X3_INIBRW
	''															, ; //X3_GRPSXG
	''															, ; //X3_FOLDER
	'N'															, ; //X3_PYME
	'Informe se a vigência está ativa'						} ) //X3_HELP
	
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

    
aAdd(aSIX,{	'B1M',;							 	   				// INDICE
			'1',;							 	   				// ORDEM
			'B1M_FILIAL+B1M_CODPAD+B1M_CODPSA',; 	  			// CHAVE
			'Filial+Tp.Pad.Saude+Cod.Tab.Pad',;	   				// DESCRICAO 
			'',;	 							   				// DESCSPA
			'',;								   				// DESCENG
			'S',;								   				// PROPRI
			'',;								   				// F3
			'',;								 		 		// NICKNAME
			'S'})								 				// SHOWPESQ    
			 
aAdd(aSIX,{	'B1M' ,;							  				// INDICE
			'2',;								   				// ORDEM
			'B1M_FILIAL+B1M_CODEDI',; 							// CHAVE
			'Filial+Codigo EDI',; 								// DESCRICAO 
			'',;									  			// DESCSPA
			'',;							   					// DESCENG
			'S',;					   							// PROPRI
			'',;												// F3
			'',;				  								// NICKNAME
			'S'})				   								// SHOWPESQ		
			
SIX->( dbSetorder(01) )
If SIX->( dbSeek("B1M") )
	While !SIX->( Eof() ) .and. SIX->INDICE == "B1M"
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
±±³Fun‡…o    ³PlsAtuSXB  ³ Autor ³ MICROSIGA            ³ Data ³ 02/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSPopBase(lB1MVazio)
Local cSql   := ""   
Local cTexto := ""   

If lB1MVazio
	
	cSql := " SELECT BR8_CODEDI, BR8_CODPSA, BR8_CODPAD FROM "+RetSqlName("BR8")
	cSql += " WHERE BR8_FILIAL = '"+xFilial("BR8")+"' "
	cSql += " AND BR8_CODEDI <> ' ' "
	cSql += " AND D_E_L_E_T_ <> '*' "
	
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"BR8TMP",.F.,.T.) 
	
	DbselectArea("BR8TMP")
	If !BR8TMP->(Eof())
		If MsgYesNo("Tabela B1M não importada, deseja criar registros de acordo com a tabela BR8 já existente?")  
			
	    	aPAR := {}
	    	aRET := {}

			AAdd( aPAR, { 1, "Informe a data da vigência início: ","01/01/2001","@D 99/99/9999",nil,nil ,"" ,35 ,.T. } )

			If ParamBox( aPAR, "UPDPLSD8", @aRET,{||ValidData(aRET)} )
			
				While !BR8TMP->(Eof())
					B1M->( RecLock("B1M", .T.) )
		   			B1M->B1M_CODPAD := BR8TMP->BR8_CODPAD
		  			B1M->B1M_CODPSA := BR8TMP->BR8_CODPSA
		  			B1M->B1M_CODEDI := BR8TMP->BR8_CODEDI 
		  			B1M->B1M_DATINI := Stod(Substr(aRET[1],7,4)+Substr(aRET[1],4,2)+Substr(aRET[1],1,2))
		  			B1M->B1M_ATIVO  := "1" 
					B1M->( MsUnLock() )  
					
					BR8TMP->(DbSkip())	
				EndDo
			Endif	
		Else
			cTexto := "Os dados da tabela B1M não foram carregados."
		EndIf  
		cTexto := "Tabela B1M importada de acordo com a tabela BR8 com sucesso."
	Else
		cTexto := "Não foram encontrados registros na tabela BR8 para importar."
	EndIf
	BR8TMP->(dbclosearea())
Else 
	cTexto := "Tabela B1M já populada, não é possível realizar a importação."
EndIf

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
*/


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


Static Function ValidData(aRet)
Local cDia := Substr(aRet[1],1,2)
Local cMes := Substr(aRet[1],4,2)
Local cAno := Substr(aRet[1],7,4) 
Local lOk  := .T.           
Local nFor   

If len(Alltrim(aRet[1])) <> 10
	lOk := .F.
EndIf            

If val(cMes) < 0 .Or. val(cMes) > 12 
	lOk := .F.	
EndIf   

If cMes == "02" .And. ((cDia == "29" .And. Val(cAno) % 4 <> 0) .Or. (cDia >= "30"))
	lOk := .F.	
EndIf

If (Val(cDia) >= 31 .And. cMes $ "02/04/06/09/11") 
	lOk := .F.	
EndIf	

If val(cDia) < 0 .Or. val(cDia) > 31
	lOk := .F.	
EndIf             
          
If !lOk
	MsgInfo("A data informada é inválida")
EndIf

Return(lOk)
