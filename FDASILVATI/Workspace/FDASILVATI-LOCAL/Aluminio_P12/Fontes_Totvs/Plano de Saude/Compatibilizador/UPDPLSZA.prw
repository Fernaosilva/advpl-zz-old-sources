#INCLUDE "PROTHEUS.CH"
#include "UPDPLSBC.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSZA()³ Autor ³ Roger Cangianeli      ³ Data ³ 07/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualização de tabelas do PLS para o EFD Contribuições      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLANO DE SAÚDE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLSZA()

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
Private cCompat   := "UPDPLSZA"
Private cChamado  := "TSEZRT"
Private cRef      := "Atualização de campos para geração do EFD Contribuições. "

SET DELE ON
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")
aadd(aSays, "e demais ajustes referentes ao chamado abaixo:")
aadd(aSays,"Chamado: " + cChamado)
aadd(aSays,cRef)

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

			IncProc( "Dicionário de Indices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			cTexto += FSAtuSIX( )

			// Atualiza SX1
			IncProc( "Dicionário de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			cTexto += FSAtuSX1()

			IncProc("Atualizando dicionário de tabelas...")   //"Atualizando dicionário de campos..."
			// Atualiza SX2
			cTexto += FSAtuSX2()

			IncProc("Atualizando dicionário de campos...")   //"Atualizando dicionário de campos..."
			// Atualiza SX3
			cTexto += FSAtuSX3()

			IncProc('Dicionário de parametros - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...')
			ProcessMessage()
			cTexto += FSAtuSX6()

			IncProc( "Dicionário de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			cTexto += FSAtuSX7( )

			IncProc( "Dicionário de Consultas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			cTexto += FSAtuSXB( )

			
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
// Tabela B0I - Configuração Bloco I 
//
aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'01',;			// X3_ORDEM
			'B0I_FILIAL',;	// X3_CAMPO
			'C',;			// X3_TIPO
			Len(xFilial('CT1')),;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Filial',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Filial do Sistema',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;		 // X3_PICTURE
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
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'033',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME


aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'02',;			// X3_ORDEM
			'B0I_ID',;	// X3_CAMPO
			'C',;			// X3_TIPO
			05,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'ID',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'ID',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'IIF(INCLUI,GETSXENUM("B0I","B0I_ID",,1),B0I->B0I_ID)',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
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
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'03',;			// X3_ORDEM
			'B0I_TPREG',;	// X3_CAMPO
			'C',;			// X3_TIPO
			01,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tipo Reg',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Tipo de Registro',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;		 // X3_PICTURE
			'Pertence("123")',;  	     	 // X3_VALID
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
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=I100;2=I200;3=I300',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'04',;			// X3_ORDEM
			'B0I_IDPAI',;	// X3_CAMPO
			'C',;			// X3_TIPO
			05,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'ID Reg Pai',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'ID Registro Pai',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'B0I',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIF(M->B0I_TPREG=="1",.F.,.T.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'05',;			// X3_ORDEM
			'B0I_VALOR',;	// X3_CAMPO
			'N',;			// X3_TIPO
			16,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Valor Reg',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Valor do Registro',;// X3_DESCRIC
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
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIF(M->B0I_TPREG=="3",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'06',;			// X3_ORDEM
			'B0I_CST',;	// X3_CAMPO
			'C',;			// X3_TIPO
			02,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'CST',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Código do CST Pis/Cof',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;		 // X3_PICTURE
			'Vazio() .Or. ExistCpo("SX5","SX"+M->B0I_CST)',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'SX',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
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
			'IIF(M->B0I_TPREG=="1",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'07',;			// X3_ORDEM
			'B0I_VDEGER',;	// X3_CAMPO
			'N',;			// X3_TIPO
			16,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Vl Ded Ger',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Valor Dedução Geral',;// X3_DESCRIC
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
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIF(M->B0I_TPREG=="3",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'08',;			// X3_ORDEM
			'B0I_VDEESP',;	// X3_CAMPO
			'N',;			// X3_TIPO
			16,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Vl Ded Esp',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Valor Dedução Especif',;// X3_DESCRIC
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
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIF(M->B0I_TPREG=="3",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'09',;			// X3_ORDEM
			'B0I_BCPIS',;	// X3_CAMPO
			'N',;			// X3_TIPO
			16,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Vl Base PIS',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Valor Base PIS',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@E 9,999,999,999,999.99',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'IIF(!INCLUI,(B0I->B0I_VALOR-(B0I->B0I_VDEGER+B0I->B0I_VDEESP)),0)',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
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
			'IIF(M->B0I_TPREG=="1",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'10',;			// X3_ORDEM
			'B0I_ALQPIS',;	// X3_CAMPO
			'N',;			// X3_TIPO
			5,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Aliquota PIS',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Aliquota do PIS',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@E 99.99',;		 // X3_PICTURE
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
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIF(M->B0I_TPREG=="1",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'11',;			// X3_ORDEM
			'B0I_VLRPIS',;	// X3_CAMPO
			'N',;			// X3_TIPO
			16,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Valor PIS',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Valor do PIS',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@E 9,999,999,999,999.99',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'IIF(!INCLUI .and. B0I->B0I_BCPIS>0,(B0I->B0I_BCPIS *(B0I->B0I_ALQPIS/100)),0)',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIF(M->B0I_TPREG=="1",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'12',;			// X3_ORDEM
			'B0I_BCCOF',;	// X3_CAMPO
			'N',;			// X3_TIPO
			16,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Vl Base COFINS',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Valor Base COFINS',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@E 9,999,999,999,999.99',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'IIF(!INCLUI,(B0I->B0I_VALOR-(B0I->B0I_VDEGER+B0I->B0I_VDEESP)),0)',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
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
			'IIF(M->B0I_TPREG=="1",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'13',;			// X3_ORDEM
			'B0I_ALQCOF',;	// X3_CAMPO
			'N',;			// X3_TIPO
			5,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Aliq COFINS',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Aliquota do COFINS',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@E 99.99',;		 // X3_PICTURE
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
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIF(M->B0I_TPREG=="1",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'14',;			// X3_ORDEM
			'B0I_VLRCOF',;	// X3_CAMPO
			'N',;			// X3_TIPO
			16,;				// X3_TAMANHO
			2,;				// X3_DECIMAL
			'Vlr COFINS',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Valor do COFINS',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@E 9,999,999,999,999.99',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'IIF(!INCLUI .and. B0I->B0I_BCCOF>0,(B0I->B0I_BCCOF *(B0I->B0I_ALQCOF/100)),0)',;			// X3_RELACAO
			'',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'V',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIF(M->B0I_TPREG=="1",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'15',;			// X3_ORDEM
			'B0I_NATREC',;	// X3_CAMPO
			'C',;			// X3_TIPO
			04,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tab.Nat.Rec',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Tab. Nat. Receita',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;		 // X3_PICTURE
			'Vazio() .OR. ExistCpo("CCZ")',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'CCZ',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
			'',;			// X3_PROPRI
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIF(M->B0I_TPREG=="1",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'16',;			// X3_ORDEM
			'B0I_CNATRE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			03,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod.Nat.Rec',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Código Natureza Receita',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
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
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIF(M->B0I_TPREG=="1",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'17',;			// X3_ORDEM
			'B0I_GRPNAT',;	// X3_CAMPO
			'C',;			// X3_TIPO
			02,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Grp.Nat.Rec',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Grupo Natureza Receita',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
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
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIF(M->B0I_TPREG=="1",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'18',;			// X3_ORDEM
			'B0I_DTFIMN',;	// X3_CAMPO
			'D',;			// X3_TIPO
			08,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Dt.Fim.N.R',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Data Fim Nat.Receita',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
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
			'N',;			// X3_BROWSE
			'V',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIF(M->B0I_TPREG=="1",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'19',;			// X3_ORDEM
			'B0I_IDCMP',;	// X3_CAMPO
			'C',;			// X3_TIPO
			01,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'ID Campo',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'ID Campo Valor I100',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;		 // X3_PICTURE
			'Pertence("123")',;  	     	 // X3_VALID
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
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Valor Fat/Rec;2=Ded.Excl.Geral;3=Ded.Excl.Espec',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIF(M->B0I_TPREG=="2",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'20',;			// X3_ORDEM
			'B0I_DEBCRE',;	// X3_CAMPO
			'C',;			// X3_TIPO
			01,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Tipo',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Tipo de Lançamento',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;		 // X3_PICTURE
			'Pertence("12")',;  	     	 // X3_VALID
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
			'S',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
			'',;			// X3_OBRIGAT
			'',;			// X3_VLDUSER
			'1=Débito;2=Crédito',;			// X3_CBOX
			'',;			// X3_CBOXSPA
			'',;			// X3_CBOXENG
			'',;			// X3_PICTVAR
			'IIF(M->B0I_TPREG<>"1",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'21',;			// X3_ORDEM
			'B0I_BLOCOI',;	// X3_CAMPO
			'C',;			// X3_TIPO
			08,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Clas.Bloco I',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Classificação Bloco I',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;		 // X3_PICTURE
			'',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'PLBLOI',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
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
			'IIF(M->B0I_TPREG<>"1",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'22',;			// X3_ORDEM
			'B0I_CONTA',;	// X3_CAMPO
			'C',;			// X3_TIPO
			20,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Cod.Conta',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Código da Conta',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'@!',;		 // X3_PICTURE
			'Vazio().or. ExistCpo("CT1",M->B0I_CONTA,1)',;  	     	 // X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
			'',;			// X3_RELACAO
			'CT1',;			// X3_F3
			1,;				// X3_NIVEL
			'þÀ',;			// X3_RESERV
			'',;			// X3_CHECK
			'S',;			// X3_TRIGGER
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
			'IIF(M->B0I_TPREG<>"1",.T.,.F.)',; 			// X3_WHEN
			'',;			// X3_INIBRW
			'003',;			// X3_GRPSXG
			'',;			// X3_FOLDER
			'S'} )			// X3_PYME

aAdd( aSX3, { ;
			'B0I',; 		// X3_ARQUIVO 
			'23',;			// X3_ORDEM
			'B0I_INFO',;	// X3_CAMPO
			'C',;			// X3_TIPO
			200,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Inf Compl',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Informações Complementares',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;		 // X3_PICTURE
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
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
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
			'B0I',; 		// X3_ARQUIVO 
			'24',;			// X3_ORDEM
			'B0I_SEQ',;	// X3_CAMPO
			'C',;			// X3_TIPO
			20,;				// X3_TAMANHO
			0,;				// X3_DECIMAL
			'Sequencial',;// X3_TITULO
			'',;// X3_TITSPA
			'',;// X3_TITENG
			'Sequencial para Geração',;// X3_DESCRIC
			'',;// X3_DESCSPA
			'',;// X3_DESCENG
			'',;		 // X3_PICTURE
			'ExistChav("B0I",M->B0I_SEQ,4)',;  	     	 // X3_VALID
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
			'N',;			// X3_BROWSE
			'A',;			// X3_VISUAL
			'R',;			// X3_CONTEXT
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
aHP := {"Filial do Sistema"}
aHE := aHS := aHP
PutHelp("B0I_FILIAL",aHP,aHE,aHS,.T.)

aHP := {"Identificador do regis-","tro na tabela."}
aHE := aHS := aHP
PutHelp("B0I_ID",aHP,aHE,aHS,.T.)

aHP := {"Tipo de registro para a","geração do Bloco I."}
aHE := aHS := aHP
PutHelp("B0I_TPREG",aHP,aHE,aHS,.T.)

aHP := {"Identificador do regis-","tro pai na tabela."}
aHE := aHS := aHP
PutHelp("B0I_IDPAI",aHP,aHE,aHS,.T.)

aHP := {"Valor Total dos lança-","mentos conforme o tipo","de registro.","I100:Fat/Receita Bruta","I200:Vlr Det.Cpo I100","I300:Vlr Rec/Ded/Excl."}
aHE := aHS := aHP
PutHelp("B0I_VALOR",aHP,aHE,aHS,.T.)

aHP := {"Indique o código do ","CST referente ao ","PIS / Cofins."}
aHE := aHS := aHP
PutHelp("B0I_CST",aHP,aHE,aHS,.T.)

aHP := {"Valor Total das De-","duções/Exclusões de","Carácter Geral."}
aHE := aHS := aHP
PutHelp("B0I_VDEGER",aHP,aHE,aHS,.T.)

aHP := {"Valor Total das De-","duções/Exclusões de","Carácter Específico"}
aHE := aHS := aHP
PutHelp("B0I_VDEESP",aHP,aHE,aHS,.T.)

aHP := {"Valor da Base de Cál","culo do PIS/PASEP."}
aHE := aHS := aHP
PutHelp("B0I_BCPIS",aHP,aHE,aHS,.T.)

aHP := {"Alíquota do PIS / ","PASEP."}
aHE := aHS := aHP
PutHelp("B0I_ALQPIS",aHP,aHE,aHS,.T.)

aHP := {"Valor do PIS/PASEP."}
aHE := aHS := aHP
PutHelp("B0I_VLRPIS",aHP,aHE,aHS,.T.)

aHP := {"Valor da Base de Cál","culo da COFINS."}
aHE := aHS := aHP
PutHelp("B0I_BCCOF",aHP,aHE,aHS,.T.)

aHP := {"Alíquota do COFINS."}
aHE := aHS := aHP
PutHelp("B0I_ALQCOF",aHP,aHE,aHS,.T.)

aHP := {"Valor do COFINS."}
aHE := aHS := aHP
PutHelp("B0I_VLRCOF",aHP,aHE,aHS,.T.)

aHP := {"Código da Tabela da","Natureza da Receita","ou Despesa."}
aHE := aHS := aHP
PutHelp("B0I_NATREC",aHP,aHE,aHS,.T.)

aHP := {"Código da Natureza ","da Receita/Despesa."}
aHE := aHS := aHP
PutHelp("B0I_CNATRE",aHP,aHE,aHS,.T.)

aHP := {"Código do Grupo da ","Natureza de Despesa"," / Receita."}
aHE := aHS := aHP
PutHelp("B0I_GRPNAT",aHP,aHE,aHS,.T.)

aHP := {"Data Fim da Natureza","de Receita/Despesa. "}
aHE := aHS := aHP
PutHelp("B0I_DTFIMN",aHP,aHE,aHS,.T.)

aHP := {"Identificador do Campo", "referente ao registro","I100 que receberá o ","valor deste registro."}
aHE := aHS := aHP
PutHelp("B0I_IDCMP",aHP,aHE,aHS,.T.)

aHP := {"Código Classificação do "," Registro para o Bloco I "}
aHE := aHS := aHP
PutHelp("B0I_BLOCOI",aHP,aHE,aHS,.T.)

aHP := {"Código da Conta Contá-","bil referente ao lan- ","çamento."}
aHE := aHS := aHP
PutHelp("B0I_CONTA",aHP,aHE,aHS,.T.)

aHP := {"Informações Complemen-","tares referente ao re-","gistro."}
aHE := aHS := aHP
PutHelp("B0I_INFO",aHP,aHE,aHS,.T.)

aHP := {"Informe o código sequen-","cial para ordenar a po-","sição do registro na ","estrutura da tabela."}
aHE := aHS := aHP
PutHelp("B0I_SEQ",aHP,aHE,aHS,.T.)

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
// Campo B0I_TNATREC
//
aAdd( aSX7, { ;
	'B0I_TNATREC'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"CCZ->CCZ_GRUPO"														, ; //X7_REGRA
	'B0I_GRPNAT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'CCZ'																		, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B0I_TNATREC'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	"CCZ->CCZ_DTFIM"														, ; //X7_REGRA
	'B0I_DTFIMN'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'CCZ'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B0I_TNATREC'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	"Iif(EMPTY(ALLTRIM(M->F4_TNATREC)),'',CCZ->CCZ_COD)"					, ; //X7_REGRA
	'B0I_CNATRE'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'CCZ'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B0I_CONTA'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"Iif(EMPTY(ALLTRIM(M->B0I_CONTA)),'',CT1->CT1_DESC01)"					, ; //X7_REGRA
	'B0I_INFO'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'CT1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'XFILIAL("CT1")+M->B0I_CONTA'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B0I_IDPAI'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"B0I->B0I_CST"															, ; //X7_REGRA
	'B0I_CST'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'B0I'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'XFILIAL("B0I")+M->B0I_IDPAI'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B0I_IDPAI'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	"B0I->B0I_ALQPIS"														, ; //X7_REGRA
	'B0I_ALQPIS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'B0I'																	, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B0I_IDPAI'																, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	"B0I->B0I_ALQCOF"														, ; //X7_REGRA
	'B0I_ALQCOF'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'B0I'																	, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B0I_IDPAI'																, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	"B0I->B0I_NATREC"														, ; //X7_REGRA
	'B0I_NATREC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'B0I'																	, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B0I_IDPAI'																, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	"B0I->B0I_CNATRE"														, ; //X7_REGRA
	'B0I_CNATRE'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'B0I'																	, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B0I_IDPAI'																, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	"B0I->B0I_GRPNAT"														, ; //X7_REGRA
	'B0I_GRPNAT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'B0I'																	, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B0I_IDPAI'																, ; //X7_CAMPO
	'007'																	, ; //X7_SEQUENC
	"B0I->B0I_DTFIMN"														, ; //X7_REGRA
	'B0I_DTFIMN'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'B0I'																	, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'B0I_IDPAI'																, ; //X7_CAMPO
	'008'																	, ; //X7_SEQUENC
	"B0I->B0I_IDCMP"														, ; //X7_REGRA
	'B0I_IDCMP'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'B0I'																	, ; //X7_ALIAS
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

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ,.F. ) )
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
If !SX6->(dbSeek(xFilial("SX6")+"MV_PLEFDCO",.F.))

	aAdd(aSX6,{xFilial("SX6"),;												// Filial
			"MV_PLEFDCO",;				   									// Var
			"C",;															// Tipo
			"Indica o método de cálculo do EFD Contribuições ",;	 		// Desc Portugues
			"quando integrado ao Plano de Saúde.",;							// Desc Espanhol
			"1=Cálc.pelos Títulos;2=Cálc.pelo Configurador",;				// Desc Ingles
			"",;															// Desc1 Portugues
			"",;						   									// Desc1 Espanhol
			"",;						   									// Desc1 Ingles
			"",;						   									// Desc2 Portugues
			"",;						   									// Desc2 Espanhol
			"",;						   									// Desc2 Ingles
			"2",;															// Conteudo Portugues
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
Local cOrdem         := Space(Len(SIX->ORDEM))
LOCAL lSix 			 := .F.

aEstrut:= { "INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

DbSelectarea("SIX")
SIX->(DbSetOrder(1))     
If !SIX->(DbSeek("B0I"),.F.)
	cOrdem:=Soma1(cOrdem)
	aAdd(aSIX,{	"B0I",;										// INDICE
				cOrdem,;									// ORDEM
				"B0I_FILIAL+B0I_ID",;						// CHAVE
				"Filial + Identificador",;					// Descricao 
				"",;										// Descricao Espanhol
				"",;										// Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"",;										// NICK NAME
				"S"})										// SHOW PESQ

	cOrdem:=Soma1(cOrdem)
	aAdd(aSIX,{	"B0I",;										// INDICE
				cOrdem,;									// ORDEM
				"B0I_FILIAL+B0I_CST+STR(B0I_ALQPIS)+STR(B0I_ALQCOF)+B0I_IDPAI+B0I_CONTA+B0I_TPREG",;	// CHAVE
				"Filial + CST + Alíq.Pis + Alíq.Cofins + ID Pai + Conta + Tp.Reg",;						// Descricao 
				"",;										// Descricao Espanhol
				"",;										// Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"",;										// NICK NAME
				"S"})										// SHOW PESQ

	cOrdem:=Soma1(cOrdem)
	aAdd(aSIX,{	"B0I",;										// INDICE
				cOrdem,;									// ORDEM
				"B0I_FILIAL+B0I_TPREG+B0I_IDPAI+B0I_ID",;	// CHAVE
				"Filial + Tp.Registro + ID.Pai + ID",;		// Descricao 
				"",;										// Descricao Espanhol
				"",;										// Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"",;										// NICK NAME
				"S"})										// SHOW PESQ

	cOrdem:=Soma1(cOrdem)
	aAdd(aSIX,{	"B0I",;										// INDICE
				cOrdem,;									// ORDEM
				"B0I_FILIAL+B0I_SEQ",;						// CHAVE
				"Filial + Sequencial",;						// Descricao 
				"",;										// Descricao Espanhol
				"",;										// Descricao ingles
				"S",;										// PROPRI
				"",;										// F3
				"",;										// NICK NAME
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



Static Function FSATUSXB()
	Local aEstrut := {}
	Local aSXB    := {}
	Local i       := 0
	Local j       := 0

	aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}	
	aAdd(aSXB,{"PLBLOI","1","01","RE",	"Grupo Clas. Bloco I","Grupo Clas. Bloco I","Clas. Bloco I","CGE"} ) //"Grupo Clas. Bloco I" //"Grupo Clas. Bloco I"
	aAdd(aSXB,{"PLBLOI","2","01","01",	"               ","               ","               ","PLSBlocoI(M->B0I_DEBCRE)" })
	aAdd(aSXB,{"PLBLOI","5","01","  ",	"               ","               ","               ","IIF(M->B0I_DEBCRE=='1',CGE->CGE_COD,CGG->CGG_COD)" })
	
	SXB->(dbSetOrder(1))
   	If ! SXB->(dbSeek("PLBLOI101RE"))
		For i:= 1 To Len(aSXB)
			If ! dbSeek(Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
				RecLock("SXB",.T.)
				For j:=1 To Len(aSXB[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
					EndIf
				Next j
				SXB->(dbCommit())
				SXB->(MsUnLock())
			EndIf
		Next i                                                                                     
	EndIf   

//	aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}	
	aAdd(aSXB,{"B0I","1","01","DB","Bloco I","","","B0I"} ) 
	aAdd(aSXB,{"B0I","2","01","01","Filial + Identificador","","","" })
	aAdd(aSXB,{"B0I","2","02","02","Filial + CST + Alíq.Pis + Alíq.Cofins + Id.Pai + Conta + Tp.Reg","","","" })
	aAdd(aSXB,{"B0I","2","03","03","Filial + Tp.Registro + ID.Pai + ID","","","" })
	aAdd(aSXB,{"B0I","4","01","01","ID","","","B0I->B0I_ID" })
	aAdd(aSXB,{"B0I","4","01","02","Tp.Reg","","","B0I->B0I_TPREG" })
	aAdd(aSXB,{"B0I","4","01","03","Alq.PIS","","","B0I->B0I_ALQPIS" })
	aAdd(aSXB,{"B0I","4","01","04","Alq.COFINS","","","B0I->B0I_ALQCOF" })
	aAdd(aSXB,{"B0I","4","01","05","Inf.Compl.","","","B0I->B0I_INFO" })
	aAdd(aSXB,{"B0I","4","02","01","ID","","","B0I->B0I_ID" })
	aAdd(aSXB,{"B0I","4","02","02","Tp.Reg","","","B0I->B0I_TPREG" })
	aAdd(aSXB,{"B0I","4","02","03","Alq.PIS","","","B0I->B0I_ALQPIS" })
	aAdd(aSXB,{"B0I","4","02","04","Alq.COFINS","","","B0I->B0I_ALQCOF" })
	aAdd(aSXB,{"B0I","4","02","05","Inf.Compl.","","","B0I->B0I_INFO" })
	aAdd(aSXB,{"B0I","4","03","01","ID","","","B0I->B0I_ID" })
	aAdd(aSXB,{"B0I","4","03","02","Tp.Reg","","","B0I->B0I_TPREG" })
	aAdd(aSXB,{"B0I","4","03","03","Alq.PIS","","","B0I->B0I_ALQPIS" })
	aAdd(aSXB,{"B0I","4","03","04","Alq.COFINS","","","B0I->B0I_ALQCOF" })
	aAdd(aSXB,{"B0I","4","03","05","Inf.Compl.","","","B0I->B0I_INFO" })
	aAdd(aSXB,{"B0I","5","01","","","","","B0I->B0I_ID" })
	aAdd(aSXB,{"B0I","6","01","","","","","B0I->B0I_TPREG $'12' " })
	
	SXB->(dbSetOrder(1))
  	If ! SXB->(dbSeek("B0I   101DB"))
		For i:= 1 To Len(aSXB)
			If ! dbSeek(Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
				RecLock("SXB",.T.)
				For j:=1 To Len(aSXB[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
					EndIf
				Next j
				SXB->(dbCommit())
				SXB->(MsUnLock())
			EndIf
		Next i                                                                                     
	EndIf   

	
Return('Final da Atualizacao da consulta Especificas' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF)



Static Function FSAtuSX2(cTexto)
LOCAL cPath	:= ''		
LOCAL aSX2	:= {}
LOCAL aEstrut	:= {}
LOCAL I		:= 0
LOCAL J		:= 0
LOCAL lSX2	:= .F.
LOCAL cAlias	:= ''

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
            "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
            "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea("SX2")

SX2->(dbSetOrder(1))
SX2->(dbGoTop())

cPath := SX2->X2_PATH
cEmpr := Substr(SX2->X2_ARQUIVO,4)

//
// Tabela B0I
//
aAdd( aSX2,{	'B0I',; //X2_CHAVE
				cPath,; //X2_PATH
				'B0I'+cEmpr,; //X2_ARQUIVO
				'Config EFD Contribuições',; //X2_NOME
				NIL,; //X2_NOMESPA
				NIL,; //X2_NOMEENG
				NIL,; //X2_DELET
				'C',; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				NIL,; //X2_PYME
				'B0I_FILIAL+B0I_ID',; //X2_UNICO
				NIL,; //X2_MODOEMP
				NIL,; //X2_MODOUN
				NIL} ) //X2_MODULO

dbSelectArea( "SX2" )
dbSetOrder( 1 )

SX2->(DbSetOrder(1))
For i:= 1 To Len(aSX2)
	
	If !Empty(aSX2[i][1])
		
		If !MsSeek(aSX2[i,1])
			RecLock("SX2",.T.)
		Else
			RecLock("SX2",.F.)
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
		MsUnLock()
	EndIf
Next i

If lSX2
	cTexto := "As seguintes tabelas foram criadas/alteradas no SX2 : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
EndIf

Return (cTexto)



Static Function FSAtuSX1()
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )
Local cTexto	:= ''

cTexto	:= "Ínicio da Atualização " + cAlias + CRLF 

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"  }

//
// Perguntas PLR788P
//

aAdd( aSX1, { ;
	'PLA014'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Dt Ini Movimento'														, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'PLA014'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Dt Fim Movimento'														, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Atualizando dicionário
//
nPosPerg:= aScan( aEstrut, "X1_GRUPO"   )
nPosOrd := aScan( aEstrut, "X1_ORDEM"   )
nPosTam := aScan( aEstrut, "X1_TAMANHO" )
nPosSXG := aScan( aEstrut, "X1_GRPSXG"  )

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )

	//
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
	If !Empty( aSX1[nI][nPosSXG]  )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX1[nI][nPosSXG] ) )
			If aSX1[nI][nPosTam] <> SXG->XG_SIZE
				aSX1[nI][nPosTam] := SXG->XG_SIZE
				cTexto += "O tamanho da pergunta " + aSX1[nI][nPosPerg] + " / " + aSX1[nI][nPosOrd] + " NÃO foi atualizado e foi mantido em [" + ;
				AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
				" por pertencer ao grupo de campos [" + SXG->XG_GRUPO + "]" + CRLF 
			EndIf
		EndIf
	EndIf

	If !SX1->( dbSeek( PadR( aSX1[nI][nPosPerg], nTam1 ) + PadR( aSX1[nI][nPosOrd], nTam2 ) ) )
		cTexto += "Pergunta Criada. Grupo/Ordem " + aSX1[nI][nPosPerg] + "/" + aSX1[nI][nPosOrd] + CRLF
		RecLock( "SX1", .T. )
	Else
		cTexto += "Pergunta Alterada. Grupo/Ordem " + aSX1[nI][nPosPerg] + "/" + aSX1[nI][nPosOrd] + CRLF 
		RecLock( "SX1", .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI

cTexto += CRLF + "Final da Atualização" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF 

Return(cTexto)

