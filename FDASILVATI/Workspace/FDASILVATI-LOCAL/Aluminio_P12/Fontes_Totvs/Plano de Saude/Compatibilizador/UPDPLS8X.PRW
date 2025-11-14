#INCLUDE "protheus.ch"
#INCLUDE "updpls47.ch"
#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV '€€'
#DEFINE X3_RESERVOB chr(129)+"€'
#DEFINE X3_OBRIGAT 'ƒ€'
#DEFINE X3_NAOOBRIGAT 'þÀ'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLS8X()³ Autor ³ Microsiga             ³ Data ³ 11.05.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao das tabelas do GH    				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Hospitalar                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLS8X()
Local nOpca       	:= 0
Local aSays       	:= {}, aButtons := {}
Local aRecnoSM0		:= {}
Local lOpen     		:= .F.
Private nModulo 		:= 33 // modulo SIGAPLS
Private cMessage		:= ''
Private aArqUpd		:= {}
Private aREOPEN		:= {}
Private oMainWnd		:= nil
Private cCadastro	:= STR0001 //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   	:= "UPDPLS8X"
Private cFnc      	:= "THRM14"
Private cRef      	:= STR0002 //"Tabelas de Valorização X Tabelas de Preço"
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0003) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,"e demais ajustes referentes ao CHAMADO abaixo:") 
aadd(aSays,"   CHAMADO: " + cFnc)
aadd(aSays,STR0006 + cRef) // //"   Referência: "
aadd(aSays," ")
aadd(aSays, STR0007) // //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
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
If  Aviso(STR0008, STR0009, {STR0010,STR0011}) == 1  //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0012,STR0013,.F.) //### //"Processando"###"Aguarde , processando preparação dos arquivos"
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
Local cMask     	:= STR0014 //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI       	:= 0
Local nX       	:= 0
Local cCodigo		:= ""


// Insere os helps da rotina
U24PutHelp()

ProcRegua(1)
IncProc(STR0015) //"Verificando integridade dos dicionários...."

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
		cTexto += STR0016 + aRecnoSM0[nI][2]+CHR(13)+CHR(10) // // //"Empresa: "
		
		ProcRegua(8)
		
		Begin Transaction
		
			IncProc(STR0020) //"Atualizando dicionário de tabelas..."
		                   
			// Atualiza SX2
			cTexto += PLSAtuSX2()
					
			IncProc(STR0021) //"Atualizando dicionário de campos..."
			// Atualiza SX3
			cTexto += PlsAtuSX3()
	
			IncProc(STR0022) //"Atualizando dicionário de índices..."
			// Atualiza SIX
    		cTexto += PlsAtuSIX()
        
	        IncProc(STR0023) //"Atualizando dicionário de consultas padrões..."
			// Atualiza SXB
		    cTexto += PLSAtuSXB()		
	
			IncProc(STR0024) //"Atualizando dicionário de gatilhos..."
	    	// Atualiza SX7
		    cTexto += PLSAtuSX7()
		    
			// Atualiza SX3
			cTexto += PLSAtuSXA()
					    
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0025 +"["+aArqUpd[nx]+"]") //"Atualização concluída."
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0026,STR0027+ aArqUpd[nx] + STR0028 ,{STR0029},2) //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cTexto += STR0030 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto := STR0031 + CHR(13) + CHR(10) + cTexto //"Log da atualizacao "
		
		If !lSel
			cTexto+= STR0032 //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE "   FNC: "+" ["+cFnc+"]"+ STR0006  From 3,0 to 340,417 PIXEL //"   Referência: "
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
	Aviso( STR0001, STR0033, { "Ok" }, 2 ) //"Compatibilizador de Dicionários x Banco de dados"###"Atenção: Não foi possível abrir o arquivo de empresas!"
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
Local cTitulo  := STR0034 //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0035,STR0036,.F.)} //"Atualizando estruturas. Aguarde..."###"Atenção!"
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
		Aviso( cTitulo, STR0037, {"Ok"} ) //"Não existe bancos a consultar"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ",STR0038,STR0039,STR0040,STR0041,STR0042,STR0043,STR0039,STR0044 ; //"Grupo Emp"###"Descrição"###"Código"###"Empresa"###"Unidade"###"Filial"###"Descrição"###"Recno"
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
	
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0045 SIZE 60,007 PIXEL OF oDlg ; // //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDPLS05  ºAutor  ³Microsiga           º Data ³  08/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX3()
Local aSX3           := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := STR0046 + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10) //"SX3 - Dicionário de Campos"
Local cAlias         := ""
Local cFilNiv := 1
Local cFilUsa	:= '€€€€€€€€€€€€€€'
Local cReserv	:= 'þA'                         
Local nNivel  := 1
Local cObrRes := Chr(129)+Chr(128)
Local cObrUsa := Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(176)
Local nObrNiv := 1    
LOCAL cFilRes := Chr(128)+Chr(128)

aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B22_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0066,;			// X3_TITULO // //'Filial'
			STR0066,;			// X3_TITSPA //'Filial' //'Filial'
			STR0066,;			// X3_TITENG //'Filial' //'Filial'
			STR0067,;			// X3_DESCRIC // //'Filial do Sistema'
			STR0067,;			// X3_DESCSPA //'Filial do Sistema' //'Filial do Sistema'
			STR0067,;			// X3_DESCENG //'Filial do Sistema' //'Filial do Sistema'
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'033',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0047}) // //"Filial do Sistema"



aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B22_CODINT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0068,;			// X3_TITULO // //'Operadora'
			STR0068,;			// X3_TITSPA //'Operadora' //'Operadora'
			STR0068,;			// X3_TITENG //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCRIC //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCSPA //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCENG //'Operadora' //'Operadora'
			'@R !.!!!',;			// X3_PICTURE
			'PlsZero() .And. ExistCpo("BA0",M->B22_CODINT,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'PLSINTPAD(RETCODUSR())',;			// X3_RELACAO
			'B89PLS',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0048}) // //"Informe o código da operadora."



aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B22_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0069,;			// X3_TITULO // //'Tabela'
			STR0069,;			// X3_TITSPA //'Tabela' //'Tabela'
			STR0069,;			// X3_TITENG //'Tabela' //'Tabela'
			STR0070,;			// X3_DESCRIC // //'Código da Tabela'
			STR0070,;			// X3_DESCSPA //'Código da Tabela' //'Código da Tabela'
			STR0070,;			// X3_DESCENG //'Código da Tabela' //'Código da Tabela'
			'@!',;			// X3_PICTURE
			'ExistChav("B22",M->B22_CODINT+M->B22_CODTAB)',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'B22->( GetSx8Num("B22","B22_CODTAB") )',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0049}) // //"Informe o Código da Tabela"



aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B22_DESCRI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			150,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0071,;			// X3_TITULO // //'Descrição'
			STR0071,;			// X3_TITSPA //'Descrição' //'Descrição'
			STR0071,;			// X3_TITENG //'Descrição' //'Descrição'
			STR0072,;			// X3_DESCRIC // //'Descrição da Tabela'
			STR0072,;			// X3_DESCSPA //'Descrição da Tabela' //'Descrição da Tabela'
			STR0072,;			// X3_DESCENG //'Descrição da Tabela' //'Descrição da Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0050}) // //"Informe uma descrição para a Tabela"



aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B22_OBSERV',;			// X3_CAMPO
			'M',;			// X3_TIPO
			100,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0073,;			// X3_TITULO // //'Observacoes'
			STR0073,;			// X3_TITSPA //'Observacoes' //'Observacoes'
			STR0073,;			// X3_TITENG //'Observacoes' //'Observacoes'
			STR0073,;			// X3_DESCRIC //'Observacoes' //'Observacoes'
			STR0073,;			// X3_DESCSPA //'Observacoes' //'Observacoes'
			STR0073,;			// X3_DESCENG //'Observacoes'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0051}) // //"Digite as observações sobre a Tabela"


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B23_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0066,;			// X3_TITULO //'Filial'
			STR0066,;			// X3_TITSPA //'Filial'
			STR0066,;			// X3_TITENG //'Filial'
			STR0067,;			// X3_DESCRIC //'Filial do Sistema'
			STR0067,;			// X3_DESCSPA //'Filial do Sistema'
			STR0067,;			// X3_DESCENG //'Filial do Sistema'
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'033',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0067})  //'Filial do Sistema'



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B23_CODINT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0068,;			// X3_TITULO //'Operadora'
			STR0068,;			// X3_TITSPA //'Operadora'
			STR0068,;			// X3_TITENG //'Operadora'
			STR0068,;			// X3_DESCRIC //'Operadora'
			STR0068,;			// X3_DESCSPA //'Operadora'
			STR0068,;			// X3_DESCENG //'Operadora'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Iif(inclui,B22->B22_CODINT, B23->B23_CODINT)',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0074})  //'Informe o código da operadora.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B23_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0069,;			// X3_TITULO //'Tabela'
			STR0069,;			// X3_TITSPA //'Tabela'
			STR0069,;			// X3_TITENG //'Tabela'
			STR0070,;			// X3_DESCRIC //'Código da Tabela'
			STR0070,;			// X3_DESCSPA //'Código da Tabela'
			STR0070,;			// X3_DESCENG //'Código da Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Iif(inclui,B22->B22_CODTAB, B23->B23_CODTAB)',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0075})  //'Informe o Código da Tabela'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B23_CDPAD1',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0076,;			// X3_TITULO //'Cod. Padrão'
			STR0076,;			// X3_TITSPA //'Cod. Padrão'
			STR0076,;			// X3_TITENG //'Cod. Padrão'
			STR0077,;			// X3_DESCRIC //'Código Padrão'
			STR0077,;			// X3_DESCSPA //'Código Padrão'
			STR0077,;			// X3_DESCENG //'Código Padrão'
			'@!',;			// X3_PICTURE
			'PlsVldB23(M->B23_CDPAD1,"")',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'GETMV("MV_PLSTBPD")',;			// X3_RELACAO
			'B41PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0078,; //'Indica o código do tipo de tabela a qual'
			STR0079,; //'as informações aqui cadastradas se'
			STR0080})  //'referem.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B23_CDPRO1',;			// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0081,;			// X3_TITULO //'Cd Proc De'
			STR0081,;			// X3_TITSPA //'Cd Proc De'
			STR0081,;			// X3_TITENG //'Cd Proc De'
			STR0082,;			// X3_DESCRIC //'Código Tabela Padrão'
			STR0082,;			// X3_DESCSPA //'Código Tabela Padrão'
			STR0082,;			// X3_DESCENG //'Código Tabela Padrão'
			'@!',;			// X3_PICTURE
			'PlsVldB23(M->B23_CDPAD1,M->B23_CDPRO1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BRHPLS',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0083,; //'Indica o código do procedimento, para o'
			STR0084,; //'qual, serão cadastrados valores'
			STR0085})  //'específicos.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B23_DSPRO1',;			// X3_CAMPO
			'C',;			// X3_TIPO
			230,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0086,;			// X3_TITULO //'Ds Proc De'
			STR0086,;			// X3_TITSPA //'Ds Proc De'
			STR0086,;			// X3_TITENG //'Ds Proc De'
			STR0071,;			// X3_DESCRIC //'Descrição'
			STR0071,;			// X3_DESCSPA //'Descrição'
			STR0071,;			// X3_DESCENG //'Descrição'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BR8->(Posicione("BR8",1,xFilial("BR8")+B23->(B23_CDPAD1+B23_CDPRO1),"BR8_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'Posicione("BR8",1,xFilial("BR8")+B23->B23_CDPAD1+B23->B23_CDPRO1,"BR8_DESCRI")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0087})  //'Descrição do Procedimento'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B23_CDPAD2',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0076,;			// X3_TITULO //'Cod. Padrão'
			STR0076,;			// X3_TITSPA //'Cod. Padrão'
			STR0076,;			// X3_TITENG //'Cod. Padrão'
			STR0077,;			// X3_DESCRIC //'Código Padrão'
			STR0077,;			// X3_DESCSPA //'Código Padrão'
			STR0077,;			// X3_DESCENG //'Código Padrão'
			'@!',;			// X3_PICTURE
			'PlsVldB23(M->B23_CDPAD2,"")',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'GETMV("MV_PLSTBPD")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERVOB,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0078,; //'Indica o código do tipo de tabela a qual'
			STR0079,; //'as informações aqui cadastradas se'
			STR0080})  //'referem.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B23_CDPRO2',;			// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0088,;			// X3_TITULO //'Cd Proc Ate'
			STR0088,;			// X3_TITSPA //'Cd Proc Ate'
			STR0088,;			// X3_TITENG //'Cd Proc Ate'
			STR0082,;			// X3_DESCRIC //'Código Tabela Padrão'
			STR0082,;			// X3_DESCSPA //'Código Tabela Padrão'
			STR0082,;			// X3_DESCENG //'Código Tabela Padrão'
			'@!',;			// X3_PICTURE
			'PlsVldB23(M->B23_CDPAD2,M->B23_CDPRO2)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BRMPLS',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERVOB,;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0083,; //'Indica o código do procedimento, para o'
			STR0084,; //'qual, serão cadastrados valores'
			STR0085})  //'específicos.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B23_DSPRO2',;			// X3_CAMPO
			'C',;			// X3_TIPO
			230,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0089,;			// X3_TITULO //'Ds Proc Ate'
			STR0089,;			// X3_TITSPA //'Ds Proc Ate'
			STR0089,;			// X3_TITENG //'Ds Proc Ate'
			STR0071,;			// X3_DESCRIC //'Descrição'
			STR0071,;			// X3_DESCSPA //'Descrição'
			STR0071,;			// X3_DESCENG //'Descrição'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BR8->(Posicione("BR8",1,xFilial("BR8")+B23->(B23_CDPAD1+B23_CDPRO1),"BR8_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'Posicione("BR8",1,xFilial("BR8")+B23->B23_CDPAD2+B23->B23_CDPRO2,"BR8_DESCRI")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0090})  //'Descrição do Procedimento.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'B23_CODTDE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0091,;			// X3_TITULO //'Cod. TDE'
			STR0091,;			// X3_TITSPA //'Cod. TDE'
			STR0091,;			// X3_TITENG //'Cod. TDE'
			STR0092,;			// X3_DESCRIC //'Cod Tabela Co-Partip.'
			STR0093,;			// X3_DESCSPA //'Cod.Tabla Coparticipacion'
			STR0094,;			// X3_DESCENG //'Co-participat. table code'
			'@R !!!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BF8",M->B23_CODINT+M->B23_CODTDE,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BRQPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0095})  //'Informe o código da TDE.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'B23_CDTBUS',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0096,;			// X3_TITULO //'Tabela US'
			STR0096,;			// X3_TITSPA //'Tabela US'
			STR0096,;			// X3_TITENG //'Tabela US'
			STR0097,;			// X3_DESCRIC //'Codigo da Tabela de US'
			STR0097,;			// X3_DESCSPA //'Codigo da Tabela de US'
			STR0097,;			// X3_DESCENG //'Codigo da Tabela de US'
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("B27",M->B23_CODINT+M->B23_CDTBUS+"1",1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BRNPLS',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0098,; //'Informe o código da Tabela de Valorizaçã'
			STR0099})  //'referente aos valores de US.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'B23_QTDUS',;			// X3_CAMPO
			'N',;			// X3_TIPO
			13,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			"Referencia",;			// X3_TITULO //'Quant US'
			"Referencia",;			// X3_TITSPA //'Quant US'
			"Referencia",;			// X3_TITENG //'Quant US'
			"Referencia",;			// X3_DESCRIC //'Quantidade de US'
			"Referencia",;			// X3_DESCSPA //'Quantidade de US'
			"Referencia",;			// X3_DESCENG //'Quantidade de US'
			'@E 99,999,999.9999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'Empty(M->B23_CODTDE)',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0102})  //'Informe uma quantidade de US.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'B23_BANDUS',;			// X3_CAMPO
			'N',;			// X3_TIPO
			12,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0103,;			// X3_TITULO //'Banda US'
			STR0103,;			// X3_TITSPA //'Banda US'
			STR0103,;			// X3_TITENG //'Banda US'
			STR0104,;			// X3_DESCRIC //'Banda para US'
			STR0104,;			// X3_DESCSPA //'Banda para US'
			STR0104,;			// X3_DESCENG //'Banda para US'
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
STR0219})  //'Informe um valor de banda para US.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'15',;			// X3_ORDEM
			'B23_CDTBFM',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0105,;			// X3_TITULO //'Tabela Filme'
			STR0105,;			// X3_TITSPA //'Tabela Filme'
			STR0105,;			// X3_TITENG //'Tabela Filme'
			STR0106,;			// X3_DESCRIC //'Codigo da Tabela de Filme'
			STR0106,;			// X3_DESCSPA //'Codigo da Tabela de Filme'
			STR0106,;			// X3_DESCENG //'Codigo da Tabela de Filme'
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("B27",M->B23_CODINT+M->B23_CDTBFM+"2",1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BROPLS',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0098,; //'Informe o código da Tabela de Valorizaçã'
			STR0107})  //'referente aos valores de Filme.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'B23_QTDFM',;			// X3_CAMPO
			'N',;			// X3_TIPO
			13,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			STR0108,;			// X3_TITULO //'Quant Filme'
			STR0108,;			// X3_TITSPA //'Quant Filme'
			STR0108,;			// X3_TITENG //'Quant Filme'
			STR0109,;			// X3_DESCRIC //'Quantidade de Filme'
			STR0109,;			// X3_DESCSPA //'Quantidade de Filme'
			STR0109,;			// X3_DESCENG //'Quantidade de Filme'
			'@E 99,999,999.9999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'Empty(M->B23_CODTDE)',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0220})  //'Informe uma quantidade de Filme.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'17',;			// X3_ORDEM
			'B23_BANDFM',;			// X3_CAMPO
			'N',;			// X3_TIPO
			12,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0110,;			// X3_TITULO //'Banda Filme'
			STR0110,;			// X3_TITSPA //'Banda Filme'
			STR0110,;			// X3_TITENG //'Banda Filme'
			STR0111,;			// X3_DESCRIC //'Banda para Filme'
			STR0111,;			// X3_DESCSPA //'Banda para Filme'
			STR0111,;			// X3_DESCENG //'Banda para Filme'
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0112})  //'Informe um valor de banda para o Filme'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'18',;			// X3_ORDEM
			'B23_CDTBUC',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0113,;			// X3_TITULO //'Tabela UCO'
			STR0113,;			// X3_TITSPA //'Tabela UCO'
			STR0113,;			// X3_TITENG //'Tabela UCO'
			STR0114,;			// X3_DESCRIC //'Codigo da Tabela de UCO'
			STR0114,;			// X3_DESCSPA //'Codigo da Tabela de UCO'
			STR0114,;			// X3_DESCENG //'Codigo da Tabela de UCO'
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("B27",M->B23_CODINT+M->B23_CDTBUC+"3",1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BRPPLS',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0098,; //'Informe o código da Tabela de Valorizaçã'
			STR0115})  //'referente aos valores de UCO.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'19',;			// X3_ORDEM
			'B23_QTDUC',;			// X3_CAMPO
			'N',;			// X3_TIPO
			13,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			STR0116,;			// X3_TITULO //'Quant UCO'
			STR0116,;			// X3_TITSPA //'Quant UCO'
			STR0116,;			// X3_TITENG //'Quant UCO'
			STR0117,;			// X3_DESCRIC //'Quantidade UCO'
			STR0117,;			// X3_DESCSPA //'Quantidade UCO'
			STR0117,;			// X3_DESCENG //'Quantidade UCO'
			'@E 99,999,999.9999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'Empty(M->B23_CODTDE)',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0221})  //'Informe a quantidade de UCO'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'20',;			// X3_ORDEM
			'B23_BANDUC',;			// X3_CAMPO
			'N',;			// X3_TIPO
			12,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0118,;			// X3_TITULO //'Banda UCO'
			STR0118,;			// X3_TITSPA //'Banda UCO'
			STR0118,;			// X3_TITENG //'Banda UCO'
			STR0118,;			// X3_DESCRIC //'Banda UCO'
			STR0118,;			// X3_DESCSPA //'Banda UCO'
			STR0118,;			// X3_DESCENG //'Banda UCO'
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0119})  //'Informe um valor de banda para UCO.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'21',;			// X3_ORDEM
			'B23_PORTSL',;			// X3_CAMPO
			'N',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Porte Sala',;			// X3_TITULO
			'Porte Sala',;			// X3_TITSPA
			'Porte Sala',;			// X3_TITENG
			'Porte de Sala',;			// X3_DESCRIC
			'Porte de Sala',;			// X3_DESCSPA
			'Porte de Sala',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA
			"Informe o porte de Sala."})



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'22',;			// X3_ORDEM
			'B23_PORTAN',;			// X3_CAMPO
			'N',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Porte Anest',;			// X3_TITULO
			'Porte Anest',;			// X3_TITSPA
			'Porte Anest',;			// X3_TITENG
			'Porte Anestesico',;			// X3_DESCRIC
			'Porte Anestesico',;			// X3_DESCSPA
			'Porte Anestesico',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA
			"Informe o Porte Anestesico."})
/*EVERTON 5*/
         
aAdd(aSX3,{'B23',; 		//X3_ARQUIVO 
			'21',;			// X3_ORDEM
			'B23_CDPTAN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tb Port Anest',;			// X3_TITULO //'Tb Port Anest'
			'Tb Port Anest',;			// X3_TITSPA //'Tb Port Anest'
			'Tb Port Anest',;			// X3_TITENG //
			'Tabela Porte Anestesico',;			// X3_DESCRIC //'Tabela Porte Anestesico'
			'Tabela Porte Anestesico',;			// X3_DESCSPA //'Tabela Porte Anestesico'
			'Tabela Porte Anestesico',;			// X3_DESCENG //
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("B27",M->B23_CODINT+M->B23_CDPTAN+"4",1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BRRPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0098,; //'Informe o código da Tabela de Valorizaçã'
			'referente aos valores de Porte anestesico.'})
			
/*EVERTON 4*/
aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'22',;			// X3_ORDEM
			'B23_BANPTA',;			// X3_CAMPO
			'N',;			// X3_TIPO
			12,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'Banda Porte Anest',;			// X3_TITULO //'Banda Porte Anest'
			'Banda Porte Anest',;			// X3_TITSPA //'Banda Porte Anest'
			'Banda Porte Anest',;			// X3_TITENG //'Banda Porte Anest'
			'Banda Porte Anestesico',;			// X3_DESCRIC //'Banda Porte Anestesico'
			'Banda Porte Anestesico',;			// X3_DESCSPA //'Banda Porte Anestesico'
			'Banda Porte Anestesico',;			// X3_DESCENG //'Banda Porte Anestesico'
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0125})  //'Informe o Porte Anestesico.'

/*EVERTON*/

aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'24',;			// X3_ORDEM
			'B23_REGATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0126,;			// X3_TITULO //'Reg Atendto'
			STR0126,;			// X3_TITSPA //'Reg Atendto'
			STR0126,;			// X3_TITENG //'Reg Atendto'
			STR0127,;			// X3_DESCRIC //'Regime de Atendimento'
			STR0127,;			// X3_DESCSPA //'Regime de Atendimento'
			STR0127,;			// X3_DESCENG //'Regime de Atendimento'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0128,;			// X3_CBOX //'1=Internacao;2=Ambulatorial;3=Ambos'
			STR0128,;			// X3_CBOXSPA //'1=Internacao;2=Ambulatorial;3=Ambos'
			STR0128,;			// X3_CBOXENG //'1=Internacao;2=Ambulatorial;3=Ambos'
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0129})  //'Informe o Regime de Atendimento.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'25',;			// X3_ORDEM
			'B23_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0130,;			// X3_TITULO //'Finalidade'
			STR0130,;			// X3_TITSPA //'Finalidade'
			STR0130,;			// X3_TITENG //'Finalidade'
			STR0131,;			// X3_DESCRIC //'Finalidade Atendimento'
			STR0131,;			// X3_DESCSPA //'Finalidade Atendimento'
			STR0131,;			// X3_DESCENG //'Finalidade Atendimento'
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->B23_CODINT+M->B23_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0132})  //'Informe a Finalidade do Atendimento.'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'26',;			// X3_ORDEM
			'B23_DESCRI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			150,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0133,;			// X3_TITULO //'Ds Finalidad'
			STR0133,;			// X3_TITSPA //'Ds Finalidad'
			STR0133,;			// X3_TITENG //'Ds Finalidad'
			STR0134,;			// X3_DESCRIC //'Desc. Finalidade Atend.'
			STR0134,;			// X3_DESCSPA //'Desc. Finalidade Atend.'
			STR0134,;			// X3_DESCENG //'Desc. Finalidade Atend.'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0135})  //'Descrição da finalidade de atendimento'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'27',;			// X3_ORDEM
			'B23_CDNV01',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0136,;			// X3_TITULO //'Cd Niv 01'
			STR0136,;			// X3_TITSPA //'Cd Niv 01'
			STR0136,;			// X3_TITENG //'Cd Niv 01'
			STR0137,;			// X3_DESCRIC //'Cd Nível 01'
			STR0137,;			// X3_DESCSPA //'Cd Nível 01'
			STR0137,;			// X3_DESCENG //'Cd Nível 01'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0138})  //'Cd Nivel 01'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'28',;			// X3_ORDEM
			'B23_CDNV02',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0139,;			// X3_TITULO //'Cd Niv 02'
			STR0139,;			// X3_TITSPA //'Cd Niv 02'
			STR0139,;			// X3_TITENG //'Cd Niv 02'
			STR0140,;			// X3_DESCRIC //'Cd Nível 02'
			STR0140,;			// X3_DESCSPA //'Cd Nível 02'
			STR0140,;			// X3_DESCENG //'Cd Nível 02'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0141})  //'Cd Nivel 02'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'29',;			// X3_ORDEM
			'B23_CDNV03',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0142,;			// X3_TITULO //'Cd Niv 03'
			STR0142,;			// X3_TITSPA //'Cd Niv 03'
			STR0142,;			// X3_TITENG //'Cd Niv 03'
			STR0143,;			// X3_DESCRIC //'Cd Nível 03'
			STR0143,;			// X3_DESCSPA //'Cd Nível 03'
			STR0143,;			// X3_DESCENG //'Cd Nível 03'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0144})  //'Cd Nivel 03'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'30',;			// X3_ORDEM
			'B23_CDNV04',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0145,;			// X3_TITULO //'Cd Niv 04'
			STR0145,;			// X3_TITSPA //'Cd Niv 04'
			STR0145,;			// X3_TITENG //'Cd Niv 04'
			STR0146,;			// X3_DESCRIC //'Cd Nível 04'
			STR0146,;			// X3_DESCSPA //'Cd Nível 04'
			STR0146,;			// X3_DESCENG //'Cd Nível 04'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0147})  //'Cd Nivel 04'


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'31',;			// X3_ORDEM
			'B23_NIVEL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0148,;			// X3_TITULO //'Nível'
			STR0148,;			// X3_TITSPA //'Nível'
			STR0148,;			// X3_TITENG //'Nível'
			STR0148,;			// X3_DESCRIC //'Nível'
			STR0148,;			// X3_DESCSPA //'Nível'
			STR0148,;			// X3_DESCENG //'Nível'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'‘€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0149})  //'Nivel'
			
aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'32',;			// X3_ORDEM
			'B23_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigência Ini',;			// X3_TITULO
			'Vigência Ini',;			// X3_TITSPA
			'Vigência Ini',;			// X3_TITENG
			'Vigencia Inicial',;			// X3_DESCRIC
			'Vigencia Inicial',;			// X3_DESCSPA
			'Vigencia Inicial',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe a data inicial da Vigência."})



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'33',;			// X3_ORDEM
			'B23_VIGFIM',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigência Fim',;			// X3_TITULO
			'Vigência Fim',;			// X3_TITSPA
			'Vigência Fim',;			// X3_TITENG
			'Vigência Final',;			// X3_DESCRIC
			'Vigência Final',;			// X3_DESCSPA
			'Vigência Final',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe a data final da Vigencia."})
			
aAdd(aSX3,{	'B27',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B27_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0066,;			// X3_TITULO // //'Filial'
			STR0066,;			// X3_TITSPA //'Filial' //'Filial'
			STR0066,;			// X3_TITENG //'Filial' //'Filial'
			STR0067,;			// X3_DESCRIC // //'Filial do Sistema'
			STR0067,;			// X3_DESCSPA //'Filial do Sistema' //'Filial do Sistema'
			STR0067,;			// X3_DESCENG //'Filial do Sistema' //'Filial do Sistema'
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'033',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA
			STR0047}) // //"Filial do sistema"

aAdd(aSX3,{	'B27',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B27_CODINT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0068,;			// X3_TITULO // //'Operadora'
			STR0068,;			// X3_TITSPA //'Operadora' //'Operadora'
			STR0068,;			// X3_TITENG //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCRIC //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCSPA //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCENG //'Operadora' //'Operadora'
			'@R !.!!!',;			// X3_PICTURE
			'PlsZero() .And. ExistCpo("BA0",M->B27_CODINT,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'PLSINTPAD(RETCODUSR())',;			// X3_RELACAO
			'B89PLS',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			' ',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0048}) // //"Informe o Código da Operadora."


aAdd(aSX3,{	'B27',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B27_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0069,;			// X3_TITULO // //'Tabela'
			STR0069,;			// X3_TITSPA //'Tabela' //'Tabela'
			STR0069,;			// X3_TITENG //'Tabela' //'Tabela'
			STR0070,;			// X3_DESCRIC // //'Código da Tabela'
			STR0070,;			// X3_DESCSPA //'Código da Tabela' //'Código da Tabela'
			STR0070,;			// X3_DESCENG //'Código da Tabela' //'Código da Tabela'
			'@!',;			// X3_PICTURE
			'ExistChav("B27",M->B27_CODINT+M->B27_CODTAB)',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'B27->( GetSx8Num("B27","B27_CODTAB") )',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0049}) // //"Informe o Código da Tabela"



aAdd(aSX3,{	'B27',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B27_DESCRI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			30,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0071,;			// X3_TITULO // //'Descrição'
			STR0071,;			// X3_TITSPA //'Descrição' //'Descrição'
			STR0071,;			// X3_TITENG //'Descrição' //'Descrição'
			STR0072,;			// X3_DESCRIC // //'Descrição da Tabela'
			STR0072,;			// X3_DESCSPA //'Descrição da Tabela' //'Descrição da Tabela'
			STR0072,;			// X3_DESCENG //'Descrição da Tabela' //'Descrição da Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0050}) //"Informe uma Descrição para a Tabela"



aAdd(aSX3,{	'B27',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B27_TIPO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0150,;			// X3_TITULO // //'Tipo'
			STR0150,;			// X3_TITSPA //'Tipo' //'Tipo'
			STR0150,;			// X3_TITENG //'Tipo' //'Tipo'
			STR0151,;			// X3_DESCRIC // //'Tipo de Tabela'
			STR0151,;			// X3_DESCSPA //'Tipo de Tabela' //'Tipo de Tabela'
			STR0151,;			// X3_DESCENG //'Tipo de Tabela' //'Tipo de Tabela'
			'@!',;			// X3_PICTURE
			'Vazio() .or. Pertence("1234")',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=US;2=Filme;3=UCO;4=Porte',;			// X3_CBOX // //
			'1=US;2=Filme;3=UCO;4=Porte',;			// X3_CBOXSPA //'1=US;2=Filme;3=UCO' //'1=US;2=Filme;3=UCO'
			'1=US;2=Filme;3=UCO;4=Porte',;			// X3_CBOXENG //'1=US;2=Filme;3=UCO' //'1=US;2=Filme;3=UCO'
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'',;			// X3_IDXSRV
			'',;			// X3_ORTOGRA
			'',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0052}) // //"Informe o Tipo da Tabela"



aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B28_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0066,;			// X3_TITULO // //'Filial'
			STR0066,;			// X3_TITSPA //'Filial' //'Filial'
			STR0066,;			// X3_TITENG //'Filial' //'Filial'
			STR0067,;			// X3_DESCRIC // //'Filial do Sistema'
			STR0067,;			// X3_DESCSPA //'Filial do Sistema' //'Filial do Sistema'
			STR0067,;			// X3_DESCENG //'Filial do Sistema' //'Filial do Sistema'
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'033',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0047}) // //"Filial do sistema"



aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B28_CODINT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0068,;			// X3_TITULO // //'Operadora'
			STR0068,;			// X3_TITSPA //'Operadora' //'Operadora'
			STR0068,;			// X3_TITENG //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCRIC //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCSPA //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCENG //'Operadora' //'Operadora'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'Iif(inclui, M->B27_CODINT, B27->B27_CODINT)',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0053}) // //"Código da Operadora"



aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B28_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0069,;			// X3_TITULO // //'Tabela'
			STR0069,;			// X3_TITSPA //'Tabela' //'Tabela'
			STR0069,;			// X3_TITENG //'Tabela' //'Tabela'
			STR0070,;			// X3_DESCRIC // //'Código da Tabela'
			STR0070,;			// X3_DESCSPA //'Código da Tabela' //'Código da Tabela'
			STR0070,;			// X3_DESCENG //'Código da Tabela' //'Código da Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'Iif(inclui, M->B27_CODTAB, B27->B27_CODTAB)',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0054}) // //"Código da Tabela"



aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B28_SEQUEN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0153,;			// X3_TITULO // //'Sequência'
			STR0153,;			// X3_TITSPA //'Secuencia' //'Sequência'
			STR0153,;			// X3_TITENG //'Sequence' //'Sequência'
			STR0153,;			// X3_DESCRIC //'Sequência' //'Sequência'
			STR0153,;			// X3_DESCSPA //'Secuencia' //'Sequência'
			STR0153,;			// X3_DESCENG //'Sequence' //'Sequência'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'†€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0055}) // //"Código Sequencial"



aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B28_VALOR',;			// X3_CAMPO
			'N',;			// X3_TIPO
			12,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			STR0154,;			// X3_TITULO // //'Valor'
			STR0154,;			// X3_TITSPA //'Valor' //'Valor'
			STR0154,;			// X3_TITENG //'Valor' //'Valor'
			STR0154,;			// X3_DESCRIC //'Valor' //'Valor'
			STR0154,;			// X3_DESCSPA //'Valor' //'Valor'
			STR0154,;			// X3_DESCENG //'Valor' //'Valor'
			'@E 99,999,999.9999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'S',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0056}) // //"Informe o Valor de Referencia"


/*everton 2*/
aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B28_PTANES',;			// X3_CAMPO
			'N',;			// X3_TIPO
			13,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0123,;			// X3_TITULO //'Porte Anest'
			STR0123,;			// X3_TITSPA //'Porte Anest'
			STR0123,;			// X3_TITENG //'Porte Anest'
			STR0124,;			// X3_DESCRIC //'Porte Anestesico'
			STR0124,;			// X3_DESCSPA //'Porte Anestesico'
			STR0124,;			// X3_DESCENG //'Porte Anestesico'
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BKF",FwFldGet("B27_CODINT")+cValToChar(FwFldGet("B28_PTANES")),2)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'FwFldGet("B27_TIPO") == "4"',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME                 
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0098,; //'Informe o código da Tabela de Valorizaçã'
			'referente aos valores de Porte anestesico.'})
/*everton*/

aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B28_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0155,;			// X3_TITULO // //'Vigência Ini'
			STR0155,;			// X3_TITSPA //'Vigência Ini' //'Vigência Ini'
			STR0155,;			// X3_TITENG //'Vigência Ini' //'Vigência Ini'
			STR0156,;			// X3_DESCRIC // //'Vigencia Inicial'
			STR0156,;			// X3_DESCSPA //'Vigencia Inicial' //'Vigencia Inicial'
			STR0156,;			// X3_DESCENG //'Vigencia Inicial' //'Vigencia Inicial'
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0057}) // //"Informe a data inicial da Vigência."



aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B28_VIGFIM',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0157,;			// X3_TITULO // //'Vigência Fim'
			STR0157,;			// X3_TITSPA //'Vigência Fim' //'Vigência Fim'
			STR0157,;			// X3_TITENG //'Vigência Fim' //'Vigência Fim'
			STR0158,;			// X3_DESCRIC // //'Vigência Final'
			STR0158,;			// X3_DESCSPA //'Vigência Final' //'Vigência Final'
			STR0158,;			// X3_DESCENG //'Vigência Final' //'Vigência Final'
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0058}) // //"Informe a data final da Vigencia."



aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B28_OBSERV',;			// X3_CAMPO
			'M',;			// X3_TIPO
			100,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0073,;			// X3_TITULO // //'Observacoes'
			STR0073,;			// X3_TITSPA //'Observacoes' //'Observacoes'
			STR0073,;			// X3_TITENG //'Observacoes' //'Observacoes'
			STR0073,;			// X3_DESCRIC //'Observacoes' //'Observacoes'
			STR0073,;			// X3_DESCSPA //'Observacoes' //'Observacoes'
			STR0073,;			// X3_DESCENG //'Observacoes'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0059}) // //"Informe as observações da Tabela."
          
aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B24_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0066,;			// X3_TITULO // //'Filial'
			STR0066,;			// X3_TITSPA //'Filial' //'Filial'
			STR0066,;			// X3_TITENG //'Filial' //'Filial'
			STR0067,;			// X3_DESCRIC // //'Filial do Sistema'
			STR0067,;			// X3_DESCSPA //'Filial do Sistema' //'Filial do Sistema'
			STR0067,;			// X3_DESCENG //'Filial do Sistema' //'Filial do Sistema'
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'033',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0047}) // //"Filial do sistema"



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B24_CODIGO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0159,;			// X3_TITULO // //'Código'
			STR0159,;			// X3_TITSPA //'Código' //'Código'
			STR0159,;			// X3_TITENG //'Código' //'Código'
			STR0160,;			// X3_DESCRIC // //'Código RDA'
			STR0160,;			// X3_DESCSPA //'Código RDA' //'Código RDA'
			STR0160,;			// X3_DESCENG //'Código RDA' //'Código RDA'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0060}) // //"Código da RDA"



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B24_TABPRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0161,;			// X3_TITULO // //'Tab. Preço'
			STR0161,;			// X3_TITSPA //'Tab. Preço' //'Tab. Preço'
			STR0161,;			// X3_TITENG //'Tab. Preço' //'Tab. Preço'
			STR0161,;			// X3_DESCRIC //'Tab. Preço' //'Tab. Preço'
			STR0161,;			// X3_DESCSPA //'Tab. Preço' //'Tab. Preço'
			STR0161,;			// X3_DESCENG //'Tab. Preço' //'Tab. Preço'
			'@!',;			// X3_PICTURE
			'PLSVLDB24()',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0061}) // //"Código da Tabela de Preço"



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B24_DESTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0071,;			// X3_TITULO // //'Descrição'
			STR0071,;			// X3_TITSPA //'Descrição' //'Descrição'
			STR0071,;			// X3_TITENG //'Descrição' //'Descrição'
			STR0072,;			// X3_DESCRIC // //'Descrição da Tabela'
			STR0072,;			// X3_DESCSPA //'Descrição da Tabela' //'Descrição da Tabela'
			STR0072,;			// X3_DESCENG //'Descrição da Tabela' //'Descrição da Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Iif(inclui, "", B22->(Posicione("B22",1,xFilial("B22")+B24->(B24_CODINT+B24_TABPRE),"B22_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0062}) // //"Descrição da Tabela de Preço"



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B24_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0162,;			// X3_TITULO // //'Vig.Inicial'
			STR0162,;			// X3_TITSPA //'Vig.Inicial' //'Vig.Inicial'
			STR0162,;			// X3_TITENG //'Vig.Inicial' //'Vig.Inicial'
			STR0156,;			// X3_DESCRIC // //'Vigencia Inicial'
			STR0156,;			// X3_DESCSPA //'Vigencia Inicial' //'Vigencia Inicial'
			STR0156,;			// X3_DESCENG //'Vigencia Inicial' //'Vigencia Inicial'
			'',;			// X3_PICTURE
			'PlsVldB24()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0057}) // //"Informe a data inicial da Vigência."



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B24_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0163,;			// X3_TITULO // //'Vig.Final'
			STR0163,;			// X3_TITSPA //'Vig.Final' //'Vig.Final'
			STR0163,;			// X3_TITENG //'Vig.Final' //'Vig.Final'
			STR0158,;			// X3_DESCRIC // //'Vigência Final'
			STR0158,;			// X3_DESCSPA //'Vigência Final' //'Vigência Final'
			STR0158,;			// X3_DESCENG //'Vigência Final' //'Vigência Final'
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldB24()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0063}) // //"Informe a data final da Vigência."



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B24_OBSERV',;			// X3_CAMPO
			'M',;			// X3_TIPO
			100,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0073,;			// X3_TITULO // //'Observacoes'
			STR0073,;			// X3_TITSPA //'Observacoes' //'Observacoes'
			STR0073,;			// X3_TITENG //'Observacoes' //'Observacoes'
			STR0073,;			// X3_DESCRIC //'Observacoes' //'Observacoes'
			STR0073,;			// X3_DESCSPA //'Observacoes' //'Observacoes'
			STR0073,;			// X3_DESCENG //'Observacoes'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0059}) // //"Informe as observações da Tabela."



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B24_CODINT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0068,;			// X3_TITULO // //'Operadora'
			STR0068,;			// X3_TITSPA //'Operadora' //'Operadora'
			STR0068,;			// X3_TITENG //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCRIC //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCSPA //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCENG //'Operadora' //'Operadora'
			'@R !.!!!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cCodInt',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0064}) // //"Código da Operadora."



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B24_CODLOC',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0164,;			// X3_TITULO // //'Código Local'
			STR0164,;			// X3_TITSPA //'Código Local' //'Código Local'
			STR0164,;			// X3_TITENG //'CódigADMINo Local' //'Código Local'
			STR0165,;			// X3_DESCRIC // //'Cod.Local de Atendimento'
			STR0165,;			// X3_DESCSPA //'Cod.Local de Atendimento' //'Cod.Local de Atendimento'
			STR0165,;			// X3_DESCENG //'Cod.Local de Atendimento' //'Cod.Local de Atendimento'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cCodLoc',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA         
			'',;			// X3_TELA			
			STR0065}) // //"Código do Local de Atendimento."

aAdd(aSX3,{	'B29',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B29_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0066,;			// X3_TITULO // //'Filial'
			STR0066,;			// X3_TITSPA //'Filial' //'Filial'
			STR0066,;			// X3_TITENG //'Filial' //'Filial'
			STR0067,;			// X3_DESCRIC // //'Filial do Sistema'
			STR0067,;			// X3_DESCSPA //'Filial do Sistema' //'Filial do Sistema'
			STR0067,;			// X3_DESCENG //'Filial do Sistema' //'Filial do Sistema'
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'033',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0047}) // //"Filial do sistema"



aAdd(aSX3,{	'B29',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B29_CODIGO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0159,;			// X3_TITULO // //'Código'
			STR0159,;			// X3_TITSPA //'Código' //'Código'
			STR0159,;			// X3_TITENG //'Código' //'Código'
			STR0160,;			// X3_DESCRIC // //'Código RDA'
			STR0160,;			// X3_DESCSPA //'Código RDA' //'Código RDA'
			STR0160,;			// X3_DESCENG //'Código RDA' //'Código RDA'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0060}) // //"Código da RDA"



aAdd(aSX3,{	'B29',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B29_TABPRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab. Preço',;			// X3_TITULO
			'Tab. Preço',;			// X3_TITSPA
			'Tab. Preço',;			// X3_TITENG
			'Tab. Preço',;			// X3_DESCRIC
			'Tab. Preço',;			// X3_DESCSPA
			'Tab. Preço',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. (PlsVldB24() .and. PlsVldB29())',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Código da Tabela de Preço.'}) 


aAdd(aSX3,{	'B29',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B29_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig.Inicial',;			// X3_TITULO
			'Vig.Inicial',;			// X3_TITSPA
			'Vig.Inicial',;			// X3_TITENG
			'Vigencia Inicial',;			// X3_DESCRIC
			'Vigencia Inicial',;			// X3_DESCSPA
			'Vigencia Inicial',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldB29()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe a data inicial da Vigência.'}) 


aAdd(aSX3,{	'B29',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B29_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig.Final',;			// X3_TITULO
			'Vig.Final',;			// X3_TITSPA
			'Vig.Final',;			// X3_TITENG
			'Vigência Final',;			// X3_DESCRIC
			'Vigência Final',;			// X3_DESCSPA
			'Vigência Final',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldB29()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe a data final da Vigência.'}) 

aAdd(aSX3,{	'B29',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B29_DESTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0071,;			// X3_TITULO // //'Descrição'
			STR0071,;			// X3_TITSPA //'Descrição' //'Descrição'
			STR0071,;			// X3_TITENG //'Descrição' //'Descrição'
			STR0072,;			// X3_DESCRIC // //'Descrição da Tabela'
			STR0072,;			// X3_DESCSPA //'Descrição da Tabela' //'Descrição da Tabela'
			STR0072,;			// X3_DESCENG //'Descrição da Tabela' //'Descrição da Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Iif(inclui,"",B22->(Posicione("B22",1,xFilial("B22")+B29->(B29_CODINT+B29_TABPRE),"B22_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0062}) // //"Descrição da Tabela de Preço"


aAdd(aSX3,{	'B29',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B29_OBSERV',;			// X3_CAMPO
			'M',;			// X3_TIPO
			100,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0073,;			// X3_TITULO // //'Observacoes'
			STR0073,;			// X3_TITSPA //'Observacoes' //'Observacoes'
			STR0073,;			// X3_TITENG //'Observacoes' //'Observacoes'
			STR0073,;			// X3_DESCRIC //'Observacoes' //'Observacoes'
			STR0073,;			// X3_DESCSPA //'Observacoes' //'Observacoes'
			STR0073,;			// X3_DESCENG //'Observacoes'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0059}) // //"Informe as observações da Tabela."



aAdd(aSX3,{	'B29',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B29_CODINT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0068,;			// X3_TITULO // //'Operadora'
			STR0068,;			// X3_TITSPA //'Operadora' //'Operadora'
			STR0068,;			// X3_TITENG //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCRIC //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCSPA //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCENG //'Operadora' //'Operadora'
			'@R !.!!!',;			// X3_PICTURE
			'PlsVldInt(M->B29_CODINT)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'PLSINTPAD()',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA			
			STR0064}) // //"Código da Operadora."

aAdd(aSX3,{	'BBI',; 		//X3_ARQUIVO 
			'15',;			// X3_ORDEM
			'BBI_VIGDE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigencia De',;			// X3_TITULO
			'De Vigencia',;			// X3_TITSPA
			'Valid from',;			// X3_TITENG
			'Vigência De',;			// X3_DESCRIC
			'De Vigencia',;			// X3_DESCSPA
			'Valid from',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBBI()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica a data inicial de vigência do plano.'}) 


aAdd(aSX3,{	'BBI',; 		//X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'BBI_VIGATE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigencia Ate',;			// X3_TITULO
			'A Vigencia',;			// X3_TITSPA
			'Valid to',;			// X3_TITENG
			'Vigência Até',;			// X3_DESCRIC
			'A Vigencia',;			// X3_DESCSPA
			'Valid to',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBBI()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica a data final de vigência do plano.'}) 


aAdd(aSX3,{	'BBI',; 		//X3_ARQUIVO 
			'21',;			// X3_ORDEM
			'BBI_TABPRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab. Preço',;			// X3_TITULO
			'Tab. Preço',;			// X3_TITSPA
			'Tab. Preço',;			// X3_TITENG
			'Tab. Preço',;			// X3_DESCRIC
			'Tab. Preço',;			// X3_DESCSPA
			'Tab. Preço',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. ( PLSVLDB24() .AND. PLSVLDBBI() )',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
	'Código da Tabela de Preço para Pagamento'}) 

aAdd(aSX3,{	'BBI',; 		//X3_ARQUIVO 
			'22',;			// X3_ORDEM
			'BBI_DESTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0071,;			// X3_TITULO // //'Descrição'
			STR0071,;			// X3_TITSPA //'Descrição' //'Descrição'
			STR0071,;			// X3_TITENG //'Descrição' //'Descrição'
			STR0072,;			// X3_DESCRIC // //'Descrição da Tabela'
			STR0072,;			// X3_DESCSPA //'Descrição da Tabela' //'Descrição da Tabela'
			STR0072,;			// X3_DESCENG //'Descrição da Tabela' //'Descrição da Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Iif(inclui,"",B22->(Posicione("B22",1,xFilial("B22")+PlsIntPad()+BBI->BBI_TABPRE,"B22_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

                
aAdd(aSX3,{	'BBI',; 		//X3_ARQUIVO 
			'23',;			// X3_ORDEM
			'BBI_TABREC',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0263,;			// X3_TITULO	//
			STR0263,;			// X3_TITSPA
			STR0263,;			// X3_TITENG
			STR0264,;			// X3_DESCRIC	
			STR0264,;			// X3_DESCSPA
			STR0264,;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. PLSVLDB24()',;			// X3_VALID
			X3_NAOUSADO,;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0267})	//"Código da Tabela de Preço para Cobrança"



aAdd(aSX3,{	'BBI',; 		//X3_ARQUIVO 
			'24',;			// X3_ORDEM
			'BBI_DESTBR',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0265,;			// X3_TITULO	
			STR0265,;			// X3_TITSPA
			STR0265,;			// X3_TITENG
			STR0072,;			// X3_DESCRIC
			STR0072,;			// X3_DESCSPA
			STR0072,;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;			// X3_USADO
			'B22->(Posicione("B22",1,xFilial("B22")+PlsIntPad()+BBI->BBI_TABREC,"B22_DESCRI"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

aAdd(aSX3,{	'BC5',; 		//X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'BC5_TABPRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0161,;			// X3_TITULO // //'Tab. Preço'
			STR0161,;			// X3_TITSPA //'Tab. Preço' //'Tab. Preço'
			STR0161,;			// X3_TITENG //'Tab. Preço' //'Tab. Preço'
			STR0161,;			// X3_DESCRIC //'Tab. Preço' //'Tab. Preço'
			STR0161,;			// X3_DESCSPA //'Tab. Preço' //'Tab. Preço'
			STR0161,;			// X3_DESCENG //'Tab. Preço' //'Tab. Preço'
			'@!',;			// X3_PICTURE
			'Vazio() .or. PLSVLDB24()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0266})



aAdd(aSX3,{	'BC5',; 		//X3_ARQUIVO 
			'17',;			// X3_ORDEM
			'BC5_DESTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0071,;			// X3_TITULO // //'Descrição'
			STR0071,;			// X3_TITSPA //'Descrição' //'Descrição'
			STR0071,;			// X3_TITENG //'Descrição' //'Descrição'
			STR0072,;			// X3_DESCRIC // //'Descrição da Tabela'
			STR0072,;			// X3_DESCSPA //'Descrição da Tabela' //'Descrição da Tabela'
			STR0072,;			// X3_DESCENG //'Descrição da Tabela' //'Descrição da Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui, "", B22->(Posicione("B22",1,xFilial("B22")+BC5->BC5_CODINT+BC5->BC5_TABPRE,"B22_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'Posicione("B22",1,xFilial("B22")+BC5->BC5_CODINT+BC5->BC5_TABPRE,"B22_DESCRI")',; // X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

aAdd(aSX3,{	'BC5',; 		//X3_ARQUIVO 
			'18',;			// X3_ORDEM
			'BC5_TABREC',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0263,;			// X3_TITULO
			STR0263,;			// X3_TITSPA
			STR0263,;			// X3_TITENG
			STR0264,;			// X3_DESCRIC
			STR0264,;			// X3_DESCSPA
			STR0264,;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. PLSVLDB24()',;			// X3_VALID
			X3_NAOUSADO,;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0267})	//"Código da Tabela de Preço para Cobrança"



aAdd(aSX3,{	'BC5',; 		//X3_ARQUIVO 
			'19',;			// X3_ORDEM
			'BC5_DESTBR',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0265,;			// X3_TITULO	
			STR0265,;			// X3_TITSPA
			STR0265,;			// X3_TITENG
			STR0072,;			// X3_DESCRIC
			STR0072,;			// X3_DESCSPA
			STR0072,;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;			// X3_USADO
			'B22->(Posicione("B22",1,xFilial("B22")+PlsIntPad()+BC5->BC5_TABREC,"B22_DESCRI"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

aAdd(aSX3,{	'BS0',; 		//X3_ARQUIVO 
			'19',;			// X3_ORDEM
			'BS0_TABPRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0161,;			// X3_TITULO // //'Tab. Preço'
			STR0161,;			// X3_TITSPA //'Tab. Preço' //'Tab. Preço'
			STR0161,;			// X3_TITENG //'Tab. Preço' //'Tab. Preço'
			STR0161,;			// X3_DESCRIC //'Tab. Preço' //'Tab. Preço'
			STR0161,;			// X3_DESCSPA //'Tab. Preço' //'Tab. Preço'
			STR0161,;			// X3_DESCENG //'Tab. Preço' //'Tab. Preço'
			'@!',;			// X3_PICTURE
			'Vazio() .or. PLSVLDBS0()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0266})

aAdd(aSX3,{	'BS0',; 		//X3_ARQUIVO 
			'20',;			// X3_ORDEM
			'BS0_DESTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0071,;			// X3_TITULO // //'Descrição'
			STR0071,;			// X3_TITSPA //'Descrição' //'Descrição'
			STR0071,;			// X3_TITENG //'Descrição' //'Descrição'
			STR0072,;			// X3_DESCRIC // //'Descrição da Tabela'
			STR0072,;			// X3_DESCSPA //'Descrição da Tabela' //'Descrição da Tabela'
			STR0072,;			// X3_DESCENG //'Descrição da Tabela' //'Descrição da Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Iif(inclui,"",B22->(Posicione("B22",1,xFilial("B22")+PlsIntPad()+BS0->BS0_TABPRE,"B22_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP
	            
aAdd(aSX3,{	'BS0',; 		//X3_ARQUIVO 
			'21',;			// X3_ORDEM
			'BS0_TABREC',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0263,;			// X3_TITULO
			STR0263,;			// X3_TITSPA
			STR0263,;			// X3_TITENG
			STR0264,;			// X3_DESCRIC
			STR0264,;			// X3_DESCSPA
			STR0264,;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. PLSVLDB24()',;			// X3_VALID
			X3_NAOUSADO,;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0267})



aAdd(aSX3,{	'BS0',; 		//X3_ARQUIVO 
			'22',;			// X3_ORDEM
			'BS0_DESTBR',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0265,;			// X3_TITULO	
			STR0265,;			// X3_TITSPA
			STR0265,;			// X3_TITENG
			STR0072,;			// X3_DESCRIC
			STR0072,;			// X3_DESCSPA
			STR0072,;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;			// X3_USADO
			'B22->(Posicione("B22",1,xFilial("B22")+PlsIntPad()+BS0->BS0_TABREC,"B22_DESCRI"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP
				 
aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B30_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0066,;			// X3_TITULO // //'Filial'
			STR0066,;			// X3_TITSPA //'Filial' //'Filial'
			STR0066,;			// X3_TITENG //'Filial' //'Filial'
			STR0066,;			// X3_DESCRIC //'Filial' //'Filial'
			STR0066,;			// X3_DESCSPA //'Filial' //'Filial'
			STR0066,;			// X3_DESCENG //'Filial' //'Filial'
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'033',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B30_CODINT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0068,;			// X3_TITULO //'Operadora' //'Operadora'
			STR0068,;			// X3_TITSPA // //'Operadora'
			STR0068,;			// X3_TITENG //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCRIC //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCSPA //'Operadora' //'Operadora'
			STR0068,;			// X3_DESCENG //'Operadora' //'Operadora'
			'@R !.!!!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cCodInt',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0048}) // //"Informe o código da Operadora."



aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B30_CODIGO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0222,;			// X3_TITULO // //'Codigo'
			STR0222,;			// X3_TITSPA //'Codigo' //'Codigo'
			STR0222,;			// X3_TITENG //'Codigo' //'Codigo'
			STR0222,;			// X3_DESCRIC //'Codigo' //'Codigo'
			STR0222,;			// X3_DESCSPA //'Codigo' //'Codigo'
			STR0222,;			// X3_DESCENG //'Codigo' //'Codigo'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0168}) // //"Código da RDA."

aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B30_CODPRO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0223,;			// X3_TITULO // //'Cod. Plano'
			STR0223,;			// X3_TITSPA //'Cod. Plano' //'Cod. Plano'
			STR0223,;			// X3_TITENG //'Cod. Plano' //'Cod. Plano'
			STR0224,;			// X3_DESCRIC // //'Codigo do Plano'
			STR0224,;			// X3_DESCSPA //'Codigo do Plano' //'Codigo do Plano'
			STR0224,;			// X3_DESCENG //'Codigo do Plano' //'Codigo do Plano'
			'@!',;			// X3_PICTURE
			'Vazio() .or. PlsSeek("BI3",1,M->B30_CODINT+M->B30_CODPRO,"B30_DESPRO","BI3_DESCRI") .and. PlsVldGd()',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'',;			// X3_RELACAO
			'B51PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0169}) // //"Informe o código do Produto Saúde."

aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B30_VERSAO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0225,;			// X3_TITULO // //'Versão'
			STR0225,;			// X3_TITSPA //'Versão' //'Versão'
			STR0225,;			// X3_TITENG //'Versão' //'Versão'
			STR0225,;			// X3_DESCRIC //'Versão' //'Versão'
			STR0225,;			// X3_DESCSPA //'Versão' //'Versão'
			STR0225,;			// X3_DESCENG //'Versão' //'Versão'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0170}) // //"Informe a Versão do Produto Saúde."



aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B30_DESPRO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			30,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0071,;			// X3_TITULO // //'Descrição'
			STR0071,;			// X3_TITSPA //'Descrição' //'Descrição'
			STR0071,;			// X3_TITENG //'Descrição' //'Descrição'
			STR0226,;			// X3_DESCRIC // //'Descrição do Plano'
			STR0226,;			// X3_DESCSPA //'Descrição do Plano' //'Descrição do Plano'
			STR0226,;			// X3_DESCENG //'Descrição do Plano' //'Descrição do Plano'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BI3->(Posicione("BI3",1,xFilial("BI3")+B30->B30_CODPRO,"BI3_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'‚À',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'BA2->(Posicione("BA2",1,xFilial("BA2")+B30->B30_CODPRO,"BA2_DESPLA"))',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0171}) //"Descrição do Produto."



aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B30_ATIVO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0227,;			// X3_TITULO // //'Ativo?'
			STR0227,;			// X3_TITSPA //'Ativo?' //'Ativo?'
			STR0227,;			// X3_TITENG //'Ativo?' //'Ativo?'
			STR0227,;			// X3_DESCRIC //'Ativo?' //'Ativo?'
			STR0227,;			// X3_DESCSPA //'Ativo?' //'Ativo?'
			STR0227,;			// X3_DESCENG //'Ativo?' //'Ativo?'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'"1"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0228,;			// X3_CBOX // //'1=Sim;0=Nao'
			STR0228,;			// X3_CBOXSPA //'1=Sim;0=Nao'
			STR0228,;			// X3_CBOXENG //'1=Sim;0=Nao'
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0172}) // //"Esta parametrização esta ativa ?"



aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B30_VALCH',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			STR0229,;			// X3_TITULO // //'U.S. Pagto'
			STR0229,;			// X3_TITSPA //'U.S. Pagto' //'U.S. Pagto'
			STR0229,;			// X3_TITENG //'U.S. Pagto' //'U.S. Pagto'
			STR0229,;			// X3_DESCRIC //'U.S. Pagto' //'U.S. Pagto'
			STR0229,;			// X3_DESCSPA //'U.S. Pagto' //'U.S. Pagto'
			STR0229,;			// X3_DESCENG //'U.S. Pagto' //'U.S. Pagto'
			'@E 999,999,999,999.9999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->B30_ATIVO=="1"',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0173}) // //"Informe o Valor de Referencia da US para pagamento."



aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B30_USRECT',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			STR0230,;			// X3_TITULO // //'U.S. Recto'
			STR0230,;			// X3_TITSPA //'U.S. Recto' //'U.S. Recto'
			STR0230,;			// X3_TITENG //'U.S. Recto' //'U.S. Recto'
			STR0231,;			// X3_DESCRIC // //'U.S para Recto'
			STR0231,;			// X3_DESCSPA //'U.S para Recto' //'U.S para Recto'
			STR0231,;			// X3_DESCENG //'U.S para Recto' //'U.S para Recto'
			'@E 9,999.9999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0174}) // //"Informe o Valor de Referencia da US para cobrança."



aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'B30_BLOPAG',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0232,;			// X3_TITULO // //'Bloq.Pagto?'
			STR0232,;			// X3_TITSPA //'Bloq.Pagto?' //'Bloq.Pagto?'
			STR0232,;			// X3_TITENG //'Bloq.Pagto?' //'Bloq.Pagto?'
			STR0233,;			// X3_DESCRIC // //'Bloquear Pagto ?'
			STR0233,;			// X3_DESCSPA //'Bloquear Pagto ?' //'Bloquear Pagto ?'
			STR0233,;			// X3_DESCENG //'Bloquear Pagto ?' //'Bloquear Pagto ?'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0228,;			// X3_CBOX // //'1=Sim;0=Nao'
			STR0228,;			// X3_CBOXSPA //'1=Sim;0=Nao'
			STR0228,;			// X3_CBOXENG //'1=Sim;0=Nao'
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0175}) // //"Bloqueia Pagamento ?"



aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'B30_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0234,;			// X3_TITULO // //'Tab. Co-part'
			STR0234,;			// X3_TITSPA //'Tab. Co-part' //'Tab. Co-part'
			STR0234,;			// X3_TITENG //'Tab. Co-part' //'Tab. Co-part'
			STR0235,;			// X3_DESCRIC // //'Cod Tabela Co-Partipacao'
			STR0235,;			// X3_DESCSPA //'Cod Tabela Co-Partipacao' //'Cod Tabela Co-Partipacao'
			STR0235,;			// X3_DESCENG //'Cod Tabela Co-Partipacao' //'Cod Tabela Co-Partipacao'
			'@R !!!!.!!!',;			// X3_PICTURE
			'ExistCpo("BF8",M->B30_CODTAB,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->B30_USRECT>0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0176}) // //"Informe o código da tabela de Co-Participação."



aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'B30_VIGDE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigência De',;			// X3_TITULO
			'Vigência De',;			// X3_TITSPA
			'Vigência De',;			// X3_TITENG
			'Vigência De',;			// X3_DESCRIC
			'Vigência De',;			// X3_DESCSPA
			'Vigência De',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldB30()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe a data de inicio da Vigência'}) 


aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'B30_VIGATE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigência Até',;			// X3_TITULO
			'Vigência Até',;			// X3_TITSPA
			'Vigência Até',;			// X3_TITENG
			'Vigência Até',;			// X3_DESCRIC
			'Vigência Até',;			// X3_DESCSPA
			'Vigência Até',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldB30()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe a data de encerramento da Vigência'}) 


aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'18',;			// X3_ORDEM
			'B30_TABPRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab. Preço',;			// X3_TITULO
			'Tab. Preço',;			// X3_TITSPA
			'Tab. Preço',;			// X3_TITENG
			'Tab. Preço',;			// X3_DESCRIC
			'Tab. Preço',;			// X3_DESCSPA
			'Tab. Preço',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. ( PLSVLDB24() .AND. PLSVLDB30() )',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Código da Tabela de Preço para Pagamento'}) 


aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'B30_BANDA',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0238,;			// X3_TITULO // //'Banda'
			STR0238,;			// X3_TITSPA //'Banda' //'Banda'
			STR0238,;			// X3_TITENG //'Banda' //'Banda'
			STR0238,;			// X3_DESCRIC //'Banda' //'Banda'
			STR0238,;			// X3_DESCSPA //'Banda' //'Banda'
			STR0238,;			// X3_DESCENG //'Banda' //'Banda'
			'@E 99,999,999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0179}) // //"Informe o valor de banda."



aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'17',;			// X3_ORDEM
			'B30_UCO',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			STR0239,;			// X3_TITULO // //'UCO'
			STR0239,;			// X3_TITSPA //'UCO' //'UCO'
			STR0239,;			// X3_TITENG //'UCO' //'UCO'
			STR0239,;			// X3_DESCRIC //'UCO' //'UCO'
			STR0239,;			// X3_DESCSPA //'UCO' //'UCO'
			STR0239,;			// X3_DESCENG //'UCO' //'UCO'
			'@E 99,999,999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0180}) // //"Informe o valor da UCO"



aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'20',;			// X3_ORDEM
			'B30_DESTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0071,;			// X3_TITULO // //'Descrição'
			STR0071,;			// X3_TITSPA //'Descrição' //'Descrição'
			STR0071,;			// X3_TITENG //'Descrição' //'Descrição'
			STR0072,;			// X3_DESCRIC // //'Descrição da Tabela'
			STR0072,;			// X3_DESCSPA //'Descrição da Tabela' //'Descrição da Tabela'
			STR0072,;			// X3_DESCENG //'Descrição da Tabela' //'Descrição da Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Iif(inclui,"",B22->(Posicione("B22",1,xFilial("B22")+PlsIntPad()+B30->B30_TABPRE,"B22_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0062}) // //"Descrição da Tabela de Preço"
	             
aAdd(aSX3,{	'BMB',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'BMB_VIGDE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. De',;			// X3_TITULO
			'De Vig.',;			// X3_TITSPA
			'Valid from',;			// X3_TITENG
			'Vigencia de',;			// X3_DESCRIC
			'De Vigencia',;			// X3_DESCSPA
			'Valid from',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBMB()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BMB',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'BMB_VIGATE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Ate',;			// X3_TITULO
			'A Vig.',;			// X3_TITSPA
			'Valid to',;			// X3_TITENG
			'Vigencia ate',;			// X3_DESCRIC
			'A Vigencia',;			// X3_DESCSPA
			'Valid to',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBMB()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BMB',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'BMB_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Cod. Tabela',;			// X3_TITULO
			'Cod. Tabla',;			// X3_TITSPA
			'Table code',;			// X3_TITENG
			'Codigo da Tabela',;			// X3_DESCRIC
			'Codigo de la Tabla',;			// X3_DESCSPA
			'Table code',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. PlsSeek("BF8",1,PLSINTPAD()+M->BMB_CODTAB,"BMB_DESTAB","BF8_DESCM")',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B9APLS',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
	'Informe o código referente a Tabela Padrão.'}) 


aAdd(aSX3,{'BMB',; 		//X3_ARQUIVO 
			'17',;			// X3_ORDEM
			'BMB_TABPRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab. Preço',;			// X3_TITULO
			'Tab. Preço',;			// X3_TITSPA
			'Tab. Preço',;			// X3_TITENG
			'Tab. Preço',;			// X3_DESCRIC
			'Tab. Preço',;			// X3_DESCSPA
			'Tab. Preço',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. ( PLSVLDB24() .and. PLSVLDBMB() )',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
	'Informe o Código da Tabela de Preço'}) 

	 

aAdd(aSX3,{	'BMB',; 		//X3_ARQUIVO 
			'18',;			// X3_ORDEM
			'BMB_DESTBP',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0071,;			// X3_TITULO // //'Descrição'
			STR0071,;			// X3_TITSPA //'Descrição' //'Descrição'
			STR0071,;			// X3_TITENG //'Descrição' //'Descrição'
			STR0072,;			// X3_DESCRIC // //'Descrição da Tabela'
			STR0072,;			// X3_DESCSPA //'Descrição da Tabela' //'Descrição da Tabela'
			STR0072,;			// X3_DESCENG //'Descrição da Tabela' //'Descrição da Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'B22->(Posicione("B22",1,xFilial("B22")+PlsIntPad()+BMB->BMB_TABPRE,"B22_DESCRI"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0062}) // //"Descrição da Tabela de Preço"
				
aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'21',;			// X3_ORDEM
			'B30_TABREC',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0263,;			// X3_TITULO
			STR0263,;			// X3_TITSPA
			STR0263,;			// X3_TITENG
			STR0264,;			// X3_DESCRIC
			STR0264,;			// X3_DESCSPA
			STR0264,;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. PLSVLDB24()',;			// X3_VALID
			X3_NAOUSADO,;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_AGRUP
			STR0267})	//"Código da Tabela de Preço para Cobrança"



aAdd(aSX3,{	'B30',; 		//X3_ARQUIVO 
			'22',;			// X3_ORDEM
			'B30_DESTBR',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0265,;			// X3_TITULO	
			STR0265,;			// X3_TITSPA
			STR0265,;			// X3_TITENG
			STR0072,;			// X3_DESCRIC
			STR0072,;			// X3_DESCSPA
			STR0072,;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_NAOUSADO,;			// X3_USADO
			'B22->(Posicione("B22",1,xFilial("B22")+PlsIntPad()+B30->B30_TABREC,"B22_DESCRI"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP
	 

aAdd(aSX3,{	'B85',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B85_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Filial',;			// X3_TITULO
			'Sucursal',;			// X3_TITSPA
			'Branch',;			// X3_TITENG
			'Filial do Sistema',;			// X3_DESCRIC
			'Sucursal del Sistema',;			// X3_DESCSPA
			'System Branch',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'033',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'B85',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B85_CODASS',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Associação',;			// X3_TITULO
			'Asociacion',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Associação',;			// X3_DESCRIC
			'Asociacion',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'B85',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B85_CLASSE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Classe',;			// X3_TITULO
			'Clase',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Classe',;			// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'B85',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B85_SEQUEN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Sequência',;			// X3_TITULO
			'',;			// X3_TITSPA
			'',;			// X3_TITENG
			'Sequência',;			// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'B85',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B85_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Data Inicial',;			// X3_TITULO
			'Fecha Inicia',;			// X3_TITSPA
			'Initial Date',;			// X3_TITENG
			'Data Inicial',;			// X3_DESCRIC
			'Data Inicial',;			// X3_DESCSPA
			'Data Inicial',;			// X3_DESCENG
			' ',;			// X3_PICTURE
			'FVBPSPLS(10,"B85","B85DETAIL")',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'B85',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B85_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Data Final',;			// X3_TITULO
			'Fecha Final',;			// X3_TITSPA
			'Final Date',;			// X3_TITENG
			'Data Final',;			// X3_DESCRIC
			'Data Final',;			// X3_DESCSPA
			'Data Final',;			// X3_DESCENG
			' ',;			// X3_PICTURE
			'Vazio() .or. FVBPSPLS(10,"B85","B85DETAIL")',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'B85',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B85_TABPRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab. Preço',;			// X3_TITULO
			'Tab. Preço',;			// X3_TITSPA
			'Tab. Preço',;			// X3_TITENG
			'Tab. Preço',;			// X3_DESCRIC
			'Tab. Preço',;			// X3_DESCSPA
			'Tab. Preço',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. PLSVLDB24()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'B85',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B85_DESTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Descrição',;			// X3_TITULO
			'Descrição',;			// X3_TITSPA
			'Descrição',;			// X3_TITENG
			'Descrição da Tabela',;			// X3_DESCRIC
			'Descrição da Tabela',;			// X3_DESCSPA
			'Descrição da Tabela',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Iif(inclui,"",B22->(Posicione("B22",1,xFilial("B22")+PlsIntPad()+B85->B85_TABPRE,"B22_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP
	 
	
aAdd(aSX3,{	'BCW',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BCW_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BI3_CODINT+M->BCW_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BCW',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BCW_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGY")+BCW->(LEFT(BCW_CODIGO,4)+BCW_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


aAdd(aSX3,{	'BGD',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'BGD_TIPO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Reg Atendto',;			// X3_TITULO
			'Reg Atencion',;			// X3_TITSPA
			'M. Care Reg',;			// X3_TITENG
			'Tipo',;			// X3_DESCRIC
			'Tipo',;			// X3_DESCSPA
			'Type',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Internacao;2=Ambulatorial;3=Ambos',;			// X3_CBOX
			'1=Internacion;2=Ambulatorial;3=Ambos',;			// X3_CBOXSPA
			'1=Hospitalization;2=Outpatient Clinic;3=Both',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica o tipo de regime de atendimento ',;
			'para o qual será válida a regra de ',;
			'co-participação aqui cadastrada.'}) 


aAdd(aSX3,{	'BGD',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'BGD_QTD',;			// X3_CAMPO
			'N',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Qtd. Até',;			// X3_TITULO
			'A Ctd.',;			// X3_TITSPA
			'Amt To',;			// X3_TITENG
			'Quantidade',;			// X3_DESCRIC
			'A Cantidad',;			// X3_DESCSPA
			'Amount',;			// X3_DESCENG
			'999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica ATÉ QUAL quantidade de ',;
			'utilizações a co-participação será ',;
			'válida.  Por Exemplo: Quantidade = 3 ',;
			'(três).  Indica que até a 3ª utilização ',;
			'do proc. pelo usuário, esta co-part. ',;
			'será válida.'}) 



aAdd(aSX3,{	'BGD',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BGD_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BI3_CODINT+M->BGD_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BGD',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BGD_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGY")+BGD->(Left(BGD_CODIGO,4)+BGD_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BGH',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BGH_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",PlsIntPad()+M->BGH_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BGH',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BGH_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGX")+PlsIntPad()+BGH->BGH_FINATE,"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BGI',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BGI_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",PlsIntPad()+M->BGI_FINATE,1))',;			// X3_VALID
			X3_NAOUSADO,;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BGI',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BGI_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGY")+PlsIntPad()+BGI->BGI_FINATE,"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

aAdd(aSX3,{	'BGL',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'BGL_TIPO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Reg Atendto',;			// X3_TITULO
			'Reg Atencion',;			// X3_TITSPA
			'M. Care Reg',;			// X3_TITENG
			'Tipo',;			// X3_DESCRIC
			'Tipo',;			// X3_DESCSPA
			'Type',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Internacao;2=Ambulatorial;3=Ambos',;			// X3_CBOX
			'1=Internacion;2=Ambulatorial;3=Ambos',;			// X3_CBOXSPA
			'1=Hospitalization;2=Outpatient Clinic;3=Both',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica o tipo de regime de atendimento ',;
			'para o qual será válida a regra de ',;
			'co-participação aqui cadastrada.'}) 

aAdd(aSX3,{	'BGL',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'BGL_QTD',;			// X3_CAMPO
			'N',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Qtd. Até',;			// X3_TITULO
			'A Ctd.',;			// X3_TITSPA
			'Amt To',;			// X3_TITENG
			'Quantidade',;			// X3_DESCRIC
			'A Cantidad',;			// X3_DESCSPA
			'Amount',;			// X3_DESCENG
			'999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica ATÉ QUAL quantidade de ',;
			'utilizações a co-participação será ',;
			'válida. Por Exemplo: Quantidade = 3 ',;
			'(três).  Indica que até a 3ª utilização ',;
			'do proc. pelo usuário, esta co-part. ',;
			'será válida.'}) 

aAdd(aSX3,{	'BGL',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BGL_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BQC_CODINT+M->BGL_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BGL',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BGL_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGY")+BGL->(BGL_CODINT+BGL_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BGS',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BGS_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BQC_CODINT+M->BGS_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BGS',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BGS_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGY")+BGS->(BGS_CODINT+BGS_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


aAdd(aSX3,{	'BHC',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'BHC_TIPO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Reg Atendto',;			// X3_TITULO
			'Reg Atencion',;			// X3_TITSPA
			'M. Care Reg',;			// X3_TITENG
			'Tipo',;			// X3_DESCRIC
			'Tipo',;			// X3_DESCSPA
			'Type',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Internacao;2=Ambulatorial;3=Ambos',;			// X3_CBOX
			'1=Internacion;2=Ambulatorial;3=Ambos',;			// X3_CBOXSPA
			'1=Hospitalization;2=Outpatient Clinic;3=Both',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica o tipo de regime de atendimento ',;
			'para o qual será válida a regra de ',;
			'co-participação aqui cadastrada.'}) 


aAdd(aSX3,{	'BHC',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'BHC_QTD',;			// X3_CAMPO
			'N',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Qtd. Até',;			// X3_TITULO
			'A Ctd.',;			// X3_TITSPA
			'Amt To',;			// X3_TITENG
			'Quantidade',;			// X3_DESCRIC
			'A Cantidad',;			// X3_DESCSPA
			'Amount',;			// X3_DESCENG
			'999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica ATÉ QUAL quantidade de ',;
			'utilizações a co-participação será ',;
			'válida. Por Exemplo: Quantidade = 3 ',;
			'(três).  Indica que até a 3ª utilização ',;
			'do proc. pelo usuário, esta co-part. ',;
			'será válida.'}) 


aAdd(aSX3,{	'BHC',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BHC_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",PlsIntPad()+M->BHC_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BHC',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BHC_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGX")+PlsIntPad()+BHC->BHC_FINATE,"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BHD',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BHD_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BI3_CODINT+M->BHD_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BHD',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BHD_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGY")+BHD->(LEFT(BHD_CODIGO,4)+BHD_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BHE',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BHE_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BQC_CODINT+M->BHE_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BHE',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BHE_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGY")+BHE->(BHE_CODINT+BHE_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP
                 
aAdd(aSX3,{	'BHF',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'BHF_VALUS',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			'Val US',;			// X3_TITULO
			'Valor U.S',;			// X3_TITSPA
			'U.S. value',;			// X3_TITENG
			'Valor da Us',;			// X3_DESCRIC
			'Valor de la U.S',;			// X3_DESCSPA
			'U.S. value',;			// X3_DESCENG
			'@E 999,999,999.9999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
   			'Indica o valor, diferenciado, da U.S a ',;
			'ser pago ao prestador em um atendimento ',;
			'a um usuário que se enquadre nesta regra'}) 

                 
aAdd(aSX3,{	'BHF',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'BHF_VALCOP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'Vlr.Co-Part.',;			// X3_TITULO
			'Vlr.Copart.',;			// X3_TITSPA
			'Co-part.Amnt',;			// X3_TITENG
			'Valor Co-Participacao',;			// X3_DESCRIC
			'Valor Coparticipacion',;			// X3_DESCSPA
			'Co-participation amount',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'PLSA660WHE("18")',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica o valor em reais a ser cobrado ',;
			'pela co-participação.'}) 


aAdd(aSX3,{	'BHF',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'BHF_PERCOP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'% Co-Part.',;			// X3_TITULO
			'% Copartic.',;			// X3_TITSPA
			'Co-Partic. %',;			// X3_TITENG
			'% Co-Participacao',;			// X3_DESCRIC
			'% de Coparticipacion',;			// X3_DESCSPA
			'Co-participation %',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'PLSA660WHE("17")',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica o percentual sobre o valor total ',;
			'do procedimento a ser cobrado pela co- ',;
			'participação.'}) 
			
aAdd(aSX3,{	'BHF',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'BHF_TIPO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Reg Atendto',;			// X3_TITULO
			'Reg Atencion',;			// X3_TITSPA
			'M. Care Reg',;			// X3_TITENG
			'Tipo',;			// X3_DESCRIC
			'Tipo',;			// X3_DESCSPA
			'Type',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Internacao;2=Ambulatorial;3=Ambos',;			// X3_CBOX
			'1=Internacion;2=Ambulatorial;3=Ambos',;			// X3_CBOXSPA
			'1=Hospitalization;2=Outpatient Clinic;3=Both',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica o tipo de regime de atendimento ',;
			'para o qual será válida a regra de ',;
			'co-participação aqui cadastrada.'}) 

aAdd(aSX3,{	'BHF',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'BHF_QTD',;			// X3_CAMPO
			'N',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Qtd. Até',;			// X3_TITULO
			'A Ctd.',;			// X3_TITSPA
			'Amt To',;			// X3_TITENG
			'Quantidade',;			// X3_DESCRIC
			'A Cantidad',;			// X3_DESCSPA
			'Amount',;			// X3_DESCENG
			'999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica ATÉ QUAL quantidade de ',;
			'utilizações a co-participação será ',;
			'válida. Por Exemplo: Quantidade = 3 ',;
			'(três). Indica que até a 3ª utilização ',;
			'do proc. pelo usuário, esta co-part. ',;
			'será válida.'}) 

aAdd(aSX3,{	'BHF',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BHF_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BQC_CODINT+M->BHF_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BHF',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BHF_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGY")+BHF->(BHF_CODINT+BHF_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BHG',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BHG_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BQC_CODINT+M->BHG_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BHG',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BHG_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGY")+BHG->(BHG_CODINT+BHG_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


aAdd(aSX3,{	'BHI',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'BHI_TIPO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Reg Atendto',;			// X3_TITULO
			'Reg Atecion',;			// X3_TITSPA
			'M. Care Reg',;			// X3_TITENG
			'Tipo',;			// X3_DESCRIC
			'Tipo',;			// X3_DESCSPA
			'Type',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Internacao;2=Ambulatorial;3=Ambos',;			// X3_CBOX
			'1=Internacion;2=Ambulatorial;3=Ambos',;			// X3_CBOXSPA
			'1=Hospitalization;2=Outpatient Clinic;3=Both',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica o tipo de regime de atendimento ',;
			'para o qual será válida a regra de ',;
			'co-participação aqui cadastrada.'}) 

aAdd(aSX3,{	'BHI',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'BHI_QTD',;			// X3_CAMPO
			'N',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Qtd. Até',;			// X3_TITULO
			'A Ctd.',;			// X3_TITSPA
			'Amt To',;			// X3_TITENG
			'Quantidade',;			// X3_DESCRIC
			'A Cantidad',;			// X3_DESCSPA
			'Amount',;			// X3_DESCENG
			'999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
   			'Indica ATÉ QUAL quantidade de ',;
			'utilizações a co-participação será ',;
			'válida. Por Exemplo: Quantidade = 3 ',;
			'(três). Indica que até a 3ª utilização ',;
			'do proc. pelo usuário, esta co-part. ',;
			'será válida.'}) 


aAdd(aSX3,{	'BHI',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BHI_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BI3_CODINT+M->BHI_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BHI',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BHI_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGX")+BHI->(BHI_CODINT+BHI_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BHJ',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BHJ_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BI3_CODINT+M->BHJ_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BHJ',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BHJ_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGX")+BHJ->(BHJ_CODINT+BHJ_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BHK',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BHK_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BHK_CODINT+M->BHK_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


aAdd(aSX3,{	'BLW',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'BLW_TIPO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Reg. Atdmto',;			// X3_TITULO
			'Reg.Anticipo',;			// X3_TITSPA
			'Attend.Syst.',;			// X3_TITENG
			'Regime de Atendimento',;			// X3_DESCRIC
			'Regimen de Atencion',;			// X3_DESCSPA
			'Attendance System',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Internacao;2=Ambulatorial;3=Ambos',;			// X3_CBOX
			'1=Internacion;2=Ambulatorial;3=Ambos',;			// X3_CBOXSPA
			'1=Hospitalization;2=Policlinic;3=Both',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
   			'Indica o tipo de regime de atendimento ',;
			'para o qual será válida a regra de ',;
			'co-participação aqui cadastrada.'}) 

aAdd(aSX3,{	'BLW',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'BLW_QTD',;			// X3_CAMPO
			'N',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Qtd. Até',;			// X3_TITULO
			'A Ctd.',;			// X3_TITSPA
			'To quantity',;			// X3_TITENG
			'Quantidade',;			// X3_DESCRIC
			'Cantidad',;			// X3_DESCSPA
			'Quantity',;			// X3_DESCENG
			'999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN 
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica ATÉ QUAL quantidade de ',;
			'utilizações a co-participação será ',;
			'válida. Por Exemplo: Quantidade = 3 ',;
			'(três). Indica que até a 3ª utilização ',;
			'do proc. pelo usuário, esta co-part. ',;
			'será válida.'}) 
			
aAdd(aSX3,{	'BLW',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BLW_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BQC_CODINT+M->BLW_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BLW',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BLW_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGY")+BLW->(BLW_CODINT+BLW_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP
                
aAdd(aSX3,{	'BLX',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'BLX_VALUS',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			'Valor U.S',;			// X3_TITULO
			'Valor U.S',;			// X3_TITSPA
			'U.S. value',;			// X3_TITENG
			'Valor da U.S',;			// X3_DESCRIC
			'Valor de la U.S',;			// X3_DESCSPA
			'U.S. value',;			// X3_DESCENG
			'@E 999.9999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'PLSA660WHE("10")',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica o valor, diferenciado, da U.S a ',;
			'ser pago ao prestador em um atendimento ',;
			'a um usuário que se enquadre nesta regra'}) 
                
aAdd(aSX3,{	'BLX',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'BLX_VLRCOP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'Vlr.CoPar.',;			// X3_TITULO
			'Vlr.CoPar.',;			// X3_TITSPA
			'Co-part.Amnt',;			// X3_TITENG
			'Valor Co-Participacao',;			// X3_DESCRIC
			'Valor Coparticipacion',;			// X3_DESCSPA
			'Co-participation amount',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'PLSA660WHE("09")',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica o valor fixo a ser atribuído à ',;
			'co-participação.'}) 
			
aAdd(aSX3,{	'BLX',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'BLX_PERCOP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'% Co-Part.',;			// X3_TITULO
			'% Copartic.',;			// X3_TITSPA
			'Co-Partic. %',;			// X3_TITENG
			'% Co-Participacao',;			// X3_DESCRIC
			'% Coparticipacion',;			// X3_DESCSPA
			'Co-participation %',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'PLSA660WHE("08")',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica o percentual sobre o valor total ',;
			'do procedimento a ser cobrado pela ',;
			'co-participação'}) 


aAdd(aSX3,{	'BLX',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'BLX_TIPO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Reg. Atdmto',;			// X3_TITULO
			'Reg.Anticipo',;			// X3_TITSPA
			'Attend.Syst.',;			// X3_TITENG
			'Regime de Atendimento',;			// X3_DESCRIC
			'Regimen de Atencion',;			// X3_DESCSPA
			'Attendance System',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Internacao;2=Ambulatorial;3=Ambos',;			// X3_CBOX
			'1=Internacion;2=Ambulatorial;3=Ambos',;			// X3_CBOXSPA
			'1=Hospitalization;2=Policlinic;3=Both',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica o tipo de regime de atendimento ',;
			'para o qual será válida a regra de ',;
			'co-participação aqui cadastrada.'}) 


aAdd(aSX3,{	'BLX',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'BLX_QTD',;			// X3_CAMPO
			'N',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Qtd. Até',;			// X3_TITULO
			'A Ctd.',;			// X3_TITSPA
			'To quantity',;			// X3_TITENG
			'Quantidade',;			// X3_DESCRIC
			'Cantidad',;			// X3_DESCSPA
			'Quantity',;			// X3_DESCENG
			'999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica ATÉ QUAL quantidade de ',;
			'utilizações a co-participação será ',;
			'válida.  Por Exemplo: Quantidade = 3 ',;
			'(três). Indica que até a 3ª utilização ',;
			'do proc. pelo usuário, esta co-part. ',;
			'será válida.'}) 
			
aAdd(aSX3,{	'BLX',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BLX_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BQC_CODINT+M->BLX_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BLX',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BLX_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGY")+BLX->(BLX_CODINT+BLX_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BNZ',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BNZ_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",Substr(M->BNX_SUBCON,1,4)+M->BNZ_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BNZ',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BNZ_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGX")+SubStr(BNZ->BNZ_SUBCON,1,4)+BNZ->BNZ_FINATE,"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


aAdd(aSX3,{	'BVC',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'BVC_TIPO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Reg Atendto',;			// X3_TITULO
			'Reg.Atencion',;			// X3_TITSPA
			'Attend.Syst.',;			// X3_TITENG
			'Tipo',;			// X3_DESCRIC
			'Tipo',;			// X3_DESCSPA
			'Type',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Internacao;2=Ambulatorial;3=Ambos',;			// X3_CBOX
			'1=Internacion;2=Ambulatorial;3=Ambos',;			// X3_CBOXSPA
			'1=Hospitalization;2=Policlinic;3=Both',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


aAdd(aSX3,{	'BVC',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'BVC_QTD',;			// X3_CAMPO
			'N',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Qtd. Até',;			// X3_TITULO
			'A Ctd.',;			// X3_TITSPA
			'Qty. To',;			// X3_TITENG
			'Quantidade',;			// X3_DESCRIC
			'A Cantidad',;			// X3_DESCSPA
			'Quantity',;			// X3_DESCENG
			'999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica ATÉ QUAL quantidade de ',;
			'utilizações a co-participação será ',;
			'válida. Por Exemplo: Quantidade = 3 ',;
			'(três). Indica que até a 3ª utilização ',;
			'do proc. pelo usuário, esta co-part. ',; 
			'será válida.'}) 

aAdd(aSX3,{	'BVC',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BVC_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BA3_CODINT+M->BVC_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BVC',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BVC_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGX")+BVC->(BVC_CODINT+BVC_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BVF',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BVF_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BA3_CODINT+M->BVF_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BVF',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BVF_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGX")+BVF->(BVF_CODINT+BVF_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP
                          
aAdd(aSX3,{	'BVJ',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'BVJ_VALCOP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'Vlr.Co-Part.',;			// X3_TITULO
			'Vlr.Copart.',;			// X3_TITSPA
			'Co-part.Amnt',;			// X3_TITENG
			'Valor Co-Participacao',;			// X3_DESCRIC
			'Valor Coparticipacion',;			// X3_DESCSPA
			'Co-participation amount',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BVJ_PERCOP==0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica o valor em reais a ser cobrado ',;
			'pela co-participação.'}) 


aAdd(aSX3,{	'BVJ',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'BVJ_PERCOP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'% Co-Part.',;			// X3_TITULO
			'% Copartic.',;			// X3_TITSPA
			'Co-Partic. %',;			// X3_TITENG
			'% Co-Participacao',;			// X3_DESCRIC
			'% Coparticipacion',;			// X3_DESCSPA
			'Co-participation %',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BVJ_VALCOP==0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
   			'Indica o percentual, sobre o valor total ',;
			'do procedimento, a ser cobrado pela ',;
			'co-participação.'}) 


aAdd(aSX3,{	'BVJ',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'BVJ_TIPO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Reg Atendto',;			// X3_TITULO
			'Reg.Atencion',;			// X3_TITSPA
			'Attend.Syst.',;			// X3_TITENG
			'Tipo',;			// X3_DESCRIC
			'Tipo',;			// X3_DESCSPA
			'Type',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Internacao;2=Ambulatorial;3=Ambos',;			// X3_CBOX
			'1=Internacion;2=Ambulatorial;3=Ambos',;			// X3_CBOXSPA
			'1=Hospitalization;2=Policlinic;3=Both',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

aAdd(aSX3,{	'BVJ',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'BVJ_QTD',;			// X3_CAMPO
			'N',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Qtd. Até',;			// X3_TITULO
			'A Ctd.',;			// X3_TITSPA
			'Qty. To',;			// X3_TITENG
			'Quantidade',;			// X3_DESCRIC
			'A Cantidad',;			// X3_DESCSPA
			'Quantity',;			// X3_DESCENG
			'999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica ATÉ QUAL quantidade de ',;
			'utilizações a co-participação será ',;
			'válida. Por Exemplo: Quantidade = 3 ',;
			'(três). Indica que até a 3ª utilização ',;
			'do proc. pelo usuário, esta co-part. ',;
			'será válida.'}) 

aAdd(aSX3,{	'BVJ',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BVJ_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BA3_CODINT+M->BVJ_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BVJ',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BVJ_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGX")+BVJ->(BVJ_CODINT+BVJ_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


aAdd(aSX3,{	'BVM',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'BVM_VALUS',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			'Valor U.S',;			// X3_TITULO
			'Valor U.S',;			// X3_TITSPA
			'U.S. value',;			// X3_TITENG
			'Valor da U.S',;			// X3_DESCRIC
			'Valor de la U.S',;			// X3_DESCSPA
			'U.S. value',;			// X3_DESCENG
			'@E 999.9999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica o valor, diferenciado, da U.S a ',;
			'ser pago ao prestador em um atendimento ',;
			'a um usuário que se enquadre nesta regra'}) 


aAdd(aSX3,{	'BVM',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BVM_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BA3_CODINT+M->BVM_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BVM',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BVM_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGX")+BVM->(BVM_CODINT+BVM_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


aAdd(aSX3,{	'BWW',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'BWW_TIPO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Reg Atendto',;			// X3_TITULO
			'Reg Atencion',;			// X3_TITSPA
			'M. Care Reg',;			// X3_TITENG
			'Tipo',;			// X3_DESCRIC
			'Tipo',;			// X3_DESCSPA
			'Type',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Internacao;2=Ambulatorial;3=Ambos',;			// X3_CBOX
			'1=Internacion;2=Ambulatorial;3=Ambos',;			// X3_CBOXSPA
			'1=Hospitalization;2=Outpatient Clinic;3=Both',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica o tipo de regime de atendimento ',;
			'para o qual será válida a regra de ',;
			'co-participação aqui cadastrada.'}) 

aAdd(aSX3,{	'BWW',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'BWW_QTD',;			// X3_CAMPO
			'N',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Qtd. Até',;			// X3_TITULO
			'A Ctd.',;			// X3_TITSPA
			'Amt To',;			// X3_TITENG
			'Quantidade',;			// X3_DESCRIC
			'A Cantidad',;			// X3_DESCSPA
			'Amount',;			// X3_DESCENG
			'999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica ATÉ QUAL quantidade de',;
			'utilizações a co-participação será',;
			'válida. Por Exemplo: Quantidade = 3',;
			'(três).  Indica que até a 3ª utilização',;
			'do proc. pelo usuário, esta co-part.',;
			'será válida.'}) 

aAdd(aSX3,{	'BWW',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BWW_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BWK_CODINT+M->BWW_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BWW',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BWW_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGY")+BWW->BWW_CODINT+BWW->BWW_FINATE,"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BYK',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BYK_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",M->BI3_CODINT+M->BYK_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BYK',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BYK_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGY")+BYK->(LEFT(BYK_CODIGO,4)+BYK_FINATE),"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP
	 



aAdd(aSX3,{	'BMB',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'BMB_TIPPRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tp Prestador',;			// X3_TITULO
			'Tp Prestador',;			// X3_TITSPA
			'ProviderType',;			// X3_TITENG
			'Tipo de Prestador',;			// X3_DESCRIC
			'Tipo de Prestador',;			// X3_DESCSPA
			'Provider type',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'ExistCpo("BAG") .And. PLSVLDGD()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B42PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP
	 
	 
aAdd(aSX3,{	'BCW',; 		//X3_ARQUIVO 
			'32',;			// X3_ORDEM
			'BCW_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Ini. Eff. Dt',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Initial Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBCW()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BCW',; 		//X3_ARQUIVO 
			'33',;			// X3_ORDEM
			'BCW_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Fin. Eff. Dt',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Final Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBCW()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BGD',; 		//X3_ARQUIVO 
			'29',;			// X3_ORDEM
			'BGD_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Ini. Eff. Dt',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Initial Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBGD()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BGD',; 		//X3_ARQUIVO 
			'30',;			// X3_ORDEM
			'BGD_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Fin. Eff. Dt',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Final Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBGD()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BGL',; 		//X3_ARQUIVO 
			'39',;			// X3_ORDEM
			'BGL_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Ini. Eff. Dt',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Initial Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBGL()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


aAdd(aSX3,{	'BGL',; 		//X3_ARQUIVO 
			'40',;			// X3_ORDEM
			'BGL_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Fin. Eff. Dt',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Final Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBGL()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

aAdd(aSX3,{	'BGS',; 		//X3_ARQUIVO 
			'37',;			// X3_ORDEM
			'BGS_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Ini. Eff. Dt',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Initial Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBGS()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

aAdd(aSX3,{	'BGS',; 		//X3_ARQUIVO 
			'38',;			// X3_ORDEM
			'BGS_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Fin. Eff. Dt',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Final Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBGS()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

aAdd(aSX3,{	'BHC',; 		//X3_ARQUIVO 
			'15',;			// X3_ORDEM
			'BHC_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Ini. Eff. Dt',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Initial Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBHC()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BHC',; 		//X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'BHC_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Fin. Eff. Dt',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Final Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBHC()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

aAdd(aSX3,{	'BHD',; 		//X3_ARQUIVO 
			'21',;			// X3_ORDEM
			'BHD_VIGDE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigencia De',;			// X3_TITULO
			'De Vigencia',;			// X3_TITSPA
			'Eff. Dt From',;			// X3_TITENG
			'Vigencia de',;			// X3_DESCRIC
			'De Vigencia',;			// X3_DESCSPA
			'Effective Date From',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBHD()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Vigência inicial para validade dos dados',;
			'cadastrados.'}) 


aAdd(aSX3,{	'BHD',; 		//X3_ARQUIVO 
			'22',;			// X3_ORDEM
			'BHD_VIGATE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigencia Ate',;			// X3_TITULO
			'A Vigencia',;			// X3_TITSPA
			'Eff. Dt To',;			// X3_TITENG
			'Vigencia Ate',;			// X3_DESCRIC
			'A Vigencia',;			// X3_DESCSPA
			'Effective Date To',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBHD()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Vigencia final para validade dos dados',;
			'cadastrados.'}) 


aAdd(aSX3,{	'BHE',; 		//X3_ARQUIVO 
			'40',;			// X3_ORDEM
			'BHE_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Ini. Eff. Dt',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Initial Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBHE()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


aAdd(aSX3,{	'BHE',; 		//X3_ARQUIVO 
			'41',;			// X3_ORDEM
			'BHE_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Fin. Eff. Dt',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Final Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBHE()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

aAdd(aSX3,{	'BHF',; 		//X3_ARQUIVO 
			'39',;			// X3_ORDEM
			'BHF_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Ini. Eff. Dt',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Initial Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBHF()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

aAdd(aSX3,{	'BHF',; 		//X3_ARQUIVO 
			'40',;			// X3_ORDEM
			'BHF_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Fin. Eff. Dt',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Final Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBHF()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

aAdd(aSX3,{	'BHG',; 		//X3_ARQUIVO 
			'38',;			// X3_ORDEM
			'BHG_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Ini. Eff. Dt',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Initial Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBHG()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BHG',; 		//X3_ARQUIVO 
			'39',;			// X3_ORDEM
			'BHG_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Fin. Eff. Dt',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Final Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBHG()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

aAdd(aSX3,{	'BHI',; 		//X3_ARQUIVO 
			'21',;			// X3_ORDEM
			'BHI_VIGDE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigdencia De',;			// X3_TITULO
			'De Vigdencia',;			// X3_TITSPA
			'Eff. Dt From',;			// X3_TITENG
			'Vigencia De',;			// X3_DESCRIC
			'De Vigencia',;			// X3_DESCSPA
			'Effective Date From',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBHI()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Vigência inicial para validade dos dados',;
			'cadastrados.'}) 


aAdd(aSX3,{	'BHI',; 		//X3_ARQUIVO 
			'22',;			// X3_ORDEM
			'BHI_VIGATE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigencia Até',;			// X3_TITULO
			'A Vigencia',;			// X3_TITSPA
			'Eff. Dt To',;			// X3_TITENG
			'Vigencia Até',;			// X3_DESCRIC
			'A Vigencia',;			// X3_DESCSPA
			'Effective Date To',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBHI()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Vigência final para validade dos dados',;
			'cadastrados.'}) 


aAdd(aSX3,{	'BHJ',; 		//X3_ARQUIVO 
			'34',;			// X3_ORDEM
			'BHJ_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Ini. Eff. Dt',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Initial Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBHJ()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


aAdd(aSX3,{	'BHJ',; 		//X3_ARQUIVO 
			'35',;			// X3_ORDEM
			'BHJ_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Fin. Eff. Dt',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Final Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBHJ()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

aAdd(aSX3,{	'BHK',; 		//X3_ARQUIVO 
			'17',;			// X3_ORDEM
			'BHK_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Ini. Eff. Dt',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Initial Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBHK(cAlias,nReg,nOpc)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BHK',; 		//X3_ARQUIVO 
			'18',;			// X3_ORDEM
			'BHK_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Fin. Eff. Dt',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Final Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBHK(cAlias,nReg,nOpc)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BLW',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BLW_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Ini. Eff. Dt',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Initial Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBLW()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BLW',; 		//X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BLW_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Fin. Eff. Dt',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Final Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBLW()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BLX',; 		//X3_ARQUIVO 
			'44',;			// X3_ORDEM
			'BLX_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Ini. Eff. Dt',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Initial Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBLX()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BLX',; 		//X3_ARQUIVO 
			'45',;			// X3_ORDEM
			'BLX_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Fin. Eff. Dt',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Final Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBLX()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP




aAdd(aSX3,{	'BNZ',; 		//X3_ARQUIVO 
			'14',;			// X3_ORDEM
			'BNZ_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Ini. Eff. Dt',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Initial Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBNZ()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BNZ',; 		//X3_ARQUIVO 
			'15',;			// X3_ORDEM
			'BNZ_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Fin. Eff. Dt',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Final Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBNZ()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BVC',; 		//X3_ARQUIVO 
			'18',;			// X3_ORDEM
			'BVC_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Init. Effect',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Effectiveness Initial Dt',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBVC()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BVC',; 		//X3_ARQUIVO 
			'20',;			// X3_ORDEM
			'BVC_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Final Effect',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Effectiveness Final Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBVC()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BVF',; 		//X3_ARQUIVO 
			'35',;			// X3_ORDEM
			'BVF_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Ini. Eff. Dt',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Initial Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBVF()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BVF',; 		//X3_ARQUIVO 
			'36',;			// X3_ORDEM
			'BVF_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Fin. Eff. Dt',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Final Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBVF()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BVJ',; 		//X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'BVJ_VIGDE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigencia De',;			// X3_TITULO
			'De Vigencia',;			// X3_TITSPA
			'Effec. From',;			// X3_TITENG
			'Vigencia De',;			// X3_DESCRIC
			'De Vigencia',;			// X3_DESCSPA
			'Effectiveness From',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBVJ()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


aAdd(aSX3,{	'BVJ',; 		//X3_ARQUIVO 
			'17',;			// X3_ORDEM
			'BVJ_VIGATE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigencia Ate',;			// X3_TITULO
			'A Vigencia',;			// X3_TITSPA
			'Effect. To',;			// X3_TITENG
			'Vigencia Ate',;			// X3_DESCRIC
			'A Vigencia',;			// X3_DESCSPA
			'Effectiveness To',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBVJ()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


aAdd(aSX3,{	'BVM',; 		//X3_ARQUIVO 
			'21',;			// X3_ORDEM
			'BVM_VIGDE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigencia De',;			// X3_TITULO
			'De Vigencia',;			// X3_TITSPA
			'Effec. From',;			// X3_TITENG
			'Vigencia De',;			// X3_DESCRIC
			'De Vigencia',;			// X3_DESCSPA
			'Effectiveness From',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBVM()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BVM',; 		//X3_ARQUIVO 
			'22',;			// X3_ORDEM
			'BVM_VIGATE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigencia Ate',;			// X3_TITULO
			'A Vigencia',;			// X3_TITSPA
			'Effect. To',;			// X3_TITENG
			'Vigencia Ate',;			// X3_DESCRIC
			'A Vigencia',;			// X3_DESCSPA
			'Effectiveness To',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBVM()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BWW',; 		//X3_ARQUIVO 
			'15',;			// X3_ORDEM
			'BWW_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Inicial',;			// X3_TITULO
			'Vig. Inicial',;			// X3_TITSPA
			'Ini. Eff. Dt',;			// X3_TITENG
			'Data de inicio da Vigênci',;			// X3_DESCRIC
			'Fecha Inicial de Vigencia',;			// X3_DESCSPA
			'Initial Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBWW()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			X3_OBRIGAT,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BWW',; 		//X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'BWW_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Final',;			// X3_TITULO
			'Vig. Final',;			// X3_TITSPA
			'Fin. Eff. Dt',;			// X3_TITENG
			'Data Final da Vigência',;			// X3_DESCRIC
			'Fecha Final de Vigencia',;			// X3_DESCSPA
			'Final Effective Date',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBWW()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP																
			
aAdd(aSX3,{	'BS0',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'BS0_VIGDE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. De',;			// X3_TITULO
			'De Vig.',;			// X3_TITSPA
			'Valid from',;			// X3_TITENG
			'Vigencia de',;			// X3_DESCRIC
			'De Vigencia',;			// X3_DESCSPA
			'Valid from',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBS0()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BS0',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'BS0_VIGATE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Ate',;			// X3_TITULO
			'A Vig.',;			// X3_TITSPA
			'Valid to',;			// X3_TITENG
			'Vigencia ate',;			// X3_DESCRIC
			'A Vigencia',;			// X3_DESCSPA
			'Valid to',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBS0()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BS0',; 		//X3_ARQUIVO 
			'19',;			// X3_ORDEM
			'BS0_TABPRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab. Preço',;			// X3_TITULO
			'Tab. Preço',;			// X3_TITSPA
			'Tab. Preço',;			// X3_TITENG
			'Tab. Preço',;			// X3_DESCRIC
			'Tab. Preço',;			// X3_DESCSPA
			'Tab. Preço',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. (PLSVLDB24() .and. PlsVldBS0())',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Código da Tabela de Preço para Pagamento'}) 







					
aAdd(aSX3,{	'BMC',; 		//X3_ARQUIVO 
			'18',;			// X3_ORDEM
			'BMC_VIGDE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. De',;			// X3_TITULO
			'De Vig.',;			// X3_TITSPA
			'Valid from',;			// X3_TITENG
			'Vigencia de',;			// X3_DESCRIC
			'De Vigencia',;			// X3_DESCSPA
			'Valid from',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBMC()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BMC',; 		//X3_ARQUIVO 
			'19',;			// X3_ORDEM
			'BMC_VIGATE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Ate',;			// X3_TITULO
			'A Vig.',;			// X3_TITSPA
			'Valid to',;			// X3_TITENG
			'Vigencia ate',;			// X3_DESCRIC
			'A Vigencia',;			// X3_DESCSPA
			'Valid to',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBMC()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BMC',; 		//X3_ARQUIVO 
			'25',;			// X3_ORDEM
			'BMC_TABPRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab. Preço',;			// X3_TITULO
			'Tab. Preço',;			// X3_TITSPA
			'Tab. Preço',;			// X3_TITENG
			'Tab. Preço',;			// X3_DESCRIC
			'Tab. Preço',;			// X3_DESCSPA
			'Tab. Preço',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. ( PLSVLDB24() .AND. PlsVldBMC() )',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP
			
aAdd(aSX3,{	'BMC',; 		//X3_ARQUIVO 
			'26',;			// X3_ORDEM
			'BMC_DESTBP',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Descrição',;			// X3_TITULO
			'Descrição',;			// X3_TITSPA
			'Descrição',;			// X3_TITENG
			'Descrição da Tabela',;			// X3_DESCRIC
			'Descrição da Tabela',;			// X3_DESCSPA
			'Descrição da Tabela',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'B22->(Posicione("B22",1,xFilial("B22")+BMC->BMC_CODINT+BMC->BMC_TABPRE,"B22_DESCRI"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP
	 

aAdd(aSX3,{	'BGL',; 		//X3_ARQUIVO 
			'15',;			// X3_ORDEM
			'BGL_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab.CoPar.',;			// X3_TITULO
			'Tab.Copartic',;			// X3_TITSPA
			'Co-par.Table',;			// X3_TITENG
			'Cod Tabela Co-Partip.',;			// X3_DESCRIC
			'Cod.Tabla Coparticipacion',;			// X3_DESCSPA
			'Co-particip. table code',;			// X3_DESCENG
			'@R !!!!.!!!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BF8",M->BGL_CODTAB,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe o código referente a Tabela ',;
			'Padrão.'}) 
	 
		
aAdd(aSX3,{	'BGS',; 		//X3_ARQUIVO 
			'19',;			// X3_ORDEM
			'BGS_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab.CoPar.',;			// X3_TITULO
			'Tab.Copartic',;			// X3_TITSPA
			'Co-par.Table',;			// X3_TITENG
			'Cod Tabela Co-Partip.',;			// X3_DESCRIC
			'Cod.Tabl.Coparticipacion',;			// X3_DESCSPA
			'Co-particip. table code',;			// X3_DESCENG
			'@R !!!!.!!!',;			// X3_PICTURE
			'ExistCpo("BF8",M->BGS_CODTAB,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BGS_PERCOP > 0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe o código referente a Tabela ',;
			'Padrão.'}) 
	 

aAdd(aSX3,{	'BHC',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'BHC_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab.CoPar.',;			// X3_TITULO
			'Tab.Copart.',;			// X3_TITSPA
			'Co-par.Table',;			// X3_TITENG
			'Cod Tabela Co-Partip.',;			// X3_DESCRIC
			'Cod.Tabla Coparticipacion',;			// X3_DESCSPA
			'Co-participat. table code',;			// X3_DESCENG
			'@R !!!!.!!!',;			// X3_PICTURE
			'If(Empty(M->BHC_CODTAB),.T.,ExistCpo("BF8",M->BHC_CODTAB,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe o código referente a Tabela ',;
			'Padrão.'}) 
	 

aAdd(aSX3,{	'BHD',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'BHD_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab.CoPar.',;			// X3_TITULO
			'Tab.Copart.',;			// X3_TITSPA
			'Co-par.Table',;			// X3_TITENG
			'Cod Tabela Co-Partip.',;			// X3_DESCRIC
			'Cod.Tabla Coparticipacion',;			// X3_DESCSPA
			'Co-participat. table code',;			// X3_DESCENG
			'@R !!!!.!!!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BF8",M->BHD_CODTAB,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BHD_PERCOP > 0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe qual o Codigo da Tabela de ',;
			'Co-Participacao que sera utilizada para ',;
			'este Procedimento neste Grupo de ',;
			'Cobertura.'}) 
	 
		
aAdd(aSX3,{	'BHE',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'BHE_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab.CoPar.',;			// X3_TITULO
			'Tab.Copart.',;			// X3_TITSPA
			'Co-par.Table',;			// X3_TITENG
			'Cod Tabela Co-Partip.',;			// X3_DESCRIC
			'Cod.Tabla Coparticipacion',;			// X3_DESCSPA
			'Co-participat. table code',;			// X3_DESCENG
			'@R !!!!.!!!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BF8",M->BHE_CODTAB,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BHE_PERCOP > 0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe qual o Codigo da Tabela de ',;
			'Co-Participacao que sera utilizada para ',;
			'este Procedimento neste Grupo de ',;
			'Cobetura.'}) 
	 
		
aAdd(aSX3,{	'BHF',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'BHF_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab. Co-part',;			// X3_TITULO
			'Tab.Copart.',;			// X3_TITSPA
			'Co-par.Table',;			// X3_TITENG
			'Cod Tabela Co-Partipacao',;			// X3_DESCRIC
			'Cod.Tabla Coparticipacion',;			// X3_DESCSPA
			'Co-participat. table code',;			// X3_DESCENG
			'@R !!!!.!!!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BF8",M->BHF_CODTAB,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe o código referente a Tabela ',;
			'Padrão.'}) 
	 
aAdd(aSX3,{	'BHG',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'BHG_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab.CoPar.',;			// X3_TITULO
			'Tab.Copart.',;			// X3_TITSPA
			'Co-par.Table',;			// X3_TITENG
			'Cod Tabela Co-Partip.',;			// X3_DESCRIC
			'Cod.Tabla Coparticipacion',;			// X3_DESCSPA
			'Co-participat. table code',;			// X3_DESCENG
			'@R !!!!.!!!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BF8",M->BHG_CODTAB,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BHG_PERCOP > 0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe qual o Codigo da Tabela de ',;
			'Co-Participacao que sera utilizada para ',;
			'este Procedimento neste Grupo de ',;
			'Cobertura.'}) 
	 
	
aAdd(aSX3,{	'BHI',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'BHI_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab.CoPar.',;			// X3_TITULO
			'Tab.Copart.',;			// X3_TITSPA
			'Co-par.Table',;			// X3_TITENG
			'Cod Tabela Co-Partip.',;			// X3_DESCRIC
			'Cod Tabla Coparticipacion',;			// X3_DESCSPA
			'Co-participat. table code',;			// X3_DESCENG
			'@R !!!!.!!!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BF8",M->BHI_CODTAB,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BHI_PERCOP > 0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe qual a Tabela de Co-Participacao ',;
			'que sera utilizada neste Grupo de ',;
			'Cobetura e Produto Saude.'}) 
     

aAdd(aSX3,{	'BHJ',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'BHJ_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab.CoPar.',;			// X3_TITULO
			'Tab.Coparti.',;			// X3_TITSPA
			'Co-par.Table',;			// X3_TITENG
			'Cod Tabela Co-Partip.',;			// X3_DESCRIC
			'Cod.Tabla Coparticipacion',;			// X3_DESCSPA
			'Co-participat. table code',;			// X3_DESCENG
			'@R !!!!.!!!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BF8",M->BHJ_CODTAB,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BHJ_PERCOP > 0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
	'Informe qual a Tabela de Co-Participacao ',;
	'que sera utilizada para este Grupo de ',;
	'Cobertura.'}) 
     

aAdd(aSX3,{	'BLW',; 		//X3_ARQUIVO 
			'14',;			// X3_ORDEM
			'BLW_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab.CoPar.',;			// X3_TITULO
			'Tabl.Copart.',;			// X3_TITSPA
			'Co-par.Table',;			// X3_TITENG
			'Cod Tabela Co-Partip.',;			// X3_DESCRIC
			'Cod.Tabla Coparticipacion',;			// X3_DESCSPA
			'Co-participat. table code',;			// X3_DESCENG
			'@R !!!!.!!!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BF8",M->BLW_CODTAB,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BLW_PERCOP > 0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe o código referente a Tabela ',;
			'Padrão.'}) 
     

aAdd(aSX3,{	'BLX',; 		//X3_ARQUIVO 
			'14',;			// X3_ORDEM
			'BLX_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab.CoPar.',;			// X3_TITULO
			'Tabl.Copart.',;			// X3_TITSPA
			'Co-par.Table',;			// X3_TITENG
			'Cod Tabela Co-Partip.',;			// X3_DESCRIC
			'Cod.Tabla Coparticipacion',;			// X3_DESCSPA
			'Co-participat. table code',;			// X3_DESCENG
			'@R !!!!.!!!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BF8",M->BLX_CODTAB,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BLX_PERCOP > 0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe o código referente a Tabela ',;
			'Padrão.'}) 

     
aAdd(aSX3,{	'BVF',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'BVF_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab. Co-part',;			// X3_TITULO
			'Tabl.Copart.',;			// X3_TITSPA
			'Co-par.Table',;			// X3_TITENG
			'Cod Tabela Co-Partipacao',;			// X3_DESCRIC
			'Cod.Tabla Coparticipacion',;			// X3_DESCSPA
			'Co-participat. table code',;			// X3_DESCENG
			'@R !!!!.!!!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BF8",M->BVF_CODTAB,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe o código referente a Tabela ',;
			'Padrão.'}) 
			     
aAdd(aSX3,{	'BVM',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'BVM_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab. Co-part',;			// X3_TITULO
			'Tabl.Copart.',;			// X3_TITSPA
			'Co-par.Table',;			// X3_TITENG
			'Cod Tabela Co-Partipacao',;			// X3_DESCRIC
			'Cod.Tabla Coparticipacion',;			// X3_DESCSPA
			'Co-participat. table code',;			// X3_DESCENG
			'@R !!!!.!!!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BF8",M->BVM_CODTAB,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe o código referente a Tabela ',;
			'Padrão.'}) 

     
aAdd(aSX3,{	'BYK',; 		//X3_ARQUIVO 
			'51',;			// X3_ORDEM
			'BYK_VIGDE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigencia De',;			// X3_TITULO
			'De Vigencia',;			// X3_TITSPA
			'Effec. From',;			// X3_TITENG
			'Vigencia De',;			// X3_DESCRIC
			'De Vigencia',;			// X3_DESCSPA
			'Effectiveness From',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBYK()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BYK',; 		//X3_ARQUIVO 
			'52',;			// X3_ORDEM
			'BYK_VIGATE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigencia Ate',;			// X3_TITULO
			'A Vigencia',;			// X3_TITSPA
			'Effect. To',;			// X3_TITENG
			'Vigencia Ate',;			// X3_DESCRIC
			'A Vigencia',;			// X3_DESCSPA
			'Effectiveness To',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBYK()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP
     

aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'BS9_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSIZEFILIAL(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Filial',;			// X3_TITULO
			'Sucursal',;			// X3_TITSPA
			'Branch',;			// X3_TITENG
			'Filial do Sistema',;			// X3_DESCRIC
			'Sucursal del Sistema',;			// X3_DESCSPA
			'System Branch',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€€',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'033',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'BS9_SUBCON',;			// X3_CAMPO
			'C',;			// X3_TIPO
			35,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Subcontrato',;			// X3_TITULO
			'Subcontrato',;			// X3_TITSPA
			'Sub-contract',;			// X3_TITENG
			'Subcontrato',;			// X3_DESCRIC
			'Subcontrato',;			// X3_DESCSPA
			'Sub-contract',;			// X3_DESCENG
			'@R !!!!-!!!!-!!!!!!!!!!!!-!!!-!!!!!!!!!-!!!',;			// X3_PICTURE
			'BQC->(ExistCpo("BQC"))',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'',;			// X3_RELACAO
			'BS9PLS',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe o número do Subcontrato.'}) 


aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'BS9_DESCRI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Descricao',;			// X3_TITULO
			'Descripcion',;			// X3_TITSPA
			'Description',;			// X3_TITENG
			'Descricao',;			// X3_DESCRIC
			'Descripcion',;			// X3_DESCSPA
			'Description',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BQC->(Posicione("BQC",1,xFilial("BQC")+BS9->BS9_SUBCON,"BQC_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'BQC->(Posicione("BQC",1,xFilial("BQC")+BS9->BS9_SUBCON,"BQC_DESCRI"))',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Indica a descrição referente ao código',;
			'anteriormente informado. Esta pode',;
			'conter caracteres alfa-numéricos,',;
			'entretanto, evite a utilização de',;
			'números.'}) 


aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'BS9_CODUNI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Cod.Unidade',;			// X3_TITULO
			'Cod.Unidad',;			// X3_TITSPA
			'Unit code',;			// X3_TITENG
			'Codigo da Unidade',;			// X3_DESCRIC
			'Codigo da Unidad',;			// X3_DESCSPA
			'Unit code',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B87PLS',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'€',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'BS9_DESUNI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Descricao',;			// X3_TITULO
			'Descripcion',;			// X3_TITSPA
			'Description',;			// X3_TITENG
			'Descricao da unidade',;			// X3_DESCRIC
			'Descripcion de unidad',;			// X3_DESCSPA
			'Description of unit',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BD3->(Posicione("BD3",1,xFilial("BD3")+BS9->(BS9_CODUNI),"BD3_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'BS9_PERCOP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'% Co-Part.',;			// X3_TITULO
			'% Copartic.',;			// X3_TITSPA
			'Co-Partic. %',;			// X3_TITENG
			'% Co-Participacao',;			// X3_DESCRIC
			'% Coparticipacion',;			// X3_DESCSPA
			'Co-participation %',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BS9_VALCOP==0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'BS9_VALCOP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'Vlr.Co-Part.',;			// X3_TITULO
			'Vlr.Copart.',;			// X3_TITSPA
			'Co-part.Amnt',;			// X3_TITENG
			'Valor Co-Participacao',;			// X3_DESCRIC
			'Valor Coparticipacion',;			// X3_DESCSPA
			'Co-participation amount',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BS9_PERCOP==0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'BS9_VALUS',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			'Valor U.S',;			// X3_TITULO
			'Valor U.S',;			// X3_TITSPA
			'U.S. value',;			// X3_TITENG
			'Valor da U.S',;			// X3_DESCRIC
			'Valor de la U.S',;			// X3_DESCSPA
			'U.S. value',;			// X3_DESCENG
			'@E 999.9999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BS9_PERCOP>0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'BS9_LIMFRA',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'Vlr.Franquia',;			// X3_TITULO
			'Vl.Franquic.',;			// X3_TITSPA
			'PremiumAmnt.',;			// X3_TITENG
			'Limite Valor Franquia',;			// X3_DESCRIC
			'Limite Valor Franquicia',;			// X3_DESCSPA
			'Premium value limit',;			// X3_DESCENG
			'@E 99,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'BS9_TXADM',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'Taxa Admin.',;			// X3_TITULO
			'Tasa Admin.',;			// X3_TITSPA
			'Admin. fee',;			// X3_TITENG
			'Taxa de Administracao',;			// X3_DESCRIC
			'Tasa de Administracion',;			// X3_DESCSPA
			'Administration fee',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'14',;			// X3_ORDEM
			'BS9_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab. Co-part',;			// X3_TITULO
			'Tabl.Copart.',;			// X3_TITSPA
			'Co-par.Table',;			// X3_TITENG
			'Cod Tabela Co-Partipacao',;			// X3_DESCRIC
			'Cod.Tabla Coparticipacion',;			// X3_DESCSPA
			'Co-participat. table code',;			// X3_DESCENG
			'@R !!!!.!!!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BF8",M->BS9_CODTAB,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'15',;			// X3_ORDEM
			'BS9_SOMCOM',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Som.p/Compra',;			// X3_TITULO
			'Solo Compra',;			// X3_TITSPA
			'Only f/prchs',;			// X3_TITENG
			'Somente para compra?',;			// X3_DESCRIC
			'¿Solo para compra?',;			// X3_DESCSPA
			'Only for purchase',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'"0"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Sim;0=Nao',;			// X3_CBOX
			'1=Si;0=No',;			// X3_CBOXSPA
			'1=Yes;0=No',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BS9_PAGATO$"0, "',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'BS9_PAGATO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Pagto no Ato',;			// X3_TITULO
			'Pago Acto',;			// X3_TITSPA
			'Immed. pymnt',;			// X3_TITENG
			'Pagamento Ato do Evento?',;			// X3_DESCRIC
			'¿Pago Acto del Evento?',;			// X3_DESCSPA
			'Payment during event',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;// X3_USADO
			'"0"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Sim;0=Nao',;	// X3_CBOX
			'1=Si;0=No',;	// X3_CBOXSPA
			'1=Yes;0=No',;	// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BS9_SOMCOM$"0, "',;	// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'17',;			// X3_ORDEM
			'BS9_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",PlsIntPad()+M->BS9_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'18',;			// X3_ORDEM
			'BS9_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGX")+PlsIntPad()+BS9->BS9_FINATE,"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

                    
aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'19',;			// X3_ORDEM
			'BS9_TABPRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab. Preço',;			// X3_TITULO
			'Tab. Preço',;			// X3_TITSPA
			'Tab. Preço',;			// X3_TITENG
			'Tab. Preço',;			// X3_DESCRIC
			'Tab. Preço',;			// X3_DESCSPA
			'Tab. Preço',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. (PLSVLDB24() .and. PlsVldBS9())',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Código da Tabela de Preço para Pagamento'}) 


aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'20',;			// X3_ORDEM
			'BS9_DESTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Descrição',;			// X3_TITULO
			'Descrição',;			// X3_TITSPA
			'Descrição',;			// X3_TITENG
			'Descrição da Tabela',;			// X3_DESCRIC
			'Descrição da Tabela',;			// X3_DESCSPA
			'Descrição da Tabela',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Iif(inclui,"",B22->(Posicione("B22",1,xFilial("B22")+PlsIntPad()+BS9->BS9_TABPRE,"B22_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP

aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'21',;			// X3_ORDEM
			'BS9_VIGDE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. De',;			// X3_TITULO
			'De Vig.',;			// X3_TITSPA
			'Valid from',;			// X3_TITENG
			'Vigencia de',;			// X3_DESCRIC
			'De Vigencia',;			// X3_DESCSPA
			'Valid from',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBS9()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP



aAdd(aSX3,{	'BS9',; 		//X3_ARQUIVO 
			'22',;			// X3_ORDEM
			'BS9_VIGATE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Ate',;			// X3_TITULO
			'A Vig.',;			// X3_TITSPA
			'Valid to',;			// X3_TITENG
			'Vigencia ate',;			// X3_DESCRIC
			'A Vigencia',;			// X3_DESCSPA
			'Valid to',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBS9()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP
						              
SX3->( dbSetorder(01) )
If SX3->( dbSeek("BOR") )
	While !SX3->( Eof() ) .and. SX3->X3_ARQUIVO == "BOR"
		cOrdem := SX3->X3_ORDEM
		
		SX3->( dbSkip() )
	Enddo
Else 
	cOrdem := "80"
Endif

aAdd(aSX3,{	'BOR',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'BOR_CODCRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Codigo',;			// X3_TITULO
			'Codigo',;			// X3_TITSPA
			'Code',;			// X3_TITENG
			'Codigo',;			// X3_DESCRIC
			'Codigo',;			// X3_DESCSPA
			'Code',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'ExistCpo("BAU",M->BOR_CODCRE,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BAUPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'“€',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Informe o Código do Prestador ',;
			'Credenciado.'}) 
     
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	'BOR',; 		//X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BOR_PERCOP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'% Co-Part.',;			// X3_TITULO
			'% Copartic.',;			// X3_TITSPA
			'Co-Partic. %',;			// X3_TITENG
			'% Co-Participacao',;			// X3_DESCRIC
			'% Coparticipacion',;			// X3_DESCSPA
			'Co-participation %',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BOR_VALCOP==0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	'BOR',; 		//X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BOR_VALCOP',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'Vlr.Co-Part.',;			// X3_TITULO
			'Vlr.Copart.',;			// X3_TITSPA
			'Co-part.Amnt',;			// X3_TITENG
			'Valor Co-Participacao',;			// X3_DESCRIC
			'Valor Coparticipacion',;			// X3_DESCSPA
			'Co-participation amount',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BOR_PERCOP==0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	'BOR',; 		//X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BOR_VALUS',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			4,;			// X3_DECIMAL
			'Valor U.S',;			// X3_TITULO
			'Valor U.S',;			// X3_TITSPA
			'U.S. value',;			// X3_TITENG
			'Valor da U.S',;			// X3_DESCRIC
			'Valor de la U.S',;			// X3_DESCSPA
			'U.S. value',;			// X3_DESCENG
			'@E 999.9999',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BOR_PERCOP>0',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	'BOR',; 		//X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BOR_LIMFRA',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'Vlr.Franquia',;			// X3_TITULO
			'Vl.Franquic.',;			// X3_TITSPA
			'PremiumAmnt.',;			// X3_TITENG
			'Limite Valor Franquia',;			// X3_DESCRIC
			'Limite Valor Franquicia',;			// X3_DESCSPA
			'Premium value limit',;			// X3_DESCENG
			'@E 99,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	'BOR',; 		//X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BOR_TXADM',;			// X3_CAMPO
			'N',;			// X3_TIPO
			17,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'Taxa Admin.',;			// X3_TITULO
			'Tasa Admin.',;			// X3_TITSPA
			'Admin. fee',;			// X3_TITENG
			'Taxa de Administracao',;			// X3_DESCRIC
			'Tasa de Administracion',;			// X3_DESCSPA
			'Administration fee',;			// X3_DESCENG
			'@E 999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	'BOR',; 		//X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BOR_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			7,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab. Co-part',;			// X3_TITULO
			'Tabl.Copart.',;			// X3_TITSPA
			'Co-par.Table',;			// X3_TITENG
			'Cod Tabela Co-Partipacao',;			// X3_DESCRIC
			'Cod.Tabla Coparticipacion',;			// X3_DESCSPA
			'Co-participat. table code',;			// X3_DESCENG
			'@R !!!!.!!!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("BF8",M->BOR_CODTAB,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B68PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	'BOR',; 		//X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BOR_SOMCOM',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Som.p/Compra',;			// X3_TITULO
			'Solo Compra',;			// X3_TITSPA
			'Only f/prchs',;			// X3_TITENG
			'Somente para compra?',;			// X3_DESCRIC
			'¿Solo para compra?',;			// X3_DESCSPA
			'Only for purchase',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'"0"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Sim;0=Nao',;			// X3_CBOX
			'1=Si;0=No',;			// X3_CBOXSPA
			'1=Yes;0=No',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BOR_PAGATO$"0, "',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	'BOR',; 		//X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BOR_PAGATO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Pagto no Ato',;			// X3_TITULO
			'Pago Acto',;			// X3_TITSPA
			'Immed. pymnt',;			// X3_TITENG
			'Pagamento Ato do Evento?',;			// X3_DESCRIC
			'¿Pago Acto del Evento?',;			// X3_DESCSPA
			'Payment during event',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;// X3_USADO
			'"0"',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Sim;0=Nao',;	// X3_CBOX
			'1=Si;0=No',;	// X3_CBOXSPA
			'1=Yes;0=No',;	// X3_CBOXENG
			'',;			// X3_PICTVAR
			'M->BOR_SOMCOM$"0, "',;	// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	'BOR',; 		//X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BOR_FINATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Finalidade',;			// X3_TITULO
			'Finalidade',;			// X3_TITSPA
			'Finalidade',;			// X3_TITENG
			'Finalidade Atendimento',;			// X3_DESCRIC
			'Finalidade Atendimento',;			// X3_DESCSPA
			'Finalidade Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. BGY->(ExistCpo("BGY",PlsIntPad()+M->BOR_FINATE,1))',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BGYPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	'BOR',; 		//X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BOR_DESFIN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			70,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Finalidad',;			// X3_TITULO
			'Ds Finalidad',;			// X3_TITSPA
			'Ds Finalidad',;			// X3_TITENG
			'Desc. Finalidade Atend.',;			// X3_DESCRIC
			'Desc. Finalidade Atend.',;			// X3_DESCSPA
			'Desc. Finalidade Atend.',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGX")+PlsIntPad()+BOR->BOR_FINATE,"BGY_DESCRI")))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	'BOR',; 		//X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BOR_VIGDE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. De',;			// X3_TITULO
			'De Vig.',;			// X3_TITSPA
			'Valid from',;			// X3_TITENG
			'Vigencia de',;			// X3_DESCRIC
			'De Vigencia',;			// X3_DESCSPA
			'Valid from',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'PlsVldBOR()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	'BOR',; 		//X3_ARQUIVO 
			cOrdem,;			// X3_ORDEM
			'BOR_VIGATE',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig. Ate',;			// X3_TITULO
			'A Vig.',;			// X3_TITSPA
			'Valid to',;			// X3_TITENG
			'Vigencia ate',;			// X3_DESCRIC
			'A Vigencia',;			// X3_DESCSPA
			'Valid to',;			// X3_DESCENG
			'',;			// X3_PICTURE
			'Vazio() .or. PlsVldBOR()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			''})			//X3_AGRUP
	 
aAdd(aSX3,{"B86",;  			// Arquivo
		'01',;            	// Ordem
		"B86_FILIAL",;       // Campo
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

aAdd( aSX3, {'B86'																,; //X3_ARQUIVO
		'02'																	,; //X3_ORDEM
		'B86_CODINT'															,; //X3_CAMPO
		'C'																		,; //X3_TIPO
		4																		,; //X3_TAMANHO
		0																		,; //X3_DECIMAL
		'Cd Operadora'															,; //X3_TITULO
		'Cd Operadora'															,; //X3_TITSPA
		'Cd Operadora'															,; //X3_TITENG
		'Codigo Operadora'														,; //X3_DESCRIC
		'Codigo Operadora'														,; //X3_DESCSPA
		'Codigo Operadora'														,; //X3_DESCENG
		'@R !.!!!'																,; //X3_PICTURE
		'PlsSeek("BA0",1,M->B86_CODINT)'										,; //X3_VALID
		"€€€€€€€€€€€€€€€"														,;	// Usado
		''																		,;  // Relacao
		""																		,;	// F3
		cFilNiv																	,; // Nivel
		"þA"																	,; // Reserv
		""																		,; // Check
		""																		,; // Trigger
		""																		,;// Propri
		"N"																		,; // Browse
		"V"																		,; // Visual
		"R"																		,; // Context
		'€'																		,; //X3_OBRIGAT
		''																		,; //X3_VLDUSER
		''																		,; //X3_CBOX
		''																		,; //X3_CBOXSPA
		''																		,; //X3_CBOXENG
		''																		,; //X3_PICTVAR
		'INCLUI'																,; //X3_WHEN
		''																		,; //X3_INIBRW
		''																		,; //X3_GRPSXG
		''																		,; //X3_FOLDER
		''																		,; //X3_PYME
		'Operadora Padrao'														})	//X3_HELP

aAdd(aSX3,{ "B86",;  			// Arquivo
		'03',;            	// Ordem
		"B86_CODPLA",;       // Campo
		"C",;                // Tipo
		4,;					// Tamanho
		0,;                  // Decimal
		"Cod. Prod.",;		// Titulo
		"",;         		// Titulo SPA
		"",;           		// Titulo ENG
		"Codigo Produto",;		// Descricao
		"",;         		// Descricao SPA
		"",;           		// Descricao ENG
		"@!",;				// Picture
		'',;// Valid
		cFilUsa,;  			// Usado
		"cCodPla",;		   			// Relacao
		"",;			// F3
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
		'Cod. Produto'	})	//X3_HELP



aAdd(aSX3,{ "B86",;  			// Arquivo
		'04',;            	// Ordem
		"B86_VERSAO",;       // Campo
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
		"cVerPla",;		   			// Relacao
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


aAdd(aSX3,{ "B86",;  			// Arquivo
		'05',;            	// Ordem
		"B86_CODRDA",;       // Campo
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
		cFilUsa,;//"€€€€€€€€€€€€€€€",;	// Usado
		'cCodRda',;					// Relacao
		"",;					// F3
		cFilNiv,;            // Nivel
		"þA",;            	// Reserv
		"",;                 // Check
		"",;                 // Trigger
		"",;                	// Propri
		"N",;                // Browse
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
		'Cod. RDA'	})	//X3_HELP



aAdd(aSX3,{	'B86',; 		//X3_ARQUIVO
		'09',;			// X3_ORDEM
		'B86_PERCOP',;			// X3_CAMPO
		'N',;			// X3_TIPO
		17,;			// X3_TAMANHO
		2,;			// X3_DECIMAL
		'% Co-Part.',;			// X3_TITULO
		'% Copartic.',;			// X3_TITSPA
		'Co-Partic. %',;			// X3_TITENG
		'% Co-Participacao',;			// X3_DESCRIC
		'% Coparticipacion',;			// X3_DESCSPA
		'Co-participation %',;			// X3_DESCENG
		'@E 999,999,999.99',;			// X3_PICTURE
		'',;			// X3_VALID
		'€€€€€€€€€€€€€€ ',;			// X3_USADO
		'',;			// X3_RELACAO
		'',;			// X3_F3
		1,;			// X3_NIVEL
		'úÀ',;			// X3_RESERV
		'',;			// X3_CHECK
		'',;			// X3_TRIGGER
		'',;			// X3_PROPRI
		'',;			// X3_BROWSE
		'',;			// X3_VISUAL
		'',;			// X3_CONTEXT
		'',;			// X3_OBRIGAT
		'',;			// X3_VLDUSER
		'',;			// X3_CBOX
		'',;			// X3_CBOXSPA
		'',;			// X3_CBOXENG
		'',;			// X3_PICTVAR
		'M->B86_VALCOP==0',;			// X3_WHEN
		'',;			// X3_INIBRW
		'',;			// X3_GRPSXG
		'2',;			// X3_FOLDER
		'S',;			// X3_PYME
		'',;			// X3_CONDSQL
		'',;			// X3_CHKSQL
		'N',;			// X3_IDXSRV
		'N',;			// X3_ORTOGRA
		'N',;			// X3_IDXFLD
		'',;			// X3_TELA
		''})			//X3_AGRUP



aAdd(aSX3,{	'B86',; 		//X3_ARQUIVO
		'10',;			// X3_ORDEM
		'B86_VALCOP',;			// X3_CAMPO
		'N',;			// X3_TIPO
		17,;			// X3_TAMANHO
		2,;			// X3_DECIMAL
		'Vlr.Co-Part.',;			// X3_TITULO
		'Vlr.Copart.',;			// X3_TITSPA
		'Co-part.Amnt',;			// X3_TITENG
		'Valor Co-Participacao',;			// X3_DESCRIC
		'Valor Coparticipacion',;			// X3_DESCSPA
		'Co-participation amount',;			// X3_DESCENG
		'@E 999,999,999.99',;			// X3_PICTURE
		'',;			// X3_VALID
		'€€€€€€€€€€€€€€ ',;			// X3_USADO
		'',;			// X3_RELACAO
		'',;			// X3_F3
		1,;			// X3_NIVEL
		'úÀ',;			// X3_RESERV
		'',;			// X3_CHECK
		'',;			// X3_TRIGGER
		'',;			// X3_PROPRI
		'',;			// X3_BROWSE
		'',;			// X3_VISUAL
		'',;			// X3_CONTEXT
		'',;			// X3_OBRIGAT
		'',;			// X3_VLDUSER
		'',;			// X3_CBOX
		'',;			// X3_CBOXSPA
		'',;			// X3_CBOXENG
		'',;			// X3_PICTVAR
		'M->B86_PERCOP==0',;			// X3_WHEN
		'',;			// X3_INIBRW
		'',;			// X3_GRPSXG
		'2',;			// X3_FOLDER
		'S',;			// X3_PYME
		'',;			// X3_CONDSQL
		'',;			// X3_CHKSQL
		'N',;			// X3_IDXSRV
		'N',;			// X3_ORTOGRA
		'N',;			// X3_IDXFLD
		'',;			// X3_TELA
		''})			//X3_AGRUP
		
		
		
aAdd(aSX3,{	'B86',; 		//X3_ARQUIVO
		'11',;			// X3_ORDEM
		'B86_VALUS',;			// X3_CAMPO
		'N',;			// X3_TIPO
		17,;			// X3_TAMANHO
		4,;			// X3_DECIMAL
		'Valor U.S',;			// X3_TITULO
		'Valor U.S',;			// X3_TITSPA
		'U.S. value',;			// X3_TITENG
		'Valor da U.S',;			// X3_DESCRIC
		'Valor de la U.S',;			// X3_DESCSPA
		'U.S. value',;			// X3_DESCENG
		'@E 999.9999',;			// X3_PICTURE
		'',;			// X3_VALID
		'€€€€€€€€€€€€€€ ',;			// X3_USADO
		'',;			// X3_RELACAO
		'',;			// X3_F3
		1,;			// X3_NIVEL
		'úÀ',;			// X3_RESERV
		'',;			// X3_CHECK
		'',;			// X3_TRIGGER
		'',;			// X3_PROPRI
		'',;			// X3_BROWSE
		'',;			// X3_VISUAL
		'',;			// X3_CONTEXT
		'',;			// X3_OBRIGAT
		'',;			// X3_VLDUSER
		'',;			// X3_CBOX
		'',;			// X3_CBOXSPA
		'',;			// X3_CBOXENG
		'',;			// X3_PICTVAR
		'M->B86_PERCOP>0',;			// X3_WHEN
		'',;			// X3_INIBRW
		'',;			// X3_GRPSXG
		'2',;			// X3_FOLDER
		'S',;			// X3_PYME
		'',;			// X3_CONDSQL
		'',;			// X3_CHKSQL
		'N',;			// X3_IDXSRV
		'N',;			// X3_ORTOGRA
		'N',;			// X3_IDXFLD
		'',;			// X3_TELA
		''})			//X3_AGRUP
		
		
		
aAdd(aSX3,{	'B86',; 		//X3_ARQUIVO
		'12',;			// X3_ORDEM
		'B86_LIMFRA',;			// X3_CAMPO
		'N',;			// X3_TIPO
		17,;			// X3_TAMANHO
		2,;			// X3_DECIMAL
		'Vlr.Franquia',;			// X3_TITULO
		'Vl.Franquic.',;			// X3_TITSPA
		'PremiumAmnt.',;			// X3_TITENG
		'Limite Valor Franquia',;			// X3_DESCRIC
		'Limite Valor Franquicia',;			// X3_DESCSPA
		'Premium value limit',;			// X3_DESCENG
		'@E 99,999,999.99',;			// X3_PICTURE
		'',;			// X3_VALID
		'€€€€€€€€€€€€€€ ',;			// X3_USADO
		'',;			// X3_RELACAO
		'',;			// X3_F3
		1,;			// X3_NIVEL
		'úÀ',;			// X3_RESERV
		'',;			// X3_CHECK
		'',;			// X3_TRIGGER
		'',;			// X3_PROPRI
		'',;			// X3_BROWSE
		'',;			// X3_VISUAL
		'',;			// X3_CONTEXT
		'',;			// X3_OBRIGAT
		'',;			// X3_VLDUSER
		'',;			// X3_CBOX
		'',;			// X3_CBOXSPA
		'',;			// X3_CBOXENG
		'',;			// X3_PICTVAR
		'',;			// X3_WHEN
		'',;			// X3_INIBRW
		'',;			// X3_GRPSXG
		'2',;			// X3_FOLDER
		'S',;			// X3_PYME
		'',;			// X3_CONDSQL
		'',;			// X3_CHKSQL
		'N',;			// X3_IDXSRV
		'N',;			// X3_ORTOGRA
		'N',;			// X3_IDXFLD
		'',;			// X3_TELA
		''})			//X3_AGRUP
		
		
		
aAdd(aSX3,{	'B86',; 		//X3_ARQUIVO
		'13',;			// X3_ORDEM
		'B86_TXADM',;			// X3_CAMPO
		'N',;			// X3_TIPO
		17,;			// X3_TAMANHO
		2,;			// X3_DECIMAL
		'Taxa Admin.',;			// X3_TITULO
		'Tasa Admin.',;			// X3_TITSPA
		'Admin. fee',;			// X3_TITENG
		'Taxa de Administracao',;			// X3_DESCRIC
		'Tasa de Administracion',;			// X3_DESCSPA
		'Administration fee',;			// X3_DESCENG
		'@E 999,999,999.99',;			// X3_PICTURE
		'',;			// X3_VALID
		'€€€€€€€€€€€€€€ ',;			// X3_USADO
		'',;			// X3_RELACAO
		'',;			// X3_F3
		1,;			// X3_NIVEL
		'úÀ',;			// X3_RESERV
		'',;			// X3_CHECK
		'',;			// X3_TRIGGER
		'',;			// X3_PROPRI
		'',;			// X3_BROWSE
		'',;			// X3_VISUAL
		'',;			// X3_CONTEXT
		'',;			// X3_OBRIGAT
		'',;			// X3_VLDUSER
		'',;			// X3_CBOX
		'',;			// X3_CBOXSPA
		'',;			// X3_CBOXENG
		'',;			// X3_PICTVAR
		'',;			// X3_WHEN
		'',;			// X3_INIBRW
		'',;			// X3_GRPSXG
		'2',;			// X3_FOLDER
		'S',;			// X3_PYME
		'',;			// X3_CONDSQL
		'',;			// X3_CHKSQL
		'N',;			// X3_IDXSRV
		'N',;			// X3_ORTOGRA
		'N',;			// X3_IDXFLD
		'',;			// X3_TELA
		''})			//X3_AGRUP
		
		
		
aAdd(aSX3,{	'B86',; 		//X3_ARQUIVO
		'14',;			// X3_ORDEM
		'B86_CODTAB',;			// X3_CAMPO
		'C',;			// X3_TIPO
		7,;			// X3_TAMANHO
		0,;			// X3_DECIMAL
		'Tab. Co-part',;			// X3_TITULO
		'Tabl.Copart.',;			// X3_TITSPA
		'Co-par.Table',;			// X3_TITENG
		'Cod Tabela Co-Partipacao',;			// X3_DESCRIC
		'Cod.Tabla Coparticipacion',;			// X3_DESCSPA
		'Co-participat. table code',;			// X3_DESCENG
		'@R !!!!.!!!',;			// X3_PICTURE
		'Vazio() .or. ExistCpo("BF8",M->B86_CODTAB,1)',;			// X3_VALID
		'€€€€€€€€€€€€€€ ',;			// X3_USADO
		'',;			// X3_RELACAO
		'B68PLS',;			// X3_F3
		1,;			// X3_NIVEL
		'þÀ',;			// X3_RESERV
		'',;			// X3_CHECK
		'',;			// X3_TRIGGER
		'',;			// X3_PROPRI
		'',;			// X3_BROWSE
		'',;			// X3_VISUAL
		'',;			// X3_CONTEXT
		'',;			// X3_OBRIGAT
		'',;			// X3_VLDUSER
		'',;			// X3_CBOX
		'',;			// X3_CBOXSPA
		'',;			// X3_CBOXENG
		'',;			// X3_PICTVAR
		'',;			// X3_WHEN
		'',;			// X3_INIBRW
		'',;			// X3_GRPSXG
		'2',;			// X3_FOLDER
		'S',;			// X3_PYME
		'',;			// X3_CONDSQL
		'',;			// X3_CHKSQL
		'N',;			// X3_IDXSRV
		'N',;			// X3_ORTOGRA
		'N',;			// X3_IDXFLD
		'',;			// X3_TELA
		''})			//X3_AGRUP
		
		
		
aAdd(aSX3,{	'B86',; 		//X3_ARQUIVO
		'15',;			// X3_ORDEM
		'B86_SOMCOM',;			// X3_CAMPO
		'C',;			// X3_TIPO
		1,;			// X3_TAMANHO
		0,;			// X3_DECIMAL
		'Som.p/Compra',;			// X3_TITULO
		'Solo Compra',;			// X3_TITSPA
		'Only f/prchs',;			// X3_TITENG
		'Somente para compra?',;			// X3_DESCRIC
		'¿Solo para compra?',;			// X3_DESCSPA
		'Only for purchase',;			// X3_DESCENG
		'@!',;			// X3_PICTURE
		'',;			// X3_VALID
		'€€€€€€€€€€€€€€ ',;			// X3_USADO
		'"0"',;			// X3_RELACAO
		'',;			// X3_F3
		1,;			// X3_NIVEL
		'þÀ',;			// X3_RESERV
		'',;			// X3_CHECK
		'',;			// X3_TRIGGER
		'',;			// X3_PROPRI
		'',;			// X3_BROWSE
		'',;			// X3_VISUAL
		'',;			// X3_CONTEXT
		'',;			// X3_OBRIGAT
		'',;			// X3_VLDUSER
		'1=Sim;0=Nao',;			// X3_CBOX
		'1=Si;0=No',;			// X3_CBOXSPA
		'1=Yes;0=No',;			// X3_CBOXENG
		'',;			// X3_PICTVAR
		'M->B86_PAGATO$"0, "',;			// X3_WHEN
		'',;			// X3_INIBRW
		'',;			// X3_GRPSXG
		'2',;			// X3_FOLDER
		'S',;			// X3_PYME
		'',;			// X3_CONDSQL
		'',;			// X3_CHKSQL
		'N',;			// X3_IDXSRV
		'N',;			// X3_ORTOGRA
		'N',;			// X3_IDXFLD
		'',;			// X3_TELA
		''})			//X3_AGRUP
		
		
		
aAdd(aSX3,{	'B86',; 		//X3_ARQUIVO
		'16',;			// X3_ORDEM
		'B86_PAGATO',;			// X3_CAMPO
		'C',;			// X3_TIPO
		1,;			// X3_TAMANHO
		0,;			// X3_DECIMAL
		'Pagto no Ato',;			// X3_TITULO
		'Pago Acto',;			// X3_TITSPA
		'Immed. pymnt',;			// X3_TITENG
		'Pagamento Ato do Evento?',;			// X3_DESCRIC
		'¿Pago Acto del Evento?',;			// X3_DESCSPA
		'Payment during event',;			// X3_DESCENG
		'@!',;			// X3_PICTURE
		'',;			// X3_VALID
		'€€€€€€€€€€€€€€ ',;// X3_USADO
		'"0"',;			// X3_RELACAO
		'',;			// X3_F3
		1,;				// X3_NIVEL
		'þÀ',;			// X3_RESERV
		'',;			// X3_CHECK
		'',;			// X3_TRIGGER
		'',;			// X3_PROPRI
		'',;			// X3_BROWSE
		'',;			// X3_VISUAL
		'',;			// X3_CONTEXT
		'',;			// X3_OBRIGAT
		'',;			// X3_VLDUSER
		'1=Sim;0=Nao',;	// X3_CBOX
		'1=Si;0=No',;	// X3_CBOXSPA
		'1=Yes;0=No',;	// X3_CBOXENG
		'',;			// X3_PICTVAR
		'M->B86_SOMCOM$"0, "',;	// X3_WHEN
		'',;			// X3_INIBRW
		'',;			// X3_GRPSXG
		'2',;			// X3_FOLDER
		'S',;			// X3_PYME
		'',;			// X3_CONDSQL
		'',;			// X3_CHKSQL
		'N',;			// X3_IDXSRV
		'N',;			// X3_ORTOGRA
		'N',;			// X3_IDXFLD
		'',;			// X3_TELA
		''})			//X3_AGRUP
		
		
		
aAdd(aSX3,{	'B86',; 		//X3_ARQUIVO
		'17',;			// X3_ORDEM
		'B86_FINATE',;			// X3_CAMPO
		'C',;			// X3_TIPO
		2,;			// X3_TAMANHO
		0,;			// X3_DECIMAL
		'Finalidade',;			// X3_TITULO
		'Finalidade',;			// X3_TITSPA
		'Finalidade',;			// X3_TITENG
		'Finalidade Atendimento',;			// X3_DESCRIC
		'Finalidade Atendimento',;			// X3_DESCSPA
		'Finalidade Atendimento',;			// X3_DESCENG
		'@!',;			// X3_PICTURE
		'Vazio() .or. BGY->(ExistCpo("BGY",PlsIntPad()+M->B86_FINATE,1))',;			// X3_VALID
		'€€€€€€€€€€€€€€ ',;			// X3_USADO
		'',;			// X3_RELACAO
		'BGYPLS',;			// X3_F3
		1,;			// X3_NIVEL
		'þÀ',;			// X3_RESERV
		'',;			// X3_CHECK
		'S',;			// X3_TRIGGER
		'',;			// X3_PROPRI
		'S',;			// X3_BROWSE
		'',;			// X3_VISUAL
		'',;			// X3_CONTEXT
		'',;			// X3_OBRIGAT
		'',;			// X3_VLDUSER
		'',;			// X3_CBOX
		'',;			// X3_CBOXSPA
		'',;			// X3_CBOXENG
		'',;			// X3_PICTVAR
		'',;			// X3_WHEN
		'',;			// X3_INIBRW
		'',;			// X3_GRPSXG
		'2',;			// X3_FOLDER
		'S',;			// X3_PYME
		'',;			// X3_CONDSQL
		'',;			// X3_CHKSQL
		'N',;			// X3_IDXSRV
		'N',;			// X3_ORTOGRA
		'N',;			// X3_IDXFLD
		'',;			// X3_TELA
		''})			//X3_AGRUP
		
		
		
aAdd(aSX3,{	'B86',; 		//X3_ARQUIVO
		'18',;			// X3_ORDEM
		'B86_DESFIN',;			// X3_CAMPO
		'C',;			// X3_TIPO
		70,;			// X3_TAMANHO
		0,;			// X3_DECIMAL
		'Ds Finalidad',;			// X3_TITULO
		'Ds Finalidad',;			// X3_TITSPA
		'Ds Finalidad',;			// X3_TITENG
		'Desc. Finalidade Atend.',;			// X3_DESCRIC
		'Desc. Finalidade Atend.',;			// X3_DESCSPA
		'Desc. Finalidade Atend.',;			// X3_DESCENG
		'@!',;			// X3_PICTURE
		'',;			// X3_VALID
		'€€€€€€€€€€€€€€ ',;			// X3_USADO
		'If(Inclui,"",BGY->(Posicione("BGY",1,xFilial("BGX")+PlsIntPad()+B86->B86_FINATE,"BGY_DESCRI")))',;			// X3_RELACAO
		'',;			// X3_F3
		1,;			// X3_NIVEL
		'þÀ',;			// X3_RESERV
		'',;			// X3_CHECK
		'',;			// X3_TRIGGER
		'',;			// X3_PROPRI
		'S',;			// X3_BROWSE
		'V',;			// X3_VISUAL
		'V',;			// X3_CONTEXT
		'',;			// X3_OBRIGAT
		'',;			// X3_VLDUSER
		'',;			// X3_CBOX
		'',;			// X3_CBOXSPA
		'',;			// X3_CBOXENG
		'',;			// X3_PICTVAR
		'',;			// X3_WHEN
		'',;			// X3_INIBRW
		'',;			// X3_GRPSXG
		'2',;			// X3_FOLDER
		'S',;			// X3_PYME
		'',;			// X3_CONDSQL
		'',;			// X3_CHKSQL
		'N',;			// X3_IDXSRV
		'N',;			// X3_ORTOGRA
		'N',;			// X3_IDXFLD
		'',;			// X3_TELA
		''})			//X3_AGRUP
		
		
		
		
aAdd(aSX3,{	'B86',; 		//X3_ARQUIVO
		'21',;			// X3_ORDEM
		'B86_VIGDE',;			// X3_CAMPO
		'D',;			// X3_TIPO
		8,;			// X3_TAMANHO
		0,;			// X3_DECIMAL
		'Vig. De',;			// X3_TITULO
		'De Vig.',;			// X3_TITSPA
		'Valid from',;			// X3_TITENG
		'Vigencia de',;			// X3_DESCRIC
		'De Vigencia',;			// X3_DESCSPA
		'Valid from',;			// X3_DESCENG
		'',;			// X3_PICTURE
		'PlsVldB86()',;			// X3_VALID
		'€€€€€€€€€€€€€€ ',;			// X3_USADO
		'',;			// X3_RELACAO
		'',;			// X3_F3
		1,;			// X3_NIVEL
		'ƒ€',;			// X3_RESERV
		'',;			// X3_CHECK
		'',;			// X3_TRIGGER
		'',;			// X3_PROPRI
		'',;			// X3_BROWSE
		'',;			// X3_VISUAL
		'',;			// X3_CONTEXT
		'',;			// X3_OBRIGAT
		'',;			// X3_VLDUSER
		'',;			// X3_CBOX
		'',;			// X3_CBOXSPA
		'',;			// X3_CBOXENG
		'',;			// X3_PICTVAR
		'',;			// X3_WHEN
		'',;			// X3_INIBRW
		'',;			// X3_GRPSXG
		'1',;			// X3_FOLDER
		'S',;			// X3_PYME
		'',;			// X3_CONDSQL
		'',;			// X3_CHKSQL
		'N',;			// X3_IDXSRV
		'N',;			// X3_ORTOGRA
		'N',;			// X3_IDXFLD
		'',;			// X3_TELA
		''})			//X3_AGRUP
		
		
		
aAdd(aSX3,{	'B86',; 		//X3_ARQUIVO
		'22',;			// X3_ORDEM
		'B86_VIGATE',;			// X3_CAMPO
		'D',;			// X3_TIPO
		8,;			// X3_TAMANHO
		0,;			// X3_DECIMAL
		'Vig. Ate',;			// X3_TITULO
		'A Vig.',;			// X3_TITSPA
		'Valid to',;			// X3_TITENG
		'Vigencia ate',;			// X3_DESCRIC
		'A Vigencia',;			// X3_DESCSPA
		'Valid to',;			// X3_DESCENG
		'',;			// X3_PICTURE
		'Vazio() .or. PlsVldB86()',;			// X3_VALID
		'€€€€€€€€€€€€€€ ',;			// X3_USADO
		'',;			// X3_RELACAO
		'',;			// X3_F3
		1,;			// X3_NIVEL
		'þÀ',;			// X3_RESERV
		'',;			// X3_CHECK
		'',;			// X3_TRIGGER
		'',;			// X3_PROPRI
		'',;			// X3_BROWSE
		'',;			// X3_VISUAL
		'',;			// X3_CONTEXT
		'',;			// X3_OBRIGAsT
		'',;			// X3_VLDUSER
		'',;			// X3_CBOX
		'',;			// X3_CBOXSPA
		'',;			// X3_CBOXENG
		'',;			// X3_PICTVAR
		'',;			// X3_WHEN
		'',;			// X3_INIBRW
		'',;			// X3_GRPSXG
		'1',;			// X3_FOLDER
		'S',;			// X3_PYME
		'',;			// X3_CONDSQL
		'',;			// X3_CHKSQL
		'N',;			// X3_IDXSRV
		'N',;			// X3_ORTOGRA
		'N',;			// X3_IDXFLD
		'',;			// X3_TELA
		''})			//X3_AGRUP
										
// Elimina a estrutura antiga das tabelas B22, B23 e B24.
SX3->( dbSetorder(01) )
If SX3->( dbSeek("B22") )
	While !SX3->( Eof() ) .and. SX3->X3_ARQUIVO == "B22"
		nPos := Ascan(aSx3, {|x| Alltrim(x[3]) == Alltrim(SX3->X3_CAMPO)})
		
		If nPos == 0
			SX3->( Reclock("SX3", .F.) )
				SX3->( dbDelete() )
			SX3->( MsUnlock() )
		Endif
	
		SX3->( dbSkip() )
	Enddo
Endif

     
SX3->( dbSetorder(01) )
If SX3->( dbSeek("B23") )
	While !SX3->( Eof() ) .and. SX3->X3_ARQUIVO == "B23"
		nPos := Ascan(aSx3, {|x| Alltrim(x[3]) == Alltrim(SX3->X3_CAMPO)})
		
		If nPos == 0
			SX3->( Reclock("SX3", .F.) )
				SX3->( dbDelete() )
			SX3->( MsUnlock() )
		Endif
	
		SX3->( dbSkip() )
	Enddo
Endif

SX3->( dbSetorder(01) )
If SX3->( dbSeek("B24") )
	While !SX3->( Eof() ) .and. SX3->X3_ARQUIVO == "B24"
		nPos := Ascan(aSx3, {|x| Alltrim(x[3]) == Alltrim(SX3->X3_CAMPO)})
		
		If nPos == 0
			SX3->( Reclock("SX3", .F.) )
				SX3->( dbDelete() )
			SX3->( MsUnlock() )
		Endif
	
		SX3->( dbSkip() )
	Enddo
Endif

SX3->( dbSetorder(01) )
If SX3->( dbSeek("B86") )
	While !SX3->( Eof() ) .and. SX3->X3_ARQUIVO == "B86"
		nPos := Ascan(aSx3, {|x| Alltrim(x[3]) == Alltrim(SX3->X3_CAMPO)})
		
		If nPos == 0
			SX3->( Reclock("SX3", .F.) )
				SX3->( dbDelete() )
			SX3->( MsUnlock() )
		Endif
	
		SX3->( dbSkip() )
	Enddo
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX3                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua( Len(aSX3) )
dBSelectArea("SX3")
SX3->( DbSetOrder(2) )
If SX3->( dbSeek("BD7_REFTDE") )
	SX3->( RecLock("SX3", .F.) )
	SX3->X3_TITULO := "Referencia"
	SX3->X3_TITSPA := "Referencia"
	SX3->X3_TITENG := "Referencia"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reestruturacao dos folder da tabela BYK                                    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
SX3->( DbSetOrder(1) )
If SX3->( dbSeek("BYK") )
	While !SX3->( Eof() ) .and. SX3->X3_ARQUIVO == "BYK"
		If SX3->X3_FOLDER <> "1"
			SX3->( RecLock("SX3", .F.) )
				SX3->X3_FOLDER := "2"
			SX3->( MsUnlock() )
		Endif
		SX3->( dbSkip() )
	Enddo
Endif

//Do compatibilizador do nelson

aAdd(aSX3,{	'BF8',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BF8_CODATI',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			'Vazio() .Or. ExistCpo("BAR",M->BF8_CODATI,3)',;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

			
aAdd(aSX3,{	'BYL',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BYL_CODPAD',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			NIL,;// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BYL',; 		// X3_ARQUIVO 
			 NIL,;			// X3_ORDEM
			'BYL_CODPSA',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			X3_USADO,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			X3_RESERV,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;	// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
			
aAdd(aSX3,{	'BP8',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BP8_VLRFIL',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'INCLUI .OR. (ALTERA .AND. EMPTY(BP8_VIGATE))',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL}) 


aAdd(aSX3,{	'B22',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'B22_DESCRI',;    // X3_CAMPO
			NIL,;			// X3_TIPO
			100,;		    // X3_TAMANHO
			NIL,;	   	   	// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;	        // X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;           // X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})				


aAdd(aSX3,{	'BP8',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BP8_VLRREC',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'INCLUI .OR. (ALTERA .AND. EMPTY(BP8_VIGATE))',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})			
			
aAdd(aSX3,{	'BR8',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BR8_QTMIAU',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			'"1"',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
			
aAdd(aSX3,{	'BR8',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BR8_CARENC',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'Empty(M->BR8_CLACAR)',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BR8',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BR8_CLACAR',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			'Empty(M->BR8_CARENC) .And. Empty(M->BR8_UNCAR)',;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})			


aAdd(aSX3,{	'BAQ',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BAQ_CODPAD',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			'Vazio() .Or. ExistCpo("BR4")',;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
			
aAdd(aSX3,{	'BDL',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BDL_CODIGO',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			'PL480COD(M->BDL_CODINT,"BDL","BDL_CODIGO")',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			'S',;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BE1',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE1_SIGLA',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BE1',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE1_ESTSOL',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})			


aAdd(aSX3,{	'BK6',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BK6_CONREG',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			'Num Insc Con',;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			'Numero Inscricao Conselho',;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})			
			

aAdd(aSX3,{	'BLD',; 		// X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'BLD_CODPAD',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
                 
aAdd(aSX3,{	'BLE',; 		// X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'BLE_CPADOC',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
			
											
			
aAdd(aSX3,{	'BAW',; 		// X3_ARQUIVO 
			'25',;			// X3_ORDEM
			'BAW_MOTDES',;	// X3_CAMPO
			'M',;			// X3_TIPO
			254,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Mot.Descrede',;		// X3_TITULO
			'',;		// X3_TITSPA
			'',;		// X3_TITENG
			'Mot.Descredenciamento',;		// X3_DESCRIC
			'',;		// X3_DESCSPA
			'',;		// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'',;	// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			X3_RESERV,;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;	// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Mot.Descredenciamento",;
			"                                       "})

aAdd(aSX3,{	'BY5',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BY5_CODHON',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			'Cod.Tab.Hono',;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})												
			
aAdd(aSX3,{	'BY5',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BY5_DESHON',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			'Des.Tab.Hono',;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})												
			
aAdd(aSX3,{	'BB8',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BB8_DDD',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			3,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@R (999)',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})												

aAdd(aSX3,{	'BB8',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BB8_TEL',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@R 9999-9999',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BB8',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BB8_FAX',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@R 9999-9999',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})			

aAdd(aSX3,{	'BB8',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BB8_EMAIL',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			'@!',;			// X3_PICTURE
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			'IIF(AT("@",UPPER(M->BB8_EMAIL))>0,.T.,.F.)',;	// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})			
			
aAdd(aSX3,{	'B58',; 		// X3_ARQUIVO 
			'25',;			// X3_ORDEM
			'B58_DESINT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			30,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Desc.Oper.  ',;		// X3_TITULO
			'Desc.Oper.  ',;		// X3_TITSPA
			'Oper. descr.',;		// X3_TITENG
			'Descricao da Operadora',;		// X3_DESCRIC
			'Descripcion de Operadora',;		// X3_DESCSPA
			'Operator description',;		// X3_DESCENG
			' ',;			// X3_PICTURE
			'',;			// X3_VALID
			X3_USADO,;	// X3_USADO
			'cDesInt',;	// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			'‚À',;	// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'U',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;	// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Desc.Operadora",;
			"                                       "})
			
			
	aAdd(aSX3,{ "BCI",;  			 // Arquivo
               "14",;            	 // Ordem
               "BCI_CGCRDA",;        // Campo
               "C",;                 // Tipo
               14,;                  // Tamanho
               0,;                   // Decimal
               "Recebedor",;		 // Titulo
               "Recebedor",;         // Titulo SPA
               "Recebedor",;         // Titulo ENG
               "CPF/CNPJ Recebedor",; // Descricao
               "CPF/CNPJ Recebedor",; // Descricao SPA
               "CPF/CNPJ Recebedor",; // Descricao ENG
               "99999999999999",;	  // Picture
               "Vazio() .Or. (CGC(M->BCI_CGCRDA) .And. ExistCpo('BAU',M->BCI_CGCRDA,4) ) .And. PLSVLDRDG(M->BCI_CGCRDA, .T.) .And. PLSVALPAP()",;                 // Valid
              	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
				Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160), ; //X3_USADO
				'', ; //X3_RELACAO
				'Z99PLS', ; //X3_F3
				0		, ; //X3_NIVEL
				Chr(254) + Chr(192)														, ; //X3_RESERV
               "",;                 // Check
               "S",;                 // Trigger
               "U",;                // Propri
               "S",;                // Browse
               "A",;                // Visual
               "R",;                // Context
               "",;                 // Obrigat
               "",;                 // VldUser
               "",;		            // CBox
               "",;                 // CBox SPA
               "",;                 // CBox ENG
               "",;                 // PictVar
               '',;					// When
               "",;                 // IniBrw
               "",;                 // SXG
               "",;                 // Folder
               "",;                //X3_PYME
			  'CPF/CGC da RDA'})	//X3_HELP			

		  
			
aAdd(aSX3,{	'BG1',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BG1_DESBLO',;  // X3_CAMPO
			NIL,;			// X3_TIPO
			50,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;	        // X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;           // X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
	 			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
			
aAdd(aSX3,{	'BG3',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BG3_DESBLO',;  // X3_CAMPO
			NIL,;			// X3_TIPO
			50,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;	        // X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;           // X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})			
			

aAdd(aSX3,{	'B04',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'B04_M_ARCO',;  // X3_CAMPO
			NIL,;			// X3_TIPO
			4,;			    // X3_TAMANHO
			NIL,;	   	   	// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;	        // X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;           // X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})			
			
aAdd(aSX3,{	'BQR',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BQR_GRPINT',;  // X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;		    // X3_TAMANHO
			NIL,;	   	   	// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;	        // X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;           // X3_VLDUSER
			'1=Inter Clinica;2=Inter Cirurgica;3=Inter. Obstetrica;4=Inten. Pediatrica;5=Inter. Psiquiatrica',;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})			
			


aAdd(aSX3,{	'B41',; 		// X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B41_CODPAD',;  // X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;		    // X3_TAMANHO
			NIL,;	   	   	// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			'Pl588Valid() .And. ExistCpo("BLD",M->B41_CODINT+M->B41_CODPAD)',;			// X3_VALID
			NIL,;	        // X3_USADO
			'' ,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;           // X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})			
			
aAdd(aSX3,{	'B41',; 		// X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B41_CODPRO',;  // X3_CAMPO
			'C',;			// X3_TIPO
			16,;		    // X3_TAMANHO
			0,;	   	   	// X3_DECIMAL
			'Cd. Pacote',;           // X3_TITULO
			'',;           // X3_TITSPA
			'',;			// X3_TITENG
			'Código pacote',;			// X3_DESCRIC
			'',;			// X3_DESCSPA
			'',;			// X3_DESCENG
			'@!',;			// X3_PICTURE                     
			'Pl588Valid() .And. ExistCpo("BLD",M->B41_CODINT+M->B41_CODPAD+M->B41_CODPRO)',;			// X3_VALID
			X3_USADO,;	        // X3_USADO
			'' ,;			// X3_RELACAO
			'BWOPLS',;			// X3_F3
			1,;			// X3_NIVEL
			X3_RESERV,;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;           // X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;
			''})			
			
		
			
aAdd(aSX3,{	'BLZ',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BLZ_CODPRO',;  // X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;		    // X3_TAMANHO
			NIL,;	   	   	// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			'Pl587Valid() .And. ExistCpo("BLD",M->BLZ_CODINT+M->BLZ_CODPAD+M->BLZ_CODPRO)',;			// X3_VALID
			NIL,;	        // X3_USADO
			NIL ,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;           // X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
			
		

aAdd(aSX3,{	'BCI',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BCI_TIPO',;    // X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;		    // X3_TAMANHO
			NIL,;	   	   	// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;	        // X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;           // X3_VLDUSER
			'1=Incluido Manualmente;2=Incluido Eletronicamente',;			// X3_CBOX
			'1=Incluido Manualmente;2=Incluido Electronicamente',;			// X3_CBOXSPA
			'1=Added manually;2=Added Electronically',;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})			
			
		

aAdd(aSX3,{	'BBF',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BBF_DESESP',;    // X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;		    // X3_TAMANHO
			NIL,;	   	   	// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;	        // X3_USADO
			'If(!Inclui,BAQ->(Posicione("BAQ",1,xFilial("BAQ")+BBF->BBF_CODESP,"BAQ_DESCRI")),"")',;			// X3_RELACAO
			NIL,;   		// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;           // X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL}) 
			
aAdd(aSX3,{	'BE1',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE1_CODRDA',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BY4PLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BE1',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE1_REGSOL',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BTYPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BE1',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE1_REGEXE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BTYPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


aAdd(aSX3,{	'BE2',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE2_REGEXE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BTYPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE4_CODRDA',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BQWPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE4_REGSOL',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BTYPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE4_MEDRES',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BB0PLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BE4',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE4_REGEXE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BTYPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
			

aAdd(aSX3,{	'BXA',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BXA_CODPRF',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BB0PLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})


aAdd(aSX3,{	'B01',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'B01_CODRDA',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BBNPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
			
aAdd(aSX3,{	'B01',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'B01_REGSOL',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BTYPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'B01',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'B01_REGEXE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BTYPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})			
			
aAdd(aSX3,{	'B02',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'B02_REGEXE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BTYPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})			


aAdd(aSX3,{	'B52',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'B52_CODSOL',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BTYPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})						

aAdd(aSX3,{	'B52',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'B52_CODEXE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BTYPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BC1',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BC1_CODPRF',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BB0PLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

			
aAdd(aSX3,{	'BD5',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BD5_REGSOL',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			'BTYPLS',;		// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
			
aAdd(aSX3,{	'BD5',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BD5_REGEXE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;			// X3_TAMANHO
			NIL,;			// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;			// X3_USADO
			NIL,;			// X3_RELACAO
			'BTYPLS',;		// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BD6',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BD6_REGEXE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BTYPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

aAdd(aSX3,{	'BD7',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BD7_REGPRE',;	// X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;				// X3_TAMANHO
			NIL,;				// X3_DECIMAL
			NIL,;// X3_TITULO
			NIL,;// X3_TITSPA
			NIL,;// X3_TITENG
			NIL,;// X3_DESCRIC
			NIL,;// X3_DESCSPA
			NIL,;// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;		// X3_USADO
			NIL,;			// X3_RELACAO
			'BTYPLS',;		// X3_F3
			NIL,;				// X3_NIVEL
			NIL,;		// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;			// X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
			
aAdd(aSX3,{	'BE2',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BE2_STATUS',;  // X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;		    // X3_TAMANHO
			NIL,;	   	   	// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;	        // X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;           // X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
			

aAdd(aSX3,{	'BEJ',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BEJ_STATUS',;  // X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;		    // X3_TAMANHO
			NIL,;	   	   	// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;	        // X3_USADO
			'',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;           // X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})

			
aAdd(aSX3,{	'BLD',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BLD_DESINT',;  // X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;		    // X3_TAMANHO
			NIL,;	   	   	// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;	        // X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;           // X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			'BA0->(Posicione("BA0",1,xFilial("BA0")+BLD->BLD_CODINT,"BA0_NOMINT"))',;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
			
			
aAdd(aSX3,{	'BLZ',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BLZ_DESINT',;  // X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;		    // X3_TAMANHO
			NIL,;	   	   	// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;	        // X3_USADO
			'BA0->(Posicione("BA0",1,xFilial("BA0")+BLZ->BLZ_CODINT,"BA0_NOMINT"))',;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;           // X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			'BA0->(Posicione("BA0",1,xFilial("BA0")+BLZ->BLZ_CODINT,"BA0_NOMINT"))',;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})
			

aAdd(aSX3,{	'B41',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'B41_DESINT',;  // X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;		    // X3_TAMANHO
			NIL,;	   	   	// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			NIL,;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;	        // X3_USADO
			NIL,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;           // X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			'BA0->(Posicione("BA0",1,xFilial("BA0")+B41->B41_CODINT,"BA0_NOMINT"))',;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})			

aAdd(aSX3,{	'BK6',; 		// X3_ARQUIVO 
			NIL,;			// X3_ORDEM
			'BK6_TEL',;  // X3_CAMPO
			NIL,;			// X3_TIPO
			NIL,;		    // X3_TAMANHO
			NIL,;	   	   	// X3_DECIMAL
			NIL,;           // X3_TITULO
			NIL,;           // X3_TITSPA
			NIL,;			// X3_TITENG
			NIL,;			// X3_DESCRIC
			NIL,;			// X3_DESCSPA
			NIL,;			// X3_DESCENG
			'@R (99)9999-9999',;			// X3_PICTURE                     
			NIL,;			// X3_VALID
			NIL,;	        // X3_USADO
			Nil,;			// X3_RELACAO
			NIL,;			// X3_F3
			NIL,;			// X3_NIVEL
			NIL,;			// X3_RESERV
			NIL,;			// X3_CHECK
			NIL,;			// X3_TRIGGER
			NIL,;			// X3_PROPRI
			NIL,;			// X3_BROWSE
			NIL,;			// X3_VISUAL
			NIL,;			// X3_CONTEXT
			NIL,;			// X3_OBRIGAT
			NIL,;           // X3_VLDUSER
			NIL,;			// X3_CBOX
			NIL,;			// X3_CBOXSPA
			NIL,;			// X3_CBOXENG
			NIL,;			// X3_PICTVAR
			NIL,;			// X3_WHEN
			NIL,;			// X3_INIBRW
			NIL,;			// X3_GRPSXG
			NIL,;			// X3_FOLDER
			NIL,;			// X3_PYME
			NIL,;			// X3_CONDSQL
			NIL,;			// X3_CHKSQL
			NIL,;			// X3_IDXSRV
			NIL,;			// X3_ORTOGRA
			NIL,;			// X3_IDXFLD
			NIL,;			// X3_TELA
			NIL,;
			NIL})						
			
//Do compatibilizador do nelson fim

aAdd(aSX3,{	'B12',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B12_TABPRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab. Preço',;			// X3_TITULO
			'Tab. Preço',;			// X3_TITSPA
			'Tab. Preço',;			// X3_TITENG
			'Tab. Preço',;			// X3_DESCRIC
			'Tab. Preço',;			// X3_DESCSPA
			'Tab. Preço',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .Or. PLSVLDB24()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þA',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Código da Tabela de Preço'}) 

aAdd(aSX3,{	'B13',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B13_TABPRE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tab. Preço',;			// X3_TITULO
			'Tab. Preço',;			// X3_TITSPA
			'Tab. Preço',;			// X3_TITENG
			'Tab. Preço',;			// X3_DESCRIC
			'Tab. Preço',;			// X3_DESCSPA
			'Tab. Preço',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. PLSVLDB24()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'þA',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			'Código da Tabela de Preço'}) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX3                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua( Len(aSX3) )

dBSelectArea("SX3")
SX3->( DbSetOrder(2) )

cCampo := ""

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		
		lFound := SX3->( MsSeek( aSX3[i,3] ) )
		
		If !lFound
			SX3->( RecLock("SX3",.T.) )
		Else
			SX3->( RecLock("SX3",.F.) )
		EndIf
		
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+' '
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
		
		cCampo += aSX3[i,3]+CHR(13)+CHR(10)
		For j:=1 To Len(aSX3[i])
		
			If j <= 42
				If aSX3[i,j] != NIL
					FieldPut(j ,aSX3[i,j])
				EndIf
			Else
				// Grava Help
				cHelp1 := Iif(Len(aSX3[i])>42,aSX3[i,43],"")
				cHelp2 := Iif(Len(aSX3[i])>43,aSX3[i,44],"")
				cHelp3 := Iif(Len(aSX3[i])>44,aSX3[i,45],"")
				cHelp4 := Iif(Len(aSX3[i])>45,aSX3[i,46],"")
				cHelp5 := Iif(Len(aSX3[i])>46,aSX3[i,47],"")
				cHelp6 := Iif(Len(aSX3[i])>47,aSX3[i,48],"")
				
				PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
										{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
										{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)
			Endif
		Next j
		
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
next i

If lSX3                                                       
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) 
	cTexto += "Sendo criados/alterados os seguintes campos: "+ CHR(13)+CHR(10)+cCampo
EndIf

Return(cTexto)			
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSIX ³ Autor ³ Alexander      		³ Data ³ 23/06/10 ³±±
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

    
aAdd(aSIX,{	'B22' ,;	// INDICE
			'1',;			// ORDEM
			'B22_FILIAL + B22_CODINT + B22_CODTAB',;			// CHAVE
			STR0240,;			// DESCRICAO // //'Operadora + Tabela'
			STR0240,;			// DESCSPA //'Operadora + Tabela' //'Operadora + Tabela'
			STR0240,;			// DESCENG //'Operadora + Tabela' //'Operadora + Tabela'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B22' ,;	// INDICE
			'2',;		// ORDEM
			'B22_FILIAL + B22_DESCRI',;	// CHAVE
			STR0071,;	// DESCRICAO 	//'Descrição'
			STR0071,;	// DESCSPA 		//'Descrição' //'Descrição'
			STR0071,;	// DESCENG 		//'Descrição' //'Descrição'
			'S',;		// PROPRI
			'',;		// F3
			'',;		// NICKNAME
			'S'})		// SHOWPESQ



aAdd(aSIX,{	'B23' ,;	// INDICE
			'1',;		// ORDEM
			'B23_FILIAL + B23_CODINT + B23_CODTAB + B23_CDPAD1 + B23_CDPRO1 + B23_CDPAD2 + B23_CDPRO2 + B23_REGATE + B23_FINATE',;			// CHAVE
			'Operadora + Tabela + Cod. Pad De + Cod Proc De + Cod. Pad Ate + Cod Proc Ate + Reg Ate + Fin. Ate',;	// Descricao	//'Operadora + Tabela + Cod. Pad De + Cod Proc De + Cod. Pad Ate + Cod Proc Ate'
			'',;	// DESCSPA 		//'Operadora + Tabela + Cod. Pad De + Cod Proc De + Cod. Pad Ate + Cod Proc Ate' //'Operadora + Tabela + Cod. Pad De + Cod Proc De + Cod. Pad Ate + Cod Proc Ate'
			'',;	// DESCENG 		//'Operadora + Tabela + Cod. Pad De + Cod Proc De + Cod. Pad Ate + Cod Proc Ate' //'Operadora + Tabela + Cod. Pad De + Cod Proc De + Cod. Pad Ate + Cod Proc Ate'
			'S',;		// PROPRI
			'',;		// F3
			'',;		// NICKNAME
			'S'})		// SHOWPESQ

aAdd(aSIX,{	'B27' ,;	// INDICE
			'1',;			// ORDEM
			'B27_FILIAL + B27_CODINT + B27_CODTAB + B27_TIPO',;			// CHAVE
			STR0242,;			// DESCRICAO // //'Operadora + Cod Tabela + Tipo'
			STR0242,;			// DESCSPA //'Operadora + Cod Tabela + Tipo' //'Operadora + Cod Tabela + Tipo'
			STR0242,;			// DESCENG //'Operadora + Cod Tabela + Tipo' //'Operadora + Cod Tabela + Tipo'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B28' ,;	// INDICE
			'1',;			// ORDEM
			'B28_FILIAL + B28_CODINT + B28_CODTAB + B28_SEQUEN',;			// CHAVE
			STR0243,;			// DESCRICAO // //'Operadora + Cod Tabela + Sequencia'
			STR0243,;			// DESCSPA //'Operadora + Cod Tabela' //'Operadora + Cod Tabela + Sequencia'
			STR0243,;			// DESCENG //'Operadora + Cod Tabela' //'Operadora + Cod Tabela + Sequencia'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ
                                      

aAdd(aSIX,{	'B24' ,;	// INDICE
			'1',;			// ORDEM
			'B24_FILIAL + B24_CODIGO + B24_CODINT + B24_CODLOC + B24_TABPRE',;			// CHAVE
			STR0244,;			// DESCRICAO // //'Código + Operadora + Código Local + Cod.Tab. Preço'
			STR0244,;			// DESCSPA //'Código + Operadora + Código Local + Cod.Tab. Preço' //'Código + Operadora + Código Local + Cod.Tab. Preço'
			STR0244,;			// DESCENG //'Código + Operadora + Código Local + Cod.Tab. Preço' //'Código + Operadora + Código Local + Cod.Tab. Preço'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ

aAdd(aSIX,{	'B29' ,;	// INDICE
			'1',;			// ORDEM
			'B29_FILIAL + B29_CODIGO + B29_CODINT + B29_TABPRE',;			// CHAVE
			'Código + Operadora + Código Rda + Cod.Tab. Preço',;			// DESCRICAO
			'Código + Operadora + Código Rda + Cod.Tab. Preço',;			// DESCSPA
			'Código + Operadora + Código Rda + Cod.Tab. Preço',;			// DESCENG //
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ
     
aAdd(aSIX,{	'B30' ,;	// INDICE
			'1',;			// ORDEM
			'B30_FILIAL + B30_CODIGO + B30_CODINT + B30_CODPRO + B30_VERSAO + B30_TABPRE',;		// CHAVE
			STR0245,;			// DESCRICAO // //'Codigo + RDA + Operadora + Produto + Versão + Tabela de Preço'
			STR0245,;			// DESCSPA //'Codigo + RDA + Operadora + Produto + Versão + Tabela de Preço' //'Codigo + RDA + Operadora + Produto + Versão + Tabela de Preço'
			STR0245,;			// DESCENG //'Codigo + RDA + Operadora + Produto + Versão + Tabela de Preço' //'Codigo + RDA + Operadora + Produto + Versão + Tabela de Preço'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ

aAdd(aSIX,{	'B85' ,;	// INDICE
			'1',;			// ORDEM
			'B85_FILIAL+B85_CODASS+B85_CLASSE+B85_TABPRE',;			// CHAVE
			'Associação + Classe + Tabela de Preco',;			// DESCRICAO
			'Asociacion + Clase +',;			// DESCSPA
			'Asociacion + Clase ',;			// DESCENG
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ
	 
aAdd( aSIX, {'B86'																	, ; //INDICE
			'1'																		, ; //ORDEM
			'B86_FILIAL+B86_CODINT+B86_CODPLA+B86_VERSAO+B86_CODRDA', 							; //CHAVE
			'Codint+Plano+Versao+Rda'	  								   						, ; //DESCRICAO
			'Codint+Plano+Versao+Rda'	  														, ; //DESCSPA
			'Codint+Plano+Versao+Rda'	  														, ; //DESCENG
			'S'																		, ; //PROPRI
			''																		, ; //F3
			''																		, ; //NICKNAME
			'S'																		} ) //SHOWPESQ
			
/*EVERTON 7*/
aAdd( aSIX, {'BKF'																	, ; //INDICE
			'2'																		, ; //ORDEM
			'BKF_FILIAL+BKF_CODINT+BKF_SEQPOR', 							; //CHAVE
			'Codint+Seq. Porte'	  								   						, ; //DESCRICAO
			'Codint+Seq. Porte'	  														, ; //DESCSPA
			'Codint+Seq. Porte'	  														, ; //DESCENG
			'S'																		, ; //PROPRI
			''																		, ; //F3
			''																		, ; //NICKNAME
			'S'																		} ) //SHOWPESQ

SIX->( dbSetorder(01) )
If SIX->( dbSeek("B22") )
	While !SIX->( Eof() ) .and. SIX->INDICE == "B22"
		SIX->( Reclock("SIX", .F.) )
			SIX->( dbDelete() )
		SIX->( MsUnlock() )
		
		SIX->( dbSkip() )
	Enddo
Endif

If SIX->( dbSeek("B23") )
	While !SIX->( Eof() ) .and. SIX->INDICE == "B23"
		SIX->( Reclock("SIX", .F.) )
			SIX->( dbDelete() )
		SIX->( MsUnlock() )
		
		SIX->( dbSkip() )
	Enddo
Endif

If SIX->( dbSeek("B24") )
	While !SIX->( Eof() ) .and. SIX->INDICE == "B24"
		SIX->( Reclock("SIX", .F.) )
			SIX->( dbDelete() )
		SIX->( MsUnlock() )
		
		SIX->( dbSkip() )
	Enddo
Endif

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

cTexto += STR0185+CHR(13)+CHR(10)  // //"Indices atualizados  : "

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
				cTexto += +CHR(13)+CHR(10)+(STR0186+cAlias)+CHR(13)+CHR(10) // //"Alias - "
			EndIf
			
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			
			cTexto  += (STR0187 + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10)) // //"Índice "
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		Else
			MsUnLock()
		Endif
		IncProc(STR0188) //"Atualizando dicionário de indices..."
	EndIf
Next i

Return(cTexto+CHR(13)+CHR(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PLSAtuSX7³ Autor ³ Helio F. R. Lecchi    ³ Data ³ 17.11.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX7()

Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC", "X7_PROPRI"}


// Exclui os gatilhos da base.		    
SX7->( dbSetorder(01) )
If SX7->( dbSeek("B22_") )
	While !SX7->( Eof() ) .and. Left(SX7->X7_CAMPO,4) == "B22_"
		SX7->( RecLock("SX7", .F.) )
			SX7->( dbDelete() )
		SX7->( MsUnlock() )
	
		SX7->( dbSkip() )
	Enddo
Endif

SX7->( dbSetorder(01) )
If SX7->( dbSeek("B23_") )
	While !SX7->( Eof() ) .and. Left(SX7->X7_CAMPO,4) == "B23_"
		SX7->( RecLock("SX7", .F.) )
			SX7->( dbDelete() )
		SX7->( MsUnlock() )
	
		SX7->( dbSkip() )
	Enddo
Endif

SX7->( dbSetorder(01) )
If SX7->( dbSeek("B24_") )
	While !SX7->( Eof() ) .and. Left(SX7->X7_CAMPO,4) == "B24_"
		SX7->( RecLock("SX7", .F.) )
			SX7->( dbDelete() )
		SX7->( MsUnlock() )
	
		SX7->( dbSkip() )
	Enddo
Endif

SX7->( dbSetorder(01) )
If SX7->( dbSeek("B27_") )
	While !SX7->( Eof() ) .and. Left(SX7->X7_CAMPO,4) == "B27_"
		SX7->( RecLock("SX7", .F.) )
			SX7->( dbDelete() )
		SX7->( MsUnlock() )
	
		SX7->( dbSkip() )
	Enddo
Endif

SX7->( dbSetorder(01) )
If SX7->( dbSeek("B28_") )
	While !SX7->( Eof() ) .and. Left(SX7->X7_CAMPO,4) == "B28_"
		SX7->( RecLock("SX7", .F.) )
			SX7->( dbDelete() )
		SX7->( MsUnlock() )
	
		SX7->( dbSkip() )
	Enddo
Endif                  


aAdd(aSX7,{	'B23_CDPAD1' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'M->B23_CDPAD1',;			// X7_REGRA
			'B23_CDPAD2',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI
			

aAdd(aSX7,{	'B23_CDPRO1' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BR8->BR8_DESCRI',;			// X7_REGRA
			'B23_DSPRO1',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BR8',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BR8")+M->B23_CDPAD1+M->B23_CDPRO1',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B23_CDPRO1' ,;		// X7_CAMPO
			'002',;			// X7_SEQUENC
			'BR8->BR8_NIVEL',;			// X7_REGRA
			'B23_NIVEL',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B23_CDPRO2' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BR8->BR8_DESCRI',;			// X7_REGRA
			'B23_DSPRO2',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BR8',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BR8")+M->B23_CDPAD2+M->B23_CDPRO2',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B23_CODTDE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'0',;			// X7_REGRA
			'B23_QTDUS',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'!Empty(M->B23_CODTDE)',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B23_CODTDE' ,;		// X7_CAMPO
			'002',;			// X7_SEQUENC
			'0',;			// X7_REGRA
			'B23_BANDUS',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'!Empty(M->B23_CODTDE)',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B23_CODTDE' ,;		// X7_CAMPO
			'003',;			// X7_SEQUENC
			'0',;			// X7_REGRA
			'B23_QTDFM',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'!Empty(M->B23_CODTDE)',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B23_CODTDE' ,;		// X7_CAMPO
			'004',;			// X7_SEQUENC
			'0',;			// X7_REGRA
			'B23_BANDFM',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'!Empty(M->B23_CODTDE)',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B23_CODTDE' ,;		// X7_CAMPO
			'005',;			// X7_SEQUENC
			'0',;			// X7_REGRA
			'B23_QTDUC',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'!Empty(M->B23_CODTDE)',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B23_CODTDE' ,;		// X7_CAMPO
			'006',;			// X7_SEQUENC
			'0',;			// X7_REGRA
			'B23_BANDUC',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'!Empty(M->B23_CODTDE)',;			// X7_CONDIC
			'S'})			//X7_PROPRI


aAdd(aSX7,{	'B23_CODTDE' ,;		// X7_CAMPO
			'007',;			// X7_SEQUENC
			'0',;			// X7_REGRA
			'B23_PORTAN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'!Empty(M->B23_CODTDE)',;			// X7_CONDIC
			'S'})			//X7_PROPRI

     
aAdd(aSX7,{	'B23_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'B23_DESCRI',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->B23_CODINT+M->B23_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI
			
aAdd(aSX7,{	'B24_TABPRE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B22->B22_DESCRI',;			// X7_REGRA
			'B24_DESTAB',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B22',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B24")+M->B24_CODINT+M->B24_TABPRE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI
		

aAdd(aSX7,{	'BBI_TABPRE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B22->B22_DESCRI',;			// X7_REGRA
			'BBI_DESTAB',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B22',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B22")+PlsIntPad()+M->BBI_TABPRE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BC5_TABPRE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B22->B22_DESCRI',;			// X7_REGRA
			'BC5_DESTAB',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B22',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B22")+PlsIntPad()+M->BC5_TABPRE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'BS0_TABPRE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B22->B22_DESCRI',;			// X7_REGRA
			'BS0_DESTAB',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B22',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B22")+PlsIntPad()+M->BS0_TABPRE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI
			
aAdd(aSX7,{	'B86_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'B86_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BI3_CODINT+M->B86_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI
			
aAdd(aSX7,{	'B30_CODPRO' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BI3->BI3_VERSAO',;			// X7_REGRA
			'B30_VERSAO',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B30_TABPRE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B22->B22_DESCRI',;			// X7_REGRA
			'B30_DESTAB',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B22',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B22")+PlsIntPad()+M->B30_TABPRE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI
	 
aAdd(aSX7,{	'BMB_TABPRE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B22->B22_DESCRI',;			// X7_REGRA
			'BMB_DESTBP',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B22',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B22")+PlsIntPad()+M->BMB_TABPRE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI
	 
aAdd(aSX7,{	'B30_TABREC' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B22->B22_DESCRI',;			// X7_REGRA
			'B30_DESTBR',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B22',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B22")+PlsIntPad()+M->B30_TABREC',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BBI_TABREC' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B22->B22_DESCRI',;			// X7_REGRA
			'BBI_DESTBR',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B22',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B22")+PlsIntPad()+M->BBI_TABREC',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BC5_TABREC' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B22->B22_DESCRI',;			// X7_REGRA
			'BC5_DESTBR',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B22',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B22")+PlsIntPad()+M->BC5_TABREC',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BS0_TABREC' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B22->B22_DESCRI',;			// X7_REGRA
			'BS0_DESTBR',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B22',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B22")+PlsIntPad()+M->BS0_TABREC',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI
		  

aAdd(aSX7,{	'B85_TABPRE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B22->B22_DESCRI',;			// X7_REGRA
			'B85_DESTAB',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B22',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B22")+PlsIntPad()+M->B85_TABPRE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI
		  
aAdd(aSX7,{	'BCW_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BCW_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BI3_CODINT+M->BCW_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BGD_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BGD_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BI3_CODINT+M->BGD_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BGH_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BGH_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+PlsIntPad()+M->BGH_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BGI_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BGI_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+PlsIntPad()+M->BGI_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BGL_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BGL_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BQC_CODINT+M->BGL_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BGS_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BGS_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BQC_CODINT+M->BGS_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BHC_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BHC_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+PlsIntPad()+M->BHC_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BHD_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BHD_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BI3_CODINT+M->BHD_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BHE_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BHE_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BQC_CODINT+M->BHE_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BHF_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BHF_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BQC_CODINT+M->BHF_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BHG_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BHG_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BQC_CODINT+M->BHG_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BHI_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BHI_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BI3_CODINT+M->BHI_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BHJ_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BHJ_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BI3_CODINT+M->BHJ_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BHK_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BHK_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BHK_CODINT+M->BHK_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BLW_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BLW_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BQC_CODINT+M->BLW_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BLX_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BLX_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BQC_CODINT+M->BLX_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BNZ_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BNZ_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+Substr(M->BNX_SUBCON,1,4)+M->BNZ_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BS9_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BS9_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+PlsIntPad()+M->BS9_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BVC_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BVC_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BA3_CODINT+M->BVC_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BVF_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BVF_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BA3_CODINT+M->BVF_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BVJ_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BVJ_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BA3_CODINT+M->BVJ_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BVM_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BVM_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BA3_CODINT+M->BVM_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BWW_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BWW_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BWK_CODINT+M->BWW_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'BYK_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BYK_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+M->BI3_CODINT+M->BYK_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'BMC_TABPRE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B22->B22_DESCRI',;			// X7_REGRA
			'BMC_DESTBP',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B22',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B22")+BA0->BA0_CODIDE+BA0->BA0_CODINT+M->BMC_TABPRE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'BOR_FINATE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BGY->BGY_DESCRI',;			// X7_REGRA
			'BOR_DESFIN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BGY',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BGY")+PlsIntPad()+M->BOR_FINATE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI
     
aAdd(aSX7,{	'BS9_TABPRE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B22->B22_DESCRI',;			// X7_REGRA
			'BS9_DESTAB',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B22',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B22")+PlsIntPad()+M->BS9_TABPRE',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI


aAdd(aSX7,{	'B29_TABPRE' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'B22->B22_DESCRI',;			// X7_REGRA
			'B29_DESTAB',;			// X7_CDOMIN
	    	'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'B22',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("B22")+M->B29_CODINT+M->B29_TABPRE',;			// X7_CHAVE
			'Inclui',;			// X7_CONDIC
			'U'})			//X7_PROPRI		
						
dbSelectArea("SX7")
SX7->(DbSetOrder(1))
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !Msseek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)
		Else
			RecLock("SX7",.F.)
		Endif
		For j:=1 To Len(aSX7[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc(STR0189) //"Atualizando Gatilhos..."
	EndIf
Next i

Return("")


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXB ³ Autor ³ Alexander Santos		³ Data ³ 22/06/10 ³±±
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
Local aAliasAux	:= {}
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
                       
SXB->(DbSetOrder(1))
If SXB->( MsSeek("BRHPLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BRHPLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf

aAdd(aSXB,{	"BRHPLS",; 		//XB_ALIAS 			
			'1',;			// XB_TIPO
			'01',;			// XB_SEQ
			'RE',;			// XB_COLUNA
			STR0246,;			// XB_DESCRI // //'Tabela Padrão'
			STR0246,;			// XB_DESCSPA //'Tabela Padrão' //'Tabela Padrão'
			STR0246,;			// XB_DESCENG //'Tabela Padrão' //'Tabela Padrão'
			'BR8',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRHPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0247,;			// XB_DESCRI // //'Descr. Procedimento'
			STR0247,;			// XB_DESCSPA //'Descr. Procedimento' //'Descr. Procedimento'
			STR0247,;			// XB_DESCENG //'Descr. Procedimento' //'Descr. Procedimento'
			'PLSPESPROC(M->B23_CDPAD1,.T.)',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRHPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BR8->BR8_CODPSA',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRHPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BR8->BR8_CODPSA',;			// XB_CONTEM
			''})			//XB_WCONTEM

SXB->(DbSetOrder(1))
If SXB->( MsSeek("BRMPLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BRMPLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf

aAdd(aSXB,{	"BRMPLS",; 		//XB_ALIAS 			
			'1',;			// XB_TIPO
			'01',;			// XB_SEQ
			'RE',;			// XB_COLUNA
			STR0246,;			// XB_DESCRI // //'Tabela Padrão'
			STR0246,;			// XB_DESCSPA //'Tabela Padrão' //'Tabela Padrão'
			STR0246,;			// XB_DESCENG //'Tabela Padrão' //'Tabela Padrão'
			'BR8',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRMPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0247,;			// XB_DESCRI // //'Descr. Procedimento'
			STR0247,;			// XB_DESCSPA //'Descr. Procedimento' //'Descr. Procedimento'
			STR0247,;			// XB_DESCENG //'Descr. Procedimento' //'Descr. Procedimento'
			'PLSPESPROC(M->B23_CDPAD2,.T.)',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRMPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BR8->BR8_CODPSA',;			// XB_CONTEM
			''})			//XB_WCONTEM

SXB->(DbSetOrder(1))
If SXB->( MsSeek("BRNPLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BRNPLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf

aAdd(aSXB,{	"BRNPLS",; 		//XB_ALIAS 			
			'1',;			// XB_TIPO
			'01',;			// XB_SEQ
			'DB',;			// XB_COLUNA
			STR0248,;			// XB_DESCRI // //'Tabela de Valores'
			STR0248,;			// XB_DESCSPA //'Tabela de Valores' //'Tabela de Valores'
			STR0248,;			// XB_DESCENG //'Tabela de Valores' //'Tabela de Valores'
			'B27',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRNPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0222,;			// XB_DESCRI // //'Codigo'
			STR0222,;			// XB_DESCSPA //'Codigo' //'Codigo'
			STR0222,;			// XB_DESCENG //'Codigo' //'Codigo'
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRNPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0249,;			// XB_DESCRI // //'Codigo Tabela'
			STR0249,;			// XB_DESCSPA //'Codigo Tabela' //'Codigo Tabela'
			STR0249,;			// XB_DESCENG //'Codigo Tabela' //'Codigo Tabela'
			'B27_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRNPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			STR0250,;			// XB_DESCRI // //'Descricao'
			STR0250,;			// XB_DESCSPA //'Descricao' //'Descricao'
			STR0250,;			// XB_DESCENG //'Descricao' //'Descricao'
			'B27_DESCRI',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRNPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'03',;			// XB_COLUNA
			STR0150,;			// XB_DESCRI // //'Tipo'
			STR0150,;			// XB_DESCSPA //'Descricao' //'Tipo'
			STR0150,;			// XB_DESCENG //'Descricao' //'Tipo'
			'B27_TIPO',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRNPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0249,;			// XB_DESCRI // //'Codigo Tabela'
			STR0249,;			// XB_DESCSPA //'Codigo Tabela'
			STR0249,;			// XB_DESCENG //'Codigo Tabela'
			'B27->B27_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRNPLS",; 		//XB_ALIAS 			
			'6',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'B27->B27_TIPO=="1"',;			// XB_CONTEM
			''})			//XB_WCONTEM

/*everton 5.1*/
SXB->(DbSetOrder(1))
If SXB->( MsSeek("BRRPLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BRRPLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf

aAdd(aSXB,{	"BRRPLS",; 		//XB_ALIAS 			
			'1',;			// XB_TIPO
			'01',;			// XB_SEQ
			'DB',;			// XB_COLUNA
			STR0248,;			// XB_DESCRI // //'Tabela de Valores'
			STR0248,;			// XB_DESCSPA //'Tabela de Valores' //'Tabela de Valores'
			STR0248,;			// XB_DESCENG //'Tabela de Valores' //'Tabela de Valores'
			'B27',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRRPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0222,;			// XB_DESCRI // //'Codigo'
			STR0222,;			// XB_DESCSPA //'Codigo' //'Codigo'
			STR0222,;			// XB_DESCENG //'Codigo' //'Codigo'
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRRPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0249,;			// XB_DESCRI // //'Codigo Tabela'
			STR0249,;			// XB_DESCSPA //'Codigo Tabela' //'Codigo Tabela'
			STR0249,;			// XB_DESCENG //'Codigo Tabela' //'Codigo Tabela'
			'B27_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRRPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			STR0250,;			// XB_DESCRI // //'Descricao'
			STR0250,;			// XB_DESCSPA //'Descricao' //'Descricao'
			STR0250,;			// XB_DESCENG //'Descricao' //'Descricao'
			'B27_DESCRI',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRRPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'03',;			// XB_COLUNA
			STR0150,;			// XB_DESCRI // //'Tipo'
			STR0150,;			// XB_DESCSPA //'Descricao' //'Tipo'
			STR0150,;			// XB_DESCENG //'Descricao' //'Tipo'
			'B27_TIPO',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRRPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0249,;			// XB_DESCRI // //'Codigo Tabela'
			STR0249,;			// XB_DESCSPA //'Codigo Tabela'
			STR0249,;			// XB_DESCENG //'Codigo Tabela'
			'B27->B27_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRRPLS",; 		//XB_ALIAS 			
			'6',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'B27->B27_TIPO=="4"',;			// XB_CONTEM
			''})			//XB_WCONTEM



/*everton*/


SXB->(DbSetOrder(1))
If SXB->( MsSeek("BROPLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BROPLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf

aAdd(aSXB,{	"BROPLS",; 		//XB_ALIAS 			
			'1',;			// XB_TIPO
			'01',;			// XB_SEQ
			'DB',;			// XB_COLUNA
			STR0248,;			// XB_DESCRI // //'Tabela de Valores'
			STR0248,;			// XB_DESCSPA //'Tabela de Valores' //'Tabela de Valores'
			STR0248,;			// XB_DESCENG //'Tabela de Valores' //'Tabela de Valores'
			'B27',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"BROPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0222,;			// XB_DESCRI // //'Codigo'
			STR0222,;			// XB_DESCSPA //'Codigo' //'Codigo'
			STR0222,;			// XB_DESCENG //'Codigo' //'Codigo'
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"BROPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0249,;			// XB_DESCRI // //'Codigo Tabela'
			STR0249,;			// XB_DESCSPA //'Codigo Tabela' //'Codigo Tabela'
			STR0249,;			// XB_DESCENG //'Codigo Tabela' //'Codigo Tabela'
			'B27_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"BROPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			STR0250,;			// XB_DESCRI // //'Descricao'
			STR0250,;			// XB_DESCSPA //'Descricao' //'Descricao'
			STR0250,;			// XB_DESCENG //'Descricao' //'Descricao'
			'B27_DESCRI',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"BROPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'03',;			// XB_COLUNA
			STR0150,;			// XB_DESCRI //'Tipo'
			STR0150,;			// XB_DESCSPA //'Descricao' //'Tipo'
			STR0150,;			// XB_DESCENG //'Descricao' //'Tipo'
			'B27_TIPO',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"BROPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0249,;			// XB_DESCRI // //'Codigo Tabela'
			STR0249,;			// XB_DESCSPA //'Codigo Tabela'
			STR0249,;			// XB_DESCENG //'Codigo Tabela'
			'B27->B27_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BROPLS",; 		//XB_ALIAS 			
			'6',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'B27->B27_TIPO=="2"',;			// XB_CONTEM
			''})			//XB_WCONTEM

SXB->(DbSetOrder(1))
If SXB->( MsSeek("BRPPLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BRPPLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf

aAdd(aSXB,{	"BRPPLS",; 		//XB_ALIAS 			
			'1',;			// XB_TIPO
			'01',;			// XB_SEQ
			'DB',;			// XB_COLUNA
			STR0248,;			// XB_DESCRI // //'Tabela de Valores'
			STR0248,;			// XB_DESCSPA //'Tabela de Valores' //'Tabela de Valores'
			STR0248,;			// XB_DESCENG //'Tabela de Valores' //'Tabela de Valores'
			'B27',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"BRPPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0222,;			// XB_DESCRI // //'Codigo'
			STR0222,;			// XB_DESCSPA //'Codigo' //'Codigo'
			STR0222,;			// XB_DESCENG //'Codigo' //'Codigo'
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"BRPPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0249,;			// XB_DESCRI // //'Codigo Tabela'
			STR0249,;			// XB_DESCSPA //'Codigo Tabela' //'Codigo Tabela'
			STR0249,;			// XB_DESCENG //'Codigo Tabela' //'Codigo Tabela'
			'B27_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRPPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			STR0250,;			// XB_DESCRI // //'Descricao'
			STR0250,;			// XB_DESCSPA //'Descricao' //'Descricao'
			STR0250,;			// XB_DESCENG //'Descricao' //'Descricao'
			'B27_DESCRI',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRPPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'03',;			// XB_COLUNA
			STR0150,;			// XB_DESCRI //'Tipo'
			STR0150,;			// XB_DESCSPA //'Descricao' //'Tipo'
			STR0150,;			// XB_DESCENG //'Descricao' //'Tipo'
			'B27_TIPO',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRPPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0249,;			// XB_DESCRI // //'Codigo Tabela'
			STR0249,;			// XB_DESCSPA //'Codigo Tabela'
			STR0249,;			// XB_DESCENG //'Codigo Tabela'
			'B27->B27_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRPPLS",; 		//XB_ALIAS 			
			'6',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'B27->B27_TIPO=="3"',;			// XB_CONTEM
			''})			//XB_WCONTEM

SXB->(DbSetOrder(1))
If SXB->( MsSeek("BRQPLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BRQPLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf

aAdd(aSXB,{	"BRQPLS",; 		//XB_ALIAS 			
			'1',;			// XB_TIPO
			'01',;			// XB_SEQ
			'DB',;			// XB_COLUNA
			STR0251,;			// XB_DESCRI // //'Tabelas/Honorarios'
			STR0251,;			// XB_DESCSPA //'Tabelas/Honorarios'
			STR0251,;			// XB_DESCENG //'Tabelas/Honorarios'
			'BF8',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"BRQPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0167,;			// XB_DESCRI // //'Codigo da Tabela'
			STR0167,;			// XB_DESCSPA //'Codigo da Tabela'
			STR0167,;			// XB_DESCENG //'Codigo da Tabela'
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"BRQPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0167,;			// XB_DESCRI //'Codigo da Tabela' //'Codigo da Tabela'
			STR0167,;			// XB_DESCSPA //'Codigo da Tabela'
			STR0167,;			// XB_DESCENG //'Codigo da Tabela'
			'BF8->BF8_CODIGO',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"BRQPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			STR0252,;			// XB_DESCRI // //'Descricao da Tabela'
			STR0252,;			// XB_DESCSPA //'Descricao da Tabela'
			STR0252,;			// XB_DESCENG //'Descricao da Tabela'
			'BF8_DESCM',;			// XB_CONTEM
			''})			//XB_WCONTEM
			
aAdd(aSXB,{	"BRQPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'03',;			// XB_COLUNA
			'Tipo de Tabela',;			// XB_DESCRI 
			'Tipo de Tabela',;			// XB_DESCSPA
			'Tipo de Tabela',;			// XB_DESCENG
			'BF8_CODPAD',;			// XB_CONTEM
			''})			//XB_WCONTEM			

aAdd(aSXB,{	"BRQPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BF8->BF8_CODIGO',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"BRQPLS",; 		//XB_ALIAS 			
			'6',;			// XB_TIPO
			'01',;			// XB_SEQ
			'',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BF8->BF8_CODINT==M->B23_CODINT .and. BF8->BF8_CODPAD == M->B23_CDPAD1',;			// XB_CONTEM
			''})			//XB_WCONTEM


SXB->(DbSetOrder(1))
If SXB->( MsSeek("B90PLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "B90PLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf

aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'1',;			// XB_TIPO
			'01',;			// XB_SEQ
			'DB',;			// XB_COLUNA
			STR0253,;			// XB_DESCRI // //'Tabela de Preço'
			STR0253,;			// XB_DESCSPA //'Tabela de Preço' //'Tabela de Preço'
			STR0253,;			// XB_DESCENG //'Tabela de Preço' //'Tabela de Preço'
			'B22',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			STR0071,;			// XB_DESCRI // //'Descrição'
			STR0071,;			// XB_DESCSPA //'Descrição' //'Descrição'
			STR0071,;			// XB_DESCENG //'Descrição' //'Descrição'
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'02',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0159,;			// XB_DESCRI // //'Código'
			STR0159,;			// XB_DESCSPA //'Código' //'Código'
			STR0159,;			// XB_DESCENG //'Código' //'Código'
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0159,;			// XB_DESCRI // //'Código'
			STR0159,;			// XB_DESCSPA //'Código' //'Código'
			STR0159,;			// XB_DESCENG //'Código' //'Código'
			'B22_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			STR0071,;			// XB_DESCRI // //'Descrição'
			STR0071,;			// XB_DESCSPA //'Descrição' //'Descrição'
			STR0071,;			// XB_DESCENG //'Descrição' //'Descrição'
			'B22_DESCRI',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'02',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0159,;			// XB_DESCRI // //'Código'
			STR0159,;			// XB_DESCSPA //'Código' //'Código'
			STR0159,;			// XB_DESCENG //'Código' //'Código'
			'B22_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'02',;			// XB_SEQ
			'02',;			// XB_COLUNA
			STR0071,;			// XB_DESCRI // //'Descrição'
			STR0071,;			// XB_DESCSPA //'Descrição' //'Descrição'
			STR0071,;			// XB_DESCENG //'Descrição' //'Descrição'
			'B22_DESCRI',;			// XB_CONTEM
			''})			//XB_WCONTEM


aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'B22->B22_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'B22->B22_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM


aAdd(aSXB,{ "B42PLS",; // Alias
			"2",;		// Tipo
			"02",;		// Sequencia
			"02",;		// Coluna
			"Desccricao",;	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			""})		// Contem
			
aAdd(aSXB,{ "B42PLS",; // Alias
			"4",;		// Tipo
			"02",;		// Sequencia
			"01",;		// Coluna
			"Descricao",; 	// Desc Portugues
			"Descripcion",;		// Desc Espanhol
			"Description",;		// Desc Ingles
			'BAG->BAG_DESCRI'})		// Contem

aAdd(aSXB,{ "B42PLS",; // Alias
			"4",;		// Tipo
			"02",;		// Sequencia
			"02",;		// Coluna
			"Código",; 	// Desc Portugues
			"Código",;		// Desc Espanhol
			"Code",;		// Desc Ingles
			'BAG->BAG_CODIGO'})		// Contem
			
aAdd(aSXB,{ "B7BPLS",; 		// Alias
			"1",;			// Tipo
			"01",;			// Sequencia
			"DB",;			// Coluna
			"Contrato",; 	// Desc Portugues
			"Contrato",;	// Desc Espanhol
			"Contrato",;	// Desc Ingles
			"BT5"})			// Contem
//2
aAdd(aSXB,{ "B7BPLS",; 		// Alias
			"2",;			// Tipo
			"01",;			// Sequencia
			"01",;			// Coluna
			"Codigo",; 	// Desc Portugues
			"Codigo",;	// Desc Espanhol
			"Codigo",;	// Desc Ingles
			""})			// Contem
//3
aAdd(aSXB,{ "B7BPLS",; 		// Alias
			"4",;			// Tipo
			"01",;			// Sequencia
			"01",;			// Coluna
			"Contrato",; 	// Desc Portugues
			"Contrato",;	// Desc Espanhol
			"Contrato",;	// Desc Ingles
			"BT5->BT5_NUMCON"})			// Contem
//4
aAdd(aSXB,{ "B7BPLS",; 		// Alias
			"4",;			// Tipo
			"01",;			// Sequencia
			"02",;			// Coluna
			"Desc. Contrato",; 	// Desc Portugues
			"Desc. Contrato",;	// Desc Espanhol
			"Desc. Contrato",;	// Desc Ingles
			"BT5->BT5_NOME "})			// Contem
//5
aAdd(aSXB,{ "B7BPLS",; 		// Alias
			"4",;			// Tipo
			"01",;			// Sequencia
			"03",;			// Coluna
			"Operadora",; 	// Desc Portugues
			"Operadora",;	// Desc Espanhol
			"Operadora",;	// Desc Ingles
			'BT5->BT5_CODINT'})	// Contem
			
//6
aAdd(aSXB,{ "B7BPLS",; 		// Alias
			"4",;			// Tipo
			"01",;			// Sequencia
			"04",;			// Coluna
			"Grupo/Empresa",; 	// Desc Portugues
			"Grupo/Empresa",;	// Desc Espanhol
			"Grupo/Empresa",;	// Desc Ingles
			'BT5->BT5_CODIGO'})			// Contem
//7
aAdd(aSXB,{ "B7BPLS",; 		// Alias
			"4",;			// Tipo
			"01",;			// Sequencia
			"05",;			// Coluna
			"Descricao",; 	// Desc Portugues
			"Descricao",;	// Desc Espanhol
			"Descricao",;	// Desc Ingles
			'Posicione("BG9",1,xFilial("BG9")+BT5->(BT5_CODINT+BT5_CODIGO),"BG9_DESCRI")'})			// Contem
//8
aAdd(aSXB,{ "B7BPLS",; 		// Alias
			"5",;			// Tipo
			"01",;			// Sequencia
			"",;			// Coluna
			"",; 			// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			'If(PLSRETIP() =="1","",BT5->BT5_NUMCON)'})			// Contem
//9			
aAdd(aSXB,{ "B7BPLS",; 		// Alias
			"6",;			// Tipo
			"01",;			// Sequencia
			"",;			// Coluna
			"",; 			// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			'PlsFilTp6("BT5")'})			// Contem
//10			
aAdd(aSXB,{ "B7BPLS",; 		// Alias
			"7",;			// Tipo
			"01",;			// Sequencia
			"",;			// Coluna
			"",; 			// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			'PlsFilTp7("BT5","1")'})			// Contem
//11
aAdd(aSXB,{ "B7BPLS",; 		// Alias
			"7",;			// Tipo
			"02",;			// Sequencia
			"",;			// Coluna
			"",; 	// Desc Portugues
			"",;	// Desc Espanhol
			"",;	// Desc Ingles
			'PlsFilTp7("BT5","2")'})			// Contem				
			


ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))

aAliasAux := {}
For i:= 1 To Len(aSXB)
	
	If !MsSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	Endif  
	
	nPos := Ascan(aAliasAux, aSXB[i,1])
	If nPos == 0 
		cTexto += aSXB[i,1]+CHR(13)+CHR(10)
		Aadd(aAliasAux, aSXB[i,1])
	Endif
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	IncProc(STR0190) //"Atualizando dicionário de consultas..."
Next i

cTexto := STR0191+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10) //"Foram alteradas/criadas as seguintes consultas: "

Return(cTexto)			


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
LOCAL aSX2           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSX2	         := .F.
LOCAL cTexto         := ''
LOCAL cAlias         := ''

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA",;
			"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO",;
			"X2_DISPLAY","X2_SYSOBJ","X2_USROBJ"}
                   
DbSelectarea("SX2")                                                                                    
SX2->( DbSetOrder(1) )     
SX2->( MsSeek("BA1") )
cPath := SX2->X2_PATH

aAdd(aSX2,{	'B22',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B22'+Substr(RetSqlName("BA1"),4),;// Arquivo
			STR0256,;			// X2_NOME // //'Tabelas de Preços'
			STR0256,;			// X2_NOMESPA //'Tabelas de Preços' //'Tabelas de Preços'
			STR0256,;			// X2_NOMEENG //'Tabelas de Preços' //'Tabelas de Preços'
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'B22_FILIAL + B22_CODINT + B22_CODTAB',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			'',;			// X2_DISPLAY
			'',;			// X2_SYSOBJ
			''})			//X2_USROBJ

aAdd(aSX2,{	'B85',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B85'+Substr(RetSqlName("BA1"),4),;// Arquivo
			'Tabela de Preco',;			// X2_NOME
			'Desc.Rango vs. Clase vs. Asoc.',;			// X2_NOMESPA
			'Rng.Desc.xClsxAss.',;			// X2_NOMEENG
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'C',;			// X2_MODOUN
			'C',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'B85_FILIAL+B85_CODASS+B85_CLASSE+B85_SEQUEN',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			'',;			// X2_DISPLAY
			'',;			// X2_SYSOBJ
			''})			//X2_USROBJ
			

aAdd(aSX2,{	'B23',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B23'+Substr(RetSqlName("BA1"),4),;// Arquivo
			STR0257,;			// X2_NOME // //'Itens da Tabela de Preços'
			STR0257,;			// X2_NOMESPA //'Itens da Tabela de Preços' //'Itens da Tabela de Preços'
			STR0257,;			// X2_NOMEENG //'Itens da Tabela de Preços' //'Itens da Tabela de Preços'
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'B23_FILIAL + B23_CODINT + B23_CODTAB + B23_CDPAD1 + B23_CDPRO1 + B23_CDPAD2 + B23_CDPRO2 + B23_REGATE + B23_FINATE + DTOS(B23_VIGINI)',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			'',;			// X2_DISPLAY
			'',;			// X2_SYSOBJ
			''})			//X2_USROBJ



aAdd(aSX2,{	'B27',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B27'+Substr(RetSqlName("BA1"),4),;// Arquivo
			STR0258,;			// X2_NOME // //'Tabela de Valorizacao'
			STR0258,;			// X2_NOMESPA //'Tabela de Valorizacao' //'Tabela de Valorizacao'
			STR0258,;			// X2_NOMEENG //'Tabela de Valorizacao' //'Tabela de Valorizacao'
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'B27_FILIAL + B27_CODINT + B27_CODTAB + B27_TIPO',;			// X2_UNICO
			'S',;			// X2_PYME
			28,;			// X2_MODULO
			'',;			// X2_DISPLAY
			'',;			// X2_SYSOBJ
			''})			//X2_USROBJ



aAdd(aSX2,{	'B28',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B28'+Substr(RetSqlName("BA1"),4),;// Arquivo
			STR0259,;			// X2_NOME // //'Itens Tabela de Valorizacao'
			STR0259,;			// X2_NOMESPA //'Itens Tabela de Valorizacao' //'Itens Tabela de Valorizacao'
			STR0259,;			// X2_NOMEENG //'Itens Tabela de Valorizacao' //'Itens Tabela de Valorizacao'
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'B28_FILIAL + B28_CODINT + B28_CODTAB + B28_SEQUEN',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			'',;			// X2_DISPLAY
			'',;			// X2_SYSOBJ
			''})			//X2_USROBJ
			

aAdd(aSX2,{	'B24',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B24'+Substr(RetSqlName("BA1"),4),;// Arquivo
			STR0260,;			// X2_NOME // //'RDA x Local x Tabela de Preços'
			STR0260,;			// X2_NOMESPA //'RDA x Local x Tabela de Preços' //'RDA x Local x Tabela de Preços'
			STR0260,;			// X2_NOMEENG //'RDA x Local x Tabela de Preços' //'RDA x Local x Tabela de Preços'
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			'',;			// X2_DISPLAY
			'',;			// X2_SYSOBJ
			''})			//X2_USROBJ

aAdd(aSX2,{	'B29',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B29'+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Rda X Tabela de Preço",;			// X2_NOME
			"Rda X Tabela de Preço",;			// X2_NOMESPA
			"Rda X Tabela de Preço",;			// X2_NOMEENG
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			'',;			// X2_DISPLAY
			'',;			// X2_SYSOBJ
			''})			//X2_USROBJ
	 
aAdd(aSX2,{	'B30',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B30'+Substr(RetSqlName("BA1"),4),;// Arquivo
			STR0261,;			// X2_NOME // //'RDA x Planos'
			STR0261,;			// X2_NOMESPA //'RDA x Planos' //'RDA x Planos'
			STR0261,;			// X2_NOMEENG //'RDA x Planos' //'RDA x Planos'
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;				// X2_DELET
			'',;			// X2_TTS
			'B30_FILIAL + B30_CODIGO + B30_CODINT + B30_CODPRO + B30_VERSAO + B30_TABPRE',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			'',;			// X2_DISPLAY
			'',;			// X2_SYSOBJ
			''})			//X2_USROBJ
					

aAdd(aSX2,{	"B86",;								// Chave
			cPath,;								// Path
			"B86"+Substr(RetSqlName("BA1"),4),;// Arquivo
			"Co-Part x Produto x Rda.",;
			"Co-Part x Produto x Rda.",;		   			// Nome Espanhol
			"Co-Part x Produto x Rda.",;   				// nome ingles
			"",;								// Rotina
			"C",;								// Modo 
			"C",;								// ModoUn
			"C",;								// ModoEmp			
			0,;									// Delet
			"",;								// TTS
			"",;// Unico
			"N",;								// PYME
			33})								// Modulo
										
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
		IncProc(STR0182+aSX2[i,1]+")") // //"Atualizando Dicionário de Dados..."
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := STR0192+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) // //"As seguintes tabelas foram criadas/alteradas no SX2 : "
EndIf

Return cTexto




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDPLS47  ºAutor  ³Microsiga           º Data ³  03/21/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function U24PutHelp()

PutHelp("PPLSA106A",{STR0193,"de Preço"},{},{},.T.) //"Existe RDA utilizando esta Tabela "
PutHelp("SPLSA106A",{STR0194},{},{},.T.) //"Exclua o relacionamento com a RDA"

PutHelp("PPLSA106B",{STR0195, STR0196},{},{},.T.) //"Existe(m) procedimento(s) relacionado(s) "###"a esta Tabela de Preço. "
PutHelp("SPLSA106B",{STR0197,STR0198},{},{},.T.) //"Primeiro exclua o(s) procedimento(s) "###"desta Tabela de Preço."
                                                                                                    
PutHelp("PPLSA106C",{STR0199,STR0200},{},{},.T.) //"Existe um registro com estes mesmos "###"codigos de Procedimentos De/Ate."
PutHelp("SPLSA106C",{STR0201},{},{},.T.) //"Verifique o registro já cadastrado."

PutHelp("PPLSA106D",{STR0202},{},{},.T.) //"Não existe Tabela de Preço cadastrada!"
PutHelp("SPLSA106D",{STR0203},{},{},.T.) //"Cadastre uma Tabela de Preço!"
							                                  
PutHelp("PPLSA112A",{STR0204},{},{},.T.) //"Já existe uma Vigência em aberto!"
PutHelp("SPLSA112A",{STR0205},{},{},.T.) //"Encerre a Vigência em aberto!"
							                                     
PutHelp("PPLSA112B",{STR0206, STR0262},{},{},.T.)  //"Data final maior que a data " //"inicial em aberto!"
PutHelp("SPLSA112B",{STR0207},{},{},.T.)  // //"Informe uma faixa de datas válida!"

PutHelp("PPLSA112C",{STR0208,STR0209},{},{},.T.) //"Já existe um intervalo de data que "###"compreende a data selecionada!"
PutHelp("SPLSA112C",{STR0207},{},{},.T.)  // //"Informe uma faixa de datas válida!"
							
PutHelp("PPLSA112D",{STR0210},{},{},.T.) // //"Data Inicial inválida!"
PutHelp("SPLSA112D",{STR0211,; // //"A data incial da nova vigência "
					 STR0212,; // //"precisa ser maior que a data "
					 STR0213},{},{},.T.)  // //"final da ultima vigência!"

PutHelp("PPLSA112E",{STR0214,; // //"Existe Tabela de Preço utilizando "
					 STR0215,; // //"esta Tabela de Valorização. "
					 STR0216},{},{},.T.) // //"Não é possível excluir!"
PutHelp("SPLSA112E",{STR0217,STR0218},{},{},.T.) //"Exclua o relacionamento com a Tabela "###"de Preço!"

PutHelp("PPLSA106F",{"O Padrão de tabela do campo Cod. TDE ","não confere com o Padrão de Tabela ","informado no campo Cod. Padrão"},{},{},.T.)
PutHelp("SPLSA106F",{"Informe um Cod. TDE Valido parao Cod. Padrão."},{},{},.T.)

PutHelp("PPLSA112G",{"Faixa de Procedimentos é Inválida!"},{},{},.T.)
PutHelp("SPLSA112G",{"Infome uma Faixa de Procedimentos Válida!"},{},{},.T.)


Return()                


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDPLS47  ºAutor  ³Microsiga           º Data ³  05/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                  
Static Function PLSAtuSXA()
cTexto := "Cadastro de Pastas SXA - Alteração das pastas da tabela BYK."

SXA->( dbSetorder(01) )
If SXA->( dbSeek("BYK") )
	nOrdem := "0"
	While !SXA->( Eof() ) .and. SXA->XA_ALIAS == "BYK"
		nOrdem := Soma1(nOrdem)
		
		SXA->( RecLock("SXA", .F.) )
			SXA->XA_ORDEM := nOrdem
		SXA->( MsUnlock() )
		
		SXA->( dbSkip() )
	Enddo
Endif    

If SXA->( dbSeek("BYK2") )
	SXA->( RecLock("SXA", .F.) )
		SXA->XA_DESCRIC := "Co-Participação"
		SXA->XA_DESCSPA := "Co-Participação"
		SXA->XA_DESCENG := "Co-Participação"
	SXA->( MsUnlock() )
Endif

SX3->( dbSetorder(02) )
SX3->( dbGotop() )
While !SX3->( Eof() )
	cCampo := SX3->X3_CAMPO
	
	SX3->( dbSkip() )
	If SX3->X3_CAMPO == cCampo
		SX3->( RecLock("SX3", .F.) )
		SX3->( dbDelete() )
		SX3->( MsUnlock() )
	Endif
Enddo

Return(cTexto)
