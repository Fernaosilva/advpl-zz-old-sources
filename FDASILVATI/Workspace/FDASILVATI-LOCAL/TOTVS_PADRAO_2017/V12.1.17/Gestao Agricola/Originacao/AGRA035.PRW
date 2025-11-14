#INCLUDE "AGRA035.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "FWMVCDEF.CH"

//Se o parametro não existir considerar como "1"
Static _VDAPLICAR := SuperGetMV("MV_AGRDES",.F.,'1')


/** {Protheus.doc} ARMA035
Rotina para Cadastro de Tabelas de Descontos Agricolas
@param: 	Nil
@author: 	Fabiane Schulze
@since: 	05/11/2013
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function AGRA035()
	Local oMBrowse	:= Nil
	Private lCopy := .f.
	
	//Variavel Utilizada no dicionário de dados no campo NNK_PROALT 
	//Função WHEN - If(type('lNNKPROALT')!='U',lNNKPROALT,.T.)
	Private lNNKPROALT := .t.	
	
	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias( "NNI" )
	oMBrowse:SetMenuDef( "AGRA035" )
	oMBrowse:SetDescription( STR0001 ) //"Tabelas de Descontos"
	oMBrowse:AddLegend( "dDataBase >  NNI->NNI_DATFIM", "RED"	, STR0009 ) //"Fora da Validade"
	oMBrowse:AddLegend( "dDataBase <  NNI->NNI_DATINI", "BLUE"	, STR0010 ) //"Antes da Validade"
	oMBrowse:AddLegend( "dDataBase >= NNI->NNI_DATINI .And. dDataBase <= NNI->NNI_DATFIM", "GREEN"	, STR0011 ) //"Dentro da Validade"
	oMBrowse:DisableDetails()
	oMBrowse:Activate()
Return( Nil )

/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param: 	Nil .
@return:	aRotina - Array com os itens do menu
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		AGRA035 - Espécies
*/
Static Function MenuDef()
	Local aRetM		:= {}
	Local aRotina 	:= {}
	Local nx		:= 0

	aAdd( aRotina, { STR0002   , "PesqBrw"        			, 0, 1, 0, .T. } ) //"Pesquisar"
	aAdd( aRotina, { STR0003   , "ViewDef.AGRA035"			, 0, 2, 0, Nil } ) //"Visualizar"
	aAdd( aRotina, { STR0004   , "ViewDef.AGRA035"			, 0, 3, 0, Nil } ) //"Incluir"
	aAdd( aRotina, { STR0005   , "ViewDef.AGRA035"			, 0, 4, 0, Nil } ) //"Alterar"
	aAdd( aRotina, { STR0006   , "ViewDef.AGRA035"			, 0, 5, 0, Nil } ) //"Excluir"
	aAdd( aRotina, { STR0007   , "AGRA035D(NNI->NNI_CODIGO)", 0, 3, 0, Nil } ) //"Descontos"
	aAdd( aRotina, { STR0008   , "AGRA035P(NNI->NNI_CODIGO)", 0, 3, 0, Nil } ) //"Permissoes"
	aAdd( aRotina, { STR0012   , "ViewDef.AGRA035"			, 0, 8, 0, Nil } ) //"Imprimir"
	aAdd( aRotina, { STR0019   , "AGRA35COPY"				, 0, 9, 0, NIL } ) //Copiar

	//PONTO DE ENTRADA PARA AÇÕES RELACIONADAS
    If ExistBlock('AGR35MNU')
        aRetM := ExecBlock('AGR35MNU',.F.,.F.)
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
@Uso: 		AGRA035 - Espécies
*/
Static Function ModelDef()
	Local oStruNNI := FWFormStruct( 1, "NNI" )
	Local oStruDXX := FWFormStruct( 1, "DXX" )
	Local oModel := MPFormModel():New( "AGRA035", , {| oModel | PosModelo( oModel ) })
	
	If _VDAPLICAR == "1"		//retira a obrigatoriedade e trava campo NNI_PRODGR
		oStruNNI:SetProperty("NNI_PRODGR",MODEL_FIELD_OBRIGAT, .F.)					//tira obrigatoriedade do campo
		oStruNNI:SetProperty("NNI_PRODGR",MODEL_FIELD_WHEN, {|| AGRRETFALSO()})		//trava como .F.
	ElseIf _VDAPLICAR == "2" 	//retira a obrigatoriedade e trava campo NNI_CODPRO
		oStruNNI:SetProperty("NNI_CODPRO",MODEL_FIELD_OBRIGAT, .F.)					//tira obrigatoriedade do campo
		oStruNNI:SetProperty("NNI_PRODGR",MODEL_FIELD_OBRIGAT, .F.)					//tira obrigatoriedade do campo
	EndIf
	
	oStruDXX:RemoveField( "DXX_CODTAB" )

	oModel:SetDescription( STR0013 ) //"Tabela de Descontos"

	oModel:AddFields( "NNIUNICO", Nil, oStruNNI )
	oModel:GetModel( "NNIUNICO" ):SetDescription( STR0014 ) //"Dados da Tabela"
	oModel:SetPrimaryKey( {"NNI_FILIAL", "NNI_CODIGO"} )
	oModel:GetModel( "NNIUNICO" ):SetFldNoCopy( {'NNI_CODPRO','NNI_DESPRO'} ) // Na função Copiar nao copia os campos de retornados em array

	oModel:AddGrid( "DXXUNICO", "NNIUNICO", oStruDXX )
	oModel:GetModel( "DXXUNICO" ):SetDescription(STR0015) //"Tabela x Usuarios"
	oModel:GetModel( "DXXUNICO" ):SetUniqueLine( { "DXX_CODUSU" } )
	oModel:GetModel( "DXXUNICO" ):SetOptional( .t. )

	oModel:SetRelation( "DXXUNICO", { { "DXX_FILIAL", "xFilial( 'DXX' )" }, { "DXX_CODTAB", "NNI_CODIGO" } }, DXX->( IndexKey( 2 ) ) )

Return( oModel )


/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina

@param: 	Nil
@return:	oView - View do modelo de dados
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		AGRA035 - Modelo de Contratos
*/
Static Function ViewDef()
	Local oStruNNI := FWFormStruct( 2, "NNI" )
	Local oStruDXX := FWFormStruct( 2, "DXX" )
	Local oModel   := FWLoadModel( "AGRA035" )
	Local oView    := FWFormView():New()

	oStruDXX:RemoveField( "DXX_CODTAB" )

	oView:SetModel( oModel )

	oView:AddField( "VIEW_NNI", oStruNNI, "NNIUNICO" )
	oView:AddGrid( "VIEW_DXX", oStruDXX, "DXXUNICO" )

	oView:AddIncrementField( "VIEW_DXX", "DXX_ITEM" )

	oView:CreateVerticallBox( "TELANOVA" , 100 )
	oView:CreateHorizontalBox( "SUPERIOR" , 50, "TELANOVA" )
	oView:CreateHorizontalBox( "INFERIOR" , 50, "TELANOVA" )

	oView:SetOwnerView( "VIEW_NNI", "SUPERIOR" )
	oView:SetOwnerView( "VIEW_DXX", "INFERIOR" )

	oView:EnableTitleView( "VIEW_NNI" )
	oView:EnableTitleView( "VIEW_DXX" )

	oView:SetCloseOnOk( {||.t.} )

Return( oView )

/** {Protheus.doc} PosModelo
Função que valida o modelo de dados após a confirmação

@param: 	oModel - Modelo de dados
@return:	lRetorno - verdadeiro ou falso
@author: 	Bruna Rocio
@since: 	14/09/2014
@Uso: 		AGRA035 - Tabela de Classificação
*/
Static Function PosModelo( oModel )
	Local lRetorno		:= .t.
	Local aAreaAtu		:= GetArea()
	Local cTabPDR		:= oModel:GetValue( "NNIUNICO", "NNI_TABPDR" )
	Local cProduto		:= oModel:GetValue( "NNIUNICO", "NNI_CODPRO" )
	Local cGpProd		:= oModel:GetValue( "NNIUNICO", "NNI_PRODGR" )
	Local cPadrao		:= '1'
	Local cTabela		:= oModel:GetValue( "NNIUNICO", "NNI_CODIGO")
	Local dDatIni		:= oModel:GetValue( "NNIUNICO", "NNI_DATINI" )
	Local nOperation	:= oModel:GetOperation()
	
	If _VDAPLICAR == "1"		//retira a obrigatoriedade e trava campo NNI_CODPRO
		If !Empty(cGpProd) 
			Help( , , STR0016, , STR0020, 1, 0 ) //"A tabela de descontos não pode considerar Cod.Produto e Grp.Produto. Favor informar somente Cod.Produto ou Grp.Produto para a tabela."
			lRetorno := .f.
		Endif
	ElseIf _VDAPLICAR == "2"	//retira a obrigatoriedade e trava campo NNI_PRODGR/NNI_CODPRO
		If !Empty(cGpProd) .AND. !Empty(cProduto) 
			Help( , , STR0016, , STR0020, 1, 0 ) //"A tabela de descontos não pode considerar Cod.Produto e Grp.Produto. Favor informar somente Cod.Produto ou Grp.Produto para a tabela."##ajuda
			lRetorno := .F.
		Endif
		If Empty(cGpProd) .AND. Empty(cProduto) 
			Help( , , STR0016, , STR0021, 1, 0 ) //"Informar Cod.Produto ou Grp.Produto para a tabela."##Ajuda
			lRetorno := .F.
		Endif
	EndIf	
		
	If cTabPDR != NNI->( NNI_TABPDR)
		
		If !Empty(cProduto) 
			dbSelectArea( "NNI" )
			NNI->( DbSetOrder( 3 ) )
			NNI->( DbSeek( xFilial( "NNI" ) + cProduto) ) 
			While !NNI->(EOF()) .And. NNI->(NNI_FILIAL) == xFilial( "NNI" ) .And. NNI->(NNI_CODPRO) == cProduto
	
				If ( NNI->( NNI_CODIGO ) <> cTabela ) .And. .Not. Empty(NNI->( NNI_CODIGO )) .And. NNI->( NNI_TABPDR ) == cPadrao
					Help( , , STR0016, , (STR0017 + NNI->( NNI_CODIGO )), 1, 0 )
					lRetorno := .f.
					Exit
				Endif
	
				NNI->( dBSkip() )
			EndDo
		ElseIf !Empty(cGpProd) 
			dbSelectArea( "NNI" )
			NNI->( DbSetOrder( 4 ) )
			NNI->( DbSeek( xFilial( "NNI" ) + cGpProd) ) 
			While !NNI->(EOF()) .And. NNI->(NNI_FILIAL) == xFilial( "NNI" ) .And. NNI->(NNI_PRODGR) == cGpProd
	
				If ( NNI->( NNI_CODIGO ) <> cTabela ) .And. .Not. Empty(NNI->( NNI_CODIGO )) .And. NNI->( NNI_TABPDR ) == cPadrao
					Help( , , STR0016, , (STR0017 + NNI->( NNI_CODIGO )), 1, 0 )
					lRetorno := .f.
					Exit
				Endif
	
				NNI->( dBSkip() )
			EndDo		
		EndIf
	Endif
	
	IF lRetorno .and. lCopy
		fCopyDesc() // Copia as tabelas ref ao desconto
	EndIF

	If nOperation == MODEL_OPERATION_DELETE
		dbSelectArea("NNJ")
		NNJ->( dbSetOrder( 1 ) )  //NNJ_FILIAL+NNJ_CODTAB+NNJ_CODDES
		IF NNJ->(DbSeek(xFilial("NNJ") + NNI->NNI_CODIGO  ))
			Help( , , "STR0016", , STR0018, 1, 0 ) //#aJUDA#'Tabela não pode ser excluida pois existe tabela de descontos, vinculados a esta tabela'
			lRetorno := .f.
		EndIF
	EndIF
	
	RestArea( aAreaAtu )

Return( lRetorno )


/** {Protheus.doc} fCopyDesc
Função que Copia os descontos

@param: 	oModel - Modelo de dados
@return:	lRetorno - verdadeiro ou falso
@author: 	Bruna Rocio
@since: 	14/09/2014
@Uso: 		AGRA035 - Tabela de Descontos
*/
Static Function fCopyDesc()
	Local oStruct
	Local aCposModel
	Local lRetorno		:= .t.
	Local aAreaAtu		:= GetArea()
	Local aAreaNJJ 		:= NNJ->(GetArea())
	Local oModel 		:= FWModelActive()
	Local cNNI_CODIGO	:= oModel:GetValue( "NNIUNICO", "NNI_CODIGO" )
	Local cFilTabNNJ  	:= NNI->NNI_FILIAL 		// Filial da Tabela a Ser Copiada
	Local cFilTabNNK  	:= NNI->NNI_FILIAL 		// Filial da Tabela a Ser Copiada
	Local cTabCopiar  	:= NNI->NNI_CODIGO		// Tabela a Copiar
	Local lCopiar     	:= .t.
	Local cNNJ_SEQ    	:= ''
	Local cNNJ_CODDES 	:= ''
	Local cNNK_SEQ    	:= ''
	Local nI			:= 0
		
	cNNJ_SEQ 		:= Strzero(0, 	TamSx3('NNJ_SEQ')[1]    )
	cNNJ_CODDES 	:= Strzero(0, 	TamSx3('NNJ_CODDES')[1] )
		
	dbSelectArea("NNJ")
	NNJ->( dbSetOrder( 1 ) )  //NNJ_FILIAL+NNJ_CODTAB+NNJ_CODDES
	//NNJ->(DbSeek(xFilial("NNJ") + cTabCopiar  ))
	NNJ->(DbSeek(cFilTabNNJ + cTabCopiar  ))
	
	While NNJ->NNJ_FILIAL == cFiltabNNJ .and. NNJ->NNJ_CODTAB == cTabCopiar

		aAreaNJJ 	:=NNJ->(GetArea())

		oMdlAGRA35d := FWLoadModel( "AGRA035D" )
		oMdlAGRA35d :SetOperation( MODEL_OPERATION_INSERT )

		cNNJ_SEQ 		:= Soma1( cNNJ_SEQ )
		//cNNJ_CODDES 	:= Soma1( cNNJ_CODDES )

		oMdlAGRA35d:Activate()
		oNNj:= oMdlAGRA35d:GetModel( "NNJUNICO" )
		
		aCposModel 	:= oNNj:GetStruct():GetFields()
		//aCposModel	:= oStruct:GetFields()
		
		for nI:=1 to len( aCposModel) Step 1
		
			IF Alltrim( acposmodel[ nI ,3 ] ) == 'NNJ_CODTAB'
				lRet:= oNNj:LoadValue( "NNJ_CODTAB", 	cNNI_CODIGO )
			ElseIf Alltrim( acposmodel[ nI ,3 ] ) == 'NNJ_SEQ'
				lRet:= oNNj:LoadValue( "NNJ_SEQ",		cNNJ_SEQ )
			Else
				lRet:= oNNj:LoadValue( acposmodel[ nI ,3 ] , 	NNJ->&( acposmodel[ nI ,3 ] ) )
			EndIF
	
		nExt nI
			
		oNNK		:= oMdlAGRA35d:GetModel( "NNKUNICO" )
		aCposModel	:= oNNK:GetStruct():GetFields()
		
		dbSelectArea("NNK")
		NNK->( dbSetOrder( 1 ) )  //NNK_FILIAL+NNK_CODTAB+NNK_CODDES+NNK_SEQ
		//NNK->(DbSeek(xFilial("NNK") + NNJ->NNJ_CODTAB +  cNNJ_CODDES ))
		NNK->(DbSeek(cFilTabNNK + NNJ->NNJ_CODTAB +  NNJ->NNJ_CODDES ))

		nLin		:=1
		cNNK_SEQ 	:= Strzero(0,		TamSx3('NNK_SEQ')[1]    )

		While NNK->NNK_FILIAL == cFilTabNNK .and. NNK->NNK_CODTAB == cTabCopiar .and. NNK->NNK_CODDES == NNJ->NNJ_CODDES

			// ATENCAO: O itens são criados em uma estrura de grid (FORMGRID), portanto já é criada uma primeira linha
			//branco automaticamente, desta forma começamos a inserir novas linhas a partir da 2ª vez
			If nLin > 1
				// Incluimos uma nova linha de item
				If  ( nItErro := oNNk:AddLine() ) <> nLin
					// Se por algum motivo o metodo AddLine() não consegue incluir a linha,
					// ele retorna a quantidade de linhas já
					// existem no grid. Se conseguir retorna a quantidade mais 1
					//lRet    := .F.
					//Exit
				EndIf
			EndIF
			cNNk_SEQ 		:= Soma1( cNNK_SEQ )
			for nI:=1 to len( aCposModel) Step 1
				IF Alltrim( acposmodel[ nI ,3 ] ) == 'NNK_SEQ'
					oNNK:LoadValue( 'NNK_SEQ',     cNNk_SEQ)
				Else
					lRet:= oNNK:LoadValue( acposmodel[ nI ,3 ] , 	NNK->&( acposmodel[ nI ,3 ] ) )
				EndIF
			nExt nI

			nLin+=1
			NNK->( dBSkip() )
		Enddo

		If (	lRet:=oMdlAGRA35d:VldData() )
			oMdlAGRA35d:CommitData()
		Else
			cMsg := oMdlAGRA35d:GetErrorMessage()[3] + oMdlAGRA35d:GetErrorMessage()[6]
			Help( ,, STR0016,,cMsg, 1, 0 ) //"Ajuda"
			lRetorno := .f.
			Exit
		EndIf
			
		oMdlAGRA35d:DeActivate()
		
		RestArea( aAreaNJJ )
		NNJ->( dBSkip() )
	     
	EndDo
	
	RestArea( aAreaAtu )
	
	lCopy := .f.

Return( lRetorno )

/** {Protheus.doc} AGRA35COPY
Função de cópia do modelo 

@param: 	Nil
@return:	Nil
@author: 	Equipe Agroindustria
@since: 	30/06/2016
@Uso: 		AGRA035 - Tabela de Classificação
*/
Function AGRA35COPY
	lCopy := .t.

	FWExecView('STR0009',"AGRA035",9,,{|| .T.}) //"Cópia"
Return