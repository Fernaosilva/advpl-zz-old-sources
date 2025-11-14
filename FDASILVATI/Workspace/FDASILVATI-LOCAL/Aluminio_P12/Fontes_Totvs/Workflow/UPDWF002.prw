#INCLUDE "Protheus.ch" 
#INCLUDE "UPDWF001.CH"
#INCLUDE "UPDBI_01.CH"
#INCLUDE "RWMAKE.CH"

// ######################################################################################
// Projeto: SIGAWF - FILAS DE ENVIO DE EMAIL
// Fonte  : UPDWF002 - Compatibilizador
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.03.12 | T04828-Pedro I Gomes  | FNC 00000002581/2012
// --------------------------------------------------------------------------------------



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} UPDWF002
Compatibilizador das filas de envio de email

@author      PEDRO I GOMES
@version     P10 
@since       05/03/2012
/*/
//-------------------------------------------------------------------------------------
User Function UPDWF002() 
	Local nOpca			:= 0
	Local aSays			:= {}
	Local aButtons 		:= {}
	
	Local aRecnoSM0		:= {}
	
	Local lOpen			:= .F.
	Local lOkEmp		:= .F.
	Local I
	// Verifica se a chave "RegionalLanguage" foi informada no ambiente
	Local cAux			:= GetPvProfString( GetEnvServer(), "REGIONALLANGUAGE", "", GetAdv97() )
	
	Private cMessage
	Private cAliasAlt	:= ""
	Private aArqUpd		:= {}
	Private aREOPEN		:= {}
	Private oMainWnd
	Private cCadastro	:= STR0001 //"Compatibilizador de Atualizações"
	Private cCompat		:= "UPDBI_02"
	Private cRef		:= STR0003 //"Atualização dos dicionários"

	// Força a atualização do cPaisLoc caso a chave tenha sido modificada no INI
	If !Empty(cAux)
		Public cPaisLoc := cAux
	EndIf

	// Determina o cPaisLoc se ainda não foi preenchido
	If Type("cPaisloc") == "U"
		Public cPaisLoc := "BRA"	
	EndIf
	
	__cInternet			:= ""
	
	Set Dele On
	
	//Monta texto para janela de processamento
	aadd(aSays, STR0004) 		//"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
	aadd(aSays, STR0007 + cRef) //"   Referência: "
	aadd(aSays, STR0008)  		//"Atenção:"
	aadd(aSays, STR0009) 		//"   - Esta rotina deve ser utilizada em modo exclusivo "
	aadd(aSays, STR0010)  		//"   - Efetuar backup dos dicionários e do banco de dados previamente "
	
	//Monta botoes para janela de processamento
	aadd(aButtons, { 1, .T., {|| nOpca := 1, FechaBatch() }} )
	aadd(aButtons, { 2, .T., {|| nOpca := 0, FechaBatch() }} )
	
	//Exibe janela de processamento
	FormBatch( cCadastro, aSays, aButtons,, 250 )

	//Processa calculo
	If  nOpca == 1
		If  Aviso( STR0011, STR0012, {STR0013,STR0014} ) == 1  //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
			Processa( {|| UpdEmp( aRecnoSM0, lOpen) }, STR0015, STR0016, .F. ) //"Processando"###"Aguarde, preparando arquivos"
			For I := 1 To Len(aRecnoSM0)
				If aRecnoSM0[I, 1]
					lOkEmp := .T.
					Exit
				Endif
			Next

			if lOkEmp
				Final(STR0017)  //"Processamento concluido com sucesso !"
			Endif
		Endif
	Endif
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} UpdEmp
Verifica as Empresas para Atualizar

@protected
@author      PEDRO I GOMES
@version     P10 
@since       05/03/2012
/*/
//-------------------------------------------------------------------------------------	
static function  UpdEmp(aRecnoSM0, lOpen)
	Local cVar    := Nil
	Local oDlg    := Nil
	Local lMark   := .F.
	Local oOk     := LoadBitmap( GetResources(), "CHECKED" )
	Local oNo     := LoadBitmap( GetResources(), "UNCHECKED" )
	Local oChk    := Nil
	Local bCode   := {|| .T. }

	Private lChk  := .F.
	Private oLbx  := Nil

	bCode := {|| oDlg:End(), Processa( {|lEnd| BIWFProc(@lEnd, aRecnoSM0, lOpen) }, STR0015, STR0016, .F.) } //"Processando"###"Aguarde, processando preparação dos arquivos"
	
	If ( lOpen := MyOpenSm0Ex() )
		dbSelectArea("SM0")

		//Carrega o vetor conforme a condicao
		dbGotop()
		
		While !Eof()
			If Ascan(aRecnoSM0, { |x| x[3] == M0_CODIGO} ) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
				Aadd(aRecnoSM0, { lMark, Recno(), M0_CODIGO, M0_CODFIL, M0_NOME + "/ " + M0_FILIAL } )
			EndIf
			dbSkip()
		EndDo
		
		//Monta a tela para usuario visualizar consulta
		If Len( aRecnoSM0 ) == 0
			Aviso( STR0011, STR0059, {STR0052} ) //"Não existem bancos a consultar"###"Ok"
			Return
		Endif
		
		DEFINE MSDIALOG oDlg TITLE STR0056 FROM 0,0 TO 240, 500 PIXEL //###"Escolha as Empresas que serão Atualizadas"
			@ 10, 10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
					" ", STR0061, STR0039, STR0060, STR0032 ; //"Recno"###"Cod Empresa"###"Cod Filial"###"Empresa /Filial"
					SIZE 230, 095 OF oDlg PIXEL ON dblClick( aRecnoSM0[oLbx:nAt, 1] := !aRecnoSM0[oLbx:nAt, 1], oLbx:Refresh() )
		
			oLbx:SetArray( aRecnoSM0)
			oLbx:bLine := {|| {Iif(aRecnoSM0[oLbx:nAt, 1], oOk, oNo),;
			aRecnoSM0[oLbx:nAt, 2],;
			aRecnoSM0[oLbx:nAt, 3],;
			aRecnoSM0[oLbx:nAt, 4],;
			aRecnoSM0[oLbx:nAt, 5]}}
			
			//Para marcar e desmarcar todos
			@ 110, 10 CHECKBOX oChk VAR lChk PROMPT STR0037 SIZE 60, 007 PIXEL OF oDlg ; //"Marca/Desmarca"
			ON CLICK(aEval(aRecnoSM0, {|x| x[1] := lChk} ), oLbx:Refresh())
			
			DEFINE SBUTTON FROM 107, 213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg CENTER
	Endif
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIWFProc
Funcao de processamento da gravacao dos arquivos

@protected
@author      PEDRO I GOMES
@version     P10 
@since       05/03/2012
/*/
//-------------------------------------------------------------------------------------	
Static Function BIWFProc(lEnd, aRecnoSM0, lOpen)
	Local cTexto    := ""
	Local cTexto1   := ""
	Local cFile     := ""
	Local cMask     := STR0041 +  " (*.TXT) |*.txt|" //"Arquivos Texto (*.TXT) |*.txt|"
	Local nRecno    := 0
	Local nI        := 0
	Local nX        := 0
	Local lSel      := .T.
	Local nQtdSX3   := 1     // quantidade de campos    a serem atualizados
	Local dDatIni   := date()
	Local cTime     := time()
	
	//Inicializa regua de processamento
	ProcRegua(1)
	IncProc(STR0018) //"Verificando integridade dos dicionários...."

	//Inicializa regua de processamento
	nQtd := Len(aRecnoSM0) * 13
	ProcRegua(nQtd)

	//Processa cada empresa
	If lOpen
		lSel := .F.
		For nI := 1 To Len(aRecnoSM0)
			If ! aRecnoSM0[nI, 1]
				loop
			Endif    
			
			lSel := .T.  
			
			//Prepara ambiente
			IncProc(STR0020)  //"Preparando ambiente..."
			SM0->( dbGoto( aRecnoSM0[nI, 2] ) )
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			lMsFinalAuto := .F.
			cTexto += Replicate("=", 120) + CHR(13) + CHR(10) //"="
			cTexto += STR0021 + SM0->M0_CODIGO + " " + SM0->M0_NOME + CHR(13) + CHR(10) //"Empresa : "
			cTexto += " " + CHR(13) + CHR(10)
			
			//Atualiza SX2                                                               |
			IncProc(STR0042) //"Atualizando SX2 - Dicionário de Arquivos..."
			cTexto += Replicate("-", 120) + CHR(13) + CHR(10)
			cTexto += STR0053 + CHR(13) + CHR(10) //"SX2 - Dicionário de Arquivos"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIWFAtuSX2()

			//Atualiza SX3
			IncProc(STR0045)  //"Atualizando SX3 - Dicionário de Campos..."
			cTexto += Replicate("-", 120) + CHR(13) + CHR(10)
			cTexto += STR0046 + CHR(13) + CHR(10) //"SX3 - Dicionário de Campos"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIWFAtuSX3()

			//Atualiza SIX
			IncProc(STR0043) //"Atualizando SIX - Dicionário de Índices..."
			cTexto += Replicate("-", 120) + CHR(13) + CHR(10)
			cTexto += STR0044 + CHR(13) + CHR(10) //"SIX - Dicionário de Índices"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIWFAtuSIX()

			//Compatibiliza banco de dados com estrutura do SX3
			IncProc(STR0022)  //"Compatibilizando base de dados com a estrutura das tabelas..."
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				If  Select( aArqUpd[nx] ) > 0
					dbSelecTArea( aArqUpd[nx] )
					dbCloseArea()
				EndIf
				
				X31UpdTable( aArqUpd[nx] )
				//UpdTable(aArqUpd[nx])
				
				If  __GetX31Error()
					Alert( __GetX31Trace() )
					Aviso( STR0023, STR0024 + aArqUpd[nx] + "." + STR0025, {STR0026}, 2 ) //"Atenção!"###"Ocorreu um erro desconhecido durante a atualização da tabela : "###". Verifique a integridade do dicionário [SX3] e da base de dados."###"Continuar"
					cTexto += "  " + CHR(13) + CHR(10)
					cTexto += STR0027 + CHR(13) + CHR(10) //"   ATENCAO   ATENCAO   ATENCAO   ATENCAO   ATENCAO   ATENCAO   "
					cTexto += "  " + CHR(13) + CHR(10)
					cTexto += STR0028 + aArqUpd[nx] + CHR(13) + CHR(10) //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "
					cTexto += "  " + CHR(13) + CHR(10)
					cTexto += STR0027 + CHR(13) + CHR(10) //"   ATENCAO   ATENCAO   ATENCAO   ATENCAO   ATENCAO   ATENCAO   "
					cTexto += "  " + CHR(13) + CHR(10)
					cTexto += Replicate("-", 120) + CHR(13) + CHR(10)
				EndIf
				dbSelectArea( aArqUpd[nx] )
			Next
	
			//Fecha ambiente
			IncProc(STR0029)  //"Fechando ambiente..."
			RpcClearEnv()
			
			If !( lOpen := MyOpenSm0Ex() )
				Exit
			EndIf
		Next
		
		if lOpen
			if !lSel
				cTexto += STR0057 //"Não foi selecionada nenhuma empresa para Atualização"
			Endif

			//Finaliza log e exibe resultado do processamento
			cTexto1 := STR0030                                   + CHR(13) + CHR(10)  //"Log da atualizacao "
			cTexto1 += Replicate("-", 120)                       + CHR(13) + CHR(10)
			cTexto1 +=  STR0031  + cCompat                       + CHR(13) + CHR(10)  //"Compatibilizador: "
			cTexto1 +=  STR0033  + cRef                          + CHR(13) + CHR(10)  //"Referência......: "
			cTexto1 +=  STR0034  + dtoc(dDatIni) + "  " + cTime  + CHR(13) + CHR(10)  //"Início..........: "
			cTexto1 +=  STR0035  + dtoc(date())  + "  " + time() + CHR(13) + CHR(10)  //"Fim.............: "
			cTexto  :=  cTexto1 + cTexto
			cTexto  += Replicate("-", 120) + CHR(13) + CHR(10)
			cTexto  += STR0036                                   + CHR(13) + CHR(10) //"Fim do processamento"
			
			__cFileLog := MemoWrite(Criatrab( , .f. ) + ".LOG", cTexto) //".LOG"
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 7, 15   //6,15 //"Mono AS"
			DEFINE MSDIALOG oDlg TITLE STR0038 From 0, 0 to 420, 680 PIXEL //"Processamento concluído"
				@ 5, 5 GET oMemo  VAR cTexto MEMO SIZE 330, 185 OF oDlg PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont:=oFont
				DEFINE SBUTTON FROM 195, 270 TYPE 13 ACTION ( cFile := cGetFile( cMask, "" ), If( cFile="", .t., MemoWrite( cFile, cTexto) ) ) ENABLE OF oDlg PIXEL
				DEFINE SBUTTON FROM 195, 300 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL
			ACTIVATE MSDIALOG oDlg CENTER
		Endif
	Endif
Return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIWFAtuSIX
Alteração SIX 

@protected
@author      PEDRO I GOMES
@version     P10 
@since       05/03/2012
/*/
//-------------------------------------------------------------------------------------
Static Function BIWFAtuSIX()
	Local cTexto    := ''
	Local lSix      := .F.
	Local aSix      := {}
	Local aEstrut   := {}
	Local i         := 0
	Local j         := 0
	Local lDelInd   := .F.
	
	//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
	aEstrut:= {"INDICE", "ORDEM", "CHAVE", "DESCRICAO", "DESCSPA", "DESCENG", "PROPRI", "F3", "NICKNAME", "SHOWPESQ"}
	
	dbSelectArea("SIX")
	SIX->(DbSetOrder(1))

	aadd(aSIX,{ "WFQ",;          		//Indice
			"1",;                		//Ordem
			"WFQ_FILIAL+WFQ_NOME",;		//Chave
			"Nome da fila",;			//Descicao Port.
			"Nombe fila",;				//Descicao Spa.
			"Queue Name",;				//Descicao Eng.
			"S",;                   	//Proprietario
			"",;        	           	//F3
			"",;    	               	//NickName
			"S"})	                  	//ShowPesq

	dbSelectArea("SIX")
	SIX->(DbSetOrder(1))

	For i:= 1 To Len(aSIX)
		If !Empty( aSIX[i, 1] )
			If  ! SIX->( MsSeek( aSIX[i, 1] + aSIX[i, 2] ) )
				SIX->(RecLock("SIX", .T.))
				lDelInd := .F.
			Else
				SIX->(RecLock("SIX", .F.))
				lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
			EndIf
			
			If UPPER( AllTrim( CHAVE ) ) != UPPER( Alltrim( aSIX[i, 3] ) )	
				cTexto += STR0055 + " " + UPPER( Alltrim( aSIX[i, 3] ) ) + CHR(13) + CHR(10) //'Foi incluído o indice"'
			
				lSix := .T.

				If  ! aSIX[i, 1] $ cAliasAlt
					cAliasAlt += aSIX[i, 1] + "/"
					aAdd( aArqUpd, aSIX[i, 1] )
				EndIf

				For j:=1 To Len( aSIX[i] )
					If FieldPos( aEstrut[j] ) > 0
						FieldPut( FieldPos( aEstrut[j] ), aSIX[i, j] )
					EndIf
				Next

				SIX->(MsUnLock())

				If lDelInd
					TcInternal(60, RetSqlName( aSix[i, 1] ) + "|" + RetSqlName( aSix[i, 1] ) + aSix[i, 2] ) //Exclui sem precisar baixar o TOP
				Endif
			EndIf
		EndIf
	Next
	
	AtuSIXField() //Verifica se o proprietario do índice deve ser alterado.
Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIWFAtuSX2
Alteração SX2 

@protected
@author      PEDRO I GOMES
@version     P10 
@since       05/03/2012
/*/
//-------------------------------------------------------------------------------------
Static Function BIWFAtuSX2()
	Local aSX2   	:= {}
	Local aEstrut	:= {}
	Local i      	:= 0
	Local j      	:= 0
	Local cTexto 	:= ''
	
	aEstrut := { "X2_CHAVE", "X2_PATH", "X2_ARQUIVO", "X2_NOME", "X2_NOMESPA", "X2_NOMEENG", "X2_ROTINA", "X2_MODO",;
			"X2_DELET", "X2_TTS", "X2_UNICO", "X2_PYME", "X2_MODOUN", "X2_MODOEMP"}
	
	dbSelectArea("SX2")
	SX2->(DbSetOrder(1))
	
	If !SX2->(MsSeek("WFQ"))
		aAdd(aSX2,{	"WFQ",;									// Chave
				'',;										// Path
				"WFQ" + Substr(RetSqlName("SB1"), 4, 3),;	// Arquivo
				"Fila de Email",;							// Nome
				"Cola de Email",;							// Nome Espanhol
				"Email Queue",;								// nome ingles
				"",;										// Rotina
				"C",;										// Modo
				0,;											// Delet
				"",;										// TTS
				"WFQ_FILIAL+WFQ_NOME",;						// Unico
				"S",;										// PYME	
				"C",;										// Modo unidade
				"C"})										// Modo Empresa
	EndIf


	dbSelectArea("SX2")
	SX2->(DbSetOrder(1))
	
	For i := 1 To Len(aSX2)
		If  ! Empty( aSX2[i][1] )
			cTexto += STR0002 + " " + aSX2[i][1] + CHR(13) + CHR(10)  //'Foi incluída a tabela
		
			SX2->(RecLock("SX2", .T.))
			
			If  ! aSX2[i, 1] $ cAliasAlt
				cAliasAlt += aSX2[i, 1] + "/"
				aAdd(aArqUpd, aSX2[i, 1])
			EndIf
			
			For j := 1 To Len(aSX2[i])
				If  FieldPos( aEstrut[j] ) > 0 .And. aSX2[i, j] != NIL
					FieldPut( FieldPos( aEstrut[j] ), aSX2[i, j] )
				EndIf
			Next
			
			SX2->(MsUnLock())
		EndIf
	Next
	
	AtuX2Comp() //Verifica se o compartilhamento da tabela deve ser alterado.
Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIWFAtuSX3
Alteração SX3 

@protected
@author      PEDRO I GOMES
@version     P10 
@since       05/03/2012
/*/
//-------------------------------------------------------------------------------------
Static Function BIWFAtuSX3()
	Local aSX3           := {}
	Local aEstrut        := {}
	Local i              := 0
	Local j              := 0
	Local lAlteraSX3     := .F.
	Local cTexto         := ''

	aEstrut:= { "X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO", "X3_TIPO", "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO", "X3_TITSPA", "X3_TITENG" ,;
			"X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", "X3_PICTURE", "X3_VALID", "X3_USADO", "X3_RELACAO", "X3_F3", "X3_NIVEL",;
			"X3_RESERV", "X3_CHECK", "X3_TRIGGER", "X3_PROPRI", "X3_BROWSE", "X3_VISUAL", "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER",;
			"X3_CBOX", "X3_CBOXSPA", "X3_CBOXENG", "X3_PICTVAR", "X3_WHEN", "X3_INIBRW", "X3_GRPSXG", "X3_FOLDER", "X3_PYME",;
			"X3_IDXSRV", "X3_IDXFLD" }

	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))

	aAdd(aSX3,{	"WFQ",;						// Arquivo
			"01",;							// Ordem
			"WFQ_FILIAL",;					// Campo
			"C",;							// Tipo
			2,;								// Tamanho
			0,;								// Decimal
			"Filial",;						// X3_TITULO
			"Sucursal",;					// X3_TITSPA
			"Branch",;						// X3_TITENG
			"Filial do sistema",;	  		// X3_DESCRIC
			"Sucursal",;					// X3_DESCSPA
			"Branch of the System",;		// X3_DESCENG
			"",;							// Picture
			"",;							// Valid
			"€€€€€€€€€€€€€€€",;				// Usado
			"",;							// Relacao
			"",;							// F3
			1,;								// Nivel
			"„€",;							// Reserv
			"",;							// Check
			"",;							// Trigger
			"",;							// Propri
			"",;							// Browse
			"",;							// Visual
			"",;							// Context
			"",;							// Obrigat
			"",;							// VldUser
			"",;							// CBox
			"",;							// CBox SPA
			"",;							// CBox ENG
			"",;							// PictVar
			"",;							// When
			"",;							// IniBrw
			"033",;							// SXG
			"",;							// Folder
			"S",;							// PYME
			"N",;							// IDXSRV
			"N"})							// IDXFLD

	aAdd(aSX3,{	"WFQ",;						// Arquivo
			"02",;							// Ordem
			"WFQ_NOME",;					// Campo
			"C",;							// Tipo
			50,;							// Tamanho
			0,;								// Decimal
			"Nome da fila",;				// X3_TITULO
			"Nombe fila",;					// X3_TITSPA
			"Queue Name",;					// X3_TITENG
			"Nome da fila",;				// X3_DESCRIC
			"Nombe de fila",;				// X3_DESCSPA
			"Queue Name",;					// X3_DESCENG
			"",;							// Picture
			"",;							// Valid
			"€€€€€€€€€€€€€€°",;				// Usado
			"",;							// Relacao
			"",;							// F3
			1,;								// Nivel
			"…€",;							// Reserv
			"",;							// Check
			"",;							// Trigger
			"",;							// Propri
			"S",;							// Browse
			"A",;							// Visual
			"R",;							// Context
			"",;							// Obrigat
			"",;							// VldUser
			"",;							// CBox
			"",;							// CBox SPA
			"",;							// CBox ENG
			"",;							// PictVar
			"",;							// When
			"",;							// IniBrw
			"",;							// SXG
			"",;							// Folder
			"S",;							// PYME
			"N",;							// IDXSRV
			"N"})							// IDXFLD

	aAdd(aSX3,{	"WFQ",;						// Arquivo
			"03",;							// Ordem
			"WFQ_ROOT",;					// Campo
			"C",;							// Tipo
			254,;							// Tamanho
			0,;								// Decimal
			"Rootpath",;					// X3_TITULO
			"Rootpath",;					// X3_TITSPA
			"Rootpath",;					// X3_TITENG
			"Rootpath da fila",;			// X3_DESCRIC
			"Rootpath de la fila",;			// X3_DESCSPA
			"Queue Rootpath",;				// X3_DESCENG
			"",;							// Picture
			"",;							// Valid
			"€€€€€€€€€€€€€€ ",;				// Usado
			"",;							// Relacao
			"",;							// F3
			1,;								// Nivel
			"…€",;							// Reserv
			"",;							// Check
			"",;							// Trigger
			"",;							// Propri
			"S",;							// Browse
			"A",;							// Visual
			"R",;							// Context
			"",;							// Obrigat
			"",;							// VldUser
			"",;							// CBox
			"",;							// CBox SPA
			"",;							// CBox ENG
			"",;							// PictVar
			"",;							// When
			"",;							// IniBrw
			"",;							// SXG
			"",;							// Folder
			"S",;							// PYME
			"N",;							// IDXSRV
			"N"})							// IDXFLD

	aAdd(aSX3,{	"WFQ",;						// Arquivo
			"04",;							// Ordem
			"WFQ_HOST",;					// Campo
			"C",;							// Tipo
			254,;							// Tamanho
			0,;								// Decimal
			"Hostname",;					// X3_TITULO
			"Hostname",;					// X3_TITSPA
			"Hostname",;					// X3_TITENG
			"Servidor de Fila",;			// X3_DESCRIC
			"Servidor de Fila",;			// X3_DESCSPA
			"Queue Server",;				// X3_DESCENG
			"",;							// Picture
			"",;							// Valid
			"€€€€€€€€€€€€€€ ",;				// Usado
			"",;							// Relacao
			"",;							// F3
			1,;								// Nivel
			"…€",;							// Reserv
			"",;							// Check
			"",;							// Trigger
			"",;							// Propri
			"S",;							// Browse
			"A",;							// Visual
			"R",;							// Context
			"",;							// Obrigat
			"",;							// VldUser
			"",;							// CBox
			"",;							// CBox SPA
			"",;							// CBox ENG
			"",;							// PictVar
			"",;							// When
			"",;							// IniBrw
			"",;							// SXG
			"",;							// Folder
			"S",;							// PYME
			"N",;							// IDXSRV
			"N"})							// IDXFLD

	aAdd(aSX3,{	"WFQ",;						// Arquivo
			"05",;							// Ordem
			"WFQ_PORTA",;					// Campo
			"N",;							// Tipo
			5,;								// Tamanho
			0,;								// Decimal
			"Porta",;						// X3_TITULO
			"Puerta",;						// X3_TITSPA
			"Port",;						// X3_TITENG
			"Porta do Servidor de Fila",;	// X3_DESCRIC
			"Puerta del Serv. de Fila",;	// X3_DESCSPA
			"Queue Server Port",;			// X3_DESCENG
			"99999",;						// Picture
			"",;							// Valid
			"€€€€€€€€€€€€€€ ",;				// Usado
			"",;							// Relacao
			"",;							// F3
			1,;								// Nivel
			"…€",;							// Reserv
			"",;							// Check
			"",;							// Trigger
			"",;							// Propri
			"S",;							// Browse
			"A",;							// Visual
			"R",;							// Context
			"",;							// Obrigat
			"",;							// VldUser
			"",;							// CBox
			"",;							// CBox SPA
			"",;							// CBox ENG
			"",;							// PictVar
			"",;							// When
			"",;							// IniBrw
			"",;							// SXG
			"",;							// Folder
			"S",;							// PYME
			"N",;							// IDXSRV
			"N"})							// IDXFLD

	aAdd(aSX3,{	"WFQ",;						// Arquivo
			"06",;							// Ordem
			"WFQ_FENV",;					// Campo
			"C",;							// Tipo
			254,;							// Tamanho
			0,;								// Decimal
			"Ambiente",;					// X3_TITULO
			"Entorno",;						// X3_TITSPA
			"Environment",;					// X3_TITENG
			"Ambiente da Fila",;			// X3_DESCRIC
			"Entorno de la Fila",;			// X3_DESCSPA
			"Queue Environment",;			// X3_DESCENG
			"@!",;							// Picture
			"",;							// Valid
			"€€€€€€€€€€€€€€ ",;				// Usado
			"",;							// Relacao
			"",;							// F3
			1,;								// Nivel
			"…€",;							// Reserv
			"",;							// Check
			"",;							// Trigger
			"",;							// Propri
			"S",;							// Browse
			"A",;							// Visual
			"R",;							// Context
			"",;							// Obrigat
			"",;							// VldUser
			"",;							// Cbox
			"",;							// Cbox SPA
			"",;							// Cbox ENG
			"",;							// Pictvar
			"",;							// When
			"",;							// IniBrw
			"",;							// SXG
			"",;							// Folder
			"S",;							// PYME
			"N",;							// IDXSRV
			"N"})							// IDXFLD

	aAdd(aSX3,{	"WFQ",;						// Arquivo
			"08",;							// Ordem
			"WFQ_FEMP",;					// Campo
			"C",;							// Tipo
			8,;								// Tamanho
			0,;								// Decimal
			"Empresa",;						// X3_TITULO
			"Empresa",;						// X3_TITSPA
			"Summary",;						// X3_TITENG
			"Empresa da Fila",;				// X3_DESCRIC
			"Empresa de la Fila",;			// X3_DESCSPA
			"Queue Company",;				// X3_DESCENG
			"",;							// Picture
			"",;							// Valid
			"€€€€€€€€€€€€€€ ",;				// Usado
			"",;							// Relacao
			"",;							// F3
			1,;								// Nivel
			"…€",;							// Reserv
			"",;							// Check
			"",;							// Trigger
			"",;							// Propri
			"S",;							// Browse
			"A",;							// Visual
			"R",;							// Context
			"",;							// Obrigat
			"",;							// VldUser
			"",;							// Cbox
			"",;							// Cbox SPA
			"",;							// Cbox ENG
			"",;							// Pictvar
			"",;							// when
			"",;							// inibrw
			"",;							// SXG
			"",;							// Folder
			"S",;							// PYME
			"N",;							// IDXSRV
			"N"})							// IDXFLD

	aAdd(aSX3,{	"WFQ",;						// Arquivo
			"09",;							// Ordem
			"WFQ_FFIL",;					// Campo
			"C",;							// Tipo
			2,;								// Tamanho
			0,;								// Decimal
			"Filial",;						// X3_TITULO
			"Sucursal",;					// X3_TITSPA
			"Branch",;						// X3_TITENG
			"Filial da Fila",;				// X3_DESCRIC
			"Sucursal de la Fila",;			// X3_DESCSPA
			"Queue Branch",;				// X3_DESCENG
			"",;							// Picture
			"",;							// Valid
			"€€€€€€€€€€€€€€ ",;				// Usado
			"",;							// Relacao
			"",;							// F3
			1,;								// Nivel
			"…€",;							// Reserv
			"",;							// Check
			"",;							// Trigger
			"",;							// Propri
			"S",;							// Browse
			"A",;							// Visual
			"R",;							// Context
			"",;							// Obrigat
			"",;							// VldUser
			"",;							// Cbox
			"",;							// Cbox SPA
			"",;							// Cbox ENG
			"",;							// Pictvar
			"",;							// when
			"",;							// inibrw
			"033",;							// SXG
			"",;							// Folder
			"S",;							// PYME
			"N",;							// IDXSRV
			"N"})							// IDXFLD

	aAdd(aSX3,{	"WFQ",;						// Arquivo
			"10",;							// Ordem
			"WFQ_EMAIL",;					// Campo
			"C",;							// Tipo
			100,;							// Tamanho
			0,;								// Decimal
			"Email",;						// X3_TITULO
			"Email",;						// X3_TITSPA
			"Email",;						// X3_TITENG
			"Email",;						// X3_DESCRIC
			"Email",;						// X3_DESCSPA
			"Email",;						// X3_DESCENG
			"",;							// Picture
			"",;							// Valid
			"€€€€€€€€€€€€€€ ",;				// Usado
			"",;							// Relacao
			"",;							// F3
			1,;								// Nivel
			"„€",;							// Reserv
			"",;							// Check
			"",;							// Trigger
			"",;							// Propri
			"N",;							// Browse
			"A",;							// Visual
			"R",;							// Context
			"",;							// Obrigat
			"",;							// VldUser
			"",;							// Cbox
			"",;							// Cbox SPA
			"",;							// Cbox ENG
			"",;							// Pictvar
			"",;							// when
			"",;							// inibrw
			"",;							// SXG
			"",;							// Folder
			"S",;							// PYME
			"N",;							// IDXSRV
			"N"})							// IDXFLD

	aAdd(aSX3,{	"WFQ",;						// Arquivo
			"11",;							// Ordem
			"WFQ_ATIVA",;					// Campo
			"L",;							// Tipo
			1,;								// Tamanho
			0,;								// Decimal
			"Ativa",;						// X3_TITULO
			"Activa",;						// X3_TITSPA
			"Active",;						// X3_TITENG
			"Fila Ativa",;					// X3_DESCRIC
			"Fila Activa",;					// X3_DESCSPA
			"Active Queue",;				// X3_DESCENG
			"",;							// Picture
			"",;							// Valid
			"€€€€€€€€€€€€€€ ",;				// Usado
			"",;							// Relacao
			"",;							// F3
			1,;								// Nivel
			"„€",;							// Reserv
			"",;							// Check
			"",;							// Trigger
			"",;							// Propri
			"N",;							// Browse
			"A",;							// Visual
			"R",;							// Context
			"",;							// Obrigat
			"",;							// VldUser
			"",;							// Cbox
			"",;							// Cbox SPA
			"",;							// Cbox ENG
			"",;							// Pictvar
			"",;							// when
			"",;							// inibrw
			"",;							// SXG
			"",;							// Folder
			"S",;							// PYME
			"N",;							// IDXSRV
			"N"})							// IDXFLD


	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	
	For i := 1 To Len(aSX3)
		If !Empty(aSX3[i][1])	
			cTexto += STR0054 + " " + aSX3[i, 3] + CHR(13) + CHR(10) //'Foi incluído o campo "'
		
			If  ! SX3->(dbSeek(aSX3[i, 3]))
				SX3->(RecLock("SX3", .T.))
				lAlteraSX3 := .F.
			Else
				SX3->(RecLock("SX3", .F.))
				lAlteraSX3 := .T.
			EndIf

			If  ! aSX3[i, 1] $ cAliasAlt
				cAliasAlt += aSX3[i, 1] + "/"
				aAdd(aArqUpd, aSX3[i, 1])
			EndIf

			For j:=1 To Len(aSX3[i])
				If FieldPos( aEstrut[j] ) > 0 .And. aSX3[i, j] != NIL .And.;
					(( lAlteraSX3 .and. !( AllTrim( aEstrut[j] ) $ "X3_ORDEM|X3_VLDUSER|X3_FOLDER|X3_WHEN") ) .or. !lAlteraSX3)
					
					FieldPut( FieldPos( aEstrut[j] ), aSX3[i, j] )
				EndIf
			Next

			dbCommit()
			MsUnLock()

			IncProc (STR0058)
		EndIf
	Next
Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} AtuSIXField
Atualiza os dados do índice
	
@author    Marcia Junko
@version   P11
@since     06/08/2013
/*/
//-------------------------------------------------------------------------------------
Static Function AtuSIXField()	      
	if ( SIX->( dbSeek('WFQ1') ) )
		if SIX->PROPRI == 'U'
		   	RecLock('SIX', .F.)
		   		SIX->DESCRICAO 	:= 'Nome da fila'
		   		SIX->PROPRI		:= 'S'
			SIX->(msUnLock())
		EndIf
	endif   
Return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} AtuX2Comp
Atualiza o compartilhamento da tabela

@author    Marcia Junko
@version   P11
@since     06/08/2013
/*/
//-------------------------------------------------------------------------------------
Static Function AtuX2Comp()	      
	if ( SX2->( dbSeek('WFQ') ) )
		if Empty( SX2->X2_MODOUN )
		   	RecLock('SX2', .F.) 
			   	SX2->X2_UNICO	:= 'WFQ_FILIAL+WFQ_NOME'
			   	SX2->X2_MODOUN 	:= 'C'
			   	SX2->X2_MODOEMP := 'C'
			SX2->(msUnLock())
		EndIf
	endif   
Return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0Ex
Efetua a abertura do SM0 exclusivo

@protected
@author      PEDRO I GOMES
@version     P10 
@since       05/03/2012
/*/
//-------------------------------------------------------------------------------------
Static Function MyOpenSM0Ex()
	Local lOpen := .F.
	Local nLoop := 0
	
	For nLoop := 1 To 20
		dbUseArea( .T., , "SIGAMAT.EMP", "SM0", .F., .F. )
		If !Empty( Select( "SM0" ) )
			lOpen := .T.
			dbSetIndex("SIGAMAT.IND")
			Exit
		EndIf
		Sleep( 500 )
	Next
	
	If !lOpen
		Aviso( STR0023, STR0040, { STR0052 }, 2 )  //###"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"###"Ok"
	EndIf
Return lOpen  
