#INCLUDE "PROTHEUS.CH"
#include 'UPDPLSBC.CH'

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSDD()³ Autor ³ Microsiga             ³ Data ³ 11.05.10 ³±±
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

User Function UPDPLSDD()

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
Private cCompat   := "UPDPLSDD"
Private cChamado  := "TPXKAR"
Private cRef      := ""
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")
aadd(aSays, "e demais ajustes referentes ao chamado abaixo:")
aadd(aSays,"   Chamado: " + cChamado)
aadd(aSays,"Criação dos índices MV_TABDEF e MV_TABFIL que são utilizados ")
aadd(aSays,"nas guias do portal TISS 3.")
aadd(aSays,"Atualização de campos da B7B.")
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
		cTexto += "Empresa: " + aRecnoSM0[nI][2]+CHR(13)+CHR(10)  //"Empresa: "

		DBSELECTAREA("BEA")
		ProcRegua(8)

		Begin Transaction


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX6         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc('Dicionário de parâmetros - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...')
			ProcessMessage()
			cTexto += FSAtuSX6()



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

		/*RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf*/

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os Campos Guia                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)

		If  MsgYesNo("Deseja carregar as configurações das Guias do Portal ?" + CHR(13)+CHR(10) +;
						"Os dados importados se referem à versão 3.01.00 da TISS." + CHR(13)+CHR(10) +;
					   "Efetue um backup da tabela B7B antes de continuar.","Compatibilizador")
			IncProc( "Importando configurações do portal" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Helps de Campo"
			LoadGTISS()
		EndIf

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

aAdd(aSX6,{xFilial("SX6"),;												// Filial
			"MV_TABDEF",;				   								// Var
			"C",;															// Tipo
			"Tabela padrão nas guias do portal TISS 3",; 					// Desc Portugues
			"",;															// Desc Espanhol
			"",;						   									// Desc Ingles
			"",;															// Desc1 Portugues
			"",;						   									// Desc1 Espanhol
			"",;						   									// Desc1 Ingles
			"",;						   									// Desc2 Portugues
			"",;						   									// Desc2 Espanhol
			"",;						   									// Desc2 Ingles
			"22",;															// Conteudo Portugues
			"22",;						   									// Conteudo Espanhol
			"22",;						   									// Conteudo Ingles
			"U" })						   									// Proprietario

aAdd(aSX6,{xFilial("SX6"),;												// Filial
			"MV_TABFIL",;				   								// Var
			"C",;															// Tipo
			"Filtro da tabela padrão nas guias do portal TISS 3",; 					// Desc Portugues
			"",;															// Desc Espanhol
			"",;						   									// Desc Ingles
			"",;															// Desc1 Portugues
			"",;						   									// Desc1 Espanhol
			"",;						   									// Desc1 Ingles
			"",;						   									// Desc2 Portugues
			"",;						   									// Desc2 Espanhol
			"",;						   									// Desc2 Ingles
			"'00','18','19','20','22'",;															// Conteudo Portugues
			"'00','18','19','20','22'",;						   									// Conteudo Espanhol
			"'00','18','19','20','22'",;						   									// Conteudo Ingles
			"U" })						   									// Proprietario



//
// Atualizando dicionário
//
ProcRegua(Len( aSX6 ))

dbSelectArea( 'SX6' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX6 )
	lContinua := .T.
	lReclock  := .T.

	If SX6->( dbSeek( aSX6[nI][1] + PadR( aSX6[nI][2], Len( SX6->X6_VAR) ) ) )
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
±±º Programa ³ LoadGTISSº Autor ³Everton M. Fernandesº Data ³  13/02/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Carrega a configuração das guias do Portal                 ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LoadGTISS()
LOCAL nI		:= {}

LOCAL aB7B		:= {}

Local aTabelas :={aB7B}


//Consulta
Aadd(aB7B,{{"B7B_MAXLEN",00},{"B7B_FILIAL",xFilial('B7B')},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",20},{"B7B_DESCRI","COD. TABELA "},{"B7B_DADPAD",""},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR4"},{"B7B_CAMPO","BR4->BR4_CODPAD "},{"B7B_CONDIC",""},{"B7B_TABTIS",""},{"B7B_NOMXMO","cCodPad "},{"B7B_TAMANH", 2},{"B7B_TIPO","T"},{"B7B_VALID",""},{"B7B_INIPAD",""},{"B7B_GRUPO","004"},{"B7B_GATILH",""},{"B7B_CHVGAT",""},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cCodPad&cVldGen=87&F3CmpDes=cCodPad&Busca='+cCodPad.value,'jF3','yes')                                                                           "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE",""},{"B7B_EDITAR",.T.},{"B7B_ACTION",""},{"B7B_IMPRIM","S"},{"B7B_CBOX",""},{"B7B_KEYPRE",""},{"B7B_KEYDOW",""}})
Aadd(aB7B,{{"B7B_MAXLEN",00},{"B7B_FILIAL",xFilial('B7B')},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",21},{"B7B_DESCRI","COD. PROCEDIMENTO "},{"B7B_DADPAD",""},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->(BR8_CODPSA)"},{"B7B_CONDIC",""},{"B7B_TABTIS",""},{"B7B_NOMXMO","cCodPro "},{"B7B_TAMANH",10},{"B7B_TIPO","T"},{"B7B_VALID",""},{"B7B_INIPAD",""},{"B7B_GRUPO","004"},{"B7B_GATILH",""},{"B7B_CHVGAT",""},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cCodPro&cVldGen='+cCodPad.value+'+&F3CmpDes=cCodPro&Busca='+cCodPad.value,'jF3','yes')                                                           "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE",""},{"B7B_EDITAR",.T.},{"B7B_ACTION",""},{"B7B_IMPRIM","S"},{"B7B_CBOX",""},{"B7B_KEYPRE",""},{"B7B_KEYDOW",""}})
//SADT
Aadd(aB7B,{{"B7B_MAXLEN",00},{"B7B_FILIAL",xFilial('B7B')},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",24},{"B7B_DESCRI","COD. TABELA"},{"B7B_DADPAD",""},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR4"},{"B7B_CAMPO","BR4->BR4_CODPAD"},{"B7B_CONDIC",""},{"B7B_TABTIS","00"},{"B7B_NOMXMO","cCodPadSSol"},{"B7B_TAMANH", 2},{"B7B_TIPO","T"},{"B7B_VALID",""},{"B7B_INIPAD",""},{"B7B_GRUPO","011"},{"B7B_GATILH",""},{"B7B_CHVGAT",""},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cCodPadSSol&cVldGen=87&F3CmpDes=cCodPadSSol&Busca='+cCodPadSSol.value,'jF3','yes')                                                               "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE",""},{"B7B_EDITAR",.T.},{"B7B_ACTION",""},{"B7B_IMPRIM","S"},{"B7B_CBOX",""},{"B7B_KEYPRE",""},{"B7B_KEYDOW",""}})
Aadd(aB7B,{{"B7B_MAXLEN",21},{"B7B_FILIAL",xFilial('B7B')},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",25},{"B7B_DESCRI","COD. PROCEDIMENTO"},{"B7B_DADPAD",""},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->(BR8_CODPSA)"},{"B7B_CONDIC",""},{"B7B_TABTIS","00"},{"B7B_NOMXMO","cCodProSSol"},{"B7B_TAMANH",35},{"B7B_TIPO","T"},{"B7B_VALID",""},{"B7B_INIPAD",""},{"B7B_GRUPO","011"},{"B7B_GATILH","PLGATBTQ"},{"B7B_CHVGAT","cCodPadSSol|cCodProSSol"},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cCodProSSol&cVldGen='+cCodPadSSol.value+'+&F3CmpDes=cCodProSSol,cDesProSSol&Busca='+cCodPadSSol.value,'jF3','yes')                               "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE",""},{"B7B_EDITAR",.T.},{"B7B_ACTION",""},{"B7B_IMPRIM","S"},{"B7B_CBOX",""},{"B7B_KEYPRE",""},{"B7B_KEYDOW",""}})
//Sol Intern
Aadd(aB7B,{{"B7B_MAXLEN",00},{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        34},{"B7B_DESCRI","TABELA              "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR4"},{"B7B_CAMPO","BR4->BR4_CODPAD           "},{"B7B_CONDIC","(GETNEWPAR('MV_PLNAUT',0) == 0, .F., .T.) .OR. BEJ->BEJ_STATUS <> '0'                      "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodPadSSol         "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD",""},{"B7B_GRUPO","008"},{"B7B_GATILH",""},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cCodPadSSol&cVldGen=87&F3CmpDes=cCodPadSSol&Busca='+cCodPadSSol.value,'jF3','yes')                                                               "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_MAXLEN",00},{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        35},{"B7B_DESCRI","CODIGO PROCEDIMENTO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->(BR8_CODPAD+BR8_CODPSA)"},{"B7B_CONDIC","(GETNEWPAR('MV_PLNAUT',0) == 0, .F., .T.) .OR. BEJ->BEJ_STATUS <> '0'                      "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodProSSol         "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID",""},{"B7B_INIPAD","    "},{"B7B_GRUPO","008"},{"B7B_GATILH","PLGATBTQ"},{"B7B_CHVGAT","cCodPadSSol|cCodProSSol"},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cCodProSSol&cVldGen='+cCodPadSSol.value+'+&F3CmpDes=cCodProSSol,cDesProSSol&Busca='+cCodPadSSol.value,'jF3','yes')                               "},;
	{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
//Anexo quimio
Aadd(aB7B,{{"B7B_MAXLEN",00},{"B7B_FILIAL",xFilial('B7B')},{"B7B_TIPGUI","07"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",30},{"B7B_DESCRI","TABELA"},{"B7B_DADPAD",""},{"B7B_TOTALI",.F.},{"B7B_ALIAS",""},{"B7B_CAMPO","B4C_CODPAD"},{"B7B_CONDIC",""},{"B7B_TABTIS",""},{"B7B_NOMXMO","B4C_CODPAD"},{"B7B_TAMANH", 15},{"B7B_TIPO","T"},{"B7B_VALID",""},{"B7B_INIPAD","20"},{"B7B_GRUPO","009"},{"B7B_GATILH",""},{"B7B_CHVGAT",""},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=B4C_CODPAD&cVldGen=87&F3CmpDes=B4C_CODPAD&Busca='+B4C_CODPAD.value,'jF3','yes')                                                                           "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE",""},{"B7B_EDITAR",.T.},{"B7B_ACTION",""},{"B7B_IMPRIM","S"},{"B7B_CBOX",""},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'99')"},{"B7B_KEYDOW",""}})
Aadd(aB7B,{{"B7B_MAXLEN",00},{"B7B_FILIAL",xFilial('B7B')},{"B7B_TIPGUI","07"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",31},{"B7B_DESCRI","MEDICAMENTO"},{"B7B_DADPAD",""},{"B7B_TOTALI",.F.},{"B7B_ALIAS",""},{"B7B_CAMPO","B4C_CODPRO"},{"B7B_CONDIC",""},{"B7B_TABTIS",""},{"B7B_NOMXMO","B4C_CODPRO"},{"B7B_TAMANH", 25},{"B7B_TIPO","T"},{"B7B_VALID",""},{"B7B_INIPAD",""},{"B7B_GRUPO","009"},{"B7B_GATILH","PLGATBTQ"},{"B7B_CHVGAT","B4C_CODPAD|B4C_CODPRO"},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=B4C_CODPRO&cVldGen='+B4C_CODPAD.value+'+&F3CmpDes=B4C_CODPRO,B4C_DESPRO&Busca='+B4C_CODPAD.value,'jF3','yes')"},{"B7B_OBRIGA",.T.},{"B7B_CHANGE",""},{"B7B_EDITAR",.T.},{"B7B_ACTION",""},{"B7B_IMPRIM","S"},{"B7B_CBOX",""},{"B7B_KEYPRE",""},{"B7B_KEYDOW",""}})
//Anexo radio
Aadd(aB7B,{{"B7B_MAXLEN",00},{"B7B_FILIAL",xFilial('B7B')},{"B7B_TIPGUI","08"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",30},{"B7B_DESCRI","TABELA"},{"B7B_DADPAD",""},{"B7B_TOTALI",.F.},{"B7B_ALIAS",""},{"B7B_CAMPO","B4C_CODPAD"},{"B7B_CONDIC",""},{"B7B_TABTIS",""},{"B7B_NOMXMO","B4C_CODPAD"},{"B7B_TAMANH", 15},{"B7B_TIPO","T"},{"B7B_VALID",""},{"B7B_INIPAD","22"},{"B7B_GRUPO","009"},{"B7B_GATILH",""},{"B7B_CHVGAT",""},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=B4C_CODPAD&cVldGen=87&F3CmpDes=B4C_CODPAD&Busca='+B4C_CODPAD.value,'jF3','yes')                                                                           "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE",""},{"B7B_EDITAR",.T.},{"B7B_ACTION",""},{"B7B_IMPRIM","S"},{"B7B_CBOX",""},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'99')"},{"B7B_KEYDOW",""}})
Aadd(aB7B,{{"B7B_MAXLEN",00},{"B7B_FILIAL",xFilial('B7B')},{"B7B_TIPGUI","08"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",31},{"B7B_DESCRI","PROCEDIMENTO"},{"B7B_DADPAD",""},{"B7B_TOTALI",.F.},{"B7B_ALIAS",""},{"B7B_CAMPO","B4C_CODPRO"},{"B7B_CONDIC",""},{"B7B_TABTIS",""},{"B7B_NOMXMO","B4C_CODPRO"},{"B7B_TAMANH", 25},{"B7B_TIPO","T"},{"B7B_VALID",""},{"B7B_INIPAD",""},{"B7B_GRUPO","009"},{"B7B_GATILH","PLGATBTQ"},{"B7B_CHVGAT","B4C_CODPAD|B4C_CODPRO"},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=B4C_CODPRO&cVldGen='+B4C_CODPAD.value+'+&F3CmpDes=B4C_CODPRO,B4C_DESPRO&Busca='+B4C_CODPAD.value,'jF3','yes')"},{"B7B_OBRIGA",.T.},{"B7B_CHANGE",""},{"B7B_EDITAR",.T.},{"B7B_ACTION",""},{"B7B_IMPRIM","S"},{"B7B_CBOX",""},{"B7B_KEYPRE",""},{"B7B_KEYDOW",""}})
//Anexo opme
Aadd(aB7B,{{"B7B_MAXLEN",00},{"B7B_FILIAL",xFilial('B7B')},{"B7B_TIPGUI","09"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",13},{"B7B_DESCRI","TABELA"},{"B7B_DADPAD",""},{"B7B_TOTALI",.F.},{"B7B_ALIAS",""},{"B7B_CAMPO","B4C_CODPAD"},{"B7B_CONDIC",""},{"B7B_TABTIS",""},{"B7B_NOMXMO","B4C_CODPAD"},{"B7B_TAMANH", 15},{"B7B_TIPO","T"},{"B7B_VALID",""},{"B7B_INIPAD","19"},{"B7B_GRUPO","008"},{"B7B_GATILH",""},{"B7B_CHVGAT",""},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=B4C_CODPAD&cVldGen=87&F3CmpDes=B4C_CODPAD&Busca='+B4C_CODPAD.value,'jF3','yes')                                                                           "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE",""},{"B7B_EDITAR",.T.},{"B7B_ACTION",""},{"B7B_IMPRIM","S"},{"B7B_CBOX",""},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'99')"},{"B7B_KEYDOW",""}})
Aadd(aB7B,{{"B7B_MAXLEN",00},{"B7B_FILIAL",xFilial('B7B')},{"B7B_TIPGUI","09"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",14},{"B7B_DESCRI","MATERIAL"},{"B7B_DADPAD",""},{"B7B_TOTALI",.F.},{"B7B_ALIAS",""},{"B7B_CAMPO","B4C_CODPRO"},{"B7B_CONDIC",""},{"B7B_TABTIS",""},{"B7B_NOMXMO","B4C_CODPRO"},{"B7B_TAMANH", 25},{"B7B_TIPO","T"},{"B7B_VALID",""},{"B7B_INIPAD",""},{"B7B_GRUPO","008"},{"B7B_GATILH","PLGATBTQ"},{"B7B_CHVGAT","B4C_CODPAD|B4C_CODPRO"},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=B4C_CODPRO&cVldGen='+B4C_CODPAD.value+'+&F3CmpDes=B4C_CODPRO,B4C_DESPRO&Busca='+B4C_CODPAD.value,'jF3','yes')"},{"B7B_OBRIGA",.T.},{"B7B_CHANGE",""},{"B7B_EDITAR",.T.},{"B7B_ACTION",""},{"B7B_IMPRIM","S"},{"B7B_CBOX",""},{"B7B_KEYPRE",""},{"B7B_KEYDOW",""}})


	For nI:=1 to Len(aTabelas)
		If Len(aTabelas[nI]) > 0
		    cAlias := substr(aTabelas[nI][1][1][1],1,3)
		    SX2->(DbSetOrder(1))
		    If SX2->(MsSeek(cAlias))
			    DbSelectArea(cAlias)
			    DbSetOrder(1)
			    //If  !MsSeek(xFilial(cAlias))
					PlsLoadAlias(cAlias,aTabelas[nI])
				//Endif
			Endif
		Endif
	Next nI

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³PlsLoadAliasº Autor ³Everton M. Fernandesº Data ³13/02/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Carrega os dados de forma genérica                         ³±±
±±º          ³ Copiado do PLSLOAD                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsLoadAlias(cAlias,aTrab)

LOCAL nY		:= 0
LOCAL nX		:= 0
LOCAL cFil		:= xFilial(cAlias)//PLSRETDAD( aTrab[1],cAlias+"_FILIAL","" )
LOCAL cTipGui	:= PLSRETDAD( aTrab[1],cAlias+"_TIPGUI","" )
LOCAL cVerTis	:= PLSRETDAD( aTrab[1],cAlias+"_TISVER","" )
LOCAL cCodOpe	:= ""
LOCAL cChave	:= ""
LOCAL cCampo	:= ""
LOCAL cCodTab	:= ""
LOCAL cGrupai	:= ""
LOCAL cB7AAlias := ""
LOCAL cAliPai	:= ""

LOCAL lInclui	:= .T.

If !Empty(AllTrim(cFil+cTipGui)) .OR. cAlias =='BTP'

	DbSelectArea(cAlias)

	ProcRegua(Len(aTrab))

	For nX := 1 to Len(aTrab)

		cFil	:= xFilial(cAlias)//PLSRETDAD( aTrab[nX],cAlias+"_FILIAL","" )
		cTipGui	:= PLSRETDAD( aTrab[nX],cAlias+"_TIPGUI","" )
		cVerTis	:= PLSRETDAD( aTrab[nX],cAlias+"_TISVER","" )

		Do Case
			Case cAlias == "BCL"
				cFil := _Filial
				cCodOpe := PlsIntPad()
				cChave := cFil+cCodOpe+cTipGui
			Case cAlias == "B7A"
				cB7AAlias		:= PadR( PLSRETDAD( aTrab[nX],"B7A_ALIAS" ,"" ),posicione("SX3",2,"B7A_ALIAS ","X3_TAMANHO") )
				cAliPai		:= PadR( PLSRETDAD( aTrab[nX],"B7A_ALIPAI","" ),posicione("SX3",2,"B7A_ALIPAI","X3_TAMANHO") )
				//
				cChave := cFil+cTipGui+cVerTis+cB7AAlias+cAliPai
				B7A->( DbSetOrder(2) )
			Case cAlias == "B7B"
				cOrdem		:= PLSRETDAD( aTrab[nX],cAlias+"_ORDEM","" )
				cChave := cFil+cTipGui+cVerTis+alltrim(str(cOrdem))
				B7B->( DbSetOrder(2) )
			Case cAlias == "B7C"
				cGrupai	:= PadR(PLSRETDAD( aTrab[nX],"B7C_GRUPAI","" ),posicione("SX3",2,"B7C_GRUPAI","X3_TAMANHO") )
				cOrdem		:= PLSRETDAD( aTrab[nX],"B7C_ORDEM","" )
				cChave := cFil+cTipGui+cVerTis+cGrupai+cOrdem
				B7C->( DbSetOrder(1) )
			Case cAlias == "BTP"
				cCodTab	:= PLSRETDAD( aTrab[nX],"BTP_CODTAB","" )
				cChave 	:= cFil+cCodTab
				BTP->( DbSetOrder(1) )
		EndCase

		lInclui := !&(cAlias)->(DbSeek(cChave))

		RecLock(cAlias,lInclui)

		IncProc(Alltrim(X2Nome(cAlias))+"...")

		If cAlias == "BCL"
				cCampo := PLSRETDAD( aTrab[nX],"BCL_PORGRV","" )
				FieldPut(FieldPos("BCL_PORGRV"),cCampo)

				cCampo := PLSRETDAD( aTrab[nX],"BCL_PORIMP","" )
				FieldPut(FieldPos("BCL_PORIMP"),cCampo)

				cCampo := PLSRETDAD( aTrab[nX],"BCL_PORLOA","" )
				FieldPut(FieldPos("BCL_PORLOA"),cCampo)

				cCampo := PLSRETDAD( aTrab[nX],"BCL_PORVOL","" )
				FieldPut(FieldPos("BCL_PORVOL"),cCampo)

				cCampo := PLSRETDAD( aTrab[nX],"BCL_PORTIT","" )
				FieldPut(FieldPos("BCL_PORTIT"),cCampo)

				cCampo := PLSRETDAD( aTrab[nX],"BCL_PORIMG","" )
				FieldPut(FieldPos("BCL_PORIMG"),cCampo)

				cCampo := PLSRETDAD( aTrab[nX],"BCL_TISVER","" )
				FieldPut(FieldPos("BCL_TISVER"),cCampo)

				cCampo := PLSRETDAD( aTrab[nX],"BCL_DESCRI","" )
				FieldPut(FieldPos("BCL_DESCRI"),cCampo)

		Else

			For nY := 1 to Len(aTrab[nX])

				If !("_FILIAL" $ aTrab[nX][nY][1])
					If ValType(aTrab[nX][nY][2])<>"U"
						FieldPut(FieldPos(aTrab[nX][nY][1]),aTrab[nX][nY][2])
					EndIf
			   	Else
					FieldPut(FieldPos(aTrab[nX][nY][1]),xFilial(cAlias))
				Endif

			Next nY

		EndIf

		MsUnlock()

	Next nX
EndIf


Return
