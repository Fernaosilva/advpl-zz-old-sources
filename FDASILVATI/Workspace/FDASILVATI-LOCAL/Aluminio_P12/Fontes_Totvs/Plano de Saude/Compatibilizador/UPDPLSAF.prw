#Include "PROTHEUS.CH"
#Include "UPDGHPAD.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณ UPDPLSAS  ณ Autor ณ Douglas Parreja	     ณ Data ณ 14/12/12 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Criacao de campos para layout A400 versao 4.1			   ณฑฑ
ฑฑณ          ณ 	  														   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SigaPLS                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function UPDPLSAF()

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
Private cCompat   := "UPDPLSAF"
Private cFNC      := "TFIKZY"
Private cRef      := "Cria็ใo dos campos para a nova versใo do PTU A400 versใo 4.1"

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
Local aHlpP			:=	{}
Local aHlpE			:=	{}
Local aHlpI			:=	{}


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

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Criacao dos Campos 														บ
//บ	BBF	Especialidades Atendimentos											บ
//บ	BBF_NRESP2, BBF_CDATU2, BBF_POSGRA, BBF_GRADU e BBF_PPRCER				บ
//บ																			บ
//บ	BAU	Redes de Atendimento  												บ
//บ	BAU_NLTCLI,BAU_NLTCIR, BAU_NLTOBS, BAU_NLTPED e BAU_NLTPSI				บ
//บ																			บ
//บ BB8	Locais de Rede Atendimento 											บ
//บ	BB8_NR_LAT e BB8_NR_LON				  									บ
//บ																			บ
//บ BI3 Produtos de Saude													บ
//บ	BI3_REDEDI																บ
//บ																			บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("BBF"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BBF"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf
  
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BBF_NRESP2"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BBF_NRESP2"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BBF_NRESP2"' + CHR(13) + CHR(10)
EndIf
			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BBF_NRESP2										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BBF",;  			// Arquivo
			cOrdem,;           	// Ordem
			"BBF_NRESP2",;       // Campo
			"C",;                // Tipo
			10,;                 // Tamanho
			0,;                  // Decimal
			"Nr Reg Esp 2",;	// Titulo
			"",;         		// Titulo SPA
			"",;           		// Titulo ENG
			"Nr Reg. Qua. de Especiali",;// Descricao
			"",;         		// Descricao SPA
			"",;           		// Descricao ENG
			"@!",;		    	// Picture
			"M->BBF_NRESP <> M->BBF_NRESP2 .OR. VAZIO()",;                 // Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''											    		, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;                 // Check
			"",;                 // Trigger
			"S",;                // Propri
			"S",;                // Browse
			"A",;                // Visual
			"R",;                // Context
			"",;                 // Obrigat
			"",;                 // VldUser
			"",; 			    // CBox
			"",;                 // CBox SPA
			"",;                 // CBox ENG
	  		"",;                 // PictVar
	 		'',;					// When
	 		"",;                 // IniBrw
	 		"",;                 // SXG
	  		"1",;                // Folder
	  		''})				//, ;) //X3_PYME
		
	 		aAdd (aHlpP, "Segundo n๚mero do Registro de ")
	 		aAdd (aHlpP, "Qualifica็ใo de Especialista.")
	  		aAdd (aHlpP, "Importante: Informa็ao digitada deve ser")
	  		aAdd (aHlpP, " diferente campo Nr Reg Espec(BBF_NRESP)")
				
			PutHelp ("PBBF_NRESP2", aHlpP, aHlpE, aHlpI, .T.)   //X3_HELP
		
		
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BBF_CDATU2"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BBF_CDATU2"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BBF_CDATU2"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BBF_CDATU2										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BBF",;  			// Arquivo
			cOrdem,;            // Ordem
			"BBF_CDATU2",;       // Campo
			"C",;                // Tipo
			2,;                  // Tamanho
			0,;                  // Decimal
			"Area Atuac 2",;	// Titulo
			"",;         		// Titulo SPA
			"",;           		// Titulo ENG
			"Area de Atuacao 2",;	// Descricao
			"",;            		// Descricao SPA
			"",;            		// Descricao ENG
			"99",;		    	// Picture
			"M->BBF_CDATU2 <> M->BBF_CODATU .OR. VAZIO()",;                 // Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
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
			''}) //X3_PYME
			
			aHlpP := {}
			aAdd (aHlpP, "Segundo n๚mero do Registro de ")
			aAdd (aHlpP, "Qualifica็ใo de มrea de Atua็ใo.")
			aAdd (aHlpP, "Importante: Informa็ao digitada deve ser")
			aAdd (aHlpP, "diferente campo Area Atua็ใo(BBF_CODATU)")
			
			PutHelp ("PBBF_CDATU2", aHlpP, aHlpE, aHlpI, .T.)   	//X3_HELP
			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BBF_POSGRA"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BBF_POSGRA"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BBF_POSGRA"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BBF_POSGRA										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BBF",;  			// Arquivo
			cOrdem,;            	// Ordem
			"BBF_POSGRA",;       // Campo
			"C",;                // Tipo
			1,;                 // Tamanho
			0,;                  // Decimal
			"Pos-Graduac",;		// Titulo
			"",;         		// Titulo SPA
			"",;           		// Titulo ENG
			"Indicador Pos-Graduacao",;			// Descricao
			"",;         	// Descricao SPA
			"",;         	// Descricao ENG
			"@!",;		    	// Picture
			"",;                 // Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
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
			"0=Nao;1=Sim",; 		// CBox
			"",;                 // CBox SPA
			"",;                 // CBox ENG
			"",;                 // PictVar
			'',;					// When
			"",;                 // IniBrw
			"",;                 // SXG
			"1",;                // Folder
			''				, ; //X3_PYME
   			'      '})	//X3_HELP
			
			aHlpP := {}
			aAdd (aHlpP, "Selecione “0” NรO ou “1” SIM para")
			aAdd (aHlpP, "informar se possui indicador de ")
			aAdd (aHlpP, "p๓s-gradua็ใo com no mํnimo 360h e/ou")
			aAdd (aHlpP, "resid๊ncia em sa๚de reconhecidos pelo")
			aAdd (aHlpP, " MEC. ")
			aAdd (aHlpP, "Obs.: Somente para Tipo de Prestador ")
			aAdd (aHlpP, "(1) M้dico ou (5) Pessoa Fํsica")
			
			PutHelp ("PBBF_POSGRA", aHlpP, aHlpE, aHlpI, .T.)   	//X3_HELP

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BBF_GRADU"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BBF_GRADU"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BBF_GRADU"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BBF_GRADU											บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BBF",;  			// Arquivo
			cOrdem,;            	// Ordem
			"BBF_GRADU",;       // Campo
			"C",;                // Tipo
			1,;                 // Tamanho
			0,;                  // Decimal
			"Tp Graduacao",;		// Titulo
			"",;         		// Titulo SPA
			"",;           		// Titulo ENG
			"Tipo de Graduacao",;	// Descricao
			"",;       		  	// Descricao SPA
			"",;        		 	// Descricao ENG
			"@!",;		    	// Picture
			"",;                 // Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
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
			"1=Mestrado;2=Doutorado;3=Livre Docencia;4=Nao se Aplica",; 				// CBox
			"",;                 // CBox SPA
			"",;                 // CBox ENG
			"",;                 // PictVar
			'',;					// When
			"",;                 // IniBrw
			"",;                 // SXG
			"",;                // Folder
			''})				//X3_PYME
			
			aHlpP := {}
			aAdd (aHlpP, "Selecione '1' Mestrado, '2' Doutorado,")
			aAdd (aHlpP, "'3'Livre Doc๊ncia, '4' Nใo se Aplica")
			aAdd (aHlpP, "Obs.: Somente para Tipo de Prestador")
			aAdd (aHlpP, "(1) M้dico ou (5) Pessoa Fํsica         ")
			
			PutHelp ("PBBF_GRADU", aHlpP, aHlpE, aHlpI, .T.)   	//X3_HELP

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BBF_PPRCER"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BBF_PPRCER"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BBF_PPRCER"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BBF_PPRCER										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BBF",;  			// Arquivo
			cOrdem,;            	// Ordem
			"BBF_PPRCER",;       // Campo
			"C",;                // Tipo
			1,;                 // Tamanho
			0,;                  // Decimal
			"Certificacao",;		// Titulo
			"",;         		// Titulo SPA
			"",;           		// Titulo ENG
			"Part ProgramaCertificacao",;	// Descricao
			"",;       		  	// Descricao SPA
			"",;        		 	// Descricao ENG
			"@!",;		    	// Picture
			"",;                 // Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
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
			"0=Nao;1=Sim",; 				// CBox
			"",;                 // CBox SPA
			"",;                 // CBox ENG
			"",;                 // PictVar
			'',;					// When
			"",;                 // IniBrw
			"",;                 // SXG
			"1",;                // Folder
			''})				//X3_PYME
			
			aHlpP := {}
			aAdd (aHlpP, "Selecione “0” NรO ou “1” SIM para ")
			aAdd (aHlpP, "informar se teve Participa็ใo do 	  ")
			aAdd (aHlpP, "profissional de sa๚de nํvel superior em  ")
			aAdd (aHlpP, "programa de certifica็ใo de atualiza็ใo da")
			aAdd (aHlpP, "categoria. Obs.: Somente para Tipo")
			aAdd (aHlpP, "Prestador(1) M้dico ou (5) Pessoa Fํsica")
			
			PutHelp ("PBBF_PPRCER", aHlpP, aHlpE, aHlpI, .T.)   	//X3_HELP       
			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BBF_GUIESP"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BBF_GUIESP"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BBF_GUIESP"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BBF_GUIESP										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{	"BBF",;							// Arquivo
			cOrdem,;							// Ordem
			"BBF_GUIESP",;						// Campo
			"C",;								// Tipo
			1,;								// Tamanho
			0,;								// Decimal
			"Guia Espec.",;		     			// Titulo
			"",;        						// Titulo SPA
			"",;        						// Titulo ENG
			"Guia M้d. Especialidade   ",; 		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture
			"",;       			    			// Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;                 				// Check
			"",;								// Trigger
			"S",;                				// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"0=Nao;1=Sim",;						// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder
			"S"})                               // PYME
			
			aHelp := {}
			
			Aadd(aHelp,'Selecione "0" NAO ou "1" SIM para')
			Aadd(aHelp,'informar se esta Especialidade ้ ')
			Aadd(aHelp,'indicada na Guia')
			
			PutHelp ("PBBF_GUIESP", aHlpP, aHlpE, aHlpI, .T.)   	//X3_HELP

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BBF_GUIATU"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BBF_GUIATU"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BBF_GUIATU"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BBF_GUIATU										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ


aAdd(aSX3,{	"BBF",;							// Arquivo
			cOrdem,;							// Ordem
			"BBF_GUIATU",;						// Campo
			"C",;								// Tipo
			1,;								// Tamanho
			0,;								// Decimal
			"Guia Atuc.",;		     			// Titulo
			"",;        						// Titulo SPA
			"",;        						// Titulo ENG
			"Guia แ	rea de Atua็ใo   ",; 		// Descricao
			"",;        						// Descricao SPA
			"",;	        					// Descricao ENG
			"@!",;        						// Picture
			"",;                    			// Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"0=Nao;1=Sim",;						// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder
			"S"})                               // PYME
			
			aHelp := {}
			
			Aadd(aHelp,'Selecione "0" NAO ou "1" SIM para')
			Aadd(aHelp,'informar se แrea de Atua็ใo ้ ')
			Aadd(aHelp,'indicada na Guia.')
			
			PutHelp ("PBBF_GUIATU", aHlpP, aHlpE, aHlpI, .T.)   	//X3_HELP		
			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BBF_NRESP"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BBF_NRESP"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BBF_NRESP"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo "BBF_NRESP"										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
AADD(aSX3,{	'BBF',;												  		// Arquivo
			cOrdem,;									  				// Ordem
			'BBF_NRESP',;								  				// Campo
			'C',;										  				// Tipo
			10,;										  				// Tamanho
			0,;							  				  				// Decimal
			'Nr Reg Espec',;	     							  		// Titulo
			'Nr Reg Espec',;      									  	// Titulo SPA
			'Nr Reg Espec',;       									  	// Titulo ENG
			'Nr Reg. Qua. de Especialista',;			 				// Descricao
			'Nr Reg. Qua. de Especialista',;							// Descricao SPA
			'Nr Reg. Qua. de Especialista',;							// Descricao ENG
			'@!',;        								  		  		// Picture
			'M->BBF_NRESP <> M->BBF_NRESP2 .OR. VAZIO() ',;				// Valid
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
				''														, ; //X3_RELACAO
				''														, ; //X3_F3
				1														, ; //X3_NIVEL
				Chr(254) + Chr(192)										, ; //X3_RESERV
			'',;									  				  	// Check
			'',;									  				  	// Trigger
			'',;							  		  				  	// Propri
			'S',;									  				  	// Browse
			'A',;									  				  	// Visual
			'R',;							  		  				  	// Context
			'',;							  		  					// Obrigat
			'',;							  		  				  	// VldUser
			'',;							  		  			 		// CBox
			'',;									  			 		// CBox SPA
			'',;						  			  			 		// CBox ENG
			'',;									 				  	// PictVar
			'',;														// When
			'',;									  				  	// IniBrw
			'',;							  		  				  	// SXG
			'',;				   		  		  				  	  	// Folder
			'S'})                     		  				 			// PYME
			// HELP
			
			aHlpP := {}
			aAdd (aHlpP, "N๚mero do Registro de")
			aAdd (aHlpP, "Qualifica็ใo de Especialista.")
			PutHelp ("PBBF_NRESP", aHlpP, aHlpE, aHlpI, .T.)   	//X3_HELP	  
			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BBF_GERPTU"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BBF_GERPTU"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BBF_GERPTU"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo "BBF_GERPTU"										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ

//cOrdem := Soma1(SX3->X3_ORDEM)
aAdd(aSX3,{	"BBF",;						   		// Arquivo
			cOrdem,;	   						// Ordem
			"BBF_GERPTU",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Gera PTU ?",;				  		// Titulo
			"Gera PTU ?",;		   		   		// Titulo SPA
			"Gera PTU ?",;						// Titulo ENG
			"Indica espec. PTU A400   ",;    	// Descricao
			"Indica espec. PTU A400   ",;		// Descricao SPA
			"Indica espec. PTU A400   ",;		// Descricao ENG
			"@!",;								// Picture
			"",;					  			// Valid   
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;	  							// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=Sim;2=Nao",;						// CBox
			"1=Sim;2=Nao",;						// CBox SPA
			"1=Sim;2=Nao",;						// CBox ENG
			"",;				    			// PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"S"})								// PYME        
                                  
			aHlpP := {}
			aAdd (aHlpP, "Indica se essa especialidade serแ")
			aAdd (aHlpP, "enviada para o arquivo de exporta็ใo")
			aAdd (aHlpP, "PTUA400.")
			PutHelp ("PBBF_GERPTU", aHlpP, aHlpE, aHlpI, .T.)   	//X3_HELP       
			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	BAU																		บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ			

DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("BAU"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAU"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_NLTCLI"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BAU_NLTCLI"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BAU_NLTCLI"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BAU_NLTCLI										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BAU",;  			// Arquivo
			cOrdem,;            	// Ordem
			"BAU_NLTCLI",;       // Campo
			"N",;                // Tipo
			6,;                 // Tamanho
			0,;                  // Decimal
			"Tt Leito Cli",;		// Titulo
			"",;         		// Titulo SPA
			"",;           		// Titulo ENG
			"Nr leitos totais clinicos",;	// Descricao
			"",;       		  	// Descricao SPA
			"",;        		 	// Descricao ENG
			"@E 999999",;		    	// Picture
			"",;                 // Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;                 // Check
			"",;                 // Trigger
			"S",;                // Propri
			"S",;                // Browse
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
			"3",;                // Folder
			''})			    //X3_PYME
			
			aHlpP := {}
			aAdd (aHlpP, "N๚mero de leitos totais clํnicos")
			aAdd (aHlpP, "Obs: Exceto UTI")
			
			PutHelp ("PBAU_NLTCLI", aHlpP, aHlpE, aHlpI, .T.)   	//X3_HELP

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_NLTCIR"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BAU_NLTCIR"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BAU_NLTCIR"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BAU_NLTCLI											บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BAU",;  			// Arquivo
			cOrdem,;            	// Ordem
			"BAU_NLTCIR",;       // Campo
			"N",;                // Tipo
			6,;                 // Tamanho
			0,;                  // Decimal
			"Tt leito Cir",;		// Titulo
			"",;         		// Titulo SPA
			"",;           		// Titulo ENG
			"Nr total leitos cirurgico",;	// Descricao
			"",;       		  	// Descricao SPA
			"",;        		 	// Descricao ENG
			"@E 999999",;		    	// Picture
			"",;                 // Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;                 // Check
			"",;                 // Trigger
			"S",;                // Propri
			"S",;                // Browse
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
			"3",;                // Folder
			''})				//X3_PYME
			
			aHlpP := {}
			aAdd (aHlpP, "N๚mero de leitos totais cir๚rgicos")
			aAdd (aHlpP, "Obs: Exceto UTI")
			
			PutHelp ("PBAU_NLTCIR", aHlpP, aHlpE, aHlpI, .T.)   	//X3_HELP

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_NLTOBS"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BAU_NLTOBS"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BAU_NLTOBS"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BAU_NLTOBS										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BAU",;  			// Arquivo
			cOrdem,;            	// Ordem
			"BAU_NLTOBS",;       // Campo
			"N",;                // Tipo
			6,;                 // Tamanho
			0,;                  // Decimal
			"Tt leito Obs",;		// Titulo
			"",;         		// Titulo SPA
			"",;           		// Titulo ENG
			"Nr tot leitos obstetricos",;	// Descricao
			"",;       		  	// Descricao SPA
			"",;        		 	// Descricao ENG
			"@E 999999",;		    	// Picture
			"",;                 // Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;                 // Check
			"",;                 // Trigger
			"S",;                // Propri
			"S",;                // Browse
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
			"3",;                // Folder
			''})			    //X3_PYME
			
			aHlpP := {}
			aAdd (aHlpP, "N๚mero de leitos totais Obst้tricos")
			aAdd (aHlpP, "Obs: Exceto UTI")
			
			PutHelp ("PBAU_NLTOBS", aHlpP, aHlpE, aHlpI, .T.)   	//X3_HELP

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_NLTPED"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BAU_NLTPED"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BAU_NLTPED"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BAU_NLTPED										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BAU",;  			// Arquivo
			cOrdem,;            	// Ordem
			"BAU_NLTPED",;       // Campo
			"N",;                // Tipo
			6,;                 // Tamanho
			0,;                  // Decimal
			"Tt leito Ped",;		// Titulo
			"",;         		// Titulo SPA
			"",;           		// Titulo ENG
			"Nr tot leitos Pediatricos",;	// Descricao
			"",;       		  	// Descricao SPA
			"",;        		 	// Descricao ENG
			"@E 999999",;		    	// Picture
			"",;                 // Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;                 // Check
			"",;                 // Trigger
			"S",;                // Propri
			"S",;                // Browse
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
			"3",;                // Folder
			''})			    //X3_PYME
			
			aHlpP := {}
			aAdd (aHlpP, "N๚mero de leitos totais Pediแtricos")
			aAdd (aHlpP, "Obs: Exceto UTI")
			
			PutHelp ("PBAU_NLTPED", aHlpP, aHlpE, aHlpI, .T.)   	//X3_HELP


//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_NLTPSI"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BAU_NLTPSI"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BAU_NLTPSI"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BAU_NLTPSI										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BAU",;  			// Arquivo
			cOrdem,;            	// Ordem
			"BAU_NLTPSI",;       // Campo
			"N",;                // Tipo
			6,;                 // Tamanho
			0,;                  // Decimal
			"Tt leito Psi",;		// Titulo
			"",;         		// Titulo SPA
			"",;           		// Titulo ENG
			"Nr Tot leito Psiquiatrico",;	// Descricao
			"",;       		  	// Descricao SPA
			"",;        		 	// Descricao ENG
			"@E 999999",;		    	// Picture
			"",;                 // Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;                 // Check
			"",;                 // Trigger
			"S",;                // Propri
			"S",;                // Browse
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
			"3",;                // Folder
			''})		        //X3_PYME
			
			aHlpP := {}
			aAdd (aHlpP, "N๚mero de leitos totais Psiquiแtricos")
			aAdd (aHlpP, "Obs: Exceto UTI")
			PutHelp ("PBAU_NLTPSI", aHlpP, aHlpE, aHlpI, .T.)   	//X3_HELP
			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_PRTACD"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BAU_PRTACD"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BAU_PRTACD"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo "BAU_PRTACD"										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{	"BAU",;							// Arquivo
			cOrdem,;	   						// Ordem
			"BAU_PRTACD",;						// Campo
			"C",;								// Tipo
			1,;								// Tamanho
			0,;								// Decimal
			"Prest.Acred.",;					// Titulo
			"Prest.Acred.",;		   			// Titulo SPA
			"Prest.Acred.",;					// Titulo ENG
			"Prestador Acreditado",;    	// Descricao
			"Prestador Acreditado",;	 	// Descricao SPA
			"Prestador Acreditado",;		// Descricao ENG
			"@!",;								// Picture
			"Pertence('SN')",;					// Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"N=Nao;S=Sim",;					// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder
			"S",;						   		// PYME
			{"Prestador Acreditado?"}})		// HELP
			


//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_INSACR"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BAU_INSACR"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BAU_INSACR"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BAU_NLTPSI										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{	"BAU",;							// Arquivo
			cOrdem,;	   						// Ordem
			"BAU_INSACR",;						// Campo
			"C",;								// Tipo
			5,;								// Tamanho
			0,;								// Decimal
			"Ins.Acredit.",;					// Titulo
			"Ins.Acredit.",;		   			// Titulo SPA
			"Ins.Acredit.",;					// Titulo ENG
			"Instituicao Acreditadora",;    	// Descricao
			"Instituicao Acreditadora",;	 	// Descricao SPA
			"Instituicao Acreditadora",;		// Descricao ENG
			"@!",;								// Picture
			"ExistCPO('SX5','ZJ'+M->BAU_INSACR)",;				             	// Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"M->BAU_PRTACD='S'",;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder
			"S",;							// PYME
			{"Instituicao Acreditadora"}})		// HELP


//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_NIVACR"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BAU_NIVACR"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BAU_NIVACR"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo "BAU_NIVACR"										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{	"BAU",;							// Arquivo
			cOrdem,;	   						// Ordem
			"BAU_NIVACR",;						// Campo
			"C",;								// Tipo
			1,;								// Tamanho
			0,;								// Decimal
			"Nivel Acred.",;					// Titulo
			"Nivel Acred.",;		   			// Titulo SPA
			"Nivel Acred.",;					// Titulo ENG
			"Nํvel de Acredita็ใo",; 	   	// Descricao
			"Nํvel de Acredita็ใo",;	 	// Descricao SPA
			"Nํvel de Acredita็ใo",;		// Descricao ENG
			"@!",;								// Picture
			"Pertence('123')",;		             	// Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"1=Acreditado;2=Acreditado Pleno;3=Acreditado com Excel๊ncia",;					// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"M->BAU_PRTACD='S'"	,;				// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder
			"S",;							// PYME
			{"Nivel de Acredita็ใo"}})		// HELP



//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_PQUANS"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BAU_PQUANS"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BAU_PQUANS"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BAU_NLTPSI										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
AADD(aSX3,{	'BAU',;													// Arquivo
			cOrdem,;									  			// Ordem
			'BAU_PQUANS',;							  				// Campo
			'C',;									  				// Tipo
			1,;										  				// Tamanho
			0,;						  				  				// Decimal
			'Participa็ใo',;	   							  		// Titulo
			'Participa็ใo',;    								  	// Titulo SPA
			'Participa็ใo',;    								  	// Titulo ENG
			'Part Sis. Qua. Saude Suplementar',;	// Descricao
			'Part Sis. Qua. Saude Suplementar',;  // Descricao SPA
			'Part Sis. Qua. Saude Suplementar',;	// Descricao ENG
			'@!',;        					  		  				// Picture
			'',;	  												// Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			'',;						  				  				// Check
			'',;						  				  				// Trigger
			'',;				  		  				  				// Propri
			'S',;						  				  				// Browse
			'A',;						  				  				// Visual
			'R',;				  		  				  				// Context
			'',;				  		  								// Obrigat
			'',;				  		  				  				// VldUser
			'S=SIM;N=NAO',;						  		  				// CBox
			'S=SIM;N=NAO',;								  				// CBox SPA
			'S=SIM;N=NAO',;					  			  				// CBox ENG
			'',;						 				  				// PictVar
			'',;													  	// When       **BAU->BAU_COPCRE == "2"**
			'',;						  				  				// IniBrw
			'',;						  				  	  			// SXG
			'',;				   		  				  	  	  		// Folder
			'S'})		        										//X3_PYME
			
			aHlpP := {}
			aAdd (aHlpP, "Participa็ใo no Sistema de")
			aAdd (aHlpP, "Qualidade dos Prestadores de")
			aAdd (aHlpP, "Servi็o na Sa๚de Suplementar.")
			
			PutHelp ("PBAU_PQUANS", aHlpP, aHlpE, aHlpI, .T.)     		//X3_HELP
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_NRLDIA"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BAU_NRLDIA"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BAU_NRLDIA"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo 'BAU_NRLDIA'										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
AADD(aSX3,{	'BAU',;													// Arquivo
			cOrdem,;							  			  		// Ordem
			'BAU_NRLDIA',;							  				// Campo
			'C',;									  				// Tipo
			6,;										  				// Tamanho
			0,;						  				  				// Decimal
			'Nr Leito Dia',;     							  		// Titulo
			'Nr Leito Dia',;   									  	// Titulo SPA
			'Nr Leito Dia',;   									  	// Titulo ENG
			'Nr de leitos de Hospital Dia',;  						// Descricao
			'Nr de leitos de Hospital Dia',;  						// Descricao SPA
			'Nr de leitos de Hospital Dia',; 						// Descricao ENG
			'@!',;        					  		  				// Picture
			'',;	  												// Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			'',;						  				  				// Check
			'',;						  				  				// Trigger
			'',;						  				  				// Propri
			'S',;						  				  				// Browse
			'A',;						  				  				// Visual
			'R',;						  				  				// Context
			'',;						  								// Obrigat
			'',;						  				  				// VldUser
			'',;						  			 					// CBox
			'',;						  			 					// CBox SPA
			'',;						  			 					// CBox ENG
			'',;										  				// PictVar
			'',;													  	// When       **BAU->BAU_COPCRE == "2"**
			'',;						  				  				// IniBrw
			'',;						  				  	  			// SXG
			'3',;				   		  				  	  	  		// Folder - ATENDIMENTO
			'S'})                     	  				 				// PYME
			// HELP
			
			aHlpP := {}
			aAdd (aHlpP, "N๚mero de leitos de Hospital")
			aAdd (aHlpP, "Dia.")
			PutHelp ("PBAU_NRLDIA", aHlpP, aHlpE, aHlpI, .T.)   	//X3_HELP 			 	 	  		

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_NTVISA"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BAU_NTVISA"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BAU_NTVISA"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo "BAU_NTVISA"										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{	"BAU",;						  							// Arquivo
			cOrdem,;	  											// Ordem
			"BAU_NTVISA",;		  									// Campo
			"C",;			  										// Tipo
			1,;				  										// Tamanho
			0,;														// Decimal
			"Par.Notivisa",;		  								// Titulo
			"Par.Notivisa",;   										// Titulo SPA
			"Par.Notivisa",;	  									// Titulo ENG
			"Par.Notivisa",;										// Descricao
			"Par.Notivisa",;										// Descricao SPA
			"Par.Notivisa",;										// Descricao ENG
			"@!",;				  									// Picture
			"Pertence('NS')",;												// Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;														// Check
			"",;														// Trigger
			"",;														// Propri
			"N",;														// Browse
			"A",;				  										// Visual
			"R",;				  										// Context
			"",;														// Obrigat
			"",;														// VldUser
			"N=Nao;S=Sim",;												// CBox
			"",;				  										// CBox SPA
			"",;				  										// CBox ENG
			"",;					   									// PictVar
			"",;				  										// When
			"",;														// IniBrw
			"",;				  										// SXG
			"1",;														// Folder
			"S",;														// PYME
			{"Participa็ใo Notivisa "}})								// HELP			
                                                                                       
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	BB8																		บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ			

DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("BB8"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BB8"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BB8_NR_LAT"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BB8_NR_LAT"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BB8_NR_LAT"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BB8_NR_LAT										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BB8",;  			// Arquivo
			cOrdem,;            	// Ordem
			"BB8_NR_LAT",;       // Campo
			"C",;                // Tipo
			20,;                 // Tamanho
			0,;                  // Decimal
			"Nr Latitude",;		// Titulo
			"",;         		// Titulo SPA
			"",;           		// Titulo ENG
			"Informacao de Latitude",;	// Descricao
			"",;       		  	// Descricao SPA
			"",;        		 	// Descricao ENG
			"@!",;		    	// Picture
			"",;                 // Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;                 // Check
			"",;                 // Trigger
			"S",;                // Propri
			"S",;                // Browse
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
			"",;                // Folder
			''				, ; //X3_PYME
			'Informa็ใo de Latitude'})	//X3_HELP

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BB8_NR_LON"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BB8_NR_LON"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BB8_NR_LON"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BB8_NR_LAT										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
aAdd(aSX3,{ "BB8",;  			// Arquivo
			cOrdem,;            	// Ordem
			"BB8_NR_LON",;       // Campo
			"C",;                // Tipo
			20,;                 // Tamanho
			0,;                  // Decimal
			"Nr Longitude",;		// Titulo
			"",;         		// Titulo SPA
			"",;           		// Titulo ENG
			"Informacao de Longitude",;	// Descricao
			"",;       		  	// Descricao SPA
			"",;        		 	// Descricao ENG
			"@!",;		    	// Picture
			"",;                 // Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;                 // Check
			"",;                 // Trigger
			"S",;                // Propri
			"S",;                // Browse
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
			"",;                // Folder
			''				, ; //X3_PYME
			'Informa็ใo de Longitude'})	//X3_HELP


//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BB8_CPFCGC"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BB8_CPFCGC"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BB8_CPFCGC"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo "BB8_CPFCGC"										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ

aAdd(aSX3,{	"BB8",;						     	// Arquivo
			cOrdem,;	   						// Ordem
			"BB8_CPFCGC",;						// Campo
			"C",;								// Tipo
			 14,;								// Tamanho
			 0,;								// Decimal
			"CNPJ Filial ",;					// Titulo
			"CNPJ Filial ",;		   			// Titulo SPA
			"CNPJ Filial ",;					// Titulo ENG
			"CNPJ Filial              ",;    	// Descricao
			"CNPJ Filial              ",;	 	// Descricao SPA
			"CNPJ Filial              ",;		// Descricao ENG
			"@!",;								// Picture
			"",;					  			// Valid
	 		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;								// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"Plsa360Pic()",;				    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S",;						 		// PYME        
			{"CNPJ Filial"}})			 		// HELP        
			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	BI3																		บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ			

DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("BI3"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BI3"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf
			
			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BI3_SITANS"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BI3_SITANS"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BI3_SITANS"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo "BI3_SITANS"										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
AADD(aSX3,{	'BI3',;						  	  								// Arquivo
			cOrdem,;					  		  							// Ordem
			'BI3_SITANS',;		  											// Campo
			'C',;					  			  							// Tipo
			1,;						  			  							// Tamanho
			0,;						  										// Decimal
			'Sit. ANS',;					  	  							// Titulo
			'Sit. ANS',;    												// Titulo SPA
			'Sit. ANS',;        											// Titulo ENG
			'Situa็ใo Junto a ANS',;										// Descricao
			'Situa็ใo Junto a ANS',;										// Descricao SPA
			'Situa็ใo Junto a ANS',;										// Descricao ENG
			'@!',;        													// Picture
			'',;	  														// Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			'',;									  				  		// Check
			'',;									  				  		// Trigger
			'',;							  		  				  		// Propri
			'S',;									  				  		// Browse
			'A',;									  				  		// Visual
			'R',;							  		  				  		// Context
			'',;							  		  						// Obrigat
			'',;							  		  				  		// VldUser
			'1=Ativos;2=Ativos com Comercializa็ใo Suspensa;3=Cancelados',;			// CBox
			'1=Ativos;2=Ativos com Comercializa็ใo Suspensa;3=Cancelados',;			// CBox SPA
			'1=Ativos;2=Ativos com Comercializa็ใo Suspensa;3=Cancelados',;			// CBox ENG
			'',;									 				  		// PictVar
			'',;															// When
			'',;									  				  		// IniBrw
			'',;							  		  				  		// SXG
			'5',;				   		  		  				  	  		// Folder
			'S',;                     		  				 				// PYME
			{"Situa็ใo Junto a ANS."}})							  	 		// HELP


//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BI3_CLAPLS"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BI3_CLAPLS"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BI3_CLAPLS"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo "BI3_CLAPLS"										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ

AADD(aSX3,{	'BI3',;								  	  							// Arquivo
			cOrdem,;							  								// Ordem
			'BI3_CLAPLS',;														// Campo
			'C',;																// Tipo
			1,;																	// Tamanho
			0,;									  								// Decimal
			'Clas. Planos',;						     		 	  			// Titulo
			'Clas. Planos',;      			  						  			// Titulo SPA
			'Clas. Planos',;        								  			// Titulo ENG
			'Classifica็ใo dos Planos',;										// Descricao
			'Classifica็ใo dos Planos',;										// Descricao SPA
			'Classifica็ใo dos Planos',;										// Descricao ENG
			'@!',;        								  		  				// Picture
			'',;	  															// Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			'',;									  				  			// Check
			'',;									  				  			// Trigger
			'',;							  		  				  			// Propri
			'S',;									  				  			// Browse
			'A',;									  				  			// Visual
			'R',;							  		  				  			// Context
			'',;							  		  							// Obrigat
			'',;							  		  				  			// VldUser
			'1=Individual;2=Coletivo Empresarial;3=Coletivo por Adesใo',; 		// CBox
			'1=Individual;2=Coletivo Empresarial;3=Coletivo por Adesใo',; 		// CBox SPA
			'1=Individual;2=Coletivo Empresarial;3=Coletivo por Adesใo',;		// CBox ENG
			'',;									 				  			// PictVar
			'',;																// When
			'',;									  				  			// IniBrw
			'',;							  		  				  	  		// SXG
			'1',;				   		  		  				  	  	  		// Folder
			'S',;                     		  				 			 		// PYME
			{"Classifica็ใo do Plano de Sa๚de"}})								// HELP

			
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BI3_REDEDI"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BI3_REDEDI"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BI3_REDEDI"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BI3_REDEDI										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ


aAdd(aSX3,{	"BI3",;		  					// Arquivo
			cOrdem,;   						// Ordem
			"BI3_REDEDI",;					// Campo
			"C",;							// Tipo
			13,;							// Tamanho
			0,;								// Decimal
			"Rd. At. EDI",;					// Titulo
			"Rd. At. EDI",;		   			// Titulo SPA
			"Rd. At. EDI",;					// Titulo ENG
			"Rede de Atendimento EDI",;	   	// Descricao
			"Rede de Atendimento EDI",; 	// Descricao SPA
			"Rede de Atendimento EDI",;		// Descricao ENG
			"@!",;							// Picture
			'',;							// Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			"",;							// Check
			"",;							// Trigger
			"",;							// Propri
			"S",;							// Browse
			"A",;							// Visual
			"R",;							// Context
			"",;							// Obrigat
			"",;							// VldUser
			"",;							// CBox
			"",;							// CBox SPA
			"",;							// CBox ENG
			"",;						    // PictVar
			"",;							// When
			"",;							// IniBrw
			"",;							// SXG
			"1",;			   				// Folder
			"N",;							// PYME
			"",;							// X3_CONDSQL
			"N",;							// X3_IDXSRV
			"N",;							// X3_ORTOGRA
			"",;							// X3_IDXFLD
			""})							// X3_TELA              
                                                               

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BI3_GUIMED"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BI3_GUIMED"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BI3_GUIMED"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BI3_GUIMED										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
    
   aAdd(aSX3,{	"BI3",;							// Arquivo
			cOrdem,;	   						// Ordem
			"BI3_GUIMED",;						// Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Guia Medico",;					// Titulo
			"Guia Medico",;		   			// Titulo SPA
			"Guia Medico",;					// Titulo ENG
			"Guia Medico",;    	// Descricao
			"Guia Medico",;	 	// Descricao SPA
			"Guia Medico",;		// Descricao ENG
			"@!",;								// Picture
			"Pertence('01')",;					// Valid
			"€€€€€€€€€€€€€€ ",;					// Usado
			'"1"',;  				           // Relacao
			"",;								// F3
			1,;						  			// Nivel
	   		"þA",;	     		   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"0=Nao;1=Sim",;		 				// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S",;								// PYME        
			{"Guia Medico "}})				// HELP 
        
     
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BI3_REDREF"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BI3_REDREF"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BI3_REDREF"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo BI3_REDREF										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
    
    aAdd(aSX3,{	"BI3",;							// Arquivo
			cOrdem,;	   						// Ordem
			"BI3_REDREF",;						// Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Red.Referen.",;					// Titulo
			"Red.Referen.",;		   			// Titulo SPA
			"Red.Referen.",;					// Titulo ENG
			"Rede Referencia",;    	// Descricao
			"Rede Referencia",;	 	// Descricao SPA
			"Rede Referencia",;		// Descricao ENG
			"@!",;								// Picture
			"",;					// Valid
			"€€€€€€€€€€€€€€ ",;					// Usado
			'"1"',;  				           // Relacao
			"",;								// F3
			1,;						  			// Nivel
	   		"þA",;	     		   				// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;		 				// CBox
			"",;								// CBox SPA
			"",;								// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"1",;				   				// Folder			
			"S",;								// PYME        
			{"Rede Referencia"}})				// HELP 

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	BI6																		บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ			

DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("BI6"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BI6"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"
EndIf
			
                                                                     
//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Verifica se sera criado ou atualizado.									บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BI6_SEGPTU"))
	cOrdem := Soma1(cOrdem,2)
	cTexto += 'Foi incluํdo o campo "BI6_SEGPTU"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
	cTexto += 'Foi alterado o campo "BI6_SEGPTU"' + CHR(13) + CHR(10)
EndIf

//ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป
//บ	Configuracao do Campo "BI6_SEGPTU"										บ
//ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ

AADD(aSX3,{	'BI6',;								  	  							// Arquivo
			cOrdem,;					  		  								// Ordem
			'BI6_SEGPTU',;				  										// Campo
			'C',;																// Tipo
			3,;																	// Tamanho
			0,;									  								// Decimal
			'Seg. Produto',;									  	  			// Titulo
			'Seg. Produto',;      			  						  			// Titulo SPA
			'Seg. Produto',;        								  			// Titulo ENG
			'Segmenta็ใo do Produto',;					  						// Descricao
			'Segmenta็ใo do Produto',;					  						// Descricao SPA
			'Segmenta็ใo do Produto',;											// Descricao ENG
			'@!',;        								  		  				// Picture
			'',;						  										// Valid
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(254) + Chr(192)										, ; //X3_RESERV
			'',;									  							// Check
			'',;									  							// Trigger
			'',;							  		  							// Propri
			'S',;									  							// Browse
			'A',;									  							// Visual
			'R',;							  		  							// Context
			'',;							  		  							// Obrigat
			'',;							  		  							// VldUser
			'',; 			  													// CBox
			'',; 																// CBox SPA
			'',;			  													// CBox ENG
			'',;									  							// PictVar
			'',;									  							// When
			'',;									  							// IniBrw
			'',;							  		  							// SXG
			'1',;				   		  		  	  							// Folder
			'S',;                     		  		 							// PYME
			{"Segmenta็ใo do Produto(Tabela V - PTU)"}})						// HELP                                                           

                                                        			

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
