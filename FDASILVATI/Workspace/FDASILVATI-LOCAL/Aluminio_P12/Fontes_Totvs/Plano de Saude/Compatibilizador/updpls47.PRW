#INCLUDE "updpls47.ch"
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
±±³Fun‡ao    ³ UPDPLS47()³ Autor ³ Microsiga             ³ Data ³ 11.05.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao das tabelas do GH    				            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Hospitalar                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLS47()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F.
Private nModulo 	:= 51 // modulo SIGAHSP
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd
Private cCadastro := STR0001 //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS99"
Private cFnc      := "00000003477/2011"
Private cRef      := "Tabelas de Valorização X Tabelas de Preço"
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0003) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0004)  //"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,STR0005 + cFnc) //"   FNC: "
aadd(aSays,STR0006 + cRef) //"   Referência: "
aadd(aSays," ")
aadd(aSays, STR0007) //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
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
If  Aviso(STR0008, STR0009, {STR0010,STR0011}) == 1 //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0012,STR0013,.F.) //"Processando"###"Aguarde , processando preparação dos arquivos"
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
Local cMask     	:= STR0014 // //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""


ProcRegua(1)
IncProc(STR0015) // //"Verificando integridade dos dicionários...."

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
		cTexto += STR0016 + aRecnoSM0[nI][2]+CHR(13)+CHR(10) // //"Empresa: "
		
		ProcRegua(8)
		
		Begin Transaction
		
			IncProc(STR0017) //"Atualizando dicionário de tabelas..."
		                   
			// Atualiza SX3
			cTexto += PLSAtuSX2()
		
			IncProc(STR0018)  //"Atualizando dicionário de campos..."
			// Atualiza SX3
			cTexto += PlsAtuSX3()
	
			IncProc(STR0019) //"Atualizando dicionário de índices..."
			// Atualiza SIX
    		cTexto += PlsAtuSIX()
        
	        IncProc(STR0020)   //"Atualizando dicionário de consultas padrões..."
			// Atualiza SXB
		    cTexto += PLSAtuSXB()		
	
			IncProc(STR0021)    //"Atualizando dicionário de gatilhos..."
	    	// Atualiza SX7
		    cTexto += PLSAtuSX7()
		    
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0022 +"["+aArqUpd[nx]+"]") // //"Atualização concluída."
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0023,STR0024 + aArqUpd[nx] + STR0025 ,{STR0026},2)  //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cTexto += STR0027 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto 				:= STR0028 + CHR(13) + CHR(10) + cTexto // //"Log da atualizacao "
		
		If !lSel
			cTexto+= STR0029 // //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0005+" ["+cFnc+"]"+ STR0006  From 3,0 to 340,417 PIXEL // //"   FNC: "###"   Referência: "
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
	Aviso( STR0001, STR0030, { STR0031 }, 2 ) //"Compatibilizador de Dicionários x Banco de dados"###"Atenção: Não foi possível abrir o arquivo de empresas!"###"Ok"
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
Local cTitulo  := STR0032 // //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0033,"Atenção!",.F.)}  //"Atualizando estruturas. Aguarde... ["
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
		Aviso( cTitulo, STR0034, {"Ok"} ) // //"Não existe bancos a consultar"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ",STR0035,STR0036,STR0037,STR0038,STR0039,STR0040,STR0036,STR0041 ; //"Grupo Emp"###"Descrição"###"Código"###"Empresa"###"Unidade"###"Filial"###"Descrição"###"Recno"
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
	
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0042 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSX3           := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := STR0043 + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)  //"SX3 - Dicionário de Campos"
Local cAlias         := ""

aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B22_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Filial',;			// X3_TITULO
			'Filial',;			// X3_TITSPA
			'Filial',;			// X3_TITENG
			'Filial do Sistema',;			// X3_DESCRIC
			'Filial do Sistema',;			// X3_DESCSPA
			'Filial do Sistema',;			// X3_DESCENG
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
			"Filial do Sistema"})



aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B22_CODINT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Operadora',;			// X3_TITULO
			'Operadora',;			// X3_TITSPA
			'Operadora',;			// X3_TITENG
			'Operadora',;			// X3_DESCRIC
			'Operadora',;			// X3_DESCSPA
			'Operadora',;			// X3_DESCENG
			'@R !.!!!',;			// X3_PICTURE
			'PlsZero() .And. ExistCpo("BA0",M->B22_CODINT,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'PLSINTPAD(RETCODUSR())',;			// X3_RELACAO
			'B89PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			"Informe o código da operadora."})



aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B22_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tabela',;			// X3_TITULO
			'Tabela',;			// X3_TITSPA
			'Tabela',;			// X3_TITENG
			'Código da Tabela',;			// X3_DESCRIC
			'Código da Tabela',;			// X3_DESCSPA
			'Código da Tabela',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'ExistChav("B22",M->B22_CODINT+M->B22_CODTAB)',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'B22->( GetSx8Num("B22","B22_CODTAB") )',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			"Informe o Código da Tabela"})



aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B22_DESCRI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			30,;			// X3_TAMANHO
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
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			"Informe uma descrição para a Tabela"})



aAdd(aSX3,{	'B22',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B23_OBSERV',;			// X3_CAMPO
			'M',;			// X3_TIPO
			100,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Observacoes',;			// X3_TITULO
			'Observacoes',;			// X3_TITSPA
			'Observacoes',;			// X3_TITENG
			'Observacoes',;			// X3_DESCRIC
			'Observacoes',;			// X3_DESCSPA
			'Crit. Level Description',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			"Digite as observações sobre a Tabela"})



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B23_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Filial',;			// X3_TITULO
			'Filial',;			// X3_TITSPA
			'Filial',;			// X3_TITENG
			'Filial do Sistema',;			// X3_DESCRIC
			'Filial do Sistema',;			// X3_DESCSPA
			'Filial do Sistema',;			// X3_DESCENG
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
			"Filial do Sistema"})



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B23_CODINT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Operadora',;			// X3_TITULO
			'Operadora',;			// X3_TITSPA
			'Operadora',;			// X3_TITENG
			'Operadora',;			// X3_DESCRIC
			'Operadora',;			// X3_DESCSPA
			'Operadora',;			// X3_DESCENG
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
			"Informe o código da operadora."})



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B23_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tabela',;			// X3_TITULO
			'Tabela',;			// X3_TITSPA
			'Tabela',;			// X3_TITENG
			'Código da Tabela',;			// X3_DESCRIC
			'Código da Tabela',;			// X3_DESCSPA
			'Código da Tabela',;			// X3_DESCENG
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
			"Informe o Código da Tabela"})



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B23_CDPAD1',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Cod. Padrão',;			// X3_TITULO
			'Cod. Padrão',;			// X3_TITSPA
			'Cod. Padrão',;			// X3_TITENG
			'Código Padrão',;			// X3_DESCRIC
			'Código Padrão',;			// X3_DESCSPA
			'Código Padrão',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'ExistCpo("BR4",M->B23_CDPAD1,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'GETMV("MV_PLSTBPD")',;			// X3_RELACAO
			'B41PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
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
			"Indica o código do tipo de tabela a qual ",;
			"as informações aqui cadastradas se ",;
			"referem."})




aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B23_CDPRO1',;			// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Cd Proc De',;			// X3_TITULO
			'Cd Proc De',;			// X3_TITSPA
			'Cd Proc De',;			// X3_TITENG
			'Código Tabela Padrão',;			// X3_DESCRIC
			'Código Tabela Padrão',;			// X3_DESCSPA
			'Código Tabela Padrão',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'ExistCpo("BR8",M->B23_CDPAD1+M->B23_CDPRO1,1) .And. PLSGATNIV(M->B23_CDPAD1,M->B23_CDPRO1,"B23")',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BRHPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			"Indica o código do procedimento, para o ",;
			"qual, serão cadastrados valores ",;
			"específicos."})




aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B23_DSPRO1',;			// X3_CAMPO
			'C',;			// X3_TIPO
			230,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Proc De',;			// X3_TITULO
			'Ds Proc De',;			// X3_TITSPA
			'Ds Proc De',;			// X3_TITENG
			'Descrição',;			// X3_DESCRIC
			'Descrição',;			// X3_DESCSPA
			'Descrição',;			// X3_DESCENG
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
			"Descrição do Procedimento"})



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B23_CDPAD2',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Cod. Padrão',;			// X3_TITULO
			'Cod. Padrão',;			// X3_TITSPA
			'Cod. Padrão',;			// X3_TITENG
			'Código Padrão',;			// X3_DESCRIC
			'Código Padrão',;			// X3_DESCSPA
			'Código Padrão',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'ExistCpo("BR4",M->B23_CDPAD2,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'GETMV("MV_PLSTBPD")',;			// X3_RELACAO
			'B41PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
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
			"Indica o código do tipo de tabela a qual ",;
			"as informações aqui cadastradas se ",;
			"referem."})



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B23_CDPRO2',;			// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Cd Proc Ate',;			// X3_TITULO
			'Cd Proc Ate',;			// X3_TITSPA
			'Cd Proc Ate',;			// X3_TITENG
			'Código Tabela Padrão',;			// X3_DESCRIC
			'Código Tabela Padrão',;			// X3_DESCSPA
			'Código Tabela Padrão',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'ExistCpo("BR8",M->B23_CDPAD2+M->B23_CDPRO2,1) .And. PLSGATNIV(M->B23_CDPAD2,M->B23_CDPRO2,"B23")',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BRMPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			"Indica o código do procedimento, para o ",;
			"qual, serão cadastrados valores ",;
			"específicos."})


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B23_DSPRO2',;			// X3_CAMPO
			'C',;			// X3_TIPO
			230,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Ds Proc Ate',;			// X3_TITULO
			'Ds Proc Ate',;			// X3_TITSPA
			'Ds Proc Ate',;			// X3_TITENG
			'Descrição',;			// X3_DESCRIC
			'Descrição',;			// X3_DESCSPA
			'Descrição',;			// X3_DESCENG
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
			"Descrição do Procedimento."})


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'B23_CODTDE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Cod. TDE',;			// X3_TITULO
			'Cod. TDE',;			// X3_TITSPA
			'Cod. TDE',;			// X3_TITENG
			'Cod Tabela Co-Partip.',;			// X3_DESCRIC
			'Cod.Tabla Coparticipacion',;			// X3_DESCSPA
			'Co-participat. table code',;			// X3_DESCENG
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
			'',;			// X3_TELA
			"Informe o código da TDE."})


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'B23_CDTBUS',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tabela US',;			// X3_TITULO
			'Tabela US',;			// X3_TITSPA
			'Tabela US',;			// X3_TITENG
			'Codigo da Tabela de US',;			// X3_DESCRIC
			'Codigo da Tabela de US',;			// X3_DESCSPA
			'Codigo da Tabela de US',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("B27",M->B23_CODINT+M->B23_CDTBUS+"1",2)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BRNPLS',;			// X3_F3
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
			'',;			// X3_TELA
			"Informe o código da Tabela de Valorização ",;
			"referente aos valores de US."})



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'B23_QTDUS',;			// X3_CAMPO
			'N',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Quant US',;			// X3_TITULO
			'Quant US',;			// X3_TITSPA
			'Quant US',;			// X3_TITENG
			'Quantidade de US',;			// X3_DESCRIC
			'Quantidade de US',;			// X3_DESCSPA
			'Quantidade de US',;			// X3_DESCENG
			'999',;			// X3_PICTURE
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
			'',;			// X3_TELA
			"Informe uma quantidade de US."})



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'B23_BANDUS',;			// X3_CAMPO
			'N',;			// X3_TIPO
			12,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'Banda US',;			// X3_TITULO
			'Banda US',;			// X3_TITSPA
			'Banda US',;			// X3_TITENG
			'Banda para US',;			// X3_DESCRIC
			'Banda para US',;			// X3_DESCSPA
			'Banda para US',;			// X3_DESCENG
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
			'',;			// X3_TELA
			"Informe um valor de banda para US."})


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'15',;			// X3_ORDEM
			'B23_CDTBFM',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tabela Filme',;			// X3_TITULO
			'Tabela Filme',;			// X3_TITSPA
			'Tabela Filme',;			// X3_TITENG
			'Codigo da Tabela de Filme',;			// X3_DESCRIC
			'Codigo da Tabela de Filme',;			// X3_DESCSPA
			'Codigo da Tabela de Filme',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("B27",M->B23_CODINT+M->B23_CDTBFM+"2",2)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BROPLS',;			// X3_F3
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
			'',;			// X3_TELA
			"Informe o código da Tabela de Valorização ",;
			"referente aos valores de Filme."})



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'B23_QTDFM',;			// X3_CAMPO
			'N',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Quant Filme',;			// X3_TITULO
			'Quant Filme',;			// X3_TITSPA
			'Quant Filme',;			// X3_TITENG
			'Quantidade de Filme',;			// X3_DESCRIC
			'Quantidade de Filme',;			// X3_DESCSPA
			'Quantidade de Filme',;			// X3_DESCENG
			'999',;			// X3_PICTURE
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
			'',;			// X3_TELA
			"Informe uma quantidade de Filme."})


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'17',;			// X3_ORDEM
			'B23_BANDFM',;			// X3_CAMPO
			'N',;			// X3_TIPO
			12,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'Banda Filme',;			// X3_TITULO
			'Banda Filme',;			// X3_TITSPA
			'Banda Filme',;			// X3_TITENG
			'Banda para Filme',;			// X3_DESCRIC
			'Banda para Filme',;			// X3_DESCSPA
			'Banda para Filme',;			// X3_DESCENG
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
			'',;			// X3_TELA
			"Informe um valor de banda para o Filme"})



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'18',;			// X3_ORDEM
			'B23_CDTBUC',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tabela UCO',;			// X3_TITULO
			'Tabela UCO',;			// X3_TITSPA
			'Tabela UCO',;			// X3_TITENG
			'Codigo da Tabela de UCO',;			// X3_DESCRIC
			'Codigo da Tabela de UCO',;			// X3_DESCSPA
			'Codigo da Tabela de UCO',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. ExistCpo("B27",M->B23_CODINT+M->B23_CDTBUC+"3",2)',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BRPPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€À',;			// X3_RESERV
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
			'',;			// X3_TELA
			"Informe o código da Tabela de Valorização ",;
			"referente aos valores de UCO."})



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'19',;			// X3_ORDEM
			'B23_QTDUC',;			// X3_CAMPO
			'N',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Quant UCO',;			// X3_TITULO
			'Quant UCO',;			// X3_TITSPA
			'Quant UCO',;			// X3_TITENG
			'Quantidade UCO',;			// X3_DESCRIC
			'Quantidade UCO',;			// X3_DESCSPA
			'Quantidade UCO',;			// X3_DESCENG
			'999',;			// X3_PICTURE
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
			'',;			// X3_TELA
			"Informe a quantidade de UCO"})



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'20',;			// X3_ORDEM
			'B23_BANDUC',;			// X3_CAMPO
			'N',;			// X3_TIPO
			12,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'Banda UCO',;			// X3_TITULO
			'Banda UCO',;			// X3_TITSPA
			'Banda UCO',;			// X3_TITENG
			'Banca UCO',;			// X3_DESCRIC
			'Banca UCO',;			// X3_DESCSPA
			'Banca UCO',;			// X3_DESCENG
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
			'',;			// X3_TELA
			"Informe um valor de banda para UCO."})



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



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'23',;			// X3_ORDEM
			'B23_REGATE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Reg Atendto',;			// X3_TITULO
			'Reg Atendto',;			// X3_TITSPA
			'Reg Atendto',;			// X3_TITENG
			'Regime de Atendimento',;			// X3_DESCRIC
			'Regime de Atendimento',;			// X3_DESCSPA
			'Regime de Atendimento',;			// X3_DESCENG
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
			'1=Internacao;2=Ambulatorial;3=Ambos',;			// X3_CBOX
			'1=Internacao;2=Ambulatorial;3=Ambos',;			// X3_CBOXSPA
			'1=Internacao;2=Ambulatorial;3=Ambos',;			// X3_CBOXENG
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
			"Informe o Regime de Atendimento."})


aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'24',;			// X3_ORDEM
			'B23_FINATE',;			// X3_CAMPO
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
			'BGY->(ExistCpo("BGY",M->B23_CODINT+M->B23_FINATE,1))',;			// X3_VALID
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



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'25',;			// X3_ORDEM
			'B23_DESCRI',;			// X3_CAMPO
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
			''})			//X3_AGRUP
			

aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'26',;			// X3_ORDEM
			'B23_CDNV01',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Cd Niv 01',;			// X3_TITULO
			'Cd Niv 01',;			// X3_TITSPA
			'Cd Niv 01',;			// X3_TITENG
			'Cd Nível 01',;			// X3_DESCRIC
			'Cd Nível 01',;			// X3_DESCSPA
			'Cd Nível 01',;			// X3_DESCENG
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
			''})			//X3_AGRUP



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'27',;			// X3_ORDEM
			'B23_CDNV02',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Cd Niv 02',;			// X3_TITULO
			'Cd Niv 02',;			// X3_TITSPA
			'Cd Niv 02',;			// X3_TITENG
			'Cd Nível 02',;			// X3_DESCRIC
			'Cd Nível 02',;			// X3_DESCSPA
			'Cd Nível 02',;			// X3_DESCENG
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
			''})			//X3_AGRUP



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'28',;			// X3_ORDEM
			'B23_CDNV03',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Cd Niv 03',;			// X3_TITULO
			'Cd Niv 03',;			// X3_TITSPA
			'Cd Niv 03',;			// X3_TITENG
			'Cd Nível 03',;			// X3_DESCRIC
			'Cd Nível 03',;			// X3_DESCSPA
			'Cd Nível 03',;			// X3_DESCENG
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
			''})			//X3_AGRUP



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'29',;			// X3_ORDEM
			'B23_CDNV04',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Cd Niv 04',;			// X3_TITULO
			'Cd Niv 04',;			// X3_TITSPA
			'Cd Niv 04',;			// X3_TITENG
			'Cd Nível 04',;			// X3_DESCRIC
			'Cd Nível 04',;			// X3_DESCSPA
			'Cd Nível 04',;			// X3_DESCENG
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
			''})			//X3_AGRUP



aAdd(aSX3,{	'B23',; 		//X3_ARQUIVO 
			'30',;			// X3_ORDEM
			'B23_NIVEL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Nível',;			// X3_TITULO
			'Nível',;			// X3_TITSPA
			'Nível',;			// X3_TITENG
			'Nível',;			// X3_DESCRIC
			'Nível',;			// X3_DESCSPA
			'Nível',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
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
			''})			//X3_AGRUP



aAdd(aSX3,{	'B27',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B27_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Filial',;			// X3_TITULO
			'Filial',;			// X3_TITSPA
			'Filial',;			// X3_TITENG
			'Filial do Sistema',;			// X3_DESCRIC
			'Filial do Sistema',;			// X3_DESCSPA
			'Filial do Sistema',;			// X3_DESCENG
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
			"Filial do sistema"})

aAdd(aSX3,{	'B27',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B27_CODINT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Operadora',;			// X3_TITULO
			'Operadora',;			// X3_TITSPA
			'Operadora',;			// X3_TITENG
			'Operadora',;			// X3_DESCRIC
			'Operadora',;			// X3_DESCSPA
			'Operadora',;			// X3_DESCENG
			'@R !.!!!',;			// X3_PICTURE
			'PlsZero() .And. ExistCpo("BA0",M->B27_CODINT,1)',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'PLSINTPAD(RETCODUSR())',;			// X3_RELACAO
			'B89PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			"Informe o Código da Operadora."})


aAdd(aSX3,{	'B27',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B27_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tabela',;			// X3_TITULO
			'Tabela',;			// X3_TITSPA
			'Tabela',;			// X3_TITENG
			'Código da Tabela',;			// X3_DESCRIC
			'Código da Tabela',;			// X3_DESCSPA
			'Código da Tabela',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'ExistChav("B27",M->B27_CODINT+M->B27_CODTAB)',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'B27->( GetSx8Num("B27","B27_CODTAB") )',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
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
			"Informe o Código da Tabela"})



aAdd(aSX3,{	'B27',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B27_DESCRI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			30,;			// X3_TAMANHO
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
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			"Informe uma Descrição da Tabela"})



aAdd(aSX3,{	'B27',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B27_TIPO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tipo',;			// X3_TITULO
			'Tipo',;			// X3_TITSPA
			'Tipo',;			// X3_TITENG
			'Tipo de Tabela',;			// X3_DESCRIC
			'Tipo de Tabela',;			// X3_DESCSPA
			'Tipo de Tabela',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'Vazio() .or. Pertence("123")',;			// X3_VALID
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
			'1=US;2=Filme;3=UCO',;			// X3_CBOX
			'1=US;2=Filme;3=UCO',;			// X3_CBOXSPA
			'1=US;2=Filme;3=UCO',;			// X3_CBOXENG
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
			"Informe o Tipo da Tabela"})



aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B28_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Filial',;			// X3_TITULO
			'Filial',;			// X3_TITSPA
			'Filial',;			// X3_TITENG
			'Filial do Sistema',;			// X3_DESCRIC
			'Filial do Sistema',;			// X3_DESCSPA
			'Filial do Sistema',;			// X3_DESCENG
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
			"Filial do sistema"})



aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B28_CODINT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Operadora',;			// X3_TITULO
			'Operadora',;			// X3_TITSPA
			'Operadora',;			// X3_TITENG
			'Operadora',;			// X3_DESCRIC
			'Operadora',;			// X3_DESCSPA
			'Operadora',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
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
			"Código da Operadora"})



aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B28_CODTAB',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Tabela',;			// X3_TITULO
			'Tabela',;			// X3_TITSPA
			'Tabela',;			// X3_TITENG
			'Código da Tabela',;			// X3_DESCRIC
			'Código da Tabela',;			// X3_DESCSPA
			'Código da Tabela',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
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
			"Código da Tabela"})



aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B28_SEQUEN',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Sequência',;			// X3_TITULO
			'Secuencia',;			// X3_TITSPA
			'Sequence',;			// X3_TITENG
			'Sequência',;			// X3_DESCRIC
			'Secuencia',;			// X3_DESCSPA
			'Sequence',;			// X3_DESCENG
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
			"Código Sequencial"})



aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B28_VALOR',;			// X3_CAMPO
			'N',;			// X3_TIPO
			12,;			// X3_TAMANHO
			2,;			// X3_DECIMAL
			'Valor',;			// X3_TITULO
			'Valor',;			// X3_TITSPA
			'Valor',;			// X3_TITENG
			'Valor',;			// X3_DESCRIC
			'Valor',;			// X3_DESCSPA
			'Valor',;			// X3_DESCENG
			'@E 9,999,999,999.99',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			"Informe o Valor de Referencia"})



aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B28_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigência Ini',;			// X3_TITULO
			'Vigência Ini',;			// X3_TITSPA
			'Vigência Ini',;			// X3_TITENG
			'Vigencia Inicial',;			// X3_DESCRIC
			'Vigencia Inicial',;			// X3_DESCSPA
			'Vigencia Inicial',;			// X3_DESCENG
			'@D',;			// X3_PICTURE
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



aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B28_VIGFIM',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vigência Fim',;			// X3_TITULO
			'Vigência Fim',;			// X3_TITSPA
			'Vigência Fim',;			// X3_TITENG
			'Vigência Final',;			// X3_DESCRIC
			'Vigência Final',;			// X3_DESCSPA
			'Vigência Final',;			// X3_DESCENG
			'@D',;			// X3_PICTURE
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



aAdd(aSX3,{	'B28',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B28_OBSERV',;			// X3_CAMPO
			'M',;			// X3_TIPO
			100,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Observacoes',;			// X3_TITULO
			'Observacoes',;			// X3_TITSPA
			'Observacoes',;			// X3_TITENG
			'Observacoes',;			// X3_DESCRIC
			'Observacoes',;			// X3_DESCSPA
			'Crit. Level Description',;			// X3_DESCENG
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
			"Informe as observações da Tabela."})
          
aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B24_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Filial',;			// X3_TITULO
			'Filial',;			// X3_TITSPA
			'Filial',;			// X3_TITENG
			'Filial do Sistema',;			// X3_DESCRIC
			'Filial do Sistema',;			// X3_DESCSPA
			'Filial do Sistema',;			// X3_DESCENG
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
			"Filial do sistema"})



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B24_CODIGO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Código',;			// X3_TITULO
			'Código',;			// X3_TITSPA
			'Código',;			// X3_TITENG
			'Código RDA',;			// X3_DESCRIC
			'Código RDA',;			// X3_DESCSPA
			'Código RDA',;			// X3_DESCENG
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
			"Código da RDA"})



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B24_TABPRE',;			// X3_CAMPO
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
			'PLSVLDB24()',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'',;			// X3_RELACAO
			'B90PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			"Código da Tabela de Preço"})



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B24_DESTAB',;			// X3_CAMPO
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
			'B22->(Posicione("B22",1,xFilial("B22")+B24->(B24_CODINT+B24_TABPRE),"B22_DESCRI"))',;			// X3_RELACAO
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
			"Descrição da Tabela de Preço"})



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B24_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig.Inicial',;			// X3_TITULO
			'Vig.Inicial',;			// X3_TITSPA
			'Vig.Inicial',;			// X3_TITENG
			'Vigencia Inicial',;			// X3_DESCRIC
			'Vigencia Inicial',;			// X3_DESCSPA
			'Vigencia Inicial',;			// X3_DESCENG
			'@D',;			// X3_PICTURE
			'PlsVldB24()',;			// X3_VALID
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
			"Informe a data inicial da Vigência."})



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B24_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Vig.Final',;			// X3_TITULO
			'Vig.Final',;			// X3_TITSPA
			'Vig.Final',;			// X3_TITENG
			'Vigência Final',;			// X3_DESCRIC
			'Vigência Final',;			// X3_DESCSPA
			'Vigência Final',;			// X3_DESCENG
			'@D',;			// X3_PICTURE
			'PlsVldB24()',;			// X3_VALID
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
			"Informe a data final da Vigência."})



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B24_OBSERV',;			// X3_CAMPO
			'M',;			// X3_TIPO
			100,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Observacoes',;			// X3_TITULO
			'Observacoes',;			// X3_TITSPA
			'Observacoes',;			// X3_TITENG
			'Observacoes',;			// X3_DESCRIC
			'Observacoes',;			// X3_DESCSPA
			'Crit. Level Description',;			// X3_DESCENG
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
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			"Informe as observações da Tabela."})



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B24_CODINT',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Operadora',;			// X3_TITULO
			'Operadora',;			// X3_TITSPA
			'Operadora',;			// X3_TITENG
			'Operadora',;			// X3_DESCRIC
			'Operadora',;			// X3_DESCSPA
			'Operadora',;			// X3_DESCENG
			'@R !.!!!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cCodInt',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			"Código da Operadora."})



aAdd(aSX3,{	'B24',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B24_CODLOC',;			// X3_CAMPO
			'C',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			'Código Local',;			// X3_TITULO
			'Código Local',;			// X3_TITSPA
			'Código Local',;			// X3_TITENG
			'Cod.Local de Atendimento',;			// X3_DESCRIC
			'Cod.Local de Atendimento',;			// X3_DESCSPA
			'Cod.Local de Atendimento',;			// X3_DESCENG
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cCodLoc',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€',;			// X3_RESERV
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
			"Código do Local de Atendimento."})
			
// Elimina a estrutura antiga das tabelas B22, B23 e B24.
SX3->( dbSetorder(01) )
If SX3->( dbSeek(xFilial("B22")) )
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
If SX3->( dbSeek(xFilial("B23")) )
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
If SX3->( dbSeek(xFilial("B24")) )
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX3                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua( Len(aSX3) )
SX3->( DbSetOrder(2) )
dBSelectArea("SX3")
cCampos := ""
For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		
		lFound := SX3->( dbSeek(aSX3[i,3]) )
		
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
		If !(Alltrim(aSX3[i,3]) $ "BGH_CODSEQ,BPI_CODSEQ,BFS_CODSEQ,BPI_SEQFIL,BF5_SEQFIL")
			cCampos += aSX3[i,3]+CHR(13)+CHR(10)
		Endif
		
		For j:=1 To Len(aSX3[i])
		
			// Nao troca a ordem do campo caso o campo ja exista. Para evitar de refazer a ordem se rodar o comp. mais de uma vez.
			If j == 2 .and. lFound
				loop
			Endif
			
			If j <= SX3->( fCount() )
				If aSX3[i,j] != NIL
					FieldPut(j ,aSX3[i,j])
				EndIf
			Else
				// Grava Help
				If j >= 44
					cHelp1 := Iif(Len(aSX3[i])>=44,aSX3[i,44],"")
					cHelp2 := Iif(Len(aSX3[i])>=45,aSX3[i,45],"")
					cHelp3 := Iif(Len(aSX3[i])>=46,aSX3[i,46],"")
					cHelp4 := Iif(Len(aSX3[i])>=47,aSX3[i,47],"")
					cHelp5 := Iif(Len(aSX3[i])>=48,aSX3[i,48],"")
					cHelp6 := Iif(Len(aSX3[i])>=49,aSX3[i,49],"")
					cCampo := aSX3[i,3]
				
					PutHelp("P"+aSX3[i,3], 	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
											{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
											{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)
				Endif
			Endif
		Next j
		
		dbCommit()
		MsUnLock()
		IncProc(STR0044)  //"Atualizando Dicionário de Dados..."
	EndIf
next i

If lSX3
	cTexto := STR0045+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)  //"Foram alteradas as estruturas das seguintes tabelas : "
	cTexto += STR0046+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10)  //"Sendo criados/alterados os seguintes campos: "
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
			'Operadora + Tabela',;			// DESCRICAO
			'Operadora + Tabela',;			// DESCSPA
			'Operadora + Tabela',;			// DESCENG
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B22' ,;	// INDICE
			'2',;			// ORDEM
			'B22_FILIAL + B22_DESCRI',;			// CHAVE
			'Descrição',;			// DESCRICAO
			'Descrição',;			// DESCSPA
			'Descrição',;			// DESCENG
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B23' ,;	// INDICE
			'1',;			// ORDEM
			'B23_FILIAL + B23_CODINT + B23_CODTAB + B23_CDPAD1 + B23_CDPRO1 + B23_CDPAD2 + B23_CDPRO2',;			// CHAVE
			'Operadora + Tabela + Cod. Padrão + Cod Tab Padr + Nível',;			// DESCRICAO
			'Operadora + Tabela + Cod. Padrão + Cod Tab Padr + Nível',;			// DESCSPA
			'Operadora + Tabela + Cod. Padrão + Cod Tab Padr + Nível',;			// DESCENG
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B23' ,;	// INDICE
			'2',;			// ORDEM
			'B23_FILIAL + B23_CODINT + B23_CODTAB + B23_CDPAD1 + B23_CDPRO1',;			// CHAVE
			'Operadora + Tabela + Cod. Padrão + Cod Tab Padr',;			// DESCRICAO
			'Operadora + Tabela + Cod. Padrão + Cod Tab Padr',;			// DESCSPA
			'Operadora + Tabela + Cod. Padrão + Cod Tab Padr',;			// DESCENG
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B23' ,;	// INDICE
			'3',;			// ORDEM
			'B23_FILIAL + B23_CODINT + B23_CODTAB + B23_CDPAD2 + B23_CDPRO2',;			// CHAVE
			'Operadora + Tabela + Cod. Padrão + Cod Tab Padr',;			// DESCRICAO
			'Operadora + Tabela + Cod. Padrão + Cod Tab Padr',;			// DESCSPA
			'Operadora + Tabela + Cod. Padrão + Cod Tab Padr',;			// DESCENG
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B23' ,;	// INDICE
			'4',;			// ORDEM
			'B23_FILIAL + B23_CODINT + B23_CODTAB',;			// CHAVE
			'Operadora + Tabela + Cod. Padrão + Cod Tab Padr',;			// DESCRICAO
			'Operadora + Tabela + Cod. Padrão + Cod Tab Padr',;			// DESCSPA
			'Operadora + Tabela + Cod. Padrão + Cod Tab Padr',;			// DESCENG
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B27' ,;	// INDICE
			'1',;			// ORDEM
			'B27_FILIAL + B27_CODINT + B27_CODTAB',;			// CHAVE
			'Operadora + Cod Tabela',;			// DESCRICAO
			'Operadora + Cod Tabela',;			// DESCSPA
			'Operadora + Cod Tabela',;			// DESCENG
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B27' ,;	// INDICE
			'2',;			// ORDEM
			'B27_FILIAL + B27_CODINT + B27_CODTAB + B27_TIPO',;			// CHAVE
			'Operadora + Cod Tabela + Tipo',;			// DESCRICAO
			'Operadora + Cod Tabela + Tipo',;			// DESCSPA
			'Operadora + Cod Tabela + Tipo',;			// DESCENG
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B28' ,;	// INDICE
			'1',;			// ORDEM
			'B28_FILIAL + B28_CODINT + B28_CODTAB + B28_SEQUEN',;			// CHAVE
			'Operadora + Cod Tabela + Sequencia',;			// DESCRICAO
			'Operadora + Cod Tabela',;			// DESCSPA
			'Operadora + Cod Tabela',;			// DESCENG
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ
                                      

aAdd(aSIX,{	'B24' ,;	// INDICE
			'1',;			// ORDEM
			'B24_FILIAL + B24_CODIGO + B24_CODINT + B24_CODLOC + B24_TABPRE',;			// CHAVE
			'Código + Operadora + Código Local + Cod.Tab. Preço',;			// DESCRICAO
			'Código + Operadora + Código Local + Cod.Tab. Preço',;			// DESCSPA
			'Código + Operadora + Código Local + Cod.Tab. Preço',;			// DESCENG
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ
 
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

cTexto += STR0047+CHR(13)+CHR(10)  //"Indices atualizados  : "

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
				cTexto += +CHR(13)+CHR(10)+("Alias - "+cAlias)+CHR(13)+CHR(10)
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
		IncProc(STR0048) //"Atualizando dicionário de indices..."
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
			'" "',;			// X7_REGRA
			'B23_CDTBUS',;			// X7_CDOMIN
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
			'B23_QTDUS',;			// X7_CDOMIN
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
			'B23_BANDUS',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'!Empty(M->B23_CODTDE)',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'B23_CODTDE' ,;		// X7_CAMPO
			'004',;			// X7_SEQUENC
			'" "',;			// X7_REGRA
			'B23_CDTBFM',;			// X7_CDOMIN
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
			'B23_QTDFM',;			// X7_CDOMIN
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
			'B23_BANDFM',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'!Empty(M->B23_CODTDE)',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'B23_CODTDE' ,;		// X7_CAMPO
			'007',;			// X7_SEQUENC
			'" "',;			// X7_REGRA
			'B23_CDTBUC',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'!Empty(M->B23_CODTDE)',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'B23_CODTDE' ,;		// X7_CAMPO
			'008',;			// X7_SEQUENC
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
			'009',;			// X7_SEQUENC
			'0',;			// X7_REGRA
			'B23_BANDUC',;			// X7_CDOMIN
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
			'xFilial("BGY")+M->B23_CODINT+B23_FINATE',;			// X7_CHAVE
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
		IncProc(STR0049) //"Atualizando Gatilhos..."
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
			'Tabela Padrão',;			// XB_DESCRI
			'Tabela Padrão',;			// XB_DESCSPA
			'Tabela Padrão',;			// XB_DESCENG
			'BR8',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRHPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Descr. Procedimento',;			// XB_DESCRI
			'Descr. Procedimento',;			// XB_DESCSPA
			'Descr. Procedimento',;			// XB_DESCENG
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
			'Tabela Padrão',;			// XB_DESCRI
			'Tabela Padrão',;			// XB_DESCSPA
			'Tabela Padrão',;			// XB_DESCENG
			'BR8',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRMPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Descr. Procedimento',;			// XB_DESCRI
			'Descr. Procedimento',;			// XB_DESCSPA
			'Descr. Procedimento',;			// XB_DESCENG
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
			'Tabela de Valores',;			// XB_DESCRI
			'Tabela de Valores',;			// XB_DESCSPA
			'Tabela de Valores',;			// XB_DESCENG
			'B27',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRNPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Codigo',;			// XB_DESCRI
			'Codigo',;			// XB_DESCSPA
			'Codigo',;			// XB_DESCENG
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRNPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Codigo Tabela',;			// XB_DESCRI
			'Codigo Tabela',;			// XB_DESCSPA
			'Codigo Tabela',;			// XB_DESCENG
			'B27_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRNPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			'Descricao',;			// XB_DESCRI
			'Descricao',;			// XB_DESCSPA
			'Descricao',;			// XB_DESCENG
			'B27_DESCRI',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRNPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'03',;			// XB_COLUNA
			'Tipo',;			// XB_DESCRI
			'Descricao',;			// XB_DESCSPA
			'Descricao',;			// XB_DESCENG
			'B27_TIPO',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRNPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Codigo Parcela',;			// XB_DESCRI
			'Codigo de la Cuota',;			// XB_DESCSPA
			'Installment code',;			// XB_DESCENG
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
			'Tabela de Valores',;			// XB_DESCRI
			'Tabela de Valores',;			// XB_DESCSPA
			'Tabela de Valores',;			// XB_DESCENG
			'B27',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BROPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Codigo',;			// XB_DESCRI
			'Codigo',;			// XB_DESCSPA
			'Codigo',;			// XB_DESCENG
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BROPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Codigo Tabela',;			// XB_DESCRI
			'Codigo Tabela',;			// XB_DESCSPA
			'Codigo Tabela',;			// XB_DESCENG
			'B27_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BROPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			'Descricao',;			// XB_DESCRI
			'Descricao',;			// XB_DESCSPA
			'Descricao',;			// XB_DESCENG
			'B27_DESCRI',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BROPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'03',;			// XB_COLUNA
			'Tipo',;			// XB_DESCRI
			'Descricao',;			// XB_DESCSPA
			'Descricao',;			// XB_DESCENG
			'B27_TIPO',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BROPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Codigo Parcela',;			// XB_DESCRI
			'Codigo de la Cuota',;			// XB_DESCSPA
			'Installment code',;			// XB_DESCENG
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
			'Tabela de Valores',;			// XB_DESCRI
			'Tabela de Valores',;			// XB_DESCSPA
			'Tabela de Valores',;			// XB_DESCENG
			'B27',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRPPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Codigo',;			// XB_DESCRI
			'Codigo',;			// XB_DESCSPA
			'Codigo',;			// XB_DESCENG
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRPPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Codigo Tabela',;			// XB_DESCRI
			'Codigo Tabela',;			// XB_DESCSPA
			'Codigo Tabela',;			// XB_DESCENG
			'B27_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRPPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			'Descricao',;			// XB_DESCRI
			'Descricao',;			// XB_DESCSPA
			'Descricao',;			// XB_DESCENG
			'B27_DESCRI',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRPPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'03',;			// XB_COLUNA
			'Tipo',;			// XB_DESCRI
			'Descricao',;			// XB_DESCSPA
			'Descricao',;			// XB_DESCENG
			'B27_TIPO',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRPPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Codigo Parcela',;			// XB_DESCRI
			'Codigo de la Cuota',;			// XB_DESCSPA
			'Installment code',;			// XB_DESCENG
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
			'Tabelas/Honorarios',;			// XB_DESCRI
			'Tabla Honorarios',;			// XB_DESCSPA
			'Tables/Fees',;			// XB_DESCENG
			'BF8',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRQPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Codigo da Tabela',;			// XB_DESCRI
			'Codigo de la Tabla',;			// XB_DESCSPA
			'Table code',;			// XB_DESCENG
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRQPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Codigo da Tabela',;			// XB_DESCRI
			'Codigo de la Tabla',;			// XB_DESCSPA
			'Table code',;			// XB_DESCENG
			'BF8->BF8_CODIGO',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"BRQPLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			'Descricao da Tabela',;			// XB_DESCRI
			'Descripcion Tabla',;			// XB_DESCSPA
			'Table description',;			// XB_DESCENG
			'BF8_DESCM',;			// XB_CONTEM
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
			'BF8->BF8_CODINT==M->B23_CODINT',;			// XB_CONTEM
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
			'Tabela de Preço',;			// XB_DESCRI
			'Tabela de Preço',;			// XB_DESCSPA
			'Tabela de Preço',;			// XB_DESCENG
			'B22',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			'Descrição',;			// XB_DESCRI
			'Descrição',;			// XB_DESCSPA
			'Descrição',;			// XB_DESCENG
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'02',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Código',;			// XB_DESCRI
			'Código',;			// XB_DESCSPA
			'Código',;			// XB_DESCENG
			'',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Código',;			// XB_DESCRI
			'Código',;			// XB_DESCSPA
			'Código',;			// XB_DESCENG
			'B22_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'01',;			// XB_SEQ
			'02',;			// XB_COLUNA
			'Descrição',;			// XB_DESCRI
			'Descrição',;			// XB_DESCSPA
			'Descrição',;			// XB_DESCENG
			'B22_DESCRI',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'02',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'Código',;			// XB_DESCRI
			'Código',;			// XB_DESCSPA
			'Código',;			// XB_DESCENG
			'B22_CODTAB',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'02',;			// XB_SEQ
			'02',;			// XB_COLUNA
			'Descrição',;			// XB_DESCRI
			'Descrição',;			// XB_DESCSPA
			'Descrição',;			// XB_DESCENG
			'B22_DESCRI',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'02',;			// XB_SEQ
			'03',;			// XB_COLUNA
			'Vig. Inicial',;			// XB_DESCRI
			'Vig. Inicial',;			// XB_DESCSPA
			'Vig. Inicial',;			// XB_DESCENG
			'B22_DATINI',;			// XB_CONTEM
			''})			//XB_WCONTEM



aAdd(aSXB,{	"B90PLS",; 		//XB_ALIAS 			
			'4',;			// XB_TIPO
			'03',;			// XB_SEQ
			'04',;			// XB_COLUNA
			'Vig. Final',;			// XB_DESCRI
			'Vig. Final',;			// XB_DESCSPA
			'Vig. Final',;			// XB_DESCENG
			'B22_DATFIM',;			// XB_CONTEM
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
	IncProc(STR0050) //"Atualizando dicionário de consultas..."
Next i

cTexto := STR0051+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10) //"Foram alteradas/criadas as seguintes consultas: "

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

aAdd(aSX2,{	'B22',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B22990',;			// X2_ARQUIVO
			'Tabelas de Preços',;			// X2_NOME
			'Tabelas de Preços',;			// X2_NOMESPA
			'Tabelas de Preços',;			// X2_NOMEENG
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



aAdd(aSX2,{	'B23',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B23990',;			// X2_ARQUIVO
			'Itens da Tabela de Preços',;			// X2_NOME
			'Itens da Tabela de Preços',;			// X2_NOMESPA
			'Itens da Tabela de Preços',;			// X2_NOMEENG
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'B23_FILIAL + B23_CODINT + B23_CODTAB + B23_CDPAD1 + B23_CDPRO1 + B23_CDPAD2 + B23_CDPRO2',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			'',;			// X2_DISPLAY
			'',;			// X2_SYSOBJ
			''})			//X2_USROBJ



aAdd(aSX2,{	'B27',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B27990',;			// X2_ARQUIVO
			'Tabela de Valorizacao',;			// X2_NOME
			'Tabela de Valorizacao',;			// X2_NOMESPA
			'Tabela de Valorizacao',;			// X2_NOMEENG
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'B27_FILIAL + B27_CODINT + B27_CODTAB',;			// X2_UNICO
			'S',;			// X2_PYME
			28,;			// X2_MODULO
			'',;			// X2_DISPLAY
			'',;			// X2_SYSOBJ
			''})			//X2_USROBJ



aAdd(aSX2,{	'B28',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B28990',;			// X2_ARQUIVO
			'Itens Tabela de Valorizacao',;			// X2_NOME
			'Itens Tabela de Valorizacao',;			// X2_NOMESPA
			'Itens Tabela de Valorizacao',;			// X2_NOMEENG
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
			'B24990',;			// X2_ARQUIVO
			'RDA x Local x Tabela de Preços',;			// X2_NOME
			'RDA x Local x Tabela de Preços',;			// X2_NOMESPA
			'RDA x Local x Tabela de Preços',;			// X2_NOMEENG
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
		IncProc(STR0044+aSX2[i,1]+")") //"Atualizando Dicionário de Dados..."
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := STR0052+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //"As seguintes tabelas foram criadas/alteradas no SX2 : "
EndIf

Return cTexto
