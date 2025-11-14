#INCLUDE "updpls06.ch"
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

User Function UPDPLS06()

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
Private cCadastro := STR0001 //  //"Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS06"
Private cFnc      := "00000016810/2010"
Private cRef      := STR0024 //"Vigências para Valor Filme."
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002)  // //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0003)//"e demais ajustes referentes a FNC abaixo:" //"e demais ajustes referente a fnc abaixo:"
aadd(aSays,"   FNC: " + cFnc)
aadd(aSays,STR0004 + cRef)  // //"   Referência: "
aadd(aSays," ")
aadd(aSays, STR0005)   // //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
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
If  Aviso(STR0006, STR0007, {STR0008,STR0009}) == 1 //######### //######### //######### //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0010,STR0011,.F.)//"Processando", "Aguarde , processando preparação dos arquivos" //"Atualizando estruturas. Aguarde... ["###"Atenção!"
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
Local cMask     	:= STR0025 //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""


ProcRegua(1)
IncProc(STR0012)//"Verificando integridade dos dicionários...." //"Ocorreu um erro desconhecido durante a atualização da tabela: "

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
		cTexto += STR0013 + aRecnoSM0[nI][2]+CHR(13)+CHR(10)//"Grupo Empresa: " //"Empresa: "
		
		ProcRegua(8)
		
		Begin Transaction
		
			IncProc(STR0014) //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "
		
			// Atualiza SX3
			cTexto += PlsAtuSX3()
	                   
			// Atualiza SIX
    		cTexto += PlsAtuSIX()
                       
			// Atualiza SXB
		    cTexto += PLSAtuSXB()		
	    
		End Transaction
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0015 +"["+aArqUpd[nx]+"]") //"Atualização concluída."
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0011,STR0012 + aArqUpd[nx] + STR0016 ,{STR0017},2) //"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : " //". Verifique a integridade do dicionario e da tabela."  //  //"Atenção!"###"Ocorreu um erro desconhecido durante a atualização da tabela: "###". Verifique a integridade do dicionário e da tabela."###"Continuar"
				cTexto += STR0014 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : " //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		
		cTexto 				:= STR0018 + CHR(13) + CHR(10) + cTexto //"Log da atualizacao " //"Log da atualização "
		
		If !lSel
			cTexto+= STR0019// //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0020+" ["+cFnc+"]"+ STR0004  From 3,0 to 340,417 PIXEL  //"Atualizador   Atualizacao concluida." //"   FNC: "###"   Referência: "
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
	Aviso( STR0001, STR0005, { "Ok" }, 2 ) //Atenção , "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !" //"Compatibilizador de Dicionários x Banco de dados"###"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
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
Local cTitulo  := STR0021  // //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0010,STR0011,.F.)} //"Processando","Aguarde, processando preparação dos arquivos" //"Atualizando estruturas. Aguarde... ["###"Atenção!"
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
		Aviso( cTitulo, STR0022, {"Ok"} ) // //"Nao existe bancos a consultar"
		Return
	Endif
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
	
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ",STR0026,STR0027, STR0028,STR0029,STR0030,STR0031,STR0027,"Recno" ; //"Grupo Emp"###"Descricao"###"Codigo"###"Empresa"###"Unidade"###"Filial"###"Descricao"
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
	
	
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0052 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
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
Local cTexto         := STR0023 + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10)           // // //"SX3 - Dicionário de Campos"
Local cAlias         := ""
Local cSeq		 	 := "00"

aAdd(aSX3,{	  "BGH",; //X3_ARQUIVO
		      NIL,; //X3_ORDEM
		      'BGH_CODSEQ',; //X3_CAMPO
		      NIL,; //X3_TIPO
		      NIL,; //X3_TAMANHO
		      NIL,; //X3_DECIMAL
		      NIL,; //X3_TITULO  //"Seq Rel"
		      NIL,; //X3_TITSPA 
		      NIL,; //X3_TITENG 
		      NIL,; //X3_DESCRIC  //"Sequencia Relacionada"
		      NIL,; //X3_DESCSPA 
		      NIL,; //X3_DESCENG 
		      NIL,; //X3_PICTURE
		      '',; //X3_VALID 
		      NIL,; //X3_USADO
		      NIL,; //X3_RELACAO
		      NIL,; //X3_F3
		      NIL,; //X3_NIVEL
		      NIL,; //X3_RESERV
		      NIL,; //X3_CHECK
		      NIL,; //X3_TRIGGER
		      NIL,; //X3_PROPRI
		      NIL,; //X3_BROWSE
		      'V',; //X3_VISUAL
		      NIL,; //X3_CONTEXT
		      '',; //X3_OBRIGAT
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
SX3->(MsSeek("BGH"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BGH"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             

aAdd(aSX3,{	  "BGH",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BGH_SEQREL',; //X3_CAMPO
		      'C',; //X3_TIPO
		      3,; //X3_TAMANHO
		      0,; //X3_DECIMAL
		      STR0035,; //X3_TITULO   //"Seq Rel"
		      STR0035,; //X3_TITSPA   //"Seq Rel"
		      STR0035,; //X3_TITENG   //"Seq Rel"
		      STR0036,; //X3_DESCRIC  //"Sequencia Relacionada"
		      STR0036,; //X3_DESCSPA  //"Sequencia Relacionada"
		      STR0036,; //X3_DESCENG  //"Sequencia Relacionada"
		      '@!',; //X3_PICTURE
		      'ExistCpo("BP8",PlsIntPad()+M->BGH_SEQREL,1)',; //X3_VALID 
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      'BP8PLS',; //X3_F3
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
		      STR0037})  //"Indica a sequencia relacionada ao primeiro nivel - BP8"


SX3->(dbSetOrder(1))  
SX3->(MsSeek("BG6"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BG6"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             
		      
aAdd(aSX3,{	  "BG6",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BG6_CODSEQ',; //X3_CAMPO
		      'C',; //X3_TIPO
		      3,; //X3_TAMANHO
		      0,; //X3_DECIMAL
		      STR0038,; //X3_TITULO   //"Sequencial"
		      STR0038,; //X3_TITSPA   //"Sequencial"
		      STR0038,; //X3_TITENG   //"Sequencial"
		      STR0039,; //X3_DESCRIC   //"Sequencial do arquivo"
		      STR0039,; //X3_DESCSPA   //"Sequencial do arquivo"
		      STR0039,; //X3_DESCENG   //"Sequencial do arquivo"
		      '@!',; //X3_PICTURE
		      '',; //X3_VALID 
		      X3_USADO,; //X3_USADO
		      'PlsIncre("BG6_CODSEQ")',; //X3_RELACAO
		      '',; //X3_F3
		      0,; //X3_NIVEL
		      X3_RESERV,; //X3_RESERV
		      '',; //X3_CHECK
		      '',; //X3_TRIGGER
		      'S',; //X3_PROPRI
		      'S',; //X3_BROWSE
		      'V',; //X3_VISUAL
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
		      STR0040}) //"Indica o sequencial vinculado do registro."
		      
cSeq := Soma1(cSeq)		      
aAdd(aSX3,{	  "BG6",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BG6_SEQREL',; //X3_CAMPO
		      'C',; //X3_TIPO
		      3,; //X3_TAMANHO
		      0,; //X3_DECIMAL
		      STR0035,; //X3_TITULO   //"Seq Rel"
		      STR0035,; //X3_TITSPA   //"Seq Rel"
		      STR0035,; //X3_TITENG   //"Seq Rel"
		      STR0036,; //X3_DESCRIC   //"Sequencia Relacionada"
		      STR0036,; //X3_DESCSPA   //"Sequencia Relacionada"
		      STR0036,; //X3_DESCENG   //"Sequencia Relacionada"
		      '@!',; //X3_PICTURE
		      'ExistCpo("BP8",M->BQC_CODINT+M->BG6_SEQREL,1)',; //X3_VALID 
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      'BP8PLS',; //X3_F3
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
		      STR0037}) //"Indica a sequencia relacionada ao primeiro nivel - BP8"

aAdd(aSX3,{	  "BPI",; //X3_ARQUIVO
		      NIL,; //X3_ORDEM
		      'BPI_SEQFIL',; //X3_CAMPO
		      NIL,; //X3_TIPO
		      NIL,; //X3_TAMANHO
		      NIL,; //X3_DECIMAL
		      NIL,; //X3_TITULO  
		      NIL,; //X3_TITSPA 
		      NIL,; //X3_TITENG 
		      NIL,; //X3_DESCRIC 
		      NIL,; //X3_DESCSPA 
		      NIL,; //X3_DESCENG 
		      NIL,; //X3_PICTURE
		      '',; //X3_VALID 
		      NIL,; //X3_USADO
		      NIL,; //X3_RELACAO
		      NIL,; //X3_F3
		      NIL,; //X3_NIVEL
		      NIL,; //X3_RESERV
		      NIL,; //X3_CHECK
		      NIL,; //X3_TRIGGER
		      NIL,; //X3_PROPRI
		      NIL,; //X3_BROWSE
		      'V',; //X3_VISUAL
		      NIL,; //X3_CONTEXT
		      '',; //X3_OBRIGAT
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
SX3->(MsSeek("BPI"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BPI"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             

aAdd(aSX3,{	  "BPI",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BPI_SEQREL',; //X3_CAMPO
		      'C',; //X3_TIPO
		      3,; //X3_TAMANHO
		      0,; //X3_DECIMAL
		      STR0035,; //X3_TITULO   //"Seq Rel"
		      STR0035,; //X3_TITSPA   //"Seq Rel"
		      STR0035,; //X3_TITENG   //"Seq Rel"
		      STR0036,; //X3_DESCRIC   //"Sequencia Relacionada"
		      STR0036,; //X3_DESCSPA   //"Sequencia Relacionada"
		      STR0036,; //X3_DESCENG   //"Sequencia Relacionada"
		      '@!',; //X3_PICTURE
		      'ExistCpo("BP8",M->BPI_CODINT+M->BPI_SEQREL,1)',; //X3_VALID 
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      'BP8PLS',; //X3_F3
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
		      STR0037}) //"Indica a sequencia relacionada ao primeiro nivel - BP8"



aAdd(aSX3,{	  "BF5",; //X3_ARQUIVO
		      NIL,; //X3_ORDEM
		      'BF5_SEQFIL',; //X3_CAMPO
		      NIL,; //X3_TIPO
		      NIL,; //X3_TAMANHO
		      NIL,; //X3_DECIMAL
		      NIL,; //X3_TITULO  
		      NIL,; //X3_TITSPA 
		      NIL,; //X3_TITENG 
		      NIL,; //X3_DESCRIC 
		      NIL,; //X3_DESCSPA 
		      NIL,; //X3_DESCENG 
		      NIL,; //X3_PICTURE
		      '',; //X3_VALID 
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
		      '',; //X3_OBRIGAT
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
SX3->(MsSeek("BF5"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BF5"
	cSeq := Soma1(SX3->X3_ORDEM)
EndIf             

aAdd(aSX3,{	  "BF5",; //X3_ARQUIVO
		      cSeq,; //X3_ORDEM
		      'BF5_SEQREL',; //X3_CAMPO
		      'C',; //X3_TIPO
		      3,; //X3_TAMANHO
		      0,; //X3_DECIMAL
		      STR0035,; //X3_TITULO   //"Seq Rel"
		      STR0035,; //X3_TITSPA   //"Seq Rel"
		      STR0035,; //X3_TITENG   //"Seq Rel"
		      STR0036,; //X3_DESCRIC   //"Sequencia Relacionada"
		      STR0036,; //X3_DESCSPA   //"Sequencia Relacionada"
		      STR0036,; //X3_DESCENG   //"Sequencia Relacionada"
		      '@!',; //X3_PICTURE
		      'ExistCpo("BP8",M->BF5_CODINT+M->BF5_SEQREL,1)',; //X3_VALID
		      X3_USADO,; //X3_USADO
		      '',; //X3_RELACAO
		      'BP8PLS',; //X3_F3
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
		      STR0037}) //"Indica a sequencia relacionada ao primeiro nivel - BP8"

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
		IncProc(STR0032) //"Atualizando Dicionário de Dados..."
	EndIf
next i

If lSX3
	cTexto := STR0033+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //"Foram alteradas as estruturas das seguintes tabelas : "
	cTexto += STR0034+ CHR(13)+CHR(10)+cCampos+CHR(13)+CHR(10) //"Sendo criados/alterados os seguintes campos: "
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

aAdd(aSIX,{	"BGH",; //INDICE
      '2',; //ORDEM
      'BGH_FILIAL + BGH_SEQREL + BGH_GRUOPE ',; //CHAVE
      STR0041,; //DESCRICAO  //"Seq. Relelacionada + Cod. Grupo"
      STR0041,; //DESCSPA  //"Seq. Relelacionada + Cod. Grupo"
      STR0041,; //DESCENG  //"Seq. Relelacionada + Cod. Grupo"
      'S',; 	//PROPRI
      '',;	 	//F3
      '',; 		//NICKNAME
      ''}) 		//SHOWPESQ

aAdd(aSIX,{	"BG6",; //INDICE
      '2',; //ORDEM
      'BG6_FILIAL + BG6_SEQREL + BG6_CODINT ',; //CHAVE
      STR0042,; //DESCRICAO  //"Seq. Relelacionada + Operadora"
      STR0042,; //DESCSPA  //"Seq. Relelacionada + Operadora"
      STR0042,; //DESCENG  //"Seq. Relelacionada + Operadora"
      'S',; 	//PROPRI
      '',;	 	//F3
      '',; 		//NICKNAME
      ''}) 		//SHOWPESQ

aAdd(aSIX,{	"BPI",; //INDICE
      '2',; //ORDEM
      'BPI_FILIAL + BPI_SEQREL + BPI_CODINT',; //CHAVE
      STR0042,; //DESCRICAO  //"Seq. Relelacionada + Operadora"
      STR0042,; //DESCSPA  //"Seq. Relelacionada + Operadora"
      STR0042,; //DESCENG  //"Seq. Relelacionada + Operadora"
      'S',; 	//PROPRI
      '',;	 	//F3
      '',; 		//NICKNAME
      ''}) 		//SHOWPESQ

aAdd(aSIX,{	"BF5",; //INDICE
      '2',; //ORDEM
      'BF5_FILIAL + BF5_SEQREL + BF5_CODINT',; //CHAVE
      STR0042,; //DESCRICAO  //"Seq. Relelacionada + Operadora"
      STR0042,; //DESCSPA  //"Seq. Relelacionada + Operadora"
      STR0042,; //DESCENG  //"Seq. Relelacionada + Operadora"
      'S',; 	//PROPRI
      '',;	 	//F3
      '',; 		//NICKNAME
      ''}) 		//SHOWPESQ

	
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
			cTexto  += (STR0043 + aSix[i][2] + ": " + aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10)) //"Índice "
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		Else
			MsUnLock()
		Endif
		IncProc(STR0044)  //"Atualizando dicionário de indices..."
	EndIf
Next i

If lSix
	cTexto += STR0045+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10) //"Indices atualizados  : "
EndIf

Return(cTexto)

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
	If SXB->( MsSeek("BP8PLS") )
	   While !SXB->(Eof()) .And. SXB->XB_ALIAS == "BP8PLS"
			SXB->( RecLock("SXB", .F.) )
				SXB->( dbDelete() )
			SXB->( MsUnlock() )
	   SXB->(DbSkip())
	   EndDo
	EndIf

	aAdd(aSXB,{	  "BP8PLS",; //XB_ALIAS
			      '1',; //XB_TIPO
			      '01',; //XB_SEQ
			      'DB',; //XB_COLUNA
			      STR0046,; //XB_DESCRI // //' //"Filme"
			      STR0046,; //XB_DESCSPA // //'Filme" //"Filme"
			      STR0046,; //XB_DESCENG // //'Filme" //"Filme"
			      'BP8',; //XB_CONTEM
			      ''}) //XB_WCONTEM
			      
	aAdd(aSXB,{	  "BP8PLS",; //XB_ALIAS
			      '2',; //XB_TIPO
			      '01',; //XB_SEQ
			      '01',; //XB_COLUNA
			      STR0047,; //XB_DESCRI  //"Sequencia do Filme"
			      STR0047,; //XB_DESCSPA  //"Sequencia do Filme"
			      STR0047,; //XB_DESCENG  //"Sequencia do Filme"
			      '',; //XB_CONTEM
			      ''}) //XB_WCONTEM

	aAdd(aSXB,{	  "BP8PLS",; //XB_ALIAS
			      '4',; //XB_TIPO
			      '01',; //XB_SEQ
			      '01',; //XB_COLUNA
			      STR0047,; //XB_DESCRI  //"Sequencia do Filme"
			      STR0047,; //XB_DESCSPA  //"Sequencia do Filme"
			      STR0047,; //XB_DESCENG  //"Sequencia do Filme"
			      'BP8->BP8_SEQFIL',; //XB_CONTEM
			      ''}) //XB_WCONTEM

	aAdd(aSXB,{	  "BP8PLS",; //XB_ALIAS
			      '4',; //XB_TIPO
			      '01',; //XB_SEQ
			      '02',; //XB_COLUNA
			      STR0048,; //XB_DESCRI  //"Data Inicial Vigenc."
			      STR0048,; //XB_DESCSPA //"Data Inicial Vigenc."
			      STR0048,; //XB_DESCENG //"Data Inicial Vigenc."
			      'BP8->BP8_VIGDE',; //XB_CONTEM
			      ''}) //XB_WCONTEM

	aAdd(aSXB,{	  "BP8PLS",; //XB_ALIAS
			      '4',; //XB_TIPO
			      '01',; //XB_SEQ
			      '03',; //XB_COLUNA
			      STR0049,; //XB_DESCRI  //"Data Final Vigencia"
			      STR0049,; //XB_DESCSPA //"Data Final Vigencia"
			      STR0049,; //XB_DESCENG //"Data Final Vigencia"
			      'BP8->BP8_VIGATE',; //XB_CONTEM
			      ''}) //XB_WCONTEM

	aAdd(aSXB,{	  "BP8PLS",; //XB_ALIAS
			      '5',; //XB_TIPO
			      '01',; //XB_SEQ
			      '',; //XB_COLUNA
			      '',; //XB_DESCRI
			      '',; //XB_DESCSPA
			      '',; //XB_DESCENG
			      'BP8->BP8_SEQFIL',; //XB_CONTEM
			      ''}) //XB_WCONTEM
		      	    
				      	      	      	      	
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
	IncProc(STR0050) //"Atualizando dicionário de consultas..."
Next i
       
cTexto := STR0051+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10) //"Foram alteradas/criadas as seguintes consultas: "

Return(cTexto)

Return