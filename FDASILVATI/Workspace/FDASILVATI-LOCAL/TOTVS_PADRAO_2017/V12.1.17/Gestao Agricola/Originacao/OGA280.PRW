#INCLUDE "OGA280.ch"
#INCLUDE "protheus.ch"
#INCLUDE "fwmvcdef.ch"

#DEFINE   FLDPREVFIN 1    //Folder Entregas
//--<< Vars Utilizadas composição de Preços >>--
Static aGrvNKA 		:= {}
Static dDEntrIni   	:= cTod('//')
Static dDEntrFim   	:= cTod('//')
Static __lnewComerc	:= SuperGetMv('MV_AGRA001', , .F.) // Parametro de utilização do novo modelo de comercialização

//--<<--------------------------------------->>--
Static __aTab1220 := {"N78","N7E","N7F","N7G","N7H","N7J","N7R","N84"} //tabelas SLC - previsão liberação 1220
Static __lLib1220 := Nil

/** {Protheus.doc} OGA280
Rotina para cadastro de contratos de compra
@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA280( pcCodEnt, pcLojEnt )
	Local oMBrowse := Nil
	Local cFiltroDef := "NJR_TIPO='1'" + iIf(!Empty(pcCodEnt),".AND.NJR_CODENT='"+pcCodEnt+"'","") + iIf(!Empty(pcLojEnt),".AND.NJR_LOJENT='"+pcLojEnt+"'","")

	Private oview
	Private lGeraPrevF  := SuperGetMV( "MV_AGRO001", .f., .f. ) //padrão do parametro é sempre .f. se não existir - .f. gera previsão financeira - .t. não gera previsao financeira
	//--<<--------------------------------------->>--   

	__lLib1220 := AGRTABDIC(__aTab1220) //verifica se array de tabelas existe no dicionario de dados - para proteção fonte SLC


	oMBrowse := FWMBrowse():New()
	//oMBrowse:SetAttach(.t.)
	//oMBrowse:SetOpenChart( .f. ) //Define se o gráfico virá aberto ou oculto no carregamento do browse
	oMBrowse:SetAlias( "NJR" )
	oMBrowse:SetDescription( STR0001 ) //"Contratos de Compra"
	oMBrowse:SetFilterDefault( cFiltroDef )
	oMBrowse:SetMenuDef( "OGA280" )
	oMBrowse:AddFilter( STR0002, "NJR_TRANSF=='1'" ) //"Somente Transferencia entre Filiais"
	oMBrowse:AddLegend( "(NJR_MODELO=='1')"                                         , "WHITE"       , X3CboxDesc( "NJR_MODELO", "1" )   ) //"Pré-Contrato"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='P'"  , "BLUE"        , X3CboxDesc( "NJR_STATUS", "P" )   ) //"Previsto"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='A'"  , "GREEN"       , X3CboxDesc( "NJR_STATUS", "A" )   ) //"Aberto"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='I'"  , "YELLOW"      , X3CboxDesc( "NJR_STATUS", "I" )   ) //"Iniciado"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='E'"  , "BR_CANCEL"   , X3CboxDesc( "NJR_STATUS", "E" )   ) //"Cancelado"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='F'"  , "RED"         , X3CboxDesc( "NJR_STATUS", "F" )   ) //"Finalizado"

	oMBrowse:DisableDetails()
	oMBrowse:Activate()

Return( )

/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param:     Nil
@return:    aRotina - Array com os itens do menu
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA280 - Contratos
*/
Static Function MenuDef()
	Local aRotina  := {}
	Local aRotina1 := {}

	aAdd( aRotina1, { STR0103   , "OGA340(NJR->NJR_CODCTR)"  				 , 0, 4, 0, Nil } ) //"Autorizações"
	aAdd( aRotina1, { STR0104   , "OGA335(NJR->NJR_CODCTR)"  				 , 0, 4, 0, Nil } ) //"Adic./Supres."
	aAdd( aRotina1, { STR0105   , "OGA320(NJR->NJR_CODCTR)"  				 , 0, 4, 0, Nil } ) //"Status"
	aAdd( aRotina1, { STR0106   , "OGC003(NJR->NJR_CODCTR)"  				 , 0, 4, 0, Nil } ) //"Romaneios"
	aAdd( aRotina1, { STR0092   , "OGA280MV"            	  				 , 0, 4, 0, Nil } ) //"Amostras avulsas"
	aAdd( aRotina1, { STR0102   , "OGA280VNC"			  			 , 0, 4, 0, Nil } ) //"Vínculo Contrato"
	aAdd( aRotina1, { STR0122   , "OGR342(NJR->NJR_CODCTR, NJR->NJR_TIPO)" 			 , 0, 4, 0, Nil } ) //"Imprimir Word"

	aAdd( aRotina, { STR0009    , "PesqBrw"             , 0, 1, 0, .T. } ) //"Pesquisar"
	aAdd( aRotina, { STR0010    , "ViewDef.OGA280"      , 0, 2, 0, Nil } ) //"Visualizar"
	aAdd( aRotina, { STR0011    , "ViewDef.OGA280"      , 0, 3, 0, Nil } ) //"Incluir"
	aAdd( aRotina, { STR0012    , "ViewDef.OGA280"      , 0, 4, 0, Nil } ) //"Alterar"
	aAdd( aRotina, { STR0097    , "AGRCONHECIM('NJR')"  , 0, 4,  , .T. } ) //"Conhecimento"
	aAdd( aRotina, { STR0013    , "OGA280C"             , 0, 4, 0, Nil } ) //"Confirmar"
	aAdd( aRotina, { STR0014    , "OGA280E"             , 0, 4, 0, Nil } ) //"Cancelar"
	aAdd( aRotina, { STR0015    , "OGA280F"             , 0, 4, 0, Nil } ) //"Finalizar"
	aAdd( aRotina, { STR0016    , "OGA280R"             , 0, 4, 0, Nil } ) //"Reabrir"
	aAdd( aRotina, { STR0017    , "ViewDef.OGA280"      , 0, 5, 0, Nil } ) //"Excluir"
	aAdd( aRotina, { STR0018    , "ViewDef.OGA280"      , 0, 8, 0, Nil } ) //"Imprimir"
	aAdd( aRotina, { STR0019    , "OGR340"              , 0, 8, 0, Nil } ) //"Contrato"
	aAdd( aRotina, { STR0020    , "ViewDef.OGA280"      , 0, 9, 0, Nil } ) //"Copiar"
	aAdd( aRotina, { STR0100    , "OGA280HIS"           , 0, 7, 0, Nil } ) //"Histórico"
	If __lnewComerc
		aAdd( aRotina, { STR0127, "OGA290VNGC(NJR->NJR_CODNGC)", 0, 2, 0, Nil } ) // # Consultar negociação
	EndIf
	If ExistBlock('OG280MNU')
		aRet := ExecBlock('OG280MNU',.F.,.F.,{aRotina})
		If ValType(aRet) == 'A'
			aRotina	:= aClone(aRet)
		EndIf
	EndIf
	aAdd( aRotina, { STR0108    , aRotina1              , 0, 4, 0, Nil } ) //"Mais ações..."
Return( aRotina )

/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param:     Nil
@return:    oModel - Modelo de dados
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA280 - Contratos
*/
Static Function ModelDef()
	Local aFldNoCopy  := {}
	Local lGeraPrevF:= SuperGetMV( "MV_AGRO001", .f., .f. )
	Local oStruNJR  := FWFormStruct( 1, "NJR" )
	Local oStruNN7  := FWFormStruct( 1, "NN7" )
	Local oStruNKH  := FWFormStruct( 1, "NKH" )
	Local oStruNNY  := FWFormStruct( 1, "NNY" )
	Local oStruNNG  := FWFormStruct( 1, "NNG" )
	Local oStruNNF  := FWFormStruct( 1, "NNF" )
	Local oStruNKO  := FWFormStruct( 1, "NKO" )
	Local oModel    := MPFormModel():New( "OGA280" ,  {| oModel | PreModelo( oModel ) }, {| oModel | PosModelo( oModel ) }, {| oModel | GrvModelo( oModel ) }  )
	Local oField    := oModel

	If __lLib1220 == nil
		__lLib1220 := AGRTABDIC(__aTab1220) //verifica se array de tabelas existe no dicionario de dados - para proteção fonte SLC
	Endif	

	oStruNKO:SetProperty( '*', MODEL_FIELD_OBRIGAT, .f. )

	If __lLib1220 .and. IsInCallStack("OGX700CTR") //__lLib1220 - proteção fonte SLC
		oStruNN7:SetProperty( "*", MODEL_FIELD_OBRIGAT , .F.  )
		oStruNJR:SetProperty( "*", MODEL_FIELD_OBRIGAT , .F.  )
		oStruNNY:SetProperty( "*", MODEL_FIELD_OBRIGAT , .F.  )
	else 
		oStruNJR:SetProperty( "NJR_VLRUNI"  , MODEL_FIELD_WHEN  , {||.F.} )
	EndIf

	oStruNN7:RemoveField( "NN7_CODCTR" )
	oStruNKH:RemoveField( "NKH_CODCTR" )
	oStruNKH:SetProperty( '*', MODEL_FIELD_OBRIGAT, .f. )

	oStruNNY:RemoveField( "NNY_CODCTR" )
	oStruNNG:RemoveField( "NNG_CODCTR" )
	oStruNNF:RemoveField( "NNF_CODCTR" )

	oStruNJR:SetProperty( "NJR_TIPO"   	, MODEL_FIELD_INIT 	, {| x | x := "1" }  )
	oStruNJR:SetProperty( "NJR_MODELO" 	, MODEL_FIELD_INIT 	, {| x | x := "2" }  )
	oStruNJR:SetProperty( "NJR_CODPRO" 	, MODEL_FIELD_VALID	, {| oField | ValCODPRO( oField ) } )
	oStruNJR:SetProperty( "NJR_TABELA" 	, MODEL_FIELD_VALID	, FwBuildFeature( STRUCT_FEATURE_VALID,"Og280VdTb()") ) 
	oStruNJR:SetProperty( "NJR_TESEST" 	, MODEL_FIELD_VALID	, {| oField | ValCpoFis( oField ) } )
	oStruNJR:SetProperty( "NJR_TESFIN" 	, MODEL_FIELD_VALID	, {| oField | ValCpoFis( oField ) } )

	// Utilizado somente como Gatilho para NN7
	oStruNJR:SetProperty( "NJR_LOJENT" 	, MODEL_FIELD_VALID , FwBuildFeature( STRUCT_FEATURE_VALID,"OG280VdEn()") ) 

	oStruNJR:SetProperty( "NJR_VLRTOT"  , MODEL_FIELD_VALID , {| oField | OGA280TAA( oField ) } )
	oStruNJR:SetProperty( "NJR_QTDINI"  , MODEL_FIELD_VALID , {| oField | VNJRQTDINI( oField ) } )
	oStruNJR:SetProperty( "NJR_QTDINI" 	, MODEL_FIELD_VALID , FWBuildFeature( STRUCT_FEATURE_VALID,"OG280VDVin() .AND. VNJRQTDINI()" ) )

	//--<< Composicao de preço >>--
	oStruNJR:SetProperty( "NJR_TIPFIX"  , MODEL_FIELD_VALID , {| oField | fValTipFix( oField,'1' ) } )
	oStruNJR:SetProperty( "NJR_TIPFIX"  , MODEL_FIELD_WHEN  , {| oField | fValTipFix( oField,'2' )} )
	oStruNJR:SetProperty( "NJR_VLRUNI"  , MODEL_FIELD_WHEN  , {||.F.} )

	If !lGeraPrevF
		// Utilizado somente como Gatilho para NN7
		oStruNJR:SetProperty( "NJR_LOJENT" 	, MODEL_FIELD_VALID , FwBuildFeature( STRUCT_FEATURE_VALID,"OG280VdEn()") )
	Else
		oStruNJR:SetProperty("NJR_VLRBAS", MODEL_FIELD_OBRIGAT, .F.)
		oStruNJR:SetProperty("NJR_VLRUNI", MODEL_FIELD_OBRIGAT, .F.)
		oStruNN7:SetProperty("NN7_VALOR" , MODEL_FIELD_OBRIGAT, .F.)
	EndIf

	If cPaisLoc == "PAR" .Or. cPaisLoc == "ARG"
		oStruNJR:SetProperty("NJR_VLRUNI", MODEL_FIELD_OBRIGAT, .F.)
	EndIf

	oStruNNY:SetProperty( "NNY_DATINI"  , MODEL_FIELD_VALID , {| oField | ValNNYDATINI( oField ) } )

	oStruNN7:SetProperty( "NN7_PARCEL"  , MODEL_FIELD_VALID,  {| oField | vParPrvNN7( oField ) } )

	oStruNNY:SetProperty( "NNY_QTDINT"  , MODEL_FIELD_VALID, FWBuildFeature( STRUCT_FEATURE_VALID, "OG280VDVin()" ) )

	oModel:SetDescription( STR0022 ) //"Contrato de Compra"

	If __lLib1220 //__lLib1220 - proteção fonte SLC
		oModel:AddFields( "NJRUNICO", /*cOwner*/, oStruNJR,/*bPre*/ , {| oField | fVldPosNJR( oField ) } /*bPost*/, /*bLoad */ /*{|oMod, lCopy| OGA280LOAD(oMod, lCopy)}*/  )
	else 
		oModel:AddFields( "NJRUNICO", /*cOwner*/, oStruNJR, , /*bPost*/, /*bLoad */ /*{|oMod, lCopy| OGA280LOAD(oMod, lCopy)}*/  )
	endIf
	
	oModel:GetModel( "NJRUNICO" ):SetDescription( STR0023 ) //"Dados do Contrato de Compra"

	//--<< Campos que nao devem copiar no processo de copia >>--
	cFldsNCopy :=''
	cFldsNCopy += "NJR_CODCTR,NJR_ULTALT,NJR_DATA,NJR_CODRPC,NJR_AUTENT,NJR_AUTSAI,NJR_QTEFCO,NJR_QTEFIS,NJR_VLEFIS,"
	cFldsNCopy += "NJR_QTSEMB,NJR_QTSFCO,NJR_QTSFIS,NJR_VLSFIS,NJR_QSLEMB,NJR_QSLFCO,NJR_SLDFIS,NJR_SLDTO,NJR_QTDRES,"
	cFldsNCopy += "NJR_QTDQUE,NJR_VLRUNI,NJR_VLRTOT,NJR_TRANSF,NJR_MODELO,NJR_MODBAS,NJR_STSASS,NJR_STSFIS,NJR_STSFIN,"
	cFldsNCopy += "NJR_STSEST,NJR_STATUS,NJR_VLRBAS,NJR_QTDINI,NJR_QTDCTR,NJR_MODAL,NJR_INSCPO"
	aFldNCopy  := Separa(cFldsNCopy,',' )
	oModel:GetModel( "NJRUNICO" ):SetFldNoCopy( aFldNcopy ) // Na função Copiar nao copia os campos de retornados em array 

	oModel:AddGrid( "NN7UNICO", "NJRUNICO", oStruNN7,/*bLinePre*/ ,/* bLinePos*/ ,/*bPreVal*/, { | oGrid | ValPosNN7( oGrid ) },  )
	oModel:GetModel( "NN7UNICO" ):SetDescription( STR0024 ) //"Dados das Previsões Financeiras"
	oModel:GetModel( "NN7UNICO" ):SetUniqueLine( { "NN7_ITEM" } )
	oModel:GetModel( "NN7UNICO" ):SetOptional( .t. )
	oModel:SetRelation( "NN7UNICO", { { "NN7_FILIAL", "xFilial( 'NN7' )" }, { "NN7_CODCTR", "NJR_CODCTR" } }, NN7->( IndexKey( 1 ) ) )
	oModel:GetModel( "NN7UNICO" ):SetFldNoCopy( Oga280NCopy( oModel:GetModel( "NN7UNICO" ) ) ) // Na função Copiar nao copia os campos de retornados em array   

	oModel:AddGrid( "NKHUNICO", "NJRUNICO", oStruNKH, , , , , )
	oModel:GetModel( "NKHUNICO" ):SetDescription( STR0025 ) //"Dados dos Impostos"
	oModel:GetModel( "NKHUNICO" ):SetUniqueLine( { "NKH_ITEM" } )
	oModel:GetModel( "NKHUNICO" ):SetNoDelete( .t. )
	oModel:GetModel( "NKHUNICO" ):SetNoInsert( .t. )
	oModel:GetModel( "NKHUNICO" ):SetOptional( .t. )
	oModel:SetRelation( "NKHUNICO", { { "NKH_FILIAL", "xFilial( 'NKH' )" }, { "NKH_CODCTR", "NJR_CODCTR" } }, NKH->( IndexKey( 1 ) ) )
	oModel:GetModel( "NKHUNICO" ):SetFldNoCopy( Oga280NCopy( oModel:GetModel( "NKHUNICO" ) ) ) // Na função Copiar nao copia os campos de retornados em array

	oModel:AddGrid( "NNYUNICO", "NJRUNICO",oStruNNY,{|oModelGrid, nLine,cAction,cField,xVrNovo,xVrAnt|ValLnDLT(oModelGrid, nLine, cAction, cField,xVrNovo,xVrAnt)} , , , { | oGrid | ValPosNNY( oGrid ) }, {|oGrid, lCopy| OGA280CpGr(oGrid, lCopy)})
	oModel:GetModel( "NNYUNICO" ):SetDescription( STR0026 ) //"Dados do Intervalo de Cadência"
	oModel:GetModel( "NNYUNICO" ):SetUniqueLine( { "NNY_ITEM" } )
	oModel:GetModel( "NNYUNICO" ):SetOptional( .t. ) // .f. )
	oModel:SetRelation( "NNYUNICO", { { "NNY_FILIAL", "xFilial( 'NNY' )" }, { "NNY_CODCTR", "NJR_CODCTR" } }, NNY->( IndexKey( 1 ) ) )
	oModel:GetModel( "NNYUNICO" ):SetFldNoCopy( Oga280NCopy( oModel:GetModel( "NNYUNICO" ) ) ) // Na função Copiar nao copia os campos de retornados em array

	oModel:AddGrid( "NNGUNICO", "NJRUNICO", oStruNNG, , , , { | oGrid | ValPosNNG( oGrid ) } ,  )
	oModel:GetModel( "NNGUNICO" ):SetDescription( STR0027 ) //"Dados das Cessões de Crédito"
	oModel:GetModel( "NNGUNICO" ):SetUniqueLine( { "NNG_ITEM" } )
	oModel:GetModel( "NNGUNICO" ):SetOptional( .t. )
	oModel:SetRelation( "NNGUNICO", { { "NNG_FILIAL", "xFilial( 'NNG' )" }, { "NNG_CODCTR", "NJR_CODCTR" } }, NNG->( IndexKey( 1 ) ) )
	oModel:GetModel( "NNGUNICO" ):SetFldNoCopy( Oga280NCopy( oModel:GetModel( "NNGUNICO" ) ) ) // Na função Copiar nao copia os campos de retornados em array

	oModel:AddGrid( "NNFUNICO", "NJRUNICO", oStruNNF, , , , { | oGrid | ValPosNNF( oGrid ) } ,  )
	oModel:GetModel( "NNFUNICO" ):SetDescription( STR0028 ) //"Dados dos Corretores"
	oModel:GetModel( "NNFUNICO" ):SetUniqueLine( { "NNF_ITEM" } )
	oModel:GetModel( "NNFUNICO" ):SetOptional( .t. )
	oModel:SetRelation( "NNFUNICO", { { "NNF_FILIAL", "xFilial( 'NNF' )" }, { "NNF_CODCTR", "NJR_CODCTR" } }, NNF->( IndexKey( 1 ) ) )
	oModel:GetModel( "NNFUNICO" ):SetFldNoCopy( Oga280NCopy( oModel:GetModel( "NNFUNICO" ) ) ) // Na função Copiar nao copia os campos de retornados em array

	oModel:AddGrid( "NKOUNICO", "NJRUNICO", oStruNKO, , , , /*{ | oGrid | ValPosNKO( oGrid ) }*/ )
	oModel:GetModel( "NKOUNICO" ):SetDescription( STR0074 ) //"Dados de Troca"
	oModel:GetModel( "NKOUNICO" ):SetUniqueLine( { "NKO_ITEM" } )
	oModel:GetModel( "NKOUNICO" ):SetOptional( .t. )
	oModel:GetModel( "NKOUNICO" ):SetOnlyQuery(.t.) //<<--Somente Consulta não Grava nada no Modelo, Os dados são gravado no OGA300 >>

	//--<< Desabilita o Grid para Insert,Delete e Update >>--   
	oModel:GetModel( "NKOUNICO" ):SetNoInsertLine( .t. )
	oModel:GetModel( "NKOUNICO" ):SetNoUpdateLine( .t. )
	oModel:GetModel( "NKOUNICO" ):SetNoDeleteLine( .t. )
	// A relacao do NKOUNICO ser feita na funcao inimodelo do setvldactivate, pq eh uma relação dianmica.
	///oModel:SetRelation( "NKOUNICO", aRelacNKO, NKO->( IndexKey( 1 ) ) )
	oModel:SetVldActivate(	{ | oModel | VldActveMd( oModel,	oModel:GetOperation() ) } )
	oModel:SetActivate( 	{ | oMod   | ActivateMD( oMod,		oModel:GetOperation() ) } )

Return( oModel )


/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina

@param:     Nil
@return:    oView - View do modelo de dados
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA280 - Contratos
*/
Static Function ViewDef()
	Local oStruNJR  := FWFormStruct( 2, "NJR" )
	Local oStruNN7  := FWFormStruct( 2, "NN7" )
	Local oStruNKH  := FWFormStruct( 2, "NKH" )
	Local oStruNNY  := FWFormStruct( 2, "NNY" )
	Local oStruNNG  := FWFormStruct( 2, "NNG" )
	Local oStruNNF  := FWFormStruct( 2, "NNF" )
	Local oStruNKO  := FWFormStruct( 2, "NKO" )
	Local oModel    := FWLoadModel( "OGA280" )
	Local lAgoClas  := SuperGetMV("MV_AGOCLAS",.F.,.F.) //PARAMETRO SE HABILITA CONTROLE FISICO/FISCAL
	Local lGeraPrevF:= SuperGetMV( "MV_AGRO001", .f., .f. )

	oView           := FWFormView():New()

	If __lLib1220 //__lLib1220 - proteção fonte SLC
		oStruNNY  := FWFormStruct( 2, "NNY" , { |x| !ALLTRIM(x) $ 'NNY_MEMBAR'})
	else
		oStruNNY  := FWFormStruct( 2, "NNY" )
	endIf

	oStruNJR:RemoveField( "NJR_TIPO"   )
	oStruNJR:RemoveField( "NJR_CARENC" )
	oStruNJR:RemoveField( "NJR_PERIOD" )
	oStruNJR:RemoveField( "NJR_PERQUE" )
	oStruNJR:RemoveField( "NJR_DTULTC" )
	oStruNJR:RemoveField( "NJR_QTDRET" )
	oStruNJR:RemoveField( "NJR_SLDTOT" )
	oStruNJR:RemoveField( "NJR_CODTSE" )
	oStruNJR:RemoveField( "NJR_DESTSE" )
	oStruNJR:RemoveField( "NJR_QTDQUE" )
	oStruNJR:RemoveField( "NJR_TESQTE" )
	oStruNJR:RemoveField( "NJR_TESRSI" )
        
	If __lLib1220 //__lLib1220 - proteção fonte SLC
		oStruNJR:RemoveField( "NJR_TIPMER" )
		oStruNJR:RemoveField( "NJR_CONDPA" )
		oStruNJR:RemoveField( "NJR_DESCPA" )
		oStruNJR:RemoveField( "NJR_VIA" )
		oStruNJR:RemoveField( "NJR_DESVIA" )
		oStruNJR:RemoveField( "NJR_INCOTE" )
		oStruNJR:RemoveField( "NJR_DESINC" )
	endIf	
	
	
	If !lAgoClas
		oStruNJR:RemoveField( "NJR_CLASSP" )
	EndIf

	oStruNN7:RemoveField( "NN7_CODCTR" )
	oStruNKH:RemoveField( "NKH_CODCTR" )
	oStruNNY:RemoveField( "NNY_CODCTR" )
	oStruNNG:RemoveField( "NNG_CODCTR" )
	oStruNNF:RemoveField( "NNF_CODCTR" )

	oStruNKO:RemoveField( "NKO_TRCNUM" )

	oView:SetModel( oModel )
	oView:AddField( "VIEW_NJR", oStruNJR, "NJRUNICO" )
	oView:AddGrid( "VIEW_NN7", oStruNN7, "NN7UNICO" )
	oView:AddGrid( "VIEW_NKH", oStruNKH, "NKHUNICO" )
	oView:AddGrid( "VIEW_NNY", oStruNNY, "NNYUNICO" )
	oView:AddGrid( "VIEW_NNG", oStruNNG, "NNGUNICO" )
	oView:AddGrid( "VIEW_NNF", oStruNNF, "NNFUNICO" )
	oView:AddGrid( "VIEW_NKO", oStruNKO, "NKOUNICO" )
	oView:SetViewProperty('VIEW_NKO' , 'ONLYVIEW' )

	oView:AddIncrementField( "VIEW_NN7", "NN7_ITEM" )
	oView:AddIncrementField( "VIEW_NN7", "NN7_PARCEL" )
	oView:AddIncrementField( "VIEW_NKH", "NKH_ITEM" )
	oView:AddIncrementField( "VIEW_NNY", "NNY_ITEM" )
	oView:AddIncrementField( "VIEW_NNG", "NNG_ITEM" )
	oView:AddIncrementField( "VIEW_NNF", "NNF_ITEM" )
	oView:AddIncrementField( "VIEW_NKO", "NKO_ITEM" )

	oView:CreateHorizontalBox( "SUPERIOR" , 60 )
	oView:CreateHorizontalBox( "INFERIOR" , 40 )

	oView:CreateFolder( "GRADES", "INFERIOR")
	oView:AddSheet( "GRADES", "PASTA01", OemToAnsi( STR0029) ) //"Financeiro"
	oView:AddSheet( "GRADES", "PASTA02", OemToAnsi( STR0030) ) //"Impostos"
	oView:AddSheet( "GRADES", "PASTA03", OemToAnsi( STR0031) ) //"Cadência"
	oView:AddSheet( "GRADES", "PASTA04", OemToAnsi( STR0032) ) //"Cessão de Crédito"
	oView:AddSheet( "GRADES", "PASTA05", OemToAnsi( STR0033) ) //"Corretoras"
	oView:AddSheet( "GRADES", "PASTA06", OemToAnsi( STR0082) ) //"Troca"

	oView:CreateHorizontalBox( "PASTA_NN7", 100, , , "GRADES", "PASTA01" )
	oView:CreateHorizontalBox( "PASTA_NKH", 100, , , "GRADES", "PASTA02" )
	oView:CreateHorizontalBox( "PASTA_NNY", 100, , , "GRADES", "PASTA03" )
	oView:CreateHorizontalBox( "PASTA_NNG", 100, , , "GRADES", "PASTA04" )
	oView:CreateHorizontalBox( "PASTA_NNF", 100, , , "GRADES", "PASTA05" )
	oView:CreateHorizontalBox( "PASTA_NKO", 100, , , "GRADES", "PASTA06" )

	oView:SetOwnerView( "VIEW_NJR", "SUPERIOR" )
	oView:SetOwnerView( "VIEW_NN7", "PASTA_NN7" )
	oView:SetOwnerView( "VIEW_NKH", "PASTA_NKH" )
	oView:SetOwnerView( "VIEW_NNY", "PASTA_NNY" )
	oView:SetOwnerView( "VIEW_NNG", "PASTA_NNG" )
	oView:SetOwnerView( "VIEW_NNF", "PASTA_NNF" )
	oView:SetOwnerView( "VIEW_NKO", "PASTA_NKO" )

	oView:EnableTitleView( "VIEW_NJR" )
	oView:EnableTitleView( "VIEW_NN7" )
	oView:EnableTitleView( "VIEW_NKH" )
	oView:EnableTitleView( "VIEW_NNY" )
	oView:EnableTitleView( "VIEW_NNG" )
	oView:EnableTitleView( "VIEW_NNF" )
	oView:EnableTitleView( "VIEW_NKO" )

	//--                    Adicionando Grupos na view                      --//
	oStruNJR:AddGroup( 'GRUPOA', '', '', 1 )
	oStruNJR:AddGroup( 'GRUPOB', Chr(09), '', 2 )
	oStruNJR:AddGroup( 'GRUPOC', Chr(09), '', 3 )
	oStruNJR:AddGroup( 'GRUPOD', Chr(09), '', 4 )
	oStruNJR:AddGroup( 'GRUPOE', '', '', 5 )

	//-- Atribuindo Todos os Campos ao Grupo D (campos que fica em outras abas) --//
	oStruNJR:SetProperty( '*' , MVC_VIEW_GROUP_NUMBER, 'GRUPOE' )

	//-- Atribuindo os campos ao Grupo A--//
	oStruNJR:SetProperty( 'NJR_CODCTR' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_ULTALT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_DESCRI' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_DATA'    , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_CODENT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_LOJENT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_NOMENT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_NLJENT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_CODTER' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_LOJTER' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_NOMTER' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_NLJTER' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )

	//-- Atribuindo os campos ao Grupo B --//
	oStruNJR:SetProperty( 'NJR_CODSAF' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJR:SetProperty( 'NJR_TALHAO' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJR:SetProperty( 'NJR_CODPRO' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJR:SetProperty( 'NJR_DESPRO' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJR:SetProperty( 'NJR_TABELA' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )

	//-- Atribuindo os campos ao Grupo C --//
	oStruNJR:SetProperty( 'NJR_OPETRI' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_OPEFUT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_CODOPE' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_CODRPC' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_OPEFIS' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_TESEST' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_TESFIN' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_TIPEMB' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_MSGNFS' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_OBSADT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_ITVDAP' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJR:SetProperty( 'NJR_TRANSF' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )

	//-- Atribuindo os campos ao Grupo D --//
	oStruNJR:SetProperty( 'NJR_MODELO' , MVC_VIEW_GROUP_NUMBER, 'GRUPOD' )
	oStruNJR:SetProperty( 'NJR_MODBAS' , MVC_VIEW_GROUP_NUMBER, 'GRUPOD' )
	oStruNJR:SetProperty( 'NJR_STSASS' , MVC_VIEW_GROUP_NUMBER, 'GRUPOD' )
	oStruNJR:SetProperty( 'NJR_STSFIS' , MVC_VIEW_GROUP_NUMBER, 'GRUPOD' )
	oStruNJR:SetProperty( 'NJR_STSFIN' , MVC_VIEW_GROUP_NUMBER, 'GRUPOD' )
	oStruNJR:SetProperty( 'NJR_STSEST' , MVC_VIEW_GROUP_NUMBER, 'GRUPOD' )
	oStruNJR:SetProperty( 'NJR_STATUS' , MVC_VIEW_GROUP_NUMBER, 'GRUPOD' )

	oView:AddUserButton(STR0090 ,'',{|oView| OGA280Prc(oView,MODEL_OPERATION_INSERT)})  //"Composição de Preços"
	oView:AddUserButton(STR0106 ,'',{|| OGC003( FwFldGet( "NJR_CODCTR" ) ) } )          //"Romaneios"

	oView:SetCloseOnOk( {||.t.} )

Return( oView )

/** {Protheus.doc} Og280VdTb
Função que valida o campo da tabela de descontos utilizada no contrato

@param:     oFields - Field da tabela NJ0
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA280 - Contratos
*/
Function Og280VdTb()
	Local aAreaAtu  := GetArea()
	Local lRetorno  := .T.
	Local oModel    := FWModelActive()
	Local oModelNJR := oModel:GetModel("NJRUNICO")
	Local cTabela   := oModelNJR:GetValue( "NJR_TABELA" )
	Local cCodPro   := oModelNJR:GetValue( "NJR_CODPRO" )
	Local cGrupo    := ""

	IF ! Empty(cTabela)
		dbSelectArea( "NNI" )
		dbSetOrder( 1 )
		If dbSeek( xFilial( "NNI" ) + cTabela ) .AND. .NOT. AGRTPALGOD(cCodPro)
			//para o campo de cod. do produto preenchido
			If !Empty(NNI->( NNI_CODPRO ))      
				If NNI->( NNI_CODPRO ) <> cCodPro
					Help( , , STR0034, , STR0035, 1, 0 ) //"AJUDA"###"Tabela nao cadastrada para este produto."
					lRetorno := .f.
				Else
					If ( NNI->( NNI_DATINI ) > dDataBase .Or. NNI->( NNI_DATFIM ) < dDataBase )
						Help( , , STR0034, , STR0036, 1, 0 ) //"AJUDA"###"Tabela fora da validade."
						lRetorno := .f.
					EndIf
				EndIf
				//para o campo de cod. do produto vazio
			ElseIf Empty(NNI->( NNI_CODPRO ))
				//verifica na tabela de produto pelo grupo se o grupo é existente
				//se grupo não existir apresenta mensagem para informar o grupo         
				If AGRIFDBSEEK("SB1",cCodPro,1,.F.)
					cGrupo := SB1->( B1_GRUPO )
					If NNI->( NNI_PRODGR ) <> cGrupo
						AGRHELPNC(STR0110,STR0111,STR0034) //"Produto não faz parte do grupo informado."##"Favor informar um produto do grupo."##"AJUDA"
						lRetorno := .F.
					ElseIf ( NNI->( NNI_DATINI ) > dDataBase .Or. NNI->( NNI_DATFIM ) < dDataBase )
						Help( , , STR0034, , STR0036, 1, 0 ) //"AJUDA"###"Tabela fora da validade."
						lRetorno := .f.
					EndIf
				EndIf
			EndIf
		ElseIf .NOT. AGRTPALGOD(cCodPro)
			Help( , , STR0034, , STR0037, 1, 0 ) //"AJUDA"###"Tabela nao cadastrada."
			lRetorno := .f.
		EndIf
	EndIF

	RestArea (AAreaAtu )
Return( lRetorno )


/** {Protheus.doc} ValTABELA
Função que valida o campo da tabela de descontos utilizada no contrato

@param:     oFields - Field da tabela NJ0
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA280 - Contratos
*/
Static Function ValCpoFis( oField )
	Local oModel        := oField:GetModel()
	Local oGrdNKH       := oModel:GetModel( "NKHUNICO" )
	Local cItem         := ""
	Local nLinha        := oGrdNKH:Length()
	Local nCount        := 0
	Local nX            := 0

	dbSelectArea( "NJ0" )
	dbSetOrder( 1 )
	dbSeek( xFilial( "NJ0" ) + oField:GetValue( "NJR_CODENT" ) + oField:GetValue( "NJR_LOJENT" ) )

	dbSelectArea( "SA2" )
	dbSetOrder( 1 )
	dbSeek( xFilial( "SA2" ) + NJ0->( NJ0_CODFOR ) + NJ0->( NJ0_LOJFOR ) )

	cTipo       := "E"
	cCliFor     := NJ0->NJ0_CODFOR
	cLojaCF     := NJ0->NJ0_LOJFOR
	cTipoCF     := "F"

	cCodPro     := oField:GetValue( "NJR_CODPRO" )
	cQtdPro     := oField:GetValue( "NJR_QTDINI" )
	If cPaisLoc == "PAR" .Or. cPaisLoc == "ARG"
		cVlrUni     := oField:GetValue( "NJR_VLRBAS" )
	Else
		cVlrUni     := oField:GetValue( "NJR_VLRUNI" )
	EndIf
	cVlrTot     := oField:GetValue( "NJR_VLRTOT" )
	If .Not. Empty( oField:GetValue( "NJR_TESEST" ) )
		cTes    := oField:GetValue( "NJR_TESEST" )
	Else
		cTes    := oField:GetValue( "NJR_TESFIN" )
	EndIf

	aRetorno    := OGC001F( cTipo, "N", cCliFor, cLojaCF, cTipoCF, cCodPro, cQtdPro, cVlrUni, cVlrTot, cTes )[1]

	If Len( aRetorno ) > 1

		oGrdNKH:SetNoInsert( .f. )
		oGrdNKH:SetNoDelete( .f. )

		For nX := 2 to Len( aRetorno )

			nCount++
			cItem := StrZero( nCount, TamSX3( "NKH_ITEM" )[1] )
			If nCount > nLinha
				oGrdNKH:AddLine()
			Else
				oGrdNKH:GoLine( nCount )
				If oGrdNKH:IsDeleted()
					oGrdNKH:UnDeleteLine()
				EndIf
			EndIf
			oGrdNKH:SetValue( "NKH_ITEM"  , cItem )
			oGrdNKH:SetValue( "NKH_CODIMP", aRetorno[nX, 1] )
			oGrdNKH:SetValue( "NKH_DESIMP", aRetorno[nX, 2] )
			oGrdNKH:SetValue( "NKH_VLRBAS", aRetorno[nX, 3] )
			oGrdNKH:SetValue( "NKH_VLRALQ", aRetorno[nX, 4] )
			oGrdNKH:SetValue( "NKH_VLRIMP", aRetorno[nX, 5] )

		Next nX

		oGrdNKH:SetNoInsert( .t. )
		oGrdNKH:SetNoDelete( .t. )

	EndIf

Return( .t. )

/** {Protheus.doc} ValNNYDATINI
Valida o campo NNY_DATINI e automaticamente preenche NNY_DATFIM

@param:     oField 
@return:    lRetorno - verdadeiro ou falso
@author:    Marlon Richard Trettin
@since:     18/11/2014
@Uso:       OGA280
*/
Static Function ValNNYDATINI( oFldNNY )
	Local lRetorno  := .T.

	If Empty(oFldNNY:GetValue( "NNY_DATFIM" ))
		oFldNNY:SetValue( "NNY_DATFIM", oFldNNY:GetValue( "NNY_DATINI" ) )
	EndIf

Return( lRetorno )

/** {Protheus.doc} ValPosNN7
Função que valida o gride de dados após a perda do foco ou a confirmação do modelo

@param:     oGride - Gride do modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015   Refeito 07/07/2016  Inácio Luiz Kolling
@Uso:       OGA280 - Contratos
*/
Static Function ValPosNN7( oGride )
	If lGeraPrevF .And. FWFLDGET("NJR_MODELO") <> "3" .And. Empty(AGRSOMACOLSM(oGride,{"NN7_VALOR"})) 
		If !lGeraPrevF
			Help(,,STR0034,,STR0109,1,0) //"AJUDA"###"É necessário informar ao menos uma quantia no item dos Titulos do Contrato!"
			Return .f.
		Else
			return .T.
		EndIf
	EndIf
Return .t.

/** {Protheus.doc} ValPosNNY
Função que valida o gride de dados após a perda do foco ou a confirmação do modelo

@param:     oGride - Gride do modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015 / Refeito 07/07/2016 /  Inácio Luiz Kolling / Implementado no OGA280 25/10/2017
@Uso:       OGA280 e OGA290 - Contratos
*/

Static Function ValPosNNY( oGride )
	Local oModel	  := FwModelActive()
	Local nSomaTot 	  := AGRSOMACOLSM(oGride,{"NNY_QTDINT"})
	Local lRetor      := IIF (__lLib1220 , OGA260CADEN(oModel) , .T.)
	Local nLinha      := 0
	Local nX          := 0

	
	If __lLib1220 //__lLib1220 - proteção fonte SLC
	
		/*Validação de datas*/
		nLinha := oGride:GetLine()
		For nX := 1 to oGride:Length()
			oGride:GoLine( nX )

			if .not. OGA290VTKP( oGride:GetValue('NNY_DTLTKP'),  oGride:GetValue('NNY_DATINI'), "NNY_DTLTKP")
				Return .f.
			endif

			if .not. OGA290VTKP( oGride:GetValue('NNY_DTLFIX'),  oGride:GetValue('NNY_DATINI'), "NNY_DTLFIX")
				Return .f.
			endif

			If oGride:GetValue("NNY_DATINI") > oGride:GetValue("NNY_DATFIM") // Validação de data inicial e final da cadênncia
				Help("", 1, "OGA290CAD00001") // # Data Inicial informada na cadência é superior a Data Final.
				Return .F.
			EndIf

		Next nX
		oGride:GoLine( nLinha )
	
	else
		If FWFLDGET("NJR_MODELO") = "3" .And. Empty(nSomaTot)
			Return .t.
		EndIf	

		If oModel:GetValue( "NJRUNICO", "NJR_QTDCTR" ) <> nSomaTot
			Help( , , STR0034, , STR0042, 1, 0, ) 	//"AJUDA"###"A soma da quantidade nos itens de Cadência do Contrato esta divergente do Contrato!"
			Return .f.
		EndIf
	endIf
	
	
	
Return lRetor


/** {Protheus.doc} ValPosNNG
Função que valida o gride de dados após a perda do foco ou a confirmação do modelo

@param:     oGride - Gride do modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015     Refeito 07/07/2016   Inácio Luiz Kolling
@Uso:       OGA280 - Contratos
*/
Static Function ValPosNNG( oGride )
	Local oModel	  := FwModelActive()
	Local nQtdTot  := oModel:GetValue("NJRUNICO","NJR_QTDCTR")
	Local nVlrTot  := oModel:GetValue("NJRUNICO","NJR_VLRTOT")
	Local vVetSoma := AGRSOMACOLSM(oGride,{"NNG_QTDCSS","NNG_VLRCSS"})
	Local nSomaQtd := vVetSoma[1]
	Local nSomaVlr := vVetSoma[2]

	If FWFLDGET("NJR_MODELO") = "3" .And. Empty(nSomaQtd) .And. Empty(nSomaVlr)
		Return .t.
	EndIf	
	If nSomaQtd > nQtdTot .Or. nSomaVlr > nVlrTot
		Help(,,STR0034,,STR0043,1,0) //"AJUDA"###"As quantidades e valores da Cessão não podem ser maiores que do Contrato!"
		Return .f.
	EndIf
Return .t.

/** {Protheus.doc} ValPosNNF
Função que valida o gride de dados após a perda do foco ou a confirmação do modelo

@param:     oGride - Gride do modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Jose Leite de Barros Neto
@since:     12/07/2013
@Uso:       OGA280 - Contratos
*/
Static Function ValPosNNF( oGride )
	Local lRetorno  := .t.
	//  Local oModel    := FwModelActive()
	Local nLinha    := 0
	Local nX        := 0
	Local cCorretora:= ""
	Local cCorretor := ""

	nLinha := oGride:GetLine()
	For nX := 1 to oGride:Length()
		oGride:GoLine( nX )
		If .Not. oGride:IsDeleted()
			cCorretora  := oGride:GetValue( "NNF_CODENT" )
			cCorretor   := oGride:GetValue( "NNF_CDCORR" )
			If Empty(cCorretora) .And. .Not. Empty(cCorretor)
				lRetorno := .F.
			ElseIf .Not. Empty(cCorretora) .And. Empty(cCorretor)
				lRetorno := .F.
			EndIf

		EndIf
	Next nX
	oGride:GoLine( nLinha )

	If .Not. lRetorno
		Help( , , STR0034, , STR0044, 1, 0 ) //"AJUDA"###"Verifique se o Codigo da corretora e codigo do corretor foram preenchidos!"
	EndIf

Return( lRetorno )


/** {Protheus.doc} VldActveMd
Função que valida a inicialização do modelo de dados

@param:     oModel - Modelo de dados
@param:     nOperation - Opcao escolhida pelo usuario no menu (incluir/alterar/excluir)
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA280 - Contratos
*/
Static Function VldActveMd( oModel, nOperation )
	Local lRetorno  := .t.
	Local nQtdPre   := NJR->( NJR_AUTENT ) + NJR->( NJR_AUTSAI )

	//--Montando a Relacao entre o Ctr.Compra e os Itens do Acordo de Troca ( Relacao dinamica )--
	aRelacNKO:={}
	cNKO_TRCNUM := fGetTrcNum( )
	IF Empty(cNKO_TRCNUM)
		cNKO_TRCNUM := '0'
	EndIF

	aAdd(ArelacNKO,{ "NKO_FILIAL", "fwxFilial( 'NKO' )"     } )
	aAdd(ArelacNKO,{ "NKO_TRCNUM", "'"+ cNKO_TRCNum + "'"      } )
	oModel:SetRelation( "NKOUNICO", aRelacNKO, NKO->( IndexKey( 1 ) ) )
	//--Montando a Relacao entre o Ctr.Compra e os Itens do Acordo de Troca--    

	// Validação de assinatura do ctrato
	IF nOperation == MODEL_OPERATION_UPDATE .and. lRetorno
		/* Permite alterar o indice qdo ainda não tiver qtidade fisica entregue */
		if (cPaisLoc != "PAR" .and. cPaisLoc != "ARG") //dekalpar
			oModel:GetModel("NJRUNICO"):GetStruct():SetProperty( 'NJR_CODIDX' , MODEL_FIELD_WHEN, {|| NJR->NJR_QTEFCO == 0 } )       
		EndIf //dekalpar
		
		If NJR->NJR_STSASS == 'F'
			Help( ,, STR0034,, STR0099, 1, 0 )  //"AJUDA"###"Não é possivel excluir este contrato, pois ja foi confirmado ou esta em execução. Este contrato somente pode ser -Finalizado- ou - Encerrado-."
			lRetorno := .f.
		EndIF
	EndIF

	If nOperation == MODEL_OPERATION_DELETE .and. lRetorno
		If NJR->( NJR_STATUS ) <> "P" .Or. nQtdPre > 0
			Help( ,, STR0034,, STR0045, 1, 0 ) //"AJUDA"###"Não é possivel excluir este contrato, pois ja foi confirmado ou esta em execução. Este contrato somente pode ser -Finalizado- ou - Cancelado-."
			lRetorno := .f.
		EndIf
	EndIf

Return( lRetorno )

/** {Protheus.doc} /** {Protheus.doc} ActivateMD
Função executada logo apos ativar o modelo de dados

@param:     oModel - Modelo de dados
@param:     nOperation - Opcao escolhida pelo usuario no menu (incluir/alterar/excluir)
@author:    Emerson Coelho
@since:     02/08/16
@Uso:       OGA280 - Contratos
*/
Static Function ActivateMD( oModel, nOperation )
	Local oView			:= FwViewActive()

	//IF nOperation == MODEL_OPERATION_UPDATE
	// Tratamento para Contratos Automaticos ( Nao permite Alterar a Cadencia , Nao Mostra Aba Financeiro )
	IF NJR->NJR_MODELO == '3'	// Contrato Automatico
		// --- Para Os Ctratos de Compra que são Automaticos a Cadencia /  Financeiro não pode ser alterado
		oModel:GetModel( "NNYUNICO" ):SetNoInsertLine( .t. )
		oModel:GetModel( "NNYUNICO" ):SetNoUpdateLine( .t. )
		oModel:GetModel( "NNYUNICO" ):SetNoDeleteLine( .t. )

		If oView != NIL    // Para os Contratos de Compra do tipo automatico 
			oView:HideFolder('GRADES', FLDPREVFIN ,2) 		// Retira a Folder do Financeiro
		EndIF
	EndIF
	// Fim Tratamento para Contratos Automaticos
	If __lLib1220 //__lLib1220 - proteção fonte SLC

		//Validação edição de Prev. Entrega Novo Negócio.
		if (!empty(NJR->NJR_CODNGC) .and. !empty(NJR->NJR_VERSAO)) //verifica se tem cod negocio
			//Não permite insert/delete
			oModel:GetModel( "NNYUNICO" ):SetNoInsertLine( .t. )
			oModel:GetModel( "NNYUNICO" ):SetNoDeleteLine( .t. )
		endif
		
	endIf
Return( .t. )


/** {Protheus.doc} PreModelo
Função que valida o modelo de dados após a confirmação

@param:     oModel - Modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos de Venda
*/
Static Function PreModelo( oModel )
	Local lRetorno      := .t.
	Local nOperation    := oModel:GetOperation()
	Local cStatus       := oModel:GetValue( "NJRUNICO", "NJR_STATUS" )

	If nOperation == MODEL_OPERATION_UPDATE

		If cStatus $ "E|F"
			Help( , , STR0034, , STR0046, 1, 0 ) //"AJUDA"###"Contrato ja foi Finalizado ou Cancelado! não pode ser alterado."
			lRetorno := .f.
		EndIf

	EndIf

Return( lRetorno )


/** {Protheus.doc} PosModelo
Função que valida o modelo de dados após a confirmação

@param:     oModel - Modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos de Venda
*/
Static Function PosModelo( oModel )
	Local nOperation    := oModel:GetOperation()
	Local cCodEnt       := oModel:GetValue( "NJRUNICO", "NJR_CODENT" )
	Local cLojEnt       := oModel:GetValue( "NJRUNICO", "NJR_LOJENT" )
	Local cTipo         := oModel:GetValue( "NJRUNICO", "NJR_TIPO" )
	Local cSafra        := oModel:GetValue( "NJRUNICO", "NJR_CODSAF" )
	Local cProd         := oModel:GetValue( "NJRUNICO", "NJR_CODPRO" )
	Local aRetblock  	:= {}
	Local cProblema     := ''
	Local cSolucao      := ''
	Local lContinua     := .t.
	
	If nOperation == MODEL_OPERATION_INSERT 
		//Função para não permitir dois contratos com a mesma entidade e safra [OGA390]
		lContinua := OGA390B(xFilial("NJR"), cCodEnt, cLojEnt, cSafra, cProd, cTipo)		
	EndIf

	If lContinua .AND. nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE
		//Função para validar entidade 
		lContinua := OGA280ENT( cCodEnt, cLojEnt) 

		If lContinua
			lContinua := ValPosNN7( oModel:Getmodel( "NN7UNICO") )
		EndIf

		If lContinua .And. !OGA260CADEN(oModel)
			Return .F.
		EndIf 	
	EndIf

	//** Acrescentado Emerson **//
	If nOperation == MODEL_OPERATION_DELETE //-- Verificando se está tentando excluir um Ctrato vinculado a um Acordo de Troca --//
		IF !Empty( fGetTrcNum() ) //--Verifica se existe acordo de troca relacionada a este Ctrato de Cpra --//
			Help( , , STR0034, , STR0107, 1, 0 ) //"AJUDA"###"'Contrato não pode ser excluido pois faz parte de um acordo de troca'
			lContinua := .F.
		EndIf
	EndIF
	
	If ExistBlock ("OG280PREGV")
		aRetblock := ExecBlock ("OG280PREGV", .F., .F.)
		lContinua := aRetblock[1]
		cProblema := aRetblock[2]
		cSolucao  := aRetblock[3]
		If ! lContinua 
			oModel:SetErrorMessage( , , oModel:GetId() , "", "", cProblema,cSolucao, "", "")	
		EndIf
	EndIf

Return( lContinua )


/** {Protheus.doc} GrvModelo
Função que grava o modelo de dados após a confirmação

@param:     oModel - Modelo de dados
@return:    .t. - sempre verdadeiro
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA280 - Contratos
*/
Static Function GrvModelo( oModel )
	Local nOperation    := oModel:GetOperation()
	Local cModelo       := oModel:GetValue( "NJRUNICO", "NJR_MODELO" )
	Local cTipFix       := oModel:GetValue( "NJRUNICO", "NJR_TIPFIX")
	Local oModelNJR     := oModel:GetModel( "NJRUNICO" )
	Local cNegocio      := ""
	Local cVersao       := ""
	Local lRet          := .T.
	
	//proteção de fonte
	if oModel:GetModelStruct("NJRUNICO")[3]:OFORMMODELSTRUCT:HasField("NJR_CODNGC")
		cNegocio  	:= oModel:GetValue( "NJRUNICO", "NJR_CODNGC" )
		cVersao   	:= oModel:GetValue( "NJRUNICO", "NJR_VERSAO" )
	endif

	// Gravar Histórico Automaticamente
	If nOperation == MODEL_OPERATION_INSERT
		AGRGRAVAHIS(,,,,{"NJR",xFilial("NJR")+oModelNJR:Getvalue('NJR_CODCTR'),"3",STR0011}) //Incluir
	elseIf nOperation == MODEL_OPERATION_UPDATE
		AGRGRAVAHIS(,,,,{"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"4",STR0012}) //Alterar
		lDelTitFin(NJR->NJR_CODCTR,NJR->NJR_CODENT,NJR->NJR_LOJENT)//exclui as previsões 
	elseIf nOperation == MODEL_OPERATION_DELETE
		AGRGRAVAHIS(,,,,{"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"5",STR0017}) //Excluir
		lDelTitFin(NJR->NJR_CODCTR,NJR->NJR_CODENT,NJR->NJR_LOJENT)//exclui as previsões 
	Endif

	If nOperation == MODEL_OPERATION_UPDATE
		//Altera Status do Troca para pendente(OGA300)
		If FindFunction('StatusNKT')
			StatusNKT('01')
		Endif
		If cModelo == "1"
			oModel:SetValue( "NJRUNICO", "NJR_MODELO", "2" )
		EndIf
		If cModelo == "2"
			oModel:SetValue( "NJRUNICO", "NJR_STATUS", "P" )
		EndIf
	EndIf

	If nOperation == MODEL_OPERATION_INSERT .Or. ( nOperation == MODEL_OPERATION_UPDATE .And. oModelNJR:Getvalue('NJR_STATUS')=='P' )

		oModelNJR:LOADVALUE('NJR_QSLFCO', oModelNJR:Getvalue('NJR_QTDCTR') - oModelNJR:Getvalue('NJR_QTEFCO') + oModelNJR:Getvalue('NJR_QTSFCO') )
		oModelNJR:LOADVALUE('NJR_SLDFIS', oModelNJR:Getvalue('NJR_QTDCTR') - oModelNJR:Getvalue('NJR_QTEFIS') + oModelNJR:Getvalue('NJR_QTSFIS') )		


	EndIf


	//--<< Inicio Tratamento Composição de Preço >>--
	If empty(cNegocio) .and. empty(cVersao) //não se aplica a geração automática do contrato pela negociação (OGA700)
		IF ( nOperation == MODEL_OPERATION_INSERT .OR.  nOperation == MODEL_OPERATION_UPDATE )
			fGrvComPrc( aGrvNKA , nOperation ) //--<< Grava/Atualiza composição de preço >>--
		ElseIF ( nOperation == MODEL_OPERATION_DELETE )
			fDelComPrc() //--<< Deleta a Composição de Preço >>--
		EndIF
	EndIf
	//--<< Fim    Tratamento Composição de Preço >>--
		
	FWFormCommit( oModel )


	If ExistBlock( "OG331APG" )
		ExecBlock( "OG331APG", .f., .f. )
	EndIf

Return( lRet )


/** {Protheus.doc} OGA280C
Rotina para que confirmação do contrato para que o mesmo possa ser utilizado

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA280C( cAlias, nReg, nAcao )
	Local aAreaAtu      := GetArea()
	Local cStatus       := "A"
	Local nQtdAut       := 0
	Local lContinua     := .t.
	Local aFina050      := {}
	Local lRetorno    := .T.
	Local nValor        := 0
        Local cNegocio      := IIF (__lLib1220 , NJR->NJR_CODNGC, '') //suavizar //__lLib1220 - proteção fonte SLC
	Local cVersao       := IIF (__lLib1220 , NJR->NJR_VERSAO, '') //suavizar //__lLib1220 - proteção fonte SLC

	Private lMsErroAuto := .f.

	If cPaisLoc == "PAR" .Or. cPaisLoc == "ARG"
		nValor := NJR->NJR_VLRBAS
	Else
		nValor := NJR->NJR_VLRUNI
	EndIf

	If NJR->( NJR_MODELO ) = "1"
		Help( ,,STR0034,, STR0047, 1, 0 ) //"AJUDA"###"Pre-Contratos nao podem ser confirmados, altere para Contrato para depois confirmar."
	ElseIf .Not. nValor > 0 .and. (cPaisLoc == "BRA" .or. ((cPaisLoc == "PAR" .or. cPaisLoc == "ARG") .and. EMPTY(NJR->NJR_CODIDX))) .and. !(!empty(cNegocio) .and. !empty(cVersao) .and. NJR->NJR_TIPFIX == "2")  //*Dekalpar
		Help( ,,STR0034,, STR0096, 1, 0 ) //"AJUDA"###"Contrato nao pode ser confirmado.Valor unitario invalido. Informe composição de preços."		EndIf
	ElseIf .Not. vTotFinTit( NJR->( NJR_CODCTR ), NJR->( NJR_VLRTOT ))   //"A soma das quantias nos itens dos Titulos do Contrato esta divergente do Contrato!"
		lRetorno:= .f.
	Else
		If NJR->( NJR_MODELO ) $ "2|3" .And. NJR->( NJR_STATUS ) = "P"
			// Não permite confirmar se houver outro contrato Confirmado ou Iniciado com a mesma Entidade e Safra
			lRetorno := OGA390B(xFilial("NJR"), NJR->( NJR_CODENT ) , NJR->( NJR_LOJENT ) , NJR->( NJR_CODSAF ), NJR->( NJR_CODPRO ) , NJR->( NJR_TIPO ) )
			If lRetorno = .F.
				Return .F.
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ A ocorrencia 23 (ACS), verifica se o usuario poder  ou n„o   ³
			//³ efetuar substituicao de titulos provisorios.                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF  !ChkPsw( 23 ) 
				Help( ,,STR0034,, STR0125 , 1, 0 )	//"Contrato não confirmado! Usuário não possui acesso financeiro!"
				    Return .F. 
			EndIf

			//"Deseja realmente confirmar o contrato?"
			If AGRGRAVAHIS(STR0048,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"N") = 1
				BEGIN TRANSACTION
					NJ0->( dbSetOrder( 1 ) )
					NJ0->( dbSeek( xFilial( "NJ0" ) + NJR->( NJR_CODENT + NJR_LOJENT ) ) )

					/** Gera titulos provisórios no financeiro */
					cPrefixo    	:= PadR( "CTR", TamSX3( "E2_PREFIXO" )[1] )
					cNumero 	:= PadR( NJR->( NJR_CODCTR ), TamSX3( "E2_NUM" )[1] )
					cTipTit    	:= PadR( "PR", TamSX3( "E2_TIPO" )[1] )

					NN7->( dbSetOrder( 1 ) )
					NN7->( dbSeek( xFilial( "NN7" ) + NJR->( NJR_CODCTR ) ) )
					While .Not. NN7->( Eof() ) .And. NN7->( NN7_FILIAL ) = xFilial( "NN7" ) .And. NN7->( NN7_CODCTR ) = NJR->( NJR_CODCTR )
						//--verifica a entidade informada na NN7
						NJ0->( dbSetOrder( 1 ) )

						if	NJ0->( dbSeek( xFilial( "NJ0" ) + NN7->( NN7_CODFAV + NN7_LOJFAV ) ) )

							nVlrCrz := xMoeda( NN7->( NN7_VALOR ), NJR->( NJR_MOEDA  ), 1, dDataBase )

							aFina050 := {}
							aAdd( aFina050, { "E2_PREFIXO" , cPrefixo                   , Nil } )
							aAdd( aFina050, { "E2_NUM"     , cNumero                    , Nil } )
							aAdd( aFina050, { "E2_PARCELA" , NN7->( NN7_PARCEL )        , Nil } )
							aAdd( aFina050, { "E2_TIPO"    , cTipTit                    , Nil } )
							aAdd( aFina050, { "E2_FORNECE" , NJ0->( NJ0_CODFOR ) 		, Nil } )
							aAdd( aFina050, { "E2_LOJA"    , NJ0->( NJ0_LOJFOR ) 		, Nil } )
							aAdd( aFina050, { "E2_EMISSAO" , dDatabase                  , Nil } )
							aAdd( aFina050, { "E2_VENCTO"  , NN7->( NN7_DTVENC )        , Nil } )
							aAdd( aFina050, { "E2_VALOR"   , NN7->( NN7_VALOR  )        , Nil } )
							aAdd( aFina050, { "E2_MOEDA"   , NJR->( NJR_MOEDA  )        , Nil } )
							aAdd( aFina050, { "E2_VLCRUZ"  , nVlrCrz                    , Nil } )
							aAdd( aFina050, { "E2_HIST"    , STR0050                    , Nil } ) 	//"Tit. Prov. Ctr. Orig."
							aAdd( aFina050, { "E2_ORIGEM"  , "OGA280"                   , Nil } )

							If .Not. Empty(NN7->( NN7_NATURE ))
								aAdd( aFina050, { "E2_NATUREZ" , NN7->( NN7_NATURE )    , Nil } )
							EndIf
							If .Not. Empty(NN7->( NN7_CCD ))
								aAdd( aFina050, { "E2_CCD" , NN7->( NN7_CCD )          	, Nil } )
							EndIf

							If Val(GetVersao(.F.)) <= 11
								aAdd( aFina050, { "E2_CTROG"  , cNumero                 , Nil } )
								aAdd( aFina050, { "E2_CODSAF"  , NJR->( NJR_CODSAF )    , Nil } )
							EndIf

							MsExecAuto( { |x,y| Fina050( x, y ) }, aFina050, 3 )
							If lMsErroAuto
								MostraErro()
								lContinua := .f.
								Exit
							EndIf

						endif

						NN7->( dbSkip() )
					EndDo

					If lContinua
						// Atualiza as quantidades autorizadas do contrato
						OGX010QAut()

						//ATUALIZA O FINACEIRO
						If NJR->(NJR_QTEFCO) - NJR->(NJR_QTSFCO)  > 0
							OGA250ATUF(NJR->( NJR_CODCTR ) , NJR->(NJR_QTEFCO) - NJR->(NJR_QTSFCO) , "2")
						Endif                      
						MsgInfo( STR0051, STR0052 ) //"Contrato Confirmado com Sucesso!!!"###"Confirmação do Contrato"   

						//FUNÇÃO QUE ATUALIZA O STATUS DO ACORDO DE TROCA PARA PENDENTE(OGA300)
						If FindFunction('StatusNKT')
							StatusNKT('01')
						Endif

					Else               
						DisarmTransaction()  
					EndIf 
				END TRANSACTION
			EndIf
		Else
			Help( ,,STR0034,, STR0053, 1, 0 ) //"AJUDA"###"Este contrato ja foi confirmado..."
		EndIf
	EndIf

	RestArea( aAreaAtu )
Return( Nil )

/** {Protheus.doc} OGA280E
Rotina para utilizada para Cancelar o contrato para que o mesmo nao seja mais movimentado

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA280E( cAlias, nReg, nAcao )
	Local aAreaAtu          := GetArea()

	IF ValCancel() 
		Help(, , STR0034, , STR0113, 1, 0 )
		Return(nil)
	EndIf
	//Se NJR_STATUS for A=aberto , I=iniciado ou P=previsto
	If NJR->( NJR_STATUS ) $ "A|I|P"
		If NJR->( NJR_STATUS) == "P"
			Help( ,,STR0034,, STR0126, 1, 0 ) //"Ajuda"###"Contrato com status 'Previsto' não pode ser cancelado. Somente é permitido a operação de 'Excluir'.
			Return ( Nil )
		EndIf
		If !lGeraPrevF // Validação para anular mesmo sem ter gerado previsão

			If NJR->( NJR_QTEFIS ) = 0 .AND.  NJR->( NJR_QTSFIS )= 0
				//"Deseja realmente Cancelar este contrato?"
				If AGRGRAVAHIS(STR0054,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"E") = 1

					If RecLock( "NJR", .f. )
						NJR->( NJR_QTDCTR ) := NJR->( NJR_QTEFCO )
						NJR->( NJR_AUTENT ) := NJR->( NJR_QTEFCO )
						NJR->( NJR_AUTSAI ) := NJR->( NJR_QTSFCO )
						msUnLock()
					EndIf

					lDelTitFin(NJR->NJR_CODCTR,NJR->NJR_CODENT,NJR->NJR_LOJENT)//exclui as previsões    

					//////////////////////////
					// Atualiza qtdes do contrato e saldos
					//////////////////////////
					OGX010QTDS("E")             

					MsgInfo( STR0055, STR0056 ) //"Contrato Cancelado com Sucesso!!!"###"Cancelamento do Contrato"
				Endif
			Else
				Help( ,,STR0034,,STR0120, 1, 0 ) //"Ajuda"#### "Contrato nao pode ser Cancelado. Existe saldo de quantidades."
				Return( Nil )
			EndIf

		Else //Sem Previsão Financeira
			If AGRGRAVAHIS(STR0054,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"E") = 1

				If RecLock( "NJR", .f. )
					NJR->( NJR_QTDCTR ) := NJR->( NJR_QTEFCO )
					NJR->( NJR_AUTENT ) := NJR->( NJR_QTEFCO )
					NJR->( NJR_AUTSAI ) := NJR->( NJR_QTSFCO )
					msUnLock()
				EndIf

				lDelTitFin(NJR->NJR_CODCTR,NJR->NJR_CODENT,NJR->NJR_LOJENT)//exclui as previsões    

				//////////////////////////
				// Atualiza qtdes do contrato e saldos
				//////////////////////////
				OGX010QTDS("E")             

				//////////////////////////
				// Atualiza o status do troca vinculado para pendente.
				//////////////////////////
				If FindFunction('StatusNKT')
					StatusNKT("01")
				Endif

				MsgInfo( STR0055, STR0056 ) //"Contrato Cancelado com Sucesso!!!"###"Cancelamento do Contrato"
			Endif


			MsgInfo( STR0055, STR0056 ) //"Contrato Cancelado com Sucesso!!!"###"Cancelamento do Contrato"
		Endif //Sem Previsão Financeira

	Else
		Help( ,,STR0034,, STR0057, 1, 0 ) //"Ajuda"###"Este contrato não pode ser -Cancelado-, pois ja foi -Finalizado-..."
		Return( Nil )
	EndIf

	RestArea( aAreaAtu )
Return( Nil )


/** {Protheus.doc} OGA280F
Rotina para utilizada para finalizar os contrato para que o mesmo nao seja mais movimentado

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA280F( cAlias, nReg, nAcao )
	Local aAreaAtu  := GetArea()

	If NJR->( NJR_STSASS ) = "F" .And. NJR->( NJR_STSEST ) = "F" .And. NJR->( NJR_STSFIS ) = "F" .And. NJR->( NJR_STSFIN ) = "F" .And. NJR->( NJR_STATUS ) $ "I"
		//"Deseja realmente finalizar este contrato?"
		If AGRGRAVAHIS(STR0101,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"F") = 1
			If RecLock( "NJR", .f. )
				NJR->( NJR_STATUS ) := "F"
				msUnLock()
			EndIf           
			lDelTitFin(NJR->NJR_CODCTR,NJR->NJR_CODENT,NJR->NJR_LOJENT)//exclui as previsões  
			MsgInfo( STR0058, STR0059 ) //"Contrato Finalizado com Sucesso!!!"###"Finalizacao do Contrato"

			//Atualiza o status da troca para finalizado.(OGA300)
			If FindFunction('StatusNKT')
				StatusNKT('04')
			Endif
		EndIf
	Else
		If NJR->( NJR_STSASS ) != "F"
			Help( ,,STR0034,, STR0060, 1, 0 ) //"Ajuda"###"Este contrato não pode ser -Finalizado-, pois o Status Assinatura do Contrato consta como Aberto ."
			Return( Nil )
		Endif

		If NJR->( NJR_STSEST ) != "F"
			Help( ,,STR0034,, STR0061, 1, 0 ) //"Ajuda"###"Este contrato não pode ser -Finalizado-, pois o Status Estoque do Contrato consta como Aberto ."
			Return( Nil )
		Endif

		If NJR->( NJR_STSFIS ) != "F"
			Help( ,,STR0034,, STR0062, 1, 0 ) //"Ajuda"###"Este contrato não pode ser -Finalizado-, pois o Status Fiscal do Contrato consta como Aberto ."
			Return( Nil )
		Endif

		If NJR->( NJR_STSFIN ) != "F"
			Help( ,,STR0034,, STR0063, 1, 0 ) //"Ajuda"###"Este contrato não pode ser -Finalizado-, pois o Status Financeiro do Contrato consta como Aberto ."
			Return( Nil )
		Endif

		If NJR->( NJR_STATUS ) != "I"
			Help( ,,STR0034,, STR0064, 1, 0 ) //"Ajuda"###"Este contrato não pode ser -Finalizado-, pois ainda não foi -Iniciado- ."
			Return( Nil )
		Endif
	EndIf

	RestArea( aAreaAtu )
Return( Nil )



/** {Protheus.doc} OGA280R
Rotina para utilizada para reabrir o contrato para que o mesmo seja movimentado

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA280R( cAlias, nReg, nAcao )
	Local aAreaAtu  := GetArea()
	Local lRetorno    := .T.

	If NJR->( NJR_STATUS ) $ "FE"

		// Não permite reabrir se houver outro contrato Confirmado ou Iniciado com a mesma Entidade e Safra
		lRetorno := OGA390B(xFilial("NJR"), NJR->( NJR_CODENT ) , NJR->( NJR_LOJENT ) , NJR->( NJR_CODSAF ), NJR->( NJR_CODPRO ) , NJR->( NJR_TIPO ) )
		if lRetorno = .F.
			Return .F.
		endif

		BEGIN TRANSACTION    
			//"Deseja realmente reabrir este contrato?"
			If AGRGRAVAHIS(STR0065,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"B") = 1

				//////////////////////////
				// Atualiza quantidades do contrato de acordo com as aditações / supressões
				//////////////////////////
				OGA335AtuQtd()

				//////////////////////////
				// Atualiza qtdes do contrato e saldos
				//////////////////////////
				OGX010QTDS("P")

				//////////////////////////
				// Atualiza autorizações
				//////////////////////////
				OGX010QAut("P")

				MsgInfo( STR0066, STR0067 ) //"Contrato Reaberto com Sucesso!!!"###"Reabertura do Contrato"
			EndIf       
		END TRANSACTION
	Else
		Help( ,,STR0034,, STR0068, 1, 0 ) //"Ajuda"###"Este contrato não pode ser -Reaberto-, pois não esta -Fechado- ou -Cancelado-..."
		Return( Nil )
	EndIf

	RestArea( aAreaAtu )
Return( Nil )


/** {Protheus.doc} OGA280V
Rotina para validação do uso do contrato nos campos referentes ao mesmo

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA280V( cCodigo, lPermiss )
	Local lRetorno  := .t.
	Local aAreaAtu  := GetArea()

	If ValType( cCodigo ) == "U"
		cCodigo := &( ReadVar() )
	EndIf

	If ValType( lPermiss ) == "U" .Or. ValType( lPermiss ) <> "L"
		lPermiss := .f.
	EndIf

	dbSelectArea( "NJR" )
	dbSetOrder( 1 )
	If dbSeek( xFilial( "NJR" ) + cCodigo )

		/** se o pre-contrato estiver previsto, e nao for permitido utiliza-lo */
		If NJR->( NJR_MODELO ) = "1" .And. NJR->( NJR_STATUS ) = "P" .And. .Not. lPermiss
			Help( , , STR0034, , STR0069, 1, 0 ) //"AJUDA"###"Nao é permitido o uso de -Pre-Contrato"
			lRetorno := .f.
		EndIf

		/** se o contrato estiver previsto, finalizado ou Cancelado nao permite utiliza-lo */
		If NJR->( NJR_MODELO ) = "2" .And. NJR->( NJR_STATUS ) $ "PFE"
			Help( , , STR0034, , STR0070, 1, 0 ) //"AJUDA"###"Status do contrato nao permite movimentacao."
			lRetorno := .f.
		EndIf

	Else
		Help( , , STR0034, , STR0071, 1, 0 ) //"AJUDA"###"Contrato nao localizado na base de dados."
		lRetorno := .f.
	EndIf

	RestArea( aAreaAtu )
Return( lRetorno )

/** {Protheus.doc} OG280VdEn
Função para gatilho de favorecido

@param:     Nil
@author:    Ana Laura Olegini
@since:     12/08/2014
@Uso:       SIGAAGR - Originação de Grãos
*/ 
Function OG280VdEn()
	Local aAreaAtu  := GetArea()
	Local lRetorno 	:= .T.
	Local oModel    := FwModelActive()
	Local oNJR 		:= oModel:GetModel("NJRUNICO")
	Local oNN7      := oModel:GetModel("NN7UNICO")

	Local cCodEntT  := oNJR:GetValue("NJR_CODENT")
	Local cLojEntT  := oNJR:GetValue("NJR_LOJENT")   

	Local nLinha    := 0
	Local nX        := 0

	//Acessa a tabela de Entidade - para verificar se possiu favorecido
	//Contrato de Compra/Arm. Em 3º = o Favorecido é o Fornecedor.
	NJ0->( dbSelectArea("NJ0") )
	NJ0->( dbSetOrder( 1 ) )
	If NJ0->( dbSeek( xFilial( "NJ0" ) + cCodEntT + cLojEntT ) )   
		If .NOT. Empty(NJ0->NJ0_CODFOR)	    
			nLinha := oNN7:GetLine()
			For nX := 1 to oNN7:Length()
				oNN7:GoLine( nX )
				If .Not. oNN7:IsDeleted()       
					oModel:LoadValue( "NN7UNICO", "NN7_CODFAV", NJ0->NJ0_CODENT )
					oModel:LoadValue( "NN7UNICO", "NN7_LOJFAV", NJ0->NJ0_LOJENT )
					oModel:LoadValue( "NN7UNICO", "NN7_NOMFAV", NJ0->NJ0_NOME   )	//Posicione( "SA2", 1, xFilial( "SA2" ) + NJ0->( NJ0_CODFOR + NJ0_LOJFOR ), "A2_NOME" ) )
					oModel:LoadValue( "NN7UNICO", "NN7_NLJFAV", NJ0->NJ0_NOMLOJ )	//Posicione( "SA2", 1, xFilial( "SA2" ) + NJ0->( NJ0_CODFOR + NJ0_LOJFOR ), "A2_NREDUZ" ) )
				EndIf
			Next nX
			oNN7:GoLine( nLinha )
		Else 
			Help(,,STR0034,,STR0118+cCodEntT+" - "+cLojEntT,1,0) 	//"AJUDA"#"Favorecido não localizado no cadastro de Entidades (NJ0): " 
			lRetorno := .F.    
		EndIf
	EndIf

	RestArea (aAreaAtu)
Return( lRetorno )

/** {Protheus.doc} OGA280TAA
Função para gatilho de total

@param:     Nil
@author:    Ana Laura Olegini
@since:     12/08/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Static Function OGA280TAA(oField)

	Local lRetorno  := .T.
	Local oModel        := FwModelActive()

	Local nTotal        := oField:GetValue( "NJR_VLRTOT" )

	oModel:LoadValue( "NN7UNICO", "NN7_VALOR", nTotal )
Return ( lRetorno )


/** {Protheus.doc} oGa280GTOP
Rotina de Gatilho PARA NJR_TESEST utilizado no NJR_OPEFIS
Busca a Tes baseado na TesInteligente.
@param:     Nil
@author:    Emerson Coelho
@since:     02/10/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Function oGa280GTOP()
	Local aArea     := GetArea()
	Local aAreaNJ0  := NJ0->(GetArea())
	Local cNJR_TIPO := M->NJR_TIPO
	Local cNJR_TESEST   := CriaVar("NJR_TESEST" , .F.)

	Local cCodCli           := Posicione("NJ0", 1, xFilial('NJ0')+M->(NJR_CODENT+NJR_LOJENT),'NJ0_CODCLI')
	Local cLojCli           := Posicione("NJ0", 1, xFilial('NJ0')+M->(NJR_CODENT+NJR_LOJENT),'NJ0_LOJCLI')

	Local cCodFor           := Posicione("NJ0", 1, xFilial('NJ0')+M->(NJR_CODENT+NJR_LOJENT),'NJ0_CODFOR')
	Local cLojFor           := Posicione("NJ0", 1, xFilial('NJ0')+M->(NJR_CODENT+NJR_LOJENT),'NJ0_LOJFOR')


	IF cNJR_TIPO$"1/3"
		cNJR_TESEST :=MaTesInt(1,TRIM(M->NJR_OPEFIS),cCODFOR   ,cLojFor  ,'F',M->NJR_CODPRO)
	ElseIF cNJR_TIPO$"2/4"
		cNJR_TESEST     := MaTesInt(2,M->NJR_OPEFIS,cCodcli   ,cLojCli ,'C',M->NJR_CODPRO)
	EndIF
	RestArea(aArea)
	RestArea(aAreaNJ0)

Return( cNJR_TESEST )


/** {Protheus.doc} oGa280PRC
Rotina para Chamada da função de composicao de precos OGA420
@param:     Nil
@author:    Emerson Coelho
@since:     02/10/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA280Prc()
	Local oModel     	:= FWModelActive()
	Local nOperation    := oModel:GetOperation()			//1-View / 3-Insert / 4-Update / 5-Delete / 6-Only Update
	Local oGridNNY  	:= oModel:GetModel( "NNYUNICO" )
	Local oGridNN7  	:= oModel:GetModel( "NN7UNICO" )
	Local aCompPrc  	:= aGrvNKA
	Local cNk7Aplica    := 'C' //Compra
	Local cNjrCodCtr    := oModel:GetValue( "NJRUNICO", "NJR_CODCTR" )
	Local cNjrUmPrc  	:= oModel:GetValue( "NJRUNICO", "NJR_UMPRC" )
	Local cNjrUm1Pro    := oModel:GetValue( "NJRUNICO", "NJR_UM1PRO" )
	Local cProduto  	:= oModel:GetValue( "NJRUNICO", "NJR_CODPRO" )	
	Local cTipoFx       := ''
	Local dDtFixa   	:= dDatabase
	Local nNjrMoeda 	:= oModel:GetValue( "NJRUNICO", "NJR_MOEDA" )
	Local nQtfixar      := oModel:GetValue( "NJRUNICO", "NJR_QTDINI" )	
	Local nLinha        := 0
	Local nNN7Linha		:= 0
	Local nPos			:= 0
	Local nX       		:= 0
	Local nY			:= 0
	Local nCount		:= 0
	Local lTemCmpPrc    := .f.
	Local lEditar   	:= IF(nOperation == MODEL_OPERATION_INSERT .or. nOperation == MODEL_OPERATION_UPDATE,.T., .F. )
	Local cNegocio  	:= ""
	Local cVersao   	:= ""
	Local lAdd          := .F.
	Local lGeraPrev     := .F.

	//proteção de fonte
	if oModel:GetModelStruct("NJRUNICO")[3]:OFORMMODELSTRUCT:HasField("NJR_CODNGC")
		cNegocio  	:= oModel:GetValue( "NJRUNICO", "NJR_CODNGC" )
		cVersao   	:= oModel:GetValue( "NJRUNICO", "NJR_VERSAO" )
	endif

	if !empty(cNegocio) .and. !empty(cVersao)   //new method
		OGC050(FwxFilial("NJR"),cNjrCodCtr) //chama somente em visualização
	else //old method
		//-- Quando Inclusão
		IF nOperation == MODEL_OPERATION_INSERT
			cTipoFx     := IIF( AllTrim( oModel:GetValue( "NJRUNICO", 'NJR_TIPFIX' )) == '1' , '1' , '0' )  //--<< njr_tipfix (1=Fixo;2=A Fixar),cTipoFix (1=Previsto,2=Firme)
		Else
			cTipoFx     := IIF( AllTrim( NJR->NJR_TIPFIX ) == '1' , '1' , '0' )  							//--<< njr_tipfix (1=Fixo;2=A Fixar),cTipoFix (1=Previsto,2=Firme)
		EndIF
	
		// --<< Verifica se existe a Fixação >>--
		dbSelectArea("NN8")
		NN8->( dbSetOrder(2) )  //Contrato + Tipo + Item Fix
		If NN8->(dbSeek(xFilial("NN8") + cNjrCodCtr + cTipoFx))
			lTemCmpPrc  := .T.
			dDtFixa     := NN8->NN8_DATA
			dDEntrIni   := NN8->NN8_DATINI
			dDEntrFim   := NN8->NN8_DATFIN
			IF Len(aGrvNKA)== 0
				aCompPrc := OGA420NKAR( cNjrCodCtr , NN8->NN8_ITEMFX ) 	//--<< Le a NKA e Recebe Retorno do Array com os Dados >>--
			EndIF
			//Se FOR Firme e Possuir Entregas lEditar = falso
			IF NJR->NJR_TIPFIX == '1' .AND. NN8->NN8_QTDENT > 0
				lEditar := .F.
			EndIf
		EndIF
		
		If NJR->(ColumnPos("NJR_DATREF")) > 0 
			If !Empty(oModel:GetValue( "NJRUNICO", "NJR_DATREF" )) 
		   		dDtfixa := oModel:GetValue( "NJRUNICO", "NJR_DATREF" )
		   	EndIF
		EndIf
	
		IF !lTemCmpPrc  													//--<< Ainda não existe Composição de preço >>--
			dDEntrIni := CTOD('//')
			dDEntrFim := CTOD('//')
			nLinha := oGridNNY:GetLine()
			For nX := 1 to oGridNNY:Length()
				oGridNNY:GoLine( nX )
				If .Not. oGridNNY:IsDeleted()
					If cPaisLoc == "PAR"
						IF dDEntrIni == CTOD('//') .or. oGridNNY:GetValue( "NNY_DATINI" ) < dDEntrIni
							dDEntrIni := NJR->NJR_DATREF
						EndIF
						IF dDEntrFim == CTOD('//') .or. oGridNNY:GetValue( "NNY_DATFIM" ) > dDEntrFim
							dDEntrFim := NJR->NJR_DATREF
						EndIF
					Else
						IF dDEntrIni == CTOD('//') .or. oGridNNY:GetValue( "NNY_DATINI" ) < dDEntrIni
							dDEntrIni := oGridNNY:GetValue( "NNY_DATINI" )
						EndIF
						IF dDEntrFim == CTOD('//') .or. oGridNNY:GetValue( "NNY_DATFIM" ) > dDEntrFim
							dDEntrFim := oGridNNY:GetValue( "NNY_DATFIM" )
						EndIF
					EndIf
				EndIF
			Next nX
			oGridNNY:GoLine( nLinha )
	
			//Validar se os Campos que são necessarios Para Chamar a função não estão Vazio
			Do Case
				Case Empty( cProduto  )
				Help( , , STR0034, , STR0085 , 1, 0 ) //"AJUDA"###"Informe produto para o Contrato"
				Return (.f.)
				Case Empty( dDEntrIni )
				Help( , , STR0034, , STR0086, 1, 0 ) //"AJUDA"###"Informe Cadencia para o Contrato"
				Return (.f.)
				Case Empty( dDEntrFim )
				Help( , , STR0034, , STR0086, 1, 0 ) //"AJUDA"###"Informe Cadencia para o Contrato"
				Return (.f.)
				Case nQtfixar == 0
				Help( , , STR0034, , STR0087, 1, 0 ) //"AJUDA"###"Informe Qtidade para o Contrato"
				Return (.f.)
				Case Empty( cNjrUm1Pro )
				Help( , , STR0034, , STR0088, 1, 0 ) //"AJUDA"###"Informe Unidade de medida para o Contrato"
				Return (.f.)
				Case Empty( nNjrMoeda  )
				Help( , , STR0034, , STR0089, 1, 0 ) //"AJUDA"###"Informe Moeda do Contrato"
				Return (.f.)
			EndCase
		EndIF
	
		aCompPrc := OGA420( cNjrCodCtr , cProduto , dDtfixa , dDEntrIni , dDEntrFim , nQtfixar , cNk7Aplica, cNjrUm1Pro,cNjrUmPrc,nNjrMoeda,aCompPrc , lEditar )
		aGrvNKA  := aCompPrc
		//--Se permite editar e array maior que zero [contem informações]
	IF lEditar .AND. Len(aCompPrc) > 0
		//-- Limpa toda a GRID 
		For nX := 1 to oGridNN7:Length()
			oGridNN7:GoLine( nX )
			If !oGridNN7:IsDeleted() .And. !Empty(oGridNN7:GetValue("NN7_CODCOM"))
				oGridNN7:DeleteLine()
			EndIf
			If !oGridNN7:IsDeleted()
				cItem	:= oGridNN7:GetValue( "NN7_ITEM" )
				cParc 	:= oGridNN7:GetValue( "NN7_PARCEL" )
			EndIf
		Next nX

		nCount++
		oModel:SetValue( "NN7UNICO", "NN7_ITEM"		, StrZero( nCount, TamSX3("NN7_ITEM")[1]) 	)	
		oModel:SetValue( "NN7UNICO", "NN7_PARCEL"	, StrZero( nCount, TamSX3("NN7_PARCEL")[1])	)
			IF Len ( aCompPrc ) > 0 //--<< Encontro onde está o total no Array  >>--
				nPosTotal := aSCAN( aCompPrc, {|aCompPrc| aCompPrc[07] == "3" })
				IF nPosTotal > 0
					//--<< Atualiza NJR_VLRUNI com o Dado que veio da Composição de preço >>-- 
					oModel:LoadValue( "NJRUNICO", "NJR_VLRUNI", aCompPrc[nPosTotal,11] )        //--<< Pula todas as Validações >>--
					IF cTipoFx == "1" 															//--<< Se for Fixo , Tenho que Atualizar o Vr. do NJRVLRBAS >>-
						oModel:SetValue( "NJRUNICO", "NJR_VLRBAS", aCompPrc[nPosTotal,11] )
					EndIF
	
					//--<< Calc. Vr Total de acordo com as unidades de medidas (Produto e Contrato)
					//--<< Utilizar NJR_QTDCTR para considerar os aditivo caso houver    
				If cPaisLoc == "PAR" .Or. cPaisLoc == "ARG"  
					nVrTotal:= Round(oModel:GetValue( "NJRUNICO", "NJR_QTDCTR" ) * AGRX003(cProduto, oModel:GetValue( "NJRUNICO", "NJR_UMPRC" ), oModel:GetValue( "NJRUNICO", "NJR_VLRBAS" ),  5), TamSX3('NJR_VLRTOT')[2])
				Else
					nVrTotal:= Round(oModel:GetValue( "NJRUNICO", "NJR_QTDCTR" ) * AGRX003(cProduto, oModel:GetValue( "NJRUNICO", "NJR_UMPRC" ), oModel:GetValue( "NJRUNICO", "NJR_VLRUNI" ), 10), TamSX3('NJR_VLRTOT')[2])
				EndIf
					oModel:LoadValue( "NJRUNICO", "NJR_VLRTOT", nVrTotal )  	//--<< Pula todas as Validações >>--
	
					//Parametro MV_AGRO001 = .F. --> gera a previsão financeira 
					If !lGeraPrevF
						oModel:LoadValue( "NN7UNICO", "NN7_VALOR", nVrTotal )     	//--<< Atualiza o Total no Grid do financeiro >>---
					Else 
						//não gera a previsão financeira
						Return .T.					
					EndIf
				EndIF
			EndIF
			If MSGYESNO(STR0131, STR0013) //Confirma a geração de informação de componentes de preço? Confirmar

			//--INSERIR LINHA COMPONENTES - JATOBA - RETIRAR COMENTARIO
			For nPos := 1 TO Len(aCompPrc)				

				If aCompPrc[nPos][16] <> 0
					DbSelectArea("NK7")		//Tabela de Componentes de Preço
					DbSetOrder(1)			//NK7_FILIAL+NK7_CODCOM
					If DbSeek(xFilial("NK7") + aCompPrc[nPos][3] )
						If ColumnPos("NK7_GERFIN") > 0 .and. NK7->NK7_GERFIN $ "2|4"
							lGeraPrev := .T.
						Else
							lGeraPrev := .F.
						EndIf
					Else
						lGeraPrev := .T.
					EndIf
						
					If lGeraPrev// Gera Previsão Financeira quando posicionar na NK7 e para o componente "TOTAL = Bolsa - Componentes"
						If lAdd//Inicializa .F. para não sobrescrever a primeira linha do Grid.
							oModel:GetModel('NN7UNICO'):AddLine()
							cItem := StrZero(oModel:GetModel('NN7UNICO'):Length(), TamSX3( "NN7_ITEM" )[1])   
							cParc := StrZero(oModel:GetModel('NN7UNICO'):Length(), TamSX3( "NN7_PARCEL" )[1])   
						EndIf
						lAdd:= .T.
						
						nValCom := aCompPrc[nPos][16]*nQtfixar		//Vlr unitário do componente * quantidade inicial
	
						oModel:SetValue( "NN7UNICO", "NN7_ITEM"		, cItem)				
						oModel:SetValue( "NN7UNICO", "NN7_CODCOM"	, aCompPrc[nPos][3])
						oModel:SetValue( "NN7UNICO", "NN7_ITMCOM"	, aCompPrc[nPos][4])
						oModel:SetValue( "NN7UNICO", "NN7_PARCEL"	, cParc)
						oModel:SetValue( "NN7UNICO", "NN7_DTVENC"	, dDatabase)
						oModel:SetValue( "NN7UNICO", "NN7_VALOR" 	, nValCom)
						oModel:LoadValue( "NN7UNICO", "NN7_CODFAV" 	, NJ0->NJ0_CODFOR)//Favorecido para compra é o Fornecedor
						oModel:LoadValue( "NN7UNICO", "NN7_LOJFAV" 	, NJ0->NJ0_LOJENT)

					EndIf
				EndIf
			Next nPos			
		EndIf

		//--Função para gatilho de favorecido
		OG280VdEn()
	EndIF

	//--Posiciona na primeira linha da GRID
	oModel:GetModel('NN7UNICO'):GoLine(1)
	endif
Return

/** {Protheus.doc} fGrvComPrc
Rotina para gravar a Composicao de Preco apartir do Array AgRVNKA
@param:     AcompPrc ( Array com Itens da Composição de Preço ) , nOperation se é Insercao ou alteração
@author:    Emerson Coelho
@since:     02/10/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Static Function fGrvComPrc( aCompPRC , nOperation)
	Local oModel        := FWModelActive()
	Local cNjrCodCtr    := oModel:GetValue( "NJRUNICO", "NJR_CODCTR" )
	Local cTipoFx       :=''
	Local cItemFx       :=''
	Local dDtFixa       := dDatabase
	Local nQtfixar      := oModel:GetValue( "NJRUNICO", "NJR_QTDINI" )
	Local nNjrMoeda     := oModel:GetValue( "NJRUNICO", "NJR_MOEDA" )
	Local lRet          := .f.
	Local cAliasQry     := GetNextAlias()
	Local cMsg          :=''
	Local lMudouFix     := IF(! NJR->NJR_TIPFIX = oModel:GetValue( "NJRUNICO","NJR_TIPFIX" ),.T.,.F. ) //--<< Indica que mudou o tipo de Fixação no Contrato >>--
	Local lTemNN8       := .f. //---<< Indica que já existe composição de precos gravada para o Contrato >>--
	Local lTemComPrc    := IF(Len ( aCompPRC ) == 0 ,.f.,.t.) //--<< Indica que foi na Rotina de composição de preco e tme Algo para Gravar >>-
	Local nPosTotal     := 0
	Local nNN8_VLRUNI   := 0

	////emeLocal nNN8_VALuni    := 0
	////emeLocal nNN8_vLrTot    := 0
	////emeLocal nNN8_vAlTot    := 0

	IF lMudouFix //--<< o Q Esta Gravado não é mais igual ao que está na Tela >>--
		cTipoFx     := IIF( AllTrim( NJR->NJR_TIPFIX ) == '1' , '1' , '0' )                 //--<< njr_tipfix (1=Fixo;2=A Fixar),cTipoFix (1=Previsto,2=Firme)
	Else
		cTipoFx     := IIF( AllTrim( oModel:GetValue( "NJRUNICO", 'NJR_TIPFIX' )) == '1' , '1' , '0' )  //--<< njr_tipfix (1=Fixo;2=A Fixar),cTipoFix (1=Previsto,2=Firme)
	EndIF

	dbSelectArea("NN8")
	NN8->( dbSetOrder(2) )  //Contrato + Tipo + Item Fix
	If NN8->(DbSeek(xFilial("NN8") + cNjrCodCtr + cTipoFx  ))
		dDtFixa         := NN8->NN8_DATA
		dDEntrIni       := NN8->NN8_DATINI
		dDEntrFim       := NN8->NN8_DATFIN
		cItemFx     := NN8->NN8_ITEMFX
		nNN8_VLRUNI := NN8->NN8_VLRUNI
		////eme     nNN8_VALuni := NN8->NN8_VALUNI
		////eme     nNN8_vLrTot := NN8->NN8_VLRTOT
		////eme     nNN8_vAlTot := NN8->NN8_VALTOT

		lTemNN8     := .t.
	EndIF
	
	If NJR->(ColumnPos("NJR_DATREF")) > 0	
		If !Empty(oModel:GetValue( "NJRUNICO", "NJR_DATREF" )) 
	   		dDtfixa := oModel:GetValue( "NJRUNICO", "NJR_DATREF" )
	   	EndIF
    EndIf

	IF lTemNN8 == .f. .and. lTemComPrc == .t. //--<< Indica que tenho que Gravar NKA Composição de Preço , Encontro o proximo nr. de Fixação >>--
		BeginSql Alias cAliasQry
		SELECT MAX(NN8_ITEMFX) as NN8_ITEMFX
		FROM %Table:NN8% NN8
		WHERE NN8.%notDel%
		AND NN8_FILIAL = %XFilial:NN8%
		AND NN8_CODCTR = %exp:cNjrCodCtr%
		EndSQL

		DbselectArea( cAliasQry )
		( cAliasQry )->( DbGoTop()  )
		If ( cAliasQry )->( !Eof() )
			If !Empty( AllTrim( ( cAliasQry )->NN8_ITEMFX ) )
				cItemFx := Soma1( ( cAliasQry )->NN8_ITEMFX )
			Else
				cItemFx := StrZero( 1, TamSX3( "NN8_ITEMFX" )[1] )
			EndIf
		Else
			cItemFx := StrZero( 1, TamSX3( "NN8_ITEMFX" )[1] )
		EndIf
		( cAliasQry )->( DbCloseArea() )
	EndIF


	IF (lTemComPrc == .t. ) .or. (lTemNN8 == .t. .and. lmudoufix == .t. ) // Se tiver Comp.Preço, ou Entao Se Tem Fixação e o tipo do Contrato foi Mudado
		If lTemComPrc //Indica q tem Composição de preço então pego os Vrs.Ini da Composição de Preço
			nPosTotal := aSCAN(aCompPRC, {|aCompPRC| aCompPRC[3] == "TOTAL" }) // Encontro o Valor unitario em 1a Um e 2aUM na composição de preços
			nNN8_VLRUNI := aCompPrc[ nPosTotal , 11]
			////emenNN8_VALuni := aCompPrc[ nPosTotal , 16]

			////emenNN8_vLrTot := Round( nNN8_VLRUNI * AGRX001(  FWFLDGET("NJR_UM1PRO" ), FWFLDGET("NJR_UMPRC"  ), nQtFixar ) ,2 )
			////emenNN8_vAlTot := Round( nNN8_VALUNI * AGRX001(  FWFLDGET("NJR_UM1PRO" ), FWFLDGET("NJR_UMPRC"  ), nQtFixar ) ,2 )

			AGRX001(  FWFLDGET("NJR_UM1PRO" ), FWFLDGET("NJR_UMPRC"  ), nQtFixar )
		EndIF


		BEGIN TRANSACTION

			If lMudouFix .and. (cPaisLoc == "PAR" .Or. cPaisLoc == "ARG")
				oGa420NKAD ( cNjrCodCtr , cItemFx ) //deleta a NKA para poder incluir os registros novos
			EndIf

			dbSelectArea("NN8")
			NN8->( dbSetOrder(1) )  //Contrato + Tipo + Item Fix
			lGrava:= NN8->(DbSeek(xFilial("NN8") + cNjrCodCtr + cItemFx  ))
			RecLock("NN8", !lGrava )
			NN8->NN8_FILIAL :=  fWxFilial("NN8")
			NN8->NN8_CODCTR := cNjrCodCtr
			NN8->NN8_ITEMFX :=  cItemFx
			NN8->NN8_TIPOFX :=  IIF( AllTrim( oModel:GetValue( "NJRUNICO", 'NJR_TIPFIX' )) == '1' , '1' , '0' )
			
			if NJR->(ColumnPos("NJR_DATREF")) > 0
				NN8->NN8_DATA   := oModel:GetValue( "NJRUNICO", "NJR_DATA" )
				NN8->NN8_DATREF := oModel:GetValue( "NJRUNICO", "NJR_DATREF" ) 
			else
				NN8->NN8_DATA   :=  dDtfixa
			Endif
			
			NN8->NN8_DATINI :=  dDEntrIni
			NN8->NN8_DATFIN :=  dDEntrFim
			NN8->NN8_QTDFIX :=  nQtfixar
			NN8->NN8_VlrUni := nNN8_VlrUni
			If TYPE( "NN8_DATREF" ) != "U" .AND. TYPE( "NJR_DATREF" ) != "U" //proteção de fonte   
				NN8->NN8_DATREF  := oModel:GetValue( "NJRUNICO", 'NJR_DATREF' )
				NN8->NN8_DATINI     :=  oModel:GetValue( "NJRUNICO", 'NJR_DATREF' )
				NN8->NN8_DATFIN     :=  oModel:GetValue( "NJRUNICO", 'NJR_DATREF' )
			EndIf

			NN8->NN8_MOEDA :=   nNjrMoeda

			NN8->NN8_STATUS     :='1'   //-<< Aberto >>--
			//*Dekalpar
			If cPaisLoc == "PAR" .Or. cPaisLoc == "ARG"  
				NN8->NN8_TIPO   := oModel:GetValue( "NJRUNICO", 'NJR_TIPO' )
				NN8->NN8_CTRFIX := oModel:GetValue( "NJRUNICO", 'NJR_TIPFIX' )
				NN8->NN8_CODENT := oModel:GetValue( "NJRUNICO", 'NJR_CODENT' )
				NN8->NN8_LOJENT := oModel:GetValue( "NJRUNICO", 'NJR_LOJENT' )
				NN8->NN8_NOMENT := oModel:GetValue( "NJRUNICO", 'NJR_NOMENT' )
				NN8->NN8_NLJENT := oModel:GetValue( "NJRUNICO", 'NJR_NLJENT' )
				NN8->NN8_CODPRO := oModel:GetValue( "NJRUNICO", 'NJR_CODPRO' )
				NN8->NN8_CODSAF := oModel:GetValue( "NJRUNICO", 'NJR_CODSAF' )
				NN8->NN8_UMPRC  := oModel:GetValue( "NJRUNICO", 'NJR_UMPRC' )
			EndIf

			// EnContra Vrs/Vrs.Liquidos Previstos ( retirando os Impostos tipo funrural etc...) --//
			cCodEnt := oModel:GetValue( "NJRUNICO", "NJR_CODENT" )
			cLjaEnt := oModel:GetValue( "NJRUNICO", "NJR_LOJENT" ) 
			cCodPro := oModel:GetValue( "NJRUNICO", "NJR_CODPRO" ) 
			cUM1Pro := oModel:GetValue( "NJRUNICO", "NJR_UM1PRO" ) 
			cUmPrc  := oModel:GetValue( "NJRUNICO", "NJR_UMPRC"  ) 
			cTes    := oModel:GetValue( "NJRUNICO", "NJR_TESEST" )
			cTpCtr  := oModel:GetValue( "NJRUNICO", "NJR_TIPO"   ) 
			//nQtdFix = nQtfixar
			//nVlrUNI = NN8_VLRUNI

			aVrSemImps := {}        // Conterá Campo e seu respectivo Vr. Campo  aVrSemImps{{'NN8_VALUNI', nValor}}
			aVrSemImps :=   OG430VrSFx(;
			/*Codigo da entidade */ cCodEnt,;
			/*Loja   da entidade */ cLjaEnt,;
			/*Codigo do produto  */ cCodPro,;
			/*Un.Medida Produto  */ cUM1Pro,;
			/*Un.Medida Preço    */ cUmPrc,;            
			/*TES                */ cTes,;
			/*Qtd a Fiscar       */ nQtfixar,;
			/*Valor un. na Um Prç*/ nNN8_VlrUni,;
			/*Moeda              */ nNJrMoeda,;
			/*Tp Ctrato (2 venda)*/ cTpCtr,;
			/*Data da fixacao)   */ dDtfixa,;
			/*Txa de conversão   */ NJR_TXMOED)


			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_TXMOED' })
			If nPosCpo > 0  
				NN8->NN8_TXMOED := aVrSemImps[ nPosCpo,2 ]
			EndIF

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VALUNI' })
			If nPosCpo > 0
				NN8->NN8_VALUNI :=  aVrSemImps[ nPosCpo,2 ]
			EndIF

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VALTOT' })
			If nPosCpo > 0
				NN8->NN8_VALTOT :=  aVrSemImps[ nPosCpo,2 ]
			EndIF

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VALLQT' })
			If nPosCpo > 0
				NN8->NN8_VALLQT :=  aVrSemImps[ nPosCpo,2 ] 
			EndIF                   

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VALLIQ' })
			If nPosCpo > 0
				NN8->NN8_VALLIQ :=  aVrSemImps[ nPosCpo,2 ]
			EndIF

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VLRTOT' })
			If nPosCpo > 0
				NN8->NN8_VLRTOT :=  aVrSemImps[ nPosCpo,2 ]
			EndIF

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VLRLQT' })
			If nPosCpo > 0
				NN8->NN8_VLRLQT:=   aVrSemImps[ nPosCpo,2 ]
			EndIF           

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VLRLIQ' })
			If nPosCpo > 0
				NN8->NN8_VLRLIQ :=  aVrSemImps[ nPosCpo,2 ]
			EndIF
			// FIM EnContra Vrs/Vrs.Liquidos Previstos ( retirando os Impostos tipo funrural etc...) --//

			NN8->( MsUnLock() )

			OGA420NKAW( aCompPRC, cItemFx )

		END TRANSACTION


		/*/Retirei o uso do modelo de dados devido a estar dando muito erro de validação na copia pois o marlon desenv. rotina baseando em q o contrato ja exista.
		Enquanto aqui no Oga280 chamo tenho que gravar nn8 para um ctrato que está sendo incluido ou seja ainda nao existe.

		oMdlNN8 := FWLoadModel( "OGA430F" )
		DO Case
		Case lTemNN8 == .t.
		oMdlNN8:SetOperation( MODEL_OPERATION_UPDATE )
		Case lTemNN8 == .f.
		oMdlNN8:SetOperation( MODEL_OPERATION_INSERT )
		EndCase

		oMdlNN8:Activate()
		oNN8 := oMdlNN8:GetModel( "NN8UNICO" )

		lRet:= ONN8:SetValue( "NN8_CODCTR",     cNjrCodCtr )
		lRet:= ONN8:SetValue( "NN8_ITEMFX", cItemFx )
		lret:= ONN8:SetValue( "NN8_TIPOFX", IIF( AllTrim( oModel:GetValue( "NJRUNICO", 'NJR_TIPFIX' )) == '1' , '1' , '0' ) )
		lret:= ONN8:SetValue( "NN8_DATA",       dDtfixa)
		lret:= ONN8:SetValue( "NN8_DATINI",     dDEntrIni)
		lret:= ONN8:SetValue( "NN8_DATFIN",     dDEntrFim)
		lret:= ONN8:SetValue( "NN8_QTDFIX", nQtfixar )
		lret:= ONN8:SetValue( "NN8_MOEDA",  nNjrMoeda)

		IF ! nNJrMoeda = 1
		lret:= ONN8:SetValue( "NN8_TXMOED",     xMoeda(1, nNJRMoeda ,1, dDtfixa ) )
		EndIF

		lret:= ONN8:SetValue( "NN8_STATUS",     '1'     ) //-<< Aberto >>--

		If (    lRet:=oMdlNN8:VldData() )
		IF (lRet) .and. lTemComPrc == .t.       //--<< Se a Validação da NN8 está ok , Verifica se precisa Gravar a NKA >>--
		OGA420NKAW( aCompPRC, cItemFx )     //--<< Grava Dados da NKA >>--
		EndIF
		oMdlNN8:CommitData()
		Else
		cMsg := oMdlNN8:GetErrorMessage()[3] + oMdlNN8:GetErrorMessage()[6]
		Help( ,, STR0034,,cMsg, 1, 0 ) //"Ajuda"
		EndIf

		oMdlNN8:DeActivate()
		/*/

	EndIF

	aGrvNKA := {} //--<< Limpa Array de Composição de Precos >>--
Return


/** {Protheus.doc} fDelComPrc
Rotina Que Deleta a Composição de Preço
@param:     Nil
@author:    Emerson Coelho
@since:     02/10/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Static Function fDelComPrc()
	Local oModel        := FWModelActive()
	Local cTipoFx       := IIF( AllTrim( oModel:GetValue( "NJRUNICO", 'NJR_TIPFIX' )) == '1' , '1' , '0' )  //--<< njr_tipfix (1=Fixo;2=A Fixar),cTipoFix (1=Previsto,2=Firme)
	Local cNjrCodCtr    := oModel:GetValue( "NJRUNICO", "NJR_CODCTR" )
	Local cItemFx       :=''
	Local lRet          :=.t.
	Local lDelNN8       :=.f.

	oMdlNN8 := FWLoadModel( "OGA430F" )
	dbSelectArea("NN8")
	NN8->( dbSetOrder(2) )  //Contrato + Tipo + Item Fix
	If NN8->(DbSeek(xFilial("NN8") + cNjrCodCtr + cTipoFx  ))
		dDtFixa     := NN8->NN8_DATA
		dDEntrIni   := NN8->NN8_DATINI
		dDEntrFim   := NN8->NN8_DATFIN
		cItemFx := NN8->NN8_ITEMFX
		oMdlNN8:SetOperation( MODEL_OPERATION_DELETE )
		lDelNN8 := .t.
	ENDIF
	
	If NJR->(ColumnPos("NJR_DATREF")) > 0	
		If !Empty(oModel:GetValue( "NJRUNICO", "NJR_DATREF" )) 
	   		dDtfixa := oModel:GetValue( "NJRUNICO", "NJR_DATREF" )
	   	EndIF
	EndIf

	IF lDelNN8
		oMdlNN8:Activate()

		If (    lRet:=oMdlNN8:VldData() )
			OGA420NKAD( cNjrCodCtr, cItemFx ) //--<< Exclui a NKA >>--

			oMdlNN8:CommitData()
		Else
			cMsg := oMdlNN8:GetErrorMessage()[6]
			Help( ,, STR0034,,cMsg, 1, 0 ) //"Ajuda"
		EndIf
		oMdlNN8:DeActivate()
	EndIF

	aGrvNKA := {} //--<< Limpa Array de Composição de Precos >>--
	Return
	******

/** {Protheus.doc} fValTipfix
Rotina para validação do Campo tipo de Fixação
@param:     Nil
@author:    Emerson Coelho
@since:     020/10/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Static Function fValTipfix( oField, nOpcao )
	Local oModel        := oField:GetModel()
	lOCAL oModelNJR 	:= oModel:GetModel( "NJRUNICO" )

	Local aSaveArea     := GetArea()
	Local aAreaNN8  	:= NN8->(GetArea())

	Local lRetorno      := .T.
	Local cTipoFx       := IIF( AllTrim( NJR->NJR_TIPFIX ) == '1' , '1' , '0' )  //--<< njr_tipfix (1=Fixo;2=A Fixar),cTipoFix (1=Previsto,2=Firme)
	Local cNjrCodCtr    := oModelNJR:GetValue( "NJR_CODCTR" )

	Local nOperation    := oModel:GetOperation()

	IF !NJR->NJR_TIPFIX = oModelNJR:GetValue( "NJR_TIPFIX" ) .and. nOperation == MODEL_OPERATION_UPDATE .AND. nOpcao == '1'
		DbSelectArea("NN8")
		NN8->( dbSetOrder(2) )  //Contrato + Tipo + Item Fix
		If NN8->(DbSeek(xFilial("NN8") + cNjrCodCtr + cTipoFx  ))
			Do Case
				Case NJR->NJR_TIPFIX == '1'
				Help( , , STR0034, , STR0083, 1, 0 ) //'Contrato já possui fixação de preços como Firme, mudando o tipo de fixação para A Fixar , a mesma será Gravada Como Prevista'
				Case NJR->NJR_TIPFIX == '2'
				Help( , , STR0034, , STR0084, 1, 0 ) //"AJUDA"###'Contrato já possui fixação de preços como Prevista, mudando o tipo de fixação para Fixo, a mesma será Gravada Como Firme'
			EndCase
		EndIF
	ElseIf nOpcao == '2'	//trata o WHEN do campo
		DbSelectArea("NN8")
		NN8->( dbSetOrder(2) )  //Contrato + Tipo + Item Fix
		If NN8->(DbSeek(xFilial("NN8") + cNjrCodCtr + cTipoFx  ))
			If NJR->NJR_TIPFIX == '1' .AND. NN8->NN8_QTDENT > 0
				lRetorno := .F.
			EndIf 
		EndIF

		//tratamento novo negócio
		if lRetorno
			lRetorno := OGA290NGCW()
		endif

	EndIF

	RestArea( aAreaNN8 )
	RestArea( aSaveArea )   
Return ( lRetorno )


/** {Protheus.doc} VaalCodPro
Função que Valida o produto, Verifica se é um Produto Valido e se o mesmo possui
UM. de Preço Cadastrada.
@param:   Produto
Retorno:  .t. ou .f. Indicando que o produto está ok. 
@author:    Emerson Coelho
@since:     02/10/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Static Function ValCodPro( oField )
	Local oModel        := oField:GetModel()
	lOCAL oModelNJR := oModel:GetModel( "NJRUNICO" )
	Local cProduto  := oField:GetValue( "NJR_CODPRO" )
	Local cTabela 	:= oField:GetValue( "NJR_TABELA" )
	Local cUmPreco  := AgrUmPrc ( cProduto )
	Local lRet          := .t.

	If __lLib1220 .and. AGRTPALGOD(cProduto) //__lLib1220 - proteção fonte SLC
		oModelNJR:LoadValue("NJR_TABELA" , "")
	EndIf


	IF ! ExistCpo('SB1', cProduto )
		Help( , , STR0034, , STR0093, 1, 0 ) //"AJUDA"###"Produto nao cadastrado."
		lRet :=.f.
	ElseIF Empty(cUmPreco)
		If __lLib1220 //__lLib1220 - proteção fonte SLC
			Help('',1,"OGA280UMPRC")  //"AJUDA"###"Produto nao possui UM.Preço."
		Else
			Help( , , STR0034, , STR0094, 1, 0 ) //"AJUDA"###"Produto nao possui UM.Preço."
		EndIf
		lRet := .f.
	ElseIf !Empty(cProduto) .and. !Empty(cTabela) // Validando o produto contra Tabela de Classif.
		lRet := OG280VDTB()
	EndIF

	If lRet
		oModelNJR:LoadValue( "NJR_UMPRC" , cUmPreco )
	Endif
Return( lRet )



/** {Protheus.doc} OGA280nCopy
Função Que pega todos os campos do modelo e retorna-os em array unidimensional

@param:     oModel      Objeto de Model do MVC
@return:    aFldNoCopy      := {,} // Array Com os Campos do modelo de dados passado
@author:    Emerson Coelho
@since:     14/11/2014
@Uso:       OGA280 - Contrato de compra
*/
Function OGA280nCopy( oModel )
	Local nX    := 1
	Local aFieldsAux        := oModel:GetStruct():aFields
	aFldNoCopy          := {}
	for nX:=1 to len( aFieldsAux ) Step 1
		aAdd(aFldNoCopy , aFieldsAux [nX , 3] )
	nExt
Return aFldNoCopy

/** {Protheus.doc} OGA280CpGr
Função para eliminar linhas do Grid na função cópia
@param:     oObj      - Grid do modelo de dados
            lCopia    - Informa se é função Cópia 
@return:    aLoadGrid - Array com os valores do objeto
@author:    Niara Caetano
@since:     06/10/2018
@Uso:       OGA280 - Contrato de Compra
*/
Static Function OGA280CpGr(oObj,lCopia) 
	Local aLoadGrid := {}
	Local nLgTam	:= 0
   	Local nX 		:= 0
	
	If lCopia 
		aLoadGrid := FormLoadGrid(oObj, .T.) // faz a carga de dados 
		nLgTam := Len(aLoadGrid)  
		
		For nX := 1 To Len(aLoadGrid)
			If nX > 1                        //se houver mais de uma linha na grid, elimina essas linhas				
				aDel(aLoadGrid, nLgTam)      //remove linha da grid
				aSize(aLoadGrid, --nLgTam)
			EndIf
		Next
	Else
		aLoadGrid := FormLoadGrid(oObj, .F.)
	EndIf
	
Return aLoadGrid


/*
+=================================================================================================+
| Função    : OGA280MV                                                                            |
| Descrição : Chamada da Amostra Avulsas pelo opção relacionadas ( OGA180 )                       |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 17/11/2014                                                                          |
+=================================================================================================+     
*/  
Function OGA280MV()
	OGA180(NJR->NJR_CODCTR)
Return

/** {Protheus.doc} OG280NNGVR()
_Função de gatilho para Trazer o Vr. NNG_VLRCSS(VALOR CADENCIA),
ao informar a Qtidade, a Rotina considera q Qtd. informada está na Um. do Ctrato Aba Quantidades
@param:     oModel - Modelo de dados
@return:    nRetorno - Valor Calculado
@author:    Emerson coelho
@since:     15/12/2014
@Uso:       OGA280-Contrato de Compra
*/
Function OG280NNGVR()
	Local nTotal := 0
	If cPaisLoc == "PAR" .Or. cPaisLoc == "ARG"
		nTotal:= FWFLDGET("NJR_VLRBAS" ) * AGRX001(  FWFLDGET("NJR_UM1PRO" ), FWFLDGET("NJR_UMPRC"), FWFLDGET("NNG_QTDCSS" ) )
	Else
		nTotal:= FWFLDGET("NJR_VLRUNI" ) * AGRX001(  FWFLDGET("NJR_UM1PRO" ), FWFLDGET("NJR_UMPRC"), FWFLDGET("NNG_QTDCSS" ) )
	EndIf
Return(nTotal)

/*
Function OG280NNGQT()
Local nQT   := 0
nVrUn   := Round(FWFLDGET("NJR_VLRUNI" ) / AGRX001(FWFLDGET("NJR_UMPRC"  ) ,FWFLDGET("NJR_UM1PRO" ), 1 ) , 2)
nQt := Round(FWFLDGET("NNG_VLRCSS" ) / nVrUn , 2 )
Return( nQt )
*/

/** {Protheus.doc} VNJRQTDINI
Função para gatilho Levando a Qtd. para a Cadencia NNY_QTDINT

@param:     Nil
@author:    Ana Laura Olegini
@since:     12/08/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Static Function VNJRQTDINI(oField)
	Local lRetorno  := .T.
	Local oModel        := FwModelActive()
	Local nQtd      := oField:GetValue( "NJR_QTDINI" )


	oModel:LoadValue( "NNYUNICO", "NNY_QTDINT", nQtd )

Return ( lRetorno )

/** {Protheus.doc} OGA280HIS
Descrição: Mostra em tela de Historico do contrato

@param:     Nil
@author:    Gilson Venturi
@since:     31/03/2015
@Uso:       OGA280 
*/
Function OGA280HIS()
	Local cChaveI := "NJR->("+Alltrim(AGRSEEKDIC("SIX","NJR1",1,"CHAVE"))+")"
	Local cChaveA := &(cChaveI)+Space(Len(NK9->NK9_CHAVE)-Len(&cChaveI))

	AGRHISTTABE("NJR",cChaveA)
Return

/** {Protheus.doc} fGetTrcNum
Descrição: Verifica se o Contrato de compra está relacionado a um acordo de Troca
e retorna o Nr. do acordo de troca para Caso Esteja 

@param:     Nil
@author:    Gilson Venturi
@since:     31/03/2015
@Uso:       OGA280 
*/

Static Function fGetTrcNum()

	Local cTrcNum := ''
	If AliasInDic("NKT") //-- Tabela ref. ao Processo de Troca --//
		dbSelectArea( "NKT" )
		NKT->( dbSetOrder( 2 ) ) //NKT_FILIAL+NKT_CODCTR
		If NKT->( dbSeek( fWxFilial( "NKT" ) + NJR->NJR_CODCTR ) )
			cTrcNum := NKT->NKT_TRCNUM
		EndIf
	EndIF

Return (cTrcNum)

/** {Protheus.doc} lDelTitFin
Descrição: Exclui Titulo Financeiro

@param:     Nil
@author:    Agroindustria
@since:     15/10/2015
@Uso:       OGA280 
*/
Static Function lDelTitFin(cCtrDoc, cCodEnt, cLojEnt)
	Local   cE2Parcel := ''
	Local   lContinua   := .t.

	Private lMsErroAuto := .f.


	NJ0->( dbSetOrder( 1 ) )
	NJ0->( dbSeek( xFilial( "NJ0" ) + cCodEnt + cLojEnt ) )

	/** Gera titulos provisórios no financeiro */
	cPrefixo    := PadR( "CTR", TamSX3( "E2_PREFIXO" )[1] )
	cNumero     := PadR( cCtrDoc, TamSX3( "E2_NUM" )[1] )
	cTipTit     := PadR( "PR", TamSX3( "E2_TIPO" )[1] )

	NN7->( dbSetOrder( 1 ) )
	NN7->( dbSeek( xFilial( "NN7" ) +cCtrDoc ) )

	While .Not. NN7->( Eof() ) .And. NN7->( NN7_FILIAL ) = xFilial( "NN7" ) .And. NN7->( NN7_CODCTR ) = cCtrDoc

		cE2Parcel := PadR(Alltrim(NN7->NN7_PARCEL), TamSX3( "E2_PARCELA" )[1] )

		/*Verifica a existencia de titulo**/
		dbSelectArea( "SE2" )
		dbSetOrder( 1 )
		//If dbSeek( xFilial( "SE2" ) + cPrefixo + cNumero + NN7->( NN7_PARCEL ) + cTipTit +  NJ0->( NJ0_CODFOR ) + NJ0->( NJ0_LOJFOR )  )
		If dbSeek( xFilial( "SE2" ) + cPrefixo + cNumero + cE2Parcel + cTipTit +  NJ0->( NJ0_CODFOR ) + NJ0->( NJ0_LOJFOR )  )
			aFina050 := {}

			aAdd( aFina050, { "E2_FILIAL" ,  SE2->E2_FILIAL             , Nil } )
			aAdd( aFina050, { "E2_PREFIXO" , SE2->E2_PREFIXO            , Nil } )
			aAdd( aFina050, { "E2_NUM"     , SE2->E2_NUM                , Nil } )
			aAdd( aFina050, { "E2_PARCELA" , SE2->E2_PARCELA            , Nil } )
			aAdd( aFina050, { "E2_TIPO"    , SE2->E2_TIPO               , Nil } )
			aAdd( aFina050, { "E2_FORNECE" , SE2->E2_FORNECE            , Nil } )
			aAdd( aFina050, { "E2_LOJA"    , SE2->E2_LOJA               , Nil } )

			MSExecAuto({|x,y,z| fina050(x,y,z)},aFina050,,5)
			If lMsErroAuto
				MostraErro()
				lContinua := .f.
				Exit
			EndIf

		Endif

		NN7->( dbSkip() )
	EndDo    

Return( lContinua )

/** {Protheus.doc} vTotFinTit
Descrição: Verifica se o total dos titulos do financeiro e o valor total do contrato
@param:     Nil
@author:    Agroindustria
@since:     31/03/2015
@Uso:       OGA280 
*/
Static Function vTotFinTit(cCodCtr, vVrlCtr, nQtalocada)
	Local cAliasNN7 := GetNextAlias()
	Local lReturn   := .f.

	If lGeraPrevF //Validação para confirmar contrato sem valor e previsão

		lReturn := .t.

	Else

		cQuery := "SELECT SUM(NN7_VALOR) AS NN7_VALOR "
		cQuery +=  " FROM " + RETSQLNAME('NN7') + ' NN7 '
		cQuery += " WHERE NN7.NN7_FILIAL = '"+ fWxFilial('NN7') + "'"
		cQuery +=   " AND NN7.D_E_L_E_T_ = ' '"
		cQuery +=   " AND NN7.NN7_CODCTR = '"+ cCodCtr + "'"
		cQuery +=   " AND NN7.NN7_CODCOM = 'TOTAL'"
		cQuery +=   " AND NN7.NN7_ITMCOM = ' '"		
		cQuery +=   " AND NN7.D_E_L_E_T_ = ' '"
		
		
		if ColumnPos("NN7_CODCOM") > 0
			cQuery +=   " AND NN7.NN7_CODCOM = ' '"
		endif
		cQuery += " GROUP BY NN7_FILIAL, NN7_CODCTR"
		cQuery := ChangeQuery(cQuery)

		If Select(cAliasNN7) != 0
			(cAliasNN7)->(dbCloseArea())
		EndIf
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasNN7,.F.,.T.)

		dbSelectArea(cAliasNN7)
		(cAliasNN7)->(DbGoTop())
		If (cAliasNN7)->( !Eof() )
			if vVrlCtr == (cAliasNN7)->NN7_VALOR
				lReturn := .T.
			endif    
		Endif


		(cAliasNN7)->( dbCloseArea() )
	Endif

	If !lReturn .and. vVrlCtr > 0 //tratamento para quando os valores do contrato estiver à fixar
		Help( , , STR0034, , STR0041, 1, 0 ) //"AJUDA"###""A soma das quantias nos itens dos Titulos do Contrato esta divergente do Contrato!""
		lReturn := .f.
	else
		lReturn := .t. //novos negócios à fixar 
	EndIf

Return (lReturn)

/** {Protheus.doc} OG280VDVin
Descrição:  Valida a Quantidade da Cadência Vinculada
@param:     Nil
@author:    Vinicius Pagung
@since:     22/12/2015
@Uso:       OGA280 
*/
Function OG280VDVin()
	Local lRetorno  := .T.
	Local oModel    := FwModelActive()
	Local oModelNNY := oModel:GetModel( "NNYUNICO" )
	Local nValor    := oModelNNY:GetValue( "NNY_QTDINT" )
	Local cCodCtr   := FWFLDGET('NJR_CODCTR')
	Local nQtalocada:= 0
	Local cTpCtrato := ''

	//-- Verifico se  o item do Ctrato de parceria pode ser deletado;
	IF FWFLDGET('NJR_TIPO') == '1'
		cTpCtrato := '2'//Contrato de compra
	ElseIf FWFLDGET('NJR_TIPO') == '2'
		cTpCtrato := '1'//contrato de venda
	EndIf
	nQtalocada := OG285CTRV(cCodCtr,FWFLDGET('NNY_ITEM'), FWFLDGET('NNY_QTDINT'), cTpCtrato)

	If nValor < nQtalocada 
		Help( ,,STR0034,, STR0112 , 1, 0 ) //"AJUDA"###"Cadência Vinculada, Não é Possível Reduzir a Quantidade da Cadência, Verifique o(s) Vinculo(s) do Contrato!"
		lRetorno := .f.
	EndIf
	IF nQtalocada > FWFLDGET('NJR_QTDINI')
		Help( ,,STR0034,, STR0121 , 1, 0 ) //"AJUDA"###"Cadência Vinculada, Não é Possível Reduzir a Quantidade da Cadência, Verifique o(s) Vinculo(s) do Contrato!"
		lRetorno := .f.
	EndIf
Return ( lRetorno )


/** {Protheus.doc} vParPrvNN7
Descrição:  Valida o valor informado da parcela
@param:     Nil
@author:    Agroindustria
@since:     31/03/2015
@Uso:       OGA280 
*/
static function vParPrvNN7(oFields)
	Local lRetorno  := .T.
	Local nParc     := oFields:GetValue( "NN7_PARCEL" )

	if empty(nParc)       
		lRetorno := .f.
	endif

Return ( lRetorno )

/** {Protheus.doc} oGa280NK6
ESTA ROTINA FOI DEIXADA AQUI SOMENTE PARA QUE NÃO DÉ ERRO NO
FATA400. POIS O PROCESSO DE TROCA NÃO FOI APORVADO PELA SEMENTES GOIAS 
E TIVEMOS Q REFAZE-LO. POREM A VANILDA ABRIU CHAMADO PARA IMPLEMENTAR AS
ALTERAÇÕES NO FATA400. AGORA(20/06/2015) TEMOS O FATA400 REFERENCIANDO ESSA ROTINA
MAS NAO MAIS UTILIZAMOS ESSA ROTINA, PORQUE O PROCESSO DE TROCAS FOI TODO REFORMULADO.
A PEDIDO DA SG.

ASSIM QUE OUTRO CHAMADO FOR ABERTO PARA RETIRAR A REFERENCIA A ESSA ROTINA NO FATA400
E INCLUIR AS NOVAS, DEVEMOS REMOVER-ESTA ROTINA

chamada do FATA400
@param:     nOpca  1 = Inclusao ,  2 = Alteração , 3 = Delete
@author:     Emerson Coelho
@since:     02/10/2014
@Uso:         SIGAARM - Originação de Grãos
*/
Function oGa280NK6(nOPc)

Return( .T. )
/** {Protheus.doc} oGa280TrOk
ESTA ROTINA FOI DEIXADA AQUI SOMENTE PARA QUE NÃO DÉ ERRO NO
FATA400.
ASSIM QUE OUTRO CHAMADO FOR ABERTO PARA RETIRAR A REFERENCIA A ESSA ROTINA NO FATA400
E INCLUIR AS NOVAS, DEVEMOS REMOVER-ESTA ROTINA	
*/
Function oGa280TrOk()

Return ( .T. )
/** {Protheus.doc} oGa280Parc
ESTA ROTINA FOI DEIXADA AQUI SOMENTE PARA QUE NÃO DÉ ERRO NO
FATA400.
ASSIM QUE OUTRO CHAMADO FOR ABERTO PARA RETIRAR A REFERENCIA A ESSA ROTINA NO FATA400
E INCLUIR AS NOVAS, DEVEMOS REMOVER-ESTA ROTINA	
*/
Function oGa280Parc()

	Return ( .T. )

	/*/{Protheus.doc} ValLine(oModelGrid, nLinha, cAcao, cCampo,xVrNovo,xVrNovo)
	Rotina de Pre validação do modelo
	@param oModelGrid Modelo
	@param nLinha Linha corrente
	@param cAcao  Ação ("DELETE", "SETVALUE", e etc)
	@since 12/09/2013
	@version 1.1
	/*/
//------------------------------------------------------------------
Function ValLnDLT(oModelNNY, nLinha, cAcao, cCampo,xVrNovo,xVrAnt)
	Local oModel            := FWModelActive()
	Local nOperation        := oModel:GetOperation()
	Local aSaveLines        := FWSaveRows()
	Local oView             := FwViewActive()
	Local lContinua         := .t.
	Local cCodCtr           := FWFLDGET('NJR_CODCTR')
	local cTpCtrato         := ''
	local nQtalocada        := 0

	If nOperation == MODEL_OPERATION_UPDATE
		IF lContinua .and. cAcao == 'DELETE' 
			//-- Verifico se  o item do Ctrato de parceria pode ser deletado;
			IF NJR->NJR_TIPO == '1'
				cTpCtrato := '2'//Contrato de compra
			ElseIf NJR->NJR_TIPO == '2'
				cTpCtrato := '1'//contrato de venda
			EndIf
			nQtalocada := OG285CTRV(cCodCtr,FWFLDGET('NNY_ITEM'), FWFLDGET('NNY_QTDINT'), cTpCtrato)      
			IF  nQtalocada > 0
				Help(,, STR0034,,STR0116 , 1, 0 ) //#Ajuda #"Item não pode ser excluido pois já possui Quantidade empenhada."
				lContinua := .f.
			EndIF
		EndIF
	EndIf

	FWRestRows(aSaveLines)

	IF valType(oView) == 'O' .AND. oView:ACURRENTSELECT[1] == "VIEW_NJR"
		oview:refresh()
	endif

Return (lContinua)
/** {Protheus.doc} OGA280VNC
Descrição:  Valida o valor se não está cancelado ou finalizado.
@param:     Nil
@author:    Vinicius Becher Pagung
@since:     29/01/2016
@Uso:       OGA280 
*/
Function OGA280VNC()
	Local lRetorno  := .T.

	If NJR->NJR_STATUS == "E"
		Help(,, STR0034,,STR0115 , 1, 0 ) 
		lRetorno := .f.
	ElseIf NJR->NJR_STATUS == "F"
		Help(,, STR0034,,STR0114 , 1, 0 ) 
		lRetorno := .f.
	Else
		OGA285(NJR->NJR_TIPO,NJR->NJR_CODCTR)
	EndIf
Return ( lRetorno )

/** {Protheus.doc} ValCancel
Descrição:  Validação para verificar se existe vinculo e barrar cancelamento caso possuir.
@param:     Nil
@author:    Vinicius Becher Pagung
@since:     17/03/2016
@Uso:       OGA280 
*/
STATIC Function ValCancel()
	Local cCodCtr       := NJR->NJR_CODCTR
	Local cAliasNKB     := GetNextAlias()
	Local lRet          := .f.

	BeginSql Alias cAliasNKB
	SELECT SUM(NKB_QTDADE) as NKB_QTDADE
	FROM %Table:NKB% NKB
	WHERE NKB.%notDel% 
	AND NKB_FILIAL = %xFilial:NKB% 
	AND NKB_CTRCOM = %Exp:cCodCtr%         
	GROUP BY NKB_CTRCOM                
	EndSQL

	(cAliasNKB)->( dbGoTop() )
	If !(cAliasNKB)->( Eof() )
		lRet := .t.
	Endif
	(cAliasNKB)->( dbCloseArea() ) 

Return (lRet)

/** {Protheus.doc} OGA280ENT
Descrição:  Validação para verificar se entidade está valida
@param:     Nil
@author:    Ana Laura Olegini
@since:     03/05/2016
@Uso:       OGA280 
*/
Static Function OGA280ENT( cCodEnt, cLojEnt)
	Local lContinua := .T.

	//Acessa a tabela de entidades para a verificação
	DbSelectArea("NJ0") // Entidades
	NJ0->(dbSetOrder(1))
	If NJ0->(dbSeek(xFilial("NJ0")+cCodEnt+cLojEnt))
		//Verifica se esta ativo
		If NJ0->(NJ0_ATIVO) == '2' // 1=Ativo; 2=Inativo
			Help(,,STR0034,,STR0123+NJ0->(NJ0_CODENT)+" "+NJ0->(NJ0_LOJENT),1,0) 		//"AJUDA"#"Cadastro de Entidade está INATIVO e não pode ser usado para esta função. Verifique o cadastro da entidade: "
			Return( .F. )
		EndIf		

		lContinua := AgrEntidOk( "SA2", cCodEnt, cLojEnt )

	EndIf
	If !lContinua
		Help(,,STR0034,,STR0124+cCodEnt+" "+cLojEnt,1,0) 								//"AJUDA"#"Entidade não localizada no cadastro de Entidades (NJ0): "
		Return( .F. )
	EndIf

Return(lContinua)

/*{Protheus.doc} fVldPosNJR
Função para validar antes da confirmação do modelo

@author 	Ana Laura Olegini
@since 		25/09/2017
@version 	1.0
@param 		oField 		- Objeto	- Modelo
@return 	lRetorno	- Logico	- Retorno .f. ou .t.
*/
Static Function fVldPosNJR(oField)
	Local oFldModel	:= oField:GetModel()
	Local oModelNJR := oFldModel:GetModel("NJRUNICO")
	Local cCodPro   := oModelNJR:GetValue( "NJR_CODPRO" )
	Local cTabela   := oModelNJR:GetValue( "NJR_TABELA" )
	Local lRetorno  := .T.

	If .NOT. IsInCallStack("OGA700")
		//Se o produto não for do tipo algodao .F. e campo tabela estiver vazio
		If .NOT. AGRTPALGOD(cCodPro) .AND. Empty(cTabela)
			Help(" ",1,"OGA280VLDPOS ") //Favor informar a tabela de classificação para o produto.
			lRetorno := .F.
		EndIf
	EndIf
Return(lRetorno)