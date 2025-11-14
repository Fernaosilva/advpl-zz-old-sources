#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDGHPAD.ch"

#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
//#DEFINE X3_RESERV '€€'
#DEFINE X3_OBRIGAT 'ƒ€'
#DEFINE X3_NAOOBRIGAT 'şÀ'
STATIC cCodOpe := SPACE(4)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSDU  ³ Autor ³ Daher		         ³ Data ³ 16.02.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 															   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLSDU()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
Private cCompat   := "UPDPLSDU"
Private cChamado  := "TQ4229"
Private cRef      := "Melhoria guias portal"
Private cRefB     := ""

Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSays,STR0002) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
AADD(aSays,STR0003) //"e demais ajustes referentes a FNC abaixo:"
AADD(aSays, "   CHAMADO: " + cChamado) //"   CHAMADO: "
AADD(aSays,STR0004 + cRef) //"   Referência: "
AADD(aSays,Space(23) + cRefB) //"   Referência: "
AADD(aSays,STR0005) //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 230 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa calculo                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso(STR0006, STR0007, {"Sim","Não"}) == 1 //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0008,STR0009,.F.) //"Processando"###"Aguarde , processando preparação dos arquivos"
	EndIf
EndIf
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

Local cTexto    := ""
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local cCodigo	:= ""


ProcRegua(1)
IncProc(STR0010) //"Verificando integridade dos dicionários...."
If Empty(cCodOpe)
	MsgStop("Informe uma operadora para processamento! O compatibilizador nao sera executado.")
    return
Endif
		
If lOpen
	
	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		dbSelectArea("SM0")
		dbGotop()
		SM0->(dbGoto(aRecnoSM0[nI,9]))
		
		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		EndIf
		
		lSel:=.T.
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		cCodigo := SM0->M0_CODIGO
		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0025 + aRecnoSM0[nI][2]+CHR(13)+CHR(10) //"Grupo Empresa: "
		
		ProcRegua(8)
		
		If  !MsgYesNo("Deseja carregar as configurações das Guias do Portal ?" + CHR(13)+CHR(10) +;
						"Os dados importados se referem à versão 3.02.00 da TISS." + CHR(13)+CHR(10) +;
					   "Efetue um backup das tabelas B7A, B7B, B7C e BCL antes de continuar.","Compatibilizador") 
             
        	return
		Endif
		

		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Cria Tabela				      ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando Campos...")		
		cTexto += PLSAtuCPM()		
	    			          		

		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0016 +"["+aArqUpd[nx]+"]") // Atualizacao Concluida
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0017, STR0019 + aArqUpd[nx] + STR0018 ,{STR0030},2)  //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cTexto += STR0019 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
		    
		__xFAtuGCS('3.02.00')//crio as guias no layout 3.02.00
		__xFAtuDP()//crio as tabelas de-para                                                                                                `
		__xFAtuGAn(cCodOpe,'3.02.00')//crio os nexos clinicos   
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto := STR0020 + CHR(13) + CHR(10) + cTexto //"Log da atualizacao "
		
		If !lSel
			cTexto+= STR0026 //"Não foram selecionadas nenhuma empresa para Atualização"
		EndIf
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0021 +" ["+cChamado+"]"+ STR0022  From 3,0 to 340,417 PIXEL //"   FNC: "###"   Referência: "
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
	
EndIf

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
	Aviso( STR0017, STR0023, { "Ok" }, 2 ) //"Compatibilizador de Dicionários x Banco de dados"###"Atenção: Não foi possível abrir o arquivo de empresas!"###"Ok"
EndIf

Return( lOpen )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PLSAtuSCPMº Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ PLSAtuSX2 -                                                ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuCPM()

Local aSX2      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local cAlias    := ''
Local cTexto    := 'Inicio da Atualizacao dos Campos' + CRLF + CRLF
Local cPath     := ''
Local cEmpr     := ''


Local aArea 		:= GetArea()
Local nI      		:= 0
Local nJ      		:= 0
Local aSX3  		:= {}                                          	
Local cTexto 		:= ""
//Local lInclui		:= .F.
Local cOrdemBAQ     := ""
Local cOrdemBAQ2    := ""
Local cOrdemBAU     := ""
Local cOrdem 		:= '00'
Local lSX3			:= .F.
Local cAlias		:= ""   
Local cCampos		:= ""
Local aHelpB0X2     := {}
Local aHelpB0X3     := {}
Local aHelpBAQ1     := {}
Local aHelpBAQ2     := {}
Local aHelpBAU      := {}
Local cTissVer 		:= '3.01.00'

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}


dbSelectArea("SX3")
//SX3->(dbSetOrder(1)) //X3_ARQUIVO+X3_ORDEM
SX3->( dbSetOrder(2)) // X3_CAMPO


SX3->(DbSetOrder(1))
SX3->(MsSeek("B7B"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B7B"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B7B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B7B_ACTIO2',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			100,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Act. Load',;		   											// X3_TITULO // //'Filial'
			'Act. Load',;													// X3_TITSPA //'Filial'
			'Act. Load',;													// X3_TITENG //'Filial'
			'Act. Load',;												// X3_DESCRIC // //'Filial do Sistema'
			'Act. Load',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Act. Load',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B7B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B7B_HELP',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			100,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Funcao Help',;		   											// X3_TITULO // //'Filial'
			'Funcao Help',;													// X3_TITSPA //'Filial'
			'Funcao Help',;													// X3_TITENG //'Filial'
			'Funcao Help',;												// X3_DESCRIC // //'Filial do Sistema'
			'Funcao Help',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Funcao Help',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

cOrdem := soma1(cOrdem)		
AADD(aSX3,{	'B7B',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'B7B_TOOTIP',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'ToolTip?',;		   											// X3_TITULO // //'Filial'
			'ToolTip?',;													// X3_TITSPA //'Filial'
			'ToolTip?',;													// X3_TITENG //'Filial'
			'ToolTip?',;												// X3_DESCRIC // //'Filial do Sistema'
			'ToolTip?',;		   										// X3_DESCSPA //'Filial do Sistema'
			'ToolTip?',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;		// X3_VALID
			X3_USADO,;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   												// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'1=Sim;0=Nao',;												// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'1',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})													// X3_HELP

SX3->(DbSetOrder(1))
SX3->(MsSeek("BXX"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BXX"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf			

AADD(aSX3,{	'BXX',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'BXX_TISVER',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			7,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Versao TISS',;		   										// X3_TITULO // //'Filial'
			'Versao TISS',;												// X3_TITSPA //'Filial'
			'Versao TISS',;												// X3_TITENG //'Filial'
			'Versao TISS',;												// X3_DESCRIC // //'Filial do Sistema'
			'Versao TISS',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Versao TISS',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'N',;														// X3_BROWSE
			'V',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'',;														// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP												

SX3->(DbSetOrder(1))
SX3->(MsSeek("BTP"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BTP"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf			

AADD(aSX3,{	'BTP',; 	   												//X3_ARQUIVO 
			cOrdem,;														// X3_ORDEM
			'BTP_BUSDIR',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			1,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Bus. Direto?',;		   										// X3_TITULO // //'Filial'
			'Bus. Direto?',;												// X3_TITSPA //'Filial'
			'Bus. Direto?',;												// X3_TITENG //'Filial'
			'Bus. Direto?',;												// X3_DESCRIC // //'Filial do Sistema'
			'Bus. Direto?',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Bus. Direto?',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			X3_USADO,;		  											// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			X3_NAOOBRIGAT,;		   										// X3_RESERV
			'',;														// X3_CHECK
			'',;		   												// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;		   												// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;		   												// X3_VLDUSER
			'1=Sim;0=Nao',;														// X3_CBOX
			'',;		   												// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'!Empty(M->BTP_ALIAS)',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			{}})														// X3_HELP												
	
ProcRegua(Len(aSX3))
SX3->(dbGoTop()) // X3_CAMPO
SX3->(dbSetOrder(2)) // X3_CAMPO	
dbSelectArea("SX3")	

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
			AADD(aArqUpd,aSX3[nI,1])
		EndIf
		
		cCampos += aSX3[nI,3]+CHR(13)+CHR(10)
		
		For nJ:=1 To Len(aSX3[nI])
		    If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
				     If Len(aSX3[nI]) == nJ .And. aSX3[nI,nJ] != Nil .And. aSX3[nI,nJ] == .T.
				          dbDelete()
				     EndIf
				EndIf
			Else
			 PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)
			EndIf	
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
Next nI

If lSX3
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)   
	cTexto += "Sendo criados/alterados os seguintes campos: "+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10) 
EndIf
 
cTexto += 'Final da Atualizacao dos Dicionários de Campos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

                                                                         

                                                                            `  						

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDPLS72			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function  UpdEmp(aRecnoSM0,lOpen)

Local cVar     	:= Nil
Local oDlg     	:= Nil
Local cTitulo  	:= STR0027 //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    	:= .F.
Local oOk      	:= LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      	:= LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     	:= Nil
Local bCode 	:= {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},"Atualizando estruturas. Aguarde... ","Atenção!",.F.)}  //"Atualizando estruturas. Aguarde... [" //"Atenção!"
Local nI 		:=0
Local aRecSM0 	:={}

Private lChk    := .F.
Private oLbx 	:= Nil

If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")
	
	/////////////////////////////////////////
	//| Carrega o vetor conforme a condicao |/
	//////////////////////////////////////////
	dbGotop()
	
	aRecSM0:=FWLoadSM0()
	
	
	For nI := 1 To Len(aRecSM0)
		AADD(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI
	
	///////////////////////////////////////////////////
	//| Monta a tela para usuario visualizar consulta |
	///////////////////////////////////////////////////
	If Len( aRecnoSM0 ) == 0
		Aviso( cTitulo, "Não existe bancos a consultar", {"Ok"} ) // //"Não existe bancos a consultar"
		Return
	EndIf
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ","Grupo Emp","Descrição","Código","Empresa","Unidade","Filial","Descrição","Recno" ; //"Grupo Emp"###"Descrição"###"Código"###"Empresa"###"Unidade"###"Filial"###"Descrição"###"Recno"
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
	
	DEFINE FONT oFontAutor NAME "Currie" SIZE 000,-011
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	@ 110,85 SAY "Codigo Operadora :" SIZE 100,010 PIXEL OF oDlg FONT oFontAutor
	@ 110,155 MSGET  oPlaOld  Var cCodOpe when .t.  PICTURE "@!" SIZE 020,08  OF oDlg PIXEL 

	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER      
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³PlsLoadAliasº Autor ³Everton M. Fernandesº Data ³13/02/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Carrega os dados de forma genérica                         ³±±
±±º          ³ Copiado do PLSLOAD                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsLoadAlias(cAlias,aTrab)

LOCAL nY		:= 0
LOCAL nX		:= 0
LOCAL cFilial	:= xFilial(cAlias)//PLSRETDAD( aTrab[1],cAlias+"_FILIAL","" )
LOCAL cChave	:= ""
LOCAL cCampo	:= ""
LOCAL cGrupai	:= ""
LOCAL cB7AAlias := ""
LOCAL cAliPai	:= ""

LOCAL lInclui	:= .T.

	DbSelectArea(cAlias)    

	ProcRegua(Len(aTrab))
		
	For nX := 1 to Len(aTrab)
		
		
		RecLock(cAlias,.t.)
		
		IncProc(Alltrim(X2Nome(cAlias))+"...")
		
			
		For nY := 1 to Len(aTrab[nX])
		
			If !("_FILIAL" $ aTrab[nX][nY][1])
				FieldPut(FieldPos(aTrab[nX][nY][1]),aTrab[nX][nY][2])
		   	Else
				FieldPut(FieldPos(aTrab[nX][nY][1]),xFilial(cAlias))
			Endif

		Next nY
			
		MsUnlock()
	
	Next nX


Return
