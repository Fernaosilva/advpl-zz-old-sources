#INCLUDE "OGA335.ch"
#INCLUDE "protheus.ch"
#INCLUDE "fwmvcdef.ch"

/** {Protheus.doc} OGA335
Aditações / Supressões de Contratos.

@param:     Nil
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       SIGAARM - Originação de Grãos
*/
Static __cCodCtr    := Criavar('NJR_CODCTR',.f.) 

Function OGA335( pcCodCtr )     
	Local oMBrowse := Nil
	Local cFiltroDef := iIf( !Empty( pcCodCtr ), "NNW_CODCTR='"+pcCodCtr+"'", "" )
	__cCodCtr := pcCodCtr

	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias( "NNW" )
	oMBrowse:SetDescription( STR0001 ) //"Alteração de Contrato"
	oMBrowse:SetFilterDefault( cFiltroDef )
	oMBrowse:SetMenuDef( "OGA335" )

	oMBrowse:AddLegend( "NNW_TIPO=='1'.And.NNW_STATUS='1'"  , "BLUE"    , STR0002   ) //"Aditação Prevista"
	oMBrowse:AddLegend( "NNW_TIPO=='1'.And.NNW_STATUS='2'"  , "GREEN"   , STR0003   ) //"Aditação Confirmada"
	oMBrowse:AddLegend( "NNW_TIPO=='2'.And.NNW_STATUS='1'"  , "YELLOW"  , STR0004   ) //"Supressão Prevista"
	oMBrowse:AddLegend( "NNW_TIPO=='2'.And.NNW_STATUS='2'"  , "RED" 	, STR0005  	) //"Supressão Confirmada"

	oMBrowse:Activate()

Return( Nil )


/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param:     Nil
@return:    aRotina - Array com os itens do menu
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       OGA010 - Entidades
*/
Static Function MenuDef()    
	Local aRotina := {}

	aAdd( aRotina, { STR0006 , "PesqBrw"        , 0, 1, 0, .T. } ) //"Pesquisar"
	aAdd( aRotina, { STR0007 , "ViewDef.OGA335" , 0, 2, 0, Nil } ) //"Visualizar"
	aAdd( aRotina, { STR0008 , "ViewDef.OGA335" , 0, 3, 0, Nil } ) //"Incluir"
	aAdd( aRotina, { STR0009 , "ViewDef.OGA335" , 0, 4, 0, Nil } ) //"Alterar"
	aAdd( aRotina, { STR0010 , "OG335CBRW"      , 0, 4, 0, Nil } ) //"Confirmar"
	aAdd( aRotina, { STR0011 , "ViewDef.OGA335" , 0, 5, 0, Nil } ) //"Excluir"
	aAdd( aRotina, { STR0012 , "ViewDef.OGA335" , 0, 8, 0, Nil } ) //"Imprimir"
	aAdd( aRotina, { STR0013 , "ViewDef.OGA335" , 0, 9, 0, Nil } ) //"Copiar"

	aAdd( aRotina, { STR0039 , "OGR343(NNW->NNW_CODCTR, NNW->NNW_SEQ)" , 0, 4, 0, Nil } ) //"Imprimir Word"

Return( aRotina )


/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param:     Nil
@return:    oModel - Modelo de dados
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       OGA335 - Alteracao de Contrato
*/
Static Function ModelDef()
	Local oStruNNW := FWFormStruct( 1, "NNW" )
	Local oStruNNY := FWFormStruct( 1, "NNY" )
	Local oModel   := MPFormModel():New( "OGA335" , ,{| oModel | TudoOk( oModel ) } , {| oModel | GrvModelo( oModel ) }  )
	Local lBROWSER := IsInCallStack( "OG335CBRW" )

	If lBROWSER
		oStruNNY:RemoveField("NNY_CODCTR")
		oStruNNY:RemoveField("NNY_ENTORI")
		oStruNNY:RemoveField("NNY_LOJORI")
		oStruNNY:RemoveField("NNY_ENTDES")
		oStruNNY:RemoveField("NNY_LOJDES")
		oStruNNY:RemoveField("NNY_TIPENT")
		oStruNNY:RemoveField("NNY_ENTREG")
	EndIf

	If ! Empty( __cCodCtr )
		oStruNNW:SetProperty( "NNW_CODCTR" , MODEL_FIELD_INIT , { | | __cCodCtr } ) 
		oStruNNW:SetProperty( "NNW_SEQ"    , MODEL_FIELD_INIT , { | | FIniNNWSeq() } )       
	EndIf

	oStruNNW:SetProperty( "NNW_TIPO"  , MODEL_FIELD_VALID, FwBuildFeature( STRUCT_FEATURE_VALID, "VldTpMtv('NNW_TIPO')") ) 
	oStruNNW:SetProperty( "NNW_QTDALT" , MODEL_FIELD_VALID, {| oFields | ValQTDALT( oFields:GetValue( "NNW_CODCTR" ), oFields:GetValue( "NNW_TIPO" ), oFields:GetValue( "NNW_QTDALT" ) ) } )
	oStruNNW:SetProperty( "NNW_CODCTR" , MODEL_FIELD_VALID, FwBuildFeature( STRUCT_FEATURE_VALID, "OGA335VLDB()") )
	oStruNNW:SetProperty( "NNW_CODMTV" , MODEL_FIELD_VALID, FwBuildFeature( STRUCT_FEATURE_VALID, "VldTpMtv('NNW_CODMTV')") )

	If lBROWSER
		//-- Tabela Temporaria --// 
		oStruNNY:AddField( "Qtd. Alterar", "Quantidade Alterada", 'TMP_QTDALT', TamSx3('NNY_QTDINT')[3] , TamSX3("NNY_QTDINT")[1] , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/, .F./*lKey*/, /*lNoUpd*/,   /*lVirtual*/) 
		oStruNNY:AddField( "Qtd. Total"  , "Qunatidade Total"   , 'TMP_QTDTOT', TamSx3('NNY_QTDINT')[3] , TamSX3("NNY_QTDINT")[1] , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/, .F./*lKey*/, /*lNoUpd*/,/*lVirtual*/)  
		//--Trava campos para não editar --//
		oStruNNY:SetProperty("NNY_QTDINT",MODEL_FIELD_WHEN, {|| .F.})        //trava como .F. 
		oStruNNY:SetProperty("NNY_DATINI",MODEL_FIELD_WHEN, {|| .F.})        //trava como .F.
		oStruNNY:SetProperty("NNY_DATFIM",MODEL_FIELD_WHEN, {|| .F.})        //trava como .F. 
		oStruNNY:SetProperty("TMP_QTDTOT",MODEL_FIELD_WHEN, {|| .F.})        //trava como .F.
		oStruNNW:SetProperty("NNW_QTDALT",MODEL_FIELD_WHEN, {|| .F.})        //trava como .F.
		oStruNNW:SetProperty("NNW_CODMTV",MODEL_FIELD_WHEN, {|| .F.})        //trava como .F.
		oStruNNW:SetProperty("NNW_OBSERV",MODEL_FIELD_WHEN, {|| .F.})        //trava como .F.
		//--Inicializador  da NNY *//
		oStruNNY:SetProperty( 'TMP_QTDTOT'      ,    MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD, "NNY->NNY_QTDINT"))

		//--Gatilho da Tabela Temporaria --// 
		oStruNNY:AddTrigger( 'TMP_QTDALT',"TMP_QTDALT"    , {|| .t. } , {|| fOG335GCTR() })   //Atualiza Qtd cadência Tabela temporaria.

		//--Valida Qtd cadência em questão --// 
		oStruNNY:SetProperty( "TMP_QTDALT" , MODEL_FIELD_VALID, FwBuildFeature( STRUCT_FEATURE_VALID, "ValNNYTOT()") )
	EndiF

	oModel:AddFields( "NNWUNICO", Nil, oStruNNW )
	oModel:SetDescription( STR0001 ) //"Alteração de Contrato"
	oModel:GetModel( "NNWUNICO" ):SetDescription( STR0014 ) //"Dados da Alteração do Contrato"

	IF lBROWSER 
		oModel:AddGrid( "NNYUNICO", "NNWUNICO", oStruNNY )
		oModel:GetModel( "NNYUNICO" ):SetDescription( STR0030 ) //"Dados do Intervalo de Cadência"
		oModel:GetModel( "NNYUNICO" ):SetUniqueLine( { "NNY_ITEM" } )
		oModel:GetModel( "NNYUNICO" ):SetOptional(.f.)
		oModel:GetModel( "NNYUNICO" ):SetNoDelete()
		oModel:GetModel( "NNYUNICO" ):SetNoInsert()
		oModel:SetRelation( "NNYUNICO", { { "NNY_FILIAL", "xFilial( 'NNY' )" }, { "NNY_CODCTR", "NNW_CODCTR" } }, NNY->( IndexKey( 1 ) ) )
	EndIf
	oModel:SetVldActivate( { | oModel | fvldModelo( oModel, oModel:GetOperation() ) } )
	oModel:SetActivate( { | oModel | IniModelo( oModel, oModel:GetOperation() ) } )
Return( oModel )

/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina

@param:     Nil
@return:    oView - View do modelo de dados
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       OGA335 - Alteracao de Contrato
*/
Static Function ViewDef()    
	Local oStruNNW    := FWFormStruct( 2, "NNW" )
	Local oStruNNY    := FWFormStruct( 2, "NNY" )
	Local oModel      := FWLoadModel( "OGA335" )
	Local oView       := FWFormView():New()
	Local lBROWSER    := IsInCallStack( "OG335CBRW" )

	If lBROWSER
		oStruNNY:RemoveField("NNY_CODCTR")
		oStruNNY:RemoveField("NNY_ENTORI")
		oStruNNY:RemoveField("NNY_LOJORI")
		oStruNNY:RemoveField("NNY_ENTDES")
		oStruNNY:RemoveField("NNY_LOJDES")
		oStruNNY:RemoveField("NNY_TIPENT")
		oStruNNY:RemoveField("NNY_ENTREG")
	EndIf
	If ! Empty( __cCodCtr )
		oStruNNW:SetProperty( "NNW_CODCTR" , MVC_VIEW_CANCHANGE , .F. ) 
	EndIf

	oStruNNW:RemoveField("NNW_QUSUAR")

	oStruNNW:SetProperty( "NNW_SEQ" , MVC_VIEW_CANCHANGE , .F. ) 

	oView:SetModel( oModel )

	oView:AddField( "VIEW_NNW", oStruNNW, "NNWUNICO" )
	If lBROWSER
		oView:AddGrid( "VIEW_NNY", oStruNNY, "NNYUNICO" )

		oStruNNY:AddField("TMP_QTDALT", "07", "Qtd. Alterar", "Quantidade Alterada" , {},TamSx3('NNY_QTDINT')[3],PesqPict("NNY","NNY_QTDINT") ,Nil,Nil,.T.,"1",Nil,Nil,Nil,Nil,.T.)     
		oStruNNY:AddField("TMP_QTDTOT", "08", "Qtd. Total  ", "Qunatidade Total"    , {},TamSx3('NNY_QTDINT')[3], PesqPict("NNY","NNY_QTDINT") ,Nil,Nil,.T.,"1",Nil,Nil,Nil,Nil,.T.)    

		oView:AddIncrementField( "VIEW_NNY", "NNY_ITEM" )

		oView:CreateVerticallBox( "TELANOVA" , 100 )
		oView:CreateHorizontalBox( "SUPERIOR" , 50, "TELANOVA" )
		oView:CreateHorizontalBox( "INFERIOR" , 50, "TELANOVA" )

		oView:SetOwnerView( "VIEW_NNW", "SUPERIOR" )
		oView:SetOwnerView( "VIEW_NNY", "INFERIOR" )

		oView:EnableTitleView( "VIEW_NNW" )
		oView:EnableTitleView( "VIEW_NNY" )

	EndIf
	oView:SetCloseOnOk( {||.t.} )
Return( oView )

/** {Protheus.doc} OGA335VLDB
Validar o código do contrato e retornar a próxima sequencia do item

@param:     Nil
@return:    .T. / .F.
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       OGA335
*/
Function OGA335VLDB( )
	Local aAreaAtu  := GetArea()
	Local oModel        := FWModelActive()
	Local oModeLNNW     := oModel:GetModel("NNWUNICO")
	Local cCodCtr       := oModeLNNW:GetValue( "NNW_CODCTR" )
	Local lContinua		:= .t.

	IF .Not. ExistCpo( 'NJR', cCodCtr )
		lContinua := .f.
	ElseIF ! Oga335VldC( cCodCtr )   //Contrato com Modelo Automatico n. pode ser alterado
		lContinua := .f.
	ElseIF ! OGA335VLDA()  			// Contrato Faz Parte de Acordo de Trocas e n. pode ser alterado...
		lContinua := .f.
	EndIF
	
	IF lContinua
		FIniNNWSeq()  				//Inicializa o Sequencial NNW_SEQ
	EndIF

	RestArea( aAreaAtu )
Return( lContinua )


/** {Protheus.doc} ValQTDALT

@param:     oModel - Modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Vinicius Pagung
@since:     08/01/2016
@Uso:       OGA335 - Alteracao de Contrato
*/
Static Function ValQTDALT( cCodigo, cTipo, nQtdAlt )
	Local aAreaAtu  := GetArea()
	Local lRetorno  := .t.
	Local nQtdCtr   := 0
	Local nQtalocada := 0
	Local nQtdFree  :=0

	If cTipo =='2'//Essa verificação abaixo, só é necessário se for supressão.
		NJR->( dbSetOrder( 1 ) )
		If NJR->( dbSeek( xFilial( "NJR" ) + cCodigo ) )
			IF NJR->NJR_TIPO == '1'//CTR COMPRA
				AGRIFDBSEEK("NKB",cCodigo,1,.f.)
			ElseIf NJR->NJR_TIPO == '2'//CTR VENDA
				AGRIFDBSEEK("NKB",cCodigo,3,.f.)
			EndIf
			IF NKB->( DbSeek( FwXFilial('NKB') + NJR->(NJR_CODCTR)))//Busca na tabela as quantidades vinculadas do contrato.
				While NKB->(! Eof() )                                                                                                        
					nQtalocada += NKB->NKB_QTDADE
					NKB->( DbSkip() )
				EndDo
			EndIf 

			nQtdFree := NJR->( NJR_QTDCTR )- nQtalocada //VERIFICA QUANTIDADE LIVRE NO CONTRATO.

			If nQtdFree < nQtdAlt
				lRetorno := .f.
				Help( , , STR0015, , STR0038, 1, 0 ) //"AJUDA"###"Quantidade Indisponivel, Verifique os Vinculos do Contrato."
			Else  // 
				nQtdCtr := nQtdFree - nQtdAlt
			EndIf

			If NJR->( NJR_TIPO ) $ "1|3"
				If nQtdCtr < ( NJR->( NJR_QTEFIS ) - NJR->( NJR_QTSFIS ) ) .Or. nQtdCtr < ( NJR->( NJR_QTEFCO ) - NJR->( NJR_QTSFCO ) )
					lRetorno := .f.
					Help( , , STR0015, , STR0016, 1, 0 ) //"AJUDA"###"Quantidade não permitida para a movimentação existente no contrato."
				EndIf
			ElseIf NJR->( NJR_TIPO ) $ "2|4"
				If nQtdCtr < ( NJR->( NJR_QTSFIS ) - NJR->( NJR_QTEFIS ) ) .Or. nQtdCtr < ( NJR->( NJR_QTSFCO ) - NJR->( NJR_QTEFCO ) )
					lRetorno := .f.
					Help( , , STR0015, , STR0016, 1, 0 ) //"AJUDA"###"Quantidade não permitida para a movimentação existente no contrato."
				EndIf
			EndIf
		EndIf
	EndIf
	RestArea( aAreaAtu )
Return( lRetorno )

/** {Protheus.doc} Oga335VldA
Rotina de Validação, ref. ao processo de Troca,
Verifica se o Ctrato não Faz Parte de um processo de Troca,
(Não poderei alterar um Ctrato que faz parte de um Ctrato de Troca )

@param:     NIL
@author:    E.coelho
@since:     27/01/2015
@Uso:       SIGAAGR
*/
Function  Oga335VldA( )
	Local aAreaAtu          := GetArea()
	Local oModel            := FWModelActive()
	Local oModeLNNW         := oModel:GetModel("NNWUNICO")
	Local cNnwCodCtr        := oModelNNW:GetValue("NNW_CODCTR")
	Local lContinua         := .t.

	If AliasInDic("NKT") //-- Tabela ref. ao Processo de Troca --//
		dbSelectArea( "NKT" )
		NKT->( dbSetOrder( 2 ) ) //NKT_FILIAL+NKT_CODCTR
		IF NKT->( dbSeek( fWxFilial( "NKT" ) + cNnwCodCtr ) )
			Help(,1, STR0015,,STR0022 + NKT->NKT_TRCNUM , 1, 0 )
			lContinua := .f.
		EndIF
	EndIF

	RestArea (aAreaAtu )
Return ( lContinua )

/** {Protheus.doc} Oga335VldC
Rotina de Validação, de contratos do tipo Automatico
Contratos do tipo automatico não podem sofrer,Aditação /
Supressão. 

@param:     cCodCTR -> codigo do Contrato a analisar o tipo
@author:    E.coelho
@since:     27/01/2015
@Uso:       SIGAAGR
*/
Function  Oga335VldC( cCodCtr )
	Local aAreaAtu          := GetArea()
	Local lContinua         := .t.

	NJR->( dbSetOrder( 1 ) )
	If NJR->( dbSeek( xFilial( "NJR" ) + cCodCtr ) )
		IF NJR->NJR_MODELO == "3"   				// Tratamento para modelo de contrato Automatico
			Help(,1, STR0015,,STR0040 , 1, 0 )		// #Ajuda #"Não é permitido gerar Aditação/Supressão para contrato automático"
			lContinua := .f.
		EndIF
	EndIF

	RestArea (aAreaAtu )
Return ( lContinua )



/** {Protheus.doc} VldTpMtv
Rotina de Validação do tipo de motivo e tipo da alteração.

@param:     NIL
@author:    Equipe Agroindustria
@since:     01/07/2015
@Uso:       SIGAAGR
*/
Function  VldTpMtv(callFld)
	Local aAreaAtu          := GetArea()
	Local oModel            := FWModelActive()
	Local oModeLNNW         := oModel:GetModel("NNWUNICO")
	Local cNnwCodMtv        := oModelNNW:GetValue("NNW_CODMTV")
	Local cNnwTipo          := oModelNNW:GetValue("NNW_TIPO")
	Local lContinua         := .t.

	dbSelectArea( "NNQ" )

	if callFld == "NNW_TIPO" 
		if  empty(cNnwTipo) 
			Help(,1, STR0015,,STR0023 , 1, 0 )
			lContinua := .f.
		elseif  .not. (cNnwTipo == "1" .or. cNnwTipo == "2") 
			Help(,1, STR0015,,STR0024 , 1, 0 )
			lContinua := .f.
		endif
	endif.

	if callFld == "NNW_CODMTV" 
		if  empty(cNnwCodMtv) 
			Help(,1, STR0015,,STR0025, 1, 0 )
			lContinua := .f.
		elseif  .not.  NNQ->( dbSeek( fWxFilial( "NNQ" ) + cNnwCodMtv ))
			Help(,1, STR0015,,STR0026 , 1, 0 )
			lContinua := .f.
		endif
	endif.

	if lContinua
		IF .not. empty(cNnwCodMtv) .and. .not. empty(cNnwTipo) //se tem dados vai para a validação
			IF NNQ->( dbSeek( fWxFilial( "NNQ" ) + cNnwCodMtv ) )
				IF NNQ->NNQ_TIPO != cNnwTipo
					Help(,1, STR0015,,STR0027 , 1, 0 )
					lContinua := .f.
				ENDIF   
			ENDIF
		ENDIF
	endif

	RestArea (aAreaAtu )
Return ( lContinua )

/** {Protheus.doc} fvldModelo


@param:     oModel - Modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       OGA335 - Alteracao de Contrato
*/
Static Function fvldModelo( oModel, nOperation )
	Local lRetorno  := .t.

	If nOperation == MODEL_OPERATION_UPDATE
		If NNW->( NNW_STATUS ) = "2"
			lRetorno := .f.
			Help( , , STR0015, , STR0017, 1, 0 ) //"AJUDA"###"Somente Aditações/Supressões -Previstas- podem ser alteradas."
		EndIf
	EndIf

	If nOperation == MODEL_OPERATION_DELETE
		If NNW->( NNW_STATUS ) = "2"
			lRetorno := .f.
			Help( , , STR0015, , STR0018, 1, 0 ) //"AJUDA"###"Somente Aditações/Supressões -Previstas- podem ser excluidas."
		EndIf
	EndIf
Return( lRetorno )

/** {Protheus.doc} IniModelo
@param:     oModel - Modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Vinicius Becher Pagung
@since:     20/01/2016
@Uso:       OGA335 - Alteracao de Contrato
*/
Static Function IniModelo( oModel, nOperation )
	Local lRetorno  := .t.
	Local lBROWSER  := IsInCallStack( "OG335CBRW" )
	Local oModelNNY := oModel:GetModel("NNYUNICO")
	Local nQtdAuto  := NNW->NNW_QTDALT
	Local nTotTemp  := 0
	/*Gatilha a quantidade da alteração, caso possuir apenas uma cadência.*/
	IF nOperation == MODEL_OPERATION_UPDATE
		If lBROWSER
			nTotTemp := fWfldGet( "NNY_QTDINT" )   
			If .Not. oModelNNY:IsDeleted()
				IF oModelNNY:Length() == 1
					If NNW->NNW_TIPO == "1"  
						nTotTemp += nQtdAuto
						oModelNNY:LoadValue("TMP_QTDALT", nQtdAuto)
						oModelNNY:LoadValue("TMP_QTDTOT", nTotTemp )//Soma e mostra o total da cadencia na tabela total temporaria.   
					ElseIf NNW->NNW_TIPO == "2"
						nTotTemp -= nQtdAuto
						oModelNNY:LoadValue("TMP_QTDALT", nQtdAuto)
						oModelNNY:LoadValue("TMP_QTDTOT", nTotTemp )//Subtrai e mostra o total da cadencia na tabela total temporaria. 
					EndIf   
				EndIf
			EndIf
		EndIf
	EndIf

Return( lRetorno )

/** {Protheus.doc} GrvModelo


@param:     oModel - Modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Vinicius Becher Pagung
@since:     20/01/2016
@Uso:       OGA335 - Alteracao de Contrato
*/
Static Function GrvModelo( oModel )
	Local lRetorno  := .T.
	Local oModelNNY := oModel:GetModel("NNYUNICO")
	Local nLinha    := 0
	Local nX        := 0 
	Local lConfirma := IsInCallStack( "OG335CBRW" )
	/*Caso a supressão deixar a cadência zerada, deletar linha cadência.*/
	If lConfirma
		nLinha := oModelNNY:GetLine()
		For nX := 1 to oModelNNY:Length()
			oModelNNY:GoLine( nX )
			If .Not. oModelNNY:IsDeleted()
				If oModelNNY:GetValue( "NNY_QTDINT" ) == 0 
					oModelNNY:SetNoDelete(.F.)
					oModelNNY:DeleteLine()
				EndIf
			EndIf
		Next nX
		oModelNNY:GoLine( nLinha )
	EndIf  
	FWFormCommit( oModel )
	RecLock("NNW",.f.)
	NNW->NNW_QUSUAR := UsrRetName(RetCodUsr())
	MSUNLOCK()
Return( lRetorno )


/** {Protheus.doc} OGA335C
Rotina para que confirmação da alteracao do contrato.

@param:     Nil
@author:    Equipe Agroindustria
@since:     08/06/2010
@Uso:       SIGAARM - Originação de Grãos
*/
Function OGA335C( cAlias, nReg, nAcao )
	Local aAreaAtu    := GetArea()
	Local aAreaNJR    := NJR->( GetArea()  )
	Local cCodCtr     := NNW->( NNW_CODCTR )
	Local cTipo       := NNW->( NNW_TIPO   )
	Local nQuant      := NNW->( NNW_QTDALT )
	Local nQtdCtrOg   := 0
	Local lContinua   := .t.

	IF lContinua
		If AliasInDic("NKT") //-- Tabela ref. ao Processo de Troca --//
			dbSelectArea( "NKT" )
			NKT->( dbSetOrder( 2 ) ) //NKT_FILIAL+NKT_CODCTR
			IF NKT->( dbSeek( fWxFilial( "NKT" ) + cCodCtr ) )
				Help(,, STR0015,,STR0028 + NKT->NKT_TRCNUM , 1, 0 )
				lContinua := .f.
			EndIF
		EndIF
	EndIF

	if lContinua
		if .not. ValQTDALT(cCodCtr, cTipo, nQuant) //refaz o calculo, pode ter entrado alguma entrega
			lContinua := .f.
		elseif .not. VldFixQtd(cTipo, cCodCtr, nQuant) //valida as fixações
			lContinua := .f.    
		EndIF
	endif

	//-- PE para Validações  --//
	IF lContinua .And. ( (ExistBlock("OG335COK")) )
		If (! ExecBlock("OG335COK",.F.,.F.) )
			lContinua   := .F.
		EndIf
	EndIf
	//-------------------------------------//

	IF lContinua

		dbSelectArea( "NJR" ) // Contratos
		dbSetOrder( 1 )
		If dbSeek( xFilial( "NJR" ) + cCodCtr )

			If AGRGRAVAHIS(STR0019,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR, IIf(cTipo = "1","A","S")) = 1  //"Deseja confirmar esta alteração?"   
				BEGIN TRANSACTION

					//salva a quantidade original
					nQtdCtrOg := NJR->NJR_QTDCTR
					// Atualiza status da alteração
					If RecLock( "NNW", .f. )
						NNW->( NNW_STATUS ) := "2"
						NNW->( MsUnLock() )
					EndIf
					// Atualiza quantidades do contrato de acordo com as aditações / supressões
					OGA335AtuQtd()

					//atualiza as fixações
					OGA335UpFx(cTipo, nQtdCtrOg)
					// Atualiza qtdes do contrato e saldos
					OGX010QTDS()

					// Atualiza autorizações
					OGX010QAut()

					// Atualiza Previsão financeira
					OGA250ATUF( cCodCtr, nQuant, cTipo )

				END TRANSACTION

			endif               
		Else
			Help( , , STR0015, , STR0021 + Chr(10) + Chr(13) + "[ " + xFilial( "NJR" ) + " - " + cCodCtr + " ]", 1, 0 ) //"AJUDA"###"Contrato não localizado na tabela de contratos (NJR)."
		EndIf


	EndIF

	RestArea( aAreaNJR )
	RestArea( aAreaAtu )
Return( Nil )


/** {Protheus.doc} OGA335AtuQtd
Rotina para atualização das quantidades do contrato de acordo com as aditações / supressões.

@param:     NIL
@author:    Marlon Richard Trettin
@since:     27/01/2015
@Uso:       SIGAAGR
*/
Function OGA335AtuQtd() 
	Local nQtdAlt := 0
	Local cCodCtr := NJR->( NJR_CODCTR )
	Local cSeqCtr := " "
	Local nQtdTot := NJR->( NJR_QTDCTR )
	Local nVlrTot := NJR->( NJR_VLRTOT )
	Local nPrcInt := 0
	Local nTotFin := 0
	//local nTotQtd := 0
	local cAliasNOB := GetNextAlias()
	local cQueryNOB := ""
	Local cVlSubs := 0
	Local nVlComp := 0

	// Calcula a qtde de aditações / supressões
	dbSelectArea( "NNW" ) // Aditações / Supressões
	dbSetOrder( 1 ) //NNW_FILIAL+NNW_CODCTR+NNW_SEQ
	If dbSeek( xFilial( "NNW" ) + cCodCtr )
		While .Not. NNW->( Eof() ) .And. NNW->( NNW_FILIAL + NNW_CODCTR ) == xFilial( "NNW" ) + cCodCtr

			If NNW->( NNW_STATUS ) == "2" // Se estiver confirmada

				If NNW->( NNW_TIPO ) == "1"         // Aditação 
					nQtdAlt += NNW->( NNW_QTDALT )
				ElseIf NNW->( NNW_TIPO ) == "2"     // Supressão
					nQtdAlt -= NNW->( NNW_QTDALT )
				EndIf
				cSeqCtr := NNW->( NNW_SEQ )

			EndIf

			NNW->( DbSkip() )
		EndDo
	EndIf

	// Atualiza o contrato
	If RecLock( "NJR", .f. )
		NJR->( NJR_ULTALT ) := cSeqCtr
		NJR->( NJR_QTDCTR ) := NJR->( NJR_QTDINI ) + nQtdAlt

		//--<< Aplicar no calculo a conversão da unidade de medida
		//--<< Utilizar NJR_QTDCTR para considerar os aditivo caso houver
		NJR->( NJR_VLRTOT ) := Round( NJR->NJR_QTDCTR * AGRX003( NJR->NJR_CODPRO, NJR->NJR_UMPRC, NJR->NJR_VLRUNI, TamSX3('NJR_VLRUNI')[2]), TamSX3('NJR_VLRTOT')[2])

		msUnLock()
	EndIf


	// Atualiza dados do financeiro do contrato
	dbSelectArea( "NN7" )
	dbSetOrder( 1 )
	If dbSeek( xFilial( "NN7" ) + cCodCtr )
		While .Not. NN7->( Eof() ) .And. NN7->( NN7_FILIAL + NN7_CODCTR ) == xFilial( "NN7" ) + cCodCtr 
			If RecLock( "NN7", .f. )
				If Empty(NN7->NN7_CODCOM)
					nPrcInt := ( NN7->( NN7_VALOR ) / nVlrTot ) * 100 
					NN7->( NN7_VALOR ) := Round( ( ( NJR->NJR_VLRTOT * nPrcInt ) / 100 ) , TamSX3( "NN7_VALOR" )[2] )
					nTotFin            += NN7->( NN7_VALOR )
					msUnLock()
				Else
					nVlComp := NN7->(NN7_VALOR)
					NN7->(NN7_VALOR) := Round( ( NN7->NN7_VALOR * (NJR->NJR_QTDCTR / nQtdTot)  )  , TamSX3( "NN7_VALOR" )[2] )
					msUnLock()		
					
					// tratamento contratos já substituídos
					cVlSubs := NN7->NN7_VALOR -  nVlComp 
					cQueryNOB := "SELECT * FROM "+ RetSqlName("NOB") + " NOB "
					cQueryNOB +=  " WHERE NOB.D_E_L_E_T_ = ' '"
					cQueryNOB +=    " AND NOB.NOB_FILIAL = '" + xFilial("NOB") + "'"  
					cQueryNOB +=    " AND NOB.NOB_NUMPR  = '" + NN7->NN7_CODCTR + "'"
					cQueryNOB +=    " AND NOB.NOB_PARCPR = '" + NN7->NN7_PARCEL + "'"
					
					cQueryNOB := ChangeQuery(cQueryNOB)
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQueryNOB),cAliasNOB, .F., .T.) 
					
					DbselectArea( cAliasNOB )
					DbGoTop()
					
					If !(cAliasNOB)->(Eof())
						While !(cAliasNOB)->(Eof()) .And. cVlSubs <> 0
							
							// Atualiza Previsão financeira
					        dbselectArea("SE2")
				        	dbSetOrder(1)	
							If SE2->(dbSeek( xFilial("SE2") + (cAliasNOB)->NOB_PREFPR + (cAliasNOB)->NOB_NUMPR +(cAliasNOB)->NOB_PARCPR+(cAliasNOB)->NOB_TIPOPR+(cAliasNOB)->NOB_FORNEC+(cAliasNOB)->NOB_LOJA  )) 
								
								If cVlSubs >= 0 .Or. /*Aditação*/ (SE2->E2_VALOR + cVlSubs >= 0)
									
									IF cVlSubs < 0 
										cVlSubs += SE2->(E2_VALOR)
									EndIf
									
									SE2->( RecLock( "SE2", .f. ) )
										SE2->E2_VALOR += cVlSubs
										SE2->E2_SALDO += cVlSubs
									SE2->( msUnlock() )
									
									If cVlSubs >= 0
										cVlSubs := 0
									EndIf
									
								Else //Subtração
									//Valor da subtração é maior que quantidade baixada
									cVlSubs += SE2->E2_VALOR
									SE2->( RecLock( "SE2", .f. ) )
										SE2->E2_VALOR := 0
										SE2->E2_SALDO := 0
									SE2->( msUnlock() )
								EndIF
							EndIf
							( cAliasNOB )->( DbSkip() )
						End
					EndIf
					(cAliasNOB)->(dbCloseArea())
					
					//Atualiza valor baixado (NOB)
					If cVlSubs <> 0
						dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQueryNOB),cAliasNOB, .F., .T.) 
						If !(cAliasNOB)->(Eof())
							While !(cAliasNOB)->(Eof()) .And. cVlSubs <> 0
																
								dbSelectArea("NOB")
								dbGoTo((cAliasNOB)->R_E_C_N_O_)
									
								If  ((cAliasNOB)->NOB_VALOR + cVlSubs <= 0)
									cVlSubs += NOB->NOB_VALOR
									NOB->( RecLock( "NOB", .f. ) )
										dbDelete()
									NOB->( msUnlock() )
								Else
									NOB->( RecLock( "NOB", .f. ) )
										NOB->NOB_VALOR += cVlSubs
									NOB->( msUnlock() )
									cVlSubs := 0
								EndIF
								( cAliasNOB )->( DbSkip() )
							End
						EndIf
						(cAliasNOB)->(dbCloseArea())
					EndIF
					
				EndIf 
				
			EndIf
			NN7->( dbSkip() )
		EndDo

		/*Corrige centavo faltante*/
		if nTotFin <> NJR->NJR_VLRTOT 
			dbSelectArea( "NN7" )
			dbSetOrder( 1 )
			if dbSeek( xFilial( "NN7" ) + cCodCtr )
				If RecLock( "NN7", .f. )
					NN7->( NN7_VALOR ) += (NJR->NJR_VLRTOT - nTotFin) //soma o valor que faltou para completar o valor total
					msUnLock()
				EndIf
			endif    
		endif

	EndIf

Return NIL

/** {Protheus.doc} OGA335UpFx
Rotina para atualização das fixações do contrato de acordo com as aditações / supressões.

@param:     cNNWTipo
@author:    Equipe Agroindustria
@since:     01/07/2015
@Uso:       SIGAAGR
*/
Static Function OGA335UpFx(cNNWTipo, nQtdOrig)
	Local nQtdFix   := 0 //quantidade de fixações
	local cAliasNN8 := GetNextAlias()
	local cQueryNN8 := "" 

	//define query base das fixações
	cQueryNN8 := "SELECT * "
	cQueryNN8 +=   " FROM "+ RetSqlName("NN8") + " NN8 "
	cQueryNN8 +=  " WHERE NN8.D_E_L_E_T_ = ' '"
	cQueryNN8 +=    " AND NN8.NN8_FILIAL = '" + xFilial( 'NN8' ) + "'"  
	cQueryNN8 +=    " AND NN8.NN8_CODCTR = '" + NJR->NJR_CODCTR + "'"     


	if cNNWTipo == "1" //adição

		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQueryNN8),cAliasNN8,.T.,.T.) //area de trabalho         
		COUNT TO nQtdFix //contagem de dados
		dbSelectArea(cAliasNN8)     

		if NJR->( NJR_TIPFIX ) == "1" //Fixo    
			(cAliasNN8)->(DbGoTop())            
			if (cAliasNN8)->(!Eof())   
				if nQtdFix = 1 .and. (cAliasNN8)->NN8_QTDFIX = nQtdOrig //a mesma quantidade
					UpdFixQtd((cAliasNN8)->NN8_CODCTR ,(cAliasNN8)->NN8_ITEMFX) //atualiza os valores da fixacao
				endif
			endif

		elseif NJR->( NJR_TIPFIX ) == "2" //Fixar

			(cAliasNN8)->(DbGoTop())            
			if (cAliasNN8)->(!Eof())    
				if nQtdFix = 1 .and. (cAliasNN8)->NN8_TIPOFX = "0" //alterar a quantidade da fixacao prevista
					UpdFixQtd((cAliasNN8)->NN8_CODCTR ,(cAliasNN8)->NN8_ITEMFX) //atualiza os valores da fixacao
				endif
			endif   

		endif

		(cAliasNN8)->( dbCloseArea() )      

	elseif cNNWTipo == "2" //supressao
		if NJR->( NJR_TIPFIX ) == "1" //Fixo AND contador = 1 e fixado = contrato

			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQueryNN8),cAliasNN8,.T.,.T.) //area de trabalho         
			COUNT TO nQtdFix //contagem de dados
			dbSelectArea(cAliasNN8)

			(cAliasNN8)->(DbGoTop())            
			if (cAliasNN8)->(!Eof())    
				if nQtdFix = 1 .and. (cAliasNN8)->NN8_QTDFIX = nQtdOrig //a mesma quantidade
					UpdFixQtd((cAliasNN8)->NN8_CODCTR ,(cAliasNN8)->NN8_ITEMFX) //atualiza os valores da fixacao
				endif
			endif

			(cAliasNN8)->( dbCloseArea() )      

		elseif NJR->( NJR_TIPFIX ) == "2" //Fixar e previsto aberto
			//seleciona o previsto
			cQueryNN8 +=    " AND NN8.NN8_TIPOFX = 0 "    
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQueryNN8),cAliasNN8,.T.,.T.) //area de trabalho
			dbSelectArea(cAliasNN8)

			(cAliasNN8)->(DbGoTop())            
			if (cAliasNN8)->(!Eof()) 
				if nQtdFix = 1 .and. (cAliasNN8)->NN8_QTDFIX = nQtdOrig //a mesma quantidade
					UpdFixQtd((cAliasNN8)->NN8_CODCTR ,(cAliasNN8)->NN8_ITEMFX) //atualiza os valores da fixacao
				endif
			endif
			(cAliasNN8)->( dbCloseArea() )  
		endif   
	endif       

return 

/** {Protheus.doc} UpdFixQtd
Rotina para atualização das fixações do contrato de acordo com as aditações / supressões.

@param:     cNNWTipo
@author:    Equipe Agroindustria
@since:     01/07/2015
@Uso:       SIGAAGR
*/
Static Function UpdFixQtd(cCodCtr, cItemFx)
	//altera a quantidade da fixacao
	dbSelectArea( "NN8" )
	dbSetOrder( 1 )
	If dbSeek( xFilial( "NN8" ) + cCodCtr + cItemFx  )

		If RecLock( "NN8", .f. ) //conforme OGA280 e OGA290
			NN8->( NN8_QTDFIX ) := NJR->( NJR_QTDCTR )

			if NJR->( NJR_TIPO ) == "1" //compras
				NN8->( NN8_VLRTOT ) := Round( NN8->( NN8_VLRUNI ) * AGRX001( NJR->NJR_UM1PRO, NJR->NJR_UMPRC, NN8->( NN8_QTDFIX ) ) ,2 )
				NN8->( NN8_VALTOT ) := Round( NN8->( NN8_VALUNI ) * AGRX001( NJR->NJR_UM1PRO, NJR->NJR_UMPRC, NN8->( NN8_QTDFIX ) ) ,2 )
			elseif NJR->( NJR_TIPO ) == "2" //vendas    
				NN8->( NN8_VLRTOT ) := Round( NN8->( NN8_QTDFIX ) * AGRX003( NJR->NJR_CODPRO, NJR->NJR_UMPRC, NN8->NN8_VLRUNI, TamSX3('NJR_VLRUNI')[2]), TamSX3('NN8_VLRTOT')[2]) 
				NN8->( NN8_VALTOT ) := Round( NN8->( NN8_QTDFIX ) * AGRX003( NJR->NJR_CODPRO, NJR->NJR_UMPRC, NN8->NN8_VALUNI, TamSX3('NJR_VLRUNI')[2]), TamSX3('NN8_VALTOT')[2])
			endif           
			msUnLock()
		EndIf

	endif
return
/** {Protheus.doc} UpdFixQtd
Rotina para atualização das fixações do contrato de acordo com as aditações / supressões.

@param:     cNNWTipo
@author:    Equipe Agroindustria
@since:     01/07/2015
@Uso:       SIGAAGR
*/
Static Function VldFixQtd(cNNWTipo, cCodCtrFix, nQtdAlt)
	local cAliaNN8   := GetNextAlias()
	local nTotQtdFix := 0
	local nCountFix  := 0

	if cNNWTipo = "2" //supressão
		dbSelectArea( "NJR" ) // Contratos
		dbSetOrder( 1 )
		If dbSeek( xFilial( "NJR" ) + cCodCtrFix )

			//Query Fixações 
			BeginSql Alias cAliaNN8
			SELECT NN8.*
			FROM %Table:NN8% NN8                        
			WHERE NN8.%notDel%
			AND NN8_FILIAL  = %Exp:xFilial('NN8')%
			AND NN8_CODCTR  = %Exp:NJR->NJR_CODCTR%
			AND NN8_TIPOFX  = 1 //somente firme                         
			EndSQL

			DbSelectArea( cAliaNN8 )
			(cAliaNN8)->(DbGoTop())

			while !(cAliaNN8)->( Eof( ) )   
				nCountFix  += 1
				nTotQtdFix += (cAliaNN8)->NN8_QTDFIX 
				(cAliaNN8)->(Dbskip())          
			end

			if  NJR->( NJR_TIPFIX ) == "2" .or. nCountFix > 1  .or. nTotQtdFix <>  NJR->( NJR_QTDCTR ) //Se o contrato for preço a Fixar, ou contador fixação > 1, ou quantidade do contrato for <> soma fixada, validar:   
				if (NJR->( NJR_QTDCTR ) - nQtdAlt) < nTotQtdFix //Se (quantidade do contrato – quantidade a diminuir) < quantidade soma NN8, então dar mensagem, e não deixar continuar.
					Help(,, STR0015,,STR0029 , 1, 0 ) //"Supressão Não pode ser confirmada, pois o contrato já possui fixação de preço maior"                                                                                                                                                                                                                                                                                                                                   
					(cAliaNN8)->( dbCloseArea() )
					return(.f.)
				endif
			endif           
			(cAliaNN8)->( dbCloseArea() ) 
		endif       
	endif
return (.t.)

/** {Protheus.doc} FIniNNWSeq
Função que Inicializa o Cpo NNW_SEQ

@param:     Nil
@return:    Cpo atualizado
@author:    Equipe Agroindustria
@since:     19/10/2015
@Uso:       OGA335
*/
Static Function FIniNNWSeq()
	Local aAreaAtu      := GetArea()
	Local oModel        := FWModelActive()
	Local oModeLNNW     := IIF( Empty( __cCodCtr ),oModel:GetModel("NNWUNICO"),nil)
	Local cCodCtr       := ''
	Local cNovoIt       := ""

	IF Empty( __cCodCtr )
		cCodCtr := oModeLNNW:GetValue( "NNW_CODCTR" )
	Else
		cCodCtr := __cCodCtr
	Endif

	BeginSql Alias 'QryNNW'
	Select Max( NNW_SEQ ) As UltSeq
	From %Table:NNW% NNW
	Where NNW.NNW_CODCTR = %Exp:cCodCtr% 
	And NNW.NNW_FILIAL = %xFilial:NNW% 
	And NNW.%NotDel%
	EndSql

	If .Not. QryNNW->( Eof() )
		If .Not. Empty( AllTrim( QryNNW->( UltSeq ) ) )
			cNovoIt := Soma1( QryNNW->( UltSeq ) )
		Else
			cNovoIt := Soma1( Replicate( "0", TamSX3( "NNW_SEQ" )[1] ) )
		EndIf
	Else
		cNovoIt := Soma1( Replicate( "0", TamSX3( "NNW_SEQ" )[1] ) )
	EndIf
	QryNNW->( dbCloseArea( ) )

	IF Valtype(oModelNNW) == 'O'
		oModeLNNW:LoadValue( "NNW_SEQ", cNovoIt )
	EndIF

	RestArea( aAreaAtu )
Return( cNovoIt )

/** {Protheus.doc} OG335CBRW
Função que inicializa gride.

@return:    lRetorno - verdadeiro ou falso
@author:    Vinicius Becher Pagung
@since:     05/01/2016
@Uso:       OGA335 
*/
Function OG335CBRW( )
	Local oModel    := FwModelActive()

	FWExecView(STR0031,"OGA335",4,,{|| .T.})//Abre o browser e Força usuário distribuir as quantidades na cadência.

Return(  )


/**{Protheus.doc}fOG335GCTR
@return Gatilha campos conforme Necessidade.
@Este gatilho foi criado como um gatilho DUMMY, para preencher TMP_QTDTOT, que esta como X3_WHEN setado como .F.
O campo de origem deve ser o campo de destino.
@author:    Vinicius Becher Pagung
@since:     06/01/2016
@Uso:       OGA335
@version 1.0
*/
function fOG335GCTR()
	Local aAreaAtu  := GetArea()
	Local oModel    := FWModelActive()
	Local oModelNNY := oModel:GetModel("NNYUNICO")
	Local nTotTemp  := fWfldGet( "NNY_QTDINT" )

	If .Not. oModelNNY:IsDeleted()
		IF oModelNNY:Length() <> 1 //
			If NNW->NNW_TIPO == "1"      
				nTotTemp += FWfldGet( "TMP_QTDALT" )
				oModelNNY:LoadValue("TMP_QTDTOT", nTotTemp )//Soma e mostra o total da cadencia na tabela total temporaria.   
			EndIf
			If NNW->NNW_TIPO == "2"
				nTotTemp -= FWfldGet( "TMP_QTDALT" )
				oModelNNY:LoadValue("TMP_QTDTOT", nTotTemp )//Subtrai e mostra o total da cadencia na tabela total temporaria. 
			EndIf
		EndIf
	EndIf
	RestArea( aAreaAtu )

Return ( fWfldGet( "TMP_QTDALT" ) ) 


/** {Protheus.doc} ValNNYTOT

@param:     oModel - Modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Vinicius Becher Pagung
@since:     07/01/2016
@Uso:       OGA335 - Alteracao de Contrato
*/
Function ValNNYTOT( )
	Local lRetorno  := .T.
	Local aAreaAtu  := GetArea()
	Local oModel    := FWModelActive()
	Local oModelNNY := oModel:GetModel("NNYUNICO")
	Local oModelNNW := oModel:GetModel("NNWUNICO")
	Local nQtalocada:= 0
	Local nSomaTot  := 0
	Local nLinha    := 0
	Local nX        := 0 
	Local nQtdFim   := 0
	Local nQtdInt    := oModelNNY:GetValue("NNY_QTDINT")
	Local cTpCtrato := ''
	Local nGetLine  := 0

	nLinha := oModelNNY:GetLine()
	For nX := 1 to oModelNNY:Length()
		oModelNNY:GoLine( nX )
		If .Not. oModelNNY:IsDeleted()
			nSomaTot += oModelNNY:GetValue( "TMP_QTDALT" )
			nGetLine := oModelNNY:GetValue( "TMP_QTDALT" )
			If nGetLine > oModelNNY:GetValue( "NNY_QTDINT" ) .and. NNW->NNW_TIPO == '2'
				Help( , , STR0015, , STR0033, 1, 0 ) //"AJUDA"###"Cadência Sem Saldo Suficiente"
				lRetorno := .F.
			EndIf
		EndIf
	Next nX
	oModelNNY:GoLine( nLinha )  

	If nSomaTot > NNW->NNW_QTDALT 
		Help( , , STR0015, , STR0032, 1, 0 ) //"AJUDA"###"A Alteração Nao Possui Saldo Suficiente"
		lRetorno := .F.
	EndIf

	If NNW->NNW_TIPO == '2' // Se for uma supressão, realizar a verificação se existem vinculos no contrato/cadencia.
		AGRIFDBSEEK("NJR",oModelNNW:GetValue("NNW_CODCTR"),1,.f.)

		/*Necessário para utilizar a função OG285CTRV*/ 
		IF NJR->NJR_TIPO == '1'
			cTpCtrato := '2'//Contrato de compra passa a ser tipo '2', pois o OG285CTRV trata o tipo 2 como Ctr compra.
		ElseIf NJR->NJR_TIPO == '2'
			cTpCtrato := '1'//contrato de venda
		EndIf
		nQtalocada := OG285CTRV(NNW->NNW_CODCTR,oModelNNY:GetValue("NNY_ITEM"), NJR->NJR_QTDINI, cTpCtrato)
		nQtdFim := nQtdInt - nQtalocada

		If oModelNNY:GetValue("TMP_QTDALT") > nQtdFim 
			Help( , , STR0015, , STR0034, 1, 0 ) //"AJUDA"###"O Cadencia não possui Saldo Suficente, Pois Se Encontra Vinculada!!!"
			lRetorno := .F.
		EndIf
	EndIf

	RestArea( aAreaAtu )
Return( lRetorno )

/** {Protheus.doc} TudoOk
@param:     oModel
@author:    Vinicius Pagung
@since:     07/01/2016
@Uso:       OGA335
*/
Static Function TudoOk( oModel )
	Local lRetorno  := .T.
	Local oModel    := FWModelActive()
	Local oModelNNY := oModel:GetModel("NNYUNICO")
	Local oModelNNW := oModel:GetModel("NNWUNICO")
	Local nSomaTot  := 0
	Local nLinha    := 0
	Local nX        := 0 
	Local nGridTot  := 0
	Local nQtalocada:= 0
	Local nQtdFim   := 0
	Local nQtdInt   := 0
	Local lConfirma := IsInCallStack( "OG335CBRW" )
	Local cTpCtrato	:= ''
	/*Necessário refazer o processo de verificação, caso usuário nao complete a transação no momento, pode haver alteração de contraco
	por exemplo, em caso de supressão, pode ter ocorrido um vinculo de contrato, nesse meio tempo, e o saldo pode ter ficado abaixo da alteração.*/
	If lConfirma
		nLinha := oModelNNY:GetLine()
		For nX := 1 to oModelNNY:Length()
			oModelNNY:GoLine( nX )
			If .Not. oModelNNY:IsDeleted()
				nSomaTot += oModelNNY:GetValue( "TMP_QTDALT" )
				If NNW->NNW_TIPO == '1'
					nGridTot := oModelNNY:GetValue( "NNY_QTDINT" ) + oModelNNY:GetValue( "TMP_QTDALT" )
				Else
					nGridTot := oModelNNY:GetValue( "NNY_QTDINT" ) - oModelNNY:GetValue( "TMP_QTDALT" )
				EndIf
				If NNW->NNW_TIPO == '2' // Se for uma supressão, realizar a verificação se existem vinculos no contrato/cadencia.
					AGRIFDBSEEK("NJR",oModelNNW:GetValue("NNW_CODCTR"),1,.f.)
					IF NJR->NJR_TIPO == '1'
						cTpCtrato := '2'//Contrato de compra
					ElseIf NJR->NJR_TIPO == '2'
						cTpCtrato := '1'//contrato de venda
					Else
						//Para os ctratos de Deposito em Terceiro/ Deposito de Terceiro, não existe esse vinculo
						cTpCtrato := ''        
					EndIf

					IF !Empty ( cTpCtrato ) //Indica que é um Ctato de Compra ou Venda....
						nQtalocada := OG285CTRV(NNW->NNW_CODCTR,oModelNNY:GetValue("NNY_ITEM"), NJR->NJR_QTDINI, cTpCtrato)      
						nQtdInt := oModelNNY:GetValue( "NNY_QTDINT" )
						nQtdFim := nQtdInt - nQtalocada

						If oModelNNY:GetValue("TMP_QTDALT") > nQtdFim 
							Help( , , STR0015, , STR0035, 1, 0 ) //"AJUDA"###"Houve Alteração na Cadência, Saldo da Cadência Vinculado!!!"
							lRetorno := .F.
							Exit
						EndIf
					EndIF
				EndIf
			EndIf
			oModelNNY:LoadValue( "NNY_QTDINT" , nGridTot ) 
		Next nX 
		oModelNNY:GoLine( nLinha ) 
		If nSomaTot <> NNW->NNW_QTDALT
			IF NNW->NNW_TIPO == '1'
				Help( , , STR0015, ,STR0036, 1, 0 ) //"AJUDA"###"-Aditação- não foi completamente distribuida!"
				lRetorno := .F.
			Else
				Help( , , STR0015, ,STR0037, 1, 0 ) //"AJUDA"###"-Supressão- não foi completamente distribuida!"
				lRetorno := .F.
			EndIf
		EndIf

		If lRetorno 
			NNW->NNW_QUSUAR := UsrRetName(RetCodUsr())
			OGA335C( )
		EndIf

	EndIf    
Return( lRetorno )
