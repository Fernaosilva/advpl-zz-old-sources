#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณ UPDPLSAI  ณ Autor ณ Patricia Duca Aguiar  ณ Data ณ 20/12/12 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Criacao de campos para layout A400 versao 4.1			   ณฑฑ
ฑฑณ          ณ 	  														   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SigaPLS                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function UPDPLSAI()

Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0   := {}
Local lOpen       := .F.

Private nModulo   := 33 // modulo SIGAPLS
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd
Private cCadastro := STR0001 //"Compatibilizador de Dicionแrios x Banco de dados"
Private cCompat   := "UPDPLSAI"
Private cFNC      := "TGTGBD"
Private cRef      := "Cria็ใo dos campos para configura็ใo de TES e produto no nivel de cobran็a"

Set Dele On

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta texto para janela de processamento                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aadd(aSays,STR0002)				//"Esta rotina irแ efetuar a compatibiliza็ใo dos dicionแrios e banco de dados,"
aadd(aSays,STR0003)				//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,STR0004 + cRef)		//"   Refer๊ncia: "
aadd(aSays," ")
aadd(aSays,STR0005)   			//"Aten็ใo: efetuar backup dos dicionแrios e do banco de dados previamente "

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta botoes para janela de processamento                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Exibe janela de processamento                                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
FormBatch( cCadastro , aSays , aButtons ,, 230 )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processa                                                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If  nOpca == 1
	If  Aviso(STR0006, STR0007, {"Sim","Nใo"}) == 1
		Processa( {|| UpdEmp( aRecnoSM0 , lOpen ) } , STR0008 , STR0009 , .F. ) //"Processando", "Aguarde , processando prepara็ใo dos arquivos"
	Endif
Endif

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ PLSProc  ณ Autor ณ Microsiga				ณ Data ณ 11/09/12 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao de processamento da gravacao dos arquivos           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Atualizacao PLS                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
IncProc("Verificando integridade dos dicionแrios....")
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
		cTexto += PLSAtuSX3()
		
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
				Aviso("Aten็ใo!", "Ocorreu um erro desconhecido durante a atualiza็ใo da tabela: "+ aArqUpd[nx] + ". Verifique a integridade do dicionแrio e da tabela.",{"Continuar"},2)
				cTexto += "Ocorreu um erro desconhecido durante a atualiza็ใo da estrutura da tabela: "+aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf
			
			dbSelectArea(aArqUpd[nx])
			
		Next nX
		
		RpcClearEnv()
		
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
		
	Next nI
	
	If lOpen
		
		cTexto := "Log da atualiza็ใo "+CHR(13)+CHR(10)+cTexto
		
		if !lSel
			cTexto+= "Nใo foram selecionadas nenhuma empresa para Atualiza็ใo"
		Endif
		
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		
		DEFINE MSDIALOG oDlg TITLE "Atualiza็ใo concluํda." From 3,0 to 340,417 PIXEL
		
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณPlsAtuSX3 ณ Autor ณ Microsiga		        ณ Data ณ 11/09/12 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualiza SX3                                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Compatibilizador PLS                                       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PlsAtuSX3()

Local aArea 		:= GetArea()
Local aSX3          := {}
Local aEstrut       := {}
Local i             := 0
Local j             := 0
Local cTexto        := ""
Local cAlias        := ""
Local cOrdem		:= "00"


aEstrut:= { 	"X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"	, "X3_PYME", "X3_HELP"}


cFilRes := Chr(128)+Chr(128)
cFilNiv := 1
cFilUsa	:= '€€€€€€€€€€€€€€'
cReserv	:= 'þA'
nNivel  := 1
cObrRes := Chr(129)+Chr(128)
cObrUsa := Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(176)
nObrNiv := 1


DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("BT5"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BT5"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf
  
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BT5_CODTES"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BT5_CODTES"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BT5_CODTES"' + CHR(13) + CHR(10)
EndIf
			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BT5_CODTES										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BT5",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BT5_CODTES",;       // Campo
               "C",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "Tipo Saida  ",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Tipo de Saida da Nota    ",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;		    	// Picture
               "Vazio() .or. Existcpo('SF4').And. MaAvalTes('S',M->BT5_CODTES)",;                 // Valid
              	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
		  		''											    		, ; //X3_RELACAO
		  		'SF4'														, ; //X3_F3
		  		1														, ; //X3_NIVEL
		  		Chr(254) + Chr(192)										, ; //X3_RESERV
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "2",;                // Folder
               	'',;				//, ;) //X3_PYME
			    {"Codigo do TES  "}})
				
cOrdem := Soma1(cOrdem,2)


//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BT5_CODSB1"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BT5_CODSB1"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BT5_CODSB1"' + CHR(13) + CHR(10)
EndIf
			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BT5_CODSB1										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BT5",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BT5_CODSB1",;       // Campo
               "C",;                // Tipo
               30,;                 // Tamanho
               0,;                  // Decimal
               "Produto ERP  ",;		// Titulo
               "Producto ERP",;         		// Titulo SPA
               "ERP Product ",;           		// Titulo ENG
               "Codigo Produto ERP",;// Descricao
               "Codigo Producto ERP",;         		// Descricao SPA
               "ERP Product Code",;           		// Descricao ENG
               "@!",;		    	// Picture
               "Vazio() .Or. SB1->(ExistCpo('SB1',M->BT5_CODSB1))",;                 // Valid
              	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
		  		''											    		, ; //X3_RELACAO
		  		'SB1'														, ; //X3_F3
		  		1														, ; //X3_NIVEL
		  		Chr(254) + Chr(192)										, ; //X3_RESERV
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "030",;                 // SXG
               "2",;                // Folder
               	'',;				//, ;) //X3_PYME
			    {"Codigo do produto ERP"}})
				
cOrdem := Soma1(cOrdem,2)


//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	BA3																		บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ

DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("BA3"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BA3"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf
  
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BA3_CODTES"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BA3_CODTES"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BA3_CODTES"' + CHR(13) + CHR(10)
EndIf
			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BA3_CODTES										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{	"BA3",;					   				// Arquivo
			cOrdem,;	   						// Ordem
			"BA3_CODTES",;						// Campo
			"C",;								// Tipo
			3,;								// Tamanho
			0,;								// Decimal
			"Tipo Saida  ",;					// Titulo
			"Tipo Saida  ",;		   			// Titulo SPA
			"Tipo Saida  ",;					// Titulo ENG
			"Tipo de Saida da Nota ",;    	// Descricao
			"Tipo de Saida da Nota ",;	 	// Descricao SPA
			"Tipo de Saida da Nota ",;		// Descricao ENG
			"@!",;								// Picture
			"Vazio() .or. Existcpo('SF4').And. MaAvalTes('S',M->BA3_CODTES)",;					  			// Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''											    		, ; //X3_RELACAO
			'SF4'														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"A",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"6",;				   				// Folder			
			"S",;							// PYME        
			{"Codigo do TES  "}})		// HELP 
		
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BA3_CODSB1"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BA3_CODSB1"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BA3_CODSB1"' + CHR(13) + CHR(10)
EndIf  

aAdd(aSX3,{ "BA3",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BA3_CODSB1",;       // Campo
               "C",;                // Tipo
               30,;                 // Tamanho
               0,;                  // Decimal
               "Produto ERP  ",;		// Titulo
               "Producto ERP",;         		// Titulo SPA
               "ERP Product ",;           		// Titulo ENG
               "Codigo Produto ERP",;// Descricao
               "Codigo Producto ERP",;         		// Descricao SPA
               "ERP Product Code",;           		// Descricao ENG
               "@!",;		    	// Picture
               "Vazio() .Or. SB1->(ExistCpo('SB1',M->BA3_CODSB1))",;                 // Valid
              	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
		  		''											    		, ; //X3_RELACAO
		  		'SB1'														, ; //X3_F3
		  		1														, ; //X3_NIVEL
		  		Chr(254) + Chr(192)										, ; //X3_RESERV
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "030",;                 // SXG
               "6",;                // Folder
               	'',;				//, ;) //X3_PYME
			    {"Codigo do produto ERP"}})






//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	BA1																		บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ

DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("BA1"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BA1"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf
  
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BA1_CODTES"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BA1_CODTES"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BA1_CODTES"' + CHR(13) + CHR(10)
EndIf
			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BA1_CODTES										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{	"BA1",;					   				// Arquivo
			cOrdem,;	   						// Ordem
			"BA1_CODTES",;						// Campo
			"C",;								// Tipo
			3,;								// Tamanho
			0,;								// Decimal
			"Tipo Saida  ",;					// Titulo
			"Tipo Saida  ",;		   			// Titulo SPA
			"Tipo Saida  ",;					// Titulo ENG
			"Tipo de Saida da Nota ",;    	// Descricao
			"Tipo de Saida da Nota ",;	 	// Descricao SPA
			"Tipo de Saida da Nota ",;		// Descricao ENG
			"@!",;								// Picture
			"Vazio() .or. Existcpo('SF4').And. MaAvalTes('S',M->BA1_CODTES)",;					  			// Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''											    		, ; //X3_RELACAO
			'SF4'														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"A",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"3",;				   				// Folder			
			"S",;							// PYME        
			{"Codigo do TES  "}})		// HELP 


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BA1_CODSB1"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BA1_CODSB1"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BA1_CODSB1"' + CHR(13) + CHR(10)
EndIf
aAdd(aSX3,{ "BA1",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BA1_CODSB1",;       // Campo
               "C",;                // Tipo
               30,;                 // Tamanho
               0,;                  // Decimal
               "Produto ERP  ",;		// Titulo
               "Producto ERP",;         		// Titulo SPA
               "ERP Product ",;           		// Titulo ENG
               "Codigo Produto ERP",;// Descricao
               "Codigo Producto ERP",;         		// Descricao SPA
               "ERP Product Code",;           		// Descricao ENG
               "@!",;		    	// Picture
               "Vazio() .Or. SB1->(ExistCpo('SB1',M->BA1_CODSB1))",;                 // Valid
              	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
		  		''											    		, ; //X3_RELACAO
		  		'SB1'														, ; //X3_F3
		  		1														, ; //X3_NIVEL
		  		Chr(254) + Chr(192)										, ; //X3_RESERV
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "030",;                 // SXG
               "3",;                // Folder
               	'',;				//, ;) //X3_PYME
			    {"Codigo do produto ERP  "}})
		         
		         

DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("BQC"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BQC"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf


//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BQC_CODSB1"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BQC_CODSB1"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BQC_CODSB1"' + CHR(13) + CHR(10)
EndIf


aAdd(aSX3,{ "BQC",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BQC_CODSB1",;       // Campo
               "C",;                // Tipo
               30,;                 // Tamanho
               0,;                  // Decimal
               "Produto ERP  ",;		// Titulo
               "Producto ERP",;         		// Titulo SPA
               "ERP Product ",;           		// Titulo ENG
               "Codigo Produto ERP",;// Descricao
               "Codigo Producto ERP",;         		// Descricao SPA
               "ERP Product Code",;           		// Descricao ENG
               "@!",;		    	// Picture
               "Vazio() .Or. SB1->(ExistCpo('SB1',M->BQC_CODSB1))",;                 // Valid
              	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
		  		''											    		, ; //X3_RELACAO
		  		'SB1'														, ; //X3_F3
		  		1														, ; //X3_NIVEL
		  		Chr(254) + Chr(192)										, ; //X3_RESERV
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "030",;                 // SXG
               "2",;                // Folder
               	'',;				//, ;) //X3_PYME
			    {"Codigo do produto ERP  "}})
  
		         

DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("BG9"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BG9"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf
  
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BG9_CODTES"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BG9_CODTES"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BG9_CODTES"' + CHR(13) + CHR(10)
EndIf
			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BT5_CODTES										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BG9",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BG9_CODTES",;       // Campo
               "C",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "Tipo Saida  ",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Tipo de Saida da Nota    ",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;		    	// Picture
               "Vazio() .or. Existcpo('SF4').And. MaAvalTes('S',M->BG9_CODTES)",;                 // Valid
              	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
		  		''											    		, ; //X3_RELACAO
		  		'SF4'														, ; //X3_F3
		  		1														, ; //X3_NIVEL
		  		Chr(254) + Chr(192)										, ; //X3_RESERV
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "1",;                // Folder
               	'',;				//, ;) //X3_PYME
			    {"Codigo do TES  "}})
				
cOrdem := Soma1(cOrdem,2)


//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BG9_CODSB1"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BG9_CODSB1"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BG9_CODSB1"' + CHR(13) + CHR(10)
EndIf
			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BG9_CODSB1										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BG9",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BG9_CODSB1",;       // Campo
               "C",;                // Tipo
               30,;                 // Tamanho
               0,;                  // Decimal
               "Produto ERP  ",;		// Titulo
               "Producto ERP",;         		// Titulo SPA
               "ERP Product ",;           		// Titulo ENG
               "Codigo Produto ERP",;// Descricao
               "Codigo Producto ERP",;         		// Descricao SPA
               "ERP Product Code",;           		// Descricao ENG
               "@!",;		    	// Picture
               "Vazio() .Or. SB1->(ExistCpo('SB1',M->BG9_CODSB1))",;                 // Valid
              	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
		  		''											    		, ; //X3_RELACAO
		  		'SB1'														, ; //X3_F3
		  		1														, ; //X3_NIVEL
		  		Chr(254) + Chr(192)										, ; //X3_RESERV
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "030",;                 // SXG
               "1",;                // Folder
               	'',;				//, ;) //X3_PYME
			    {"Codigo do produto ERP"}})
		         
		                                                                                           			

ProcRegua( Len(aSX3) )
DBSelectArea("SX3")
SX3->( DBSetOrder(2) )

For i:= 1 To Len(aSX3)
	
	If !Empty(aSX3[i][1])
		
		If !dbSeek(aSX3[i,3])
			
			If Len(aSX3[i]) >= 37 .and. aSX3[i][Len(aSX3[i])] = NIL .And. aSX3[i][Len(aSX3[i])] == .T.
				loop
			Endif
			
			RecLock("SX3",.T.)
			
		Else
			
			RecLock("SX3",.F.)
			
		EndIf
		
		If !(aSX3[i,1]$cAlias)
			
			cAlias += CHR(13)+CHR(10)+aSX3[i,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX3[i,1])
			
		EndIf
		
		For j:=1 To Len(aSX3[i])
			
			If j <= 36
				
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
				
				If aEstrut[j] == "L_DELETED"
					
					If Len(aSX3[i]) == j .and. aSX3[i,j] != NIL .and. aSX3[i,j] == .T.
						DbDelete()
					Endif
					
				Endif
				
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
		IncProc("Atualizando Dicionแrio de Dados...")
		
	EndIf
	
next i

RestArea(aArea)

Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณMyOpenSM0Exณ Autor ณSergio Silveira       ณ Data ณ07/01/2003ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Efetua a abertura do SM0 exclusivo                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Atualizacao PLS                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
	Aviso("Aten็ใo !", "Nใo foi possํvel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
EndIf

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ UpdEmp   ณ Autor ณ Luciano Aparecido     ณ Data ณ 15.05.07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Trata Empresa. Verifica as Empresas para Atualizar         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Atualizacao PLS                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function UpdEmp( aRecnoSM0 , lOpen )

Local cVar		:= Nil
Local oDlg		:= Nil
Local cTitulo	:= "Escolha a(s) Empresa(s) que serแ(ใo) Atualizada(s)"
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
		Aviso( cTitulo, "Nใo existem bancos a consultar...", {"Ok"} )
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
