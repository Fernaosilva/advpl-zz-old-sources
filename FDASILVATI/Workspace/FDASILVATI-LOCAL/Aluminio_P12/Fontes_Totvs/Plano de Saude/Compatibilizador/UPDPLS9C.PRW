#INCLUDE "UPDPLS1X.ch"
#INCLUDE "protheus.ch"

#DEFINE X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO '€€€€€€€€€€€€€€ '
#DEFINE X3_RESERV '€€'
#DEFINE X3_OBRIGAT 'ƒ€'
#DEFINE X3_NAOOBRIGAT 'şÀ'
#define __aCdCri09Z {"09Z","Guia Juridica - Esta guia não será submetida aos critérios de validação do sistema!"}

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

User Function UPDPLS9C()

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
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLS9C"
Private cChamado  := "SAUDE62C"
Private cRef      := "Guia Juridica"
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,") 
aadd(aSays, "e demais ajustes referentes ao REQUISITO abaixo:") 
aadd(aSays,"   Requisito: " + cChamado)
aadd(aSays,"Guia Juridica")
aadd(aSays," ")
aadd(aSays, "Atenção: efetuar backup dos dicionários e do banco de dados previamente ")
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

		DBSELECTAREA("BEA")				
		ProcRegua(8)
		
		Begin Transaction

			PLSPOSGLO(PLSINTPAD(),"09Z","Guia Juridica - Esta guia não será submetida aos critérios de validação do sistema!",,'1')
			
			IncProc(STR0018)   //"Atualizando dicionário de campos..."
			// Atualiza SX3
			cTexto += PlsAtuSX3()
	                           
			IncProc("Atualizando help de campos...")
			ProcessMessage()
			cTexto += PlsAtuHlp()
                                                                    
			// Cria a critica.
			PLSPOSGLO(PLSINTPAD(),__aCdCri09Z[1],__aCdCri09Z[2],"1")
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
		DEFINE MSDIALOG oDlg TITLE STR0030+" ["+cChamado+"]"  From 3,0 to 340,417 PIXEL  //"   FNC: "###"   Referência: "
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
LOCAL cOrdemBE1		 := ""
LOCAL cOrdemBEA		 := ""
LOCAL cOrdemBD5		 := ""
LOCAL cOrdemBE4		 := ""
LOCAL cOrdemB01		 := ""

// Pega a ultima hora.
SX3->(dbSetorder(1))
If SX3->(dbSeek("BE1"))
	While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == "BE1"
		cOrdemBE1 := SX3->X3_ORDEM
		
		SX3->(dbSkip())
	Enddo
Endif

SX3->(dbSetorder(1))
If SX3->(dbSeek("BEA"))
	While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == "BEA"
		cOrdemBEA := SX3->X3_ORDEM
		
		SX3->(dbSkip())
	Enddo
Endif
     
SX3->(dbSetorder(1))
If SX3->(dbSeek("BD5"))
	While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == "BD5"
		cOrdemBD5 := SX3->X3_ORDEM
		
		SX3->(dbSkip())
	Enddo
Endif
     
SX3->(dbSetorder(1))
If SX3->(dbSeek("BE4"))
	While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == "BE4"
		cOrdemBE4 := SX3->X3_ORDEM
		
		SX3->(dbSkip())
	Enddo
Endif
     
SX3->(dbSetorder(1))
If SX3->(dbSeek("B01"))
	While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == "B01"
		cOrdemB01 := SX3->X3_ORDEM
		
		SX3->(dbSkip())
	Enddo
Endif

SX3->(dbSetOrder(02))
If !SX3->(dbSeek("BE1_GUIJUR"))

	If !Empty(cOrdemBE1)
		cOrdemBE1 := Soma1(cOrdemBE1)
	Endif

Else
	cOrdemBE1 := SX3->X3_ORDEM
	
Endif
aAdd(aSX3,{'BE1',; 		//X3_ARQUIVO 
				cOrdemBE1,;			// X3_ORDEM
				'BE1_GUIJUR',;			// X3_CAMPO
				'C',;			// X3_TIPO
				1,;			// X3_TAMANHO
				0,;			// X3_DECIMAL
				"Guia Jurid?",;			// X3_TITULO
				"Guia Jurid?",;			// X3_TITSPA
				"Guia Jurid?",;			// X3_TITENG 
				"É uma Guia Juridica ?",;			// X3_DESCRIC
				"É uma Guia Juridica ?",;			// X3_DESCSPA
				"É uma Guia Juridica ?",;			// X3_DESCENG
				'@!',;			// X3_PICTURE
				'PLSGUIJUR("BE1_GUIJUR")',;			// X3_VALID
				'€€€€€€€€€€€€€€ ',;			// X3_USADO
				'If(Inclui,"",BEA->BEA_GUIJUR)',;			// X3_RELACAO
				'',;			// X3_F3
				1,;			// X3_NIVEL
				'€€',;			// X3_RESERV
				'',;			// X3_CHECK
				'S',;			// X3_TRIGGER
				'',;			// X3_PROPRI
				'',;			// X3_BROWSE
				'',;			// X3_VISUAL
				'V',;			// X3_CONTEXT
				'',;			// X3_OBRIGAT
				'',;			// X3_VLDUSER
				'0=Não;1=Sim',;	// X3_CBOX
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
				"Informe se é uma Guia Juridica."})  //'Filial do Sistema'

SX3->(dbSetOrder(02))
If !SX3->(dbSeek("BE1_NUMPRO"))

	If !Empty(cOrdemBE1)
		cOrdemBE1 := Soma1(cOrdemBE1)
	Endif

Else
	cOrdemBE1 := SX3->X3_ORDEM
	
Endif
aAdd(aSX3,{'BE1',; 		//X3_ARQUIVO 
				cOrdemBE1,;			// X3_ORDEM
				"BE1_NUMPRO",;			// X3_CAMPO
				'C',;			// X3_TIPO
				20,;			// X3_TAMANHO
				0,;			// X3_DECIMAL
				"Num Processo",;			// X3_TITULO
				"Num Processo",;			// X3_TITSPA
				"Num Processo",;			// X3_TITENG 
				"Numero do Processo",;			// X3_DESCRIC
				"Numero do Processo",;			// X3_DESCSPA
				"Numero do Processo",;			// X3_DESCENG
				'@!',;			// X3_PICTURE
				'',;			// X3_VALID
				'€€€€€€€€€€€€€€ ',;			// X3_USADO
				'If(Inclui,"",BEA->BEA_NUMPRO)',;			// X3_RELACAO
				'',;			// X3_F3
				1,;			// X3_NIVEL
				'€€',;			// X3_RESERV
				'',;			// X3_CHECK
				'S',;			// X3_TRIGGER
				'',;			// X3_PROPRI
				'',;			// X3_BROWSE
				'',;			// X3_VISUAL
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
				'',;			//X3_AGRUP
				"Informe o Numero do processo"})  //'Filial do Sistema'
				
SX3->(dbSetOrder(02))
If !SX3->(dbSeek('BEA_GUIJUR'))
	If !Empty(cOrdemBEA)
		cOrdemBEA := Soma1(cOrdemBEA)
	Endif
Else
	cOrdemBEA := SX3->X3_ORDEM
	
Endif
                     	
		
aAdd(aSX3,{'BEA',; 		//X3_ARQUIVO 
				cOrdemBEA,;			// X3_ORDEM
				'BEA_GUIJUR',;			// X3_CAMPO
				'C',;			// X3_TIPO
				1,;			// X3_TAMANHO
				0,;			// X3_DECIMAL
				"Guia Jurid?",;			// X3_TITULO
				"Guia Jurid?",;			// X3_TITSPA
				"Guia Jurid?",;			// X3_TITENG 
				"É uma Guia Juridica ?",;			// X3_DESCRIC
				"É uma Guia Juridica ?",;			// X3_DESCSPA
				"É uma Guia Juridica ?",;			// X3_DESCENG
				'@!',;			// X3_PICTURE
				'',;			// X3_VALID
				'€€€€€€€€€€€€€€ ',;			// X3_USADO
				'',;			// X3_RELACAO
				'',;			// X3_F3
				1,;			// X3_NIVEL
				'€€',;			// X3_RESERV
				'',;			// X3_CHECK
				'S',;			// X3_TRIGGER
				'',;			// X3_PROPRI
				'',;			// X3_BROWSE
				'',;			// X3_VISUAL
				'',;			// X3_CONTEXT
				'',;			// X3_OBRIGAT
				'',;			// X3_VLDUSER
				'0=Não;1=Sim',;	// X3_CBOX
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
				"Informe se é uma Guia Juridica."})  //'Filial do Sistema'

SX3->(dbSetOrder(02))
If !SX3->(dbSeek('BEA_NUMPRO'))
	If !Empty(cOrdemBEA)
		cOrdemBEA := Soma1(cOrdemBEA)
	Endif
Else
	cOrdemBEA := SX3->X3_ORDEM
	
Endif
                     	
		
aAdd(aSX3,{'BEA',; 		//X3_ARQUIVO 
				cOrdemBEA,;			// X3_ORDEM
				'BEA_NUMPRO',;			// X3_CAMPO
				'C',;			// X3_TIPO
				20,;			// X3_TAMANHO
				0,;			// X3_DECIMAL
				"Num Processo",;			// X3_TITULO
				"Num Processo",;			// X3_TITSPA
				"Num Processo",;			// X3_TITENG 
				"Numero do Processo",;			// X3_DESCRIC
				"Numero do Processo",;			// X3_DESCSPA
				"Numero do Processo",;			// X3_DESCENG
				'@!',;			// X3_PICTURE
				'',;			// X3_VALID
				'€€€€€€€€€€€€€€ ',;			// X3_USADO
				'',;			// X3_RELACAO
				'',;			// X3_F3
				1,;			// X3_NIVEL
				'€€',;			// X3_RESERV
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
				'1',;			// X3_FOLDER
				'S',;			// X3_PYME
				'',;			// X3_CONDSQL
				'',;			// X3_CHKSQL
				'N',;			// X3_IDXSRV
				'N',;			// X3_ORTOGRA
				'N',;			// X3_IDXFLD
				'',;			// X3_TELA
				'',;			//X3_AGRUP
				"Informe o Numero do processo"})  //'Filial do Sistema'
				
SX3->(dbSetOrder(02))
If !SX3->(dbSeek('BD5_GUIJUR'))
	If !Empty(cOrdemBD5)
		cOrdemBD5 := Soma1(cOrdemBD5)
	Endif
Else
	cOrdemBD5 := SX3->X3_ORDEM
Endif                     	

		
aAdd(aSX3,{'BD5',; 		//X3_ARQUIVO 
				cOrdemBD5,;			// X3_ORDEM
				'BD5_GUIJUR',;			// X3_CAMPO
				'C',;			// X3_TIPO
				1,;			// X3_TAMANHO
				0,;			// X3_DECIMAL
				"Guia Jurid?",;			// X3_TITULO
				"Guia Jurid?",;			// X3_TITSPA
				"Guia Jurid?",;			// X3_TITENG 
				"É uma Guia Juridica ?",;			// X3_DESCRIC
				"É uma Guia Juridica ?",;			// X3_DESCSPA
				"É uma Guia Juridica ?",;			// X3_DESCENG
				'',;			// X3_PICTURE
				'',;			// X3_VALID
				'€€€€€€€€€€€€€€ ',;			// X3_USADO
				'',;			// X3_RELACAO
				'',;			// X3_F3
				1,;			// X3_NIVEL
				'€€',;			// X3_RESERV
				'',;			// X3_CHECK
				'S',;			// X3_TRIGGER
				'',;			// X3_PROPRI
				'',;			// X3_BROWSE                    
				'',;			// X3_VISUAL
				'',;			// X3_CONTEXT
				'',;			// X3_OBRIGAT
				'',;			// X3_VLDUSER
				'0=Não;1=Sim',;	// X3_CBOX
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
				"Informe se é uma Guia Juridica."})  //'Filial do Sistema'
	                                                     
SX3->(dbSetOrder(02))
If !SX3->(dbSeek('BD5_NUMPRO'))
	If !Empty(cOrdemBD5)
		cOrdemBD5 := Soma1(cOrdemBD5)
	Endif
Else
	cOrdemBD5 := SX3->X3_ORDEM
Endif                     	

		
aAdd(aSX3,{'BD5',; 		//X3_ARQUIVO 
				cOrdemBD5,;			// X3_ORDEM
				'BD5_NUMPRO',;			// X3_CAMPO
				'C',;			// X3_TIPO
				20,;			// X3_TAMANHO
				0,;			// X3_DECIMAL
				"Num Processo",;			// X3_TITULO
				"Num Processo",;			// X3_TITSPA
				"Num Processo",;			// X3_TITENG 
				"Numero do Processo",;			// X3_DESCRIC
				"Numero do Processo",;			// X3_DESCSPA
				"Numero do Processo",;			// X3_DESCENG
				'',;			// X3_PICTURE
				'',;			// X3_VALID
				'€€€€€€€€€€€€€€ ',;			// X3_USADO
				'',;			// X3_RELACAO
				'',;			// X3_F3
				1,;			// X3_NIVEL
				'€€',;			// X3_RESERV
				'',;			// X3_CHECK
				'S',;			// X3_TRIGGER
				'',;			// X3_PROPRI
				'',;			// X3_BROWSE
				'',;			// X3_VISUAL
				'',;			// X3_CONTEXT
				'',;			// X3_OBRIGAT
				'',;			// X3_VLDUSER
				'',;	// X3_CBOX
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
				"Informe o Numero do processo"})  //'Filial do Sistema'
				
SX3->(dbSetOrder(02))
If !SX3->(dbSeek('B01_GUIJUR'))
	If !Empty(cOrdemB01)
		cOrdemB01 := Soma1(cOrdemB01)
    Endif
Else
	cOrdemB01 := SX3->X3_ORDEM	
Endif
                     	
		
aAdd(aSX3,{'B01',; 		//X3_ARQUIVO 
				cOrdemB01,;			// X3_ORDEM
				'B01_GUIJUR',;			// X3_CAMPO
				'C',;			// X3_TIPO
				1,;			// X3_TAMANHO
				0,;			// X3_DECIMAL
				"Guia Jurid?",;			// X3_TITULO
				"Guia Jurid?",;			// X3_TITSPA
				"Guia Jurid?",;			// X3_TITENG 
				"É uma Guia Juridica ?",;			// X3_DESCRIC
				"É uma Guia Juridica ?",;			// X3_DESCSPA
				"É uma Guia Juridica ?",;			// X3_DESCENG
				'@!',;			// X3_PICTURE
				'PLSGUIJUR("B01_GUIJUR")',;			// X3_VALID
				'€€€€€€€€€€€€€€ ',;			// X3_USADO
				'If(Inclui,"",BEA->BEA_GUIJUR)',;			// X3_RELACAO
				'',;			// X3_F3
				1,;			// X3_NIVEL
				'€€',;			// X3_RESERV
				'',;			// X3_CHECK
				'S',;			// X3_TRIGGER
				'',;			// X3_PROPRI
				'',;			// X3_BROWSE
				'',;			// X3_VISUAL
				'V',;			// X3_CONTEXT
				'',;			// X3_OBRIGAT
				'',;			// X3_VLDUSER
				'0=Não;1=Sim',;	// X3_CBOX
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
				"Informe se é uma Guia Juridica"})  //'Filial do Sistema'

SX3->(dbSetOrder(02))
If !SX3->(dbSeek('B01_NUMPRO'))
	If !Empty(cOrdemB01)
		cOrdemB01 := Soma1(cOrdemB01)
    Endif
Else
	cOrdemB01 := SX3->X3_ORDEM	
Endif
                     	
		
aAdd(aSX3,{'B01',; 		//X3_ARQUIVO 
				cOrdemB01,;			// X3_ORDEM
				'B01_NUMPRO',;			// X3_CAMPO
				'C',;			// X3_TIPO
				20,;			// X3_TAMANHO
				0,;			// X3_DECIMAL
				"Num Processo",;			// X3_TITULO
				"Num Processo",;			// X3_TITSPA
				"Num Processo",;			// X3_TITENG 
				"Numero do Processo",;			// X3_DESCRIC
				"Numero do Processo",;			// X3_DESCSPA
				"Numero do Processo",;			// X3_DESCENG
				'',;			// X3_PICTURE
				'',;			// X3_VALID
				'€€€€€€€€€€€€€€ ',;			// X3_USADO
				'If(Inclui,"",BEA->BEA_NUMPRO)',;			// X3_RELACAO
				'',;			// X3_F3
				1,;			// X3_NIVEL
				'€€',;			// X3_RESERV
				'',;			// X3_CHECK
				'S',;			// X3_TRIGGER
				'',;			// X3_PROPRI
				'',;			// X3_BROWSE
				'',;			// X3_VISUAL
				'V',;			// X3_CONTEXT
				'',;			// X3_OBRIGAT
				'',;			// X3_VLDUSER
				'',;	// X3_CBOX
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
				"Informe o Numero do processo"})  //'Filial do Sistema'
				                                                         
SX3->(dbSetOrder(02))
If !SX3->(dbSeek('BE4_GUIJUR'))
	If !Empty(cOrdemBE4)
		cOrdemBE4 := Soma1(cOrdemBE4)
    Endif
Else
	cOrdemBE4 := SX3->X3_ORDEM	
Endif
                     	
		
aAdd(aSX3,{'BE4',; 		//X3_ARQUIVO 
				cOrdemBE4,;			// X3_ORDEM
				'BE4_GUIJUR',;			// X3_CAMPO
				'C',;			// X3_TIPO
				1,;			// X3_TAMANHO
				0,;			// X3_DECIMAL
				"Guia Jurid?",;			// X3_TITULO
				"Guia Jurid?",;			// X3_TITSPA
				"Guia Jurid?",;			// X3_TITENG 
				"É uma Guia Juridica ?",;			// X3_DESCRIC
				"É uma Guia Juridica ?",;			// X3_DESCSPA
				"É uma Guia Juridica ?",;			// X3_DESCENG
				'',;			// X3_PICTURE
				'PLSGUIJUR("BE4_GUIJUR")',;			// X3_VALID
				'€€€€€€€€€€€€€€ ',;			// X3_USADO
				'',;			// X3_RELACAO
				'',;			// X3_F3
				1,;			// X3_NIVEL
				'€€',;			// X3_RESERV
				'',;			// X3_CHECK
				'S',;			// X3_TRIGGER
				'',;			// X3_PROPRI
				'',;			// X3_BROWSE
				'',;			// X3_VISUAL
				'',;			// X3_CONTEXT
				'',;			// X3_OBRIGAT
				'',;			// X3_VLDUSER
				'0=Não;1=Sim',;	// X3_CBOX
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
				"Informe se é uma Guia Juridica?"})  //'Filial do Sistema'
				
SX3->(dbSetOrder(02))
If !SX3->(dbSeek('BE4_NUMPRO'))
	If !Empty(cOrdemBE4)
		cOrdemBE4 := Soma1(cOrdemBE4)
    Endif
Else
	cOrdemBE4 := SX3->X3_ORDEM	
Endif
                     	
		
aAdd(aSX3,{'BE4',; 		//X3_ARQUIVO 
				cOrdemBE4,;			// X3_ORDEM
				'BE4_NUMPRO',;			// X3_CAMPO
				'C',;			// X3_TIPO
				20,;			// X3_TAMANHO
				0,;			// X3_DECIMAL
				"Num Processo",;			// X3_TITULO
				"Num Processo",;			// X3_TITSPA
				"Num Processo",;			// X3_TITENG 
				"Numero do Processo",;			// X3_DESCRIC
				"Numero do Processo",;			// X3_DESCSPA
				"Numero do Processo",;			// X3_DESCENG
				'',;			// X3_PICTURE
				'',;			// X3_VALID
				'€€€€€€€€€€€€€€ ',;			// X3_USADO
				'',;			// X3_RELACAO
				'',;			// X3_F3
				1,;			// X3_NIVEL
				'€€',;			// X3_RESERV
				'',;			// X3_CHECK
				'S',;			// X3_TRIGGER
				'',;			// X3_PROPRI
				'',;			// X3_BROWSE
				'',;			// X3_VISUAL
				'',;			// X3_CONTEXT
				'',;			// X3_OBRIGAT
				'',;			// X3_VLDUSER
				'',;	// X3_CBOX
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
				"Informe o Numero do processo"})  //'Filial do Sistema'
				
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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDPLSZX  ºAutor  ³Microsiga           º Data ³  12/25/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuHlp()
Local cTexto := ''

PutHelp("PPLSGUIJUR",{"É obrigatório informar o numero do"," processo na guia juridica"}, {},{},.T.)
PutHelp("SPLSGUIJUR",{"Preencha o campo Num. Processo. ",""}, {},{},.T.)
                                                                        
PutHelp("PPLSGUIJU1",{"A critica de Guia Juridica esta ","desativada: as regras da guia juridica ","não serão consideradas."}, {},{},.T.)
PutHelp("SPLSGUIJU1",{"Ative a critica no cadastro de ","Motivos de Critica."}, {},{},.T.)

Return cTexto