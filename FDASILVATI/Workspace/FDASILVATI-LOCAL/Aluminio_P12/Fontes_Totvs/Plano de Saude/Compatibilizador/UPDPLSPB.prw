#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDPLSPB.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )
#DEFINE X3_OBRIGAT	'€'
#DEFINE X3_NAOUSADO 	'€€€€€€€€€€€€€€€'
#DEFINE X3_USADO 	 	'€€€€€€€€€€€€€€ '

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSBQ()³ Autor ³ Microsiga             ³ Data ³ 11.05.10 ³±±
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

User Function UPDPLSPB()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F.
Private nModulo 	:= 33 // modulo SIGAHSP
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLSPB"
Private cChamado  := "002633"
Private cRef      := ""
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")
aadd(aSays, "e demais ajustes referentes ao chamado abaixo:")
aadd(aSays,"   Requisito: " + cChamado)
aadd(aSays,"Processo de Reembolso no Portal do beneficiario")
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
If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?", {"Sim","Não"}) == 1  //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
		Processa({||UpdEmp(aRecnoSM0,lOpen)},"Processando","Aguarde , processando preparação dos arquivos",.F.)  //"Processando"###"Aguarde , processando preparação dos arquivos"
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
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|" //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""


ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")  //"Verificando integridade dos dicionários...."

If lOpen

	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		dbSelectArea("SM0")
		dbGotop()
		SM0->(dbGoto(aRecnoSM0[nI,9]))

		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		EndIf

		lSel:=.T.
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		cCodigo := SM0->M0_CODIGO
		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0025 + aRecnoSM0[nI][2]+CHR(13)+CHR(10) //"Grupo Empresa: "

		ProcRegua(8)

		Begin Transaction

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX2         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc('Dicionário de tabelas - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...')
			ProcessMessage()
			cTexto += PlsAtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX3         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc('Dicionário de camops - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...')
			ProcessMessage()
			cTexto += PLSAtuSX3()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SXB         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( 'Dicionário de consulta padrão - ' + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de consultas padrão"
			cTexto += FSAtuSXB( )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SIX         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc('Dicionário de indices - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...')
			ProcessMessage()
			cTexto += PLSAtuSIX()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX6         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc('Dicionário de parametros - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...')
			ProcessMessage()
			cTexto += FSAtuSX6()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX6         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc('Dicionário de Gatilhos - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...')
			ProcessMessage()
			cTexto += PLSAtuSX7()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário help        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FSAtuHlp()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX1         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc('Dicionário de camops - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...')
			ProcessMessage()
			cTexto += PLSAtuSX1()

		End Transaction

		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc("Atualização concluída." +"["+aArqUpd[nx]+"]")  //"Atualização concluída."
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : " + aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela." ,{"Continuar"},2)   //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : " +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX

		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI

	If lOpen

		cTexto 	:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto  //"Log da atualizacao "

		If !lSel
			cTexto+= "Não foram selecionadas nenhuma empresa para Atualização"  //"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)

		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE "Chamado"+" ["+cChamado+"]"  From 3,0 to 340,417 PIXEL  //"   FNC: "###"   Referência: "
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
	Aviso( "Compatibilizador de Dicionários x Banco de dados", "Atenção: Não foi possível abrir o arquivo de empresas!", { "Ok" }, 2 ) //"Compatibilizador de Dicionários x Banco de dados"###"Atenção: Não foi possível abrir o arquivo de empresas!"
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
Local cTitulo  := "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" )
Local oChk     := Nil
Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},"Atualizando estruturas. Aguarde... [","Atenção!",.F.)}  //"Atualizando estruturas. Aguarde... ["###"Atenção!"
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
		Aviso( cTitulo, "Não existe bancos a consultar", {"Ok"} ) //"Não existe bancos a consultar"
		Return
	Endif

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL

	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
	" ","Grupo Emp","Descrição","Código","Empresa","Unidade","Filial","Descrição","Recno" ;  //"Grupo Emp"###"Descrição"###"Código"###"Empresa"###"Unidade"###"Filial"###"Descrição"###"Recno"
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


	@ 110,10 CHECKBOX oChk VAR lChk PROMPT  "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ;  //"Marca/Desmarca"
	ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())

	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX6 º Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX6 - Parâmetros    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX6 - V.3.0                                           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX6()
Local aSX6      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local cAlias    := ''
Local cTexto    := 'Inicio da Atualizacao do SX6' + CRLF + CRLF
Local lReclock  := .T.
Local lContinua := .T.

aEstrut := { 'X6_FIL'    , 'X6_VAR'  , 'X6_TIPO'   , 'X6_DESCRIC', 'X6_DSCSPA' , 'X6_DSCENG' , 'X6_DESC1'  , 'X6_DSCSPA1',;
             'X6_DSCENG1', 'X6_DESC2', 'X6_DSCSPA2', 'X6_DSCENG2', 'X6_CONTEUD', 'X6_CONTSPA', 'X6_CONTENG', 'X6_PROPRI' }

DbSelectarea("SX6")
SX6->( DbSetOrder(1) )

If !SX6->(MsSeek(xFilial("SX6")+"MV_CDPBEN",.T.))

	aAdd(aSX6,{xFilial("SX6"),;												// Filial
			"MV_CDPBEN",;				   									// Var
			"C",;															// Tipo
			"Codigo do direito padrao para inclusao automatica ",; 	// Desc Portugues
			"",;															// Desc Espanhol
			"",;						   									// Desc Ingles
			" de login de beneficiarios no portal",;					// Desc1 Portugues
			"",;						   									// Desc1 Espanhol
			"",;						   									// Desc1 Ingles
			"",;						   									// Desc2 Portugues
			"",;						   									// Desc2 Espanhol
			"",;						   									// Desc2 Ingles
			"",;															// Conteudo Portugues
			"",;						   									// Conteudo Espanhol
			"",;						   									// Conteudo Ingles
			"S" })						   									// Proprietario
EndIf

If !SX6->(MsSeek(xFilial("SX6")+"MV_PILOGAU",.T.))

	aAdd(aSX6,{xFilial("SX6"),;												// Filial
			"MV_PILOGAU",;				   									// Var
			"L",;															// Tipo
			"Informe se a confirmação do cadastro (familia/usr) ira ",; 	// Desc Portugues
			"",;															// Desc Espanhol
			"",;						   									// Desc Ingles
			"criar login no portal (Benef com permissao solic. reemb)",;					// Desc1 Portugues
			"",;						   									// Desc1 Espanhol
			"",;						   									// Desc1 Ingles
			"",;						   									// Desc2 Portugues
			"",;						   									// Desc2 Espanhol
			"",;						   									// Desc2 Ingles
			".F.",;														// Conteudo Portugues
			".F.",;					   									// Conteudo Espanhol
			".F.",;					   									// Conteudo Ingles
			"S" })						   									// Proprietario
EndIf

If !SX6->(MsSeek(xFilial("SX6")+"MV_MSGREMB",.T.))

	aAdd(aSX6,{xFilial("SX6"),;												// Filial
			"MV_MSGREMB",;				   									// Var
			"C",;															// Tipo
			"Digite uma mensagem que sera visualizada no relato",; 	// Desc Portugues
			"",;															// Desc Espanhol
			"",;						   									// Desc Ingles
			"rio de reembolso do portal do beneficiario. A mens",;					// Desc1 Portugues
			"",;						   									// Desc1 Espanhol
			"",;						   									// Desc1 Ingles
			"agem deve conter no maximo 130 caracteres.        ",;	// Desc2 Portugues
			"",;						   									// Desc2 Espanhol
			"",;						   									// Desc2 Ingles
			"",;														// Conteudo Portugues
			"",;					   									// Conteudo Espanhol
			"",;					   									// Conteudo Ingles
			"S" })						   									// Proprietario
EndIf
//
// Atualizando dicionário
//
ProcRegua(Len( aSX6 ))

dbSelectArea( 'SX6' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX6 )
	lContinua := .T.
	lReclock  := .T.

	If SX6->( dbSeek( PadR( aSX6[nI][1], 2 ) + PadR( aSX6[nI][2], Len( SX6->X6_VAR) ) ) )
		lReclock  := .F.

		If StrTran( SX6->X6_CONTEUD, ' ', '' ) <> StrTran( aSX6[nI][13], ' ', '' )
			lContinua :=  ApMsgNoYes( 'O parâmetro ' + aSX6[nI][2] + ' está com o conteúdo' + CRLF + ;
			'[' + RTrim( StrTran( SX6->X6_CONTEUD, ' ', '' ) ) + ']' + CRLF + ;
			', que é será substituido pelo NOVO conteúdo ' + CRLF + ;
			'[' + RTrim( StrTran( aSX6[nI][13]   , ' ', ''  ) ) + ']' + CRLF + ;
			'Deseja substituir ? ', 'Confirmar substituição de conteúdo' )

			If lContinua
				cTexto += 'Foi alterado o parâmetro ' + aSX6[nI][1] + aSX6[nI][2] + ' de [' + ;
				AllTrim( SX6->X6_CONTEUD ) + ']' + ' para [' + AllTrim( aSX6[nI][13] ) + ']' + CRLF
			EndIf

		Else
			lContinua := .F.
		EndIf

	Else
		cTexto += 'Foi incluído o parâmetro ' + aSX6[nI][1] + aSX6[nI][2] + ' Conteúdo [' + AllTrim( aSX6[nI][13] ) + ']'+ CRLF

	EndIf

	If lContinua

		If !( aSX6[nI][1] $ cAlias )
			cAlias += aSX6[nI][1] + '/'
		EndIf

		RecLock( 'SX6', .T. )
		For nJ := 1 To Len( aSX6[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX6[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		IncProc('Atualizando Arquivos (SX6)...')

	EndIf

Next nI

cTexto += CRLF + 'Final da Atualizacao do SX6' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³PLSAtuSX3 º Autor ³ Microsiga          º Data ³  22/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ PLsAtuSX3                                                  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX3()
Local aSX3      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )
Local cAlias    := ''
Local cAliasAtu := ''
Local lChumbs	:= .T.
Local cTexto    := 'Inicio da Atualizacao do SX3' + CRLF + CRLF
Local cOrdem    := ""

aEstrut := { 	'X3_ARQUIVO', 'X3_ORDEM'  , 'X3_CAMPO'  , 'X3_TIPO'   , 'X3_TAMANHO', 'X3_DECIMAL', ;
				'X3_TITULO' , 'X3_TITSPA' , 'X3_TITENG' , 'X3_DESCRIC', 'X3_DESCSPA', 'X3_DESCENG', ;
				'X3_PICTURE', 'X3_VALID'  , 'X3_USADO'  , 'X3_RELACAO', 'X3_F3'     , 'X3_NIVEL'  , ;
				'X3_RESERV' , 'X3_CHECK'  , 'X3_TRIGGER', 'X3_PROPRI' , 'X3_BROWSE' , 'X3_VISUAL' , ;
				'X3_CONTEXT', 'X3_OBRIGAT', 'X3_VLDUSER', 'X3_CBOX'   , 'X3_CBOXSPA', 'X3_CBOXENG', ;
				'X3_PICTVAR', 'X3_WHEN'   , 'X3_INIBRW' , 'X3_GRPSXG' , 'X3_FOLDER' , 'X3_PYME'   }

SX3->(DbSetOrder(1))
SX3->(MsSeek("BA3"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BA3"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf
AADD(aSX3,{;
						"BA3"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BA3_REEWEB" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Reemb Portal?",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Sol.Reemb.Portal Ben?",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"VlReemWeb()",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"'0'",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=Sim;0=Nao",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"9",;              //X3_FOLDER
						" "})              //X3_PYME


cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"BA3"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BA3_TIPPGO" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tipo Pag.",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Tipo pagamento",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€  ",;         //X3_USADO
						"'1'",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						X3_OBRIGAT,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"0=Fatura; 1=Financeiro",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						""})              //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"BA3"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BA3_UNDORG" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Und. Organ.",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Unidade Organizacional",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"ExistCpo('BBZ', M->BA3_UNDORG, 1)",;  //X3_VALID
						"€€€€€€€€€€€€€€  ",;         //X3_USADO
						"",;          //X3_RELACAO
						"BBZ",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						" ",;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"1",;              //X3_FOLDER
						""})              //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("BR8"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BR8"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf
AADD(aSX3,{;
						"BR8"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BR8_EXPBEN" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Portal Benef.?",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Exibe no portal Benef?",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=Sim;0=Nao",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						" ",;              //X3_FOLDER
						" "})              //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("BK6"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BK6"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{;
						"BK6"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BK6_MUNCR" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						7           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Municipio",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Municipio da Rede",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"Vazio() ",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;                         //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("BI3"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BI3"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{;
						"BI3"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BI3_MXDRMB" ,;      //X3_CAMPO
						"N"          ,;      //X3_TIPO
						3           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Dias Reemb",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Nro Dias Tolerancia",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"999",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"4",;              //X3_FOLDER
						""})              //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("BOW"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BOW"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

aAdd( aSX3, { ;
	'BOW'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'BOW_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status'																, ; //X3_TITULO
	'Estatus'																, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Status'																, ; //X3_DESCRIC
	'Estatus'																, ; //X3_DESCSPA
	'Status'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Solicitado (Portal);1=Protocolado;2=Em analise;3=Deferido;4=Indeferido;5=Em digitação;6=Lib. financeiro;7=Não lib. financeiro;8=Glosado;9=Auditoria', ; //X3_CBOX
	'0=Solicitado (Portal);1=Protocolado;2=Em analise;3=Deferido;4=Indeferido;5=Em digitação;6=Lib. financeiro;7=Não lib. financeiro;8=Glosado;9=Auditoria', ; //X3_CBOXSPA
	'0=Solicitado (Portal);1=Protocolado;2=Em analise;3=Deferido;4=Indeferido;5=Em digitação;6=Lib. financeiro;7=Não lib. financeiro;8=Glosado;9=Auditoria', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'!INCLUI .AND. BOW->BOW_STATUS $ " ,0,1,2,3,4"'							, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("BOW"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BOW"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

aAdd( aSX3, { ;
	'BOW'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BOW_VLRREE'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	16																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Val. Reemb.'																, ; //X3_TITULO
	'Val. Reemb.'																, ; //X3_TITSPA
	'Val. Reemb.'																, ; //X3_TITENG
	'Valor reembolsado'																, ; //X3_DESCRIC
	'Valor reembolsado'																, ; //X3_DESCSPA
	'Valor reembolsado'																, ; //X3_DESCENG
	'@E 9,999,999,999,999.99'											, ; //X3_PICTURE
	'Positivo()'  														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'0'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("BOW"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BOW"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

aAdd( aSX3, { ;
	'BOW'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BOW_TELCON'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tel. Cont.'																, ; //X3_TITULO
	'Tel. Cont.'																, ; //X3_TITSPA
	'Tel. Cont.'																, ; //X3_TITENG
	'Telefone de Contato'																, ; //X3_DESCRIC
	'Telefone de Contato'																, ; //X3_DESCSPA
	'Telefone de Contato'																, ; //X3_DESCENG
	'@E 99999999999'											, ; //X3_PICTURE
	''		  														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("BOW"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BOW"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

aAdd( aSX3, { ;
	'BOW'																	, ; //X3_ARQUIVO
	cOrdem 																, ; //X3_ORDEM
	'BOW_MOTIND'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	254																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Mot. Indefe.'														, ; //X3_TITULO
	'Mot. Indefe.'														, ; //X3_TITSPA
	'Mot. Indefe.'														, ; //X3_TITENG
	'Motivo Indeferido' 													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO,
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->BOW_STATUS $ '4'"											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BOW'																	, ; //X3_ARQUIVO
	'60'																	, ; //X3_ORDEM
	'BOW_OBS'																, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Obs'																	, ; //X3_TITULO
	'Obs'																	, ; //X3_TITSPA
	'Obs'																	, ; //X3_TITENG
	''																		, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("BOW"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BOW"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

aAdd( aSX3, { ;
	'BOW'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BOW_FORNEC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fornec.'																	, ; //X3_TITULO
	'Fornec.'																	, ; //X3_TITSPA
	'Fornec.'																	, ; //X3_TITENG
	'Fornecedor'																		, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("BOW"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BOW"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

aAdd( aSX3, { ;
	'BOW'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BOW_PARCE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Parcela'																	, ; //X3_TITULO
	'Parcela'																	, ; //X3_TITSPA
	'Parcela'																	, ; //X3_TITENG
	'Parcela'																		, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_NAOUSADO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("B44"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B44"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

aAdd( aSX3, { ;
	'B44'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B44_IDMARK'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	01																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Id. Selecao'																	, ; //X3_TITULO
	'Id. Selecao'																	, ; //X3_TITSPA
	'Id. Selecao'																	, ; //X3_TITENG
	'Identificador de Selecao'														, ; //X3_DESCRIC
	'Identificador de Selecao'														, ; //X3_DESCSPA
	'Identificador de Selecao'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

	aAdd( aSX3, { ;
	'B44'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B44_STATUS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	01																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status      '																	, ; //X3_TITULO
	'Status      '																	, ; //X3_TITSPA
	'Status      '																	, ; //X3_TITENG
	'Status      '																		, ; //X3_DESCRIC
	'Status      '																		, ; //X3_DESCSPA
	'Status      '																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO																, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	01																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Aguardando finalizacao atendimento;2=Autorizada;3=Nao Autorizada;4=Autorizada Parcialmente;5=Aguardando Liq. Titulo a Pagar', ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B44'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B44_DATRMB'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dat. reemb.'																, ; //X3_TITULO
	'Dat. reemb.'																, ; //X3_TITSPA
	'Dat. reemb.'																, ; //X3_TITENG
	'Data de reenbolso'																, ; //X3_DESCRIC
	'Data de reenbolso'																, ; //X3_DESCSPA
	'Data de reenbolso'																, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''  																	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B1N'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B1N_IMGSTA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Lgd'																, ; //X3_TITULO
	'Lgd'																, ; //X3_TITSPA
	'Lgd'																, ; //X3_TITENG
	'Legenda'																, ; //X3_DESCRIC
	'Legenda'																, ; //X3_DESCSPA
	'Legenda'																, ; //X3_DESCENG
	'@BMP'											, ; //X3_PICTURE
	''  														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"ENABLE"'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B1N'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B1N_UNICON'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Unidade Cons'																, ; //X3_TITULO
	'Unidade Cons'																, ; //X3_TITSPA
	'Unidade Cons'																, ; //X3_TITENG
	'Unidade de Consumo'																, ; //X3_DESCRIC
	'Unidade de Consumo'																, ; //X3_DESCSPA
	'Unidade de Consumo'																, ; //X3_DESCENG
	''											, ; //X3_PICTURE
	''  														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("B1N"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B1N"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

aAdd( aSX3, { ;
	'B1N'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B1N_VLRREE'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	16																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Val. Reemb.'																, ; //X3_TITULO
	'Val. Reemb.'																, ; //X3_TITSPA
	'Val. Reemb.'																, ; //X3_TITENG
	'Valor reembolsado'																, ; //X3_DESCRIC
	'Valor reembolsado'																, ; //X3_DESCSPA
	'Valor reembolsado'																, ; //X3_DESCENG
	'@E 9,999,999,999,999.99'											, ; //X3_PICTURE
	'Positivo()'  														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'0'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"BI3"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BI3_VMIRMB" ,;      //X3_CAMPO
						"N"          ,;      //X3_TIPO
						16           ,;     //X3_TAMANHO
						2           ,;        //X3_DECIMAL
						"$ Min Reemb",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Val. Min. Acum. Reemb.",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@E 9,999,999,999,999.99",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"",;  //X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"4",;              //X3_FOLDER
						""})              //X3_PYME


AADD(aSX3,{"B7D",;
			"01",;
			"B7D_FILIAL",;
			"C",;
			02,;
			00,;
			"Filial      ",;
			"Sucursal    ",;
			"Branch      ",;
			"Filial do Sistema        ",;
			"Sucursal                 ",;
			"Branch of the System     ",;
			"@!                                           ",;
			"",;
			"€€€€€€€€€€€€€€€",;
			"",;
			"",;
			01,;
			"şÀ",;
			" ",;
			" ",;
			"U",;
			"N",;
			"V",;
			" ",;
			" ",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"033",;
			" ",;
			" "})



AADD(aSX3,{"B7D",;
			"2",;
			"B7D_CODREC",;
			"C",;
			06,;
			00,;
			"cod. receita",;
			"cod. receita",;
			"cod. receita",;
			"codigo da receita        ",;
			"codigo da receita        ",;
			"codigo da receita        ",;
			"",;
			"",;
			"€€€€€€€€€€€€€€",;
			"",;
			"",;
			01,;
			"şÀ",;
			" ",;
			" ",;
			"S",;
			"N",;
			"V",;
			"R",;
			" ",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			""})			

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{"BBS",;
			"01",;
			"BBS_FILIAL",;
			"C",;
			08,;
			00,;
			"Filial      ",;
			"Sucursal    ",;
			"Branch      ",;
			"Filial do Sistema        ",;
			"Sucursal                 ",;
			"Branch of the System     ",;
			"@!                                           ",;
			"",;
			"€€€€€€€€€€€€€€€",;
			"",;
			"",;
			01,;
			"şÀ",;
			" ",;
			" ",;
			"U",;
			"N",;
			" ",;
			" ",;
			" ",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"033",;
			" ",;
			" "})


cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"BBS"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBS_COD" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						2           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Codigo",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cóodigo",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"NEXTNUMERO('BBS',1,'BBS_COD',.T., '01')",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"BBS"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBS_DESCRI" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						20           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Descricao",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Descrição",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						X3_OBRIGAT,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'BOW'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BOW_CODREF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Rede Nao Ref'															, ; //X3_TITULO
	'Rede Nao Ref'															, ; //X3_TITSPA
	'Rede Nao Ref'															, ; //X3_TITENG
	'Rede Nao Referenciada.'												, ; //X3_DESCRIC
	'Rede Nao Referenciada.'												, ; //X3_DESCSPA
	'Rede Nao Referenciada.'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("BK6",,3).And. PLSBOWNR()'									, ; //X3_VALID
	Chr(199) + Chr(199) + Chr(199) + Chr(199) + Chr(199) + ;
	Chr(199) + Chr(199) + Chr(199) + Chr(199) + Chr(199) + ;
	Chr(199) + Chr(199) + Chr(199) + Chr(199) + Chr(225)					, ; //X3_USADO
	'If(Inclui,"",BOW->BOW_CODREF)'											, ; //X3_RELACAO
	'BK6RMB'																, ; //X3_F3
	1																		, ; //X3_NIVEL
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
	'Inclui'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'BOW'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'BOW_PGMTO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	35																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Pagamento   '															, ; //X3_TITULO
	'Pagamento   '															, ; //X3_TITSPA
	'Pagamento   '															, ; //X3_TITENG
	'data Pagamento'														, ; //X3_DESCRIC
	'data Pagamento'												, ; //X3_DESCSPA
	'data Pagamento'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																, ; //X3_VALID
	Chr(199) + Chr(199) + Chr(199) + Chr(199) + Chr(199) + ;
	Chr(199) + Chr(199) + Chr(199) + Chr(199) + Chr(199) + ;
	Chr(199) + Chr(199) + Chr(199) + Chr(199) + Chr(225)					, ; //X3_USADO
	''															, ; //X3_RELACAO
	''																, ; //X3_F3
	1																		, ; //X3_NIVEL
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

//
//B45
//

aAdd( aSX3, { ;
	'B45'																	, ; //X3_ARQUIVO
	7																	, ; //X3_ORDEM
	'B45_CODREF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Rede Nao Ref'															, ; //X3_TITULO
	'Rede Nao Ref'															, ; //X3_TITSPA
	'Rede Nao Ref'															, ; //X3_TITENG
	'Rede Nao Referenciada.'												, ; //X3_DESCRIC
	'Rede Nao Referenciada.'												, ; //X3_DESCSPA
	'Rede Nao Referenciada.'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	"€€€€€€€€€€€€€€ "														, ; //X3_USADO
	'IF(INCLUI,"",B45->B45_CODREF)'											, ; //X3_RELACAO
	'BK6RMB'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'PLSB44PR()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B45'																	, ; //X3_ARQUIVO
	8																	, ; //X3_ORDEM
	'B45_NOMREF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	35																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome RDA    '															, ; //X3_TITULO
	'Nome RDA    '															, ; //X3_TITSPA
	'Nome RDA    '															, ; //X3_TITENG
	'Nome da RDA.'												, ; //X3_DESCRIC
	'Nome da RDA.'												, ; //X3_DESCSPA
	'Nome da RDA.'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																, ; //X3_VALID
	Chr(199) + Chr(199) + Chr(199) + Chr(199) + Chr(199) + ;
	Chr(199) + Chr(199) + Chr(199) + Chr(199) + Chr(199) + ;
	Chr(199) + Chr(199) + Chr(199) + Chr(199) + Chr(225)					, ; //X3_USADO
	'If(Inclui,"",Posicione("BK6",3,xFilial("BK6")+B45->B45_CODREF,"BK6_NOME"))'	, ; //X3_RELACAO
	''																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'B45'																	, ; //X3_ARQUIVO
	37																	, ; //X3_ORDEM
	'B45_VLRAPR'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	16																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr Apr Uni '															, ; //X3_TITULO
	'Vlr Apr Uni '															, ; //X3_TITSPA
	'Vlr Apr Uni '															, ; //X3_TITENG
	'Vlr Apr Uni'												, ; //X3_DESCRIC
	'Vlr Apr Uni'												, ; //X3_DESCSPA
	'Vlr Apr Uni'												, ; //X3_DESCENG
	'@E 9,999,999,999,999.99'								, ; //X3_PICTURE
	''																, ; //X3_VALID
	Chr(199) + Chr(199) + Chr(199) + Chr(199) + Chr(199) + ;
	Chr(199) + Chr(199) + Chr(199) + Chr(199) + Chr(199) + ;
	Chr(199) + Chr(199) + Chr(199) + Chr(199) + Chr(225)					, ; //X3_USADO
	''																, ; //X3_RELACAO
	''																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	X3_OBRIGAT																, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'PLSB44PR()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B45'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B45_EST'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Estado'																	, ; //X3_TITULO
	'Estado'																	, ; //X3_TITSPA
	'Estado'																	, ; //X3_TITENG
	''																		, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("SX5","12"+UPPER(M->B45_EST))'		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'M->B44_UFATE'															, ; //X3_RELACAO
	'12'																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	X3_OBRIGAT																, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'PLSB44PR()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B45'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B45_CODMUN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cd Municipio'																	, ; //X3_TITULO
	'Cd Municipio'																	, ; //X3_TITSPA
	'Cd Municipio'																	, ; //X3_TITENG
	'Codigo Municipio'																		, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("BID",UPPER(M->B45_EST+M->B45_CODMUN),4)'	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'M->B44_MUNATE'															, ; //X3_RELACAO
	'B45MUN'																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	X3_OBRIGAT																, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'PLSB44PR()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B45'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B45_DENREG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dente/Reg.  '																	, ; //X3_TITULO
	'Dente/Reg.  '																	, ; //X3_TITSPA
	'Dente/Reg.  '																	, ; //X3_TITENG
	'Dente/Reg.  '																		, ; //X3_DESCRIC
	'Dente/Reg.  '																		, ; //X3_DESCSPA
	'Dente/Reg.  '																		, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
	'VAZIO() .OR. PLSVLDODO()'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''															, ; //X3_RELACAO
	'B05PLS'																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'AlterWhen()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B45'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B45_DESREG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Den/Re  '																	, ; //X3_TITULO
	'Desc. Den/Re  '																	, ; //X3_TITSPA
	'Desc. Den/Re  '																	, ; //X3_TITENG
	'Desc. Den/Re  '																		, ; //X3_DESCRIC
	'Desc. Den/Re  '																		, ; //X3_DESCSPA
	'Desc. Den/Re  '																		, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(Inclui,"",Posicione("B05",1,xFilial("B05")+B45->B45_CODPAD+B45->B45_CODPRO+B45->B45_DENREG,"B05_DESCRI"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B45'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B45_FADENT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Face      '																	, ; //X3_TITULO
	'Face      '																	, ; //X3_TITSPA
	'Face      '																	, ; //X3_TITENG
	'Face      '																		, ; //X3_DESCRIC
	'Face      '																		, ; //X3_DESCSPA
	'Face      '																		, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
	'VAZIO() .OR. PLSVLDODO()'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''															, ; //X3_RELACAO
	'B06PLS'																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'AlterWhen()' 															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME
	
cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B45'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B45_FACDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Face '															, ; //X3_TITULO
	'Desc. Face '															, ; //X3_TITSPA
	'Desc. Face '															, ; //X3_TITENG
	'Desc. Face '															, ; //X3_DESCRIC
	'Desc. Face '															, ; //X3_DESCSPA
	'Desc. Face '															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(Inclui,"", Posicione("BYL",1,xFilial("BYL")+B45->(B45_CODPAD+B45_CODPRO+B45_DENREG),"BYL_DESFAC"))'	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B45'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B45_GRAUPA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	02																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Grau Part.  '															, ; //X3_TITULO
	'Grau Part.  '															, ; //X3_TITSPA
	'Grau Part.  '															, ; //X3_TITENG
	'Grau de Participacao      '															, ; //X3_DESCRIC
	'Grau de Participacao     '															, ; //X3_DESCSPA
	'Grau de Participacao     '															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'VAZIO() .OR. ValGRAUPA(M->B45_GRAUPA)'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'GRAUPA'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME		
//
//BBZ
//

AADD(aSX3,{"BBZ",;
			"01",;
			"BBZ_FILIAL",;
			"C",;
			08,;
			00,;
			"Filial      ",;
			"Sucursal    ",;
			"Branch      ",;
			"Filial do Sistema        ",;
			"Sucursal                 ",;
			"Branch of the System     ",;
			"@!                                           ",;
			"",;
			"€€€€€€€€€€€€€€€",;
			"",;
			"",;
			01,;
			"şÀ",;
			" ",;
			" ",;
			"U",;
			"N",;
			" ",;
			" ",;
			" ",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"033",;
			" ",;
			" "})

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"BBZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBZ_CODSEQ" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						2           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cod Sequen",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cóodigo Sequencial",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"NEXTNUMERO('BBZ',1,'BBZ_CODSEQ',.T., '01')",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"BBZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBZ_CODORG" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cod. Org.",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Cóodigo organizacional",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						X3_OBRIGAT,;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"IIF(Inclui,.T.,.F.)",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"BBZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBZ_DESCRI" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						50           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Descri. Und.",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Descrição Unidade",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						X3_OBRIGAT,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"BBZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBZ_SIGLA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						5           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Sigla Und.",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Descrição Unidade",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						X3_OBRIGAT,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"IIF(Inclui,.T.,.F.)",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM


cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"BBZ"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BBZ_DESCRI" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						50           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Descri. Und.",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Descrição Unidade",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						X3_OBRIGAT,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

//
//B14
//

AADD(aSX3,{"B14",;
			"01",;
			"B14_FILIAL",;
			"C",;
			08,;
			00,;
			"Filial      ",;
			"Sucursal    ",;
			"Branch      ",;
			"Filial do Sistema        ",;
			"Sucursal                 ",;
			"Branch of the System     ",;
			"@!                                           ",;
			"",;
			"€€€€€€€€€€€€€€€",;
			"",;
			"",;
			01,;
			"şÀ",;
			" ",;
			" ",;
			"U",;
			"N",;
			" ",;
			" ",;
			" ",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"033",;
			" ",;
			" "})

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"B14"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B14_SEQUEN" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						6           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Sequencial  ",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Sequencial  ",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"NextNumero('B14',1,'B14_SEQUEN',.F., '000001')",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						"" ,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"B14"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B14_MOTIVO" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						254           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Motivo ",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Motivo",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"NextNumero('B14',1,'B14_SEQUEN',.F., '000001')",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						X3_OBRIGAT ,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"B14"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B14_DATA" ,;      //X3_CAMPO
						"D"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"data",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"data",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"DATE()",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						"" ,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"B14"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B14_CDPROT" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"cod. Protoc.",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"codigo procotolo",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						"" ,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"B14"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B14_MATRIC" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						18           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Matric.",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Matricula",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						"" ,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"B14"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B14_CODUSR" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						6           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"codigo",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"codigo",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						"" ,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"B14"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B14_NOMUSR" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						50           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Nom. Usr.",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Nome do usuario.",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						"" ,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"B14"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B14_CODPRO" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						16           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cod. Pro.",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"codigo procedimento",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						"" ,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"B14"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B14_DESPRO" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						100          ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Desc. Pro.",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Descrição Procedimento",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						"V",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						"" ,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

//
//B1K
//

AADD(aSX3,{"B1K",;
			"01",;
			"B1K_FILIAL",;
			"C",;
			08,;
			00,;
			"Filial      ",;
			"Sucursal    ",;
			"Branch      ",;
			"Filial do Sistema        ",;
			"Sucursal                 ",;
			"Branch of the System     ",;
			"@!                                           ",;
			"",;
			"€€€€€€€€€€€€€€€",;
			"",;
			"",;
			01,;
			"şÀ",;
			" ",;
			" ",;
			"U",;
			"N",;
			" ",;
			" ",;
			" ",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"033",;
			" ",;
			" "})

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"B1K"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B1K_CODINT" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						4           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Cd Operadora",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Codigo Operadora         ",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@R !.!!!",;  //X3_PICTURE
						"PLSVLDINT(M->B1K_CODINT) .And. ExistCpo('BA0')",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"PLSINTPAD(RETCODUSR())",;          //X3_RELACAO
						"B89PLS",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						X3_OBRIGAT ,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"INCLUI",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"B1K"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B1K_ANO" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						4           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Ano",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Ano",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"M->B1K_ANO >= '1000'  .And. M->B1K_ANO <= '3000'",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						X3_OBRIGAT ,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"INCLUI",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"B1K"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B1K_MES" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						2           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Mes pag.",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"mes pagamento.",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"M->B1K_MES >= '01' .And. M->B1K_MES <= '12'",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						X3_OBRIGAT ,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"INCLUI",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"B1K"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B1K_DATINI" ,;      //X3_CAMPO
						"D"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Dat. inic.  ",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Data inicial",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"",;  //X3_PICTURE
						"",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						X3_OBRIGAT ,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"B1K"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B1K_DATFIN" ,;      //X3_CAMPO
						"D"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Data Final    ",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Data Final  ",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"",;  //X3_PICTURE
						"dtos(M->B1K_DATFIN) >= dtos(M->B1K_DATINI)",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						X3_OBRIGAT ,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
						"B1K"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"B1K_DATPRE" ,;      //X3_CAMPO
						"D"          ,;      //X3_TIPO
						8           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Dt Prv Pagto",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Data previs. Pag.",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"",;  //X3_PICTURE
						"dtos(M->B1K_DATPRE) >= dtos(M->B1K_DATFIN)",;  //X3_VALID
						"€€€€€€€€€€€€€€ ",;         //X3_USADO
						"",;          //X3_RELACAO
						"",;               //X3_F3
						0,;                     //X3_NIVEL
						"şÀ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"S",;                  // X3_BROWSE
						"A",;                 // X3_VISUAL
						"R",;                  //X3_CONTEXT
						X3_OBRIGAT ,;           //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;  				//X3_CBOX
						"",;                 //X3_CBOXSPA
						"",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"",;              //X3_FOLDER
						""})              //X3_PYM

AADD(aSX3,{"B7D","03","B7D_SEQUEN","C",03,00,"Cod Sequenc.","Cod Sequenc.","Cod Sequenc.","Cod Sequencial da Receita","Cod Sequencial da Receita","Cod Sequencial da Receita"," ","","€€€€€€€€€€€€€€ ","","  ",00,"şÀ"," "," "," ","S","V","R","€","  ","  ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B7D","04","B7D_CODPAD","C",02,00,"Codigo Tabel","Codigo Tabel","Codigo Tabel","Codigo Tabela Padrao ","Codigo Tabela Padrao ","Codigo Tabela Padrao "," ","VAZIO() .OR. PlVldB7D() .AND. PLSVLDB7D()","€€€€€€€€€€€€€€ ","  ","B41PLS",00,"şÀ"," "," "," ","S","A","R","€","  ","  ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B7D","05","B7D_CODMED","C",16,00,"Cod.Medicam.","Cod.Medicam.","Cod.Medicam.","Codigo do Medicamento  ","Codigo do Medicamento  ","Codigo do Medicamento  "," ","VAZIO() .OR. ExistCpo('BR8',RetCodPad()+M->B7D_CODMED,1) .AND. RetDesMed()","€€€€€€€€€€€€€€ ","  ","CODMED",00,"şÀ"," ","S","S","S","A","R","€","  ","  ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B7D","06","B7D_DESPRO","C",080,00,"Descri Proc   ","   ","","Descricao procedimento","","","@!","","€€€€€€€€€€€€€€ ","IF(INCLUI,'',POSICIONE('BR8',1,XFILIAL('BR8')+B7D->(B7D_CODPAD+B7D_CODMED),'BR8_DESCRI'))","      ",00,"şÀ"," ","","S","N","V","V"," ","","","","","","","",""," "," "})
AADD(aSX3,{"B7D","07","B7D_BENEFI","C",17,00,"Matr Benefic","Matr Benefic","Matr Benefic","Matricula do Beneficiario","Matricula do Beneficiario","Matricula do Beneficiario"," ","","€€€€€€€€€€€€€€ ","If(!EMPTY(B4F->B4F_MATRIC), B4F->B4F_MATRIC,'')","",00,"şÀ"," "," "," ","S","A","R","€","  ","  ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B7D","10","B7D_UNICON","C",20,00,"Unidade Cons","Unidade Cons","Unidade Cons","Unidade de Consumo ","Unidade de Consumo ","Unidade de Consumo "," ","","€€€€€€€€€€€€€€ ","","PLSUNM",00,"şÀ"," "," "," ","S","A","R"," ","","  ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B7D","11","B7D_QTDAUT","N",09,00,"Qtd Autoriz.","Qtd Autoriz.","Qtd Autoriz.","Quantiade autorizada     ","Quantiade autorizada     ","Quantiade autorizada     ","@E 999,999,999","M->B7D_QTDAUT >= 1","€€€€€€€€€€€€€€ ","1","      ",00,"şÀ"," "," "," ","S","A","R"," ","","","","","","","",""," "," "})
AADD(aSX3,{"B7D","12","B7D_QTDEXE","N",09,00,"Qtd Utiliz. ","Qtd Utiliz. ","Qtd Utiliz. ","Quantidade utilizada     ","Quantidade utilizada     ","Quantidade utilizada     ","@E 999,999,999","","€€€€€€€€€€€€€€ ","","      ",00,"şÀ"," "," "," ","S","A","R"," ","","","","","","","",""," "," "})

AADD(aSX3,{"B1N","01","B1N_FILIAL","C",02,00,"Filial  ","Sucursal  ","Branch  ","Filial do Sistema  ","Sucursal ","Branch of the System ","@! ","  ","€€€€€€€€€€€€€€€","  ","  ",01,"şÀ"," "," ","U","N","V"," "," ","  ","  ","  ","  ","  ","  ","  ","033"," "," "})
AADD(aSX3,{"B1N","02","B1N_PROTOC","C",08,00,"Num Protocol","Num Protocol","Num Protocol","Numero do Protocolo  ","Numero do Protocolo  ","Numero do Protocolo  "," ","  ","€€€€€€€€€€€€€€€","BOW->BOW_PROTOC ","  ",00,"şÀ"," "," "," ","N","V","R","€","  ","  ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B1N","03","B1N_CODPAD","C",02,00,"Cod. Tab. Pd","Cod. Tab. Pd","Cod. Tab. Pd","Cod. Tab. Pd ","Cod. Tab. Pd ","Cod. Tab. Pd "," ","PlVldB1N()  ","€€€€€€€€€€€€€€ ","GETMV('MV_PLSTBPD') ","B41PLS",00,"şÀ"," "," "," ","S","A","R","€","  ","  ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B1N","04","B1N_CODPRO","C",16,00,"Cod. Proc.  ","Cod. Proc.  ","Cod. Proc.  ","Codigo Procedimento  ","Codigo Procedimento  ","Codigo Procedimento  "," ","PlVldB1N()  ","€€€€€€€€€€€€€€ ","  ","B1NPLS",00,"şÀ"," "," "," ","S","A","R","€","  ","  ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B1N","05","B1N_DESPRO","C",50,00,"Descr Proced","Descr Proced","Descr Proced","Descricao Procedimento ","Descricao Procedimento ","Descricao Procedimento "," ","  ","€€€€€€€€€€€€€€ ","IF(INCLUI,'',POSICIONE('BR8',1,XFILIAL('BR8')+B1N->B1N_CODPAD+B1N->B1N_CODPRO,'BR8_DESCRI'))  ","  ",00,"şÀ"," "," "," ","S","V","V"," ","  ","  ","  ","  ","  ","  ","Posicione('BR8',1,xFilial('BR8')+B1N->B1N_CODTAB+B1N->B1N_CODPRO,'BR8_DESCRI')  "," "," "," "})
AADD(aSX3,{"B1N","06","B1N_VLRAPR","N",17,02,"Vlr.Apres.  ","Vlr.Apres.  ","Vlr.Apres.  ","Vlr Apresentado Pagamento","Vlr Apresentado Pagamento","Vlr Apresentado Pagamento","@E 99,999,999,999,999.99 ","  ","€€€€€€€€€€€€€€ ","  ","  ",00,"şÀ"," "," "," ","S","A","R","€","  ","  ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B1N","07","B1N_USOCON","C",01,00,"Uso Continuo","Uso Continuo","Uso Continuo","Medicamento Uso Continuo ","Medicamento Uso Continuo ","Medicamento Uso Continuo "," ","Pertence('01') .AND. AtCmpoB1N()","€€€€€€€€€€€€€€ ","  ","  ",00,"şÀ"," "," "," ","S","A","R",X3_OBRIGAT,"  ","0=Nao;1=Sim ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B1N","08","B1N_CODREF","C",16,00,"CPF/CNPJ NRF","CPF/CNPJ NRF","CPF/CNPJ NRF","Rda Nao Referenciada ","Rda Nao Referenciada ","Rda Nao Referenciada "," ","VAZIO() .OR. BK6->(ExistCpo('BK6',M->B1N_CODREF,4))","€€€€€€€€€€€€€€ ","IF(INCLUI,'',B1N->B1N_CODREF) ","BK6RMB",00,"şÀ"," ","S","S","S","A","R",X3_OBRIGAT,"  ","  ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B1N","09","B1N_NOMREF","C",35,00,"Nome RDA  ","Nome RDA  ","Nome RDA  ","Nome da Rede Nao Refer.  ","Nome da Rede Nao Refer.  ","Nome da Rede Nao Refer.  "," ","","€€€€€€€€€€€€€€ ","  ","  ",00,"şÀ"," "," "," ","S","V","R",X3_OBRIGAT,"  ","  ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B1N","10","B1N_TIPDOC","C",25,00,"Tipo Doc.","Tipo Documento  ","Tipo Documento","Tipo de documento  ","Tipo de documento","Tipo de Documento"," ","VAZIO() .OR. ExistCpo('BBS',M->B1N_TIPDOC,2)","€€€€€€€€€€€€€€ ","  ","PLSB1N()",00,"şÀ"," "," "," ","S","A","R",X3_OBRIGAT,"  "," ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B1N","11","B1N_NUMDOC","C",20,00,"Numero Doc  ","Numero Doc  ","Numero Doc  ","Numero Documento Fiscal  ","Numero Documento Fiscal  ","Numero Documento Fiscal  "," ","Vazio() .OR. M->B1N_DATDOC <= dDataBase ","€€€€€€€€€€€€€€ ","  ","  ",00,"şÀ"," "," "," ","S","A","R",X3_OBRIGAT,"  ","  ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B1N","12","B1N_DATDOC","D",08,00,"Data Documen","Data Documen","Data Documen","Data do documento fiscal ","Data do documento fiscal ","Data do documento fiscal "," ","  ","€€€€€€€€€€€€€€ ","  ","  ",00,"şÀ"," "," "," ","S","A","R",X3_OBRIGAT,"  ","  ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B1N","13","B1N_SEQUEN","C",03,00,"Sequencial  ","Sequencial  ","Sequencial  ","Num. Sequencial  ","Num. Sequencial  ","Num. Sequencial  "," ","  ","€€€€€€€€€€€€€€ ","PLS001ASEQ()  ","  ",00,"şÀ"," "," "," ","S","V","R","€","  ","  ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B1N","14","B1N_QTDPRO","N",03,00,"Quantidade  ","Quantidade  ","Quantidade  ","Quantidade Realizada ","Quantidade Realizada ","Quantidade Realizada ","999  ","  ","€€€€€€€€€€€€€€ ","001 ","  ",00,"şA"," "," "," ","S","A","R","€","  ","  ","  ","  ","  ","  ","  "," "," "," "})
AADD(aSX3,{"B1N","15","B1N_PROORI","C",16,00,"Proc. Origem","Proc. Origem","Proc. Origem","Proc. Incluido Ben ","Proc. Incluido Ben ","Proc. Incluido Ben "," ","  ","€€€€€€€€€€€€€€ ","  ","  ",00,"şA"," "," "," ","S","V","R"," ","  ","  ","  ","  ","  ","  ","  "," "," "," "})

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B1N'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B1N_MATRIC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	17																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Matric. Ben.'															, ; //X3_TITULO
	'Matric. Ben.'															, ; //X3_TITSPA
	'Matric. Ben.'															, ; //X3_TITENG
	'Matricula beneficiario  '												, ; //X3_DESCRIC
	'Matricula beneficiario  '												, ; //X3_DESCSPA
	'Matricula beneficiario  '												, ; //X3_DESCENG
	'@!!!!.!!!!.!!!!!!.!!-!'												, ; //X3_PICTURE
	'VAZIO() .OR. BA1->(ExistCpo("BA1",M->B1N_MATRIC,2)) .AND. AtCmpoB1N()'	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'PLSNOB'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME


cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B1N'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B1N_NOMEBE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Benefi.'															, ; //X3_TITULO
	'Nome Benefi.'															, ; //X3_TITSPA
	'Nome Benefi.'															, ; //X3_TITENG
	'Nome beneficiario        '												, ; //X3_DESCRIC
	'Nome beneficiario        '												, ; //X3_DESCSPA
	'Nome beneficiario        '												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(Inclui,"", Posicione("BA1",2,xFilial("BA1")+B1N->B1N_MATRIC,"BA1_NOMUSR"))'	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B1N'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B1N_EST'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Estado'																	, ; //X3_TITULO
	'Estado'																	, ; //X3_TITSPA
	'Estado'																	, ; //X3_TITENG
	''																		, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("SX5","12"+UPPER(M->B1N_EST))'		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'M->BOW_UFATE'																		, ; //X3_RELACAO
	'12'																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	X3_OBRIGAT																, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'EMPTY(M->BOW_MUNATE)'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B1N'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B1N_CODMUN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cd Municipio'																	, ; //X3_TITULO
	'Cd Municipio'																	, ; //X3_TITSPA
	'Cd Municipio'																	, ; //X3_TITENG
	'Codigo Municipio'																		, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("BID",UPPER(M->B1N_EST+M->B1N_CODMUN),4)'	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'M->BOW_MUNATE'																		, ; //X3_RELACAO
	'B1N992'																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	X3_OBRIGAT																, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'EMPTY(M->BOW_MUNATE)'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B1N'																	, ; //X3_ARQUIVO
	'30'																	, ; //X3_ORDEM
	'B1N_DESMUN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Munic'															, ; //X3_TITULO
	'Desc Munic'															, ; //X3_TITSPA
	'Desc Munic'															, ; //X3_TITENG
	'Desc Municipio de Atendim'												, ; //X3_DESCRIC
	'Desc Municipio de Atendim'												, ; //X3_DESCSPA
	'Desc Municipio de Atendim'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BOW'																	, ; //X3_ARQUIVO
	'28'																	, ; //X3_ORDEM
	'BOW_UFATE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'UF Atend.'																, ; //X3_TITULO
	'UF Atend.'																, ; //X3_TITSPA
	'UF Atend.'																, ; //X3_TITENG
	'Estado do Atendimento'													, ; //X3_DESCRIC
	'Estado do Atendimento'													, ; //X3_DESCSPA
	'Estado do Atendimento'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("B12",M->BOW_OPERDA+UPPER(M->BOW_UFATE),1)'		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BOW991'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'INCLUI .OR. ALTERA'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BOW'																	, ; //X3_ARQUIVO
	'29'																	, ; //X3_ORDEM
	'BOW_MUNATE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Mun. Atend.'															, ; //X3_TITULO
	'Mun. Atend.'															, ; //X3_TITSPA
	'Mun. Atend.'															, ; //X3_TITENG
	'Municipio de Atendimento'												, ; //X3_DESCRIC
	'Municipio de Atendimento'												, ; //X3_DESCSPA
	'Municipio de Atendimento'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("B13",M->BOW_OPERDA+UPPER(M->BOW_UFATE+M->BOW_MUNATE),1)', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BOW992'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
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
	'INCLUI .OR. ALTERA'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B1N'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B1N_CODREC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	06																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Receita'															, ; //X3_TITULO
	'Cod. Receita'															, ; //X3_TITSPA
	'Cod. Receita'															, ; //X3_TITENG
	'Codigo da receita        '												, ; //X3_DESCRIC
	'Codigo da receita        '												, ; //X3_DESCSPA
	'Codigo da receita        '												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'VAZIO() .OR. B4F->(ExistCpo("B4F",M->B1N_CODREC + M->B1N_MATRIC,1))'	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'PLSREC'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'M->B1N_USOCON == "1"'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B1N'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B1N_CODMED'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	16																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Medicam'															, ; //X3_TITULO
	'Cod. Medicam'															, ; //X3_TITSPA
	'Cod. Medicam'															, ; //X3_TITENG
	'codigo do medicamento    '												, ; //X3_DESCRIC
	'codigo do medicamento    '												, ; //X3_DESCSPA
	'codigo do medicamento    '												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'VAZIO() .OR. BR8->(ExistCpo("BR8",M->B1N_CODMED,3))'					, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'PLSPSM'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'M->B1N_USOCON == "1"'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B1N'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B1N_DESMED'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	80																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descr. med. '															, ; //X3_TITULO
	'Descr. med. '															, ; //X3_TITSPA
	'Descr. med. '															, ; //X3_TITENG
	'descricao do medicamento '												, ; //X3_DESCRIC
	'descricao do medicamento '												, ; //X3_DESCSPA
	'descricao do medicamento '												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(Inclui,"", Posicione("BR8",3,xFilial("BR8")+B1N->B1N_CODMED,"BR8_DESCRI"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B1N'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B1N_SEQMED'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'seq. med.   '															, ; //X3_TITULO
	'seq. med.   '															, ; //X3_TITSPA
	'seq. med.   '															, ; //X3_TITENG
	'sequencial do medicamento'												, ; //X3_DESCRIC
	'sequencial do medicamento'												, ; //X3_DESCSPA
	'sequencial do medicamento'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B1N'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B1N_QTDMED'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtd. Receita'															, ; //X3_TITULO
	'Qtd. Receita'															, ; //X3_TITSPA
	'Qtd. Receita'															, ; //X3_TITENG
	'Quantidade receita       '												, ; //X3_DESCRIC
	'Quantidade receita       '												, ; //X3_DESCSPA
	'Quantidade receita       '												, ; //X3_DESCENG
	'999'																	, ; //X3_PICTURE
	'VAZIO() .OR. M->B1N_QTDMED > 0 .AND. VldQtdMed()'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'0'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'M->B1N_USOCON == "1"'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
//B4F	
//

AADD(aSX3,{"B4F",;
			"01",;
			"B4F_FILIAL",;
			"C",;
			02,;
			00,;
			"Filial      ",;
			"Sucursal    ",;
			"Branch      ",;
			"Filial do Sistema        ",;
			"Sucursal                 ",;
			"Branch of the System     ",;
			"@!                                           ",;
			"",;
			"€€€€€€€€€€€€€€€",;
			"",;
			"",;
			01,;
			"şÀ",;
			" ",;
			" ",;
			"U",;
			"N",;
			"V",;
			" ",;
			" ",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"033",;
			" ",;
			" "})

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B4F'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B4F_CODREC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	06																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Receita'															, ; //X3_TITULO
	'Cod. Receita'															, ; //X3_TITSPA
	'Cod. Receita'															, ; //X3_TITENG
	'Codigo da receita        '												, ; //X3_DESCRIC
	'Codigo da receita        '												, ; //X3_DESCSPA
	'Codigo da receita        '												, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'NextNumero("B4F",1,"B4F_CODREC",.F., "000001")'						, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B4F'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B4F_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Des. Receita'															, ; //X3_TITULO
	'Des. Receita'															, ; //X3_TITSPA
	'Des. Receita'															, ; //X3_TITENG
	'Descricao da receita     '												, ; //X3_DESCRIC
	'Descricao da receita     '												, ; //X3_DESCSPA
	'Descricao da receita     '												, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B4F'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B4F_MATRIC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	17																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Matr Benefic'															, ; //X3_TITULO
	'Matr Benefic'															, ; //X3_TITSPA
	'Matr Benefic'															, ; //X3_TITENG
	'Matricula do Beneficiario'												, ; //X3_DESCRIC
	'Matricula do Beneficiario'												, ; //X3_DESCSPA
	'Matricula do Beneficiario'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'VAZIO() .OR. ExistCpo("BA1",M->B4F_MATRIC,2)  .AND. RetMatric()'		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'PLSB4F'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	X3_OBRIGAT																, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B4F'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B4F_NOMBEN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Beneficiario'															, ; //X3_TITULO
	'Beneficiario'															, ; //X3_TITSPA
	'Beneficiario'															, ; //X3_TITENG
	'Nome do beneficiario     '												, ; //X3_DESCRIC
	'Nome do beneficiario     '												, ; //X3_DESCSPA
	'Nome do beneficiario     '												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'If(Inclui,"", Posicione("BA1",2,xFilial("BA1")+B4F->B4F_MATRIC,"BA1_NOMUSR"))', ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B4F'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B4F_CODFAM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Familia'															, ; //X3_TITULO
	'Cod. Familia'															, ; //X3_TITSPA
	'Cod. Familia'															, ; //X3_TITENG
	'Codigo da familia        '												, ; //X3_DESCRIC
	'Codigo da familia        '												, ; //X3_DESCSPA
	'Codigo da familia        '												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B4F'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B4F_DATINI'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	08																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Inicial'															, ; //X3_TITULO
	'Data Inicial'															, ; //X3_TITSPA
	'Data Inicial'															, ; //X3_TITENG
	'Data Inicial'															, ; //X3_DESCRIC
	'Data Inicial'															, ; //X3_DESCSPA
	'Data Inicial'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'VAZIO() .OR. EMPTY(M->B4F_DATFIN) .OR. M->B4F_DATINI <= M->B4F_DATFIN' , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
	'B4F'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'B4F_DATFIN'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	08																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Final  '															, ; //X3_TITULO
	'Data Final  '															, ; //X3_TITSPA
	'Data Final  '															, ; //X3_TITENG
	'Data Final  '															, ; //X3_DESCRIC
	'Data Final  '															, ; //X3_DESCSPA
	'Data Final  '															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'VAZIO() .OR. EMPTY(M->B4F_DATINI) .OR. M->B4F_DATINI <= M->B4F_DATFIN'	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("B45"+"ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B45"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
Else
	cOrdem:= '01'
EndIf

AADD(aSX3,{"B45",cOrdem,"B45_SEQB1N","C",06,00,"Seq. Protoc","Seq. Protoc","Seq. Protoc","Sequen. do Item Protocolo","Sequen. do Item Protocolo","Sequen. do Item Protocolo"," ","","€€€€€€€€€€€€€€ ","","  ",00,"şÀ"," "," "," ","S","V","R"," ","  ","  ","  ","  ","  ","  ","  "," "," "," "})

SX3->( dbSetorder(02) )
If SX3->( dbSeek("B44_CODREF") )
 SX3->( RecLock("SX3", .F.) )
    SX3->X3_VISUAL	 := 'R'
 SX3->( MsUnlock() )
 cTexto += 'Foi alterado o campo "B44_CODREF"' + CHR(13) + CHR(10)
Endif

dbSelectArea( 'SX3' )
dbSetOrder( 2 )
cAliasAtu := ''

For nI := 1 To Len( aSX3 )

	SX3->( dbSetOrder( 2 ) )

	If !SX3->( dbSeek( PadR( aSX3[nI][3], nTamSeek ) ) )

		If !( aSX3[nI][1] $ cAlias )
			cAlias += aSX3[nI][1] + '/'
			aAdd( aArqUpd, aSX3[nI][1] )
		EndIf

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][1] <> cAliasAtu )
			cSeqAtu   := '00'
			cAliasAtu := aSX3[nI][1]

			dbSetOrder( 1 )
			SX3->( dbSeek( cAliasAtu + 'ZZ', .T. ) )
			dbSkip( -1 )

			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := X3_ORDEM
			EndIf
		EndIf

		cSeqAtu := Soma1( cSeqAtu )

		RecLock( 'SX3', .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If     nJ == 2    // Ordem
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )

			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )

			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		cTexto += 'Criado o campo ' + aSX3[nI][3] + CRLF

	Else

		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )

			//
			// Se o campo estiver diferente da estrutura
			//
			If aEstrut[nJ] == SX3->( FieldName( nJ ) ) .AND. ;
				PadR( StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ), ' ', '' ), 250 ) <> ;
				PadR( StrTran( AllToChar( aSX3[nI][nJ] )           , ' ', '' ), 250 ) .AND. ;
				AllTrim( SX3->( FieldName( nJ ) ) ) <> 'X3_ORDEM' .AND. aSX3[nI][nJ] <> NIL			//AllTrim( AllToChar( aSX3[nI][nJ]) ) # ''

				If lChumbs
						cTexto += 'Alterado o campo ' + aSX3[nI][3] + CRLF
						cTexto += '   ' + PadR( SX3->( FieldName( nJ ) ), 10 ) + ' de [' + AllToChar( SX3->( FieldGet( nJ ) ) ) + ']' + CRLF
						cTexto += '            para [' + AllToChar( aSX3[nI][nJ] )          + ']' + CRLF + CRLF

						RecLock( 'SX3', .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
						dbCommit()
						MsUnLock()

				Else
					If ApMsgNoYes( 'O campo ' + aSX3[nI][3] + ' está com o ' + SX3->( FieldName( nJ ) ) + ;
						' com o conteúdo' + CRLF + ;
						'[' + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + ']' + CRLF + ;
						'que será substituido pelo NOVO conteúdo' + CRLF + ;
						'[' + RTrim( AllToChar( aSX3[nI][nJ] ) ) + ']' + CRLF + ;
						'Deseja substituir ? ', 'Confirmar substituição de conteúdo' )

						cTexto += 'Alterado o campo ' + aSX3[nI][3] + CRLF
						cTexto += '   ' + PadR( SX3->( FieldName( nJ ) ), 10 ) + ' de [' + AllToChar( SX3->( FieldGet( nJ ) ) ) + ']' + CRLF
						cTexto += '            para [' + AllToChar( aSX3[nI][nJ] )          + ']' + CRLF + CRLF

						RecLock( 'SX3', .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
						dbCommit()
						MsUnLock()

					EndIf
				EndIf
				If !( aSX3[nI][1] $ cAlias )
					cAlias += aSX3[nI][1] + '/'
					aAdd( aArqUpd, aSX3[nI][1] )
				EndIf

			EndIf

		Next

	EndIf

Next nI

dbSelectArea( 'SX3' )
SX3->( dbSetOrder( 2 ) )

If SX3->( dbSeek( PadR( "B45_CODPRO", nTamSeek ) ) ) //BPBPRO
	RecLock( 'SX3', .F. )
		SX3->X3_F3 := "BPBPRO"
		SX3->X3_VALID := "Vazio() .Or. PLSA090PRO() .AND. AtuCmp()"
	MsUnLock()

	cTexto += 'Atualizado o campo B45_CODPRO ' + CRLF
EndIf

cTexto += CRLF + 'Final da Atualizacao do SX3' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

If SX3->( dbSeek( PadR( "B45_DATPRO", nTamSeek ) ) ) 
	RecLock( 'SX3', .F. )
		SX3->X3_WHEN := "PLSB44PR()"
		
	dbCommit()
	MsUnLock()

	cTexto += 'Atualizado o campo B45_DATPRO ' + CRLF
EndIf

cTexto += CRLF + 'Final da Atualizacao do SX3' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF




If SX3->( dbSeek( PadR( "B45_HORPRO", nTamSeek ) ) )
	RecLock( 'SX3', .F. )
		SX3->X3_WHEN := "PLSB44PR()"
		
	dbCommit()
	MsUnLock()

	cTexto += 'Atualizado o campo B45_HORPRO ' + CRLF
EndIf

cTexto += CRLF + 'Final da Atualizacao do SX3' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF


Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSIX ³ Autor ³ Geraldo Felix Junior  ³ Data ³ 12/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSIX()
Local aSIX           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSIX	         := .F.
Local cTexto         := ''
Local cAlias         := ''
LOCAL cIndices		 := ''

aEstrut:= { 	"INDICE"	,;
				"ORDEM"  	,;
				"CHAVE"		,;
				"DESCRICAO"	,;
				"DESCSPA"	,;
				"DESCENG"	,;
				"PROPRI"	,;
				"F3"		,;
				"NICKNAME"	,;
				"SHOWPESQ"}

dbSelectArea("SIX")
SIX->(DbSetOrder(1))
//If ! SIX->(MsSeek("BHO1"))
		aAdd(aSiX,{	"BK6",;			// INDICE
		"4",;							// ORDEM
		"BK6_FILIAL+BK6_CGC",; // CHAVE
		"CNPJ/CPF",;		// DESCRICAO
		"",;						// NOMESPA
		"",;						// NOMEENG
		"S",;						// PROPRIETARIO
		"",;						// F3
		"",;						// NICKNAME
		"S"})						// SHOWPESQ
//EndIf

AADD(aSiX,{"B1N",;
	"1",;
	"B1N_FILIAL+B1N_PROTOC+B1N_CODPAD+B1N_CODPRO",;
	"Protocolo + procedimento                                              ",;
	"Protocolo + procedimento                                              ",;
	"Protocolo + procedimento                                              ",;
	"S",;
	"",;
	"",;
	"S"})

AADD(aSiX,{"B1N",;
	"2",;
	"B1N_FILIAL+B1N_PROTOC+B1N_SEQUEN",;
	"Protocolo + sequencial",;
	"Protocolo + sequencial",;
	"Protocolo + sequencial",;
	"U",;
	"",;
	"",;
	"S"})

AADD(aSiX,{"B1N",;
	"3",;
	"B1N_FILIAL + B1N_PROTOC + B1N_CODREF",;
	"Filial + Protocolo  + Nome                                      ",;
	"Filial + Protocolo  + Nome                                      ",;
	"Filial + Protocolo  + Nome                                      ",;
	"S",;
	"",;
	"",;
	"S"})

AADD(aSiX,{"B1N",;
	"4",;
	"B1N_FILIAL + B1N_CODREC",;
	"Filial + codigo da receita                                      ",;
	"Filial + codigo da receita                                      ",;
	"Filial + codigo da receita                                      ",;
	"S",;
	"",;
	"",;
	"S"})

AADD(aSiX,{"B7D",;
	"1",;
	"B7D_FILIAL+B7D_SEQUEN+B7D_BENEFI",;
	"filial + sequencial + beneficiario",;
	"filial + sequencial + beneficiario",;
	"filial + sequencial + beneficiario",;
	"U","","","S"})

AADD(aSiX,{"B7D",;
	"2",;
	"B7D_FILIAL+B7D_BENEFI+B7D_CODPAD+B7D_CODMED",;
	"Beneficiario+Medicamento",;
	"Beneficiario+Medicamento",;
	"Beneficiario+Medicamento",;
	"U","","","S"})
	
AADD(aSiX,{"B7D",;
	"3",;
	"B7D_FILIAL + B7D_CODREC + B7D_CODMED",;
	"filial + codigo da receita + Cod. medicamento ",;
	"filial + codigo da receita + Cod. medicamento",;
	"filial + codigo da receita + Cod. medicamento",;
	"U","","","S"})

AADD(aSiX,{"B7D",;
	"4",;
	"B7D_FILIAL + B7D_CODMED",;
	"filial + cod. medicamento                                              ",;
	"filial + cod. medicamento                                             ",;
	"filial + cod. medicamento                                             ",;
	"U","","","S"})

//BBS
AADD(aSiX,{"BBS",;
	"1",;
	"BBS_FILIAL + BBS_COD",;
	"Filial + Codigo                                              ",;
	"Filial + Codigo                                              ",;
	"Filial + Codigo                                              ",;
	"S",;
	"",;
	"",;
	"S"})

AADD(aSiX,{"BBS",;
	"2",;
	"BBS_FILIAL + BBS_DESCRI",;
	"Filial + Descricao                                              ",;
	"Filial + Descricao                                              ",;
	"Filial + Descricao                                              ",;
	"S",;
	"",;
	"",;
	"S"})

//BBZ
AADD(aSiX,{"BBZ",;
	"1",;
	"BBZ_FILIAL + BBZ_CODORG",;
	"Filial + Codigo organizacional                               ",;
	"Filial + Codigo organizacional                               ",;
	"Filial + Codigo organizacional                               ",;
	"S",;
	"",;
	"",;
	"S"})

//
//B14
//

AADD(aSiX,{"B14",;
	"1",;
	"B14_FILIAL + B14_CDPROT + B14_CODPRO",;
	"filial + codigo protoc. + cod. procedimento                                                          ",;
	"filial + codigo protoc. + cod. procedimento                                                          ",;
	"filial + codigo protoc. + cod. procedimento                                                          ",;
	"S",;
	"",;
	"",;
	"S"})

AADD(aSiX,{"B14",;
	"2",;
	"B14_FILIAL + B14_MATRIC",;
	"filial + matricula benef.                                                                            ",;
	"filial + matricula benef.                                                                            ",;
	"filial + matricula benef.                                                                            ",;
	"S",;
	"",;
	"",;
	"S"})

//
//B1K
//
AADD(aSiX,{"B1K",;
	"1",;
	"B1K_FILIAL+B1K_CODINT+B1K_ANO+B1K_MES+DTOS(B1K_DATINI)+DTOS(B1K_DATFIN)",;
	"Cd Operadora + Ano + Mes + Data Inicial + Data Final                                                 ",;
	"Cd Operadora + Ano + Mes + Data Inicial + Data Final                                                 ",;
	"Cd Operadora + Ano + Mes + Data Inicial + Data Final                                                 ",;
	"S",;
	"",;
	"",;
	"S"})

AADD(aSiX,{"B49",;
	"2",;
	"B49_FILIAL+B49_BENEFI",;
	"Filial + codigo beneficiário                                                                               ",;
	"Filial + codigo beneficiário                                                                               ",;
	"Filial + codigo beneficiário                                                                               ",;
	"S",;
	"",;
	"",;
	"S"})

AADD(aSiX,{"BOW",;
	"5",;
	"BOW_FILIAL + BOW_USUARI",;
	"Filial + USUARIO                                                                               ",;
	"Filial + USUARIO                                                                               ",;
	"Filial + USUARIO                                                                               ",;
	"S",;
	"",;
	"",;
	"S"})

AADD(aSiX,{"BR8",;
	"A",;
	"BR8_FILIAL + BR8_CLASSE + BR8_EXPBEN",;
	"Filial + Classe + Exibe Portal                                                                ",;
	"Filial + Classe + Exibe Portal                                                                ",;
	"Filial + Classe + Exibe Portal                                                                ",;
	"S",;
	"",;
	"",;
	"S"})

//
//B4F
//
AADD(aSiX,{"B4F",;
	"1",;
	"B4F_FILIAL + B4F_CODREC + B4F_MATRIC",;
	"Filial + codigo da receita + Matricula                                      ",;
	"Filial + codigo da receita + Matricula                                      ",;
	"Filial + codigo da receita + Matricula                                      ",;
	"S",;
	"",;
	"",;
	"S"})

AADD(aSiX,{"B4F",;
	"2",;
	"B4F_FILIAL + B4F_MATRIC",;
	"Filial + matricula beneficiário                                                                               ",;
	"Filial + matricula beneficiário                                                                               ",;
	"Filial + matricula beneficiário                                                                               ",;
	"S",;
	"",;
	"",;
	"S"})

AADD(aSiX,{"B4F",;
	"3",;
	"B4F_FILIAL + B4F_CODFAM",;
	"filial + codigo da familia                                                                                ",;
	"filial + codigo da familia                                                                               ",;
	"filial + codigo da familia                                                                                ",;
	"S",;
	"",;
	"",;
	"S"})

AADD(aSiX,{"B4F",;
	"4",;
	"B4F_FILIAL + B4F_DESCRI",;
	"filial + descricao                                                                    ",;
	"filial + descricao                                                                    ",;
	"filial + descricao                                                                    ",;
	"S",;
	"",;
	"",;
	"S"})

ProcRegua(Len(aSIX))

SIX->(DbSetOrder(1))
For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i][1])
		If !dbSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
		Else
			RecLock("SIX",.F.)
		EndIf
		lSIX	:= .T.

		// Atualiza variavel...
		If !(aSIX[i,1]$cAlias)
			cAlias += aSIX[i,1]+'/'
			aAdd(aArqUpd,aSIX[i,1])
		EndIf

		// Atualiza texto do log...
		If !(aSIX[i,2]$cIndices)
			cIndices	+= aSIX[i,2]
			cTexto 		+= "Índice "+aSIX[i,2]+":"+aSIX[i,3]+CHR(13)+CHR(10)
		Endif

		// Cria o indice no sindex...
		For j:=1 To Len(aSIX[i])
			If FieldPos(aEstrut[j])>0 .And. aSIX[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionario de Dados...") //
	EndIf
Next i

If lSix
	cTexto += 'Índices atualizados: '+cAlias+CHR(13)+CHR(10)
EndIf

Return(cTexto)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX2  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAtuSX2()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"B7D","\DADOSADV\","B7D990","ITEM RECEITA","ITEM RECEITA","ITEM RECEITA","   ","C","E","E",00," ","B7D_FILIAL+B7D_CODREC+B7D_SEQUEN","N",00,""})
AADD(aRegs,{"B4F","\DADOSADV\","B4F990","CAB. CAD. RECEITAS","CAB. CAD. RECEITAS","CAB. CAD. RECEITAS","   ","C","E","E",00," ","B4F_FILIAL + B4F_CODREC","N",00,""})
	
dbSelectArea("SX2")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SX2", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i

aRegs  := {}
AADD(aRegs,{"B1N","\DADOSADV\                              ","B1N"+Substr(RetSqlName("BA1"),4),"ITENS PROTOCOLO REEMBOLSO     ","ITENS PROTOCOLO REEMBOLSO     ","ITENS PROTOCOLO REEMBOLSO     ","                                        ","C","E","E",00," ","B1N_FILIAL + B1N_PROTOC + B1N_CODPAD + B1N_CODPRO + STR(B1N_VLRAPR) + B1N_USOCON + B1N_CODREF + B1N_NOMREF + B1N_TIPDOC + B1N_NUMDOC + DTOS(B1N_DATDOC) + B1N_SEQUEN + B1N_QTDPRO"," ",00," "})
AADD(aRegs,{"BBS","\DADOSADV\                              ","BBS"+Substr(RetSqlName("BA1"),4),"Tipo doc. Reemb.","Tipo doc. Reemb.","Tipo doc. Reemb.","                                        ","C","E","E",00," ","BBS_FILIAL+BBS_COD"," ",00,"                                                                                                                                                                                                                                                              "})
AADD(aRegs,{"BBZ","\DADOSADV\                              ","BBZ"+Substr(RetSqlName("BA1"),4),"Cadastro organizacional","Cadastro organizacional","Cadastro organizacional","                                        ","C","E","E",00," ","BBZ_FILIAL+BBZ_CODORG"," ",00,"                                                                                                                                                                                                                                                              "})
AADD(aRegs,{"B14","\DADOSADV\                              ","B14"+Substr(RetSqlName("BA1"),4),"MOT. EXC. PROTOC. REEMBOLSO","MOT. EXC. PROTOC. REEMBOLSO","MOT. EXC. PROTOC. REEMBOLSO","                                        ","C","E","E",00," ","B14_FILIAL+B14_SEQUEN+B14_CDPROT+B14_MATRIC+B14_CODPRO"," ",00,"                                                                                                                                                                                                                                                              "})
AADD(aRegs,{"B1K","\DADOSADV\                              ","B1K"+Substr(RetSqlName("BA1"),4),"CAL. PAG. BENEFICIARIO","CAL. PAG. BENEFICIARIO","CAL. PAG. BENEFICIARIO"," ","C","E","E",00," ","B1K_FILIAL+B1K_CODINT+B1K_ANO+B1K_MES+DTOS(B1K_DATINI)+DTOS(B1K_DATFIN)"," ",00,"                                                                                                                                                                                                                                                              "})

dbSelectArea("SX2")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SX2", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i

RestArea(aArea)
Return('SX2 : ' + cTexto  + CHR(13) + CHR(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSXB º Autor ³ TOTVS Protheus     º Data ³  04/06/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXB - Consultas Pad ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSXB   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSXB( )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cTexto    := "Inicio da Atualizacao" + " SXB" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }


AADD(aSXB,{"BPBPRO",;
			"1",;
			"01",;
			"RE",;
			"",;
			"",;
			"",;
			"BR8"})

AADD(aSXB,{"BPBPRO",;
			"2",;
			"01",;
			"01",;
			"",;
			"",;
			"",;
			"P001PESPRO(M->B45_CODPAD,.F.,,Pl001ROp())"})

AADD(aSXB,{"BPBPRO",;
			"5",;
			"01",;
			"",;
			"",;
			"",;
			"",;
			"BR8_CODPSA"})

//PLSB1N
AADD(aSXB,{"PLSB1N",;
			"1",;
			"01",;
			"DB",;
			"Tipo Doc. Fiscal",;
			"",;
			"",;
			"BBS"})

AADD(aSXB,{"PLSB1N",;
			"2",;
			"01",;
			"01",;
			"Codigo",;
			"",;
			"",;
			""})

AADD(aSXB,{"PLSB1N",;
			"4",;
			"01",;
			"01",;
			"Codigo",;
			"",;
			"",;
			"BBS_COD"})

AADD(aSXB,{"PLSB1N",;
			"4",;
			"01",;
			"02",;
			"Descricao",;
			"",;
			"",;
			"BBS_DESCRI"})

AADD(aSXB,{"PLSB1N",;
			"5",;
			"01",;
			"",;
			"",;
			"",;
			"",;
			"BBS->BBS_DESCRI"})

//
// Consulta B1N992
//
aAdd( aSXB, { ;
	'B1N992'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Consulta Municipio'													, ; //XB_DESCRI
	'Consulta Municipio'													, ; //XB_DESCSPA
	'Consulta Municipio'													, ; //XB_DESCENG
	'BID'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B1N992'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cd Operadora+estado'													, ; //XB_DESCRI
	'Cd Operadora+estado'													, ; //XB_DESCSPA
	'Cd Operadora+estado'													, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B1N992'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado UF'																, ; //XB_DESCRI
	'Estado E/P/R'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	'BID_EST'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B1N992'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cd.Municipio'															, ; //XB_DESCRI
	'Cd.Municipio'															, ; //XB_DESCSPA
	'Cd.Municipio'															, ; //XB_DESCENG
	'BID_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B1N992'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descri. Mun'															, ; //XB_DESCRI
	'Descri. Mun'															, ; //XB_DESCSPA
	'Munic. Desc'															, ; //XB_DESCENG
	'BID_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B1N992'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'BID->BID_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B1N992'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'BID->BID_DESCRI'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B1N992'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'BID->BID_FILIAL == xFilial("BID") .AND. BID->BID_EST == M->B1N_EST'} ) //XB_CONTEM

//
// Consulta B45MUN
//
aAdd( aSXB, { ;
	'B45MUN'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Consulta Municipio'													, ; //XB_DESCRI
	'Consulta Municipio'													, ; //XB_DESCSPA
	'Consulta Municipio'													, ; //XB_DESCENG
	'BID'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B45MUN'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cd Operadora+estado'													, ; //XB_DESCRI
	'Cd Operadora+estado'													, ; //XB_DESCSPA
	'Cd Operadora+estado'													, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B45MUN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Estado UF'																, ; //XB_DESCRI
	'Estado E/P/R'															, ; //XB_DESCSPA
	'State'																	, ; //XB_DESCENG
	'BID_EST'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B45MUN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Cd.Municipio'															, ; //XB_DESCRI
	'Cd.Municipio'															, ; //XB_DESCSPA
	'Cd.Municipio'															, ; //XB_DESCENG
	'BID_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B45MUN'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descri. Mun'															, ; //XB_DESCRI
	'Descri. Mun'															, ; //XB_DESCSPA
	'Munic. Desc'															, ; //XB_DESCENG
	'BID_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B45MUN'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'BID->BID_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B45MUN'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'BID->BID_DESCRI'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B45MUN'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'BID->BID_FILIAL == xFilial("BID") .AND. BID->BID_EST == M->B45_EST'} ) //XB_CONTEM

//Consulta o Procedimento do PLS no cadastro de Medicamentos
aAdd(aSXB,{	"CODMED",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'RE',; //XB_COLUNA
				'codigo mediamento',; //XB_DESCRI
				'codigo mediamento',; //XB_DESCSPA
				'codigo mediamento',; //XB_DESCENG
				'BR8'})

aAdd(aSXB,{	"CODMED",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'PLSPESPROC(RetCodPad(),.F.)'})

aAdd(aSXB,{	"CODMED",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_CODPSA'}) //XB_CONTEM


aAdd(aSXB,{	"PLSPSM",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'RE',; //XB_COLUNA
				'codigo mediamento',; //XB_DESCRI
				'codigo mediamento',; //XB_DESCSPA
				'codigo mediamento',; //XB_DESCENG
				'BR8'})

aAdd(aSXB,{	"PLSPSM",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'PLSPESMED()'})

aAdd(aSXB,{	"PLSPSM",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'B7D->B7D_CODMED'}) //XB_CONTEM


//
//BBZ
//

aAdd(aSXB,{	"BBZ",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Unid. Organizacional',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BBZ'}) //XB_CONTEM

aAdd(aSXB,{	"BBZ",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Codigo Orga',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				''}) //XB_CONTEM


aAdd(aSXB,{	"BBZ",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Codigo unidade organ',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BBZ_CODORG'}) //XB_CONTEM

aAdd(aSXB,{	"BBZ",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Descricao',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BBZ_DESCRI'}) //XB_CONTEM


aAdd(aSXB,{	"BBZ",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'03',; //XB_COLUNA
				'Sigla organ.',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BBZ_SIGLA'}) //XB_CONTEM

aAdd(aSXB,{	"BBZ",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'Sigla organ.',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BBZ->BBZ_CODORG'}) //XB_CONTEM

//
//B1NPLS
//
aAdd(aSXB,{	"B1NPLS",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Procedimentos',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8'}) //XB_CONTEM

aAdd(aSXB,{	"B1NPLS",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Tp.pad.saude + Cod.t',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				''}) //XB_CONTEM


aAdd(aSXB,{	"B1NPLS",; //XB_ALIAS
				'2',; //XB_TIPO
				'02',; //XB_SEQ
				'02',; //XB_COLUNA
				'Desc.tb.pd',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				''}) //XB_CONTEM

aAdd(aSXB,{	"B1NPLS",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'codigo procedimento ',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_CODPSA'}) //XB_CONTEM


aAdd(aSXB,{	"B1NPLS",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'descricao proced.   ',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_DESCRI'}) //XB_CONTEM

aAdd(aSXB,{	"B1NPLS",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'01',; //XB_COLUNA
				'Cod. Pro.       ',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8_CODPSA'}) //XB_CONTEM

aAdd(aSXB,{	"B1NPLS",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'02',; //XB_COLUNA
				'DESCRI. PROC.       ',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8_DESCRI'}) //XB_CONTEM

aAdd(aSXB,{	"B1NPLS",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'DESCRI. PROC.       ',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_CODPSA'}) //XB_CONTEM

aAdd(aSXB,{	"B1NPLS",; //XB_ALIAS
				'6',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BR8->BR8_FILIAL == xFilial("BR8") .And. BR8->BR8_CODPAD == M->B1N_CODPAD'}) //XB_CONTEM

//
//PLSNOB
//

aAdd(aSXB,{	"PLSNOB",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'RE',; //XB_COLUNA
				'Nome Beneficiario',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BA1'}) //XB_CONTEM

aAdd(aSXB,{	"PLSNOB",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'PLSPESBEN()'}) //XB_CONTEM

aAdd(aSXB,{	"PLSNOB",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO'}) //XB_CONTEM		
//			
//GRAUPA
//
aAdd(aSXB,{	"GRAUPA",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'RE',; //XB_COLUNA
				'Grau Participacao   ',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BWT'}) //XB_CONTEM

aAdd(aSXB,{	"GRAUPA",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'PLSPEGRAU(M->B45_CODPAD,.F.)'}) //XB_CONTEM

aAdd(aSXB,{	"GRAUPA",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BWT_CODPAR'}) //XB_CONTEM
				
//
// Consulta BK6RMB
//
aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Rede Nao Referenciad'													, ; //XB_DESCRI
	'Rede Nao Referenciad'													, ; //XB_DESCSPA
	'Rede Nao Referenciad'													, ; //XB_DESCENG
	'BK6'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'CPF/CNPJ'																, ; //XB_DESCRI
	'CPF/CNPJ'																, ; //XB_DESCSPA
	'CPF/CNPJ'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Descricão'																, ; //XB_DESCRI
	'Descricão'																, ; //XB_DESCSPA
	'Descricão'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'CPF/CNPJ'															, ; //XB_DESCRI
	'CPF/CNPJ'															, ; //XB_DESCSPA
	'CPF/CNPJ'															, ; //XB_DESCENG
	'BK6_CGC'															} ) //XB_CONTEM


aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descricao'																, ; //XB_DESCSPA
	'Descricao'																, ; //XB_DESCENG
	'BK6_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Sigla C.R.'															, ; //XB_DESCRI
	'Sigla C.R.'															, ; //XB_DESCSPA
	'Sigla C.R.'															, ; //XB_DESCENG
	'BK6_SIGLA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Conselho Reg'															, ; //XB_DESCRI
	'Conselho Reg'															, ; //XB_DESCSPA
	'Conselho Reg'															, ; //XB_DESCENG
	'BK6_CONREG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	'BK6_CODIGO'															} ) //XB_CONTEM	

aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'CPF/CNPJ'															, ; //XB_DESCRI
	'CPF/CNPJ'															, ; //XB_DESCSPA
	'CPF/CNPJ'															, ; //XB_DESCENG
	'BK6_CGC'															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descricao'																, ; //XB_DESCSPA
	'Descricao'																, ; //XB_DESCENG
	'BK6_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Sigla C.R.'															, ; //XB_DESCRI
	'Sigla C.R.'															, ; //XB_DESCSPA
	'Sigla C.R.'															, ; //XB_DESCENG
	'BK6_SIGLA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Conselho Reg'															, ; //XB_DESCRI
	'Conselho Reg'															, ; //XB_DESCSPA
	'Conselho Reg'															, ; //XB_DESCENG
	'BK6_CONREG'															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	'BK6_CODIGO'															} ) //XB_CONTEM
	
		
aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'CPF/CNPJ'															, ; //XB_DESCRI
	'CPF/CNPJ'															, ; //XB_DESCSPA
	'CPF/CNPJ'															, ; //XB_DESCENG
	'BK6_CGC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descricao'																, ; //XB_DESCSPA
	'Descricao'																, ; //XB_DESCENG
	'BK6_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Sigla C.R.'															, ; //XB_DESCRI
	'Sigla C.R.'															, ; //XB_DESCSPA
	'Sigla C.R.'															, ; //XB_DESCENG
	'BK6_SIGLA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Conselho Reg'															, ; //XB_DESCRI
	'Conselho Reg'															, ; //XB_DESCSPA
	'Conselho Reg'															, ; //XB_DESCENG
	'BK6_CONREG'															} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	'BK6_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BK6RMB'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'BK6->BK6_CGC'														} ) //XB_CONTEM

//
//PLSB4F
//
aAdd(aSXB,{	"PLSB4F",; //XB_ALIAS
				'1',; //XB_TIPO
				'01',; //XB_SEQ
				'DB',; //XB_COLUNA
				'Beneficiario',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BA1'}) //XB_CONTEM

aAdd(aSXB,{	"PLSB4F",; //XB_ALIAS
				'2',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Matricula',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				''}) //XB_CONTEM

aAdd(aSXB,{	"PLSB4F",; //XB_ALIAS
				'2',; //XB_TIPO
				'02',; //XB_SEQ
				'03',; //XB_COLUNA
				'Nome Usuario        ',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				''}) //XB_CONTEM

aAdd(aSXB,{	"PLSB4F",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'01',; //XB_COLUNA
				'Matricula',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BA1->(BA1_CODINT+"."+BA1_CODEMP+"."+BA1_MATRIC + "-" + BA1_TIPREG+"-"+BA1_DIGITO)'}) //XB_CONTEM

aAdd(aSXB,{	"PLSB4F",; //XB_ALIAS
				'4',; //XB_TIPO
				'01',; //XB_SEQ
				'02',; //XB_COLUNA
				'Nome',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BA1_NOMUSR'}) //XB_CONTEM

aAdd(aSXB,{	"PLSB4F",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'01',; //XB_COLUNA
				'Matricula',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BA1->(BA1_CODINT+"."+BA1_CODEMP+"."+BA1_MATRIC + "-" + BA1_TIPREG+"-"+BA1_DIGITO)'}) //XB_CONTEM

aAdd(aSXB,{	"PLSB4F",; //XB_ALIAS
				'4',; //XB_TIPO
				'02',; //XB_SEQ
				'02',; //XB_COLUNA
				'Nome                ',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BA1_NOMUSR'}) //XB_CONTEM

aAdd(aSXB,{	"PLSB4F",; //XB_ALIAS
				'5',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)'}) //XB_CONTEM

aAdd(aSXB,{	"PLSB4F",; //XB_ALIAS
				'6',; //XB_TIPO
				'01',; //XB_SEQ
				'',; //XB_COLUNA
				'',; //XB_DESCRI
				'',; //XB_DESCSPA
				'',; //XB_DESCENG
				'EMPTY(BA1->BA1_MOTBLO)'}) //XB_CONTEM

//
// Consulta PLSREC
//
aAdd( aSXB, { ;
	'PLSREC'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'receita medica      '													, ; //XB_DESCRI
	'receita medica      '													, ; //XB_DESCSPA
	'receita medica      '													, ; //XB_DESCENG
	'B4F'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSREC'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo Rceita'															, ; //XB_DESCRI
	'Codigo Rceita'															, ; //XB_DESCSPA
	'Codigo Rceita'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSREC'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descricao Receita  '													, ; //XB_DESCRI
	'Descricao Receita'													, ; //XB_DESCSPA
	'Descricao Receita'													, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSREC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo da receita   '													, ; //XB_DESCRI
	'Codigo da receita   '													, ; //XB_DESCSPA
	'Codigo da receita   '													, ; //XB_DESCENG
	'B4F->B4F_CODREC'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSREC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao da Receita'													, ; //XB_DESCRI
	'Descricao da Receita'													, ; //XB_DESCSPA
	'Descricao da Receita'													, ; //XB_DESCENG
	'B4F->B4F_DESCRI'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSREC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo da Receita   '													, ; //XB_DESCRI
	'Codigo da Receita   '													, ; //XB_DESCSPA
	'Codigo da Receita   '													, ; //XB_DESCENG
	'B4F->B4F_CODREC'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSREC'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao da Receita'													, ; //XB_DESCRI
	'Descricao da Receita'													, ; //XB_DESCSPA
	'Descricao da Receita'													, ; //XB_DESCENG
	'B4F->B4F_DESCRI'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSREC'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'B4F->B4F_CODREC'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSREC'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'B4F->B4F_DATINI <= dDataBase .AND. B4F->B4F_DATFIN >= dDataBase .AND. B4F->B4F_MATRIC == M->B1N_MATRIC'} ) //XB_CONTEM

//
// Consulta PLSUNM
//
aAdd( aSXB, { ;
	'PLSUNM'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Unid. Medida TISS   '													, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'BTQ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSUNM'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Unid. Medida TISS   '													, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'PLSUNDMED()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PLSUNM'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	'Unid. Medida TISS   '													, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'BTQ->BTQ_DESTER'														} ) //XB_CONTEM

	
dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				cTexto += "Foi incluída a consulta padrão " + aSXB[nI][1] + CRLF //"Foi incluída a consulta padrão "
			EndIf

			RecLock( "SXB", .T. )

			For nJ := 1 To Len( aSXB[nI] )
				If !Empty( FieldName( FieldPos( aEstrut[nJ] ) ) )
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
				EndIf
			Next nJ

			dbCommit()
			MsUnLock()

		Else

			//
			// Verifica todos os campos
			//
			For nJ := 1 To Len( aSXB[nI] )

				RecLock( "SXB", .F. )
				FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
				dbCommit()
				MsUnLock()

				If !( aSXB[nI][1] $ cAlias )
					cAlias += aSXB[nI][1] + "/"
					cTexto += "Foi alterada a consulta padrao " + aSXB[nI][1] + CRLF //"Foi Alterada a consulta padrao "
				EndIf

			Next

		EndIf

	EndIf

	//oProcess:IncRegua2( STR0046 ) //"Atualizando Consultas Padroes (SXB)..."

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return (cTexto)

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

aAdd(aSX7,{	'B44_PROTOC',; 		// X7_CAMPO
			'052',;			// X7_SEQUENC
			'BA3->BA3_TIPPGO',;			// X7_REGRA
			'B44_FORPAG',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'',;			// X7_ALIAS
			0,;			// X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})
			
aAdd(aSX7,{	'B1N_MATRIC',; 		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BA1->BA1_NOMUSR',;			// X7_REGRA
			'B1N_NOMEBE',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'BA1',;			// X7_ALIAS
			2,;			// X7_ORDEM
			'xFilial("BA1") + M->B1N_MATRIC',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})
			
aAdd(aSX7,{	'B1N_CODMUN',; 		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BID->BID_DESCRI',;			// X7_REGRA
			'B1N_DESMUN',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'BID',;			// X7_ALIAS
			1,;			// X7_ORDEM
			'xFilial("BID") + M->B1N_CODMUN',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})
 
 /*
aAdd( aSX7, { ;
	'B1N_EST'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'If(Empty(M->B1N_EST) .OR. M->B1N_EST != B1N->B1N_EST,"",)'				, ; //X7_REGRA
	'B1N_CODMUN'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
*/
aAdd(aSX7,{	'B1N_CODMED',; 		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'BR8->BR8_DESCRI',;			// X7_REGRA
			'B1N_DESMED',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'S',;			// X7_SEEK
			'BR8',;			// X7_ALIAS
			3,;			// X7_ORDEM
			'xFilial("BR8") +  M->B1N_CODMED',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})

aAdd(aSX7,{	'B1N_CODMED',; 		// X7_CAMPO
			'002',;			// X7_SEQUENC
			'B7D->B7D_SEQUEN',;			// X7_REGRA
			'B1N_SEQMED',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'B7D',;			// X7_ALIAS
			3,;			// X7_ORDEM
			'xFilial("B7D") + M->B1N_CODREC + M->B1N_CODMED',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})

aAdd( aSX7, { ;
	'BOW_UFATE'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'If(Empty(M->BOW_UFATE) .OR. M->BOW_UFATE != BOW->BOW_UFATE .OR. M->BOW_UFATE == BOW->BOW_UFATE ,"",)', ; //X7_REGRA
	'BOW_MUNATE'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B7D_CODMED'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'BR8->BR8_DESCRI'														, ; //X7_REGRA
	'B7D_DESPRO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B45_CODPRO'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'B1N->B1N_EST'															, ; //X7_REGRA
	'B45_EST   '															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'B1N'																		, ; //X7_ALIAS
	2																		, ; //X7_ORDEM
	'xFilial("B1N") + M->B44_PROTOC + M->B45_SEQB1N'							, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B45_CODPRO'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'B1N->B1N_CODMUN'														, ; //X7_REGRA
	'B45_CODMUN'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'B1N'																		, ; //X7_ALIAS
	2																		, ; //X7_ORDEM
	'xFilial("B1N") + M->B44_PROTOC + M->B45_SEQB1N'						, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
aAdd( aSX7, { ;
	'B45_CODPRO'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'Date()'																, ; //X7_REGRA
	'B45_DATPRO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'B1N'																	, ; //X7_ALIAS
	2																		, ; //X7_ORDEM
	'xFilial("B1N") + M->B44_PROTOC + M->B45_SEQB1N'						, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B45_DENREG'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'B05->B05_DESCRI'														, ; //X7_REGRA
	'B45_DESREG'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'B45'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("B05") + B45->(B45_CODPAD + B45_CODPRO + B45_DENREG)'			, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B45_CODREF'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'BK6->BK6_CGC'															, ; //X7_REGRA
	'B45_NOMREF   '															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'B45'																		, ; //X7_ALIAS
	3																		, ; //X7_ORDEM
	'xFilial("BK6") + M->B45_CODREF'										, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
aAdd( aSX7, { ;
	'B1N_CODREF'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'BK6->BK6_NOME'															, ; //X7_REGRA
	'B1N_NOMREF'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'BK6'																	, ; //X7_ALIAS
	4																		, ; //X7_ORDEM
	'xFilial("BK6") +  M->B1N_CODREF'										, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B4F_MATRIC'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'BA1->BA1_NOMUSR'														, ; //X7_REGRA
	'B4F_NOMBEN'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'BA1'																	, ; //X7_ALIAS
	2																		, ; //X7_ORDEM
	'xFilial("BA1") + M->B4F_MATRIC'										, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC



dbSelectArea("SX7") // Retirando gatilhos desnecessarios
SX7->(DbSetOrder(1)) 
If Msseek("B1N_EST")
	While SX7->(!Eof()) .AND. Alltrim(SX7->X7_CAMPO)=="B1N_EST"
		SX7->(RecLock("SX7",.F.))
		SX7->(DBDELETE())
		SX7->(MsUnLock())
		SX7->(dbskip())
	EnddO	
Endif


                    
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
		IncProc("Atualizando Gatilhos...") //"Atualizando Gatilhos..."
	EndIf
Next i

Return("")

/*
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PLSAtuSX1 º Autor ³ TOTVS Protheus     º Data ³  15/02/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ s    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ PLSAtuSX1   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
*/

Static Function PLSAtuSX1()

Local aRegs	:=	{}

aadd(aRegs,{"PLSREPROT","01","Relatorios de reembolso:","","","mv_ch0","C", 1,0,2,"C","","mv_par01","Relatorio 1","","","","","Relatorio 2","","","","","","","","","","","","","","","","","","","",""})
  
PlsVldPerg( aRegs )

Return ""

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuHlp º Autor ³ TOTVS Protheus     º Data ³  15/02/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuHlp()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

//BOW
aHlpPor := {}
aAdd( aHlpPor, 'Fornecedor.' )
aAdd( aHlpPor, '' )
aAdd( aHlpPor, '' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBOW_FORNEC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0001 ) //'Observação geral.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBOW_OBS", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0002 ) //'Motivo de prot. indeferido'
aAdd( aHlpPor, STR0003 ) //' ou autorização de reembolso'
aAdd( aHlpPor, STR0004 ) //' negada.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBOW_MOTIND", aHlpPor, aHlpEng, aHlpSpa, .T. )

//BA3
aHlpPor := {}
aAdd( aHlpPor, STR0005 ) //'Solicita reembolso no '
aAdd( aHlpPor, STR0006 ) //'portal do beneficiário '
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBA3_REEWEB", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0007 ) //'Forma de pagamento que o '
aAdd( aHlpPor, STR0008 ) // 'beneficiário receberá o '
aAdd( aHlpPor, STR0009 ) //'pagamento do reembolso. '
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBA3_TIPPGO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0010 ) //'Setor onde o beneficiário '
aAdd( aHlpPor, STR0011 ) //'que solicitou o reembolso '
aAdd( aHlpPor, STR0012 ) //'trabalha.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBA3_UNDORG", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
//BR8
//
aHlpPor := {}
aAdd( aHlpPor, STR0013 ) //'Permite exibir o procedimento '
aAdd( aHlpPor, STR0014 ) //'no portal do beneficiário para '
aAdd( aHlpPor, STR0015 ) //'solicitar reembolso.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBR8_EXPBEN", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
//BK6
//
aHlpPor := {}
aAdd( aHlpPor, STR0017 ) //'Município da Rede '
aAdd( aHlpPor, STR0018 ) //'não referenciada.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBK6_MUNCR", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
//BI3
//
aHlpPor := {}
aAdd( aHlpPor, STR0019 ) //'Número de dias de tolerância '
aAdd( aHlpPor, STR0020 ) //'que o beneficiário poderá '
aAdd( aHlpPor, STR0021 ) //'solicitar o reembolso a partir'
aAdd( aHlpPor, STR0022 ) //' da data dos comprovantes.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBI3_MXDRMB", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0023 ) //'Valor mínimo que o beneficiário'
aAdd( aHlpPor, STR0024 ) //'poderá solicitar o reembolso.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBI3_VMIRMB", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
//BBS
//
aHlpPor := {}
aAdd( aHlpPor, STR0025 ) //'Descrição'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBBS_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
//B45
//
aHlpPor := {}
aAdd( aHlpPor, STR0026 ) //'Rede não referenciada.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB45_CODREF", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0027 ) //'Nome da rede não '
aAdd( aHlpPor, STR0028 ) //'referenciada. '
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB45_NOMREF", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
//BBZ
//
aHlpPor := {}
aAdd( aHlpPor, STR0029 ) //'Código do setor em que o '
aAdd( aHlpPor, STR0030 ) //'beneficiário trabalha.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBBZ_CODORG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0031 ) //'Sigla da unidade organizacional '
aAdd( aHlpPor, STR0032 ) //'cadastrada.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBBZ_SIGLA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0033 ) //'Descrição da unidade '
aAdd( aHlpPor, STR0034 ) //'organizacional cadastrada.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBBZ_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
//B14
//
aHlpPor := {}
aAdd( aHlpPor, STR0035 ) //'Motivo da exclusão do item '
aAdd( aHlpPor, STR0036 ) //'do protocolo.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB14_MOTIVO", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
//B1K
//
aHlpPor := {}
aAdd( aHlpPor, STR0037 ) //'Código da operadora. '
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1K_CODINT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0038 ) //'Ano base do calendário.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1K_ANO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0039 ) //'Mês base do calendário.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1K_MES", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0040 ) //'Data inicial vigente para '
aAdd( aHlpPor, STR0041 ) //'o pagamento configurado.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1K_DATINI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0042 ) //'Data final vigente para '
aAdd( aHlpPor, STR0043 ) //'o pagamento configurado.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1K_DATFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0044 ) //'Data de pagamento do '
aAdd( aHlpPor, STR0045 ) //'reembolso.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1K_DATPRE", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
//B7D
//
aHlpPor := {}
aAdd( aHlpPor, STR0046 ) //'Código da Tabela Padrão.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7D_CODPAD", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0047 ) //'Código do Medicamento.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7D_CODMED", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0050 ) //'Unidade de Consumo.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7D_UNICON", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0051 ) //'Quantiade autorizada.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7D_QTDAUT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0052 ) //'Quantidade Utilizada.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7D_QTDEXE", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
//B1N
//
aHlpPor := {}
aAdd( aHlpPor, STR0054 ) //'Código da Tabela Padrão.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_CODPAD", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0055 ) //'Codigo do procedimento.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_CODPRO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0056 ) //'Valor Apresentado Pagamento '
aAdd( aHlpPor, STR0057 ) //'para Pagamento.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_VLRAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0058 ) //'Medicamento de uso Continuo'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_USOCON", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0059) //'Rda Nao Referenciada.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_CODREF", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0060 ) //'Numero do Documento Fiscal.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_NUMDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0061 ) //'Data do documento fiscal.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_DATDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0062 ) //'Quantidade Realizada.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_QTDPRO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0063 ) //'Cod Sequencial da Receita.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_SEQREC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0064 ) //'Estado onde o procedimento'
aAdd( aHlpPor, STR0065 ) //' Foi realizado.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_EST", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0066 ) //'Município onde o procedimento'
aAdd( aHlpPor, STR0067 ) //' Foi realizado.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_CODMUN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, "Tipo de documento" )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_TIPDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0064 ) //'Estado onde o procedimento'
aAdd( aHlpPor, STR0065 ) //' Foi realizado.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB45_EST", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0066 ) //'Município onde o procedimento'
aAdd( aHlpPor, STR0067 ) //' Foi realizado.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB45_CODMUN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0068 ) //'Informe o dente/Região.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB45_DENREG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0069 ) //'Informe a face de acordo '
aAdd( aHlpPor, STR0070 ) //'com o dente/região.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB45_FADENT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0071 ) //'Informe o grau de participação'
aAdd( aHlpPor, STR0072 ) //' para a valoração.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB45_GRAUPA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0078 ) //'Informe o nome do beneficiário.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_NOMEBE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0079 ) //'Código da receita cadastrada.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_CODREC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0080 ) //'Código do medicamento'
aAdd( aHlpPor, STR0081 ) //' cadastrado na receita.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_CODMED", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, STR0082 ) //'Quantidade que será debitada'
aAdd( aHlpPor, STR0083 ) //' da receita cadastrada.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB1N_QTDMED", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
//B4F
//
aHlpPor := {}
aAdd( aHlpPor, "Informe um nome de") //'Informe um nome de'
aAdd( aHlpPor, " referência da receita.") //' referência da receita.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB4F_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, "Informe a matrícula") //'Informe a matrícula'
aAdd( aHlpPor, " do beneficiário da receita") //' do beneficiário da receita'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB4F_MATRIC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, "Informe a data inicial") //'Informe a data inicial'
aAdd( aHlpPor, " de validade da receita") //' de validade da receita'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB4F_DATINI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, "Informe a data final") //'Informe a data final'
aAdd( aHlpPor, " de validade da receita") //' de validade da receita'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB4F_DATFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, "Código da rede") 
aAdd( aHlpPor, " Não referenciada.") 
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB4F_CODREF", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, "Data de Reembolso.") //'Informe a data final'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB44_DATRMB", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
//PutHelp
//
PutHelp("PPL001100",{STR0073,STR0074},{},{},.f.) //"Não será possível selecionar ### o grau de participação."
PutHelp("SPL001100",{STR0075,STR0076,STR0077},{},{},.f.) //"Primeiro selecione o "###" procedimento no campo "###" B45_CODPRO."

Return ("")