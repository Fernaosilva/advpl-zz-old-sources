#Include "Protheus.ch"
#Include "UPDMDTCH2.ch"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTA3	
UPDATE para adequacao do SIGAMDT para a Arvore Logica.

@return Nil

@sample
U_UPDMDTA3()

@author Guilherme Benkendorf
@since 25/04/2014
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMDTA3()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fMDTINIA3() }
	Local bFinish := {|| fMDTFIMA3() }
	Local bVerEmp := {|| fMDTEMPA3() }
	Local nVersao := UPDVERSAO
	
	Private aCodNR09 := {}
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTINIA3
Funcao que carrega variaveis para alteracao do dicionario.

@return Nil

@sample
fMDTINIA3()

@author Guilherme Benkendorf
@since 25/04/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fMDTINIA3()
	aSXB := {}
	aSX3 := {}
	aSX6 := {}
	aSX3Alter:={}
	aHelp:= {}
	
	aAdd(aSXB,{"MDTGEN","1","01","RE" ,"","","" ,"SX5"         } )
	aAdd(aSXB,{"MDTGEN","2","01","01" ,"","","" ,"&cMdtGenFun" } )
	aAdd(aSXB,{"MDTGEN","5","01",""   ,"","","" ,"&cMdtGenRet" } )

	aAdd( aSx3Alter, { "TN0", "TN0_NOMAGE" , "X3_RELACAO" , "If( INCLUI,'',Posicione( 'TMA', 1, xFilial( 'TMA' ) + TN0->TN0_AGENTE, 'TMA_AGENTE' ))" } )
	aAdd( aSx3Alter, { "TN0", "TN0_NOMFON" , "X3_RELACAO" , "If( INCLUI,'',Posicione( 'TN7', 1, xFilial( 'TN7' ) + TN0->TN0_FONTE , 'TN7_NOMFON' ))" } )
	aAdd( aSx3Alter, { "TN0", "TN0_NOMAMB" , "X3_RELACAO" , "If( INCLUI,'',Posicione( 'TNE', 1, xFilial( 'TNE' ) + TN0->TN0_CODAMB, 'TNE_NOME'   ))" } )
	aAdd( aSx3Alter, { "TN0", "TN0_DESMED" , "X3_RELACAO" , "If( INCLUI,'',Posicione( 'TO4', 1, xFilial( 'TO4' ) + TN0->TN0_MEDCON, 'TO4_NOMCTR' ))" } )
	aAdd( aSx3Alter, { "TJF", "TJF_DESC"   , "X3_RELACAO" , "If( INCLUI,'',Posicione( 'TO4', 1, xFilial( 'TO4' ) + TJF->TJF_MEDCON, 'TO4_NOMCTR' ))" } )
	
	aAdd(aSX3,{"TAF",Nil,"TAF_EVEMDT","C",250,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0142,STR0142,STR0142,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Eventos PG" 
				STR0143,STR0143,STR0143,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Eventos da Planta Gráfica"
				'',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','A','R',"",;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX6,{"MV_NG2PVLA","C", STR0122,;//"Indica o prazo de vencimento para os Laudos "
												STR0122,;//"Indica o prazo de vencimento para os Laudos "
												STR0122,;//"Indica o prazo de vencimento para os Laudos "
												STR0123,;//"Ambientais. Valor padrão 30 dias. Unidade em dias."
												STR0123,;//"Ambientais. Valor padrão 30 dias. Unidade em dias."
												STR0123,;//"Ambientais. Valor padrão 30 dias. Unidade em dias."
												,,,;
												"30","30","30","S" } )
												
	aAdd(aHelp,{"TAF_EVEMDT",STR0144})//"Conjunto de caracteres informando os eventos executados pela Planta Gráfica. Para o Módulo de Medicina e Segurança do Trabalho (SIGAMDT)."
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTFIMA3
Funcao para gravação das opções de Imagens.

@return Nil

@sample fMDTINIA3()

@author Guilherme Benkendorf
@since 25/04/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fMDTFIMA3()
	Local aGrupo := {}
	Local aPng   := {}
	
	Local cCodigo
	Local nPosEmp
	
	Local nX, nY
	Local aFiliais := FWLoadSM0()
	
	//-------------------------------------
	/*/
	  aGrupo[][1] - Opcao
	  aGrupo[][2] - Descrição
	  aGrupo[][3] - Visual
	  aGrupo[][4] - Propriedade
	 
	  aPng[][1] - Tipo de Imagem
	  aPng[][2] - Nome da Imagem
	  aPng[][3] - Descrição da Imagem
	  aPng[][4] - Tooltip
	  aPng[][5] - Item Visível
	  aPng[][6] - Proprietário
	
	/*/
	//-------------------------------------
	
	For nY := 1 To Len(aFiliais)
		If aFiliais[nY,1] == cEmpAnt
			If (nPosEmp := aScan( aCodNR09, { |x| x[1] == cEmpAnt .And. x[2] == xFilial( "TU0",aFiliais[nY,2] ) } )) > 0

				If nPosEmp > 0
			
					cCodigo := aCodNR09[nPosEmp][3]
					aPng := fGetPngRis()
			
					aAdd(aGrupo, {cCodigo,STR0124,"1","1"} ) //"Riscos"
					
					dbSelectArea("TU0")
					dbSetOrder(1)
					ProcRegua(Len(aGrupo))
					For nX := 1 to Len(aGrupo)
						IncProc(STR0125) //"Processando registros"
						If !dbSeek( xFilial("TU0",aFiliais[nY,2]) + PADR( aGrupo[nX][1], Len( TU0->TU0_OPCAO ) ) )
							RecLock("TU0",.T.)
							TU0->TU0_FILIAL:= xFilial("TU0",aFiliais[nY,2])
							TU0->TU0_OPCAO := aGrupo[nX][1]
							TU0->TU0_DESCRI:= AllTrim(aGrupo[nX][2])
							TU0->TU0_VISIBL:= aGrupo[Nx][3]
							TU0->TU0_PROPRI:= aGrupo[nX][4]
							MsUnlock("TU0")
						EndIf
					Next nX
				
					dbSelectArea("TU1")
					dbSetOrder(1)
					ProcRegua(Len(aPng))
					For nX := 1 to Len(aPng)
						IncProc(STR0125) //"Processando registros"
						If !dbSeek(xFilial("TU1",aFiliais[nY,2]) + cCodigo + ;
															  PADR( aPng[nX][1], Len(TU1->TU1_TIPIMG) )  + ;
															  PADR( aPng[nX][2], Len( TU1->TU1_IMAGEM ) ) )
							RecLock("TU1",.T.)
							TU1->TU1_FILIAL := xFilial("TU1",aFiliais[nY,2])
							TU1->TU1_OPCAO := cCodigo
							TU1->TU1_TIPIMG:= aPng[nX][1]
							TU1->TU1_IMAGEM:= aPng[nX][2]
							TU1->TU1_DESCRI:= AllTrim(aPng[nX][3])
							TU1->TU1_TOOLTI:= AllTrim(aPng[nX][4])
							TU1->TU1_VISIBL:= aPng[nX][5]
							TU1->TU1_PROPRI:= aPng[nX][6]
							MsUnlock("TU1")
						EndIf
					Next nX
			
				EndIf
			EndIf
		EndIf
	Next nY
	
	NGSX3ORDER("TAF_EVEMDT","TAF","TAF_EVENTO")
	
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTEMPA3
Funcao para gravação das opções de Imagens.

@return lRet .T./.F.

@sample fMDTEMPA3()

@author Guilherme Benkendorf
@since 25/04/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fMDTEMPA3()
	Local nTamCpo := Len( TU0->TU0_OPCAO )
	Local nX
	Local cCodigo := PADR( "NR09", nTamCpo )
	
	Local oDlgRIs, oPnl, oGroup, oGet
	Local bConfirm
	Local lRet := .T.
	Local aFiliais := FWLoadSM0()
	
	dbSelectArea( "TU0" )
	dbSetOrder( 1 )//TU0_FILIAL+TU0_OPCAO
	For nX := 1 To Len(aFiliais)
		If aFiliais[nX,1] == cEmpAnt
			If dbSeek( xFilial( "TU0",aFiliais[nX,2] ) + cCodigo )

				If !fChkRegTU1( aFiliais[nX,1],aFiliais[nX,2], cCodigo )
					//Define propriedades do EnchoiceBar
					bConfirm := {|| SetWndDefault(oDlgRIs) , lRet := fValidCod(cCodigo) , If( lRet, oDlgRIs:End(), .F.) }
						
					Define MsDialog oDlgRIs From 0,0 To 200,345 Title STR0126 COLOR CLR_BLACK,CLR_WHITE STYLE nOr(DS_MODALFRAME,WS_POPUP,WS_CAPTION) Pixel  //"Opções de Imagens da Planta Gráfica"
											oDlgRis:lEscClose := .F. //Nao permite sair ao se pressionar a tecla ESC.
					
						oPnl := TPanel():New(0,0,,oDlgRIs,,,,,,0,0,.F.,.F.)
							oPnl:Align := CONTROL_ALIGN_ALLCLIENT

						oGroup := TGroup():New(05,04,80,170,Alltrim( aFiliais[nX,1])+" - "+Alltrim( aFiliais[nX,7] ),oPnl,,,.T.)
						
						oSay   := TSay():New(13,08,{|| STR0127},oPnl,,,,,,.T.,CLR_BLACK,CLR_WHITE,160,20) //"O sistema esta cadastrando um grupo de 'Opções de Imagens da Planta Gráfica', mas verificou que já existe o código 'NR09' preenchido. Por favor, preencha o novo do código."
							
						//Campo de busca
						oGet := TGet():New( 45, 10, {|u| if( Pcount()>0, cCodigo:= u, cCodigo ) }, oPnl, 125, 7, "@!",;
					 										/*bValid*/, CLR_BLACK, /*nClrBack*/, /*oFont*/, , , .T., , , {||  },;
					 										, , /*bChange*/,/*lReadOnly*/,/*lPassword*/ , , cCodigo, , , , /*lHasButton*/,;
					 										/*lNoButton*/, /*cLabelText*/ ,/*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/  )
					 	
					 	oButton := TButton():New( 85, 68, STR0128, oPnl, bConfirm, 38, 12,,,, .T.,,,,,, )//"Confirmar"
						oButtonAlign := CONTROL_ALIGN_BOTTOM
					
					Activate MsDialog oDlgRIs ON INIT (SetKey(K_CTRL_O,bConfirm)) CENTERED
		   	EndIf
			EndIf

  			If aScan( aCodNR09, {|x| x[1] == aFiliais[nX,1] .And. x[2] == xFilial( "TU0",aFiliais[nX,2] ) .And. x[3] == cCodigo } ) == 0
				aAdd( aCodNR09, {aFiliais[nX,1], xFilial( "TU0",aFiliais[nX,2] ), cCodigo } )
			EndIf

		EndIf
		
	Next nX
	
Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} fValidCod
Valida cadastro de código da TU0. Através da TU1.

@return lRet := .T./.F.

@sample Valid fValidCod(cCodigo)
@param cCodigo
@author Guilherme Benkendorf
@since 25/06/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fChkRegTU1(cEmp, cFil, cCodigo)
	Local aPng := fGetPngRis()
	Local nX
	Local lRet
	
	dbSelectArea("TU1")
	dbSetOrder(1)
	If cEmp == cEmpAnt
		For nX := 1 to Len(aPng)
			lRet := dbSeek(xFilial("TU1", cFil) + cCodigo + PADR( aPng[nX][1], Len(TU1->TU1_TIPIMG) ) + PADR( aPng[nX][2], Len( TU1->TU1_IMAGEM ) ) )
			If !lRet
				Exit
			EndIf		
		Next nX
	EndIf

Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} fValidCod
Valida cadastro de código da TU0.

@return lRet := .T./.F.

@sample Valid fValidCod(cCodigo)
@param cCodigo
@author Guilherme Benkendorf
@since 25/06/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fValidCod(cCodigo)
	Local lRet := .T.
	
	If ExistCpo( "TU0", cCodigo, 1 )
		ShowHelpDlg(STR0129,{"'"+Alltrim(cCodigo)+"' "+STR0130},1,{STR0131},1)//"já existe registro cadastrado."###//"Informe outro código."
		lRet := .F.
	ElseIf Empty(cCodigo)
		ShowHelpDlg(STR0129,{STR0132},1,{STR0133},1)//"Cadastro vazio inválido."###"Informe o código."
		lRet := .F.
	EndIf
	
Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} fGetPngRis
Carrega array com os cadastros a serem inclusos na TU1

@return aPng

@sample aPng := fGetPngRis()

@author Guilherme Benkendorf
@since 25/06/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fGetPngRis()
	Local aPng := {}
		
		aAdd(aPng,{"1","ng_ico_ris_aci_1.png",STR0134,STR0137,"1","1"}) //"Grau 1"###"Risco Acidente"
		aAdd(aPng,{"1","ng_ico_ris_aci_2.png",STR0135,STR0137,"1","1"}) //"Grau 2"###"Risco Acidente"
		aAdd(aPng,{"1","ng_ico_ris_aci_3.png",STR0136,STR0137,"1","1"}) //"Grau 3"###"Risco Acidente"
		
		aAdd(aPng,{"1","ng_ico_ris_bio_1.png",STR0134,STR0138,"1","1"}) //""Grau 1""###"Risco Biológico"
		aAdd(aPng,{"1","ng_ico_ris_bio_2.png",STR0135,STR0138,"1","1"}) //""Grau 2""###"Risco Biológico"
		aAdd(aPng,{"1","ng_ico_ris_bio_3.png",STR0136,STR0138,"1","1"}) //""Grau 3""###"Risco Biológico"
	
		aAdd(aPng,{"1","ng_ico_ris_erg_1.png",STR0134,STR0139,"1","1"}) //""Grau 1""###"Risco Ergométrico"
		aAdd(aPng,{"1","ng_ico_ris_erg_2.png",STR0135,STR0139,"1","1"}) //""Grau 2""###"Risco Ergométrico"
		aAdd(aPng,{"1","ng_ico_ris_erg_3.png",STR0136,STR0139,"1","1"}) //""Grau 3""###"Risco Ergométrico"
		
		aAdd(aPng,{"1","ng_ico_ris_fis_1.png",STR0134,STR0140,"1","1"}) //""Grau 1""###"Risco Físico"
		aAdd(aPng,{"1","ng_ico_ris_fis_2.png",STR0135,STR0140,"1","1"}) //""Grau 2""###""Risco Físico"
		aAdd(aPng,{"1","ng_ico_ris_fis_3.png",STR0136,STR0140,"1","1"}) //""Grau 3""###"Risco Físico"
		
		aAdd(aPng,{"1","ng_ico_ris_qui_1.png",STR0134,STR0141,"1","1"}) //""Grau 1""###"Risco Químico"
		aAdd(aPng,{"1","ng_ico_ris_qui_2.png",STR0135,STR0141,"1","1"}) //""Grau 2""###"Risco Químico"
		aAdd(aPng,{"1","ng_ico_ris_qui_3.png",STR0136,STR0141,"1","1"}) //""Grau 3""###"Risco Químico"

Return aPng