#INCLUDE "protheus.ch"
#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV '€€'
#DEFINE X3_OBRIGAT 'ƒ€'
#DEFINE X3_NAOOBRIGAT 'þÀ'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS9V()³ Autor ³ Microsiga             ³ Data ³ 11.05.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 										    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLSCG()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F.
Private nModulo 	:= 33 // modulo SIGAHSP
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLSCG"
Private cRef      := "Criação de campos para Bloco I"
//Private oProcess  := NIL
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")
aadd(aSays,"   Referência: " + cRef)
aadd(aSays," ")
aadd(aSays, "Atenção: efetuar backup dos dicionários e do banco de dados previamente ") 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 230 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa calculo                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?", {"Sim","Não"}) == 1 
		Processa({||UpdEmp(aRecnoSM0,lOpen)},"Processando","Aguarde , processando preparação dos arquivos",.F.)
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcATU   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcATU(lEnd,aRecnoSM0,lOpen)
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....") 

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
		nModulo := 33 // modulo SIGAHSP
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa: " + aRecnoSM0[nI][2]+CHR(13)+CHR(10) 
		                      		
		ProcRegua(8)
		
		Begin Transaction
		
		IncProc("Atualizando dicionário de Campos...")
		ProcessMessage()
		cTexto += PlsAtuSX3()


		IncProc("Atualizando dicionário de Help...")
		ProcessMessage()
		cTexto += PlsAtuHlp()    
		
		IncProc("Atualizando Grupo de perguntas...")
		ProcessMessage()
		cTexto += PLSUPDSXB()
		    		
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc("Atualização concluída." +"["+aArqUpd[nx]+"]")
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela." ,{"Continuar"},2)
				cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : " +aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf
		//	dbSelectArea(aArqUpd[nx])
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto := "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
		
		If !lSel
			cTexto+= "Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE  "   Referência: "  From 3,0 to 340,417 PIXEL
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL 
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
EndIf

Return(Nil)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyOpenSM0Ex()

Local lOpen := .F.
Local nLoop := 0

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
	Aviso( "Compatibilizador de Dicionários x Banco de dados", "Atenção: Não foi possível abrir o arquivo de empresas!", { "Ok" }, 2 ) 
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

static function  UpdEmp(aRecnoSM0,lOpen)

Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},"Atualizando estruturas. Aguarde...","Atenção!",.F.)}
Local nI :=0
Local aRecSM0 :={}

Private lChk     := .F.
Private oLbx := Nil

If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	
	/////////////////////////////////////////
	//| Carrega o vetor conforme a condicao |/
	//////////////////////////////////////////
	dbGotop()
	
	aRecSM0:=FWLoadSM0()	
	
	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI
	
	///////////////////////////////////////////////////
	//| Monta a tela para usuario visualizar consulta |
	///////////////////////////////////////////////////
	If Len( aRecnoSM0 ) == 0
		Aviso( cTitulo, "Não existe bancos a consultar", {"Ok"} ) 
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ","Grupo Emp","Descrição","Código","Empresa","Unidade","Filial","Descrição","Recno" ;
	SIZE 430,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
	
	oLbx:SetArray( aRecnoSM0)
	oLbx:bLine := {|| {Iif(aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
	aRecnoSM0[oLbx:nAt,2],;
	aRecnoSM0[oLbx:nAt,3],;
	aRecnoSM0[oLbx:nAt,4],;
	aRecnoSM0[oLbx:nAt,5],;
	aRecnoSM0[oLbx:nAt,6],;
	aRecnoSM0[oLbx:nAt,7],;
	aRecnoSM0[oLbx:nAt,8],;
	Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))}}
	
	////////////////////////////////////////////////////////////////////
	//| Para marcar e desmarcar todos existem duas opçoes, acompanhe...
	////////////////////////////////////////////////////////////////////
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ;
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³PLSAtuSX3 º Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ PLsAtuSX3                                                  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX3()
Local aSX3      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )
Local cAlias    := ''
Local cAliasAtu := ''
Local lChumbs	:= .T.
Local cTexto    := 'Inicio da Atualizacao do SX3' + CRLF + CRLF
Local cOrdem    := ""
Local cConfMsg	:= ""
aEstrut := { 'X3_ARQUIVO', 'X3_ORDEM'  , 'X3_CAMPO'  , 'X3_TIPO'   , 'X3_TAMANHO', 'X3_DECIMAL', ;
'X3_TITULO' , 'X3_TITSPA' , 'X3_TITENG' , 'X3_DESCRIC', 'X3_DESCSPA', 'X3_DESCENG', ;
'X3_PICTURE', 'X3_VALID'  , 'X3_USADO'  , 'X3_RELACAO', 'X3_F3'     , 'X3_NIVEL'  , ;
'X3_RESERV' , 'X3_CHECK'  , 'X3_TRIGGER', 'X3_PROPRI' , 'X3_BROWSE' , 'X3_VISUAL' , ;
'X3_CONTEXT', 'X3_OBRIGAT', 'X3_VLDUSER', 'X3_CBOX'   , 'X3_CBOXSPA', 'X3_CBOXENG', ;
'X3_PICTVAR', 'X3_WHEN'   , 'X3_INIBRW' , 'X3_GRPSXG' , 'X3_FOLDER' , 'X3_PYME'   }

cConfMsg	:= 'Deseja que o sistema pergunte todas as alterações de conteúdo de campos?'+CHR(10)+CHR(13)
cConfMsg	+= 'Clique "NÃO" para processar automaticamente.'
If ApMsgNoYes( cConfMsg, 'Atenção' )
	lChumbs	:= .F.
EndIf


SX3->(DbSetOrder(1))
SX3->(MsSeek("BFQ"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BFQ"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf
AADD(aSX3,{;
						"BFQ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BFQ_BLOCOI" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Clas.Bloco I",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Classificação Bloco I",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"PLBLOC",;               //X3_F3
						0,;                     //X3_NIVEL
						"þÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME


SX3->(DbSetOrder(1))
SX3->(MsSeek("BM1"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BM1"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf
AADD(aSX3,{;
						"BM1"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BM1_CSTCOF" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						2           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Sit.Trib.COF",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cod.Sit.Trib. COFINS ",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"þÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"BM1"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BM1_CSTPIS " ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						2           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Sit.Trib.PIS",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cod.Sit.Trib. PIS  ",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"þÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"BM1"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BM1_NATURE " ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						10          ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Natureza    ",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cod Natureza Financeira    ",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"þÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME


SX3->(DbSetOrder(1))
SX3->(MsSeek("BMN"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BMN"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf
AADD(aSX3,{;
						"BMN"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BMN_CSTCOF" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						2           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Sit.Trib.COF",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cod.Sit.Trib. COFINS ",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"þÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME



cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"BMN"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BMN_CSTPIS " ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						2           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Sit.Trib.PIS",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cod.Sit.Trib. PIS  ",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"þÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"BMN"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BMN_NATURE" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						10          ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Natureza    ",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cod Natureza Financeira    ",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"þÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						"",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						" "})              //X3_PYME



//
// Atualizando dicionário
//
//aSort( aSX3,,, { |x,y| x[1]+x[2]+x[3] < y[1]+y[2]+y[3] } )

//oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( 'SX3' )
dbSetOrder( 2 )
cAliasAtu := ''

For nI := 1 To Len( aSX3 )
	
	SX3->( dbSetOrder( 2 ) )
	
	If !SX3->( dbSeek( PadR( aSX3[nI][3], nTamSeek ) ) )
		
		If !( aSX3[nI][1] $ cAlias )
			cAlias += aSX3[nI][1] + '/'
			aAdd( aArqUpd, aSX3[nI][1] )
		EndIf
		
		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][1] <> cAliasAtu )
			cSeqAtu   := '00'
			cAliasAtu := aSX3[nI][1]
			
			dbSetOrder( 1 )
			SX3->( dbSeek( cAliasAtu + 'ZZ', .T. ) )
			dbSkip( -1 )
			
			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := X3_ORDEM
			EndIf
		EndIf
		
		cSeqAtu := Soma1( cSeqAtu )
		
		RecLock( 'SX3', .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If     nJ == 2    // Ordem
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )
				
			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
				
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		
		cTexto += 'Criado o campo ' + aSX3[nI][3] + CRLF
		
	Else
		
		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )
			
			//
			// Se o campo estiver diferente da estrutura
			//
			If aEstrut[nJ] == SX3->( FieldName( nJ ) ) .AND. ;
				PadR( StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ), ' ', '' ), 250 ) <> ;
				PadR( StrTran( AllToChar( aSX3[nI][nJ] )           , ' ', '' ), 250 ) .AND. ;
				AllTrim( SX3->( FieldName( nJ ) ) ) <> 'X3_ORDEM' .AND. aSX3[nI][nJ] <> NIL			//AllTrim( AllToChar( aSX3[nI][nJ]) ) # ''
				
				If lChumbs
						cTexto += 'Alterado o campo ' + aSX3[nI][3] + CRLF
						cTexto += '   ' + PadR( SX3->( FieldName( nJ ) ), 10 ) + ' de [' + AllToChar( SX3->( FieldGet( nJ ) ) ) + ']' + CRLF
						cTexto += '            para [' + AllToChar( aSX3[nI][nJ] )          + ']' + CRLF + CRLF
						
						RecLock( 'SX3', .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
						dbCommit()
						MsUnLock()		
				
				Else
					If ApMsgNoYes( 'O campo ' + aSX3[nI][3] + ' está com o ' + SX3->( FieldName( nJ ) ) + ;
						' com o conteúdo' + CRLF + ;
						'[' + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + ']' + CRLF + ;
						'que será substituido pelo NOVO conteúdo' + CRLF + ;
						'[' + RTrim( AllToChar( aSX3[nI][nJ] ) ) + ']' + CRLF + ;
						'Deseja substituir ? ', 'Confirmar substituição de conteúdo' )
						
						cTexto += 'Alterado o campo ' + aSX3[nI][3] + CRLF
						cTexto += '   ' + PadR( SX3->( FieldName( nJ ) ), 10 ) + ' de [' + AllToChar( SX3->( FieldGet( nJ ) ) ) + ']' + CRLF
						cTexto += '            para [' + AllToChar( aSX3[nI][nJ] )          + ']' + CRLF + CRLF
						
						RecLock( 'SX3', .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
						dbCommit()
						MsUnLock()
						
					EndIf
				EndIf
				If !( aSX3[nI][1] $ cAlias )
					cAlias += aSX3[nI][1] + '/'
					aAdd( aArqUpd, aSX3[nI][1] )
				EndIf						
							
			EndIf			

		Next
		
	EndIf
	
	//oProcess:IncRegua2( 'Atualizando Campos de Tabelas (SX3)...' )
	                                                                          
Next nI

cTexto += CRLF + 'Final da Atualizacao do SX3' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuHlp º Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuHlp - V.3.0                                           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuHlp()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}
Local cTexto    := 'Inicio da Atualizacao ds Helps de Campos' + CRLF + CRLF


//oProcess:IncRegua2(  'Atualizando Helps de Campos ...' )

//

//
aHlpPor := {'Classificação do lançamento para bloco I'}
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'BFQ_BLOCOI', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Classificação do lançamento para bloco I' + CRLF



cTexto += CRLF + 'Final da Atualizacao dos Helps de Campos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto


Static Function PLSUPDSXB()
	Local aEstrut := {}
	Local aSXB    := {}
	Local i       := 0
	Local j       := 0

	aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}	
	aAdd(aSXB,{"PLBLOC","1","01","RE",	"Grupo Clas. Bloco I","Grupo Clas. Bloco I","Clas. Bloco I","CGE"} ) //"Grupo Clas. Bloco I" //"Grupo Clas. Bloco I"
	aAdd(aSXB,{"PLBLOC","2","01","01",	"               ","               ","               ","PLSBlocoI(M->BFQ_DEBCRE)" })
	aAdd(aSXB,{"PLBLOC","5","01","  ",	"               ","               ","               ","IF(M->BFQ_DEBCRE='1',CGE->CGE_COD,CGG->CGG_COD)" })
	
	SXB->(dbSetOrder(1))
   	If ! SXB->(dbSeek("PLBLOC101RE"))
		For i:= 1 To Len(aSXB)
			If ! dbSeek(Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
				RecLock("SXB",.T.)
				For j:=1 To Len(aSXB[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
					EndIf
				Next j
				SXB->(dbCommit())
				SXB->(MsUnLock())
			EndIf
		Next i                                                                                     
	EndIf   
	
Return('Final da Atualizacao da consulta Especificas' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF)

