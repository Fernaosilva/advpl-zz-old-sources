#INCLUDE "protheus.ch"
#INCLUDE "UpdPLS01.ch"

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

User Function UPDPLS05()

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
Private cCadastro := STR0017 // "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS05"
Private cFnc      := "00000016815/2010"
Private cRef      := "Vigências para Situações Adversas."
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0019)  //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0020)//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,STR0022 + cRef)  //"   Referência: "
aadd(aSays," ")
aadd(aSays, STR0023)   //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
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
If  Aviso(STR0024, STR0025, {STR0026,STR0027}) == 1 //######### //######### //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0028,STR0029,.F.)//"Processando", "Aguarde , processando preparação dos arquivos"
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
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""


ProcRegua(1)
IncProc(STR0002)//"Verificando integridade dos dicionários...."

If lOpen //:= MyOpenSm0Ex() )
	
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
		cTexto += STR0101 + aRecnoSM0[nI][2]+CHR(13)+CHR(10)//"Grupo Empresa: "
		
		ProcRegua(8)
		
		Begin Transaction
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os parametros.        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0002)
		cTexto += PlsAtuSX3()
		
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0016 +"["+aArqUpd[nx]+"]")
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0009,STR0010 + aArqUpd[nx] + STR0011 ,{STR0012},2) //"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : " //". Verifique a integridade do dicionario e da tabela."  // "Continuar"
				cTexto += STR0013 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto 				:= STR0014 + CHR(13) + CHR(10) + cTexto //"Log da atualizacao "
		
		If !lSel
			cTexto+= STR0015//"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0021+" ["+cFnc+"]"+ STR0022  From 3,0 to 340,417 PIXEL  //"Atualizador   Atualizacao concluida."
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
	Aviso( STR0009, STR0094, { "Ok" }, 2 ) //Atenção , "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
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
Local cTitulo  := STR0095  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0028,STR0029,.F.)} //"Processando","Aguarde, processando preparação dos arquivos"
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
		Aviso( cTitulo, STR0096, {"Ok"} ) //"Nao existe bancos a consultar"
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
	
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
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
Local cTexto         := STR0031 + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)           // //"SX3 - Dicionário de Campos"
Local cAlias         := ""
Local cSeq		 	 := "00"

SX3->(dbSetOrder(1))
SX3->(MsSeek("BGX"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BGX"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf

aAdd(aSX3,{	  "BGX",; //X3_ARQUIVO
cSeq,; //X3_ORDEM
'BGX_VIGDE',; //X3_CAMPO
'D',; //X3_TIPO
8,; //X3_TAMANHO
0,; //X3_DECIMAL
STR0032,; //X3_TITULO  //"Vigencia Ini" //"Vigência Ini"
STR0032,; //X3_TITSPA  //"Vigência Ini"
STR0032,; //X3_TITENG  //"Vigência Ini"
STR0033,; //X3_DESCRIC  //"Vigencia Inicial" //"Vigência Inicial"
STR0033,; //X3_DESCSPA  //"Vigência Inicial"
STR0033,; //X3_DESCENG  //"Vigência Inicial"
'@D',; //X3_PICTURE
'If(!Empty(M->BGX_VIGATE),M->BGX_VIGDE<=M->BGX_VIGATE,.T.)',; //X3_VALID
X3_USADO,; //X3_USADO
'',; //X3_RELACAO
'',; //X3_F3
0,; //X3_NIVEL
X3_RESERV,; //X3_RESERV
'',; //X3_CHECK
'',; //X3_TRIGGER
'S',; //X3_PROPRI
'S',; //X3_BROWSE
'',; //X3_VISUAL
'R',; //X3_CONTEXT
X3_OBRIGAT,; //X3_OBRIGAT
'',; //X3_VLDUSER
'',; //X3_CBOX
'',; //X3_CBOXSPA
'',; //X3_CBOXENG
'',; //X3_PICTVAR
'',; //X3_WHEN
'',; //X3_INIBRW
'',; //X3_GRPSXG
'',; //X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			//X3_TELA
STR0036,; //"Indica a data para que as informações "
STR0041,; //"aqui cadastradas entrem em vigor. "
STR0042,; //"No momento da utilização destes "
STR0043,; //"dados o sistema checa: Data Atual >= "
STR0044}) //"Data De  Se SIM a operação é realizada."

cSeq := Soma1(cSeq)
aAdd(aSX3,{	  "BGX",; //X3_ARQUIVO
cSeq,; //X3_ORDEM
'BGX_VIGATE',; //X3_CAMPO
'D',; //X3_TIPO
8,; //X3_TAMANHO
0,; //X3_DECIMAL
STR0034,; //X3_TITULO  //"Vigencia Fim" //"Vigência Fim"
STR0034,; //X3_TITSPA  //"Vigência Fim"
STR0034,; //X3_TITENG  //"Vigência Fim"
STR0035,; //X3_DESCRIC  //"Vigencia Final" //"Vigência Final"
STR0035,; //X3_DESCSPA  //"Vigência Final"
STR0035,; //X3_DESCENG  //"Vigência Final"
'@D',; //X3_PICTURE
'If(!Empty(M->BGX_VIGDE) .And. !Empty(M->BGX_VIGATE) ,M->BGX_VIGATE>=M->BGX_VIGDE,.T.)',; //X3_VALID
X3_USADO,; //X3_USADO
'',; //X3_RELACAO
'',; //X3_F3
0,; //X3_NIVEL
X3_RESERV,; //X3_RESERV
'',; //X3_CHECK
'',; //X3_TRIGGER
'S',; //X3_PROPRI
'S',; //X3_BROWSE
'',; //X3_VISUAL
'R',; //X3_CONTEXT
'',; //X3_OBRIGAT
'',; //X3_VLDUSER
'',; //X3_CBOX
'',; //X3_CBOXSPA
'',; //X3_CBOXENG
'',; //X3_PICTVAR
'',; //X3_WHEN
'',; //X3_INIBRW
'',; //X3_GRPSXG
'',; //X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			//X3_TELA
STR0036,; //"Indica a data para que as informações "
STR0037,; //"aqui cadastradas não mais vigorem.  No"
STR0038,; //"momento da utilização destes dados o "
STR0039,; //"sistema checa: Data Atual >= Data Até "
STR0040}) //"Se SIM a operação é abortada."

SX3->(dbSetOrder(1))
SX3->(MsSeek("BGZ"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BGZ"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf

aAdd(aSX3,{	  "BGZ",; //X3_ARQUIVO
cSeq,; //X3_ORDEM
'BGZ_VIGDE',; //X3_CAMPO
'D',; //X3_TIPO
8,; //X3_TAMANHO
0,; //X3_DECIMAL
STR0032,; //X3_TITULO  //"Vigencia Ini" //"Vigência Ini"
STR0032,; //X3_TITSPA  //"Vigência Ini"
STR0032,; //X3_TITENG  //"Vigência Ini"
STR0033,; //X3_DESCRIC  //"Vigencia Inicial" //"Vigência Inicial"
STR0033,; //X3_DESCSPA  //"Vigência Inicial"
STR0033,; //X3_DESCENG  //"Vigência Inicial"
'@D',; //X3_PICTURE
'If(!Empty(M->BGZ_VIGATE),M->BGZ_VIGDE<=M->BGZ_VIGATE,.T.)',; //X3_VALID
X3_USADO,; //X3_USADO
'',; //X3_RELACAO
'',; //X3_F3
0,; //X3_NIVEL
X3_RESERV,; //X3_RESERV
'',; //X3_CHECK
'',; //X3_TRIGGER
'S',; //X3_PROPRI
'S',; //X3_BROWSE
'',; //X3_VISUAL
'R',; //X3_CONTEXT
X3_OBRIGAT,; //X3_OBRIGAT
'',; //X3_VLDUSER
'',; //X3_CBOX
'',; //X3_CBOXSPA
'',; //X3_CBOXENG
'',; //X3_PICTVAR
'',; //X3_WHEN
'',; //X3_INIBRW
'',; //X3_GRPSXG
'',; //X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			//X3_TELA
STR0036,; //"Indica a data para que as informações "
STR0041,; //"aqui cadastradas entrem em vigor. "
STR0042,; //"No momento da utilização destes "
STR0043,; //"dados o sistema checa: Data Atual >= "
STR0044}) //"Data De  Se SIM a operação é realizada."

cSeq := Soma1(cSeq)
aAdd(aSX3,{	  "BGZ",; //X3_ARQUIVO
cSeq,; //X3_ORDEM
'BGZ_VIGATE',; //X3_CAMPO
'D',; //X3_TIPO
8,; //X3_TAMANHO
0,; //X3_DECIMAL
STR0034,; //X3_TITULO  //"Vigencia Fim" //"Vigência Fim"
STR0034,; //X3_TITSPA  //"Vigência Fim"
STR0034,; //X3_TITENG  //"Vigência Fim"
STR0035,; //X3_DESCRIC  //"Vigencia Final" //"Vigência Final"
STR0035,; //X3_DESCSPA  //"Vigência Final"
STR0035,; //X3_DESCENG  //"Vigência Final"
'@D',; //X3_PICTURE
'If(!Empty(M->BGZ_VIGDE) .And. !Empty(M->BGZ_VIGATE) ,M->BGZ_VIGATE>=M->BGZ_VIGDE,.T.)',; //X3_VALID
X3_USADO,; //X3_USADO
'',; //X3_RELACAO
'',; //X3_F3
0,; //X3_NIVEL
X3_RESERV,; //X3_RESERV
'',; //X3_CHECK
'',; //X3_TRIGGER
'S',; //X3_PROPRI
'S',; //X3_BROWSE
'',; //X3_VISUAL
'R',; //X3_CONTEXT
'',; //X3_OBRIGAT
'',; //X3_VLDUSER
'',; //X3_CBOX
'',; //X3_CBOXSPA
'',; //X3_CBOXENG
'',; //X3_PICTVAR
'',; //X3_WHEN
'',; //X3_INIBRW
'',; //X3_GRPSXG
'',; //X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			//X3_TELA
STR0036,; //"Indica a data para que as informações "
STR0037,; //"aqui cadastradas não mais vigorem.  No"
STR0038,; //"momento da utilização destes dados o "
STR0039,; //"sistema checa: Data Atual >= Data Até "
STR0040}) //"Se SIM a operação é abortada."


aAdd(aSX3,{	  "BGZ",; //X3_ARQUIVO
NIL,; //X3_ORDEM
'BGZ_CODSAD',; //X3_CAMPO
NIL,; //X3_TIPO
3,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO  //"Vigencia Fim"
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
NIL,; //X3_DESCRIC  //"Vigencia Final"
NIL,; //X3_DESCSPA
NIL,; //X3_DESCENG
NIL,; //X3_PICTURE
'ExistCpo("BGX",M->BI3_CODINT+M->BGZ_CODSAD,1)  .And. PLSVLDGD()',; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
''})			//X3_TELA


SX3->(dbSetOrder(1))
SX3->(MsSeek("BHN"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BHN"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf

aAdd(aSX3,{	  "BHN",; //X3_ARQUIVO
cSeq,; //X3_ORDEM
'BHN_VIGDE',; //X3_CAMPO
'D',; //X3_TIPO
8,; //X3_TAMANHO
0,; //X3_DECIMAL
STR0032,; //X3_TITULO  //"Vigencia Ini" //"Vigência Ini"
STR0032,; //X3_TITSPA  //"Vigência Ini"
STR0032,; //X3_TITENG  //"Vigência Ini"
STR0033,; //X3_DESCRIC  //"Vigencia Inicial" //"Vigência Inicial"
STR0033,; //X3_DESCSPA  //"Vigência Inicial"
STR0033,; //X3_DESCENG  //"Vigência Inicial"
'@D',; //X3_PICTURE
'If(!Empty(M->BHN_VIGATE),M->BHN_VIGDE<=M->BHN_VIGATE,.T.)',; //X3_VALID
X3_USADO,; //X3_USADO
'',; //X3_RELACAO
'',; //X3_F3
0,; //X3_NIVEL
X3_RESERV,; //X3_RESERV
'',; //X3_CHECK
'',; //X3_TRIGGER
'S',; //X3_PROPRI
'S',; //X3_BROWSE
'',; //X3_VISUAL
'R',; //X3_CONTEXT
X3_OBRIGAT,; //X3_OBRIGAT
'',; //X3_VLDUSER
'',; //X3_CBOX
'',; //X3_CBOXSPA
'',; //X3_CBOXENG
'',; //X3_PICTVAR
'',; //X3_WHEN
'',; //X3_INIBRW
'',; //X3_GRPSXG
'',; //X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			//X3_TELA
STR0036,; //"Indica a data para que as informações "
STR0041,; //"aqui cadastradas entrem em vigor. "
STR0042,; //"No momento da utilização destes "
STR0043,; //"dados o sistema checa: Data Atual >= "
STR0044}) //"Data De  Se SIM a operação é realizada."

cSeq := Soma1(cSeq)
aAdd(aSX3,{	  "BHN",; //X3_ARQUIVO
cSeq,; //X3_ORDEM
'BHN_VIGATE',; //X3_CAMPO
'D',; //X3_TIPO
8,; //X3_TAMANHO
0,; //X3_DECIMAL
STR0034,; //X3_TITULO  //"Vigencia Fim" //"Vigência Fim"
STR0034,; //X3_TITSPA  //"Vigência Fim"
STR0034,; //X3_TITENG  //"Vigência Fim"
STR0035,; //X3_DESCRIC  //"Vigencia Final" //"Vigência Final"
STR0035,; //X3_DESCSPA  //"Vigência Final"
STR0035,; //X3_DESCENG  //"Vigência Final"
'@D',; //X3_PICTURE
'If(!Empty(M->BHN_VIGDE) .And. !Empty(M->BHN_VIGATE) ,M->BHN_VIGATE>=M->BHN_VIGDE,.T.)',; //X3_VALID
X3_USADO,; //X3_USADO
'',; //X3_RELACAO
'',; //X3_F3
0,; //X3_NIVEL
X3_RESERV,; //X3_RESERV
'',; //X3_CHECK
'',; //X3_TRIGGER
'S',; //X3_PROPRI
'S',; //X3_BROWSE
'',; //X3_VISUAL
'R',; //X3_CONTEXT
'',; //X3_OBRIGAT
'',; //X3_VLDUSER
'',; //X3_CBOX
'',; //X3_CBOXSPA
'',; //X3_CBOXENG
'',; //X3_PICTVAR
'',; //X3_WHEN
'',; //X3_INIBRW
'',; //X3_GRPSXG
'',; //X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			//X3_TELA
STR0036,; //"Indica a data para que as informações "
STR0037,; //"aqui cadastradas não mais vigorem.  No"
STR0038,; //"momento da utilização destes dados o "
STR0039,; //"sistema checa: Data Atual >= Data Até "
STR0040}) //"Se SIM a operação é abortada."

SX3->(dbSetOrder(1))
SX3->(MsSeek("BHH"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BHH"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf

aAdd(aSX3,{	  "BHH",; //X3_ARQUIVO
cSeq,; //X3_ORDEM
'BHH_VIGDE',; //X3_CAMPO
'D',; //X3_TIPO
8,; //X3_TAMANHO
0,; //X3_DECIMAL
STR0032,; //X3_TITULO  //"Vigencia Ini" //"Vigência Ini"
STR0032,; //X3_TITSPA  //"Vigência Ini"
STR0032,; //X3_TITENG  //"Vigência Ini"
STR0033,; //X3_DESCRIC  //"Vigencia Inicial" //"Vigência Inicial"
STR0033,; //X3_DESCSPA  //"Vigência Inicial"
STR0033,; //X3_DESCENG  //"Vigência Inicial"
'@D',; //X3_PICTURE
'If(!Empty(M->BHH_VIGATE),M->BHH_VIGDE<=M->BHH_VIGATE,.T.)',; //X3_VALID
X3_USADO,; //X3_USADO
'',; //X3_RELACAO
'',; //X3_F3
0,; //X3_NIVEL
X3_RESERV,; //X3_RESERV
'',; //X3_CHECK
'',; //X3_TRIGGER
'S',; //X3_PROPRI
'S',; //X3_BROWSE
'',; //X3_VISUAL
'R',; //X3_CONTEXT
X3_OBRIGAT,; //X3_OBRIGAT
'',; //X3_VLDUSER
'',; //X3_CBOX
'',; //X3_CBOXSPA
'',; //X3_CBOXENG
'',; //X3_PICTVAR
'',; //X3_WHEN
'',; //X3_INIBRW
'',; //X3_GRPSXG
'',; //X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			//X3_TELA
STR0036,; //"Indica a data para que as informações "
STR0041,; //"aqui cadastradas entrem em vigor. "
STR0042,; //"No momento da utilização destes "
STR0043,; //"dados o sistema checa: Data Atual >= "
STR0044}) //"Data De  Se SIM a operação é realizada."

cSeq := Soma1(cSeq)
aAdd(aSX3,{	  "BHH",; //X3_ARQUIVO
cSeq,; //X3_ORDEM
'BHH_VIGATE',; //X3_CAMPO
'D',; //X3_TIPO
8,; //X3_TAMANHO
0,; //X3_DECIMAL
STR0034,; //X3_TITULO  //"Vigencia Fim" //"Vigência Fim"
STR0034,; //X3_TITSPA  //"Vigência Fim"
STR0034,; //X3_TITENG  //"Vigência Fim"
STR0035,; //X3_DESCRIC  //"Vigencia Final" //"Vigência Final"
STR0035,; //X3_DESCSPA  //"Vigência Final"
STR0035,; //X3_DESCENG  //"Vigência Final"
'@D',; //X3_PICTURE
'If(!Empty(M->BHH_VIGDE) .And. !Empty(M->BHH_VIGATE) ,M->BHH_VIGATE>=M->BHH_VIGDE,.T.)',; //X3_VALID
X3_USADO,; //X3_USADO
'',; //X3_RELACAO
'',; //X3_F3
0,; //X3_NIVEL
X3_RESERV,; //X3_RESERV
'',; //X3_CHECK
'',; //X3_TRIGGER
'S',; //X3_PROPRI
'S',; //X3_BROWSE
'',; //X3_VISUAL
'R',; //X3_CONTEXT
'',; //X3_OBRIGAT
'',; //X3_VLDUSER
'',; //X3_CBOX
'',; //X3_CBOXSPA
'',; //X3_CBOXENG
'',; //X3_PICTVAR
'',; //X3_WHEN
'',; //X3_INIBRW
'',; //X3_GRPSXG
'',; //X3_FOLDER
'S',;			// X3_PYME
'',;			// X3_CONDSQL
'',;			// X3_CHKSQL
'N',;			// X3_IDXSRV
'N',;			// X3_ORTOGRA
'N',;			// X3_IDXFLD
'',;			//X3_TELA
STR0036,; //"Indica a data para que as informações "
STR0037,; //"aqui cadastradas não mais vigorem.  No"
STR0038,; //"momento da utilização destes dados o "
STR0039,; //"sistema checa: Data Atual >= Data Até "
STR0040}) //"Se SIM a operação é abortada."

aAdd(aSX3,{	  "BHH",; //X3_ARQUIVO
NIL,; //X3_ORDEM
'BHH_CODSAD',; //X3_CAMPO
NIL,; //X3_TIPO
3,; //X3_TAMANHO
NIL,; //X3_DECIMAL
NIL,; //X3_TITULO  //"Vigencia Fim"
NIL,; //X3_TITSPA
NIL,; //X3_TITENG
NIL,; //X3_DESCRIC  //"Vigencia Final"
NIL,; //X3_DESCSPA
NIL,; //X3_DESCENG
NIL,; //X3_PICTURE
'ExistCpo("BGX",M->BA3_CODINT+M->BHH_CODSAD,1) .And. PLSVLDGD()',; //X3_VALID
NIL,; //X3_USADO
NIL,; //X3_RELACAO
NIL,; //X3_F3
NIL,; //X3_NIVEL
NIL,; //X3_RESERV
NIL,; //X3_CHECK
NIL,; //X3_TRIGGER
NIL,; //X3_PROPRI
NIL,; //X3_BROWSE
NIL,; //X3_VISUAL
NIL,; //X3_CONTEXT
NIL,; //X3_OBRIGAT
NIL,; //X3_VLDUSER
NIL,; //X3_CBOX
NIL,; //X3_CBOXSPA
NIL,; //X3_CBOXENG
NIL,; //X3_PICTVAR
NIL,; //X3_WHEN
NIL,; //X3_INIBRW
NIL,; //X3_GRPSXG
NIL,; //X3_FOLDER
NIL,;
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
		If !(Alltrim(aSX3[i,3]) $ "BHH_CODSAD,BGZ_CODSAD")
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
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
next i

If lSX3
	cTexto := "Foram alteradas as estruturas das seguintes tabelas : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
	cTexto += "Sendo criados/alterados os seguintes campos: "+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10)
EndIf

Return(cTexto)			
