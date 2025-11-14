#Include 'Protheus.ch'
#INCLUDE "UPDMDTCH2.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTE1
Update para a tabela TMY

@author Gabriel Gustavo de Mora	
@since 20/01/2016
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDTE1()

	Local cModulo := "MDT"
	Local nVersao := 3
	Local bPrepar := {|| MDTE1INI() }
	Local bFinish := {|| MDTE1FIM() }
	
	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish )

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MDTE1INI
Função que carrega variáveis para alteração do dicionário.

@author Gabriel Gustavo de Mora
@since 20/01/2016
/*/
//---------------------------------------------------------------------
Static Function MDTE1INI()

	//-------------------------------------------
	//Variáveis PRIVATE utilizadas pelo NGCRIUPD
	//-------------------------------------------
	aSX2  := {} //-> Array contendo Indices	
	aSX3  := {} //-> Array contendo Campo
	aHelp := {} //-> Array contendo Helps para Inclusao/Alteracao
	
	//--------------------------
	//Cria ou altera tabela SX2
	//--------------------------
	aAdd( aSX2, {"TMY"} ) //"Ambiente Fisico de Risco"
	
	//--------------------------
	//Cria ou altera tabela SX3
	//--------------------------
	//--------------------------
	//TMY_CONFIN
	//--------------------------
	aAdd(aSX3,{ "TMY",Nil, "TMY_CONFIN", "C", 1, 0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0276, STR0276, STR0276,; 					//Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0277, STR0277, STR0277,;						//Desc. Port.,Desc.Esp.,Desc.Ing.
		"@!",;												//Picture
		"Pertence('12')",;								//Valid
		X3_EMUSO_USADO,;									//Usado
		"",;												//Relacao
		"", 1, X3_USADO_RESERV, '', '',;				//F3,Nivel,Reserv,Check,Trigger
		"S", "N", "A", "R", " ",;						//Propri,Browse,Visual,Context,Obrigat
		"",;												//VldUser
		STR0155, STR0155, STR0155,;						//Box Port.,Box Esp.,Box Ing.
		"", "", "", "", "",;								//PictVar,When,Ini BRW,GRP SXG,Folder
		"N", "", "", "", " ", " " } )					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		
	aAdd( aHelp, { "TMY_CONFIN", STR0278 ,,," " } )	//"Liberação para trabalho em espaço confinado. Informe 1=Sim ou 2=Não."
	
	//--------------------------
	//TMY_TMC
	//--------------------------	
	aAdd(aSX3,{ "TMY",Nil, "TMY_TMC", "C", 1, 0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0279, STR0279, STR0279,; 					//Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0280, STR0280, STR0280,;						//Desc. Port.,Desc.Esp.,Desc.Ing.
		"@!",;												//Picture
		"Pertence('12')",;								//Valid
		X3_EMUSO_USADO,;									//Usado
		"",;												//Relacao
		"", 1, X3_USADO_RESERV, '', '',;				//F3,Nivel,Reserv,Check,Trigger
		"S", "N", "A", "R", " ",;						//Propri,Browse,Visual,Context,Obrigat
		"",;												//VldUser
		STR0155, STR0155, STR0155,;						//Box Port.,Box Esp.,Box Ing.
		"", "", "", "", "",;								//PictVar,When,Ini BRW,GRP SXG,Folder
		"N", "", "", "", " ", " " } )					//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogr
		
	aAdd( aHelp, { "TMY_TMC", STR0281 ,,," " } )	//"Liberação para trabalho em altura. Informe 1=Sim ou 2=Não."
	
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MDTE1FIM
Define as mudancas a serem feitas na base de dados

@author Gabriel Gustavo de Mora
@since 20/01/2016
@version MP11
/*/
//---------------------------------------------------------------------
Static Function MDTE1FIM()

Local lConfin := .F.
	
	//Define o campo TMY_CONFIN e TMY_TMC como não para os registros já existentes.
	dbSelectArea( "TMY" )
	dbSetOrder(1)
	dbGoTop()
	If !AliasInDic("TY7") //Caso não exista a tabela TY7
		While !Eof()
			If Empty(TMY->TMY_CONFIN)
				RecLock( "TMY", .F. )
					TMY->TMY_CONFIN := "2" //Não
				MsUnlock("TMY")
			EndIf
			
			If Empty(TMY->TMY_TMC)
				RecLock( "TMY", .F. )
					TMY->TMY_TMC := "2" //Não
				MsUnlock("TMY")
			EndIf
			
			dbSelectArea( "TMY" )
			TMY->( dbSkip() )
		End
	Else
		While !Eof()
			DbSelectArea("TY7")
			dbSetOrder(1)//"TY7_FILIAL+TY7_NUMASO+TY7_PERMIS"
			dbSeek(xFilial("TY7")+TMY->TMY_NUMASO)
				While !Eof() .And. TMY->TMY_NUMASO == TY7->TY7_NUMASO .And. !lConfin
					If  TY7->TY7_TIPERM == "8"//Permissão para espaço em trabalho confinado.
						lConfin := .T.
					Endif
					TY7->( dbSkip() )//Vai para o proximo registro.
				End
				If lConfin//Verifica se existe alguma permissão de espaço confinado.
					RecLock("TMY",.F.)
						TMY->TMY_CONFIN := "1" //Sim
					MsUnLock("TMY")
					lConfin := .F.
				Else 
					RecLock("TMY",.F.)
						TMY->TMY_CONFIN := "2" //Não
					MsUnLock("TMY")
				Endif
				If Empty(TMY->TMY_TMC)//Atualiza o campo de movimentação de carga
					RecLock( "TMY", .F. )
						TMY->TMY_TMC := "2" //Não
					MsUnlock("TMY")
				EndIf
				
			TMY->( dbSkip() )//Vai para o proximo registro
		End
	EndIf
	
Return