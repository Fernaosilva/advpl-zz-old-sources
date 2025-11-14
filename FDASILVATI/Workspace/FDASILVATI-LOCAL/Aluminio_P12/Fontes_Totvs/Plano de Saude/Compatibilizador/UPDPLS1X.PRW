#INCLUDE "UPDPLS1X.ch"
//#INCLUDE "UPDPLS1X.ch"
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

User Function UPDPLS1X()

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
Private cCompat   := "UPDPLS1X"
Private cFnc      := "00000024621/2011"
Private cRef      := STR0002 //"Incompatibilidade com Periodicidade em nivel de Faces."
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0003)  //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0004)  //"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,STR0005 + cFnc)  //"   FNC: "
aadd(aSays,STR0006 + cRef)  //"   Referência: Melhorias Odonto."
aadd(aSays," ")
aadd(aSays, STR0007)  //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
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
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0012,STR0013,.F.)  //"Processando"###"Aguarde , processando preparação dos arquivos"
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
IncProc(STR0015)  //"Verificando integridade dos dicionários...."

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
		cTexto += STR0016 + aRecnoSM0[nI][2]+CHR(13)+CHR(10)  //"Empresa: "

		DBSELECTAREA("B46")		
		
		ProcRegua(8)
		
		Begin Transaction
		
			IncProc(STR0017)  //"Atualizando dicionário de tabelas..."
		                   
			// Atualiza SX2
			cTexto += PLSAtuSX2()
		
			IncProc(STR0018)   //"Atualizando dicionário de campos..."
			// Atualiza SX3
			cTexto += PlsAtuSX3()
	
			IncProc(STR0019)  //"Atualizando dicionário de índices..."
			// Atualiza SIX
    		cTexto += PlsAtuSIX()
        
	        IncProc(STR0020)   //"Atualizando dicionário de consultas padrões..."
	
			IncProc(STR0021)     //"Atualizando dicionário de gatilhos..."
		    
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0022 +"["+aArqUpd[nx]+"]")  //"Atualização concluída."
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0023,STR0024 + aArqUpd[nx] + STR0025 ,{STR0026},2)   //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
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
		
		cTexto 	:= STR0028 + CHR(13) + CHR(10) + cTexto  //"Log da atualizacao "
		
		If !lSel
			cTexto+= STR0029  //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0005+" ["+cFnc+"]"+ STR0030  From 3,0 to 340,417 PIXEL  //"   FNC: "###"   Referência: "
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
	Aviso( STR0001, STR0031, { "Ok" }, 2 ) //"Compatibilizador de Dicionários x Banco de dados"###"Atenção: Não foi possível abrir o arquivo de empresas!"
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
Local cTitulo  := STR0032  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) 
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0033,STR0034,.F.)}  //"Atualizando estruturas. Aguarde... ["###"Atenção!"
Local nI :=0
Local aRecSM0 :={}
LOCAL cSeq := ""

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
		Aviso( cTitulo, STR0035, {"Ok"} ) //"Não existe bancos a consultar"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ",STR0036,STR0037,STR0038,STR0039,STR0040,STR0041,STR0037,STR0042 ;  //"Grupo Emp"###"Descrição"###"Código"###"Empresa"###"Unidade"###"Filial"###"Descrição"###"Recno"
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
	
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0043 SIZE 60,007 PIXEL OF oDlg ;  //"Marca/Desmarca"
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
Local cTexto         := STR0044 + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10) //"SX3 - Dicionário de Campos"
Local cAlias         := ""


aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B87_FILIAL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			FWSizeFilial(),;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0045,;			// X3_TITULO //'Filial'
			STR0045,;			// X3_TITSPA //'Filial'
			STR0045,;			// X3_TITENG //'Filial'
			STR0045,;			// X3_DESCRIC //'Filial'
			STR0045,;			// X3_DESCSPA //'Filial'
			STR0045,;			// X3_DESCENG //'Filial'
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
			'2',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0046})  //'Filial do Sistema'



aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B87_CHVPAD',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0047,;			// X3_TITULO //'Tp.Tab.'
			STR0047,;			// X3_TITSPA //'Tp.Tab.'
			STR0047,;			// X3_TITENG //'Tp.Tab.'
			STR0048,;			// X3_DESCRIC //'Tipo de Tabela'
			STR0048,;			// X3_DESCSPA //'Tipo de Tabela'
			STR0048,;			// X3_DESCENG //'Tipo de Tabela'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cChvPad',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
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
			'2',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0049})  //'Tipo de tabela.'



aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B87_CHVREG',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0050,;			// X3_TITULO //'Dente/Reg.'
			STR0050,;			// X3_TITSPA //'Dente/Reg.'
			STR0050,;			// X3_TITENG //'Dente/Reg.'
			STR0051,;			// X3_DESCRIC //'Dente/Região'
			STR0051,;			// X3_DESCSPA //'Dente/Região'
			STR0051,;			// X3_DESCENG //'Dente/Região'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cChvReg',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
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
			'2',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0052})  //'Código do Dente / Região'

aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B87_FACE',;			// X3_CAMPO
			'C',;			// X3_TIPO
			5,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0053,;			// X3_TITULO //'Face'
			STR0053,;			// X3_TITSPA //'Face'
			STR0053,;			// X3_TITENG //'Face'
			STR0053,;			// X3_DESCRIC //'Face'
			STR0053,;			// X3_DESCSPA //'Face'
			STR0053,;			// X3_DESCENG //'Face'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cCodFace',;			// X3_RELACAO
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
			'2',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0054})  //'Código da Face Dentária'

			
aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B87_CHVPSA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0055,;			// X3_TITULO //'Cod.Tab.Pad.'
			STR0055,;			// X3_TITSPA //'Cod.Tab.Pad.'
			STR0055,;			// X3_TITENG //'Cod.Tab.Pad.'
			STR0056,;			// X3_DESCRIC //'Codigo Tabela Padrão'
			STR0056,;			// X3_DESCSPA //'Codigo Tabela Padrão'
			STR0056,;			// X3_DESCENG //'Codigo Tabela Padrão'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cChvPsa',;			// X3_RELACAO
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
			'2',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			//X3_AGRUP
			STR0057,; //'Código do procedimento na tabeala'
			STR0058})  //'padrão.'

aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B87_CODPAD',;			// X3_CAMPO
			'C',;			// X3_TIPO
			2,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0047,;			// X3_TITULO //'Tp.Tab.'
			STR0047,;			// X3_TITSPA //'Tp.Tab.'
			STR0047,;			// X3_TITENG //'Tp.Tab.'
			STR0048,;			// X3_DESCRIC //'Tipo de Tabela'
			STR0048,;			// X3_DESCSPA //'Tipo de Tabela'
			STR0048,;			// X3_DESCENG //'Tipo de Tabela'
			'@!',;			// X3_PICTURE
			'PLSvld940()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B41PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'…À',;			// X3_RESERV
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
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			STR0059}) //'Tipo de tabela de procedimento.'

aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B87_DESPAD',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0060,;			// X3_TITULO //'Desc.Tipo'
			STR0060,;			// X3_TITSPA //'Desc.Tipo'
			STR0060,;			// X3_TITENG //'Desc.Tipo'
			STR0061,;			// X3_DESCRIC //'Descrição Tipo de tab.'
			STR0061,;			// X3_DESCSPA //'Descrição Tipo de tab.'
			STR0061,;			// X3_DESCENG //'Descrição Tipo de tab.'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",Posicione("BR4",1,xFilial("BR4")+B87->B87_CODPAD,"BR4_DESCRI"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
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
			'Posicione("BR4",1,xFilial("BR4")+B87->B87_CODPAD,"BR4_DESCRI")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			STR0062})  //'Descrição Tipo de Tabela '

aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B87_CODPSA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			16,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0063,;			// X3_TITULO //'Cod. Proced.'
			STR0063,;			// X3_TITSPA //'Cod. Proced.'
			STR0063,;			// X3_TITENG //'Cod. Proced.'
			STR0064,;			// X3_DESCRIC //'Codigo do Procedimento'
			STR0064,;			// X3_DESCSPA //'Codigo do Procedimento'
			STR0064,;			// X3_DESCENG //'Codigo do Procedimento'
			'@!',;			// X3_PICTURE
			'PLSVLD940()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B07PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'…À',;			// X3_RESERV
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
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			STR0065,; //'Informe o código do procedimento '
			STR0066})  //'incompatível.'

aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B87_DESCRI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			40,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0067,;			// X3_TITULO //'Descrição'
			STR0067,;			// X3_TITSPA //'Descrição'
			STR0067,;			// X3_TITENG //'Descrição'
			STR0068,;			// X3_DESCRIC //'Descrição do Procedimento'
			STR0068,;			// X3_DESCSPA //'Descrição do Procedimento'
			STR0068,;			// X3_DESCENG //'Descrição do Procedimento'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui,"",Posicione("BR8",1,xFilial("BR8")+B87->(B87_CODPAD+B87_CODPSA),"BR8_DESCRI"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'€€',;			// X3_RESERV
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
			'Posicione("BR8",1,xFilial("BR8")+B87->(B87_CODPAD+B87_CODPSA),"BR8_DESCRI")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			STR0069,; //'Descrição do procedimento '
			STR0066})  //'incompatível.'

aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'B87_DENREG',;			// X3_CAMPO
			'C',;			// X3_TIPO
			4,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0050,;			// X3_TITULO //'Dente/Reg.'
			STR0050,;			// X3_TITSPA //'Dente/Reg.'
			STR0050,;			// X3_TITENG //'Dente/Reg.'
			STR0051,;			// X3_DESCRIC //'Dente/Região'
			STR0051,;			// X3_DESCSPA //'Dente/Região'
			STR0051,;			// X3_DESCENG //'Dente/Região'
			'@!',;			// X3_PICTURE
			'PLSVLD940()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'cChvReg',;			// X3_RELACAO
			'B05PLS',;			// X3_F3
			1,;			// X3_NIVEL
			'…À',;			// X3_RESERV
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
			'.F.',;			// X3_WHEN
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
			STR0070})  //'Código do Dente / Região.'

aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'B87_DESREG',;			// X3_CAMPO
			'C',;			// X3_TIPO
			50,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0067,;			// X3_TITULO //'Descrição'
			STR0067,;			// X3_TITSPA //'Descrição'
			STR0067,;			// X3_TITENG //'Descrição'
			STR0071,;			// X3_DESCRIC //'Descrição Dente/Região'
			STR0071,;			// X3_DESCSPA //'Descrição Dente/Região'
			STR0071,;			// X3_DESCENG //'Descrição Dente/Região'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'Iif(inclui,"",Posicione("B05",1,xFilial("B05")+B87->B87_CODPAD+B87->B87_CODPSA+B87->B87_DENREG,"B05_DESCRI"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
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
			'Pls940Brw("B87_DESREG")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'Descrição do Dente / Região'}) 
                       
aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'B87_FACINC',;	// X3_CAMPO
			'C',;			// X3_TIPO
			5,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			STR0072,;			// X3_TITULO //'Face Incomp.'
			STR0072,;			// X3_TITSPA //'Face Incomp.'
			STR0072,;			// X3_TITENG //'Face Incomp.'
			STR0073,;			// X3_DESCRIC //'Face Incompativel'
			STR0073,;			// X3_DESCSPA //'Face Incompativel'
			STR0073,;			// X3_DESCENG //'Face Incompativel'
			'@!',;			// X3_PICTURE
			'PLS940FAC()',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'B06PLS',;			// X3_F3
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
			'1',;			// X3_FOLDER
			'S',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			STR0074})  //'Informe o código da Face incompatível.'

aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'B87_DESFCI',;			// X3_CAMPO
			'C',;			// X3_TIPO
			50,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0075,;			// X3_TITULO //'Desc. Face'
			STR0075,;			// X3_TITSPA //'Desc. Face'
			STR0075,;			// X3_TITENG //'Desc. Face'
			STR0076,;			// X3_DESCRIC //'Descrição da Face'
			STR0076,;			// X3_DESCSPA //'Descrição da Face'
			STR0076,;			// X3_DESCENG //'Descrição da Face'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'If(Inclui," ",Posicione("B09",1,xFilial("B09")+B87->B87_FACINC,"B09_FACDES"))',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„€',;			// X3_RESERV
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
			'Posicione("B09",1,xFilial("B09")+B87->B87_FACINC,"B09_FACDES")',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			STR0077})  //'Descrição da Face Incompativel.'

aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'14',;			// X3_ORDEM
			'B87_QUANTI',;			// X3_CAMPO
			'N',;			// X3_TIPO
			3,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0078,;			// X3_TITULO //'Quantidade'
			STR0078,;			// X3_TITSPA //'Quantidade'
			STR0078,;			// X3_TITENG //'Quantidade'
			STR0079,;			// X3_DESCRIC //'Quantidade de Tempo'
			STR0079,;			// X3_DESCSPA //'Quantidade de Tempo'
			STR0079,;			// X3_DESCENG //'Quantidade de Tempo'
			'999',;			// X3_PICTURE
			'Positivo()',;			// X3_VALID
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
			'',;			// X3_CBOX     `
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
			STR0080,; //'Informe o período de intervalo em que '
			STR0081,; //'este procedimento será considerado '
			STR0066})  //'incompatível.'

aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'15',;			// X3_ORDEM
			'B87_UNIDAD',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0082,;			// X3_TITULO //'Unidade'
			STR0082,;			// X3_TITSPA //'Unidade'
			STR0082,;			// X3_TITENG //'Unidade'
			STR0083,;			// X3_DESCRIC //'Unidade de Tempo'
			STR0083,;			// X3_DESCSPA //'Unidade de Tempo'
			STR0083,;			// X3_DESCENG //'Unidade de Tempo'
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
			STR0084,;			// X3_CBOX //'1=Dias;2=Meses;3=Anos'
			STR0084,;			// X3_CBOXSPA //'1=Dias;2=Meses;3=Anos'
			STR0084,;			// X3_CBOXENG //'1=Dias;2=Meses;3=Anos'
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
			STR0085,; //'Informe a Unidade de Medida que '
			STR0086,; //'representará o numeral informado '
			STR0087})  //'no campo Quantidade.'

aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'B87_CONRDA',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0088,;			// X3_TITULO //'Consid. RDA?'
			STR0089,;			// X3_TITSPA //'Consid RDA?'
			STR0089,;			// X3_TITENG //'Consid RDA?'
			STR0090,;			// X3_DESCRIC //'Considera RDA ?'
			STR0090,;			// X3_DESCSPA //'Considera RDA ?'
			STR0090,;			// X3_DESCENG //'Considera RDA ?'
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
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			STR0091,;			// X3_CBOX //'0=Nao;1=Sim'
			STR0091,;			// X3_CBOXSPA //'0=Nao;1=Sim'
			STR0091,;			// X3_CBOXENG //'0=Nao;1=Sim'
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
			STR0092,; //'Indica se o sistema deverá considerar '
			STR0093,; //'a RDA na verificação de '
			STR0094}) //'incompatibilidade. '

aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'17',;			// X3_ORDEM
			'B87_NIVEL',;			// X3_CAMPO
			'C',;			// X3_TIPO
			1,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0095,;			// X3_TITULO //'Nivel'
			STR0095,;			// X3_TITSPA //'Nivel'
			STR0095,;			// X3_TITENG //'Nivel'
			STR0095,;			// X3_DESCRIC //'Nivel'
			STR0095,;			// X3_DESCSPA //'Nivel'
			STR0095,;			// X3_DESCENG //'Nivel'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'…À',;			// X3_RESERV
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
			'1',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			STR0096})  //'Nivel do Procedimento'

aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'18',;			// X3_ORDEM
			'B87_CDNV01',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0097,;			// X3_TITULO //'Cd.Niv.01'
			STR0097,;			// X3_TITSPA //'Cd.Niv.01'
			STR0097,;			// X3_TITENG //'Cd.Niv.01'
			STR0097,;			// X3_DESCRIC //'Cd.Niv.01'
			STR0097,;			// X3_DESCSPA //'Cd.Niv.01'
			STR0097,;			// X3_DESCENG //'Cd.Niv.01'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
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
			'2',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			STR0098})  //'Codigo do procedimento em nível 01.'

aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'19',;			// X3_ORDEM
			'B87_CDNV02',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0099,;			// X3_TITULO //'Cd.Niv.02'
			STR0099,;			// X3_TITSPA //'Cd.Niv.02'
			STR0099,;			// X3_TITENG //'Cd.Niv.02'
			STR0099,;			// X3_DESCRIC //'Cd.Niv.02'
			STR0099,;			// X3_DESCSPA //'Cd.Niv.02'
			STR0099,;			// X3_DESCENG //'Cd.Niv.02'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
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
			'2',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA
			STR0100})  //'Codigo do procedimento em nível 02.'

aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'20',;			// X3_ORDEM
			'B87_CDNV03',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0101,;			// X3_TITULO //'Cd.Niv.03'
			STR0101,;			// X3_TITSPA //'Cd.Niv.03'
			STR0101,;			// X3_TITENG //'Cd.Niv.03'
			STR0101,;			// X3_DESCRIC //'Cd.Niv.03'
			STR0101,;			// X3_DESCSPA //'Cd.Niv.03'
			STR0101,;			// X3_DESCENG //'Cd.Niv.03'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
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
			'2',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA
			STR0102})  //'Codigo do procedimento em nível 03.'
			
aAdd(aSX3,{	'B87',; 		//X3_ARQUIVO 
			'21',;			// X3_ORDEM
			'B87_CDNV04',;			// X3_CAMPO
			'C',;			// X3_TIPO
			6,;			// X3_TAMANHO
			0,;			// X3_DECIMAL
			STR0103,;			// X3_TITULO //'Cd.Niv.04'
			STR0103,;			// X3_TITSPA //'Cd.Niv.04'
			STR0103,;			// X3_TITENG //'Cd.Niv.04'
			STR0103,;			// X3_DESCRIC //'Cd.Niv.04'
			STR0103,;			// X3_DESCSPA //'Cd.Niv.04'
			STR0103,;			// X3_DESCENG //'Cd.Niv.04'
			'@!',;			// X3_PICTURE
			'',;			// X3_VALID
			'€€€€€€€€€€€€€€ ',;			// X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;			// X3_NIVEL
			'„À',;			// X3_RESERV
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
			'2',;			// X3_FOLDER
			'N',;			// X3_PYME
			'',;			// X3_CONDSQL
			'',;			// X3_CHKSQL
			'N',;			// X3_IDXSRV
			'N',;			// X3_ORTOGRA
			'N',;			// X3_IDXFLD
			'',;			// X3_TELA
			'',;			// X3_TELA
			STR0104})  //'Codigo do procedimento em nível 04.'
					
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza SX3                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua( Len(aSX3) )
dBSelectArea("SX3")
SX3->( DbSetOrder(2) )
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
		IncProc(STR0105) //"Atualizando Dicionário de Dados..."
	EndIf
next i

If lSX3
	cTexto := STR0106+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //"Foram alteradas as estruturas das seguintes tabelas : "
	cTexto += STR0107+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10) //"Sendo criados/alterados os seguintes campos: "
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

aAdd(aSIX,{	'B87' ,;	// INDICE
			'1',;			// ORDEM
			'B87_FILIAL+B87_CHVPAD+B87_CHVPSA+B87_CHVREG+B87_FACE  + B87_CODPAD+B87_CODPSA+B87_DENREG+B87_FACINC+B87_NIVEL',;			// CHAVE
			STR0108,;			// DESCRICAO //'Tp.Tab.+Cod.Tab.Pad.+Dente/Reg.+Face+Tp.Tab.+Cod. Proced.+Dente/Reg.+Face Incomp.+Nivel'
			STR0108,;			// DESCSPA //'Tp.Tab.+Cod.Tab.Pad.+Dente/Reg.+Face+Tp.Tab.+Cod. Proced.+Dente/Reg.+Face Incomp.+Nivel'
			STR0108,;			// DESCENG //'Tp.Tab.+Cod.Tab.Pad.+Dente/Reg.+Face+Tp.Tab.+Cod. Proced.+Dente/Reg.+Face Incomp.+Nivel'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B87' ,;	// INDICE
			'2',;			// ORDEM
			'B87_FILIAL+B87_CHVPAD+B87_CHVPSA+B87_CHVREG+B87_FACE+B87_CODPAD+B87_CODPSA+B87_DENREG+B87_FACINC+B87_CDNV01+B87_NIVEL',;			// CHAVE
			STR0109,;			// DESCRICAO //'Tp.Tab.+Cod.Tab.Pad.+Dente/Reg.+Face+Tp.Tab.+Cod. Proced.+Dente/Reg.+Face Incomp.+Cd.Niv.01+Nivel'
			STR0109,;			// DESCSPA //'Tp.Tab.+Cod.Tab.Pad.+Dente/Reg.+Face+Tp.Tab.+Cod. Proced.+Dente/Reg.+Face Incomp.+Cd.Niv.01+Nivel'
			STR0109,;			// DESCENG //'Tp.Tab.+Cod.Tab.Pad.+Dente/Reg.+Face+Tp.Tab.+Cod. Proced.+Dente/Reg.+Face Incomp.+Cd.Niv.01+Nivel'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B87' ,;	// INDICE
			'3',;			// ORDEM
			'B87_FILIAL+B87_CHVPAD+B87_CHVPSA+B87_CHVREG+B87_FACE+B87_CODPAD+B87_CODPSA+B87_DENREG+B87_FACINC+B87_CDNV02+B87_NIVEL',;			// CHAVE
			STR0110,;			// DESCRICAO //'Tp.Tab.+Cod.Tab.Pad.+Dente/Reg.+Face+Tp.Tab.+Cod. Proced.+Dente/Reg.+Face Incomp.+Cd.Niv.02+Nivel'
			STR0110,;			// DESCSPA //'Tp.Tab.+Cod.Tab.Pad.+Dente/Reg.+Face+Tp.Tab.+Cod. Proced.+Dente/Reg.+Face Incomp.+Cd.Niv.02+Nivel'
			STR0110,;			// DESCENG //'Tp.Tab.+Cod.Tab.Pad.+Dente/Reg.+Face+Tp.Tab.+Cod. Proced.+Dente/Reg.+Face Incomp.+Cd.Niv.02+Nivel'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B87' ,;	// INDICE
			'4',;			// ORDEM
			'B87_FILIAL+B87_CHVPAD+B87_CHVPSA+B87_CHVREG+B87_FACE+B87_CODPAD+B87_CODPSA+B87_DENREG+B87_FACINC+B87_CDNV03+B87_NIVEL',;			// CHAVE
			STR0111,;			// DESCRICAO //'Tp.Tab.+Cod.Tab.Pad.+Dente/Reg.+Face+Tp.Tab.+Cod. Proced.+Dente/Reg.+Face Incomp.+Cd.Niv.03+Nivel'
			STR0111,;			// DESCSPA //'Tp.Tab.+Cod.Tab.Pad.+Dente/Reg.+Face+Tp.Tab.+Cod. Proced.+Dente/Reg.+Face Incomp.+Cd.Niv.03+Nivel'
			STR0111,;			// DESCENG //'Tp.Tab.+Cod.Tab.Pad.+Dente/Reg.+Face+Tp.Tab.+Cod. Proced.+Dente/Reg.+Face Incomp.+Cd.Niv.03+Nivel'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ



aAdd(aSIX,{	'B87' ,;	// INDICE
			'5',;			// ORDEM
			'B87_FILIAL+B87_CHVPAD+B87_CHVPSA+B87_CHVREG+B87_FACE+B87_CODPAD+B87_CODPSA+B87_DENREG+B87_FACINC+B87_CDNV04+B87_NIVEL',;			// CHAVE
			STR0112,;			// DESCRICAO //'Tp.Tab.+Cod.Tab.Pad.+Dente/Reg.+Face+Tp.Tab.+Cod. Proced.+Dente/Reg.+Face Incomp.+Cd.Niv.04+Nivel'
			STR0112,;			// DESCSPA //'Tp.Tab.+Cod.Tab.Pad.+Dente/Reg.+Face+Tp.Tab.+Cod. Proced.+Dente/Reg.+Face Incomp.+Cd.Niv.04+Nivel'
			STR0112,;			// DESCENG //'Tp.Tab.+Cod.Tab.Pad.+Dente/Reg.+Face+Tp.Tab.+Cod. Proced.+Dente/Reg.+Face Incomp.+Cd.Niv.04+Nivel'
			'S',;			// PROPRI
			'',;			// F3
			'',;			// NICKNAME
			'S'})			//SHOWPESQ
		
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

cTexto += STR0113+CHR(13)+CHR(10) //"Indices atualizados  : "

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
				cTexto += +CHR(13)+CHR(10)+(STR0114+cAlias)+CHR(13)+CHR(10) //"Alias - "
			EndIf
			
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			
			cTexto  += (STR0115 + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10)) //"Índice "
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		Else
			MsUnLock()
		Endif
		IncProc(STR0116) //"Atualizando dicionário de indices..."
	EndIf
Next i

Return(cTexto+CHR(13)+CHR(10))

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
			"X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}


aAdd(aSX2,{	'B87',; 		//X2_ALIAS 
			'',;			// X2_PATH
			'B87'+Substr(RetSqlName("BA1"),4),;			// X2_ARQUIVO
			STR0117,;			// X2_NOME //'Procedimentos Incomp. X Face'
			STR0117,;			// X2_NOMESPA //'Procedimentos Incomp. X Face'
			STR0117,;			// X2_NOMEENG //'Procedimentos Incomp. X Face'
			'',;			// X2_ROTINA
			'C',;			// X2_MODO
			'E',;			// X2_MODOUN
			'E',;			// X2_MODOEMP
			0,;			// X2_DELET
			'',;			// X2_TTS
			'',;			// X2_UNICO
			'S',;			// X2_PYME
			33,;			// X2_MODULO
			''})			//X2_USROBJ
						
ProcRegua(Len(aSX2))
                        
dbSelectArea("SX2")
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
			If FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
			EndIf
		Next j
		dbCommit()
		SX2->( MsUnLock() )
		IncProc(STR0105+aSX2[i,1]+")")  //"Atualizando Dicionário de Dados..."
		ProcessMessage()
	EndIf
Next i

If lSX2
	cTexto := STR0118+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //"As seguintes tabelas foram criadas/alteradas no SX2 : "
EndIf

Return cTexto
