#INCLUDE "OGA270.ch"
#INCLUDE "PROTHEUS.ch"
#INCLUDE "FWMVCDEF.ch"

/** {Protheus.doc} OGA270
Rotina para cadastro de contratos de compra, venda e ou armazenagem

@param: 	Nil
@author: 	Emerson Coelho
@since: 	01/01/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA270( pcCodEnt, pcLojEnt )
	Local oMBrowse := Nil
	Local cFiltroDef := "NJR_TIPO='4'" + iIf(!Empty(pcCodEnt),".AND.NJR_CODENT='"+pcCodEnt+"'","") + iIf(!Empty(pcLojEnt),".AND.NJR_LOJENT='"+pcLojEnt+"'","")

	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias( "NJR" )
	oMBrowse:SetDescription( STR0001 ) //"Contratos de Deposito Em 3"
	oMBrowse:SetFilterDefault( cFiltroDef )
	oMBrowse:SetMenuDef( "OGA270" )           
	
	oMBrowse:AddLegend( "(NJR_MODELO=='1')"											, "WHITE"		, X3CboxDesc( "NJR_MODELO", "1" )	) //"Pré-Contrato"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='P'"	, "BLUE"		, X3CboxDesc( "NJR_STATUS", "P" )	) //"Previsto"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='A'"	, "GREEN"		, X3CboxDesc( "NJR_STATUS", "A" )	) //"Aberto"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='I'"	, "YELLOW"		, X3CboxDesc( "NJR_STATUS", "I" )	) //"Iniciado"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='E'"	, "BR_CANCEL"	, X3CboxDesc( "NJR_STATUS", "E" )	) //"Cancelado"
	oMBrowse:AddLegend( "(NJR_MODELO=='2'.Or.NJR_MODELO=='3').And.NJR_STATUS=='F'"	, "RED"			, X3CboxDesc( "NJR_STATUS", "F" )	) //"Finalizado"
	oMBrowse:DisableDetails()
	oMBrowse:Activate()
Return( )

/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param: 	Nil
@return:	aRotina - Array com os itens do menu
@author: 	Emerson Coelho
@since: 	01/01/2015
@Uso: 		OGA270 - Contratos
*/
Static Function MenuDef()
	Local aRotina := {}
	Local aRotina1 := {}

	aAdd( aRotina1, { STR0061	, "OGA340(NJR->NJR_CODCTR)"			, 0, 4, 0, Nil } ) //"Autorizações"
	aAdd( aRotina1, { STR0062	, "OGA335(NJR->NJR_CODCTR)"			, 0, 4, 0, Nil } ) //"Adic./Supres."
	aAdd( aRotina1, { STR0063	, "OGA320(NJR->NJR_CODCTR)"			, 0, 4, 0, Nil } ) //"Status"
	aAdd( aRotina1, { STR0064	, "OGC003(NJR->NJR_CODCTR)"			, 0, 4, 0, Nil } ) //"Romaneios"
	aAdd( aRotina1, { STR0068 	, "OGR342(NJR->NJR_CODCTR, NJR->NJR_TIPO)" 	, 0, 4, 0, Nil } ) //"Imprimir Word"

	aAdd( aRotina, { STR0008	, "PesqBrw"        			, 0, 1, 0, .T. } ) //"Pesquisar"
	aAdd( aRotina, { STR0009	, "ViewDef.OGA270"			, 0, 2, 0, Nil } ) //"Visualizar"
	aAdd( aRotina, { STR0010   	, "ViewDef.OGA270"			, 0, 3, 0, Nil } ) //"Incluir"
	aAdd( aRotina, { STR0011   	, "ViewDef.OGA270"			, 0, 4, 0, Nil } ) //"Alterar"
	aAdd( aRotina, { STR0055	, "AGRCONHECIM('NJR')"			, 0, 4,  , .T. } ) //"Conhecimento"
	aAdd( aRotina, { STR0012	, "OGA270C"				, 0, 4, 0, Nil } ) //"Confirmar"
	aAdd( aRotina, { STR0013	, "OGA270E"				, 0, 4, 0, Nil } ) //"Cancelar"
	aAdd( aRotina, { STR0014	, "OGA270F"				, 0, 4, 0, Nil } ) //"Finalizar"
	aAdd( aRotina, { STR0015	, "OGA270R"				, 0, 4, 0, Nil } ) //"Reabrir"
	aAdd( aRotina, { STR0016   	, "ViewDef.OGA270"			, 0, 5, 0, Nil } ) //"Excluir"
	aAdd( aRotina, { STR0017  	, "ViewDef.OGA270"			, 0, 8, 0, Nil } ) //"Imprimir"
	aAdd( aRotina, { STR0071  	, "OGR340"				, 0, 8, 0, Nil } ) //"Imprimir Sintético"
	aAdd( aRotina, { STR0019    	, "ViewDef.OGA270"			, 0, 9, 0, Nil } ) //"Copiar"
	aAdd( aRotina, { STR0059    	, "OGA270HIS"      			, 0, 7, 0, Nil } ) //"Histórico"
	aAdd( aRotina, { STR0065	, aRotina1				, 0, 4, 0, Nil } ) //"Mais ações..."
Return( aRotina )


/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param: 	Nil
@return:	oModel - Modelo de dados
@author: 	Emerson Coelho
@since: 	08/06/2010
@Uso: 		OGA270 - Contratos
*/
Static Function ModelDef()
	Local oStruNJR 	:= FWFormStruct( 1, "NJR" )
	Local oStruNNY 	:= FWFormStruct( 1, "NNY" )
	Local oModel 		:= MPFormModel():New( "OGA270" , {| oModel | PreModelo( oModel ) }, {| oModel | PosModelo( oModel ) }, {| oModel | GrvModelo( oModel ) }  )

	oStruNJR:RemoveField( "NJR_CLASSP" )
	oStruNNY:RemoveField( "NNY_CODCTR" )
	oStruNJR:SetProperty( "NJR_TIPO"   , MODEL_FIELD_INIT 	, {| x | x := "4" }  )
	oStruNJR:SetProperty( "NJR_MODELO" , MODEL_FIELD_INIT 	, {| x | x := "2" }  )
	oStruNJR:SetProperty( "NJR_CODPRO" , MODEL_FIELD_VALID	, FwBuildFeature( STRUCT_FEATURE_VALID,"OG270CODPRO()") )
	oStruNJR:SetProperty( "NJR_TABELA" , MODEL_FIELD_VALID	, FwBuildFeature( STRUCT_FEATURE_VALID,"OG270VDTB()") )
	oStruNJR:SetProperty( "NJR_QTDINI" , MODEL_FIELD_VALID	, {| oField | VNJRQTDINI( oField ) } )
	oStruNJR:SetProperty( "NJR_VLRBAS" , MODEL_FIELD_VALID	, {| oField | ValNJRVLRBAS( oField ) } )

	oStruNJR:AddTrigger( "NJR_VLRBAS", "NJR_VLRTOT", { || .t. }, { | x | fGatVlrUni( x ) } )

	//Validação de Campo - Loja Entidade - Não permitir sair do campo até ser valido o conteudo
	oStruNJR:SetProperty( "NJR_LOJENT" 	, MODEL_FIELD_VALID , FwBuildFeature( STRUCT_FEATURE_VALID,"OGA270ENT()") ) 

	oStruNNY:SetProperty( "NNY_DATINI"	, MODEL_FIELD_VALID	, {| oField | ValNNYDATINI( oField ) } )

	oModel:SetDescription( STR0021 ) //"Contrato de Deposito Em 3"

	oModel:AddFields( "NJRUNICO", /*cOwner*/, oStruNJR,/*bPre*/ , {| oField | fVldPosNJR( oField ) } /*bPost*/, /*bLoad */   )

	oModel:GetModel( "NJRUNICO" ):SetDescription( STR0022 ) //"Dados do Contrato"
	//--<< Campos que nao devem copiar no processo de copia >>--
	cFldsNCopy :=''
	cFldsNCopy += "NJR_CODCTR,NJR_ULTALT,NJR_DATA,NJR_CODRPC,NJR_AUTENT,NJR_AUTSAI,NJR_QTEFCO,NJR_QTEFIS,NJR_VLEFIS,"
	cFldsNCopy += "NJR_QTSEMB,NJR_QTSFCO,NJR_QTSFIS,NJR_VLSFIS,NJR_QSLEMB,NJR_QSLFCO,NJR_SLDFIS,NJR_SLDTO,NJR_QTDRES,"
	cFldsNCopy += "NJR_QTDQUE,NJR_VLRUNI,NJR_VLRTOT,NJR_TRANSF,NJR_MODELO,NJR_MODBAS,NJR_STSASS,NJR_STSFIS,NJR_STSFIN,"
	cFldsNCopy += "NJR_STSEST,NJR_STATUS,NJR_VLRBAS,NJR_QTDINI,NJR_QTDCTR,NJR_MODAL,NJR_INSCPO"
	aFldNCopy  := Separa(cFldsNCopy,',' )
	oModel:GetModel( "NJRUNICO" ):SetFldNoCopy( aFldNcopy ) // Na função Copiar nao copia os campos de retornados em array

	oModel:AddGrid( "NNYUNICO", "NJRUNICO", oStruNNY, , , , { | oGrid | PosGride( oGrid ) } , {|oGrid, lCopy| OGA270CpGr(oGrid, lCopy)} )
	oModel:GetModel( "NNYUNICO" ):SetDescription( STR0023 ) //"Dados do Intervalo de Cadência"
	oModel:GetModel( "NNYUNICO" ):SetUniqueLine( { "NNY_ITEM" } )
	oModel:GetModel( "NNYUNICO" ):SetOptional( .t. )

	oModel:GetModel( "NNYUNICO" ):SetFldNoCopy( Oga270NCopy( oModel:GetModel( "NNYUNICO" ) ) ) // Na função Copiar nao copia os campos de retornados em array


	oModel:SetRelation( "NNYUNICO", { { "NNY_FILIAL", "xFilial( 'NNY' )" }, { "NNY_CODCTR", "NJR_CODCTR" } }, NNY->( IndexKey( 1 ) ) )

	oModel:SetVldActivate( { | oModel | IniModelo( oModel, oModel:GetOperation() ) } )

Return( oModel )


/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina
Funcao AGRColPos no fonte AGRUTIL01 

@param: 	Nil
@return:	oView - View do modelo de dados
@author: 	Emerson Coelho
@since: 	08/06/2010
@Uso: 		OGA270 - Contratos
*/
Static Function ViewDef()
	Local oStruNJR	:= FWFormStruct( 2, "NJR" )
	Local oStruNNY	:= FWFormStruct( 2, "NNY" )
	Local oModel	:= FWLoadModel( "OGA270" )
	Local oView	:= FWFormView():New()

	oStruNJR:RemoveField( "NJR_TIPO"   )
	oStruNJR:RemoveField( "NJR_CLASSP" )
	oStruNJR:RemoveField( "NJR_QTDQUE" )
	oStruNJR:RemoveField( "NJR_CODTSE" )
	oStruNJR:RemoveField( "NJR_DESTSE" )
	oStruNJR:RemoveField( "NJR_TESQTE" )
	oStruNJR:RemoveField( "NJR_TESRSI" )    
	
	If AGRColPos('NJR_TIPALG')  
		oStruNJR:RemoveField( "NJR_TIPALG" )  
	EndIf
	If AGRColPos('NJR_TKPFIS')  
		oStruNJR:RemoveField( "NJR_TKPFIS" )
	EndIf
	If AGRColPos('NJR_TIPMER')  
		oStruNJR:RemoveField( "NJR_TIPMER" )
	EndIf
	If AGRColPos('NJR_CONDPA')  		
		oStruNJR:RemoveField( "NJR_CONDPA" ) 
	EndIf
	If AGRColPos('NJR_DESCPA')  
		oStruNJR:RemoveField( "NJR_DESCPA" )
	EndIf
	If AGRColPos('NJR_VIA')  
		oStruNJR:RemoveField( "NJR_VIA" )
	EndIf
	If AGRColPos('NJR_DESVIA')  
		oStruNJR:RemoveField( "NJR_DESVIA" )
	EndIf
	If AGRColPos('NJR_INCOTE')  
		oStruNJR:RemoveField( "NJR_INCOTE" )
	EndIf
	If AGRColPos('NJR_DESINC')  
		oStruNJR:RemoveField( "NJR_DESINC" )
	EndIf 	

	oStruNJR:SetProperty( "NJR_VLRUNI" , MVC_VIEW_CANCHANGE , .F.)

	oStruNNY:RemoveField( "NNY_CODCTR" )
	If AGRColPos('NNY_MESBOL') 
		oStruNNY:RemoveField( "NNY_MESBOL" )
	EndIf
	If AGRColPos('NNY_DTLFIX') 
		oStruNNY:RemoveField( "NNY_DTLFIX" )
	EndIf
	If AGRColPos('NNY_DTLTKP') 
		oStruNNY:RemoveField( "NNY_DTLTKP" )
	EndIf
	If AGRColPos('NNY_TKPQTD') 
		oStruNNY:RemoveField( "NNY_TKPQTD" )
	EndIf

	oView:SetModel( oModel )
	oView:AddField( "VIEW_NJR", oStruNJR, "NJRUNICO" )
	oView:AddGrid( "VIEW_NNY", oStruNNY, "NNYUNICO" )

	oView:AddIncrementField( "VIEW_NNY", "NNY_ITEM" )

	oView:CreateHorizontalBox( "SUPERIOR" , 60 )
	oView:CreateHorizontalBox( "INFERIOR" , 40 )

	oView:CreateFolder( "GRADES", "INFERIOR")
	oView:AddSheet( "GRADES", "PASTA01", STR0025) //"Cadência"

	oView:CreateHorizontalBox( "PASTA_NNY", 100, , , "GRADES", "PASTA01" )

	oView:SetOwnerView( "VIEW_NJR", "SUPERIOR" )
	oView:SetOwnerView( "VIEW_NNY", "PASTA_NNY" )

	oView:EnableTitleView( "VIEW_NJR" )
	oView:EnableTitleView( "VIEW_NNY" )

	//--					Adicionando Grupos na view						--//
	oStruNJR:AddGroup( 'GRUPOA', ''	    , '', 1 )
	oStruNJR:AddGroup( 'GRUPOB', Chr(09), '', 2 )
	oStruNJR:AddGroup( 'GRUPOC', Chr(09), '', 3 )
	oStruNJR:AddGroup( 'GRUPOD', Chr(09), '', 4 )
	oStruNJR:AddGroup( 'GRUPOE', ''     , '', 5 )

	//-- Atribuindo Todos os Campos ao Grupo D (campos que fica em outras abas) --//
	oStruNJR:SetProperty( '*' , MVC_VIEW_GROUP_NUMBER, 'GRUPOE' )

	//-- Atribuindo os campos ao Grupo A--//
	oStruNJR:SetProperty( 'NJR_CODCTR' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_ULTALT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_DESCRI' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJR:SetProperty( 'NJR_DATA' 	, MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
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
//	oStruNJR:SetProperty( 'NJR_TESQTE' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
//	oStruNJR:SetProperty( 'NJR_TESRSI' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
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

	oView:AddUserButton( STR0064 ,'',{|| OGC003( FwFldGet( "NJR_CODCTR" ) ) } )  //"Romaneios"

	oView:SetCloseOnOk( {||.t.} )

Return( oView )


/** {Protheus.doc} OG270VDTB
Função que valida o campo da tabela de descontos utilizada no contrato

@param: 	oFields - Field da tabela NJ0
@return:	lRetorno - verdadeiro ou falso
@author: 	Emerson Coelho
@since: 	08/06/2010
@Uso: 		OGA270 - Contratos
*/
Function OG270VDTB()
	Local aAreaAtu 	:= GetArea()
	Local lRetorno 	:= .T.
	Local oModel    := FWModelActive()
	Local oModelNJR	:= oModel:GetModel("NJRUNICO")
	Local cTabela	:= oModelNJR:GetValue( "NJR_TABELA" )
	Local cCodPro 	:= oModelNJR:GetValue( "NJR_CODPRO" )
	Local cGrupo	:= ""

	dbSelectArea( "NNI" )
	dbSetOrder( 1 )
	If dbSeek( xFilial( "NNI" ) + cTabela )	.AND. .NOT. AGRTPALGOD(cCodPro)
		//para o campo de cod. do produto preenchido
		If !Empty(NNI->( NNI_CODPRO ))
			If NNI->( NNI_CODPRO ) <> cCodPro
				If !Empty(cCodPro)
					Help( , , STR0026, , STR0027, 1, 0 ) //"AJUDA"###"Tabela nao cadastrada para este produto."
					lRetorno := .f.
				ElseIf Empty(cCodPro)
					Help( , , STR0026, , STR0067, 1, 0 ) //"AJUDA"###"Informar produto compatível com a tabela selecionada."
					lRetorno := .f.
					Return( lRetorno )
				EndIf
			Else
				If ( NNI->( NNI_DATINI ) > dDataBase .Or. NNI->( NNI_DATFIM ) < dDataBase )
					Help( , , STR0026, , STR0028, 1, 0 ) //"AJUDA"###"Tabela fora da validade."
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
					Help( , , STR0026, , STR0066, 1, 0 ) //"Produto não faz parte do grupo da tabela selecionada. Informar produto compatível com a tabela selecionada."##"AJUDA"
					lRetorno := .F.
				ElseIf ( NNI->( NNI_DATINI ) > dDataBase .Or. NNI->( NNI_DATFIM ) < dDataBase )
					Help( , , STR0026, , STR0028, 1, 0 ) //"AJUDA"###"Tabela fora da validade."
					lRetorno := .f.
				EndIf
			Else
				//se produto for vazio, não permitir tabela
				If Empty(cCodPro)
					Help( , , STR0026, , STR0067, 1, 0 ) //"AJUDA"###"Informar produto compatível com a tabela selecionada."
					lRetorno := .f.
					Return( lRetorno )
				EndIf
			EndIf
		EndIf
	ElseIf .NOT. AGRTPALGOD(cCodPro)
		Help( , , STR0026, , STR0029, 1, 0 ) //"AJUDA"###"Tabela nao cadastrada."
		lRetorno := .f.
	EndIf

	RestArea (AAreaAtu )
Return( lRetorno )

/** {Protheus.doc} ValNNYDATINI
Valida o campo NNY_DATINI e automaticamente preenche NNY_DATFIM

@param: 	oField
@return:	lRetorno - verdadeiro ou falso
@author: 	Marlon Richard Trettin
@since: 	18/11/2014
@Uso: 		OGA280
*/
Static Function ValNNYDATINI( oFldNNY )
	Local lRetorno 	:= .T.

	If Empty(oFldNNY:GetValue( "NNY_DATFIM" ))
		oFldNNY:SetValue( "NNY_DATFIM", oFldNNY:GetValue( "NNY_DATINI" ) )
	EndIf

Return( lRetorno )

/** {Protheus.doc} PosGride
Função que valida o gride de dados após a perda do foco ou a confirmação do modelo
Funcao AGRColPos no fonte AGRUTIL01 

@param: 	oGride - Gride do modelo de dados
@return:	lRetorno - verdadeiro ou falso
@author: 	Emerson Coelho
@since: 	08/06/2010   - Refeito 07/07/2016  Inácio Luiz Kolling
@Uso: 		OGA270 - Contratos
*/
Static Function PosGride( oGride )
	Local oModel	  := FwModelActive()
	Local nQtdTot  := oModel:GetValue( "NJRUNICO", "NJR_QTDCTR" )
	Local nSomaTot := AGRSOMACOLSM(oGride,{"NNY_QTDINT"})
	Local nLinha   := 0
	Local nX       := 0

	If FWFLDGET("NJR_MODELO") = "3" .And. Empty(nSomaTot)
		Return .t.
	EndIf
	If nQtdTot <> nSomaTot
		Help(,,STR0026,,STR0030,1,0) //"AJUDA"###"A soma da quantidade nos itens de Cadência do Contrato esta divergente do Contrato!"
		Return .f.
	EndIf

	If AGRColPos('NNY_DTLTKP') .AND. AGRColPos('NNY_DTLFIX')   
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
		Next nX
		oGride:GoLine( nLinha )
	EndIf
Return .t.

/** {Protheus.doc} IniModelo
Função que valida a inicialização do modelo de dados

@param: 	oModel - Modelo de dados
@param: 	nOperation - Opcao escolhida pelo usuario no menu (incluir/alterar/excluir)
@return:	lRetorno - verdadeiro ou falso
@author: 	Emerson Coelho
@since: 	08/06/2010
@Uso: 		OGA270 - Contratos
*/
Static Function IniModelo( oModel, nOperation )
	Local lRetorno 	:= .t.
	Local nQtdPre 	:= NJR->( NJR_AUTENT ) + NJR->( NJR_AUTSAI )

	//If nOperation == MODEL_OPERATION_UPDATE
	//	If NJR->( NJR_STATUS ) <> "P"
	//		Help( ,, "AJUDA",, "Não é possivel alterar este contrato, pois ja foi confirmado. Este contrato somente pode ser -Cancelado-.", 1, 0 )
	//		lRetorno := .f.
	//	EndIf
	//EndIf

	// Validação de assinatura do ctrato
	IF nOperation == MODEL_OPERATION_UPDATE
		If NJR->NJR_STSASS == 'F'
			Help( ,, STR0034,, STR0056, 1, 0 )  //"AJUDA"###"Não é possivel excluir este contrato, pois ja foi confirmado ou esta em execução. Este contrato somente pode ser -Finalizado- ou - Encerrado-."
			lRetorno := .f.
		EndIF
	EndIF

	If nOperation == MODEL_OPERATION_DELETE
		If NJR->( NJR_STATUS ) <> "P" .Or. nQtdPre > 0
			Help( ,, STR0026,, STR0031, 1, 0 ) //"AJUDA"###"Não é possivel excluir este contrato, pois ja foi confirmado ou esta em execução. Este contrato somente pode ser -Finalizado- ou - Cancelado-."
			lRetorno := .f.
		EndIf
	EndIf

Return( lRetorno )


/** {Protheus.doc} PreModelo
Função que valida o modelo de dados após a confirmação

@param: 	oModel - Modelo de dados
@return:	lRetorno - verdadeiro ou falso
@author: 	Emerson Coelho
@since: 	08/06/2010
@Uso: 		OGA270
*/
Static Function PreModelo( oModel )
	Local lRetorno		:= .t.
	Local nOperation	:= oModel:GetOperation()
	Local cStatus		:= oModel:GetValue( "NJRUNICO", "NJR_STATUS" )

	If nOperation == MODEL_OPERATION_UPDATE

		If cStatus $ "F|E"
			Help( , , STR0026, , STR0032, 1, 0 ) //"AJUDA"###"Contrato ja foi Finalizado ou Cancelado! não pode ser alterado."
			lRetorno := .f.
		EndIf

	EndIf

Return( lRetorno )


/** {Protheus.doc} PosModelo
Função que valida o modelo de dados após a confirmação

@param: 	oModel - Modelo de dados
@return:	lRetorno - verdadeiro ou falso
@author: 	Emerson Coelho
@since: 	08/06/2010
@Uso: 		OGA270
*/
Static Function PosModelo( oModel )
	Local lContinua		:= .T.
	Local nOperation	:= oModel:GetOperation()
	Local cCodEnt		:= oModel:GetValue( "NJRUNICO", "NJR_CODENT" )
	Local cLojEnt		:= oModel:GetValue( "NJRUNICO", "NJR_LOJENT" )
	Local cTipo			:= oModel:GetValue( "NJRUNICO", "NJR_TIPO" )
	Local cSafra		:= oModel:GetValue( "NJRUNICO", "NJR_CODSAF" )
	Local cProd			:= oModel:GetValue( "NJRUNICO", "NJR_CODPRO" )

	If nOperation == MODEL_OPERATION_INSERT 
		//Função para não permitir dois contratos com a mesma entidade e safra [OGA390]
		lContinua := OGA390B(xFilial("NJR"), cCodEnt, cLojEnt, cSafra, cProd, cTipo)		
	EndIf

	If lContinua .AND. nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE
		//Função para validar entidade 
		lContinua := OGA270ENT()

		If lContinua .And. !OGA260CADEN(oModel)
			Return .F.
		EndIf
	EndIf	

Return( lContinua )


/** {Protheus.doc} GrvModelo
Função que grava o modelo de dados após a confirmação

@param: 	oModel - Modelo de dados
@return:	.t. - sempre verdadeiro
@author: 	Emerson Coelho
@since: 	08/06/2010
@Uso: 		OGA270 - Contratos
*/
Static Function GrvModelo( oModel )
	Local nOperation 	:= oModel:GetOperation()
	Local cModelo		:= oModel:GetValue( "NJRUNICO", "NJR_MODELO" )
	Local oModelNJR   :=oModel:GetModel( "NJRUNICO" )

	// Gravar Histórico Automaticamente
	If nOperation == MODEL_OPERATION_INSERT
		AGRGRAVAHIS(,,,,{"NJR",xFilial("NJR")+oModelNJR:Getvalue('NJR_CODCTR'),"3",STR0010}) //Incluir
	elseIf nOperation == MODEL_OPERATION_UPDATE
		AGRGRAVAHIS(,,,,{"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"4",STR0011}) //Alterar 
	elseIf nOperation == MODEL_OPERATION_DELETE
		AGRGRAVAHIS(,,,,{"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"5",STR0016}) //Excluir
	Endif

	IF nOperation == MODEL_OPERATION_INSERT .Or. ( nOperation == MODEL_OPERATION_UPDATE .And. oModelNJR:Getvalue('NJR_STATUS')=='P' )

		oModelNJR:LOADVALUE('NJR_QSLFCO', ( oModelNJR:Getvalue('NJR_QTSFCO') - oModelNJR:Getvalue('NJR_QTEFCO') ))
		oModelNJR:LOADVALUE('NJR_SLDFIS', ( oModelNJR:Getvalue('NJR_QTSFIS') - oModelNJR:Getvalue('NJR_QTEFIS') ))

	EndIF

	If nOperation == MODEL_OPERATION_UPDATE
		If cModelo == "1"
			oModel:SetValue( "NJRUNICO", "NJR_MODELO", "2" )
		EndIf
		If cModelo == "2"
			oModel:SetValue( "NJRUNICO", "NJR_STATUS", "P" )
		EndIf
	EndIf

	FWFormCommit( oModel )

Return( .t. )


/** {Protheus.doc} OGA270C
Rotina para que confirmação do contrato para que o mesmo possa ser utilizado

@param: 	Nil
@author: 	Emerson Coelho
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA270C( cAlias, nReg, nAcao )
	Local aAreaAtu		:= GetArea()
	Local cStatus		:= "A"
	Local cNewCtr		:= Space( TamSX3( "NJR_CODRPC" )[1] )
	Local nRegNJR		:= NJR->( Recno() )
	Local nX			:= 0
	Local lRetorno    := .T.

	If NJR->( NJR_MODELO ) = "1"
		Help( ,,STR0026,, STR0033, 1, 0 ) //"AJUDA"###"Pre-Contratos nao podem ser confirmados, altere para Contrato para depois confirmar."
	ElseIf .Not. AgrEntidOk( NJR->( NJR_CODENT ) , NJR->( NJR_LOJENT ) ) //Verifica se a Entidade Esta ok, Tipo For/cli n. Bloqueados
		lRetorno:= .f.		
	Else

		If NJR->( NJR_MODELO ) $ "2|3" .And. NJR->( NJR_STATUS ) = "P"

			// Não permite confirmar se houver outro contrato Confirmado ou Iniciado com a mesma Entidade, Safra e Produto
			lRetorno := OGA390B(xFilial("NJR"), NJR->( NJR_CODENT ) , NJR->( NJR_LOJENT ) , NJR->( NJR_CODSAF ), NJR->( NJR_CODPRO ) , NJR->( NJR_TIPO ) )
			if lRetorno = .F.
				Return .F.
			endif

			//"Deseja realmente confirmar o contrato?"
			If AGRGRAVAHIS(STR0034,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"N") = 1

				BEGIN TRANSACTION

					If RecLock( "NJR", .f. )
						NJR->( NJR_CODRPC ) := cNewCtr
						msUnLock()
					EndIf

					// Atualiza as quantidades autorizadas do contrato
					OGX010QAut()

					/** Gerar contrato de Deposito de 3o. na empresa de destino se for o caso */
					NJ0->( dbSetOrder( 1 ) )
					NJ0->( dbSeek( xFilial( "NJ0" ) + NJR->( NJR_CODENT + NJR_LOJENT ) ) )
					If .Not. Empty( NJ0->( NJ0_CODCRP ) ) .And. SuperGetMV( "MV_ARM334C", .f., .f. )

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
						EmpChangeTable( "NNY" , cNewEmp , cEmpAntSav , 1 )
						If ( Select( "NNY" ) == 0 )
							ChkFile( "NNY" )
						EndIf

						NJ0->( dbSetOrder( 5 ) )
						NJ0->( dbSeek( xFilial( "NJ0" ) + cEmpAntSav + cFilAntSav ) )

						cNewCtr	:= GetSXENum( "NJR", "NJR_CODCTR" )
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
							NJR->( NJR_STATUS ) := cStatus
							msUnLock()
						EndIf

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
						NNY->( dbCloseArea( ) )

						EmpChangeTable( "NNY" , cEmpAntSav, cNewEmp , 1 )
						If ( Select( "NNY" ) == 0 )
							ChkFile( "NNY" )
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
						QryNNY->( dbCloseArea( ) )

						dbSelectArea( "SX2" )

					EndIf

					NJR->( dbGoto( nRegNJR ) )

					If RecLock( "NJR", .f. )
						NJR->( NJR_CODRPC ) := cNewCtr
						msUnLock()
					EndIf

					MsgInfo( STR0036, STR0037 ) //"Contrato Confirmado com Sucesso!!!"###"Confirmação do Contrato"

				END TRANSACTION

			EndIf

		Else

			Help( ,,STR0026,, STR0038, 1, 0 ) //"AJUDA"###"Este contrato ja foi confirmado..."

		EndIf

	EndIf

	RestArea( aAreaAtu )
Return( Nil )

/** {Protheus.doc} OGA270E
Rotina para utilizada para encerrar o contrato para que o mesmo nao seja mais movimentado

@param: 	Nil
@author: 	Emerson Coelho
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA270E( cAlias, nReg, nAcao )
	Local aAreaAtu	:= GetArea()

	//Se NJR_STATUS for A=aberto , I=iniciado ou P=previsto
	If NJR->( NJR_STATUS ) $ "A|I|P"
		If NJR->( NJR_STATUS) == "P"
			Help( ,,STR0026,, STR0072, 1, 0 ) //"Ajuda"###"Contrato com status 'Previsto' não pode ser cancelado. Somente é permitido a operação de 'Excluir'.
			Return ( Nil )
		EndIf
		If NJR->( NJR_QTEFIS ) = 0 .AND.  NJR->( NJR_QTSFIS )= 0

			//"Deseja realmente encerrar este contrato?"
			If AGRGRAVAHIS(STR0039,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"E") = 1

				If RecLock( "NJR", .f. )
					NJR->( NJR_QTDCTR ) := NJR->( NJR_QTSFCO )
					NJR->( NJR_AUTENT ) := NJR->( NJR_QTEFCO )
					NJR->( NJR_AUTSAI ) := NJR->( NJR_QTSFCO )
					NJR->( NJR_STATUS ) := "E"
					msUnLock()
				EndIf

				MsgInfo( STR0040, STR0041 ) //"Contrato Cancelado com Sucesso!!!"###"Encerramento do Contrato"

			EndIf				
		Else
			Help( ,,STR0026,,"Contrato nao pode ser Cancelado. Existe saldo de quantidades.", 1, 0 ) //"Ajuda"#### "Contrato nao pode ser Cancelado. Existe saldo de quantidades."
			Return( Nil )
		EndIf

	Else

		Help( ,,STR0026,, STR0042, 1, 0 ) //"Ajuda"###"Este contrato não pode ser -Cancelado-, pois ja foi -Finalizado-..."
		Return( Nil )

	EndIf

	RestArea( aAreaAtu )
Return( Nil )


/** {Protheus.doc} OGA270F
Rotina para utilizada para finalizar o contrato para que o mesmo nao seja mais movimentado

@param: 	Nil
@author: 	Emerson Coelho
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA270F( cAlias, nReg, nAcao ) 
	Local aAreaAtu	:= GetArea()

	If NJR->( NJR_STSEST ) = "F" .And. NJR->( NJR_STSFIS ) = "F" .And. NJR->( NJR_STATUS ) $ "I"

		//"Deseja realmente finalizar este contrato?"
		If AGRGRAVAHIS(STR0060,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"F") = 1

			If RecLock( "NJR", .f. )
				NJR->( NJR_STATUS ) := "F"
				msUnLock()
			EndIf

			MsgInfo( STR0043, STR0044 ) //"Contrato Finalizado com Sucesso!!!"###"Finalização do Contrato"

		EndIf

	Else

		Help( ,,STR0026,, STR0045, 1, 0 ) //"Ajuda"###"Este contrato não pode ser -Finalizado-, pois ainda não foi -Iniciado- ."
		Return( Nil )

	EndIf

	RestArea( aAreaAtu )
Return( Nil )


/** {Protheus.doc} OGA270R
Rotina para utilizada para reabrir o contrato para que o mesmo seja movimentado

@param: 	Nil
@author: 	Emerson Coelho
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA270R( cAlias, nReg, nAcao )
	Local aAreaAtu	:= GetArea()
	Local lRetorno    := .T.

	If NJR->( NJR_STATUS ) $ "F|E"

		// Não permite reabrir se houver outro contrato Confirmado ou Iniciado com a mesma Entidade, Safra e produto
		lRetorno := OGA390B(xFilial("NJR"), NJR->( NJR_CODENT ) , NJR->( NJR_LOJENT ) , NJR->( NJR_CODSAF ), NJR->( NJR_CODPRO ) , NJR->( NJR_TIPO ) )
		if lRetorno = .F.
			Return .F.
		endif

		BEGIN TRANSACTION

			//"Deseja realmente reabrir este contrato?"
			If AGRGRAVAHIS(STR0046,"NJR",NJR->NJR_FILIAL+NJR->NJR_CODCTR,"B") = 1

				//////////////////////////
				// Atualiza quantidades do contrato de acordo com as aditações / supressões
				//////////////////////////
				OGA335AtuQtd()

				//////////////////////////
				// Atualiza qtdes do contrato e saldos
				//////////////////////////
				OGX010QTDS()

				//////////////////////////
				// Atualiza autorizações
				//////////////////////////
				OGX010QAut()

				MsgInfo( STR0047, STR0048 ) //"Contrato Reaberto com Sucesso!!!"###"Reabertura do Contrato"
			EndIf

		END TRANSACTION

	Else

		Help( ,,STR0026,, STR0049, 1, 0 ) //"Ajuda"###"Este contrato não pode ser -Reaberto-, pois não esta -Fechado- ou -Cancelado-..."
		Return( Nil )

	EndIf

	RestArea( aAreaAtu )
Return( Nil )


/** {Protheus.doc} OGA270V
Rotina para validação do uso do contrato nos campos referentes ao mesmo

@param: 	Nil
@author: 	Emerson Coelho
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA270V( cCodigo, lPermiss )
	Local lRetorno 	:= .t.
	Local aAreaAtu	:= GetArea()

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
			Help( , , STR0026, , STR0050, 1, 0 ) //"AJUDA"###"Nao é permitido o uso de -Pre-Contrato"
			lRetorno := .f.
		EndIf

		/** se o contrato estiver previsto, finalizado ou Cancelado nao permite utiliza-lo */
		If NJR->( NJR_MODELO ) = "2" .And. NJR->( NJR_STATUS ) $ "PFE"
			Help( , , STR0026, , STR0051, 1, 0 ) //"AJUDA"###"Status do contrato nao permite movimentacao."
			lRetorno := .f.
		EndIf

	Else
		Help( , , STR0026, , STR0052, 1, 0 ) //"AJUDA"###"Contrato nao localizado na base de dados."
		lRetorno := .f.
	EndIf

	RestArea( aAreaAtu )
Return( lRetorno )

/** {Protheus.doc} OGA270nCopy
Função Que pega todos os campos do modelo e retorna-os em array unidimensional

@param: 	oModel		Objeto de Model do MVC
@return:	aFldNoCopy		:= {,} // Array Com os Campos do modelo de dados passado
@author: 	Emerson Coelho
@since: 	14/11/2014
@Uso: 		OGA280 - Contrato de compra
*/
Function OGA270nCopy( oModel )
	Local nX	:= 1
	Local aFieldsAux		:= oModel:GetStruct():aFields 
	
	aFldNoCopy			:= {}
	for nX:=1 to len( aFieldsAux ) Step 1
		aAdd(aFldNoCopy , aFieldsAux [nX , 3] )
	nExt
Return aFldNoCopy

/** {Protheus.doc} OGA270CpGr
Função para eliminar linhas do Grid na função cópia
@param:     oObj      - Grid do modelo de dados
            lCopia    - Informa se é função Cópia  
@return:    aLoadGrid - Array com os valores do objeto
@author:    Niara Caetano
@since:     06/10/2018
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function OGA270CpGr(oObj,lCopia) 
	Local aLoadGrid := {}
	Local nLgTam	:= 0
   	Local nX 		:= 0
	
	If lCopia 
		aLoadGrid := FormLoadGrid(oObj, .T.) // faz a carga de dados 
		nLgTam := Len(aLoadGrid)  
		
		For nX := 1 To Len(aLoadGrid)
			If nX > 1            //se houver mais de uma linha na grid, elimina essas linhas				
				aDel(aLoadGrid, nLgTam)  //remove linha da grid
				aSize(aLoadGrid, --nLgTam)
			EndIf
		Next
	Else
		aLoadGrid := FormLoadGrid(oObj, .F.)
	EndIf
	
Return aLoadGrid

/** {Protheus.doc} ValNJRVLRBAS
Preenche automaticamente NJR_VLRUNI

@param: 	oField
@return:	lRetorno - verdadeiro ou falso
@author: 	Gilson Venturi
@since: 	23/03/2014
@Uso: 		OGA260
*/
Static Function ValNJRVLRBAS( oFldNJR )
	Local lRetorno    := .T.

	oFldNJR:SetValue( "NJR_VLRUNI", oFldNJR:GetValue( "NJR_VLRBAS" ) )

Return( lRetorno )

/** {Protheus.doc} VNJRQTDINI
Função para gatilho Levando a Qtd. para a Cadencia NNY_QTDINT

@param: 	Nil
@author: 	Ana Laura Olegini
@since: 	12/08/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function VNJRQTDINI(oField)
	Local lRetorno 	:= .T.
	Local oModel		:= FwModelActive()
	Local nQtd 		:= oField:GetValue( "NJR_QTDINI" )


	oModel:LoadValue( "NNYUNICO", "NNY_QTDINT", nQtd )

Return ( lRetorno )


/** {Protheus.doc} fGatVlrUni
Gatilho no Campo NJR_VLRUNI q dispara para o NJR_VLRTOT


@param: 	Nil
@return:	nPsLiqu - Peso liquido para o romaneio
@author: 	Emerson Coelho
@since: 	08/06/2010
@Uso: 		OGA260 -
*/
Static Function fGatVlrUni( )
	Local nRetorno	:= 0

	//--<< Aplicar no calculo a conversão da unidade de medida
	//--<< Utilizar NJR_QTDCTR para considerar os aditivo caso houver
	nRetorno := Round( FWFLDGET("NJR_QTDCTR" ) * AGRX003( FWFLDGET("NJR_CODPRO"), FWFLDGET("NJR_UMPRC"), FWFLDGET("NJR_VLRBAS" ), TamSX3('NJR_VLRBAS')[2]), TamSX3('NJR_VLRTOT')[2])

Return( nRetorno )

/** {Protheus.doc} OG270CODPRO
Função que Valida o produto, Verifica se é um Produto Valido e se o mesmo possui
UM. de Preço Cadastrada.
@param:   Produto
Retorno:  .t. ou .f. Indicando que o produto está ok.
@author: 	Emerson Coelho
@since: 	02/10/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OG270CODPRO()
	Local oModel	:= FWModelActive()
	Local oModelNJR	:= oModel:GetModel( "NJRUNICO" )
	Local cProduto 	:= oModelNJR:GetValue( "NJR_CODPRO" )
	Local cTabela 	:= oModelNJR:GetValue( "NJR_TABELA" )
	Local cUmPreco	:= AgrUmPrc ( cProduto )
	Local lRet		 	:= .t.

	If AGRTPALGOD(cProduto)
		oModelNJR:LoadValue("NJR_TABELA" , "")
	EndIf

	IF ! ExistCpo('SB1', cProduto )
		Help( , , STR0026, , STR0057, 1, 0 ) //"AJUDA"###"Produto nao cadastrado."
		lRet :=.f.
	ElseIF Empty(cUmPreco) 
		//Help - OGA270UMPRC  - cadastrado no Atusx - Manutenção Agro 12.1.17/Janeiro18
		Help('',1,"OGA270UMPRC") //"AJUDA"###"Produto nao possui UM.Preço."
		lRet := .f.
	ElseIF !Empty(cProduto) .and. !Empty(cTabela) // Validando o produto contra Tabela de Classif.
	    lRet := OG270VDTB()
	EndIF

	If lRet
		oModelNJR:LoadValue( "NJR_UMPRC" , cUmPreco )
	EndIf
Return( lRet )

/** {Protheus.doc} OGA270HIS
Descrição: Mostra em tela de Historico do contrato

@param: 	Nil
@author: 	Gilson Venturi
@since: 	30/03/2015
@Uso: 		OGA270 
*/
Function OGA270HIS()
	Local cChaveI := "NJR->("+Alltrim(AGRSEEKDIC("SIX","NJR1",1,"CHAVE"))+")"
	Local cChaveA := &(cChaveI)+Space(Len(NK9->NK9_CHAVE)-Len(&cChaveI))

	AGRHISTTABE("NJR",cChaveA)
Return

/** {Protheus.doc} OGA270ENT
Descrição:  Validação para verificar se entidade está valida
@param:     Nil
@author:    Ana Laura Olegini
@since:     03/05/2016
@Uso:       OGA270 
*/
Function OGA270ENT()
	Local aAreaAtu  := GetArea()
	Local lContinua := .T.
	Local oModel    := FwModelActive()
	Local oNJR 	:= oModel:GetModel("NJRUNICO")

	Local cCodEnt   := oNJR:GetValue("NJR_CODENT")
	Local cLojEnt   := oNJR:GetValue("NJR_LOJENT")

	//Acessa a tabela de entidades para a verificação
	DbSelectArea("NJ0") // Entidades
	NJ0->(dbSetOrder(1))
	If NJ0->(dbSeek(xFilial("NJ0")+cCodEnt+cLojEnt))
		//Verifica se esta ativo
		If NJ0->(NJ0_ATIVO) == '2' // 1=Ativo; 2=Inativo
			Help(,,STR0026,,STR0069+NJ0->(NJ0_CODENT)+" "+NJ0->(NJ0_LOJENT),1,0) 		//"AJUDA"#"Cadastro de Entidade está INATIVO e não pode ser usado para esta função. Verifique o cadastro da entidade: "
			Return( .F. )
		EndIf		

		lContinua := AgrEntidOk( "SA2", cCodEnt, cLojEnt )

	EndIf
	If !lContinua
		Help(,,STR0026,,STR0070+cCodEnt+" "+cLojEnt,1,0) 								//"AJUDA"#"Fornecedor não localizado no cadastro de Entidades (NJ0): "   
		Return( .F. )
	EndIf

	RestArea (aAreaAtu)
Return(lContinua)


/*{Protheus.doc} fVldPosNJR
Função para validar antes da confirmação do modelo
Função verifica se produto algodão AGRTPALGOD() está no fonte AGRXFUN1.PRW
  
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
			//Help - OGA270VLDPOS - cadastrado no Atusx - Manutenção Agro 12.1.17/Janeiro18
			Help(" ",1,"OGA270VLDPOS ") //Favor informar a tabela de classificação para o produto.
			lRetorno := .F.
		EndIf
	EndIf
Return(lRetorno)