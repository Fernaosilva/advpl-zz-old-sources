#INCLUDE "UPDBI_01.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} UPDBIX09
Compatibilizador para liberação do extrator para o MI

@author      Márcia Junko
@version     P11 
@since       03/12/2014
/*/
//-------------------------------------------------------------------------------------
Main Function UPDBIX09()
	Local nOpca			:= 0
	Local aSays			:= {}
	Local aButtons 		:= {}
	Local aRecnoSM0		:= {}
	Local lOpen			:= .F.
	Local lOkEmp		:= .F.
	Local nI

	Private cMessage
	Private aREOPEN		:= {}
	Private oMainWnd
	Private cCadastro	:= STR0001 //"Compatibilizador de Atualizações"
	Private cCompat		:= "UPDBIX09"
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
@author      Márcia Junko
@version     P11 
@since       03/12/2014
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
@author      Márcia Junko
@version     P11 
@since       03/12/2014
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
@author      Márcia Junko
@version     P11 
@since       03/12/2014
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

	aAdd( aSIX, {'HHA', '1', 'HHA_FILIAL+HHA_EMPRES+HHA_FAMMAT+HHA_CFOP+HHA_MICREG+HHA_GRPCLI', 'Empresa + Familia Mate + CFOP + Microrregião + Grp Cliente', 'Empresa + Familia mat. + CFOP + Microrregion + Grp.Cliente', 'Company + Mat. Family + CFOP + Micro-regio + Customer Gro'})
	aAdd( aSIX, {'HHB', '1', 'HHB_FILIAL+HHB_EMPRES+HHB_NATOPR+HHB_CFOP+HHB_TRANSP+HHB_ITEM', 'Empresa + Nt Operacao + CFOP + Transportado + Item', 'Empresa + Mod.Operac. + CFOP + Transportado + Item', 'Company + Oper. Class + CFOP + Carrier + Item'})	
	aAdd( aSIX, {'HHW', '1', 'HHW_FILIAL+HHW_UNITEM', 'Uni Med Item', 'Un.Med.Item', 'Item UM'})		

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
@author      Márcia Junko
@version     P11 
@since       03/12/2014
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

	aAdd( aSX2, {'HHA', 'HHA'+cEmpAnt+'0', 'Tabela Fato Remito', 'Tabla hecho Remito', 'Packing Slip Fact Table', 'HHA_FILIAL+HHA_FAMMAT+HHA_CFOP+HHA_MICREG+HHA_GRPCLI+HHA_TRARED+HHA_TABPCO+HHA_CANALV+HHA_ROTA+HHA_NATOPR+HHA_MOEDA+HHA_REGIAO'})
	aAdd( aSX2, {'HHB', 'HHB'+cEmpAnt+'0', 'Tabela Fato Devolução Remito', 'Tabla hecho devoluc. Remito', 'Packing Slip Return Fact Table', 'HHB_FILIAL+HHB_NATOPR+HHB_CFOP+HHB_TRANSP+HHB_ITEM+HHB_FAMCOM+HHB_FAMMAT+HHB_GRPEST+HHB_REPRES+HHB_GRPCLI+HHB_CLIENT+HHB_REGIAO+HHB_MOEDA+HHB_MICREG'})	   	                                                                                                                                                                                                                                                              	                              	                              	
	aAdd( aSX2, {'HHW', 'HHW'+cEmpAnt+'0', 'Unidade Medida do Item', 'Unidad Medida del Item', 'Item Measurement Unit', 'HHW_FILIAL+HHW_UNITEM'})                                                                               		   	                                                                                                                                                                                                                                                              	                              	                              
	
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
@author      Márcia Junko
@version     P11 
@since       03/12/2014
/*/
//-------------------------------------------------------------------------------------
Static Function BIXAtuSX3()
	Local aSX3			:= {}
	Local aEstrut       := {}
	Local i             := 0
	Local j             := 0
	Local cTexto        := ''
	Local cUsado := Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)
	Local cReserv := Chr(128) + Chr(128)
	Local xConteudo		:= Nil
	
	aEstrut := { "X3_ARQUIVO", "X3_ORDEM", "X3_CAMPO", "X3_TIPO", "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO", "X3_TITSPA", "X3_TITENG",;
			"X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", "X3_PICTURE", "X3_USADO","X3_RESERV", "X3_NIVEL", "X3_PROPRI", "X3_PYME" }
		
	Aadd( aSX3, {'HHA', '01', 'HHA_LINPRO', 	'C', 2, 	0,  'Linha Prod', 'Linea prod.', 'Product Line', 'Linha de Produto', 'Linea de producto', 'Product Line', '' })
	Aadd( aSX3, {'HHA', '02', 'HHA_ISTCIA', 	'C', 2, 	0,  'Instância', 'Instancia', 'Instance', 'Instância', 'Instancia', 'Instance', '' })    
	Aadd( aSX3, {'HHA', '03', 'HHA_EMPRES', 	'C', 32, 	0,  'Empresa', 'Empresa', 'Company', 'Empresa', 'Empresa', 'Company' , ''}) 
	Aadd( aSX3, {'HHA', '04', 'HHA_FILIAL', 	'C', 2, 	0,  'Filial', 'Sucursal', 'Branch', 'Filial', 'Sucursal', 'Branch', '' })
	Aadd( aSX3, {'HHA', '05', 'HHA_ESTABL', 	'C', 32, 	0,  'Estabelecime', 'Establecim.', 'Establishmen', 'Estabelecimento', 'Establecimiento', 'Establishment', '' })
	Aadd( aSX3, {'HHA', '06', 'HHA_TABPCO', 	'C', 32, 	0,  'Tab Preco', 'Tab.Precio', 'Price List', 'Tabela de Preco', 'Tabla de precio', 'Price List', '' })
	Aadd( aSX3, {'HHA', '07', 'HHA_CANALV', 	'C', 32, 	0,  'Canal Venda', 'Canal venta', 'Sales Chan.', 'Canal de Venda', 'Canal de venta', 'Sales Channel', '' })
	Aadd( aSX3, {'HHA', '08', 'HHA_ITEM', 		'C', 32, 	0,  'Item', 'Item', 'Item', 'Item', 'Item', 'Item', '' })
	Aadd( aSX3, {'HHA', '09', 'HHA_FAMCOM', 	'C', 32, 	0,  'Familia Come', 'Familia com.', 'Comm Family', 'Familia Comercial', 'Familia comercial', 'Commercial Family', '' })
	Aadd( aSX3, {'HHA', '10', 'HHA_FAMMAT', 	'C', 32, 	0,  'Familia Mate', 'Familia mat.', 'Mat. Family', 'Familia Material', 'Familia material', 'Material Family', '' })
	Aadd( aSX3, {'HHA', '11', 'HHA_GRPEST', 	'C', 32, 	0,  'Grp Est', 'Grp.Stock', 'Stock Group', 'Grupo de Estoque', 'Grupo de stock', 'Stock Group', '' })
	Aadd( aSX3, {'HHA', '12', 'HHA_PRDUTO', 	'C', 32, 	0,  'Produto Come', 'Producto com', 'Comm Prod', 'Produto Comercial', 'Producto comercial', 'Commercial Product', '' }) 
	Aadd( aSX3, {'HHA', '13', 'HHA_REPRES', 	'C', 32, 	0,  'Representant', 'Representant', 'Represent.', 'Representante', 'Representante', 'Representative', '' })
	Aadd( aSX3, {'HHA', '14', 'HHA_TRANSP', 	'C', 32, 	0,  'Transportado', 'Transportado', 'Carrier', 'Transportadora', 'Transportadora', 'Carrier', '' })
	Aadd( aSX3, {'HHA', '15', 'HHA_ROTA', 		'C', 32, 	0,  'Rota', 'Trayecto', 'Route', 'Rota', 'Trayecto', 'Route ', '' })
	Aadd( aSX3, {'HHA', '16', 'HHA_NATOPR', 	'C', 32, 	0,  'Naturz Op', 'Mod.Operac.', 'Oper. Class', 'Natureza de Operação', 'Modalidad de operacion', 'Operation Class' , ''})
	Aadd( aSX3, {'HHA', '17', 'HHA_CFOP', 		'C', 32, 	0,  'CFOP', 'CFOP', 'CFOP', 'CFOP', 'CFOP', 'CFOP' , ''})
	Aadd( aSX3, {'HHA', '18', 'HHA_REGCOM', 	'C', 32, 	0,  'Reg Comercia', 'Reg.Comerc.', 'Commerc Reg.', 'Região Comercial', 'Region comercial', 'Commercial region' , ''})
	Aadd( aSX3, {'HHA', '19', 'HHA_MICREG', 	'C', 32, 	0,  'Microrregião', 'Microrregion', 'Micro-regio', 'Microrregião', 'Microrregion', 'Micro-region', '' })
	Aadd( aSX3, {'HHA', '20', 'HHA_REFER', 		'C', 32, 	0,  'Referência', 'Referencia', 'Reference', 'Referência', 'Referencia', 'Reference', '' })
	Aadd( aSX3, {'HHA', '21', 'HHA_SERNF', 		'C', 8, 	0,  'Sr Nota Fisc', 'Serie Factur', 'Inv. Series', 'Série da Nota Fiscal', 'Serie de la factura', 'Invoice Series' , ''}) 
	Aadd( aSX3, {'HHA', '22', 'HHA_NUMNF', 		'C', 35, 	0,  'Núm NF', 'No.fact.', 'Invoice No', 'Número da Nota Fiscal', 'Numero de la factura', 'Invoice Number', '' })
	Aadd( aSX3, {'HHA', '23', 'HHA_NMITNF', 	'C', 10, 	0,  'Num Item', 'No. Item', 'Item Number', 'Número do Item', 'Numero del item', 'Item Number' , ''})
	Aadd( aSX3, {'HHA', '24', 'HHA_GRPCLI', 	'C', 32, 	0,  'Grp Cliente', 'Grp.Cliente', 'Customer Gro', 'Grupo de Cliente', 'Grupo de cliente', 'Customer Group' , ''}) 
	Aadd( aSX3, {'HHA', '25', 'HHA_CLIENT', 	'C', 32, 	0,  'Cliente', 'Cliente', 'Customer', 'Cliente', 'Cliente', 'Customer' , ''})
	Aadd( aSX3, {'HHA', '26', 'HHA_REGIAO', 	'C', 32, 	0,  'Regiao', 'Region', 'Region', 'Regiao', 'Region', 'Region' , ''})
	Aadd( aSX3, {'HHA', '27', 'HHA_MOEDA', 		'C', 32, 	0,  'Moeda', 'Moneda', 'Currency', 'Moeda', 'Moneda', 'Currency' , ''})
	Aadd( aSX3, {'HHA', '28', 'HHA_CONDPG', 	'C', 32, 	0,  'Cond Pagment', 'Cond.Pago', 'Payment Term', 'Condição de Pagamento', 'Condicion de pago', 'Payment Term' , ''})
	Aadd( aSX3, {'HHA', '29', 'HHA_UNDNEG', 	'C', 32, 	0,  'Und Negocio', 'Und.Negocio', 'Business Un.', 'Unidade de Negócio', 'Unidad de negocio', 'Business Unit' , ''})
	Aadd( aSX3, {'HHA', '30', 'HHA_UNITEM', 	'C', 32, 	0,  'Und Med Item', 'Und.Med.Item', 'It Meas Unit', 'Unidade Medida do Item', 'Unidad medida del item', 'Item Measurement Unit' , ''})
	Aadd( aSX3, {'HHA', '31', 'HHA_REMITO', 	'C', 13, 	0,  'Num Remito', 'No.Remito', 'Remitt Numb', 'Numero do Remito', 'Numero del Remito', 'Remittance Number' , ''})
	Aadd( aSX3, {'HHA', '32', 'HHA_SERREM', 	'C', 3, 	0,  'Serie Remito', 'Serie Remito', 'Remitt Serie', 'Série do Remito', 'Serie del Remito', 'Remittance Series' , ''})
	Aadd( aSX3, {'HHA', '33', 'HHA_ITEREM', 	'C', 4, 	0,  'Item do Remi', 'Item Remito', 'Remit Name', 'Item do Remito', 'Item del remito', 'Remittance Item' , ''})
	Aadd( aSX3, {'HHA', '34', 'HHA_DATA', 		'D', 8, 	0,  'Data Emis NF', 'Fch.Emis.Fac', 'Inv Issue Dt', 'Data da Emissão da NF', 'Fecha emision factura', 'Invoice Issue Date' , ''}) 
	Aadd( aSX3, {'HHA', '35', 'HHA_VFATOT', 	'N', 16, 	2, 	'Vl Tot Fat', 'Val.Tot.Fact', 'Tot inv Vl', 'Vl Faturamento Total', 'Val.Facturacion Total', 'Total Invoicing Vl', '@E 9,999,999,999,999.99' })
	Aadd( aSX3, {'HHA', '36', 'HHA_VCMFAT', 	'N', 16, 	2, 	'Vl Coms Fat', 'Val.Com.Fact', 'Inv Comm Vl', 'Vl Comissão Faturamento', 'Val.Comision facturacion', 'Invoicing Commission Vl', '@E 9,999,999,999,999.99' })
	Aadd( aSX3, {'HHA', '37', 'HHA_VLCSFT', 	'N', 16, 	2, 	'Vl Custo Fat', 'Val.Costo F.', 'Inv Cost Vl', 'Vl Custo Faturamento', 'Val.Costo Facturacion', 'Invoicing Cost Vl', '@E 9,999,999,999,999.99' })
	Aadd( aSX3, {'HHA', '38', 'HHA_VLDESF', 	'N', 16, 	2, 	'Vl Desc Fat', 'Val.Desc.Fac', 'Inv Disc Vl', 'Vl Desconto Faturamento', 'Val.Descuento Facturacion', 'Invoicing Discount Vl', '@E 9,999,999,999,999.99' })
	Aadd( aSX3, {'HHA', '39', 'HHA_VRECFI', 	'N', 16, 	2, 	'Vl Rec Fatur', 'Val.Ing.Fact', 'Inv Res Vl', 'Vl Receita Financeira', 'Val.Ingresos Financieros', 'Financial Income Vl', '@E 9,999,999,999,999.99' })
	Aadd( aSX3, {'HHA', '40', 'HHA_VFRTNF', 	'N', 16, 	2, 	'Vl Frete NF', 'Val.Flete F.', 'Inv Freight', 'Vl Frete NF', 'Val.Flete Fact.', 'Invoice Freight Vl ' , '@E 9,999,999,999,999.99'})
	Aadd( aSX3, {'HHA', '41', 'HHA_VDESPE', 	'N', 16, 	2, 	'Vl Despesas', 'Val.Gastos', 'Expenses Vl', 'Vl Despesas', 'Val.Gastos', 'Expenses Vl ' , '@E 9,999,999,999,999.99'})
	Aadd( aSX3, {'HHA', '42', 'HHA_VFATME', 	'N', 16, 	2, 	'Vl Fat Merca', 'Val.Fact.Mer', 'Goods Inv Vl', 'Vl Faturamento Mercadoria', 'Val.Facturac.Mercaderia', 'Goods Invoicing Vl' , '@E 9,999,999,999,999.99'}) 
	Aadd( aSX3, {'HHA', '43', 'HHA_VFATLQ', 	'N', 16, 	2, 	'Vl Fat Liq', 'Val.Fact.Net', 'Net Inv Vl', 'Vl Faturamento Líquido', 'Val.Facturacion neta', 'Net Invoicing Vl ', '@E 9,999,999,999,999.99'})
	Aadd( aSX3, {'HHA', '44', 'HHA_QFATIT', 	'N', 16, 	4, 	'Qtde Faturad', 'Ctd.Facturad', 'Inv Qty', 'Qtde Faturada Item', 'Ctd. Facturada Item', 'Invoice Item Qty ', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHA', '45', 'HHA_QFATFM', 	'N', 16, 	4, 	'Qnt Fat Fami', 'Ctd.Fact.Fam', 'Fam Inv Qty', 'Qtde Faturada Familia Mat', 'Ctd.Facturada Familia Mat', 'Mat Family Invoiced Qty', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHA', '46', 'HHA_QFATFC', 	'N', 16, 	4, 	'Qnt Fam Come', 'Ctd.Fam.Com', 'Comm Fam Qty', 'Qtde Faturada Familia Com', 'Ctd.Facturada Familia Com', 'Comm Family Invoiced Qty' , '@E 99,999,999,999.9999'})
	Aadd( aSX3, {'HHA', '47', 'HHA_QPDREM', 	'N', 16, 	4, 	'Qtde Pedida', 'Ctd.Pedida', 'Order Qty', 'Qtde Pedida Remito', 'Ctd.Pedida Remito', 'Remitt Order Qty ' , '@E 99,999,999,999.9999', '@E 9,999,999,999,999.99'})
	Aadd( aSX3, {'HHA', '48', 'HHA_VCTCTB', 	'N', 16, 	2, 	'VlCusto Co', 'Val.Costo Co', 'Acc Co Vl', 'VlCusto Contabil', 'Val. Costo Contable', 'Accounting Cost Vl' , '@E 9,999,999,999,999.99'})
	Aadd( aSX3, {'HHA', '49', 'HHA_PEDIDO', 	'C', 12, 	0,  'Num Ped Vend', 'No.Ped.Venta', 'Sales Ord No', 'Número do Pedido de Venda', 'Numero del pedido venta', 'Sales Order Number' , ''}) 
	Aadd( aSX3, {'HHA', '50', 'HHA_FGERDP', 	'C', 1, 	0,  'Item Gera Du', 'Item gen.FC', 'Gen Inv Item', 'Item Gera Duplicata?', '¿Item genera fact.cred.?', 'Generate Invoice Item?' , ''}) 
	Aadd( aSX3, {'HHA', '51', 'HHA_DTSANF', 	'D', 8, 	0, 	'Dt Saida NF', 'Fch.Sal.Fact', 'Inv Exit Dat', 'Data de Saída da Nota Fis', 'Fecha salida factura', 'Invoice Exit Issue Date' , ''})
	Aadd( aSX3, {'HHA', '52', 'HHA_QPRZDP', 	'N', 16, 	4, 	'Qtde Prazo D', 'Ctd.Plz.F', 'Qty Term', 'Qtde Prazo Duplicata', 'Ctd.Plazo Fact.Cred.', 'Invoice Item Qty ', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHA', '53', 'HHA_TPFRET', 	'C', 3, 	0,  'Tipo de Fret', 'Tipo flete', 'Freight Type', 'Tipo de Frete', 'Tipo de flete', 'Freight Type' , ''})
	Aadd( aSX3, {'HHA', '54', 'HHA_TPNOTA', 	'C', 20, 	0,  'Tipo de Nota', 'Tipo factura', 'Invoice Type', 'Tipo de Nota Fiscal', 'Tipo de factura', 'Invoice Type' , ''})
	Aadd( aSX3, {'HHA', '55', 'HHA_QTPESL', 	'N', 16, 	4, 	'Peso Líquido', 'Peso neto', 'Net Weight', 'Peso Líquido', 'Peso neto', 'Net Weight', '@E 99,999,999,999.9999'})
	Aadd( aSX3, {'HHA', '56', 'HHA_QTPESB', 	'N', 16, 	4, 	'Peso Bruto', 'Peso bruto', 'Gross Weight', 'Peso Bruto', 'Peso bruto', 'Gross Weight', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHA', '57', 'HHA_TRARED', 	'C', 32, 	0,  'Transp Redes', 'Transp.Redes', 'Redisp Carri', 'Transportadora Redespacho', 'Transportadora reenvio', 'Redispatch Carrier' , ''}) 
	Aadd( aSX3, {'HHA', '58', 'HHA_FBXEST', 	'C', 1, 	0,  'Item Baixa E', 'Item Baja E', 'Write-off It', 'Item Baixa Estoque?', '¿Item baja stock?', 'Stock Write-off Item?', '' })
	Aadd( aSX3, {'HHA', '59', 'HHA_TPCPIT', 	'C', 20, 	0,  'Tipo de Item', 'Tipo de Item', 'Item Type', 'Tipo de Item da Nota Fisc', 'Tipo de item de la fact.', 'Invoice Item Type' , ''})
	Aadd( aSX3, {'HHA', '60', 'HHA_LIVRE0', 	'N', 16, 	4, 	'Livre 0', 'Libre 0', 'Free 0', 'Livre 0', 'Libre 0', 'Free 0', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHA', '61', 'HHA_LIVRE1', 	'N', 16, 	4, 	'Livre 1', 'Libre 1', 'Free 1', 'Livre 2', 'Libre 2', 'Free 2', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHA', '62', 'HHA_LIVRE2', 	'N', 16, 	4, 	'Livre 2', 'Libre 2', 'Free 2', 'Livre 2', 'Libre 2', 'Free 2', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHA', '63', 'HHA_LIVRE3', 	'N', 16, 	4, 	'Livre 3', 'Libre 3', 'Free 3', 'Livre 3', 'Libre 3', 'Free 3', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHA', '64', 'HHA_LIVRE4', 	'N', 16, 	4, 	'Livre 4', 'Libre 4', 'Free 4', 'Livre 4', 'Libre 4', 'Free 4', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHA', '65', 'HHA_LIVRE5', 	'D', 8, 	0,  'Livre 5', 'Libre 5', 'Free 5', 'Livre 5', 'Libre 5', 'Free 5', ''})
	Aadd( aSX3, {'HHA', '66', 'HHA_LIVRE6', 	'D', 8, 	0,  'Livre 6', 'Libre 6', 'Free 6', 'Livre 6', 'Libre 6', 'Free 6', ''})
	Aadd( aSX3, {'HHA', '67', 'HHA_LIVRE7', 	'D', 8, 	0,  'Livre 7', 'Libre 7', 'Free 7', 'Livre 7', 'Libre 7', 'Free 7', ''})
	Aadd( aSX3, {'HHA', '68', 'HHA_LIVRE8', 	'C', 50, 	0,  'Livre 8', 'Libre 8', 'Free 8', 'Livre 8', 'Libre 8', 'Free 8', ''})
	Aadd( aSX3, {'HHA', '69', 'HHA_LIVRE9', 	'C', 50, 	0,  'Livre 9', 'Libre 9', 'Free 9', 'Livre 9', 'Libre 9', 'Free 9', ''})
	
	Aadd( aSX3, {'HHB', '01', 'HHB_LINPRO', 	'C', 2, 	0,  'Linha de Pro', 'Linea prod.', 'Product Line', 'Linha de Produto', 'Linea de producto', 'Product Line', '' })
	Aadd( aSX3, {'HHB', '02', 'HHB_ISTCIA', 	'C', 2, 	0,  'Instância', 'Instancia', 'Instance', 'Instância', 'Instancia', 'Instance', '' })
	Aadd( aSX3, {'HHB', '03', 'HHB_EMPRES', 	'C', 32, 	0,  'Empresa', 'Empresa', 'Company', 'Empresa', 'Empresa', 'Company ', '' })
	Aadd( aSX3, {'HHB', '04', 'HHB_FILIAL', 	'C', 2, 	0,  'Filial', 'Sucursal', 'Branch', 'Filial', 'Sucursal', 'Branch', '' })
	Aadd( aSX3, {'HHB', '05', 'HHB_ESTABL', 	'C', 32, 	0,  'Estabelecime', 'Establecim.', 'Establishmen', 'Estabelecimento', 'Establecimiento', 'Establishment', '' })
	Aadd( aSX3, {'HHB', '06', 'HHB_NATOPR', 	'C', 32, 	0,  'Nt Operacao', 'Mod.Operac.', 'Oper. Class', 'Natureza de Operação', 'Modalidad de operacion', 'Operation Class', '' })
	Aadd( aSX3, {'HHB', '07', 'HHB_CFOP', 		'C', 32, 	0,  'CFOP', 'CFOP', 'CFOP', 'CFOP', 'CFOP', 'CFOP', '' })
	Aadd( aSX3, {'HHB', '08', 'HHB_ROTA', 		'C', 32, 	0,  'Rota', 'Trayecto', 'Route', 'Rota', 'Trayecto', 'Route', '' }) 
	Aadd( aSX3, {'HHB', '09', 'HHB_TRANSP', 	'C', 32, 	0,  'Transportado', 'Transportado', 'Carrier', 'Transportadora', 'Transportadora', 'Carrier', '' }) 
	Aadd( aSX3, {'HHB', '10', 'HHB_CANALV', 	'C', 32, 	0,  'Canal de Ven', 'Canal venta', 'Sales Chan.', 'Canal de Venda', 'Canal de venta', 'Sales Channel', '' })
	Aadd( aSX3, {'HHB', '11', 'HHB_CONDPG', 	'C', 32, 	0,  'Cond Pagamen', 'Cond.Pago', 'Payment Term', 'Condição de Pagamento', 'Condicion de pago', 'Payment Term', '' })
	Aadd( aSX3, {'HHB', '12', 'HHB_ITEM', 		'C', 32, 	0,  'Item', 'Item', 'Item', 'Item', 'Item', 'Item', '' })
	Aadd( aSX3, {'HHB', '13', 'HHB_FAMCOM', 	'C', 32, 	0,  'Familia Come', 'Fam.Comerc.', 'Comm Family', 'Familia Comercial', 'Familia comercial', 'Commercial Family', '' })
	Aadd( aSX3, {'HHB', '14', 'HHB_FAMMAT', 	'C', 32, 	0,  'Familia Mate', 'Fam.Mat.', 'Mat. Family', 'Familia Material', 'Familia material', 'Material Family', '' })
	Aadd( aSX3, {'HHB', '15', 'HHB_GRPEST', 	'C', 32, 	0,  'Grupo de Est', 'Grupo stock', 'Stock Group', 'Grupo de Estoque', 'Grupo de stock', 'Stock Group', '' })
	Aadd( aSX3, {'HHB', '16', 'HHB_PRDUTO', 	'C', 32, 	0,  'Produto Come', 'Producto com', 'Comm Product', 'Produto Comercial', 'Producto comercial', 'Commercial Product', '' }) 
	Aadd( aSX3, {'HHB', '17', 'HHB_REGCOM', 	'C', 32, 	0,  'Região Comer', 'Region comer', 'Comm Region', 'Região Comercial', 'Region comercial', 'Commercial Reason', '' })
	Aadd( aSX3, {'HHB', '18', 'HHB_MICREG', 	'C', 32, 	0,  'Microrregião', 'Microrregion', 'Micro-region', 'Microrregião', 'Microrregion', 'Micro-regio', '' })
	Aadd( aSX3, {'HHB', '19', 'HHB_REPRES', 	'C', 32, 	0,  'Representant', 'Representant', 'Representati', 'Representante', 'Representante', 'Representative', '' }) 
	Aadd( aSX3, {'HHB', '20', 'HHB_SERDEV', 	'C', 8, 	0,  'Sr Doc Clien', 'Ser.Doc.Clie', 'Cl Doc Serie', 'Série do Documento Client', 'Serie Documento Cliente', 'Client Document Series', '' })
	Aadd( aSX3, {'HHB', '21', 'HHB_NUMDEV', 	'C', 35, 	0,  'Nm Doc Clien', 'No.Doc.Clien', 'Client Dc No', 'Número do Documento Clien', 'Numero documento cliente', 'Client Document Number', '' })
	Aadd( aSX3, {'HHB', '22', 'HHB_SEQDEV', 	'C', 10, 	0,  'Nm Itm Doc', 'No.Itm.Doc.', 'Doc Item Num', 'Número do Item do Documen', 'Numero item documento', 'Document Item Number', '' })
	Aadd( aSX3, {'HHB', '23', 'HHB_SERNF', 		'C', 8, 	0,  'Série da Not', 'Serie Factur', 'Inv Series', 'Série da Nota Fiscal', 'Serie de la factura', 'Invoice Series', '' })
	Aadd( aSX3, {'HHB', '24', 'HHB_NUMNF', 		'C', 35, 	0,  'Número NF', 'No.Factura', 'Inv Number', 'Número da Nota Fiscal', 'Numero de la factura', 'Invoice Number', '' })
	Aadd( aSX3, {'HHB', '25', 'HHB_SEQNF', 		'C', 12, 	0,  'Nm Itm NF', 'No.Itm Fact', 'Inv Item Num', 'Número do Item da Nota Fi', 'Numero del item factura', 'Invoice Item Number', '' })
	Aadd( aSX3, {'HHB', '26', 'HHB_GRPCLI', 	'C', 32, 	0,  'Grupo de Cli', 'Grupo client', 'Client Group', 'Grupo de Cliente', 'Grupo de cliente', 'Client Group', '' })
	Aadd( aSX3, {'HHB', '27', 'HHB_CLIENT', 	'C', 32, 	0,  'Cliente', 'Cliente', 'Customer', 'Cliente', 'Cliente','Customer', '' })
	Aadd( aSX3, {'HHB', '28', 'HHB_REGIAO', 	'C', 32, 	0,  'Regiao', 'Region', 'Region', 'Regiao', 'Region', 'Region', '' })
	Aadd( aSX3, {'HHB', '29', 'HHB_MOEDA', 		'C', 32, 	0,  'Moeda', 'Moneda', 'Currency', 'Moeda', 'Moneda', 'Currency', '' })
	Aadd( aSX3, {'HHB', '30', 'HHB_REFER', 		'C', 32, 	0,  'Referência', 'Referencia', 'Reference', 'Referência', 'Referencia', 'Reference', '' }) 
	Aadd( aSX3, {'HHB', '31', 'HHB_UNDNEG', 	'C', 32, 	0,  'Unid Negocio', 'Unid.Negocio', 'Business Un', 'Unidade de Negócio', 'Unidad de negocio', 'Business Unit', '' })
	Aadd( aSX3, {'HHB', '32', 'HHB_UNITEM', 	'C', 32, 	0,  'Und Med Itm', 'Und.Med.Itm', 'Item Meas Un', 'Unidade Medida do Item', 'Unidad medida del item', 'Item Measurement Unit', '' })
	Aadd( aSX3, {'HHB', '33', 'HHB_REMITO', 	'C', 13, 	0,  'Numero do Re', 'No.Remito', 'Remit Numb', 'Numero do Remito', 'Numero del Remito', 'Remittance Number', '' })
	Aadd( aSX3, {'HHB', '34', 'HHB_SERREM', 	'C', 3, 	0,  'Sr Remito', 'Ser.Remito', 'Remit Series', 'Série do Remito', 'Serie del Remito', 'Remittance Series', '' })
	Aadd( aSX3, {'HHB', '35', 'HHB_ITEREM', 	'C', 4, 	0,  'Itm Remito', 'Itm.Remito', 'Remit Item', 'Item do Remito', 'Item del Remito', 'Remittance Item', '' })
	Aadd( aSX3, {'HHB', '36', 'HHB_DATA', 		'D', 8, 	0,  'Data da Devo', 'Fch.Devoluc.', 'Return Date', 'Data da Devolução', 'Fecha devolucion', 'Return Date', '' }) 
	Aadd( aSX3, {'HHB', '37', 'HHB_QDEVFC', 	'N', 16, 	4, 	'Qnt Dev FC', 'Ctd.Dev.FC', 'Qty Ret FC', 'Qtde Devolvida Família Co', 'Ctd.Devuelta familia com.', 'Qty Returned Family Co', '@E 99,999,999,999.9999' }) 
	Aadd( aSX3, {'HHB', '38', 'HHB_QDEVIT', 	'N', 16, 	4, 	'Qtde Devolvi', 'Ctd.Devuelta', 'Qty Returned', 'Qtde Devolvida Item', 'Ctd. Devuelta item', 'Qty Returned Item', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHB', '39', 'HHB_VDEVTO', 	'N', 16, 	2, 	'Vl Devolução', 'Val.Devoluc.', 'Return Vl', 'Vl Devolução Total', 'Val.Devoluc.Total', 'Total Return Vl', '@E 9,999,999,999,999.99' })
	Aadd( aSX3, {'HHB', '40', 'HHB_QDEVFM', 	'N', 16, 	4, 	'Qnt Dev FM', 'Ctd.Dev.FM', 'Qty Ret FM', 'Qtde Devolvida Familia Ma', 'Ctd.Devuelta familia ma', 'Qty Returned Family Mo', '@E 99,999,999,999.9999' }) 
	Aadd( aSX3, {'HHB', '41', 'HHB_VDESDV', 	'N', 16, 	2, 	'Vl Desconto', 'Val.Descuent', 'Discount Vl', 'Vl Desconto Devolução', 'Val.Descuento Devolucion', 'Return Discount Vl', '@E 9,999,999,999,999.99' }) 
	Aadd( aSX3, {'HHB', '42', 'HHB_VDEVLQ', 	'N', 16, 	2, 	'Vl Dev Liq', 'Val.Dev.Neta', 'Net Return V', 'Vl Devolução Líquida', 'Val.Devolucion Neta', 'Net Return Vl', '@E 9,999,999,999,999.99' })
	Aadd( aSX3, {'HHB', '43', 'HHB_VDEVME', 	'N', 16, 	2, 	'Vl Dev Merc', 'Val.Dev.Merc', 'Goods Ret Vl', 'Vl Devolução Mercadoria', 'Val.Devoluc.Mercaderia', 'Goods Return Vl' , '@E 9,999,999,999,999.99'})
	Aadd( aSX3, {'HHB', '44', 'HHB_VCSTDV', 	'N', 16, 	2, 	'Vl Custo Dev', 'Val.Costo De', 'Ret Cost Vl', 'Vl Custo Devolução', 'Val.Costo Devolucion', 'Return Cost Vl', '@E 9,999,999,999,999.99' })
	Aadd( aSX3, {'HHB', '45', 'HHB_QDVREM', 	'N', 16, 	4, 	'Qnt Dev Remi', 'Ctd.Dev.Rem.', 'Qty Ret Remi', 'Qtde Devolvida Remito', 'Ctd.Devuelta Remito', 'Qty Returned Remittance', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHB', '46', 'HHB_VCTCTB', 	'N', 16, 	2, 	'VlCusto Co', 'Val.Costo C', 'Acc Cost Vl', 'VlCusto Contabil', 'Val.Costo Contable', 'Accounting Cost Vl', '@E 9,999,999,999,999.99' })
	Aadd( aSX3, {'HHB', '47', 'HHB_LIVRE0', 	'N', 16, 	4, 	'Livre 0', 'Libre 0', 'Free 0', 'Livre 0', 'Libre 0', 'Free 0', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHB', '48', 'HHB_LIVRE1', 	'N', 16, 	4, 	'Livre 1', 'Libre 1', 'Free 1', 'Livre 1', 'Libre 1', 'Free 1', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHB', '49', 'HHB_LIVRE2', 	'N', 16, 	4, 	'Livre 2', 'Libre 2', 'Free 2', 'Livre 2', 'Libre 2', 'Free 2', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHB', '50', 'HHB_LIVRE3', 	'N', 16, 	4, 	'Livre 3', 'Libre 3', 'Free 3', 'Livre 3', 'Libre 3', 'Free 3', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHB', '51', 'HHB_LIVRE4', 	'N', 16, 	4, 	'Livre 4', 'Libre 4', 'Free 4', 'Livre 4', 'Libre 4', 'Free 4', '@E 99,999,999,999.9999' })
	Aadd( aSX3, {'HHB', '52', 'HHB_LIVRE5', 	'D', 8, 	0,  'Livre 5', 'Libre 5', 'Free 5', 'Livre 5', 'Libre 5', 'Free 5', ''})
	Aadd( aSX3, {'HHB', '53', 'HHB_LIVRE6', 	'D', 8, 	0,  'Livre 6', 'Libre 6', 'Free 6', 'Livre 6', 'Libre 6', 'Free 6', ''})
	Aadd( aSX3, {'HHB', '54', 'HHB_LIVRE7', 	'D', 8, 	0,  'Livre 7', 'Libre 7', 'Free 7', 'Livre 7', 'Libre 7', 'Free 7', ''})
	Aadd( aSX3, {'HHB', '55', 'HHB_LIVRE8', 	'C', 50,	0,  'Livre 8', 'Libre 8', 'Free 8', 'Livre 8', 'Libre 8', 'Free 8', ''})
	Aadd( aSX3, {'HHB', '56', 'HHB_LIVRE9', 	'C', 50, 	0,  'Livre 9', 'Libre 9', 'Free 9', 'Livre 9', 'Libre 9', 'Free 9', ''})

	Aadd( aSX3, {'HHW', '01', 'HHW_ISTCIA', 	'C',  2, 	0, 'Instancia', 'Instancia', 'Instance ', 'Instancia', 'Instancia', 'Instance', ''})	               	   
	Aadd( aSX3, {'HHW', '02', 'HHW_LINPRO', 	'C',  2, 	0, 'Linha Prod', 'Linea Prod.', 'Prod Line ', 'Linha de Produto', 'Linea de Producto', 'Product Line', ''})	               	   
	Aadd( aSX3, {'HHW', '03', 'HHW_GRPEMP', 	'C', 10, 	0, 'Cod Grp Empr', 'Cod.Grp.Empr', 'Comp Gr Code', 'Grupo de Empresa - Código', 'Grupo de Empresa - Codigo', 'Company Group - Code', ''})	               	   
	Aadd( aSX3, {'HHW', '04', 'HHW_CDUNEG', 	'C', 10, 	0, 'Cod Und Neg', 'Cod.Und.Neg', 'Bus Unit Cod', 'Unidade de Negócio - Códi', 'Unidad de Negocio - Cod.', 'Business Unit -Code', ''})	               	   
	Aadd( aSX3, {'HHW', '05', 'HHW_CDEMPR', 	'C', 10, 	0, 'Empresa', 'Empresa ', 'Company', 'Empresa - Código', 'Empresa - Codigo', 'Company - Code', ''})	               	   
	Aadd( aSX3, {'HHW', '06', 'HHW_FILIAL', 	'C',  2, 	0, 'Filial', 'Sucursal', 'Branch', 'Filial', 'Sucursal', 'Branch', ''})	               	   
	Aadd( aSX3, {'HHW', '07', 'HHW_UNITEM', 	'C', 32, 	0, 'Uni Med Item', 'Un.Med.Item', 'Item UM', 'Unidade Medida Item - PK', 'Unidad Medida Item - PK', 'Item Unit of Measur. - PK', ''})	               	   
	Aadd( aSX3, {'HHW', '08', 'HHW_CODIGO', 	'C',  5, 	0, 'Cod Un Medid', 'Cod.Un.Medid', 'Meas Item Cd', 'Unidade Medida Item - Cód', 'Unidad Medida Item - Cod.', 'Item Meas Unit - Code', ''})	               	   
	Aadd( aSX3, {'HHW', '09', 'HHW_DESC', 		'C', 40, 	0, 'Und Med Item', 'Und.Med.Item', 'Meas Item', 'Unidade Medida Item', 'Unidad Medida Item', 'Item Meas Unit', ''})	               	   
	Aadd( aSX3, {'HHW', '10', 'HHW_DESCAB', 	'C',  9, 	0, 'Un Med Abrev', 'Un.Med.Abrev', 'Abrev Meas U', 'Unidade Medida Item Abrev', 'Unidad Medida Item Abrev', 'Abrev Measur. Item Unit', ''})	               	   
	Aadd( aSX3, {'HHW', '11', 'HHW_LIVRE0', 	'C', 50, 	0, 'Livre0', 'Libre0', 'Free0', 'Livre0', 'Libre0', 'Free0', ''})	               	   
	Aadd( aSX3, {'HHW', '12', 'HHW_LIVRE1', 	'C', 50, 	0, 'Livre1', 'Libre1', 'Free1', 'Livre1', 'Libre1', 'Free1', ''})	               	   
	Aadd( aSX3, {'HHW', '13', 'HHW_LIVRE2', 	'C', 50, 	0, 'Livre2', 'Libre2', 'Free2', 'Livre2', 'Libre2', 'Free2', ''})	               	   
	Aadd( aSX3, {'HHW', '14', 'HHW_LIVRE3', 	'C', 50, 	0, 'Livre3', 'Libre3', 'Free3', 'Livre3', 'Libre3', 'Free3', ''})	               	   
	Aadd( aSX3, {'HHW', '15', 'HHW_LIVRE4', 	'C', 50, 	0, 'Livre4', 'Libre4', 'Free4', 'Livre4', 'Libre4', 'Free4', ''})	             
	Aadd( aSX3, {'HHW', '16', 'HHW_LIVRE5', 	'C', 50, 	0, 'Livre5', 'Libre5', 'Free5', 'Livre5', 'Libre5', 'Free5', ''})	             
	Aadd( aSX3, {'HHW', '17', 'HHW_LIVRE6', 	'C', 50, 	0, 'Livre6', 'Libre6', 'Free6', 'Livre6', 'Libre6', 'Free6', ''})	             
	Aadd( aSX3, {'HHW', '18', 'HHW_LIVRE7', 	'C', 50, 	0, 'Livre7', 'Libre7', 'Free7', 'Livre7', 'Libre7', 'Free7', ''})	             
	Aadd( aSX3, {'HHW', '19', 'HHW_LIVRE8', 	'C', 50, 	0, 'Livre8', 'Libre8', 'Free8', 'Livre8', 'Libre8', 'Free8', ''})	             
	Aadd( aSX3, {'HHW', '20', 'HHW_LIVRE9', 	'C', 50, 	0, 'Livre9', 'Libre9', 'Free9', 'Livre9', 'Libre9', 'Free9', ''})	               	   	
		
	dbSelectArea("SX3")
	SX3->(DbSetOrder(1))
	
	For i := 1 To Len(aSX3)
		If !Empty(aSX3[i][1])	
			//==========================================================
			// Apaga os registros, caso existam pois podem estar  
			// desatualizados
			//==========================================================
			If SX3->X3_ARQUIVO != aSX3[i,1]
				SX3->(DBGoTop())
				SX3->(MsSeek(aSX3[i,1]))
				While SX3->( !eof() ) .And. SX3->X3_ARQUIVO == aSX3[i,1]
					RecLock( "SX3", .F. )
					SX3->( dbDelete() )
					SX3->( msUnlock() )
					SX3->( dbSkip() )
				end
				//cAuxAlias := aSX3[i,1]
			Endif
			
			//==========================================================
			// Inclui os novos registros
			//==========================================================		
			SX3->(RecLock("SX3", .T.))
			cTexto += STR0054 + " " + aSX3[i, 3] + CHR(13) + CHR(10) //'Foi incluído o campo "'

			For j := 1 To Len(aEstrut)
				If FieldPos(aEstrut[j]) > 0 
					if ("_FILIAL_" $ (aSX3[i, 3] + "_")) .and. (AllTrim(aEstrut[j]) == "X3_TAMANHO")
						xConteudo := fwSizeFilial()
					ElseIf (AllTrim(aEstrut[j]) == "X3_USADO")
						xConteudo := cUsado
					ElseIf (AllTrim(aEstrut[j]) == "X3_RESERV")
						xConteudo := cReserv
					ElseIf (AllTrim(aEstrut[j]) == "X3_NIVEL")
						xConteudo := 1
					ElseIf (AllTrim(aEstrut[j]) $ "X3_PROPRI|X3_PYME")
						xConteudo := 'S'
					Else
						xConteudo := aSX3[i, j]
					endif
					
					//=================================================
					// Grava o conteúdo no registro correspondente
					//=================================================
					FieldPut( FieldPos( aEstrut[j] ), xConteudo )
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
@author      Márcia Junko
@version     P11 
@since       03/12/2014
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