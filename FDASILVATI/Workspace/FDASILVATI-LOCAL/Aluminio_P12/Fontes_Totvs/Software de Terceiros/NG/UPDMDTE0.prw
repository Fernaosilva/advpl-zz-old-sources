#Include 'Protheus.ch'
#INCLUDE "UPDMDTCH2.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTE0
Cria campo de TMY_ALTURA

@author Guilherme Freudenburg
@since 10/05/2013
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDTE0()

	Local cModulo := "MDT"
	Local nVersao := 2
	Local bPrepar := {|| MDTE0INI() }
	Local bFinish := {|| MDTE0FIM() }
	
	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish )

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MDTE0INI
Função que carrega variáveis para alteração do dicionário.

@author Bruno Lobo de Souza
@since 01/12/2014
/*/
//---------------------------------------------------------------------
Static Function MDTE0INI()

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
	aAdd(aSX3,{ "TMY",Nil, "TMY_ALTURA", "C", 1, 0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0153, STR0153, STR0153,; 					//Tit. Port.,Tit.Esp.,Tit.Ing.
		STR0154, STR0154, STR0154,;						//Desc. Port.,Desc.Esp.,Desc.Ing.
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
		
	aAdd( aHelp, { "TMY_ALTURA", STR0156 ,,," " } )	//"Liberação para trabalho em altura. Informe 1=Sim ou 2=Não."
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MDTE0FIM
Define as mudancas a serem feitas na base de dados

@author Bruno Lobo de Souza
@since 01/12/2014
@version MP11
/*/
//---------------------------------------------------------------------
Static Function MDTE0FIM()

	Local lAltura := .F. 
	
	//Define o campo TMY_ALTURA como não para os registros já existentes.
	dbSelectArea( "TMY" )
	dbSetOrder(1)
	dbGoTop()
	While !Eof()
		If !TY7->(FieldPos("TY7_PERMIS")) > 0 //Caso não exista a tabela TY7
			If Empty(TMY->TMY_ALTURA)
				RecLock( "TMY", .F. )
				TMY->TMY_ALTURA := "2" //Não
				MsUnlock("TMY")
			EndIf
		Else
			DbSelectArea("TY7")
			dbSetOrder(1)//"TY7_FILIAL+TY7_NUMASO+TY7_PERMIS"
			dbSeek(xFilial("TY7")+TMY->TMY_NUMASO)
				While !Eof() .And. TMY->TMY_NUMASO == TY7->TY7_NUMASO .And. !lAltura
					If TY7->TY7_TIPERM == "4" //Permissão para trabalho em altura.
						lAltura := .T. 
					Endif
					TY7->( dbSkip() )
				End 
			If lAltura//Verifica se existe alguma permissão de altura
				RecLock("TMY",.F.)
					TMY->TMY_ALTURA := "1" //Sim
				MsUnLock("TMY")
				lAltura := .F.
			Else
				RecLock("TMY",.F.)
					TMY->TMY_ALTURA := "2" //Não
				MsUnLock("TMY")
			Endif
		Endif

		dbSelectArea( "TMY" )
		TMY->( dbSkip() )
		
	End

Return