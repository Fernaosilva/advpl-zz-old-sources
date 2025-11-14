#include "PROTHEUS.CH"   
#INCLUDE "UPDGHPAD.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS02  ³ Autor ³ Microsiga             ³ Data ³ 05/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Alteracoes referentes a PL_09 Atendimento- CAMED            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLS02()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}   
Local aRecnoSM0   := {}  
Local lOpen       := .F.  
Private nModulo   := 33 // modulo SIGAHSP
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {} 
Private oMainWnd 
Private cCadastro := STR0001 // "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS02"
Private cFNC      := "000000292082010" 
Private cRef      := "Ajuste Rerefente PL_09 - Atendimento - CAMED"
Set Dele On      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002)  //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0003)//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,STR0004 + cRef)  //"   Referência: "
aadd(aSays," ")
aadd(aSays, STR0005)   //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "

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
	If  Aviso(STR0006, STR0007, {"Sim","Não"}) == 1
          Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0008,STR0009,.F.)//"Processando", "Aguarde , processando preparação dos arquivos"
    Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
Static Function PLSProc(lEnd,aRecnoSM0,lOpen)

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
		cTexto += STR0025 + aRecnoSM0[nI][2] + CHR(13) + CHR(10) //"Grupo Empresa: "
		
		ProcRegua(8)
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX3()
			
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()		
		cTexto += PLSAtuSX5()		
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()		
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
Local aArea 		:= GetArea()
Local aSX3          := {}
Local aEstrut       := {}
Local i             := 0
Local j             := 0
Local cTexto        := ""
Local cAlias        := ""
Local cReserv      	:= ''
Local nNivel       	:= 0
Local cOrdem		:= "00"

    
aEstrut:= { 	"X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
				"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
				"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
				"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"	, "X3_PYME"}

cFilRes := Chr(128)+Chr(128)
cFilNiv := 1
cFilUsa	:= '€€€€€€€€€€€€€€'
cReserv	:= '‚A'
nNivel  := 1
cObrRes := Chr(129)+Chr(128)
cObrUsa := Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(176)
nObrNiv := 1    

// Criacao de campos na tabela BCT
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BCT"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BCT"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BCT_MOTOBR")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BCT_MOTOBR"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BCT_MOTOBR"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BCT",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BCT_MOTOBR",;       // Campo
               "C",;                // Tipo
               01,;                 // Tamanho
               0,;                  // Decimal
               "Motivo Obr?",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Motivo obrigatório?",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "'0'",;	            // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "0=Não;1=Sim",;		// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME

// Criacao de campos na tabela BDS
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BDS"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BDS"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BDS_CODMOT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BDS_CODMOT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BDS_CODMOT"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BDS",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BDS_CODMOT",;       // Campo
               "C",;                // Tipo
               06,;                 // Tamanho
               0,;                  // Decimal
               "Cod Motivo",;			// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Codigo Motivo",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "BU",;				// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BDS_DESMOT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BDS_DESMOT"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BDS_DESMOT"' + CHR(13) + CHR(10) 
EndIf
   	aAdd(aSX3,{"BDS",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BDS_DESMOT",;       // Campo
               "C",;                // Tipo
               99,;                 // Tamanho
               0,;                  // Decimal
               "Desc. Motivo",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Descrição do Motivo",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;                 // F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "V",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME     

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BDS_OBSMOT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BDS_OBSMOT"' + CHR(13) + CHR(10)  
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BDS_OBSMOT"' + CHR(13) + CHR(10) 
EndIf
   	aAdd(aSX3,{"BDS",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BDS_OBSMOT",;       // Campo
               "C",;                // Tipo
               250,;                // Tamanho
               0,;                  // Decimal
               "Observação",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Observação",;   	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;                 // F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME 


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BDS_PARTIC")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BDS_PARTIC"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BDS_PARTIC"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BDS",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BDS_PARTIC",;       // Campo
               "C",;                // Tipo
               02,;                 // Tamanho
               0,;                  // Decimal
               "Participação",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Participação",;   	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BDS_UNIMED")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BDS_UNIMED"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BDS_UNIMED"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BDS",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BDS_UNIMED",;       // Campo
               "C",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "Unid. Medida",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Unidade de medida",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME


// Criacao de campos na tabela B46
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("B46"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B46"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B46_CODMOT")) 
	cOrdem := Soma1(cOrdem,2)
   cTexto += 'Foi incluído o campo "B46_CODMOT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B46_CODMOT"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B46",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B46_CODMOT",;       // Campo
               "C",;                // Tipo
               06,;                 // Tamanho
               0,;                  // Decimal
               "Cod. Motivo",;			// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Código Motivo",;   	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "BU",;				// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B46_OBSMOT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B46_OBSMOT"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B46_OBSMOT"' + CHR(13) + CHR(10) 
EndIf
   	aAdd(aSX3,{"B46",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B46_OBSMOT",;       // Campo
               "C",;                // Tipo
               250,;                // Tamanho
               0,;                  // Decimal
               "Observação",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Observação",;   	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;                 // F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME 

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B46_PARTIC")) 
	cOrdem := Soma1(cOrdem,2)
   cTexto += 'Foi incluído o campo "B46_PARTIC"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B46_PARTIC"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B46",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B46_PARTIC",;       // Campo
               "C",;                // Tipo
               02,;                 // Tamanho
               0,;                  // Decimal
               "Participação",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Participação",;   	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;				// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B46_UNIMED")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B46_UNIMED"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B46_UNIMED"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B46",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B46_UNIMED",;       // Campo
               "C",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "Unid. Medida",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Unidade de medida",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;				// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME


// Criacao de campos na tabela BEG
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BEG"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BEG"
	cOrdem := SX3->X3_ORDEM                     
Else
	cOrdem := "00"		
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BEG_CODMOT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BEG_CODMOT"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BEG_CODMOT"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BEG",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BEG_CODMOT",;       // Campo
               "C",;                // Tipo
               06,;                 // Tamanho
               0,;                  // Decimal
               "Cod. Motivo",;			// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Codigo Motivo",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "BU",;				// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BEG_OBSMOT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BEG_OBSMOT"' + CHR(13) + CHR(10)  
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BEG_OBSMOT"' + CHR(13) + CHR(10) 
EndIf
   	aAdd(aSX3,{"BEG",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BEG_OBSMOT",;       // Campo
               "C",;                // Tipo
               250,;                // Tamanho
               0,;                  // Decimal
               "Observação",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Observação",;   	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;                 // F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME 

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BEG_PARTIC")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BEG_PARTIC"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BEG_PARTIC"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BEG",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BEG_PARTIC",;       // Campo
               "C",;                // Tipo
               02,;                 // Tamanho
               0,;                  // Decimal
               "Participação",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Participação",;   	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;				// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BEG_UNIMED")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BEG_UNIMED"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BEG_UNIMED"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BEG",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BEG_UNIMED",;       // Campo
               "C",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "Unid. Medida",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Unidade de medida",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;				// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME

// Criacao de campos na tabela BEL
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BEL"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BEL"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"		
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BEL_CODMOT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BEL_CODMOT"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BEL_CODMOT"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BEL",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BEL_CODMOT",;       // Campo
               "C",;                // Tipo
               06,;                 // Tamanho
               0,;                  // Decimal
               "Cod. Motivo",;			// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Codigo Motivo",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "BU",;				// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BEL_OBSMOT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BEL_OBSMOT"' + CHR(13) + CHR(10)    
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BEL_OBSMOT"' + CHR(13) + CHR(10) 
EndIf
   	aAdd(aSX3,{"BEL",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BEL_OBSMOT",;       // Campo
               "C",;                // Tipo
               250,;                // Tamanho
               0,;                  // Decimal
               "Observação",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Observação",;   	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;                 // F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BEL_PARTIC")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BEL_PARTIC"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BEL_PARTIC"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BEL",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BEL_PARTIC",;       // Campo
               "C",;                // Tipo
               02,;                 // Tamanho
               0,;                  // Decimal
               "Participação",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Participação",;   	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;				// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BEL_UNIMED")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BEL_UNIMED"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BEL_UNIMED"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BEL",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BEL_UNIMED",;       // Campo
               "C",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "Unid. Medida",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Unidade de medida",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME

// Criacao de campos na tabela BQZ
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BQZ"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BQZ"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"		
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BQZ_CODMOT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BQZ_CODMOT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BQZ_CODMOT"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BQZ",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BQZ_CODMOT",;       // Campo
               "C",;                // Tipo
               06,;                 // Tamanho
               0,;                  // Decimal
               "Cod Motivo",;			// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Codigo Motivo",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "BU",;				// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BQZ_OBSMOT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BQZ_OBSMOT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BQZ_OBSMOT"' + CHR(13) + CHR(10) 
EndIf
   	aAdd(aSX3,{"BQZ",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BQZ_OBSMOT",;       // Campo
               "C",;                // Tipo
               250,;                // Tamanho
               0,;                  // Decimal
               "Observação",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Observação",;   	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;                 // F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BQZ_PARTIC")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BQZ_PARTIC"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BQZ_PARTIC"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BQZ",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BQZ_PARTIC",;       // Campo
               "C",;                // Tipo
               02,;                 // Tamanho
               0,;                  // Decimal
               "Participação",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Participação",;   	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BQZ_UNIMED")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BQZ_UNIMED"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BQZ_UNIMED"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BQZ",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BQZ_UNIMED",;       // Campo
               "C",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "Unid. Medida",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Unidade de medida",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;               // Picture
               "",;                 // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "S"})                // PYME

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
For i:= 1 To Len(aSX3)
		
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			If Len(aSX3[i]) >= 37 .and. aSX3[i][Len(aSX3[i])] == .T.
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
			If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
			EndIf              
			If aEstrut[j] == "L_DELETED"
			     If Len(aSX3[i]) == j .and. aSX3[i,j] != NIL .and. aSX3[i,j] == .T.
			          DbDelete()
			     Endif
			Endif
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
next i

RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX5  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSAtuSX5()
Local aArea  := GetArea()
Local cTexto := ''
Local aSx5
Local cALias := ''
Local I

aSX5:= {{"  ","BU","001","PADRÃO",".","."}}

DBSelectArea("SX5")
SX5->(dbSetOrder(1))

For i:= 1 to Len(aSx5)
	
	If  !SX5->(dbSeek(aSx5[i,1]+aSx5[i,2]+aSx5[i,3]))
		SX5->(RecLock("SX5",.T.))
		cTexto += "Foi incluída a Tabela Genérica: BU"+cAlias+CHR(13)+CHR(10)
	Else
		SX5->(RecLock("SX5",.F.))      
		cTexto += "Foi alterada a Tabela Genérica: BU"+cAlias+CHR(13)+CHR(10)
	EndIF		
	SX5->X5_TABELA := aSx5[i,2]
	SX5->X5_CHAVE :=  aSx5[i,3]		
	SX5->X5_DESCRI := aSx5[i,4]
	SX5->X5_DESCSPA := aSx5[i,5]
	SX5->X5_DESCENG := aSx5[i,6]
	SX5->(MsUnlock())
	
	If !aSx5[i,2] $ cAlias 
		cAlias += "/"+aSx5[i,2]
	EndIf 
Next

RestArea(aArea)
Return('SX5 : ' + cTexto  + CHR(13) + CHR(10))


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX7  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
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


aEstrut := { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}

DbSelectarea("SX6")
SX6->( DbSetOrder(1) )	

aAdd(aSX6,{ "  ",;								// Filial
			"MV_FTREGI",;				   		// Var
			"C",;								// Tipo
			"Regime de atendimento que não",;	// Desc Portugues
			"",;								// Desc Espanhol
			"",;						   		// Desc Ingles
			"comporta fator multiplicador",;	// Desc1 Portugues
			"",;						   		// Desc1 Espanhol
			"",;						   		// Desc1 Ingles
			"",;						   		// Desc2 Portugues
			"",;						   		// Desc2 Espanhol
			"",;						   		// Desc2 Ingles
			'"3"',;								// Conteudo Portugues
			"",;						   		// Conteudo Espanhol
			"",;						   		// Conteudo Ingles
			"S" })						   		// Proprietario

dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		lSX6 := .T.
		If !(aSX6[i,2]$cAlias)
			cAlias += aSX6[i,2]+"/"
		EndIf

		If !MsSeek(aSX6[i,1]+aSX6[i,2])
			RecLock("SX6",.T.)  
			cTexto += "Incluído o parâmetro MV_FTREGI"+CHR(13)+CHR(10)
		Else
			RecLock("SX6",.F.) 
			cTexto += "Alterado o parâmetro MV_FTREGI"+CHR(13)+CHR(10)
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
static function  UpdEmp(aRecnoSM0,lOpen) 
		
Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := STR0027  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil                                
Local bCode := {||oDlg:End(),Processa({|lEnd| PLSProc(@lEnd,aRecnoSM0,lOpen)},STR0008,STR0009,.F.)} //"Processando","Aguarde, processando preparação dos arquivos"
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
   		Aviso( cTitulo, STR0028, {"Ok"} ) //"Nao existe bancos a consultar"
	   	Return
	Endif

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
   
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	   " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" ;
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
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0029 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
    	     ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
 
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif 

Return