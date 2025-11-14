#INCLUDE "protheus.ch"
#INCLUDE "UPDGHPAD.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS72  ³ Autor ³ Leonardo Cândido      ³ Data ³ 16.02.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Tabela BOX - CBOS			    				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLS72()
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
Private cCompat   := "UPDPLS72"
Private cChamado  := "TEPZGQ"
Private cRef      := "Criação de nova tabela BOX para armazenar CBOS"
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
		
		Begin Transaction
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Cria Tabela				      ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando Campos...")		
		cTexto += PLSAtuSX2()		
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza os dicionários        ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando Campos...")		
		cTexto += PLSAtuSX3()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza as Consultas	      ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando Indices...")		
		cTexto += PLSAtuSXB()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza os Indices		      ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando Indices...")		
		cTexto += PLSAtuSIX()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza os Gatilhos		      ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Atualizando Indices...")		
		cTexto += PLSAtuSX7()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza os Helps de Campo     ³
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 //	IncProc("Atualizando Indices...")		
	   //	cTexto += PlsAtuHlp()
					                						
		End Transaction
		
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
	Aviso( STR0017, STR0023, { "Ok" }, 2 ) //"Compatibilizador de Dicionários x Banco de dados"###"Atenção: Não foi possível abrir o arquivo de empresas!"###"Ok"
EndIf

Return( lOpen )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PLSAtuSX2º Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ PLSAtuSX2 -                                                ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX2()

Local aSX2      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local cAlias    := ''
Local cTexto    := 'Inicio da Atualizacao do SX2' + CRLF + CRLF
Local cPath     := ''
Local cEmpr     := ''

aEstrut := { 'X2_CHAVE', 'X2_PATH', 'X2_ARQUIVO', 'X2_NOME'  , 'X2_NOMESPA', 'X2_NOMEENG', ;
			 'X2_DELET', 'X2_MODO', 'X2_TTS'    , 'X2_ROTINA', 'X2_PYME'   , 'X2_UNICO'  }

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA",;
			"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO",;
			"X2_DISPLAY","X2_SYSOBJ","X2_USROBJ"}

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )	// X2_CHAVE 

cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

AADD (aSX2,{	'B0X',; 	   							//X2_ALIAS 
			'',;										// X2_PATH
			'B0X'+Substr(RetSqlName("BA1"),4),;		// X2_ARQUIVO
			'Codigo CBOS' ,;							// X2_NOME //'Prod X Fx Salarial X Qtd'
			'Codigo CBOS' ,;							// X2_NOMESPA //'Prod X Fx Salarial X Qtd'
			'CBOS code'  ,;								// X2_NOMEENG //'Prod X Fx Salarial X Qtd'
			'',;										// X2_ROTINA
			'C',;										// X2_MODO
			'E',;										// X2_MODOUN
			'E',;										// X2_MODOEMP
			0,;											// X2_DELET
			'',;										// X2_TTS
			'',;										// X2_UNICO
			'N',;										// X2_PYME
			33,;										// X2_MODULO
			''})										//X2_DISPLAY

dbSelectArea( 'SX2' )
SX2->(dbSetOrder( 1 ))

For nI := 1 To Len( aSX2 )
	If !Empty(aSX2[nI][1])
		If !SX2->( MsSeek(aSX2[nI,1]) )
			SX2->( RecLock("SX2",.T.) )
		Else
			SX2->( RecLock("SX2",.F.) )
		EndIf
		lSX2	:= .T.
		If !(aSX2[nI,1]$cAlias)
			cAlias += aSX2[nI,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX2[nI,1])
		EndIf
		For nJ:=1 To Len(aSX2[nI])
			If SX2->( FieldPos(aEstrut[nJ]) ) >0 .And. aSX2[nI,nJ] != NIL
				SX2->( FieldPut(FieldPos(aEstrut[nJ]),aSX2[nI,nJ]) )
			EndIf
		Next nJ
		SX2->( dbCommit() )
		SX2->( MsUnLock() )
		IncProc("Atualizando Dicionário de Dados..."+aSX2[nI,1]+")") 
		ProcessMessage()
	EndIf
  
Next nI

If lSX2
	cTexto += "As seguintes tabelas foram criadas/alteradas no SX2 : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) 
EndIf

cTexto += CRLF + 'Final da Atualizacao dos Dicionários de Tabelas' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³PLSAtuSX3 ³ Autor ³ Leonardo Candido      ³ Data ³16/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSAtuSX3()

Local aArea 		:= GetArea()
Local nI      		:= 0
Local nJ      		:= 0
Local aSX3  		:= {}                                          	
Local cTexto 		:= ""
//Local lInclui		:= .F.
Local cOrdemBAQ     := ""
Local cOrdemBAQ2    := ""
Local cOrdemBAU     := ""
Local lSX3			:= .F.
Local cAlias		:= ""   
Local cCampos		:= ""
Local aHelpB0X2     := {}
Local aHelpB0X3     := {}
Local aHelpBAQ1     := {}
Local aHelpBAQ2     := {}
Local aHelpBAU      := {}


aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}


dbSelectArea("SX3")
//SX3->(dbSetOrder(1)) //X3_ARQUIVO+X3_ORDEM
SX3->( dbSetOrder(2)) // X3_CAMPO

AADD(aHelpB0X2,'Informe o código da Classificação ') 
AADD(aHelpB0X2,'Brasileira de Ocupações.')
AADD(aHelpB0X3,'Descrição do CBOs (Classificação ')
AADD(aHelpB0X3,'Brasileira de Ocupações)')
AADD(aHelpBAQ1,'Informe o código da Classificação ')
AADD(aHelpBAQ1,'Brasileira de Ocupações.')
AADD(aHelpBAQ2,'Descrição do CBOs (Classificação ')
AADD(aHelpBAQ2,'Brasileira de Ocupações)')
AADD(aHelpBAU,'Informe o código da Classificação ')
AADD(aHelpBAU,'Brasileira de Ocupações.')

                                                                                          

// TABELA B0X - CBOS		
AADD(aSX3,{	'B0X',; 	   												//X3_ARQUIVO 
			'01',;														// X3_ORDEM
			'B0X_FILIAL',;								   				// X3_CAMPO
			'C',;														// X3_TIPO
			FWSizeFilial() ,;							   				// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Filial',;													// X3_TITULO // //'Filial'
			'Filial',;		   							   				// X3_TITSPA //'Filial'
			'Filial',;									   				// X3_TITENG //'Filial'
			'Filial do Sistema',;						   				// X3_DESCRIC // //'Filial do Sistema'
			'Filial do Sistema',;						   				// X3_DESCSPA //'Filial do Sistema'
			'Filial do Sistema',;		   				   				// X3_DESCENG //'Filial do Sistema'
			'@!',;										   				// X3_PICTURE
			'',;										   				// X3_VALID
			'€€€€€€€€€€€€€€€',;							   				// X3_USADO
			'',;		   								   				// X3_RELACAO
			'',;										   				// X3_F3
			1,;															// X3_NIVEL
			"şA",;										   				// X3_RESERV
			'',;										   				// X3_CHECK
			'',;		   								   				// X3_TRIGGER
			'U',;		   												// X3_PROPRI
			'N',;										   				// X3_BROWSE
			'',;										   				// X3_VISUAL
			'',;		   								   				// X3_CONTEXT
			'',;		   								   				// X3_OBRIGAT
			'',;														// X3_VLDUSER
			'',;														// X3_CBOX
			'',;										   				// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;		   								   				// X3_PICTVAR
			'',;		   												// X3_WHEN
			'',;		   								   				// X3_INIBRW
			'033',;		   												// X3_GRPSXG
			'',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			''})		   								   				// X3_HELP

AADD(aSX3,{	'B0X',; 	   												//X3_ARQUIVO 
			'02',;														// X3_ORDEM
			'B0X_CODCBO',;		   										// X3_CAMPO
			'C',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Cbos',;		   											// X3_TITULO // //'Filial'
			'Cbos',;													// X3_TITSPA //'Filial'
			'Cbos',;													// X3_TITENG //'Filial'
			'Codigo Cbo',;												// X3_DESCRIC // //'Filial do Sistema'
			'Codigo Cbo',;		   										// X3_DESCSPA //'Filial do Sistema'
			'Codigo Cbo',;		   										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'ExistChav("B0X",xFilial("B0X")+M->B0X_CODCBOS,1)',;		// X3_VALID
			'€€€€€€€€€€€€€€ ',;		  									// X3_USADO
			'',;		   												// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			'ƒ€',;		   												// X3_RESERV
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
			'',;		   												// X3_FOLDER
			'',;		   												// X3_PYME
			aHelpB0X2})													// X3_HELP

AADD(aSX3,{	'B0X',; 	   												//X3_ARQUIVO 
			'03',;														// X3_ORDEM
			'B0X_DESCBO',;												// X3_CAMPO
			'C',;														// X3_TIPO
			70,;		   												// X3_TAMANHO
			0,;															// X3_DECIMAL
			'Descricao',;												// X3_TITULO // //'Filial'
			'Descricao',;		   										// X3_TITSPA //'Filial'
			'Descricao',;												// X3_TITENG //'Filial'
			'Descricao Cbo',;		   									// X3_DESCRIC // //'Filial do Sistema'
			'Descricao Cbo',;											// X3_DESCSPA //'Filial do Sistema'
			'Descricao Cbo',;											// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			'€€€€€€€€€€€€€€ ',;											// X3_USADO
			'',;														// X3_RELACAO
			'',;														// X3_F3
			0,;		   													// X3_NIVEL
			'ƒ€',;														// X3_RESERV
			'',;														// X3_CHECK
			'',;														// X3_TRIGGER
			'S',;		   												// X3_PROPRI
			'S',;		   												// X3_BROWSE
			'A',;														// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;														// X3_VLDUSER
			'',;		   												// X3_CBOX
			'',;														// X3_CBOXSPA
			'',;		   												// X3_CBOXENG
			'',;		   												// X3_PICTVAR
			'',;		   												// X3_WHEN
			'',;														// X3_INIBRW
			'',;		   												// X3_GRPSXG
			'',;														// X3_FOLDER
			'',;		   												// X3_PYME
			aHelpB0X3})													// X3_HELP

// TABELA BAQ - CBOS
If SX3->(dbSeek("BAQ_CBOS"))
	cOrdemBAQ := X3_ORDEM
EndIf	

AADD(aSX3,{	'BAQ',; 													//X3_ARQUIVO 
			cOrdemBAQ,;														// X3_ORDEM
			'BAQ_CBOS',;												// X3_CAMPO
			'C',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'CBO-S',;													// X3_TITULO // //'Filial'
			'CBO-S',;													// X3_TITSPA //'Filial'
			'CBO-S',;													// X3_TITENG //'Filial'
			'Codigo CBO-S',;											// X3_DESCRIC // //'Filial do Sistema'
			'Codigo CBO-S',;											// X3_DESCSPA //'Filial do Sistema'
			'CBO-S code ',;												// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			'€€€€€€€€€€€€€€ ',;											// X3_USADO
			'',;														// X3_RELACAO
			"PLSB0X",;													// X3_F3
			1,;												   			// X3_NIVEL
			'„€',;														// X3_RESERV
			'',;														// X3_CHECK
			'S',;														// X3_TRIGGER
			'',;														// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;														// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;														// X3_VLDUSER
			'',;														// X3_CBOX
			'',;														// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;														// X3_GRPSXG
			'',;														// X3_FOLDER
			'N',;														// X3_PYME
			aHelpBAQ1})													// X3_HELP

If SX3->(dbSeek("BAQ_DESCBO"))
	cOrdemBAQ2 := X3_ORDEM
EndIf			

AADD(aSX3,{	'BAQ',; 									  				//X3_ARQUIVO 
			cOrdemBAQ2,;												// X3_ORDEM
			'BAQ_DESCBO',;												// X3_CAMPO
			'C',;														// X3_TIPO
			70,;														// X3_TAMANHO
			0,;															// X3_DECIMAL
			'DESC CBO-S',;												// X3_TITULO // //'Filial'
			'DESC CBO-S',;												// X3_TITSPA //'Filial'
			'DESC CBO-S',;												// X3_TITENG //'Filial'
			'Descrição CBO-S',;											// X3_DESCRIC // //'Filial do Sistema'
			'Descripcion CBO-S',;										// X3_DESCSPA //'Filial do Sistema'
			'CBO-S description',;										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			'€€€€€€€€€€€€€€ ',;											// X3_USADO
			'',;														// X3_RELACAO
			"",;														// X3_F3
			1,;												   			// X3_NIVEL
			'„€',;														// X3_RESERV
			'',;														// X3_CHECK
			'',;														// X3_TRIGGER
			'',;														// X3_PROPRI
			'S',;														// X3_BROWSE
			'V',;														// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;														// X3_VLDUSER
			'',;														// X3_CBOX
			'',;														// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'',;														// X3_WHEN
			'',;														// X3_INIBRW
			'',;														// X3_GRPSXG
			'',;														// X3_FOLDER
			'N',;														// X3_PYME
	   		aHelpBAQ2})													// X3_HELP
			
// TABELA BAQ - CBOS
SX3->( dbSetOrder(2)) // X3_CAMPO
If SX3->(dbSeek("BAU_CBO"))
	cOrdemBAU := X3_ORDEM
EndIf	

AADD(aSX3,{	'BAU',; 													//X3_ARQUIVO 
			cOrdemBAU,;													// X3_ORDEM
			'BAU_CBO',;													// X3_CAMPO
			'C',;														// X3_TIPO
			8,;															// X3_TAMANHO
			0,;															// X3_DECIMAL
			'CBO-S',;													// X3_TITULO // //'Filial'
			'CBO-S',;													// X3_TITSPA //'Filial'
			'CBO-S',;													// X3_TITENG //'Filial'
			'Codigo da Ocupacao',;										// X3_DESCRIC // //'Filial do Sistema'
			'Codigo da Ocupacao',; 										// X3_DESCSPA //'Filial do Sistema'
			'Codigo da Ocupacao',;										// X3_DESCENG //'Filial do Sistema'
			'@!',;														// X3_PICTURE
			'',;														// X3_VALID
			'€€€€€€€€€€€€€€ ',;											// X3_USADO
			'',;														// X3_RELACAO
			"PLSB0X",;													// X3_F3
			1,;												   			// X3_NIVEL
			'€',;														// X3_RESERV
			'',;														// X3_CHECK
			'',;														// X3_TRIGGER
			'',;														// X3_PROPRI
			'S',;														// X3_BROWSE
			'A',;														// X3_VISUAL
			'R',;														// X3_CONTEXT
			'',;														// X3_OBRIGAT
			'',;														// X3_VLDUSER
			'',;														// X3_CBOX
			'',;														// X3_CBOXSPA
			'',;														// X3_CBOXENG
			'',;														// X3_PICTVAR
			'M->BAU_TIPPE=="F"',;										// X3_WHEN
			'',;														// X3_INIBRW
			'',;														// X3_GRPSXG
			'2',;														// X3_FOLDER
			'S',;														// X3_PYME
			aHelpBAU})													// X3_HELP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX3                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(Len(aSX3))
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
  
RestArea(aArea)
Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXB ³ Autor ³ Leonardo Candido     ³ Data ³ 16/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao das consultas SXB	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDPLS72		                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXB()

Local aSXB   		:= {}
Local aEstrut		:= {}
Local nI      		:= 0
Local nJ      		:= 0
Local cTexTo    	:= ""
//Local cAlias    	:= ""
Local aAliasAux 	:= {} 

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

dbSelectArea("SXB")
SXB->(dbSetOrder(1)) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA

If SXB->( MsSeek("PLSB0X") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "PLSB0X"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(dbSkip())
	End
EndIf

cTexTo := "Inicio da Atualização do SXB" + CHR(13) + CHR(10) 
	
AADD(aSXB,{	"PLSB0X",;  		  		//XB_ALIAS
      '1',; 	  	 	   				//XB_TIPO
      '01',; 			 				//XB_SEQ
      'DB',; 					  		//XB_COLUNA
      'Cadastro de CBOS',;				//XB_DESCRI //'Grupo Empresa'
      'Cadastro de CBOS',; 				//XB_DESCSPA //'Grupo Empresa'
      'Cadastro de CBOS',; 				//XB_DESCENG //'Grupo Empresa'
      'B0X',; 							//XB_CONTEM
      ''}) 		  				  		//XB_WCONTEM
	
AADD(aSXB,{	"PLSB0X",; 					//XB_ALIAS
      '2',; 			  		  		//XB_TIPO
      '01',; 					 		//XB_SEQ
      '01',; 					 		//XB_COLUNA
      'Codigo CBOS',; 					//XB_DESCRI //'Operadora + Codigo'
      'Codigo CBOS',;					//XB_DESCSPA //'Operadora + Codigo'
      'Codigo CBOS',; 		   			//XB_DESCENG //'Operadora + Codigo'
      '',; 								//XB_CONTEM
      ''}) 						  		//XB_WCONTEM
                             	
AADD(aSXB,{	"PLSB0X",; 			  		//XB_ALIAS
      '4',; 					  		//XB_TIPO
      '01',; 					  		//XB_SEQ
      '01',; 					  		//XB_COLUNA
      'CONSULTA CBOS',;   				//XB_DESCRI //'Descricao'
      'CONSULTA CBOS',; 				//XB_DESCSPA //'Descricao'
      'CONSULTA CBOS',; 				//XB_DESCENG //'Descricao'
      'B0X_CODCBO',; 				 		//XB_CONTEM
      ''}) 						  		//XB_WCONTEM

AADD(aSXB,{	"PLSB0X",; 					//XB_ALIAS
      '4',; 					  		//XB_TIPO
      '01',; 					  		//XB_SEQ
      '02',; 					  		//XB_COLUNA
      'Descricao CBOS',; 	  		//XB_DESCRI //'Operadora'
      'Descricao CBOS',; 	 		//XB_DESCSPA //'Operadora'
      'Descricao CBOS',; 	 		//XB_DESCENG //'Operadora'
      'B0X_DESCBO',; 			 		//XB_CONTEM
      ''}) 						  		//XB_WCONTEM

AADD(aSXB,{	"PLSB0X",; 					//XB_ALIAS
      '5',; 					  		//XB_TIPO
      '01',; 					 		//XB_SEQ
      '',; 						 		//XB_COLUNA
      '',; 						 		//XB_DESCRI //'Descricao'
      '',; 								//XB_DESCSPA //'Descricao'
      '',; 								//XB_DESCENG //'Descricao'
      'B0X->B0X_CODCBO',; 				//XB_CONTEM
      ''}) 						 		//XB_WCONTEM

ProcRegua(Len(aSXB))

dbSelectArea("SXB") 
SXB->(DbSetOrder(1))	// XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
 
For nI := 1 To Len(aSXB)

	If !Empty(aSXB[nI][1])
		
		If !dbSeek(aSXB[nI][1]+aSXB[nI][2]+aSXB[nI,3]+aSXB[nI][4])
			RecLock("SXB",.T.)
		Else
			RecLock("SXB",.F.)
		EndIf
		
		nPos := Ascan(aAliasAux, aSXB[nI,1])
		If nPos == 0 
			cTexto += aSXB[nI,1]+CHR(13)+CHR(10)
			AADD(aAliasAux, aSXB[nI,1])
		EndIf
		
	   	For nJ:=1 To Len(aSXB[nI])
			If !Empty(FieldName(FieldPos(aEstrut[nJ]))) .And. aSXB[nI,nJ] != NIL
				FieldPut(FieldPos(aEstrut[nJ]),aSXB[nI,nJ])
			EndIf
		Next nJ
		
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Consultas...")
					  
   	EndIf 
Next nI	
        
cTexto += "A consulta "+ aSXB[1][1] +" foi criada/alterada com sucesso..."+CHR(13)+CHR(10)

cTexto += CRLF + 'Final da Atualizacao da Consulta Padrao' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return(cTexto)
		

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSIX ³ Autor ³ Leonardo Candido     ³ Data ³ 16/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos indices SIX		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDPLS72		                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSIX()

Local cTexto    := 'Inicio da Atualizacao do SIX' + CRLF + CRLF
Local lDelInd   := .F.
Local aSIX      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
//Local lAlt      := .F.
Local cAlias	:= ""


aEstrut := { 'INDICE', 'ORDEM', 'CHAVE', 'DESCRICAO', 'DESCSPA', 'DESCENG', 'PROPRI', 'F3', 'NICKNAME', 'SHOWPESQ' }

dbSelectarea("SIX")
SIX->(dbSetOrder(1)) // SIX_INDICE + SIX_ORDEM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indices B0X				      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD( aSIX, { 	'B0X'								, ; //INDICE
				'1'									, ; //ORDEM
				'B0X_FILIAL + B0X_CODCBO'		   	, ; //CHAVE
				'Codigo CBO'						, ; //DESCRICAO
				'Codigo CBO'						, ; //DESCSPA
				'Codigo CBO'						, ; //DESCENG
				'S'									, ; //PROPRI
				''									, ; //F3
				''									, ; //NICKNAME
				'S'									} ) //SHOWPESQ
				

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indices BAQ				      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSIX, {	'BAQ'								,;	// INDICE
				'6'									,;	// ORDEM
				'BAQ_FILIAL + BAQ_CBOS'				,;	// CHAVE
				'Cod. CBOS'							,;	// Descricao 
				'Cod. CBOS'							,;	// Descricao Espanhol
		     	'Cod. CBOS'							,;	// Descricao ingles
				'S'									,; // PROPRI
				''									,; // F3
				''									,; // NICK NAME
				'S'									}) // SHOW PESQ  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizando os Indices	      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( 'SIX' )
SIX->( dbSetOrder( 1 ) )

cTexto += "Indices atualizados  : "+CHR(13)+CHR(10) 

For nI := 1 To Len( aSIX )
	If !Empty(aSIX[nI,1])
		If !MsSeek(aSIX[nI,1]+aSIX[nI,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If PadR(UPPER(AllTrim(CHAVE)),160) != PadR(UPPER(Alltrim(aSIX[nI,3])),160)
			AADD(aArqUpd,aSIX[nI,1])
			lSix := .T.
			If !(aSIX[nI,1]$cAlias)
				cAlias := aSIX[nI,1]
				cTexto += +CHR(13)+CHR(10)+("Alias - "+cAlias)+CHR(13)+CHR(10) 
			EndIf
			
			For nJ:=1 To Len(aSIX[nI])
				If FieldPos(aEstrut[nJ])>0
					FieldPut(FieldPos(aEstrut[nJ]),aSIX[nI,nJ])
				EndIf
			Next nJ
			dbCommit()        
			MsUnLock()
			
			If lDelInd
				TcInternal(60,RetSqlName(aSix[nI,1]) + "|" + RetSqlName(aSix[nI,1]) + aSix[nI,2]) //Exclui sem precisar baixar o TOP
			Endif	
		Else
			MsUnLock()
		Endif
		IncProc("Atualizando dicionário de indices...") 
	EndIf   
	cTexto  += ("Índice " + aSix[nI][2] + ": " + aSix[nI][1] + " - " + aSix[nI][3] + Chr(13) + Chr(10)) 
Next nI

cTexto += CRLF + 'Final da Atualizacao dos Indices' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return (cTexto+CHR(13)+CHR(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun?ao    ³PLSAtuSX7 ³ Autor ³ Leonardo Candido	    ³ Data ³ 22.02.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX7()

Local aSX7   	:= {}
Local aEstrut	:= {}
Local nI     	:= 0
Local nJ      	:= 0
Local cTexto    := ""

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC", "X7_PROPRI"}

AADD(aSX7,{	'BAQ_CBOS',; 	  							// X7_CAMPO
			'001',;		   								// X7_SEQUENC
			'B0X->B0X_DESCBO',;		   					// X7_REGRA
			'BAQ_DESCBO',;								// X7_CDOMIN
			'P',;										// X7_TIPO
			'S',;										// X7_SEEK
			'B0X',;										// X7_ALIAS
			1,;		   									// X7_ORDEM
			'xFilial("B0X")+M->BAQ_CBOS',;	  			// X7_CHAVE
			'',;		   								// X7_CONDIC
			'S'})
     
dbSelectArea("SX7")
SX7->(DbSetOrder(1))
For nI:= 1 To Len(aSX7)
	If !Empty(aSX7[nI][1])
		If !dbSeek(aSX7[nI,1]+aSX7[nI,2])
			RecLock("SX7",.T.)
		Else
			RecLock("SX7",.F.)
		Endif
		For nJ:=1 To Len(aSX7[nI])
			If !Empty(FieldName(FieldPos(aEstrut[nJ])))
				FieldPut(FieldPos(aEstrut[nJ]),aSX7[nI,nJ])
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Gatilhos...")
	EndIf

cTexto += CRLF + 'Criacao dos Gatilhos: '+ aSX7[nI,1] + CRLF + CRLF

Next nI

cTexto += CRLF + 'Final da Atualizacao dos Gatilhos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF


Return(cTexto)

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
	
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
EndIf

Return
