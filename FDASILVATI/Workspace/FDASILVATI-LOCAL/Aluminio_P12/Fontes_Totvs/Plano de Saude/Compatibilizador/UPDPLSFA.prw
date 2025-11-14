#INCLUDE "PROTHEUS.CH"
#include "UPDPLSBC.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSFA()³ Autor ³ Roger Cangianeli      ³ Data ³ 23.03.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualização X3_RELACAO das tabelas BGQ, BBB e BAU.          ³±±
±±³            Atualização X7_REGRA para o campo BAU_CALIMP .              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLANO DE SAÚDE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLSFA()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F.
Private nModulo 	:= 33 // modulo SIGAPLS
Private cMessage
Private aArqUpd	  := {}
Private aREOPEN	  := {}
Private oMainWnd
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cCompat   := "UPDPLSFA"
Private cChamado  := "TTVEP0"
Private cRef      := "Atualização de campos das tabelas BGQ, BBB e BAU. "

SET DELE ON
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")
aadd(aSays, "e demais ajustes referentes ao chamado abaixo:")
aadd(aSays,"Chamado: " + cChamado)
aadd(aSays,"Atualização de campos das tabelas BGQ, BBB e BAU.")

//aadd(aSays, "Atenção: efetuar backup dos dicionários e do banco de dados previamente ")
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
±±³Fun‡…o    ³ProcATU   ³  Autor ³ Maicon Santos      ³ Data ³ 03/10/2014 ³±±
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

	DbSelectArea("SM0")
	DbGotop()
	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		SM0->(dbGoto(aRecnoSM0[nI,9]))
		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		Endif
		lSel:=.T.

		RpcSetType(2)
		RpcSetEnv( SM0->M0_CODIGO, FWGETCODFILIAL )
		cCodigo := SM0->M0_CODIGO
		nModulo := 33 // modulo SIGAHSP
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa: " + aRecnoSM0[nI][2]+CHR(13)+CHR(10)  //"Empresa: "

		DBSELECTAREA("BEA")
		ProcRegua(8)

		Begin Transaction

			IncProc("Atualizando dicionário de campos...")   //"Atualizando dicionário de campos..."
			// Atualiza SX3
			cTexto += FSAtuSX3()//PlsAtuSX3()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX6         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc('Dicionário de parametros - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...')
			ProcessMessage()
			cTexto += FSAtuSX6()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX7         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( "Dicionário de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			cTexto += FSAtuSX7( )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SIX         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc( "Dicionário de Indices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			cTexto += FSAtuSIX( )

			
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
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³ Maicon Santos      ³ Data ³ 10/03/2014 ³±±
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
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Maicon Santos      ³ Data ³ 03/10/2014 ³ ±±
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
±±º Programa ³ FSAtuSX3 º Autor ³ Maicon Santos      ³ Data ³ 03/10/2014 ³º±±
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
Local nTamSeek  := Len( SX3-> X3_CAMPO )
Local cTexto  := "Inicio da Atualizacao" + " SX3" + CRLF + CRLF

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

//
// Tabela B15
//
aAdd( aSX3, { ;
			'B15',; 		// X3_ARQUIVO 
			'14',;			// X3_ORDEM
			'B15_BASEHP',;	// X3_CAMPO
			'N',;			// X3_TIPO
			16,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Base INSS HP',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Base INSS Hon Patronal   ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@E 9,999,999,999,999.99',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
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
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME


aAdd( aSX3, { ;
			'B15',; 		// X3_ARQUIVO 
			'15',;			// X3_ORDEM
			'B15_INSSJF',;	// X3_CAMPO
			'N',;			// X3_TIPO
			16,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'INSS Filantr',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Valor INSS Filatropico   ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@E 9,999,999,999,999.99',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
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
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME


aAdd( aSX3, { ;
			'B15',; 		// X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'B15_INSSHP',;	// X3_CAMPO
			'N',;			// X3_TIPO
			16,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'INSS Hon Pat',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Valor INSS Hon Patronal',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@E 9,999,999,999,999.99',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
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
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME


//
// Tabela BBB
//
aAdd( aSX3, { ;
			'BBB',; 		// X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'BBB_TIPOCT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tp Contrato?',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Tipo de Contrato         ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=PF;2=PJ;3=PJ(Ent.Fil./Benef.);4=Hon.Patronais(Coop.)',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME


//
// Tabela BGQ
//
aAdd( aSX3, { ;
			'BGQ',; 		// X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'BGQ_TIPOCT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tp Contrato?',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Tipo de Contrato         ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=PF;2=PJ;3=PJ(Ent.Fil./Benef.);4=Hon.Patronais(Coop.)',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME


//
// Tabela BLS
//
aAdd( aSX3, { ;
			'BLS',; 		// X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'BLS_TIPOCT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tp Contrato?',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Tipo de Contrato         ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;		 // X3_PICTURE
			"Pertence('12349')",;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=PF;2=PJ;3=PJ(Ent.Fil./Benef.);4=Hon.Patronais(Coop.);9=Indiferente',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'BGQ',; 		// X3_ARQUIVO 
			'ZZ',;			// X3_ORDEM
			'BGQ_FTTPCO',;	// X3_CAMPO
			'N',;			// X3_TIPO
			6,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Ft.INSS Tp.C',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Fator INSS Tipo Contrato',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@E 999.99',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'IIf(INCLUI .and. FunName()=="PLSA756",RetImpTpCo(),BGQ->BGQ_FTTPCO)',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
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
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME


// BAU
aAdd( aSX3, { ;
			'BAU',; 		// X3_ARQUIVO 
			'45',;			// X3_ORDEM
			'BAU_CALIMP',;	// X3_CAMPO
			'C',;			// X3_TIPO
			1,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Calc.Imposto',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Calculo do Imposto       ',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;		 // X3_PICTURE
			'Pertence("1234")',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'',;			// X3_BROWSE
			'',;			// X3_VISUAL
			'',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Pedido de Compra;2=Financeiro;3=Folha Pagto/Fin;4=Folha de Pagto/GPE',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'5',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'BAU',; 		// X3_ARQUIVO 
			'H4',;			// X3_ORDEM
			'BAU_MATFU2',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Mat.Fun.2',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Matr.Funcionario(Rend.PJ)',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'BZRPLS',;			// X3_F3
			1,;				// X3_NIVEL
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
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'7',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'BAU',; 		// X3_ARQUIVO 
			'HE',;			// X3_ORDEM
			'BAU_MATFU3',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Mat.Fun.3',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Matr.Funcionario(Rend.JF)',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'BZRPLS',;			// X3_F3
			1,;				// X3_NIVEL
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
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'7',;			// X3_FOLDER
			'S'} )			// X3_PYME


aAdd( aSX3, { ;
			'BAU',; 		// X3_ARQUIVO 
			'HF',;			// X3_ORDEM
			'BAU_FILFU3',;	// X3_CAMPO
			'C',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Fil.Fun.3',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Fil.Funcionario(Rend.JF)',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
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
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'033',;			// X3_GRPSXG
			'7',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'BAU',; 		// X3_ARQUIVO 
			'HG',;			// X3_ORDEM
			'BAU_MATFU4',;	// X3_CAMPO
			'C',;			// X3_TIPO
			6,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Mat.Fun.4',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Matr.Funcionario(Rend.HN)',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'BZRPLS',;			// X3_F3
			1,;				// X3_NIVEL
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
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'7',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'BAU',; 		// X3_ARQUIVO 
			'HH',;			// X3_ORDEM
			'BAU_FILFU4',;	// X3_CAMPO
			'C',;			// X3_TIPO
			8,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Fil.Fun.4',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Fil.Funcionario(Rend.HN)',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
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
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'033',;			// X3_GRPSXG
			'7',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'SC7',; 		// X3_ARQUIVO 
			'zz',;			// X3_ORDEM
			'C7_LOTPLS',;	// X3_CAMPO
			'C',;			// X3_TIPO
			22,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Ori.Lote PLS',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Fil.Orig.Lote PLS',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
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
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'SRC',; 		// X3_ARQUIVO 
			'39',;			// X3_ORDEM
			'RC_LOTPLS',;	// X3_CAMPO
			'C',;			// X3_TIPO
			22,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Ori.Lote PLS',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Fil.Orig.Lote PLS',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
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
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'7',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'SRD',; 		// X3_ARQUIVO 
			'43',;			// X3_ORDEM
			'RD_LOTPLS',;	// X3_CAMPO
			'C',;			// X3_TIPO
			22,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Ori.Lote PLS',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Fil.Orig.Lote PLS',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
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
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'7',;			// X3_FOLDER
			'S'} )			// X3_PYME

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
		// Verifica se o campo faz parte de um grupo e ajusta o tamanho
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

// Atualização dos Helps de Campos
/*
aHP := {"Informe se por padrão o"}
aHP := {"procedimento é passível"}
aHP := {"de Restituição de IR no"}
aHP := {"caso de Reembolsos."}
aHE := aHP
aHS := aHP
PutHelp("BR8_RESTIR",aHP,aHE,aHS,.T.)
PutHelp("B45_RESTIR",aHP,aHE,aHS,.T.)
*/
cTexto += CRLF + STR0036 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return (cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX7 º Autor ³ TOTVS Protheus     º Data ³  14/10/2014 º±±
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
// Campo BAU_CALIMP
//
Add( aSX7, { ;
	'BAU_CALIMP'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"IIF(M->BAU_CALIMP == '2' .Or. M->BAU_TIPPE=='J', '1', '0')"			, ; //X7_REGRA
	'BAU_BASINS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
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
If !SX6->(MsSeek(xFilial("SX6")+"MV_PLINSPJ",.T.))

	aAdd(aSX6,{xFilial("SX6"),;												// Filial
			"MV_PLINSPJ",;				   									// Var
			"N",;															// Tipo
			"Percentual de Inss para atendimento a pessoa jurídica.",; 		// Desc Portugues
			"",;															// Desc Espanhol
			"",;						   									// Desc Ingles
			"Informar o fator de cálculo. Ex: 20%, preencher 0.20",;		// Desc1 Portugues
			"",;						   									// Desc1 Espanhol
			"",;						   									// Desc1 Ingles
			"",;						   									// Desc2 Portugues
			"",;						   									// Desc2 Espanhol
			"",;						   									// Desc2 Ingles
			"0.20",;															// Conteudo Portugues
			"",;						   									// Conteudo Espanhol
			"",;						   									// Conteudo Ingles
			"S" })						   									// Proprietario
EndIf

If !SX6->(MsSeek(xFilial("SX6")+"MV_PLINSPF",.T.))

	aAdd(aSX6,{xFilial("SX6"),;												// Filial
			"MV_PLINSPF",;				   									// Var
			"N",;															// Tipo
			"Percentual de Inss para atendimento a pessoa física.",; 		// Desc Portugues
			"",;															// Desc Espanhol
			"",;						   									// Desc Ingles
			"Informar o fator de cálculo. Ex: 20%, preencher 0.20",;		// Desc1 Portugues
			"",;						   									// Desc1 Espanhol
			"",;						   									// Desc1 Ingles
			"",;						   									// Desc2 Portugues
			"",;						   									// Desc2 Espanhol
			"",;						   									// Desc2 Ingles
			"0.20",;															// Conteudo Portugues
			"",;						   									// Conteudo Espanhol
			"",;						   									// Conteudo Ingles
			"S" })						   									// Proprietario
EndIf

If !SX6->(MsSeek(xFilial("SX6")+"MV_PLINSFT",.T.))

	aAdd(aSX6,{xFilial("SX6"),;												// Filial
			"MV_PLINSFT",;				   									// Var
			"N",;															// Tipo
			"Percentual de Inss para atendimento a filantrópicos.",; 		// Desc Portugues
			"",;															// Desc Espanhol
			"",;						   									// Desc Ingles
			"Informar o fator de cálculo. Ex: 20%, preencher 0.20",;		// Desc1 Portugues
			"",;						   									// Desc1 Espanhol
			"",;						   									// Desc1 Ingles
			"",;						   									// Desc2 Portugues
			"",;						   									// Desc2 Espanhol
			"",;						   									// Desc2 Ingles
			"0.20",;															// Conteudo Portugues
			"",;						   									// Conteudo Espanhol
			"",;						   									// Conteudo Ingles
			"S" })						   									// Proprietario
EndIf

If !SX6->(MsSeek(xFilial("SX6")+"MV_PLINSHP",.T.))

	aAdd(aSX6,{xFilial("SX6"),;												// Filial
			"MV_PLINSHP",;				   									// Var
			"N",;															// Tipo
			"Percentual de Inss para honorários patronais.",; 				// Desc Portugues
			"",;															// Desc Espanhol
			"",;						   									// Desc Ingles
			"Informar o fator de cálculo. Ex: 11%, preencher 0.11",;		// Desc1 Portugues
			"",;						   									// Desc1 Espanhol
			"",;						   									// Desc1 Ingles
			"",;						   									// Desc2 Portugues
			"",;						   									// Desc2 Espanhol
			"",;						   									// Desc2 Ingles
			"0.11",;															// Conteudo Portugues
			"",;						   									// Conteudo Espanhol
			"",;						   									// Conteudo Ingles
			"S" })						   									// Proprietario
EndIf


If !SX6->(MsSeek(xFilial("SX6")+"MV_PLSNTHP",.T.))

	aAdd(aSX6,{xFilial("SX6"),;												// Filial
			"MV_PLSNTHP",;				   									// Var
			"C",;															// Tipo
			"Natureza para honorários patronais.",; 						// Desc Portugues
			"",;															// Desc Espanhol
			"",;						   									// Desc Ingles
			"Informar o código da natureza.",;								// Desc1 Portugues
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


If !SX6->(MsSeek(xFilial("SX6")+"MV_PLSNTPF",.T.))

	aAdd(aSX6,{xFilial("SX6"),;												// Filial
			"MV_PLSNTPF",;				   									// Var
			"C",;															// Tipo
			"Natureza para atendimento pessoa física.",;					// Desc Portugues
			"",;															// Desc Espanhol
			"",;						   									// Desc Ingles
			"Informar o código da natureza.",;								// Desc1 Portugues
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

If !SX6->(MsSeek(xFilial("SX6")+"MV_PLSNTPJ",.T.))

	aAdd(aSX6,{xFilial("SX6"),;												// Filial
			"MV_PLSNTPJ",;				   									// Var
			"C",;															// Tipo
			"Natureza para atendimento pessoa jurídica.",;					// Desc Portugues
			"",;															// Desc Espanhol
			"",;						   									// Desc Ingles
			"Informar o código da natureza.",;								// Desc1 Portugues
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

If !SX6->(MsSeek(xFilial("SX6")+"MV_PLSNTFT",.T.))

	aAdd(aSX6,{xFilial("SX6"),;												// Filial
			"MV_PLSNTFT",;				   									// Var
			"C",;															// Tipo
			"Natureza para atendimento jur.filantrópico.",;					// Desc Portugues
			"",;															// Desc Espanhol
			"",;						   									// Desc Ingles
			"Informar o código da natureza.",;								// Desc1 Portugues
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FSAtuSIX ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 15/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos indices...         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSIX()

Local aSIX           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local cTexto         := ''
Local cAlias         := ''
Local cOrdem         := ''
LOCAL lSix 			 := .F.
Local lExiste		 :=.F.

aEstrut:= { "INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

DbSelectarea("SIX")
SIX->(DbSetOrder(1))     
SIX->(DbSeek("SRD"))
While !SIX->(Eof()) .and. SIX->(INDICE)="SRD"
	cOrdem:=SIX->(ORDEM)    
	If SIX->(NICKNAME)="LOTEPLS"
	   lExiste:=.T.
	   Exit
	Endif
	SIX->(DbsKip())
Enddo     

If !lExiste
	cOrdem:=Soma1(cOrdem)
	aAdd(aSIX,{	"SRD",;										// INDICE
				cOrdem,;									// ORDEM
				"RD_FILIAL+RD_LOTPLS+RD_CODRDA+RD_MAT",;	// CHAVE
				"Lote Pls+Cod.RDA.Pag.+Matrícula",;			// Descricao 
				"",;										// Descricao Espanhol
				"",;										// Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"LOTEPLS",;									// NICK NAME
				"S"})										// SHOW PESQ
Endif

lExiste:=.F.
SIX->(DbSeek("SRC"))
While !SIX->(Eof()) .and. SIX->(INDICE)="SRC"
	cOrdem:=SIX->(ORDEM)    
	If SIX->(NICKNAME)="LOTEPLS"
	   lExiste:=.T.
	   Exit
	Endif
	SIX->(DbsKip())
Enddo     

If !lExiste
	cOrdem:=Soma1(cOrdem)
	aAdd(aSIX,{	"SRC",;										// INDICE
				cOrdem,;									// ORDEM
				"RC_FILIAL+RC_LOTPLS+RC_CODRDA+RC_MAT",;	// CHAVE
				"Lote Pls+Cod.RDA.Pag.+ Matrícula",;		// Descricao 
				"",;										// Descricao Espanhol
				"",;										// Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"LOTEPLS",;									// NICK NAME
				"S"})										// SHOW PESQ
Endif
	
ProcRegua(Len(aSIX))
	                       
SIX->(DbSetOrder(1))
For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i][1])

		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
		Else
			RecLock("SIX",.F.)
		Endif

		lSIX	:= .T.
		If !(aSIX[i,1]$cAlias)
			cAlias += aSIX[i,1]+"/"
			aAdd(aArqUpd,aSIX[i,1])
		EndIf
		For j:=1 To Len(aSIX[i])
			If FieldPos(aEstrut[j])>0 .And. aSIX[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionario de Dados...("+aSIX[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSIX
	cTexto := 'Indices criados/alterados para as seguintes tabelas '+cAlias+CHR(13)+CHR(10)
EndIf
Return cTexto  

