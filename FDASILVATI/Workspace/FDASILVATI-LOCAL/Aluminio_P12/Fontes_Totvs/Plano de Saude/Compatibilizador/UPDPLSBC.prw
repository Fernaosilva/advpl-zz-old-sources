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

User Function UPDPLSBC()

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
Private cCompat   := "UPDPLSBC"
Private cChamado  := "THQGIW"
Private cRef      := "Guia Juridica"
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")
aadd(aSays, "e demais ajustes referentes ao chamado abaixo:")
aadd(aSays,"   Chamado: " + cChamado)
aadd(aSays,"Pacote 1 - Tiss 3.0 (terminologias e guias impressas)")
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
// Tabela B7A
//
aAdd( aSX2, { ;
	'B7A'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'B7A'+cEmpr																, ; //X2_ARQUIVO
	'CFG IMPRESSAO GUIAS TISS'												, ; //X2_NOME
	'CFG IMPRESSAO GUIAS TISS'												, ; //X2_NOMESPA
	'CFG IMPRESSAO GUIAS TISS'												, ; //X2_NOMEENG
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
// Tabela B7B
//
aAdd( aSX2, { ;
	'B7B'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'B7B'+cEmpr																, ; //X2_ARQUIVO
	'ESTRUT IMPRESSAO GUIAS TISS'											, ; //X2_NOME
	'ESTRUT IMPRESSAO GUIAS TISS'											, ; //X2_NOMESPA
	'ESTRUT IMPRESSAO GUIAS TISS'											, ; //X2_NOMEENG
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
// Tabela BTD
//
aAdd( aSX2, { ;
	'BTD'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'BTD'+cEmpr																, ; //X2_ARQUIVO
	'CAMPOS ADICIONAIS TISS'												, ; //X2_NOME
	'CAMPOS ADICIONAIS TISS'												, ; //X2_NOMESPA
	'CAMPOS ADICIONAIS TISS'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'BTD_FILIAL+BTD_CODTAB+BTD_CAMPO'										, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela BTP
//
aAdd( aSX2, { ;
	'BTP'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'BTP'+cEmpr																, ; //X2_ARQUIVO
	'CABECALHO TERMINOLOGIAS TISS'											, ; //X2_NOME
	'CABECALHO TERMINOLOGIAS TISS'											, ; //X2_NOMESPA
	'CABECALHO TERMINOLOGIAS TISS'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'BTP_FILIAL+BTP_CODTAB'													, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela BTQ
//
aAdd( aSX2, { ;
	'BTQ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'BTQ'+cEmpr																, ; //X2_ARQUIVO
	'DETALHE DE TERMINOLOGIAS TISS'											, ; //X2_NOME
	'DETALHE DE TERMINOLOGIAS TISS'											, ; //X2_NOMESPA
	'DETALHE DE TERMINOLOGIAS TISS'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'BTQ_FILIAL+BTQ_CODTAB+BTQ_CDTERM+BTQ_VIGDE'						, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela BTU
//
aAdd( aSX2, { ;
	'BTU'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'BTU'+cEmpr																, ; //X2_ARQUIVO
	'RELACAO TISS X PROTHEUS'												, ; //X2_NOME
	'RELACAO TISS X PROTHEUS'												, ; //X2_NOMESPA
	'RELACAO TISS X PROTHEUS'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'BTU_FILIAL+BTU_CODTAB+BTU_VLRSIS+BTU_VLRBUS+BTU_CDTERM+BTU_ALIAS'		, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela BVL
//
aAdd( aSX2, { ;
	'BVL'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'BVL'+cEmpr																, ; //X2_ARQUIVO
	'Vínculo Tabelas TISS x Tabelas PLS'								, ; //X2_NOME
	'Vínculo Tabelas TISS x Tabelas PLS'								, ; //X2_NOMESPA
	'Vínculo Tabelas TISS x Tabelas PLS'								, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'BVL_FILIAL+BVL_CODTAB+BVL_ALIAS'									, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela BVN
//
aAdd( aSX2, { ;
	'BVN'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'BVN'+cEmpr																, ; //X2_ARQUIVO
	'Configuração da Validaçao do XML'									, ; //X2_NOME
	'Configuração da Validaçao do XML'									, ; //X2_NOMESPA
	'Configuração da Validaçao do XML'									, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'BVN_FILIAL+BVN_TISVER+BVN_CDITEM+BVN_CODOPE+BVN_PROPRI+BVN_CODGLO'		, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

dbSelectArea("SX2")
If SX2->(MsSeek("BVN"))
	RecLock("SX2",.F.)
	SX2->X2_UNICO	:= "BVN_FILIAL+BVN_TISVER+BVN_CDITEM+BVN_CODOPE+BVN_PROPRI+BVN_CODGLO"
	MsUnlock()
Endif


//
// Tabela BVV
//
aAdd( aSX2, { ;
	'BVV'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'BVV'+cEmpr																, ; //X2_ARQUIVO
	'Versões TISS'														, ; //X2_NOME
	'Versões TISS'														, ; //X2_NOMESPA
	'Versões TISS'														, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'BVV_FILIAL+BVV_TISVER'												, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela BVP
//
aAdd( aSX2, { ;
	'BVP'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'BVP'+cEmpr																, ; //X2_ARQUIVO
	'Configuraçao Variáveis XML TISS'									, ; //X2_NOME
	'Configuraçao Variáveis XML TISS'									, ; //X2_NOMESPA
	'Configuraçao Variáveis XML TISS'									, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'BVP_FILIAL+BVP_TISVER+BVP_NOMVAR'									, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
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
// Tabela B7A
//
aAdd( aSX3, { ;
	'B7A'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'B7A_FILIAL'															, ; //X3_CAMPO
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
	''																		, ; //X3_PROPRI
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
	'B7A'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'B7A_TIPGUI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Guia'																, ; //X3_TITULO
	'Tipo Guia'																, ; //X3_TITSPA
	'Tipo Guia'																, ; //X3_TITENG
	'Tipo Guia'																, ; //X3_DESCRIC
	'Tipo Guia'																, ; //X3_DESCSPA
	'Tipo Guia'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'M->BCL_TIPGUI'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B7A'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'B7A_TISVER'															, ; //X3_CAMPO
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

aAdd( aSX3, { ;
	'B7A'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'B7A_ALIPAI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Alias Pai'																, ; //X3_TITULO
	'Alias Pai'																, ; //X3_TITSPA
	'Alias Pai'																, ; //X3_TITENG
	'Alias Pai'																, ; //X3_DESCRIC
	'Alias Pai'																, ; //X3_DESCSPA
	'Alias Pai'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BTPSX2'																, ; //X3_F3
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

aAdd( aSX3, { ;
	'B7A'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'B7A_ALIAS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Alias Busca'															, ; //X3_TITULO
	'Alias Busca'															, ; //X3_TITSPA
	'Alias Busca'															, ; //X3_TITENG
	'Alias tabela a posicionar'												, ; //X3_DESCRIC
	'Alias tabela a posicionar'												, ; //X3_DESCSPA
	'Alias tabela a posicionar'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BTPSX2'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'B7A'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'B7A_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descri Alias'															, ; //X3_TITULO
	'Descri Alias'															, ; //X3_TITSPA
	'Descri Alias'															, ; //X3_TITENG
	'Descricao do Alias'													, ; //X3_DESCRIC
	'Descricao do Alias'													, ; //X3_DESCSPA
	'Descricao do Alias'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(!INCLUI,POSICIONE("SX2",1,B7A->B7A_ALIAS,"X2_NOME")," ")'			, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'POSICIONE("SX2",1,B7A->B7A_ALIAS,"X2_NOME")'							, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B7A'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'B7A_INDICE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Indice Alias'															, ; //X3_TITULO
	'Indice Alias'															, ; //X3_TITSPA
	'Indice Alias'															, ; //X3_TITENG
	'Indice Alias'															, ; //X3_DESCRIC
	'Indice Alias'															, ; //X3_DESCSPA
	'Indice Alias'															, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'B7A'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'B7A_TIPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Impress'															, ; //X3_TITULO
	'Tipo Impress'															, ; //X3_TITSPA
	'Tipo Impress'															, ; //X3_TITENG
	'Tipo da Impressao'														, ; //X3_DESCRIC
	'Tipo da Impressao'														, ; //X3_DESCSPA
	'Tipo da Impressao'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'0'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Imprime 1 vez;1=Imprime N vezes'										, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B7A'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'B7A_DADPES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	120																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dados Pesqui'															, ; //X3_TITULO
	'Dados Pesqui'															, ; //X3_TITSPA
	'Dados Pesqui'															, ; //X3_TITENG
	'Dados Pesquisa'														, ; //X3_DESCRIC
	'Dados Pesquisa'														, ; //X3_DESCSPA
	'Dados Pesquisa'														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	' '																		, ; //X3_OBRIGAT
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
	'B7A'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'B7A_CONDIC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	150																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Condicao Pos'															, ; //X3_TITULO
	'Condicao Pos'															, ; //X3_TITSPA
	'Condicao Pos'															, ; //X3_TITENG
	'Condicao para Posicionar'												, ; //X3_DESCRIC
	'Condicao para Posicionar'												, ; //X3_DESCSPA
	'Condicao para Posicionar'												, ; //X3_DESCENG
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
// Tabela B7B
//
aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'B7B_FILIAL'															, ; //X3_CAMPO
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
	''																		, ; //X3_PROPRI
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
	'B7B'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'B7B_TIPGUI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Guia'																, ; //X3_TITULO
	'Tipo Guia'																, ; //X3_TITSPA
	'Tipo Guia'																, ; //X3_TITENG
	'Tipo Guia'																, ; //X3_DESCRIC
	'Tipo Guia'																, ; //X3_DESCSPA
	'Tipo Guia'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'M->BCL_TIPGUI'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'B7B_TISVER'															, ; //X3_CAMPO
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

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'B7B_ORDEM'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ordem TISS'															, ; //X3_TITULO
	'Ordem TISS'															, ; //X3_TITSPA
	'Ordem TISS'															, ; //X3_TITENG
	'Ordem TISS'															, ; //X3_DESCRIC
	'Ordem TISS'															, ; //X3_DESCSPA
	'Ordem TISS'															, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	'POSITIVO() .AND. !VAZIO()'												, ; //X3_VLDUSER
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
	'05'																	, ; //X3_ORDEM
	'B7B_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descricao'																, ; //X3_TITULO
	'Descricao'																, ; //X3_TITSPA
	'Descricao'																, ; //X3_TITENG
	'Descricao do campo'													, ; //X3_DESCRIC
	'Descricao do campo'													, ; //X3_DESCSPA
	'Descricao do campo'													, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'B7B'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'B7B_DADPAD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dado Padrao'															, ; //X3_TITULO
	'Dado Padrao'															, ; //X3_TITSPA
	'Dado Padrao'															, ; //X3_TITENG
	'Preenchimento padrao'													, ; //X3_DESCRIC
	'Preenchimento padrao'													, ; //X3_DESCSPA
	'Preenchimento padrao'													, ; //X3_DESCENG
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
	'07'																	, ; //X3_ORDEM
	'B7B_TOTALI'															, ; //X3_CAMPO
	'L'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Totalizador?'															, ; //X3_TITULO
	'Totalizador?'															, ; //X3_TITSPA
	'Totalizador?'															, ; //X3_TITENG
	'Totalizador?'															, ; //X3_DESCRIC
	'Totalizador?'															, ; //X3_DESCSPA
	'Totalizador?'															, ; //X3_DESCENG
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
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'PL446WHN("B7B")'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'B7B_ALIAS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Alias Tabela'															, ; //X3_TITULO
	'Alias Tabela'															, ; //X3_TITSPA
	'Alias Tabela'															, ; //X3_TITENG
	'Alias Tabela'															, ; //X3_DESCRIC
	'Alias Tabela'															, ; //X3_DESCSPA
	'Alias Tabela'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BTPSX2'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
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
	'PL446WHN("B7B")'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'B7B_ALIDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Alias'															, ; //X3_TITULO
	'Desc Alias'															, ; //X3_TITSPA
	'Desc Alias'															, ; //X3_TITENG
	'Desc Alias'															, ; //X3_DESCRIC
	'Desc Alias'															, ; //X3_DESCSPA
	'Desc Alias'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(!INCLUI,POSICIONE("SX2",1,B7B->B7B_ALIAS,"X2_NOME")," ")'			, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'POSICIONE("SX2",1,B7B->B7B_ALIAS,"X2_NOME")'							, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'B7B_CAMPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Retorno'																, ; //X3_TITULO
	'Retorno'																, ; //X3_TITSPA
	'Retorno'																, ; //X3_TITENG
	'Campo Retorno'															, ; //X3_DESCRIC
	'Campo Retorno'															, ; //X3_DESCSPA
	'Campo Retorno'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'B7BCHV'																, ; //X3_F3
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
	'PL446WHN("B7B")'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'B7B_CONDIC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Condicao'																, ; //X3_TITULO
	'Condicao'																, ; //X3_TITSPA
	'Condicao'																, ; //X3_TITENG
	'Condicao'																, ; //X3_DESCRIC
	'Condicao'																, ; //X3_DESCSPA
	'Condicao'																, ; //X3_DESCENG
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
	'PL446WHN("B7B")'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'B7B_TABTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tab Term'																, ; //X3_TITULO
	'Tab Term'																, ; //X3_TITSPA
	'Tab Term'																, ; //X3_TITENG
	'Tabela Termo TISS'														, ; //X3_DESCRIC
	'Tabela Termo TISS'														, ; //X3_DESCSPA
	'Tabela Termo TISS'														, ; //X3_DESCENG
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
	'S'																		, ; //X3_TRIGGER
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
	'PL446WHN("B7B")'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'B7B'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'B7B_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc TISS'																, ; //X3_TITULO
	'Desc TISS'																, ; //X3_TITSPA
	'Desc TISS'																, ; //X3_TITENG
	'Descricao Tabela TISS'													, ; //X3_DESCRIC
	'Descricao Tabela TISS'													, ; //X3_DESCSPA
	'Descricao Tabela TISS'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'POSICIONE("BTP",1,B7B->B7B_TABTIS,"BTP_DESCRI")'						, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'POSICIONE("BTP",1,B7B->B7B_TABTIS,"BTP_DESCRI")'						, ; //X3_INIBRW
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
	''																		, ; //X3_VALID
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
	''																		, ; //X3_VALID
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
// Tabela BE4
//
aAdd( aSX3, { ;
	'BE4'																	, ; //X3_ARQUIVO
	'K7'																	, ; //X3_ORDEM
	'BE4_PREOPE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prev. OPME'															, ; //X3_TITULO
	'Prev. OPME'															, ; //X3_TITSPA
	'Prev. OPME'															, ; //X3_TITENG
	'Previsto uso de OPME'													, ; //X3_DESCRIC
	'Previsto uso de OPME'													, ; //X3_DESCSPA
	'Previsto uso de OPME'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'1'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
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
	'0=Sim;1=Nao'															, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BE4'																	, ; //X3_ARQUIVO
	'K8'																	, ; //X3_ORDEM
	'BE4_PREQUI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prev Quimiot'															, ; //X3_TITULO
	'Prev Quimiot'															, ; //X3_TITSPA
	'Prev Quimiot'															, ; //X3_TITENG
	'Previsto Quimioterapia'												, ; //X3_DESCRIC
	'Previsto Quimioterapia'												, ; //X3_DESCSPA
	'Previsto Quimioterapia'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'1'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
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
	'0=Sim;1=Nao'															, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BE4'																	, ; //X3_ARQUIVO
	'K9'																	, ; //X3_ORDEM
	'BE4_DTINIF'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt Ini Fatur'															, ; //X3_TITULO
	'Dt Ini Fatur'															, ; //X3_TITSPA
	'Dt Ini Fatur'															, ; //X3_TITENG
	'Data Inicio Faturamento'												, ; //X3_DESCRIC
	'Data Inicio Faturamento'												, ; //X3_DESCSPA
	'Data Inicio Faturamento'												, ; //X3_DESCENG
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
	'BE4'																	, ; //X3_ARQUIVO
	'L0'																	, ; //X3_ORDEM
	'BE4_HRINIF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr Ini Fatur'															, ; //X3_TITULO
	'Hr Ini Fatur'															, ; //X3_TITSPA
	'Hr Ini Fatur'															, ; //X3_TITENG
	'Hora inicio Faturamento'												, ; //X3_DESCRIC
	'Hora inicio Faturamento'												, ; //X3_DESCSPA
	'Hora inicio Faturamento'												, ; //X3_DESCENG
	'99:99'																	, ; //X3_PICTURE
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
	'BE4'																	, ; //X3_ARQUIVO
	'L1'																	, ; //X3_ORDEM
	'BE4_DTFIMF'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt Fim Fatur'															, ; //X3_TITULO
	'Dt Fim Fatur'															, ; //X3_TITSPA
	'Dt Fim Fatur'															, ; //X3_TITENG
	'Data Fim Faturamento'													, ; //X3_DESCRIC
	'Data Fim Faturamento'													, ; //X3_DESCSPA
	'Data Fim Faturamento'													, ; //X3_DESCENG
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
	'BE4'																	, ; //X3_ARQUIVO
	'L2'																	, ; //X3_ORDEM
	'BE4_HRFIMF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora Fim Fat'															, ; //X3_TITULO
	'Hora Fim Fat'															, ; //X3_TITSPA
	'Hora Fim Fat'															, ; //X3_TITENG
	'Hora Fim Faturamento'													, ; //X3_DESCRIC
	'Hora Fim Faturamento'													, ; //X3_DESCSPA
	'Hora Fim Faturamento'													, ; //X3_DESCENG
	'99:99'																	, ; //X3_PICTURE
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


//
// Tabela BTD
//
aAdd( aSX3, { ;
	'BTD'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'BTD_FILIAL'															, ; //X3_CAMPO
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
	''																		, ; //X3_PROPRI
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
	'BTD'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'BTD_CODTAB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod  Tabela'															, ; //X3_TITULO
	'Cod  Tabela'															, ; //X3_TITSPA
	'Cod  Tabela'															, ; //X3_TITENG
	'Codigo da Tabela TISS'													, ; //X3_DESCRIC
	'Codigo da Tabela TISS'													, ; //X3_DESCSPA
	'Codigo da Tabela TISS'													, ; //X3_DESCENG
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
	'.F.'																	, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTD'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'BTD_CAMPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Campo Adicio'															, ; //X3_TITULO
	'Campo Adicio'															, ; //X3_TITSPA
	'Campo Adicio'															, ; //X3_TITENG
	'Campo Adicional'														, ; //X3_DESCRIC
	'Campo Adicional'														, ; //X3_DESCSPA
	'Campo Adicional'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'VAZIO() .OR. PL445GTCMP()'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BTDSX3'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'BTD'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'BTD_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	25																		, ; //X3_TAMANHO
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
	'IF(!INCLUI,POSICIONE("SX3",2,BTD->BTD_CAMPO,"X3_DESCRIC")," ")'		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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

//
// Tabela BTP
//
aAdd( aSX3, { ;
	'BTP'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'BTP_FILIAL'															, ; //X3_CAMPO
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
	''																		, ; //X3_PROPRI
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
	'BTP'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'BTP_CODTAB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Tabela'															, ; //X3_TITULO
	'Cod Tabela'															, ; //X3_TITSPA
	'Cod Tabela'															, ; //X3_TITENG
	'Codigo da Tabela'														, ; //X3_DESCRIC
	'Codigo da Tabela'														, ; //X3_DESCSPA
	'Codigo da Tabela'														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																	, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTP'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'BTP_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descricao'																, ; //X3_TITULO
	'Descricao'																, ; //X3_TITSPA
	'Descricao'																, ; //X3_TITENG
	'Descricao da Tabela'													, ; //X3_DESCRIC
	'Descricao da Tabela'													, ; //X3_DESCSPA
	'Descricao da Tabela'													, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTP'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'BTP_VIGDE'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vigencia De'															, ; //X3_TITULO
	'Vigencia De'															, ; //X3_TITSPA
	'Vigencia De'															, ; //X3_TITENG
	'Inicio da vigencia'													, ; //X3_DESCRIC
	'Inicio da vigencia'													, ; //X3_DESCSPA
	'Inicio da vigencia'													, ; //X3_DESCENG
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
	'S'																		, ; //X3_BROWSE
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
	'BTP'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'BTP_VIGATE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vigencia Ate'															, ; //X3_TITULO
	'Vigencia Ate'															, ; //X3_TITSPA
	'Vigencia Ate'															, ; //X3_TITENG
	'Final da Vigencia'														, ; //X3_DESCRIC
	'Final da Vigencia'														, ; //X3_DESCSPA
	'Final da Vigencia'														, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'BTP'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'BTP_DATFIM'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fim Implant.'															, ; //X3_TITULO
	'Fim Implant.'															, ; //X3_TITSPA
	'Fim Implant.'															, ; //X3_TITENG
	'Data Final da Implantacao'												, ; //X3_DESCRIC
	'Data Final da Implantacao'												, ; //X3_DESCSPA
	'Data Final da Implantacao'												, ; //X3_DESCENG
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
	'S'																		, ; //X3_BROWSE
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
	'BTP'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'BTP_TAMCOD'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tamanho Cod'															, ; //X3_TITULO
	'Tamanho Cod'															, ; //X3_TITSPA
	'Tamanho Cod'															, ; //X3_TITENG
	'Tamanho Codigo da Tabela'												, ; //X3_DESCRIC
	'Tamanho Codigo da Tabela'												, ; //X3_DESCSPA
	'Tamanho Codigo da Tabela'												, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'BTP'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'BTP_TIPVIN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tip. Vinculo'														, ; //X3_TITULO
	'Tip. Vinculo'														, ; //X3_TITSPA
	'Tip. Vinculo'														, ; //X3_TITENG
	'Tipo de vinculo'														, ; //X3_DESCRIC
	'Tipo de vinculo'														, ; //X3_DESCSPA
	'Tipo de vinculo'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	"'0'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=TABELA;1=COMBO'													, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'!Empty(M->BTP_TAMCOD)'											  , ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTP'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'BTP_ALIAS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Alias Vinc.'															, ; //X3_TITULO
	'Alias Vinc.'															, ; //X3_TITSPA
	'Alias Vinc.'															, ; //X3_TITENG
	'Alias do Vinculo Protheus'											, ; //X3_DESCRIC
	'Alias do Vinculo Protheus'											, ; //X3_DESCSPA
	'Alias do Vinculo Protheus'											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BTPSX2'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	"M->BTP_TIPVIN=='0'"													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTP'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'BTP_ALIDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Alias'															, ; //X3_TITULO
	'Desc. Alias'															, ; //X3_TITSPA
	'Desc. Alias'															, ; //X3_TITENG
	'Desc Alias Protheus'													, ; //X3_DESCRIC
	'Desc Alias Protheus'													, ; //X3_DESCSPA
	'Desc Alias Protheus'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(!INCLUI,POSICIONE("SX2",1,BTP->BTP_ALIAS,"X2_NOME")," ")'			, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'POSICIONE("SX2",1,BTP->BTP_ALIAS,"X2_NOME")'							, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTP'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'BTP_CHVTAB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	60																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Chave Tabela'															, ; //X3_TITULO
	'Chave Tabela'															, ; //X3_TITSPA
	'Chave Tabela'															, ; //X3_TITENG
	'Chave Tabela'															, ; //X3_DESCRIC
	'Chave Tabela'															, ; //X3_DESCSPA
	'Chave Tabela'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BTPCHV'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'!Empty(M->BTP_ALIAS)'									, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela BTQ
//
aAdd( aSX3, { ;
	'BTQ'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'BTQ_FILIAL'															, ; //X3_CAMPO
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
	''																		, ; //X3_PROPRI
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
	'BTQ'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'BTQ_CODTAB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod  Tabela'															, ; //X3_TITULO
	'Cod  Tabela'															, ; //X3_TITSPA
	'Cod  Tabela'															, ; //X3_TITENG
	'Codigo da Tabela'														, ; //X3_DESCRIC
	'Codigo da Tabela'														, ; //X3_DESCSPA
	'Codigo da Tabela'														, ; //X3_DESCENG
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
	'.F.'																	, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTQ'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'BTQ_CDTERM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Termo'																, ; //X3_TITULO
	'Cod Termo'																, ; //X3_TITSPA
	'Cod Termo'																, ; //X3_TITENG
	'Codigo do Termo'														, ; //X3_DESCRIC
	'Codigo do Termo'														, ; //X3_DESCSPA
	'Codigo do Termo'														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'BTQ'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'BTQ_DESTER'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Termo'															, ; //X3_TITULO
	'Desc. Termo'															, ; //X3_TITSPA
	'Desc. Termo'															, ; //X3_TITENG
	'Descricao do Termo'													, ; //X3_DESCRIC
	'Descricao do Termo'													, ; //X3_DESCSPA
	'Descricao do Termo'													, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'BTQ'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'BTQ_VIGDE'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vigencia De'															, ; //X3_TITULO
	'Vigencia De'															, ; //X3_TITSPA
	'Vigencia De'															, ; //X3_TITENG
	'Vigencia De'															, ; //X3_DESCRIC
	'Vigencia De'															, ; //X3_DESCSPA
	'Vigencia De'															, ; //X3_DESCENG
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
	'S'																		, ; //X3_BROWSE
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
	'BTQ'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'BTQ_VIGATE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vigencia Ate'															, ; //X3_TITULO
	'Vigencia Ate'															, ; //X3_TITSPA
	'Vigencia Ate'															, ; //X3_TITENG
	'Vigencia Ate'															, ; //X3_DESCRIC
	'Vigencia Ate'															, ; //X3_DESCSPA
	'Vigencia Ate'															, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'BTQ'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'BTQ_DATFIM'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Implant'															, ; //X3_TITULO
	'Data Implant'															, ; //X3_TITSPA
	'Data Implant'															, ; //X3_TITENG
	'Data Final Implantacao'												, ; //X3_DESCRIC
	'Data Final Implantacao'												, ; //X3_DESCSPA
	'Data Final Implantacao'												, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'BTQ'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'BTQ_DSCDET'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	250																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descri Detal'															, ; //X3_TITULO
	'Descri Detal'															, ; //X3_TITSPA
	'Descri Detal'															, ; //X3_TITENG
	'Descrição detalhada'													, ; //X3_DESCRIC
	'Descrição detalhada'													, ; //X3_DESCSPA
	'Descrição detalhada'													, ; //X3_DESCENG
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
	'PL444CMP("BTQ_DSCDET")'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTQ'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'BTQ_REFFAB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ref. Fabric'															, ; //X3_TITULO
	'Ref. Fabric'															, ; //X3_TITSPA
	'Ref. Fabric'															, ; //X3_TITENG
	'Referência no fabricante'												, ; //X3_DESCRIC
	'Referência no fabricante'												, ; //X3_DESCSPA
	'Referência no fabricante'												, ; //X3_DESCENG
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
	'PL444CMP("BTQ_REFFAB")'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTQ'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'BTQ_FABRIC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fabricante'															, ; //X3_TITULO
	'Fabricante'															, ; //X3_TITSPA
	'Fabricante'															, ; //X3_TITENG
	'Fabricante'															, ; //X3_DESCRIC
	'Fabricante'															, ; //X3_DESCSPA
	'Fabricante'															, ; //X3_DESCENG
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
	'PL444CMP("BTQ_FABRIC")'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTQ'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'BTQ_APRESE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Apresentação'															, ; //X3_TITULO
	'Apresentação'															, ; //X3_TITSPA
	'Apresentação'															, ; //X3_TITENG
	'Apresentação'															, ; //X3_DESCRIC
	'Apresentação'															, ; //X3_DESCSPA
	'Apresentação'															, ; //X3_DESCENG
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
	'PL444CMP("BTQ_APRESE")'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTQ'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'BTQ_LABORA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Laboratório'															, ; //X3_TITULO
	'Laboratório'															, ; //X3_TITSPA
	'Laboratório'															, ; //X3_TITENG
	'Laboratório'															, ; //X3_DESCRIC
	'Laboratório'															, ; //X3_DESCSPA
	'Laboratório'															, ; //X3_DESCENG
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
	'PL444CMP("BTQ_LABORA")'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTQ'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'BTQ_SIGLA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sigla'																	, ; //X3_TITULO
	'Sigla'																	, ; //X3_TITSPA
	'Sigla'																	, ; //X3_TITENG
	'Sigla'																	, ; //X3_DESCRIC
	'Sigla'																	, ; //X3_DESCSPA
	'Sigla'																	, ; //X3_DESCENG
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
	'PL444CMP("BTQ_SIGLA")'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTQ'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'BTQ_FENVIO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Form. Envio'															, ; //X3_TITULO
	'Form. Envio'															, ; //X3_TITSPA
	'Form. Envio'															, ; //X3_TITENG
	'Form. Envio'															, ; //X3_DESCRIC
	'Form. Envio'															, ; //X3_DESCSPA
	'Form. Envio'															, ; //X3_DESCENG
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
	'PL444CMP("BTQ_FENVIO")'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTQ'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'BTQ_TABTUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Terminologia'															, ; //X3_TITULO
	'Terminologia'															, ; //X3_TITSPA
	'Terminologia'															, ; //X3_TITENG
	'Terminologia (TAB 64)'													, ; //X3_DESCRIC
	'Terminologia (TAB 64)'													, ; //X3_DESCSPA
	'Terminologia (TAB 64)'													, ; //X3_DESCENG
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
	'PL444CMP("BTQ_TABTUS")'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTQ'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'BTQ_CODGRU'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Grupo'															, ; //X3_TITULO
	'Cod. Grupo'															, ; //X3_TITSPA
	'Cod. Grupo'															, ; //X3_TITENG
	'Codigo Grupo'															, ; //X3_DESCRIC
	'Codigo Grupo'															, ; //X3_DESCSPA
	'Codigo Grupo'															, ; //X3_DESCENG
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
	'PL444CMP("BTQ_CODGRU")'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTQ'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'BTQ_DESGRU'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Grupo'															, ; //X3_TITULO
	'Desc Grupo'															, ; //X3_TITSPA
	'Desc Grupo'															, ; //X3_TITENG
	'Descricao Grupo'														, ; //X3_DESCRIC
	'Descricao Grupo'														, ; //X3_DESCSPA
	'Descricao Grupo'														, ; //X3_DESCENG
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
	'PL444CMP("BTQ_DESGRU")'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BTQ'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'BTQ_HASVIN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Possui Vinc'															, ; //X3_TITULO
	'Possui Vinc'															, ; //X3_TITSPA
	'Possui Vinc'															, ; //X3_TITENG
	'Possui vinculo de/para'														, ; //X3_DESCRIC
	'Possui vinculo de/para'														, ; //X3_DESCSPA
	'Possui vinculo de/para'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'0'"																	, ; //X3_RELACAO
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
	'0=Não;1=Sim'															, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela BTU
//
aAdd( aSX3, { ;
	'BTU'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'BTU_FILIAL'															, ; //X3_CAMPO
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
	''																		, ; //X3_PROPRI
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
	'BTU'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'BTU_CODTAB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod  Tabela'															, ; //X3_TITULO
	'Cod  Tabela'															, ; //X3_TITSPA
	'Cod  Tabela'															, ; //X3_TITENG
	'Codigo da Tabela TISS'													, ; //X3_DESCRIC
	'Codigo da Tabela TISS'													, ; //X3_DESCSPA
	'Codigo da Tabela TISS'													, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'BTU'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'BTU_VLRSIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vlr Sistema'															, ; //X3_TITULO
	'Vlr Sistema'															, ; //X3_TITSPA
	'Vlr Sistema'															, ; //X3_TITENG
	'Valor Sistema'														, ; //X3_DESCRIC
	'Valor Sistema'														, ; //X3_DESCSPA
	'Valor Sistema'														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'BTU'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'BTU_VLRBUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vlr Busca'															, ; //X3_TITULO
	'Vlr Busca'															, ; //X3_TITSPA
	'Vlr Busca'															, ; //X3_TITENG
	'Valor Busca'															, ; //X3_DESCRIC
	'Valor Busca'															, ; //X3_DESCSPA
	'Valor Busca'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'BTU'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'BTU_CDTERM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Termo'																, ; //X3_TITULO
	'Cod Termo'																, ; //X3_TITSPA
	'Cod Termo'																, ; //X3_TITENG
	'Codigo Termo TISS'														, ; //X3_DESCRIC
	'Codigo Termo TISS'														, ; //X3_DESCSPA
	'Codigo Termo TISS'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BTUBTQ'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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

//
// Tabela BCL
//
aAdd( aSX3, { ;
	'BCL'																	, ; //X3_ARQUIVO
	'36'																	, ; //X3_ORDEM
	'BCL_PERGUN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Pergunta Relat'																, ; //X3_TITULO
	'Pergunta Relat'																, ; //X3_TITSPA
	'Pergunta Relat'																, ; //X3_TITENG
	'Pergunta Relat'														, ; //X3_DESCRIC
	'Pergunta Relat'														, ; //X3_DESCSPA
	'Pergunta Relat'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																, ; //X3_F3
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

aAdd( aSX3, { ;
	'BCL'																	, ; //X3_ARQUIVO
	'37'																	, ; //X3_ORDEM
	'BCL_QTDCMP'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtd. Campos'															, ; //X3_TITULO
	'Qtd. Campos'															, ; //X3_TITSPA
	'Qtd. Campos'															, ; //X3_TITENG
	'Qtd. Campos Guia TISS'													, ; //X3_DESCRIC
	'Qtd. Campos Guia TISS'													, ; //X3_DESCSPA
	'Qtd. Campos Guia TISS'													, ; //X3_DESCENG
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

aAdd( aSX3, { ;
	'BCL'																	, ; //X3_ARQUIVO
	'38'																	, ; //X3_ORDEM
	'BCL_FUNCAO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Funcao Relat'															, ; //X3_TITULO
	'Funcao Relat'															, ; //X3_TITSPA
	'Funcao Relat'															, ; //X3_TITENG
	'Funcao Relatorio'														, ; //X3_DESCRIC
	'Funcao Relatorio'														, ; //X3_DESCSPA
	'Funcao Relatorio'														, ; //X3_DESCENG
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
// Tabela BTU
//

aAdd( aSX3, { ;
	'BTU'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'BTU_ALIAS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Alias Vinc.'															, ; //X3_TITULO
	'Alias Vinc.'															, ; //X3_TITSPA
	'Alias Vinc.'															, ; //X3_TITENG
	'Alias do Vinculo Protheus'											, ; //X3_DESCRIC
	'Alias do Vinculo Protheus'											, ; //X3_DESCSPA
	'Alias do Vinculo Protheus'											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BR8'																	, ; //X3_ARQUIVO
	'88'																	, ; //X3_ORDEM
	'BR8_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "BR8")'										, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME


		aAdd( aSX3, { ;
	'BR8'																	, ; //X3_ARQUIVO
	'89'																	, ; //X3_ORDEM
	'BR8_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "BR8")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME


		aAdd( aSX3, { ;
	'BDR'																	, ; //X3_ARQUIVO
	'8'																   		, ; //X3_ORDEM
	'BDR_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "BDR", .F., "23")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

			aAdd( aSX3, { ;
	'BDR'																	, ; //X3_ARQUIVO
	'9'															   			, ; //X3_ORDEM
	'BDR_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "BDR", .F., "23")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

			aAdd( aSX3, { ;
	'B09'																	, ; //X3_ARQUIVO
	'4'																   		, ; //X3_ORDEM
	'B09_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "B09", .F., "32")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'B09'																	, ; //X3_ARQUIVO
	'5'																	, ; //X3_ORDEM
	'B09_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "B09", .F., "32")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'BWT'																	, ; //X3_ARQUIVO
	'6'																   		, ; //X3_ORDEM
	'BWT_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "BWT", .F., "35")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'BWT'																	, ; //X3_ARQUIVO
	'7'																	, ; //X3_ORDEM
	'BWT_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "BWT", .F., "35")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

					aAdd( aSX3, { ;
	'BCT'																	, ; //X3_ARQUIVO
	'28'																   		, ; //X3_ORDEM
	'BCT_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "BCT", .F., "38")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'BCT'																	, ; //X3_ARQUIVO
	'29'																	, ; //X3_ORDEM
	'BCT_DTISS3'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "BCT", .F., "38")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

						aAdd( aSX3, { ;
	'BIY'																	, ; //X3_ARQUIVO
	'7'																   		, ; //X3_ORDEM
	'BIY_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "BIY", .F., "39")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'BIY'																	, ; //X3_ARQUIVO
	'8'																	, ; //X3_ORDEM
	'BIY_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "BIY", .F., "39")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'BR4'																	, ; //X3_ARQUIVO
	'10'																   		, ; //X3_ORDEM
	'BR4_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "BR4")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'BR4'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'BR4_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "BR4")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'BAH'																	, ; //X3_ARQUIVO
	'4'																   		, ; //X3_ORDEM
	'BAH_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "BAH", .F., "26")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'BAH'																	, ; //X3_ARQUIVO
	'5'																	, ; //X3_ORDEM
	'BAH_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "BAH", .F., "26")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'GD1'																	, ; //X3_ARQUIVO
	'8'																   		, ; //X3_ORDEM
	'GD1_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "GD1")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'GD1'																	, ; //X3_ARQUIVO
	'9'																	, ; //X3_ORDEM
	'GD1_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "GD1")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'BLR'																	, ; //X3_ARQUIVO
	'18'																   		, ; //X3_ORDEM
	'BLR_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "BLR", .F., "27")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'BLR'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'BLR_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "BLR", .F., "27")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'B04'																	, ; //X3_ARQUIVO
	'12'																   		, ; //X3_ORDEM
	'B04_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "B04", .F., "28")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'B04'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'B04_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "B04", .F., "28")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'B0X'																	, ; //X3_ARQUIVO
	'4'																   		, ; //X3_ORDEM
	'B0X_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "B0X")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'B0X'																	, ; //X3_ARQUIVO
	'5'																	, ; //X3_ORDEM
	'B0X_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "B0X")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'GN1'																	, ; //X3_ARQUIVO
	'4'																   		, ; //X3_ORDEM
	'GN1_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "GN1")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'GN1'																	, ; //X3_ARQUIVO
	'5'																	, ; //X3_ORDEM
	'GN1_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "GN1")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'G20'																	, ; //X3_ARQUIVO
	'5'																   		, ; //X3_ORDEM
	'G20_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "G20")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'G20'																	, ; //X3_ARQUIVO
	'6'																	, ; //X3_ORDEM
	'G20_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "G20")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'GMC'																	, ; //X3_ARQUIVO
	'12'																   		, ; //X3_ORDEM
	'GMC_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "GMC")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'GMC'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'GMC_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "GMC")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'GD0'																	, ; //X3_ARQUIVO
	'7'																   		, ; //X3_ORDEM
	'GD0_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "GD0")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'GD0'																	, ; //X3_ARQUIVO
	'8'																	, ; //X3_ORDEM
	'GD0_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "GD0")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'GF4'																	, ; //X3_ARQUIVO
	'11'																   		, ; //X3_ORDEM
	'GF4_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "GF4")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'GF4'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'GF4_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "GF4")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'BAU'																	, ; //X3_ARQUIVO
	'120'																   		, ; //X3_ORDEM
	'BAU_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "BAU")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'BAU'																	, ; //X3_ARQUIVO
	'121'																	, ; //X3_ORDEM
	'BAU_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "BAU")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'BK6'																	, ; //X3_ARQUIVO
	'16'																   		, ; //X3_ORDEM
	'BK6_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "BK6")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'BK6'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'BK6_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "BK6")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'BI4'																	, ; //X3_ARQUIVO
	'10'																   		, ; //X3_ORDEM
	'BI4_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "BI4", .F., "49")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'BI4'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'BI4_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "BI4", .F., "49")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'BQR'																	, ; //X3_ARQUIVO
	'8'																   		, ; //X3_ORDEM
	'BQR_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "BQR", .F., "41")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'BQR'																	, ; //X3_ARQUIVO
	'9'																	, ; //X3_ORDEM
	'BQR_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "BQR", .F., "41")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

							aAdd( aSX3, { ;
	'BGR'																	, ; //X3_ARQUIVO
	'9'																   		, ; //X3_ORDEM
	'BGR_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'															, ; //X3_TITULO
	'Vinc Cd Tiss'															, ; //X3_TITSPA
	'Vinc Cd Tiss'															, ; //X3_TITENG
	'Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "BGR", .F., "61")'			   			   				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

				aAdd( aSX3, { ;
	'BGR'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'BGR_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'															, ; //X3_TITULO
	'Desc Vinc Cd Tiss'															, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'															, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'',																		 ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "BGR", .F., "61")'				   		 				, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela BVL
//
aAdd( aSX3, { ;
	'BVL'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'BVL_FILIAL'															, ; //X3_CAMPO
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
	''																		, ; //X3_PROPRI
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
	'BVL'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'BVL_CODTAB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Tabela'															, ; //X3_TITULO
	'Cod Tabela'															, ; //X3_TITSPA
	'Cod Tabela'															, ; //X3_TITENG
	'Codigo da Tabela'														, ; //X3_DESCRIC
	'Codigo da Tabela'														, ; //X3_DESCSPA
	'Codigo da Tabela'														, ; //X3_DESCENG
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
	'.F.'																	, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

	aAdd( aSX3, { ;
	'BVL'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'BVL_ALIAS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Alias Vinc.'															, ; //X3_TITULO
	'Alias Vinc.'															, ; //X3_TITSPA
	'Alias Vinc.'															, ; //X3_TITENG
	'Alias do Vinculo Protheus'												, ; //X3_DESCRIC
	'Alias do Vinculo Protheus'												, ; //X3_DESCSPA
	'Alias do Vinculo Protheus'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BTPSX2'																, ; //X3_F3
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
	"M->BTP_TIPVIN=='0'"													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME


	aAdd( aSX3, { ;
	'BVL'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'BVL_ALIDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Alias'															, ; //X3_TITULO
	'Desc. Alias'															, ; //X3_TITSPA
	'Desc. Alias'															, ; //X3_TITENG
	'Desc Alias Protheus'													, ; //X3_DESCRIC
	'Desc Alias Protheus'													, ; //X3_DESCSPA
	'Desc Alias Protheus'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(!INCLUI,POSICIONE("SX2",1,BVL->BVL_ALIAS,"X2_NOME")," ")'			, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'POSICIONE("SX2",1,BVL->BVL_ALIAS,"X2_NOME")'							, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

		aAdd( aSX3, { ;
	'BVL'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'BVL_CHVTAB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	60																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Chave Tabela'															, ; //X3_TITULO
	'Chave Tabela'															, ; //X3_TITSPA
	'Chave Tabela'															, ; //X3_TITENG
	'Chave Tabela'															, ; //X3_DESCRIC
	'Chave Tabela'															, ; //X3_DESCSPA
	'Chave Tabela'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BVLCHV'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'M->BTP_TIPVIN=="0"'									, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela BVN
//
aAdd( aSX3, { ;
	'BVN'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'BVN_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'													, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'												, ; //X3_DESCENG
	''																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'BVN'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'BVN_CDITEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Seq. Item'														, ; //X3_TITULO
	'Cod Seq. Item'														, ; //X3_TITSPA
	'Cod Seq. Item'														, ; //X3_TITENG
	'Codigo Sequencial do Item'											, ; //X3_DESCRIC
	'Codigo Sequencial do Item'											, ; //X3_DESCSPA
	'Codigo Sequencial do Item'											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BVN'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'BVN_TISVER'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Versão TISS'															, ; //X3_TITULO
	'Versão TISS'															, ; //X3_TITSPA
	'Versão TISS'															, ; //X3_TITENG
	'Versão TISS'															, ; //X3_DESCRIC
	'Versão TISS'															, ; //X3_DESCSPA
	'Versão TISS'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'TISVER'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'BVN'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'BVN_TAG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tag XML'																, ; //X3_TITULO
	'Tag XML'																, ; //X3_TITSPA
	'Tag XML'																, ; //X3_TITENG
	'Nome da Tag no XML'													, ; //X3_DESCRIC
	'Nome da Tag no XML'													, ; //X3_DESCSPA
	'Nome da Tag no XML'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'TAGCAM'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'BVN'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'BVN_CAMTAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	500																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Caminho Tag XML'														, ; //X3_TITULO
	'Caminho Tag XML'														, ; //X3_TITSPA
	'Caminho Tag XML'														, ; //X3_TITENG
	'Caminho da Tag no XML'												, ; //X3_DESCRIC
	'Caminho da Tag no XML'												, ; //X3_DESCSPA
	'Caminho da Tag no XML'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'BVN'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'BVN_TPVLD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Validação'														, ; //X3_TITULO
	'Tipo Validação'														, ; //X3_TITSPA
	'Tipo Validação'														, ; //X3_TITENG
	'Tipo da Validação da Condicao'										, ; //X3_DESCRIC
	'Tipo da Validação da Condicao'										, ; //X3_DESCSPA
	'Tipo da Validação da Condicao'										, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Busca Registro;2=Valida Terminologia;3=Expressão;4=Existencia da TAG'	, ; //X3_CBOX
	'1=Busca Registro;2=Valida Terminologia;3=Expressão;4=Existencia da TAG'	, ; //X3_CBOXSPA
	'1=Busca Registro;2=Valida Terminologia;3=Expressão;4=Existencia da TAG'	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BVN'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'BVN_ALIAS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Alias SEEK'															, ; //X3_TITULO
	'Alias SEEK'															, ; //X3_TITSPA
	'Alias SEEK'															, ; //X3_TITENG
	'Alias do SEEK da Busca Registro'									, ; //X3_DESCRIC
	'Alias do SEEK da Busca Registro'									, ; //X3_DESCSPA
	'Alias do SEEK da Busca Registro'									, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	"PLS505WHEN()"														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BVN'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'BVN_INDICE'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Indice SEEK'															, ; //X3_TITULO
	'Indice SEEK'															, ; //X3_TITSPA
	'Indice SEEK'															, ; //X3_TITENG
	'Indice do SEEK da Busca Registro'									, ; //X3_DESCRIC
	'Indice do SEEK da Busca Registro'									, ; //X3_DESCSPA
	'indice do SEEK da Busca Registro'									, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	"PLS505WHEN()"														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BVN'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'BVN_CODTAB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Código Teminologia TISS'											, ; //X3_TITULO
	'Código Terminologia TISS'											, ; //X3_TITSPA
	'Código Terminologia TISS'											, ; //X3_TITENG
	'Código da Terminologia TISS para o Valida Terminologia'		, ; //X3_DESCRIC
	'Código da Terminologia TISS para o Valida Terminologia'		, ; //X3_DESCSPA
	'Código da Terminologia TISS para o Valida Terminologia'		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BTPTB'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	"PLS505WHEN()"														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BVN'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'BVN_DADEXP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	500																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dado/Expressao'														, ; //X3_TITULO
	'Dado/Expressao'														, ; //X3_TITSPA
	'Dado/Expressao'														, ; //X3_TITENG
	'Dado/Expressao retornando true ou false'							, ; //X3_DESCRIC
	'Dado/Expressao retornando true ou false'							, ; //X3_DESCSPA
	'Dado/Expressao retornando true ou false'							, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DADEXP'																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	"PLS505WHEN()"														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BVN'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'BVN_CODOPE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Ope BCT'															, ; //X3_TITULO
	'Cod Ope BCT'															, ; //X3_TITSPA
	'Cod Ope BCT'															, ; //X3_TITENG
	'Codigo da Operacao na BCT'											, ; //X3_DESCRIC
	'Codigo da Operacao na BCT'											, ; //X3_DESCSPA
	'Codigo da Operacao na BCT'											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	'M->BCT_CODOPE'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BVN'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'BVN_PROPRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Proprietario BCT'													, ; //X3_TITULO
	'Proprietario BCT'													, ; //X3_TITSPA
	'Proprietario BCT'													, ; //X3_TITENG
	'Proprietario na BCT'												, ; //X3_DESCRIC
	'Proprietario na BCT'												, ; //X3_DESCSPA
	'Proprietario na BCT'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	'M->BCT_PROPRI'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BVN'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'BVN_CODGLO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Glo BCT'															, ; //X3_TITULO
	'Cod Glo BCT'															, ; //X3_TITSPA
	'Cod Glo BCT'															, ; //X3_TITENG
	'Codigo da Gloda na BCT'												, ; //X3_DESCRIC
	'Codigo da Gloda na BCT'												, ; //X3_DESCSPA
	'Codigo da Gloda na BCT'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	'M->BCT_CODGLO'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BAQ'																	, ; //X3_ARQUIVO
	'25'																   	, ; //X3_ORDEM
	'BAQ_CODTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vinc Cd Tiss'														, ; //X3_TITULO
	'Vinc Cd Tiss'														, ; //X3_TITSPA
	'Vinc Cd Tiss'														, ; //X3_TITENG
	'Vinculo Codigo Tiss'												, ; //X3_DESCRIC
	'Vinculo Codigo Tiss'												, ; //X3_DESCSPA
	'Vinculo Codigo Tiss'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	'PLSGETVINC("BTU_CDTERM", "BAQ", .F., "24")'			   			   			, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BAQ'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'BAQ_DESTIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Vinc Cd Tiss'													, ; //X3_TITULO
	'Desc Vinc Cd Tiss'													, ; //X3_TITSPA
	'Desc Vinc Cd Tiss'													, ; //X3_TITENG
	'Descrição Vinculo Codigo Tiss'										, ; //X3_DESCRIC
	'Descrição Vinculo Codigo Tiss'										, ; //X3_DESCSPA
	'Descrição Vinculo Codigo Tiss'										, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	'PLSGETVINC("BTQ_DESTER", "BAQ", .F., "24")'				   		 			, ; //X3_RELACAO
	''															  			, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'' 																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela BVV
//
aAdd( aSX3, { ;
	'BVV'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'BVV_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'													, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'BVV'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'BVV_TISVER'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Versão TISS'															, ; //X3_TITULO
	'Versão TISS'															, ; //X3_TITSPA
	'Versão TISS'															, ; //X3_TITENG
	'Versão TISS'															, ; //X3_DESCRIC
	'Versão TISS'															, ; //X3_DESCSPA
	'Versão TISS'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BVV'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'BVV_TAG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tag Versão TISS'														, ; //X3_TITULO
	'Tag Versão TISS'														, ; //X3_TITSPA
	'Tag Versão TISS'														, ; //X3_TITENG
	'Tag da Versão TISS do XML'											, ; //X3_DESCRIC
	'Tag da Versão TISS do XML'											, ; //X3_DESCSPA
	'Tag da Versão TISS do XML'											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'TAGCAM'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'BVV'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'BVV_CAMTAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	300																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Caminho Versão TISS'												, ; //X3_TITULO
	'Caminho Versão TISS'												, ; //X3_TITSPA
	'Caminho Versão TISS'												, ; //X3_TITENG
	'Caminho da Versão TISS do XML'										, ; //X3_DESCRIC
	'Caminho da Versão TISS do XML'										, ; //X3_DESCSPA
	'Caminho da Versão TISS do XML'										, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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

//
// Tabela BVP
//
aAdd( aSX3, { ;
	'BVP'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'BVP_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'													, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'BVP'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'BVP_TISVER'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Versão TISS'															, ; //X3_TITULO
	'Versão TISS'															, ; //X3_TITSPA
	'Versão TISS'															, ; //X3_TITENG
	'Versão TISS'															, ; //X3_DESCRIC
	'Versão TISS'															, ; //X3_DESCSPA
	'Versão TISS'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	""																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BVP'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'BVP_NOMVAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome da Variável'													, ; //X3_TITULO
	'Nome da Variável'													, ; //X3_TITSPA
	'Nome da Variável'													, ; //X3_TITENG
	'Nome da Variável'													, ; //X3_DESCRIC
	'Nome da Variável'													, ; //X3_DESCSPA
	'Nome da Variável'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'BVP'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'BVP_VLREXP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	500																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Valor/Expressao'														, ; //X3_TITULO
	'Valor/Expressao'														, ; //X3_TITSPA
	'Valor/Expressao'														, ; //X3_TITENG
	'Valor/Expressao'														, ; //X3_DESCRIC
	'Valor/Expressao'														, ; //X3_DESCSPA
	'Valor/Expressao'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BVPVLR'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	""																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BVP'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'BVP_ALIAS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Alias SEEK'															, ; //X3_TITULO
	'Alias SEEK'															, ; //X3_TITSPA
	'Alias SEEK'															, ; //X3_TITENG
	'Alias do SEEK'														, ; //X3_DESCRIC
	'Alias do SEEK'														, ; //X3_DESCSPA
	'Alias do SEEK'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	""																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BVP'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'BVP_INDICE'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Indice SEEK'															, ; //X3_TITULO
	'Indice SEEK'															, ; //X3_TITSPA
	'Indice SEEK'															, ; //X3_TITENG
	'Indice do SEEK'														, ; //X3_DESCRIC
	'Indice do SEEK'														, ; //X3_DESCSPA
	'indice do SEEK'														, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	""																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'BVP'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'BVP_DADSEK'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	500																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dado/Expressão SEEK'												, ; //X3_TITULO
	'Dado/Expressão SEEK'												, ; //X3_TITSPA
	'Dado/Expressão SEEK'												, ; //X3_TITENG
	'Dado/Expressão para enviar no SEEK'								, ; //X3_DESCRIC
	'Dado/Expressão para enviar no SEEK'								, ; //X3_DESCSPA
	'Dado/Expressão para enviar no SEEK'								, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BVPEXP'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	""																		, ; //X3_WHEN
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

//
// Tabela B7A
//
aAdd( aSIX, { ;
	'B7A'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B7A_FILIAL+B7A_TIPGUI+B7A_TISVER+B7A_ALIPAI'							, ; //CHAVE
	'B7A_FILIAL+B7A_TIPGUI+B7A_TISVER+B7A_ALIPAI'							, ; //DESCRICAO
	'B7A_FILIAL+B7A_TIPGUI+B7A_TISVER+B7A_ALIPAI'							, ; //DESCSPA
	'B7A_FILIAL+B7A_TIPGUI+B7A_TISVER+B7A_ALIPAI'							, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela B7B
//
aAdd( aSIX, { ;
	'B7B'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_ALIAS'							, ; //CHAVE
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_ALIAS'							, ; //DESCRICAO
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_ALIAS'							, ; //DESCSPA
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_ALIAS'							, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'B7B'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_ORDEM'							, ; //CHAVE
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_ORDEM'							, ; //DESCRICAO
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_ORDEM'							, ; //DESCSPA
	'B7B_FILIAL+B7B_TIPGUI+B7B_TISVER+B7B_ORDEM'							, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela BTD
//
aAdd( aSIX, { ;
	'BTD'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'BTD_FILIAL+BTD_CODTAB+BTD_CAMPO'									, ; //CHAVE
	'BTD_FILIAL+BTD_CODTAB+BTD_CAMPO'									, ; //DESCRICAO
	'BTD_FILIAL+BTD_CODTAB+BTD_CAMPO'									, ; //DESCSPA
	'BTD_FILIAL+BTD_CODTAB+BTD_CAMPO'									, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela BTP
//
aAdd( aSIX, { ;
	'BTP'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'BTP_FILIAL+BTP_CODTAB'													, ; //CHAVE
	'FILIAL + CODTAB'														, ; //DESCRICAO
	'FILIAL + CODTAB'														, ; //DESCSPA
	'FILIAL + CODTAB'														, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'BTP'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'BTP_FILIAL+BTP_ALIAS+BTP_CODTAB'						 			, ; //CHAVE
	'FILIAL + ALIAS + CODTAB'											, ; //DESCRICAO
	'FILIAL + ALIAS + CODTAB'											, ; //DESCSPA
	'FILIAL + ALIAS + CODTAB'											, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela BTQ
//
aAdd( aSIX, { ;
	'BTQ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'BTQ_FILIAL+BTQ_CODTAB+BTQ_CDTERM'										, ; //CHAVE
	'FILIAL+CODTAB+TERMO'													, ; //DESCRICAO
	'FILIAL+CODTAB+TERMO'													, ; //DESCSPA
	'FILIAL+CODTAB+TERMO'													, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'BTQ'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'BTQ_FILIAL+BTQ_CODTAB+BTQ_CDTERM+BTQ_VIGDE'							, ; //CHAVE
	'FILIAL+CODTAB+TERMO+VIGENCIA'											, ; //DESCRICAO
	'FILIAL+CODTAB+TERMO+VIGENCIA'											, ; //DESCSPA
	'FILIAL+CODTAB+TERMO+VIGENCIA'											, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'BTQ'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'BTQ_FILIAL+BTQ_CODTAB+BTQ_VIGATE'									, ; //CHAVE
	'FILIAL+CODTAB+VIGENCIA'												, ; //DESCRICAO
	'FILIAL+CODTAB+VIGENCIA'												, ; //DESCSPA
	'FILIAL+CODTAB+VIGENCIA'												, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela BVL
//
aAdd( aSIX, { ;
	'BVL'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'BVL_FILIAL+BVL_CODTAB'													, ; //CHAVE
	'FILIAL + CODTAB'														, ; //DESCRICAO
	'FILIAL + CODTAB'														, ; //DESCSPA
	'FILIAL + CODTAB'														, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'BVL'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'BVL_FILIAL+BVL_ALIAS+BVL_CODTAB'							 		, ; //CHAVE
	'FILIAL + ALIAS + CODTAB'											, ; //DESCRICAO
	'FILIAL + ALIAS + CODTAB'											, ; //DESCSPA
	'FILIAL + ALIAS + CODTAB'											, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela BTU
//
aAdd( aSIX, { ;
	'BTU'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'BTU_FILIAL+BTU_CODTAB+BTU_ALIAS'									, ; //CHAVE
	'FILIAL + CODTAB + ALIAS PROTHEUS'									, ; //DESCRICAO
	'FILIAL + CODTAB + ALIAS PROTHEUS'									, ; //DESCSPA
	'FILIAL + CODTAB + ALIAS PROTHEUS'									, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'BTU'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'BTU_FILIAL+BTU_CODTAB+BTU_ALIAS+BTU_VLRSIS'						, ; //CHAVE
	'FILIAL + CODTAB + ALIAS PROTHEUS + VLRSIS'						, ; //DESCRICAO
	'FILIAL + CODTAB + ALIAS PROTHEUS + VLRSIS'						, ; //DESCSPA
	'FILIAL + CODTAB + ALIAS PROTHEUS + VLRSIS'						, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'BTU'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'BTU_FILIAL+BTU_CODTAB+BTU_ALIAS+BTU_CDTERM'						, ; //CHAVE
	'FILIAL + CODTAB + ALIAS PROTHEUS + CDTERM'						, ; //DESCRICAO
	'FILIAL + CODTAB + ALIAS PROTHEUS + CDTERM'						, ; //DESCSPA
	'FILIAL + CODTAB + ALIAS PROTHEUS + CDTERM'						, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

	aAdd( aSIX, { ;
	'BTU'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'BTU_FILIAL+BTU_CODTAB+BTU_VLRSIS+BTU_ALIAS'						, ; //CHAVE
	'FILIAL + CODTAB + VLRSIS + ALIAS PROTHEUS'						, ; //DESCRICAO
	'FILIAL + CODTAB + VLRSIS + ALIAS PROTHEUS'						, ; //DESCSPA
	'FILIAL + CODTAB + VLRSIS + ALIAS PROTHEUS'						, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'BTU'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'BTU_FILIAL+BTU_CODTAB+BTU_CDTERM+BTU_ALIAS'						, ; //CHAVE
	'FILIAL + CODTAB + CDTERM + ALIAS PROTHEUS'						, ; //DESCRICAO
	'FILIAL + CODTAB + CDTERM + ALIAS PROTHEUS'						, ; //DESCSPA
	'FILIAL + CODTAB + CDTERM + ALIAS PROTHEUS'						, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela BVN
//
aAdd( aSIX, { ;
	'BVN'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'BVN_FILIAL+BVN_TISVER+BVN_TAG+BVN_CAMTAG'						, ; //CHAVE
	'FILIAL + TISVER + TAG + CAMTAG'												, ; //DESCRICAO
	'FILIAL + TISVER + TAG + CAMTAG'												, ; //DESCSPA
	'FILIAL + TISVER + TAG + CAMTAG'												, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'BVN'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'BVN_FILIAL+BVN_CODOPE+BVN_PROPRI+BVN_CODGLO'						, ; //CHAVE
	'FILIAL + CODOPE + PROPRI + CODGLO'								, ; //DESCRICAO
	'FILIAL + CODOPE + PROPRI + CODGLO'								, ; //DESCSPA
	'FILIAL + CODOPE + PROPRI + CODGLO'								, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'BVN'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'BVN_FILIAL+BVN_TPVLD'												, ; //CHAVE
	'FILIAL + TPVLD'														, ; //DESCRICAO
	'FILIAL + TPVLD'														, ; //DESCSPA
	'FILIAL + TPVLD'														, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela BVV
//
aAdd( aSIX, { ;
	'BVV'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'BVV_FILIAL+BVV_TISVER'												, ; //CHAVE
	'FILIAL + TISVER'														, ; //DESCRICAO
	'FILIAL + TISVER'														, ; //DESCSPA
	'FILIAL + TISVER'														, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela BVP
//
aAdd( aSIX, { ;
	'BVP'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'BVP_FILIAL+BVP_TISVER'												, ; //CHAVE
	'FILIAL + TISVER'														, ; //DESCRICAO
	'FILIAL + TISVER'														, ; //DESCSPA
	'FILIAL + TISVER'														, ; //DESCENG
	''																		, ; //PROPRI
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
// Campo BTP_ALIAS
//
aAdd( aSX7, { ;
	'BTP_ALIAS'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SX2->X2_NOME'															, ; //X7_REGRA
	'BTP_ALIDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SX2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'M->BTP_ALIAS'															, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo B7A_ALIAS
//
aAdd( aSX7, { ;
	'B7A_ALIAS'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SX2->X2_NOME'															, ; //X7_REGRA
	'B7A_DESCRI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SX2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'PL446ALI("B7A")'															, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo B7B_ALIAS
//
aAdd( aSX7, { ;
	'B7B_ALIAS'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SX2->X2_NOME'															, ; //X7_REGRA
	'B7B_ALIDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SX2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'PL446ALI("B7B")'															, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo B7B_ALIAS
//
aAdd( aSX7, { ;
	'B7B_ALIAS'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'BTP->BTP_CODTAB'															, ; //X7_REGRA
	'B7B_TABTIS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'BTP'																	, ; //X7_ALIAS
	2																		, ; //X7_ORDEM
	'xFilial("BTP")+M->B7B_ALIAS'															, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	'!EMPTY(Alltrim(BTP->BTP_ALIAS))'																		} ) //X7_CONDIC

//
// Campo B7B_ALIAS
//
aAdd( aSX7, { ;
	'B7B_TABTIS'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'BTP->BTP_ALIAS'															, ; //X7_REGRA
	'B7B_ALIAS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'BTP'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("B7B")+M->B7B_TABTIS'															, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo B7B_ALIAS
//
aAdd( aSX7, { ;
	'B7B_TABTIS'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'BTP->BTP_DESCRI'															, ; //X7_REGRA
	'B7B_DESTIS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'BTP'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("B7B")+M->B7B_TABTIS'							, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	'!EMPTY(Alltrim(BTP->BTP_ALIAS))'									} ) //X7_CONDIC

//
// Campo BTD_CAMPO
//
aAdd( aSX7, { ;
	'BTD_CAMPO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SX3->X3_DESCRIC'															, ; //X7_REGRA
	'BTD_DESCRI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SX3'																	, ; //X7_ALIAS
	2																		, ; //X7_ORDEM
	'M->BTD_CAMPO'															, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo BTP_ALIAS
//
aAdd( aSX7, { ;
	'BTP_ALIAS'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SX2->X2_NOME'															, ; //X7_REGRA
	'BTP_ALIDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SX2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'M->BTP_ALIAS'															, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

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
// Consulta B7ACHV
//
aAdd( aSXB, { ;
	'B7ACHV'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Chave de Busca'														, ; //XB_DESCRI
	'Chave de Busca'														, ; //XB_DESCSPA
	'Chave de Busca'															, ; //XB_DESCENG
	'SX3'																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B7ACHV'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'PL446CHV()'	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B7ACHV'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'cCHV446'																} ) //XB_CONTEM


// Consulta B7BCHV
//
aAdd( aSXB, { ;
	'B7BCHV'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Chave de Busca'														, ; //XB_DESCRI
	'Chave de Busca'														, ; //XB_DESCSPA
	'Chave de Busca'															, ; //XB_DESCENG
	'SX3'																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B7BCHV'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'PLS444CHV("B7B")'			} ) //XB_CONTEM
	//'FS_DATAIND(M->B7B_ALIAS, M->BTU_CHVTAB,M->B7B_ALIDES)'	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B7BCHV'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'cCHV444'																} ) //XB_CONTEM

//PL446CPO
//
// Consulta BTPCHV
//
aAdd( aSXB, { ;
	'BTPCHV'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Chave de Busca'														, ; //XB_DESCRI
	'Chave de Busca'														, ; //XB_DESCSPA
	'Chave de Busca'															, ; //XB_DESCENG
	'SX3'																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTPCHV'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'PLS444CHV("BTP")'			} ) //XB_CONTEM
	//'FS_DATAIND(M->BTP_ALIAS, M->BTU_CHVTAB,M->BTP_ALIDES)'	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTPCHV'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'cCHV444'																} ) //XB_CONTEM

//
// Consulta BTDSX3
//
aAdd( aSXB, { ;
	'BTDSX3'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Campos do Sistema'														, ; //XB_DESCRI
	'Campos del Sistema'													, ; //XB_DESCSPA
	'System Fields'															, ; //XB_DESCENG
	'SX3'																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTDSX3'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"PL445Fil('BTQ')"														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTDSX3'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'X3_CAMPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTDSX3'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'X3_DESCRIC'															} ) //XB_CONTEM

//
// Consulta BTPSX2
//
aAdd( aSXB, { ;
	'BTPSX2'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tabelas do Sistema'													, ; //XB_DESCRI
	'Tablas del Sistema'													, ; //XB_DESCSPA
	'System Tables'															, ; //XB_DESCENG
	'SX2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTPSX2'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTPSX2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Chave'																	, ; //XB_DESCRI
	'Clave'																	, ; //XB_DESCSPA
	'Key'																	, ; //XB_DESCENG
	'X2_CHAVE'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTPSX2'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição Portugues'													, ; //XB_DESCRI
	'DescripcionPortugues'													, ; //XB_DESCSPA
	'Portuguese Descript.'													, ; //XB_DESCENG
	'X2_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTPSX2'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SX2->X2_CHAVE'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTPSX2'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SX2->X2_NOME'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTPSX2'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

//
// Consulta BTUBTQ
//
aAdd( aSXB, { ;
	'BTUBTQ'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Chave de Busca'														, ; //XB_DESCRI
	'Chave de Busca'														, ; //XB_DESCSPA
	'Chave de Busca'															, ; //XB_DESCENG
	'SX3'																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTUBTQ'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'PLSPESTIS2("", M->BTP_CODTAB, "Pesquisa de Terminologia")'	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTUBTQ'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'cChv445'																} ) //XB_CONTEM

//
// Consulta BTUSX3
//
aAdd( aSXB, { ;
	'BTUSX3'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Campos do Sistema'														, ; //XB_DESCRI
	'Campos del Sistema'													, ; //XB_DESCSPA
	'System Fields'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTUSX3'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"PL445Fil(M->BTP_ALIAS)"														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTUSX3'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'cCHV444'																} ) //XB_CONTEM

//
// Consulta BVLCHV
//
aAdd( aSXB, { ;
	'BVLCHV'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Chave de Busca'														, ; //XB_DESCRI
	'Chave de Busca'														, ; //XB_DESCSPA
	'Chave de Busca'															, ; //XB_DESCENG
	'SX3'																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BVLCHV'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'PLS444CHV("BVL")'			} )												 //XB_CONTEM
	//'FS_DATAIND(M->BTP_ALIAS, M->BTU_CHVTAB,M->BTP_ALIDES)'	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BVLCHV'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'cCHV444'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'VINSX3'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Campos do Sistema'													, ; //XB_DESCRI
	'Campos del Sistema'													, ; //XB_DESCSPA
	'System Fields'														, ; //XB_DESCENG
	'SX3'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'VINSX3'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"PL445Fil(cCBAlias, .F.)"											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'VINSX3'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'X3_CAMPO'																} ) //XB_CONTEM

//
// Consulta TAGCAM
//
aAdd( aSXB, { ;
	'TAGCAM'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Tag/Caminho Tag XML'												, ; //XB_DESCRI
	'Tag/Caminho Tag XML'												, ; //XB_DESCSPA
	'Tag/Caminho Tag XML'												, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TAGCAM'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'								 									, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'PLS505TAG()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TAGCAM'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'cTagXML'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TAGCAM'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'cCamTag'																} ) //XB_CONTEM

//
// Consulta BTPTB
//
aAdd( aSXB, { ;
	'BTPTB'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tabelas do Sistema'													, ; //XB_DESCRI
	'Tablas del Sistema'													, ; //XB_DESCSPA
	'System Tables'															, ; //XB_DESCENG
	'BTP'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTPTB'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTPTB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																	, ; //XB_DESCRI
	'Codigo'																	, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'BTP_CODTAB'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTPTB'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'															, ; //XB_DESCRI
	'Descricao'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'BTP_DESCRI'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BTPTB'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'BTP->BTP_CODTAB'														} ) //XB_CONTEM

//
// Consulta DADEXP
//
aAdd( aSXB, { ;
	'DADEXP'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Campos do Sistema'														, ; //XB_DESCRI
	'Campos del Sistema'													, ; //XB_DESCSPA
	'System Fields'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DADEXP'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"PL505LEXP('BVN_DADEXP')"											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DADEXP'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'cDADEXP'																} ) //XB_CONTEM

//
// Consulta BVPVLR
//
aAdd( aSXB, { ;
	'BVPVLR'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Campos do Sistema'														, ; //XB_DESCRI
	'Campos del Sistema'													, ; //XB_DESCSPA
	'System Fields'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BVPVLR'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"PL505LEXP('BVP_VLREXP')"											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BVPVLR'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'cDADEXP'																} ) //XB_CONTEM

//
// Consulta BVPEXP
//
aAdd( aSXB, { ;
	'BVPEXP'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Campos do Sistema'														, ; //XB_DESCRI
	'Campos del Sistema'													, ; //XB_DESCSPA
	'System Fields'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BVPEXP'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"PL505LEXP('BVP_DADSEK')"											} ) //XB_CONTEM

aAdd( aSXB, { ;
	'BVPEXP'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'cDADEXP'																} ) //XB_CONTEM

//
// Consulta TISVER
//
aAdd( aSXB, { ;
	'TISVER'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tabelas do Sistema'													, ; //XB_DESCRI
	'Tablas del Sistema'													, ; //XB_DESCSPA
	'System Tables'														, ; //XB_DESCENG
	'BVV'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TISVER'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TISVER'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'BVV_TISVER'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TISVER'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'BVV->BVV_TISVER'														} ) //XB_CONTEM

//
// Consulta VERTIS
//
aAdd( aSXB, { ;
	'VERTIS'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Versao TISS'															, ; //XB_DESCRI
	'Versao TISS'															, ; //XB_DESCSPA
	'Versao TISS'															, ; //XB_DESCENG
	'BVV'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'VERTIS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial + Tisver'														, ; //XB_DESCRI
	'Filial + Tisver'														, ; //XB_DESCSPA
	'Filial + Tisver'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'VERTIS'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Versão TISS'															, ; //XB_DESCRI
	'Versão TISS'															, ; //XB_DESCSPA
	'Versão TISS'															, ; //XB_DESCENG
	'BVV_TISVER'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'VERTIS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'BVV->BVV_TISVER'														} ) //XB_CONTEM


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
Local cTexto  := STR0028 + " " + "Helps de Campos" + CRLF + CRLF //"Inicio da Atualizacao"


//oProcess:IncRegua2( STR0047 ) //"Atualizando Helps de Campos ..."

//
// Helps Tabela B7A
//
aHlpPor := {}
aAdd( aHlpPor, STR0048 ) //'Tipo de Guia'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7A_TIPGUI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + "B7A_TIPGUI" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0050 ) //'Informa a versão da TISS'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7A_TISVER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + "B7A_TISVER" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0051 ) //'Indica qual a tabela pai'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7A_ALIPAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + "B7A_ALIPAI" + CRLF//"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0052 ) //'Alias da tabela a posicionar antes de'
aAdd( aHlpPor, STR0053 ) //'retornar os dados para impressão.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7A_ALIAS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + "B7A_ALIAS" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0054 ) //'Descrição da tabela que será posicionada'
aAdd( aHlpPor, 'antes da impressao' ) //'antes da impressao'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7A_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + "B7A_DESCRI" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0056 ) //'Indice que será utilizado no'
aAdd( aHlpPor, STR0057 ) //'posicionamento da tabela de busca.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7A_INDICE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + "B7A_INDICE" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0058 ) //'Define o tipo da impressão dos registros'
aAdd( aHlpPor, STR0059 ) //'da tabela.'
aAdd( aHlpPor, STR0060 ) //'0 - Imprime 1 vez = Informa que o'
aAdd( aHlpPor, STR0061 ) //'registro impresso será do tipo'
aAdd( aHlpPor, STR0062 ) //'Cabeçalho. Ex. Dados do usuário.'
aAdd( aHlpPor, STR0063 ) //'1 - Imprime N vezes = Informa que o'
aAdd( aHlpPor, STR0064 ) //'registro impresso será do tipo Detalhe.'
aAdd( aHlpPor, STR0065 ) //'Ex. Dados dos procedimentos'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7A_TIPO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + "B7A_TIPO" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0066 ) //'Informação que será utilizada para'
aAdd( aHlpPor, STR0067 ) //'realizar o posicionamento da tabela.'
aAdd( aHlpPor, STR0068 ) //'Poderá ser uma expressão advl, dado de'
aAdd( aHlpPor, STR0069 ) //'algum pergunte ou valor fixo. Deve'
aAdd( aHlpPor, STR0070 ) //'apenas respeitar os campos definidos no'
aAdd( aHlpPor, STR0071 ) //'indice. A filial será tratada'
aAdd( aHlpPor, STR0072 ) //'internamente, não sendo necessário'
aAdd( aHlpPor, STR0073 ) //'informa-la neste campo.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7A_DADPES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + "B7A_DADPES" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0074 ) //'Informa a condiçao que deve ser atendida'
aAdd( aHlpPor, STR0075 ) //'para que a tabela seja posicionada.'
aAdd( aHlpPor, STR0076 ) //'Caso não exista nenhuma condição poderá'
aAdd( aHlpPor, STR0077 ) //'ser deixada em branco'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7A_CONDIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + "B7A_CONDIC" + CRLF //"Atualizado o Help do campo "

//
// Helps Tabela B7B
//
aHlpPor := {}
aAdd( aHlpPor, STR0048 ) //'Tipo de Guia'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_TIPGUI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + "B7B_TIPGUI" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0050 ) //'Informa a versão da TISS'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_TISVER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + "B7B_TISVER" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0078 ) //'Ordem do campo na guia de acordo com a'
aAdd( aHlpPor, STR0079 ) //'estrutura da TISS'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_ORDEM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + "B7B_ORDEM" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0080 ) //'Descrição do campo no layout da TISS'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0081 ) //'Informa o valor padrão (fixo) que será'
aAdd( aHlpPor, STR0082 ) //'impresso no campo.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_DADPAD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + "B7B_DADPAD" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0083 ) //'Informa se o campo é do tipo totalizador'
aAdd( aHlpPor, STR0084 ) //'no relatório'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_TOTALI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + "B7B_TOTALI" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0085 ) //'Informe a tabela de origem do dado.'
aAdd( aHlpPor, STR0086 ) //'Ex. Procedimento -> BR8.'
aAdd( aHlpPor, STR0087 ) //'A guia não é gravada na BR8, mas contém'
aAdd( aHlpPor, STR0088 ) //'o campo _CODPRO que é vinculado à BR8,'
aAdd( aHlpPor, STR0089 ) //'logo informamos aqui esta ligaçao.'
aAdd( aHlpPor, STR0090 ) //'Utilizado este campo para encontrar a'
aAdd( aHlpPor, STR0091 ) //'terminologia TISS correspondente ao'
aAdd( aHlpPor, STR0092 ) //'valor do Protheus antes da impressão.'
aAdd( aHlpPor, STR0093 ) //'Caso o campo a ser impresso não pertença'
aAdd( aHlpPor, STR0094 ) //'a nenhuma terminologia não é necessário'
aAdd( aHlpPor, STR0095 ) //'o preenchimento deste campo.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_ALIAS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0049 + "B7B_ALIAS" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0096 ) //'Descrição do Alias'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_ALIDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_ALIDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o campo que será impresso no' )
aAdd( aHlpPor, 'relatório.' )
aAdd( aHlpPor, 'Apenas campos das tabelas previamente' )
aAdd( aHlpPor, 'posicionadas (B7A - Cfg Impressao Guias' )
aAdd( aHlpPor, 'TISS) poderão ser impressos.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_CAMPO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_CAMPO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Condição para imprimir ou totalizar o' )
aAdd( aHlpPor, 'campo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_CONDIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_CONDIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a tabela de terminologias TISS' )
aAdd( aHlpPor, 'correspondente ao campo a ser impresso.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_TABTIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_TABTIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da tabela de terminologias' )
aAdd( aHlpPor, 'TISS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_DESTIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_DESTIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o campo que será impresso no' )
aAdd( aHlpPor, 'relatório.' )
aAdd( aHlpPor, 'Apenas campos das tabelas previamente' )
aAdd( aHlpPor, 'posicionadas (B7A - Cfg Impressao Guias' )
aAdd( aHlpPor, 'TISS) poderão ser impressos.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PB7B_CAMPO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "B7B_CAMPO" + CRLF

//
// Helps Tabela BTD
//
aHlpPor := {}
aAdd( aHlpPor, 'Descriçao do Campo adicional' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTD_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTD_DESCRI" + CRLF


//
// Helps Tabela BA0
//
aHlpPor := {}
aAdd( aHlpPor, 'Versão da TISS corrente utilizada pela' )
aAdd( aHlpPor, 'operadora.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBA0_TISVER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BA0_TISVER" + CRLF


//
// Helps Tabela BTP
//
aHlpPor := {}
aAdd( aHlpPor, 'Tabela 87 - Relação das terminologias' )
aAdd( aHlpPor, 'unificadas da saúde suplementar' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTP_CODTAB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTP_CODTAB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Tabela 87 - Relação das' )
aAdd( aHlpPor, 'terminologias unificadas da saúde' )
aAdd( aHlpPor, 'suplementar' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTP_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTP_DESCRI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Inicio da vigência da tabela.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTP_VIGDE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTP_VIGDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data final da vigência da tabela' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTP_VIGATE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTP_VIGATE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data final da implantaçao da tabela' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTP_DATFIM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTP_DATFIM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo para informar se o vinculo feito' )
aAdd( aHlpPor, 'com o TIISS é feito por um COMBO ou por' )
aAdd( aHlpPor, 'uma TABELA' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTP_TIPVIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTP_TIPVIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Alias da tabela que contem os dados' )
aAdd( aHlpPor, 'desta terminologia TISS dentro do' )
aAdd( aHlpPor, 'PROTHEUS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTP_ALIAS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTP_ALIAS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descriçao da tabela Protheus' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTP_ALIDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTP_ALIDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo do Protheus que será vinculado ao' )
aAdd( aHlpPor, 'TISS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTP_CHVTAB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTP_CHVTAB" + CRLF

//
// Helps Tabela BTQ
//
aHlpPor := {}
aAdd( aHlpPor, 'Código da tabela' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTQ_CODTAB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTQ_CODTAB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do termo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTQ_CDTERM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTQ_CDTERM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descriçao do Termo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTQ_DESTER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTQ_DESTER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Vigencia do Termo De' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTQ_VIGDE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTQ_VIGDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Vigencia do termo até' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTQ_VIGATE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTQ_VIGATE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data Final da Implantaçao' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTQ_DATFIM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTQ_DATFIM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Forma de envio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTQ_FENVIO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTQ_FENVIO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo terminologia da tabela 64.' )
aAdd( aHlpPor, 'Referencia a tabela de terminologia da' )
aAdd( aHlpPor, 'TISS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTQ_TABTUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTQ_TABTUS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Grupo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTQ_CODGRU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTQ_CODGRU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descricao Grupo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTQ_DESGRU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTQ_DESGRU" + CRLF

//
// Helps Tabela BCL
//
aHlpPor := {}
aAdd( aHlpPor, 'Informa a versão corrente da TISS' )
aAdd( aHlpPor, 'utilizada pela operadora na configuraçao' )
aAdd( aHlpPor, 'da impressão da guia.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBCL_TISVER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BCL_TISVER" + CRLF

//
// Helps Tabela BE4
//
aHlpPor := {}
aAdd( aHlpPor, 'Indica se está previsto o uso de OPME' )
aAdd( aHlpPor, 'durante o período de internação' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBE4_PREOPE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BE4_PREOPE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se está previsto o uso de' )
aAdd( aHlpPor, 'Quimioterapia durante o período de' )
aAdd( aHlpPor, 'internação' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBE4_PREQUI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BE4_PREQUI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de inicio do faturamento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBE4_DTINIF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BE4_DTINIF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora inicio do faturamento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBE4_HRINIF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BE4_HRINIF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data do final do faturamento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBE4_DTFIMF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BE4_DTFIMF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora do fim do faturamento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBE4_HRFIMF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BE4_HRFIMF" + CRLF


//
// Helps Tabela BTU
//
aHlpPor := {}
aAdd( aHlpPor, 'Código da tabela de terminologia TISS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTU_CODTAB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTU_CODTAB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'AliasTabela Protheus' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTP_ALIAS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTP_ALIAS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descriçao da tabela Protheus' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTP_ALIDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTP_ALIDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo do Protheus que será vinculado ao' )
aAdd( aHlpPor, 'TISS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTP_CHVTAB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTP_CHVTAB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descriçao do campo Protheus' )
aHlpEng := {}
aHlpSpa := {}

aHlpPor := {}
aAdd( aHlpPor, 'Valor de referencia no protheus que será' )
aAdd( aHlpPor, 'vinculado a um valor TISS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTU_VLRSIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTU_VLRSIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do termo de referencia no TISS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBTU_CDTERM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BTU_CDTERM" + CRLF

//
// Helps Tabela BCL
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe a quantidade de campos que' )
aAdd( aHlpPor, 'existem no layout de impressão da TISS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBCL_QTDCMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BCL_QTDCMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Funçao customizada que gerará o array de' )
aAdd( aHlpPor, 'informaçoes para imprimir a guia.' )
aAdd( aHlpPor, 'Se preenchido substituiara a execuçao da' )
aAdd( aHlpPor, 'funçao padrão do sistema que gera os' )
aAdd( aHlpPor, 'dados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PBCL_FUNCAO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "BCL_FUNCAO" + CRLF

cTexto += CRLF + "Final da Atualizacao" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return(cTexto)
