#include "PROTHEUS.CH"   
#INCLUDE "UPDGHPAD.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS45  ³ Autor ³ Microsiga             ³ Data ³ 05/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Alteracoes referentes ao Pagamento			 	           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLS45()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}   
Local aRecnoSM0   := {}  
Local lOpen       := .F.  
Private nModulo   := 33 // modulo SIGAPLS
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {} 
Private oMainWnd 
Private cCadastro := STR0001 // "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS45"
Private cFNC      := "0000000292102010" 
Private cRef      := "Ajuste Rerefente Calendario e Data de Pagamento"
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
		cTexto += PLSAtuSX2() 
				
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX3()
			
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()		
		cTexto += PLSAtuSIX()		
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSXB()
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()		
		cTexto += PLSAtuSX6() 
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()		
		cTexto += PLSAtuSX7()
		
	    IncProc("Atualizando Help...") 
		ProcessMessage()		
		cTexto += FSAtuHlp()
		
		IncProc("Atualizando BLR...") 
		ProcessMessage()		
		cTexto += UPDBLR()    
						
		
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
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza a base de dados (BCM)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Ajustando Tabela BCM...")
		cTexto += AtuBCM2()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chama funcao para correcao da BS0.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Ajustando Tabela BS0...")
		cTexto += CorBS0()		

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B59..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("B59"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B59"
	cOrdem := SX3->X3_ORDEM
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B59_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B59_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B59_FILIAL"' + CHR(13) + CHR(10) 
EndIf    
	aAdd(aSX3,{ "B59",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B59_FILIAL",;       // Campo
               "C",;                // Tipo
               FWSIZEFILIAL(),;		// Tamanho
               0,;                  // Decimal
               "Filial",;			// Titulo
               "Sucursal",;			// Titulo SPA
               "Branch",;           // Titulo ENG
               "Filial do Sistema",;   // Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
              Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
               "",;                 // Relacao
               "",;					// F3
           	    1						, ; //X3_NIVEL
	      Chr(254) + Chr(192)				, ; //X3_RESERV
               " ",;                // Check
               " ",;                // Trigger
               " ",;                // Propri
               "N",;                // Browse
               " ",;                // Visual
               "",;                 // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
           		'',; 				//X3_CBOXSPA
				'',; 				//X3_CBOXENG
   				'',; 				//X3_PICTVAR
				'',;				 //X3_WHEN
				'',; 				//X3_INIBRW
				'033',; 			//X3_GRPSXG
				'',; 				//X3_FOLDER
				'N',; 				//X3_PYME
			'Filial do Sistema'})	//X3_HELP
			

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B59_CODIGO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B59_CODIGO"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B59_CODIGO"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B59",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B59_CODIGO",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               "Codigo",;			// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Codigo",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
             Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
               "",;                 // Relacao
               "",;					// F3
             	    1						, ; //X3_NIVEL
	      Chr(254) + Chr(192)				, ; //X3_RESERV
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
              	'', ; //X3_PYME
				'Codigo'})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B59_CODINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B59_CODINT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B59_CODINT"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B59",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B59_CODINT",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               "Operadora",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Operadora",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'PlsSeek("BA0",1,M->B59_CODINT,"M->B59_DESINT","BA0_NOMINT") .AND. PlsVldInt(M->B59_CODINT)',;                 // Valid
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
               "",;                 // Relacao
               "B89PLS",;			// F3
            	    1						, ; //X3_NIVEL
	      Chr(254) + Chr(192)				, ; //X3_RESERV
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
              	'', ; //X3_PYME
				'Operadora'})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B59_DESINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B59_DESINT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B59_DESINT"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B59",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B59_DESINT",;       // Campo
               "C",;                // Tipo
               60,;					// Tamanho
               0,;                  // Decimal
               "Desc. Oper.",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Descricao Operadora",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
                     	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
               'Iif(INCLUI,"",Posicione("BA0",1,xFilial("BA0")+B59->B59_CODINT,"BA0_NOMINT"))',;                 // Relacao
               "",;		   			// F3
         	    1						, ; //X3_NIVEL
	      Chr(254) + Chr(192)				, ; //X3_RESERV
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
              	'', ; //X3_PYME
				'Descricao Operadora'})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B59_PERFIS")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B59_PERFIS"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B59_PERFIS"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B59",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B59_PERFIS",;       // Campo
               "N",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "Perc. Fis.",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Perc. de Maj. - Pes. Fis.",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@E 999",;			// Picture
               "",;                 // Valid
               	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
               'PlsVldMaj(1)',;		// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                // Folder
              	'', ; //X3_PYME
				'Per. de Maj. - Pessoa Física'})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B59_PERCOO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B59_PERCOO"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B59_PERCOO"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B59",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B59_PERCOO",;       // Campo
               "N",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "Perc.Coop.",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Perc. de Maj. - Cooperat.",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@E 999",;			// Picture
               "",;                 // Valid
          	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
               'PlsVldMaj(2)',;		// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                // Folder
             	'', ; //X3_PYME
				'Per. de Maj. - Cooperativa'})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B59_PERJUR")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B59_PERJUR"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B59_PERJUR"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B59",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B59_PERJUR",;       // Campo
               "N",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "Per.Jur.",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Perc. de Maj. - Pes. Jur.",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@E 999",;			// Picture
               "",;                 // Valid
     	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
               'PlsVldMaj(3)',;		// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                // Folder
             	'', ; //X3_PYME
				'Per. de Maj. - Pessoa Jurídica'})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B59_DTMAJI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B59_DTMAJI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B59_DTMAJI"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B59",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B59_DTMAJI",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Inicial",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data inicial de majoração",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               "",;      			// Valid
     	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                // Folder
               	'', ; //X3_PYME
				'Data inicial de majoração'})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B59_DTMAJF")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B59_DTMAJF"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B59_DTMAJF"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B59",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B59_DTMAJF",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Final",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data final de majoração",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               "M->B59_DTMAJF >= M->B59_DTMAJI .Or. Empty(M->B59_DTMAJF)",;      // Valid
 	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                // Folder
              	'', ; //X3_PYME
				'Data final de majoração'})	//X3_HELP



// Criacao de campos na tabela BEA
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BAF"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAF"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAF_DATPAG")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BAF_DATPAG"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BAF_DATPAG"' + CHR(13) + CHR(10) 
EndIf
  
  aAdd( aSX3, { ;
	'BAF'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'BAF_DATPAG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Pagto.'															, ; //X3_TITULO
	'Data Pagto.'															, ; //X3_TITSPA
	'Data Pagto.'															, ; //X3_TITENG
	'Data Pagto.'															, ; //X3_DESCRIC
	'Data Pagto.'															, ; //X3_DESCSPA
	'Data Pagto.'															, ; //X3_DESCENG
	'@D'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Informe a Data de pagamento'											})	//X3_HELP

// Criacao de campos na tabela BEA
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BEA"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BEA"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BEA_LOTGUI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BEA_LOTGUI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BEA_LOTGUI"' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BEA
//
aAdd( aSX3, { ;
	'BEA'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'BEA_LOTGUI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Lote Guia'																, ; //X3_TITULO
	'Lot form'																, ; //X3_TITSPA
	'form lot'																, ; //X3_TITENG
	'Numero Lote Guia'														, ; //X3_DESCRIC
	'Numero lote form'														, ; //X3_DESCSPA
	'form lot number'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Numero do Lote da Guia'			  									})	//X3_HELP


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BEA_TIPMAJ")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BEA_TIPMAJ"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BEA_TIPMAJ"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "BEA",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BEA_TIPMAJ",;       // Campo
               "C",;                // Tipo
               01,;                 // Tamanho
               0,;                  // Decimal
               "Tipo Maj.",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Tipo majoracao intercambio",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",; 				// Valid
         	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;               	// Obrigat
               "",;                 // VldUser
               "1=Física;2=Jurídica;3=Cooperativa",;// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                // Folder
            	''																		, ; //X3_PYME
	'Tipo majoracao intercambio'			  									})	//X3_HELP


// Criacao de campos na tabela BE1
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BE1"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE1"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BE1_LOTGUI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BE1_LOTGUI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BE1_LOTGUI"' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BE1
//
aAdd( aSX3, { ;
	'BE1'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'BE1_LOTGUI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Lote Guia'																, ; //X3_TITULO
	'Lot form'																, ; //X3_TITSPA
	'form lot'																, ; //X3_TITENG
	'Numero Lote Guia'														, ; //X3_DESCRIC
	'Numero lote form'														, ; //X3_DESCSPA
	'form lot number'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(Inclui,"",BEA->BEA_LOTGUI)'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Numero do Lote da Guia'			  									})	//X3_HELP


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BE1_TIPMAJ")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BE1_TIPMAJ"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BE1_TIPMAJ"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "BE1",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BE1_TIPMAJ",;       // Campo
               "C",;                // Tipo
               01,;                 // Tamanho
               0,;                  // Decimal
               "Tipo Maj.",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Tipo majoracao intercambio",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",; 				// Valid
           	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
               'If(Inclui,"",BEA->BEA_TIPMAJ)',;// Relacao
               "",;					// F3
             	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
               "",;                 // Check
               "",;                 // Trigger
               "",;	                // Propri
               "N",;               // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;               	// Obrigat
               "",;                 // VldUser
               "1=Física;2=Jurídica;3=Cooperativa",;// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "2",;                // Folder
              	''																		, ; //X3_PYME
	'Tipo majoracao intercambio'			  									})	//X3_HELP
	
// Criacao de campos na tabela BD5
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BD5"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD5"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BD5_LOTGUI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BD5_LOTGUI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BD5_LOTGUI"' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BD5
//
aAdd( aSX3, { ;
	'BD5'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'BD5_LOTGUI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Lote Guia'																, ; //X3_TITULO
	'Lot form'																, ; //X3_TITSPA
	'form lot'																, ; //X3_TITENG
	'Numero Lote Guia'														, ; //X3_DESCRIC
	'Numero lote form'														, ; //X3_DESCSPA
	'form lot number'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Numero do Lote da Guia'			  									})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BD5_TIPMAJ")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BD5_TIPMAJ"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BD5_TIPMAJ"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "BD5",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BD5_TIPMAJ",;       // Campo
               "C",;                // Tipo
               01,;                 // Tamanho
               0,;                  // Decimal
               "Tipo Maj.",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Tipo majoração intercâmbio",;// Descricao
               "",;         	  	// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",; 				// Valid
            	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                // Obrigat
               "",;                 // VldUser
               "1=Física;2=Jurídica;3=Cooperativa",;// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "1",;                // Folder
            	''																		, ; //X3_PYME
	'Tipo majoração intercâmbio'			  									})	//X3_HELP


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alteracao na tabela BD6.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
// Organizo a ordem dos campos
If SX3->(MsSeek("BD6"+"31",.T.)) .And. AllTrim(SX3->X3_CAMPO) != "BD6_MAJORA"
	cOrdem := "31"
	While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD6"
		cOrdem := Soma1(cOrdem,2)
		RecLock("SX3",.F.)
			SX3->X3_ORDEM := cOrdem
		dbCommit()
		MsUnLock()
		SX3->(DbSkip())		
	EndDo
EndIf

cOrdem := "31"  

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BD6_MAJORA")) 
   	cTexto += 'Foi incluído o campo "BD6_MAJORA"' + CHR(13) + CHR(10) 
Else
   	cTexto += 'Foi alterado o campo "BD6_MAJORA"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "BD6",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BD6_MAJORA",;       // Campo
               "N",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "% Majoração",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Porcentagem de majoraçào",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@E 999",;			// Picture
               "",;                 // Valid
              	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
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
               	''																		, ; //X3_PYME
	'Porcentagem de majoraçào'			  									})	//X3_HELP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alteracao na tabela BD7.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("BD7"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD7"
	cOrdem := SX3->X3_ORDEM
EndIf

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BD7_MAJORA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BD7_MAJORA"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BD7_MAJORA"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "BD7",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BD7_MAJORA",;       // Campo
               "N",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "% Majoração",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Porcentagem de majoraçào",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@E 999",;			// Picture
               "",;                 // Valid
               	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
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
               	''																		, ; //X3_PYME
	'Porcentagem de majoraçào'			  									})	//X3_HELP


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alteracao na tabela BE4.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
SX3->(DbSetOrder(1))
SX3->(MsSeek("BE4"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE4"
	cOrdem := SX3->X3_ORDEM   
Else
	cOrdem := "00"  
EndIf

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BE4_TIPMAJ")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BE4_TIPMAJ"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BE4_TIPMAJ"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "BE4",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BE4_TIPMAJ",;       // Campo
               "C",;                // Tipo
               01,;                 // Tamanho
               0,;                  // Decimal
               "Tipo Maj.",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Tipo majoracao intercambio",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",; 				// Valid
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;               	// Obrigat
               "",;                 // VldUser
               "1=Física;2=Jurídica;3=Cooperativa",;// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "4",;                // Folder
             	''																		, ; //X3_PYME
	'Tipo majoração intercâmbio'			  									})	//X3_HELP


// Criacao de campos na tabela BAU
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BAU"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAU"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_GUIPAP")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BAU_GUIPAP"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BAU_GUIPAP"' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BAU
//
aAdd( aSX3, { ;
	'BAU'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'BAU_GUIPAP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nec. Papel?'															, ; //X3_TITULO
	'Nec. Papel?'															, ; //X3_TITSPA
	'Nec. Papel?'															, ; //X3_TITENG
	'Necessita Guia Papel?'													, ; //X3_DESCRIC
	'Necessita Guia Papel?'													, ; //X3_DESCSPA
	'Necessita Guia Papel?'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"0"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Nao;1=Sim'															, ; //X3_CBOX
	'0=Nao;1=Sim'															, ; //X3_CBOXSPA
	'0=Nao;1=Sim'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Necessita Guia de papel desta RDA'	  									})	//X3_HELP

// Criacao de campos na tabela BCL
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BCL"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BCL"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BCL_GUIPAP")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BCL_GUIPAP"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BCL_GUIPAP"' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BAU
//
aAdd( aSX3, { ;
	'BCL'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'BCL_GUIPAP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nec. Papel?'															, ; //X3_TITULO
	'Nec. Papel?'															, ; //X3_TITSPA
	'Nec. Papel?'															, ; //X3_TITENG
	'Necessita Guia Papel?'													, ; //X3_DESCRIC
	'Necessita Guia Papel?'													, ; //X3_DESCSPA
	'Necessita Guia Papel?'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"0"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Nao;1=Sim'															, ; //X3_CBOX
	'0=Nao;1=Sim'															, ; //X3_CBOXSPA
	'0=Nao;1=Sim'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Necessita Guia de papel deste Tipo Guia'									})	//X3_HELP

// Criacao de campos na tabela BCI
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BCI"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BCI"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BCI_GUIPAP")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BCI_GUIPAP"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BCI_GUIPAP"' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BCI
//
aAdd( aSX3, { ;
	'BCI'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'BCI_GUIPAP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nec. Papel?'															, ; //X3_TITULO
	'Nec. Papel?'															, ; //X3_TITSPA
	'Nec. Papel?'															, ; //X3_TITENG
	'Necessita Guia Papel?'													, ; //X3_DESCRIC
	'Necessita Guia Papel?'													, ; //X3_DESCSPA
	'Necessita Guia Papel?'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"0"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Nao;1=Sim'															, ; //X3_CBOX
	'0=Nao;1=Sim'															, ; //X3_CBOXSPA
	'0=Nao;1=Sim'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Necessita Guia de papel'												})	//X3_HELP
				
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BCI_DATGUI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BCI_DATGUI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BCI_DATGUI"' + CHR(13) + CHR(10) 
EndIf
  
  aAdd( aSX3, { ;
	'BCI'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'BCI_DATGUI'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt Rec Papel'															, ; //X3_TITULO
	'Dt Rec Papel'															, ; //X3_TITSPA
	'Dt Rec Papel'															, ; //X3_TITENG
	'Data Recebimento Guia Papel'											, ; //X3_DESCRIC
	'Data Recebimento Guia Papel'											, ; //X3_DESCSPA
	'Data Recebimento Guia Papel'											, ; //X3_DESCENG
	'@D'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'M->BCI_GUIPAP=="1"'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Informe Data Recebimento Guia Papel'									})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BCI_CODDAT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BCI_CODDAT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BCI_CODDAT"' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BCI
//
aAdd( aSX3, { ;
	'BCI'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'BCI_CODDAT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Data'																, ; //X3_TITULO
	'Cod. Data'																, ; //X3_TITSPA
	'Cod. Data'																, ; //X3_TITENG
	'Cod. Data'																, ; //X3_DESCRIC
	'Cod. Data'																, ; //X3_DESCSPA
	'Cod. Data'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'PLSVDBCI()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'PLSDPG'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'M->BCI_TIPO=="1"'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Codigo Data de Pagamento'												})	//X3_HELP
				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BCI_DATPAG")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BCI_DATPAG"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BCI_DATPAG"' + CHR(13) + CHR(10) 
EndIf
  
  aAdd( aSX3, { ;
	'BCI'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'BCI_DATPAG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Pagto.'															, ; //X3_TITULO
	'Data Pagto.'															, ; //X3_TITSPA
	'Data Pagto.'															, ; //X3_TITENG
	'Data Pagto.'															, ; //X3_DESCRIC
	'Data Pagto.'															, ; //X3_DESCSPA
	'Data Pagto.'															, ; //X3_DESCENG
	'@D'																	, ; //X3_PICTURE
	'M->BCI_DATPAG >= dDataBase'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'M->BCI_CODDAT =="000"'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Informe a Data de pagamento'											})	//X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BCI_LOTGUI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BCI_LOTGUI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BCI_LOTGUI"' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BCI
//
aAdd( aSX3, { ;
	'BCI'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'BCI_LOTGUI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Lote Guia'																, ; //X3_TITULO
	'Lot form'																, ; //X3_TITSPA
	'form lot'																, ; //X3_TITENG
	'Numero Lote Guia'														, ; //X3_DESCRIC
	'Numero lote form'														, ; //X3_DESCSPA
	'form lot number'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Numero do Lote da Guia'			  									})	//X3_HELP


// Criacao de campos na tabela BDT
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BDT"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BDT"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BDT_CODDAT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BDT_CODDAT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BDT_CODDAT"' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BDT
//
aAdd( aSX3, { ;
	'BDT'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'BDT_CODDAT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Data'																, ; //X3_TITULO
	'Cod. Data'																, ; //X3_TITSPA
	'Cod. Data'																, ; //X3_TITENG
	'Cod. Data'																, ; //X3_DESCRIC
	'Cod. Data'																, ; //X3_DESCSPA
	'Cod. Data'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'PL265VDT()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'PLSVIG'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'!Empty(M->BDT_ANO) .And. !Empty(M->BDT_MES)'							, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Codigo Data de Pagamento'												})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BDT_DATPAG")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BDT_DATPAG"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BDT_DATPAG"' + CHR(13) + CHR(10) 
EndIf

aAdd( aSX3, { ;
	'BDT'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BDT_DATPAG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Pagto'															, ; //X3_TITULO
	'Data Pagto'															, ; //X3_TITSPA
	'Data Pagto'															, ; //X3_TITENG
	'Data Pagto'															, ; //X3_DESCRIC
	'Data Pagto'															, ; //X3_DESCSPA
	'Data Pagto'															, ; //X3_DESCENG
	'@D'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Data de Pagamento'														})	//X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BDT_REEMB")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BDT_REEMB"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BDT_REEMB"' + CHR(13) + CHR(10) 
EndIf

aAdd( aSX3, { ;
	'BDT'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'BDT_REEMB'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Reembolso?'															, ; //X3_TITULO
	'Reembolso?'															, ; //X3_TITSPA
	'Reembolso?'															, ; //X3_TITENG
	'Reembolso?'															, ; //X3_DESCRIC
	'Reembolso?'															, ; //X3_DESCSPA
	'Reembolso?'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Nao;1=Sim'															, ; //X3_CBOX
	'0=Nao;1=Sim'															, ; //X3_CBOXSPA
	'0=Nao;1=Sim'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Informe se o Tipo é Reembolso'											})	//X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BDT_CODRDA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BDT_CODRDA"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BDT_CODRDA"' + CHR(13) + CHR(10) 
EndIf

aAdd( aSX3, { ;
	'BDT'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BDT_CODRDA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Codigo RDA'															, ; //X3_TITULO
	'Codigo RDA'															, ; //X3_TITSPA
	'Codigo RDA'															, ; //X3_TITENG
	'Codigo RDA'															, ; //X3_DESCRIC
	'Codigo RDA'															, ; //X3_DESCSPA
	'Codigo RDA'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'PLSBAU'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'M->BDT_REEMB=="0"'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Codigo Rede de Atendimento'											})	//X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BDT_DESRDA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BDT_DESRDA"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BDT_DESRDA"' + CHR(13) + CHR(10) 
EndIf

aAdd( aSX3, { ;
	'BDT'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BDT_DESRDA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. RDA'																, ; //X3_TITULO
	'Desc. RDA'																, ; //X3_TITSPA
	'Desc. RDA'																, ; //X3_TITENG
	'Desc. RDA'																, ; //X3_DESCRIC
	'Desc. RDA'																, ; //X3_DESCSPA
	'Desc. RDA'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Descricao Rede Atendimento'											})	//X3_HELP
	
// Criacao de campos na tabela BXT
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BXT"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BXT"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BXT_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BXT_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BXT_FILIAL"' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BXT
//
aAdd( aSX3, { ;
	'BXT'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'BXT_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSizeFilial()															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	'Filial do Sistema'														})	//X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BXT_CODINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BXT_CODINT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BXT_CODINT"' + CHR(13) + CHR(10) 
EndIf
aAdd( aSX3, { ;
	'BXT'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BXT_CODINT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cd Operadora'															, ; //X3_TITULO
	'Cd Operadora'															, ; //X3_TITSPA
	'Cd Operadora'															, ; //X3_TITENG
	'Codigo Operadora'														, ; //X3_DESCRIC
	'Codigo Operadora'														, ; //X3_DESCSPA
	'Codigo Operadora'														, ; //X3_DESCENG
	'@R !.!!!'																, ; //X3_PICTURE
	'PlsSeek("BA0",1,M->BXT_CODINT)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSINTPAD()'															, ; //X3_RELACAO
	'B39PLS'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Operadora Padrao'														})	//X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BXT_ANO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BXT_ANO"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BXT_ANO"' + CHR(13) + CHR(10) 
EndIf
aAdd( aSX3, { ;
	'BXT'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BXT_ANO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ano'																	, ; //X3_TITULO
	'Ano'																	, ; //X3_TITSPA
	'Ano'																	, ; //X3_TITENG
	'Ano Competencia'														, ; //X3_DESCRIC
	'Ano Competencia'														, ; //X3_DESCSPA
	'Ano Competencia'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'M->BXT_ANO >= "1000"  .And. M->BXT_ANO <= "3000"'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Ano competencia'														})	//X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BXT_MES")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BXT_MES"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BXT_MES"' + CHR(13) + CHR(10) 
EndIf
aAdd( aSX3, { ;
	'BXT'																	, ; //X3_ARQUIVO
   cOrdem																	, ; //X3_ORDEM
	'BXT_MES'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Mes'																	, ; //X3_TITULO
	'Mes'																	, ; //X3_TITSPA
	'Mes'																	, ; //X3_TITENG
	'Mes de Competencia'													, ; //X3_DESCRIC
	'Mes de Competencia'													, ; //X3_DESCSPA
	'Mes de Competencia'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'M->BXT_MES >= "01" .And. M->BXT_MES <= "12"'							, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Mes de Competencia'													})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BXT_REEMB")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BXT_REEMB"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BXT_REEMB"' + CHR(13) + CHR(10) 
EndIf
aAdd( aSX3, { ;
	'BXT'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BXT_REEMB'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Reemb'																	, ; //X3_TITULO
	'Reemb'																	, ; //X3_TITSPA
	'Reemb'																	, ; //X3_TITENG
	'Reembolso ?'															, ; //X3_DESCRIC
	'Reembolso ?'															, ; //X3_DESCSPA
	'Reembolso ?'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Pertence("01")' 														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"0"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''				 														, ; //X3_VLDUSER
	'0=Nao;1=Sim'															, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Informe se o Tipo é Reembolso'											})	//X3_HELP
	
// Criacao de campos na tabela BXU
DbSelectarea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BXU"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BXU"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BXU_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BXU_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BXU_FILIAL"' + CHR(13) + CHR(10) 
EndIf
//
// Tabela BXU
//
aAdd( aSX3, { ;
	'BXU'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BXU_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSizeFilial()															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Filial Sistema'														})	//X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BXU_CODINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BXU_CODINT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BXU_CODINT"' + CHR(13) + CHR(10) 
EndIf
aAdd( aSX3, { ;
	'BXU'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BXU_CODINT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cd Operadora'																, ; //X3_TITULO
	'Cd Operadora'																, ; //X3_TITSPA
	'Cd Operadora'																, ; //X3_TITENG
	'Codigo Operadora'																, ; //X3_DESCRIC
	'Codigo Operadora'																, ; //X3_DESCSPA
	'Codigo Operadora'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'PlsSeek("BA0",1,M->BXU_CODINT)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Operadora padrao'														})	//X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BXU_ANO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BXU_ANO"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BXU_ANO"' + CHR(13) + CHR(10) 
EndIf
aAdd( aSX3, { ;
	'BXU'																	, ; //X3_ARQUIVO
   cOrdem																	, ; //X3_ORDEM
	'BXU_ANO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ano'																	, ; //X3_TITULO
	'Ano'																	, ; //X3_TITSPA
	'Ano'																	, ; //X3_TITENG
	'Ano Competencia'														, ; //X3_DESCRIC
	'Ano Competencia'														, ; //X3_DESCSPA
	'Ano Competencia'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'M->BXU_ANO >= "1000" .And. M->BXU_ANO <= "3000"'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Ano competencia'														})	//X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BXU_MES")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BXU_MES"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BXU_MES"' + CHR(13) + CHR(10) 
EndIf
aAdd( aSX3, { ;
	'BXU'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BXU_MES'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Mês'																	, ; //X3_TITULO
	'Mês'																	, ; //X3_TITSPA
	'Mês'																	, ; //X3_TITENG
	'Mês de Competência'													, ; //X3_DESCRIC
	'Mês de Competência'													, ; //X3_DESCSPA
	'Mês de Competência'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'M->BXU_MES >= "01" .And. M->BXU_MES <= "12"'							, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Mês de Competência'													})	//X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BXU_REEMB")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BXU_REEMB"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BXU_REEMB"' + CHR(13) + CHR(10) 
EndIf
aAdd( aSX3, { ;
	'BXU'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BXU_REEMB'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Reemb'																	, ; //X3_TITULO
	'Reemb'																	, ; //X3_TITSPA
	'Reemb'																	, ; //X3_TITENG
	'Reembolso ?'															, ; //X3_DESCRIC
	'Reembolso ?'															, ; //X3_DESCSPA
	'Reembolso ?'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistChav("BXU",M->BXU_CODINT+M->BXU_ANO+M->BXU_MES+M->BXU_REEMB)'		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"0"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''	  																	, ; //X3_VLDUSER
	'0=Nao;1=Sim'															, ; //X3_CBOX
	'0=Nao;1=Sim'															, ; //X3_CBOXSPA
	'0=Nao;1=Sim'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Informe se o Tipo é Reembolso'											})	//X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BXU_NUMDAT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BXU_NUMDAT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BXU_NUMDAT"' + CHR(13) + CHR(10) 
EndIf
aAdd( aSX3, { ;
	'BXU'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BXU_NUMDAT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num. Data'																, ; //X3_TITULO
	'Num. Data'																, ; //X3_TITSPA
	'Num. Data'																, ; //X3_TITENG
	'Num. Data Pgto'															, ; //X3_DESCRIC
	'Num. Data Pgto'															, ; //X3_DESCSPA
	'Num. Data Pgto'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSINCRE("BXU_NUMDAT",OGET)'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Numero Data Pagto'														})	//X3_HELP
	
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BXU_DATPAG")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BXU_DATPAG"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BXU_DATPAG"' + CHR(13) + CHR(10) 
EndIf
aAdd( aSX3, { ;
	'BXU'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BXU_DATPAG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data de Pgto'															, ; //X3_TITULO
	'Data de Pgto'															, ; //X3_TITSPA
	'Data de Pgto'															, ; //X3_TITENG
	'Data de Pgto'															, ; //X3_DESCRIC
	'Data de Pgto'															, ; //X3_DESCSPA
	'Data de Pgto'															, ; //X3_DESCENG
	'@D'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Data de Pagamento'														})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BXU_DATPRO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BXU_DATPRO"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BXU_DATPRO"' + CHR(13) + CHR(10) 
EndIf
aAdd( aSX3, { ;
	'BXU'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BXU_DATPRO'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data de Proc'															, ; //X3_TITULO
	'Data de Proc'															, ; //X3_TITSPA
	'Data de Proc'															, ; //X3_TITENG
	'Data de Processamento'													, ; //X3_DESCRIC
	'Data de Processamento'													, ; //X3_DESCSPA
	'Data de Processamento'													, ; //X3_DESCENG
	'@D'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'Data de Processamento'													})	//X3_HELP


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela  BAU..			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("BAU"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BAU"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00" 	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BAU_ASSCLA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BAU_ASSCLA"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BAU_ASSCLA"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "BAU",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BAU_ASSCLA",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               "Associação",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Associação",;  		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'ExistCpo("B57",BAU_ASSCLA,1)',;// Valid
               cFilUsa,;  			// Usado
               "",;                 // Relacao
               "PLSCLA",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "N",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "1",;                // Folder
          	   'N',; 				//X3_PYME
			'Associação'	})	//X3_HELP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B54..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("B54"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B54"
	cOrdem := SX3->X3_ORDEM   
Else
	cOrdem := "00" 	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B54_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B54_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B54_FILIAL"' + CHR(13) + CHR(10)
EndIf    
	aAdd(aSX3,{"B54",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B54_FILIAL",;       // Campo
               "C",;                // Tipo
               FWSIZEFILIAL(),;		// Tamanho
               0,;                  // Decimal
               "Filial",;			// Titulo
               "Sucursal",;			// Titulo SPA
               "Branch",;           // Titulo ENG
               "Filial do Sistema",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               " ",;                // Check
               " ",;                // Trigger
               " ",;                // Propri
               "N",;                // Browse
               " ",;                // Visual
               "",;                 // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
              	'',; 				//X3_CBOXSPA
				'',; 				//X3_CBOXENG
   				'',; 				//X3_PICTVAR
				'',;				 //X3_WHEN
				'',; 				//X3_INIBRW
				'033',; 			//X3_GRPSXG
				'',; 				//X3_FOLDER
				'N',; 				//X3_PYME
			'Filial do Sistema'})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B54_CODIGO"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B54_CODIGO"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B54_CODIGO"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B54",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B54_CODIGO",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               "Codigo",;			// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Codigo",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               'GetSx8Num("B54","B54_CODIGO")',;// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Codigo'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B54_DESCOD")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B54_DESCOD"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B54_DESCOD"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B54",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B54_DESCOD",;       // Campo
               "C",;                // Tipo
               60,;					// Tamanho
               0,;                  // Decimal
               "Descricao",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Descricao",;		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               '',;					// Relacao
               "",;		   			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "A",;                // Visual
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
                  'N',; 				//X3_PYME
			'Descricao'	})	//X3_HELP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B55..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("B55"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B55"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00" 	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B55_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B55_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B55_FILIAL"' + CHR(13) + CHR(10)
EndIf    
	aAdd(aSX3,{"B55",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B55_FILIAL",;       // Campo
               "C",;                // Tipo
               FWSIZEFILIAL(),;		// Tamanho
               0,;                  // Decimal
               "Filial",;			// Titulo
               "Sucursal",;			// Titulo SPA
               "Branch",;           // Titulo ENG
               "Filial do Sistema",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               " ",;                // Check
               " ",;                // Trigger
               " ",;                // Propri
               "N",;                // Browse
               " ",;                // Visual
               "",;                 // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
             	'',; 				//X3_CBOXSPA
				'',; 				//X3_CBOXENG
   				'',; 				//X3_PICTVAR
				'',;				 //X3_WHEN
				'',; 				//X3_INIBRW
				'033',; 			//X3_GRPSXG
				'',; 				//X3_FOLDER
				'N',; 				//X3_PYME
			'Filial do Sistema'})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B55_CODIGO"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B55_CODIGO"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B55_CODIGO"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B55",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B55_CODIGO",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               "Codigo",;			// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Codigo",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               'GetSx8Num("B55","B55_CODIGO")',;// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "€",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
                'N',; 				//X3_PYME
			'Codigo'	})	//X3_HELP
			
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B55_DESCOD")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B55_DESCOD"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B55_DESCOD"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B55",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B55_DESCOD",;       // Campo
               "C",;                // Tipo
               60,;					// Tamanho
               0,;                  // Decimal
               "Descricao",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Descricao",;		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               '',;					// Relacao
               "",;		   			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "A",;                // Visual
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
               'N',; 				//X3_PYME
			'Descricao'	})	//X3_HELP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B56..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("B56"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B56"
	cOrdem := SX3->X3_ORDEM 
Else
	cOrdem := "00" 	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B56_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B56_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B56_FILIAL"' + CHR(13) + CHR(10)
EndIf    
	aAdd(aSX3,{"B56",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B56_FILIAL",;       // Campo
               "C",;                // Tipo
               FWSIZEFILIAL(),;		// Tamanho
               0,;                  // Decimal
               "Filial",;			// Titulo
               "Sucursal",;			// Titulo SPA
               "Branch",;           // Titulo ENG
               "Filial do Sistema",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               " ",;                // Check
               " ",;                // Trigger
               " ",;                // Propri
               "N",;                // Browse
               " ",;                // Visual
               "",;                 // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
            	'',; 				//X3_CBOXSPA
				'',; 				//X3_CBOXENG
   				'',; 				//X3_PICTVAR
				'',;				 //X3_WHEN
				'',; 				//X3_INIBRW
				'033',; 			//X3_GRPSXG
				'',; 				//X3_FOLDER
				'N',; 				//X3_PYME
			'Filial do Sistema'})	//X3_HELP
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B56_CODASS"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B56_CODASS"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B56_CODASS"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B56",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B56_CODASS",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               'Associação',;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               'Associação',;  		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'PlsSeek("B55",1,M->B56_CODASS,"M->B56_DESASS","B55_DESCOD") .And. FVB56PLS(1)',;// Valid
               cFilUsa,;  			// Usado
               '',;					// Relacao
               "BQ5PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "S",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
                 'N',; 				//X3_PYME
			'Associação'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B56_DESASS")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B56_DESASS"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B56_DESASS"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B56",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B56_DESASS",;       // Campo
               "C",;                // Tipo
               60,;					// Tamanho
               0,;                  // Decimal
               "Desc. Assoc.",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Descricao Associação",;	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               'Iif(INCLUI,"",Posicione("B55",1,xFilial("B55")+B56->B56_CODASS,"B55_DESCOD"))',;// Relacao
               "",;		   			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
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
                 'N',; 				//X3_PYME
			'Descricao Associação'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B56_CLASSE"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B56_CLASSE"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B56_CLASSE"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B56",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B56_CLASSE",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               "Classe",;			// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Classe",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'PlsSeek("B54",1,M->B56_CLASSE,"M->B56_DESCLA","B54_DESCOD") .And. FVB56PLS(1)',;// Valid
               cFilUsa,;  			// Usado
               '',;					// Relacao
               "BQ4PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "S",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
                'N',; 				//X3_PYME
			'Classe'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B56_DESCLA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B56_DESCLA"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B56_DESCLA"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B56",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B56_DESCLA",;       // Campo
               "C",;                // Tipo
               60,;					// Tamanho
               0,;                  // Decimal
               "Desc. Classe",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Descricao Classe",;	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               'Iif(INCLUI,"",Posicione("B54",1,xFilial("B54")+B56->B56_CLASSE,"B54_DESCOD"))',;// Relacao
               "",;		   			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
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
                'N',; 				//X3_PYME
			'Descricao Classe'	})	//X3_HELP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B57..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("B57"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B57"
	cOrdem := SX3->X3_ORDEM 
Else
	cOrdem := "00" 	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B57_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B57_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B57_FILIAL"' + CHR(13) + CHR(10)
EndIf    
	aAdd(aSX3,{"B57",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B57_FILIAL",;       // Campo
               "C",;                // Tipo
               FWSIZEFILIAL(),;		// Tamanho
               0,;                  // Decimal
               "Filial",;			// Titulo
               "Sucursal",;			// Titulo SPA
               "Branch",;           // Titulo ENG
               "Filial do Sistema",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               " ",;                // Check
               " ",;                // Trigger
               " ",;                // Propri
               "N",;                // Browse
               " ",;                // Visual
               "",;                 // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
              	'',; 				//X3_CBOXSPA
				'',; 				//X3_CBOXENG
   				'',; 				//X3_PICTVAR
				'',;				 //X3_WHEN
				'',; 				//X3_INIBRW
				'033',; 			//X3_GRPSXG
				'',; 				//X3_FOLDER
				'N',; 				//X3_PYME
			'Filial do Sistema'})	//X3_HELP
			
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B57_CODASS"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B57_CODASS"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B57_CODASS"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B57",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B57_CODASS",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               'Associação',;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               'Associação',;  		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
                 'N',; 				//X3_PYME
			'Associação'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B57_CLASSE"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B57_CLASSE"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B57_CLASSE"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B57",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B57_CLASSE",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               "Classe",;			// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Classe",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Classe'	})	//X3_HELP


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B57_SEQUEN"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B57_SEQUEN"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B57_SEQUEN"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B57",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B57_SEQUEN",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               "Sequência",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Sequência",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Sequência'	})	//X3_HELP         

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B57_CODPAD")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B57_CODPAD"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B57_CODPAD"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B57",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B57_CODPAD",;       // Campo
               "C",;                // Tipo
               2,;					// Tamanho
               0,;                  // Decimal
               "Cod. Tab",;			// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cd Tb padrao",;		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'FVBPSPLS(5,"B57","B57DETAIL")',;// Valid
               cFilUsa,;  			// Usado
               'GETMV("MV_PLSTBPD") ',; // Relacao
               "B41PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
                'N',; 				//X3_PYME
			'Cod. Tab'	})	//X3_HELP  

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B57_PROINI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B57_PROINI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B57_PROINI"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B57",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B57_PROINI",;       // Campo
               "C",;                // Tipo
               16,;					// Tamanho
               0,;                  // Decimal
               "Cd. Proc. De",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. procedimento de",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'FVBPSPLS(6,"B57","B57DETAIL")',;     	// Valid
               cFilUsa,;  			// Usado
               "",;                 // Relacao
               "BPSPLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
                'N',; 				//X3_PYME
			'Cod. procedimento de'	})	//X3_HELP  

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B57_PROFIM")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B57_PROFIM"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B57_PROFIM"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B57",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B57_PROFIM",;       // Campo
               "C",;                // Tipo
               16,;					// Tamanho
               0,;                  // Decimal
               "Cd. Proc. Ate",;	// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. procedimento até",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'FVBPSPLS(7,"B57","B57DETAIL")',;		// Valid
               cFilUsa,;  			// Usado
               "",;                 // Relacao
               "BPSPLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
                'N',; 				//X3_PYME
			'Cod. procedimento até'	})	//X3_HELP  

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B57_PERDES")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B57_PERDES"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B57_PERDES"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B57",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B57_PERDES",;       // Campo
               "N",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "% Desconto",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Percentual de desconto",;	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@E 999",;			// Picture
               'FVBPSPLS(3,"B57","B57DETAIL")',;		// Valid
               cFilUsa,;            // Usado
               "0",;                // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Percentual de desconto'	})	//X3_HELP  

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B57_DTFDPI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B57_DTFDPI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B57_DTFDPI"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B57",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B57_DTFDPI",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Inicial",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data inicial Desc Fx Evento",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               'FVBPSPLS(1,"B57","B57DETAIL")',;      // Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;					// Folder
               'N',; 				//X3_PYME
			'Data Inicial'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B57_DTFDPF")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B57_DTFDPF"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B57_DTFDPF"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B57",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B57_DTFDPF",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Final",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data final Desc Fx Evento",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               'FVBPSPLS(1,"B57","B57DETAIL")',;		// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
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
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                	// Folder
              'N',; 				//X3_PYME
			'Data final de Desc Fx Evento'	})	//X3_HELP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B58..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("B58"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B58"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00" 	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B58_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B58_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B58_FILIAL"' + CHR(13) + CHR(10)
EndIf    
	aAdd(aSX3,{"B58",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B58_FILIAL",;       // Campo
               "C",;                // Tipo
               FWSIZEFILIAL(),;		// Tamanho
               0,;                  // Decimal
               "Filial",;			// Titulo
               "Sucursal",;			// Titulo SPA
               "Branch",;           // Titulo ENG
               "Filial do Sistema",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               " ",;                // Check
               " ",;                // Trigger
               " ",;                // Propri
               "N",;                // Browse
               " ",;                // Visual
               "",;                 // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
              	'',; 				//X3_CBOXSPA
				'',; 				//X3_CBOXENG
   				'',; 				//X3_PICTVAR
				'',;				 //X3_WHEN
				'',; 				//X3_INIBRW
				'033',; 			//X3_GRPSXG
				'',; 				//X3_FOLDER
				'N',; 				//X3_PYME
			'Filial do Sistema'})	//X3_HELP


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B58_CODIGO"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B58_CODIGO"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B58_CODIGO"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B58",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B58_CODIGO",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               "Codigo",;			// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Codigo",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
                 'N',; 				//X3_PYME
			'Codigo'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B58_CODPAD")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B58_CODPAD"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B58_CODPAD"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B58",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B58_CODPAD",;       // Campo
               "C",;                // Tipo
               2,;					// Tamanho
               0,;                  // Decimal
               "Cd. Tab. Pd.",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Codigo Tabela Padrao",;   			// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'BR4->(ExistCpo("BR4",M->B58_CODPAD,1))',;		// Valid
               cFilUsa,;  			// Usado
               'GETMV("MV_PLSTBPD") ',; // Relacao
               "B41PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
              'N',; 				//X3_PYME
			'Codigo Tabela Padrao'	})	//X3_HELP


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B58_PROINI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B58_PROINI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B58_PROINI"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B58",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B58_PROINI",;       // Campo
               "C",;                // Tipo
               16,;					// Tamanho
               0,;                  // Decimal
               "Cd. Proc. De",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. procedimento de",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'BR8->(ExistCpo("BR8",M->B58_CODPAD+M->B58_PROINI,1))',;// Valid
               cFilUsa,;  			// Usado
               "",;                 // Relacao
               "BPVPLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
              'N',; 				//X3_PYME
			'Cod. procedimento de'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B58_PROFIM")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B58_PROFIM"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B58_PROFIM"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B58",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B58_PROFIM",;       // Campo
               "C",;                // Tipo
               16,;					// Tamanho
               0,;                  // Decimal
               "Cd. Proc. Ate",;	// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. procedimento até",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "",;					// Picture
               'BR8->(ExistCpo("BR8",M->B58_CODPAD+M->B58_PROFIM,1))',;// Valid
               cFilUsa,;  			// Usado
               '',;                 // Relacao
               "BPVPLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               'N',; 				//X3_PYME
			'Cod. procedimento até'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B58_PERDES")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B58_PERDES"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B58_PERDES"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B58",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B58_PERDES",;       // Campo
               "N",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "% Desconto",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Percentual de desconto",;	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@E 999",;			// Picture
               'M->B58_PERDES <= 100',;// Valid
               cFilUsa,;            // Usado
               "0",;                // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                	// Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                	// Folder
              'N',; 				//X3_PYME
			'Percentual de desconto'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B58_DTFDPI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B58_DTFDPI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B58_DTFDPI"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B58",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B58_DTFDPI",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Inicial",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data inicial Desc Fx Evento",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               'M->B58_DTFDPI <= M->B58_DTFDPF .Or. Empty(M->B58_DTFDPF)',;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;               	// Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;					// Folder
              'N',; 				//X3_PYME
			'Data inicial de Desc Fx Evento'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B58_DTFDPF")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B58_DTFDPF"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B58_DTFDPF"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B58",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B58_DTFDPF",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Final",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data final Desc Fx Evento",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               'M->B58_DTFDPI <= M->B58_DTFDPF .Or. Empty(M->B58_DTFDPF)',;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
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
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Data final de Desc Fx Evento'	})	//X3_HELP
               
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B58_CODLOC"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B58_CODLOC"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B58_CODLOC"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B58",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B58_CODLOC",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               "Localidade  ",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Localidade  ",;		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€ ",;	// Usado
               'cCodLoc',;			// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
              'N',; 				//X3_PYME
			'Localidade'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B58_CODINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B58_CODINT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B58_CODINT"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B58",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B58_CODINT",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               "Operadora",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Operadora",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@R !.!!!",;			// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€ ",;	// Usado
               'cCodInt',;			// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "€",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "S",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Operadora'	})	//X3_HELP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B60..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
SX3->(DbSetOrder(1))
SX3->(MsSeek("B60"+"ZZ",.T.))
SX3->(DbSkip(-1)) 

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B60"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00" 	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B60_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B60_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B60_FILIAL"' + CHR(13) + CHR(10)
EndIf    
	aAdd(aSX3,{"B60",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B60_FILIAL",;       // Campo
               "C",;                // Tipo
               FWSIZEFILIAL(),;		// Tamanho
               0,;                  // Decimal
               "Filial",;			// Titulo
               "Sucursal",;			// Titulo SPA
               "Branch",;           // Titulo ENG
               "Filial do Sistema",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               " ",;                // Check
               " ",;                // Trigger
               " ",;                // Propri
               "N",;                // Browse
               " ",;                // Visual
               "",;                 // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
         	    '',; 				//X3_CBOXSPA
				'',; 				//X3_CBOXENG
   				'',; 				//X3_PICTVAR
				'',;				 //X3_WHEN
				'',; 				//X3_INIBRW
				'033',; 			//X3_GRPSXG
				'',; 				//X3_FOLDER
				'N',; 				//X3_PYME
			'Filial do Sistema'})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B60_CODRDA"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B60_CODRDA"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B60_CODRDA"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B60",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B60_CODRDA",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               "Cod. RDA",;	   		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. RDA",;			// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Cod. RDA'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B60_CODPLA"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B60_CODPLA"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B60_CODPLA"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B60",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B60_CODPLA",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               "Cod. Produto",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. Produto",;		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
                'N',; 				//X3_PYME
			'Cod. Produto'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B60_VERSAO"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B60_VERSAO"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B60_VERSAO"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B60",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B60_VERSAO",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               "Versao      ",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Versao      ",;		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Versao'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B60_SEQUEN"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B60_SEQUEN"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B60_SEQUEN"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B60",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B60_SEQUEN",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               "Sequência",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Sequência",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
              'N',; 				//X3_PYME
			'Sequência'	})	//X3_HELP             
               
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B60_CODPAD")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B60_CODPAD"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B60_CODPAD"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B60",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B60_CODPAD",;       // Campo
               "C",;                // Tipo
               2,;					// Tamanho
               0,;                  // Decimal
               "Cd. Tab. Pd.",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cd Tb Padrao",;   			// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'FVBPSPLS(1,"B60","B60DETAIL")',;		// Valid
               cFilUsa,;  			// Usado
               'GETMV("MV_PLSTBPD")',; // Relacao
               "B41PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
              'N',; 				//X3_PYME
			'Cd. Tab. Pd.'	})	//X3_HELP  

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B60_PROINI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B60_PROINI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B60_PROINI"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B60",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B60_PROINI",;       // Campo
               "C",;                // Tipo
               16,;					// Tamanho
               0,;                  // Decimal
               "Cd. Proc. De",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. procedimento de",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'FVBPSPLS(6,"B60","B60DETAIL")',;// Valid',;// Valid
               cFilUsa,;  			// Usado
               "",;                 // Relacao
               "BPWPLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
              'N',; 				//X3_PYME
			'Cod. procedimento de'	})	//X3_HELP  

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B60_PROFIM")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B60_PROFIM"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B60_PROFIM"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B60",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B60_PROFIM",;       // Campo
               "C",;                // Tipo
               16,;					// Tamanho
               0,;                  // Decimal
               "Cd. Proc. Ate",;	// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. procedimento até",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'FVBPSPLS(7,"B60","B60DETAIL") .And. FVBPSPLS(4,"B60","B60DETAIL")',;	// Valid
               cFilUsa,;  			// Usado
               "",;                 // Relacao
               "BPWPLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               'N',; 				//X3_PYME
			'Cod. procedimento até'	})	//X3_HELP 

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B60_PERDES")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B60_PERDES"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B60_PERDES"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B60",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B60_PERDES",;       // Campo
               "N",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "% Desconto",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Percentual de desconto",;	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@E 999",;			// Picture
               'FVBPSPLS(3,"B60","B60DETAIL")',;// Valid
               cFilUsa,;            // Usado
               "0",;                // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                	// Folder
              'N',; 				//X3_PYME
			'Percentual de desconto'	})	//X3_HELP 
			
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B60_DTFDPI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B60_DTFDPI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B60_DTFDPI"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B60",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B60_DTFDPI",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Inicial",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data inicial Desc Fx Evento",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               'FVBPSPLS(1,"B60","B60DETAIL")',;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;					// Folder
               'N',; 				//X3_PYME
			'Data inicial de Desc Fx Evento'	})	//X3_HELP 

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B60_DTFDPF")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B60_DTFDPF"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B60_DTFDPF"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B60",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B60_DTFDPF",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Final",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data final Desc Fx Evento",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               'FVBPSPLS(1,"B60","B60DETAIL")',;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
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
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Data final de Desc Fx Evento'	})	//X3_HELP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B61..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
SX3->(DbSetOrder(1))
SX3->(MsSeek("B61"+"ZZ",.T.))
SX3->(DbSkip(-1)) 

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B61"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00" 	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B61_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B61_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B61_FILIAL"' + CHR(13) + CHR(10)
EndIf    
	aAdd(aSX3,{"B61",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B61_FILIAL",;       // Campo
               "C",;                // Tipo
               FWSIZEFILIAL(),;		// Tamanho
               0,;                  // Decimal
               "Filial",;			// Titulo
               "Sucursal",;			// Titulo SPA
               "Branch",;           // Titulo ENG
               "Filial do Sistema",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               " ",;                // Check
               " ",;                // Trigger
               " ",;                // Propri
               "N",;                // Browse
               " ",;                // Visual
               "",;                 // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
            	'',; 				//X3_CBOXSPA
				'',; 				//X3_CBOXENG
   				'',; 				//X3_PICTVAR
				'',;				 //X3_WHEN
				'',; 				//X3_INIBRW
				'033',; 			//X3_GRPSXG
				'',; 				//X3_FOLDER
				'N',; 				//X3_PYME
			'Filial do Sistema'})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B61_CODRDA"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B61_CODRDA"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B61_CODRDA"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B61",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B61_CODRDA",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               "Cod. RDA",;	   		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. RDA",;			// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Cod. RDA'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B61_CODPLA"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B61_CODPLA"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B61_CODPLA"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B61",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B61_CODPLA",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               "Cod. Produto",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. Produto",;		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               'FVBPSPLS(8,"B61","B61DETAIL")',;// Valid
               cFilUsa,;  			// Usado
               "",;		   			// Relacao
               "BQ6PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               'N',; 				//X3_PYME
			'Cod. Produto'	})	//X3_HELP

               
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B61_VERSAO"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B61_VERSAO"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B61_VERSAO"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B61",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B61_VERSAO",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               "Versao      ",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Versao      ",;		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",;      			// Valid
               cFilUsa,;  			// Usado
               "",;		   			// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "€",;                // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               'N',; 				//X3_PYME
			'Versao'	})	//X3_HELP              

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B61_DESPLA")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B61_DESPLA"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B61_DESPLA"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B61",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B61_DESPLA",;       // Campo
               "C",;                // Tipo
               60,;					// Tamanho
               0,;                  // Decimal
               "Descricao",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Descricao",;		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               'FVBPSPLS(9,"B61","B61DETAIL")',;		// Relacao
               "",;		   			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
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
               'N',; 				//X3_PYME
			'Descricao'	})	//X3_HELP   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B62..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
SX3->(DbSetOrder(1))
SX3->(MsSeek("B62"+"ZZ",.T.))
SX3->(DbSkip(-1)) 

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B62"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00" 	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B62_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B62_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B62_FILIAL"' + CHR(13) + CHR(10)
EndIf    
	aAdd(aSX3,{"B62",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B62_FILIAL",;       // Campo
               "C",;                // Tipo
               FWSIZEFILIAL(),;		// Tamanho
               0,;                  // Decimal
               "Filial",;			// Titulo
               "Sucursal",;			// Titulo SPA
               "Branch",;           // Titulo ENG
               "Filial do Sistema",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               " ",;                // Check
               " ",;                // Trigger
               " ",;                // Propri
               "N",;                // Browse
               " ",;                // Visual
               "",;                 // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               	'',; 				//X3_CBOXSPA
				'',; 				//X3_CBOXENG
   				'',; 				//X3_PICTVAR
				'',;				 //X3_WHEN
				'',; 				//X3_INIBRW
				'033',; 			//X3_GRPSXG
				'',; 				//X3_FOLDER
				'N',; 				//X3_PYME
			'Filial do Sistema'})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B62_CODIGO"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B62_CODIGO"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B62_CODIGO"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B62",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B62_CODIGO",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               "Codigo",;	   		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Codigo",;			// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Codigo'	})	//X3_HELP 

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B62_SEQUEN"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B62_SEQUEN"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B62_SEQUEN"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B62",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B62_SEQUEN",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               "Sequência",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Sequência",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Sequência'	})	//X3_HELP            
               
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B62_CODPAD")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B62_CODPAD"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B62_CODPAD"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B62",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B62_CODPAD",;       // Campo
               "C",;                // Tipo
               2,;					// Tamanho
               0,;                  // Decimal
               "Cd. Tab. Pd.",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cd. Tab. Padrao",;   			// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'FVBPSPLS(1,"B62","B62DETAIL")',;		// Valid
               cFilUsa,;  			// Usado
               'GETMV("MV_PLSTBPD") ',; // Relacao
               "B41PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
            'N',; 				//X3_PYME
			'Cd. Tab. Padrao'	})	//X3_HELP   

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B62_PROINI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B62_PROINI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B62_PROINI"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B62",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B62_PROINI",;       // Campo
               "C",;                // Tipo
               16,;					// Tamanho
               0,;                  // Decimal
               "Cd. Proc. De",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. procedimento de",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'FVBPSPLS(6,"B61","B61DETAIL")',;// Valid
               cFilUsa,;  			// Usado
               "",;                 // Relacao
               "BQ7PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               'N',; 				//X3_PYME
			'Cod. procedimento de'	})	//X3_HELP 

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B62_PROFIM")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B62_PROFIM"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B62_PROFIM"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B62",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B62_PROFIM",;       // Campo
               "C",;                // Tipo
               16,;					// Tamanho
               0,;                  // Decimal
               "Cd. Proc. Ate",;	// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. procedimento até",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'FVBPSPLS(7,"B62","B62DETAIL") .And. FVBPSPLS(4,"B62","B62DETAIL")',;					// Valid
               cFilUsa,;  			// Usado
               "",;                 // Relacao
               "BQ7PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
                'N',; 				//X3_PYME
			'Cod. procedimento até'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B62_PERDES")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B62_PERDES"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B62_PERDES"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B62",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B62_PERDES",;       // Campo
               "N",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "% Desconto",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Percentual de desconto",;	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@E 999",;			// Picture
               'FVBPSPLS(3,"B62","B62DETAIL")',;// Valid
               cFilUsa,;            // Usado
               "0",;                // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Percentual de desconto'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B62_DTFDPI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B62_DTFDPI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B62_DTFDPI"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B62",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B62_DTFDPI",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Inicial",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data inicial Desc Fx Evento",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               'FVBPSPLS(1,"B62","B62DETAIL")',;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;					// Folder
               'N',; 				//X3_PYME
			'Data inicial de Desc Fx Evento'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B62_DTFDPF")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B62_DTFDPF"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B62_DTFDPF"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B62",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B62_DTFDPF",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Final",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data final Desc Fx Evento",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               'FVBPSPLS(1,"B62","B62DETAIL")',;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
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
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Data final de Desc Fx Evento'	})	//X3_HELP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B63..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
SX3->(DbSetOrder(1))
SX3->(MsSeek("B63"+"ZZ",.T.))
SX3->(DbSkip(-1)) 

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B63"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00" 	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B63_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B63_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B63_FILIAL"' + CHR(13) + CHR(10)
EndIf    
	aAdd(aSX3,{"B63",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B63_FILIAL",;       // Campo
               "C",;                // Tipo
               FWSIZEFILIAL(),;		// Tamanho
               0,;                  // Decimal
               "Filial",;			// Titulo
               "Sucursal",;			// Titulo SPA
               "Branch",;           // Titulo ENG
               "Filial do Sistema",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               " ",;                // Check
               " ",;                // Trigger
               " ",;                // Propri
               "N",;                // Browse
               " ",;                // Visual
               "",;                 // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
            	'',; 				//X3_CBOXSPA
				'',; 				//X3_CBOXENG
   				'',; 				//X3_PICTVAR
				'',;				 //X3_WHEN
				'',; 				//X3_INIBRW
				'033',; 			//X3_GRPSXG
				'',; 				//X3_FOLDER
				'N',; 				//X3_PYME
			'Filial do Sistema'})	//X3_HELP
             
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B63_CODPAD")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B63_CODPAD"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B63_CODPAD"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B63",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B63_CODPAD",;       // Campo
               "C",;                // Tipo
               2,;					// Tamanho
               0,;                  // Decimal
               "Cd. Tab. Pd.",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Codigo Tabela padrão",;   			// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'BR4->(ExistCpo("BR4",M->B63_CODPAD,1))',;		// Valid
               cFilUsa,;  			// Usado
               'GETMV("MV_PLSTBPD") ',; // Relacao
               "B41PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               'N',; 				//X3_PYME
			'Codigo Tabela padrão'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B63_PROINI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B63_PROINI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B63_PROINI"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B63",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B63_PROINI",;       // Campo
               "C",;                // Tipo
               16,;					// Tamanho
               0,;                  // Decimal
               "Cd. Proc. De",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. procedimento de",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'BR8->(ExistCpo("BR8",M->B63_CODPAD+M->B63_PROINI,1))',;// Valid
               cFilUsa,;  			// Usado
               "",;                 // Relacao
               "BPZPLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
                'N',; 				//X3_PYME
			'Cod. procedimento de'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B63_PROFIM")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B63_PROFIM"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B63_PROFIM"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B63",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B63_PROFIM",;       // Campo
               "C",;                // Tipo
               16,;					// Tamanho
               0,;                  // Decimal
               "Cd. Proc. Ate",;	// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. procedimento até",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'BR8->(ExistCpo("BR8",M->B63_CODPAD+M->B63_PROFIM,1))',;// Valid
               cFilUsa,;  			// Usado
               '',;                 // Relacao
               "BPZPLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
                'N',; 				//X3_PYME
			'Cod. procedimento até'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B63_PERDES")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B63_PERDES"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B63_PERDES"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B63",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B63_PERDES",;       // Campo
               "N",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "% Desconto",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Percentual de desconto",;	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@E 999",;			// Picture
               'M->B63_PERDES <= 100',;// Valid
               cFilUsa,;            // Usado
               "0",;                // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                	// Folder
                 'N',; 				//X3_PYME
			'Percentual de desconto'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B63_DTFDPI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B63_DTFDPI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B63_DTFDPI"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B63",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B63_DTFDPI",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Inicial",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data inicial Desc Fx Evento",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               'M->B63_DTFDPI <= M->B63_DTFDPF .Or. Empty(M->B63_DTFDPF)',;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;					// Folder
              'N',; 				//X3_PYME
			'Data inicial de Desc Fx Evento'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B63_DTFDPF")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B63_DTFDPF"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B63_DTFDPF"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B63",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B63_DTFDPF",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Final",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data final Desc Fx Evento",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               'M->B63_DTFDPI <= M->B63_DTFDPF .Or. Empty(M->B63_DTFDPF)',;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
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
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                	// Folder
              'N',; 				//X3_PYME
			'Data final de Desc Fx Evento'	})	//X3_HELP
               
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B63_CODINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B63_CODINT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B63_CODINT"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B63",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B63_CODINT",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               "Operadora",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Operadora",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@R !.!!!",;			// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "€",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "S",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
            'N',; 				//X3_PYME
			'Operadora'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B63_CODRDA"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B63_CODRDA"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B63_CODRDA"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B63",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B63_CODRDA",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               "Cod. RDA",;	   		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. RDA",;			// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
              'N',; 				//X3_PYME
			'Cod. RDA'	})	//X3_HELP


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B63_CODTAB")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B63_CODTAB"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B63_CODTAB"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B63",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B63_CODTAB",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               "Cod Tabela",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod Tabela",;  		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;		   			// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "€",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "S",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Cod Tabela'	})	//X3_HELP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B64..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
SX3->(DbSetOrder(1))
SX3->(MsSeek("B64"+"ZZ",.T.))
SX3->(DbSkip(-1)) 

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B64"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00" 	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B64_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B64_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B64_FILIAL"' + CHR(13) + CHR(10)
EndIf    
	aAdd(aSX3,{"B64",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B64_FILIAL",;       // Campo
               "C",;                // Tipo
               FWSIZEFILIAL(),;		// Tamanho
               0,;                  // Decimal
               "Filial",;			// Titulo
               "Sucursal",;			// Titulo SPA
               "Branch",;           // Titulo ENG
               "Filial do Sistema",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;  // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               " ",;                // Check
               " ",;                // Trigger
               " ",;                // Propri
               "N",;                // Browse
               " ",;                // Visual
               "",;                 // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
            	'',; 				//X3_CBOXSPA
				'',; 				//X3_CBOXENG
   				'',; 				//X3_PICTVAR
				'',;				 //X3_WHEN
				'',; 				//X3_INIBRW
				'033',; 			//X3_GRPSXG
				'',; 				//X3_FOLDER
				'N',; 				//X3_PYME
			'Filial do Sistema'})	//X3_HELP
             
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B64_CODPAD")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B64_CODPAD"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B64_CODPAD"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B64",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B64_CODPAD",;       // Campo
               "C",;                // Tipo
               2,;					// Tamanho
               0,;                  // Decimal
               "Cod. Tab.",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Codigo Tabela padrão",;   			// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'BR4->(ExistCpo("BR4",M->B64_CODPAD,1))',;		// Valid
               cFilUsa,;  			// Usado
               'GETMV("MV_PLSTBPD") ',; // Relacao
               "B41PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
                'N',; 				//X3_PYME
			'Codigo Tabela padrão'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B64_PROINI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B64_PROINI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B64_PROINI"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B64",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B64_PROINI",;       // Campo
               "C",;                // Tipo
               16,;					// Tamanho
               0,;                  // Decimal
               "Cd. Proc. De",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. procedimento de",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'BR8->(ExistCpo("BR8",M->B64_CODPAD+M->B64_PROINI,1))',;// Valid
               cFilUsa,;  			// Usado
               "",;                 // Relacao
               "BQ8PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               'N',; 				//X3_PYME
			'Cod. procedimento de'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B64_PROFIM")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B64_PROFIM"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B64_PROFIM"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B64",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B64_PROFIM",;       // Campo
               "C",;                // Tipo
               16,;					// Tamanho
               0,;                  // Decimal
               "Cd. Proc. Ate",;	// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. procedimento até",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'BR8->(ExistCpo("BR8",M->B64_CODPAD+M->B64_PROFIM,1))',;// Valid
               cFilUsa,;  			// Usado
               '',;                 // Relacao
               "BQ8PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
                'N',; 				//X3_PYME
			'Cod. procedimento até'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B64_PERDES")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B64_PERDES"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B64_PERDES"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B64",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B64_PERDES",;       // Campo
               "N",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "% Desconto",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Percentual de desconto",;	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@E 999",;			// Picture
               'M->B64_PERDES <= 100',;// Valid
               cFilUsa,;            // Usado
               "0",;                // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                	// Folder
                'N',; 				//X3_PYME
			'Percentual de desconto'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B64_DTFDPI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B64_DTFDPI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B64_DTFDPI"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B64",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B64_DTFDPI",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Inicial",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data inicial Desc Fx Evento",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               'M->B64_DTFDPI <= M->B64_DTFDPF .Or. Empty(M->B64_DTFDPF)',;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;					// Folder
               'N',; 				//X3_PYME
			'Data inicial de Desc Fx Evento'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B64_DTFDPF")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B64_DTFDPF"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B64_DTFDPF"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B64",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B64_DTFDPF",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Final",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data final Desc Fx Evento",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               'M->B64_DTFDPI <= M->B64_DTFDPF .Or. Empty(M->B64_DTFDPF)',;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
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
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Data final de Desc Fx Evento'	})	//X3_HELP
               
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B64_CODINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B64_CODINT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B64_CODINT"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B64",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B64_CODINT",;       // Campo
               "C",;                // Tipo
               4,;					// Tamanho
               0,;                  // Decimal
               "Operadora",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Operadora",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@R !.!!!",;			// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "€",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "S",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
              'N',; 				//X3_PYME
			'Operadora'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B64_CODRDA"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B64_CODRDA"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B64_CODRDA"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B64",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B64_CODRDA",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               "Cod. RDA",;	   		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. RDA",;			// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Cod. RDA'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B64_CODTAB")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B64_CODTAB"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B64_CODTAB"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B64",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B64_CODTAB",;       // Campo
               "C",;                // Tipo
               3,;					// Tamanho
               0,;                  // Decimal
               "Cod Tabela",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod Tabela",;  		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;		   			// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "€",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "S",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
                'N',; 				//X3_PYME
			'Cod Tabela'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B64_CODPRO")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B64_CODPRO"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B64_CODPRO"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B64",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B64_CODPRO",;       // Campo
               "C",;                // Tipo
               16,;					// Tamanho
               0,;                  // Decimal
               "Procedimento",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Procedimento",;  	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;		   			// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "€",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "S",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			'Procedimento'	})	//X3_HELP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do campo BA0_CODIGO na tabela BSO para incluir chave unica.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
SX3->(DbSetOrder(1))
// Organizo a ordem dos campos
If SX3->(MsSeek("BS0"+"01",.T.)) .And. AllTrim(SX3->X3_CAMPO) != "BS0_CODIGO"
	cOrdem := "01"
	While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BS0"
		cOrdem := Soma1(cOrdem,2)
		RecLock("SX3",.F.)
			SX3->X3_ORDEM := cOrdem
		dbCommit()
		MsUnLock()
		SX3->(DbSkip())		
	EndDo
EndIf

cOrdem := "01"       

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BS0_CODIGO"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BS0_CODIGO"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BS0_CODIGO"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "BS0",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BS0_CODIGO",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               "Codigo",;			// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Codigo",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               "",;                 // Valid
               cFilUsa,;  			// Usado
               'GetSx8Num("BS0","BS0_CODIGO")',;// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "S",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "1",;              	// Folder
                'N',; 				//X3_PYME
			'Codigo'	})	//X3_HELP                    


SX3->(DbSetOrder(2))
If SX3->(MsSeek("BDT_MES")) 
	SX3->(RecLock("SX3",.F.))
		SX3->X3_VALID := 'M->BDT_MES >= "01" .And. M->BDT_MES <= "12"'
   	SX3->(MsUnLock())
	cTexto += 'Foi alterado o VALID do campo "BDT_MES"' + CHR(13) + CHR(10) 
EndIf

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BDT_DATINI")) 
	SX3->(RecLock("SX3",.F.))
		SX3->X3_TRIGGER := 'S'
   		SX3->X3_VALID   := 'PLSA265DTI(M->BDT_ANO,M->BDT_MES,M->BDT_DATINI) '
   	SX3->(MsUnLock())
	cTexto += 'Foi alterado o VALID do campo "BDT_DATINI"' + CHR(13) + CHR(10) 
EndIf

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BDT_DATFIN")) 
	SX3->(RecLock("SX3",.F.))
		SX3->X3_VALID := 'dtos(M->BDT_DATFIN) >= dtos(M->BDT_DATINI)'
   	SX3->(MsUnLock())
	cTexto += 'Foi alterado o VALID do campo "BDT_DATFIN"' + CHR(13) + CHR(10) 
EndIf 

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BCI_DATREC")) 
	SX3->(RecLock("SX3",.F.))
		SX3->X3_VALID := 'PLSVDTRPEG(M->BCI_DATREC,M->BCI_CODOPE,M->BCI_CODRDA,M->BCI_TIPGUI)'
   	SX3->(MsUnLock())
	cTexto += 'Foi alterado o VALID do campo "BCI_DATREC"' + CHR(13) + CHR(10) 
EndIf 
                                            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos da tabela recém criada B75..³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(MsSeek("B75"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B75"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00" 	
EndIf				

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B75_FILIAL")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B75_FILIAL"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B75_FILIAL"' + CHR(13) + CHR(10)
EndIf    
	aAdd(aSX3,{"B75",;  				// Arquivo
               cOrdem,;            		// Ordem
               "B75_FILIAL",;       	// Campo
               "C",;                	// Tipo
               FWSIZEFILIAL(),;			// Tamanho
               0,;            			// Decimal
               "Filial",;				// Titulo
               "Sucursal",;				// Titulo SPA
               "Branch",;    	        // Titulo ENG
               "Filial do Sistema",;	// Descricao
               "",;         			// Descricao SPA
               "",;         	  		// Descricao ENG
               "@!",;					// Picture
               "",;                 	// Valid
               "€€€€€€€€€€€€€€€",;  	// Usado
               "",;             	    // Relacao
               "",;						// F3
               cFilNiv,;	            // Nivel
               "þA",;	            	// Reserv
               " ",;                	// Check
               " ",;            	    // Trigger
               " ",;        	        // Propri
               "N",;    	            // Browse
               " ",;	                // Visual
               "",;                 	// Context
               "",;             	    // Obrigat
               "",;         	        // VldUser
               "",;	    				// CBox
               '',; 					//X3_CBOXSPA
			   '',; 					//X3_CBOXENG
   			   '',; 					//X3_PICTVAR
			   '',;					 	//X3_WHEN
			   '',; 					//X3_INIBRW
			   '033',;	 				//X3_GRPSXG
			   '',; 					//X3_FOLDER
			   'N',; 					//X3_PYME
			   'Filial do Sistema'})	//X3_HELP


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B75_CODIGO"))
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B75_CODIGO"' + CHR(13) + CHR(10)
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B75_CODIGO"' + CHR(13) + CHR(10)
EndIf
   aAdd(aSX3,{ "B75",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B75_CODIGO",;       // Campo
               "C",;                // Tipo
               6,;					// Tamanho
               0,;                  // Decimal
               "Codigo",;			// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Codigo",;   		// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;				// Picture
               "",;                 // Valid
               "€€€€€€€€€€€€€€€",;	// Usado
               '',;					// Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               "þA",;            	// Reserv
               "",;                 // Check
               "",;                 // Trigger
               "",;                	// Propri
               "N",;                // Browse
               "V",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                	// CBox SPA
               "",;                	// CBox ENG
               "",;                	// PictVar
               "",;                	// When
               "",;                	// IniBrw
               "",;                	// SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			   'Codigo'	})			//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B75_CODINT")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B75_CODINT"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B75_CODINT"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B75",;  					// Arquivo
               cOrdem,;            			// Ordem
               "B75_CODINT",;       		// Campo
               "C",;                		// Tipo
               4,;							// Tamanho
               0,;                 			// Decimal
               "Operadora",;				// Titulo
               "Operadora",;         		// Titulo SPA
               "Operadora",;           		// Titulo ENG
               "Operadora",;   				// Descricao
               "Operadora",;         		// Descricao SPA
               "Operadora",;           		// Descricao ENG
               "@R !.!!!",;					// Picture
               "",;                			// Valid
               "€€€€€€€€€€€€€€ ",;			// Usado
               'PLSINTPAD()',;				// Relacao
               "",;							// F3
               cFilNiv,;     		        // Nivel
               "€",;            			// Reserv
               "",;       			        // Check
               "",;                 		// Trigger
               "",;         		       	// Propri
               "S",;		                // Browse
               "V",;                		// Visual
               "R",;        		        // Context
               "",; 		                // Obrigat
               "",;                			// VldUser
               "",;	    					// CBox
               "",;			               	// CBox SPA
               "",;                			// CBox ENG
               "",;             		   	// PictVar
               "",;     		           	// When
               "",;		                	// IniBrw
               "",;                			// SXG
               "",;         		       	// Folder
               'N',;		 				//X3_PYME
			   'Codigo da Operadora'	})	//X3_HELP 
			
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B75_CODPAD")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B75_CODPAD"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B75_CODPAD"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B75",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B75_CODPAD",;       // Campo
               "C",;                // Tipo
               2,;					// Tamanho
               0,;                  // Decimal
               "Cd. Tab. Pd.",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Codigo Tabela Padrao",;   			// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'BR4->(ExistCpo("BR4",M->B75_CODPAD,1))',;		// Valid
               cFilUsa,;  			// Usado
               'GETMV("MV_PLSTBPD") ',; // Relacao
               "B41PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
              'N',; 				//X3_PYME
			  'Codigo Tabela Padrao'	})	//X3_HELP


SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B75_PROINI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B75_PROINI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B75_PROINI"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B75",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B75_PROINI",;       // Campo
               "C",;                // Tipo
               16,;					// Tamanho
               0,;                  // Decimal
               "Cd. Proc. De",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. procedimento de",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@!",;					// Picture
               'BR8->(ExistCpo("BR8",M->B75_CODPAD+M->B75_PROINI,1))',;// Valid
               cFilUsa,;  			// Usado
               "",;                 // Relacao
               "B75PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;                	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
              'N',; 				//X3_PYME
			  'Cod. procedimento de'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B75_PROFIM")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B75_PROFIM"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B75_PROFIM"' + CHR(13) + CHR(10) 
EndIf
   aAdd(aSX3,{ "B75",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B75_PROFIM",;       // Campo
               "C",;                // Tipo
               16,;					// Tamanho
               0,;                  // Decimal
               "Cd. Proc. Ate",;	// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Cod. procedimento até",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "",;					// Picture
               'BR8->(ExistCpo("BR8",M->B75_CODPAD+M->B75_PROFIM,1))',;// Valid
               cFilUsa,;  			// Usado
               '',;                 // Relacao
               "B75PLS",;			// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;               	// Obrigat
               "",;                 // VldUser
               "",;	    			// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;                 // When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               'N',; 				//X3_PYME
			   'Cod. procedimento até'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B75_PERDES")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B75_PERDES"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B75_PERDES"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B75",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B75_PERDES",;       // Campo
               "N",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "% Desconto",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Percentual de desconto",;	// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@E 999",;			// Picture
               'M->B75_PERDES <= 100',;// Valid
               cFilUsa,;            // Usado
               "0",;                // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;               	// Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                	// Folder
              'N',; 				//X3_PYME
			  'Percentual de desconto'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B75_DTFDPI")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B75_DTFDPI"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B75_DTFDPI"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B75",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B75_DTFDPI",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Inicial",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data inicial Desc Fx Evento",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               'M->B75_DTFDPI <= M->B75_DTFDPF .Or. Empty(M->B75_DTFDPF)',;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
               "",;					// F3
               cFilNiv,;            // Nivel
               cFilRes,;            // Reserv
               "",;                 // Check
               "",;                 // Trigger
               "S",;                // Propri
               "N",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "€",;               	// Obrigat
               "",;                 // VldUser
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;					// Folder
              'N',; 				//X3_PYME
		      'Data inicial de Desc Fx Evento'	})	//X3_HELP

SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("B75_DTFDPF")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "B75_DTFDPF"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "B75_DTFDPF"' + CHR(13) + CHR(10) 
EndIf   
   aAdd(aSX3,{ "B75",;  			// Arquivo
               cOrdem,;            	// Ordem
               "B75_DTFDPF",;       // Campo
               "D",;                // Tipo
               08,;                 // Tamanho
               0,;                  // Decimal
               "Data Final",;		// Titulo
               "",;         		// Titulo SPA
               "",;           		// Titulo ENG
               "Data final Desc Fx Evento",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@D",;				// Picture
               'M->B75_DTFDPI <= M->B75_DTFDPF .Or. Empty(M->B75_DTFDPF)',;// Valid
               cFilUsa,;            // Usado
               "",;                 // Relacao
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
               "",; 				// CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               "",;        			// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                	// Folder
               'N',; 				//X3_PYME
			   'Data final de Desc Fx Evento'	})	//X3_HELP
               
ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	 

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
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
next i

RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSX2 ³ Autor ³ Daher				    ³ Data ³ 11/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX2()
LOCAL cPath
LOCAL aSX2           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSX2	         := .F.
LOCAL cTexto         := ''
LOCAL cAlias         := ''

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO" }

DbSelectarea("SX2")                                                                                    
SX2->( DbSetOrder(1) )     
SX2->( MsSeek("BA1") )
cPath := SX2->X2_PATH

aAdd(aSX2,{	"BXT",;								// Chave
			cPath,;								// Path
			"BXT"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Data de Pagamento",;              //
			"Data de Pagamento",;	    		// Nome Espanhol
			"Data de Pagamento",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo
			"C",;								// ModoUn
			"C",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"BXT_FILIAL+BXT_CODINT+BXT_ANO+BXT_MES+BXT_REEMB",;	// Unico    
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"BXU",;								// Chave
			cPath,;								// Path
			"BXU"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Detalhes da Data de Pagamento",;
			"Detalhes da Data de Pagamento",;	// Nome Espanhol
			"Detalhes da Data de Pagamento",;	// nome ingles
			"",;								// Rotina
			"C",;								// Modo 
			"C",;								// ModoUn
			"C",;								// ModoEmp
			0,;									// Delet
			"",;								// TTS
			"BXU_FILIAL+BXU_CODINT+BXU_ANO+BXU_MES+BXU_REEMB+BXU_NUMDAT",;	// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B59",;								// Chave
			cPath,;								// Path
			"B59"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Majoração",;
			"Majoração",;  						// Nome Espanhol
			"Majoração",;						// nome ingles
			"",;								// Rotina
			"C",;								// Modo   
			"C",;								// ModoUn
			"C",;								// ModoEmp			
			0,;									// Delet
			"",;								// TTS
			"B59_FILIAL+B59_CODIGO+B59_CODINT",;	// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B54",;								// Chave
			cPath,;								// Path
			"B54"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Classe",;
			"Classe",; 			  				// Nome Espanhol
			"Classe",;			  				// nome ingles
			"",;								// Rotina
			"C",;								// Modo  
			"C",;								// ModoUn
			"C",;								// ModoEmp			
			0,;									// Delet
			"",;								// TTS
			"B54_FILIAL+B54_CODIGO",;  			// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B55",;								// Chave
			cPath,;								// Path
			"B55"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Associação",;
			"Associação",; 			 			// Nome Espanhol
			"Associação",;			 			// nome ingles
			"",;								// Rotina
			"C",;								// Modo 
			"C",;								// ModoUn
			"C",;								// ModoEmp			
			0,;									// Delet
			"",;								// TTS
			"B55_FILIAL+B55_CODIGO",;  			// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B56",;								// Chave
			cPath,;								// Path
			"B56"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Classe x Associaçao",;
			"Classe x Associaçao",; 			// Nome Espanhol
			"Classe x Associaçao",;				// nome ingles
			"",;								// Rotina
			"C",;								// Modo   
			"C",;								// ModoUn
			"C",;								// ModoEmp			
			0,;									// Delet
			"",;								// TTS
			"B56_FILIAL+B56_CODASS+B56_CLASSE",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B57",;								// Chave
			cPath,;								// Path
			"B57"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Desc Faixa x Classe x Assoc.",;
			"Desc Faixa x Classe x Assoc.",; 	// Nome Espanhol
			"Desc Faixa x Classe x Assoc.",;	// nome ingles
			"",;								// Rotina
			"C",;								// Modo   
			"C",;								// ModoUn
			"C",;								// ModoEmp			
			0,;									// Delet
			"",;								// TTS
			"B57_FILIAL+B57_CODASS+B57_CLASSE+B57_SEQUEN",;// Unico                                                  
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B58",;								// Chave
			cPath,;								// Path
			"B58"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Desc Faixa x Loca Atend.",;
			"Desc Faixa x Loca Atend.",;   		// Nome Espanhol
			"Desc Faixa x Loca Atend.",;   		// nome ingles
			"",;								// Rotina
			"C",;								// Modo   
			"C",;								// ModoUn
			"C",;								// ModoEmp			
			0,;									// Delet
			"",;								// TTS
			"B58_FILIAL+B58_CODIGO+B58_CODINT+B58_CODLOC+B58_CODPAD+B58_PROINI+B58_PROFIM+STR(B58_PERDES)+DTOS(B58_DTFDPI)",;								// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B60",;								// Chave
			cPath,;								// Path
			"B60"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Desc Faixa x Produto.",;
			"Desc Faixa x Produto.",;   		// Nome Espanhol
			"Desc Faixa x Produto.",;   		// nome ingles
			"",;								// Rotina
			"C",;								// Modo  
			"C",;								// ModoUn
			"C",;								// ModoEmp			
			0,;									// Delet
			"",;								// TTS
			"B60_FILIAL+B60_CODRDA+B60_CODPLA+B60_VERSAO+B60_SEQUEN",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B61",;								// Chave
			cPath,;								// Path
			"B61"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Produto x RDA",;
			"Produto x RDA",;		   			// Nome Espanhol
			"Produto x RDA",;   				// nome ingles
			"",;								// Rotina
			"C",;								// Modo 
			"C",;								// ModoUn
			"C",;								// ModoEmp			
			0,;									// Delet
			"",;								// TTS
			"B61_FILIAL+B61_CODRDA+B61_CODPLA+B61_VERSAO",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B62",;								// Chave
			cPath,;								// Path
			"B62"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Desc Prod x Unid x U.S",;
			"Desc Prod x Unid x U.S",;			// Nome Espanhol
			"Desc Prod x Unid x U.S",;  		// nome ingles
			"",;								// Rotina
			"C",;								// Modo   
			"C",;								// ModoUn
			"C",;								// ModoEmp			
			0,;									// Delet
			"",;								// TTS
			"B62_FILIAL+B62_CODIGO+B62_SEQUEN",;// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B63",;								// Chave
			cPath,;								// Path
			"B63"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Desc Faixa x Tab Preço",;
			"Desc Faixa x Tab Preço",;			// Nome Espanhol
			"Desc Faixa x Tab Preço",;  		// nome ingles
			"",;								// Rotina
			"C",;								// Modo  
			"C",;								// ModoUn
			"C",;								// ModoEmp			
			0,;									// Delet
			"",;								// TTS
			"",;								// Unico
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"B64",;								// Chave
			cPath,;								// Path
			"B64"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Desc Faixa x Tab Preço x Item",;
			"Desc Faixa x Tab Preço x Item",;	// Nome Espanhol
			"Desc Faixa x Tab Preço x Item",;	// nome ingles
			"",;								// Rotina
			"C",;								// Modo   
			"C",;								// ModoUn
			"C",;								// ModoEmp			
			0,;									// Delet
			"",;								// TTS
			"",;								// Unico   
			"N",;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"BAU",;								// Chave
			NIL,;								// Path
			NIL,;								// Arquivo
			NIL,;
			NIL,;								// Nome Espanhol
			NIL,;								// nome ingles
			NIL,;								// Rotina
			NIL,;								// Modo
			NIL,;								// ModoUn
			NIL,;								// ModoEmp			
			NIL,;								// Delet
			NIL,;								// TTS
			"BAU_FILIAL+BAU_CODIGO",;			// Unico 
			NIL,;								// PYME
			33})								// Modulo

aAdd(aSX2,{	"BS0",;								// Chave
			NIL,;								// Path
			NIL,;								// Arquivo
			NIL,;
			NIL,;								// Nome Espanhol
			NIL,;								// nome ingles
			NIL,;								// Rotina
			NIL,;								// Modo    
			NIL,;								// ModoUn
			NIL,;								// ModoEmp						
			NIL,;								// Delet
			NIL,;								// TTS
			"BS0_FILIAL+BS0_CODIGO",;			// Unico 
			NIL,;								// PYME
			33})								// Modulo			

aAdd(aSX2,{	"B75",;								// Chave
			cPath,;								// Path
			"B75"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Desc Faixa x RDA",;				// Nome
			"Desc Faixa x RDA",;   				// Nome Espanhol
			"Desc Faixa x RDA",;   				// Nome ingles
			"",;								// Rotina
			"C",;								// Modo 
			"C",;								// ModoUn
			"C",;								// ModoEmp						
			0,;									// Delet
			"",;								// TTS
			"B75_FILIAL+B75_CODIGO+B75_CODINT+B75_CODPAD+B75_PROINI+B75_PROFIM+STR(B75_PERDES)+DTOS(B75_DTFDPI)",;// Unico
			"N",;								// PYME
			33})								// Modulo
			
ProcRegua(Len(aSX2))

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
		IncProc("Atualizando Dicionário de Dados...("+aSX2[i,1]+")") 
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := 'As seguintes tabelas foram criadas/alteradas no SX2 : '+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) 
EndIf

Return cTexto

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

//
// Tabela BXT
//
aAdd( aSIX, { ;
	'BXT'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'BXT_FILIAL+BXT_CODINT+BXT_ANO+BXT_MES+BXT_REEMB'						, ; //CHAVE
	'Cd Operadora+Ano+Mes+Reemb+Codigo'										, ; //DESCRICAO
	'Cd Operadora+Ano+Mes+Reemb+Codigo'										, ; //DESCSPA
	'Cd Operadora+Ano+Mes+Reemb+Codigo'										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela BXU
//
aAdd( aSIX, { ;
	'BXU'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'BXU_FILIAL+BXU_CODINT+BXU_ANO+BXU_MES+BXU_REEMB+BXU_NUMDAT'			, ; //CHAVE
	'OPERADORA+ANO+MES+REEMBOLSO+Codigo+NumData'							, ; //DESCRICAO
	'OPERADORA+ANO+MES+REEMBOLSO+Codigo+NumData'							, ; //DESCSPA
	'OPERADORA+ANO+MES+REEMBOLSO+Codigo+NumData'							, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'BXU'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'BXU_FILIAL+BXU_CODINT+BXU_ANO+BXU_MES+DTOS(BXU_DATPAG)'						, ; //CHAVE
	'OPERADORA+ANO+MES+DataPag'						 						, ; //DESCRICAO
	'OPERADORA+ANO+MES+DataPag'												, ; //DESCSPA
	'OPERADORA+ANO+MES+DataPag'												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'BXU'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'BXU_FILIAL+BXU_CODINT+DTOS(BXU_DATPAG)+BXU_REEMB'						, ; //CHAVE
	'OPERADORA+DataPag+Reembolso'			 								, ; //DESCRICAO
	'OPERADORA+DataPag+Reembolso'											, ; //DESCSPA
	'OPERADORA+DataPag+Reembolso'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ
							
//
// Tabela BCI
//
aAdd( aSIX, { ;
	'BCI'																	, ; //INDICE
	'8'																		, ; //ORDEM
	'BCI_FILIAL+BCI_OPERDA+BCI_CODRDA+BCI_ANO+BCI_MES+BCI_TIPO+BCI_SITUAC+BCI_TIPGUI+BCI_CODLDP+BCI_LOTGUI', ; //CHAVE
	'OpeRDA+RDA+Ano+Mes+Tipo+Situac+TipGuia+Local+LotGuia+DatPagto'			, ; //DESCRICAO
	'OpeRDA+RDA+Ano+Mes+Tipo+Situac+TipGuia+Local+LotGuia+DatPagto'			, ; //DESCSPA
	'OpeRDA+RDA+Ano+Mes+Tipo+Situac+TipGuia+Local+LotGuia+DatPagto'			, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela BCI
//
aAdd( aSIX, { ;
	'BCI'																	, ; //INDICE
	'9'																		, ; //ORDEM
	'BCI_FILIAL+BCI_OPERDA+BCI_CODRDA+BCI_ANO+BCI_MES+BCI_TIPO+BCI_SITUAC+BCI_TIPGUI+BCI_CODLDP+DtoS(BCI_DATPAG)', ; //CHAVE
	'OpeRDA+RDA+Ano+Mes+Tipo+Situac+TipGuia+Local+DatPagto'					, ; //DESCRICAO
	'OpeRDA+RDA+Ano+Mes+Tipo+Situac+TipGuia+Local+DatPagto'					, ; //DESCSPA
	'OpeRDA+RDA+Ano+Mes+Tipo+Situac+TipGuia+Local+DatPagto'					, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
		
//
// Tabela B59
//
aAdd( aSIX, { ;
	'B59'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B59_FILIAL+B59_CODIGO+B59_CODINT', 									; //CHAVE
	'Codigo+Operadora'				  										, ; //DESCRICAO
	'Codigo+Operadora'				  										, ; //DESCSPA
	'Codigo+Operadora'				  										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela B54
//
aAdd( aSIX, { ;
	'B54'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B54_FILIAL+B54_CODIGO', 												; //CHAVE
	'Codigo'				  												, ; //DESCRICAO
	'Codigo'				  												, ; //DESCSPA
	'Codigo'				  												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela B55
//
aAdd( aSIX, { ;
	'B55'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B55_FILIAL+B55_CODIGO', 												; //CHAVE
	'Codigo'				  												, ; //DESCRICAO
	'Codigo'				  												, ; //DESCSPA
	'Codigo'				  												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela B56
//
aAdd( aSIX, { ;
	'B56'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B56_FILIAL+B56_CODASS+B56_CLASSE', 									; //CHAVE
	'Associação+classe'				  										, ; //DESCRICAO
	'Associação+classe'				  										, ; //DESCSPA
	'Associação+classe'				  										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela B57
//
aAdd( aSIX, { ;
	'B57'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B57_FILIAL+B57_CODASS+B57_CLASSE+B57_SEQUEN', 							; //CHAVE
	'Associacao+Classe+Sequencia'	  										, ; //DESCRICAO
	'Associacao+Classe+Sequencia'	  										, ; //DESCSPA
	'Associacao+Classe+Sequencia'	  										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela B58
//
aAdd( aSIX, { ;
	'B58'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B58_FILIAL+B58_CODIGO+B58_CODINT+B58_CODLOC', 							; //CHAVE
	'Codigo+Operadora+Localizacao'	  										, ; //DESCRICAO
	'Codigo+Operadora+Localizacao'	  										, ; //DESCSPA
	'Codigo+Operadora+Localizacao'	  										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela B60
//
aAdd( aSIX, { ;
	'B60'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B60_FILIAL+B60_CODRDA+B60_CODPLA+B60_VERSAO+B60_SEQUEN', 				; //CHAVE
	'RDA+Plano+Versao+Sequencia'	  										, ; //DESCRICAO
	'RDA+Plano+Versao+Sequencia'	  										, ; //DESCSPA
	'RDA+Plano+Versao+Sequencia'	  										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela B61
//
aAdd( aSIX, { ;
	'B61'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B61_FILIAL+B61_CODRDA+B61_CODPLA+B61_VERSAO', 							; //CHAVE
	'Codigo+Versao'	  								   						, ; //DESCRICAO
	'Codigo+Versao'	  														, ; //DESCSPA
	'Codigo+Versao'	  														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela B62
//
aAdd( aSIX, { ;
	'B62'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B62_FILIAL+B62_CODIGO+B62_SEQUEN',   									; //CHAVE
	'Codigo+Sequencia'	  							   						, ; //DESCRICAO
	'Codigo+Sequencia'	  													, ; //DESCSPA
	'Codigo+Sequencia'	  													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela B63
//
aAdd( aSIX, { ;
	'B63'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B63_FILIAL+B63_CODINT+B63_CODRDA+B63_CODTAB',   						; //CHAVE
	'Operadora+RDA+Tabela'	  						   						, ; //DESCRICAO
	'Operadora+RDA+Tabela'	  												, ; //DESCSPA
	'Operadora+RDA+Tabela'	  												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela B64
//
aAdd( aSIX, { ;
	'B64'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B64_FILIAL+B64_CODINT+B64_CODRDA+B64_CODTAB+B64_CODPRO'				,; //CHAVE
	'Operadora+RDA+Tabela+Procedimento'				   						, ; //DESCRICAO
	'Operadora+RDA+Tabela+Procedimento'										, ; //DESCSPA
	'Operadora+RDA+Tabela+Procedimento'										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ


//
// Tabela B75
//
aAdd( aSIX, { ;
	'B75'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B75_FILIAL+B75_CODIGO+B75_CODINT+B75_CODPAD+B75_PROINI+B75_PROFIM+STR(B75_PERDES)+DTOS(B75_DTFDPI)', ; //CHAVE
	'Codigo+Operadora'				  										, ; //DESCRICAO
	'Codigo+Operadora'														, ; //DESCSPA
	'Codigo+Operadora'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
	
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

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
				cAlias += aSIX[i,1]+CHR(13)+CHR(10)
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
		IncProc("Atualizando índices...") 
	EndIf
Next i

If lSix
	cTexto += "Índices atualizados  : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) 
EndIf

Return(cTexto) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXB ³ Autor ³ Luciano Aparecido		³ Data ³ 22/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao das consultas SXB	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ 				                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}


aAdd(aSXB,{	"PLSDPG",; 		//XB_ALIAS 			
			'1',;			// XB_TIPO
			'01',;			// XB_SEQ
			'DB',;			// XB_COLUNA
			"Calendario Pagamento",;	// XB_DESCRI  
			"Calendario Pagamento",;	// XB_DESCSPA 
			"Calendario Pagamento",;	// XB_DESCENG 
			'BDT',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"PLSDPG",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
	   		"Operadora+ano+Mes",;// XB_DESCRI 
			"Operadora+ano+Mes",;// XB_DESCSPA 
			"Operadora+ano+Mes",;// XB_DESCENG 
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM
			
aAdd(aSXB,{	"PLSDPG",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
	   		"Operadora",;			// XB_DESCRI 
			"Operadora",;			// XB_DESCSPA 
			"Operadora",;			// XB_DESCENG 
			'BDT_CODINT',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"PLSDPG",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
	   		"Ano",;			// XB_DESCRI 
			"Ano",;			// XB_DESCSPA 
			"Ano",;			// XB_DESCENG 
			'BDT_ANO',;		// XB_CONTEM
			''})			//XB_WCONTEM 
			
aAdd(aSXB,{	"PLSDPG",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'03',;			// XB_COLUNA
	   		"Mes",;			// XB_DESCRI 
			"Mes",;			// XB_DESCSPA 
			"Mes",;			// XB_DESCENG 
			'BDT_MES',;		// XB_CONTEM
			''})			//XB_WCONTEM 

aAdd(aSXB,{	"PLSDPG",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'04',;			// XB_COLUNA
	   		"Data Inicial",;			// XB_DESCRI 
			"Data Inicial",;			// XB_DESCSPA 
			"Data Inicial",;			// XB_DESCENG 
			'BDT_DATINI',;// XB_CONTEM
			''})			//XB_WCONTEM 

aAdd(aSXB,{	"PLSDPG",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'05',;			// XB_COLUNA
	   		"Data Final",;			// XB_DESCRI 
			"Data Final",;			// XB_DESCSPA 
			"Data Final",;			// XB_DESCENG 
			'BDT_DATFIN',;// XB_CONTEM
			''})			//XB_WCONTEM 
			
aAdd(aSXB,{	"PLSDPG",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'06',;			// XB_COLUNA
	   		"Num Data",;			// XB_DESCRI 
			"Num Data",;			// XB_DESCSPA 
			"Num Data",;			// XB_DESCENG 
			'BDT_CODDAT',;// XB_CONTEM
			''})			//XB_WCONTEM 

aAdd(aSXB,{	"PLSDPG",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'07',;			// XB_COLUNA
	   		"Data de Pgto",;			// XB_DESCRI 
			"Data de Pgto",;			// XB_DESCSPA 
			"Data de Pgto",;			// XB_DESCENG 
			'BDT_DATPAG',;// XB_CONTEM
			''})			//XB_WCONTEM 
			
aAdd(aSXB,{	"PLSDPG",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'08',;			// XB_COLUNA
	   		"RDA",;			// XB_DESCRI 
			"RDA",;			// XB_DESCSPA 
			"RDA",;			// XB_DESCENG 
			'BDT_CODRDA',;// XB_CONTEM
			''})			//XB_WCONTEM 
						
aAdd(aSXB,{	"PLSDPG",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BDT->BDT_CODDAT',;	// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"PLSDPG",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BDT->BDT_DATPAG',;	// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"PLSDPG",; 		//XB_ALIAS 			
			'6',;			// XB_TIPO
			'01',;			// XB_SEQ
			'',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BDT->BDT_DATINI<=M->BCI_DATREC .And. BDT->BDT_DATFIN>=M->BCI_DATREC .And.BDT->BDT_ANO==M->BCI_ANO .And. BDT->BDT_MES==M->BCI_MES .And. !Empty(M->BCI_TIPGUI) .And. IIF(M->BCI_TIPGUI=="04",BDT->BDT_REEMB=="1",BDT->BDT_REEMB=="0")',;	// XB_CONTEM
			''})			//XB_WCONTEM
			
aAdd(aSXB,{	"PLSVIG",; 		//XB_ALIAS 			
			'1',;			// XB_TIPO
			'01',;			// XB_SEQ
			'DB',;			// XB_COLUNA
			"Vigencias Pagamento",;	// XB_DESCRI  
			"Vigencias Pagamento",;	// XB_DESCSPA 
			"Vigencias Pagamento",;	// XB_DESCENG 
			'BXU',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"PLSVIG",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
	   		"Operadora+ano+Mes+Reemb",;// XB_DESCRI 
			"Operadora+ano+Mes+Reemb",;// XB_DESCSPA 
			"Operadora+ano+Mes+Reemb",;// XB_DESCENG 
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM
			
aAdd(aSXB,{	"PLSVIG",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
	   		"Operadora",;			// XB_DESCRI 
			"Operadora",;			// XB_DESCSPA 
			"Operadora",;			// XB_DESCENG 
			'BXU_CODINT',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"PLSVIG",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
	   		"Ano",;			// XB_DESCRI 
			"Ano",;			// XB_DESCSPA 
			"Ano",;			// XB_DESCENG 
			'BXU_ANO',;		// XB_CONTEM
			''})			//XB_WCONTEM 
			
aAdd(aSXB,{	"PLSVIG",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'03',;			// XB_COLUNA
	   		"Mes",;			// XB_DESCRI 
			"Mes",;			// XB_DESCSPA 
			"Mes",;			// XB_DESCENG 
			'BXU_MES',;		// XB_CONTEM
			''})			//XB_WCONTEM 
			
aAdd(aSXB,{	"PLSVIG",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'04',;			// XB_COLUNA
	   		"Reembolso",;			// XB_DESCRI 
			"Reembolso",;			// XB_DESCSPA 
			"Reembolso",;			// XB_DESCENG 
			'IIF(BXU->BXU_REEMB=="0","Nao","Sim")',;// XB_CONTEM
			''})			//XB_WCONTEM  

aAdd(aSXB,{	"PLSVIG",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'05',;			// XB_COLUNA
	   		"Num Data",;			// XB_DESCRI 
			"Num Data",;			// XB_DESCSPA 
			"Num Data",;			// XB_DESCENG 
			'BXU_NUMDAT',;// XB_CONTEM
			''})			//XB_WCONTEM 

aAdd(aSXB,{	"PLSVIG",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'06',;			// XB_COLUNA
	   		"Data de Pgto",;			// XB_DESCRI 
			"Data de Pgto",;			// XB_DESCSPA 
			"Data de Pgto",;			// XB_DESCENG 
			'BXU_DATPAG',;// XB_CONTEM
			''})			//XB_WCONTEM 
						
aAdd(aSXB,{	"PLSVIG",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BXU->BXU_NUMDAT',;	// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"PLSVIG",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BXU->BXU_DATPAG',;	// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"PLSVIG",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'03',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BXU->BXU_REEMB',;	// XB_CONTEM
			''})			//XB_WCONTEM
			

aAdd(aSXB,{	"PLSVIG",; 		//XB_ALIAS 			
			'6',;			// XB_TIPO
			'01',;			// XB_SEQ
			'',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BXU->BXU_DATPAG>=M->BDT_DATFIN .And. BXU->BXU_ANO==M->BDT_ANO .And. BXU->BXU_MES==M->BDT_MES .And. Empty(BXU->BXU_DATPRO)',;	// XB_CONTEM
			''})			//XB_WCONTEM


aAdd(aSXB,{	"PLSDAT",; 		//XB_ALIAS 			
			'1',;			// XB_TIPO
			'01',;			// XB_SEQ
			'DB',;			// XB_COLUNA
			"Vigencias Pagamento",;	// XB_DESCRI  
			"Vigencias Pagamento",;	// XB_DESCSPA 
			"Vigencias Pagamento",;	// XB_DESCENG 
			'BXU',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"PLSDAT",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
	   		"Operadora+ano+Mes",;// XB_DESCRI 
			"Operadora+ano+Mes",;// XB_DESCSPA 
			"Operadora+ano+Mes",;// XB_DESCENG 
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM
			
aAdd(aSXB,{	"PLSDAT",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
	   		"Operadora",;			// XB_DESCRI 
			"Operadora",;			// XB_DESCSPA 
			"Operadora",;			// XB_DESCENG 
			'BXU_CODINT',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"PLSDAT",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
	   		"Ano",;			// XB_DESCRI 
			"Ano",;			// XB_DESCSPA 
			"Ano",;			// XB_DESCENG 
			'BXU_ANO',;		// XB_CONTEM
			''})			//XB_WCONTEM 
			
aAdd(aSXB,{	"PLSDAT",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'03',;			// XB_COLUNA
	   		"Mes",;			// XB_DESCRI 
			"Mes",;			// XB_DESCSPA 
			"Mes",;			// XB_DESCENG 
			'BXU_MES',;		// XB_CONTEM
			''})			//XB_WCONTEM 
			
aAdd(aSXB,{	"PLSDAT",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'04',;			// XB_COLUNA
	   		"Num Data",;			// XB_DESCRI 
			"Num Data",;			// XB_DESCSPA 
			"Num Data",;			// XB_DESCENG 
			'BXU_NUMDAT',;// XB_CONTEM
			''})			//XB_WCONTEM 

aAdd(aSXB,{	"PLSDAT",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'05',;			// XB_COLUNA
	   		"Data de Pgto",;			// XB_DESCRI 
			"Data de Pgto",;			// XB_DESCSPA 
			"Data de Pgto",;			// XB_DESCENG 
			'BXU_DATPAG',;// XB_CONTEM
			''})			//XB_WCONTEM 
						
aAdd(aSXB,{	"PLSDAT",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BXU->BXU_DATPAG',;	// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"PLSDAT",; 		//XB_ALIAS 			
			'6',;			// XB_TIPO
			'01',;			// XB_SEQ
			'',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BXU->BXU_ANO==mv_par01 .And. BXU->BXU_MES==mv_par02 .And. Empty(BXU->BXU_DATPRO)',;	// XB_CONTEM
			''})			//XB_WCONTEM

//Diogo 

// Cria a consulta padrao BPSPLS 	
aAdd(aSXB,{"BPSPLS",; 	// Alias
		"1",;			// Tipo
		"01",;			// Sequencia
		"RE",;	   		// Coluna
		"Procedimento",;// Desc Portugues
		"Procedimento",;// Desc Espanhol
		"Procedimento",;// Desc Ingles
		"BR8"})	   		// Contem

aAdd(aSXB,{"BPSPLS",; 	// Alias
		"2",;			// Tipo
		"01",;	   		// Sequencia
		"01",;	   		// Coluna
		"",;   			// Desc Portugues
		"",;	  		// Desc Espanhol
		"",;	  		// Desc Ingles
		"PLSPESPROC(FVBPSPLS(2,'B57','B57DETAIL'),.F.)"})// Contem

aAdd(aSXB,{"BPSPLS",; 	// Alias
		"5",;	   		// Tipo
		"01",;	   		// Sequencia
		"",;	  		// Coluna
		"",;   			// Desc Portugues
		"",;	   		// Desc Espanhol
		"",;	   		// Desc Ingles
		"BR8->BR8_CODPSA"})	// Contem

// Cria a consulta padrao BPVPLS 	
aAdd(aSXB,{"BPVPLS",; 	// Alias
		"1",;			// Tipo
		"01",;			// Sequencia
		"RE",;	   		// Coluna
		"Procedimento",;// Desc Portugues
		"Procedimento",;// Desc Espanhol
		"Procedimento",;// Desc Ingles
		"BR8"})	   		// Contem

aAdd(aSXB,{"BPVPLS",; 	// Alias
		"2",;			// Tipo
		"01",;	   		// Sequencia
		"01",;	   		// Coluna
		"",;   			// Desc Portugues
		"",;	  		// Desc Espanhol
		"",;	  		// Desc Ingles
		"PLSPESPROC(M->B58_CODPAD,.F.)"})// Contem

aAdd(aSXB,{"BPVPLS",; 	// Alias
		"5",;	   		// Tipo
		"01",;	   		// Sequencia
		"",;	  		// Coluna
		"",;   			// Desc Portugues
		"",;	   		// Desc Espanhol
		"",;	   		// Desc Ingles
		"BR8->BR8_CODPSA"})	// Contem  
		
// Cria a consulta padrao BPZPLS 
aAdd(aSXB,{"BPZPLS",; 	// Alias
		"1",;			// Tipo
		"01",;			// Sequencia
		"RE",;	   		// Coluna
		"Procedimento",;// Desc Portugues
		"Procedimento",;	   		// Desc Espanhol
		"Procedimento",;	   		// Desc Ingles
		"BR8"})	   		// Contem

aAdd(aSXB,{"BPZPLS",; 	// Alias
		"2",;			// Tipo
		"01",;	   		// Sequencia
		"01",;	   		// Coluna
		"",;   			// Desc Portugues
		"",;	  		// Desc Espanhol
		"",;	  		// Desc Ingles
		"PLSPESPROC(M->B63_CODPAD,.F.)"})// Contem

aAdd(aSXB,{"BPZPLS",; 	// Alias
		"5",;	   		// Tipo
		"01",;	   		// Sequencia
		"",;	  		// Coluna
		"",;   			// Desc Portugues
		"",;	   		// Desc Espanhol
		"",;	   		// Desc Ingles
		"BR8->BR8_CODPSA"})	// Contem

// Cria a consulta padrao BPWPLS 		
aAdd(aSXB,{"BPWPLS",; 	// Alias
		"1",;			// Tipo
		"01",;			// Sequencia
		"RE",;	   		// Coluna
		"Procedimento",;// Desc Portugues
		"",;	   		// Desc Espanhol
		"",;	   		// Desc Ingles
		"BR8"})	   		// Contem

aAdd(aSXB,{"BPWPLS",; 	// Alias
		"2",;			// Tipo
		"01",;	   		// Sequencia
		"01",;	   		// Coluna
		"",;   			// Desc Portugues
		"",;	  		// Desc Espanhol
		"",;	  		// Desc Ingles
		"PLSPESPROC(FVBPSPLS(2,'B60','B60DETAIL'),.F.)"})// Contem

aAdd(aSXB,{"BPWPLS",; 	// Alias
		"5",;	   		// Tipo
		"01",;	   		// Sequencia
		"",;	  		// Coluna
		"",;   			// Desc Portugues
		"",;	   		// Desc Espanhol
		"",;	   		// Desc Ingles
		"BR8->BR8_CODPSA"})	// Contem 

// Cria a consulta padrao PLSCLA 		
aAdd(aSXB,{"PLSCLA",; 	// Alias
		"1",;	   		// Tipo
		"01",;	   		// Sequencia
		"DB",;	  		// Coluna
		"CLASSES",;   	// Desc Portugues
		"CLASSES",;	   	// Desc Espanhol
		"CLASSES",;	   	// Desc Ingles
		"B56"})   		// Contem    

aAdd(aSXB,{"PLSCLA",; 	// Alias
		"2",;	   		// Tipo
		"01",;	   		// Sequencia
		"01",;	  		// Coluna
		"Associacao+classe",;// Desc Portugues
		"Associacao+classe",;// Desc Espanhol
		"Associacao+classe",;// Desc Ingles
		""})   			// Contem
		
aAdd(aSXB,{"PLSCLA",; 	// Alias
		"4",;	   		// Tipo
		"01",;	   		// Sequencia
		"01",;	  		// Coluna
		"Associacao",;	// Desc Portugues
		"Associacao",;	// Desc Espanhol
		"Associacao",;	// Desc Ingles
		"B56_CODASS"})// Contem

aAdd(aSXB,{"PLSCLA",; 	// Alias
		"4",;	   		// Tipo
		"01",;	   		// Sequencia
		"02",;	  		// Coluna
		"Desc. Assoc.",;	// Desc Portugues
		"Desc. Assoc.",;	// Desc Espanhol
		"Desc. Assoc.",;	// Desc Ingles
		"B56_DESASS"})// Contem

aAdd(aSXB,{"PLSCLA",; 	// Alias
		"4",;	   		// Tipo
		"01",;	   		// Sequencia
		"03",;	  		// Coluna
		"Classe",;// Desc Portugues
		"Classe",;// Desc Espanhol
		"Classe",;// Desc Ingles
		"B56_CLASSE"}) 	// Contem
		
aAdd(aSXB,{"PLSCLA",; 	// Alias
		"4",;	   		// Tipo
		"01",;	   		// Sequencia
		"04",;	  		// Coluna
		"Desc. Classe",;	// Desc Portugues
		"Desc. Classe",;	// Desc Espanhol
		"Desc. Classe",;	// Desc Ingles
		"B56_DESCLA"})	// Contem	
		
aAdd(aSXB,{"PLSCLA",; 	// Alias
		"5",;	   		// Tipo
		"01",;	   		// Sequencia
		"",;	  		// Coluna
		"",;			// Desc Portugues
		"",;			// Desc Espanhol
		"",;			// Desc Ingles
		"B56->B56_CODASS+B56->B56_CLASSE"})// Contem
		
// Cria a consulta padrao BQ4PLS
aAdd(aSXB,{"BQ4PLS",; 	// Alias
		"1",;	   		// Tipo
		"01",;	   		// Sequencia
		"DB",;	  		// Coluna
		"CLASSE",; 		// Desc Portugues
		"CLASSE",;		// Desc Espanhol
		"CLASSE",; 		// Desc Ingles
		"B54"})			// Contem	

aAdd(aSXB,{"BQ4PLS",; 	// Alias
		"2",;	   		// Tipo
		"01",;	   		// Sequencia
		"01",;	  		// Coluna
		"Codigo",; 		// Desc Portugues
		"Codigo",; 		// Desc Espanhol
		"Codigo",; 		// Desc Ingles
		""})	// Contem	
		
aAdd(aSXB,{"BQ4PLS",; 	// Alias
		"4",;	   		// Tipo
		"01",;	   		// Sequencia
		"01",;	  		// Coluna
		"Codigo",;		// Desc Portugues
		"Codigo",; 		// Desc Espanhol
		"Codigo",; 		// Desc Ingles
		"B54_CODIGO"})	// Contem	
		
aAdd(aSXB,{"BQ4PLS",; 	// Alias
		"4",;	   		// Tipo
		"01",;	   		// Sequencia
		"02",;	  		// Coluna
		"Descricao",;	// Desc Portugues
		"Descricao",;	// Desc Espanhol
		"Descricao",;	// Desc Ingles
		"B54_DESCOD"})	// Contem					
		
aAdd(aSXB,{"BQ4PLS",; 	// Alias
		"5",;	   		// Tipo
		"01",;	   		// Sequencia
		"",;	  		// Coluna
		"",;			// Desc Portugues
		"",;			// Desc Espanhol
		"",;			// Desc Ingles
		"B54->B54_CODIGO"})// Contem						

// Cria a consulta padrao BQ5PLS
aAdd(aSXB,{"BQ5PLS",; 	// Alias
		"1",;	   		// Tipo
		"01",;	   		// Sequencia
		"DB",;	  		// Coluna
		"Associação",; 	// Desc Portugues
		"Associação",;	// Desc Espanhol
		"Associação",; 	// Desc Ingles
		"B55"})			// Contem	

aAdd(aSXB,{"BQ5PLS",; 	// Alias
		"2",;	   		// Tipo
		"01",;	   		// Sequencia
		"01",;	  		// Coluna
		"Codigo",; 		// Desc Portugues
		"Codigo",; 		// Desc Espanhol
		"Codigo",; 		// Desc Ingles
		""})	// Contem	
		
aAdd(aSXB,{"BQ5PLS",; 	// Alias
		"4",;	   		// Tipo
		"01",;	   		// Sequencia
		"01",;	  		// Coluna
		"Codigo",;		// Desc Portugues
		"Codigo",; 		// Desc Espanhol
		"Codigo",; 		// Desc Ingles
		"B55_CODIGO"})	// Contem	
		
aAdd(aSXB,{"BQ5PLS",; 	// Alias
		"4",;	   		// Tipo
		"01",;	   		// Sequencia
		"02",;	  		// Coluna
		"Descricao",;	// Desc Portugues
		"Descricao",;	// Desc Espanhol
		"Descricao",;	// Desc Ingles
		"B55_DESCOD"})	// Contem					
		
aAdd(aSXB,{"BQ5PLS",; 	// Alias
		"5",;	   		// Tipo
		"01",;	   		// Sequencia
		"",;	  		// Coluna
		"",;			// Desc Portugues
		"",;			// Desc Espanhol
		"",;			// Desc Ingles
		"B55->B55_CODIGO"})// Contem						

// Cria a consulta padrao BQ6PLS
aAdd(aSXB,{"BQ6PLS",; 	// Alias
		"1",;	   		// Tipo
		"01",;	   		// Sequencia
		"DB",;	  		// Coluna
		"Planos de Saude",;// Desc Portugues
		"Planes de Salud",;// Desc Espanhol
		"Health plans",;// Desc Ingles
		"BI3"})// Contem   

aAdd(aSXB,{"BQ6PLS",; 	// Alias
		"2",;	   		// Tipo
		"01",;	   		// Sequencia
		"01",;	  		// Coluna
		"Codigo",;		// Desc Portugues
		"Codigo",;		// Desc Espanhol
		"Code",;		// Desc Ingles
		""})// Contem

aAdd(aSXB,{"BQ6PLS",; 	// Alias
		"2",;	   		// Tipo
		"02",;	   		// Sequencia
		"02",;	  		// Coluna
		"Descricão",;	// Desc Portugues
		"Descripction",;// Desc Espanhol
		"Description",; // Desc Ingles
		""})// Contem

aAdd(aSXB,{"BQ6PLS",; 	// Alias
		"4",;	   		// Tipo
		"01",;	   		// Sequencia
		"01",;	  		// Coluna
		"Codigo",;		// Desc Portugues
		"Codigo",;		// Desc Espanhol
		"Code",;		// Desc Ingles
		"BI3_CODIGO"})// Contem   

aAdd(aSXB,{"BQ6PLS",; 	// Alias
		"4",;	   		// Tipo
		"01",;	   		// Sequencia
		"02",;	  		// Coluna
		"Versao",;		// Desc Portugues
		"Version",;		// Desc Espanhol
		"Version",;		// Desc Ingles
		"BI3_VERSAO"})// Contem

aAdd(aSXB,{"BQ6PLS",; 	// Alias
		"4",;	   		// Tipo
		"01",;	   		// Sequencia
		"03",;	  		// Coluna
		"Descricao",;	// Desc Portugues
		"Descripction",;// Desc Espanhol
		"Description",;	// Desc Ingles
		"BI3_DESCRI"})	// Contem 
		
aAdd(aSXB,{"BQ6PLS",; 	// Alias
		"4",;	   		// Tipo
		"02",;	   		// Sequencia
		"01",;	  		// Coluna
		"Descricao",;	// Desc Portugues
		"Descripction",;// Desc Espanhol
		"Description",;	// Desc Ingles
		"BI3_DESCRI"})	// Contem 

aAdd(aSXB,{"BQ6PLS",; 	// Alias
		"4",;	   		// Tipo
		"02",;	   		// Sequencia
		"02",;	  		// Coluna
		"Codigo",;		// Desc Portugues
		"Codigo",;		// Desc Espanhol
		"Code",;		// Desc Ingles
		"BI3_CODIGO"})	// Contem

aAdd(aSXB,{"BQ6PLS",; 	// Alias
		"4",;	   		// Tipo
		"02",;	   		// Sequencia
		"03",;	  		// Coluna
		"Versao",;		// Desc Portugues
		"Version",;		// Desc Espanhol
		"Version",;		// Desc Ingles
		"BI3_VERSAO"})// Contem	 
		
aAdd(aSXB,{"BQ6PLS",; 	// Alias
		"5",;	   		// Tipo
		"01",;	   		// Sequencia
		"01",;	  		// Coluna
		"",;			// Desc Portugues
		"",;			// Desc Espanhol
		"",;			// Desc Ingles
		"BI3->BI3_CODIGO"})// Contem
		
aAdd(aSXB,{"BQ6PLS",; 	// Alias
		"5",;	   		// Tipo
		"01",;	   		// Sequencia
		"02",;	  		// Coluna
		"",;			// Desc Portugues
		"",;			// Desc Espanhol
		"",;			// Desc Ingles
		"BI3->BI3_VERSAO"})// Contem

// Cria a consulta padrao BQ7PLS 		
aAdd(aSXB,{"BQ7PLS",; 	// Alias
		"1",;			// Tipo
		"01",;			// Sequencia
		"RE",;	   		// Coluna
		"Procedimento",;// Desc Portugues
		"",;	   		// Desc Espanhol
		"",;	   		// Desc Ingles
		"BR8"})	   		// Contem

aAdd(aSXB,{"BQ7PLS",; 	// Alias
		"2",;			// Tipo
		"01",;	   		// Sequencia
		"01",;	   		// Coluna
		"",;   			// Desc Portugues
		"",;	  		// Desc Espanhol
		"",;	  		// Desc Ingles
		"PLSPESPROC(FVBPSPLS(2,'B62','B62DETAIL'),.F.)"})// Contem

aAdd(aSXB,{"BQ7PLS",; 	// Alias
		"5",;	   		// Tipo
		"01",;	   		// Sequencia
		"",;	  		// Coluna
		"",;   			// Desc Portugues
		"",;	   		// Desc Espanhol
		"",;	   		// Desc Ingles
		"BR8->BR8_CODPSA"})	// Contem

// Cria a consulta padrao BQ8PLS 		
aAdd(aSXB,{"BQ8PLS",; 	// Alias
		"1",;			// Tipo
		"01",;			// Sequencia
		"RE",;	   		// Coluna
		"Procedimento",;// Desc Portugues
		"",;	   		// Desc Espanhol
		"",;	   		// Desc Ingles
		"BR8"})	   		// Contem

aAdd(aSXB,{"BQ8PLS",; 	// Alias
		"2",;			// Tipo
		"01",;	   		// Sequencia
		"01",;	   		// Coluna
		"",;   			// Desc Portugues
		"",;	  		// Desc Espanhol
		"",;	  		// Desc Ingles
		"PLSPESPROC(M->B64_CODPAD,.F.)"})// Contem

aAdd(aSXB,{"BQ8PLS",; 	// Alias
		"5",;	   		// Tipo
		"01",;	   		// Sequencia
		"",;	  		// Coluna
		"",;   			// Desc Portugues
		"",;	   		// Desc Espanhol
		"",;	   		// Desc Ingles
		"BR8->BR8_CODPSA"})	// Contem  
		
// Cria a consulta padrao B75PLS 	
aAdd(aSXB,{"B75PLS",; 	// Alias
		"1",;			// Tipo
		"01",;			// Sequencia
		"RE",;	   		// Coluna
		"Procedimento",;// Desc Portugues
		"Procedimento",;// Desc Espanhol
		"Procedimento",;// Desc Ingles
		"BR8"})	   		// Contem

aAdd(aSXB,{"B75PLS",; 	// Alias
		"2",;			// Tipo
		"01",;	   		// Sequencia
		"01",;	   		// Coluna
		"",;   			// Desc Portugues
		"",;	  		// Desc Espanhol
		"",;	  		// Desc Ingles
		"PLSPESPROC(M->B75_CODPAD,.F.)"})// Contem

aAdd(aSXB,{"B75PLS",; 	// Alias
		"5",;	   		// Tipo
		"01",;	   		// Sequencia
		"",;	  		// Coluna
		"",;   			// Desc Portugues
		"",;	   		// Desc Espanhol
		"",;	   		// Desc Ingles
		"BR8->BR8_CODPSA"})	// Contem  		

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	
	If !MsSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	Endif
	cTexto += aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]+CHR(13)+CHR(10)
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	IncProc("Atualizando dicionário de consultas...") 
Next i

cTexto := "Foram alteradas/criadas as seguintes consultas: "+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10) 

Return( 'SXB : ' + cTexto  + CHR(13) + CHR(10) )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CorBSO   ³ Autor ³ Diogo Ximenes         ³ Data ³ 01/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata a tabela BS0.         								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function CorBS0() 

Local j,nX 	:= 0 
Local aRegs	:= {} 
Local cTexto:=""  
Local cPath	:= "\SYSTEM\"
Local cNome	:= SM0->M0_CODIGO + "0"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para manter o legado, preciso gravar o codigo em registros anteriores da tabela BS0.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("BS0")
If BS0->(FieldPos("BS0_CODIGO")) > 0
	BS0->(DbSetOrder(1))
	While !BS0->(Eof()) 
		If Empty(BS0->BS0_CODIGO)
			cCodigo := StrZero( Val( BS0->(GetSx8Num("BS0","BS0_CODIGO") ) ),06)      			
			RecLock("BS0",.F.)
				BS0->BS0_CODIGO := 	cCodigo
			BS0->(MsUnlock())              
		 	BS0->(ConfirmSX8())	 
	 	EndIf
	 	
	 	BS0->(DbSkip())		
		IncProc("Atualizando Dicionário de Dados...")	
	EndDo 
EndIf

// Alterada BS0 para colocar a chave primaria, tem que ser aqui por causa do codigo
AADD(aRegs,{"BS0",cPath,"BS0"+cNome,"Produto Diferente por Unidade","Producto Diferente Por Unidad","Different product by unit","","C","E","E",00,"","BS0_FILIAL+BS0_CODIGO","N",33,""})

DbSelectArea("SX2")
SX2->(dbSetOrder(1))
lInclui := !DbSeek(aRegs[1,1])

RecLock("SX2", lInclui)
For j:=1 To Len(aRegs[1])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[1,j] := SubStr(aRegs[1,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
    	Loop
    Else
    	FieldPut(j,aRegs[1,j])
	EndIf
Next
MsUnlock()						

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
		Aviso("Atenção!","Ocorreu um erro desconhecido durante a atualização da tabela: "+ aArqUpd[nx] + ". Verifique a integridade do dicionário e da tabela.",{"Continuar"},2)
		cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "+aArqUpd[nx] +CHR(13)+CHR(10)
	EndIf
	dbSelectArea(aArqUpd[nx])
  
Next nX

Return cTexto
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ UPDBLR	ºAutor  ³Diogo Ximenes       ³ Data ³ 01/01/11    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclusao de Registros na tabela BJ2                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ UCM                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDBLR()
Local aBLR := {}
Local cTexto:= ""

PLSSQLEXEC("DELETE FROM "+RetSqlName("BLR")+" WHERE ( BLR_CODLAN = '01' OR BLR_CODLAN = '02' OR BLR_CODLAN = '03' OR BLR_CODLAN = '04' OR BLR_CODLAN = '05' OR BLR_CODLAN = '06' OR BLR_CODLAN = '07' OR BLR_CODLAN = '70' OR BLR_CODLAN = '79' OR BLR_CODLAN = '80' OR BLR_CODLAN = '81' OR BLR_CODLAN = '82' OR BLR_CODLAN = '83' OR BLR_CODLAN = '84' OR BLR_CODLAN = '85' OR BLR_CODLAN = '86' OR BLR_CODLAN = '87' OR BLR_CODLAN = '88' OR BLR_CODLAN = '89' OR BLR_CODLAN = '90' OR BLR_CODLAN = '91' OR BLR_CODLAN = '92' OR BLR_CODLAN = '93' OR BLR_CODLAN = '94' OR BLR_CODLAN = '95' OR BLR_CODLAN = '96' OR BLR_CODLAN = '97' OR BLR_CODLAN = '98' OR BLR_CODLAN = '99' )")

Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","01"},{"BLR_DESCRI","Producao                                   "},{"BLR_SEQUEN","001"},{"BLR_DEBCRE","2"},{"BLR_VERBA","   "},{"BLR_IMG","S4WB005N            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","02"},{"BLR_DESCRI","Debitos mensais fixos                             "},{"BLR_SEQUEN","002"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","S4WB005N            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","03"},{"BLR_DESCRI","Creditos mensais fixos                            "},{"BLR_SEQUEN","003"},{"BLR_DEBCRE","2"},{"BLR_VERBA","   "},{"BLR_IMG","S4WB005N            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","04"},{"BLR_DESCRI","Creditos variaveis                                "},{"BLR_SEQUEN","004"},{"BLR_DEBCRE","2"},{"BLR_VERBA","   "},{"BLR_IMG","S4WB005N            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}})
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","05"},{"BLR_DESCRI","Debitos variaveis                                 "},{"BLR_SEQUEN","005"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","S4WB005N            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","06"},{"BLR_DESCRI","Apontamentos Producao                             "},{"BLR_SEQUEN","006"},{"BLR_DEBCRE","2"},{"BLR_VERBA","   "},{"BLR_IMG","SALARIOS            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","07"},{"BLR_DESCRI","Faixa de Desconto                                 "},{"BLR_SEQUEN","007"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","S4WB005N            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","08"},{"BLR_DESCRI","Faixa de Desconto por procedimento                "},{"BLR_SEQUEN","008"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","S4WB005N            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","70"},{"BLR_DESCRI","Sal Contrib INSS Out Empresas                     "},{"BLR_SEQUEN","970"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","1"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","79"},{"BLR_DESCRI","Prov INSS PJ                                      "},{"BLR_SEQUEN","979"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}})
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","80"},{"BLR_DESCRI","Prov INSS PF                                      "},{"BLR_SEQUEN","980"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}})
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","81"},{"BLR_DESCRI","Cred Prov INSS                                    "},{"BLR_SEQUEN","981"},{"BLR_DEBCRE","2"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","82"},{"BLR_DESCRI","Valor Base INSS                                   "},{"BLR_SEQUEN","982"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","83"},{"BLR_DESCRI","Valor INSS                                        "},{"BLR_SEQUEN","983"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","84"},{"BLR_DESCRI","Valor Base ISS                                    "},{"BLR_SEQUEN","984"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","85"},{"BLR_DESCRI","Valor ISS                                         "},{"BLR_SEQUEN","985"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","86"},{"BLR_DESCRI","Valor Base PIS                                    "},{"BLR_SEQUEN","986"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","87"},{"BLR_DESCRI","Valor PIS                                         "},{"BLR_SEQUEN","987"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","88"},{"BLR_DESCRI","Valor Base COFINS                                 "},{"BLR_SEQUEN","988"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","89"},{"BLR_DESCRI","Valor COFINS                                      "},{"BLR_SEQUEN","989"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","90"},{"BLR_DESCRI","Valor Base CSLL                                   "},{"BLR_SEQUEN","990"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","91"},{"BLR_DESCRI","Valor CSLL                                        "},{"BLR_SEQUEN","991"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","2"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","92"},{"BLR_DESCRI","Valor Base INSS PF                                "},{"BLR_SEQUEN","992"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","1"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","93"},{"BLR_DESCRI","Valor INSS PF                                     "},{"BLR_SEQUEN","993"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","1"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","94"},{"BLR_DESCRI","Valor Base INSS PJ                                "},{"BLR_SEQUEN","994"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","1"},{"BLR_DIRF"," "}})
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","95"},{"BLR_DESCRI","Valor INSS PJ                                     "},{"BLR_SEQUEN","995"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","1"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","96"},{"BLR_DESCRI","Valor Base INSS PJ Filantropicas                  "},{"BLR_SEQUEN","996"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","1"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","97"},{"BLR_DESCRI","Valor INSS PJ Filantropicas                       "},{"BLR_SEQUEN","997"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","1"},{"BLR_DIRF"," "}}) 
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","98"},{"BLR_DESCRI","Valor Base Imposto de Renda                       "},{"BLR_SEQUEN","998"},{"BLR_DEBCRE","3"},{"BLR_VERBA","   "},{"BLR_IMG","DEPEDENTES          "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}})
Aadd(aBLR,{{"BLR_FILIAL",xFilial("BRL")},{"BLR_CODINT","0001"},{"BLR_PROPRI","1"},{"BLR_CODLAN","99"},{"BLR_DESCRI","Imposto de Renda                                  "},{"BLR_SEQUEN","999"},{"BLR_DEBCRE","1"},{"BLR_VERBA","   "},{"BLR_IMG","RESPONSA            "},{"BLR_CONTAB","0"},{"BLR_USO","3"},{"BLR_DIRF"," "}}) 

Processa({|lEnd| PLSLoadAlias("BLR",aBLR,PlsIntPad())},"Processando ","Aguarde",.F.) 
cTexto += "Alterado a tabela BLR"+CHR(13)+CHR(10)
                
Return(cTexto)  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX6  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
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
			"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

DbSelectarea("SX6")
SX6->( DbSetOrder(1) )	

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_PLSDTPG'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Considerar Data de Pagamento na PEG?'			   						, ; //X6_DESCRIC
	'Considerar Data de Pagamento na PEG?'			   						, ; //X6_DSCSPA
	'Considerar Data de Pagamento na PEG?'			   						, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.T.'																	, ; //X6_CONTEUD
	'.F.'																	, ; //X6_CONTSPA
	'.F.'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'N'																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_PLSQTDT'															, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Limite de Data de pagamento por competência.'		  					, ; //X6_DESCRIC
	'Limite de Data de pagamento por competência.'							, ; //X6_DSCSPA
	'Limite de Data de pagamento por competência.'							, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'0'																		, ; //X6_CONTEUD
	'0'																		, ; //X6_CONTSPA
	'0'																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'N'																		} ) //X6_PYME
	
aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_PLSLOTE'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Gerar PEG considerando Numero Lote Guia?'								, ; //X6_DESCRIC
	'Gerar PEG considerando Numero Lote Guia?'								, ; //X6_DSCSPA
	'Gerar PEG considerando Numero Lote Guia?'								, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.T.'																	, ; //X6_CONTEUD
	'.F.'																	, ; //X6_CONTSPA
	'.F.'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'N'																		} ) //X6_PYME

aAdd(aSX6,{ "  ",;								// Filial
			"MV_PLSMAJ",;				   		// Var
			"L",;								// Tipo
			"Valida majoracao?",;				// Desc Portugues
			"Valida majoracao?",;				// Desc Espanhol
			"Valida majoracao?",;		   		// Desc Ingles
			"",;								// Desc1 Portugues
			"",;						   		// Desc1 Espanhol
			"",;						   		// Desc1 Ingles
			"",;						   		// Desc2 Portugues
			"",;						   		// Desc2 Espanhol
			"",;						   		// Desc2 Ingles
			'.F.',;								// Conteudo Portugues
			".F.",;						   		// Conteudo Espanhol
			".F.",;						   		// Conteudo Ingles
			'S'		, ; //X6_PROPRI
   			'N'		} ) //X6_PYME
			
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Diogo Ximenes         ³ Data ³ 25/11/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuHlp()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}
Local cTexto	:= ""

aHlpPor := {}
aAdd( aHlpPor, {'Campo majoração em branco.','Preencha o campo majoração!'} )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PLSA090MAJ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help PLSA090MAJ.' + CRLF

Return (cTexto)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PLSAtuSX7º Autor ³ Microsiga          º Data ³  08/12/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX7 - Gerado por EXPORDIC / Upd. V.4.01 EFS           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX7()
Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )
Local cTexto    := ''

aEstrut := { 'X7_CAMPO', 'X7_SEQUENC', 'X7_REGRA', 'X7_CDOMIN', 'X7_TIPO', 'X7_SEEK', ;
             'X7_ALIAS', 'X7_ORDEM'  , 'X7_CHAVE', 'X7_PROPRI', 'X7_CONDIC' }

//
// Campo BDT_CODRDA
//
aAdd( aSX7, { ;
	'BDT_CODRDA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'""'																	,; //X7_REGRA
	'BDT_DESRDA'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'Empty(M->BDT_CODRDA)'													} ) //X7_CONDIC  
	
	//
// Campo BDT_CODDAT
//
aAdd( aSX7, { ;
	'BDT_CODDAT'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'StoD("")'																,; //X7_REGRA
	'BDT_DATPAG'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'Empty(M->BDT_CODDAT)'													} ) //X7_CONDIC

aAdd( aSX7, { ;
	'BDT_CODDAT'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'""'																	,; //X7_REGRA
	'BDT_REEMB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'Empty(M->BDT_CODDAT)'													} ) //X7_CONDIC
 
aAdd( aSX7, { ;
	'BDT_DATINI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'StoD("")'																	,; //X7_REGRA
	'BDT_DATFIN'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'BCI_CODDAT'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'StoD("")'																	,; //X7_REGRA
	'BCI_DATPAG'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'Empty(M->BCI_CODDAT)'													} ) //X7_CONDIC
						
dbSelectArea( 'SX7' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + '/'
			cTexto += 'Foi incluído o gatilho ' + aSX7[nI][1] + '/' + aSX7[nI][2] + CRLF
		EndIf

		RecLock( 'SX7', .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + '/'
			cTexto += 'Foi alterado o gatilho ' + aSX7[nI][1] + '/' + aSX7[nI][2] + CRLF
		EndIf

		RecLock( 'SX7', .F. )
	EndIf

	For nJ := 1 To Len( aSX7[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
		EndIf
	Next nJ

	dbCommit()
	MsUnLock()
	
Next nI

Return('SX7 : ' + cTexto  + CHR(13) + CHR(10))  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AtuBCM2   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ AtuBCM2												      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                    
Function AtuBCM2()  
Local aTipo     :={"01","02","03"}   
Local aCpoCons  :={"BD5_TIPMAJ","BD6_MAJORA","BD7_MAJORA"}
Local aCpoSADT  :={"BD5_LOTGUI","BD5_TIPMAJ","BD6_MAJORA","BD7_MAJORA"}
Local aCpoInter :={"BE4_TIPMAJ","BD6_MAJORA","BD7_MAJORA"}
Local cTexto    :=""
Local cOpe      := PLSINTPAD() 
Local J
 
If Len(aCpoCons) > 0                     
	For J:=1 to Len(aCpoCons)
		SX3->(DbSetOrder(2))
		If SX3->(MsSeek(aCpoCons[J]))
	      	DbSelectarea("BCM")
			BCM->(DbSetOrder(2))	
			If ! BCM->(MsSeek(xFilial("BMC")+cOpe+aTipo[1]+SUBSTR(aCpoCons[J],1,3)+aCpoCons[J]))
				BCM->(RecLock("BCM",.T.))
				BCM->BCM_FILIAL:= xFilial("BCM")
				BCM->BCM_CODOPE:= cOpe
				BCM->BCM_TIPGUI:= aTipo[1] 
				BCM->BCM_ALIAS:= SUBSTR(aCpoCons[J],1,3) 
				BCM->BCM_ORDEM:= SX3->X3_ORDEM 
				BCM->BCM_CAMPO:= SX3->X3_CAMPO
				BCM->BCM_SOMLEI:= "0"
				BCM->(MsUNLOCK())
			Else
				BCM->(RecLock("BCM",.F.))
				BCM->BCM_SOMLEI:= "1"
				BCM->(MsUNLOCK())
			EndIf
	    EndIf
	Next J
Endif
If Len(aCpoSADT) > 0   
	For J:=1 to Len(aCpoSADT)
		SX3->(DbSetOrder(2))
		If SX3->(MsSeek(aCpoSADT[J]))
	      	DbSelectarea("BCM")
			BCM->(DbSetOrder(2))	
			If ! BCM->(MsSeek(xFilial("BMC")+cOpe+aTipo[2]+SUBSTR(aCpoSADT[J],1,3)+aCpoSADT[J]))
				BCM->(RecLock("BCM",.T.))
				BCM->BCM_FILIAL:= xFilial("BCM")
				BCM->BCM_CODOPE:= cOpe
				BCM->BCM_TIPGUI:= aTipo[2] 
				BCM->BCM_ALIAS:= SUBSTR(aCpoSADT[J],1,3) 
				BCM->BCM_ORDEM:= SX3->X3_ORDEM 
				BCM->BCM_CAMPO:= SX3->X3_CAMPO
				BCM->BCM_SOMLEI:= "0"
				BCM->(MsUNLOCK())
			Else
				BCM->(RecLock("BCM",.F.))
				BCM->BCM_SOMLEI:= "1"
				BCM->(MsUNLOCK())
			EndIf
	    EndIf
	Next J
Endif
If Len(aCpoInter) > 0   	
	For J:=1 to Len(aCpoInter)
	SX3->(DbSetOrder(2))
		If SX3->(MsSeek(aCpoInter[J]))
	      	DbSelectarea("BCM")
			BCM->(DbSetOrder(2))	
			If ! BCM->(MsSeek(xFilial("BMC")+cOpe+aTipo[3]+SUBSTR(aCpoInter[J],1,3)+aCpoInter[J]))
				BCM->(RecLock("BCM",.T.))
				BCM->BCM_FILIAL:= xFilial("BCM")
				BCM->BCM_CODOPE:= cOpe
				BCM->BCM_TIPGUI:= aTipo[3] 
				BCM->BCM_ALIAS:= SUBSTR(aCpoInter[J],1,3) 
				BCM->BCM_ORDEM:= SX3->X3_ORDEM 
				BCM->BCM_CAMPO:= SX3->X3_CAMPO
				BCM->BCM_SOMLEI:= "0"
				BCM->(MsUNLOCK())
			Else
				BCM->(RecLock("BCM",.F.))
				BCM->BCM_SOMLEI:= "1"
				BCM->(MsUNLOCK())
			EndIf
	    EndIf
	Next J
Endif
cTexto += "Atualizada a tabela BCM "+CHR(13)+CHR(10)
                        
RETURN  cTexto 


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