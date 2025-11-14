#include "PROTHEUS.CH"   
#INCLUDE "UPDGHPAD.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS94  ³ Autor ³ Microsiga             ³ Data ³ 24/10/2012 ³±±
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
User Function UPDPLS94()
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
Private cCadastro := STR0001 // "Compatibilizador  de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS94"
Private cChamado      := "TFSWXX" 
Private cRef      := "Descontos em procedimentos por Rede e local de atendimento."
Set Dele On      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002)  //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0003)//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   Chamado: " + cChamado)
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
±±³Fun??o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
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
	Local bCode := {||oDlg:End(),Processa({|lEnd| PlsProc(@lEnd,aRecnoSM0,lOpen)},STR0008,STR0009,.F.)} //"Processando","Aguarde, processando preparação dos arquivos"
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
			SIZE 335,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())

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
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX2() 
				
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX3()
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSX7()
					
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()		
		cTexto += PLSAtuSIX()		
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()
		cTexto += PLSAtuSXB()
		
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
               04,;                 // Tamanho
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
               04,;                 // Tamanho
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
			   
			   
			   
			   SX3->(DbSetOrder(1))
SX3->(MsSeek("BD6"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD6"
	cOrdem := SX3->X3_ORDEM
Else
	cOrdem := "00"	
EndIf

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Verifica se sera criado ou atualizado.									º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BD6_PERDES")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BD6_PERDES"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BD6_PERDES"' + CHR(13) + CHR(10) 
EndIf

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Configuracao do Campo BD6_PERDES										º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aAdd(aSX3,{ "BD6",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BD6_PERDES",;       // Campo
               "N",;                // Tipo
               03,;                 // Tamanho
               0,;                  // Decimal
               "% Desc Event",;		// Titulo
               "% Desc Event",;         		// Titulo SPA
               "% Desc Event",;           		// Titulo ENG
               "Porcentagem de Desconto Evento",;// Descricao
               "",;         		// Descricao SPA
               "",;           		// Descricao ENG
               "@E 999",;			// Picture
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
               	''				, ; //X3_PYME
				'Percentual de Desconto Da RDA para este Evento'})	//X3_HELP
//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Verifica se sera criado ou atualizado.									º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BD6_VLRDES")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BD6_VLRDES"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BD6_VLRDES"' + CHR(13) + CHR(10) 
EndIf

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Configuracao do Campo BD6_VLRDES										º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
   aAdd(aSX3,{ "BD6",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BD6_VLRDES",;       // Campo
               "N",;                // Tipo
               17,;                 // Tamanho
               2,;                  // Decimal
               "Vlr Desc Ev.",;		// Titulo
               "Vlr Desc Ev.",;         		// Titulo SPA
               "Vlr Desc Ev.",;           		// Titulo ENG
               "Valor Desconto Evento",;// Descricao
               "Valor Desconto Evento",;         		// Descricao SPA
               "Valor Desconto Evento",;           		// Descricao ENG
               "@E 999,999,999.9999",;			// Picture
               "",;                 // Valid
              	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
				'0'													, ; //X3_RELACAO
				''													, ; //X3_F3
				1													, ; //X3_NIVEL
				Chr(254) + Chr(192)									, ; //X3_RESERV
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
               	'', ; //X3_PYME
				'Informe o Valor Desconto evento da Rede Atendimento'})	//X3_HELP    
				
//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Verifica se sera criado ou atualizado.									º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
SX3->(DbSetOrder(2))
If  ! SX3->(MsSeek("BD6_TABDES")) 
	cOrdem := Soma1(cOrdem,2)
   	cTexto += 'Foi incluído o campo "BD6_TABDES"' + CHR(13) + CHR(10) 
Else
	cOrdem := SX3->X3_ORDEM
   	cTexto += 'Foi alterado o campo "BD6_TABDES"' + CHR(13) + CHR(10) 
EndIf

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Configuracao do Campo BD6_TABDES										º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

   aAdd(aSX3,{ "BD6",;  			// Arquivo
               cOrdem,;            	// Ordem
               "BD6_TABDES",;       // Campo
               "C",;                // Tipo
               3,;                 // Tamanho
               0,;                  // Decimal
               "Alias Desc",;		// Titulo
               "Alias Desc",;         		// Titulo SPA
               "Alias Desc",;           		// Titulo ENG
               "Alias Desconto Evento",;// Descricao
               "Alias Desconto Evento",;         		// Descricao SPA
               "Alias Desconto Evento",;           		// Descricao ENG
               "@!",;			// Picture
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
               	'', ; //X3_PYME
				'Informe o Alias aonde foi encontrado o Desconto evento da Rede Atendimento'})	//X3_HELP
              
               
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

						// Modulo			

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
// Campo B62_CODPAD
//
aAdd( aSX7, { ;
	'B62_CODPAD'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'""'																	, ; //X7_REGRA
	'B62_PROINI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B62_CODPAD'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'""'																	, ; //X7_REGRA
	'B62_PROFIM'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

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
