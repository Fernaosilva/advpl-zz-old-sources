#INCLUDE "protheus.ch"
#INCLUDE "UPDPLS1D.ch"
#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV '€€'
#DEFINE X3_OBRIGAT 'ƒ€'
#DEFINE X3_NAOOBRIGAT 'þÀ'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS9B()³ Autor ³ Microsiga             ³ Data ³ 11.05.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Correções da rotina da nova auditoria    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLS1D()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       	:= 0
Local aSays       	:= {}, aButtons := {}
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F.
Private nModulo 	:= 33 // modulo SIGAHSP
Private cMessage
Private aArqUpd		:= {}
Private aREOPEN		:= {}
Private oMainWnd
Private cCadastro	:= STR0001 //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := STR0002 //"UPDPLS1D"
Private cRef      := STR0003 //"Reajuste de TDE e de RDA"
//Private oProcess  := NIL
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0004) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0005 + cRef) //"   Referência: "
aadd(aSays," ")
aadd(aSays,STR0006 ) // "Atenção: efetuar backup dos dicionários e do banco de dados previamente " 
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
	If  Aviso(STR0007, STR0008, {STR0009,STR0010}) == 1 //"Compatibilizador" ### "Deseja confirmar o processamento do compatibilizador ?" ### "Sim" ### "Não" 
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0011,STR0012,.F.) //"Processando" ### "Aguarde , processando preparação dos arquivos"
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
Local cMask     	:= STR0054 //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""


ProcRegua(1)
IncProc(STR0013) //"Verificando integridade dos dicionários...." 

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
		nModulo := 51 // modulo SIGAHSP
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0014 + aRecnoSM0[nI][2]+CHR(13)+CHR(10) //"Empresa: " 
		                      		
		ProcRegua(8)
		
		Begin Transaction
		
			IncProc(STR0015) //"Analisando Dicionario de Perguntas..."
			cTexto += GeraSX1()
		
			IncProc(STR0016) //"Atualizando Dicionário de Tabelas - SX2"
			cTexto += GeraSX2()

			IncProc(STR0017) //"Atualizando Dicionário de de Dados - SX3"
			cTexto += GeraSX3(cTexto)

			IncProc(STR0018) //"Atualizando Dicionário de Arquivos de Indices - SIX"
			cTexto += GeraSIX()
          
			IncProc(STR0019) //"Atualizando Dicionário de Consultas - SXB"
			cTexto += GeraSXB()

			IncProc(STR0020) //"Atualizando Dicionário de Gatilhos - SX7"
			cTexto += GeraSX7()   
    	   	    		
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0021 +"["+aArqUpd[nx]+"]") //"Atualização concluída."
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0022,STR0023+ aArqUpd[nx] + STR0024 ,{STR0025},2) //"Atencao!" ### "Ocorreu um erro desconhecido durante a atualizacao da tabela : " ### ". Verifique a integridade do dicionario e da tabela." ### "Continuar"
				cTexto += STR0026 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
		//	dbSelectArea(aArqUpd[nx])
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto := STR0027+ CHR(13) + CHR(10) + cTexto //"Log da atualizacao " 
		
		If !lSel
			cTexto+= STR0028 //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE  STR0029  From 3,0 to 340,417 PIXEL //"   Referência: "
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
	Aviso( STR0030, STR0031, { STR0032 }, 2 ) //"Compatibilizador de Dicionários x Banco de dados" ### "Atenção: Não foi possível abrir o arquivo de empresas!" ### "Ok" 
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
Local cTitulo  := STR0033 //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0034,STR0035,.F.)} //"Atualizando estruturas. Aguarde..." ### "Atenção!"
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
		Aviso( cTitulo, STR0036, {STR0032} ) //"Não existe bancos a consultar" ###"Ok"  
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ",STR0037,STR0038,STR0039,STR0040,STR0041,STR0042,STR0038,STR0043 SIZE 430,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
	//" ","Grupo Emp","Descrição","Código","Empresa","Unidade","Filial","Descrição","Recno" ;
	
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
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0044 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GeraSX2 º Autor  ³Microsiga           º Data ³  03/14/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  CRIAÇÃO DE TABELAS                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraSX2()
LOCAL aSX2           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSX2	         := .F.
LOCAL cAlias         := ''
LOCAL cTexto 		 := ''

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA",;
			"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO",;
			"X2_DISPLAY","X2_SYSOBJ","X2_USROBJ"}
                   
DbSelectarea("SX2")                                                                                    
SX2->( DbSetOrder(1) )     
SX2->( MsSeek("BA1") )
cPath := SX2->X2_PATH

aAdd(aSX2,{	'BO1',; 									//X2_ALIAS 
			'',;										// X2_PATH
			'BO1'+Substr(RetSqlName("BA1"),4),;			// X2_ARQUIVO
			STR0045,							;		// X2_NOME "Cabeçalho do Reajuste Manual" 
			"",;										// X2_NOMESPA
			"",;										// X2_NOMEENG
			'',;										// X2_ROTINA
			'C',;										// X2_MODO
			'C',;										// X2_MODOUN
			'C',;										// X2_MODOEMP
			0,;											// X2_DELET
			'',;										// X2_TTS
			'BO1_FILIAL + BO1_CODIGO',;					// X2_UNICO
			'N',;										// X2_PYME
			33,;										// X2_MODULO
			''})										//X2_DISPLAY



aAdd(aSX2,{	'BO2',; 									//X2_ALIAS 
			'',;										// X2_PATH
			'BO2'+Substr(RetSqlName("BA1"),4),;			// X2_ARQUIVO
			STR0046,;									// X2_NOME "Itens do Reajuste Manual"
			"",;										// X2_NOMESPA
			"",;										// X2_NOMEENG
			'',;										// X2_ROTINA
			'C',;										// X2_MODO
			'C',;										// X2_MODOUN
			'C',;										// X2_MODOEMP
			0,;											// X2_DELET
			'',;										// X2_TTS
			'BO2_FILIAL + BO2_CODIGO + BO2_ITEM',;		// X2_UNICO
			'N',;										// X2_PYME
			33,;										// X2_MODULO
			''})										//X2_DISPLAY
		
aAdd(aSX2,{	'BO3',; 									//X2_ALIAS 
			'',;										// X2_PATH
			'BO3'+Substr(RetSqlName("BA1"),4),;			// X2_ARQUIVO
			STR0047,;									// X2_NOME "Cabeçalho do Reajuste da RDA"
			"",;										// X2_NOMESPA
			"",;										// X2_NOMEENG
			'',;										// X2_ROTINA
			'C',;										// X2_MODO
			'C',;										// X2_MODOUN
			'C',;										// X2_MODOEMP
			0,;											// X2_DELET
			'',;										// X2_TTS
			'BO3_FILIAL + BO3_CODIGO',;					// X2_UNICO
			'N',;										// X2_PYME
			33,;										// X2_MODULO
			''})										//X2_DISPLAY
			
aAdd(aSX2,{	'BO4',; 									//X2_ALIAS 
			'',;										// X2_PATH
			'BO4'+Substr(RetSqlName("BA1"),4),;			// X2_ARQUIVO
			STR0048,						;			// X2_NOME "Itens do Reajuste da RDA"
			"",;										// X2_NOMESPA
			"",;										// X2_NOMEENG
			'',;										// X2_ROTINA
			'C',;										// X2_MODO
			'C',;										// X2_MODOUN
			'C',;										// X2_MODOEMP
			0,;											// X2_DELET
			'',;										// X2_TTS
			'BO4_FILIAL + BO4_CODIGO + BO4_ITEM',;		// X2_UNICO
			'N',;										// X2_PYME
			33,;										// X2_MODULO
			''})										//X2_DISPLAY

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
		IncProc(STR0049+aSX2[i,1]+")") //"Atualizando Dicionário de Dados..." 
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := STR0050 //"As seguintes tabelas foram criadas/alteradas no SX2 : "
EndIf

Return('SX2 : ' + cTexto  + CHR(13) + CHR(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraSX3 ³   Autor ³ TOTVS	            ³ Data ³ 09/04/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Criação / Alteraçao de Campos                           	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SEGMENTO SAUDE                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraSX3(cTexto)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSX3    := {}
Local ni       := 0
Local nj       := 0
Local lSX3	    := .F.
Local cAlias  := ""   
Local cHelp	:= "" 
Local aHelp	:= {}
Local aHelpE  := {}
Local aHelpI  := {}
Local aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
                   "X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
                   "X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                   "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
                   "X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
                   "X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}
                   

// Tabela BO1

//BO1_FILIAL
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BO1"+"ZZ",.T.))
SX3->(DbSkip(-1))  

aAdd( aSX3, { ;
	'BO1'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'BO1_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSizeFilial()															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0051																	, ; //X3_TITULO //Filial
	STR0051																	, ; //X3_TITSPA
	STR0051																	, ; //X3_TITENG
	STR0052																	, ; //X3_DESCRIC //'Filial do Sistema
	STR0052																	, ; //X3_DESCSPA
	STR0052																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO							  									, ; //X3_USADO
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//HELP - "BO1_FILIAL"
aHelp := { STR0055} //"Indica a Filial do Sistema"
cHelp := "BO1_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO1_CODIGO
aAdd( aSX3, { ;
	'BO1'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'BO1_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0053																	, ; //X3_TITULO //'Cód Reajuste'
	STR0053																	, ; //X3_TITSPA
	STR0053																	, ; //X3_TITENG
	STR0054																	, ; //X3_DESCRIC 'Código de Reajuste'
	STR0054																	, ; //X3_DESCSPA
	STR0054																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO														 		, ; //X3_USADO
	'GetSx8Num("BO1","BO1_CODIGO")'									 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	X3_OBRIGAT																, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO1_CODIGO"
aHelp := {STR0056} //"Indica o código da regra de reajuste "
cHelp := "BO1_CODIGO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO1_DESCRI
aAdd( aSX3, { ;
	'BO1'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'BO1_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0099															  		, ; //X3_TITULO //'Descrição'
	STR0099															  		, ; //X3_TITSPA //'Descrição'
	STR0099															 		, ; //X3_TITENG //'Descrição'
	STR0100																	, ; //X3_DESCRIC //'Descrição da Regra de Reajuste'
	STR0100																	, ; //X3_DESCSPA //'Descrição da Regra de Reajuste'
	STR0100								 									, ; //X3_DESCENG //'Descrição da Regra de Reajuste'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO			  													, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	X3_OBRIGAT																, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO1_DESCRI"
aHelp := { STR0057} //"Descrição da Regra de Reajuste "
cHelp := "BO1_DESCRI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO1_VIGINI
aAdd( aSX3, { ;
	'BO1'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'BO1_VIGINI'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0101																	, ; //X3_TITULO //'Vig. Inicial'
	STR0101																	, ; //X3_TITSPA //'Vig. Inicial'
	STR0101																	, ; //X3_TITENG //'Vig. Inicial'
	STR0102																	, ; //X3_DESCRIC //'Data da Vigência Inicial'
	STR0102																	, ; //X3_DESCSPA //'Data da Vigência Inicial'
	STR0102																	, ; //X3_DESCENG //'Data da Vigência Inicial'
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	X3_OBRIGAT																, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO1_VIGINI"
aHelp := { STR0058,; //"Informe a Data de Inicio da Nova Vigência"
	        STR0059} //" ao aplicar o reajuste para os eventos da TDE "
cHelp := "BO1_VIGINI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO1_DTAPLI
aAdd( aSX3, { ;
	'BO1'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'BO1_DTAPLI'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0103																	, ; //X3_TITULO //'Dt Aplicação'
	STR0103																	, ; //X3_TITSPA //'Dt Aplicação'
	STR0103																	, ; //X3_TITENG //'Dt Aplicação'
	STR0104																	, ; //X3_DESCRIC //'Data Aplicação de Reajuste'
	STR0104																	, ; //X3_DESCSPA //'Data Aplicação de Reajuste'
	STR0104																	, ; //X3_DESCENG //'Data Aplicação de Reajuste'
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO1_DTAPLI"
aHelp := { STR0060,; //"Indica o dia em que foi realizada "
	        STR0061} //" a Aplicaçao de Reajuste "
cHelp := "BO1_DTAPLI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO1_INDREA
aAdd( aSX3, { ;
	'BO1'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'BO1_INDREA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0105																	, ; //X3_TITULO //'Indice Reaj'
	STR0105																	, ; //X3_TITSPA //'Indice Reaj'
	STR0105																	, ; //X3_TITENG //'Indice Reaj'
	STR0106																	, ; //X3_DESCRIC //'Indice Reajuste'
	STR0106																	, ; //X3_DESCSPA //'Indice Reajuste'
	STR0106																	, ; //X3_DESCENG //'Indice Reajuste'
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("AAE",M->BO1_INDREA,1)'										, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'AAD'																	, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	'Empty(M->BO1_PERCEN)'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO1_INDREA"
aHelp := { STR0062} //"Indica o Indice de Reajuste"
cHelp := "BO1_INDREA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO1_PERCEN
aAdd( aSX3, { ;
	'BO1'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'BO1_PERCEN'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0107																	, ; //X3_TITULO //'% Fixo'
	STR0107																	, ; //X3_TITSPA //'% Fixo'
	STR0107																	, ; //X3_TITENG //'% Fixo'
	STR0108																	, ; //X3_DESCRIC //'Percentual Fixo'
	STR0108																	, ; //X3_DESCSPA //'Percentual Fixo'
	STR0108																	, ; //X3_DESCENG //'Percentual Fixo'
	'@E 999'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	'Empty(M->BO1_INDREA)'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO1_PERCEN"
aHelp := { STR0063,; //"Indica o Percentual Fixo "
        	STR0064} //"que será aplicado no Reajuste"
cHelp := "BO1_PERCEN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO1_CODTDE
aAdd( aSX3, { ;
	'BO1'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'BO1_CODTDE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0109																	, ; //X3_TITULO //'Código TDE'
	STR0109																	, ; //X3_TITSPA //'Código TDE'
	STR0109																	, ; //X3_TITENG //'Código TDE'
	STR0109																	, ; //X3_DESCRIC //'Código TDE'
	STR0109																	, ; //X3_DESCSPA //'Código TDE'
	STR0109																	, ; //X3_DESCENG //'Código TDE'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO  																, ; //X3_USADO
	'BF8->BF8_CODINT+BF8->BF8_CODIGO'										, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												  		, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	X3_OBRIGAT																, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO1_CODTDE"
aHelp := { STR0065,; //"Indica a qual TDE esta "
        	STR0066} //"regra está vinculada"
cHelp := "BO1_CODTDE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO1_DESTDE
aAdd( aSX3, { ;
	'BO1'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'BO1_DESTDE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0110																	, ; //X3_TITULO //'Descri TDE'
	STR0110																	, ; //X3_TITSPA //'Descri TDE'
	STR0110																	, ; //X3_TITENG //'Descri TDE'
	STR0111																  	, ; //X3_DESCRIC //'Descriçao da TDE'
	STR0111																	, ; //X3_DESCSPA //'Descriçao da TDE'
	STR0111																	, ; //X3_DESCENG //'Descriçao da TDE'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	'BF8->BF8_DESCM'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	X3_OBRIGAT																, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO1_DESTDE"
aHelp := { STR0065,; //"Indica a qual TDE esta "
        	STR0066} //"regra está vinculada"
cHelp := "BO1_DESTDE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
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
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc(STR0049)  //"Atualizando Dicionário de Dados..."
		cTexto += STR0067+aSX3[nI,3] //"Inclusão/Alteração do campo: "
	EndIf
next nI     

aSX3:= {}

//---------------------------------------------------------------------------------------------------------------
//TABELA BO2
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BO2"+"ZZ",.T.))
SX3->(DbSkip(-1))

//BO2_DESTDE
aAdd( aSX3, { ;
	'BO2'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'BO2_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSizeFilial()															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0051																	, ; //X3_TITULO //'Filial'
	STR0051																	, ; //X3_TITSPA
	STR0051																	, ; //X3_TITENG
	STR0052																	, ; //X3_DESCRIC //'Filial do Sistema'
	STR0052																	, ; //X3_DESCSPA
	STR0052																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO																, ; //X3_USADO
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
	'033'   																, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//HELP - "BO2_FILIAL"
aHelp := { STR0055} //"Indica a Filial do Sistema"
cHelp := "BO2_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO2_CODIGO
aAdd( aSX3, { ;
	'BO2'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'BO2_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0053																	, ; //X3_TITULO //'Cód Reajuste'
	STR0053																	, ; //X3_TITSPA //'Cód Reajuste'
	STR0053																	, ; //X3_TITENG //'Cód Reajuste'
	STR0054																	, ; //X3_DESCRIC //'Código de Reajuste'
	STR0054																	, ; //X3_DESCSPA //'Código de Reajuste'
	STR0054																	, ; //X3_DESCENG //'Código de Reajuste'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	'If(iNCLUI,M->BO1_CODIGO,BO1->BO1_CODIGO)'								, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO2_CODIGO"
aHelp := {STR0056} //"Indica o código da regra de reajuste "
cHelp := "BO2_CODIGO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO2_ITEM
aAdd( aSX3, { ;
	'BO2'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'BO2_ITEM'													 			, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0113																	, ; //X3_TITULO //'Item'
	STR0113 																, ; //X3_TITSPA //'Item'
	STR0113 																, ; //X3_TITENG //'Item'
	STR0114																	, ; //X3_DESCRIC //'Item da Regra'
	STR0114												 					, ; //X3_DESCSPA //'Item da Regra'
	STR0114													 				, ; //X3_DESCENG //'Item da Regra'
	'@!'														 			, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	'GetSx8Num("BO2","BO2_ITEM")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO2_ITEM"
aHelp := { STR0068,; //"Indica o numero sequencial "
        	STR0069} //"da regra de reajuste."
cHelp := "BO2_ITEM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO2_ CODTAB
aAdd( aSX3, { ;
	'BO2'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'BO2_CODTAB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0115  																, ; //X3_TITULO //'Tp.Tab.Proc.'
	STR0115																	, ; //X3_TITSPA //'Tp.Tab.Proc.'
	STR0115																	, ; //X3_TITENG //'Tp.Tab.Proc.'
	STR0116																	, ; //X3_DESCRIC //'Codigo da Tabela Padrão'
	STR0116																	, ; //X3_DESCSPA //'Codigo da Tabela Padrão'
	STR0116 																, ; //X3_DESCENG //'Codigo da Tabela Padrão'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	'BF8->BF8_CODPAD'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO2_DESTAB
aHelp := { STR0070} //"Indica o Codigo da Tabela Padrão "
cHelp := 'BO2_CODTAB'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO2_TABFIN
aAdd( aSX3, { ;
	'BO2'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'BO2_DESTAB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	230																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0117																	, ; //X3_TITULO //'Desc.Tp.Tab'
	STR0117																	, ; //X3_TITSPA //'Desc.Tp.Tab'
	STR0117																	, ; //X3_TITENG //'Desc.Tp.Tab'
	STR0118																	, ; //X3_DESCRIC //'Descrição da Tabela Padrão'
	STR0118																	, ; //X3_DESCSPA //'Descrição da Tabela Padrão'
	STR0118																	, ; //X3_DESCENG //'Descrição da Tabela Padrão'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	'BR4->(Posicione("BR4",1,xFilial("BR4")+BF8->BF8_CODPAD,"BR4_DESCRI"))'	, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO2_TABFIN'
aHelp := { STR0071} //"Indica a Descrição da Tabela Padrão "
cHelp := 'BO2_DESTAB'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//'BO2_PROCIN'
aAdd( aSX3, { ;
	'BO2'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'BO2_PROCIN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	16																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0119																	, ; //X3_TITULO //'Proced. De'
	STR0119																	, ; //X3_TITSPA //'Proced. De'
	STR0119																	, ; //X3_TITENG //'Proced. De'
	STR0120																	, ; //X3_DESCRIC //'Procedimento Inicial'
	STR0120 																, ; //X3_DESCSPA //'Procedimento Inicial'
	STR0120																	, ; //X3_DESCENG //'Procedimento Inicial'
	'@!'																	, ; //X3_PICTURE
	'PlsEVVld01()'															, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'PLSPSA'																, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO2_PROCIN'
aHelp := { STR0072,; //"Indica o Procedimento  inicial para "
		   STR0073} //"a formação do range de busca."
cHelp := 'BO2_PROCIN'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//'BO2_DESCIN'
aAdd( aSX3, { ;
	'BO2'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'BO2_DESCIN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	230																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0121																	, ; //X3_TITULO //'Desc Inicial'
	STR0121																	, ; //X3_TITSPA //'Desc Inicial'
	STR0121																	, ; //X3_TITENG //'Desc Inicial'
	STR0122																	, ; //X3_DESCRIC //'Desccriçao do Procedimento Inicial'
	STR0122																	, ; //X3_DESCSPA //'Desccriçao do Procedimento Inicial'
	STR0122																	, ; //X3_DESCENG //'Desccriçao do Procedimento Inicial'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	'If(inclui,"",Posicione("BA8",3,xFilial("BA8")+BO2->BO2_CODTAB+BO2->BO2_PROCIN,"BA8_DESCRI"))'	, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'Posicione("BA8",3,xFilial("BA8")+BO2->BO2_CODTAB+BO2->BO2_PROCIN,"BA8_DESCRI")'	, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO2_DESCIN'
aHelp := { STR0074} //"Indica a Descriçao do Procedimento Inicial."
cHelp := 'BO2_DESCIN'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//'BO2_PROCFI'
aAdd( aSX3, { ;
	'BO2'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'BO2_PROCFI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	16																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0123																	, ; //X3_TITULO //'Proced. Ate'
	STR0123																	, ; //X3_TITSPA //'Proced. Ate'
	STR0123																	, ; //X3_TITENG //'Proced. Ate'
	STR0124																	, ; //X3_DESCRIC //'Procedimento Final'
	STR0124 																, ; //X3_DESCSPA //'Procedimento Final'
	STR0124																	, ; //X3_DESCENG //'Procedimento Final'
	'@!'																	, ; //X3_PICTURE
	'PlsEVVld01()'															, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'PLSPSA'																, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO2_PROCFI'
aHelp := { STR0075,; //"Indica o Procedimento Final para "
		   STR0073} //"a formação do range de busca."
cHelp := 'BO2_PROCFI'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//'BO2_DESCFI'
aAdd( aSX3, { ;
	'BO2'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'BO2_DESCFI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	230																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0125																	, ; //X3_TITULO //'Desc. Final'
	STR0125																	, ; //X3_TITSPA //'Desc. Final'
	STR0125																	, ; //X3_TITENG //'Desc. Final'
	STR0126																	, ; //X3_DESCRIC //'Descriçao do Procedimento Final'
	STR0126 																, ; //X3_DESCSPA //'Descriçao do Procedimento Final'
	STR0126																	, ; //X3_DESCENG //'Descriçao do Procedimento Final'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	'If(Inclui,"",Posicione("BA8",3,xFilial("BA8")+BO2->BO2_CODTAB+BO2->BO2_PROCFI,"BA8_DESCRI"))'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'Posicione("BA8",3,xFilial("BA8")+BO2->BO2_CODTAB+BO2->BO2_PROCFI,"BA8_DESCRI")'																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO2_PROCFI'
aHelp := { STR0076,; //"Indica a Descriçao do Procedimento Final para "
		   STR0073} //"a formação do range de busca."
cHelp := 'BO2_DESCFI'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//BO2_INDREA
aAdd( aSX3, { ;
	'BO2'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'BO2_INDREA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0127																	, ; //X3_TITULO //'Ind Reajuste'
	STR0127																	, ; //X3_TITSPA //'Ind Reajuste'
	STR0127																	, ; //X3_TITENG //'Ind Reajuste'
	STR0106																	, ; //X3_DESCRIC //'Indice Reajuste'
	STR0106																	, ; //X3_DESCSPA //'Indice Reajuste'
	STR0106																	, ; //X3_DESCENG //'Indice Reajuste'
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("AAE",M->BO2_INDREA,1)'										, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'AAD'																	, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	'EV01When()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO2_INDREA"
aHelp := { STR0062} //"Indica o Indice de Reajuste"
cHelp := "BO2_INDREA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO2_PERCEN
aAdd( aSX3, { ;
	'BO2'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'BO2_PERCEN'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0172																	, ; //X3_TITULO //'Percent. Fixo'
	STR0172																	, ; //X3_TITSPA //'Percent. Fixo'
	STR0172																	, ; //X3_TITENG //'Percent. Fixo'
	STR0108																	, ; //X3_DESCRIC //'Percentual Fixo'
	STR0108																	, ; //X3_DESCSPA //'Percentual Fixo'
	STR0108																	, ; //X3_DESCENG //'Percentual Fixo'
	'@E 999'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO		  														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	'EV01When()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO2_PERCEN"
aHelp := { STR0063,; //"Indica o Percentual Fixo "
        	STR0064} //"que será aplicado no Reajuste"
cHelp := "BO2_PERCEN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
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
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
			IncProc(STR0049)  //"Atualizando Dicionário de Dados..."
		cTexto += STR0067+aSX3[nI,3] //"Inclusão/Alteração do campo: "
	EndIf
next nI     

aSX3:= {}
            
aSX3:= {}
 
//---------------------------------------------------------------------------------------------------------------
//TABELA BO3
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BO3"+"ZZ",.T.))
SX3->(DbSkip(-1))

//BO3_FILIAL
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'BO3_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSizeFilial()															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0051																	, ; //X3_TITULO //'Filial'
	STR0051																	, ; //X3_TITSPA
	STR0051																	, ; //X3_TITENG
	STR0052														 			, ; //X3_DESCRIC //'Filial do Sistema'
	STR0052																	, ; //X3_DESCSPA
	STR0052																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO																, ; //X3_USADO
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
	'033'   																, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//HELP - "BO3_FILIAL"
aHelp := { STR0055} //"Indica a Filial do Sistema"
cHelp := "BO3_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO3_CODIGO
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'BO3_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0053																	, ; //X3_TITULO //'Cód Reajuste'
	STR0053																	, ; //X3_TITSPA //'Cód Reajuste'
	STR0053																	, ; //X3_TITENG //'Cód Reajuste'
	STR0054																	, ; //X3_DESCRIC //'Código de Reajuste'
	STR0054																	, ; //X3_DESCSPA //'Código de Reajuste'
	STR0054																	, ; //X3_DESCENG //'Código de Reajuste'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	'GetSx8Num("BO3","BO3_CODIGO")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	X3_OBRIGAT																, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO3_CODIGO"
aHelp := {STR0056,; //"Indica o código da regra de reajuste "
		  "de RDA."}
cHelp := "BO3_CODIGO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO3_DESCRI
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'BO3_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0099														  			, ; //X3_TITULO //'Descrição'
	STR0099														  			, ; //X3_TITSPA //'Descrição'
	STR0099														 			, ; //X3_TITENG //'Descrição'
	STR0129																	, ; //X3_DESCRIC //'Descrição Regra Reajuste '
	STR0129																	, ; //X3_DESCSPA //'Descrição Regra Reajuste '
	STR0129															 		, ; //X3_DESCENG //'Descrição Regra Reajuste '
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO	  															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	X3_OBRIGAT																, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO3_DESCRI"
aHelp := { STR0057,; //"Descrição da Regra de Reajuste "
			"de RDA."}
cHelp := "BO3_DESCRI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO1_VIGNOV
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'BO3_VIGNOV'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0130																	, ; //X3_TITULO //'Nova Vigência'
	STR0130																	, ; //X3_TITSPA //'Nova Vigência'
	STR0130																	, ; //X3_TITENG //'Nova Inicial'
	STR0131																	, ; //X3_DESCRIC //'Data da Nova Vigência'
	STR0131																	, ; //X3_DESCSPA //'Data da Nova Vigência'
	STR0131																	, ; //X3_DESCENG //'Data da Nova Vigência'
	''																		, ; //X3_PICTURE
	''	 																	, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	X3_OBRIGAT																, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO3_VIGNOV"
aHelp := { STR0077,; //"Indica a data definida para "
	        STR0078} //"a criação da nova vigência."
cHelp := "BO3_VIGNOV"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO3_DTAPLI
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'BO3_DTAPLI'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0103																	, ; //X3_TITULO //'Dt Aplicação'
	STR0103																	, ; //X3_TITSPA //'Dt Aplicação'
	STR0103																	, ; //X3_TITENG //'Dt Aplicação'
	STR0132																	, ; //X3_DESCRIC //'Data Aplicação Reajuste  '
	STR0132																	, ; //X3_DESCSPA //'Data Aplicação Reajuste  '
	STR0132																	, ; //X3_DESCENG //'Data Aplicação Reajuste  '
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO3_DTAPLI"
aHelp := { STR0060,; //"Indica o dia em que foi realizada "
	        STR0061} //" a Aplicaçao de Reajuste "
cHelp := "BO3_DTAPLI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO3_RDADE
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'BO3_RDADE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0133  																, ; //X3_TITULO //'RDA De'
	STR0133																	, ; //X3_TITSPA //'RDA De'
	STR0133																	, ; //X3_TITENG //'RDA De'
	STR0133																	, ; //X3_DESCRIC //'RDA De'
	STR0133																	, ; //X3_DESCSPA //'RDA De'
	STR0133																	, ; //X3_DESCENG //'RDA De'
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("BAU",M->BO3_RDADE,1)'										, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	'PLSPRE'																, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO3_RDADE'
aHelp := {STR0079} //"Indica o código inicial da RDA "
cHelp := 'BO3_RDADE'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO3_NOMEDE
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'BO3_NOMEDE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0134															  		, ; //X3_TITULO //'Nome De'
	STR0134															  		, ; //X3_TITSPA //'Nome De'
	STR0134															 		, ; //X3_TITENG //'Nome De'
	STR0135																	, ; //X3_DESCRIC //'Nome do Credenciado'
	STR0135																	, ; //X3_DESCSPA //'Nome do Credenciado'
	STR0135															 		, ; //X3_DESCENG //'Nome do Credenciado'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO			  													, ; //X3_USADO
	'IIF(Inclui, "", Posicione("BAU",1,xFilial("BAU")+BO3->BO3_RDADE,"BAU_NOME"))'	, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'Posicione("BAU",1,xFilial("BAU")+BO3->BO3_RDADE,"BAU_NOME")'	, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO1_DESCRI"
aHelp := { STR0080} //"Identifica o Nome inicial do Credenciado/RDA "
cHelp := "BO3_NOMEDE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//BO3_RDAATE
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'BO3_RDAATE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0136  																, ; //X3_TITULO //'RDA Ate'
	STR0136																	, ; //X3_TITSPA //'RDA Ate'
	STR0136																	, ; //X3_TITENG //'RDA Ate'
	STR0136																	, ; //X3_DESCRIC //'RDA Ate'
	STR0136																	, ; //X3_DESCSPA //'RDA Ate'
	STR0136																	, ; //X3_DESCENG //'RDA Ate'
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("BAU",M->BO3_RDAATE,1)'										, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	'PLSPRE'																, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)											 			, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO3_RDAATE'
aHelp := {STR0081} //"Indica o código Final da RDA "
cHelp := 'BO3_RDAATE'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO3_NOMEAT
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'BO3_NOMEAT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0137															  		, ; //X3_TITULO //'Nome Ate'
	STR0137															  		, ; //X3_TITSPA //'Nome Ate'
	STR0137															 		, ; //X3_TITENG //'Nome Ate'
	STR0135																	, ; //X3_DESCRIC //'Nome do Credenciado'
	STR0135																	, ; //X3_DESCSPA //'Nome do Credenciado'
	STR0135															 		, ; //X3_DESCENG //'Nome do Credenciado'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO			  													, ; //X3_USADO
	'IIF(Inclui, "", Posicione("BAU",1,xFilial("BAU")+BO3->BO3_RDAATE,"BAU_NOME"))'	, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'Posicione("BAU",1,xFilial("BAU")+BO3->BO3_RDAATE,"BAU_NOME")'	, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO3_NOMEAT"
aHelp := { STR0082} //"Nome Final do Credenciado/RDA."
cHelp := "BO3_NOMEAT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO3_MESREA
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'BO3_MESREA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0138 																, ; //X3_TITULO //'Mês Reajute'
	STR0138																	, ; //X3_TITSPA //'Mês Reajute'
	STR0138																	, ; //X3_TITENG //'Mês Reajute'
	STR0139																	, ; //X3_DESCRIC //'Mês de Reajute'
	STR0139																	, ; //X3_DESCSPA //'Mês de Reajute'
	STR0139																	, ; //X3_DESCENG //'Mês de Reajute'
	'@!'																	, ; //X3_PICTURE
	'PlsEVVld02()'															, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO3_MESREA'
aHelp := {STR0083} //"Informe o mês de reajuste da RDA"
cHelp := 'BO3_MESREA'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO3_TIPPRE
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'BO3_TIPPRE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0140																	, ; //X3_TITULO //'Classe Rede'
	STR0140																	, ; //X3_TITSPA //'Classe Rede'
	STR0140																	, ; //X3_TITENG //'Classe Rede'
	STR0141																	, ; //X3_DESCRIC //'Tipo de Prestador'
	STR0141																	, ; //X3_DESCSPA //'Tipo de Prestador'
	STR0141																	, ; //X3_DESCENG //'Tipo de Prestador'
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("BAG",M->BO3_TIPPRE,1)'										, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	'B42PLS'																, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	X3_OBRIGAT																, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO3_TIPPRE"
aHelp := {STR0084} //"Informe o Tipo de Prestador"
cHelp := "BO3_TIPPRE"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO3_CODESP
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'BO3_CODESP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0142																	, ; //X3_TITULO //'Especialidade'
	STR0142																	, ; //X3_TITSPA //'Especialidade'
	STR0142																	, ; //X3_TITENG //'Especialidade'
	STR0143																	, ; //X3_DESCRIC //'Código da Especialidade'
	STR0143																	, ; //X3_DESCSPA //'Código da Especialidade'
	STR0143																	, ; //X3_DESCENG //'Código da Especialidade'
	'@!'																	, ; //X3_PICTURE
	'BAQ->(ExistCpo("BAQ",M->BO3_CODESP,1))'								, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	'BAQPLS'																, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													 	, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO3_CODESP"
aHelp := {STR0085} //"Informe o Código da Especialidade"
cHelp := "BO3_CODESP"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO3_GRUPAG
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'BO3_GRUPAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0144 																, ; //X3_TITULO //'Grupo Pgto'
	STR0144																	, ; //X3_TITSPA //'Grupo Pgto'
	STR0144																	, ; //X3_TITENG //'Grupo Pgto'
	STR0145																	, ; //X3_DESCRIC //'Grupo de Pagamento'
	STR0145																	, ; //X3_DESCSPA //'Grupo de Pagamento'
	STR0145																	, ; //X3_DESCENG //'Grupo de Pagamento'
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("B16",M->BO3_GRUPAG,1)'										, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	'BRZPLS'																, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//BO3_PLANO
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'BO3_PLANO'								   								, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0162 																, ; //X3_TITULO //'Plano'
	STR0162																	, ; //X3_TITSPA //'Plano'
	STR0162																	, ; //X3_TITENG //'Plano'
	STR0163																	, ; //X3_DESCRIC //'Codigo do Plano'
	STR0163																	, ; //X3_DESCSPA //'Codigo do Plano'
	STR0163																	, ; //X3_DESCENG //'Codigo do Plano'
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("BI3",PLSINTPAD()+M->BO3_PLANO,1)'							, ; //X3_VALID
	X3_USADO														 		, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	'PLSPLA'																, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO3_PLANO'
aHelp := {STR0095} //"Informe o Código do Plano."
cHelp := 'BO3_PLANO'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)    

//BO3_CODLOC
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'BO3_CODLOC'								   							, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0212 																, ; //X3_TITULO //'Local'
	STR0212																	, ; //X3_TITSPA //'Local'
	STR0212																	, ; //X3_TITENG //'Local'
	STR0213																	, ; //X3_DESCRIC //'Codigo do Local'
	STR0213																	, ; //X3_DESCSPA //'Codigo do Local'
	STR0213																	, ; //X3_DESCENG //'Codigo do Local'
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("BAX",M->BO3_CODLOC,2)'										, ; //X3_VALID
	X3_USADO														 		, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	'PLSLAT'																, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)											 			, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO3_PLANO'
aHelp := {STR0095} //"Informe o Código do Plano."
cHelp := 'BO3_PLANO'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)    

//BO3_VLRUS
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'BO3_VLRUS'								   								, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0146 																, ; //X3_TITULO //'Valor US'
	STR0146																	, ; //X3_TITSPA //'Valor US'
	STR0146																	, ; //X3_TITENG //'Valor US'
	STR0147																	, ; //X3_DESCRIC //'Valor de US'
	STR0147																	, ; //X3_DESCSPA //'Valor de US'
	STR0147																	, ; //X3_DESCENG //'Valor de US'
	'@E 99,999.99'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	'M->BO3_PERCUS == 0'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO3_VLRUS'
aHelp := {STR0087} //"Informe o Valor de US"
cHelp := 'BO3_VLRUS'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)      

//BO3_BANDA
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'BO3_BANDA'									   							, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0148 																, ; //X3_TITULO //'Valor Banda '
	STR0148																	, ; //X3_TITSPA //'Valor Banda '
	STR0148																	, ; //X3_TITENG //'Valor Banda '
	STR0148																	, ; //X3_DESCRIC //'Valor de Banda'
	STR0148																	, ; //X3_DESCSPA //'Valor de Banda'
	STR0148																	, ; //X3_DESCENG //'Valor de Banda'
	'@E 99,999.99'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	'M->BO3_PERBAN == 0'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO3_BANDA'
aHelp := {STR0088} //"Informe o Valor de Banda"
cHelp := 'BO3_BANDA'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//'BO3_UCO'
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'BO3_UCO'									   							, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0150 																, ; //X3_TITULO //'Valor UCO'
	STR0150																	, ; //X3_TITSPA //'Valor UCO'
	STR0150																	, ; //X3_TITENG //'Valor UCO'
	STR0151																	, ; //X3_DESCRIC //'Valor de UCO'
	STR0151																	, ; //X3_DESCSPA //'Valor de UCO'
	STR0151																	, ; //X3_DESCENG //'Valor de UCO'
	'@E 99,999.99'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	'M->BO3_PERUCO == 0'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO3_UCO'
aHelp := {STR0089} //"Informe o Valor de UCO"
cHelp := 'BO3_UCO'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO3_FILME
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'BO3_FILME'								   								, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0152																	, ; //X3_TITULO //'Vlr. Filme'
	STR0152																	, ; //X3_TITSPA //'Vlr Filme'
	STR0152																	, ; //X3_TITENG //'Vlr Filme'
	STR0153																	, ; //X3_DESCRIC //'Valor do Filme'
	STR0153																	, ; //X3_DESCSPA //'Valor do Filme'
	STR0153																	, ; //X3_DESCENG //'Valor do Filme'
	'@E 99,999.99'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													 	, ; //X3_RESERV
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
	'M->BO3_PERFIL == 0'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO3_FILME'
aHelp := {STR0090} //"Informe o Valor de Filme"
cHelp := 'BO3_FILME'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//'BO3_PERCUS'
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'BO3_PERCUS'								   							, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154																	, ; //X3_TITULO //'% US'
	STR0154																	, ; //X3_TITSPA //'% US'
	STR0154																	, ; //X3_TITENG //'% US'
	STR0155																	, ; //X3_DESCRIC //'Percentual de US'
	STR0155																	, ; //X3_DESCSPA //'Percentual de US'
	STR0155																	, ; //X3_DESCENG //'Percentual de US'
	'@E 999'   																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO		 														, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													 	, ; //X3_RESERV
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
	'M->BO3_VLRUS == 0'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO3_PERCUS'
aHelp := {STR0091} //"Informe o Percentual de US"
cHelp := 'BO3_PERCUS'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)    

//'BO3_PERBAN'
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'BO3_PERBAN'								   							, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0156																	, ; //X3_TITULO //'% Banda'
	STR0156																	, ; //X3_TITSPA //'% Banda'
	STR0156			 														, ; //X3_TITENG //'% Banda'
	STR0157																	, ; //X3_DESCRIC //'Percentual de Banda'
	STR0157																	, ; //X3_DESCSPA //'Percentual de Banda'
	STR0157																	, ; //X3_DESCENG //'Percentual de Banda'
	'@E 999'   																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	'M->BO3_BANDA == 0'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO3_PERBAN'
aHelp := {STR0092} //"Informe o Percentual de Banda"
cHelp := 'BO3_PERBAN'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//'BO3_PERUCO'
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'BO3_PERUCO'								   							, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0158																	, ; //X3_TITULO //'% UCO'
	STR0158																	, ; //X3_TITSPA //'% UCO'
	STR0158			 														, ; //X3_TITENG //'% UCO'
	STR0159																	, ; //X3_DESCRIC //'Percentual de UCO'
	STR0159																	, ; //X3_DESCSPA //'Percentual de UCO'
	STR0159																	, ; //X3_DESCENG //'Percentual de UCO'
	'@E 999'   																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													 	, ; //X3_RESERV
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
	'M->BO3_UCO == 0'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO3_PERUCO'
aHelp := {STR0093} //"Informe o Percentual de UCO"
cHelp := 'BO3_PERUCO'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)               

//'BO3_PERFIL'
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'BO3_PERFIL'								   							, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0160																	, ; //X3_TITULO //'% Filme'
	STR0160																	, ; //X3_TITSPA //'% Filme'
	STR0160			 														, ; //X3_TITENG //'% Filme'
	STR0161																	, ; //X3_DESCRIC //'Percentual de Filme'
	STR0161																	, ; //X3_DESCSPA //'Percentual de Filme'
	STR0161																	, ; //X3_DESCENG //'Percentual de Filme'
	'@E 999'   																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	'M->BO3_FILME == 0'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO3_PERFIL'
aHelp := {STR0094} //"Informe o Percentual de Filme"
cHelp := 'BO3_PERFIL'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO3_TXTNOT
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'BO3_TXTNOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	250																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0164		 															, ; //X3_TITULO //'Mensagem'
	STR0164																	, ; //X3_TITSPA //'Mensagem'
	STR0164																	, ; //X3_TITENG //'Mensagem'
	STR0165																	, ; //X3_DESCRIC //'Mensagem de Reajuste'
	STR0165																	, ; //X3_DESCSPA //'Mensagem de Reajuste'
	STR0165																	, ; //X3_DESCENG //'Mensagem de Reajuste'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO3_TXTNOT"
aHelp := {STR0096,; //"Texto de Notificação de Reajuste "
			"RDA via carta."}
cHelp := "BO3_TXTNOT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO3_ARQNOT
aAdd( aSX3, { ;
	'BO3'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'BO3_ARQNOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0166																	, ; //X3_TITULO //'Arq. Notificação'
	STR0166																	, ; //X3_TITSPA //'Arq. Notificação'
	STR0166																	, ; //X3_TITENG //'Arq. Notificação'
	STR0167																	, ; //X3_DESCRIC //'Arquivo de Notificação'
	STR0167																	, ; //X3_DESCSPA //'Arquivo de Notificação'
	STR0167																	, ; //X3_DESCENG //'Arquivo de Notificação'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	'PLSDIR'																, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO3_ARQNOT"
aHelp := {STR0097,; //"Arquivo HTML contendo o texto "
			STR0098,; //"de Notificação de Reajuste "
			"RDA via Email."}
			
cHelp := "BO3_ARQNOT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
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
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
			IncProc(STR0049)  //"Atualizando Dicionário de Dados..."
		cTexto += STR0067+aSX3[nI,3] //"Inclusão/Alteração do campo: "
	EndIf
next nI     

aSX3:= {}

//---------------------------------------------------------------------------------------------------------------
//TABELA BO4
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BO4"+"ZZ",.T.))
SX3->(DbSkip(-1))

//BO4_DESTDE
aAdd( aSX3, { ;
	'BO4'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'BO4_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSizeFilial()															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0051																	, ; //X3_TITULO //'Filial'
	STR0051																	, ; //X3_TITSPA
	STR0051																	, ; //X3_TITENG
	STR0052																	, ; //X3_DESCRIC //'Filial do Sistema'
	STR0052																	, ; //X3_DESCSPA
	STR0052																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO																, ; //X3_USADO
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
	'033' 																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//HELP - "BO4_FILIAL"
aHelp := { STR0055} //"Indica a Filial do Sistema"
cHelp := "BO4_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO4_CODIGO
aAdd( aSX3, { ;
	'BO4'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'BO4_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0053																	, ; //X3_TITULO //'Cód. Reajuste'
	STR0053																	, ; //X3_TITSPA //'Cód. Reajuste'
	STR0053																	, ; //X3_TITENG //'Cód. Reajuste'
	STR0054																	, ; //X3_DESCRIC //'Código de Reajuste'
	STR0054																	, ; //X3_DESCSPA //'Código de Reajuste'
	STR0054																	, ; //X3_DESCENG //'Código de Reajuste'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	'Iif(Inclui,M->BO3_CODIGO, BO3->BO3_CODIGO)'							, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO4_CODIGO"
aHelp := {STR0056} //"Indica o código da regra de reajuste "
cHelp := "BO4_CODIGO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO4_ITEM
aAdd( aSX3, { ;
	'BO4'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'BO4_ITEM'													 			, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0113																	, ; //X3_TITULO //'Item'
	STR0113 																, ; //X3_TITSPA //'Item'
	STR0113 																, ; //X3_TITENG //'Item'
	STR0114																	, ; //X3_DESCRIC //'Item da Regra'
	STR0114												 					, ; //X3_DESCSPA //'Item da Regra'
	STR0114																	, ; //X3_DESCENG //'Item da Regra'
	'@!'														 			, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	'GetSx8Num("BO4","BO4_ITEM")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO4_ITEM"
aHelp := { STR0068,; //"Indica o numero sequencial "
        	STR0069} //"da regra de reajuste."
cHelp := "BO4_ITEM"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO4_TABINI
aAdd( aSX3, { ;
	'BO4'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'BO4_TABINI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0168  																, ; //X3_TITULO //'Pad Proc De'
	STR0168																	, ; //X3_TITSPA //'Pad Proc De'
	STR0168																	, ; //X3_TITENG //'Pad Proc De'
	STR0169																	, ; //X3_DESCRIC //'Codigo Inicial da Tabela Padrão'
	STR0169																	, ; //X3_DESCSPA //'Codigo Inicial da Tabela Padrão'
	STR0169 																, ; //X3_DESCENG //'Codigo Inicial da Tabela Padrão'
	'@!'																	, ; //X3_PICTURE
	'PlsEVVld02()'															, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'PLSTPE'																, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO4_TABINI'
aHelp := { STR0173,; //"Indica o Codigo Inicial da Tabela Padrão "
		   STR0174} //"para a formação do range de busca. "
cHelp := 'BO4_TABINI'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//'BO4_PROCIN'
aAdd( aSX3, { ;
	'BO4'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'BO4_PROCIN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	16																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0119																	, ; //X3_TITULO //'Proced. De'
	STR0119																	, ; //X3_TITSPA //'Proced. De'
	STR0119																	, ; //X3_TITENG //'Proced. De'
	STR0120																	, ; //X3_DESCRIC //'Procedimento Inicial'
	STR0120 																, ; //X3_DESCSPA //'Procedimento Inicial'
	STR0120																	, ; //X3_DESCENG //'Procedimento Inicial'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO4_PROCIN'
aHelp := { STR0072,; //"Indica o Procedimento  inicial para "
		   STR0073} //"a formação do range de busca."
cHelp := 'BO4_PROCIN'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO4_TABFIN
aAdd( aSX3, { ;
	'BO4'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'BO4_TABFIN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0170																	, ; //X3_TITULO //'Pad Proc Ate'
	STR0170																	, ; //X3_TITSPA //'Pad Proc Ate'
	STR0170																	, ; //X3_TITENG //'Pad Proc Ate'
	STR0171																	, ; //X3_DESCRIC //'Codigo Final da Tabela Padrão'
	STR0171																	, ; //X3_DESCSPA //'Codigo Final da Tabela Padrão'
	STR0171																	, ; //X3_DESCENG //'Codigo Final da Tabela Padrão'
	'@!'																	, ; //X3_PICTURE
	'PlsEVVld02()'															, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'PLSTPE'																, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO4_PROCFI'
aHelp := { STR0177,; //"Indica o Codigo Final da Tabela Padrão "
		   STR0174} //"para a formação do range de busca. "
cHelp := 'BO4_TABFIN'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//'BO4_PROCFI'
aAdd( aSX3, { ;
	'BO4'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'BO4_PROCFI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	16																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0123																	, ; //X3_TITULO //'Proced. Ate'
	STR0123																	, ; //X3_TITSPA //'Proced. Ate'
	STR0123																	, ; //X3_TITENG //'Proced. Ate'
	STR0124																	, ; //X3_DESCRIC //'Procedimento Final'
	STR0124 																, ; //X3_DESCSPA //'Procedimento Final'
	STR0124																	, ; //X3_DESCENG //'Procedimento Final'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BO4_PROCFI'
aHelp := { STR0075,; //"Indica o Procedimento Final para "
		   STR0073} //"a formação do range de busca."
cHelp := 'BO4_PROCFI'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO4_INDREA
aAdd( aSX3, { ;
	'BO4'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'BO4_INDREA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0127																	, ; //X3_TITULO //'Ind. Reajuste'
	STR0127																	, ; //X3_TITSPA //'Ind. Reajuste'
	STR0127																	, ; //X3_TITENG //'Ind. Reajuste'
	STR0128																	, ; //X3_DESCRIC //'Indice Reajuste'
	STR0128																	, ; //X3_DESCSPA //'Indice Reajuste'
	STR0128																	, ; //X3_DESCENG //'Indice Reajuste'
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("AAE",M->BO4_INDREA,1)'										, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'AAD'																	, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	'EV02When()' 															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO4_INDREA"
aHelp := { STR0062} //"Indica o Indice de Reajuste"
cHelp := "BO4_INDREA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BO4_PERCEN
aAdd( aSX3, { ;
	'BO4'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'BO4_PERCEN'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0172																	, ; //X3_TITULO //'Percent Fixo'
	STR0172																	, ; //X3_TITSPA //'Percent Fixo'
	STR0172																	, ; //X3_TITENG //'Percent Fixo'
	STR0108																	, ; //X3_DESCRIC //'Percentual Fixo'
	STR0108																	, ; //X3_DESCSPA //'Percentual Fixo'
	STR0108																	, ; //X3_DESCENG //'Percentual Fixo'
	'@E 999'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	'EV02When()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BO4_PERCEN"
aHelp := { STR0063,; //"Indica o Percentual Fixo "
        	STR0064} //"que será aplicado no Reajuste"
cHelp := "BO4_PERCEN"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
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
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
			IncProc(STR0049)  //"Atualizando Dicionário de Dados..."
		cTexto += STR0067+aSX3[nI,3] //"Inclusão/Alteração do campo: "
	EndIf
next nI     

aSX3:= {}

//---------------------------------------------------------------------------------------------------------------
// Tabela BD4   
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BD4"+"ZZ",.T.))
SX3->(DbSkip(-1)) 

aAdd( aSX3, { ;
	'BD4'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'BD4_CODREA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0053																	, ; //X3_TITULO //'Cód Reajuste'
	STR0053																	, ; //X3_TITSPA //'Cód Reajuste'
	STR0053																	, ; //X3_TITENG //'Cód Reajuste'
	STR0054																	, ; //X3_DESCRIC //'Código de Reajuste'
	STR0054																	, ; //X3_DESCSPA //'Código de Reajuste'
	STR0054																	, ; //X3_DESCENG //'Código de Reajuste'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''   																	, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BD4_CODREA"
aHelp := { STR0180,; //"O sistema irá armazenar neste campo "
			STR0181,; //"o código do reajuste que criou esta "
			STR0182} //"nova vigência."
cHelp := "BD4_CODREA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aAdd( aSX3, { ;
	'BD4'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'BD4_REGANT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0173																	, ; //X3_TITULO //'Registro Ant.'
	STR0173																	, ; //X3_TITSPA //'Registro Ant.'
	STR0173																	, ; //X3_TITENG //'Registro Ant.'
	STR0174																	, ; //X3_DESCRIC //'Numero Registro Anterior'
	STR0174																	, ; //X3_DESCSPA //'Numero Registro Anterior'
	STR0174																	, ; //X3_DESCENG //'Numero Registro Anterior'
	'@E 9,999,999,999'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''   																	, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BD4_REGANT"
aHelp := { STR0180,; //"O sistema irá armazenar neste campo "
			STR0185,; //"o numero do registro de banco de dados"
			STR0186}  //" referente à vigência anterior."
cHelp := "BD4_REGANT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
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
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
			IncProc(STR0049)  //"Atualizando Dicionário de Dados..."
		cTexto += STR0067+aSX3[nI,3] //"Inclusão/Alteração do campo: "
	EndIf
next nI     

aSX3:= {}

//---------------------------------------------------------------------------------------------------------------
//TABELA BAU
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BAU"+"ZZ",.T.))
SX3->(DbSkip(-1))

//BAU_MESREA
aAdd( aSX3, { ;
	'BAU'																	, ; //X3_ARQUIVO
	'HA'																	, ; //X3_ORDEM
	'BAU_MESREA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0138  																, ; //X3_TITULO //'Mês Reajute'
	STR0138																	, ; //X3_TITSPA //'Mês Reajute'
	STR0138																	, ; //X3_TITENG //'Mês Reajute'
	STR0139																	, ; //X3_DESCRIC //'Mês de Reajute'
	STR0139																	, ; //X3_DESCSPA //'Mês de Reajute'
	STR0139																	, ; //X3_DESCENG //'Mês de Reajute'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BAU_MESREA'
aHelp := {STR0083} //"Informe o mês de reajuste da RDA"
cHelp := 'BAU_MESREA'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BAU_NOTREA
aAdd( aSX3, { ;
	'BAU'																	, ; //X3_ARQUIVO
	'HB'																	, ; //X3_ORDEM
	'BAU_NOTREA'								   							, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0175																	, ; //X3_TITULO //'Notificaçao'
	STR0175																	, ; //X3_TITSPA //'Notificaçao'
	STR0175																	, ; //X3_TITENG //'Notificaçao'
	STR0176																	, ; //X3_DESCRIC //'Notificaçao de Reajuste'
	STR0176																	, ; //X3_DESCSPA //'Notificaçao de Reajuste'
	STR0176																	, ; //X3_DESCENG //'Notificaçao de Reajuste'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO														 		, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Nao;1=Sim'															, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BAU_NOTREA'
aHelp := {STR0189,; //"Informe se a Notificaçao "
			STR0190,; //"de Reajuste foi enviada "
			STR0191} //"para as RDA´s envolvidas."
cHelp := 'BAU_NOTREA'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)      

//BAU_DATNOT
aAdd( aSX3, { ;
	'BAU'																	, ; //X3_ARQUIVO
	'HC'																	, ; //X3_ORDEM
	'BAU_DATNOT'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0177																	, ; //X3_TITULO //'Dt Notific.'
	STR0177																	, ; //X3_TITSPA //'Dt Notific.'
	STR0177																	, ; //X3_TITENG //'Dt Notific.'
	STR0178																	, ; //X3_DESCRIC //'Data Notificação Reajuste  '
	STR0178																	, ; //X3_DESCSPA //'Data Notificação Reajuste  '
	STR0178																	, ; //X3_DESCENG //'Data Notificação Reajuste  '
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BAU_DATNOT"
aHelp := { STR0194,; //"Indica o data de envio do Email "
	        STR0195} //"de Notificação de Reajuste da RDA. "
cHelp := "BAU_DATNOT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BAU_CODREA
aAdd( aSX3, { ;
	'BAU'																	, ; //X3_ARQUIVO
	'HD'																	, ; //X3_ORDEM
	'BAU_CODREA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0053																	, ; //X3_TITULO //'Cód Reajuste'
	STR0053																	, ; //X3_TITSPA //'Cód Reajuste'
	STR0053																	, ; //X3_TITENG //'Cód Reajuste'
	STR0054																	, ; //X3_DESCRIC //'Código de Reajuste'
	STR0054																	, ; //X3_DESCSPA //'Código de Reajuste'
	STR0054																	, ; //X3_DESCENG //'Código de Reajuste'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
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
	''   																	, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - "BD4_CODREA"
aHelp := { STR0180,; //"O sistema irá armazenar neste campo "
			STR0181,; //"o código do reajuste que criou esta "
			STR0182} //"nova vigência."
cHelp := "BAU_CODREA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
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
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
			IncProc(STR0049)  //"Atualizando Dicionário de Dados..."
		cTexto += STR0067+aSX3[nI,3] //"Inclusão/Alteração do campo: "
	EndIf
next nI     

aSX3:= {}

//---------------------------------------------------------------------------------------------------------------
//TABELA BC0
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BC0"+"ZZ",.T.))
SX3->(DbSkip(-1))

//BC0_REARDA
aAdd( aSX3, { ;
	'BC0'																	, ; //X3_ARQUIVO
	'34'																	, ; //X3_ORDEM
	'BC0_REARDA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0179  																, ; //X3_TITULO //'Reajute RDA'
	STR0179																	, ; //X3_TITSPA //'Reajute RDA'
	STR0179																	, ; //X3_TITENG //'Reajute RDA'
	STR0180																	, ; //X3_DESCRIC //'Codigo Reajute RDA'
	STR0180																	, ; //X3_DESCSPA //'Codigo Reajute RDA'
	STR0180																	, ; //X3_DESCENG //'Codigo Reajute RDA'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO	 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BC0_REARDA'
aHelp := { STR0180,; //"O sistema irá armazenar neste campo "
			STR0181,; //"o código do reajuste que criou esta "
			STR0182} //"nova vigência."
cHelp := 'BC0_REARDA'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BC0_REGANT
aAdd( aSX3, { ;
	'BC0'																	, ; //X3_ARQUIVO
	'35'																	, ; //X3_ORDEM
	'BC0_REGANT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0173																	, ; //X3_TITULO //'Registro Ant.'
	STR0173																	, ; //X3_TITSPA //'Registro Ant.'
	STR0173																	, ; //X3_TITENG //'Registro Ant.'
	STR0174																	, ; //X3_DESCRIC //'Numero Registro Anterior'
	STR0174																	, ; //X3_DESCSPA //'Numero Registro Anterior'
	STR0174																	, ; //X3_DESCENG //'Numero Registro Anterior '
	'@E 9,999,999,999'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BC0_REGANT'
aHelp := { STR0180,; //"O sistema irá armazenar neste campo "
			STR0185,; //"o numero do registro de banco de dados"
			STR0186}  //" referente à vigência anterior."
cHelp := 'BC0_REGANT'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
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
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
			IncProc(STR0049)  //"Atualizando Dicionário de Dados..."
		cTexto += STR0067+aSX3[nI,3] //"Inclusão/Alteração do campo: "
	EndIf
next nI     

aSX3:= {}

//---------------------------------------------------------------------------------------------------------------
//TABELA BBI
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BBI"+"ZZ",.T.))
SX3->(DbSkip(-1))

//BBI_REARDA
aAdd( aSX3, { ;
	'BBI'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'BBI_REARDA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0179  																, ; //X3_TITULO //'Reajute RDA'
	STR0179																	, ; //X3_TITSPA //'Reajute RDA'
	STR0179																	, ; //X3_TITENG //'Reajute RDA'
	STR0180																	, ; //X3_DESCRIC //'Codigo Reajute RDA'
	STR0180																	, ; //X3_DESCSPA //'Codigo Reajute RDA'
	STR0180																	, ; //X3_DESCENG //'Codigo Reajute RDA'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BBI_REARDA'
aHelp := { STR0180,; //"O sistema irá armazenar neste campo "
			STR0181,; //"o código do reajuste que criou esta "
			STR0182} //"nova vigência."
cHelp := 'BBI_REARDA'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BBI_REGANT
aAdd( aSX3, { ;
	'BBI'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'BBI_REGANT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0173																	, ; //X3_TITULO //'Registro Ant.'
	STR0173																	, ; //X3_TITSPA //'Registro Ant.'
	STR0173																	, ; //X3_TITENG //'Registro Ant.'
	STR0174																	, ; //X3_DESCRIC //'Numero Registro Anterior'
	STR0174																	, ; //X3_DESCSPA //'Numero Registro Anterior'
	STR0174																	, ; //X3_DESCENG //'Numero Registro Anterior'
	'@E 9,999,999,999'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BBI_REGANT'
aHelp := { STR0180,; //"O sistema irá armazenar neste campo "
			STR0185,; //"o numero do registro de banco de dados"
			STR0186}  //" referente à vigência anterior."
cHelp := 'BBI_REGANT'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BBI_CODPRO
aAdd( aSX3, { ;
	'BBI'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'BBI_CODPRO'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	 4																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	'NILL'																	, ; //X3_TITULO //'Registro Ant.'
	'NILL'																	, ; //X3_TITSPA //'Registro Ant.'
	'NILL'																	, ; //X3_TITENG //'Registro Ant.'
	'NILL'																	, ; //X3_DESCRIC //'Numero Registro Anterior'
	'NILL'																	, ; //X3_DESCSPA //'Numero Registro Anterior'
	'NILL'																	, ; //X3_DESCENG //'Numero Registro Anterior'
	'NILL'																	, ; //X3_PICTURE
	'NILL'																	, ; //X3_VALID
	'NILL' 																	, ; //X3_USADO
	'NILL'																 	, ; //X3_RELACAO
	'NILL'																	, ; //X3_F3
	 01																		, ; //X3_NIVEL
	'NILL'															 		, ; //X3_RESERV
	'NILL'																	, ; //X3_CHECK
	'NILL'																	, ; //X3_TRIGGER
	'NILL'																	, ; //X3_PROPRI
	'NILL'																	, ; //X3_BROWSE
	'NILL'																	, ; //X3_VISUAL
	'NILL'																	, ; //X3_CONTEXT
	'NILL'																	, ; //X3_OBRIGAT
	'NILL'																	, ; //X3_VLDUSER
	'NILL'																	, ; //X3_CBOX
	'NILL'																	, ; //X3_CBOXSPA
	'NILL'																	, ; //X3_CBOXENG
	'NILL'																	, ; //X3_PICTVAR
	'NILL'																	, ; //X3_WHEN
	'NILL'																	, ; //X3_INIBRW
	'NILL'  																, ; //X3_GRPSXG
	'NILL'																	, ; //X3_FOLDER
	'NILL'																	} ) //X3_PYME
	
ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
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
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
			IncProc(STR0049)  //"Atualizando Dicionário de Dados..."
		cTexto += STR0067+aSX3[nI,3] //"Inclusão/Alteração do campo: "
	EndIf
next nI     

aSX3:= {}

//---------------------------------------------------------------------------------------------------------------
//TABELA BCK
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BCK"+"ZZ",.T.))
SX3->(DbSkip(-1))

//BCK_REARDA
aAdd( aSX3, { ;
	'BCK'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'BCK_REARDA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0179  																, ; //X3_TITULO //'Reajute RDA'
	STR0179																	, ; //X3_TITSPA //'Reajute RDA'
	STR0179																	, ; //X3_TITENG //'Reajute RDA'
	STR0180																	, ; //X3_DESCRIC //'Codigo Reajute RDA'
	STR0180																	, ; //X3_DESCSPA //'Codigo Reajute RDA'
	STR0180																	, ; //X3_DESCENG //'Codigo Reajute RDA'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)											 			, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BCK_REARDA'
aHelp := { STR0180,; //"O sistema irá armazenar neste campo "
			STR0181,; //"o código do reajuste que criou esta "
			STR0182} //"nova vigência."
cHelp := 'BCK_REARDA'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BCK_REGANT
aAdd( aSX3, { ;
	'BCK'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'BCK_REGANT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0173																	, ; //X3_TITULO //'Registro Ant.'
	STR0173																	, ; //X3_TITSPA //'Registro Ant.'
	STR0173																	, ; //X3_TITENG //'Registro Ant.'
	STR0174																	, ; //X3_DESCRIC //'Numero Registro Anterior'
	STR0174																	, ; //X3_DESCSPA //'Numero Registro Anterior'
	STR0174																	, ; //X3_DESCENG //'Numero Registro Anterior'
	'@E 9,999,999,999'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BCK_REGANT'
aHelp := { STR0180,; //"O sistema irá armazenar neste campo "
			STR0185,; //"o numero do registro de banco de dados"
			STR0186}  //" referente à vigência anterior."
cHelp := 'BCK_REGANT'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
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
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
			IncProc(STR0049)  //"Atualizando Dicionário de Dados..."
		cTexto += STR0067+aSX3[nI,3] //"Inclusão/Alteração do campo: "
	EndIf
next nI     

aSX3:= {}

//---------------------------------------------------------------------------------------------------------------
//TABELA BE9
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BE9"+"ZZ",.T.))
SX3->(DbSkip(-1))

//BE9_REARDA
aAdd( aSX3, { ;
	'BE9'																	, ; //X3_ARQUIVO
	'44'																	, ; //X3_ORDEM
	'BE9_REARDA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0179  																, ; //X3_TITULO //'Reajute RDA'
	STR0179																	, ; //X3_TITSPA //'Reajute RDA'
	STR0179																	, ; //X3_TITENG //'Reajute RDA'
	STR0180																	, ; //X3_DESCRIC //'Codigo Reajute RDA'
	STR0180																	, ; //X3_DESCSPA //'Codigo Reajute RDA'
	STR0180																	, ; //X3_DESCENG //'Codigo Reajute RDA'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BE9_REARDA'
aHelp := { STR0180,; //"O sistema irá armazenar neste campo "
			STR0181,; //"o código do reajuste que criou esta "
			STR0182} //"nova vigência."
cHelp := 'BE9_REARDA'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BE9_REGANT
aAdd( aSX3, { ;
	'BE9'																	, ; //X3_ARQUIVO
	'45'																	, ; //X3_ORDEM
	'BE9_REGANT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0173																	, ; //X3_TITULO //'Registro Ant.'
	STR0173																	, ; //X3_TITSPA //'Registro Ant.'
	STR0173																	, ; //X3_TITENG //'Registro Ant.'
	STR0174																	, ; //X3_DESCRIC //'Numero Registro Anterior'
	STR0174																	, ; //X3_DESCSPA //'Numero Registro Anterior'
	STR0174																	, ; //X3_DESCENG //'Numero Registro Anterior'
	'@E 9,999,999,999'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BE9_REGANT'
aHelp := { STR0180,; //"O sistema irá armazenar neste campo "
			STR0185,; //"o numero do registro de banco de dados"
			STR0186}  //" referente à vigência anterior."
cHelp := 'BE9_REGANT'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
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
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
			IncProc(STR0049)  //"Atualizando Dicionário de Dados..."
		cTexto += STR0067+aSX3[nI,3] //"Inclusão/Alteração do campo: "
	EndIf
next nI     

aSX3:= {}

//---------------------------------------------------------------------------------------------------------------
//TABELA BPI
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(MsSeek("BPI"+"ZZ",.T.))
SX3->(DbSkip(-1))

//BPI_REARDA
aAdd( aSX3, { ;
	'BPI'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'BPI_REARDA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0179  																, ; //X3_TITULO //'Reajute RDA'
	STR0179																	, ; //X3_TITSPA //'Reajute RDA'
	STR0179																	, ; //X3_TITENG //'Reajute RDA'
	STR0180																	, ; //X3_DESCRIC //'Codigo Reajute RDA'
	STR0180																	, ; //X3_DESCSPA //'Codigo Reajute RDA'
	STR0180																	, ; //X3_DESCENG //'Codigo Reajute RDA'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BPI_REARDA'
aHelp := { STR0180,; //"O sistema irá armazenar neste campo "
			STR0181,; //"o código do reajuste que criou esta "
			STR0182} //"nova vigência."
cHelp := 'BPI_REARDA'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//BPI_REGANT
aAdd( aSX3, { ;
	'BPI'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'BPI_REGANT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0173																	, ; //X3_TITULO //'Registro Ant.'
	STR0173																	, ; //X3_TITSPA //'Registro Ant.'
	STR0173																	, ; //X3_TITENG //'Registro Ant.'
	STR0174																	, ; //X3_DESCRIC //'Numero Registro Anterior'
	STR0174																	, ; //X3_DESCSPA //'Numero Registro Anterior'
	STR0174																	, ; //X3_DESCENG //'Numero Registro Anterior'
	'@E 9,999,999,999'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO 															, ; //X3_USADO
	''																 		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												 		, ; //X3_RESERV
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
	''   																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//HELP - 'BPI_REGANT'
aHelp := { STR0180,; //"O sistema irá armazenar neste campo "
			STR0185,; //"o numero do registro de banco de dados"
			STR0186}  //" referente à vigência anterior."
cHelp := 'BPI_REGANT'
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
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
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
			IncProc(STR0049)  //"Atualizando Dicionário de Dados..."
		cTexto += STR0067+aSX3[nI,3] //"Inclusão/Alteração do campo: "
	EndIf
next nI     

aSX3:= {}

//BD6_VLRPF
aAdd( aSX3, { ;
	'BD6'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'BD6_VLRPF'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	17																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO //'Cód Reajuste'
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC 'Código de Reajuste'
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																 		, ; //X3_USADO
	NIL							 											, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	NIL																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL   																	, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	NIL																		} ) //X3_PYME

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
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
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 37
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,37],aSX3[nI,37],aSX3[nI,37],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
			IncProc(STR0049)  //"Atualizando Dicionário de Dados..."
		cTexto += STR0067+aSX3[nI,3] //"Inclusão/Alteração do campo: "
	EndIf
next nI     

aSX3:= {}

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ GeraSIX  º Autor ³ TOTVS Protheus     º Data ³  09/03/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ SEGMENTO SAUDE									          ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraSIX(  )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0 
LOCAL cTexto 	:= ''

cTexto  += STR0199 + " SIX" + CRLF + CRLF //"Inicio da Atualizacao" //"Inicio da Atualizacao"

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela BO1
//
aAdd( aSIX, { ;
	'BO1'																		, ; //INDICE
	'1'																			, ; //ORDEM
	'BO1_FILIAL + BO1_CODIGO' 		   											, ; //CHAVE
	STR0210																		, ; //DESCRICAO //'Filial +Codigo'
	''																			, ; //DESCSPA
	''																			, ; //DESCENG
	''																			, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'N'																			} ) //SHOWPESQ

//
// Tabela BO2
//
aAdd( aSIX, { ;
	'BO2'																		, ; //INDICE
	'1'																			, ; //ORDEM
	'BO2_FILIAL + BO2_CODIGO + BO2_ITEM' 										, ; //CHAVE
	STR0211																		, ; //DESCRICAO //'Filial+codigo+item'	
	''																			, ; //DESCSPA
	''																			, ; //DESCENG
	''																			, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'N'																			} ) //SHOWPESQ
	
//
// Tabela BO3
//
aAdd( aSIX, { ;
	'BO3'																		, ; //INDICE
	'1'																			, ; //ORDEM
	'BO3_FILIAL + BO3_CODIGO' 	   												, ; //CHAVE
	STR0210																		, ; //DESCRICAO //'Filial +Codigo'
	''																			, ; //DESCSPA
	''																			, ; //DESCENG
	''																			, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'N'																			} ) //SHOWPESQ

//
// Tabela BO4
//
aAdd( aSIX, { ;
	'BO4'																		, ; //INDICE
	'1'																			, ; //ORDEM
	'BO4_FILIAL + BO4_CODIGO + BO4_ITEM' 										, ; //CHAVE
	STR0211																		, ; //DESCRICAO //'Filial+codigo+item'	
	''																			, ; //DESCSPA
	''																			, ; //DESCENG
	''																			, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'N'																			} ) //SHOWPESQ	
	
dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )
For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.
	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		cTexto += STR0181 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Índice criado "
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += STR0182 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Chave do índice alterado "
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
		Else
			cTexto += STR0183 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Indice alterado "
		EndIf
	EndIf

	RecLock( "SIX", !lAlt )
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
	MsUnLock()

	dbCommit()

	If lDelInd
		TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
	EndIf

	//oProcess:IncRegua2( "Atualizando índices..." ) //"Atualizando índices..."

Next nI

cTexto += CRLF + STR0184 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return('SIX : ' + cTexto  + CHR(13) + CHR(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX7  ³ Autor ³ Segmento Saude        ³ Data ³ 11.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao RDC                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraSX7()
Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )
Local cTexto    := ''

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC", "X7_PROPRI"}

aAdd(aSX7,{	'BO2_PROCIN',; 					  						// X7_CAMPO
				'001',;							 					// X7_SEQUENC
				'BA8->BA8_DESCRI',;				 					// X7_REGRA
				'BO2_DESCIN',;					 					// X7_CDOMIN
				'P',;							 					// X7_TIPO
				'S',;							 					// X7_SEEK
				'BA8',;							 					// X7_ALIAS
				3,;									 				// X7_ORDEM
				'XFILIAL("BA8")+M->BO2_CODTAB+M->BO2_PROCIN',;	 	// X7_CHAVE
				'',;								 				// X7_CONDIC
				'S'})								 				// X7_PROPRI

aAdd(aSX7,{	'BO2_PROCFI',; 					  						// X7_CAMPO
				'001',;							 					// X7_SEQUENC
				'BA8->BA8_DESCRI',;				 					// X7_REGRA
				'BO2_DESCFI',;					 					// X7_CDOMIN
				'P',;							 					// X7_TIPO
				'S',;							 					// X7_SEEK
				'BA8',;							 					// X7_ALIAS
				3,;									 				// X7_ORDEM
				'XFILIAL("BA8")+M->BO2_CODTAB+M->BO2_PROCFI',; 		// X7_CHAVE
				'',;								 				// X7_CONDIC
				'S'})								 				// X7_PROPRI
					
aAdd(aSX7,{	'BO2_CODTAB',; 					  						// X7_CAMPO
				'001',;							 					// X7_SEQUENC
				'BR4->BR4_DESCRI',;				 					// X7_REGRA
				'BO2_DESTAB',;					 					// X7_CDOMIN
				'P',;							 					// X7_TIPO
				'S',;							 					// X7_SEEK
				'BR4',;							 					// X7_ALIAS
				1,;									 				// X7_ORDEM
				'xFilial("BR4")+M->BA8_CDPADP',;  					// X7_CHAVE
				'',;								 				// X7_CONDIC
				'S'})								 				// X7_PROPRI				
				
				
					
dbSelectArea( 'SX7' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + '/'
			cTexto += STR0185 + aSX7[nI][1] + '/' + aSX7[nI][2] + CRLF //'Foi incluído o gatilho '
		EndIf

		RecLock( 'SX7', .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + '/'
			cTexto += STR0186 + aSX7[nI][1] + '/' + aSX7[nI][2] + CRLF //'Foi alterado o gatilho '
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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun?ao    ³ GeraSXB  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri?ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''
Local nTamSeek  := Len( SXB->XB_ALIAS )

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}


//Consulta o Procedimento do PLS-------------------------------------------------------------------------------------------------------------------
aAdd(aSXB,{	"PLSPSA",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				STR0190,; //XB_DESCRI //'Tabela Padrao'
				STR0190,; //XB_DESCSPA
				STR0190,; //XB_DESCENG
				'BA8',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSPSA",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				STR0194,; //XB_DESCRI //'Cd. Tabela + Tp.tab.'
				STR0194,; //XB_DESCSPA
				STR0194,; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPSA",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				STR0051,; //XB_DESCRI //'Filial'
				STR0051,; //XB_DESCSPA
				STR0051,; //XB_DESCENG
				'BA8_FILIAL',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSPSA",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				STR0195,; //XB_DESCRI //'Cod. Tabela'
				STR0195,; //XB_DESCSPA
				STR0195,; //XB_DESCENG
				'BA8_CODTAB',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPSA",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'03',; //XB_COLUNA
				STR0196,; //XB_DESCRI //'Cd.Pad.Saude'
				STR0196,; //XB_DESCSPA
				STR0196,; //XB_DESCENG
				'BA8_CODPAD',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSPSA",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'04',; //XB_COLUNA
				STR0197,; //XB_DESCRI //Codigo Proc.
				STR0197,; //XB_DESCSPA
				STR0197,; //XB_DESCENG
				'BA8_CODPRO',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPSA",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BA8->BA8_CODPRO',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPSA",; //XB_ALIAS
				'5',; //XB_TIPO
				'02',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BA8->BA8_DESCRI',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPSA",; //XB_ALIAS
				'6',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BA8->BA8_FILIAL == xFilial("BA8") .And. BA8->BA8_CODPAD == BF8->BF8_CODPAD .And. BA8->BA8_CODTAB ==BF8->BF8_CODINT+BF8->BF8_CODIGO',; //XB_CONTEM CODPAD = TABELA
				''}) //XB_WCONTEM
				
//Consulta RDA------------------------------------------------------------------------------------------------------------------------------------------
aAdd(aSXB,{	"PLSPRE",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				STR0198,; //XB_DESCRI //'RDA'
				STR0198,; //XB_DESCSPA
				STR0198,; //XB_DESCENG
				'BAU',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSPRE",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				STR0039,; //XB_DESCRI //'Código'
				STR0039,; //XB_DESCSPA
				STR0039,; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPRE",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				STR0051,; //XB_DESCRI //'Filial'
				STR0051,; //XB_DESCSPA
				STR0051,; //XB_DESCENG
				'BAU_FILIAL',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSPRE",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				STR0039,; //XB_DESCRI //'Código'
				STR0039,; //XB_DESCSPA
				STR0039,; //XB_DESCENG
				'BAu_CODIGO',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPRE",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'03',; //XB_COLUNA
				STR0199,; //XB_DESCRI //'Nome'
				STR0199,; //XB_DESCSPA
				STR0199,; //XB_DESCENG
				'BAU_NOME',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSPRE",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BAU->BAU_CODIGO',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPRE",; //XB_ALIAS
				'5',; //XB_TIPO
				'02',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BAU->BAU_NOME',; //XB_CONTEM
				''}) //XB_WCONTEM				

//Consulta a Tabela Padrao-------------------------------------------------------------------------------------------------------------------
aAdd(aSXB,{	"PLSTPE",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				STR0190,; //XB_DESCRI //'Tabela Padrao'
				STR0190,; //XB_DESCSPA
				STR0190,; //XB_DESCENG
				'BR8',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSTPE",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				STR0191,; //XB_DESCRI //'Tp.pad.saude + Cod.t'
				STR0191,; //XB_DESCSPA
				STR0191,; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSTPE",; //XB_ALIAS
				'2',; //XB_TIPO
				'02',; //XB_SEQ
				'02',; //XB_COLUNA
				STR0192,; //XB_DESCRI //Desc.tb.pd
				STR0192,; //XB_DESCSPA
				STR0192,; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSTPE",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				STR0193,; //XB_DESCRI //Tp.Pad.Saude
				STR0193,; //XB_DESCSPA
				STR0193,; //XB_DESCENG
				'BR8_CODPAD',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSTPE",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				STR0200,; //XB_DESCRI //'Cod.Tab.Pad.'
				STR0200,; //XB_DESCSPA
				STR0200,; //XB_DESCENG
				'BR8_CODPSA',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSTPE",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'03',; //XB_COLUNA
				STR0201,; //XB_DESCRI //'Desc.Tb.Pd'
				STR0201,; //XB_DESCSPA
				STR0201,; //XB_DESCENG
				'BR8_DESCRI',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSTPE",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'01',; //XB_COLUNA
				STR0202,; //XB_DESCRI //'Tp.Pad.Saude'
				STR0202,; //XB_DESCSPA
				STR0202,; //XB_DESCENG
				'BR8_CODPAD',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSTPE",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'02',; //XB_COLUNA
				STR0200,; //XB_DESCRI //'Cod.Tab.Pad.'
				STR0200,; //XB_DESCSPA
				STR0200,; //XB_DESCENG
				'BR8_CODPSA',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSTPE",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'03',; //XB_COLUNA
				STR0201,; //XB_DESCRI //'Desc.Tb.Pd'
				STR0201,; //XB_DESCSPA
				STR0201,; //XB_DESCENG
				'BR8_DESCRI',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSTPE",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_CODPAD',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSTPE",; //XB_ALIAS
				'5',; //XB_TIPO
				'02',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_CODPSA',; //XB_CONTEM
				''}) //XB_WCONTEM		

//-------------------------------------------------------------------------------------------				
//consulta o codigo da classificaão de risco
aAdd(aSXB,{	"PLSDIR",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'RE',; //XB_COLUNA
				'Diretorio e Arquivo ',; //XB_DESCRI
				'Diretorio e Arquivo ',; //XB_DESCSPA
				'Diretorio e Arquivo ',; //XB_DESCENG
				'SX5',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSDIR",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				' ',; //XB_DESCRI
				' ',; //XB_DESCSPA
				' ',; //XB_DESCENG
				'PLSPRODIR()',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSDIR",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				' ',; //XB_COLUNA
				' ',; //XB_DESCRI
				' ',; //XB_DESCSPA
				' ',; //XB_DESCENG
				'cRetDArq',; //XB_CONTEM
				''}) //XB_WCONTEM

//Consulta o Plano/Produto do PLS-------------------------------------------------------------------------------------------------------------------
aAdd(aSXB,{	"PLSPLA",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Plan. Saude/Versao  ',; //XB_DESCRI
				'Plan. Saude/Versao  ',; //XB_DESCSPA
				'Plan. Saude/Versao  ',; //XB_DESCENG
				'BI3',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSPLA",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Descricao',; //XB_DESCRI
				'Descricao',; //XB_DESCSPA
				'Descricao',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPLA",; //XB_ALIAS
				'2',; //XB_TIPO
				'02',; //XB_SEQ
				'01',; //XB_COLUNA
				'Codigo',; //XB_DESCRI
				'Codigo',; //XB_DESCSPA
				'Codigo',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM				
				
aAdd(aSXB,{	"PLSPLA",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Codigo',; //XB_DESCRI
				'Codigo',; //XB_DESCSPA
				'Codigo',; //XB_DESCENG
				'BI3_CODIGO',; //XB_CONTEM
				''}) //XB_WCONTEM

aAdd(aSXB,{	"PLSPLA",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Descricao',; //XB_DESCRI
				'Descricao',; //XB_DESCSPA
				'Descricao',; //XB_DESCENG
				'Bi3_DESCRI',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPLA",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'03',; //XB_COLUNA
				'Versao',; //XB_DESCRI
				'Versao',; //XB_DESCSPA
				'Versao',; //XB_DESCENG
				'BI3_VERSAO',; //XB_CONTEM
				''}) //XB_WCONTEM				

aAdd(aSXB,{	"PLSPLA",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'01',; //XB_COLUNA
				'Codigo',; //XB_DESCRI
				'Codigo',; //XB_DESCSPA
				'Codigo',; //XB_DESCENG
				'BI3_CODIGO',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPLA",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'02',; //XB_COLUNA
				'Descricao',; //XB_DESCRI
				'Descricao',; //XB_DESCSPA
				'Descricao',; //XB_DESCENG
				'Bi3_DESCRI',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPLA",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'03',; //XB_COLUNA
				'Versao',; //XB_DESCRI
				'Versao',; //XB_DESCSPA
				'Versao',; //XB_DESCENG
				'BI3_VERSAO',; //XB_CONTEM
				''}) //XB_WCONTEM		
				
aAdd(aSXB,{	"PLSPLA",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BI3->BI3_CODIGO',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSPLA",; //XB_ALIAS
				'6',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BI3->BI3_CODINT == PLSINTPAD()',; //XB_CONTEM CODPAD = TABELA
				''}) //XB_WCONTEM
				
//Consulta Local de Atendimento -------------------------------------------------------------------------------------------------------------
aAdd(aSXB,{	"PLSLAT",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Local de Atendimento',; //XB_DESCRI //'Local de Atendimento'
				'Local de Atendimento',; //XB_DESCSPA
				'Local de Atendimento',; //XB_DESCENG
				'BAX',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSLAT",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Codigo + Operadora +',; //XB_DESCRI
				'Codigo + Operadora +',; //XB_DESCSPA
				'Codigo + Operadora +',; //XB_DESCENG
				'',; //XB_CONTEM
				''}) //XB_WCONTEM	
				
aAdd(aSXB,{	"PLSLAT",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Codigo',; //XB_DESCRI //'Codigo'
				'Codigo',; //XB_DESCSPA
				'Codigo',; //XB_DESCENG
				'BAX_CODIGO',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSLAT",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Operadora',; //XB_DESCRI //'Operadora'
				'Operadora',; //XB_DESCSPA
				'Operadora',; //XB_DESCENG
				'BAX_CODINT',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSLAT",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'03',; //XB_COLUNA
				'Local',; //XB_DESCRI //'Local'
				'Local',; //XB_DESCSPA
				'Local',; //XB_DESCENG
				'BAX_CODLOC',; //XB_CONTEM
				''}) //XB_WCONTEM
				
aAdd(aSXB,{	"PLSLAT",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'04',; //XB_COLUNA
				'Especialid.',; //XB_DESCRI //'Local'
				'Especialid.',; //XB_DESCSPA
				'Especialid.',; //XB_DESCENG
				'BAX_CODESP',; //XB_CONTEM
				''}) //XB_WCONTEM															
				
aAdd(aSXB,{	"PLSLAT",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI //'Local de Atendimento'
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BAX->(BAX_CODINT+BAX_CODLOC)',; //XB_CONTEM
				''}) //XB_WCONTEM

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)

	If !MsSeek(PadR(aSXB[i,1], nTamSeek ) +aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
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
	IncProc(STR0187) //"Atualizando consultas padroes..." //"Atualizando consultas padroes..."
Next i

Return('SXB : ' + cTexto  + CHR(13) + CHR(10))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX1  ³ Autor ³ Segmento Saude        ³ Data ³ 11.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1 - Perguntas       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao Saúde                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSX1()
Local aArea 	:= GetArea()
Local aRegs 	:= {}
Local i	  		:= 0
Local j     	:= 0
Local lInclui	:= .F.
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local cTexto    := ''

cPerg 	:= PADR("PLSNOT", Len(SX1->X1_GRUPO))
aRegs 	:= {}
AADD(aRegs,{cPerg,"01",STR0188 	,"","","mv_ch1","N", 1,0,0 ,"C","","mv_par01",STR0208,"","","","",STR0209,"","","","","","","","","","","","","","","","","","","",""}) //"Notificação Via?" ###"Email" ### "Carta"
AADD(aRegs,{cPerg,"02",STR0189   ,"","","mv_ch2","C", 090,0,0,"C","NaoVazio()","mv_par02",""		,"","","","",""		,"","","","","","","","","","","","","","","","","","","",""}) //"Título Notificação"

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
	lInclui := !dbSeek(cPerg + aRegs[i,2])
	RecLock("SX1", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			FieldPut(j,aRegs[i,j])
		Endif
	Next
	MsUnlock()

	aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}

	If i == 1
		AADD(aHelpPor,STR0203) //'Informe Email para enviar notificação'
		AADD(aHelpPor,STR0204) //'de Reajuste da RDA por Email ou informe '
		AADD(aHelpPor,STR0205) //'Carta para enviar a notificação por Carta'
	ElseIf i == 2
		AADD(aHelpPor,STR0206) //'Titulo da Notificaçao que será '
		AADD(aHelpPor,STR0207) //'enviada por Email.'
	EndIf	
	
	PutSX1Help("P."+alltrim(cPerg)+aRegs[i,2]+".",aHelpPor,aHelpEng,aHelpSpa)
	
	cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
Next   

RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))