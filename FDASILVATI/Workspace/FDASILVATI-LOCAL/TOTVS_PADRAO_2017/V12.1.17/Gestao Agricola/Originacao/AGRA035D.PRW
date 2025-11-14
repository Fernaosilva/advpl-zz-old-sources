#INCLUDE "AGRA035D.ch"
#INCLUDE "protheus.ch"
#INCLUDE "fwmvcdef.ch"

Static _cCod:= ""

/** {Protheus.doc} ARMA035D
Rotina para Cadastro de Tabelas de Descontos Agricolas

@param: 	Nil
@author: 	Fabiane Schulze
@since: 	05/11/2013 
@Uso: 		SIGAAGR - Originação de Grãos
**/
Function AGRA035D( cCodigo )
	Local aAreaAtu	
	Local oMBrowse	:= Nil
	
	_cCod := cCodigo 
	
	dbselectarea("NNI")
	aAreaAtu	:= GetArea()	
	
	dbSelectArea( "NNI" )
	dbSetOrder( 1 )
	dbSeek( xFilial( "NNI" ) + _cCod)
		
	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias( "NNJ" )
	oMBrowse:SetMenuDef( "AGRA035D" )
	oMBrowse:SetDescription( STR0001 ) //"Itens das Tabelas de Descontos"
	oMBrowse:SetFilterDefault( "NNJ_FILIAL == '" + FWxFilial( "NNJ" ) + "'" + " .And. NNJ_CODTAB == '" + _cCod+ "'" )
	oMBrowse:Activate()

	RestArea( aAreaAtu )

Return( Nil )


/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param: 	Nil
@return:	aRotina - Array com os itens do menu
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		AGRA035D - Espécies
**/
Static Function MenuDef()
	Local aRetM		:= {}
	Local aRotina 	:= {}
	Local nx		:= 0

	aAdd( aRotina, { STR0002	, "PesqBrw"				, 0, 1, 0, .T. } ) //"Pesquisar"
	aAdd( aRotina, { STR0003	, "ViewDef.AGRA035D"	, 0, 2, 0, .T. } ) //"Visualizar"
	aAdd( aRotina, { STR0004 	, "ViewDef.AGRA035D"	, 0, 3, 0, .T. } ) //"Incluir"
	aAdd( aRotina, { STR0005   	, "ViewDef.AGRA035D"	, 0, 4, 0, .T. } ) //"Alterar"
	aAdd( aRotina, { STR0006   	, "ViewDef.AGRA035D"	, 0, 5, 0, .T. } ) //"Excluir"
	aAdd( aRotina, { STR0007    , "AGRA035E"			, 0, 4, 0, .F. } ) //"Matriz"
	aAdd( aRotina, { STR0009  	, "ViewDef.AGRA035D"	, 0, 8, 0, .T. } ) //"Imprimir"
	aAdd( aRotina, { STR0010    , "ViewDef.AGRA035D"	, 0, 9, 0, .F. } ) //"Copiar"

	//PONTO DE ENTRADA PARA AÇÕES RELACIONADAS
    If ExistBlock('AG35DMNU')
        aRetM := ExecBlock('AG35DMNU',.F.,.F.)
        If Type("aRetM") == 'A'
            For nx := 1 To Len(aRetM)
            	Aadd(aRotina,aRetM[nx])
            Next nx 
        EndIf
    EndIf 
Return( aRotina )


/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param: 	Nil
@return:	oModel - Modelo de dados
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		AGRA035D - Espécies
*/
Static Function ModelDef()

	Local oStruNNJ 	:= FWFormStruct( 1, "NNJ" )
	Local oStruNNK 	:= FWFormStruct( 1, "NNK" )
	Local oModel 	:= MPFormModel():New( "AGRA035D", /*< bPre >*/, /*< bPost >*/, /*< bCommit >*/, /*< bCancel >*/ )

	oStruNNK:RemoveField( "NNK_CODTAB" )
	oStruNNK:RemoveField( "NNK_CODDES" )

	oStruNNJ:SetProperty( "NNJ_CODTAB"   , MODEL_FIELD_INIT , {| x | x := _cCod}  )
	
	oModel:SetDescription( STR0011 ) //"Itens da Tabela de Desconto"

	oModel:AddFields( "NNJUNICO", Nil, oStruNNJ )
	oModel:AddGrid( "NNKUNICO", "NNJUNICO",   oStruNNK, /*bLinePre*/, /*bLinePost*/{|oModelGrid| PreValLin(oModelGrid)} , /*bPre*/, /*bPost*/, /*bLoad*/ )

	oModel:SetRelation( "NNKUNICO", { { "NNK_FILIAL", "FWxFilial( 'NNJ' )" }, { "NNK_CODTAB", "NNJ_CODTAB" }, { "NNK_CODDES", "NNJ_CODDES" } }, "NNK_SEQ" )
	oModel:SetPrimaryKey( {"NNJ_FILIAL", "NNJ_CODTAB" , "NNJ_CODDES"} )

	oModel:SetOptional( "NNKUNICO", .t. )
	oModel:GetModel( "NNKUNICO" ):SetDelAllLine( .t. )
	oModel:GetModel( "NNKUNICO" ):SetUniqueLine( { "NNK_SEQ" } )

	oModel:GetModel( "NNJUNICO" ):SetDescription( STR0012 ) //"Dados do Item da Tabela"
	oModel:GetModel( "NNKUNICO" ):SetDescription( STR0013 ) //"Dados dos Sub-Itens da Tabela"

Return( oModel )


/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina

@param: 	Nil
@return:	oView - View do modelo de dados
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		AGRA035D - Modelo de Contratos
*/
Static Function ViewDef()
	Local oStruNNJ	:= FWFormStruct( 2, "NNJ" )
	Local oStruNNK 	:= FWFormStruct( 2, "NNK" )
	Local oModel   	:= FWLoadModel( "AGRA035D" )
	Local oView    	:= FWFormView():New()
	
	oStruNNK:RemoveField( "NNK_CODTAB" )
	oStruNNK:RemoveField( "NNK_CODDES" )
    
	oView:SetModel( oModel )
	oView:AddField( "VIEW_NNJ", oStruNNJ, "NNJUNICO" )
	oView:AddGrid( "VIEW_NNK", oStruNNK, "NNKUNICO" )
    
	oView:CreateVerticallBox( "TELANOVA" , 100 )
	oView:CreateHorizontalBox( "SUPERIOR" , 50, "TELANOVA" )
	oView:CreateHorizontalBox( "INFERIOR" , 50, "TELANOVA" )

	oView:CreateFolder( "GRADES", "INFERIOR")
	oView:AddSheet( "GRADES", "PASTA01", STR0014) //"Classificação"
	oView:CreateHorizontalBox( "PASTA_NNK", 100, , , "GRADES", "PASTA01" )

	oView:SetOwnerView( "VIEW_NNJ", "SUPERIOR" )
	oView:SetOwnerView( "VIEW_NNK", "PASTA_NNK" )

	oView:EnableTitleView( "VIEW_NNJ" )
	oView:EnableTitleView( "VIEW_NNK" )

	oView:AddIncrementField('VIEW_NNK','NNK_SEQ')

	oView:SetCloseOnOk( {||.t.} )
Return( oView )


/** {Protheus.doc} AGRA035G
Função para gatilho

@param: 	Nil
@author: 	Ana Laura Olegini
@since: 	02/09/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function AGRA035GAT()
	Local oModel	:= FwModelActive()
	Local oGrdNNK	:= oModel:GetModel("NNKUNICO")
	Local aAreaNNI  := NNI->(GetArea())
	Local aAreaNNJ  := NNJ->(GetArea())
	Local cTabAlt	:= oGrdNNK:GetValue( "NNK_TABALT")
	
	//variavel logica no campo NNK_PROALT (X3_WHEN) 
	lNNKPROALT := .T.
	
	//procura tabela informada no campo NNK_TABALT
	If AGRIFDBSEEK("NNI",cTabAlt,1,.F.)
		//se campo cod. produto estiver preenchido
		If !Empty(NNI->NNI_CODPRO)
			//gatilha o cod. do produto para o campo de produto alternativo
			oGrdNNK:SetValue( "NNK_PROALT", NNI->NNI_CODPRO )
			//trava o campo NNK_PROALT para edição
			lNNKPROALT 	:= .F.	
		Else //se campo cod. produto estiver vazio
			//gatilha campo produto alternativo para branco, deixando alterar para um produto valido
			oGrdNNK:SetValue( "NNK_PROALT", "" )
			//habilita o campo NNK_PROALT para edição
			lNNKPROALT 	:= .T.
		EndIf		
	Else
		oGrdNNK:SetValue( "NNK_PROALT", "" )
		//habilita o campo NNK_PROALT para edição
		lNNKPROALT 	:= .T.
	EndIf 
	
	RestArea(aAreaNNI)
	RestArea(aAreaNNJ)
Return .T.

/** {Protheus.doc} AGRA035G
Função para validação do campo produto alternativo

@param: 	Nil
@author: 	Ana Laura Olegini
@since: 	27/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function AGRA035PRAT()
	Local oModel	:= FwModelActive()
	Local oGrdNNK	:= oModel:GetModel("NNKUNICO")
	Local aAreaNNI  := NNI->(GetArea())
	Local aAreaNNJ  := NNJ->(GetArea())
	Local cTabAlt	:= oGrdNNK:GetValue( "NNK_TABALT")
	Local lRet		:= .T.	
	
	//procura tabela informada no campo NNK_TABALT
	If AGRIFDBSEEK("NNI",cTabAlt,1,.F.)
		//para o campo de cod. do produto vazio
		If Empty(NNI->NNI_CODPRO)
			//verifica na tabela de produto pelo grupo se o grupo é existente
			//se grupo não existir apresenta mensagem para informar o grupo
			If !AGRIFDBSEEK("SB1",NNI->NNI_PRODGR,4,.F.)
				AGRHELPNC(STR0020,STR0021,STR0015) //"Produto não faz parte do grupo informado."##"Favor informar um produto do grupo."##"AJUDA"
				lRet := .F.
			EndIf
		
			//verifica na tabela de produto se o produto informado possui grupo
			If AGRIFDBSEEK("SB1",M->NNK_PROALT,1,.F.)
				IF Empty(SB1->B1_GRUPO)
					Help(, , STR0015, STR0022, , 1, 0 ) //"Ajuda"###"Produto não possui grupo!  Favor informar um produto com grupo válido."
					Return .F.
				ElseIf SB1->B1_GRUPO <> NNI->NNI_PRODGR
					Help(, , STR0015, , STR0023, 1, 0 ) //"Ajuda"###"Grupo do produto é diferente do grupo da tabela!  Favor informar um produto com grupo válido."
					Return .F.
				EndIf
			EndIf
		EndIf 
	EndIf 
	
	RestArea(aAreaNNI)
	RestArea(aAreaNNJ)
Return lRet

/** {Protheus.doc} ARMA035E
Rotina para Cadastro de Tabelas de Descontos Agricolas

@param: 	Nil
@author: 	Equipe Agroindustria
@author: 	Fabiane Schulze
@since: 	05/11/2013
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function AGRA035E( )
	Local nX			:= 0
	Local nY			:= 0
	Local nZ			:= 0
	Local nOpcao		:= 0
	Local cNomeL		:= ""
	Local cNomeC		:= ""
	Local cTexto		:= ""
	Local cPictNNK1	:= ""
	Local cPictNNK2	:= ""
	Local oDlg			:= Nil
	Local oSize		:= Nil
	Local aButtons		:= {}

	Private oDbMtz		:= Nil
	Private aHMtz		:= {}
	Private aCMtz		:= {}
	Private aLinha		:= {}
	Private aColuna	:= {}
	
	//Itens da Tabela de Descontos - Tabela Padrao				 									
	dbSelectArea( "NNJ" )
	dbSetOrder( 1 )
	dbGoTop()					   
	If dbSeek( FWxFilial( "NNJ" ) + _cCod) //NNJ_FILIAL + NNJ_CODTAB + NNJ_CODDES

		While .Not. NNJ->( Eof() ) .And. NNJ->( NNJ_FILIAL ) == FWxFilial("NNJ") .And. NNJ->( NNJ_CODTAB ) == _cCod

			/** Se o Desconto da Tabela se referir a uma matriz busca referencias de linhas/colunas */
			If NNJ->( NNJ_MATRIZ ) $ "1|2"

				dbSelectArea( "NNK" )
				dbSetOrder( 1 )
				If dbSeek( FWxFilial( "NNK" ) + NNJ->( NNJ_CODTAB ) + NNJ->( NNJ_CODDES ) )

					cPictNNK1 := PesqPict( "NNK", "NNK_PERINI" )
					cPictNNK2 := PesqPict( "NNK", "NNK_PERFIM" )

					While .Not. NNK->( Eof() ) .And. NNK->( NNK_FILIAL ) == FWxFilial("NNK") .And. NNK->( NNK_CODTAB ) == NNJ->( NNJ_CODTAB ) .And. NNK->( NNK_CODDES ) == NNJ->( NNJ_CODDES )
					
						cTexto := "[" + AllTrim( Transform( NNK->( NNK_PERINI ), cPictNNK1 ) ) + "|-|" + AllTrim( Transform( NNK->( NNK_PERFIM ), cPictNNK2 ) ) + "]"

						If NNJ->( NNJ_MATRIZ ) == "1"
							cNomeL := NNJ->( NNJ_DESDES )
							aAdd( aLinha, { NNK->NNK_SEQ, cTexto, NNK->NNK_CODTAB, NNK->NNK_CODDES } )
						EndIf

						If NNJ->( NNJ_MATRIZ ) == "2"
							cNomeC := NNJ->( NNJ_DESDES )
							aAdd( aColuna, { NNK->NNK_SEQ, cTexto, NNK->NNK_CODTAB, NNK->NNK_CODDES } )
						EndIf

						NNK->( dbSkip() )
					EndDo
				EndIf

			EndIf

			NNJ->( dbSkip() )
		EndDo

	EndIf

	If Len( aLinha ) <= 0 .Or. Len( aColuna ) <= 0
		Help(, , STR0015, , STR0016, 1, 0 ) //"Ajuda"###"Nenhuma referencia a Linha e ou Coluna encontrados!"
	Return( Nil )
	EndIf

	/** Carrega aHeader conforme colunas */
	aAdd( aHMtz, { AllTrim( cNomeL ), "LINHA", "@!", 20, 0, "AllWaysTrue()", , "C" } )
	For nX := 1 to Len( aColuna )
		aAdd( aHMtz, { aColuna[ nX, 2 ], "COL" + cValtoChar( nX ), "@E 999", 3, 0, "AllWaysTrue()", , "N" } )
	Next nX

	/** Carrega aCols conforme linhas e dados da tabela de indices */
	For nX := 1 to Len( aLinha )

		aAdd( aCMtz, Array( Len( aHMtz ) + 1 ) )
		aCMtz[ nX, 1 ] := aLinha[ nX, 2 ]

		For nZ := 2 to Len( aHMtz )
		
			dbSelectArea( "NJZ" )
			dbSetOrder( 1 )
			If dbSeek( FWxFilial( "NJZ" ) + aLinha[ nX, 3 ] + aLinha[ nX, 4 ] + aLinha[ nX, 1 ] + aColuna[ ( nZ - 1), 4 ] + aColuna[ ( nZ - 1 ), 1 ] )
				aCMtz[ nX, nZ ] := NJZ->( NJZ_VALOR )
			Else
				aCMtz[ nX, nZ ] := 0
			EndIf

		Next nZ

		aCMtz[ nX, Len( aHMtz ) + 1 ] := .f.

	Next nX

	/** Cria e exibe o dialogo com a matriz para edição */
	oSize := FwDefSize():New()
	oSize:AddObject( "P1", 100, 100, .t., .t., .t. )
	oSize:lProp := .t.
	oSize:aMargins := { 3, 3, 3, 3 }
	oSize:Process()

	oDlg := TDialog():New( oSize:aWindSize[ 1 ], oSize:aWindSize[ 2 ], oSize:aWindSize[ 3 ], oSize:aWindSize[ 4 ], STR0017 + AllTrim( cNomeC ), , , , , CLR_BLACK, CLR_WHITE, , , .t. ) //"Matriz do: "
	oDbMtz := MsNewGetDados():New( oSize:GetDimension( "P1", "LININI" ), oSize:GetDimension( "P1", "COLINI" ), oSize:GetDimension( "P1", "YSIZE" ), oSize:GetDimension( "P1", "XSIZE" ), GD_UPDATE, "AllwaysTrue", "AllwaysFalse", "LINHA", , 1, 999, , , , oDlg, aHMtz, aCMtz )
	oDlg:Activate( , , , .t., {|| .t. }, , { || EnchoiceBar( oDlg, {|| nOpcao := 1, oDlg:End() },{|| nOpcao := 0, oDlg:End() },, @aButtons ) } )

	/** Grava os dados informados na matriz pelo usuario se o mesmo confirmou a operacao */
	If nOpcao == 1

		dbSelectArea( "NJZ" )
		dbSetOrder( 1 )

		For nX := 1 to Len( oDbMtz:aCols )
 
			For nY := 2 to Len( aHMtz )

				If dbSeek( FWxFilial( "NJZ" ) + aLinha[ nX, 3 ] + aLinha[ nX, 4 ] + aLinha[ nX, 1 ] + aColuna[ ( nY - 1), 4 ] + aColuna[ ( nY - 1 ), 1 ] )

					If RecLock( "NJZ" )
						NJZ->( NJZ_VALOR ) := oDbMtz:aCols[ nX, nY ]
						NJZ->( msUnLock() )
					EndIf

				Else

					If RecLock( "NJZ", .t. )

						NJZ->NJZ_FILIAL := FWxFilial( "NJZ" )
						NJZ->NJZ_CODTAB := NNI->( NNI_CODIGO )
						NJZ->NJZ_CODDEL := aLinha[ nX, 4 ]
						NJZ->NJZ_ITEML  := aLinha[ nX, 1 ]
						NJZ->NJZ_CODDEC := aColuna[ ( nY - 1 ), 4 ]
						NJZ->NJZ_ITEMC  := aColuna[ ( nY - 1 ), 1 ]
						NJZ->NJZ_VALOR  := oDbMtz:aCols[ nX, nY ]
						NJZ->( msUnLock() )

					EndIf

				EndIf

			Next nY

		Next nX

	EndIf

Return( Nil )


/*{Protheus.doc} AGRA035DES
Função para tratar quando o tipo for Faixa ou Percentual.
- validação dos campos NNK_PERINI e NNK_PERFIM

@author 	ana.olegini
@since 		22/06/2016
@version 	1.0
@return 	lContinua	- Retorna True ou False
*/
Function AGRA035DES()
	Local lContinua := .T.
	Local oModel	:= FwModelActive()
	Local oNNJ		:= oModel:GetModel("NNJUNICO")	
	Local oNNK		:= oModel:GetModel("NNKUNICO")

	//-- Se o Tipo do Resultado for Percentual [P]
	If oNNJ:GetValue("NNJ_TIPRES") == "P"
		//-- Se o Percentual Inicial OU Final for maior que 99.99 - retorna Falso
		If oNNK:GetValue("NNK_PERINI") > 99.99 .OR. oNNK:GetValue("NNK_PERFIM") > 99.99
			lContinua := .F.
			oModel:GetModel():SetErrorMessage( oNNJ:GetId(), , oNNJ:GetId(), "", "", STR0024, STR0025, "", "")	//"O tipo de resultado é percentual."#"Por Favor, informe um valor até 99,99"	
		EndIf 				
	//-- Se o Tipo do Resultado for Faixa [F]
	ElseIf oNNJ:GetValue("NNJ_TIPRES") == "F"
		//-- Se a Faixa Inicial OU Final for maior que 99999.99 - retorna Falso
		If oNNK:GetValue("NNK_PERINI") > 99999.99 .OR. oNNK:GetValue("NNK_PERFIM") > 99999.99
			lContinua := .F.
			oModel:GetModel():SetErrorMessage( oNNJ:GetId(), , oNNJ:GetId(), "", "", STR0026, STR0027, "", "")	//"O tipo de resultado é faixa."#"Por Favor, informe um valor até 99999,99"
		EndIf 				
	EndIf
Return(lContinua)


/*{Protheus.doc} PreValLin(oNNK, nLinha)
Rotina de Pre-Validação do Modelo da Grid NNK 
- realiza a validação na inserção de linha e ao confirmar

@author 	Ana L. Olegini
@since 		28/06/2016
@param 		oNNK 		- Modelo da Grid
@return 	lContinua	- Retorna True ou False
*/
Static Function PreValLin(oNNK)
	Local lContinua := .T.
	Local oModel	:= FwModelActive()
	Local oNNJ		:= oModel:GetModel("NNJUNICO")	
	Local nLinha	:= 0
	Local nX		:= 0
	Local aSaveRows	:= FWSaveRows()
	
	//-- Se o Tipo do Resultado for Percentual [P]
	If oNNJ:GetValue("NNJ_TIPRES") == "P"
		//-- Se o Percentual Final for maior que o Inicial 
		If oNNK:GetValue("NNK_PERINI") > oNNK:GetValue("NNK_PERFIM") 
			lContinua := .F.
			oModel:GetModel():SetErrorMessage( oNNJ:GetId(), , oNNJ:GetId(), "", "", STR0028, STR0029, "", "")	//"Percentual Final maior que o Percentual Inicial."#"Por Favor, informe um valor válido."	
		EndIf
				
		//-- Se o Percentual Inicial OU Final for maior que 99.99 - retorna Falso
		If oNNK:GetValue("NNK_PERINI") > 99.99 .OR. oNNK:GetValue("NNK_PERFIM") > 99.99
			lContinua := .F.
			oModel:GetModel():SetErrorMessage( oNNJ:GetId(), , oNNJ:GetId(), "", "", STR0024, STR0025, "", "")	//"O tipo de resultado é percentual."#"Por Favor, informe um valor até 99,99"	
		EndIf 

		//-- Se o Percentual Inicial OU Final for maior que 99.99 - retorna Falso
		If oNNK:GetValue("NNK_PERDES") > 100.00
			lContinua := .F.
			oModel:GetModel():SetErrorMessage( oNNJ:GetId(), , oNNJ:GetId(), "", "", STR0024, STR0032, "", "")	//"O tipo de resultado é percentual."#"Por Favor, informe um valor até 100,00"	
		EndIf 

	//-- Se o Tipo do Resultado for Faixa [F]
	ElseIf oNNJ:GetValue("NNJ_TIPRES") == "F"
		//-- Se a Faixa Final for maior que o Inicial 
		If oNNK:GetValue("NNK_PERINI") > oNNK:GetValue("NNK_PERFIM") 
			lContinua := .F.
			oModel:GetModel():SetErrorMessage( oNNJ:GetId(), , oNNJ:GetId(), "", "", STR0030, STR0029, "", "")	//"Faixa Final maior que a Faixa Inicial."#"Por Favor, informe um valor válido."	
		EndIf
					
		//-- Se a Faixa Inicial OU Final for maior que 99999.99 - retorna Falso
		If oNNK:GetValue("NNK_PERINI") > 99999.99 .OR. oNNK:GetValue("NNK_PERFIM") > 99999.99
			lContinua := .F.
			oModel:GetModel():SetErrorMessage( oNNJ:GetId(), , oNNJ:GetId(), "", "", STR0026, STR0027, "", "")	//"O tipo de resultado é faixa."#"Por Favor, informe um valor até 99999,99"
		EndIf
		
	EndIf
	
	//-- Salva linha posicionada
	nLinha := oNNK:GetLine()
	//-- Verifica se o valor final não é maior que um valor inicial
	For nX := 1 to oNNK:Length()
		//-- Posiciona na linha de nX
		oNNK:GoLine( nX )
		//-- Se a linha não for deletada E linha maior que 1 OU linha menor que a qtde da grid [Ex: 1 < 2]
		If .Not. oNNK:IsDeleted() .AND. nLinha > 1 .OR. nLinha < oNNK:Length()
			
			If nX+1 > oNNK:Length()
				//-- Se a soma de nX+1 for maior que a quantidade de linhas sair da condição
				Exit
			EndIf
			
			//-- Se o final da linha posicionada for maior ou igual ao valor da proxima linha inicial 
			If oNNK:GetValue("NNK_PERFIM") >= oNNK:GetValue("NNK_PERINI", nX+1) 
				lContinua := .F.	
				oModel:GetModel():SetErrorMessage( oNNJ:GetId(), , oNNJ:GetId(), "", "", STR0031, STR0029, "", "")	//"Valor Inicial/Final divergente."#"Por Favor, informe um valor válido."					
				Exit
			EndIf		
		EndIf
	Next nX	
	oNNK:GoLine( nLinha )
	
	FWRestRows(aSaveRows)
Return (lContinua)

/** {Protheus.doc} AGRA35XX
Validação Código do Terceiro na reserva automática a partir do romaneio.
@param: 	Nil
@return:	lRet
@author: 	Equipe Agroindustria
@since: 	30/11/2017
@Uso: 		AGRA035 - Tabela de Classificação
*/

Function AGRA035XX()
	Local lRet 		:= .T.
	Local aOldarea 	:= GetArea()
	
	If ! Empty (M->NNK_TIPRES)
		dbSelectArea( "NJ2" )
		dbSetOrder( 1 )
		If MsSeek( xFilial( "NJ2" ) + M->NNK_TIPRES)
			If Empty(NJ2->NJ2_CODTER)
			 	Help(, , STR0015, , STR0022, 1, 0 ) //"#AJUDA# Para reservas automáticas o campo 'Cod.Ter.' localizado no Tipo de Reserva deve ser preenchido."
			 	lRet := .F.
			EndIf
		EndIf
	EndIf
	RestArea(aOldarea)
Return lRet
	