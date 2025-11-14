#INCLUDE "UPDPLS10.CH"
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
±±³Fun‡ao    ³ UPDGH089()³ Autor ³ Microsiga             ³ Data ³ 11.05.10 ³±±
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

User Function UPDPLS10()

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
Private cCompat   := "UPDPLS07"
Private cFnc      := "00000020363/2010"
Private cRef      := STR0002 //"Procedimentos Incompativeis da RDA"
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0003) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0004) //"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,STR0005 + cFnc) //"   FNC: "
aadd(aSays,STR0006 + cRef)  // // // //"   Referência: "
aadd(aSays," ")
aadd(aSays, STR0007)   // // // //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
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
Local cMask     	:= STR0014 //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""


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
		cTexto += STR0016 + aRecnoSM0[nI][2]+CHR(13)+CHR(10) //"Empresa: "
		
		ProcRegua(8)
		
		Begin Transaction
		
			IncProc(STR0017) //"Atualizando dicionário de tabelas..."
		                   
			// Atualiza SX3
			cTexto += PLSAtuSX2()
		
			IncProc(STR0018) //"Atualizando dicionário de campos..."
			// Atualiza SX3
			cTexto += PlsAtuSX3()
	
			IncProc(STR0019) //"Atualizando dicionário de índices..."
			// Atualiza SIX
    		cTexto += PlsAtuSIX()
        
	        IncProc(STR0020)           //"Atualizando dicionário de consultas padrões..."
			// Atualiza SXB
		    cTexto += PLSAtuSXB()		
	
			IncProc(STR0021)                        //"Atualizando dicionário de gatilhos..."
	    	// Atualiza SX7
		    cTexto += PLSAtuSX7()
		    
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0022 +"["+aArqUpd[nx]+"]") //"Atualização concluída."
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0023,STR0024 + aArqUpd[nx] + STR0025 ,{STR0026},2) //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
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
		
		cTexto 				:= STR0028 + CHR(13) + CHR(10) + cTexto //"Log da atualizacao "
		
		If !lSel
			cTexto+= STR0029 //"Não foram selecionadas nenhuma empresa para Atualização"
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
	Aviso( STR0001, STR0007, { "Ok" }, 2 ) //"Compatibilizador de Dicionários x Banco de dados"###"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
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
Local cTitulo  := STR0030 //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0031,STR0032,.F.)} //"Atualizando estruturas. Aguarde... ["###"Atenção!"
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
		Aviso( cTitulo, STR0033, {"Ok"} ) //"Não existe bancos a consultar"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ",STR0034,STR0035,STR0036,STR0037,STR0038,STR0039,STR0035,"Recno" ; //"Grupo Emp"###"Descrição"###"Código"###"Empresa"###"Unidade"###"Filial"###"Descrição"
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
	
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0040 SIZE 60,007 PIXEL OF oDlg ;  //"Marca/Desmarca"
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
Local cTexto         := STR0041 + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10) //"SX3 - Dicionário de Campos"
Local cAlias         := ""

aAdd(aSX3,{	'B25',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B25_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0042,;			// X3_TITULO // //'Filial'
			STR0042,;			// X3_TITSPA //'Filial'
			STR0042,;			// X3_TITENG //'Filial'
			STR0042,;			// X3_DESCRIC //'Filial'
			STR0042,;			// X3_DESCSPA //'Filial'
			STR0042,;			// X3_DESCENG //'Filial'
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
			''})			//X3_TELA



aAdd(aSX3,{	'B25',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B25_CODIGO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0043,;			// X3_TITULO //'Cod. RDA.'
			STR0043,;			// X3_TITSPA //'Cod. RDA.'
			STR0043,;			// X3_TITENG //'Cod. RDA.'
			STR0044,;			// X3_DESCRIC //'Codigo da RDA'
			STR0044,;			// X3_DESCSPA //'Codigo da RDA'
			STR0044,;			// X3_DESCENG //'Codigo da RDA'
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
			'A',;			// X3_VISUAL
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
			''})			//X3_TELA



aAdd(aSX3,{	'B25',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B25_CODPAD',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0045,;			// X3_TITULO // //'Tp.Pad.Saude'
			STR0045,;			// X3_TITSPA //'Tp.Pad.Saude'
			STR0045,;			// X3_TITENG //'Tp.Pad.Saude'
			STR0046,;			// X3_DESCRIC // //'Cod. Tipo Tabela'
			STR0046,;			// X3_DESCSPA //'Cod. Tipo Tabela'
			STR0046,;			// X3_DESCENG //'Cod. Tipo Tabela'
			'@!',;			// X3_PICTURE
			'Vazio() .Or. ExistCpo("BR4",M->B25_CODPAD,1) .and. PlsVldB25()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B41PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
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
			'',;			//X3_TELA
			STR0047,; //"Indica o código do tipo de tabela a qual "
			STR0048,; //"as informações aqui cadastradas se "
			STR0049}) //"referem."



aAdd(aSX3,{	'B25',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B25_DESPAD',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0050,;			// X3_TITULO // //'Desc.Tipo'
			STR0050,;			// X3_TITSPA //'Desc.Tipo'
			STR0050,;			// X3_TITENG //'Desc.Tipo'
			STR0051,;			// X3_DESCRIC // //'Des. Tipo Tabela'
			STR0051,;			// X3_DESCSPA //'Des. Tipo Tabela'
			STR0051,;			// X3_DESCENG //'Des. Tipo Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",Posicione("BR4",1,xFilial("BR4")+B25->B25_CODPAD,"BR4_DESCRI"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'úÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',;			// X3_WHEN
			'Posicione("BR4",1,xFilial("BR4")+B25->B25_CODPAD,"BR4_DESCRI")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA



aAdd(aSX3,{	'B25',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B25_CODPSA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0052,;			// X3_TITULO // //'Cod.Tab.Pad.'
			STR0052,;			// X3_TITSPA //'Cod.Tab.Pad.'
			STR0052,;			// X3_TITENG //'Cod.Tab.Pad.'
			STR0053,;			// X3_DESCRIC // //'Cod. Tabela Padrao'
			STR0053,;			// X3_DESCSPA //'Cod. Tabela Padrao'
			STR0053,;			// X3_DESCENG //'Cod. Tabela Padrao'
			'@!',;			// X3_PICTURE
			'ExistCpo("BR8",M->B25_CODPAD+M->B25_CODPSA,1) .and. PlsVldB25()',;			// X3_VALID
			'€€€€€€€€€€€€€€°',;			// X3_USADO
			'',;			// X3_RELACAO
			'BRIPLS',;			// X3_F3
			1,;			// X3_NIVEL
			'ƒ€',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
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
			'',;			//X3_TELA
			STR0054,; // //"Indica o código do procedimento, para o "
			STR0055,; // //"qual, serão cadastrados procedimentos "
			STR0056}) // //"incompatives."


aAdd(aSX3,{	'B25',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B25_DESCRI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			230,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0057,;			// X3_TITULO //'Desc.Tb.Pd'
			STR0057,;			// X3_TITSPA //'Desc.Tb.Pd'
			STR0057,;			// X3_TITENG //'Desc.Tb.Pd'
			STR0058,;			// X3_DESCRIC //'Descricao Tabela Padrao'
			STR0058,;			// X3_DESCSPA //'Descricao Tabela Padrao'
			STR0058,;			// X3_DESCENG //'Descricao Tabela Padrao'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(inclui,"",Posicione("BR8",1,xFilial("BR8")+B25->(B25_CODPAD+B25_CODPSA),"BR8_DESCRI"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'‘€',;			// X3_RESERV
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
			'Posicione("BR8",1,xFilial("BR8")+B25->(B25_CODPAD+B25_CODPSA),"BR8_DESCRI")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'S',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA


aAdd(aSX3,{	'B25',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B25_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0059,;			// X3_TITULO // //'Vig.Inicial'
			STR0059,;			// X3_TITSPA //'Vig.Inicial'
			STR0059,;			// X3_TITENG //'Vig.Inicial'
			STR0060,;			// X3_DESCRIC // //'Vigencia Inicial'
			STR0060,;			// X3_DESCSPA //'Vigencia Inicial'
			STR0060,;			// X3_DESCENG //'Vigencia Inicial'
			'@D',;			// X3_PICTURE
			'PlsVldB25()',;			// X3_VALID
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
			'',;			// X3_IDXSRV
			'',;			// X3_ORTOGRA
			'',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0061,; //"Indica a data para que as informações "
			STR0062,; //"aqui cadastradas entrem em vigor. "
			STR0063,; //"No momento da utilização destes "
			STR0064,; //"dados o sistema checa: Data Atual >= "
			STR0065}) //"Data De  Se SIM a operação é realizada."

aAdd(aSX3,{	'B25',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B25_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0066,;			// X3_TITULO // //'Vig.Final'
			STR0066,;			// X3_TITSPA //'Vig.Final'
			STR0066,;			// X3_TITENG //'Vig.Final'
			STR0067,;			// X3_DESCRIC // //'Vigencia Final'
			STR0067,;			// X3_DESCSPA //'Vigencia Final'
			STR0067,;			// X3_DESCENG //'Vigencia Final'
			'@D',;			// X3_PICTURE
			'PlsVldB25()',;			// X3_VALID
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
			'',;			// X3_IDXSRV
			'',;			// X3_ORTOGRA
			'',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0061,; //"Indica a data para que as informações "
			STR0068,; //"aqui cadastradas não mais vigorem.  No"
			STR0069,; //"momento da utilização destes dados o "
			STR0070,;  //"sistema checa: Data Atual >= Data Até "
			STR0071}) //"Se SIM a operação é abortada."

aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B26_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0042,;			// X3_TITULO // //'Filial'
			STR0042,;			// X3_TITSPA //'Filial'
			STR0042,;			// X3_TITENG //'Filial'
			STR0042,;			// X3_DESCRIC //'Filial'
			STR0042,;			// X3_DESCSPA //'Filial'
			STR0042,;			// X3_DESCENG //'Filial'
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
			''})			//X3_TELA


aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B26_CODPAD',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0045,;			// X3_TITULO //'Tp.Pad.Saude'
			STR0045,;			// X3_TITSPA //'Tp.Pad.Saude'
			STR0045,;			// X3_TITENG //'Tp.Pad.Saude'
			STR0045,;			// X3_DESCRI //'Tp.Pad.Saude'
			STR0045,;			// X3_DESCSPA //'Tp.Pad.Saude'
			STR0045,;			// X3_DESCENG //'Tp.Pad.Saude'
			'@!',;			// X3_PICTURE
			'ExistCpo("BR4")',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'GETMV("MV_PLSTBPD")',;			// X3_RELACAO
			'B41PLS',;			// X3_F3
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
			'',;			//X3_TELA
			STR0047,; //"Indica o código do tipo de tabela a qual "
			STR0048,; //"as informações aqui cadastradas se "
			STR0049}) //"referem."


aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B26_CODPSA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0052,;			// X3_TITULO // //'Cod.Tab.Pad.'
			STR0052,;			// X3_TITSPA //'Cod.Tab.Pad.'
			STR0052,;			// X3_TITENG //'Cod.Tab.Pad.'
			STR0094,;			// X3_DESCRIC // //'Tabela Padrao'
			STR0094,;			// X3_DESCSPA //'Tabela Padrao'
			STR0094,;			// X3_DESCENG //'Tabela Padrao'
			'@!',;			// X3_PICTURE
			'PlsSeek("BR8",1,M->B26_CODPAD+M->B26_CODPSA,"B26_DESPSA","BR8_DESCRI") .And. PlsVldB26()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'BRLPLS',;			// X3_F3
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
			'',;			//X3_TELA
			STR0095}) //"Indica o código do procedimento incompativel."


aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B26_DESPSA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0096,;			// X3_TITULO //'Descricao'
			STR0096,;			// X3_TITSPA //'Descricao'
			STR0096,;			// X3_TITENG //'Descricao'
			STR0096,;			// X3_DESCRIC //'Descricao'
			STR0096,;			// X3_DESCSPA //'Descricao'
			STR0096,;			// X3_DESCENG //'Descricao'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Posicione("BR8",1,xFilial("BR8")+B26->(B26_CODPAD+B26_CODPSA),"BR8_DESCRI")',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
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
			''})			//X3_TELA

aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B26_VIGINI',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0059,;			// X3_TITULO // //'Vig.Inicial'
			STR0059,;			// X3_TITSPA //'Vig.Inicial'
			STR0059,;			// X3_TITENG //'Vig.Inicial'
			STR0060,;			// X3_DESCRIC // //'Vigencia Inicial'
			STR0060,;			// X3_DESCSPA //'Vigencia Inicial'
			STR0060,;			// X3_DESCENG //'Vigencia Inicial'
			'@D',;			// X3_PICTURE
			'PlsVldB26()',;			// X3_VALID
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
			'',;			// X3_IDXSRV
			'',;			// X3_ORTOGRA
			'',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0061,; //"Indica a data para que as informações "
			STR0062,; //"aqui cadastradas entrem em vigor. "
			STR0063,; //"No momento da utilização destes "
			STR0064,; //"dados o sistema checa: Data Atual >= "
			STR0065}) //"Data De  Se SIM a operação é realizada."

aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B26_VIGFIN',;			// X3_CAMPO
			'D',;			// X3_TIPO
			8,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0066,;			// X3_TITULO // //'Vig.Final'
			STR0066,;			// X3_TITSPA //'Vig.Final'
			STR0066,;			// X3_TITENG //'Vig.Final'
			STR0067,;			// X3_DESCRIC // //'Vigencia Final'
			STR0067,;			// X3_DESCSPA //'Vigencia Final'
			STR0067,;			// X3_DESCENG //'Vigencia Final'
			'@D',;			// X3_PICTURE
			'PlsVldB26()',;			// X3_VALID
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
			'',;			// X3_IDXSRV
			'',;			// X3_ORTOGRA
			'',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0061,; //"Indica a data para que as informações "
			STR0068,; //"aqui cadastradas não mais vigorem.  No"
			STR0069,; //"momento da utilização destes dados o "
			STR0070,;  //"sistema checa: Data Atual >= Data Até "
			STR0071}) //"Se SIM a operação é abortada."
			

aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B26_TPACAO',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0072,;			// X3_TITULO // //'Tipo Acao'
			STR0072,;			// X3_TITSPA //'Tipo Acao'
			STR0072,;			// X3_TITENG //'Tipo Acao'
			STR0073,;			// X3_DESCRIC // //'Tipo de Acao'
			STR0073,;			// X3_DESCSPA //'Tipo de Acao'
			STR0073,;			// X3_DESCENG //'Tipo de Acao'
			'@!',;			// X3_PICTURE
			'Pertence("12")',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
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
			STR0074,;			// X3_CBOX // //'1=Criticar;2=Reduzir UCO;3=Auditar'
			STR0074,;			// X3_CBOXSPA //'1=Criticar;2=Reduzir UCO;3=Auditar'
			STR0074,;			// X3_CBOXENG //'1=Criticar;2=Reduzir UCO;3=Auditar'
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
			'',;			//X3_TELA
			STR0075,; //"Indica qual o Tipo de Ação o sistema irá "
			STR0076,; //"tomar ao indentificar um procedimento "
			STR0077,; //"incompativel: 1-Criticar, glosa o proce-"
			STR0078,; //"dimento;2-Reduzir UCO, aplica a redução "
			STR0079,; //"do valor da uco;3-Auditar, envia o proce-"
			STR0080}) //"dimento para auditoria."


aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B26_QUANTI',;			// X3_CAMPO
			'N',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0081,;			// X3_TITULO // //'Quantidade'
			STR0081,;			// X3_TITSPA //'Quantidade'
			STR0081,;			// X3_TITENG //'Quantidade'
			STR0082,;			// X3_DESCRIC // //'Quantidade de tempo'
			STR0082,;			// X3_DESCSPA //'Quantidade de tempo'
			STR0082,;			// X3_DESCENG //'Quantidade de tempo'
			'999',;			// X3_PICTURE
			'Positivo()',;			// X3_VALID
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
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'!Empty(M->B26_TPACAO)',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0083,; //"Informe o período de intervalo em que "
			STR0084,; //"este procedimento será considerado "
			STR0085}) //"incompativél."


aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B26_UNIDAD',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0086,;			// X3_TITULO // //'Unidade'
			STR0086,;			// X3_TITSPA //'Unidade'
			STR0086,;			// X3_TITENG //'Unidade'
			STR0086,;			// X3_DESCRIC //'Unidade' //'Unidade'
			STR0086,;			// X3_DESCSPA //'Unidade'
			STR0086,;			// X3_DESCENG //'Unidade'
			'@!',;			// X3_PICTURE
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
			'plsgetcamp()',;			// X3_VLDUSER
			STR0087,;			// X3_CBOX // //'1=Dias;2=Meses;3=Anos'
			STR0087,;			// X3_CBOXSPA //'1=Dias;2=Meses;3=Anos'
			STR0087,;			// X3_CBOXENG //'1=Dias;2=Meses;3=Anos'
			'',;			// X3_PICTVAR
			'!Empty(M->B26_TPACAO)',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'3',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			//X3_TELA
			STR0088,; // //'Informe a Unidade de Medida que repre-'
			STR0089,; // //'sentará o numeral informado no campo '
			STR0090}) //"Quantidade"

aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'B26_NIVEL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0097,;			// X3_TITULO //'Nivel'
			STR0097,;			// X3_TITSPA //'Nivel'
			STR0097,;			// X3_TITENG //'Nivel'
			STR0097,;			// X3_DESCRIC //'Nivel'
			STR0097,;			// X3_DESCSPA //'Nivel'
			STR0097,;			// X3_DESCENG //'Nivel'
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
			''})			//X3_TELA



aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'B26_CDNV01',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0098,;			// X3_TITULO // //'Cd Niv 01'
			STR0098,;			// X3_TITSPA //'Cd Niv 01'
			STR0098,;			// X3_TITENG //'Cd Niv 01'
			STR0099,;			// X3_DESCRIC // //'Cd Nivel 01'
			STR0099,;			// X3_DESCSPA //'Cd Nivel 01'
			STR0099,;			// X3_DESCENG //'Cd Nivel 01'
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
			''})			//X3_TELA



aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'B26_CDNV02',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0100,;			// X3_TITULO // //'Cd Niv 02'
			STR0100,;			// X3_TITSPA //'Cd Niv 02'
			STR0100,;			// X3_TITENG //'Cd Niv 02'
			STR0101,;			// X3_DESCRIC // //'Cd Nivel 02'
			STR0101,;			// X3_DESCSPA //'Cd Nivel 02'
			STR0101,;			// X3_DESCENG //'Cd Nivel 02'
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
			''})			//X3_TELA



aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'B26_CDNV03',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0102,;			// X3_TITULO // //'Cd Niv 03'
			STR0102,;			// X3_TITSPA //'Cd Niv 03'
			STR0102,;			// X3_TITENG //'Cd Niv 03'
			STR0103,;			// X3_DESCRIC // //'Cd Nivel 03'
			STR0103,;			// X3_DESCSPA //'Cd Nivel 03'
			STR0103,;			// X3_DESCENG //'Cd Nivel 03'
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
			''})			//X3_TELA



aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'14',;			// X3_ORDEM
			'B26_CDNV04',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0104,;			// X3_TITULO // //'Cd Niv 04'
			STR0104,;			// X3_TITSPA //'Cd Niv 04'
			STR0104,;			// X3_TITENG //'Cd Niv 04'
			STR0105,;			// X3_DESCRIC // //'Cd Nivel 04'
			STR0105,;			// X3_DESCSPA //'Cd Nivel 04'
			STR0105,;			// X3_DESCENG //'Cd Nivel 04'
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
			''})			//X3_TELA


aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 	//???
			'15',;			// X3_ORDEM
			'B26_CODRDA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0043,;			// X3_TITULO // //'Cod. RDA.'
			STR0043,;			// X3_TITSPA //'Cod. RDA.'
			STR0043,;			// X3_TITENG //'Cod. RDA.'
			STR0044,;			// X3_DESCRIC // //'Codigo da RDA'
			STR0044,;			// X3_DESCSPA //'Codigo da RDA'
			STR0044,;			// X3_DESCENG //'Codigo da RDA'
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
			'A',;			// X3_VISUAL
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
			''})			//X3_TELA



aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'B26_AUXPAD',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0106,;			// X3_TITULO // //'Cab Tp Padr'
			STR0106,;			// X3_TITSPA //'Cab Tp Padr'
			STR0106,;			// X3_TITENG //'Cab Tp Padr'
			STR0107,;			// X3_DESCRIC // //'Tipo Tab do Cabecalho'
			STR0107,;			// X3_DESCSPA //'Tipo Tab do Cabecalho'
			STR0107,;			// X3_DESCENG //'Tipo Tab do Cabecalho'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cCodPad',;			// X3_RELACAO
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
			'.F.',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA

aAdd(aSX3,{	'B26',; 		//X3_ARQUIVO 
			'17',;			// X3_ORDEM
			'B26_AUXPSA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0108,;			// X3_TITULO // //'Cab Cd Proc'
			STR0108,;			// X3_TITSPA //'Cab Cd Proc'
			STR0108,;			// X3_TITENG //'Cab Cd Proc'
			STR0109,;			// X3_DESCRIC // //'Cod Procedimento do Cabec'
			STR0109,;			// X3_DESCSPA //'Cod Procedimento do Cabec'
			STR0109,;			// X3_DESCENG //'Cod Procedimento do Cabec'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cCodPsa',;			// X3_RELACAO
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
			'.F.',;			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			''})			//X3_TELA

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
				cCampo := aSX3[i,3]
				
				PutHelp("P"+aSX3[i,3],	{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
				{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},;
				{cHelp1,cHelp2,cHelp3,cHelp4,cHelp5,cHelp6},.T.)
			Endif
		Next j
		
		dbCommit()
		MsUnLock()
		IncProc(STR0110) //"Atualizando Dicionário de Dados..."
	EndIf
next i

If lSX3
	cTexto := STR0111+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //"Foram alteradas as estruturas das seguintes tabelas : "
	cTexto += STR0112+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10) //"Sendo criados/alterados os seguintes campos: "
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

aAdd(aSIX,{	'B25' ,;	// INDICE
			'1',;			// ORDEM
			'B25_FILIAL + B25_CODIGO + B25_CODPAD + B25_CODPSA',;			// CHAVE
			STR0113,;			// DESCRICAO // //'Codigo + Tabela + Cod Procedimento'
			STR0113,;			// DESCSPA //'Codigo + Tabela + Cod Procedimento'
			STR0113,;			// DESCENG //'Codigo + Tabela + Cod Procedimento'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B26' ,;	// INDICE
			'1',;			// ORDEM
			'B26_FILIAL + B26_CODRDA + B26_AUXPAD + B26_AUXPSA + B26_CODPAD + B26_CODPSA',;			// CHAVE
			STR0114,;			// DESCRICAO //'Tipo+Tab.Pad + Tp.Pad.Saude + Cod.Tab.Pad.'
			STR0114,;			// DESCSPA //'Tipo+Tab.Pad + Tp.Pad.Saude + Cod.Tab.Pad.'
			STR0114,;			// DESCENG //'Tipo+Tab.Pad + Tp.Pad.Saude + Cod.Tab.Pad.'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B26' ,;	// INDICE
			'2',;			// ORDEM
			'B26_FILIAL + B26_CODRDA + B26_AUXPAD + B26_AUXPSA + B26_CODPAD + B26_CDNV01 + B26_NIVEL',;			// CHAVE
			STR0115,;			// DESCRICAO //'Tipo+Tab.Pad + Tp.Pad.Saude + Cd Niv 01 + Nivel'
			STR0115,;			// DESCSPA //'Tipo+Tab.Pad + Tp.Pad.Saude + Cd Niv 01 + Nivel'
			STR0115,;			// DESCENG //'Tipo+Tab.Pad + Tp.Pad.Saude + Cd Niv 01 + Nivel'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B26' ,;	// INDICE
			'3',;			// ORDEM
			'B26_FILIAL + B26_CODRDA + B26_AUXPAD + B26_AUXPSA + B26_CODPAD + B26_CDNV02 + B26_NIVEL',;			// CHAVE
			STR0116,;			// DESCRICAO //'Tipo+Tab.Pad + Tp.Pad.Saude + Cd Niv 02 + Nivel'
			STR0116,;			// DESCSPA //'Tipo+Tab.Pad + Tp.Pad.Saude + Cd Niv 02 + Nivel'
			STR0116,;			// DESCENG //'Tipo+Tab.Pad + Tp.Pad.Saude + Cd Niv 02 + Nivel'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B26' ,;	// INDICE
			'4',;			// ORDEM
			'B26_FILIAL + B26_CODRDA + B26_AUXPAD + B26_AUXPSA + B26_CODPAD + B26_CDNV03 + B26_NIVEL',;			// CHAVE
			STR0117,;			// DESCRICAO //'Tipo+Tab.Pad + Tp.Pad.Saude + Cd Niv 03 + Nivel'
			STR0117,;			// DESCSPA //'Tipo+Tab.Pad + Tp.Pad.Saude + Cd Niv 03 + Nivel'
			STR0117,;			// DESCENG //'Tipo+Tab.Pad + Tp.Pad.Saude + Cd Niv 03 + Nivel'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B26' ,;	// INDICE
			'5',;			// ORDEM
			'B26_FILIAL + B26_CODRDA + B26_AUXPAD + B26_AUXPSA + B26_CODPAD + B26_CDNV04 + B26_NIVEL',;			// CHAVE
			STR0118,;			// DESCRICAO //'Tipo+Tab.Pad + Tp.Pad.Saude + Cd Niv 04 + Nivel'
			STR0118,;			// DESCSPA //'Tipo+Tab.Pad + Tp.Pad.Saude + Cd Niv 04 + Nivel'
			STR0118,;			// DESCENG //'Tipo+Tab.Pad + Tp.Pad.Saude + Cd Niv 04 + Nivel'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ
				
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

cTexto += STR0119+CHR(13)+CHR(10) //	 //"Indices atualizados  : "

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
				cTexto += +CHR(13)+CHR(10)+(STR0128+cAlias)+CHR(13)+CHR(10) // //"Alias - "
			EndIf
			
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			
			cTexto  += (STR0129 + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10)) // // // //"Índice "
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		Else
			MsUnLock()
		Endif
		IncProc(STR0120) //"Atualizando dicionário de indices..."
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

aAdd(aSX7,{	'B25_CODPAD' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BR4->BR4_DESCRI',;			// X7_REGRA
			'B25_DESPAD',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BR4',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BR4")+M->B25_CODPAD',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI


aAdd(aSX7,{	'B25_CODPSA' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BR8->BR8_DESCRI',;			// X7_REGRA
			'B25_DESCRI',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BR8',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BR8")+M->B25_CODPAD+M->B25_CODPSA',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI

aAdd(aSX7,{	'B25_TPACAO' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'0',;			// X7_REGRA
			'B25_UCO',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'M->B25_TPACAO<>"2"',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'B25_TPACAO' ,;		// X7_CAMPO
			'002',;			// X7_SEQUENC
			'0',;			// X7_REGRA
			'B25_QUANTI',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'Empty(M->B25_TPACAO)',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'B25_TPACAO' ,;		// X7_CAMPO
			'003',;			// X7_SEQUENC
			'""',;			// X7_REGRA
			'B25_UNIDAD',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'Empty(M->B25_TPACAO)',;			// X7_CONDIC
			'S'})			//X7_PROPRI


aAdd(aSX7,{	'B26_CODPSA' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BR8->BR8_NIVEL',;			// X7_REGRA
			'B26_NIVEL',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BR8',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BR8")+M->B26_CODPAD+M->B26_CODPSA',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI
                                        
aAdd(aSX7,{	'B26_CODPSA' ,;		// X7_CAMPO
			'002',;			// X7_SEQUENC
			'BR8->BR8_DESCRI',;			// X7_REGRA
			'B26_DESPSA',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})			//X7_PROPRI
			
aAdd(aSX7,{	'B26_TPACAO' ,;		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'0',;			// X7_REGRA
			'B26_UCO',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'M->B26_TPACAO<>"2"',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'B26_TPACAO' ,;		// X7_CAMPO
			'002',;			// X7_SEQUENC
			'0',;			// X7_REGRA
			'B26_QUANTI',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'Empty(M->B26_TPACAO)',;			// X7_CONDIC
			'S'})			//X7_PROPRI



aAdd(aSX7,{	'B26_TPACAO' ,;		// X7_CAMPO
			'003',;			// X7_SEQUENC
			'""',;			// X7_REGRA
			'B26_UNIDAD',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'Empty(M->B26_TPACAO)',;			// X7_CONDIC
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
		IncProc(STR0121) //"Atualizando Gatilhos..."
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
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

SXB->(DbSetOrder(1))
If SXB->( MsSeek("BRIPLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BRIPLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf

aAdd(aSXB,{	"BRIPLS",; 		//XB_ALIAS 			
			'1',;			// XB_TIPO
			'01',;			// XB_SEQ
			'RE',;			// XB_COLUNA
			STR0094,;			// XB_DESCRI // //'Tabela Padrao'
			STR0094,;			// XB_DESCSPA //'Tabela Padrao'
			STR0094,;			// XB_DESCENG //'Tabela Padrao'
			'BR8',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"BRIPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0122,;			// XB_DESCRI // //'Descr. Procedimento'
			STR0122,;			// XB_DESCSPA //'Descr. Procedimento'
			STR0122,;			// XB_DESCENG //'Descr. Procedimento'
			'PLSPESPROC(M->B25_CODPAD,.T.)',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"BRIPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BR8_CODPSA',;			// XB_CONTEM
			''})			//XB_WCONTEM

SXB->(DbSetOrder(1))
If SXB->( MsSeek("BRLPLS") )
	While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BRLPLS"
		SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
		SXB->( MsUnlock() )
		SXB->(DbSkip())
	EndDo
EndIf

aAdd(aSXB,{	"BRLPLS",; 		//XB_ALIAS 			
			'1',;			// XB_TIPO
			'01',;			// XB_SEQ
			'RE',;			// XB_COLUNA
			STR0094,;			// XB_DESCRI // //'Tabela Padrao'
			STR0094,;			// XB_DESCSPA //'Tabela Padrao'
			STR0094,;			// XB_DESCENG //'Tabela Padrao'
			'BR8',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"BRLPLS",; 		//XB_ALIAS 			
			'2',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			STR0122,;			// XB_DESCRI // //'Descr. Procedimento'
			STR0122,;			// XB_DESCSPA //'Descr. Procedimento'
			STR0122,;			// XB_DESCENG //'Descr. Procedimento'
			'PLSPESPROC(M->B26_CODPAD,.T.)',;			// XB_CONTEM
			''})			//XB_WCONTEM

aAdd(aSXB,{	"BRLPLS",; 		//XB_ALIAS 			
			'5',;			// XB_TIPO
			'01',;			// XB_SEQ
			'01',;			// XB_COLUNA
			'',;			// XB_DESCRI
			'',;			// XB_DESCSPA
			'',;			// XB_DESCENG
			'BR8_CODPSA',;			// XB_CONTEM
			''})			//XB_WCONTEM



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
	IncProc(STR0123) //"Atualizando dicionário de consultas..."
Next i

cTexto := STR0124+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10) //"Foram alteradas/criadas as seguintes consultas: "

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
LOCAL cPath
LOCAL aSX2           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSX2	         := .F.
LOCAL cTexto         := ''
LOCAL cAlias         := ''

aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA",;
			"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}

DbSelectarea("SX2")                                                                                    
SX2->( DbSetOrder(1) )     
SX2->( MsSeek("BAU") )
cPath := SX2->X2_PATH

aAdd(aSX2,{	'B25',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B25'+Substr(RetSqlName("BA1"),4),;	// X2_ARQUIVO
			STR0125,;			// X2_NOME  	//'Proc. Incompativeis X RDA'
			STR0125,;			// X2_NOMESPA 	//'Proc. Incompativeis X RDA'
			STR0125,;			// X2_NOMEENG 	//'Proc. Incompativeis X RDA'
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			''})			//X2_DISPLAY

aAdd(aSX2,{	'B26',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B26'+Substr(RetSqlName("BA1"),4),;// X2_ARQUIVO
			STR0126,;			// X2_NOME // //'Itens Proc Incompat. X RDA'
			STR0126,;			// X2_NOMESPA //'Itens Proc Incompat. X RDA'
			STR0126,;			// X2_NOMEENG //'Itens Proc Incompat. X RDA'
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'',;			// X2_UNICO
			'N',;			// X2_PYME
			33,;			// X2_MODULO
			''})			//X2_DISPLAY
     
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
		IncProc(STR0110+aSX2[i,1]+")") //"Atualizando Dicionário de Dados..."
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := STR0127+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //  //"As seguintes tabelas foram criadas/alteradas no SX2 : "
EndIf

Return cTexto
