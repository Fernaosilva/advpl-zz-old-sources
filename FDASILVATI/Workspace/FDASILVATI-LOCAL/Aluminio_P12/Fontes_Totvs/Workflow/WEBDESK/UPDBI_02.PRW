// ######################################################################################
// Projeto: SIGAWF - INTEGRAÇÃO TOTVS ECM
// Fonte  : UPDBI_02 - Compatibilizador - WFE/WFF
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 03.03.10 | 3510-Gilmar P. Santos | FNC 00000004252/2010
// --------------------------------------------------------------------------------------

#INCLUDE "UPDBI_01.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} UPDBI_02
Compatibilizador - WFE/WFF

@author      BI TEAM
@version     P11 
@since       11/01/2010
/*/
//-------------------------------------------------------------------------------------
User Function UPDBI_02()

	Local nOpca			:= 0
	Local aSays			:= {}
	Local aButtons := {}
	
	Local aRecnoSM0	:= {}
	
	Local lOpen			:= .F.
	Local lOkEmp		:= .F.
	Local I
	
	Private cMessage
	Private cAliasAlt	:= ""
	Private aArqUpd	:= {}
	Private aREOPEN	:= {}
	Private oMainWnd
	Private cCadastro	:= STR0001 //"Compatibilizador de Atualizações"
	Private cCompat	:= "UPDBI_02"
	Private cRef		:= STR0003 //"Atualização dos dicionários"
	
	__cInternet			:= ""
	
	Set Dele On
	
	//Monta texto para janela de processamento
	aadd(aSays,STR0004) //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
	aadd(aSays,STR0007 + cRef)  //"   Referência: "
	aadd(aSays,STR0008)  //"Atenção:"
	aadd(aSays,STR0009) //"   - Esta rotina deve ser utilizada em modo exclusivo "
	aadd(aSays,STR0010)  //"   - Efetuar backup dos dicionários e do banco de dados previamente "
	
	//Monta botoes para janela de processamento
	aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
	aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
	
	//Exibe janela de processamento
	FormBatch( cCadastro, aSays, aButtons,, 250 )

	//Processa calculo
	If  nOpca == 1
		If  Aviso(STR0011, STR0012, {STR0013,STR0014}) == 1  //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
			
			Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0015,STR0016,.F.) //"Processando"###"Aguarde, preparando arquivos"
			For I := 1 To Len(aRecnoSM0)
				If aRecnoSM0[I,1]
					lOkEmp:=.T.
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
@author      BI TEAM
@version     P11 
@since       11/01/2010
/*/
//-------------------------------------------------------------------------------------	
static function  UpdEmp(aRecnoSM0,lOpen)
	
	Local cVar    := Nil
	Local oDlg    := Nil
	Local lMark   := .F.
	Local oOk     := LoadBitmap( GetResources(), "CHECKED" )
	Local oNo     := LoadBitmap( GetResources(), "UNCHECKED" )
	Local oChk    := Nil
	Local bCode   := {||.T.}

	Private lChk  := .F.
	Private oLbx  := Nil

	bCode := {||oDlg:End(),Processa({|lEnd| BIWFProc(@lEnd,aRecnoSM0,lOpen)},STR0015,STR0016,.F.)} //"Processando"###"Aguarde, processando preparação dos arquivos"
	
	If ( lOpen := MyOpenSm0Ex() )
		
		dbSelectArea("SM0")

		//Carrega o vetor conforme a condicao
		dbGotop()
		
		While !Eof()
			If Ascan(aRecnoSM0,{ |x| x[3] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
				Aadd(aRecnoSM0,{lMark,Recno(),M0_CODIGO,M0_CODFIL,M0_NOME+"/ "+M0_FILIAL})
			EndIf
			dbSkip()
		EndDo
		
		//Monta a tela para usuario visualizar consulta
		If Len( aRecnoSM0 ) == 0
			Aviso( STR0011, STR0059, {STR0052} ) //"Não existem bancos a consultar"###"Ok"
			Return
		Endif
		
		DEFINE MSDIALOG oDlg TITLE STR0056 FROM 0,0 TO 240,500 PIXEL //###"Escolha as Empresas que serão Atualizadas"
		@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
		" ", STR0061, STR0039,STR0060,STR0032 ; //"Recno"###"Cod Empresa"###"Cod Filial"###"Empresa /Filial"
		SIZE 230,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())
		
		oLbx:SetArray( aRecnoSM0)
		oLbx:bLine := {|| {Iif(aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
		aRecnoSM0[oLbx:nAt,2],;
		aRecnoSM0[oLbx:nAt,3],;
		aRecnoSM0[oLbx:nAt,4],;
		aRecnoSM0[oLbx:nAt,5]}}
		
		//Para marcar e desmarcar todos
		@ 110,10 CHECKBOX oChk VAR lChk PROMPT STR0037 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
		ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
		
		DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg CENTER
		
	Endif
	
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIWFProc
Funcao de processamento da gravacao dos arquivos

@protected
@author      BI TEAM
@version     P11 
@since       11/01/2010
/*/
//-------------------------------------------------------------------------------------	
Static Function BIWFProc(lEnd,aRecnoSM0,lOpen)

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
			If ! aRecnoSM0[nI,1]
				loop
			Endif    
			
			lSel := .T.  
			
			//Prepara ambiente
			IncProc(STR0020)  //"Preparando ambiente..."
			SM0->(dbGoto(aRecnoSM0[nI,2]))
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			lMsFinalAuto := .F.
			cTexto += Replicate("=",120) + CHR(13) + CHR(10) //"="
			cTexto += STR0021 + SM0->M0_CODIGO + " " + SM0->M0_NOME + CHR(13) + CHR(10) //"Empresa : "
			cTexto += " " + CHR(13) + CHR(10)
			
			//Atualiza SX2                                                               |
			IncProc(STR0042) //"Atualizando SX2 - Dicionário de Arquivos..."
			cTexto += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto += STR0053 + CHR(13) + CHR(10) //"SX2 - Dicionário de Arquivos"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIWFAtuSX2()

			//Atualiza SX3
			IncProc(STR0045)  //"Atualizando SX3 - Dicionário de Campos..."
			cTexto += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto += STR0046 + CHR(13) + CHR(10) //"SX3 - Dicionário de Campos"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIWFAtuSX3()
			
			//Atualiza SIX
			IncProc(STR0043) //"Atualizando SIX - Dicionário de Índices..."
			cTexto += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto += STR0044 + CHR(13) + CHR(10) //"SIX - Dicionário de Índices"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIWFAtuSIX()

			//Atualiza SX7
			IncProc(STR0047)  //"Atualizando SX7 - Dicionário de Gatilhos..."
			cTexto += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto += STR0048 + CHR(13) + CHR(10) //"SX7 - Dicionário de Gatilhos"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIWFAtuSX7()

			//Atualiza SXB
			IncProc(STR0049)  //"Atualizando SXB - Dicionário de Consultas..."
			cTexto += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto += STR0050 + CHR(13) + CHR(10) //"SXB - Dicionário de Consultas"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIWFAtuSXB()

			//Atualiza SX6
			IncProc(STR0005)
			cTexto += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto += STR0006 + CHR(13) + CHR(10)
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIWFAtuSX6()	

			//Compatibiliza banco de dados com estrutura do SX3
			IncProc(STR0022)  //"Compatibilizando base de dados com a estrutura das tabelas..."
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				If  Select(aArqUpd[nx]) > 0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				//UpdTable(aArqUpd[nx])
				If  __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0023,STR0024 + aArqUpd[nx] + "." + STR0025,{STR0026},2) //"Atenção!"###"Ocorreu um erro desconhecido durante a atualização da tabela : "###". Verifique a integridade do dicionário [SX3] e da base de dados."###"Continuar"
					cTexto += "  " + CHR(13) + CHR(10)
					cTexto += STR0027 + CHR(13) + CHR(10) //"   ATENCAO   ATENCAO   ATENCAO   ATENCAO   ATENCAO   ATENCAO   "
					cTexto += "  " + CHR(13) + CHR(10)
					cTexto += STR0028 + aArqUpd[nx] + CHR(13) + CHR(10) //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "
					cTexto += "  " + CHR(13) + CHR(10)
					cTexto += STR0027 + CHR(13) + CHR(10) //"   ATENCAO   ATENCAO   ATENCAO   ATENCAO   ATENCAO   ATENCAO   "
					cTexto += "  " + CHR(13) + CHR(10)
					cTexto += Replicate("-",120) + CHR(13) + CHR(10)
				EndIf
				dbSelectArea(aArqUpd[nx])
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
				cTexto+=STR0057 //"Não foi selecionada nenhuma empresa para Atualização"
			Endif

			//Finaliza log e exibe resultado do processamento
			cTexto1 := STR0030                                   + CHR(13) + CHR(10)  //"Log da atualizacao "
			cTexto1 += Replicate("-",120)                        + CHR(13) + CHR(10)
			cTexto1 +=  STR0031  + cCompat                       + CHR(13) + CHR(10)  //"Compatibilizador: "
			cTexto1 +=  STR0033  + cRef                          + CHR(13) + CHR(10)  //"Referência......: "
			cTexto1 +=  STR0034  + dtoc(dDatIni) + "  " + cTime  + CHR(13) + CHR(10)  //"Início..........: "
			cTexto1 +=  STR0035  + dtoc(date())  + "  " + time() + CHR(13) + CHR(10)  //"Fim.............: "
			cTexto  :=  cTexto1 + cTexto
			cTexto  += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto  += STR0036                                 + CHR(13) + CHR(10) //"Fim do processamento"
			
			__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto) //".LOG"
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 7,15   //6,15 //"Mono AS"
			DEFINE MSDIALOG oDlg TITLE STR0038 From 0,0 to 420,680 PIXEL //"Processamento concluído"
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 330,185 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 195,270 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL
			DEFINE SBUTTON  FROM 195,300 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL
			ACTIVATE MSDIALOG oDlg CENTER
			
		Endif
	Endif

Return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIWFAtuSIX
Alteração SIX 

@protected
@author      BI TEAM
@version     P11 
@since       11/01/2010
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
	aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
	
	dbSelectArea("SIX")
	SIX->(DbSetOrder(1))
	
	aadd(aSIX,{ "WFE",;                  					//Indice
					"1",;                    					//Ordem
					"WFE_FILIAL+WFE_TPPROC+WFE_PRTID",;		//Chave
					"TIPO DE PROCESSO + CODIGO PROTHEUS",;	//Descicao Port.
					"TIPO DE PROCESSO + CODIGO PROTHEUS",;	//Descicao Spa.
					"TIPO DE PROCESSO + CODIGO PROTHEUS",;	//Descicao Eng.
					"U",;                   					//Proprietario
					"",;        	           					//F3
					"",;    	               		  			//NickName
					"S"})	                  		  			//ShowPesq

	aadd(aSIX,{ "WFE",;                  					//Indice
					"2",;                    					//Ordem
					"WFE_FILIAL+WFE_TPPROC+WFE_ECMID",;		//Chave
					"TIPO DE PROCESSO + CODIGO ECM",;		//Descicao Port.
					"TIPO DE PROCESSO + CODIGO ECM",;		//Descicao Spa.
					"TIPO DE PROCESSO + CODIGO ECM",;		//Descicao Eng.
					"U",;                   					//Proprietario
					"",;        	           					//F3
					"",;    	               		  			//NickName
					"S"})	                  		  			//ShowPesq

	aadd(aSIX,{ "WFE",;                  					//Indice
					"3",;                    					//Ordem
					"WFE_FILIAL+dTos(WFE_DTFIM)",;			//Chave
					"DATA DE ENCERRAMENTO",;					//Descicao Port.
					"DATA DE ENCERRAMENTO",;					//Descicao Spa.
					"DATA DE ENCERRAMENTO",;					//Descicao Eng.
					"U",;                   					//Proprietario
					"",;        	           					//F3
					"",;    	               		  			//NickName
					"S"})	                  		  			//ShowPesq

	aadd(aSIX,{ "WFF",;                  					//Indice
					"1",;                    					//Ordem
					"WFF_FILIAL+WFF_ROTINA",;		 			//Chave
					"ROTINA",;										//Descicao Port.
					"ROTINA",;										//Descicao Port.
					"ROTINA",;										//Descicao Port.
					"U",;                   					//Proprietario
					"",;        	           					//F3
					"",;    	               		  			//NickName
					"S"})	                  		  			//ShowPesq

	aadd(aSIX,{ "WFF",;                  					//Indice
					"2",;                    					//Ordem
					"WFF_FILIAL+WFF_MODEL",;		 			//Chave
					"MODEL",;										//Descicao Port.
					"MODEL",;										//Descicao Port.
					"MODEL",;										//Descicao Port.
					"U",;                   					//Proprietario
					"",;        	           					//F3
					"",;    	               		  			//NickName
					"S"})	                  		  			//ShowPesq



	dbSelectArea("SIX")
	SIX->(DbSetOrder(1))

	For i:= 1 To Len(aSIX)
		If !Empty(aSIX[i,1])
			If  ! SIX->(MsSeek(aSIX[i,1]+aSIX[i,2]))
				SIX->(RecLock("SIX",.T.))
				lDelInd := .F.
			Else
				SIX->(RecLock("SIX",.F.))
				lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
			EndIf
			
			If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))	
				cTexto += STR0055 + " " + UPPER(Alltrim(aSIX[i,3])) + CHR(13) + CHR(10) //'Foi incluído o indice"'
			
				lSix := .T.

				If  ! aSIX[i,1] $ cAliasAlt
					cAliasAlt += aSIX[i,1] + "/"
					aAdd(aArqUpd,aSIX[i,1])
				EndIf

				For j:=1 To Len(aSIX[i])
					If FieldPos(aEstrut[j])>0
						FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
					EndIf
				Next

				SIX->(MsUnLock())

				If lDelInd
					TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
				Endif
			EndIf
		EndIf
	Next

Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIWFAtuSX2
Alteração SX2 

@protected
@author      BI TEAM
@version     P11 
@since       11/01/2010
/*/
//-------------------------------------------------------------------------------------
Static Function BIWFAtuSX2()
	Local aSX2   := {}
	Local aEstrut:= {}
	Local i      := 0
	Local j      := 0
	Local cTexto := ''
	
	aEstrut:= { "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO",;
					"X2_DELET","X2_TTS","X2_UNICO","X2_PYME"}
	
	dbSelectArea("SX2")
	SX2->(DbSetOrder(1))
	
	If !SX2->(MsSeek("WFE"))
		aAdd(aSX2,{	"WFE",;											// Chave
	  					'',;												// Path
						"WFE"+Substr(RetSqlName("SB1"),4,3),;	// Arquivo
						"Equivalencia Protheus-ECM",;				// Nome
						"Equivalencia Protheus-ECM",;				// Nome Espanhol
						"Equivalencia Protheus-ECM",;				// nome ingles
						"",;												// Rotina
						"E",;												// Modo
						0,;												// Delet
						"",;												// TTS
						"",;												// Unico
						""})												// PYME
	EndIf

	If !SX2->(MsSeek("WFF"))
		aAdd(aSX2,{	"WFF",;											// Chave
	  					'',;												// Path
						"WFF"+Substr(RetSqlName("SB1"),4,3),;	// Arquivo
						"Integr automatic Protheus-ECM",;		// Nome
						"Integr automatic Protheus-ECM",;		// Nome Espanhol
						"Integr automatic Protheus-ECM",;		// nome ingles
						"",;												// Rotina
						"E",;												// Modo
						0,;												// Delet
						"",;												// TTS
						"",;												// Unico
						""})												// PYME
	EndIf

	dbSelectArea("SX2")
	SX2->(DbSetOrder(1))
	
	For i := 1 To Len(aSX2)
		If  ! Empty(aSX2[i][1])
			cTexto += STR0002 + " " + aSX2[i][1] + CHR(13) + CHR(10)  //'Foi incluída a tabela
		
			SX2->(RecLock("SX2",.T.))
			
			If  ! aSX2[i,1] $ cAliasAlt
				cAliasAlt += aSX2[i,1] + "/"
				aAdd(aArqUpd,aSX2[i,1])
			EndIf
			
			For j := 1 To Len(aSX2[i])
				If  FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next
			
			SX2->(MsUnLock())
		EndIf
	Next

Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIWFAtuSX3
Alteração SX3 

@protected
@author      BI TEAM
@version     P11 
@since       11/01/2010
/*/
//-------------------------------------------------------------------------------------
Static Function BIWFAtuSX3()

	Local aSX3           := {}
	Local aEstrut        := {}
	Local i              := 0
	Local j              := 0
	Local lSX3	         := .F.
	Local lAlteraSX3     := .F.
	Local cTexto         := ''

	aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
					"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
					"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
					"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))

	aAdd(aSX3,{	"WFE",;							// Arquivo
					"01",;							// Ordem
					"WFE_FILIAL",;					// Campo
					"C",;								// Tipo
					2,;								// Tamanho
					0,;								// Decimal
					"Filial",;						// X3_TITULO
					"Sucursal",;					// X3_TITSPA
					"Branch",;						// X3_TITENG
					"Filial do Sistema",;  		// X3_DESCRIC
					"Sucursal",;					// X3_DESCSPA
					"Branch of the System",;	// X3_DESCENG
					"@!",;							// Picture
					"",;								// Valid
					"€€€€€€€€€€€€€€€",;			// Usado
					"",;								// Relacao
					"",;								// F3
					1,;								// Nivel
					"þÀ",;							// Reserv
					"",;								// Check
					"",;								// Trigger
					"U",;								// Propri
					"N",;								// Browse
					"",;								// Visual
					"",;								// Context
					"",;								// Obrigat
					"",;								// VldUser
					"",;								// CBox
					"",;								// CBox SPA
					"",;								// CBox ENG
					"",;								// PictVar
					"",;								// When
					"",;								// IniBrw
					"033",;							// SXG
					"",;								// Folder
					"" })								// PYME

	aAdd(aSX3,{	"WFE",;							// Arquivo
					"02",;							// Ordem
					"WFE_TPPROC",;					// Campo
					"C",;								// Tipo
					10,;								// Tamanho
					0,;								// Decimal
					"TP PROCESSO",;				// X3_TITULO
					"TP PROCESSO",;				// X3_TITSPA
					"TP PROCESSO",;				// X3_TITENG
					"",;								// X3_DESCRIC
					"",;								// X3_DESCSPA
					"",;								// X3_DESCENG
					"",;								// Picture
					"",;								// Valid
					"€€€€€€€€€€€€€€ ",;			// Usado
					"",;								// Relacao
					"",;								// F3
					0,;								// Nivel
					"þÀ",;							// Reserv
					"",;								// Check
					"",;								// Trigger
					"U",;								// Propri
					"N",;								// Browse
					"A",;								// Visual
					"R",;								// Context
					"€",;								// Obrigat
					"",;								// VldUser
					"",;								// CBox
					"",;								// CBox SPA
					"",;								// CBox ENG
					"",;								// PictVar
					"",;								// When
					"",;								// IniBrw
					"",;								// SXG
					"",;								// Folder
					"" })								// PYME

	aAdd(aSX3,{	"WFE",;							// Arquivo
					"03",;							// Ordem
					"WFE_PRTID",;					// Campo
					"C",;								// Tipo
					240,;								// Tamanho
					0,;								// Decimal
					"ID PROTHEUS",;				// X3_TITULO
					"ID PROTHEUS",;				// X3_TITSPA
					"ID PROTHEUS",;				// X3_TITENG
					"",;								// X3_DESCRIC
					"",;								// X3_DESCSPA
					"",;								// X3_DESCENG
					"",;								// Picture
					"",;								// Valid
					"€€€€€€€€€€€€€€ ",;			// Usado
					"",;								// Relacao
					"",;								// F3
					0,;								// Nivel
					"þÀ",;							// Reserv
					"",;								// Check
					"",;								// Trigger
					"U",;								// Propri
					"N",;								// Browse
					"A",;								// Visual
					"R",;								// Context
					"€",;								// Obrigat
					"",;								// VldUser
					"",;								// CBox
					"",;								// CBox SPA
					"",;								// CBox ENG
					"",;								// PictVar
					"",;								// When
					"",;								// IniBrw
					"",;								// SXG
					"",;								// Folder
					"" })								// PYME

	aAdd(aSX3,{	"WFE",;							// Arquivo
					"04",;							// Ordem
					"WFE_ECMID",;					// Campo
					"C",;								// Tipo
					240,;								// Tamanho
					0,;								// Decimal
					"ID ECM",;						// X3_TITULO
					"ID ECM",;						// X3_TITSPA
					"ID ECM",;						// X3_TITENG
					"",;								// X3_DESCRIC
					"",;								// X3_DESCSPA
					"",;								// X3_DESCENG
					"",;								// Picture
					"",;								// Valid
					"€€€€€€€€€€€€€€ ",;			// Usado
					"",;								// Relacao
					"",;								// F3
					0,;								// Nivel
					"þÀ",;							// Reserv
					"",;								// Check
					"",;								// Trigger
					"U",;								// Propri
					"N",;								// Browse
					"A",;								// Visual
					"R",;								// Context
					"€",;								// Obrigat
					"",;								// VldUser
					"",;								// CBox
					"",;								// CBox SPA
					"",;								// CBox ENG
					"",;								// PictVar
					"",;								// When
					"",;								// IniBrw
					"",;								// SXG
					"",;								// Folder
					"" })								// PYME

	aAdd(aSX3,{	"WFE",;							// Arquivo
					"05",;							// Ordem
					"WFE_DTFIM",;					// Campo
					"D",;								// Tipo
					8,;								// Tamanho
					0,;								// Decimal
					"DT ENCERR",;					// X3_TITULO
					"DT ENCERR",;					// X3_TITSPA
					"DT ENCERR",;					// X3_TITENG
					"",;								// X3_DESCRIC
					"",;								// X3_DESCSPA
					"",;								// X3_DESCENG
					"",;								// Picture
					"",;								// Valid
					"€€€€€€€€€€€€€€ ",;			// Usado
					"",;								// Relacao
					"",;								// F3
					0,;								// Nivel
					"þÀ",;							// Reserv
					"",;								// Check
					"",;								// Trigger
					"U",;								// Propri
					"N",;								// Browse
					"A",;								// Visual
					"R",;								// Context
					"",;								// Obrigat
					"",;								// VldUser
					"",;								// CBox
					"",;								// CBox SPA
					"",;								// CBox ENG
					"",;								// PictVar
					"",;								// When
					"",;								// IniBrw
					"",;								// SXG
					"",;								// Folder
					"" })								// PYME

	aAdd(aSX3,{	"WFF",;
					"01",;
					"WFF_FILIAL",;
					"C",;
					2,;
					0,;
					"Filial",;
					"Sucursal",;
					"Branch",;
					"Filial do Sistema",;
					"Sucursal",;
					"Branch of the System",;
					"@!",;
					"",;
					"€€€€€€€€€€€€€€€",;
					"",;
					"",;
					1,;
					"þÀ",;
					"",;
					"",;
					"U",;
					"N",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"033",;
					"",;
					"" })

	aAdd(aSX3,{	"WFF",;
					"02",;
					"WFF_ROTINA",;
					"C",;
					50,;
					0,;
					"Rotina",;
					"Rotina",;
					"Rotina",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"€€€€€€€€€€€€€€ ",;
					"",;
					"",;
					0,;
					"þÀ",;
					"",;
					"",;
					"U",;
					"N",;
					"A",;
					"R",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"" })

	aAdd(aSX3,{	"WFF",;
					"03",;
					"WFF_MODEL",;
					"C",;
					50,;
					0,;
					"Id Model",;
					"Id Model",;
					"Id Model",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"€€€€€€€€€€€€€€ ",;
					"",;
					"",;
					0,;
					"þÀ",;
					"",;
					"",;
					"U",;
					"N",;
					"A",;
					"R",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"" })

	aAdd(aSX3,{	"WFF",;
					"04",;
					"WFF_DESCRI",;
					"C",;
					30,;
					0,;
					"Descricao",;
					"Descricao",;
					"Descricao",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"€€€€€€€€€€€€€€ ",;
					"",;
					"",;
					0,;
					"þÀ",;
					"",;
					"",;
					"U",;
					"N",;
					"A",;
					"R",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"" })

	aAdd(aSX3,{	"WFF",;
					"05",;
					"WFF_INTEGR",;
					"C",;
					1,;
					0,;
					"INTEGRA",;
					"INTEGRA",;
					"INTEGRA",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"€€€€€€€€€€€€€€ ",;
					"",;
					"",;
					0,;
					"þÀ",;
					"",;
					"",;
					"U",;
					"N",;
					"A",;
					"R",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"" })

	aAdd(aSX3,{	"WFF",;
					"06",;
					"WFF_METODO",;
					"C",;
					1,;
					0,;
					"Metodo",;
					"Metodo",;
					"Metodo",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"€€€€€€€€€€€€€€ ",;
					"",;
					"",;
					0,;
					"þÀ",;
					"",;
					"",;
					"U",;
					"N",;
					"A",;
					"R",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"" })

	aAdd(aSX3,{	"WFF",;
					"07",;
					"WFF_PRCECM",;
					"C",;
					50,;
					0,;
					"Processo ECM",;
					"Processo ECM",;
					"Processo ECM",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"€€€€€€€€€€€€€€ ",;
					"",;
					"",;
					0,;
					"þÀ",;
					"",;
					"",;
					"U",;
					"N",;
					"A",;
					"R",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"" })


	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	
	For i := 1 To Len(aSX3)
		If !Empty(aSX3[i][1])	
			cTexto += STR0054 + " " + aSX3[i,3] + CHR(13) + CHR(10) //'Foi incluído o campo "'
		
			If  ! SX3->(dbSeek(aSX3[i,3]))
				SX3->(RecLock("SX3",.T.))
				lAlteraSX3 := .F.
			Else
				SX3->(RecLock("SX3",.F.))
				lAlteraSX3 := .T.
			EndIf

			lSX3	:= .T.

			If  ! aSX3[i,1] $ cAliasAlt
				cAliasAlt += aSX3[i,1] + "/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf

			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL .And.;
					((lAlteraSX3 .and. !(AllTrim(aEstrut[j]) $ "X3_ORDEM|X3_VLDUSER|X3_FOLDER|X3_WHEN")) .or. !lAlteraSX3)
					
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next

			dbCommit()
			MsUnLock()

			IncProc (STR0058)
		EndIf
	Next

Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIWFAtuSXB
Alteração SXB 

@protected
@author      BI TEAM
@version     P11 
@since       11/01/2010
/*/
//-------------------------------------------------------------------------------------
Static Function BIWFAtuSXB()

	Local aEstrut	:= {}
	Local cTexto	:= ''
	
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
	
	dbSelectArea("SXB")
	SXB->( dbSetorder(1) )
	
Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIWFAtuSX6
Alteração SX6 

@protected
@author      BI TEAM
@version     P11 
@since       11/01/2010
/*/
//-------------------------------------------------------------------------------------
Static Function BIWFAtuSX6()

	Local aEstrut	:= {}
	Local cTexto    := ''
	
	aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2",;
  					"X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
	
	dbSelectArea("SX6")
	SX6->( dbSetorder(01) )
	
Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIWFAtuSX7
Alteração SX7 

@protected
@author      BI TEAM
@version     P11 
@since       11/01/2010
/*/
//-------------------------------------------------------------------------------------
Static Function BIWFAtuSX7()

	Local aEstrut	:= {}
	Local cTexto    := ''
	
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
	
	dbSelectArea("SX7")
	SX7->( dbSetorder(01) )
	
Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIWFAtuSX7
Efetua a abertura do SM0 exclusivo

@protected
@author      BI TEAM
@version     P11 
@since       11/01/2010
/*/
//-------------------------------------------------------------------------------------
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
	Next
	
	If !lOpen
		Aviso( STR0023, STR0040, { STR0052 }, 2 )  //###"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"###"Ok"
	EndIf
	
Return lOpen