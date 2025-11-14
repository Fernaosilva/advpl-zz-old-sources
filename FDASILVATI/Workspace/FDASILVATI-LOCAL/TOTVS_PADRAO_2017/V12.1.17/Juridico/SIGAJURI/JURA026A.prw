#INCLUDE "JURA026A.CH"
#INCLUDE "PROTHEUS.CH"

//Formatação do campo de busca (oGetSearch)
#DEFINE CSSEdit "QLineEdit {" +;
  "border-width: 2px;" +;
  "border: 1px solid #C0C0C0;" +;
  "border-radius: 3px;" +;
  "border-color: #C0C0C0;"  +;
  "font: bold 12px Arial;" +;    
  "}"

//Formatação dos botão Pesquisar
#DEFINE CSSButton "QPushButton {" +; 
      "cursor: pointer; color: rgb(79, 84, 94);" +; 
      "border: 1px solid rgb(216, 216, 216);" +; 
      "border-radius: 3px;" +;
      "background-color: rgb(245, 245, 245);"+;
      "}" +;
      "QPushButton:hover:!pressed {background-color: qlineargradient(x1: 0, y1: 0, x2: 0, y2: 1, stop: 0 rgb(255, 255, 255), stop: 1 rgb(230, 230, 230));}"+;
      "QPushButton:hover:pressed {background-color: qlineargradient(x1: 0, y1: 0, x2: 0, y2: 1, stop: 0 rgb(230, 230, 230), stop: 1 rgb(255, 255, 255));}"

//-------------------------------------------------------------------
/*/{Protheus.doc} J026BasCon
Nova tela de base de conhecimento.

@param cEntidade	- Entidade que tera documento vinculados
@param nOperacao	- Tipo da operação
@param nRecno		- Recno do registro posicionado referente a entidade

@author Rafael Tenorio da Costa
@since 29/08/16
/*/
//-------------------------------------------------------------------
Function J026aBaCon(cEntidade, nOperacao, nRecno, cCajuri, cCodOri) 

	Local aArea		:= GetArea()
	Local aAreaEnt	:= {}
	Local oModal 		:= Nil
	Local oPanel 		:= Nil
	Local oLayer 		:= Nil
	Local oTree	 	:= Nil
	Local oFont  		:= TFont():New( "Arial"/*cName*/, /*uPar2*/, 15/*nHeight*/, /*uPar4*/, .T./*lBold*/, /*uPar6*/, /*uPar7*/, /*uPar8*/, /*uPar9*/, .F./*lUnderline*/, .F./*lItalic*/)
	Local oEntidades	:= Nil
	Local oPesquisa	:= Nil
	Local oDocumentos	:= Nil
	Local oBtnSearch	:= Nil
	Local oGetSearch	:= Nil
	Local oSelect	 	:= Nil
	Local aCampos	 	:= {}
	Local aColunas 	:= {}
	Local lInverte 	:= .F.
	Local cMarca	 	:= GetMark()
	Local cPesquisa	:= Space( TamSx3("NUM_DOC")[1] )
	Local nI			:= 0
	
	Default cEntidade	:= "NSZ"
	Default nOperacao	:= 2		//Visualizar		
	Default nRecno	:= 0
	Default cCajuri  	:= ""
	Default cCodOri 	:= ""

	//Posiciona na entidade e registro
	If nRecno > 0
		aAreaEnt := (cEntidade)->( GetArea() )
		
		DbSelectArea(cEntidade) 
		DbGoTo(nRecno)
	EndIf
	
	oModal := FWDialogModal():New()
	oModal:SetFreeArea(500, 230)
	oModal:SetEscClose(.T.)				//Permite fechar a tela com o ESC
	oModal:SetBackground(.T.)			//Escurece o fundo da janela 
	oModal:SetTitle(STR0001)			//"Base de Conhecimento"
	oModal:EnableFormBar(.T.)
	oModal:CreateDialog()
	oModal:CreateFormBar()				//Cria barra de botoes
	
		
	//Inclui botoões
	If JA162AcRst('03',3)
		//"Importar"
		oModal:AddButton( STR0003, {|| Processa( {|| Importar(oTree, oSelect, cMarca, cPesquisa, cEntidade, cCajuri, cCodOri)} , STR0051 /*Aguarde*/, STR0052/*Anexando...*/, .F. )	}, STR0003, , .T., .F., .T., )
	EndIf
	
	If JA162AcRst('03')
		//"Exportar"
		oModal:AddButton( STR0004, {|| Exportar(oTree, oSelect, cMarca, cPesquisa)}, STR0004, , .T., .F., .T., )	
	EndIf
	
	If JA162AcRst('03',5)
		//"Excluir"
		oModal:AddButton( STR0005, {|| Excluir(oTree, oSelect, cMarca, cPesquisa, cEntidade)	}, STR0005, , .T., .F., .T., )
	EndIf
	
	//Fechar
	oModal:AddCloseButton()

	oPanel := oModal:GetPanelMain()
	
	oLayer := FwLayer():New()
	oLayer:Init(oPanel, .F.)
	
	//Entidades	
	oLayer:AddCollumn("COLUNA1", 30, .F., 	/*cIDLine*/)
	oLayer:AddWindow("COLUNA1", "WINDOW1", STR0006, 100, .F., .F., {|| .T.}, /*cIDLine*/, {|| .T.})	//"Entidades"
	
	oEntidades := oLayer:getWinPanel("COLUNA1", "WINDOW1")

	//Cria Arvore
	//New(nTop, nLeft, nBottom 				, nRight  	  	   , oWnd	   , bChange	  																									, bRClick	 , lCargo , lDisable    , oFont, cHeaders	 )	
	oTree := DbTree():New(0	  , 0	 , oEntidades:nBottom	, oEntidades:nRight, oEntidades, {|| AtuGrid(oTree, oSelect, cMarca, , cCajuri, cCodOri), cPesquisa:= Space(TamSx3("NUM_DOC")[1]), oTree:SetFocus()}	, /*bRClick*/, .T.	  , /*lDisable*/, oFont, /*cHeaders*/)

	If cEntidade == "NSZ" 
			
		//AddItem( cPrompt			, cCargo			, cRes1	   	, cRes2	  	, cFile1	, cFile2	, nTipo)	
		oTree:AddItem( PadR(STR0008, 50), PadR("RAIZ", 50)	, "FOLDER10", "FOLDER11", /*cFile1*/, /*cFile2*/, 1)	//"Raiz"
		oTree:AddItem( STR0007			, "NSZ"				, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 2)	//"Assunto Jurídico"
		
		//Adiciona pastas filhas da NSZ
		PastasNsz(oTree)
		
		oTree:AddItem( STR0009			, "NT4"				, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 2)	//"Andamentos"
		oTree:AddItem( STR0010			, "NTA"				, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 2)	//"Follow-ups"
		oTree:AddItem( STR0011			, "NT2"				, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 2)	//"Garantias"
		oTree:AddItem( STR0012			, "NT3"				, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 2)	//"Despesas"
		oTree:AddItem( STR0013			, "NUQ"				, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 2)	//"Instâncias"
		oTree:AddItem( STR0014			, "NSY"				, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 2)	//"Objetos"
	
	Else
		oTree:AddItem( JurX2Nome(cEntidade)	, cEntidade 		, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 1)
	EndIf	
	
	//Pesquisa
	oLayer:AddCollumn("COLUNA2", 70, .F., 	/*cIDLine*/)
	oLayer:AddWindow("COLUNA2", "WINDOW2", STR0015, 20, .F., .F., {|| .T.}, /*cIDLine*/, {|| .T.})	//"Pesquisa"
	
	oPesquisa := oLayer:getWinPanel("COLUNA2", "WINDOW2")

	//Cria campo de pesquisa
	AddCSSRule("TGet", CSSEdit)
	oGetSearch := TGet():Create(oPesquisa)	
	oGetSearch:cName 	:= "oGetSearch"
	oGetSearch:bSetGet  := {|u| If( pCount() > 0, cPesquisa := u, cPesquisa)}	
	oGetSearch:nTop 	:= 5
 	oGetSearch:nLeft 	:= 5
	oGetSearch:nHeight 	:= 32
 	oGetSearch:nWidth 	:= oPesquisa:nRight - 120
	oGetSearch:SetFocus()
	
	//Cria botão de pesquisa
	AddCSSRule("TButton", CSSButton)
	oBtnSearch := TButton():Create(oPesquisa)
	oBtnSearch:cName 	 := "oBtnSearch"	
	oBtnSearch:cCaption  := STR0016	//"Pesquisar"	
	oBtnSearch:blClicked := {|| AtuGrid(oTree, oSelect, cMarca, cPesquisa, cCajuri, cCodOri) } 
	oBtnSearch:nTop 	 := 5
	oBtnSearch:nLeft 	 := oGetSearch:nWidth + 10
	oBtnSearch:nHeight 	 := 32				
	oBtnSearch:nWidth 	 := 90

	//Documentos
	oLayer:AddWindow("COLUNA2", "WINDOW3", STR0017, 80, .F., .F., {|| .T.}, /*cIDLine*/, {|| .T.})	//"Documentos"	
	
	oDocumentos := oLayer:getWinPanel("COLUNA2", "WINDOW3")
	
	//Cria grid
	Aadd(aCampos, {"NUM_ENTIDA"	, JA160X3Des("NUM_ENTIDA")	, "C", TamSx3("NUM_ENTIDA")[1]	})
	Aadd(aCampos, {"NUM_DOC" 	, JA160X3Des("NUM_DOC")		, "C", 50 	/*"@!S80"*/			})	 
	Aadd(aCampos, {"NUM_EXTEN" 	, JA160X3Des("NUM_EXTEN")	, "C", 5 	/*"@!S5"*/			})
	
	For nI := 1 To Len( aCampos )
	    AAdd( aColunas, FWBrwColumn():New() )
	    
	    aColunas[nI]:SetData( &( "{|| " + aCampos[nI][1] + " }" ) )
	    aColunas[nI]:SetTitle( aCampos[nI][2] )
	    aColunas[nI]:SetType(aCampos[nI][3] )
	    aColunas[nI]:SetSize( aCampos[nI][4] )
	    aColunas[nI]:SetAutoSize(.T.)
	Next nI

	oSelect := TJurBrowse():New(oDocumentos)
	oSelect:SetDataTable()
	oSelect:SetAlias("NUM")
	oSelect:AddMarkColumns( {|| IIF(!Empty(NUM->NUM_MARK), "LBOK", "LBNO")}, {|| SelectMark(oSelect, cMarca)}, {|| MarcaTudo(oSelect, cMarca)})
	oSelect:SetColumns( aColunas )
	oSelect:SetDoubleClick( {|| Exportar(oTree, oSelect, cMarca, cPesquisa, .T.)} )	//Abre documento

	//Atualiza dados do grid
	AtuGrid(oTree, oSelect, cMarca, /*cPesquisa*/, cCajuri, cCodOri)
  	
	oModal:Activate()
	
	//Limpa registros selecionados quando fechar tela
 	LimpaSel(cMarca)
	
	ASize(aCampos	, 0)
	ASize(aColunas	, 0)
	
	If Len(aAreaEnt) > 0
		RestArea(aAreaEnt)
	EndIf	
	RestArea(aArea)
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} NovaPasta
Adiciona um novo item na arvore.

@param  oTree	- Árvore da tela
@author Rafael Tenorio da Costa
@since 05/09/16
/*/
//-------------------------------------------------------------------
Static Function NovaPasta(oTree, oSelect, cMarca, cPesquisa, cEntiTela, cCodOri)

	Local cPasta 	:= ""
	Local cEntidade := AllTrim( oTree:GetCargo() )
	Local cCargo	:= ""
	Local lSair		:= .F.
	
	Default cCajuri := ""
	Default cCodOri := ""
	
	If !(cEntidade == "NSZ")
		JurMsgErro(STR0018)	//"Ação permitida apenas para o item assunto jurídico"
	Else
	
		While !lSair
		
			//Pega nome da pasta
			cPasta := AllTrim( JurInput( STR0019, STR0020, 50, .F.) )	//"Descrição"	//"Nova Pasta"
			
			If Empty(cPasta)
				lSair := .T.
			Else	
			
				//Carrega codigo da nova entidade
				cCargo := "NSZ_" + cPasta 

				//Verifica se já existe a pasta
				If oTree:TreeSeek(cCargo)
					lSair := .F.
					JurMsgErro(STR0021)	//"Pasta já existe"
				Else
					lSair := .T.	
				EndIf
			EndIf
		EndDo	
		
		If !Empty(cPasta)
			
			If oTree:TreeSeek("NSZ")
			
				Reclock("NUM", .T.)
					NUM->NUM_FILIAL := xFilial("NUM")
					NUM->NUM_COD    := GetSXENum("NUM","NUM_COD")
					NUM->NUM_FILENT := xFilial(cEntidade)
					NUM->NUM_ENTIDA := cEntidade
					NUM->NUM_DESC   := cCargo
				NUM->( MsUnLock() )
				ConfirmSX8()
			
				oTree:AddItem( cPasta, cCargo, "FOLDER5", "FOLDER6", /*cFile1*/, /*cFile2*/, 2)
				oTree:TreeSeek(cCargo)
				oTree:Refresh()
				
				//Atualiza informações da tela
				AtuGrid(oTree, oSelect, cMarca, cPesquisa, cCajuri, cCodOri)
			EndIf
		EndIf
	EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} Importar
Faz a importação dos arquivos selecionado e gravação das tabelas ACB, AC9 e NUM.

@param  oTree	- Árvore da tela
@param  oSelect	- Grid da tela
@author Rafael Tenorio da Costa
@since 31/08/16
/*/
//-------------------------------------------------------------------
Static Function Importar(oTree, oSelect, cMarca, cPesquisa, cEntiTela, cCajuri, cCodOri)

	Local lRetorno	:= .T.
	Local cArquivos := ""
	Local aArquivos := {}
	Local nArq		:= 0
	Local cArq		:= ""
	Local cCodObj	:= ""
	Local cCodEnt 	:= ""
	Local cDirArq	:= ""
	Local cDirVir	:= ""
	Local cDestino	:= ""
	Local cEntidade := AllTrim( oTree:GetCargo() )
	Local lHtml		:= ( GetRemoteType() == 5 )
	
	Default cCajuri := ""
	Default cCodOri := ""
	
	If Empty(cCodOri)
		cCodOri := cCajuri
	EndIf
	
	//Verifica se eh item RAIZ
	If cEntidade == "RAIZ"
	
		JurMsgErro(STR0022)	//"Não é possível importar arquivos para este item da árvore"
		
	//Entidade que abriu a tela é diferente da usada
	ElseIf !(cEntiTela == SubStr(cEntidade, 1, 3))
	
		JurMsgErro( I18n(STR0023, {JurX2Nome( SubStr(cEntidade, 1, 3) )}) )	//"Para importar arquivos para esta entidade utilize a rotina de #1"
		
	Else

		//Caso de entidades que foram criadas pelo usuario	
		If Len(cEntidade) > 3
			cDirVir	  := cEntidade
			cEntidade := SubStr(cEntidade, 1, 3)
		EndIf
		
		//Retorna o codigo da entidade
		cCodEnt := xFilial(cEntidade) + cCodOri
		
		//Verifica se tem chave unica
		If !Empty(cCodEnt)		
	
			//Seleciona os arquivos que seram importados		
			cArquivos := cGetFile(STR0024, STR0025, , "C:\", .F., nOr(GETF_LOCALHARD, GETF_NETWORKDRIVE, GETF_MULTISELECT), ,.F.)	//"Todos os arquivos|*.*"	\\"Seleção de arquivo(s)"

			If !Empty(cArquivos)
			
				//Carrega destino de gravação dos arquivos
				cDestino := MsDocPath()
				
				//Tratamento porque quando era smartclient html retornava servidor quando importava multiplos arquivos
				If lHtml .And. At("servidor\", cArquivos) > 0 
					cArquivos := StrTran(cArquivos, "servidor", "")
				EndIf
			
				//Pega todos os arquivos
				aArquivos := StrTokArr(cArquivos, "|")
				
				For nArq:=1 to Len(aArquivos)
				
					//Nome do arquivo no diretorio fisico e referencia na tabela
					cCodObj := ""
				
					//Pega arquivo
					cDirArq := aArquivos[nArq]
					cArq	:= RetArquivo(cDirArq, .T.)
				
					//Grava arquivo na base de conhecimento
					If GrvBaseCon(3, /*cCodNum*/, @cCodObj, cEntidade, cCodEnt, cDirArq, cDirVir)
					
						//Copia arquivo
						If !__CopyFile(cDirArq, cDestino + "\" +cCodObj)
							lRetorno := .F.
							JurMsgErro( I18n(STR0026, {cArq}) )	//"Erro ao copiar o documento para a base de conhecimento: #1"
						EndIf
					Else
					
						lRetorno := .F.
						JurMsgErro( I18n(STR0027, {cArq}) )	//"Erro ao registrar o documento na base de conhecimento: #1"	      
					EndIf
					
					If !lRetorno
						Exit
					EndIf
				
				Next nArq
				
				//Atualiza informações da tela
				AtuGrid(oTree, oSelect, cMarca, cPesquisa,  cCajuri, cCodOri)
				
				If lRetorno
					MsgInfo(STR0028)	//"Documento(s) importado(s)"
				EndIf
			EndIf
		EndIf
	
	EndIf
	
	ASize(aArquivos, 0)

Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} Exportar
Faz a exportação dos arquivos selecionados.

@param  oTree	  - Árvore da tela
@param  oSelect	  - Grid da tela
@param 	cMarca	  - Código que define que o registro foi selecionado
@param 	cPesquisa - Pesquisa que foi feita na tela
@param 	lAbrir	  - Define se foi selecionada a opção de abrir o arquivo 
@author Rafael Tenorio da Costa
@since  05/09/16
/*/
//-------------------------------------------------------------------
Static Function Exportar(oTree, oSelect, cMarca, cPesquisa, lAbrir)

	Local lRetorno	:= .T.
	Local cEntidade  	:= AllTrim( oTree:GetCargo() )
	Local aRegistros 	:= RetRegsSel(cMarca, lAbrir)
	Local cOrigem	 	:= MsDocPath()
	Local cDestino	:= ""
	Local lHtml		:= ( GetRemoteType() == 5 )
	Local cArquivo 	:= ""
	Local aArquivos	:= {}
	Local cArqZip	 	:= "base_conhecimento.zip"
	Local cArqs		:= ""
	Local nCont		:= 0
	Local cTipo		:= ""		
	Local cArqComp   	:= "" //caminho completo da origem física do arquivo
	//GetTempPath
	Default lAbrir	 := .F.
	
	If lAbrir 
		cDestino := GetTempPath()
	EndIf
	
	//Verifica se foram preenchidos os registros
	If Len(aRegistros) > 0
	
		cArqs := cValToChar( Len(aRegistros) )
	
 		If lAbrir .Or. ApMsgYesNo( I18n(STR0029, {cArqs}) )	//"Será(ão) exportado(s) #1 arquivo(s), confirma exportação ?"
		
			If lAbrir
				cTipo := STR0030	//"Selecione a pasta para abertura do arquivo"
			Else
				cTipo := STR0031	//"Selecione a pasta para exportação"
			EndIf	
		
			//Carrega destino dos arquivos (Html - destino temporario)
			If lHtml
				cDestino := cOrigem + "\"
			Else
				If Empty(cDestino)
					cDestino := cGetFile(STR0024, STR0032, 0, "C:\", .F., nOr(GETF_LOCALHARD,GETF_RETDIRECTORY), .F.)	//"Todos os arquivos|*.*"	//"Selecione uma pasta"
				EndIf
			EndIf

			//verifica se preencheu o destino
			If !Empty(cDestino)
			
				For nCont:=1 To Len(aRegistros)
				
					//Monta nome do arquivo
					cArquivo := AllTrim(aRegistros[nCont][4]) + AllTrim(aRegistros[nCont][5])
					cArqComp := GetCaminho(aRegistros[nCont][3])	
				
					
					//Copia arquivos (Html para pasta temporaria)
					If __CopyFile(cArqComp, cDestino + cArquivo)
						Aadd(aArquivos, cDestino + cArquivo)		
					Else
						lRetorno := .F.
						JurMsgErro( I18n(STR0033, {cDestino + "\" + cArquivo}) )	//"Erro ao copiar o documento para: #1"
						Exit
					EndIf
				Next nCont
			
				If lRetorno	

					//Quado for web zip e manda para download
					If lHtml
					
						//Verifica se existe a função para Zipar
						If Findfunction("FZip")
							
							//Zipa arquivos
							If FZip(cOrigem + "\" + cArqZip, aArquivos) == 0
					
								//Envia via download
								If CpyS2TW(cOrigem + "\" + cArqZip, .T.) < 0
									lRetorno := .F.
									JurMsgErro( I18n(STR0034, {cOrigem + "\" + cArqZip}) )	//"Erro ao efetuar download do arquivo: #1"
								EndIf
							Else
								lRetorno := .F.
								JurMsgErro( I18n(STR0035, {cOrigem + "\" + cArqZip}) )	//"Erro ao zipar arquivo: #1"
							EndIf
						Else
						
							For nCont:=1 To Len(aArquivos)
				
								//Envia via download
								If CpyS2TW(aArquivos[nCont], .T.) < 0
									lRetorno := .F.
									JurMsgErro( I18n(STR0034, {aArquivos[nCont]}) )	//"Erro ao efetuar download do arquivo: #1"
								EndIf
							Next nCont	
						
						EndIf	
					EndIf
					
					If lRetorno
					
						If lAbrir
						
							//Abre arquivo, sempre será aberto um arquivo por vez, por causa do duplo clique no registro
							If !lHtml
								ShellExecute("open", cDestino + cArquivo, "", cDestino, 1)
							EndIf
						Else
							
							MsgInfo(STR0036)	//"Documento(s) exportado(s)"
						EndIf
					EndIf
				EndIf
							
				//Apaga arquivos que foram copiados antes do erro
				//Apaga arquivos temporarios gerados antes de zipar		
 				If !lRetorno .Or. lHtml 
				
					//Deleta arquivos temporarios
					For nCont:=1 To Len(aArquivos)
				
					 	If File(aArquivos[nCont]) .And. FErase(aArquivos[nCont]) <> 0
							lRetorno := .F.
							JurMsgErro( I18n(STR0037, {J026aErrAr( FError() )}) )	//"Erro ao apagar arquivo: #1"
					 	EndIf
				 	Next nCont
				 	
				 	//Deleta arquivo zip se existir
				 	If File(cOrigem + "\" + cArqZip) 
				 		FErase(cOrigem + "\" + cArqZip)
				 	EndIf	
				EndIf
			
			EndIf
		EndIf
	EndIf
	
	ASize(aRegistros, 0)
	ASize(aArquivos, 0)
	
 Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} Excluir
Faz a exclusão dos arquivos selecionados e também exclui as tabelas ACB, AC9 e NUM.

@param  oTree	- Árvore da tela
@param  oSelect	- Grid da tela
@author Rafael Tenorio da Costa
@since 31/08/16
/*/
//-------------------------------------------------------------------
Static Function Excluir(oTree, oSelect, cMarca, cPesquisa, cEntiTela, cCajuri, cCodOri)

	Local aArea		 := GetArea()
	Local aAreaNUM	 := NUM->( GetArea() )
	Local lRetorno	 := .T.
	Local cEntidade  := AllTrim( oTree:GetCargo() )
	Local aRegistros := {}
	Local nReg		 := 0
	Local cCodNum	 := ""
	Local cCodObj	 := ""
	Local cDirArq	 := ""
	Local cCaminho	 := MsDocPath()		//Carrega destino de gravação dos arquivos
	Local cArqs		 := ""
	Local lExisteDoc := .T.
	Local aPasta	 := {}
	Local cOrigem	 := ""
	
	Default cCajuri := ""
	Default cCodOri := ""
	
	//Verifica se é pasta filha da NSZ, para saber se deve excluir a pasta
	If cEntiTela == "NSZ" .And. "NSZ_" $ cEntidade
		lExisteDoc := ExisteDocs("NSZ", cEntidade)
	EndIf
	
	//Busca registros selecionados
	If lExisteDoc
		aRegistros := RetRegsSel(cMarca)
		
	//Exclusão de pasta filha de NSZ		
	Else
	
		If cEntiTela == "NSZ" .And. "NSZ_" $ cEntidade
		 
			If ApMsgYesNo( I18n(STR0038, {SubStr(cEntidade, 5)}) )	//"Deseja excluir a pasta #1 ?"
			
				aPasta := RetPasta(cEntidade)
				
				If Len(aPasta) > 0
				
					DbSelectArea("NUM")
					NUM->( DbGoTo(aPasta[1][2]) )
					If !NUM->( Eof() )
				
						If oTree:TreeSeek(cEntidade)
						
							oTree:DelItem()
						
							Reclock("NUM", .F.)
								NUM->( DbDelete() )
							NUM->( MsUnLock() )
							 
							oTree:TreeSeek("NSZ")
							oTree:Refresh()
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
	
	//Verifica se foram selecionados os registros
	If Len(aRegistros) > 0
		
		//Verifica se eh item RAIZ
		If cEntidade == "RAIZ"
		
			JurMsgErro(STR0039)	//"Não é possível excluir arquivos neste item da árvore"
			
		//Entidade que abriu a tela é diferente da usada
		ElseIf !(cEntiTela == SubStr(cEntidade, 1, 3))
		
			JurMsgErro( I18n(STR0040, {JurX2Nome( SubStr(cEntidade, 1, 3) )}) )	//"Para excluir arquivos desta entidade utilize a rotina de #1"
			
		Else
		
			cArqs := cValToChar( Len(aRegistros) )
	
			If ApMsgYesNo( I18n(STR0041, {cArqs}) )	//"Será(ão) excluído(s) #1 arquivo(s), confirma exclusão ?"
		
				For nReg:=1 To Len(aRegistros)
				
					cCodNum := aRegistros[nReg][2]
		
					//Excluir arquivo na base de conhecimento
					If GrvBaseCon(5, cCodNum, @cCodObj, /*cEntidade*/, /*cCodEnt*/, @cDirArq, /*cDirVir*/, @cOrigem)
					
						//Verifica se arquivo existe
						If File(cOrigem)
							
							//Apaga arquivos
						 	If FErase(cOrigem) <> 0
								lRetorno := .F.
								JurMsgErro( I18n(STR0037, {J026aErrAr( FError() )}) )	//"Erro ao apagar arquivo: #1"
						 	EndIf
						Else
							lRetorno := .F.
							JurMsgErro( I18n(STR0042, {cDirArq}) )	//"Erro ao localizar arquivo: #1"
						EndIf
					Else
					
						lRetorno := .F.
						JurMsgErro( I18n(STR0043, {cDirArq}) )	//"Erro ao excluir o documento na base de conhecimento: #1"	      
					EndIf
							
					If !lRetorno
						Exit
					EndIf
						
				Next nReg    
						
				//Atualiza informações da tela
				AtuGrid(oTree, oSelect, cMarca, cPesquisa, cCajuri, cCodOri)
				
				//Reatualização do Grid. Ao utilizar somente 1 vez a função, ele perde a referencia do filtro. Na segunda ele executa corretamente
				AtuGrid(oTree, oSelect, cMarca, cPesquisa, cCajuri, cCodOri)
				
				If lRetorno
					MsgInfo(STR0044)	//"Documento(s) excluído(s)"
				EndIf
			
			EndIf
		EndIf
	EndIf
	
	ASize(aPasta, 0)
	ASize(aRegistros, 0)

Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} RetCodEnt
Retorna o codigo da entidade a partir do registro que esta posicionado.

@param	cEntidade 	- Nome da entidade
@return cCodEnt 	- Código da entidade
@author Rafael Tenorio da Costa
@since  31/08/16
/*/
//-------------------------------------------------------------------
Static Function RetCodEnt(cEntidade)

	Local aArea 	  := GetArea()
	Local aAreaSX2  := SX2->( GetArea() )
	Local cUnico    := "" 
	Local cCodEnt	  := ""
	
	SX2->( DbSetOrder(1) )
	If SX2->( DbSeek(cEntidade) )
	
		If !Empty(SX2->X2_UNICO)
				   
			cUnico  := AllTrim(SX2->X2_UNICO)
			cCodEnt	:= &(cEntidade + "->(" + cUnico + ")")		//cCodEnt  := &(cUnico)
		Else
			JurMsgErro( I18n(STR0045, {cEntidade}) )	//"Não existe chave única para a tabela #1, não será possível associar documentos a ela"
		EndIf
	EndIf

	RestArea(aAreaSX2)
	RestArea(aArea) 
			   
Return RTrim(cCodEnt)

//-------------------------------------------------------------------
/*/{Protheus.doc} GrvBaseCon
Faz a gravação das tabelas ACB, AC9 e NUM.

@author Rafael Tenorio da Costa
@since 31/08/16
/*/
//-------------------------------------------------------------------
Function GrvBaseCon(nOpc, cCodNum, cCodObj, cEntidade, cCodEnt, cDirArq, cDirVir, cOrigem)

	Local aArea 	:= GetArea()
	Local aAreaNUM 	:= NUM->( GetArea() )	
	Local aAreaACB 	:= ACB->( GetArea()	)
	Local aAreaAC9 	:= AC9->( GetArea() )
	Local cArquivo	:= ""
	Local lRetorno 	:= .F.
	
	Default cOrigem	:= ""
	
	//Inclusão
	If nOpc == 3

		//Retorna nome do arquivo
		cArquivo := RetArquivo(cDirArq, .F.)

		//Cria codigo de base de conhecimento		
		cCodObj	 := CriaVar("ACB_CODOBJ", .T.)
		
		//Bancos de Conhecimentos
		lRetorno := Reclock("ACB", .T.)
			ACB->ACB_FILIAL := xFilial("ACB")
			ACB->ACB_CODOBJ := cCodObj
			ACB->ACB_OBJETO := cCodObj
			ACB->ACB_DESCRI := cArquivo
		ACB->( MsUnLock() )
		
		//Relacao de Objetos x Entidades
		If lRetorno
			 lRetorno := Reclock("AC9", .T.)
				AC9->AC9_FILIAL := xFilial("AC9")
				AC9->AC9_FILENT := xFilial(cEntidade)
				AC9->AC9_ENTIDA := cEntidade
				AC9->AC9_CODENT := cCodEnt
				AC9->AC9_CODOBJ := cCodObj
			AC9->( MsUnLock() )
		EndIf

		//Documentos Juridicos
		If lRetorno
			lRetorno := Reclock("NUM", .T.)
				NUM->NUM_FILIAL := xFilial("NUM")
				NUM->NUM_COD    := GetSXENum("NUM","NUM_COD")
				NUM->NUM_FILENT := xFilial(cEntidade)
				NUM->NUM_ENTIDA := cEntidade
				NUM->NUM_CENTID := cCodEnt
				NUM->NUM_DOC    := cArquivo
				NUM->NUM_NUMERO := cCodObj
				NUM->NUM_DESC   := cDirVir
				NUM->NUM_EXTEN  := SubStr(cDirArq, Rat(".", cDirArq), 4)  
			NUM->( MsUnLock() )
		EndIf
		
		While __lSX8
			If lRetorno
				ConfirmSX8()
			Else	
				RollBackSX8()
			EndIf
		EndDo
	
	//Exclusão		 
	Else
	
		//Documentos Juridicos
		NUM->( DbSetOrder(1) )	//NUM_FILIAL+NUM_COD
		If NUM->( DbSeek(xFilial("NUM") + cCodNum) )
		
			//Pega o nome do arquivo
			cCodObj := NUM->NUM_NUMERO
			
			//Carrega o caminho para excluir o arquivo fisicamente 
			cOrigem := GetCaminho(cCodObj)
			
			//Retorna o nome do arquivo
			cDirArq := AllTrim(NUM->NUM_DOC) + AllTrim(NUM->NUM_EXTEN)
		
			lRetorno := RecLock("NUM", .F.)
				NUM->( DbDelete() )			
			NUM->( MsUnLock() )
		EndIf
		
		//Relacao de Objetos x Entidades
		AC9->( DbSetOrder(1) )	//AC9_FILIAL+AC9_CODOBJ+AC9_ENTIDA+AC9_FILENT+AC9_CODENT
		If AC9->( DbSeek(xFilial("AC9") + cCodObj) )

			lRetorno := RecLock("AC9", .F.)
				AC9->( DbDelete() )			
			AC9->( MsUnLock() )
		EndIf
		
		//Bancos de Conhecimentos
		ACB->( DbSetOrder(1) )	//ACB_FILIAL+ACB_CODOBJ
		If ACB->( DbSeek(xFilial("ACB") + cCodObj) )
		
			lRetorno := RecLock("ACB", .F.)
				ACB->( DbDelete() )			
			ACB->( MsUnLock() )
		EndIf
	EndIf
		
	RestArea(aAreaAC9)
	RestArea(aAreaACB)
	RestArea(aAreaNUM)
	RestArea(aArea)

Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} RetArquivo
Retorna nome do arquivo.

@author Rafael Tenorio da Costa
@since 31/08/16
/*/
//-------------------------------------------------------------------
Static Function RetArquivo(cPatchArq, lExtensao)

	Local nPos 		:= 0
	Local cArquivo	:= ""
	
	Default lExtensao := .F.		//Define se sera retornada a extensao do arquivo

	nPos 	 := Rat("\", cPatchArq)
	cArquivo := SubStr(cPatchArq, nPos + 1)
	
	If !lExtensao
		nPos 	 := At(".", cArquivo)
		cArquivo := SubStr(cArquivo, 1, nPos - 1)
	EndIf
	
	cArquivo := Lower(cArquivo)
	
Return cArquivo

//-------------------------------------------------------------------
/*/{Protheus.doc} SelectMark
Faz o controle da marcação ou não do campo NUM_MARK.

@param	oSelect - Grid da tela
@param 	cMarca	- Código que define que o registro foi selecionado.
@author Rafael Tenorio da Costa
@since 31/08/16
/*/
//-------------------------------------------------------------------
Static Function SelectMark(oSelect, cMarca)

	RecLock("NUM", .F.)
	
		If Empty(NUM->NUM_MARK)	
			NUM->NUM_MARK := cMarca
		Else	
			NUM->NUM_MARK := ""
		Endif
	             
	NUM->( MsUnLock() )
	
	oSelect:Refresh()
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} SelectMark
Faz o controle da marcação ou não do campo NUM_MARK.

@param	oSelect - Grid da tela
@param 	cMarca	- Código que define que o registro foi selecionado.
@author Rafael Tenorio da Costa
@since 31/08/16
/*/
//-------------------------------------------------------------------
Static Function MarcaTudo(oSelect, cMarca)

	oSelect:GoTop(.T.) 
	
	While !NUM->( Eof() )
	
		RecLock("NUM", .F.)
		
			If Empty(NUM->NUM_MARK)	
				NUM->NUM_MARK := cMarca
			Else	
				NUM->NUM_MARK := ""
			Endif
		             
		NUM->( MsUnLock() )
		
		NUM->( DbSkip() )
	EndDo
	
	oSelect:Refresh(.T.)
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuGrid
Função utilizada para atualizar o grid a partir da entidade selecionada
na tela de base de conhecimento.

@param oTree 	- Árvore da tela
@param oSelect	- Grid da tela
@param cMarca	- Código que define que o registro foi selecionado.
@author Rafael Tenorio da Costa
@since 31/08/16
/*/
//-------------------------------------------------------------------
Static Function AtuGrid(oTree, oSelect, cMarca, cPesquisa, cCajuri, cCodOri)
 	
 	Local cCargo   := AllTrim( oTree:GetCargo() )
 	Local cFiltro  := "NUM->NUM_FILIAL == '" + xFilial("NUM") + "' .And. !Empty(NUM->NUM_DOC)"
	Local cFiltIni := cFiltro + " .AND. NUM->NUM_ENTIDA == '" + cCargo + "'"
	Local nNivel   := oTree:Nivel()
		 	 
 	Default cPesquisa := ""
 	Default cCajuri := ""
 	Default cCodOri := ""
 	
 	oSelect:SetFilterDefault(cFiltIni)
 	oSelect:UpdateBrowse()
 	oSelect:DeActivate()
 	
 	If Empty(cCodOri)
 		cCodOri := cCajuri
 	EndIf
	//Filtra demais entidade quando for acessada a base de conhecimento a partir do assunto juridico  	
 	If !("NSZ" $ cCargo)
 		cFiltro += FiltroNsz(cCargo, cCajuri, cCodOri, nNivel)
 	
 	//Filtra entidade pelo registro posicionado
 	Else

 		//É pasta filha da NSZ
 		If "NSZ_" $ cCargo
			cFiltro += " .And. AllTrim(NUM->NUM_DESC) == AllTrim('" + cCargo + "')"
					
		Else
			cFiltro += " .And. NUM->NUM_ENTIDA == '" + cCargo + "'
			
			If cCargo == "NSZ"
				cFiltro += " .And. !(NUM->NUM_DESC $ 'NSZ_')"
			EndIf	
		EndIf		
 	
		//Inclui filtro do registro posicionado
 		cFiltro += " .And. AllTrim((NUM->NUM_CENTID)) == AllTrim('" + AllTrim(xFilial("NSZ") + cCodOri) + "')" 
 	EndIf
 	
 	//Inclui filtro
 	If !Empty(cPesquisa)
		//Prepara pesquisa
		cPesquisa := AllTrim( Lower( JurLmpCpo(cPesquisa) ) )
	
		//Carrega filtro que será aplicado ao grid
		cPesquisa := " .And. '" + cPesquisa + "' $ Lower( JurLmpCpo(NUM->NUM_DOC) )"
 	
 		cFiltro += cPesquisa
 	EndIf
 	
 	//Limpa registros selecionados
 	LimpaSel(cMarca)

 	//Executa filtro
 	oSelect:SetFilterDefault(cFiltro)
 	oSelect:UpdateBrowse()
 	oSelect:Activate(.F.)
 	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} RetRegsSel
Retorna os documentos jurídicos que foram selecionados.

@param 	cMarca		- Código que define que o registro foi selecionado.
@return	aRegistros	- Registros da NUM selecionados	
@author Rafael Tenorio da Costa
@since 31/08/16
/*/
//-------------------------------------------------------------------
Static Function RetRegsSel(cMarca, lAbrir)

	Local aArea		 := GetArea()
	Local aRegistros := {}
	Local cQuery	 := ""
	
	Default lAbrir	 := .F.
	
	cQuery := " SELECT NUM_FILIAL, NUM_COD, NUM_NUMERO, NUM_DOC, NUM_EXTEN"
	cQuery += " FROM " + RetSqlName("NUM")
	cQuery += " WHERE D_E_L_E_T_ = ' ' AND NUM_FILIAL = '" + xFilial("NUM") + "'"
	
	If lAbrir
		cQuery += " AND R_E_C_N_O_ = " + cValToChar( NUM->(Recno()) )
	Else
		cQuery += " AND NUM_MARK = '" + cMarca + "'"
	EndIf	
	
	aRegistros := JurSQL(cQuery, {"NUM_FILIAL", "NUM_COD", "NUM_NUMERO", "NUM_DOC", "NUM_EXTEN"})

	If Len(aRegistros) == 0
		JurMsgErro(STR0046)	//"Não foram selecionado(s) documento(s)"
	EndIf

	RestArea(aArea)
	
Return aRegistros

//-------------------------------------------------------------------
/*/{Protheus.doc} LimpaSel
Tira seleção dos documentos.

@param 	cMarca	 - Código que define que o registro foi selecionado.
@return	lRetorno - Retorna se o update foi executado corretamente.	
@author  Rafael Tenorio da Costa
@since 01/09/16
/*/
//-------------------------------------------------------------------
Static Function LimpaSel(cMarca)

	Local aArea		:= GetArea()
	Local lRetorno 	:= .T.
	Local cUpdate 	:= ""
	 
	cUpdate := " UPDATE " + RetSqlName("NUM") 
	cUpdate	+= " SET NUM_MARK = '  '"					
	cUpdate	+= " WHERE D_E_L_E_T_ = ' '"
	cUpdate	+= 	" AND NUM_FILIAL = '" + xFilial("NUM") + "'" 
	cUpdate	+= 	" AND NUM_MARK = '" + cMarca + "'"
	
	If TcSqlExec(cUpdate) < 0
		lRetorno := .F.
	  	JurMsgErro( I18n(STR0047, {TcSqlError()}) )	//"Erro ao desvicular o arquivo: #1"
	EndIf
	
	RestArea(aArea)	

Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} RetPasta
Retonar as pastas na arvore que são filhas da NSZ.

@param cPasta - Código da pasta
@author Rafael Tenorio da Costa
@since 08/09/16
/*/
//-------------------------------------------------------------------
Static Function RetPasta(cPasta)

	Local aArea		 := GetArea()
	Local aRegistros := {}
	Local cQuery	 := ""
	
	Default cPasta	 := ""
	
	cQuery := " SELECT NUM_DESC, R_E_C_N_O_"
	cQuery += " FROM " + RetSqlName("NUM")
	cQuery += " WHERE D_E_L_E_T_ = ' '"
	cQuery += 	" AND NUM_FILIAL = '" + xFilial("NUM") + "'"
	cQuery += 	" AND RTRIM( LTRIM(NUM_CENTID) ) = ''"
	cQuery += 	" AND NUM_ENTIDA = 'NSZ'"
	If Empty(cPasta)
		cQuery += 	" AND SUBSTRING(NUM_DESC, 1, 4) = 'NSZ_'"
	Else
		cQuery += 	" AND NUM_DESC = '" + cPasta + "'"
	EndIf	
	
	aRegistros := JurSQL(cQuery, {"NUM_DESC", "R_E_C_N_O_"})

	RestArea(aArea)

Return aRegistros

//-------------------------------------------------------------------
/*/{Protheus.doc} PastasNsz
Carrega as pastas na arvore que são filhas da NSZ.

@param oTree - Árvore da tela
@author Rafael Tenorio da Costa
@since 06/09/16
/*/
//-------------------------------------------------------------------
Static Function PastasNsz(oTree)

	Local aRegistros := RetPasta(/*cPasta*/)
	Local cQuery	 := ""
	Local nCont		 := 0
	
	If oTree:TreeSeek("NSZ")
	
		For nCont:=1 To Len(aRegistros)
		
			cPasta := SubStr(aRegistros[nCont][1], 5)
			cCargo := AllTrim(aRegistros[nCont][1])
		
			oTree:AddItem( cPasta, cCargo, "FOLDER5", "FOLDER6", /*cFile1*/, /*cFile2*/, 2)
		Next nCont

		//Volta para pasta raiz
		oTree:TreeSeek("RAIZ")
		
		oTree:Refresh()
	EndIf

	ASize(aRegistros, 0)
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} FiltroNsz
Filtro a partir da NSZ que será aplicado as demais entidades.

@param  cCargo - Entidade posicionada
@author Rafael Tenorio da Costa
@since  08/09/16
/*/
//-------------------------------------------------------------------
Static Function FiltroNsz(cCargo, cCajuri, cCodOri, nNivel)

	Local cFiltro 	:= ""
	Local aEntidades 	:= {"NT4","NTA","NT2","NT3","NUQ","NSY"}
	Local cEntidade	:= ""
	Local nCont		:= 0
	Local cTemp		:= "" //variável que vai guardar o filtro
	Local cCodConsu  	:= ""
	
	Default cCodOri 	:= ""
	Default nNivel  	:= 1
	
	If Empty(cCodOri)
		cCodOri := cCajuri
	EndIf
	
	If cCargo == "RAIZ"
		
		cFiltro := " .And. ("
		
		For nCont:=1 To Len(aEntidades)
			cEntidade := aEntidades[nCont] 	
			cTemp := CodsEntida(cEntidade, cCajuri)
			if !Empty(cTemp) //valida se existem códigos
				cFiltro	  += " (NUM->NUM_ENTIDA == '" + cEntidade + "' .And. AllTrim(NUM->NUM_CENTID) $ '" + cTemp + "') .Or."
			Endif
		Next nCont
		
		cFiltro += " (NUM->NUM_ENTIDA == 'NSZ' .And. AllTrim(NUM->NUM_CENTID) == '" + AllTrim(xFilial("NSZ") + cCodOri) + "')"
		cFiltro += " )"
	Else
		cFiltro := " .And. NUM->NUM_ENTIDA == '" + cCargo + "' .And. AllTrim(NUM->NUM_CENTID) "
		
		If cCargo == "O0N"
			cCodConsu := AllTrim(xFilial(cCargo) + cCodOri)
			cFiltro += " $ '" + cCodConsu + "'"
		Else
			If !Empty(cCodOri) .AND. (nNivel == 1)
				cCodConsu := AllTrim(xFilial(cCargo) + cCodOri)
				cFiltro += " == '" + cCodConsu + "'"
			Else
				cCodConsu := CodsEntida(cCargo, cCajuri)
				cFiltro += " $ '" + cCodConsu + "'"
			EndIf
		EndIf
	EndIf

Return cFiltro

//-------------------------------------------------------------------
/*/{Protheus.doc} CodsEntida
Codigos da entidades filtrados a partir da NSZ.

@param  cEntidade - Entidade posicionada
@author Rafael Tenorio da Costa
@since  08/09/16
/*/
//-------------------------------------------------------------------
Static Function CodsEntida(cEntidade, cCajuri)

	Local aArea  	:= GetArea()
	Local aAreaSX2  := SX2->( GetArea() )
	Local cQuery 	:= ""
	Local cUnico	:= ""
	Local aCodigos	:= {}
	Local cCodigos	:= ""
	Local nCont		:= 0

	//Carrega campos que compõe o codigo da entidade
	SX2->( DbSetOrder(1) )
	If SX2->( DbSeek(cEntidade) )
		If !Empty(SX2->X2_UNICO)
			cUnico  := AllTrim(SX2->X2_UNICO)
		EndIf
	EndIf	

	cQuery := " SELECT DISTINCT NUM_CENTID"
	cQuery += " FROM " + RetSqlName("NSZ") + " NSZ INNER JOIN " + RetSqlName(cEntidade) + " " + cEntidade + " "
	cQuery += 	" ON NSZ_FILIAL = " + cEntidade + "_FILIAL AND NSZ_COD = " + cEntidade + "_CAJURI"
	cQuery += " INNER JOIN " + RetSqlName("NUM") + " NUM"
	cQuery += 	" ON " + cEntidade + "_FILIAL = NUM_FILENT AND (" + Replace(cUnico,'+','||') + ") = NUM_CENTID AND NUM_ENTIDA = '" + cEntidade + "'"
	cQuery += " WHERE NSZ.D_E_L_E_T_ = ' '"
	cQuery += 	" AND " + cEntidade + ".D_E_L_E_T_ = ' '"
	cQuery += 	" AND NUM.D_E_L_E_T_ = ' '"
	cQuery += 	" AND NSZ_FILIAL = '" + NSZ->NSZ_FILIAL + "'" 
	cQuery += 	" AND NSZ_COD = '" + cCajuri + "'"

	aCodigos := JurSQL(cQuery, {"NUM_CENTID"})
	
	For nCont:=1 To Len(aCodigos)
		cCodigos += AllTrim(aCodigos[nCont][1]) + ","
	Next nCont

	RestArea(aAreaSX2)
	RestArea(aArea)

Return cCodigos

//-------------------------------------------------------------------
/*/{Protheus.doc} ExisteDocs
Verifica se existe documento para uma determinada entidade.

@param 	cEntidade	- Entidade que será consultada
@param 	cEntiFilha	- Codigo da entidade filha
@return	lRetorno	- Define se existe 	
@author Rafael Tenorio da Costa
@since  09/09/16
/*/
//-------------------------------------------------------------------
Static Function ExisteDocs(cEntidade, cEntiFilha)

	Local aArea		:= GetArea()
	Local lRetorno	:= .F.
	Local aRegistros:= {}
	Local cQuery	:= ""
	
	Default cEntiFilha := ""
	
	cQuery := " SELECT NUM_FILIAL, NUM_COD"
	cQuery += " FROM " + RetSqlName("NUM")
	cQuery += " WHERE D_E_L_E_T_ = ' ' AND NUM_FILIAL = '" + xFilial("NUM") + "'"
	cQuery += " AND NUM_ENTIDA = '" + cEntidade + "'"
	cQuery += " AND RTRIM( LTRIM(NUM_CENTID) ) <> ''"	

	If !Empty(cEntiFilha)
		cQuery += " AND NUM_DESC = '" + cEntiFilha + "'"
	EndIf

	aRegistros := JurSQL(cQuery, {"NUM_FILIAL", "NUM_COD"})

	If Len(aRegistros) > 0
		lRetorno := .T.
	EndIf

	Asize(aRegistros, 0)
	RestArea(aArea)
	
Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCaminho
Retorna o caminho físico do arquivo. Pode ser através do código
ou nome por questões de compatibilidade

@param 	cCodObj	- Código do objeto
@return	lRetorno	- Define se existe 	
@author André Spirigoni Pinto
@since  10/02/17
/*/
//-------------------------------------------------------------------
Static Function GetCaminho(cCodObj)
Local cRet := ""
Local cBase := MsDocPath()
//pega o conteúdo do campo do nome do arquivo na ACB
Local cArqACB := JurGetDados("ACB",1,xFilial("ACB")+cCodObj,"ACB_OBJETO")

//valida se o código esta gravado no campo ACB_OBJETO ou o nome do arquivo
if (cArqACB == cCodObj) 
	cRet := cBase + "\" + cCodObj
Else
	//compatibilidade com a base de conhecimento antiga
	cRet := cBase + "\" + cArqACB
Endif
				
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J26AWizard
Wizard para migração dos documentos da estrutura antiga da base de conhecimento
para a estrutura nova

@param 	cFiltro	- Filtro SQL para restringir os dados que serão migrados para teste

@author André Spirigoni Pinto
@since  10/02/17
/*/
//-------------------------------------------------------------------
Function J26AWizard(cFiltro)

Default cFiltro := ""

If ApMsgNoYes(I18N(STR0048,{CRLF,CRLF+CRLF,CRLF+CRLF})) //"Utilize esta rotina para atualizar o conteúdo da base de conhecimento (versões anteriores à 12.1.16) para o novo modelo ou para migração da base para o FLUIG.#1Se for utilizar o FLUIG, certifique-se de que a integração esteja habilitada.#2Faça backup da tabela NUM antes de prosseguir.#3Deseja continuar?"                                                                                                                                                                                                  
	Processa({|| J26AMigra(cFiltro)})
Endif


Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J26AMigra
Wizard para migração dos documentos da estrutura antiga da base de conhecimento
para a estrutura nova

@param 	cFiltro	- Filtro SQL para restringir os dados que serão migrados para teste
@return	lRetorno	- Define se existe 	
@author André Spirigoni Pinto
@since  10/02/17
/*/
//-------------------------------------------------------------------
Static Function J26AMigra(cFiltro)
Local aArea		:= GetArea()
Local lRetorno	:= .T.
Local aRegistros:= {}
Local cQuery	:= ""
Local nCt
Local nTam := 0
Local nQtd := 0

Default cFiltro := ""
Default lDebug := .F.

cQuery := " SELECT ACB_FILIAL, ACB_CODOBJ, ACB_OBJETO, AC9_ENTIDA, AC9_CODENT"
cQuery += " FROM " + RetSqlName("ACB") + " ACB, " + RetSqlName("AC9") + " AC9" 
cQuery += " WHERE AC9_FILIAL = '" + xFilial("AC9") + "' AND AC9_ENTIDA IN ('NSZ','NT2','NT3','NT4','NTA','NUQ','NSY','SA2')"
cQuery += " AND AC9.AC9_CODOBJ = ACB.ACB_CODOBJ" 
cQuery += " AND AC9.D_E_L_E_T_ = ' ' AND ACB_FILIAL = '" + xFilial("ACB") + "' AND ACB.D_E_L_E_T_ = ' ' "

if (!Empty(cFiltro))
	cQuery += cFiltro
Endif

aRegistros := JurSQL(cQuery, {"ACB_FILIAL", "ACB_CODOBJ", "ACB_OBJETO","AC9_ENTIDA","AC9_CODENT"})
nTam := Len(aRegistros)

ProcRegua(nTam) //atualiza a referência da barra de progresso

If nTam > 0
	//faz a migração
	For nCt := 1 to nTam
		IncProc(I18N(STR0049, { alltrim(str(nCt)), alltrim(str(nTam)) })) //"Migrando documento #1 de #2"
		if J26AMigraArq(aRegistros[nCt][2],aRegistros[nCt][4],aRegistros[nCt][5],SubStr(aRegistros[nCt][3],1, Rat(".", aRegistros[nCt][3])-1),SubStr(aRegistros[nCt][3], Rat(".", aRegistros[nCt][3]), 4))
			nQtd++
		Endif
	Next
EndIf

aSize(aRegistros, 0)
RestArea(aArea)

ApMsgInfo(I18N(STR0050, {AllTrim(str(nQtd))})) //"Foram migrados #1 documentos."
	
Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} J26AMigraArq
Cria os registros da base do formato antigo para o formato novo, na NUM

@param 	cCodObj	- Código do objeto
@param 	cEntidade	- Entidade
@param 	cCodEnt	- Código da entidade
@param 	cArquivo	- Nome do arquivo (sem extenção
@param 	cExten	- Extenção do arquivo
@return	lRetorno	- Define se existe 	
@author André Spirigoni Pinto
@since  10/02/17
/*/
//-------------------------------------------------------------------
Static function J26AMigraArq(cCodObj,cEntidade,cCodEnt,cArquivo,cExten)
Local lRet := .T.
Local lFluig := SuperGetMv('MV_JDOCUME',,'1') == '3'
Local cPastaFluig := "0"
Local cCaminho := ""
Local cIdDoc := ""

if (!lFluig) //valida se o destino é FLUIG
	//base de conhecimento
	DbSelectArea("NUM")
	DbSetOrder(4)
	//NUM_FILIAL+NUM_DOC+NUM_ENTIDA+NUM_CENTID                                                                                                                        
	if !(NUM->(dbSeek(xFilial("NUM") + PadR(cArquivo, 254) + cEntidade + PadR(cCodEnt, 50))))
		Reclock("NUM", .T.)
			NUM->NUM_FILIAL := xFilial("NUM")
			NUM->NUM_COD    := GetSXENum("NUM","NUM_COD")
			NUM->NUM_FILENT := xFilial(cEntidade)
			NUM->NUM_ENTIDA := cEntidade
			NUM->NUM_CENTID := cCodEnt
			NUM->NUM_DOC    := cArquivo
			NUM->NUM_NUMERO := cCodObj
			NUM->NUM_DESC   := ""
			NUM->NUM_EXTEN  := cExten  
		NUM->( MsUnLock() )
		ConfirmSX8()
	Else
		lRet := .F.
	Endif
Else
	//FLUIG
	if (cEntidade=="NSZ")
		cPastaFluig := J26AGetPst(cCodEnt)
	Else
		cPastaFluig := J26AGetPst(xFilial(cEntidade) + JurGetDados(cEntidade,1,cCodEnt,cEntidade+"_CAJURI"))
	Endif
	
	if cPastaFluig != "0"
		//Envia o doc para o FLUIG
		cCaminho := GetCaminho(cCodObj) 
		if File(cCaminho)
			if (cIdDoc := JDocFluig(cCaminho, cPastaFluig)) != "0" //Envia o documento para o fluig
				NUM->( dbSetOrder( 2 ) )
				If !NUM->( dbSeek( xFilial( 'NUM' ) + PadR( cIdDoc+";1000", TamSX3('NUM_DOC')[1]) ) )	
					RecLock( 'NUM', .T. )  //Trava registro
						NUM->NUM_FILIAL := xFilial( 'NUM' )
						NUM->NUM_COD    := GetSXENum("NUM","NUM_COD")
						NUM->NUM_FILENT := xFilial(cEntidade)
						NUM->NUM_ENTIDA := cEntidade
						NUM->NUM_CENTID := cCodEnt
						NUM->NUM_DOC    := cIdDoc+";1000"
						NUM->NUM_NUMERO := ''
						NUM->NUM_DESC   := cArquivo
						NUM->NUM_EXTEN  := ''
					MsUnlock()     //Destrava registro
					ConfirmSX8()
				Endif
			Endif
		Else
			lRet := .F.
		Endif
	Endif
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J26AWizard
Wizard para migração dos documentos da estrutura antiga da base de conhecimento
para a estrutura nova

@param 	cChvCaj	- Chave do processo, filial + código

@return	lRetorno	- Define se existe 	
@author André Spirigoni Pinto
@since  10/02/17
/*/
//-------------------------------------------------------------------
Static Function J26AGetPst(cChvCaj)
Local aArea		:= GetArea()
Local lRetorno	:= .T.
Local aRegistros:= {}
Local cQuery	:= ""
Local cIdFluig := "0"

cQuery := " SELECT NZ7_LINK"
cQuery += " FROM " + RetSqlName("NSZ") + " NSZ, " + RetSqlName("NZ7") + " NZ7 " 
cQuery += " WHERE NSZ_CCLIEN = NZ7_CCLIEN AND NZ7_LCLIEN = NSZ_LCLIEN AND rtrim(ltrim((NSZ_FILIAL||NSZ_COD))) = '" + AllTrim(cChvCaj) + "'"
cQuery += " AND NZ7_STATUS='2' AND NZ7_NUMCAS = NSZ_NUMCAS"
cQuery += " AND NZ7_FILIAL = '" + xFilial("NZ7") + "'"
cQuery += " AND NSZ.D_E_L_E_T_ = ' ' AND NZ7.D_E_L_E_T_ = ' '"

aRegistros := JurSQL(cQuery, {"NZ7_LINK"})

If Len(aRegistros) > 0
	//faz a migração
	cIdFluig := SubStr(aRegistros[1][1],1,at(";",aRegistros[1][1])-1)
EndIf

aSize(aRegistros, 0)
RestArea(aArea)
	
Return cIdFluig

//-------------------------------------------------------------------
/*/{Protheus.doc} J026aErrAr
Retorna a descricao do erro que ocorreu na geracao do arquivo.

@param	nErro		- Codigo do erro retornado pela funcao FError()
@return cMsgErro	- Descricao do erro

@author Rafael Tenorio da Costa
@since 17/08/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function J026aErrAr( nErro )

	Local cMsgErro := ""
	
	Do Case
	
		Case nErro == 0	
			cMsgErro := STR0053 //"Operação bem-sucedida."
		Case nErro == 2	
			cMsgErro := STR0054 //"Arquivo não encontrado."
		Case nErro == 3	
			cMsgErro := STR0055 //"Diretório não encontrado."
		Case nErro == 4	
			cMsgErro := STR0056 //"Muitos arquivos foram abertos. Verifique o parâmetro FILES."
		Case nErro == 5	
			cMsgErro := STR0057 //"Impossível acessar o arquivo."
		Case nErro == 6	
			cMsgErro := STR0058 //"Número de manipulação de arquivo inválido."
		Case nErro == 8	
			cMsgErro := STR0059 //"Memória insuficiente."
		Case nErro == 15
			cMsgErro := STR0060 //"Acionador (Drive) de discos inválido."
		Case nErro == 19	
			cMsgErro := STR0061 //"Tentativa de gravar sobre um disco protegido contra escrita."
		Case nErro == 21
			cMsgErro := STR0062 //"Acionador (Drive) de discos inoperante."
		Case nErro == 23
			cMsgErro := STR0063 //"Erro de dados no disco."
		Case nErro == 29
			cMsgErro := STR0064 //"Erro de gravação no disco."
		Case nErro == 30
			cMsgErro := STR0065 //"Erro de leitura no disco."
		Case nErro == 32
			cMsgErro := STR0066 //"Violação de compartilhamento."
		Case nErro == 33
			cMsgErro := STR0067 //"Violação de bloqueio."
			
	End Case
	
Return cMsgErro