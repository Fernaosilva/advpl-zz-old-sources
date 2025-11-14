#INCLUDE "OGA290.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "fwMvcDef.ch"

#DEFINE   FLDPREVFIN 1    //Folder Entregas

/** {Protheus.doc} OGA290 ..
Rotina para cadastro de contratos de Venda

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/ 
Function OGA290( pcCodEnt, pcLojEnt )
	Local oMBrowse := Nil
	Local cFiltroDef := "NJR_TIPO='2'" + iIf(!Empty(pcCodEnt),".AND.NJR_CODENT='"+pcCodEnt+"'","") + iIf(!Empty(pcLojEnt),".AND.NJR_LOJENT='"+pcLojEnt+"'","")

	//--<< Vars Utilizadas composição de Preços >>--
	Private aGrvNKA     := {}
	Private dDEntrIni   := cTod('//')
	Private dDEntrFim   := cTod('//')
	Private lGeraPrevF  := SuperGetMV( "MV_AGRO001", .f., .f. )
	//--<<--------------------------------------->>--    

	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias( "NJR" )
	oMBrowse:SetDescription( STR0001 ) //"Contratos de Venda"
	oMBrowse:SetFilterDefault( cFiltroDef )
	oMBrowse:SetMenuDef( "OGA290" )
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
@Uso:       OGA290 - Contrato de Venda
*/
Static Function MenuDef()
	Local aRotina := {}
	Local aRotina1 := {} 

	aAdd( aRotina1, { STR0086   , "OGA340(NJR->NJR_CODCTR)" 				, 0, 4, 0, Nil } ) //"Autorizações"
	aAdd( aRotina1, { STR0087   , "OGA335(NJR->NJR_CODCTR)" 				, 0, 4, 0, Nil } ) //"Adic./Supres."
	aAdd( aRotina1, { STR0088   , "OGA320(NJR->NJR_CODCTR)" 				, 0, 4, 0, Nil } ) //"Status"
	aAdd( aRotina1, { STR0089   , "OGC003(NJR->NJR_CODCTR)" 				, 0, 4, 0, Nil } ) //"Romaneios"
	aAdd( aRotina1, { STR0085   , "OGA290VNC"								, 0, 4, 0, Nil } ) //"Vínculo Contrato"
	aAdd( aRotina1, { STR0103   , "OGR342(NJR->NJR_CODCTR, NJR->NJR_TIPO)" 	, 0, 4, 0, Nil } ) //"Imprimir Word"

	aAdd( aRotina, { STR0009    , "PesqBrw"         	, 0, 1, 0, .t. } ) //"Pesquisar"
	aAdd( aRotina, { STR0010    , "ViewDef.OGA290"  	, 0, 2, 0, Nil } ) //"Visualizar"
	aAdd( aRotina, { STR0011    , "ViewDef.OGA290"  	, 0, 3, 0, Nil } ) //"Incluir"
	aAdd( aRotina, { STR0012    , "ViewDef.OGA290"  	, 0, 4, 0, Nil } ) //"Alterar"
	aAdd( aRotina, { STR0013    , "OGA290C"         	, 0, 4, 0, Nil } ) //"Confirmar"
	aAdd( aRotina, { STR0070    , "AGRCONHECIM('NJR')"	, 0, 4,  , .T. } ) //"Conhecimento"
	aAdd( aRotina, { STR0014    , "OGA290T"         	, 0, 4, 0, Nil } ) //"Transferencia"
	aAdd( aRotina, { STR0015    , "OGA290E"         	, 0, 4, 0, Nil } ) //"Cancelar"
	aAdd( aRotina, { STR0016    , "OGA290F"         	, 0, 4, 0, Nil } ) //"Finalizar"
	aAdd( aRotina, { STR0017    , "OGA290R"         	, 0, 4, 0, Nil } ) //"Reabrir"
	aAdd( aRotina, { STR0018    , "ViewDef.OGA290"  	, 0, 5, 0, Nil } ) //"Excluir"
	aAdd( aRotina, { STR0019    , "ViewDef.OGA290"  	, 0, 8, 0, Nil } ) //"Imprimir"
	aAdd( aRotina, { STR0020    , "OGR340"          	, 0, 8, 0, Nil } ) //"Contrato"
	aAdd( aRotina, { STR0021    , "ViewDef.OGA290"  	, 0, 9, 0, Nil } ) //"Copiar"
	aAdd( aRotina, { STR0083    , "OGA290HIS"       	, 0, 7, 0, Nil } ) //"Histórico"      
	aAdd( aRotina, { STR0090    , aRotina1          	, 0, 4, 0, Nil } ) //"Mais ações..."  
Return( aRotina )

/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param:     Nil
@return:    oModel - Modelo de dados
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos
*/
Static Function ModelDef()
	Local oStruNJR  := FWFormStruct( 1, "NJR" )
	Local oStruNN7  := FWFormStruct( 1, "NN7" )
	Local oStruNNY  := FWFormStruct( 1, "NNY" )
	Local oStruNNF  := FWFormStruct( 1, "NNF" )
	//Retirando Cessao de Credito do Contrato de Vendas Local oStruNNG  := FWFormStruct( 1, "NNG" )
	Local oModel    := MPFormModel():New( "OGA290" , {| oModel | PreModelo( oModel ) }, {| oModel | PosModelo( oModel ) }, {| oModel | GrvModelo( oModel ) } )
    Local lGeraPrevF:= SuperGetMV( "MV_AGRO001", .f., .f. )
    
	oStruNN7:RemoveField( "NN7_CODCTR" )
	oStruNNY:RemoveField( "NNY_CODCTR" )
	oStruNNF:RemoveField( "NNF_CODCTR" )
	//Retirando Cessao de Credito do Contrato de Vendas oStruNNG:RemoveField( "NNG_CODCTR" )

	oStruNJR:SetProperty( "NJR_TIPO"   	, MODEL_FIELD_INIT , {| x | x := "2" }  )
	oStruNJR:SetProperty( "NJR_MODELO" 	, MODEL_FIELD_INIT , {| x | x := "2" }  )

	oStruNJR:SetProperty( "NJR_CODPRO" 	, MODEL_FIELD_VALID, FWBuildFeature( STRUCT_FEATURE_VALID, "OG290VDPRO()" ) )    //Subst. Valcodpro pela formaCorreta
	oStruNJR:SetProperty( "NJR_TABELA" 	, MODEL_FIELD_VALID, FWBuildFeature( STRUCT_FEATURE_VALID, "OG290VDTAB()" ) )    //Subst. Valtabela pela formaCorreta

	oStruNJR:SetProperty( "NJR_VLRTOT" 	, MODEL_FIELD_VALID , {| oField | OGA290TAA( oField ) } )
	oStruNJR:SetProperty( "NJR_QTDINI" 	, MODEL_FIELD_VALID , {| oField | VNJRQTDINI( oField ) } )
	oStruNJR:SetProperty( "NJR_QTDINI" 	, MODEL_FIELD_VALID	, FWBuildFeature( STRUCT_FEATURE_VALID, "OG290VDVin()" ) )

	//--<< Composicao preço >>--
	oStruNJR:SetProperty( "NJR_TIPFIX"	, MODEL_FIELD_VALID	, FWBuildFeature( STRUCT_FEATURE_VALID, "OG290VDTFX('1')" ) ) //Subst.  pela forma Correta
	oStruNJR:SetProperty( "NJR_TIPFIX"  , MODEL_FIELD_WHEN  , FWBuildFeature( STRUCT_FEATURE_WHEN , "OG290VDTFX('2')" ) )

	oStruNJR:SetProperty( "NJR_VLRUNI"	, MODEL_FIELD_WHEN	,{||.F.})

	If !lGeraPrevF

		//Gatilhos para alimentar NN7
		oStruNJR:SetProperty( "NJR_LOJENT" 	, MODEL_FIELD_VALID , FwBuildFeature( STRUCT_FEATURE_VALID,"OG290VdEn()") )

	Else

		oStruNJR:SetProperty("NJR_VLRBAS", MODEL_FIELD_OBRIGAT, .F.)
		oStruNJR:SetProperty("NJR_VLRUNI", MODEL_FIELD_OBRIGAT, .F.)
		oStruNN7:SetProperty("NN7_VALOR" , MODEL_FIELD_OBRIGAT, .F.)

	EndIf

	oStruNNY:SetProperty( "NNY_DATINI"  , MODEL_FIELD_VALID , {| oField | ValNNYDATINI( oField ) } )

	//oStruNN7:AddTrigger("NN7_LOJFAV", "NN7_NOMFAV", { || .t. }, { | x | fTrgFavore( x ) } )
	//oStruNN7:SetProperty( "NN7_LOJFAV"  , MODEL_FIELD_VALID,  {| oField | vLojFavNN7( oField ) } )

	oStruNN7:SetProperty( "NN7_PARCEL"  , MODEL_FIELD_VALID	,  {| oField | vParPrvNN7( oField ) } )    
	oStruNNY:SetProperty( "NNY_QTDINT"  , MODEL_FIELD_VALID	, FWBuildFeature( STRUCT_FEATURE_VALID, "OG290VDVin()" ) )
	oModel:SetDescription( STR0023 ) //"Contrato de Venda"
	//  oModel:AddFields( "NJRUNICO", Nil, oStruNJR )
	oModel:AddFields( "NJRUNICO", /*cOwner*/, oStruNJR, , /*bPost*/, /*bLoad */  )
	oModel:GetModel( "NJRUNICO" ):SetDescription( STR0024 ) //"Dados do Contrato de Venda"

	//--<< Campos que nao devem copiar no processo de copia >>--
	cFldsNCopy :=''
	cFldsNCopy += "NJR_CODCTR,NJR_ULTALT,NJR_DATA,NJR_CODRPC,NJR_AUTENT,NJR_AUTSAI,NJR_QTEFCO,NJR_QTEFIS,NJR_VLEFIS,"
	cFldsNCopy += "NJR_QTSEMB,NJR_QTSFCO,NJR_QTSFIS,NJR_VLSFIS,NJR_QSLEMB,NJR_QSLFCO,NJR_SLDFIS,NJR_SLDTO,NJR_QTDRES,"
	cFldsNCopy += "NJR_QTDQUE,NJR_VLRUNI,NJR_VLRTOT,NJR_TRANSF,NJR_MODELO,NJR_MODBAS,NJR_STSASS,NJR_STSFIS,NJR_STSFIN,"
	cFldsNCopy += "NJR_STSEST,NJR_STATUS,NJR_VLRBAS,NJR_QTDINI,NJR_QTDCTR,NJR_MODAL,NJR_INSCPO"
	aFldNCopy  := Separa(cFldsNCopy,',' )
	oModel:GetModel( "NJRUNICO" ):SetFldNoCopy( aFldNcopy ) // Na função Copiar nao copia os campos de retornados em array

	oModel:AddGrid( "NN7UNICO", "NJRUNICO", oStruNN7, , , , { | oGrid | ValPosNN7( oGrid ) } )
	oModel:GetModel( "NN7UNICO" ):SetDescription( STR0025 ) //"Dados das Previsões Financeiras"
	oModel:GetModel( "NN7UNICO" ):SetUniqueLine( { "NN7_ITEM" } )
	oModel:GetModel( "NN7UNICO" ):SetOptional( .T. )
	oModel:SetRelation( "NN7UNICO", { { "NN7_FILIAL", "xFilial( 'NN7' )" }, { "NN7_CODCTR", "NJR_CODCTR" } }, NN7->( IndexKey( 1 ) ) )
	oModel:GetModel( "NN7UNICO" ):SetFldNoCopy( Oga290NCopy( oModel:GetModel( "NN7UNICO" ) ) ) // Na função Copiar nao copia os campos de retornados em array

	//  oModel:AddGrid( "NNYUNICO", "NJRUNICO", oStruNNY,/*bLinePre*/ , , , { | oGrid | ValPosNNY( oGrid ) } )
	oModel:AddGrid( "NNYUNICO", "NJRUNICO",oStruNNY,{|oModelGrid, nLine,cAction,cField,xVrNovo,xVrAnt|ValLineDLT(oModelGrid, nLine, cAction, cField,xVrNovo,xVrAnt)} , , , { | oGrid | ValPosNNY( oGrid ) })
	oModel:GetModel( "NNYUNICO" ):SetDescription( STR0026 ) //"Dados do Intervalo de Cadência"
	oModel:GetModel( "NNYUNICO" ):SetUniqueLine( { "NNY_ITEM" } )
	oModel:GetModel( "NNYUNICO" ):SetOptional( .T. )
	oModel:SetRelation( "NNYUNICO", { { "NNY_FILIAL", "xFilial( 'NNY' )" }, { "NNY_CODCTR", "NJR_CODCTR" } }, NNY->( IndexKey( 1 ) ) )
	oModel:GetModel( "NNYUNICO" ):SetFldNoCopy( Oga290NCopy( oModel:GetModel( "NNYUNICO" ) ) ) // Na função Copiar nao copia os campos de retornados em array

	/* Retirando Cessao de Credito do Contrato de Vendas ( Retirando a ABA Secao de Credito de Vendas ) 
	Deixar comentado pois precisamos alinhar sobre o assunto
	podendo futuramente termos que implementar,
	mas por enquanto não iremos utilizar

	oModel:AddGrid( "NNGUNICO", "NJRUNICO", oStruNNG, , , , { | oGrid | ValPosNNG( oGrid ) } )
	oModel:GetModel( "NNGUNICO" ):SetDescription( STR0065 ) //"Dados das Cessões de Crédito"
	oModel:GetModel( "NNGUNICO" ):SetUniqueLine( { "NNG_ITEM" } )
	oModel:GetModel( "NNGUNICO" ):SetOptional( .t. )
	oModel:SetRelation( "NNGUNICO", { { "NNG_FILIAL", "xFilial( 'NNG' )" }, { "NNG_CODCTR", "NJR_CODCTR" } }, NNG->( IndexKey( 1 ) ) )
	oModel:GetModel( "NNGUNICO" ):SetFldNoCopy( Oga290NCopy( oModel:GetModel( "NNGUNICO" ) ) ) // Na função Copiar nao copia os campos de retornados em array
	*/

	oModel:AddGrid( "NNFUNICO", "NJRUNICO", oStruNNF, , , ,  )
	oModel:GetModel( "NNFUNICO" ):SetDescription( STR0027 ) //"Dados dos Corretores"
	oModel:GetModel( "NNFUNICO" ):SetUniqueLine( { "NNF_ITEM" } )
	oModel:GetModel( "NNFUNICO" ):SetOptional( .t. )
	oModel:SetRelation( "NNFUNICO", { { "NNF_FILIAL", "xFilial( 'NNF' )" }, { "NNF_CODCTR", "NJR_CODCTR" } }, NNF->( IndexKey( 1 ) ) )
	oModel:GetModel( "NNFUNICO" ):SetFldNoCopy( Oga290NCopy( oModel:GetModel( "NNFUNICO" ) ) ) // Na função Copiar nao copia os campos de retornados em array

	oModel:SetVldActivate(	{ | oModel | VldActveMd( oModel,	oModel:GetOperation() ) } )
	oModel:SetActivate( 	{ | oMod   | ActivateMD( oMod,		oModel:GetOperation() ) } )

Return( oModel )


/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina

@param:     Nil
@return:    oView - View do modelo de dados
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos
*/
Static Function ViewDef()
	Local oStruNJR  := FWFormStruct( 2, "NJR" )
	Local oStruNN7  := FWFormStruct( 2, "NN7" )
	Local oStruNNY  := FWFormStruct( 2, "NNY" )
	/// Retirando Cessao de Credito do Contrato de Venda Local oStruNNG := FWFormStruct( 2, "NNG" )
	Local oStruNNF  := FWFormStruct( 2, "NNF" )
	Local oModel    := FWLoadModel( "OGA290" )
	Local oView     := FWFormView():New()
	Local lAgoClas  := SuperGetMV("MV_AGOCLAS",.F.,.F.) //PARAMETRO SE HABILITA CONTROLE FISICO/FISCAL

	oStruNJR:RemoveField( "NJR_SLDTOT" )
	oStruNJR:RemoveField( "NJR_TIPO"   )
	//  oStruNJR:RemoveField( "NJR_MODELO" )
	oStruNJR:RemoveField( "NJR_CODTSE" )
	oStruNJR:RemoveField( "NJR_DESTSE" )
	oStruNJR:RemoveField( "NJR_TESQTE" )
	oStruNJR:RemoveField( "NJR_TESRSI" )
	oStruNJR:RemoveField( "NJR_QTDQUE" )
	If !lAgoClas
		oStruNJR:RemoveField( "NJR_CLASSP" )
	EndIf


	oStruNN7:RemoveField( "NN7_CODCTR" )
	oStruNNY:RemoveField( "NNY_CODCTR" )
	//Retirando Cessao de Credito do Contrato de Vendas oStruNNG:RemoveField( "NNG_CODCTR" )
	oStruNNF:RemoveField( "NNF_CODCTR" )

	oView:SetModel( oModel )
	oView:AddField( "VIEW_NJR", oStruNJR,   "NJRUNICO")
	oView:AddGrid( "VIEW_NN7", oStruNN7,    "NN7UNICO")
	oView:AddGrid( "VIEW_NNY", oStruNNY,    "NNYUNICO")
	//Retirando Cessao de Credito do Contrato de Vendas oView:AddGrid( "VIEW_NNG", oStruNNG, "NNGUNICO" )
	oView:AddGrid( "VIEW_NNF", oStruNNF,    "NNFUNICO")

	oView:AddIncrementField( "VIEW_NN7", "NN7_ITEM"   )
	oView:AddIncrementField( "VIEW_NN7", "NN7_PARCEL" )
	oView:AddIncrementField( "VIEW_NNY", "NNY_ITEM"   )
	//Retirando Cessao de Credito do Contrato de Vendas oView:AddIncrementField( "VIEW_NNG", "NNG_ITEM" )
	oView:AddIncrementField( "VIEW_NNF", "NNF_ITEM"   )

	oView:CreateHorizontalBox( "SUPERIOR" , 60 )
	oView:CreateHorizontalBox( "INFERIOR" , 40 )

	oView:CreateFolder( "GRADES", "INFERIOR")
	oView:AddSheet( "GRADES", "PASTA01", OemToAnsi(STR0028) ) //"Financeiro"
	oView:AddSheet( "GRADES", "PASTA02", OemToAnsi(STR0029) ) //"Cadência"
	//Retirando Cessao de Credito do Contrato de Vendas oView:AddSheet( "GRADES", "PASTA03", OemToAnsi( STR0066) ) //"Cessão de Crédito"
	oView:AddSheet( "GRADES", "PASTA04", OemToAnsi( STR0030) ) //"Corretoras"

	oView:CreateHorizontalBox( "PASTA_NN7", 100, , , "GRADES", "PASTA01" )
	oView:CreateHorizontalBox( "PASTA_NNY", 100, , , "GRADES", "PASTA02" )
	//Retirando Cessao de Credito do Contrato de Vendas oView:CreateHorizontalBox( "PASTA_NNG", 100, , , "GRADES", "PASTA03" )
	oView:CreateHorizontalBox( "PASTA_NNF", 100, , , "GRADES", "PASTA04" )

	oView:SetOwnerView( "VIEW_NJR", "SUPERIOR" )
	oView:SetOwnerView( "VIEW_NN7", "PASTA_NN7" )
	oView:SetOwnerView( "VIEW_NNY", "PASTA_NNY" )
	//Retirando Cessao de Credito do Contrato de Vendas oView:SetOwnerView( "VIEW_NNG", "PASTA_NNG" )
	oView:SetOwnerView( "VIEW_NNF", "PASTA_NNF" )

	oView:EnableTitleView( "VIEW_NJR" )
	oView:EnableTitleView( "VIEW_NN7" )
	oView:EnableTitleView( "VIEW_NNY" )
	//// Retirando Cessao de Credito do Contrato de Vendas oView:EnableTitleView( "VIEW_NNG" )
	oView:EnableTitleView( "VIEW_NNF" )

	//--                    Adicionando Grupos na view                      --//
	oStruNJR:AddGroup( 'GRUPOA', ''     , '', 1 )
	oStruNJR:AddGroup( 'GRUPOB', Chr(09), '', 2 )   
	oStruNJR:AddGroup( 'GRUPOC', Chr(09), '', 3 )
	oStruNJR:AddGroup( 'GRUPOD', Chr(09), '', 4 )
	oStruNJR:AddGroup( 'GRUPOE', ''     , '', 5 )

	//-- Atribuindo Todos os Campos ao Grupo D (campos que fica em outras abas) --//
	oStruNJR:SetProperty( '*' , MVC_VIEW_GROUP_NUMBER, 'GRUPOE' )

	//-- Atribuindo os campos ao Grupo A--//
	oStruNJR:SetProperty( 'NJR_CODCTR'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_ULTALT'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_DESCRI'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_DATA'    , MVC_VIEW_GROUP_NUMBER, 'GRUPOA')
	oStruNJR:SetProperty( 'NJR_CODENT'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_LOJENT'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_NOMENT'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_NLJENT'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_CODTER'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_LOJTER'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_NOMTER'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_NLJTER'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )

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
	//  oStruNJR:SetProperty( 'NJR_TESQTE' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	//  oStruNJR:SetProperty( 'NJR_TESRSI' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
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

	//-- Altera o Titulo do Campo 
	//oStruNN7:SetProperty( 'NN7_CODFAV' , MVC_VIEW_TITULO, STR0108 ) //Cli. Cobrança
	//oStruNN7:SetProperty( 'NN7_NOMFAV' , MVC_VIEW_TITULO, STR0109 ) //"Nome Cliente"
	//-- Altera o F3 do campo
	//oStruNN7:SetProperty( 'NN7_CODFAV' , MVC_VIEW_LOOKUP, 'SA1' )

	oView:AddUserButton(STR0080 ,'',{|oView| OGA290Prc()})                          //"Composição de Preços"
	oView:AddUserButton(STR0089 ,'',{|| OGC003( FwFldGet( "NJR_CODCTR" ) ) } )      //"Romaneios"

	oView:SetCloseOnOk( {||.t.} )

Return( oView )


/** {Protheus.doc} OG290VDTAB
Função que valida o campo da tabela de descontos utilizada no contrato

@param:     Nil
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos
*/
Function OG290VDTAB()
	Local lRetorno  := .t.
	Local oModel    := FWModelActive()
	Local oModelNJR := oModel:GetModel( "NJRUNICO" )    

	Local cTabela   := oModelNJR:GetValue( "NJR_TABELA" )
	Local cCodPro   := oModelNJR:GetValue( "NJR_CODPRO" )
	Local cGrupo    := ""

	IF ! Empty(cTabela)
		dbSelectArea( "NNI" )
		dbSetOrder( 1 )
		If dbSeek( xFilial( "NNI" ) + cTabela )
			//para o campo de cod. do produto preenchido
			If !Empty(NNI->( NNI_CODPRO ))              
				If NNI->( NNI_CODPRO ) <> cCodPro
					If !Empty(cCodPro)
						Help( , , STR0031, , STR0032, 1, 0 )	//"AJUDA"###"Tabela nao cadastrada para este produto."
						lRetorno := .f.
					ElseIf Empty(cCodPro)
						Help( , , STR0031, , STR0094, 1, 0 ) 	//"AJUDA"###"Informar produto compatível com a tabela selecionada."
						lRetorno := .f.
						Return( lRetorno )                  
					EndIf                           
				Else
					If ( NNI->( NNI_DATINI ) > dDataBase .Or. NNI->( NNI_DATFIM ) < dDataBase )
						Help( , , STR0031, , STR0033, 1, 0 )    //"AJUDA"###"Tabela fora da validade."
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
						Help( , , STR0031, , STR0093, 1, 0 ) 	//"Produto não faz parte do grupo da tabela selecionada. Informar produto compatível com a tabela selecionada."#"AJUDA"
						lRetorno := .F.
					ElseIf ( NNI->( NNI_DATINI ) > dDataBase .Or. NNI->( NNI_DATFIM ) < dDataBase )
						Help( , , STR0031, , STR0033, 1, 0 )    //"AJUDA"###"Tabela fora da validade."
						lRetorno := .f.
					EndIf
				Else
					//se produto for vazio, não permitir tabela
					If Empty(cCodPro)
						Help( , , STR0031, , STR0094, 1, 0 ) 	//"AJUDA"###"Informar produto compatível com a tabela selecionada."
						lRetorno := .f.
						Return( lRetorno )
					EndIf                   
				EndIf
			EndIf 
		Else
			Help( , , STR0031, , STR0034, 1, 0 ) 				//"AJUDA"###"Tabela nao cadastrada."
			lRetorno := .f.
		EndIf
	EndIF
Return( lRetorno )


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
@since:     01/01/2015   Refeito 07/07/2016   Inácio Luiz Kolling
@Uso:       OGA290 - Contratos
*/
Static Function ValPosNN7( oGride )
	If lGeraPrevF .And. FWFLDGET("NJR_MODELO") <> "3" .And. Empty(AGRSOMACOLSM(oGride,{"NN7_VALOR"})) 
		If !lGeraPrevF
			Help(,,STR0031,,STR0091,1,0) //"AJUDA"###"É necessário informar ao menos uma quantia no item dos Titulos do Contrato!"
			Return .f.
		Else
			Return .t.
		Endif
	EndIf
Return .t.

/** {Protheus.doc} ValPosNNY
Função que valida o gride de dados após a perda do foco ou a confirmação do modelo

@param:     oGride - Gride do modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015  Refeito 07/07/2016   Inácio Luiz Kolling
@Uso:       OGA290 - Contratos
*/
Static Function ValPosNNY( oGride )
	Local oModel	  := FwModelActive()
	Local nSomaTot := AGRSOMACOLSM(oGride,{"NNY_QTDINT"})

	If FWFLDGET("NJR_MODELO") = "3" .And. Empty(nSomaTot)
		Return .t.
	EndIf	

	If oModel:GetValue( "NJRUNICO", "NJR_QTDCTR" ) <> nSomaTot
		Help( , , STR0031, , STR0036, 1, 0 ) 	//"AJUDA"###"A soma da quantidade nos itens de Cadência do Contrato esta divergente do Contrato!"
		Return .f.
	EndIf
Return .t.

/** {Protheus.doc} VldActveMd
Função que valida a inicialização do modelo de dados

@param:     oModel - Modelo de dados
@param:     nOperation - Opcao escolhida pelo usuario no menu (incluir/alterar/excluir)
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos
*/
Static Function VldActveMd( oModel, nOperation )
	Local lRetorno  := .t.
	Local nQtdPre   := NJR->( NJR_AUTENT ) + NJR->( NJR_AUTSAI )

	// Validação de assinatura do ctrato
	IF nOperation == MODEL_OPERATION_UPDATE
		If NJR->NJR_STSASS == 'F'
			Help( ,, STR0034,, STR0082, 1, 0 )  //"AJUDA"###"Não é possivel excluir este contrato, pois ja foi confirmado ou esta em execução. Este contrato somente pode ser -Finalizado- ou - Encerrado-."
			lRetorno := .f.
		EndIF
	EndIF

	If nOperation == MODEL_OPERATION_DELETE
		If NJR->( NJR_STATUS ) <> "P" .Or. nQtdPre > 0
			Help( ,, STR0031,, STR0037, 1, 0 ) //"AJUDA"###"Não é possivel excluir este contrato, pois ja foi confirmado ou esta em execução. Este contrato somente pode ser -Finalizado- ou - Encerrado-."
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

		If cStatus $ "F|E"
			Help( , , STR0031, , STR0038, 1, 0 ) //"AJUDA"###"Contrato ja foi Finalizado ou Encerrado! não pode ser alterado."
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
	Local lContinua     := .T.
	Local nOperation    := oModel:GetOperation()
	Local cCodEnt       := oModel:GetValue( "NJRUNICO", "NJR_CODENT" )
	Local cLojEnt       := oModel:GetValue( "NJRUNICO", "NJR_LOJENT" )
	Local cTipo     	:= oModel:GetValue( "NJRUNICO", "NJR_TIPO" )
	Local cSafra        := oModel:GetValue( "NJRUNICO", "NJR_CODSAF" )
	Local cProd     	:= oModel:GetValue( "NJRUNICO", "NJR_CODPRO" )

	If nOperation == MODEL_OPERATION_INSERT 
		//Função para não permitir dois contratos com a mesma entidade e safra [OGA390]
		lContinua := OGA390B(xFilial("NJR"), cCodEnt, cLojEnt, cSafra, cProd, cTipo)		
	EndIf

	If lContinua .AND. nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE
		//Função para validar entidade 
		lContinua := OGA290ENT( cCodEnt, cLojEnt) 

		If lContinua .And. !OGA260CADEN(oModel)
			Return .F.
		EndIf
	EndIf

Return(lContinua)


/** {Protheus.doc} GrvModelo
Função que grava o modelo de dados após a confirmação

@param:     oModel - Modelo de dados
@return:    .t. - sempre verdadeiro
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OGA290 - Contratos
*/
Static Function GrvModelo( oModel )
	Local nOperation    := oModel:GetOperation()
	Local cModelo       := oModel:GetValue( "NJRUNICO", "NJR_MODELO" )
	Local cTipFix       := oModel:GetValue( "NJRUNICO", "NJR_TIPFIX")
	Local oModelNJR := oModel:GetModel( "NJRUNICO" )

	// Gravar Histórico Automaticamente
	If nOperation == MODEL_OPERATION_INSERT
		AGRGRAVAHIS(,,,,{"NJR",xFilial("NJR")+oModelNJR:Getvalue('NJR_CODCTR'),"3",STR0011}) //Incluir
	elseIf nOperation == MODEL_OPERATION_UPDATE
		AGRGRAVAHIS(,,,,{"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"4",STR0012}) //Alterar 
		lDelTitFin(NJR->NJR_CODCTR,NJR->NJR_CODENT,NJR->NJR_LOJENT)//exclui as previsões 

	elseIf nOperation == MODEL_OPERATION_DELETE
		AGRGRAVAHIS(,,,,{"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"5",STR0018}) //Excluir
		lDelTitFin(NJR->NJR_CODCTR,NJR->NJR_CODENT,NJR->NJR_LOJENT)//exclui as previsões 
	Endif

	If nOperation == MODEL_OPERATION_UPDATE
		If cModelo == "1"
			oModel:SetValue( "NJRUNICO", "NJR_MODELO", "2" )
		EndIf
		If cModelo == "2"
			oModel:SetValue( "NJRUNICO", "NJR_STATUS", "P" )
		EndIf
	EndIf

	If nOperation == MODEL_OPERATION_INSERT .Or. ( nOperation == MODEL_OPERATION_UPDATE .And. oModelNJR:Getvalue('NJR_STATUS')=='P' )
		oModelNJR:LOADVALUE('NJR_QSLFCO', oModelNJR:Getvalue('NJR_QTDCTR') )
		oModelNJR:LOADVALUE('NJR_SLDFIS', oModelNJR:Getvalue('NJR_QTDCTR') )

		If cTipFix == "1"
			/*/
			//NN8 - Fixações de Preço do Contrato
			NN8->( dbSetOrder( 1 ) )
			If .Not. NN8->( dbSeek( xFilial( "NN8" ) + oModel:GetValue( "NJRUNICO", "NJR_CODCTR" ) ) )

			If RecLock( "NN8", .t. )
			NN8->( NN8_FILIAL ) := xFilial( "NN8" )
			NN8->( NN8_CODFIX ) := oModel:GetValue( "NJRUNICO", "NJR_CODCTR" )
			NN8->( NN8_ITEM   ) := "001"
			NN8->( NN8_DATA   ) := oModel:GetValue( "NJRUNICO", "NJR_DATA" )
			NN8->( NN8_QTDFIX ) := oModel:GetValue( "NJRUNICO", "NJR_QTDCTR" )
			NN8->( NN8_QTDENT ) := 0
			NN8->( NN8_MOEDA  ) := oModel:GetValue( "NJRUNICO", "NJR_MOEDA" )
			NN8->( NN8_TXMOED ) := 0
			NN8->( NN8_VLRUNI ) := oModel:GetValue( "NJRUNICO", "NJR_VLRUNI" )
			NN8->( NN8_VALTOT ) := oModel:GetValue( "NJRUNICO", "NJR_VLRTOT" )
			NN8->( NN8_STATUS ) := "F"
			NN8->( msUnLock() )
			EndIf

			EndIf
			/*/
		EndIf

	EndIf

	//--<< Inicio Tratamento Composição de Preço >>--

	IF ( nOperation == MODEL_OPERATION_INSERT .OR.  nOperation == MODEL_OPERATION_UPDATE )
		fGrvComPrc( aGrvNKA , nOperation ) //--<< Grava/Atualiza composição de preço >>--
	ElseIF ( nOperation == MODEL_OPERATION_DELETE )
		fDelComPrc() //--<< Deleta a Composição de Preço >>--
	EndIF

	//--<< Fim    Tratamento Composição de Preço >>--       

	FWFormCommit( oModel )

	If ExistBlock( "OG332APG" )
		ExecBlock( "OG332APG", .f., .f. )
	EndIf

Return( .t. )

/** {Protheus.doc} fTrgFavore
Trigger NN7 contrato de Vendas
@author:    Agro
@since:     15/12/2016
@Uso:       OGA280
*/
Static Function fTrgFavore ( oParModel )
	Local oModel		:= oParModel:GetModel()
	Local oNN7 		    := oModel:GetModel( "NN7UNICO" )
	Local cCliente      := ""

	dbSelectArea("SA1")
	dbSetOrder(1)

	if dbSeek(xFilial('SA1')+oNN7:GetValue( "NN7_CODFAV" )+oNN7:GetValue( "NN7_LOJFAV" ))
		cCliente := SA1->A1_NOME
		oNN7:LoadValue( "NN7_NLJFAV", SA1->A1_NREDUZ)	    
	else
		cCliente := ""
		oNN7:LoadValue( "NN7_NLJFAV", "")			
	endif

Return( cCliente )

/** {Protheus.doc} OGA290C
Rotina para que confirmação do contrato para que o mesmo possa ser utilizado

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA290C( cAlias, nReg, nAcao )
	Local aAreaAtu      := GetArea()
	Local cStatus       := "A"
	Local nQtdAut       := 0
	Local aFina040      := {}
	Local lRetorno      := .T.
	Local lContinua     := .T.

	Private lMsErroAuto := .f.

	// -- Validações Padrão Antes de Confirmar -- //

	If NJR->NJR_MODELO = "1"
		Help( ,,STR0031,, STR0039, 1, 0 ) //"AJUDA"###"Pre-Contratos nao podem ser confirmados, altere para Contrato para depois confirmar."
		lRetorno    := .f.
		lContinua   := .f.
	ElseIF .Not. NJR->NJR_VLRUNI > 0
		Help( ,,STR0034,, STR0081, 1, 0 ) //"AJUDA"###"Contrato nao pode ser confirmado.Valor unitario invalido. Informe composição de preços."
		lRetorno    := .f.
		lContinua   := .f.
	ElseIf .Not. vTotFinTit( NJR->NJR_CODCTR, NJR->NJR_VLRTOT )   //"A soma das quantias nos itens dos Titulos do Contrato esta divergente do Contrato!"
		lRetorno        := .f.
		lContinua   := .f.
	ElseIf NJR->( NJR_MODELO ) $ "2|3"
		Do Case 
			Case NJR->NJR_STATUS == "P"
			// Não permite confirmar se houver outro contrato Confirmado ou Iniciado com a mesma Entidade e Safra
			lRetorno    := OGA390B(xFilial("NJR"), NJR->NJR_CODENT , NJR->NJR_LOJENT , NJR->NJR_CODSAF, NJR->NJR_CODSAF , NJR->NJR_TIPO )
			lContinua   := lRetorno
			OtherWise
			Help( ,,STR0031,, STR0092 , 1, 0 ) //"AJUDA"###"Somente Contratos com estatus de previstos podem ser Confirmados"
			lRetorno    := .f.
			lContinua   := .f.
		EndCase
	EndIF
	// -- Fim Validações Padrão Antes de Confirmar -- //

	//-- PE para Validações  --//
	IF lContinua .And. ( (ExistBlock("OG290COK")) )
		If (! ExecBlock("OG290COK",.F.,.F.) )
			lContinua   := .F.
			lRetorno    := .F.
		EndIf
	EndIf
	//-------------------------------------//


	IF lContinua
		If NJR->( NJR_MODELO ) $ "2|3" .And. NJR->( NJR_STATUS ) = "P"

			// Não permite confirmar se houver outro contrato Confirmado ou Iniciado com a mesma Entidade e Safra
			//lRetorno := OGA390B(xFilial("NJR"), NJR->( NJR_CODENT ) , NJR->( NJR_LOJENT ) , NJR->( NJR_CODSAF ), NJR->( NJR_CODSAF ) , NJR->( NJR_TIPO ) )
			//if lRetorno = .F.
			//  Return .F.
			//endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ A ocorrencia 23 (ACS), verifica se o usuario poder  ou n„o   ³
			//³ efetuar substituicao de titulos provisorios.                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF !ChkPsw( 23 )    
				Help( ,,STR0031,, STR0102 , 1, 0 )
				Return .F.
			EndIf

			//"Deseja realmente confirmar o contrato?"
			If AGRGRAVAHIS(STR0040,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"N") = 1

				BEGIN TRANSACTION

					NJ0->( dbSetOrder( 1 ) )
					NJ0->( dbSeek( xFilial( "NJ0" ) + NJR->( NJR_CODENT + NJR_LOJENT ) ) )

					NN7->( dbSetOrder( 1 ) )
					NN7->( dbSeek( xFilial( "NN7" ) + NJR->( NJR_CODCTR ) ) )
					While .Not. NN7->( Eof() ) .And. NN7->( NN7_FILIAL ) = xFilial( "NN7" ) .And. NN7->( NN7_CODCTR ) = NJR->( NJR_CODCTR )
						//--verifica a entidade informada na NN7
						NJ0->( dbSetOrder( 1 ) )

						if NJ0->( dbSeek( xFilial( "NJ0" ) + NN7->( NN7_CODFAV + NN7_LOJFAV ) ) )

							//--SE CODCOMP ESTIVER VAZIO REALIZA A INCLUSAO DO TIT. RECEBER
							If Empty(NN7->NN7_CODCOM)
								nVlrTit := NN7->( NN7_VALOR )
								nVlrCrz := xMoeda( nVlrTit, NJR->( NJR_MOEDA ), 1, dDataBase)
			
								aFina040 := {}
								aAdd( aFina040, { "E1_PREFIXO" , "CTR"                      , Nil } )
								aAdd( aFina040, { "E1_NUM"     , NJR->( NJR_CODCTR )        , Nil } )
								aAdd( aFina040, { "E1_PARCELA" , NN7->( NN7_PARCEL )        , Nil } )
								aAdd( aFina040, { "E1_TIPO"    , "PR "                      , Nil } )
								aAdd( aFina040, { "E1_CLIENTE" , NJ0->( NJ0_CODCLI ) 		, Nil } )
								aAdd( aFina040, { "E1_LOJA"    , NJ0->( NJ0_LOJCLI ) 		, Nil } )
								aAdd( aFina040, { "E1_EMISSAO" , dDataBase                  , Nil } )
								aAdd( aFina040, { "E1_VENCTO"  , NN7->( NN7_DTVENC )        , Nil } )
								aAdd( aFina040, { "E1_VALOR"   , nVlrTit                    , Nil } )
								aAdd( aFina040, { "E1_MOEDA"   , NJR->( NJR_MOEDA )     	, Nil } )
								aAdd( aFina040, { "E1_VLCRUZ"  , nVlrCrz                    , Nil } )
								aAdd( aFina040, { "E1_HIST"    , STR0042                    , Nil } ) //"Tit. Prov. Ctr. Orig."
			
								aAdd( aFina040, { "E1_ORIGEM"  , "OGA290"                   , Nil } )
								aAdd( aFina040, { "E1_CTROG" , NJR->( NJR_CODCTR )      	, Nil } )
			
								If Val(GetVersao(.F.)) <= 11
									aAdd( aFina040, { "E1_CTROG"   , NJR->( NJR_CODCTR )     , Nil } )
									aAdd( aFina040, { "E1_CODSAF"  , NJR->( NJR_CODSAF )     , Nil } )
								endif
			
								MsExecAuto( { |x,y| Fina040( x, y ) }, aFina040, 3 )
								If lMsErroAuto
									DisarmTransaction()     // Tenho q ter o DisarmTransaction antes do mostraErro, pois enquanto o usuario estiver com tela de erro aberta, todos os regs. stão travados.
									MostraErro()
									lContinua   := .f.
									lRetorno    := .f.
									Return( lRetorno )
									//Exit  Exit Substituido por return, para não cair no DisarmTransaction um pouco mais abaixo
								EndIf
							
							//--SE CODCOMP COM CONTEUDO REALIZA A INCLUSAO DO TIT. PAGAR
							ElseIf !Empty(NN7->NN7_CODCOM)
						
								/** Gera titulos provisórios no financeiro */
								cPrefixo    := PadR( "CTR", TamSX3( "E2_PREFIXO" )[1] )
								cNumero 	:= PadR( NJR->( NJR_CODCTR ), TamSX3( "E2_NUM" )[1] )
								cTipTit    	:= PadR( "PR", TamSX3( "E2_TIPO" )[1] )
								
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
								aAdd( aFina050, { "E2_HIST"    , "Tit. Prov. Ctr. Orig. Compl."    , Nil } ) 	//"Tit. Prov. Ctr. Orig."
								aAdd( aFina050, { "E2_ORIGEM"  , "OGA290"                   , Nil } )
			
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
							EndIf
						EndIF
						NN7->( dbSkip() )
					EndDo

					If lContinua
						If NJR->( NJR_OPEFUT ) = "1"
							If RecLock( "NJR", .f. )
								NJR->( NJR_STATUS ) := "A"
								NJR->( MsUnLock() )
							EndIf
							/*
							BeginSql Alias "QryZ"
							Select
							Count( * ) As Total
							From
							%Table:NNN% NNN, %Table:NJI% NJI, %Table:NJR% NJR
							Where
							NJI.NJI_CODIGO = NNN.NNN_CODIGO And
							NJI.NJI_OPEFUT = %exp:"1"% And
							NJI.%NotDel% And
							NJR.NJR_CODCTR = NNN.NNN_CODCTR And
							NJR.NJR_CODCTR = %exp:NJR->( NJR_CODCTR )% And
							NJR.%NotDel% And
							NNN.%NotDel%
							EndSql
							If QryZ->( Eof() ) .Or. QryZ->( Total ) <= 0
							MsgRun( STR0043, STR0044 , {|| lContinua := GeraNJI( ) } ) //"Gerando Movimento Fiscal..."###"Movimento Fiscal"
							EndIf
							QryZ->( dbCloseArea( ) )
							*/
						EndIf
					EndIf

					If lContinua
						// Atualiza as quantidades autorizadas do contrato
						OGX010QAut()
						//ATUALIZA O FINACEIRO
						If NJR->(NJR_QTSFCO) - NJR->(NJR_QTEFCO)  > 0
							OGA250ATUF(NJR->( NJR_CODCTR ) , NJR->(NJR_QTSFCO) - NJR->(NJR_QTEFCO) , "2")
						Endif
						//END TRANSACTION                   //Colocado aqui para Garantir q os Registros não fique travados se o usuario não sair da Mensagem
						MsgInfo( STR0045, STR0046 ) //"Contrato Confirmado com Sucesso!!!"###"Confirmação do Contrato"
						lRetorno := .t.
					Else
						DisarmTransaction()
						lRetorno := .f.
					EndIf

				END TRANSACTION 
			Else 
				lRetorno := .f.
			EndIf
		Else
			Help( ,,STR0031,, STR0047, 1, 0 ) //"AJUDA"###"Este contrato ja foi confirmado..."
			lRetorno := .f.
		EndIf
	EndIf

	RestArea( aAreaAtu )
Return( lRetorno )


/** {Protheus.doc} GeraNJI

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       OG - Originação de Grãos
*/
Static Function GeraNJI( lEstorn, cDocFis )
	Local lRetorno  := .t.
	Local aAreaAtu  := GetArea()
	// Local oMdlNJI   := Nil
	// Local oNJI      := Nil
	// Local oNNN      := Nil

	Default lEstorn := .f.
	Default cDocFis := ""

	/*
	If lEstorn
	NJI->( dbSetOrder( 1 ) )
	NJI->( dbSeek( xFilial( "NJI" ) + cDocFis ) )

	oMdlNJI := FWLoadModel( "OGA240" )
	oMdlNJI:SetOperation( MODEL_OPERATION_DELETE )
	oMdlNJI:Activate()
	Else
	oMdlNJI := FWLoadModel( "OGA240" )
	oMdlNJI:SetOperation( MODEL_OPERATION_INSERT )
	oMdlNJI:Activate()
	oNJI := oMdlNJI:GetModel( "NJIUNICO" )
	oNNN := oMdlNJI:GetModel( "NNNUNICO" )

	oNJI:SetValue( "NJI_MODELO" , "S" )
	oNJI:SetValue( "NJI_TIPO"   , "4" )
	oNJI:SetValue( "NJI_CODENT" , NJR->( NJR_CODENT ) )
	oNJI:SetValue( "NJI_LOJENT" , NJR->( NJR_LOJENT ) )
	oNJI:SetValue( "NJI_TABELA" , NJR->( NJR_TABELA ) )
	oNJI:SetValue( "NJI_OPEFUT" , "1" )

	If NJR->( NJR_OPETRI ) = "1"
	oNJI:SetValue( "NJI_OPETRI" , "1" )
	EndIf

	NNY->( dbSetOrder( 1 ) )
	NNY->( dbSeek( FWxFilial( "NNY" ) + NJR->( NJR_CODCTR ) ) )

	oNNN:SetValue( "NNN_ITEM"   , StrZero( 1, TamSX3( "NNN_ITEM" )[1], TamSX3( "NNN_ITEM" )[2] ) )
	oNNN:SetValue( "NNN_CODCTR" , NJR->( NJR_CODCTR ) )
	oNNN:SetValue( "NNN_QTDFCO" , NJR->( NJR_QTDCTR ) )
	oNNN:SetValue( "NNN_QTDFIS" , NJR->( NJR_QTDCTR ) )
	EndIf

	If oMdlNJI:VldData()
	lRetorno    := oMdlNJI:CommitData()
	Else
	OGX007E( oMdlNJI )
	lRetorno := .f.
	EndIf
	oMdlNJI:DeActivate()
	*/

	RestArea( aAreaAtu )
Return( lRetorno )

/** {Protheus.doc} OGA290E
Rotina para utilizada para encerrar o contrato para que o mesmo nao seja mais movimentado

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA290E( cAlias, nReg, nAcao )
	Local aAreaAtu  := GetArea()

	IF ValCancel() 
		Help(, , STR0031, , STR0096, 1, 0 )
		Return(nil)
	EndIf
	If NJR->( NJR_STATUS ) $ "A|I|P"

		If !lGeraPrevF // Validação para anular mesmo sem ter gerado previsão

			If NJR->( NJR_QTEFIS ) = 0 .AND.  NJR->( NJR_QTSFIS )= 0
				//"Deseja realmente encerrar este contrato?"
				If AGRGRAVAHIS(STR0048,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"E") = 1
					If RecLock( "NJR", .f. )
						NJR->( NJR_QTDCTR ) := NJR->( NJR_QTSFCO )
						NJR->( NJR_AUTENT ) := NJR->( NJR_QTEFCO )
						NJR->( NJR_AUTSAI ) := NJR->( NJR_QTSFCO )
						msUnLock()
					EndIf

					lDelTitFin(NJR->NJR_CODCTR,NJR->NJR_CODENT,NJR->NJR_LOJENT)//exclui as previsões 

					//////////////////////////
					// Atualiza qtdes do contrato e saldos
					//////////////////////////
					OGX010QTDS("E")

					MsgInfo( STR0049, STR0050 ) //"Contrato Encerrado com Sucesso!!!"###"Encerramento do Contrato"
				Endif
			Else
				Help( ,,STR0031,,STR0068, 1, 0 ) //"Ajuda"#### "Contrato nao pode ser encerrado. Existe saldo de quantidades."
				Return( Nil )
			EndIf

		Else // Sem Previsão Financeira

			If AGRGRAVAHIS(STR0048,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"E") = 1
				If RecLock( "NJR", .f. )
					NJR->( NJR_QTDCTR ) := NJR->( NJR_QTSFCO )
					NJR->( NJR_AUTENT ) := NJR->( NJR_QTEFCO )
					NJR->( NJR_AUTSAI ) := NJR->( NJR_QTSFCO )
					msUnLock()
				EndIf

				lDelTitFin(NJR->NJR_CODCTR,NJR->NJR_CODENT,NJR->NJR_LOJENT)//exclui as previsões 

				//////////////////////////
				// Atualiza qtdes do contrato e saldos
				//////////////////////////
				OGX010QTDS("E")

				MsgInfo( STR0049, STR0050 ) //"Contrato Encerrado com Sucesso!!!"###"Encerramento do Contrato"
			EndIf
		EndIf // Sem Previsão Financeira 

	Else
		Help( ,,STR0031,, STR0051, 1, 0 ) //"Ajuda"###"Este contrato não pode ser -Encerrado-, pois ja foi -Finalizado-..."
		Return( Nil )
	EndIf

	RestArea( aAreaAtu )
Return( Nil )


/** {Protheus.doc} OGA290F
Rotina para utilizada para finalizar o contrato para que o mesmo nao seja mais movimentado

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA290F( cAlias, nReg, nAcao )
	Local aAreaAtu  := GetArea()

	If ( NJR->( NJR_STSASS ) <> "F" .Or. NJR->( NJR_STSEST ) <> "F" .Or. NJR->( NJR_STSFIS ) <> "F" .Or. NJR->( NJR_STSFIN ) <> "F" .Or. .Not. NJR->( NJR_STATUS ) $ "I" )
		//"Deseja realmente finalizar este contrato?"
		If AGRGRAVAHIS(STR0084,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"F") = 1
			If RecLock( "NJR", .f. )
				NJR->( NJR_STATUS ) := "F"
				msUnLock()
			EndIf
			lDelTitFin(NJR->NJR_CODCTR,NJR->NJR_CODENT,NJR->NJR_LOJENT)//exclui as previsões 
			MsgInfo( STR0052, STR0053 ) //"Contrato Finalizado com Sucesso!!!"###"Finalizacao do Contrato"
		EndIf
	Else
		Help( ,,STR0031,, STR0054, 1, 0 ) //"Ajuda"###"Este contrato não pode ser -Finalizado-, pois ainda não foi -Iniciado- ."
		Return( Nil )
	EndIf

	RestArea( aAreaAtu )
Return( Nil )


/** {Protheus.doc} OGA290R
Rotina para utilizada para reabrir o contrato para que o mesmo seja movimentado

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA290R( cAlias, nReg, nAcao )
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
			If AGRGRAVAHIS(STR0055,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"B") = 1

				//////////////////////////
				// Atualiza quantidades do contrato de acordo com as aditações / supressões
				//////////////////////////
				OGA335AtuQtd()  

				//////////////////////////
				//Atualiza quantidade do contrato e saldos
				//////////////////////////

				OGX010QTDS("P")// Contrato ja foi finalizado, o titulo foi excluido, então deve voltar a ser previsto, para a geração do mesmo.

				//////////////////////////
				//Atualiza autorizações
				//////////////////////////

				OGX010QAut("P")//Deve atualizar com o Status "P", pois este contrato, como está sendo reaberto, não possui título.

				MsgInfo( STR0056, STR0057 ) //"Contrato Reaberto com Sucesso!!!"###"Reabertura do Contrato"
			EndIf
		END TRANSACTION
	Else
		Help( ,,STR0031,, STR0058, 1, 0 ) //"Ajuda"###"Este contrato não pode ser -Reaberto-, pois não esta -Fechado- ou -Encerrado-..."
		Return( Nil )
	EndIf

	RestArea( aAreaAtu )
Return( Nil )


/** {Protheus.doc} OGA290T
Rotina para replicação de contratos de transferencia entre filiais

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA290T( cAlias, nReg, nAcao )
	Local aAreaAtu      := GetArea()
	Local cNewCtr       := Space( TamSX3( "NJR_CODRPC" )[1] )
	Local nRegNJR       := NJR->( Recno() )
	Local nX            := 0

	If NJR->( NJR_MODELO ) = "1"
		Help( ,,STR0031,, STR0059, 1, 0 ) //"AJUDA"###"Pre-Contratos nao podem ser transferidos, altere para Contrato para depois executar a transferencia."
	Else

		If NJR->( NJR_MODELO ) = "2" .And. NJR->( NJR_STATUS ) = "A" .And. Empty( NJR->( NJR_CODRPC ) )
			//"Deseja realmente criar contrato de transferencia?"
			If AGRGRAVAHIS(STR0060,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"O") = 1
				BEGIN TRANSACTION
					/** Gerar contrato de Deposito de 3o. na empresa de destino se for o caso */
					NJ0->( dbSetOrder( 1 ) )
					NJ0->( dbSeek( xFilial( "NJ0" ) + NJR->( NJR_CODENT + NJR_LOJENT ) ) )
					If .Not. Empty( NJ0->( NJ0_CODCRP ) )

						BeginSql Alias 'QryNJ0'
						Select *
						From %table:NJ0% NJ0
						Where NJ0.NJ0_FILIAL = %xFilial:NJ0% And NJ0.NJ0_CODENT = %exp:NJR->( NJR_CODENT )% And NJ0.NJ0_LOJENT = %exp:NJR->( NJR_LOJENT )% And NJ0.%NotDel%
						EndSql
						dbGotop()

						BeginSql Alias 'QryNJR'
						column NJR_DATA As Date

						Select *
						From %table:NJR% NJR
						Where NJR.NJR_FILIAL = %xFilial:NJR% And NJR.NJR_CODCTR = %exp:NJR->( NJR_CODCTR )% And NJR.%NotDel%
						EndSql
						dbGotop()

						BeginSql Alias 'QryNN7'
						column NN7_DTVENC As Date

						Select *
						From %table:NN7% NN7
						Where NN7.NN7_FILIAL = %xFilial:NN7% And NN7.NN7_CODCTR = %exp:NJR->( NJR_CODCTR )% And NN7.%NotDel%
						EndSql
						dbGotop()

						BeginSql Alias 'QryNN8'

						column NN8_DATA   As Date

						Select *
						From %table:NN8% NN8
						Where NN8.NN8_FILIAL = %xFilial:NN8% And NN8.NN8_CODFIX = %exp:NJR->( NJR_CODCTR )% And NN8.%NotDel%
						EndSql
						dbGotop()

						BeginSql Alias 'QryNNY'
						column NNY_DATINI As Date
						column NNY_DATFIM As Date

						Select *
						From %table:NNY% NNY
						Where NNY.NNY_FILIAL = %xFilial:NNY% And NNY.NNY_CODCTR = %exp:NJR->( NJR_CODCTR )% And NNY.%NotDel%
						EndSql
						dbGotop()

						cEmpAntSav := cEmpAnt
						cFilAntSav := cFilAnt

						cNewEmp := Substr( AllTrim( NJ0->( NJ0_CODCRP ) ), 1, 2 )
						cNewFil := Substr( AllTrim( NJ0->( NJ0_CODCRP ) ), 3, 2 )

						SX2->( dbCloseArea( ) )
						NJ0->( dbCloseArea( ) )
						NJR->( dbCloseArea( ) )
						NN7->( dbCloseArea( ) )
						NN8->( dbCloseArea( ) )
						NNY->( dbCloseArea( ) )

						cEmpAnt := cNewEmp
						cFilAnt := cNewFil

						dbSelectArea( "SX2" )

						EmpChangeTable( "NJ0" , cNewEmp , cEmpAntSav , 1 )
						If ( Select( "NJ0" ) == 0 )
							ChkFile( "NJ0" )
						EndIf
						EmpChangeTable( "NJR" , cNewEmp , cEmpAntSav , 1 )
						If ( Select( "NJR" ) == 0 )
							ChkFile( "NJR" )
						EndIf

						EmpChangeTable( "NN7" , cNewEmp , cEmpAntSav , 1 )
						If ( Select( "NN7" ) == 0 )
							ChkFile( "NN7" )
						EndIf

						EmpChangeTable( "NN8" , cNewEmp , cEmpAntSav , 1 )
						If ( Select( "NN8" ) == 0 )
							ChkFile( "NN8" )
						EndIf

						EmpChangeTable( "NNY" , cNewEmp , cEmpAntSav , 1 )
						If ( Select( "NNY" ) == 0 )
							ChkFile( "NNY" )
						EndIf

						NJ0->( dbSetOrder( 5 ) )
						NJ0->( dbSeek( xFilial( "NJ0" ) + cEmpAntSav + cFilAntSav ) )

						cNewCtr := GetSXENum( "NJR", "NJR_CODCTR" )
						ConfirmSX8()

						dbSelectArea( "NJR" )
						If RecLock( "NJR", .t. )
							For nX := 1 to FCount()
								cCampo := FieldName( nX )
								If .Not. Empty( cCampo )
									If Valtype( cCampo ) <> 'M'
										&( "NJR->( " + AllTrim( cCampo ) + " ) := QryNJR->( " + AllTrim( cCampo ) + " )" )
									Endif
								EndIf
							Next nX
							NJR->( NJR_FILIAL ) := xFilial( "NJR" )
							NJR->( NJR_TIPO   ) := "3"
							NJR->( NJR_CODCTR ) := cNewCtr
							NJR->( NJR_CODENT ) := NJ0->( NJ0_CODENT )
							NJR->( NJR_LOJENT ) := NJ0->( NJ0_LOJENT   )                                        
							NJR->( NJR_CODRPC ) := QryNJR->( NJR_CODCTR )
							NJR->( NJR_AUTENT ) := QryNJR->( NJR_AUTENT )
							NJR->( NJR_AUTSAI ) := QryNJR->( NJR_AUTSAI )
							NJR->( NJR_TRANSF ) := "1"
							NJR->( NJR_STATUS ) := "P"
							msUnLock()
						EndIf


						If lGeraPrevF
							While .Not. QryNN7->( Eof() )
								dbSelectArea( "NN7" )
								If RecLock( "NN7", .t. )
									For nX := 1 to FCount()
										cCampo := FieldName( nX )
										If .Not. Empty( cCampo )
											If Valtype( cCampo ) <> 'M'
												&( "NN7->( " + AllTrim( cCampo ) + " ) := QryNN7->( " + AllTrim( cCampo ) + " )" )
											EndIf
										EndIf
									Next nX
									NN7->( NN7_FILIAL ) := xFilial( "NN7" )
									NN7->( NN7_CODCTR ) := cNewCtr
									NN7->(msUnLock())
								EndIf
								QryNN7->( dbSkip() )
							EndDo
						EndIf

						While .Not. QryNN8->( Eof() )
							dbSelectArea( "NN8" )
							If RecLock( "NN8", .t. )
								For nX := 1 to FCount()
									cCampo := FieldName( nX )
									If .Not. Empty( cCampo )
										If Valtype( cCampo ) <> 'M'
											&( "NN8->( " + AllTrim( cCampo ) + " ) := QryNN8->( " + AllTrim( cCampo ) + " )" )
										Endif
									EndIf
								Next nX
								NN8->( NN8_FILIAL ) := xFilial( "NN8" )
								NN8->( NN8_CODFIX ) := cNewCtr
								msUnLock()
							EndIf
							QryNN8->( dbSkip() )
						EndDo

						While .Not. QryNNY->( Eof() )
							dbSelectArea( "NNY" )
							If RecLock( "NNY", .t. )
								For nX := 1 to FCount()
									cCampo := FieldName( nX )
									If .Not. Empty( cCampo )
										If Valtype( cCampo ) <> 'M'
											&( "NNY->( " + AllTrim( cCampo ) + " ) := QryNNY->( " + AllTrim( cCampo ) + " )" )
										Endif
									EndIf
								Next nX
								NNY->( NNY_FILIAL ) := xFilial( "NNY" )
								NNY->( NNY_CODCTR ) := cNewCtr
								msUnLock()
							EndIf
							QryNNY->( dbSkip() )
						EndDo

						cEmpAnt := cEmpAntSav
						cFilAnt := cFilAntSav

						SX2->( dbCloseArea( ) )
						NJ0->( dbCloseArea( ) )
						NJR->( dbCloseArea( ) )
						NN7->( dbCloseArea( ) )
						NN8->( dbCloseArea( ) )
						NNY->( dbCloseArea( ) )

						EmpChangeTable( "NNY" , cEmpAntSav, cNewEmp , 1 )
						If ( Select( "NNY" ) == 0 )
							ChkFile( "NNY" )
						EndIf

						EmpChangeTable( "NN8" , cEmpAntSav, cNewEmp , 1 )
						If ( Select( "NN8" ) == 0 )
							ChkFile( "NN8" )
						EndIf

						EmpChangeTable( "NN7" , cEmpAntSav, cNewEmp , 1 )
						If ( Select( "NN7" ) == 0 )
							ChkFile( "NN7" )
						EndIf

						EmpChangeTable( "NJR" , cEmpAntSav , cNewEmp , 1 )
						If ( Select( "NJR" ) == 0 )
							ChkFile( "NJR" )
						EndIf
						EmpChangeTable( "NJ0" , cEmpAntSav , cNewEmp , 1 )
						If ( Select( "NJ0" ) == 0 )
							ChkFile( "NJ0" )
						EndIf

						QryNJ0->( dbCloseArea( ) )
						QryNJR->( dbCloseArea( ) )
						QryNN7->( dbCloseArea( ) )
						QryNN8->( dbCloseArea( ) )
						QryNNY->( dbCloseArea( ) )

						dbSelectArea( "SX2" )
					EndIf

					NJR->( dbGoto( nRegNJR ) )
					If RecLock( "NJR", .f. )
						NJR->( NJR_TRANSF ) := "1"
						NJR->( NJR_CODRPC ) := cNewCtr
						msUnLock()
					EndIf
					MsgInfo( STR0045, STR0046 ) //"Contrato Confirmado com Sucesso!!!"###"Confirmação do Contrato"
				END TRANSACTION
			EndIf
		Else
			Help( ,,STR0031,, STR0061, 1, 0 ) //"AJUDA"###"Este contrato ja foi movimentado e não pode ser transferido..."
		EndIf
	EndIf

	RestArea( aAreaAtu )
Return( .t. )


/** {Protheus.doc} OGA290V
Rotina para validação do uso do contrato nos campos referentes ao mesmo

@param:     Nil
@author:    Equipe Agroindustria
@since:     01/01/2015
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA290V( cCodigo, lPermiss )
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
			Help( , , STR0031, , STR0062, 1, 0 ) //"AJUDA"###"Nao é permitido o uso de -Pre-Contrato"
			lRetorno := .f.
		EndIf

		/** se o contrato estiver previsto, finalizado ou encerrado nao permite utiliza-lo */
		If NJR->( NJR_MODELO ) = "2" .And. NJR->( NJR_STATUS ) $ "PFE"
			Help( , , STR0031, , STR0063, 1, 0 ) //"AJUDA"###"Status do contrato nao permite movimentacao."
			lRetorno := .f.
		EndIf

	Else
		Help( , , STR0031, , STR0064, 1, 0 ) //"AJUDA"###"Contrato nao localizado na base de dados."
		lRetorno := .f.
	EndIf

	RestArea( aAreaAtu )
Return( lRetorno )

/** {Protheus.doc} OG290VdEn
Função para gatilho de favorecido

@param:     Nil
@author:    Equipe Agroindustria
@since:     12/08/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OG290VdEn()
	Local aAreaAtu  := GetArea()
	Local lRetorno  := .T.
	Local oModel    := FwModelActive()
	Local oNJR 		:= oModel:GetModel("NJRUNICO")
	Local oNN7      := oModel:GetModel("NN7UNICO")

	Local cCodEntT  := oNJR:GetValue("NJR_CODENT")
	Local cLojEntT  := oNJR:GetValue("NJR_LOJENT")

	Local nLinha    := 0
	Local nX        := 0

	NJ0->( dbSelectArea("NJ0") )
	NJ0->( dbSetOrder( 1 ) )
	If NJ0->( dbSeek( xFilial( "NJ0" ) + cCodEntT + cLojEntT ) )
		If .NOT. Empty(NJ0->NJ0_CODCLI)
			nLinha := oNN7:GetLine()
			For nX := 1 to oNN7:Length()
				oNN7:GoLine( nX )
				If .Not. oNN7:IsDeleted()
					oModel:LoadValue( "NN7UNICO", "NN7_CODFAV", NJ0->NJ0_CODENT )
					oModel:LoadValue( "NN7UNICO", "NN7_LOJFAV", NJ0->NJ0_LOJENT )
					oModel:LoadValue( "NN7UNICO", "NN7_NOMFAV", NJ0->NJ0_NOME   )	//Posicione( "SA1", 1, xFilial( "SA1" ) + NJ0->( NJ0_CODCLI + NJ0_LOJCLI ), "A1_NOME" ) )
					oModel:LoadValue( "NN7UNICO", "NN7_NLJFAV", NJ0->NJ0_NOMLOJ )	//Posicione( "SA1", 1, xFilial( "SA1" ) + NJ0->( NJ0_CODCLI + NJ0_LOJCLI ), "A1_NREDUZ" ) )
				EndIf
			Next nX
			oNN7:GoLine( nLinha )
		Else
			Help(,,STR0031,,STR0101+cCodEntT+" - "+cLojEntT,1,0) 	//"AJUDA"#"Favorecido não localizado no cadastro de Entidades (NJ0): " 
			lRetorno := .F.    
		EndIf
	EndIf

	RestArea (aAreaAtu)		
Return( lRetorno )

/** {Protheus.doc} OGA290TAA
Função para gatilho de total

@param:     Nil
@author:    Equipe Agroindustria
@since:     12/08/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Static Function OGA290TAA(oField)

	Local lRetorno  := .T.
	Local oModel        := FwModelActive()

	Local nTotal        := oField:GetValue( "NJR_VLRTOT" )

	oModel:LoadValue( "NN7UNICO", "NN7_VALOR", nTotal )

Return ( lRetorno )

/** {Protheus.doc} oGa290PRC
Rotina para Chamada da função de composicao de precos OGA420
@param:     Nil
@author:    Emerson Coelho
@since:     02/10/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGA290Prc()
	Local oModel        := FWModelActive()
	Local nOperation    := oModel:GetOperation()			//1-View / 3-Insert / 4-Update / 5-Delete / 6-Only Update
	Local oGridNNY  	:= oModel:GetModel( "NNYUNICO" )
	Local oGridNN7  	:= oModel:GetModel( "NN7UNICO" )
	Local aCompPrc  	:= aGrvNKA
	Local cTipoFx       := ''
	Local cNjrCodCtr    := oModel:GetValue( "NJRUNICO", "NJR_CODCTR" )
	Local cProduto  	:= oModel:GetValue( "NJRUNICO", "NJR_CODPRO" )
	Local dDtFixa   	:= dDatabase
	Local nQtfixar      := oModel:GetValue( "NJRUNICO", "NJR_QTDINI" )
	Local cNk7Aplica    := 'V' //Venda
	Local cNjrUm1Pro    := oModel:GetValue( "NJRUNICO", "NJR_UM1PRO" )
	Local cNjrUmPrc     := oModel:GetValue( "NJRUNICO", "NJR_UMPRC" )
	Local nNjrMoeda 	:= oModel:GetValue( "NJRUNICO", "NJR_MOEDA" )
	Local lEditar   	:= IF(nOperation == MODEL_OPERATION_INSERT .or. nOperation == MODEL_OPERATION_UPDATE,.t., .f. )
	Local lTemCmpPrc    := .f.
	Local nX        	:= 0
	Local nLinha        := 0
	Local nNN7Linha		:= 0
	Local nPos			:= 0
	Local nX       		:= 0
	Local nY			:= 0
	Local nCount		:= 0
	Local cItem         := "000"
	Local cParc         := "0"

	IF nOperation == MODEL_OPERATION_INSERT
		cTipoFx     := IIF( AllTrim( oModel:GetValue( "NJRUNICO", 'NJR_TIPFIX' )) == '1' , '1' , '0' )  //--<< njr_tipfix (1=Fixo;2=A Fixar),cTipoFix (1=Previsto,2=Firme)
	Else
		cTipoFx     := IIF( AllTrim( NJR->NJR_TIPFIX ) == '1' , '1' , '0' )  //--<< njr_tipfix (1=Fixo;2=A Fixar),cTipoFix (1=Previsto,2=Firme)
	EndIF

	// --<< Verifica se existe a Fixação >>--
	dbSelectArea( "NN8" )
	NN8->( dbSetOrder( 2 ) )  //Contrato + Tipo + Item Fix
	If NN8->(DbSeek(xFilial( "NN8" ) + cNjrCodCtr + cTipoFx  ))
		lTemCmpPrc  := .t.
		dDtFixa     := NN8->NN8_DATA
		dDEntrIni   := NN8->NN8_DATINI
		dDEntrFim   := NN8->NN8_DATFIN
		IF Len ( AGrvNKA )== 0
			aCompPrc    :=oGa420NKAR( cNjrCodCtr , NN8->NN8_ITEMFX ) //--<< Le a NKA e Recebe Retorno do Array com os Dados >>--
		EndIF
		//Se FOR Firme e Possuir Entregas lEditar = falso
		IF NJR->NJR_TIPFIX == '1' .AND. NN8->NN8_QTDENT > 0
			lEditar := .F.
		EndIf       
	EndIF

	IF ! lTemCmpPrc  //--<< Ainda não existe Composição de preço >>--
		dDEntrIni := CTOD('//')
		dDEntrFim := CTOD('//')
		nLinha := oGridNNY:GetLine()
		For nX := 1 to oGridNNY:Length()
			oGridNNY:GoLine( nX )
			If .Not. oGridNNY:IsDeleted()
				IF dDEntrIni == CTOD('//') .or. oGridNNY:GetValue( "NNY_DATINI" ) < dDEntrIni
					dDEntrIni := oGridNNY:GetValue( "NNY_DATINI" )
				EndIF
				IF dDEntrFim == CTOD('//') .or. oGridNNY:GetValue( "NNY_DATFIM" ) > dDEntrFim
					dDEntrFim := oGridNNY:GetValue( "NNY_DATFIM" )
				EndIF
			EndIF
		Next nX
		oGridNNY:GoLine( nLinha )

		//Validar se os Campos que são necessarios Para Chamar a função não estão Vazio
		Do Case
			Case Empty( cProduto  )
			Help( , , STR0034, , STR0071 , 1, 0 ) //"AJUDA"###"Informe produto para o Contrato"
			Return (.f.)
			Case Empty( dDEntrIni )
			Help( , , STR0034, , STR0072, 1, 0 ) //"AJUDA"###"Informe Cadencia para o Contrato"
			Return (.f.)
			Case Empty( dDEntrFim )
			Help( , , STR0034, , STR0072, 1, 0 ) //"AJUDA"###"Informe Cadencia para o Contrato"
			Return (.f.)
			Case nQtfixar == 0
			Help( , , STR0034, , STR0073, 1, 0 ) //"AJUDA"###"Informe Qtidade para o Contrato"
			Return (.f.)
			Case Empty( cNjrUm1Pro )
			Help( , , STR0034, , STR0074, 1, 0 ) //"AJUDA"###"Informe Unidade de medida para o Contrato"
			Return (.f.)
			Case Empty( nNjrMoeda  )
			Help( , , STR0034, , STR0075, 1, 0 ) //"AJUDA"###"Informe Moeda do Contrato"
			Return (.f.)
		EndCase
	EndIF

	aCompPrc := OGA420( cNjrCodCtr , cProduto , dDtfixa , dDEntrIni , dDEntrFim , nQtfixar , cNk7Aplica, cNjrUm1Pro,cNjrUmPrc,nNjrMoeda,aCompPrc , lEditar )
	aGrvNKA := aCompPrc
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
				IF cTipoFx == "1" //--<< Se for Fixo , Tenho que Atualizar o Vr. do NJRVLRBAS >>-
					oModel:SetValue( "NJRUNICO", "NJR_VLRBAS", aCompPrc[nPosTotal,11] )
				EndIF
				//--<< Calc. Vr Total de acordo com as unidades de medidas (Produto e Contrato)
				//--<< Utilizar NJR_QTDCTR para considerar os aditivo caso houver    
				nVrTotal:= Round(oModel:GetValue( "NJRUNICO", "NJR_QTDCTR" ) * AGRX003(cProduto, oModel:GetValue( "NJRUNICO", "NJR_UMPRC" ), oModel:GetValue( "NJRUNICO", "NJR_VLRUNI" ), TamSX3('NJR_VLRUNI')[2]), TamSX3('NJR_VLRTOT')[2]) 

				oModel:LoadValue( "NJRUNICO", "NJR_VLRTOT", nVrTotal )  //--<< Pula todas as Validações >>--

				//Parametro MV_AGRO001 = .F. --> gera a previsão financeira 
				If !lGeraPrevF
					oModel:LoadValue( "NN7UNICO", "NN7_VALOR", nVrTotal )     //--<< Atualiza o Total no Grid do financeiro >>---
				Else
					//não gera a previsão financeira
					Return .T.				
				EndIf
			EndIF
		EndIF
		
		
		If MSGYESNO("Confirma a geração de informação de compontentes de preço?", "Confirma")
		
			//--INSERIR LINHA COMPONENTES - JATOBA - RETIRAR COMENTARIO
			For nPos := 1 TO Len(aCompPrc)				
				
				If aCompPrc[nPos][16] <> 0
					DbSelectArea("NK7")		//Tabela de Componentes de Preço
					DbSetOrder(1)			//NK7_FILIAL+NK7_CODCOMadmin
					If DbSeek(xFilial("NK7") + aCompPrc[nPos][3] )
						If NK7->NK7_GERFIN $ "2|4"
														
							oModel:GetModel('NN7UNICO'):AddLine()
							
							cItem	:= Soma1(cItem)
							cParc 	:= Soma1(cParc)	
							nValCom := aCompPrc[nPos][16]*nQtfixar		//Vlr unitário do componente * quantidade inicial
							
							oModel:SetValue( "NN7UNICO", "NN7_ITEM"		, cItem)				
							oModel:SetValue( "NN7UNICO", "NN7_CODCOM"	, aCompPrc[nPos][3])
							oModel:SetValue( "NN7UNICO", "NN7_ITMCOM"	, aCompPrc[nPos][4])
							oModel:SetValue( "NN7UNICO", "NN7_PARCEL"	, cParc)
							oModel:SetValue( "NN7UNICO", "NN7_DTVENC"	, dDatabase)
							oModel:SetValue( "NN7UNICO", "NN7_VALOR" 	, nValCom)
						EndIf
					EndIf						
				EndIf
			Next nPos			
				
		EndIf
		
		//--Função para gatilho de favorecido
		OG290VdEn()	
	EndIF

	//--Posiciona na primeira linha da GRID
	oModel:GetModel('NN7UNICO'):GoLine(1)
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
	Local cItemFx    :=''
	Local dDtFixa   := dDatabase
	Local nQtfixar      := oModel:GetValue( "NJRUNICO", "NJR_QTDINI" )
	Local nNjrMoeda := oModel:GetValue( "NJRUNICO", "NJR_MOEDA" )
	Local cProduto  := oModel:GetValue( "NJRUNICO", "NJR_CODPRO" )
	Local lRet          := .f.
	Local cAliasQry     := GetNextAlias()
	Local cMsg          :=''
	Local lMudouFix     := IF(! NJR->NJR_TIPFIX = oModel:GetValue( "NJRUNICO","NJR_TIPFIX" ),.T.,.F. ) //--<< Indica que mudou o tipo de Fixação no Contrato >>--
	Local lTemNN8       := .f. //---<< Indica que já existe composição de precos gravada para o Contrato >>--
	Local lTemComPrc    := IF(Len ( aCompPRC ) == 0 ,.f.,.t.) //--<< Indica que foi na Rotina de composição de preco e tme Algo para Gravar >>-
	Local nPosTotal     := 0
	Local nNN8_VLRUNI   := 0
	/*
	Local nNN8_VALuni   := 0
	Local nNN8_vLrTot   := 0
	Local nNN8_vAlTot   := 0
	*/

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
		cItemFx         := NN8->NN8_ITEMFX
		nNN8_VLRUNI := NN8->NN8_VLRUNI
		/*
		nNN8_VALuni := NN8->NN8_VALUNI
		nNN8_vLrTot := NN8->NN8_VLRTOT
		nNN8_vAlTot := NN8->NN8_VALTOT
		*/
		lTemNN8     := .t.
	EndIF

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
		If lTemComPrc       //Indica q tem Composição de preço então pego os Vrs.Ini da Composição de Preço
			nPosTotal       := aSCAN(aCompPRC, {|aCompPRC| aCompPRC[3] == "TOTAL" }) // Encontro o Valor unitario em 1a Um e 2aUM na composição de preços
			nNN8_VLRUNI     := aCompPrc[ nPosTotal , 11]
			//nNN8_VALUNI   := aCompPrc[ nPosTotal , 16]
			//--<< Calc. Vr Total de acordo com as unidades de medidas (Produto e Contrato)    
			//nNN8_vLrTot := Round( nQtFixar * AGRX003(cProduto, oModel:GetValue( "NJRUNICO", "NJR_UMPRC" ), nNN8_VLRUNI, TamSX3('NJR_VLRUNI')[2]), TamSX3('NN8_VLRTOT')[2]) 
			//nNN8_vAlTot := Round( nQtFixar * AGRX003(cProduto, oModel:GetValue( "NJRUNICO", "NJR_UMPRC" ), nNN8_VALUNI, TamSX3('NJR_VLRUNI')[2]), TamSX3('NN8_VALTOT')[2])
		EndIF

		BEGIN TRANSACTION
			dbSelectArea("NN8")
			NN8->( dbSetOrder(1) )  //Contrato + Tipo + Item Fix
			lGrava:= NN8->(DbSeek(xFilial("NN8") + cNjrCodCtr + cItemFx  ))
			RecLock("NN8", !lGrava )
			NN8->NN8_FILIAL     :=  fWxFilial("NN8")
			NN8->NN8_CODCTR     := cNjrCodCtr
			NN8->NN8_ITEMFX     :=  cItemFx
			NN8->NN8_TIPOFX     :=  IIF( AllTrim( oModel:GetValue( "NJRUNICO", 'NJR_TIPFIX' )) == '1' , '1' , '0' )
			NN8->NN8_DATA       :=  dDtfixa
			NN8->NN8_DATINI     :=  dDEntrIni
			NN8->NN8_DATFIN     :=  dDEntrFim
			NN8->NN8_QTDFIX     :=  nQtfixar
			NN8->NN8_VLRUNI     := nNN8_VlrUni
			/*      
			NN8->NN8_VALUNI     := nNN8_Valuni
			NN8->NN8_VLRTOT     := nNN8_VlrTot
			NN8->NN8_VALTOT     := nNN8_ValTot
			*/

			NN8->NN8_MOEDA 		:=   nNjrMoeda
			NN8->NN8_STATUS     :='1'   //-<< Aberto >>--

			// EnContra Vrs/Vrs.Liquidos Previstos ( retirando os Impostos tipo funrural etc...) --//
			cCodEnt := oModel:GetValue( "NJRUNICO", "NJR_CODENT" )
			cLjaEnt := oModel:GetValue( "NJRUNICO", "NJR_LOJENT" ) 
			cCodPro := oModel:GetValue( "NJRUNICO", "NJR_CODPRO" ) 
			cUM1Pro := oModel:GetValue( "NJRUNICO", "NJR_UM1PRO" ) 
			cUmPrc  := oModel:GetValue( "NJRUNICO", "NJR_UMPRC" ) 
			cTes    := oModel:GetValue( "NJRUNICO", "NJR_TESEST" )
			cTpCtr  := oModel:GetValue( "NJRUNICO", "NJR_TIPO" )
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
			EndIf 

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VALTOT' })
			If nPosCpo > 0
				NN8->NN8_VALTOT :=  aVrSemImps[ nPosCpo,2 ]         
			EndIf 

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VALLIQ' }) 
			If nPosCpo > 0
				NN8->NN8_VALLIQ :=  aVrSemImps[ nPosCpo,2 ]
			EndIf 

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VALLQT' })
			If nPosCpo > 0
				NN8->NN8_VALLQT :=  aVrSemImps[ nPosCpo,2 ] 
			EndIf 

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VLRTOT' })
			If nPosCpo > 0
				NN8->NN8_VLRTOT :=  aVrSemImps[ nPosCpo,2 ]         
			EndIf 

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VLRLIQ' })
			If nPosCpo > 0
				NN8->NN8_VLRLIQ :=  aVrSemImps[ nPosCpo,2 ]
			EndIf 

			nPosCpo         :=  ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VLRLQT' })
			If nPosCpo > 0
				NN8->NN8_VLRLQT :=  aVrSemImps[ nPosCpo,2 ]
			EndIf 

			// FIM EnContra Vrs/Vrs.Liquidos Previstos ( retirando os Impostos tipo funrural etc...) --//
			NN8->(msUnLock())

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

/** {Protheus.doc} OG290VDTFX
Rotina para validação do Campo tipo de Fixação
@param:     Nil
@author:    Emerson Coelho
@since:     020/10/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OG290VDTFX(nOpcao)
	Local oModel        := FWModelActive()
	Local oModelNJR     := oModel:GetModel( "NJRUNICO" )
	Local aSaveArea     := GetArea()
	Local aAreaNN8      := NN8->(GetArea())
	Local lRetorno      := .t.
	Local cTipoFx       := IIF( AllTrim( NJR->NJR_TIPFIX ) == '1' , '1' , '0' )  //--<< njr_tipfix (1=Fixo;2=A Fixar),cTipoFix (1=Previsto,2=Firme)
	Local cNjrCodCtr    := oModelNJR:GetValue( "NJR_CODCTR" )
	Local nOperation    := oModel:GetOperation()

	IF ! NJR->NJR_TIPFIX = oModelNJR:GetValue( "NJR_TIPFIX" ) .and. nOperation == MODEL_OPERATION_UPDATE .AND. nOpcao == '1'
		DbSelectArea("NN8")
		NN8->( dbSetOrder(2) )  //Contrato + Tipo + Item Fix
		If NN8->(DbSeek(xFilial("NN8") + cNjrCodCtr + cTipoFx  ))
			Do Case
				Case NJR->NJR_TIPFIX == '1'
				Help( , , STR0034, , STR0076, 1, 0 ) //'Contrato já possui fixação de preços como Firme, mudando o tipo de fixação para A Fixar , a mesma será Gravada Como Prevista'
				Case NJR->NJR_TIPFIX == '2'
				Help( , , STR0034, , STR0077, 1, 0 ) //"AJUDA"###'Contrato já possui fixação de preços como Prevista, mudando o tipo de fixação para Fixo, a mesma será Gravada Como Firme'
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
	EndIF

	RestArea( aAreaNN8 )
	RestArea( aSaveArea )

Return ( lRetorno )


/** {Protheus.doc} OG290VDPRO
Função que Valida o produto, Verifica se é um Produto Valido e se o mesmo possui
UM. de Preço Cadastrada.
@param  :   nIL
Retorno :  .t. ou .f. Indicando que o produto está ok. 
@author :   Emerson Coelho
@since  :   02/10/2014
@Uso    :       SIGAAGR - Originação de Grãos
*/
Function OG290VDPRO()
	Local oModel    := FWModelActive()
	lOCAL oModelNJR := oModel:GetModel( "NJRUNICO" )
	Local cProduto  := oModelNJR:GetValue( "NJR_CODPRO" )
	Local cTabela   := oModelNJR:GetValue( "NJR_TABELA" )
	Local cUmPreco  := AgrUmPrc ( cProduto )
	Local lRet      := .t.

	IF ! ExistCpo('SB1', cProduto )
		Help( , , STR0034, , STR0078, 1, 0 ) //"AJUDA"###"Produto nao cadastrado."
		lRet :=.f.
	ElseIF Empty(cUmPreco)
		Help( , , STR0034, , STR0079, 1, 0 ) //"AJUDA"###"Produto nao possui UM.Preço."
		lRet := .f.
	ElseIF !Empty(cProduto) .and. !Empty(cTabela) // Validando o produto contra Tabela de Classif.
		lRet := OG290VDTAB()    
	EndIF
	oModelNjr:LoadValue( "NJR_UMPRC" , cUmPreco )
Return( lRet )

/** {Protheus.doc} OGA290nCopy
Função Que pega todos os campos do modelo e retorna-os em array unidimensional

@param:     oModel      Objeto de Model do MVC
@return:    aFldNoCopy      := {,} // Array Com os Campos do modelo de dados passado
@author:    Emerson Coelho
@since:     14/11/2014
@Uso:       OGA280 - Contrato de compra
*/
Function OGA290nCopy( oModel )
	Local nX    := 1
	Local aFieldsAux        := oModel:GetStruct():aFields
	aFldNoCopy          := {}
	for nX:=1 to len( aFieldsAux ) Step 1
		aAdd(aFldNoCopy , aFieldsAux [nX , 3] )
	nExt
Return aFldNoCopy

/** {Protheus.doc} VNJRQTDINI
Função para gatilho Levando a Qtd. para a Cadencia NNY_QTDINT

@param:     Nil
@author:    Equipe Agroindustria
@since:     12/08/2014
@Uso:       SIGAAGR - Originação de Grãos
*/
Static Function VNJRQTDINI(oField)
	Local lRetorno  := .T.
	Local oModel    := FwModelActive()
	Local nQtd      := oField:GetValue( "NJR_QTDINI" )

	oModel:LoadValue( "NNYUNICO", "NNY_QTDINT", nQtd )

Return ( lRetorno )

/** {Protheus.doc} OGA290HIS
Descrição: Mostra em tela de Historico do contrato

@param:     Nil
@author:    Gilson Venturi
@since:     31/03/2015
@Uso:       OGA290 
*/
Function OGA290HIS()
	Local cChaveI := "NJR->("+Alltrim(AGRSEEKDIC("SIX","NJR1",1,"CHAVE"))+")"
	Local cChaveA := &(cChaveI)+Space(Len(NK9->NK9_CHAVE)-Len(&cChaveI))

	AGRHISTTABE("NJR",cChaveA)
Return

/** {Protheus.doc} lDelTitFin
Descrição: Exclui Titulo Financeiro

@param:     Nil
@author:    Vinicius Becher Pagung
@since:     15/04/2015
@Uso:       OGA290 
*/
Static Function lDelTitFin(cCtrDoc, cCodEnt, cLojEnt)
	Local   lContinua   := .t.
	Private lMsErroAuto := .f.

	NJ0->( dbSetOrder( 1 ) )
	NJ0->( dbSeek( xFilial( "NJ0" ) + cCodEnt + cLojEnt ) )

	/** Gera titulos provisórios no financeiro */
	cPrefixo    := "CTR"
	cNumero     := PadR( cCtrDoc, TamSX3( "E2_NUM" )[1] )
	cTipTit     := "PR "

	NN7->( dbSetOrder( 1 ) )
	NN7->( dbSeek( xFilial( "NN7" ) + cCtrDoc ) )
	While .Not. NN7->( Eof() ) .And. NN7->( NN7_FILIAL ) = xFilial( "NN7" ) .And. NN7->( NN7_CODCTR ) = cCtrDoc
				
		If Empty(NN7->NN7_CODCOM)
			NJ0->( dbSetOrder( 1 ) )
			NJ0->( dbSeek( xFilial( "NJ0" ) + cCodEnt + cLojEnt ) )

			cE1_PARC := PADR(Alltrim(NN7->NN7_PARCEL),TAMSX3('E1_PARCELA')[1])      
			aFina040 := {}
	
			dbSelectArea( "SE1" )
			dbSetOrder( 2 )
			If dbSeek( xFilial( "SE1" ) + NJ0->( NJ0_CODCLI ) + NJ0->( NJ0_LOJCLI ) + cPrefixo + cNumero + cE1_PARC + cTipTit)
	
				aAdd( aFina040, { "E1_PREFIXO" , cPrefixo                   , Nil } )
				aAdd( aFina040, { "E1_NUM"     , cNumero                    , Nil } )
				aAdd( aFina040, { "E1_PARCELA" , cE1_PARC                   , Nil } )
				aAdd( aFina040, { "E1_TIPO"    , cTipTit                    , Nil } )
				aAdd( aFina040, { "E1_CLIENTE" , NJ0->( NJ0_CODCLI ), Nil})
				aAdd( aFina040, { "E1_LOJA"    , NJ0->( NJ0_LOJCLI ), Nil})
	
				MsExecAuto( { |x,y| Fina040( x, y ) }, aFina040, 5 )
	
				If lMsErroAuto
					MostraErro()
					lContinua := .f.
					Exit
				EndIf
			endif  
		
		ElseIf !Empty(NN7->NN7_CODCOM)
			NJ0->( dbSetOrder( 1 ) )
			NJ0->( dbSeek( xFilial( "NJ0" ) + NN7->NN7_CODFAV + NN7->NN7_LOJFAV ) )
						
			cE2Parcel := PadR(Alltrim(NN7->NN7_PARCEL), TamSX3( "E2_PARCELA" )[1] )
	
			/*Verifica a existencia de titulo**/
			dbSelectArea( "SE2" )
			dbSetOrder( 1 )
			//If dbSeek( xFilial( "SE2" ) + cPrefixo + cNumero + NN7->( NN7_PARCEL ) + cTipTit +  NJ0->( NJ0_CODFOR ) + NJ0->( NJ0_LOJFOR )  )
			If dbSeek( xFilial( "SE2" ) + cPrefixo + cNumero + cE2Parcel + cTipTit +  NJ0->( NJ0_CODFOR ) + NJ0->( NJ0_LOJFOR )  )
				aFina050 := {}
	
				aAdd( aFina050, { "E2_FILAIL" ,  SE2->E2_FILIAL             , Nil } )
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
		EndIf
		
		NN7->( dbSkip() )
	EndDo
Return(.t.)

/** {Protheus.doc} vTotFinTit
Descrição: Verifica se o total dos titulos do financeiro e o valor total do contrato
@param:     Nil
@author:    Agroindustria
@since:     09/10/2015
@Uso:       OGA290 
*/
Static Function vTotFinTit(cCodCtr, vVrlCtr)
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
		cQuery +=   " AND NN7.NN7_CODCOM = ' '"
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

	EndIf

	If .not. lReturn
		Help( , , STR0034, , STR0035, 1, 0 ) //"AJUDA"###""A soma das quantias nos itens dos Titulos do Contrato esta divergente do Contrato!""
		lRetorno := .f.
	EndIf
Return (lReturn)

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

/** {Protheus.doc} vLojFavNN7
Descrição:  Valida o valor informado na loja da antecipação
@param:     Nil
@author:    Agroindustria
@since:     31/03/2015
@Uso:       OGA280 
*/
static function vLojFavNN7(oFields)
	Local lRetorno  := .T.

	dbSelectArea("SA1")
	dbSetOrder(1)
	if .not.  dbSeek(xFilial('SA1')+oFields:GetValue( "NN7_CODFAV" )+oFields:GetValue( "NN7_LOJFAV" ))
		lRetorno := .f.
	endif
Return ( lRetorno )


/** {Protheus.doc} OG290VDVin
Descrição:  Valida a Quantidade da Cadência Vinculada
@param:     Nil
@author:    Vinicius Pagung
@since:     22/12/2015
@Uso:       OGA280 
*/
Function OG290VDVin()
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
		Help( ,,STR0034,, STR0095 , 1, 0 ) //"AJUDA"###"Cadência Vinculada, Não é Possível Reduzir a Quantidade da Cadência, Verifique o(s) Vinculo(s) do Contrato!"
		lRetorno := .f.
	EndIf
	IF nQtalocada > FWFLDGET('NJR_QTDINI')
		Help( ,,STR0034,, STR0100 , 1, 0 ) //"AJUDA"###"Cadência Vinculada, Não é Possível Reduzir a Quantidade da Cadência, Verifique o(s) Vinculo(s) do Contrato!"
		lRetorno := .f.
	EndIf
Return ( lRetorno )

/** {Protheus.doc} ValLine(oModelGrid, nLinha, cAcao, cCampo,xVrNovo,xVrNovo)
Rotina de Pre validação do modelo
@param oModelGrid Modelo
@param nLinha Linha corrente
@param cAcao  Ação ("DELETE", "SETVALUE", e etc)
@since 12/09/2013
@version 1.1
*/
Function ValLineDLT(oModelNNY, nLinha, cAcao, cCampo,xVrNovo,xVrAnt)
	Local oModel            := FWModelActive()
	Local nOperation        := oModel:GetOperation()
	Local aSaveLines        := FWSaveRows()
	Local oView             := FwViewActive()
	Local lContinua         := .t.
	Local cCodCtr           := FWFLDGET('NJR_CODCTR')
	Local cTpCtrato         := ''
	Local nQtalocada        := 0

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
				Help(,, STR0031,,STR0099 , 1, 0 ) //#Ajuda #"Item não pode ser excluido pois já possui Quantidade empenhada."
				lContinua := .f.
			EndIF
		EndIF
	EndIf
	FWRestRows(aSaveLines)
	oview:refresh()
Return (lContinua)

/** {Protheus.doc} OGA290VNC
Descrição:  Valida o valor se não está cancelado ou finalizado.
@param:     Nil
@author:    Vinicius Becher Pagung
@since:     29/01/2016
@Uso:       OGA290 
*/
Function OGA290VNC()
	Local lRetorno  := .T.

	If NJR->NJR_STATUS == "E"
		Help(,, STR0031,,STR0098, 1, 0 ) //#Ajuda #"Item não pode ser excluido pois já possui Quantidade empenhada."
		lRetorno := .f.
	ElseIf NJR->NJR_STATUS == "F"
		Help(,, STR0031,,STR0097 , 1, 0 ) //#Ajuda #"Item não pode ser excluido pois já possui Quantidade empenhada."
		lRetorno := .f.
	Else
		OGA285(NJR->NJR_TIPO,NJR->NJR_CODCTR)
	endif
Return ( lRetorno )

/** {Protheus.doc} ValCancel
Descrição:  Validação para verificar se existe vinculo e barrar cancelamento caso possuir.
@param:     Nil
@author:    Vinicius Becher Pagung
@since:     17/03/2016
@Uso:       OGA290 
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
	AND NKB_CTRVND = %Exp:cCodCtr%         
	GROUP BY NKB_CTRVND                
	EndSQL

	(cAliasNKB)->( dbGoTop() )
	If !(cAliasNKB)->( Eof() )
		lRet := .t.
	Endif
	(cAliasNKB)->( dbCloseArea() ) 

Return (lRet)

/** {Protheus.doc} OGA290ENT
Descrição:  Validação para verificar se entidade está valida
@param:     Nil
@author:    Ana Laura Olegini
@since:     03/05/2016
@Uso:       OGA290 
*/
Static Function OGA290ENT( cCodEnt, cLojEnt)
	Local lContinua := .T.

	//Acessa a tabela de entidades para a verificação
	DbSelectArea("NJ0") // Entidades
	NJ0->(dbSetOrder(1))
	If NJ0->(dbSeek(xFilial("NJ0")+cCodEnt+cLojEnt))
		//Verifica se esta ativo
		If NJ0->(NJ0_ATIVO) == '2' // 1=Ativo; 2=Inativo
			Help(,,STR0031,,STR0104+NJ0->(NJ0_CODENT)+" "+NJ0->(NJ0_LOJENT),1,0) 		//"AJUDA"#"Cadastro de Entidade está INATIVO e não pode ser usado para esta função. Verifique o cadastro da entidade: "
			Return( .F. )
		EndIf		

		lContinua := AgrEntidOk( "SA1", cCodEnt, cLojEnt )

	EndIf
	If !lContinua
		Help(,,STR0031,,STR0107+cCodEnt+" "+cLojEnt,1,0) 								//"AJUDA"#"Entidade não localizada no cadastro de Entidades (NJ0): "
		Return( .F. )
	EndIf

Return(lContinua)