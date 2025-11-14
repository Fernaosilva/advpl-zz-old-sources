#INCLUDE "PROTHEUS.CH"
#include 'UPDPLSBC.CH'

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSBC()³ Autor ³ Microsiga             ³ Data ³ 11.05.10 ³±±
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

User Function UPDPLSGTIS()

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
Private cCompat   := "UPDPLSGTIS"
Private cChamado  := "TIIMPE"
Private cRef      := "Guias Portal Prestador V3.01.00"
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")
aadd(aSays, "e demais ajustes referentes ao chamado abaixo:")
aadd(aSays,"   Chamado: " + cChamado)
aadd(aSays,"Pacote 2 - Tiss 3.1 ("+ cRef + ")")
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
		nModulo := 33 // modulo SIGAHSP
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa: " + aRecnoSM0[nI][2]+CHR(13)+CHR(10)  //"Empresa: "

		DBSELECTAREA("BEA")
		ProcRegua(8)

		Begin Transaction



			IncProc(STR0016 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ...")
			// Atualiza SX3
			cTexto += FSAtuSX2()

			IncProc("Atualizando dicionário de campos...")   //"Atualizando dicionário de campos..."
			// Atualiza SX3
			cTexto += FSAtuSX3()//PlsAtuSX3()

			IncProc("Atualizando indices...")
			ProcessMessage()
			cTexto += FSAtuSIX( )


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX7         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( STR0024 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de gatilhos"
			cTexto += FSAtuSX7( )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SXB         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( STR0025 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de consultas padrão"
			cTexto += FSAtuSXB( )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os helps                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( STR0026 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Helps de Campo"
			cTexto += FSAtuHlp( )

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

		//RpcClearEnv()
		//If !( lOpen := MyOpenSm0Ex() )
		//	Exit
		//EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os Campos Guia                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)

		If  MsgYesNo("Deseja carregar as configurações das Guias do Portal ?" + CHR(13)+CHR(10) +;
						"Os dados importados se referem à versão 3.01.00 da TISS." + CHR(13)+CHR(10) +;
					   "Efetue um backup das tabelas B7A, B7B, B7C e BCL antes de continuar.","Compatibilizador")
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
±±º Programa ³ FSAtuSX2 º Autor ³ TOTVS Protheus     º Data ³  04/06/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX2   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX2( )
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0
Local cTexto         := "SX2 - Tabelas" + CHR(13) + CHR(10) + " " + CHR(13) + CHR(10) //"SX3 - Dicionário de Campos"

cTexto  += STR0028 + " SX2" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
             "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela B7C
//
aAdd( aSX2, { ;
	'B7C'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'B7C'+cEmpr																, ; //X2_ARQUIVO
	'GRUPOS DE CAMPOS'														, ; //X2_NOME
	'GRUPOS DE CAMPOS'														, ; //X2_NOMESPA
	'GRUPOS DE CAMPOS'														, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Atualizando dicionário
//
//oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	//oProcess:IncRegua2( "Atualizando Arquivos (SX2)..." )

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			cTexto += "Foi incluída a tabela " + aSX2[nI][1] + CRLF
		EndIf

		RecLock( "SX2", .T. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If AllTrim( aEstrut[nJ] ) == "X2_ARQUIVO"
					FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  "0" )
				Else
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

	Else

		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
				cTexto += "Foi alterada chave unica da tabela " + aSX2[nI][1] + CRLF
			Else
				cTexto += "Foi criada   chave unica da tabela " + aSX2[nI][1] + CRLF
			EndIf
		EndIf

	EndIf

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return (cTexto)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX3 º Autor ³ TOTVS Protheus     º Data ³  04/06/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX3(  )
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local cSeqAtu   := ""
Local nI        := 0
Local nJ        := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )
Local cTexto  := "Inicio da Atualizacao" + " SX3" + CRLF + CRLF

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }


//
// Tabela B7B
//
aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'B7B_IMPRIM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Imprime?'																, ; //X3_TITULO
	'Imprime?'																, ; //X3_TITSPA
	'Imprime?'																, ; //X3_TITENG
	'Imprime?'																, ; //X3_DESCRIC
	'Imprime?'																, ; //X3_DESCSPA
	'Imprime?'																, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'S'"																	, ; //X3_RELACAO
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
	'S=Sim;N=Nao'															, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'B7B_NOMXMO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Variavel Por'															, ; //X3_TITULO
	'Variavel Por'															, ; //X3_TITSPA
	'Variavel Por'															, ; //X3_TITENG
	'Variavel do Portal'													, ; //X3_DESCRIC
	'Variavel do Portal'													, ; //X3_DESCSPA
	'Variavel do Portal'													, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'B7B_EDITAR'															, ; //X3_CAMPO
	'L'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Editar?'																, ; //X3_TITULO
	'Editar?'																, ; //X3_TITSPA
	'Editar?'																, ; //X3_TITENG
	'Pode Editar?'															, ; //X3_DESCRIC
	'Pode Editar?'															, ; //X3_DESCSPA
	'Pode Editar?'															, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'B7B_OBRIGA'															, ; //X3_CAMPO
	'L'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Obrigatorio?'															, ; //X3_TITULO
	'Obrigatorio?'															, ; //X3_TITSPA
	'Obrigatorio?'															, ; //X3_TITENG
	'Campo Obrigatorio?'													, ; //X3_DESCRIC
	'Campo Obrigatorio?'													, ; //X3_DESCSPA
	'Campo Obrigatorio?'													, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'B7B_TAMANH'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tamanho'																, ; //X3_TITULO
	'Tamanho'																, ; //X3_TITSPA
	'Tamanho'																, ; //X3_TITENG
	'Tamanho'																, ; //X3_DESCRIC
	'Tamanho'																, ; //X3_DESCSPA
	'Tamanho'																, ; //X3_DESCENG
	'@E 999'																, ; //X3_PICTURE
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
	'POSITIVO()'															, ; //X3_VLDUSER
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
	'B7B'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'B7B_TIPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Campo'															, ; //X3_TITULO
	'Tipo Campo'															, ; //X3_TITSPA
	'Tipo Campo'															, ; //X3_TITENG
	'Tipo do Campo'															, ; //X3_DESCRIC
	'Tipo do Campo'															, ; //X3_DESCSPA
	'Tipo do Campo'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'T=Texto;M=Memo;C=Combo'												, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'B7B_GRUPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Grupo'																	, ; //X3_TITULO
	'Grupo'																	, ; //X3_TITSPA
	'Grupo'																	, ; //X3_TITENG
	'Grupo'																	, ; //X3_DESCRIC
	'Grupo'																	, ; //X3_DESCSPA
	'Grupo'																	, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'B7B_VALID'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	150																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Validacao'																, ; //X3_TITULO
	'Validacao'																, ; //X3_TITSPA
	'Validacao'																, ; //X3_TITENG
	'Validacao'																, ; //X3_DESCRIC
	'Validacao'																, ; //X3_DESCSPA
	'Validacao'																, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'B7B_INIPAD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Inic. Padrao'															, ; //X3_TITULO
	'Inic. Padrao'															, ; //X3_TITSPA
	'Inic. Padrao'															, ; //X3_TITENG
	'Inicializador Padrao'													, ; //X3_DESCRIC
	'Inicializador Padrao'													, ; //X3_DESCSPA
	'Inicializador Padrao'													, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'B7B_F3'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cons. Padrao'															, ; //X3_TITULO
	'Cons. Padrao'															, ; //X3_TITSPA
	'Cons. Padrao'															, ; //X3_TITENG
	'Consulta Padrao'														, ; //X3_DESCRIC
	'Consulta Padrao'														, ; //X3_DESCSPA
	'Consulta Padrao'														, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'B7B_CBOX'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Opcoes Combo'															, ; //X3_TITULO
	'Opcoes Combo'															, ; //X3_TITSPA
	'Opcoes Combo'															, ; //X3_TITENG
	'Opcoes Combo (CBOX)'													, ; //X3_DESCRIC
	'Opcoes Combo (CBOX)'													, ; //X3_DESCSPA
	'Opcoes Combo (CBOX)'													, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'B7B_KEYPRE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Keypress'																, ; //X3_TITULO
	'Keypress'																, ; //X3_TITSPA
	'Keypress'																, ; //X3_TITENG
	'Evento Keypress'														, ; //X3_DESCRIC
	'Evento Keypress'														, ; //X3_DESCSPA
	'Evento Keypress'														, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'B7B_KEYDOW'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'KeyDown'																, ; //X3_TITULO
	'KeyDown'																, ; //X3_TITSPA
	'KeyDown'																, ; //X3_TITENG
	'Evento Keydown'														, ; //X3_DESCRIC
	'Evento Keydown'														, ; //X3_DESCSPA
	'Evento Keydown'														, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'B7B_CHANGE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	150																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'OnChange'																, ; //X3_TITULO
	'OnChange'																, ; //X3_TITSPA
	'OnChange'																, ; //X3_TITENG
	'OnChange'																, ; //X3_DESCRIC
	'OnChange'																, ; //X3_DESCSPA
	'OnChange'																, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'28'																	, ; //X3_ORDEM
	'B7B_ACTION'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	150																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Funcao Campo'															, ; //X3_TITULO
	'Funcao Campo'															, ; //X3_TITSPA
	'Funcao Campo'															, ; //X3_TITENG
	'Funcao especifica do camp'												, ; //X3_DESCRIC
	'Funcao especifica do camp'												, ; //X3_DESCSPA
	'Funcao especifica do camp'												, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'29'																	, ; //X3_ORDEM
	'B7B_GATILH'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Gatilho'																, ; //X3_TITULO
	'Gatilho'																, ; //X3_TITSPA
	'Gatilho'																, ; //X3_TITENG
	'Funcao Gatilho'														, ; //X3_DESCRIC
	'Funcao Gatilho'														, ; //X3_DESCSPA
	'Funcao Gatilho'														, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'30'																	, ; //X3_ORDEM
	'B7B_CHVGAT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Chave Gatilh'															, ; //X3_TITULO
	'Chave Gatilh'															, ; //X3_TITSPA
	'Chave Gatilh'															, ; //X3_TITENG
	'Chave Gatilho'															, ; //X3_DESCRIC
	'Chave Gatilho'															, ; //X3_DESCSPA
	'Chave Gatilho'															, ; //X3_DESCENG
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

//
// Tabela B7C
//
aAdd( aSX3, { ;
	'B7C'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'B7C_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B7C'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'B7C_TIPGUI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo de Guia'															, ; //X3_TITULO
	'Tipo de Guia'															, ; //X3_TITSPA
	'Tipo de Guia'															, ; //X3_TITENG
	'Tipo de Guia'															, ; //X3_DESCRIC
	'Tipo de Guia'															, ; //X3_DESCSPA
	'Tipo de Guia'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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

aAdd( aSX3, { ;
	'B7C'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'B7C_TISVER'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Versao TISS'															, ; //X3_TITULO
	'Versao TISS'															, ; //X3_TITSPA
	'Versao TISS'															, ; //X3_TITENG
	'Versao TISS'															, ; //X3_DESCRIC
	'Versao TISS'															, ; //X3_DESCSPA
	'Versao TISS'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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

aAdd( aSX3, { ;
	'B7C'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'B7C_ORDEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ordem'																	, ; //X3_TITULO
	'Ordem'																	, ; //X3_TITSPA
	'Ordem'																	, ; //X3_TITENG
	'Ordem'																	, ; //X3_DESCRIC
	'Ordem'																	, ; //X3_DESCSPA
	'Ordem'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'€'																		, ; //X3_OBRIGAT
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
	'B7C'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'B7C_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descricao'																, ; //X3_TITULO
	'Descricao'																, ; //X3_TITSPA
	'Descricao'																, ; //X3_TITENG
	'Descricao'																, ; //X3_DESCRIC
	'Descricao'																, ; //X3_DESCSPA
	'Descricao'																, ; //X3_DESCENG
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
	'€'																		, ; //X3_OBRIGAT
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
	'B7C'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'B7C_TIPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo'																	, ; //X3_TITULO
	'Tipo'																	, ; //X3_TITSPA
	'Tipo'																	, ; //X3_TITENG
	'Tipo'																	, ; //X3_DESCRIC
	'Tipo'																	, ; //X3_DESCSPA
	'Tipo'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'C=Grupo de Campos;G=Grid'												, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B7C'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'B7C_GRUPAI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Grupo Pai'																, ; //X3_TITULO
	'Grupo Pai'																, ; //X3_TITSPA
	'Grupo Pai'																, ; //X3_TITENG
	'Grupo Pai'																, ; //X3_DESCRIC
	'Grupo Pai'																, ; //X3_DESCSPA
	'Grupo Pai'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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

aAdd( aSX3, { ;
	'B7C'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'B7C_LINOK'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	75																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fun Incluir'															, ; //X3_TITULO
	'Fun Incluir'															, ; //X3_TITSPA
	'Fun Incluir'															, ; //X3_TITENG
	'Funcao Incluir'														, ; //X3_DESCRIC
	'Funcao Incluir'														, ; //X3_DESCSPA
	'Funcao Incluir'														, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7C'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'B7C_NOMGRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Grid'																, ; //X3_TITULO
	'Nome Grid'																, ; //X3_TITSPA
	'Nome Grid'																, ; //X3_TITENG
	'Nome Grid'																, ; //X3_DESCRIC
	'Nome Grid'																, ; //X3_DESCSPA
	'Nome Grid'																, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7C'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'B7C_VARGRU'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Var. Grupo'															, ; //X3_TITULO
	'Var. Grupo'															, ; //X3_TITSPA
	'Var. Grupo'															, ; //X3_TITENG
	'Nome Variavel Grupo'													, ; //X3_DESCRIC
	'Nome Variavel Grupo'													, ; //X3_DESCSPA
	'Nome Variavel Grupo'													, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'B7C'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'B7C_FUNSAV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	75																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fun. Salvar'															, ; //X3_TITULO
	'Fun. Salvar'															, ; //X3_TITSPA
	'Fun. Salvar'															, ; //X3_TITENG
	'Funcao Salvar'															, ; //X3_DESCRIC
	'Funcao Salvar'															, ; //X3_DESCSPA
	'Funcao Salvar'															, ; //X3_DESCENG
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

//
// Tabela BAU
//
aAdd( aSX3, { ;
	'BAU'																	, ; //X3_ARQUIVO
	'F3'																	, ; //X3_ORDEM
	'BAU_TISVER'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Versao TISS'															, ; //X3_TITULO
	'Versao TISS'															, ; //X3_TITSPA
	'Versao TISS'															, ; //X3_TITENG
	'Versao TISS utilizada'													, ; //X3_DESCRIC
	'Versao TISS utilizada'													, ; //X3_DESCSPA
	'Versao TISS utilizada'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("BVV",M->BAU_TISVER,1)'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'VERTIS'																, ; //X3_F3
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
// Tabela BCL
//
aAdd( aSX3, { ;
	'BCL'																	, ; //X3_ARQUIVO
	'40'																	, ; //X3_ORDEM
	'BCL_PORGRV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	70																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fun Grav Por'															, ; //X3_TITULO
	'Fun Grav Por'															, ; //X3_TITSPA
	'Fun Grav Por'															, ; //X3_TITENG
	'Funcao Gravacao Portal'												, ; //X3_DESCRIC
	'Funcao Gravacao Portal'												, ; //X3_DESCSPA
	'Funcao Gravacao Portal'												, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'BCL'																	, ; //X3_ARQUIVO
	'41'																	, ; //X3_ORDEM
	'BCL_PORIMP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	70																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fun Imp Port'															, ; //X3_TITULO
	'Fun Imp Port'															, ; //X3_TITSPA
	'Fun Imp Port'															, ; //X3_TITENG
	'Funcao Impressao Portal'												, ; //X3_DESCRIC
	'Funcao Impressao Portal'												, ; //X3_DESCSPA
	'Funcao Impressao Portal'												, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'BCL'																	, ; //X3_ARQUIVO
	'42'																	, ; //X3_ORDEM
	'BCL_PORLOA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	70																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fun Por Load'															, ; //X3_TITULO
	'Fun Por Load'															, ; //X3_TITSPA
	'Fun Por Load'															, ; //X3_TITENG
	'Func. Portal Load'														, ; //X3_DESCRIC
	'Func. Portal Load'														, ; //X3_DESCSPA
	'Func. Portal Load'														, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'BCL'																	, ; //X3_ARQUIVO
	'43'																	, ; //X3_ORDEM
	'BCL_PORVOL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	70																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fun Por Volt'															, ; //X3_TITULO
	'Fun Por Volt'															, ; //X3_TITSPA
	'Fun Por Volt'															, ; //X3_TITENG
	'Func. Portal Voltar'													, ; //X3_DESCRIC
	'Func. Portal Voltar'													, ; //X3_DESCSPA
	'Func. Portal Voltar'													, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'BCL'																	, ; //X3_ARQUIVO
	'44'																	, ; //X3_ORDEM
	'BCL_PORTIT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tit. Portal'															, ; //X3_TITULO
	'Tit. Portal'															, ; //X3_TITSPA
	'Tit. Portal'															, ; //X3_TITENG
	'Titulo Portal'															, ; //X3_DESCRIC
	'Titulo Portal'															, ; //X3_DESCSPA
	'Titulo Portal'															, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'BCL'																	, ; //X3_ARQUIVO
	'45'																	, ; //X3_ORDEM
	'BCL_PORIMG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Img. Portal'															, ; //X3_TITULO
	'Img. Portal'															, ; //X3_TITSPA
	'Img. Portal'															, ; //X3_TITENG
	'Imagem Portal'															, ; //X3_DESCRIC
	'Imagem Portal'															, ; //X3_DESCSPA
	'Imagem Portal'															, ; //X3_DESCENG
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

//
// Tabela BCL
//
aAdd( aSX3, { ;
	'BCL'																	, ; //X3_ARQUIVO
	'39'																	, ; //X3_ORDEM
	'BCL_TISVER'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Versao TISS'															, ; //X3_TITULO
	'Versao TISS'															, ; //X3_TITSPA
	'Versao TISS'															, ; //X3_TITENG
	'Versao TISS'															, ; //X3_DESCRIC
	'Versao TISS'															, ; //X3_DESCSPA
	'Versao TISS'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("BVV",M->BCL_TISVER,1)'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''												, ; //X3_RELACAO
	'VERTIS'																, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela BA0
//
aAdd( aSX3, { ;
	'BA0'																	, ; //X3_ARQUIVO
	'90'																	, ; //X3_ORDEM
	'BA0_TISVER'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Versao TISS'															, ; //X3_TITULO
	'Versao TISS'															, ; //X3_TITSPA
	'Versao TISS'															, ; //X3_TITENG
	'Versao TISS'															, ; //X3_DESCRIC
	'Versao TISS'															, ; //X3_DESCSPA
	'Versao TISS'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("BVV",M->BA0_TISVER,1)'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'VERTIS'																, ; //X3_F3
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
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Atualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == "X3_GRPSXG"  } )

aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

//oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajsuta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
			If aSX3[nI][nPosTam] <> SXG->XG_SIZE
				aSX3[nI][nPosTam] := SXG->XG_SIZE
				cTexto += STR0029 + aSX3[nI][nPosCpo] + STR0030 //"O tamanho do campo " , " nao atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += STR0031 + SX3->X3_GRPSXG + "]" + CRLF + CRLF //"   por pertencer ao grupo de campos ["
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq] $ cAlias )
		cAlias += aSX3[nI][nPosArq] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][nPosArq] <> cAliasAtu )
			cSeqAtu   := "00"
			cAliasAtu := aSX3[nI][nPosArq]

			dbSetOrder( 1 )
			SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
			dbSkip( -1 )

			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := SX3->X3_ORDEM
			EndIf

			nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
		EndIf

		nSeqAtu++
		cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )

		RecLock( "SX3", .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If     nJ == nPosOrd  // Ordem
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )

			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		cTexto += STR0032 + aSX3[nI][nPosCpo] + CRLF //"Criado o campo "

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					cTexto +=  STR0029 + aSX3[nI][nPosCpo] + STR0030 //"O tamanho do campo " , " nao atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  STR0031 + SX3->X3_GRPSXG + "]" + CRLF + CRLF //"   por pertencer ao grupo de campos ["
				EndIf
			EndIf
		EndIf

		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )

			If nJ <> nPosOrd  // Ordem
				cTexto += STR0033 + aSX3[nI][nPosCpo] + CRLF //"Alterado o campo "
				cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
				cTexto += STR0034 + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF //"            para ["

				RecLock( "SX3", .F. )
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
				dbCommit()
				MsUnLock()
			EndIf
		Next

	EndIf

	//oProcess:IncRegua2( STR0035 ) //"Atualizando Campos de Tabelas (SX3)..."

Next nI

cTexto += CRLF + STR0036 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return (cTexto)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSIX º Autor ³ TOTVS Protheus     º Data ³  04/06/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSIX   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSIX(  )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0
Local cTexto  := STR0028 + " SIX" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }


aAdd( aSIX, { ;
	'B7A'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'B7A_FILIAL+B7A_TIPGUI+B7A_TISVER+B7A_ALIAS+B7A_ALIPAI'			, ; //CHAVE
	'B7A_FILIAL+B7A_TIPGUI+B7A_TISVER+B7A_ALIAS+B7A_ALIPAI'			, ; //DESCRICAO
	'B7A_FILIAL+B7A_TIPGUI+B7A_TISVER+B7A_ALIAS+B7A_ALIPAI'			, ; //DESCSPA
	'B7A_FILIAL+B7A_TIPGUI+B7A_TISVER+B7A_ALIAS+B7A_ALIPAI'			, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	'IB7A02'																, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'B7B'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_GRUPO+B7B_ORDEM'			, ; //CHAVE
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_GRUPO+B7B_ORDEM'			, ; //DESCRICAO
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_GRUPO+B7B_ORDEM'			, ; //DESCSPA
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_GRUPO+B7B_ORDEM'			, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'B7B'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_ALIAS+B7B_IMPRIM'			, ; //CHAVE
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_ALIAS+B7B_IMPRIM'			, ; //DESCRICAO
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_ALIAS+B7B_IMPRIM'			, ; //DESCSPA
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_ALIAS+B7B_IMPRIM'			, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela B7C
//
aAdd( aSIX, { ;
	'B7C'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B7C_FILIAL+B7C_TIPGUI+B7C_TISVER+B7C_GRUPAI+B7C_ORDEM'			, ; //CHAVE
	'B7C_FILIAL+B7C_TIPGUI+B7C_TISVER+B7C_GRUPAI+B7C_ORDEM'			, ; //DESCRICAO
	'B7C_FILIAL+B7C_TIPGUI+B7C_TISVER+B7C_GRUPAI+B7C_ORDEM'			, ; //DESCSPA
	'B7C_FILIAL+B7C_TIPGUI+B7C_TISVER+B7C_GRUPAI+B7C_ORDEM'			, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Atualizando dicionário
//
//oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		cTexto += STR0037 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Indice criado "
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += STR0038 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Chave do índice alterado "
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
		Else
			cTexto += STR0039 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Indice alterado "
		EndIf
	EndIf

	RecLock( "SIX", !lAlt )
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
	MsUnLock()

	dbCommit()

	If lDelInd
		TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
	EndIf

	//oProcess:IncRegua2( STR0040 ) //"Atualizando índices..."

Next nI

cTexto += CRLF + STR0036 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return (cTexto)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX7 º Autor ³ TOTVS Protheus     º Data ³  04/06/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX7   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX7( )
Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )
Local cTexto  := STR0028 + " SX7" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }


//
// Atualizando dicionário
//
//oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += STR0041 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF //"Foi incluído o gatilho "
		EndIf

		RecLock( "SX7", .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += STR0042 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF //"Foi alterado o gatilho "
		EndIf

		RecLock( "SX7", .F. )
	EndIf

	For nJ := 1 To Len( aSX7[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
		EndIf
	Next nJ

	dbCommit()
	MsUnLock()

	//oProcess:IncRegua2( STR0043 )

Next nI

cTexto += CRLF + STR0036 + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return (cTexto)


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
Local cMsg      := ""
Local nI        := 0
Local nJ        := 0
Local cTexto  	:= STR0028 + " SXB" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }


//
// Atualizando dicionário
//
//oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				cTexto += STR0044 + aSXB[nI][1] + CRLF //"Foi incluída a consulta padrão "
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
					cTexto += STR0045 + aSXB[nI][1] + CRLF //"Foi Alterada a consulta padrao "
				EndIf

			Next

		EndIf

	EndIf

	//oProcess:IncRegua2( STR0046 ) //"Atualizando Consultas Padroes (SXB)..."

Next nI

cTexto += CRLF + STR0036 + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return (cTexto)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuHlp º Autor ³ TOTVS Protheus     º Data ³  04/06/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

DEFAULT cTexto  := STR0028 + " " + "Helps de Campos" + CRLF + CRLF //"Inicio da Atualizacao"

//oProcess:IncRegua2( STR0047 ) //"Atualizando Helps de Campos ..."

//
// Helps Tabela B7B
//
aHlpPor := {}
aAdd( aHlpPor, 'Informa se o campo será impresso na guia' )
aAdd( aHlpPor, 'do remote.' )
aAdd( aHlpPor, 'Caso informado "Não", o campo aparecerá' )
aAdd( aHlpPor, 'apenas na guia do portal.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_IMPRIM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_IMPRIM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o nome da variável do' )
aAdd( aHlpPor, 'componente.' )
aAdd( aHlpPor, 'Este nome será utilizado para' )
aAdd( aHlpPor, 'referenciar o componente nas funçoes de' )
aAdd( aHlpPor, 'validaçao e gravaçao.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_NOMXMO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_NOMXMO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informa se o campo pode ser editado ou' )
aAdd( aHlpPor, 'não.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_EDITAR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_EDITAR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informa se o campo é obrigatorio para o' )
aAdd( aHlpPor, 'formulario' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_OBRIGA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_OBRIGA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tamanho do campo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_TAMANH", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_TAMANH" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do campo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_TIPO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_TIPO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o grupo de campos da guia.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_GRUPO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_GRUPO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a função ou expressão advpl para' )
aAdd( aHlpPor, 'validar o campo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_VALID ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_VALID" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Inicializador padrão do campo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_INIPAD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_INIPAD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Consulta Padrão' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_F3    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_F3" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe as opçoes do combo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_CBOX  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_CBOX" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Evento que será executado no evento' )
aAdd( aHlpPor, 'Keypress do componente' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_KEYPRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_KEYPRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Função que será executada no evento' )
aAdd( aHlpPor, 'keydown do componente' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_KEYDOW", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_KEYDOW" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Funçao chamada no evento onchange do' )
aAdd( aHlpPor, 'objeto.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_CHANGE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_CHANGE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Cria um botão ao lado do campo que chama' )
aAdd( aHlpPor, 'a funçao especificada' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_ACTION", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_ACTION" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Funçao criada para retornar dados que' )
aAdd( aHlpPor, 'serão gatilhados por este campo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_GATILH", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_GATILH" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campos que serão utilizados para' )
aAdd( aHlpPor, 'posicionar o registro que será' )
aAdd( aHlpPor, 'gatilhado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_CHVGAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_CHVGAT" + CRLF

//
// Helps Tabela B7C
//
aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Guia' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7C_TIPGUI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7C_TIPGUI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Versão TISS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7C_TISVER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7C_TISVER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Ordem sequencial dos Grupos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7C_ORDEM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7C_ORDEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Grupo que será apresentada' )
aAdd( aHlpPor, 'no portal' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7C_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7C_DESCRI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do Grupo de Campos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7C_TIPO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7C_TIPO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Grupo Pai' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7C_GRUPAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7C_GRUPAI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Funçao executada ao clicar no botão' )
aAdd( aHlpPor, 'incluir do grid' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7C_LINOK ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7C_LINOK" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome dado ao objeto do grid' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7C_NOMGRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7C_NOMGRI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o nome da variável do grupo. E' )
aAdd( aHlpPor, 'utilizado, entre outras coisas, para' )
aAdd( aHlpPor, 'aumentar e diminuir automaticamente o' )
aAdd( aHlpPor, 'grupo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7C_VARGRU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7C_VARGRU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a funçao que será executada ao' )
aAdd( aHlpPor, 'clicar no botão salvar do grid' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7C_FUNSAV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7C_FUNSAV" + CRLF

//
// Helps Tabela BAU
//
aHlpPor := {}
aAdd( aHlpPor, 'Versao TISS utilizada pelo prestador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBAU_TISVER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BAU_TISVER" + CRLF

//
// Helps Tabela BCL
//
aHlpPor := {}
aAdd( aHlpPor, 'Funcão que será utilizada para gravar a' )
aAdd( aHlpPor, 'guia no portal' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBCL_PORGRV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BCL_PORGRV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Função utilizada para imprimir a guia no' )
aAdd( aHlpPor, 'portal' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBCL_PORIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BCL_PORIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Funçao que será executada no' )
aAdd( aHlpPor, 'carregamento da guia no portal' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBCL_PORLOA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BCL_PORLOA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Funçao executada pelo botão voltar' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBCL_PORVOL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BCL_PORVOL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Titulo que será exibido na guia do' )
aAdd( aHlpPor, 'portal' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBCL_PORTIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BCL_PORTIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Imagem que sera exibida na guia do' )
aAdd( aHlpPor, 'portal.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBCL_PORIMG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BCL_PORIMG" + CRLF

cTexto += CRLF + "Final da Atualizacao" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return(cTexto)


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
Function LoadGTISS()
LOCAL nI		:= {}

LOCAL aB7A		:= {}
LOCAL aB7B		:= {}
LOCAL aB7C		:= {}
LOCAL aBCL		:= {}

Local aTabelas :={aB7A,aB7B,aB7C,aBCL}

Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","   "},{"B7A_ALIAS","BEA"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BEA')+BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT+DTOS(BEA_DATPRO)+BEA_HORPRO)                           "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA1"},{"B7A_ALIAS","BTS"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BTS')+(BA1->BA1_MATVID)                                                                                        "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA1"},{"B7A_ALIAS","BA3"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BA3')+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)                                                                  "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA3"},{"B7A_ALIAS","BI3"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BI3')+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)                                                                  "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BAU"},{"B7A_ALIAS","BB8"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BB8')+BAU->BAU_CODIGO+BEA->(BEA_OPEMOV+BEA_CODLOC)                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BAU"},{"B7A_ALIAS","BB0"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BB0')+BAU->BAU_CODBB0                                                                                          "},{"B7A_CONDIC","EMPTY(BEA->BEA_REGEXE)                                                                                                                                "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BD5"},{"B7A_ALIAS","BE2"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BE2')+BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT )                                                      "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BD6"},{"B7A_ALIAS","BR8"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BR8')+BD6->(BD6_CODPAD+BD6_CODPRO)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE2"},{"B7A_ALIAS","BD6"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BD6')+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)+BE2->(BE2_SEQUEN+BE2_CODPAD+BE2_CODPRO)    "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BEA"},{"B7A_ALIAS","BA0"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BA0')+BEA->(BEA_OPEUSR)                                                                                        "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BEA"},{"B7A_ALIAS","BA1"},{"B7A_INDICE","2"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BA1')+BEA->(BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG)                                                       "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BEA"},{"B7A_ALIAS","BAU"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BAU')+BEA->BEA_CODRDA                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BEA"},{"B7A_ALIAS","BD5"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BD5')+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI)                                                       "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BEA"},{"B7A_ALIAS","BB0"},{"B7A_INDICE","4"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BB0')+BEA->(BEA_ESTEXE+BEA_REGEXE+BEA_SIGEXE)                                                                  "},{"B7A_CONDIC","! EMPTY(BEA->BEA_REGEXE)                                                                                                                              "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BEA"},{"B7A_ALIAS","BAQ"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BAQ')+BEA->(BEA_OPEMOV+BEA_CODESP)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BEA"},{"B7A_ALIAS","BD5"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BD5')+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI)                                                       "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","01"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BR8"},{"B7A_ALIAS","BR4"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BR4')+BR8->BR8_CODPAD                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","   "},{"B7A_ALIAS","BEA"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BEA')+BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT+DTOS(BEA_DATPRO)+BEA_HORPRO)                           "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA1"},{"B7A_ALIAS","BTS"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BTS')+(BA1->BA1_MATVID)                                                                                        "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA1"},{"B7A_ALIAS","BI3"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BI3')+BA1->(BA1_CODINT+BA1_CODPLA+BA1_VERSAO)                                                                  "},{"B7A_CONDIC","!EMPTY(BA1->BA1_CODPLA)                                                                                                                               "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA3"},{"B7A_ALIAS","BA3"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BA3')+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)                                                                  "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA3"},{"B7A_ALIAS","BI3"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BI3')+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)                                                                  "},{"B7A_CONDIC","!EMPTY(BA1->BA3_CODPLA)                                                                                                                               "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BAU"},{"B7A_ALIAS","BB8"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BB8')+BAU->BAU_CODIGO+BEA->(BEA_OPEMOV+BEA_CODLOC)                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BD5"},{"B7A_ALIAS","BD6"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BD6')+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)+BE2->(BE2_SEQUEN+BE2_CODPAD+BE2_CODPRO)    "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BD6"},{"B7A_ALIAS","BAQ"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BAQ')+BD6->(BD6_OPEEXE+BD6_CODESP)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BD6"},{"B7A_ALIAS","BB0"},{"B7A_INDICE","4"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BB0')+BD6->(BD6_ESTEXE+BD6_REGEXE+BD6_SIGEXE)                                                                  "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE2"},{"B7A_ALIAS","BR8"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BR8')+BE2->(BE2_CODPAD+BE2_CODPRO)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BD6"},{"B7A_ALIAS","BD7"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BD7')+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)                                 "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BD7"},{"B7A_ALIAS","BWT"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BWT')+BD7->(BD7_CODOPE+BD7_CODTPA)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE2"},{"B7A_ALIAS","BD5"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BD5')+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI)                                                       "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE2"},{"B7A_ALIAS","BGR"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BGR')+BE2->(BE2_OPEMOV+BE2_VIA)                                                                                "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BEA"},{"B7A_ALIAS","BA0"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BA0')+BEA->(BEA_OPEUSR)                                                                                        "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BEA"},{"B7A_ALIAS","BA1"},{"B7A_INDICE","2"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BA1')+BEA->(BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG)                                                       "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BEA"},{"B7A_ALIAS","BAU"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BAU')+BEA->BEA_CODRDA                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BEA"},{"B7A_ALIAS","BE2"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BE2')+BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT )                                                      "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BEA"},{"B7A_ALIAS","BDR"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BDR')+BEA->(BEA_OPEMOV+BEA_TIPADM)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","02"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BR8"},{"B7A_ALIAS","BR4"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BR4')+BR8->BR8_CODPAD                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","   "},{"B7A_ALIAS","BE4"},{"B7A_INDICE","2"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BE4')+BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)                                                       "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA1"},{"B7A_ALIAS","BA3"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BA3')+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)                                                                  "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA1"},{"B7A_ALIAS","BG9"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BG9')+BA1->(BA1_CODINT+BA1_CODEMP)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA1"},{"B7A_ALIAS","BI3"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BI3')+BA1->(BA1_CODINT+BA1_CODPLA+BA1_VERSAO)                                                                  "},{"B7A_CONDIC","!EMPTY(BA1->BA1_CODPLA)                                                                                                                               "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA1"},{"B7A_ALIAS","BTS"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BTS')+BA1->BA1_MATVID                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA3"},{"B7A_ALIAS","BI3"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BI3')+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)                                                                  "},{"B7A_CONDIC","EMPTY(BA1->BA1_CODPLA)                                                                                                                                "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BA0"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BA0')+ BE4->(BE4_OPEUSR)                                                                                       "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BI4"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BI4')+BE4->BE4_PADINT                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BA1"},{"B7A_INDICE","2"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BA1')+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)                                                       "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BAU"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BAU')+BE4->BE4_CODRDA                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BAQ"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BAQ')+BE4->(BE4_CODOPE+BE4_CODESP)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BB0"},{"B7A_INDICE","4"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BB0')+BE4->(BE4_ESTSOL+BE4_REGSOL+BE4_SIGLA)                                                                   "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BDR"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BDR')+BE4->(BE4_CODOPE+BE4_TIPADM)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BEJ"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BEJ')+BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)                                                       "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BR8"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BR8')+BEJ->(BEJ_CODPAD+BEJ_CODPRO)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BR8"},{"B7A_ALIAS","BD6"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BD6')+BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV)+BEJ->(BEJ_SEQUEN+BEJ_CODPAD+BEJ_CODPRO)    "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BR8"},{"B7A_ALIAS","BQV"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BQV') + BE4->(BE4_CODOPE + BE4->BE4_ANOINT + BE4->BE4_MESINT + BE4->BE4_NUMINT)                                "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BR8"},{"B7A_ALIAS","BN5"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BN5')+BQV->(BQV_OPEUSR+BQV_PADCON)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BR8"},{"B7A_ALIAS","BR4"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BR4')+BR8->BR8_CODPAD                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","03"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BB8"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","xFilial('BB8')+BE4->(BE4_CODRDA+BE4_CODOPE+BE4_CODLOC)                                                                  "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","   "},{"B7A_ALIAS","BE4"},{"B7A_INDICE","2"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BE4')+BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)                                                       "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA1"},{"B7A_ALIAS","BA3"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BA3')+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)                                                                  "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA1"},{"B7A_ALIAS","BG9"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BG9')+BA1->(BA1_CODINT+BA1_CODEMP)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA1"},{"B7A_ALIAS","BI3"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BI3')+BA1->(BA1_CODINT+BA1_CODPLA+BA1_VERSAO)                                                                  "},{"B7A_CONDIC","!EMPTY(BA1->BA1_CODPLA)                                                                                                                               "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA1"},{"B7A_ALIAS","BTS"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BTS')+BA1->BA1_MATVID                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BA3"},{"B7A_ALIAS","BI3"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BI3')+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)                                                                  "},{"B7A_CONDIC","EMPTY(BA1->BA1_CODPLA)                                                                                                                                "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BD6"},{"B7A_ALIAS","BD7"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BD7')+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)                                 "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BD7"},{"B7A_ALIAS","BWT"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BWT')+BD7->(BD7_CODOPE+BD7_CODTPA)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BB8"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BB8')+BE4->(BE4_CODRDA+BE4_CODOPE+BE4_CODLOC)                                                                  "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BA0"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BA0')+ BE4->(BE4_OPEUSR)                                                                                       "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BI4"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BI4')+BE4->BE4_PADINT                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BA1"},{"B7A_INDICE","2"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BA1')+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)                                                       "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BAU"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BAU')+BE4->BE4_CODRDA                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BAQ"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BAQ')+BE4->(BE4_CODOPE+BE4_CODESP)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BB0"},{"B7A_INDICE","4"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BB0')+BE4->(BE4_ESTSOL+BE4_REGSOL+BE4_SIGLA)                                                                   "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BDR"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BDR')+BE4->(BE4_CODOPE+BE4_TIPADM)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BEJ"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BEJ')+BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)                                                       "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BR8"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BR8')+BEJ->(BEJ_CODPAD+BEJ_CODPRO)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BB8"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BB8')+BE4->(BE4_CODRDA+BE4_CODOPE+BE4_CODLOC)                                                                  "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BE4"},{"B7A_ALIAS","BIY"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BIY')+BE4->(BE4_CODOPE+BE4_TIPALT)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BEJ"},{"B7A_ALIAS","BGR"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BGR')+BEJ->(BEJ_CODOPE+BEJ_VIA)                                                                                "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BR8"},{"B7A_ALIAS","BD6"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BD6')+BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV)+BEJ->(BEJ_SEQUEN+BEJ_CODPAD+BEJ_CODPRO)    "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BR8"},{"B7A_ALIAS","BQV"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BQV') + BE4->(BE4_CODOPE + BE4->BE4_ANOINT + BE4->BE4_MESINT + BE4->BE4_NUMINT)                                "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BR8"},{"B7A_ALIAS","BN5"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BN5')+BQV->(BQV_OPEUSR+BQV_PADCON)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","05"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BR8"},{"B7A_ALIAS","BR4"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BR4')+BR8->BR8_CODPAD                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","06"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","   "},{"B7A_ALIAS","B0D"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('B0D')+B0D->(B0D_OPEMOV+B0D_ANOAUT+B0D_MESAUT+B0D_NUMAUT)                                                       "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","06"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","B0D"},{"B7A_ALIAS","BE4"},{"B7A_INDICE","2"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BE4')+B0D->B0D_NUMINT                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","06"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","B0D"},{"B7A_ALIAS","BAU"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BAU')+B0D->B0D_RDACON                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","06"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","B0D"},{"B7A_ALIAS","B0E"},{"B7A_INDICE","2"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('B0E')+B0D->(B0D_OPEMOV+B0D_ANOAUT+B0D_MESAUT+B0D_NUMAUT)                                                       "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","06"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","B0E"},{"B7A_ALIAS","BWT"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BWT')+PLSINTPAD()+B0D->B0D_GRAPAR                                                                              "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","06"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","B0E"},{"B7A_ALIAS","BR8"},{"B7A_INDICE","1"},{"B7A_TIPO","1"},{"B7A_DADPES","XFILIAL('BR8')+B0E->(B0E_CODPAD+B0E_CODPRO)                                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","06"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BAU"},{"B7A_ALIAS","BI4"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BI4')+B0D->B0D_TIPACO                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","06"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BAU"},{"B7A_ALIAS","BB8"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BB8')+BAU->BAU_CODIGO+B0D->(B0D_OPEMOV+B0D_CODLDP)                                                             "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7A,{{"B7A_FILIAL","  "},{"B7A_TIPGUI","06"},{"B7A_TISVER","3.01.00"},{"B7A_ALIPAI","BR8"},{"B7A_ALIAS","BR4"},{"B7A_INDICE","1"},{"B7A_TIPO","0"},{"B7A_DADPES","XFILIAL('BR4')+BR8->BR8_CODPAD                                                                                          "},{"B7A_CONDIC","                                                                                                                                                      "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         3},{"B7B_DESCRI","NUM GUIA OPERADORA  "},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumAut             "},{"B7B_TAMANH",        28},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         1},{"B7B_DESCRI","REGISTRO ANS        "},{"B7B_DADPAD","'teste'             "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BA0"},{"B7B_CAMPO","BA0->BA0_SUSEP            "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cRegAns             "},{"B7B_TAMANH",         6},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         5},{"B7B_DESCRI","VALID CARTEIRINHA   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BA1"},{"B7B_CAMPO","BA1->BA1_DTVLCR           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cVldCarteira        "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=SToD(HttpSession->aVldCartao[4])%>           "},{"B7B_GRUPO","002"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         7},{"B7B_DESCRI","NOME BENEFICIARIO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BA1"},{"B7B_CAMPO","BA1->BA1_NOMUSR           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNomeUsu            "},{"B7B_TAMANH",        70},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpSession->aVldCartao[1]%>                 "},{"B7B_GRUPO","002"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        16},{"B7B_DESCRI","COD CBOS            "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BAQ"},{"B7B_CAMPO","BAQ->BAQ_CBOS             "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCbos               "},{"B7B_TAMANH",        10},{"B7B_TIPO","C"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         9},{"B7B_DESCRI","CODIGO CONTRATADO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BAU"},{"B7B_CAMPO","IIF(LEN(ALLTRIM(BAU->BAU_CPFCGC)) == 11, TRANSFORM(BAU->BAU_CPFCGC, '@R 999.999.999-99'), TRANSFORM(BAU->BAU_CPFCGC, '@R 99.999.999/9999-99'))              "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCnpfCpf            "},{"B7B_TAMANH",        14},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        10},{"B7B_DESCRI","NOME CONTRATADO     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BAU"},{"B7B_CAMPO","BAU->BAU_NOME             "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNomeRdaExe         "},{"B7B_TAMANH",        70},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        12},{"B7B_DESCRI","NOME EXECUTANTE     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB0"},{"B7B_CAMPO","BB0->BB0_NOME             "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cProSaud            "},{"B7B_TAMANH",        40},{"B7B_TIPO","C"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpPost->cProSaud %>  "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","HttpSession->PROSAUD               "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        13},{"B7B_DESCRI","CONSELHO PROFISSIONA"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB0"},{"B7B_CAMPO","BB0->BB0_CODSIG           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodSig             "},{"B7B_TAMANH",         7},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        14},{"B7B_DESCRI","NUM CONSELHO        "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB0"},{"B7B_CAMPO","BB0->BB0_NUMCR            "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumCr              "},{"B7B_TAMANH",        15},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        15},{"B7B_DESCRI","UF                  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB0"},{"B7B_CAMPO","BB0->BB0_ESTADO           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cEstado             "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        11},{"B7B_DESCRI","CODIGO CNES         "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB8"},{"B7B_CAMPO","TRANSFORM(BB8->BB8_CNES,PESQPICT('BB8','BB8_CNES'))                   "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCnes               "},{"B7B_TAMANH",         7},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        18},{"B7B_DESCRI","DATA ATENDIMENTO    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_DATPRO           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","dDtAtend            "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=Date()%>               "},{"B7B_GRUPO","005"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        19},{"B7B_DESCRI","TIPO CONSULTA       "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_TIPCON           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cTpCon              "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","005"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cTpCon&cVldGen=52&F3CmpDes=cTpCon&Busca=52','jF3','yes')  "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        22},{"B7B_DESCRI","VALOR UNITARIO PROC "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","ROUND(BD6->BD6_VLRPAG / BD6->BD6_QTDPRO, 2)     "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cVlrPro             "},{"B7B_TAMANH",         9},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpSession->cVlrPro%>                       "},{"B7B_GRUPO","005"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         2},{"B7B_DESCRI","NUMERO GUIA PRESTADO"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","BEA->(BEA_OPEMOV+'.'+BEA_ANOAUT+'.'+BEA_MESAUT+'-'+BEA_NUMAUT)        "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumPre             "},{"B7B_TAMANH",        28},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         4},{"B7B_DESCRI","NUMERO DA CARTEIRA  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","PSRETCART()               "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumeCart           "},{"B7B_TAMANH",        20},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=Iif( !HttpSession->aVldCartao[10], HttpSession->aVldCartao[2] , HttpSession->aVldCartao[11] )%>               "},{"B7B_GRUPO","002"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         6},{"B7B_DESCRI","ATEND RECEM NASCIDO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","IIF(BEA->BEA_ATERNA=='1','S','N')               "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cAtendRN            "},{"B7B_TAMANH",         1},{"B7B_TIPO","C"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","002"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","1=Sim;2=Nao  "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        17},{"B7B_DESCRI","INDICA ACIDENTE     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","BEA->BEA_INDACI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cIndAcid            "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cIndAcid&cVldGen=36&F3CmpDes=cIndAcid&Busca=36','jF3','yes')                    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        23},{"B7B_DESCRI","OBSERVACAO          "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO"," ALLTRIM(BEA->BEA_MSG01) + ' ' + ALLTRIM(BEA->BEA_MSG02)              "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cObs                "},{"B7B_TAMANH",       120},{"B7B_TIPO","M"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","005"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        24},{"B7B_DESCRI","DATA/ASS MEDICO     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","DDATABASE                 "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cAssMed             "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","005"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        25},{"B7B_DESCRI","DATA/ASS BENEFICIARI"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","DDATABASE                 "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cAssBen             "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","005"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        20},{"B7B_DESCRI","CODIGO TABELA       "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR4"},{"B7B_CAMPO","BR4->BR4_CODPAD           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodPad             "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpSession->cCodPad%>                       "},{"B7B_GRUPO","005"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        21},{"B7B_DESCRI","CODIGO PROCEDIMENTO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->(BR8_CODPAD+BR8_CODPSA)                    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodPro             "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","fChkCodProCon('cCodPad','cCodPro','','0','cNumeCart','cRda')   "},{"B7B_INIPAD","<%=HttpSession->cCodCons%>                      "},{"B7B_GRUPO","005"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BR8C&F3Nome=cCodPro&F3CmpDes=cCodPro&cVldGen='+cCodPad.value,'jF3','yes')                  "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","01"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         8},{"B7B_DESCRI","CARTAO NASCIONAL SAU"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BTS"},{"B7B_CAMPO","BTS->BTS_NRCRNA           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumCarSau          "},{"B7B_TAMANH",        15},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpSession->aVldCartao[9]%>                 "},{"B7B_GRUPO","002"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         7},{"B7B_DESCRI","NUM GUIA OPERADORA  "},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cGuiaOpe            "},{"B7B_TAMANH",        20},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        20},{"B7B_DESCRI","ASSINATURA SOLICITAN"},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","SOLASS              "},{"B7B_TAMANH",        15},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        56},{"B7B_DESCRI","DATA PROC SERIE     "},{"B7B_DADPAD","PLSDARRAY()         "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","00"},{"B7B_NOMXMO","dDataExe            "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=Date()%>               "},{"B7B_GRUPO","009"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        57},{"B7B_DESCRI","ASSINATURA BENEFICIA"},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","ASSBEN              "},{"B7B_TAMANH",        15},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","009"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        58},{"B7B_DESCRI","OBSERVACAO          "},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cObs                "},{"B7B_TAMANH",       200},{"B7B_TIPO","M"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","010"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        66},{"B7B_DESCRI","ASSIN RESP AUTORIZAC"},{"B7B_DADPAD","'  '                "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","ASSRES              "},{"B7B_TAMANH",        15},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","010"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        67},{"B7B_DESCRI","ASSIN BENEFICIARIO  "},{"B7B_DADPAD","'  '                "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","ASSBEN2             "},{"B7B_TAMANH",        15},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","010"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        68},{"B7B_DESCRI","ASSIN CONTRATADO    "},{"B7B_DADPAD","'  '                "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","ASSCON              "},{"B7B_TAMANH",        15},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","010"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         1},{"B7B_DESCRI","REGISTRO ANS        "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BA0"},{"B7B_CAMPO","BA0->BA0_SUSEP            "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cRegAns             "},{"B7B_TAMANH",         6},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         6},{"B7B_DESCRI","DATA VALID SENHA    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","BEA->BEA_VALSEN           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","36"},{"B7B_NOMXMO","dDtValid            "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpSession->aVldCartao[6]%>                 "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         9},{"B7B_DESCRI","VALID CARTEIRINHA   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BA1"},{"B7B_CAMPO","BA1->BA1_DTVLCR           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cVldCarteira        "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpSession->aVldCartao[4]%>                 "},{"B7B_GRUPO","002"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        10},{"B7B_DESCRI","NOME BENEFICIARIO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BA1"},{"B7B_CAMPO","BA1->BA1_NOMUSR           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNomeUsu            "},{"B7B_TAMANH",        70},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpSession->aVldCartao[1]%>                 "},{"B7B_GRUPO","002"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        55},{"B7B_DESCRI","COD CBOS            "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BAQ"},{"B7B_CAMPO","BAQ->BAQ_CBOS             "},{"B7B_CONDIC","!EMPTY(BE2->BE2_REGEXE)   "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCbosExe            "},{"B7B_TAMANH",         8},{"B7B_TIPO","C"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","013"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        29},{"B7B_DESCRI","CODIGO EXECUTANTE   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BAU"},{"B7B_CAMPO","IIF(LEN(ALLTRIM(BAU->BAU_CPFCGC)) == 11, TRANSFORM(BAU->BAU_CPFCGC, '@R 999.999.999-99'), TRANSFORM(BAU->BAU_CPFCGC, '@R 99.999.999/9999-99'))              "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCnpjCpfExe         "},{"B7B_TAMANH",        15},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","005"},{"B7B_GATILH","PLGATPRE            "},{"B7B_CHVGAT","cCnpjCpfExe               "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        30},{"B7B_DESCRI","NOME EXECUTANTE     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BAU"},{"B7B_CAMPO","BAU->BAU_NOME             "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNomeRdaExe         "},{"B7B_TAMANH",        40},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","005"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        50},{"B7B_DESCRI","CPF EXECUTANTE      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB0"},{"B7B_CAMPO","IIF(LEN(ALLTRIM(BB0->BB0_CGC)) == 11, TRANSFORM(BB0->BB0_CGC, '@R 999.999.999-99'), TRANSFORM(BB0->BB0_CGC, '@R 99.999.999/9999-99'))  "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCpfExe             "},{"B7B_TAMANH",        16},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","013"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        51},{"B7B_DESCRI","NOME EXECUTANTE     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB0"},{"B7B_CAMPO","BB0->BB0_NOME             "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cProExe             "},{"B7B_TAMANH",        40},{"B7B_TIPO","C"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","013"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","fProfSau(this.value,'E');                "},{"B7B_EDITAR",.F.},{"B7B_ACTION","ChamaPoP('W_PPLFINCPR.APW','_blank','no');                     "},{"B7B_IMPRIM","S"},{"B7B_CBOX","HttpSession->PROSAUD               "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        52},{"B7B_DESCRI","CONSELHO PROFISSIONA"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB0"},{"B7B_CAMPO","BB0->BB0_CODSIG           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodSigExe          "},{"B7B_TAMANH",         7},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","013"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        53},{"B7B_DESCRI","NUM CONSELHO        "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB0"},{"B7B_CAMPO","BB0->BB0_NUMCR            "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumCrExe           "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","013"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        54},{"B7B_DESCRI","UF                  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB0"},{"B7B_CAMPO","BB0->BB0_ESTADO           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cEstSigExe          "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","013"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        31},{"B7B_DESCRI","CODIGO CNES         "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB8"},{"B7B_CAMPO","TRANSFORM(BB8->BB8_CNES,PESQPICT('BB8','BB8_CNES'))                   "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCnesExe            "},{"B7B_TAMANH",         7},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","005"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        36},{"B7B_DESCRI","DATA ATENDIMENTO    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE2"},{"B7B_CAMPO","BE2->BE2_DATPRO           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","dDtExe              "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","012"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        37},{"B7B_DESCRI","HORA ATENDIMENTO    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE2"},{"B7B_CAMPO","BE2->BE2_HORPRO           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cHorIniSExe         "},{"B7B_TAMANH",         5},{"B7B_TIPO","T"},{"B7B_VALID","validaCmp(this, 'hora','Horario invalido');                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","012"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'99:99');               "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        38},{"B7B_DESCRI","HORA FINAL          "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE2"},{"B7B_CAMPO","BE2->BE2_HORFIM           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cHorFinSExe         "},{"B7B_TAMANH",         5},{"B7B_TIPO","T"},{"B7B_VALID","validaCmp(this, 'hora','Horario invalido');                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","012"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'99:99');               "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        45},{"B7B_DESCRI","FATOR RED / ACRESC  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_PERC1            "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nRedAcreSExe        "},{"B7B_TAMANH",         6},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","012"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","return FormatMoeda(this, event, ',', '.');              "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        46},{"B7B_DESCRI","VALOR UNITARIO      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","ROUND(BD6->BD6_VLRPAG / BD6->BD6_QTDPRO, 2)     "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nVlrUniSExe         "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","fCalcVal(this.value,cQtdSExe.value,nVlrTotSExe)                "},{"B7B_INIPAD","    "},{"B7B_GRUPO","012"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","return FormatMoeda(this, event, ',', '.');              "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        47},{"B7B_DESCRI","VALOR PAGO          "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nVlrTotSExe         "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","012"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","return FormatMoeda(this, event, ',', '.');              "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        48},{"B7B_DESCRI","SEQUENCIA           "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_SEQUEN           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nSeqRef             "},{"B7B_TAMANH",         3},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","013"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        59},{"B7B_DESCRI","TOTAL PROCEDIMENTOS "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.T.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","BE2->BE2_QTDPRO > 0 .AND. BR8->BR8_TPPROC == '0'                      "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nTotPro             "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","010"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        60},{"B7B_DESCRI","TOTAL TAXAS         "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.T.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","BE2->BE2_QTDPRO > 0 .AND. BR8->BR8_TPPROC == '3'                      "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nTotTax             "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","010"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        61},{"B7B_DESCRI","TOTAL DE MATERIAIS  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.T.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","BE2->BE2_QTDPRO > 0 .AND. BR8->BR8_TPPROC == '1'                      "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nTotMat             "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","010"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        62},{"B7B_DESCRI","TOTAL DE OPME       "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.T.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","BE2->BE2_QTDPRO > 0 .AND. BR8->BR8_TPPROC == '5'                      "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nVlrTotOExeG        "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","010"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        63},{"B7B_DESCRI","TOTAL DE MEDICAMENTO"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.T.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","BE2->BE2_QTDPRO > 0 .AND. BR8->BR8_TPPROC == '2'                      "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nTotMed             "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","010"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        64},{"B7B_DESCRI","TOTAL GASES MEDIC   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.T.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","BE2->BE2_QTDPRO > 0 .AND. BR8->BR8_TPPROC == '7'                      "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nTotGas             "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","010"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        65},{"B7B_DESCRI","TOTAL GERAL         "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","nTotGerGui          "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","010"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        21},{"B7B_DESCRI","CARATER ATENDIMENTO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BDR"},{"B7B_CAMPO","BDR->BDR_CARINT           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCarSolicit         "},{"B7B_TAMANH",         1},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","2   "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        27},{"B7B_DESCRI","QTD SOLICITADA      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE2"},{"B7B_CAMPO","BE2->BE2_QTDSOL           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cQtdSSol            "},{"B7B_TAMANH",         3},{"B7B_TIPO","T"},{"B7B_VALID","fChkQtdPro('cCodPadSSol','cCodProSSol','cQtdSSol')             "},{"B7B_INIPAD","1   "},{"B7B_GRUPO","011"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        28},{"B7B_DESCRI","QTD AUTORIZADA      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE2"},{"B7B_CAMPO","BE2->(BE2_QTDPRO)         "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cQtdAutSSol         "},{"B7B_TAMANH",         3},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","011"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        42},{"B7B_DESCRI","QTD REALIZADA       "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE2"},{"B7B_CAMPO","BE2->(BE2_QTDPRO)         "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cQtdSExe            "},{"B7B_TAMANH",         3},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","1   "},{"B7B_GRUPO","012"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        44},{"B7B_DESCRI","TECNICA UTILIZADA   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE2"},{"B7B_CAMPO","BE2->BE2_TECUTI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cTecSExe            "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","012"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cTecSExe&cVldGen=48&F3CmpDes=cTecSExe&Busca=48','jF3','yes')                    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         2},{"B7B_DESCRI","NUMERO GUIA PRESTADO"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","BEA->(BEA_OPEMOV+'.'+BEA_ANOAUT+'.'+BEA_MESAUT+'-'+BEA_NUMAUT)        "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumAut             "},{"B7B_TAMANH",        21},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","fChamLibera(cNumAut.value)               "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'9999.9999.99-99999999');                     "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         3},{"B7B_DESCRI","NUMERO GUIA INTERNAC"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","IIF(!EMPTY(BEA->BEA_GUIPRI),BEA->BEA_GUIPRI,POSICIONE('BD5',1,XFILIAL('BD5')+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI),'BD5_GUIPRI'))              "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumInt             "},{"B7B_TAMANH",        20},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         4},{"B7B_DESCRI","DATA DA AUTORIZACAO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","BEA->BEA_DTDIGI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","dDtAut              "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=Date()%>               "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         5},{"B7B_DESCRI","SENHA               "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","BEA->BEA_SENHA            "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cSenha              "},{"B7B_TAMANH",        16},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         8},{"B7B_DESCRI","NUMERO CARTEIRINHA  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","PSRETCART()               "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumeCart           "},{"B7B_TAMANH",        17},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=Iif( !HttpSession->aVldCartao[10], HttpSession->aVldCartao[2] , HttpSession->aVldCartao[11] )%>               "},{"B7B_GRUPO","002"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        12},{"B7B_DESCRI","RECEM NASCIDO       "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","IIF(BEA->BEA_ATERNA=='1','S','N')               "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cAtendRN            "},{"B7B_TAMANH",         1},{"B7B_TIPO","C"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","002"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","1=Sim;2=Nao  "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        13},{"B7B_DESCRI","CODIGO SOLICITANTE  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","PSRETSOL(1)               "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCnpjCpfSol         "},{"B7B_TAMANH",        16},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        14},{"B7B_DESCRI","NOME SOLICITANTE    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","PSRETSOL(2)               "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNomeRdaSol         "},{"B7B_TAMANH",        40},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","HttpSession->PROSAUD               "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        15},{"B7B_DESCRI","NOME SOL. P. JURIDIC"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","BEA->BEA_NOMSOL           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cProSol             "},{"B7B_TAMANH",        40},{"B7B_TIPO","C"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","fProfSau(this.value,'S');                "},{"B7B_EDITAR",.T.},{"B7B_ACTION","ChamaPoP('W_PPLFINCPR.APW','_blank','no');                     "},{"B7B_IMPRIM","S"},{"B7B_CBOX","HttpSession->PROSAUD               "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        16},{"B7B_DESCRI","REG. SOLICITANTE    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","BEA->BEA_SIGLA            "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodSigSol          "},{"B7B_TAMANH",         7},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        17},{"B7B_DESCRI","NUM, CON, REG.      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","BEA->BEA_REGSOL           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumCrSol           "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        18},{"B7B_DESCRI","EST. CON. REG       "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","BEA->BEA_ESTSOL           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cEstSigSol          "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        19},{"B7B_DESCRI","CBO                 "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","POSICIONE('BAQ',1,XFILIAL('BAQ')+BEA->(BEA_OPEMOV+BEA_CODESP),'BAQ_CBOS')                  "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCbosSol            "},{"B7B_TAMANH",         8},{"B7B_TIPO","C"},{"B7B_VALID","                    "},{"B7B_INIPAD","2   "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        22},{"B7B_DESCRI","DATA SOLICITACAO    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","BEA->BEA_DATSOL           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","dDtSolicit          "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=Date()%>               "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        23},{"B7B_DESCRI","INDICACAO CLINICA   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","ALLTRIM(BEA->BEA_INDCLI)+' '+ALLTRIM(BEA->BEA_INDCL2)                 "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cIndCliSol          "},{"B7B_TAMANH",       500},{"B7B_TIPO","M"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        32},{"B7B_DESCRI","TIPO ATENDIMENTO    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","BEA->BEA_TIPATE           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cTpAteExe           "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","006"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cTpAteExe&cVldGen=50&F3CmpDes=cTpAteExe&Busca=50','jF3','yes')                  "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        33},{"B7B_DESCRI","INDICACAO ACIDENTE  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","BEA->BEA_INDACI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cIndAcid            "},{"B7B_TAMANH",         1},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","006"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cIndAcid&cVldGen=36&F3CmpDes=cIndAcid&Busca=36','jF3','yes')                    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        34},{"B7B_DESCRI","TIPO CONSULTA       "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","BEA->BEA_TIPCON           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cTipCon             "},{"B7B_TAMANH",         1},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","006"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cTpCon&cVldGen=52&F3CmpDes=cTpCon&Busca=52','jF3','yes')  "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        35},{"B7B_DESCRI","MOTIVO ENCERRAMENTO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEA"},{"B7B_CAMPO","BEA->BEA_TIPSAI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cTpSai              "},{"B7B_TAMANH",         1},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","006"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cTpSai&cVldGen=39&F3CmpDes=cTpSai&Busca=39','jF3','yes')  "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        43},{"B7B_DESCRI","VIA ACESSO          "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BGR"},{"B7B_CAMPO","BGR->BGR_VIATIS           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cViaSExe            "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","012"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cViaSExe&cVldGen=61&F3CmpDes=cViaSExe&Busca=61','jF3','yes')                    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        24},{"B7B_DESCRI","TABELA PROCEDIMENTO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR4"},{"B7B_CAMPO","BR4->BR4_CODPAD           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","00"},{"B7B_NOMXMO","cCodPadSSol         "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpSession->cCodPad%>                       "},{"B7B_GRUPO","011"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        39},{"B7B_DESCRI","TABELA PROCEDIMENTO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR4"},{"B7B_CAMPO","BR4->BR4_CODPAD           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","00"},{"B7B_NOMXMO","cCodPadSExe         "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpSession->cCodPad%>                       "},{"B7B_GRUPO","012"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        25},{"B7B_DESCRI","CODIGO PROCEDIMENTO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->(BR8_CODPAD+BR8_CODPSA)                    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","00"},{"B7B_NOMXMO","cCodProSSol         "},{"B7B_TAMANH",        16},{"B7B_TIPO","T"},{"B7B_VALID","fChkCodPro('cCodPadSSol','cCodProSSol','cDesProSSol','0,1,2,3,4,6,7,8','cNumeCart','cRda')                "},{"B7B_INIPAD","    "},{"B7B_GRUPO","011"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BR8P&F3Nome=cCodProSSol&F3CmpDes=cCodProSSol,cDesProSSol&cVldGen='+cCodPadSSol.value,'jF3','yes');              "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        26},{"B7B_DESCRI","DESCRICAO PROC      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->(BR8_DESCRI)         "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cDesProSSol         "},{"B7B_TAMANH",        40},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","011"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        40},{"B7B_DESCRI","CODIGO PROCEDIMENTO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->(BR8_CODPAD+BR8_CODPSA)                    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","00"},{"B7B_NOMXMO","cCodProSExe         "},{"B7B_TAMANH",        16},{"B7B_TIPO","T"},{"B7B_VALID","fChkCodPro('cCodPadSExe','cCodProSExe','cDesProSExe','0,1,2,3,4,6,7,8','cNumeCart','cRda')                "},{"B7B_INIPAD","    "},{"B7B_GRUPO","012"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BR8P&F3Nome=cCodProSExe&F3CmpDes=cCodProSExe,cDesProSExe&cVldGen='+cCodPadSExe.value,'jF3','yes');              "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        41},{"B7B_DESCRI","DESCRICAO PROC      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->(BR8_DESCRI)         "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cDesProSExe         "},{"B7B_TAMANH",        40},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","012"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        11},{"B7B_DESCRI","CARTAO NACIONAL SAUD"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BTS"},{"B7B_CAMPO","BTS->BTS_NRCRNA           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumCarSau          "},{"B7B_TAMANH",        15},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpSession->aVldCartao[9]%>                 "},{"B7B_GRUPO","002"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","02"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        49},{"B7B_DESCRI","GRAU PARTICIPACAO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BWT"},{"B7B_CAMPO","' '                       "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cGraPartExe         "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","013"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cGraPartExe&cVldGen=35&F3CmpDes=cGraPartExe&Busca=35','jF3','yes')              "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         3},{"B7B_DESCRI","NUM GUIA OPERADORA  "},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cGuiaOpe            "},{"B7B_TAMANH",        21},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        47},{"B7B_DESCRI","ASS. SOLICITANTE    "},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cAssSol             "},{"B7B_TAMANH",         0},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","006"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        48},{"B7B_DESCRI","ASS. BENEFICIARIO   "},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cAssBen             "},{"B7B_TAMANH",         0},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","006"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        49},{"B7B_DESCRI","ASS. RESP AUTORIZACA"},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cAssResp            "},{"B7B_TAMANH",         0},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","006"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         1},{"B7B_DESCRI","REGISTRO ANS        "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BA0"},{"B7B_CAMPO","BA0->BA0_SUSEP            "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cRegAns             "},{"B7B_TAMANH",        15},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         7},{"B7B_DESCRI","NUMERO CARTEIRINHA  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BA1"},{"B7B_CAMPO","PSRETCART()               "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumeCart           "},{"B7B_TAMANH",        20},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=Iif( !HttpSession->aVldCartao[10], HttpSession->aVldCartao[2] , HttpSession->aVldCartao[11] )%>               "},{"B7B_GRUPO","002"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         8},{"B7B_DESCRI","VALID CARTEIRINHA   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BA1"},{"B7B_CAMPO","BA1->BA1_DTVLCR           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cVldCarteira        "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=SToD(HttpSession->aVldCartao[4])%>           "},{"B7B_GRUPO","002"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        10},{"B7B_DESCRI","NOME BENEFICIARIO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BA1"},{"B7B_CAMPO","BA1->BA1_NOMUSR           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNomeUsu            "},{"B7B_TAMANH",        70},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpSession->aVldCartao[1]%>                 "},{"B7B_GRUPO","002"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        18},{"B7B_DESCRI","CODIGO CBO          "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BAQ"},{"B7B_CAMPO","BAQ->BAQ_CBOS             "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCbosSol            "},{"B7B_TAMANH",         1},{"B7B_TIPO","C"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        19},{"B7B_DESCRI","COD SOLIC. NA OPERAD"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BAU"},{"B7B_CAMPO","IIF(LEN(ALLTRIM(BAU->BAU_CPFCGC)) == 11, TRANSFORM(BAU->BAU_CPFCGC, '@R 999.999.999-99'), TRANSFORM(BAU->BAU_CPFCGC, '@R 99.999.999/9999-99'))              "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCnpjSolT           "},{"B7B_TAMANH",        14},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        12},{"B7B_DESCRI","CODIGO CONTRATADO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB0"},{"B7B_CAMPO","IIF(LEN(ALLTRIM(BB0->BB0_CGC)) == 11, TRANSFORM(BB0->BB0_CGC, '@R 999.999.999-99'), TRANSFORM(BB0->BB0_CGC, '@R 99.999.999/9999-99'))  "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCnpjCpfSol         "},{"B7B_TAMANH",        14},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        13},{"B7B_DESCRI","NOME CONTRATADO     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB0"},{"B7B_CAMPO","BB0->BB0_NOME             "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNomeRdaSol         "},{"B7B_TAMANH",        70},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        43},{"B7B_DESCRI","LOCAL EXECUCAO      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB8"},{"B7B_CAMPO","BB8->BB8_DESLOC           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNomeRdaAut         "},{"B7B_TAMANH",        70},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","006"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        44},{"B7B_DESCRI","CODIGO CNES         "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB8"},{"B7B_CAMPO","TRANSFORM(BB8->BB8_CNES, PESQPICT('BB8','BB8_CNES'))                  "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCnesAut            "},{"B7B_TAMANH",         7},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","006"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        22},{"B7B_DESCRI","CARATER INTERNACAO  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BDR"},{"B7B_CAMPO","BDR->BDR_CARINT           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCarSolicit         "},{"B7B_TAMANH",         1},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         2},{"B7B_DESCRI","NUMERO GUIA PRESTADO"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->(BE4_CODOPE+'.'+BE4_ANOINT+'.'+BE4_MESINT+'-'+BE4_NUMINT)        "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumAut             "},{"B7B_TAMANH",        21},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","fChamDadInt(cNumAut.value);return false;                       "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","return TxtBoxFormat(this, event,'9999.9999.99-99999999');                     "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         4},{"B7B_DESCRI","DATA AUTORIZACAO    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_DATPRO           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","dDtAut              "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         5},{"B7B_DESCRI","SENHA               "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_SENHA            "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cSenha              "},{"B7B_TAMANH",         20},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         6},{"B7B_DESCRI","DATA VALID SENHA    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_DATVAL           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","dDtValid            "},{"B7B_TAMANH",        8},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","001"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         9},{"B7B_DESCRI","ATEND RECEM NASCIDO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","IIF(BE4->BE4_ATERNA=='1','S','N')               "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cAtenRN             "},{"B7B_TAMANH",         1},{"B7B_TIPO","C"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","002"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","1=Sim;2=Nao  "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        14},{"B7B_DESCRI","NOME SOLICITANTE    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_NOMSOL           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cProSol             "},{"B7B_TAMANH",        70},{"B7B_TIPO","C"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","fProfSau(this.value,'S');        																																	  "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","HttpSession->PROSAUD               "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","manutString(event); vwaitAjax(event,'S'); return false; 													"}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        15},{"B7B_DESCRI","CONSELHO SOLICITANTE"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_SIGLA            "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodSigSol          "},{"B7B_TAMANH",         7},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        16},{"B7B_DESCRI","REGISTRO CONSELHO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_REGSOL           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumCrSol           "},{"B7B_TAMANH",        15},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        17},{"B7B_DESCRI","UF CONSELHO         "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_ESTSOL           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cEstSigSol          "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","003"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        20},{"B7B_DESCRI","NOME HOSP. / LOCAL  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","POSICIONE('BB8',1,XFILIAL('BB8')+BE4->(BE4_CODRDA+BE4_OPERDA+BE4_CODLOC),'BB8_DESLOC')     "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNomeSolT           "},{"B7B_TAMANH",        70},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpSession->RDASOLT[01]:cNAME%>             "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","fRdaSolT(this.value)                     "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        21},{"B7B_DESCRI","DATA SUGERIDA INTERN"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_PRVINT           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","dDSPrAH             "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=Date()%>               "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        23},{"B7B_DESCRI","TIPO INTERNACAO     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","PSRETINT(BE4->BE4_GRPINT, BE4->BE4_TIPINT )     "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cTpIntern           "},{"B7B_TAMANH",         1},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cTpIntern&cVldGen=57&F3CmpDes=cTpIntern&Busca=57','jF3','yes')                  "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        24},{"B7B_DESCRI","REGIME INTERNACAO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_REGINT           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cRegInter           "},{"B7B_TAMANH",         0},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cRegInter&cVldGen=41&F3CmpDes=cRegInter&Busca=41','jF3','yes')                  "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        25},{"B7B_DESCRI","QTD DIARIAS SOLICITA"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_DIASSO           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cQtdDSol            "},{"B7B_TAMANH",         3},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        26},{"B7B_DESCRI","PREVISAO DE OPME    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","IIF(BE4->BE4_PREOPE=='0','S','N')               "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        27},{"B7B_DESCRI","PREVISAO QUIMEOTERAP"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","IIF(BE4->BE4_PREQUI=='0','S','N')               "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        28},{"B7B_DESCRI","INDICACAO CLINICA   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","ALLTRIM(BE4->BE4_INDCLI)+' '+ALLTRIM(BE4->BE4_INDCL2)                 "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cIndCliSol          "},{"B7B_TAMANH",         0},{"B7B_TIPO","M"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        29},{"B7B_DESCRI","CID 10 PRINCIPAL    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_CID              "},{"B7B_CONDIC","GETMV( 'MV_PLSICID' ,, .T. )                    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCid                "},{"B7B_TAMANH",         5},{"B7B_TIPO","T"},{"B7B_VALID","fChkCid(this)       "},{"B7B_INIPAD","    "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLSF3BA9&F3Nome=Cid&F3CmpDes=cCid','jF3','yes');return false;            "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        30},{"B7B_DESCRI","CID 2               "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_CIDSEC           "},{"B7B_CONDIC","GETMV( 'MV_PLSICID' ,, .T. )                    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCid2               "},{"B7B_TAMANH",         5},{"B7B_TIPO","T"},{"B7B_VALID","fChkCid(this)       "},{"B7B_INIPAD","    "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLSF3BA9&F3Nome=Cid2&F3CmpDes=cCid2','jF3','yes');                       "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        31},{"B7B_DESCRI","CID 3               "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_CID3             "},{"B7B_CONDIC","GETMV( 'MV_PLSICID' ,, .T. )                    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCid3               "},{"B7B_TAMANH",         5},{"B7B_TIPO","T"},{"B7B_VALID","fChkCid(this)       "},{"B7B_INIPAD","    "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLSF3BA9&F3Nome=Cid3&F3CmpDes=cCid3','jF3','yes');                       "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        32},{"B7B_DESCRI","CID 4               "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_CID4             "},{"B7B_CONDIC","GETMV( 'MV_PLSICID' ,, .T. )                    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCid4               "},{"B7B_TAMANH",         5},{"B7B_TIPO","T"},{"B7B_VALID","fChkCid(this)       "},{"B7B_INIPAD","    "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLSF3BA9&F3Nome=Cid4&F3CmpDes=cCid4','jF3','yes');                       "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        33},{"B7B_DESCRI","INDICACAO ACIDENTE  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_INDACI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cIndAcid            "},{"B7B_TAMANH",         1},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","004"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BTQ&F3Nome=cIndAcid&cVldGen=36&F3CmpDes=cIndAcid&Busca=36','jF3','yes')                    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        39},{"B7B_DESCRI","DATA ADM HOSPITAL   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_PRVINT           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","dDPrAH              "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","006"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        40},{"B7B_DESCRI","QTD DIARIAS         "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_DIASIN           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cQtdDAut            "},{"B7B_TAMANH",         3},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","006"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        45},{"B7B_DESCRI","OBS / JUSTIFICATIVA "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","ALLTRIM(BE4->BE4_MSG01) + ' ' + ALLTRIM(BE4->BE4_MSG02)               "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cObs                "},{"B7B_TAMANH",       120},{"B7B_TIPO","M"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","006"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        46},{"B7B_DESCRI","DATA SOLICITACAO    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_DTDIGI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","dDtEmissao          "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=Date()%>               "},{"B7B_GRUPO","006"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.T.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        37},{"B7B_DESCRI","QTD SOLICITADA      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEJ"},{"B7B_CAMPO","BEJ->BEJ_QTDSOL           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cQtdSSol            "},{"B7B_TAMANH",         3},{"B7B_TIPO","T"},{"B7B_VALID","fChkQtdProInt('cCodPadSSol','cCodProSSol','cQtdSSol')          "},{"B7B_INIPAD","'1'                       "},{"B7B_GRUPO","008"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        38},{"B7B_DESCRI","QTD AUTORIZADA      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BEJ"},{"B7B_CAMPO","IIF(BE4->BE4_STATUS == '3' .OR. BEJ->BEJ_STATUS == '0',0,BEJ->BEJ_QTDPRO)                  "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cQtdAutSSol         "},{"B7B_TAMANH",         3},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","008"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        41},{"B7B_DESCRI","TIPO ACOMODACAO     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BN5"},{"B7B_CAMPO","BN5->BN5_CODEDI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cTpAcom             "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","006"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        42},{"B7B_DESCRI","CODIGO EXECUTANTE   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BN5"},{"B7B_CAMPO","BN5->BN5_NOMEDI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCnpjCpfAut         "},{"B7B_TAMANH",        14},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","006"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        34},{"B7B_DESCRI","TABELA              "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR4"},{"B7B_CAMPO","BR4->BR4_CODPAD           "},{"B7B_CONDIC","(GETNEWPAR('MV_PLNAUT',0) == 0, .F., .T.) .OR. BEJ->BEJ_STATUS <> '0'                      "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodPadSSol         "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpSession->cCodPad%>                       "},{"B7B_GRUPO","008"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        35},{"B7B_DESCRI","CODIGO PROCEDIMENTO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->(BR8_CODPAD+BR8_CODPSA)"},{"B7B_CONDIC","(GETNEWPAR('MV_PLNAUT',0) == 0, .F., .T.) .OR. BEJ->BEJ_STATUS <> '0'                      "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodProSSol         "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","fChkCodProInt('cCodPadSSol','cCodProSSol','cDesProSSol','0,1,2,3,4,6,7,8','cNumeCart','cRda')             "},{"B7B_INIPAD","    "},{"B7B_GRUPO","008"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BR8P&F3Nome=cCodProSSol&F3CmpDes=cCodProSSol,cDesProSSol&cVldGen='+cCodPadSSol.value,'jF3','yes');              "},;
	{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        36},{"B7B_DESCRI","DESC PROCEDIMENTO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->BR8_DESCRI           "},{"B7B_CONDIC","(GETNEWPAR('MV_PLNAUT',0) == 0, .F., .T.) .OR. BEJ->BEJ_STATUS <> '0'                      "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cDesProSSol         "},{"B7B_TAMANH",        60},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","008"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        11},{"B7B_DESCRI","CARTAO NACIONAL SAUD"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BTS"},{"B7B_CAMPO","BTS->BTS_NRCRNA           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cNumCarSau          "},{"B7B_TAMANH",        15},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpSession->aVldCartao[9]%>                 "},{"B7B_GRUPO","002"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         7},{"B7B_DESCRI","NUMERO GUIA OPERADOR"},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        62},{"B7B_DESCRI","DATA ASS CONTRATO   "},{"B7B_DADPAD","stod('')            "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        63},{"B7B_DESCRI","ASS CONTRATO        "},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        64},{"B7B_DESCRI","ASS AUDIT OPERADORA "},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         1},{"B7B_DESCRI","REGISTRO ANS        "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BA0"},{"B7B_CAMPO","BA0->BA0_SUSEP            "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         8},{"B7B_DESCRI","NUMERO CARTEIRINHA  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BA1"},{"B7B_CAMPO","PSRETCART()               "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         9},{"B7B_DESCRI","VALID CARTEIRINHA   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BA1"},{"B7B_CAMPO","BA1->BA1_DTVLCR           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        10},{"B7B_DESCRI","NOME BENEFICIARIO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BA1"},{"B7B_CAMPO","BA1->BA1_NOMUSR           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        53},{"B7B_DESCRI","CODIGO CBO          "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BAQ"},{"B7B_CAMPO","BAQ->BAQ_CBOS             "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        13},{"B7B_DESCRI","CODIGO CONTRATADO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BAU"},{"B7B_CAMPO","IIF(LEN(ALLTRIM(BAU->BAU_CPFCGC)) == 11, TRANSFORM(BAU->BAU_CPFCGC, '@R 999.999.999-99'), TRANSFORM(BAU->BAU_CPFCGC, '@R 99.999.999/9999-99'))              "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        14},{"B7B_DESCRI","NOME CONTRATADO     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BAU"},{"B7B_CAMPO","BAU->BAU_NOME             "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        15},{"B7B_DESCRI","CODIGO CNES         "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB8"},{"B7B_CAMPO","TRANSFORM(BB8->BB8_CNES, PESQPICT('BB8','BB8_CNES'))                  "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        40},{"B7B_DESCRI","QTD AUTORIZADA      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_QTDPRO           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        34},{"B7B_DESCRI","DATA ATENDIMENTO    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_DATPRO           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        35},{"B7B_DESCRI","HORA INICIAL PROCED "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_HORPRO           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        36},{"B7B_DESCRI","HORA FINAL PROCED   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_HORFIM           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        42},{"B7B_DESCRI","TECNICA UTILIZADA   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_TECUTI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        43},{"B7B_DESCRI","FATOR REDUC / ACRESC"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_PERC1            "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        44},{"B7B_DESCRI","VALOR UNITARIO PROC "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","ROUND(BD6->BD6_VLRPAG / BD6->BD6_QTDPRO, 2)     "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        45},{"B7B_DESCRI","VALOR TOTAL PROC    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","ROUND(BD6->BD6_VLRPAG, 2)                       "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        55},{"B7B_DESCRI","TOTAL DIARIAS       "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.T.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","BR8->BR8_TPPROC == '4'    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        54},{"B7B_DESCRI","TOTAL PROCEDIMENTOS "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.T.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","BR8->BR8_TPPROC == '0'    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        56},{"B7B_DESCRI","TOTAL TAXAS         "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.T.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","BR8->BR8_TPPROC == '3'    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        57},{"B7B_DESCRI","TOTAL DE MATERIAIS  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.T.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","BR8->BR8_TPPROC == '1'    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        58},{"B7B_DESCRI","TOTAL DE OPME       "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.T.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","BR8->BR8_TPPROC == '5'    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        59},{"B7B_DESCRI","TOTAL DE MEDICAMENTO"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.T.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","BR8->BR8_TPPROC == '2'    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        60},{"B7B_DESCRI","TOTAL GASES MEDIC   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.T.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","BR8->BR8_TPPROC == '7'    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        61},{"B7B_DESCRI","TOTAL GERAL         "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD6"},{"B7B_CAMPO","BD6->BD6_VLRPAG           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        48},{"B7B_DESCRI","CODIGO EXECUTANTE   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD7"},{"B7B_CAMPO","BD7->BD7_CODRDA           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        46},{"B7B_DESCRI","SEQ. REF.           "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD7"},{"B7B_CAMPO","STRZERO(VAL(BD7->BD7_SEQUEN), 2, 0)             "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        49},{"B7B_DESCRI","NOME EXECUTANTE     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD7"},{"B7B_CAMPO","POSICIONE('BAU',1,XFILIAL('BAU')+BD7->BD7_CODRDA,'BAU_NOME')          "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        50},{"B7B_DESCRI","CR EXECUTANTE       "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD7"},{"B7B_CAMPO","POSICIONE('BAU',1,XFILIAL('BAU')+BD7->BD7_CODRDA,'BAU_SIGLCR')        "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        51},{"B7B_DESCRI","NUM CR EXECUTANTE   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD7"},{"B7B_CAMPO","POSICIONE('BAU',1,XFILIAL('BAU')+BD7->BD7_CODRDA,'BAU_CONREG')        "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        52},{"B7B_DESCRI","UF CR EXECUTANTE    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BD7"},{"B7B_CAMPO","POSICIONE('BAU',1,XFILIAL('BAU')+BD7->BD7_CODRDA,'BAU_ESTCR')         "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        16},{"B7B_DESCRI","CARATER INTERNACAO  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BDR"},{"B7B_CAMPO","BDR->BDR_CARINT           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         2},{"B7B_DESCRI","NUMERO GUIA PRESTADO"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->(BE4_CODOPE+'.'+BE4_ANOINT+'.'+BE4_MESINT+'-'+BE4_NUMINT)        "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         3},{"B7B_DESCRI","NUMERO GUIA SOLICITA"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->(BE4_CODOPE+'.'+BE4_CODLDP+'.'+BE4_CODPEG+'-'+BE4_NUMERO)        "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         4},{"B7B_DESCRI","DATA AUTORIZACAO    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_DATPRO           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         5},{"B7B_DESCRI","SENHA               "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_SENHA            "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         6},{"B7B_DESCRI","DATA VALID SENHA    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_DATVAL           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        12},{"B7B_DESCRI","ATEND RECEM NASCIDO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","IIF(BE4->BE4_ATERNA=='1','S','N')               "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        22},{"B7B_DESCRI","TIPO INTERNACAO     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","PSRETINT(BE4->BE4_GRPINT, BE4->BE4_TIPINT )     "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        23},{"B7B_DESCRI","REGIME INTERNACAO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_REGINT           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        24},{"B7B_DESCRI","CID 10 PRINCIPAL    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_CID              "},{"B7B_CONDIC","GETMV( 'MV_PLSICID' ,, .T. )                    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        25},{"B7B_DESCRI","CID 2               "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_CIDSEC           "},{"B7B_CONDIC","GETMV( 'MV_PLSICID' ,, .T. )                    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        26},{"B7B_DESCRI","CID 3               "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_CID3             "},{"B7B_CONDIC","GETMV( 'MV_PLSICID' ,, .T. )                    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        27},{"B7B_DESCRI","CID 4               "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_CID4             "},{"B7B_CONDIC","GETMV( 'MV_PLSICID' ,, .T. )                    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        28},{"B7B_DESCRI","INDICACAO ACIDENTE  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_INDACI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        65},{"B7B_DESCRI","OBS / JUSTIFICATIVA "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","ALLTRIM(BE4->BE4_MSG01) + ' ' + ALLTRIM(BE4->BE4_MSG02)               "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        17},{"B7B_DESCRI","TIPO DE FATURAMENTO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_TIPFAT           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        18},{"B7B_DESCRI","DATA INICIO FATURAME"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_DTINIF           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        19},{"B7B_DESCRI","HORA INICIO FATURAME"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_HRINIF           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        20},{"B7B_DESCRI","DATA FIM FATURAMENTO"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_DTFIMF           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        21},{"B7B_DESCRI","HORA FIM FATURAMENTO"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_HRFIMF           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        30},{"B7B_DESCRI","NUM DECLA NASC VIVO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_NRDCNV           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        31},{"B7B_DESCRI","CID 10 OBITO        "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_CIDOBT           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        32},{"B7B_DESCRI","NUMERO DECLA OBITO  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_NRDCOB           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        33},{"B7B_DESCRI","INDICADOR DO DE RN  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","IIF(BE4->BE4_OBTPRE > 0 .OR. BE4->BE4_OBTTAR > 0,'S','N')             "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        41},{"B7B_DESCRI","VIA ACESSO          "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BGR"},{"B7B_CAMPO","BGR->BGR_VIATIS           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        29},{"B7B_DESCRI","MOTIVO ENCERRAMENTO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BIY"},{"B7B_CAMPO","BIY->BIY_MOTSAI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        37},{"B7B_DESCRI","TABELA              "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR4"},{"B7B_CAMPO","BR4->BR4_CODPAD           "},{"B7B_CONDIC","(GETNEWPAR('MV_PLNAUT',0) == 0, .F., .T.) .OR. BEJ->BEJ_STATUS <> '0'                      "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        38},{"B7B_DESCRI","CODIGO PROCEDIMENTO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->(BR8_CODPAD+BR8_CODPSA)                    "},{"B7B_CONDIC","(GETNEWPAR('MV_PLNAUT',0) == 0, .F., .T.) .OR. BEJ->BEJ_STATUS <> '0'                      "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        39},{"B7B_DESCRI","DESC PROCEDIMENTO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->BR8_DESCRI           "},{"B7B_CONDIC","(GETNEWPAR('MV_PLNAUT',0) == 0, .F., .T.) .OR. BEJ->BEJ_STATUS <> '0'                      "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        11},{"B7B_DESCRI","CARTAO NACIONAL SAUD"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BTS"},{"B7B_CAMPO","BTS->BTS_NRCRNA           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","05"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        47},{"B7B_DESCRI","GRAU PARTICIPACAO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BWT"},{"B7B_CAMPO","BWT->BWT_CODEDI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         5},{"B7B_DESCRI","NUM GUIA OPERADORA  "},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        38},{"B7B_DESCRI","ASS EXECUTANTE      "},{"B7B_DADPAD","' '                 "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         1},{"B7B_DESCRI","REGISTRO ANS        "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_REGANS           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         2},{"B7B_DESCRI","NUMERO GUIA PRESTADO"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->(B0D_CODOPE+'.'+B0D_ANOAUT+'.'+B0D_MESAUT+'.'+B0D_NUMAUT)        "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         6},{"B7B_DESCRI","NUMERO CARTEIRINHA  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_NUMCAR           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         7},{"B7B_DESCRI","NOME                "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_NOME             "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        11},{"B7B_DESCRI","CODIGO CNES         "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","TRANSFORM(B0D->B0D_CNES, PESQPICT('BB8','BB8_CNES'))                  "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        13},{"B7B_DESCRI","NOME CONTRATADO     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_NRDAEX           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        14},{"B7B_DESCRI","CNES PRESTADOR      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","TRANSFORM(B0D->B0D_CNESEX, PESQPICT('BB8','BB8_CNES'))                "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        15},{"B7B_DESCRI","NOME EXECUTANTE     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_NOMEXE           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        16},{"B7B_DESCRI","CON REGIONAL        "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_SICONS           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        17},{"B7B_DESCRI","NUMERO CR           "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_NUCONS           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        18},{"B7B_DESCRI","UF                  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_UFCONS           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        35},{"B7B_DESCRI","OBS/JUSTIFICATIVA   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_OBSERV           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        37},{"B7B_DESCRI","DATA EMISSAO        "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0D"},{"B7B_CAMPO","B0D->B0D_DATGUI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        23},{"B7B_DESCRI","DATA PROCEDIMENTO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","B0E->B0E_DATPRO           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        24},{"B7B_DESCRI","HORA INICIAL        "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","B0E->B0E_HORINI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        25},{"B7B_DESCRI","HORA FINAL          "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","B0E->B0E_HORFIM           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        29},{"B7B_DESCRI","QTDE                "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","B0E->B0E_QTDPRO           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        30},{"B7B_DESCRI","VIA DE ACESSO       "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","B0E->B0E_VIACES           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        31},{"B7B_DESCRI","TECNICA UTILIZADA   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","B0E->B0E_TECUTI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        32},{"B7B_DESCRI","FATOR RED/ACRESC    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","B0E->B0E_REDACR           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        22},{"B7B_DESCRI","GRAU PART           "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","BWT->BWT_CODEDI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        33},{"B7B_DESCRI","VALOR UNITARIO      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","ROUND(B0E->B0E_VALOR, 2)  "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        34},{"B7B_DESCRI","VALOR TOTAL         "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","ROUND(B0E->B0E_VALTOT, 2)                       "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        36},{"B7B_DESCRI","VALOR TOTAL HONORARI"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","B0E"},{"B7B_CAMPO","ROUND(B0E->B0E_VALTOT, 2)                       "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        12},{"B7B_DESCRI","CODIGO CONTRATADO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BAU"},{"B7B_CAMPO","PSCGCRDA()                "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         9},{"B7B_DESCRI","CODIGO NA OPERADORA "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB8"},{"B7B_CAMPO","BB8->BB8_CODLOC           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        10},{"B7B_DESCRI","NOME LOCAL ATEND    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BB8"},{"B7B_CAMPO","BB8->BB8_DESLOC           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         3},{"B7B_DESCRI","NUMERO GUIA INTERNAC"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->(BE4_CODOPE+'.'+BE4_ANOINT+'.'+BE4_MESINT+'.'+BE4_NUMINT)        "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         4},{"B7B_DESCRI","SENHA               "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_SENHA            "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",         8},{"B7B_DESCRI","ATENDIMENTO RN      "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","IIF(BE4->BE4_ATERNA=='1','S','N')               "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        19},{"B7B_DESCRI","CODIGO CBO          "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","POSICIONE('BAQ',1,XFILIAL('BAQ')+BE4->(BE4_OPEMOV+BE4_CODESP),'BAQ_CBOS')                  "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        20},{"B7B_DESCRI","DATA INICIO FATURAME"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_DTINIF           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        21},{"B7B_DESCRI","DATA FIM FATURAMENTO"},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BE4"},{"B7B_CAMPO","BE4->BE4_DTFIMF           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        26},{"B7B_DESCRI","TABELA              "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR4"},{"B7B_CAMPO","BR4->BR4_CODPAD           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        27},{"B7B_DESCRI","COD PROCEDIMENTO    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->BR8_CODPSA           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","06"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        28},{"B7B_DESCRI","DESC PROCEDIMENTO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","BR8"},{"B7B_CAMPO","BR8->BR8_DESCRI           "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","                    "},{"B7B_TAMANH",         0},{"B7B_TIPO"," "},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","   "},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","S"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        50},{"B7B_DESCRI","DATA                "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","dDtExePro           "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=Date()%>               "},{"B7B_GRUPO","009"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","N"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        51},{"B7B_DESCRI","SENHA               "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cSenhaPro           "},{"B7B_TAMANH",         6},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","009"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","N"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        52},{"B7B_DESCRI","RESP. PRORROGACAO   "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cResAutPro          "},{"B7B_TAMANH",        40},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","009"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","N"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        53},{"B7B_DESCRI","TIPO DA ACOMODACAO  "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cTpAcomPro          "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","009"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","N"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        54},{"B7B_DESCRI","ACOMODACAO          "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cDesAcomPro         "},{"B7B_TAMANH",        40},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","009"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","N"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        55},{"B7B_DESCRI","QTDE AUTORIZADA     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cQtdDAutPro         "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","009"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","N"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        56},{"B7B_DESCRI","CODIGO DA TABELA    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodPadSPro         "},{"B7B_TAMANH",         2},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","<%=HttpSession->cCodPad%>                       "},{"B7B_GRUPO","009"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","N"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        57},{"B7B_DESCRI","COD DO PROCEDIMENTO "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cCodProSPro         "},{"B7B_TAMANH",        10},{"B7B_TIPO","T"},{"B7B_VALID","fChkCodProInt('cCodPadSPro','cCodProSPro','cDesProSPro','0,1,2,3,4,6,7,8','cNumeCart','cRda')             "},{"B7B_INIPAD","    "},{"B7B_GRUPO","009"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","return ChamaPoP('W_PPLSXF3.APW?cFunName=PLF3BR8P&F3Nome=cCodProSPro&F3CmpDes=cCodProSPro,cDesProSPro&cVldGen='+cCodPadSPro.value,'jF3','yes');              "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","N"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        58},{"B7B_DESCRI","DESCRICAO           "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cDesProSPro         "},{"B7B_TAMANH",        60},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","009"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","N"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        59},{"B7B_DESCRI","QTDE SOLICITADA     "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cQtdSPro            "},{"B7B_TAMANH",         3},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","1   "},{"B7B_GRUPO","009"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.T.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","N"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7B,{{"B7B_FILIAL","  "},{"B7B_TIPGUI","03"},{"B7B_TISVER","3.01.00"},{"B7B_ORDEM",        60},{"B7B_DESCRI","QTDE. AUTORIZADA    "},{"B7B_DADPAD","                    "},{"B7B_TOTALI",.F.},{"B7B_ALIAS","   "},{"B7B_CAMPO","    "},{"B7B_CONDIC","    "},{"B7B_TABTIS","  "},{"B7B_NOMXMO","cQtdSAutPro         "},{"B7B_TAMANH",         3},{"B7B_TIPO","T"},{"B7B_VALID","                    "},{"B7B_INIPAD","    "},{"B7B_GRUPO","009"},{"B7B_GATILH","                    "},{"B7B_CHVGAT","    "},{"B7B_F3","    "},{"B7B_OBRIGA",.F.},{"B7B_CHANGE","                    "},{"B7B_EDITAR",.F.},{"B7B_ACTION","                    "},{"B7B_IMPRIM","N"},{"B7B_CBOX","             "},{"B7B_KEYPRE","             "},{"B7B_KEYDOW","             "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","02"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","001"},{"B7C_DESCRI","GUIA SADT                                                                                           "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpGuia        "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","02"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","003"},{"B7C_DESCRI","Dados do Solicitante                                                                                "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadSnte     "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","02"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","004"},{"B7C_DESCRI","Dados da Solicitacao                                                                                "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadSol      "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","02"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","005"},{"B7C_DESCRI","Dados do Contratado Executante                                                                      "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadExe      "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","02"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","002"},{"B7C_DESCRI","Dados do Beneficiario                                                                               "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadBen      "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","02"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","006"},{"B7C_DESCRI","Dados do Atendimento                                                                                "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadApe      "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","02"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","007"},{"B7C_DESCRI","Dados da Execucao / Procedimentos e Exames Realizados                                               "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadExeSer   "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","02"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","008"},{"B7C_DESCRI","Identificacao do(s) Profissional(is) Executante(s)                                                  "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadIndExe   "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","02"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","010"},{"B7C_DESCRI","Assinaturas e Observacoes                                                                           "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpAssObs      "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","02"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","011"},{"B7C_DESCRI","Procedimentos e Exames Solicitados                                                                  "},{"B7C_TIPO","G"},{"B7C_GRUPAI","004"},{"B7C_LINOK","fMontItens('I','TabSolSer')                                                "},{"B7C_NOMGRI","TabSolSer           "},{"B7C_VARGRU","GrpSolSer      "},{"B7C_FUNSAV","fMontItens('A','TabSolSer',TabSolSer_RECNO.value)                          "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","02"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","012"},{"B7C_DESCRI","Dados da Execucao / Procedimentos e Exames Realizados                                               "},{"B7C_TIPO","G"},{"B7C_GRUPAI","007"},{"B7C_LINOK","fMontItens('I','TabExeSer')                                                "},{"B7C_NOMGRI","TabExeSer           "},{"B7C_VARGRU","GrpExeSer      "},{"B7C_FUNSAV","fMontItens('A','TabExeSer',TabExeSer_RECNO.value)                          "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","02"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","013"},{"B7C_DESCRI","Identificacao do(s) Profissional(is) Executante(s)                                                  "},{"B7C_TIPO","G"},{"B7C_GRUPAI","008"},{"B7C_LINOK","fVldExec(0,'TabExe',3)                                                     "},{"B7C_NOMGRI","TabExe              "},{"B7C_VARGRU","GrpIndExe      "},{"B7C_FUNSAV","fVldExec(TabExe_RECNO.value,'TabExe',4)                                    "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","01"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","001"},{"B7C_DESCRI","Dados da Guia                                                                                       "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","               "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","01"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","002"},{"B7C_DESCRI","Dados do Beneficiario                                                                               "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","               "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","01"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","003"},{"B7C_DESCRI","Dados do Contratado                                                                                 "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","               "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","01"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","004"},{"B7C_DESCRI","Hipotese Diagnostica                                                                                "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","               "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","01"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","005"},{"B7C_DESCRI","Dados do Atendimento / Procedimento realizado                                                       "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","               "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","03"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","001"},{"B7C_DESCRI","Dados da Guia                                                                                       "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpGuia        "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","03"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","002"},{"B7C_DESCRI","Dados do Beneficiario                                                                               "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadBen      "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","03"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","003"},{"B7C_DESCRI","Dados do Contratado Solicitante                                                                     "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadSnte     "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","03"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","005"},{"B7C_DESCRI","Procedimentos Solicitados                                                                           "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpSolSer      "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","03"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","008"},{"B7C_DESCRI","Procedimentos Solicitados                                                                           "},{"B7C_TIPO","G"},{"B7C_GRUPAI","005"},{"B7C_LINOK","fMontItensInt('I','TabSolSer')                                             "},{"B7C_NOMGRI","TabSolSer           "},{"B7C_VARGRU","GrpSolSer      "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","03"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","006"},{"B7C_DESCRI","Dados da Autorizacao                                                                                "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadAut      "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","03"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","004"},{"B7C_DESCRI","Dados do Hospital /Local Solicitado / Dados da Internacao                                           "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpDadSol      "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","03"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","007"},{"B7C_DESCRI","Prorrogacoes                                                                                        "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpProrrog     "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","03"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","009"},{"B7C_DESCRI","Prorrogacoes                                                                                        "},{"B7C_TIPO","G"},{"B7C_GRUPAI","007"},{"B7C_LINOK","fMontItensInt('I','TabProSer')                                             "},{"B7C_NOMGRI","TabProSer           "},{"B7C_VARGRU","GrpProSer      "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aB7C,{{"B7C_FILIAL","  "},{"B7C_TIPGUI","02"},{"B7C_TISVER","3.01.00"},{"B7C_ORDEM","009"},{"B7C_DESCRI","Procedimentos em serie                                                                              "},{"B7C_TIPO","C"},{"B7C_GRUPAI","   "},{"B7C_LINOK","                                                                           "},{"B7C_NOMGRI","                    "},{"B7C_VARGRU","GrpSerie       "},{"B7C_FUNSAV","                                                                           "}})
Aadd(aBCL,{{"BCL_FILIAL","  "},{"BCL_CODOPE","0001"},{"BCL_TIPGUI","01"},{"BCL_DESCRI","GUIA DE CONSULTA              "},{"BCL_ALIAS","BD5"},{"BCL_RDMAKE","PLSA500                     "},{"BCL_TIPORD","1"},{"BCL_CODCOR","09"},{"BCL_FUNINI","PLSA720INI                  "},{"BCL_TIPINI","1"},{"BCL_FUNSAI","PLSA720SAI                  "},{"BCL_TIPSAI","1"},{"BCL_FUNEDT","PLSA720EDT                  "},{"BCL_TIPEDT","1"},{"BCL_FUNGRV","PLSA720GRV                  "},{"BCL_TIPGRV","1"},{"BCL_FUNMFS","PLSA720MF                   "},{"BCL_TIPMFS","1"},{"BCL_GUIREL","  "},{"BCL_FUNPRO","PLSA720PRO                  "},{"BCL_TIPPRO","1"},{"BCL_PERINC","1"},{"BCL_TIPFBT","1"},{"BCL_FUNBTO","PLSA720BOT                  "},{"BCL_QTDFOL",         1},{"BCL_FUNAJU","PLSA720AJU                  "};
	,{"BCL_TIPAJU","1"},{"BCL_FUNACP","PLSA720CPO                  "},{"BCL_TIPACP","1"},{"BCL_CDORIT","1"},{"BCL_FASE","3"},{"BCL_GUIPAP"," "},{"BCL_PERGUN","        "},{"BCL_QTDCMP",        25},{"BCL_FUNCAO","                  "},{"BCL_TISVER","3.01.00"},{"BCL_PORGRV","fRegEspCon('cObs'); return false;               "},{"BCL_PORIMP","fImpGuia()                "},{"BCL_PORLOA","CONSLoad()                "},{"BCL_PORVOL","window.location='W_PPLCHAPRE.APW?cP=2'          "},{"BCL_PORTIT","Autorizacao - Consulta Medica                           "},{"BCL_PORIMG","                    "}})
Aadd(aBCL,{{"BCL_FILIAL","  "},{"BCL_CODOPE","0001"},{"BCL_TIPGUI","02"},{"BCL_DESCRI","GUIA DE SP_SADT / ODONTOLOGIA "},{"BCL_ALIAS","BD5"},{"BCL_RDMAKE","PLSA500                     "},{"BCL_TIPORD","1"},{"BCL_CODCOR","02"},{"BCL_FUNINI","PLSA720INI                  "},{"BCL_TIPINI","1"},{"BCL_FUNSAI","PLSA720SAI                  "},{"BCL_TIPSAI","1"},{"BCL_FUNEDT","PLSA720EDT                  "},{"BCL_TIPEDT","1"},{"BCL_FUNGRV","PLSA720GRV                  "},{"BCL_TIPGRV","1"},{"BCL_FUNMFS","PLSA720MF                   "},{"BCL_TIPMFS","1"},{"BCL_GUIREL","  "},{"BCL_FUNPRO","PLSA720PRO                  "},{"BCL_TIPPRO","1"},{"BCL_PERINC","1"},{"BCL_TIPFBT"," "},{"BCL_FUNBTO","      "},{"BCL_QTDFOL",         2},{"BCL_FUNAJU","PLSA720AJU                  "},{"BCL_TIPAJU","1"},;
	{"BCL_FUNACP","PLSA720CPO                  "},{"BCL_TIPACP","1"},{"BCL_CDORIT","1"},{"BCL_FASE","3"},{"BCL_GUIPAP"," "},{"BCL_PERGUN","        "},{"BCL_QTDCMP",        68},{"BCL_FUNCAO","                  "},{"BCL_TISVER","3.01.00"},{"BCL_PORGRV","fProcForm(FrmGuia); return false;               "},{"BCL_PORIMP","fImpGuia()                "},{"BCL_PORLOA","SADTLoad()                "},{"BCL_PORVOL","window.location='W_PPLCHAPRE.APW?cP=2'          "},{"BCL_PORTIT","Autorizacao - Guia de Servico Profissional / Servico Auxiliar de Diagnostico e Terapia - SP/SADT    "},{"BCL_PORIMG","                    "}})
Aadd(aBCL,{{"BCL_FILIAL","  "},{"BCL_CODOPE","0001"},{"BCL_TIPGUI","03"},{"BCL_DESCRI","GUIA DE SOL. INTERNACAO       "},{"BCL_ALIAS","BE4"},{"BCL_RDMAKE","PLSA500                     "},{"BCL_TIPORD","1"},{"BCL_CODCOR","04"},{"BCL_FUNINI","PLSA092INI                  "},{"BCL_TIPINI","1"},{"BCL_FUNSAI","PLSA092SAI                  "},{"BCL_TIPSAI","1"},{"BCL_FUNEDT","PLSA092EDT                  "},{"BCL_TIPEDT","1"},{"BCL_FUNGRV","PLSA720GRV                  "},{"BCL_TIPGRV","1"},{"BCL_FUNMFS","PLSA720MF                   "},{"BCL_TIPMFS","1"},{"BCL_GUIREL","  "},{"BCL_FUNPRO","PLSA720PRO                  "},{"BCL_TIPPRO","1"},{"BCL_PERINC","0"},{"BCL_TIPFBT","1"},{"BCL_FUNBTO","PLSA092BT                   "},{"BCL_QTDFOL",         2},{"BCL_FUNAJU","PLSA720AJU                  "},;
	{"BCL_TIPAJU","1"},{"BCL_FUNACP","PLSA720CPO                  "},{"BCL_TIPACP","1"},{"BCL_CDORIT","2"},{"BCL_FASE","1"},{"BCL_GUIPAP"," "},{"BCL_PERGUN","        "},{"BCL_QTDCMP",        49},{"BCL_FUNCAO","                  "},{"BCL_TISVER","3.01.00"},{"BCL_PORGRV","fProcFormInt(FrmGuia); return false;            "},{"BCL_PORIMP","fImpGuia()                "},{"BCL_PORLOA","INTLoad()                 "},{"BCL_PORVOL","window.location='W_PPLCHAPRE.APW?cP=2'          "},{"BCL_PORTIT","Autorizacao - Guia de Solicitacao de Internacao         "},{"BCL_PORIMG","                    "}})
Aadd(aBCL,{{"BCL_FILIAL","  "},{"BCL_CODOPE","0001"},{"BCL_TIPGUI","04"},{"BCL_DESCRI","GUIA DE REEMBOLSO             "},{"BCL_ALIAS","BD5"},{"BCL_RDMAKE","PLSA500                     "},{"BCL_TIPORD","1"},{"BCL_CODCOR","07"},{"BCL_FUNINI","PLSA720INI                  "},{"BCL_TIPINI","1"},{"BCL_FUNSAI","PLSA720SAI                  "},{"BCL_TIPSAI","1"},{"BCL_FUNEDT","PLSA720EDT                  "},{"BCL_TIPEDT","1"},{"BCL_FUNGRV","PLSA720GRV                  "},{"BCL_TIPGRV","1"},{"BCL_FUNMFS","PLSA720MF                   "},{"BCL_TIPMFS","1"},{"BCL_GUIREL","  "},{"BCL_FUNPRO","PLSA720PRO                  "},{"BCL_TIPPRO","1"},{"BCL_PERINC","0"},{"BCL_TIPFBT"," "},{"BCL_FUNBTO","      "},{"BCL_QTDFOL",         2},{"BCL_FUNAJU","PLSA720AJU                  "},{"BCL_TIPAJU","1"},;
	{"BCL_FUNACP","PLSA720CPO                  "},{"BCL_TIPACP"," "},{"BCL_CDORIT","3"},{"BCL_FASE","1"},{"BCL_GUIPAP"," "},{"BCL_PERGUN","        "},{"BCL_QTDCMP",       999},{"BCL_FUNCAO","                  "},{"BCL_TISVER","3.01.00"},{"BCL_PORGRV","                          "},{"BCL_PORIMP","                          "},{"BCL_PORLOA","                          "},{"BCL_PORVOL","                          "},{"BCL_PORTIT","            "},{"BCL_PORIMG","                    "}})
Aadd(aBCL,{{"BCL_FILIAL","  "},{"BCL_CODOPE","0001"},{"BCL_TIPGUI","05"},{"BCL_DESCRI","GUIA DE RESUMO DE INTERNACAO  "},{"BCL_ALIAS","BE4"},{"BCL_RDMAKE","PLSA500                     "},{"BCL_TIPORD","1"},{"BCL_CODCOR","08"},{"BCL_FUNINI","PLSA092INI                  "},{"BCL_TIPINI","1"},{"BCL_FUNSAI","PLSA092SAI                  "},{"BCL_TIPSAI","1"},{"BCL_FUNEDT","PLSA092EDT                  "},{"BCL_TIPEDT","1"},{"BCL_FUNGRV","PLSA720GRV                  "},{"BCL_TIPGRV","1"},{"BCL_FUNMFS","PLSA720MF                   "},{"BCL_TIPMFS","1"},{"BCL_GUIREL","  "},{"BCL_FUNPRO","PLSA720PRO                  "},{"BCL_TIPPRO","1"},{"BCL_PERINC","1"},{"BCL_TIPFBT","1"},{"BCL_FUNBTO","PLSA092BT                   "},{"BCL_QTDFOL",         2},{"BCL_FUNAJU","PLSA720AJU                  "},;
	{"BCL_TIPAJU","1"},{"BCL_FUNACP","PLSA720CPO                  "},{"BCL_TIPACP","1"},{"BCL_CDORIT","2"},{"BCL_FASE","1"},{"BCL_GUIPAP"," "},{"BCL_PERGUN","        "},{"BCL_QTDCMP",        65},{"BCL_FUNCAO","                  "},{"BCL_TISVER","3.01.00"},{"BCL_PORGRV","                          "},{"BCL_PORIMP","                          "},{"BCL_PORLOA","                          "},{"BCL_PORVOL","                          "},{"BCL_PORTIT","            "},{"BCL_PORIMG","                    "}})
Aadd(aBCL,{{"BCL_FILIAL","  "},{"BCL_CODOPE","0001"},{"BCL_TIPGUI","06"},{"BCL_DESCRI","GUIA DE HONORARIO INDIVIDUAL  "},{"BCL_ALIAS","BD5"},{"BCL_RDMAKE","PLSA500                     "},{"BCL_TIPORD","1"},{"BCL_CODCOR","06"},{"BCL_FUNINI","PLSA720INI                  "},{"BCL_TIPINI","1"},{"BCL_FUNSAI","PLSA720SAI                  "},{"BCL_TIPSAI","1"},{"BCL_FUNEDT","PLSA720EDT                  "},{"BCL_TIPEDT","1"},{"BCL_FUNGRV","PLSA720GRV                  "},{"BCL_TIPGRV","1"},{"BCL_FUNMFS","PLSA720MF                   "},{"BCL_TIPMFS","1"},{"BCL_GUIREL","  "},{"BCL_FUNPRO","PLSA720PRO                  "},{"BCL_TIPPRO","1"},{"BCL_PERINC","1"},{"BCL_TIPFBT"," "},{"BCL_FUNBTO","      "},{"BCL_QTDFOL",         2},{"BCL_FUNAJU","PLSA720AJU                  "},{"BCL_TIPAJU","1"},;
	{"BCL_FUNACP","PLSA720CPO                  "},{"BCL_TIPACP","1"},{"BCL_CDORIT","1"},{"BCL_FASE","3"},{"BCL_GUIPAP"," "},{"BCL_PERGUN","        "},{"BCL_QTDCMP",        38},{"BCL_FUNCAO","                  "},{"BCL_TISVER","3.01.00"},{"BCL_PORGRV","                          "},{"BCL_PORIMP","                          "},{"BCL_PORLOA","                          "},{"BCL_PORVOL","                          "},{"BCL_PORTIT","            "},{"BCL_PORIMG","                    "}})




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
LOCAL cFilial	:= xFilial(cAlias)//PLSRETDAD( aTrab[1],cAlias+"_FILIAL","" )
LOCAL cTipGui	:= PLSRETDAD( aTrab[1],cAlias+"_TIPGUI","" )
LOCAL cVerTis	:= PLSRETDAD( aTrab[1],cAlias+"_TISVER","" )
LOCAL cCodOpe	:= ""
LOCAL cChave	:= ""
LOCAL cCampo	:= ""
LOCAL cGrupai	:= ""
LOCAL cB7AAlias := ""
LOCAL cAliPai	:= ""

LOCAL lInclui	:= .T.

If !Empty(AllTrim(cFilial+cTipGui))

	DbSelectArea(cAlias)

	ProcRegua(Len(aTrab))

	For nX := 1 to Len(aTrab)

		cFilial	:= xFilial(cAlias)//PLSRETDAD( aTrab[nX],cAlias+"_FILIAL","" )
		cTipGui	:= PLSRETDAD( aTrab[nX],cAlias+"_TIPGUI","" )
		cVerTis	:= PLSRETDAD( aTrab[nX],cAlias+"_TISVER","" )

		Do Case
			Case cAlias == "BCL"
				cCodOpe := PlsIntPad()
				cChave := cFilial+cCodOpe+cTipGui
			Case cAlias == "B7A"
				cB7AAlias		:= PadR( PLSRETDAD( aTrab[nX],"B7A_ALIAS" ,"" ),posicione("SX3",2,"B7A_ALIAS ","X3_TAMANHO") )
				cAliPai		:= PadR( PLSRETDAD( aTrab[nX],"B7A_ALIPAI","" ),posicione("SX3",2,"B7A_ALIPAI","X3_TAMANHO") )
				//
				cChave := cFilial+cTipGui+cVerTis+cB7AAlias+cAliPai
				B7A->( DbSetOrder(2) )
			Case cAlias == "B7B"
				cOrdem		:= PLSRETDAD( aTrab[nX],cAlias+"_ORDEM","" )
				cChave := cFilial+cTipGui+cVerTis+alltrim(str(cOrdem))
				B7B->( DbSetOrder(2) )
			Case cAlias == "B7C"
				cGrupai	:= PadR(PLSRETDAD( aTrab[nX],"B7C_GRUPAI","" ),posicione("SX3",2,"B7C_GRUPAI","X3_TAMANHO") )
				cOrdem		:= PLSRETDAD( aTrab[nX],"B7C_ORDEM","" )
				cChave := cFilial+cTipGui+cVerTis+cGrupai+cOrdem
				B7C->( DbSetOrder(1) )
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

		Else

			For nY := 1 to Len(aTrab[nX])

				If !("_FILIAL" $ aTrab[nX][nY][1])
					FieldPut(FieldPos(aTrab[nX][nY][1]),aTrab[nX][nY][2])
			   	Else
					FieldPut(FieldPos(aTrab[nX][nY][1]),xFilial(cAlias))
				Endif

			Next nY

		EndIf

		MsUnlock()

	Next nX
EndIf


Return