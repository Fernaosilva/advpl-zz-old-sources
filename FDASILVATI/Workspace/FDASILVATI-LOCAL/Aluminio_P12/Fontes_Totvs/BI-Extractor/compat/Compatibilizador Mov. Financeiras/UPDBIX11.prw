#INCLUDE "UPDBI_01.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} UPDBIX11
Compatibilizar com a criação dos campos para o requisito de Mov. Financeiras

@author      Marcia Junko
@version     P11 
@since       14/09/2015
/*/
//-------------------------------------------------------------------------------------
Main Function UPDBIX11()
	Local nOpca			:= 0
	Local aSays			:= {}
	Local aButtons 		:= {}
	Local aRecnoSM0		:= {}
	Local lOpen			:= .F.
	Local lOkEmp			:= .F.
	Local nI

	Private cMessage
	Private aREOPEN		:= {}
	Private oMainWnd
	Private cCadastro	:= STR0001 //"Compatibilizador de Atualizações"
	Private cCompat		:= "UPDBIX11"
	Private cRef		:= STR0003 //"Atualização dos dicionários"
	
	__cInternet			:= ""
	
	Set Dele On
	
	//Monta texto para janela de processamento
	aadd(aSays, STR0004) 				//"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
	aadd(aSays, STR0007 + cRef)  		//"   Referência: "
	aadd(aSays, STR0008)  				//"Atenção:"
	aadd(aSays, STR0009) 				//"   - Esta rotina deve ser utilizada em modo exclusivo "
	aadd(aSays, STR0010)  				//"   - Efetuar backup dos dicionários e do banco de dados previamente "
	
	//Monta botoes para janela de processamento
	aadd(aButtons, { 1, .T., {|| nOpca := 1, FechaBatch() }} )
	aadd(aButtons, { 2, .T., {|| nOpca := 0, FechaBatch() }} )
	
	//Exibe janela de processamento
	FormBatch( cCadastro, aSays, aButtons, , 250 )

	//Processa calculo
	If nOpca == 1
		If  Aviso(STR0011, STR0012, {STR0013, STR0014}) == 1  //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Não"
			Processa({|| UpdEmp(aRecnoSM0, lOpen)}, STR0015, STR0016, .F.) //"Processando"###"Aguarde, preparando arquivos"
			For nI := 1 To Len(aRecnoSM0)
				If aRecnoSM0[nI, 1]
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
@author      Marcia Junko
@version     P11 
@since       14/09/2015
/*/
//-------------------------------------------------------------------------------------	
static function UpdEmp( aRecnoSM0, lOpen )
	Local cVar    := Nil
	Local oDlg    := Nil
	Local lMark   := .F.
	Local oOk     := LoadBitmap( GetResources(), "CHECKED" )
	Local oNo     := LoadBitmap( GetResources(), "UNCHECKED" )
	Local oChk    := Nil
	Local bCode   := {||.T.}

	Private lChk  := .F.
	Private oLbx  := Nil

	bCode := {|| oDlg:End(), Processa( {|lEnd| BIXProc(@lEnd, aRecnoSM0, lOpen) }, STR0015, STR0016, .F.) } //"Processando"###"Aguarde, processando preparação dos arquivos"
	
	If ( lOpen := MyOpenSm0Ex() )
		dbSelectArea("SM0")

		//Carrega o vetor conforme a condicao
		dbGotop()
		
		While !Eof()
			If Ascan(aRecnoSM0, {|x| x[3] == M0_CODIGO} ) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
				Aadd(aRecnoSM0, {lMark, Recno(), M0_CODIGO, M0_CODFIL, M0_NOME + "/ " + M0_FILIAL} )
			EndIf
			dbSkip()
		EndDo
		
		//Monta a tela para usuario visualizar consulta
		If Len( aRecnoSM0 ) == 0
			Aviso( STR0011, STR0059, {STR0052} ) //"Não existem bancos a consultar"###"Ok"
			Return
		Endif
		
		DEFINE MSDIALOG oDlg TITLE STR0056 FROM 0, 0 TO 240, 500 PIXEL //###"Escolha as Empresas que serão Atualizadas"
		
			@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER " ", STR0061, STR0039, STR0060, STR0032 ; //"Recno"###"Cod Empresa"###"Cod Filial"###"Empresa /Filial"
				SIZE 230,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt, 1] := !aRecnoSM0[oLbx:nAt, 1], oLbx:Refresh())
			oLbx:SetArray( aRecnoSM0 )
			oLbx:bLine := {|| {Iif(aRecnoSM0[oLbx:nAt, 1], oOk, oNo), aRecnoSM0[oLbx:nAt, 2],;
						aRecnoSM0[oLbx:nAt, 3], aRecnoSM0[oLbx:nAt, 4],	aRecnoSM0[oLbx:nAt, 5]}}
			
			//Para marcar e desmarcar todos
			@ 110,10 CHECKBOX oChk VAR lChk PROMPT STR0037 SIZE 60, 007 PIXEL OF oDlg ; //"Marca/Desmarca"
				ON CLICK( aEval(aRecnoSM0, {|x| x[1] := lChk} ) ,oLbx:Refresh() )
			
			DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval( bCode ) ENABLE OF oDlg
			
		ACTIVATE MSDIALOG oDlg CENTER
	Endif
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXProc
Funcao de processamento da gravacao dos arquivos

@protected
@author      Marcia Junko
@version     P11 
@since       14/09/2015
/*/
//-------------------------------------------------------------------------------------	
Static Function BIXProc( lEnd, aRecnoSM0, lOpen )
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
			SM0->(dbGoto(aRecnoSM0[nI, 2]))
			RpcSetType(2)
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
			lMsFinalAuto := .F.
			cTexto += Replicate("=", 120) + CHR(13) + CHR(10) 
			cTexto += STR0021 + SM0->M0_CODIGO + " " + SM0->M0_NOME + CHR(13) + CHR(10) //"Empresa : "
			cTexto += " " + CHR(13) + CHR(10)

			//Atualiza SIX
			IncProc(STR0043) //"Atualizando SIX - Dicionário de Índices..."
			cTexto += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto += STR0044 + CHR(13) + CHR(10) //"SIX - Dicionário de Índices"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIXAtuSIX()
			
			//Atualiza SX2                                                               |
			IncProc(STR0042) //"Atualizando SX2 - Dicionário de Arquivos..."
			cTexto += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto += STR0053 + CHR(13) + CHR(10) //"SX2 - Dicionário de Arquivos"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIXAtuSX2()
			
			//Atualiza SX3
			IncProc(STR0045)  //"Atualizando SX3 - Dicionário de Campos..."
			cTexto += Replicate("-",120) + CHR(13) + CHR(10)
			cTexto += STR0046 + CHR(13) + CHR(10) //"SX3 - Dicionário de Campos"
			cTexto += " " + CHR(13) + CHR(10)
			cTexto += BIXAtuSX3()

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
			cTexto1 := STR0030 + CHR(13) + CHR(10)  								//"Log da atualizacao "
			cTexto1 += Replicate("-", 120) + CHR(13) + CHR(10)
			cTexto1 += STR0031 + cCompat + CHR(13) + CHR(10)  						//"Compatibilizador: "
			cTexto1 += STR0033 + cRef + CHR(13) + CHR(10)  							//"Referência......: "
			cTexto1 += STR0034 + dtoc(dDatIni) + "  " + cTime  + CHR(13) + CHR(10)  //"Início..........: "
			cTexto1 += STR0035 + dtoc(date())  + "  " + time() + CHR(13) + CHR(10)  //"Fim.............: "
			cTexto  := cTexto1 + cTexto
			cTexto  += Replicate("-", 120) + CHR(13) + CHR(10)
			cTexto  += STR0036 + CHR(13) + CHR(10) 									//"Fim do processamento"
			
			__cFileLog := MemoWrite(Criatrab( , .F.) + ".LOG", cTexto) //".LOG"
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 7, 15   //6,15 //"Mono AS"
			DEFINE MSDIALOG oDlg TITLE STR0038 From 0, 0 to 420, 680 PIXEL //"Processamento concluído"
				@ 5, 5 GET oMemo VAR cTexto MEMO SIZE 330, 185 OF oDlg PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont := oFont
				
				DEFINE SBUTTON FROM 195, 270 TYPE 13 ACTION ( cFile := cGetFile(cMask, ""), If( cFile = "", .T., MemoWrite( cFile, cTexto) ) ) ENABLE OF oDlg PIXEL
				DEFINE SBUTTON FROM 195, 300 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL
			ACTIVATE MSDIALOG oDlg CENTER
		Endif
	Endif
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXAtuSIX
Alteração SIX 

@protected
@author      Marcia Junko
@version     P11 
@since       14/09/2015
/*/
//-------------------------------------------------------------------------------------
Static Function BIXAtuSIX()

	Local cTexto    := ''
	Local aSix      := {}
	Local aEstrut   := {}
	Local i         := 0
	Local j         := 0
	Local xConteudo
	
	aEstrut:= {"INDICE", "ORDEM", "CHAVE", "DESCRICAO", "DESCSPA", "DESCENG", "PROPRI", "SHOWPESQ"}

	aAdd( aSix, {'HYE', '1', 'HYE_FILIAL+HYE_NATFIN', 'Natureza Financeira', 'Modalidad Financiera', 'Financial Nature'})
	aAdd( aSix, {'HYF', '1', 'HYF_FILIAL+HYF_LINPRO+HYF_ISTCIA+HYF_EMPRES+HYF_UNDNEG+HYF_ESTABL+DTOS(HYF_DATA)+HYF_BCO+HYF_MOEDA', 'Linha Prod + Instância + Empresa + Unid Negocio + Estabelecime + Data + Banco + Moeda', 'Linea Prod. + Instancia + Empresa + Unid Negocio + Estabelecim. + Fecha + Banco + Moneda', 'Product Line + Instance + Company + Business Un + Establishmen + Date + Bank + Currency'})
	aAdd( aSix, {'HYG', '1', 'HYG_FILIAL+HYG_LINPRO+HYG_ISTCIA+HYG_EMPRES+HYG_UNDNEG+HYG_ESTABL+HYG_NATFIN+HYG_MOEDA+DTOS(HYG_DATA)', 'Linha Produt + Instância + Empresa + Unid Negocio + Estabelecime + Natureza Fin + Moeda + Data', 'Linea Produt + Instancia + Empresa + Unid.Negocio + Estabelecim. + Modal. Fin. + Moneda + Data', 'Product Line + Instance + Company + Business Un + Establishment + Financial Na + Currency + Date'})

	dbSelectArea("SIX")
	SIX->(DbSetOrder(1))

	For i:= 1 To Len(aSIX)
		If !Empty(aSIX[i,1])
			//==========================================================
			// Apaga os registros, caso existam pois podem estar  
			// desatualizados
			//==========================================================
			SIX->(DBGoTop())
			SIX->(MsSeek(aSIX[i,1]+aSIX[i,2]))
			While SIX->( !eof() ) .And. SIX->INDICE == aSIX[i,1]
				RecLock( "SIX", .F. )
				SIX->( dbDelete() )
				SIX->( msUnlock() )
				SIX->( dbSkip() )
			end

			//==========================================================
			// Inclui os novos registros
			//==========================================================
			SIX->(RecLock("SIX",.T.))
			cTexto += STR0055 + " " + UPPER(Alltrim(aSIX[i,3])) + CHR(13) + CHR(10) //'Foi incluído o indice"'
		
			For j := 1 To Len(aEstrut)
				If FieldPos(aEstrut[j]) > 0
					
					if (AllTrim(aEstrut[j]) == "PROPRI")
						xConteudo := 'S'
					ElseIf (AllTrim(aEstrut[j]) == "SHOWPESQ")
						xConteudo := 'N'
					Else
						xConteudo := aSIX[i, j]
					endif
					
					//=================================================
					// Grava o conteúdo no registro correspondente
					//=================================================
					FieldPut( FieldPos( aEstrut[j] ), xConteudo )
				EndIf
			Next			

			SIX->(MsUnLock())
		EndIf
	Next

Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXAtuSX2
Alteração SX2 

@protected
@author      Marcia Junko
@version     P11 
@since       14/09/2015
/*/
//-------------------------------------------------------------------------------------
Static Function BIXAtuSX2()
	Local aSX2   := {}
	Local aEstrut:= {}
	Local i      := 0
	Local j      := 0
	Local cTexto := '' 
	Local xConteudo

	aEstrut:= { "X2_CHAVE", "X2_ARQUIVO", "X2_NOME", "X2_NOMESPA", "X2_NOMEENG", "X2_UNICO", "X2_MODO", "X2_MODOEMP", "X2_MODOUN", "X2_PYME"}

	aAdd( aSX2, {'HYE', 'HYE'+cEmpAnt+'0', 'Natureza Financeira', 'Modalidad Financiera', 'Financial Nature', 'HYE_FILIAL+HYE_NATFIN'})
	aAdd( aSX2, {'HYF', 'HYF'+cEmpAnt+'0', 'Fato Saldos Bancários', 'Hecho Saldos Bancarios', 'Bank Balances Fact', 'HYF_FILIAL+HYF_LINPRO+HYF_ISTCIA+HYF_EMPRES+HYF_UNDNEG+HYF_ESTABL+DTOS(HYF_DATA)+HYF_BCO+HYF_MOEDA'})
	aAdd( aSX2, {'HYG', 'HYG'+cEmpAnt+'0', 'Fato Mov. Financeiras Orçadas', 'Hecho Mov. Financ. Presupues.', 'Financial Nature', 'HYG_FILIAL+HYG_LINPRO+HYG_ISTCIA+HYG_EMPRES+HYG_UNDNEG+HYG_ESTABL+HYG_NATFIN+HYG_MOEDA+DTOS(HYG_DATA)'})

	dbSelectArea("SX2")
	SX2->(DbSetOrder(1))
	
	For i := 1 To Len(aSX2)
		If !Empty(aSX2[i][1])
			//==========================================================
			// Apaga os registros, caso existam pois podem estar  
			// desatualizados
			//==========================================================
			SX2->(DBGoTop())
			SX2->(MsSeek(aSX2[i][1]))
			While SX2->( !eof() ) .And. SX2->X2_CHAVE == aSX2[i,1]
				RecLock( "SX2", .F. )
				SX2->( dbDelete() )
				SX2->( msUnlock() )
				SX2->( dbSkip() )
			end

			//==========================================================
			// Inclui os novos registros
			//==========================================================
			cTexto += STR0002 + " " + aSX2[i][1] + CHR(13) + CHR(10)  //'Foi incluída a tabela
			SX2->(RecLock("SX2", .T.))

			For j := 1 To Len(aEstrut)
				If Alltrim(aEstrut[j]) == "X2_PYME"
					xConteudo := "S"
				ElseIf "X2_MODO" $ Alltrim(aEstrut[j])
					xConteudo := "C"
				Else
					xConteudo := aSX2[i, j]	
				EndIf
				
				FieldPut(FieldPos(aEstrut[j]), xConteudo)
			Next
			
			SX2->(MsUnLock())
		EndIf
	Next
Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXAtuSX3
Alteração SX3 

@protected
@author      Marcia Junko
@version     P11 
@since       14/09/2015
/*/
//-------------------------------------------------------------------------------------
Static Function BIXAtuSX3()
	Local aSX3			:= {}
	Local aEstrut       := {}
	Local i             := 0
	Local j             := 0
	Local lAlteraSX3    := .F.
	Local cTexto        := ''
	Local aCampos		:= {}
	Local nI			:= 0

	aEstrut := { "X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO", "X3_TIPO", "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO", "X3_TITSPA", "X3_TITENG",;
			"X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", "X3_PICTURE", "X3_VALID", "X3_USADO", "X3_RELACAO", "X3_F3", "X3_NIVEL"  ,;
			"X3_RESERV", "X3_CHECK", "X3_TRIGGER", "X3_PROPRI", "X3_BROWSE", "X3_VISUAL", "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER",;
			"X3_CBOX", "X3_CBOXSPA", "X3_CBOXENG", "X3_PICTVAR", "X3_WHEN", "X3_INIBRW", "X3_GRPSXG", "X3_FOLDER", "X3_PYME"}

	Aadd( aCampos, {'HLL', '36', 'HLL_NATFIN', 'C', 32, 0, 'Natureza Fin', 'Modal. Fin.', 'Financial Na', 'Natureza Financeira', 'Modalidad Financiera', 'Financial Nature', ''})
	Aadd( aCampos, {'HLJ', '39', 'HLJ_NATFIN', 'C', 32, 0, 'Natureza Fin', 'Modal. Fin.', 'Financial Na', 'Natureza Financeira', 'Modalidad Financiera', 'Financial Nature', ''})
	Aadd( aCampos, {'HLE', '36', 'HLE_NATFIN', 'C', 32, 0, 'Natureza Fin', 'Modal. Fin.', 'Financial Na', 'Natureza Financeira', 'Modalidad Financiera', 'Financial Nature', ''})
	Aadd( aCampos, {'HLK', '34', 'HLK_NATFIN', 'C', 32, 0, 'Natureza Fin', 'Modal. Fin.', 'Financial Na', 'Natureza Financeira', 'Modalidad Financiera', 'Financial Nature', ''})
	Aadd( aCampos, {'HLI', '36', 'HLI_NATFIN', 'C', 32, 0, 'Natureza Fin', 'Modal. Fin.', 'Financial Na', 'Natureza Financeira', 'Modalidad Financiera', 'Financial Nature', ''})
	Aadd( aCampos, {'HLD', '33', 'HLD_NATFIN', 'C', 32, 0, 'Natureza Fin', 'Modal. Fin.', 'Financial Na', 'Natureza Financeira', 'Modalidad Financiera', 'Financial Nature', ''})
	
	Aadd( aCampos, {'HYE', '01', 'HYE_ISTCIA', 	'C', 2, 	0,  'Instância', 'Instancia', 'Instance', 'Instância', 'Instancia', 'Instance', '' })    
	Aadd( aCampos, {'HYE', '02', 'HYE_LINPRO', 	'C', 2, 	0,  'Linha Prod', 'Linea prod.', 'Product Line', 'Linha de Produto', 'Linea de producto', 'Product Line', '' })
	Aadd( aCampos, {'HYE', '03', 'HYE_GRPEMP', 	'C', 10, 	0, 'Cod Grp Empr', 'Cod.Grp.Empr', 'Comp Gr Code', 'Grupo de Empresa - Código', 'Grupo de Empresa - Codigo', 'Company Group - Code', ''})	               	   
	Aadd( aCampos, {'HYE', '04', 'HYE_CDUNEG', 	'C', 10, 	0, 'Cod Und Neg', 'Cod.Und.Neg', 'Bus Unit Cod', 'Unidade de Negócio - Códi', 'Unidad de Negocio - Cod.', 'Business Unit -Code', ''})	               	   
	Aadd( aCampos, {'HYE', '05', 'HYE_CDEMPR', 	'C', 10, 	0, 'Empresa', 'Empresa ', 'Company', 'Empresa - Código', 'Empresa - Codigo', 'Company - Code', ''})	               	   
	Aadd( aCampos, {'HYE', '06', 'HYE_FILIAL', 	'C', 2, 	0,  'Filial', 'Sucursal', 'Branch', 'Filial', 'Sucursal', 'Branch', '' })
	Aadd( aCampos, {'HYE', '07', 'HYE_NATFIN', 	'C', 32, 	0, 'Natureza Fin', 'Modal. Fin.', 'Financial Na', 'Natureza Financeira', 'Modalidad Financiera', 'Financial Nature', ''})	               	   
	Aadd( aCampos, {'HYE', '08', 'HYE_CODIGO', 	'C', 20, 	0, 'Codigo', 'Codigo', 'Code', 'Código', 'Codigo', 'Code', ''})	               	   
	Aadd( aCampos, {'HYE', '09', 'HYE_NATPAI', 	'C', 32, 	0, 'Natureza Pai', 'Modal Princ', 'Parent Nat.', 'Natureza Pai', 'Modal Principal', 'Parent Nature', ''})	               	   
	Aadd( aCampos, {'HYE', '10', 'HYE_CODPAI', 	'C', 20, 	0, 'Codigo Pai'  , 'Codigo Princ', 'Parent Code', 'Codigo Pai'  , 'Codigo Principal', 'Parent Code', ''})	               	   
	Aadd( aCampos, {'HYE', '11', 'HYE_DESC', 	'C', 50, 	0, 'Descrição', 'Descripcion', 'Description', 'Descrição', 'Descripcion', 'Description', ''})	               	   
	Aadd( aCampos, {'HYE', '12', 'HYE_LIVRE0', 	'C', 50, 	0, 'Livre 0', 'Libre 0', 'Free 0', 'Livre 0', 'Libre 0', 'Free 0', ''})	               	   
	Aadd( aCampos, {'HYE', '13', 'HYE_LIVRE1', 	'C', 50, 	0, 'Livre 1', 'Libre 1', 'Free 1', 'Livre 1', 'Libre 1', 'Free 1', ''})	               	   
	Aadd( aCampos, {'HYE', '14', 'HYE_LIVRE2', 	'C', 50, 	0, 'Livre 2', 'Libre 2', 'Free 2', 'Livre 2', 'Libre 2', 'Free 2', ''})	               	   
	Aadd( aCampos, {'HYE', '15', 'HYE_LIVRE3', 	'C', 50, 	0, 'Livre 3', 'Libre 3', 'Free 3', 'Livre 3', 'Libre 3', 'Free 3', ''})	               	   
	Aadd( aCampos, {'HYE', '16', 'HYE_LIVRE4', 	'C', 50, 	0, 'Livre 4', 'Libre 4', 'Free 4', 'Livre 4', 'Libre 4', 'Free 4', ''})	               	   
	Aadd( aCampos, {'HYE', '17', 'HYE_LIVRE5', 	'C', 50, 	0, 'Livre 5', 'Libre 5', 'Free 5', 'Livre 5', 'Libre 5', 'Free 5', ''})	               	   
	Aadd( aCampos, {'HYE', '18', 'HYE_LIVRE6', 	'C', 50, 	0, 'Livre 6', 'Libre 6', 'Free 6', 'Livre 6', 'Libre 6', 'Free 6', ''})	               	   
	Aadd( aCampos, {'HYE', '19', 'HYE_LIVRE7', 	'C', 50, 	0, 'Livre 7', 'Libre 7', 'Free 7', 'Livre 7', 'Libre 7', 'Free 7', ''})	               	   
	Aadd( aCampos, {'HYE', '20', 'HYE_LIVRE8', 	'C', 50, 	0, 'Livre 8', 'Libre 8', 'Free 8', 'Livre 8', 'Libre 8', 'Free 8', ''})	               	   
	Aadd( aCampos, {'HYE', '21', 'HYE_LIVRE9', 	'C', 50, 	0, 'Livre 9', 'Libre 9', 'Free 9', 'Livre 9', 'Libre 9', 'Free 9', ''})	               	   

	Aadd( aCampos, {'HYF', '01', 'HYF_LINPRO', 	'C', 2, 	0,  'Linha Prod', 'Linea prod.', 'Product Line', 'Linha de Produto', 'Linea de producto', 'Product Line', '' })
	Aadd( aCampos, {'HYF', '02', 'HYF_ISTCIA', 	'C', 2, 	0,  'Instância', 'Instancia', 'Instance', 'Instância', 'Instancia', 'Instance', '' })    
	Aadd( aCampos, {'HYF', '03', 'HYF_EMPRES', 	'C', 32, 	0,  'Empresa', 'Empresa', 'Company', 'Empresa', 'Empresa', 'Company ', '' })
	Aadd( aCampos, {'HYF', '04', 'HYF_FILIAL', 	'C', 2, 	0,  'Filial', 'Sucursal', 'Branch', 'Filial', 'Sucursal', 'Branch', '' })
	Aadd( aCampos, {'HYF', '05', 'HYF_ESTABL', 	'C', 32, 	0,  'Estabelecime', 'Establecim.', 'Establishmen', 'Estabelecimento', 'Establecimiento', 'Establishment', '' })
	Aadd( aCampos, {'HYF', '06', 'HYF_UNDNEG', 	'C', 32, 	0,  'Unid Negocio', 'Unid.Negocio', 'Business Un', 'Unidade de Negócio', 'Unidad de negocio', 'Business Unit', '' })
	Aadd( aCampos, {'HYF', '07', 'HYF_DATA', 	'D', 8, 	0, 'Data', 'Fecha', 'Date', 'Data do Saldo', 'Fecha del Saldo', 'Balance Date', ''})	               	   
	Aadd( aCampos, {'HYF', '08', 'HYF_BCO', 	'C', 32, 	0, 'Banco', 'Banco', 'Bank', 'Banco', 'Banco', 'Bank', ''})	               	   
	Aadd( aCampos, {'HYF', '09', 'HYF_MOEDA', 	'C', 32, 	0, 'Moeda', 'Moneda', 'Currency', 'Moeda', 'Moneda', 'Currency', ''})	               	   
	Aadd( aCampos, {'HYF', '10', 'HYF_VALOR', 	'N', 15, 	2, 'Valor Saldo', 'Valor Saldo', 'Blc. Value', 'Valor do Saldo', 'Valor del Saldo', 'Balance Value', '@E 999,999,999,999.99'})	               	   
	Aadd( aCampos, {'HYF', '11', 'HYF_DTEXTR', 	'D', 8, 	0, 'Dt. Extração', 'Fecha Ext.', 'Extract Date', 'Data da Extração', 'Fecha de Extraccion', 'Extraction Date', ''})
	Aadd( aCampos, {'HYF', '12', 'HYF_LIVRE0', 	'N', 16, 	4, 'Livre 0', 'Libre 0', 'Free 0', 'Livre 0', 'Libre 0', 'Free 0', ''})	               	   
	Aadd( aCampos, {'HYF', '13', 'HYF_LIVRE1', 	'N', 16, 	4, 'Livre 1', 'Libre 1', 'Free 1', 'Livre 1', 'Libre 1', 'Free 1', ''})	               	   
	Aadd( aCampos, {'HYF', '14', 'HYF_LIVRE2', 	'N', 16, 	4, 'Livre 2', 'Libre 2', 'Free 2', 'Livre 2', 'Libre 2', 'Free 2', ''})	               	   
	Aadd( aCampos, {'HYF', '15', 'HYF_LIVRE3', 	'N', 16, 	4, 'Livre 3', 'Libre 3', 'Free 3', 'Livre 3', 'Libre 3', 'Free 3', ''})	               	   
	Aadd( aCampos, {'HYF', '16', 'HYF_LIVRE4', 	'N', 16, 	4, 'Livre 4', 'Libre 4', 'Free 4', 'Livre 4', 'Libre 4', 'Free 4', ''})	               	   
	Aadd( aCampos, {'HYF', '17', 'HYF_LIVRE5', 	'D', 8, 	0, 'Livre 5', 'Libre 5', 'Free 5', 'Livre 5', 'Libre 5', 'Free 5', ''})	               	   
	Aadd( aCampos, {'HYF', '18', 'HYF_LIVRE6', 	'D', 8, 	0, 'Livre 6', 'Libre 6', 'Free 6', 'Livre 6', 'Libre 6', 'Free 6', ''})	               	   
	Aadd( aCampos, {'HYF', '19', 'HYF_LIVRE7', 	'D', 8, 	0, 'Livre 7', 'Libre 7', 'Free 7', 'Livre 7', 'Libre 7', 'Free 7', ''})	               	   
	Aadd( aCampos, {'HYF', '20', 'HYF_LIVRE8', 	'C', 50, 	0, 'Livre 8', 'Libre 8', 'Free 8', 'Livre 8', 'Libre 8', 'Free 8', ''})	               	   
	Aadd( aCampos, {'HYF', '21', 'HYF_LIVRE9', 	'C', 50, 	0, 'Livre 9', 'Libre 9', 'Free 9', 'Livre 9', 'Libre 9', 'Free 9', ''})	               	   
	
	Aadd( aCampos, {'HYG', '01', 'HYG_LINPRO', 	'C', 2, 	0, 'Linha Prod', 'Linea prod.', 'Product Line', 'Linha de Produto', 'Linea de producto', 'Product Line', '' })
	Aadd( aCampos, {'HYG', '02', 'HYG_ISTCIA', 	'C', 2, 	0, 'Instância', 'Instancia', 'Instance', 'Instância', 'Instancia', 'Instance', '' })    
	Aadd( aCampos, {'HYG', '03', 'HYG_EMPRES', 	'C', 32, 	0, 'Empresa', 'Empresa', 'Company', 'Empresa', 'Empresa', 'Company ', '' })
	Aadd( aCampos, {'HYG', '04', 'HYG_FILIAL', 	'C', 2, 	0, 'Filial', 'Sucursal', 'Branch', 'Filial', 'Sucursal', 'Branch', '' })
	Aadd( aCampos, {'HYG', '05', 'HYG_ESTABL', 	'C', 32, 	0, 'Estabelecime', 'Establecim.', 'Establishmen', 'Estabelecimento', 'Establecimiento', 'Establishment', '' })
	Aadd( aCampos, {'HYG', '06', 'HYG_UNDNEG', 	'C', 32, 	0, 'Unid Negocio', 'Unid.Negocio', 'Business Un', 'Unidade de Negócio', 'Unidad de negocio', 'Business Unit', '' })
	Aadd( aCampos, {'HYG', '07', 'HYG_NATFIN', 	'C', 32, 	0, 'Natureza Fin', 'Modal. Fin.', 'Financial Na', 'Natureza Financeira', 'Modalidad Financiera', 'Financial Nature', ''})
	Aadd( aCampos, {'HYG', '08', 'HYG_MOEDA', 	'C', 32, 	0, 'Moeda', 'Moneda', 'Currency', 'Moeda', 'Moneda', 'Currency', ''})	               	   
	Aadd( aCampos, {'HYG', '09', 'HYG_DATA', 	'D', 8, 	0, 'Data', 'Fecha', 'Date', 'Data do Orçamento', 'Fecha del Presupuestos', 'Balance Date', ''})	               	   
	Aadd( aCampos, {'HYG', '10', 'HYG_VALOR', 	'N', 15, 	2, 'Vl Orçado', 'Vl Presup', 'Budget Vl', 'Vl Orçado', 'Vl Presupuestado', 'Budgeted Vl', '@E 999,999,999,999.99'})	               	   
	Aadd( aCampos, {'HYG', '11', 'HYG_LIVRE0', 	'N', 16, 	4, 'Livre 0', 'Libre 0', 'Free 0', 'Livre 0', 'Libre 0', 'Free 0', ''})	               	   
	Aadd( aCampos, {'HYG', '12', 'HYG_LIVRE1', 	'N', 16, 	4, 'Livre 1', 'Libre 1', 'Free 1', 'Livre 1', 'Libre 1', 'Free 1', ''})	               	   
	Aadd( aCampos, {'HYG', '13', 'HYG_LIVRE2', 	'N', 16, 	4, 'Livre 2', 'Libre 2', 'Free 2', 'Livre 2', 'Libre 2', 'Free 2', ''})	               	   
	Aadd( aCampos, {'HYG', '14', 'HYG_LIVRE3', 	'N', 16, 	4, 'Livre 3', 'Libre 3', 'Free 3', 'Livre 3', 'Libre 3', 'Free 3', ''})	               	   
	Aadd( aCampos, {'HYG', '15', 'HYG_LIVRE4', 	'N', 16, 	4, 'Livre 4', 'Libre 4', 'Free 4', 'Livre 4', 'Libre 4', 'Free 4', ''})	               	   
	Aadd( aCampos, {'HYG', '16', 'HYG_LIVRE5', 	'D', 8, 	0, 'Livre 5', 'Libre 5', 'Free 5', 'Livre 5', 'Libre 5', 'Free 5', ''})	               	   
	Aadd( aCampos, {'HYG', '17', 'HYG_LIVRE6', 	'D', 8, 	0, 'Livre 6', 'Libre 6', 'Free 6', 'Livre 6', 'Libre 6', 'Free 6', ''})	               	   
	Aadd( aCampos, {'HYG', '18', 'HYG_LIVRE7', 	'D', 8, 	0, 'Livre 7', 'Libre 7', 'Free 7', 'Livre 7', 'Libre 7', 'Free 7', ''})	               	   
	Aadd( aCampos, {'HYG', '19', 'HYG_LIVRE8', 	'C', 50, 	0, 'Livre 8', 'Libre 8', 'Free 8', 'Livre 8', 'Libre 8', 'Free 8', ''})	               	   
	Aadd( aCampos, {'HYG', '20', 'HYG_LIVRE9', 	'C', 50, 	0, 'Livre 9', 'Libre 9', 'Free 9', 'Livre 9', 'Libre 9', 'Free 9', ''})	               	   
	
	For nI := 1 to len(aCampos)
		aAdd( aSX3, { ;
			aCampos[nI][1]											, ; //X3_ARQUIVO
			aCampos[nI][2]											, ; //X3_ORDEM
			aCampos[nI][3]											, ; //X3_CAMPO
			aCampos[nI][4]											, ; //X3_TIPO
			aCampos[nI][5]											, ; //X3_TAMANHO
			aCampos[nI][6]											, ; //X3_DECIMAL
			aCampos[nI][7]											, ; //X3_TITULO
			aCampos[nI][8]											, ; //X3_TITSPA
			aCampos[nI][9]		 									, ; //X3_TITENG
			aCampos[nI][10]											, ; //X3_DESCRIC
			aCampos[nI][11]											, ; //X3_DESCSPA
			aCampos[nI][12]											, ; //X3_DESCENG
			aCampos[nI][13]											, ; //X3_PICTURE
			''														, ; //X3_VALID
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
			''														, ; //X3_RELACAO
			''														, ; //X3_F3
			1														, ; //X3_NIVEL
			Chr(128) + Chr(128)										, ; //X3_RESERV
			''														, ; //X3_CHECK
			''														, ; //X3_TRIGGER
			'S'														, ; //X3_PROPRI
			''														, ; //X3_BROWSE
			''														, ; //X3_VISUAL
			''														, ; //X3_CONTEXT
			''														, ; //X3_OBRIGAT
			''														, ; //X3_VLDUSER
			''														, ; //X3_CBOX
			''														, ; //X3_CBOXSPA
			''														, ; //X3_CBOXENG
			''														, ; //X3_PICTVAR
			''														, ; //X3_WHEN
			''														, ; //X3_INIBRW
			''														, ; //X3_GRPSXG
			''														, ; //X3_FOLDER
			'S'														} ) //X3_PYME
	Next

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

			For j := 1 To Len(aSX3[i])
				If FieldPos(aEstrut[j]) > 0 .And. aSX3[i, j] != NIL .And.;
					((lAlteraSX3 .and. !(AllTrim(aEstrut[j]) $ "X3_ORDEM|X3_VLDUSER|X3_FOLDER|X3_WHEN")) .or. !lAlteraSX3)

					if ("_FILIAL_" $ (aSX3[i, 3] + "_")) .and. (AllTrim(aEstrut[j]) == "X3_TAMANHO")
						aSX3[i, j] := fwSizeFilial()
					endif
					
					FieldPut( FieldPos( aEstrut[j] ), aSX3[i, j] )
				EndIf
			Next

			SX3->(MsUnLock())

			IncProc(STR0058) //"Atualizando Campos..."
		EndIf
	Next
Return cTexto

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0Ex
Efetua a abertura do SM0 exclusivo

@protected
@author      Marcia Junko
@version     P11 
@since       14/09/2015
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
		Aviso( STR0023, STR0040, { STR0052 } , 2 )  //###"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"###"Ok"
	EndIf
Return lOpen