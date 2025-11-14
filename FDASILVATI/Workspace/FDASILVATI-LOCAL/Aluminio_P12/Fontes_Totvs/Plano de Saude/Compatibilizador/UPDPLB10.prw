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
±±³Fun‡ao    ³ UPDPLB10()³ Autor ³ Microsiga             ³ Data ³ 18.05.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao das tabelas da BIOMETRIA 				       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Biometria                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLB10()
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
Private cCompat   	:= "UPDPLB10"
Private cRef      	:= "Criar o campo BSW_BIOCAD na tabela BSW"
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0003) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,"e ajustar os campos da tabela BIO") 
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
		                   
			IncProc(STR0021) //"Atualizando dicionário de campos..."
			// Atualiza SX3
			cTexto += PlsAtuSX3()
	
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
		DEFINE MSDIALOG oDlg TITLE STR0006  From 3,0 to 340,417 PIXEL //"   Referência: "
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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ PLSRETSEQ  ³ Autor ³ Totvs				³ Data ³ 04.02.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Retorna sequencia do compatibilizador						³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSRETSEQ(cAlias,cCampo,cSeq)
LOCAL cRet  := "00"
LOCAL aArea := GetArea()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se deve pegar o ultimo da tabela - posiciona no ultimo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Empty(cSeq)
	SX3->( dbSetOrder(1) )
	SX3->( MsSeek( cAlias + "ZZ",.T.) )
	SX3->( DbSkip(-1) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ pega a ultima ordem da tabela
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == cAlias
		cRet := SX3->X3_ORDEM
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Soma 1 ou retorna o posicionado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
SX3->( DbSetOrder(2) )
If  ! SX3->( MsSeek(cCampo) )
	If Empty(cSeq)
		cRet := Soma1(cRet,2)
	Else
		cRet := Soma1(cSeq,2)
	EndIf
Else
	cRet := SX3->X3_ORDEM
EndIf

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(cRet)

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
	/*aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG1'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG2'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG3'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG4'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG5'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG6'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG7'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG8'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG9'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG10'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG11'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG12'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG13'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG14'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG15'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG16'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG17'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG18'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG19'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA       
aAdd( aSX3, { ;
	'BIO'																	, ; //X3_ARQUIVO
	NIL																		, ; //X3_ORDEM
	'BIO_DIG20'																, ; //X3_CAMPO
	NIL																		, ; //X3_TIPO
	200																	, ; //X3_TAMANHO
	NIL																		, ; //X3_DECIMAL
	NIL																		, ; //X3_TITULO
	NIL																		, ; //X3_TITSPA
	NIL																		, ; //X3_TITENG
	NIL																		, ; //X3_DESCRIC
	NIL																		, ; //X3_DESCSPA
	NIL																		, ; //X3_DESCENG
	NIL																		, ; //X3_PICTURE
	NIL																		, ; //X3_VALID
	NIL																		, ; //X3_USADO
	NIL																		, ; //X3_RELACAO
	NIL																		, ; //X3_F3
	NIL																		, ; //X3_NIVEL
	NIL																		, ; //X3_RESERV
	NIL																		, ; //X3_CHECK
	NIL																		, ; //X3_TRIGGER
	NIL																		, ; //X3_PROPRI
	NIL																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	NIL																		, ; //X3_CONTEXT
	NIL																		, ; //X3_OBRIGAT
	NIL																		, ; //X3_VLDUSER
	NIL																		, ; //X3_CBOX
	NIL																		, ; //X3_CBOXSPA
	NIL																		, ; //X3_CBOXENG
	NIL																		, ; //X3_PICTVAR
	NIL																		, ; //X3_WHEN
	NIL																		, ; //X3_INIBRW
	NIL																		, ; //X3_GRPSXG
	NIL																		, ; //X3_FOLDER
	'N', ; //X3_PYME
	'',;			// X3_CONDSQL
	'',;			// X3_CHKSQL
	'N',;			// X3_IDXSRV
	'N',;			// X3_ORTOGRA
	'N',;			// X3_IDXFLD
	''})		// X3_TELA   
	*/
cSeq := PLSRETSEQ('BSW','BSW_BIOCAD')

aAdd(	aSX3,{'BSW',; 										// X3_ARQUIVO
		cSeq,;													// X3_ORDEM
		'BSW_BIOCAD',;										// X3_CAMPO
		'C',;													// X3_TIPO
		1,;														// X3_TAMANHO
		0,;														// X3_DECIMAL
		'Cadastra Bio',;										// X3_TITULO
		'Firmar Bio',;										// X3_TITSPA
		'Sign Bio',;											// X3_TITENG
		'Cadastrar Biometria',;								// X3_DESCRIC
		'Firma Biometrica',;									// X3_DESCSPA
		'Sign Biometrics',;									// X3_DESCENG
		'@!',;													// X3_PICTURE
		'',;													// X3_VALID
		'€€€€„€€€€€€€€€€',;									// X3_USADO
		'',;													// X3_RELACAO
		'',;													// X3_F3
		1,;														// X3_NIVEL
		'„€',;													// X3_RESERV
		'',;													// X3_CHECK
		'',;													// X3_TRIGGER
		'',;													// X3_PROPRI
		'N',;													// X3_BROWSE
		'',;													// X3_VISUAL
		'',;													// X3_CONTEXT
		'',;													// X3_OBRIGAT
		'',;													// X3_VLDUSER
		'0=Nao;1=Sim',;										// X3_CBOX
		'0=No;1=Si',;											// X3_CBOXSPA
		'0=No;1=Yes',;										// X3_CBOXENG
		'',;													// X3_PICTVAR
		'M->BSW_TPPOR == "1"',;								// X3_WHEN
		'',;													// X3_INIBRW
		'',;													// X3_GRPSXG
		'',;													// X3_FOLDER
		'S',;													// X3_PYME
		'',;													// X3_CONDSQL
		'',;													// X3_CHKSQL
		'N',;													// X3_IDXSRV
		'N',;													// X3_ORTOGRA
		'N',;													// X3_IDXFLD
		'',;													// X3_TELA
		'',;													// X3_AGROUP
		1;														// X3_POSLGT
		})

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

