#INCLUDE "OGA250.ch"
#INCLUDE "protheus.ch"
#INCLUDE "fwmvcdef.ch"

/** Variaveis Statics da Rotina
Atenção Com  statics  declaradas  fora  de função, pois ao inicializar a  Var	aParBal := AGRX003E( .f. )
a  rotina  AGRX003E  faz  referencia a uma tabela (DX6) quando  estamos executando  com SIGAADV, tudoOK, porem
se executamos via SIGAMDI, dá  erro de DX6 não existe, a razão é que em MDI, ao clicar na opção de menu o ERP,
possibilita  trocar  de Empresa / filial, o que faz com que	o TOP feche as conexões com o banco,retornando assim
mensagem de erro. Para solucionar o problema inicializei no method Activate ( oModel:SetActivate ) do modelo.
**/ 
Static oBrowseNJJ	:= Nil
Static aParBal		:= nil	    // -- Será inicializada na funcao no Activate do Model (Devido a Error log se executado em MDI )--/	
Static aMtzDes		:= { { "", "" }, { "", "" }, { "", "" } }
Static aVetNK4     	:= {} 
Static lTemNFTrans 	:= .F.
Static lF10Exec    	:= .t.
Static nDecPeso		:= SuperGetMV("MV_OGDECPS",,0)
Static _ChkQldPes 	:= SuperGetMV("MV_OGQLPES",.F.,.F.)   ///Se o parametro não existir considerar como False ( .t. Indica que irá validar o Paracer da Qualidade antes de Pesar ( bloqueando a pesagem se parecer n. Existir)  
Static lEntrAtual   := .F.
Static lChkAgoClas 	:= SuperGetMV("MV_AGOCLAS",.F.,.F.)   ///armazena o valor do parametro, se o parametro não existir considerar como False
Static lExecAgoClas := .f. //lExecAgoClas - variavel que informa se a função AgoClas esta em execução - DAGROGAP-413 

Static __aTab1221   := {"N83"} //tabelas SLC - previsão liberação 1220
Static __lLib1221   := .F. //Proteção de fonte para liberação 12.20 SLC

/** {Protheus.doc} OGA250
Rotina de Romaneio de Compra utilizada para entradas de cargas onde a emissão do documento
do Romaneio é obrigatório. Esta rotina permite a atualização do saldo fisico, porem quando
uma nota fiscal acompanhar o mesmo deve atualizar tambem o saldo fiscal.
//
@param: 	Nil
@author: 	Equipe AgroIndustria
@since: 	01/01/2015
@Uso: 		SIGAAGR
*/
Function OGA250( cAlias, nReg, nAcao )
	Local bTeclaF11 	:= SetKey( VK_F11, { || aIniPad := OGA250INIT( .t. ) } )
	Local bTeclaF12		:= SetKey( VK_F12, { || aParBal:= AGRX003E( .t., 'OGA050001' ) } )
	Local bTeclaF10     := SetKey( VK_F10, { || OGA250VKF10( NJJ->NJJ_CODROM ) } )
	private aFardRom  := {}	

	Private aGravHist	:= {}
	Private aIniPad		:= OGA250INIT( .f. )
	If !FINDFUNCTION("AGRDESCRINNK")
		Help(,,"HELP",,"Falta a função"+" "+"AGRDESCRINNK",1,0)
		Return
	EndIf

	__lLib1221 := AGRTABDIC(__aTab1221) //verifica se array de tabelas existe no dicionario de dados - para proteção fonte SLC

	oBrowseNJJ := FWMBrowse():New()
	oBrowseNJJ:SetAlias( "NJJ" )
	oBrowseNJJ:SetDescription( STR0001 ) //"Romaneios"
	oBrowseNJJ:SetMenuDef( "OGA250" )

	If NJJ->(ColumnPos('NJJ_ORIGEM')) > 0 //Campos novo romaneio
		oBrowseNJJ:SetFilterDefault('NJJ_ORIGEM <> "AGRA500"')
	Endif	

	oBrowseNJJ:AddLegend( "NJJ_STATUS=='0'", "RED"			, X3CboxDesc( "NJJ_STATUS", "0" ) ) //"Pendente"
	oBrowseNJJ:AddLegend( "NJJ_STATUS=='1'", "YELLOW"		, X3CboxDesc( "NJJ_STATUS", "1" ) ) //"Completo"
	oBrowseNJJ:AddLegend( "NJJ_STATUS=='2'", "ORANGE"		, X3CboxDesc( "NJJ_STATUS", "2" ) ) //"Atualizado"
	oBrowseNJJ:AddLegend( "NJJ_STATUS=='3'", "GREEN"		, X3CboxDesc( "NJJ_STATUS", "3" ) ) //"Encerrado"
	oBrowseNJJ:AddLegend( "NJJ_STATUS=='4'", "BR_CANCEL"	, X3CboxDesc( "NJJ_STATUS", "4" ) ) //"Cancelado"

	oBrowseNJJ:aColumns[1]:cTitle := "Sts.Rom."

	bColor02 := { || Iif(NJJ->NJJ_LIBQLD=='0' .or. Empty(NJJ->NJJ_LIBQLD) ,'BR_CINZA', Iif(NJJ->NJJ_LIBQLD=='1','BR_VERDE', Iif(NJJ->NJJ_LIBQLD=='2','BR_VERMELHO', Iif(NJJ->NJJ_LIBQLD=='3','BR_AMARELO', ''))))}
	ADD STATUSCOLUMN oColumn DATA bColor02 DOUBLECLICK { |oBrowseNJJ| OGA250Leg() }  OF oBrowseNJJ

	oBrowseNJJ:aColumns[2]:cTitle := "Par.Qld."

	If cPaisLoc == "ARG" 
		DbSelectArea("SX3")
		DbSetOrder(2)
		If DbSeek("NJJ_STACTP")	
			aLegeC   := {{"1",},{"2",},{"3",},{"4",},{"5",},{"6",},{"7",},{"8",}}
			bColor03 := {|| AGRLEGBWESP(NJJ->NJJ_STACTP,aLegeC)}
			ADD STATUSCOLUMN oColumn DATA bColor03 DOUBLECLICK {|oBrowseNJJ| AGRLENGESP("NJJ_STACTP",aLegeC)} OF oBrowseNJJ
			oBrowseNJJ:aColumns[3]:cTitle := X3TITULO("NJJ_STACTP")
		EndIf  		
	EndIf
	oBrowseNJJ:SetFilterDefault( "NJJ_TIPENT == '0'") //0=Físico;1=Gerencial;2=Simbolico;3=Retenção	

	oBrowseNJJ:DisableDetails()
	oBrowseNJJ:Activate()

	SetKey( VK_F11, bTeclaF11 )
	SetKey( VK_F12, bTeclaF12 )	
	SetKey( VK_F10, bTeclaF10 )

	oBrowseNJJ:DeActivate()
Return ( )

/** {Protheus.doc} MenuDef
Funcao que retorna os itens para construção do menu da rotina

@param: 	Nil
@return:	aRotina - Array com os itens do menu
@author: 	Equipe AgroIndustria
@since: 	01/01/2015
@Uso: 		SIGAAGR
*/
Static Function MenuDef()
	Local aRotina := {},aRotin2 := {}
	Local nx      := 0

	aAdd( aRotina, { STR0006	   	, "PesqBrw"							, 0, 1, 0, .T. } ) //"Pesquisar"
	aAdd( aRotina, { STR0007		, "OGA250Visual()"					, 0, 2, 0, .T. } ) //"Visualizar"
	aAdd( aRotina, { STR0008		, "ViewDef.OGA250"					, 0, 3, 0, .T. } ) //"Incluir"
	aAdd( aRotina, { STR0009		, "ViewDef.OGA250"					, 0, 4, 0, .T. } ) //"Alterar"
	aAdd( aRotina, { STR0081		, "OGA250ATUC"						, 0, 4, 0, .F. } ) //"Atualizar"
	aAdd( aRotina, { STR0010	 	, "OGA250NF"						, 0, 4, 0, .F. } ) //"Confirmar"	
	aAdd( aRotina, { STR0011		, "OGA250REA"						, 0, 4, 0, .F. } ) //"Reabrir"
	aAdd( aRotina, { STR0084		, "OGA250CAN"						, 0, 4, 0, .F. } ) //"Cancelar"
	aAdd( aRotina, { STR0020		, "OGA250VKF10(NJJ->NJJ_CODROM)"	, 0, 4, 0, .F. } ) //"Pesagem"
	aAdd( aRotina, { STR0089    	, "AGRCONHECIM('NJJ')"          	, 0, 4, 0, .F. } ) //"Conhecimento",
	aAdd( aRotina, { STR0012		, "ViewDef.OGA250"			    	, 0, 5, 0, .T. } ) //"Excluir"
	aAdd( aRotina, { STR0013		, "OGR250"							, 0, 8, 0, .T. } ) //"Imprimir"
	aAdd( aRotina, { STR0169		, "SPEDNFE"  						, 0, 4, 0, .F. } ) //"Sped.NFe"
	aAdd( aRotina, { STR0149		, "OGA250HIS"						, 0, 7, 0, .F. } ) //"Histórico"
	aAdd( aRotina, { STR0183		, "OGA250ANA"						, 0, 4, 0, .F. } ) //"Insp.Analise"
	aAdd( aRotina, { STR0331		, "AGOCLAS"							, 0, 4, 0, .T. } ) //"atualizar quantidade fisica e classificação
	If __lLib1221
		aAdd( aRotina, { STR0339		, "OGA250B(.T.,NJJ->NJJ_CODCTR, NJJ->NJJ_CODROM)"	, 0, 4, 0, .F. } ) //"Vincular Fardos"
	EndIf		

	If cPaisLoc == "ARG" 
		DbSelectArea("SX3")
		DbSetOrder(2)
		If DbSeek("NJJ_CARTA")
			aRotin2 :=	{{STR0211,"OGA250CP()"		 		,0,4,0,nil},;
			{STR0212,"OGA250CD"			,0,5,0,nil},;
			{STR0213,"OGA250DD"			,0,4,0,nil},;	
			{STR0214,"OGA250DE"			,0,5,0,nil},;
			{STR0215,"OGA250EC"			,0,5,0,nil},;
			{STR0216,"OGA250RECH(.f.)"		,0,5,0,nil},;
			{STR0217,"OGA250RECH(.t.)"		,0,5,0,nil}}	
			aAdd(aRotina,{STR0218,aRotin2,0,8,0,Nil})
		EndIf		
	EndIf

	//PONTO DE ENTRADA PARA AÇÕES RELACIONADAS
	If ExistBlock('OG250MNU')
		aRetM := ExecBlock('OG250MNU',.F.,.F.)
		If Type("aRetM") == 'A'
			For nx := 1 To Len(aRetM)
				Aadd(aRotina,aRetM[nx])
			Next nx 
		EndIf
	EndIf 

Return( aRotina )

///////////////////////////////////////////////////
Function OGA250Visual()
	Local xRet 

	//FWExecView([ cTitulo ], <cPrograma >, [ nOperation ], [ oDlg ], [ bCloseOnOK ], [ bOk ], [ nPercReducao ], [ aEnableButtons ], [ bCancel ], [ cOperatId ], [ cToolBar ], [ oModelAct ])-> nValor
	xRet := FWExecView( STR0007, "OGA250", MODEL_OPERATION_VIEW ) //"Visualizar"
	fAftOKButton()

Return xRet

/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param: 	Nil
@return:	oModel - Modelo de dados
@author: 	Equipe AgroIndustria
@since: 	01/01/2015
@Uso: 		OGA250 - Romaneio de Compra
*/
Static Function ModelDef()
	Local oStruNJJ := FWFormStruct( 1, "NJJ" )
	Local oStruNJK := FWFormStruct( 1, "NJK" )
	Local oStruNK4 := FWFormStruct( 1, "NK4" )
	Local oStruNJM := FWFormStruct( 1, "NJM" )
	Local oModel
	Local bLinePre := { |oGridModel, nLine, cAction, cIDField, xValue, xCurrentValue| PreLGrdNJM( oGridModel, nLine, cAction, cIDField, xValue, xCurrentValue ) }
	//	Local bPre 	 := { |oGridModel, nLine, cAction, cIDField, xValue, xCurrentValue| PreGrdNJM(oGridModel, nLine, cAction, cIDField, xValue, xCurrentValue ) }
	Local bFldPre  := { |oFldModel, cAction, cIDField, xValue| PreFldNJJ( oFldModel, cAction, cIDField, xValue ) }

	// Ajustado para Execauto
	//Local lSimbolico	:= IsInCallStack( "OGA251" ) // Se foi chamado pelo OGA251, é romaneio simbólico
	Local lSimbolico	:= IsInCallStack( "OGA251" ) .or. Alltrim( FunName() ) == 'OGA251'// Se foi chamado pelo OGA251, é romaneio simbólico

	If NJJ->(ColumnPos('NJJ_ORIGEM')) > 0 //Campos novo romaneio
		oStruNJJ:RemoveField('NJJ_ORIGEM')	
		oStruNJJ:RemoveField('NJJ_FAZ')
		oStruNJJ:RemoveField('NJJ_NMFAZ')
		oStruNJJ:RemoveField('NJJ_TALHAO')
		oStruNJJ:RemoveField('NJJ_DESTAL')
		oStruNJJ:RemoveField('NJJ_CODVAR')
		oStruNJJ:RemoveField('NJJ_DESVAR')
		oStruNJJ:RemoveField('NJJ_EST')
		oStruNJJ:RemoveField('NJJ_DIFFIS')
		oStruNJJ:RemoveField('NJJ_CGC')
	Endif

	//=== Trava campo para edição ===//
	oStruNJJ:SetProperty("NJJ_QPAREC",MODEL_FIELD_WHEN, {|| .f.})		//trava como .F.
	oStruNJJ:SetProperty("NJJ_LIBQLD",MODEL_FIELD_WHEN, {|| .f.})		//trava como .F.

	// Se o parâmetro de que a empresa usa NF de Transito estiver habilitado, insere campo e gatilho
	If SuperGetMV( "MV_OGUSANT",, .F. ) .And. !lSimbolico
		oStruNJJ:AddField( STR0111, STR0112, 'TMP_SERNFT', 'C' , TamSX3("NK2_SERNFT")[1] , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/, .F./*lKey*/, /*lNoUpd*/,   /*lVirtual*/) 	//"Serie NF Tr."##"Série da NF de Transito"
		oStruNJJ:AddField( STR0113, STR0114, 'TMP_NUMNFT', 'C' , TamSX3("NK2_NUMNFT")[1] , 0 , {|| fVldNFTrans() }/*bValid*/, /*bWhen*/, /*aValues*/ ,/*lObrigat*/, /*bInit*/, .F./*lKey*/, /*lNoUpd*/,   /*lVirtual*/) //"NF Transito"##"Número da NF de Transito"
	EndIf

	///=== Define gatilhos ===///
	If lSimbolico
		oStruNJM:AddTrigger( "NJM_QTDFCO", "NJM_QTDFIS", { || .t. }, { | x | fTrgQtdFia( x ) } )   
		oStruNJJ:AddTrigger( "NJJ_QTDFIS", "NJJ_PSSUBT", { || .t. }, { | x | fTrgQtdFis( x ) } )
	EndIf
	oStruNJJ:AddTrigger( "NJJ_TIPO"  , "NJJ_DSTIPO", { || .t. }, { || SubStr( Posicione( "SX5", 1, xFilial("SX5") + "K5" + FwFldGet( "NJJ_TIPO" ), "X5_DESCRI" ), 1, TamSX3( "NJJ_DSTIPO" )[1] ) } )
	oStruNJJ:AddTrigger( "NJJ_TIPO"	 , "NJJ_PSLIQU", { || .t. }, { | x | fTrgPesoLiq( x ) } )
	oStruNJJ:AddTrigger( "NJJ_TABELA", "NJJ_PSLIQU", { || .t. }, { | x | fTrgPesoLiq( x ) } )
	oStruNJJ:AddTrigger( "NJJ_PSSUBT", "NJJ_PSLIQU", { || .t. }, { | x | fTrgPesoLiq( x ) } )
	oStruNJJ:AddTrigger( "NJJ_STSCLA", "NJJ_STATUS", { || .t. }, { | x | fTrgStatus( x ) } )
	oStruNJJ:AddTrigger( "NJJ_STSPES", "NJJ_STATUS", { || .t. }, { | x | fTrgStatus( x ) } )
	oStruNJJ:AddTrigger( "NJJ_PLACA" , "NJJ_CODMOT", { || .T. }, { | x | fTrgPlaca( x ) } )
	oStruNJJ:AddTrigger( "NJJ_CODCTR", "NJJ_CODENT", { || .T. }, { | x | fTrgIncCtr( x ) } )

	//*Gatilhos para limpar campos
	oStruNJJ:AddTrigger( "NJJ_TPFORM", "NJJ_DOCSER", { || .T. }, { | x | fTrgNJJTp1( x ) } )
	oStruNJJ:AddTrigger( "NJJ_TPFORM", "NJJ_DOCNUM", { || .T. }, { | x | fTrgNJJTp2( x ) } )
	oStruNJJ:AddTrigger( "NJJ_TPFORM", "NJJ_DOCEMI", { || .T. }, { | x | fTrgNJJTp3( x ) } )
	oStruNJJ:AddTrigger( "NJJ_TPFORM", "NJJ_DOCESP", { || .T. }, { | x | fTrgNJJTp4( x ) } )
	oStruNJJ:AddTrigger( "NJJ_TPFORM", "NJJ_CHVNFE", { || .T. }, { | x | fTrgNJJTp5( x ) } )
	oStruNJJ:AddTrigger( "NJJ_TPFORM", "NJJ_QTDFIS", { || .T. }, { | x | fTrgNJJTp6( x ) } )
	oStruNJJ:AddTrigger( "NJJ_TPFORM", "NJJ_VLRUNI", { || .T. }, { | x | fTrgNJJTp7( x ) } )
	oStruNJJ:AddTrigger( "NJJ_TPFORM", "NJJ_VLRTOT", { || .T. }, { | x | fTrgNJJTp8( x ) } )

	oStruNJJ:AddTrigger( "NJJ_TPFORM", "NJJ_NFPSER", { || .T. }, { | x | fTrgNJJTp9( x ) } )
	oStruNJJ:AddTrigger( "NJJ_TPFORM", "NJJ_NFPNUM", { || .T. }, { | x | fTrgNJJTp0( x ) } )

	oStruNJJ:AddTrigger( "NJJ_DOCESP", "NJJ_CHVNFE", { || .T. }, { | x | fTrgNJJTpA( x ) } )

	oStruNJM:AddTrigger( "NJM_PERDIV", "NJM_QTDFCO", { || .T. }, { | x | fTrgPerDiv( x ) } )
	oStruNJM:AddTrigger( "NJM_QTDFCO", "NJM_PERDIV", { || .T. }, { | x | fTrgQtdFco( x ) } )

	///=== Define obrigatoriedade ===///
	oStruNJJ:SetProperty("NJJ_TIPO"  ,MODEL_FIELD_OBRIGAT,.F.)
	oStruNJJ:SetProperty("NJJ_CODENT",MODEL_FIELD_OBRIGAT,.F.)
	oStruNJJ:SetProperty("NJJ_LOJENT",MODEL_FIELD_OBRIGAT,.F.)
	oStruNJJ:SetProperty("NJJ_ENTENT",MODEL_FIELD_OBRIGAT,.F.)
	oStruNJJ:SetProperty("NJJ_ENTLOJ",MODEL_FIELD_OBRIGAT,.F.)

	oStruNJM:SetProperty("NJM_CODENT",MODEL_FIELD_OBRIGAT,.F.)
	oStruNJM:SetProperty("NJM_LOJENT",MODEL_FIELD_OBRIGAT,.F.)


	///=== Define validações ===///
	oStruNJJ:SetProperty( "NJJ_TIPO" 	, MODEL_FIELD_VALID , FwBuildFeature( STRUCT_FEATURE_VALID,"OGA250ENT()") ) 
	oStruNJJ:SetProperty( "NJJ_LOJENT" 	, MODEL_FIELD_VALID , FwBuildFeature( STRUCT_FEATURE_VALID,"OGA250ENT()") ) 

	//oStruNJJ:SetProperty( "NJJ_CODENT" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ1( oField, 'NJJ_CODENT' ) } )
	//oStruNJJ:SetProperty( "NJJ_LOJENT" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ1( oField, 'NJJ_LOJENT' ) } )
	oStruNJJ:SetProperty( "NJJ_CODSAF" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ1( oField, 'NJJ_CODSAF' ) } )
	oStruNJJ:SetProperty( "NJJ_CODPRO" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ1( oField, 'NJJ_CODPRO' ) } )
	oStruNJJ:SetProperty( "NJJ_LOCAL" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ1( oField, 'NJJ_LOCAL'  ) } )

	oStruNJJ:SetProperty( "NJJ_DOCSER" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ2( oField ) } )
	oStruNJJ:SetProperty( "NJJ_DOCNUM" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ2( oField ) } )
	oStruNJJ:SetProperty( "NJJ_DOCEMI" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ2( oField ) } )
	oStruNJJ:SetProperty( "NJJ_DOCESP" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ2( oField, 'NJJ_DOCESP' ) } )
	oStruNJJ:SetProperty( "NJJ_CHVNFE" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ2( oField, 'NJJ_CHVNFE' ) } )
	oStruNJJ:SetProperty( "NJJ_TES" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ2( oField ) } )
	oStruNJJ:SetProperty( "NJJ_NFPSER" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ2( oField ) } )
	oStruNJJ:SetProperty( "NJJ_NFPNUM" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ2( oField ) } )

	oStruNJJ:SetProperty( "NJJ_TPFORM" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ3( oField ) } )
	oStruNJJ:SetProperty( "NJJ_QTDFIS" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ3( oField ) } )
	oStruNJJ:SetProperty( "NJJ_VLRUNI" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ3( oField ) } )
	oStruNJJ:SetProperty( "NJJ_VLRTOT" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ3( oField ) } )
	oStruNJJ:SetProperty( "NJJ_FRETE" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ3( oField ) } )
	oStruNJJ:SetProperty( "NJJ_SEGURO" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ3( oField ) } )

	//Ao atualizar o valor do novo campo NJJ_PESO3 o volor deve ser atualizado no campo NJM_QTFCO  - DAGROGAP-446
	oStruNJJ:SetProperty( "NJJ_PESO3" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ3( oField ) } )

	oStruNJJ:SetProperty( "NJJ_PSLIQU" 	, MODEL_FIELD_VALID	, {| oField | fVldNJJ3( oField ) } )

	oStruNJJ:SetProperty( "NJJ_CODAUT" 	, MODEL_FIELD_VALID	, {| oField | fInicTra( oField ) } )

	oStruNJM:SetProperty( "NJM_FRETE" 	, MODEL_FIELD_VALID	, {| oField | fVldFrete( oField ) } )

	oStruNJM:SetProperty( "NJM_LOTCTL"  , MODEL_FIELD_VALID	, FwBuildFeature( STRUCT_FEATURE_VALID,"OG250Lot()") )

	oStruNJJ:SetProperty( "NJJ_DOCSER"  , MODEL_FIELD_WHEN  , {|| .T.}) 
	oStruNJJ:SetProperty( "NJJ_DOCNUM"  , MODEL_FIELD_WHEN  , {||wVldNJJ1('1')} )
	oStruNJJ:SetProperty( "NJJ_DOCEMI"  , MODEL_FIELD_WHEN  , {||wVldNJJ1('1')} )
	oStruNJJ:SetProperty( "NJJ_DOCESP"  , MODEL_FIELD_WHEN  , {||wVldNJJ1('1')} )
	oStruNJJ:SetProperty( "NJJ_QTDFIS"  , MODEL_FIELD_WHEN  , {||wVldNJJ1('1')} )
	oStruNJJ:SetProperty( "NJJ_VLRUNI"  , MODEL_FIELD_WHEN  , {|| .T.} )
	oStruNJJ:SetProperty( "NJJ_VLRTOT"  , MODEL_FIELD_WHEN  , {||wVldNJJ1('1')} )

	oStruNJJ:SetProperty( "NJJ_NFPSER"  , MODEL_FIELD_WHEN  , {||wVldNJJ1('3')} )
	oStruNJJ:SetProperty( "NJJ_NFPNUM"  , MODEL_FIELD_WHEN  , {||wVldNJJ1('3')} )

	oStruNJJ:SetProperty( "NJJ_TES"     , MODEL_FIELD_WHEN  , {||wVldNJJ1('0')} )
	oStruNJJ:SetProperty( "NJJ_MSGNFS"  , MODEL_FIELD_WHEN  , {||wVldNJJ1('0')} )

	oStruNJJ:SetProperty( "NJJ_CHVNFE"  , MODEL_FIELD_WHEN  , {||wVldNJJ2('1')} )

	oStruNJJ:SetProperty( "NJJ_PESO3"  , MODEL_FIELD_WHEN  , {||wVldNJJ2('NJJ_PESO3')} )


	///=== Define inicializadores padrões ===///
	oStruNJM:SetProperty( "NJM_PERDIV" 	, MODEL_FIELD_INIT 	, {| oField | fIniPerDiv( oField ) } )
	oStruNJM:SetProperty( "NJM_QTDFCO" 	, MODEL_FIELD_INIT 	, {| oField | fIniQtdFco( oField ) } )

	If lSimbolico
		oStruNJJ:SetProperty( "NJJ_TIPENT" , MODEL_FIELD_INIT 	, { | | "2" } ) // 2=Simbolico
		oStruNJJ:SetProperty( "NJJ_STSCLA" , MODEL_FIELD_INIT 	, { | | "1" } ) // 1=Classificado
	Else
		oStruNJJ:SetProperty( "NJJ_TIPENT" , MODEL_FIELD_INIT 	, { | | "0" } ) // 0=Físico
	EndIf

	If IsInCallStack( "OGI250" )
		oStruNJJ:SetProperty( "NJJ_CODROM", MODEL_FIELD_INIT  , { | | "" } )
		oStruNJJ:SetProperty( "NJJ_PLACA" , MODEL_FIELD_VALID , {|| .T.} )
	EndIf

	//-- Emerson 23/02/2015 Para Tratar Frete , Seguro,Despesa --//
	oStruNJM:SetProperty( "NJM_FRETE" 	, MODEL_FIELD_INIT 	, {|| FWFLDGET("NJJ_FRETE" ) } )
	oStruNJM:SetProperty( "NJM_SEGURO"	, MODEL_FIELD_INIT 	, {|| FWFLDGET("NJJ_SEGURO") } )
	oStruNJM:SetProperty( "NJM_DESPES"	, MODEL_FIELD_INIT 	, {|| FWFLDGET("NJJ_DESPES") } )		
	oStruNJM:SetProperty( "NJM_MSGNFS"	, MODEL_FIELD_INIT 	, {|| FWFLDGET("NJJ_MSGNFS") } )

	///=== Remove campos do model ===///
	oStruNJK:RemoveField( "NJK_CODROM" )
	oStruNJM:RemoveField( "NJM_CODROM" )
	oStruNK4:RemoveField( "NK4_CODROM" )
	oStruNJJ:RemoveField( "NJJ_TPCLAS" )
	oStruNJK:RemoveField( "NJK_CLASSP" )

	////////////////////////
	// Inicializa o Model //
	////////////////////////
	//MPFORMMODEL():New(   <cID >,   <bPre >,      <bPost >,    <bCommit >                       , <bCancel >)
	oModel := 	  MPFormModel():New( "OGA250", /*<bPre >*/ , {| oModel | PosModelo( oModel ) } , {| oModel | GrvModelo( oModel ) }, { |x| fAftOKButton() } )

	oModel:SetVldActivate( { |oMod| fVldActivate( oMod ) } )

	oModel:AddFields( "NJJUNICO", Nil, oStruNJJ, bFldPre)
	oModel:AddGrid( "NJKUNICO", "NJJUNICO", oStruNJK, {|oModelGrid, nLine,cAction,cField,xVrNovo,xVrAnt|sfPreValLin(oModelGrid, nLine, cAction, cField,xVrNovo,xVrAnt)},/*lPos*/,/*bPre*/,/*bPos*/, /*bLoad*/)
	oModel:AddGrid( "NK4UNICO", "NJJUNICO", oStruNK4 )
	oModel:AddGrid( "NJMUNICO", "NJJUNICO", oStruNJM, bLinePre, { |x| PosLGrdNJM( x ) }, /*bPre*/, { |x| PosGrdNJM( x ) }, /*bLoad*/ )

	oModel:SetRelation( "NJKUNICO", { { "NJK_FILIAL", "xFilial( 'NJK' )" }, { "NJK_CODROM", "NJJ_CODROM" } }, NJK->( IndexKey( 1 ) ) )
	oModel:SetRelation( "NK4UNICO", { { "NK4_FILIAL", "xFilial( 'NK4' )" }, { "NK4_CODROM", "NJJ_CODROM" } }, NK4->( IndexKey( 1 ) ) )
	oModel:SetRelation( "NJMUNICO", { { "NJM_FILIAL", "xFilial( 'NJM' )" }, { "NJM_CODROM", "NJJ_CODROM" } }, NJM->( IndexKey( 1 ) ) )

	oModel:GetModel( "NJKUNICO" ):SetOptional( .t. )
	oModel:GetModel( "NJKUNICO" ):SetNoDelete( .t. )
	oModel:GetModel( "NJKUNICO" ):SetNoInsert( .t. )

	oModel:GetModel( "NK4UNICO" ):SetOptional( .t. )
	oModel:GetModel( "NK4UNICO" ):SetNoDelete( .t. )
	oModel:GetModel( "NK4UNICO" ):SetNoInsert( .t. )

	oModel:GetModel( "NJMUNICO" ):SetOptional( .t. )

	oModel:SetDescription( STR0014 ) //"Romaneio"
	oModel:GetModel( "NJJUNICO" ):SetDescription( STR0015 ) //"Cabecalho do Romaneio"
	oModel:GetModel( "NJKUNICO" ):SetDescription( STR0016 ) //"Itens de Classificação"
	oModel:GetModel( "NK4UNICO" ):SetDescription( STR0082 ) //"Histórico Classificação"
	oModel:GetModel( "NJMUNICO" ):SetDescription( STR0017 ) //"Itens de Comercialização"

	oModel:SetActivate(   { | oModel | fIniModelo( oModel, oModel:GetOperation() ) } )
	oModel:SetDeActivate( { | oModel | fFimModelo( oModel )                        } )

Return( oModel )


/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina

@param: 	Nil
@return:	oView - View do modelo de dados
@author: 	Equipe AgroIndustria
@since: 	01/01/2015
@Uso: 		SIGAAGR
*/
Static Function ViewDef()
	Local oStruNJJ 	:= FWFormStruct( 2, "NJJ" )
	Local oStruNJK 	:= FWFormStruct( 2, "NJK" )
	Local oStruNK4 	:= FWFormStruct( 2, "NK4" )
	Local oStruNJM 	:= FWFormStruct( 2, "NJM" )
	Local oModel   	:= FWLoadModel( "OGA250" )
	Local oView    	:= FWFormView():New()
	Local cFormulario	:= IIf( NJJ->( NJJ_TPFORM )=="1", "S", "N" )
	Local lSimbolico	:= IsInCallStack( "OGA251" ) // Se foi chamado pelo OGA251, é romaneio simbólico

	// Se o parâmetro de que a empresa usa NF de Transito estiver habilitado, insere campo e gatilho
	If SuperGetMV( "MV_OGUSANT",, .F. ) .And. !lSimbolico

		//----------Estrutura do campo tipo View----------------------------
		// [01] C Nome do Campo
		// [02] C Ordem
		// [03] C Titulo do campo
		// [04] C Descrição do campo
		// [05] A Array com Help
		// [06] C Tipo do campo
		// [07] C Picture
		// [08] B Bloco de Picture Var
		// [09] C Consulta F3
		// [10] L Indica se o campo é evitável
		// [11] C Pasta do campo
		// [12] C Agrupamento do campo
		// [13] A Lista de valores permitido do campo (Combo)
		// [14] N Tamanho Maximo da maior opção do combo
		// [15] C Inicializador de Browse
		// [16] L Indica se o campo é virtual
		// [17] C Picture Variável

		/*A POSICAO DOS CAMPOS CODIGO E TIPO DO ROMANEIO DEVEM ESTAR NAS POSIÇÕES 02 E 03 - NAO PODENDO SER AJUSTADA PELO FATO DOS GATILHOS 
		QUE O CAMPO TIPO ALIMENTA. SENDO ASSIM A POSICAO DESSES CAMPOS DEVERA FICAR COMO 05 E 06.*/
		oStruNJJ:AddField("TMP_SERNFT", "05", STR0111, STR0112, {},"C","@!",Nil,Nil,.T.,"1",Nil,Nil,Nil,Nil,.T.)	 //"Serie NF Tr."##"Série da NF de Transito"
		oStruNJJ:AddField("TMP_NUMNFT", "06", STR0113, STR0114, {},"C","@!",Nil,Nil,.T.,"1",Nil,Nil,Nil,Nil,.T.)	 //"NF Transito"##"Número da NF de Transito"
	EndIf

	If NJJ->(ColumnPos('NJJ_ORIGEM')) > 0 //Campos novo romaneio
		oStruNJJ:RemoveField('NJJ_ORIGEM')	
		oStruNJJ:RemoveField('NJJ_FAZ')
		oStruNJJ:RemoveField('NJJ_NMFAZ')
		oStruNJJ:RemoveField('NJJ_TALHAO')
		oStruNJJ:RemoveField('NJJ_DESTAL')
		oStruNJJ:RemoveField('NJJ_CODVAR')
		oStruNJJ:RemoveField('NJJ_DESVAR')
		oStruNJJ:RemoveField('NJJ_EST')
		oStruNJJ:RemoveField('NJJ_DIFFIS')
		oStruNJJ:RemoveField('NJJ_DIFCGC')
		oStruNJJ:RemoveField('NJJ_CGC')
	Endif

	///=== Remove campos do view ===/// 
	oStruNJJ:RemoveField( "NJJ_ROMORI" )
	oStruNJJ:RemoveField( "NJJ_TPCLAS" )
	oStruNJK:RemoveField( "NJK_CODROM" )
	oStruNJK:RemoveField( "NJK_RESINF"  )
	oStruNK4:RemoveField( "NK4_CODROM" )
	oStruNJM:RemoveField( "NJM_CODROM" )
	oStruNJM:RemoveField( "NJM_TIPO"   )
	oStruNJK:RemoveField( "NJK_CLASSP" )

	///=== Define as propriedades dos campos do view ===/// 
	If cFormulario == "N"
		oStruNJM:SetProperty( "NJM_VLRUNI" , MVC_VIEW_CANCHANGE, .T. )
		oStruNJM:SetProperty( "NJM_VLRTOT" , MVC_VIEW_CANCHANGE, .T. )
	EndIf

	If lSimbolico // Se for romaneio simbólico
		oStruNJJ:SetProperty( "NJJ_PSSUBT" , MVC_VIEW_CANCHANGE, .T. )
	Else
		oStruNJJ:SetProperty( "NJJ_PSSUBT" , MVC_VIEW_CANCHANGE, .F. )
	EndIf

	//Campo nao pode ser alteravel
	oStruNJK:SetProperty( "NJK_OBRGT" , MVC_VIEW_CANCHANGE, .F. )

	///////////////////////	
	// Inicializa o View //
	///////////////////////	
	oView:SetModel( oModel )
	oView:AddField( "V250_NJJ", oStruNJJ, "NJJUNICO" )
	oView:AddGrid( "V250_NJK", oStruNJK, "NJKUNICO",,{ || fNJKMsgGri(oModel,oView)} /*Get Focus*/)
	oView:AddGrid( "V250_NK4", oStruNK4, "NK4UNICO" )
	oView:AddGrid( "V250_NJM", oStruNJM, "NJMUNICO",, )

	oView:AddIncrementField( "V250_NJK", "NJK_ITEM" )
	oView:AddIncrementField( "V250_NJM", "NJM_ITEROM" )

	oView:CreateHorizontalBox( "SUPERIOR" , 60 )
	oView:CreateHorizontalBox( "INFERIOR" , 40 )

	oView:CreateFolder( "GRADES", "INFERIOR")
	oView:AddSheet( "GRADES", "PASTA01", STR0018) //"Classificação"
	oView:AddSheet( "GRADES", "PASTA02", STR0082) //"Hist Classificação"
	oView:AddSheet( "GRADES", "PASTA03", STR0019) //"Comercialização"

	oView:CreateHorizontalBox( "PASTA_NJK", 100, , , "GRADES", "PASTA01" )
	oView:CreateHorizontalBox( "PASTA_NK4", 100, , , "GRADES", "PASTA02" )
	oView:CreateHorizontalBox( "PASTA_NJM", 100, , , "GRADES", "PASTA03" )

	oView:SetOwnerView( "V250_NJJ", "SUPERIOR" )
	oView:SetOwnerView( "V250_NJK", "PASTA_NJK" )
	oView:SetOwnerView( "V250_NK4", "PASTA_NK4" )
	oView:SetOwnerView( "V250_NJM", "PASTA_NJM" )

	oView:EnableTitleView( "V250_NJJ" )
	oView:EnableTitleView( "V250_NJK" )
	oView:EnableTitleView( "V250_NK4" )
	oView:EnableTitleView( "V250_NJM" )

	//--					Adicionando Grupos na view						--//
	oStruNJJ:AddGroup( 'GRUPOA', '', '', 1 )
	oStruNJJ:AddGroup( 'GRUPOB', Chr(09), '', 2 )	
	oStruNJJ:AddGroup( 'GRUPOC', Chr(09), '', 3 )
	oStruNJJ:AddGroup( 'GRUPOD', '', '', 4 )

	//-- Atribuindo Todos os Campos ao Grupo D (campos que fica em outras abas) --//
	oStruNJJ:SetProperty( '*' , MVC_VIEW_GROUP_NUMBER, 'GRUPOD' )

	//-- Atribuindo os campos ao Grupo A--//
	If SuperGetMV( "MV_OGUSANT",, .F. ) .And. !lSimbolico
		oStruNJJ:SetProperty( 'TMP_SERNFT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
		oStruNJJ:SetProperty( 'TMP_NUMNFT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	EndIf

	If cPaisLoc == "ARG" 
		DbSelectArea("SX3")
		DbSetOrder(2)
		If DbSeek("NJJ_CARTA")
			oStruNJJ:SetProperty( 'NJJ_CARTA'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
			oStruNJJ:SetProperty( 'NJJ_CODCTG' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
		EndIf	
	Endif

	oStruNJJ:SetProperty( 'NJJ_CODROM' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJJ:SetProperty( 'NJJ_TIPO' 	, MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJJ:SetProperty( 'NJJ_DSTIPO' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJJ:SetProperty( 'NJJ_CODCTR' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )
	oStruNJJ:SetProperty( 'NJJ_CODAUT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )

	//-- Atribuindo os campos ao Grupo B --//
	oStruNJJ:SetProperty( 'NJJ_PLACA'  , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJJ:SetProperty( 'NJJ_CODTRA' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJJ:SetProperty( 'NJJ_NOMTRA' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJJ:SetProperty( 'NJJ_CODMOT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJJ:SetProperty( 'NJJ_NOMMOT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJJ:SetProperty( 'NJJ_CODENT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJJ:SetProperty( 'NJJ_LOJENT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJJ:SetProperty( 'NJJ_NOMENT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJJ:SetProperty( 'NJJ_NLJENT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJJ:SetProperty( 'NJJ_ENTENT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJJ:SetProperty( 'NJJ_ENTLOJ' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJJ:SetProperty( 'NJJ_ENTNOM' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJJ:SetProperty( 'NJJ_ENTNLJ' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )

	//-- Atribuindo os campos ao Grupo C --//
	oStruNJJ:SetProperty( 'NJJ_TPFORM' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_DOCSER' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_DOCNUM' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_DOCEMI' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_DOCESP' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_CHVNFE' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_QTDFIS' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_VLRUNI' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_VLRTOT' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	//	oStruNJJ:SetProperty( 'NJJ_TES'		, MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_FRETE'	, MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_SEGURO' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_DESPES' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_NFPSER' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_NFPNUM' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_MSGNFS' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_OBS' 	, MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJJ:SetProperty( 'NJJ_TPFRET' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )


	///=== Define botões da tela ===/// 

	If !lSimbolico .And. IsInCallStack( "OGA250" ) // Se não for romaneio simbólico
		oView:AddUserButton( STR0020, "BALANCA", { | x | OGA250PESA( oModel , "VIEW" ) } ) //"Pesagem" 
	EndIf
	If ! IsInCallStack( "OGA440" ) .And. ! IsInCallStack( "OGX001VMov" )
		oView:AddUserButton( STR0164, "BMPCONS", { || OGX001Mov( FWFldGet("NJM_IDMOV") ) } ) //"Movimentação" 
	EndIf
	If ! IsInCallStack( "OGX001VCtr" ) 
		oView:AddUserButton( STR0166, "BMPCONS", { || OGX001Ctr( xFilial("NJM"), FWFldGet("NJM_CODCTR") ) } ) //"Contrato" 
	EndIf
	oView:AddUserButton( STR0136, "BMPCONS", { || fDocFiscal() } ) //"Docto. Fiscal" 
	If __lLib1221
		oView:AddUserButton( STR0339 ,''       , { |oModel| OGA250B(.F., M->NJJ_CODCTR, M->NJJ_CODROM) } ) //"Vincular Fardos"
	EndIf

	///=== Define métodos do View ===/// 
	oView:SetAfterViewActivate( { | oMod | fAftViewActiv( oMod ) } )
	oView:SetAfterOkButton( {| oMod | fAftOKButton( oMod ) } )
	oView:SetCloseOnOk( {|| .t. } )


	//--	Adicionando Action Para os Campos Abaixo , Pois qdo digitamos os 	--//
	//--  	Vrs. no Field (NJJ) já existe uma Linha adicionada no Grid*(NJM)	--//
	oView:SetFieldAction( 'NJJ_FRETE'	, { |oView| fIniFrete(oView)	} )	
	oView:SetFieldAction( 'NJJ_SEGURO'	, { |oView| fIniSeguro(oView)	} )
	oView:SetFieldAction( 'NJJ_DESPES'	, { |oView| fIniDespes(oView)	} )
	oView:SetFieldAction( 'NJJ_MSGNFS'	, { |oView| fIniMsgNF(oView)	} )
	oView:SetFieldAction( 'NJJ_CODAUT'	, { |oView| fIniCodAut(oView)	} )
	oView:SetFieldAction( 'NJJ_TIPO'   , { |oView| fVldTipo(oView)    } )
	oView:SetViewAction( "BUTTONCANCEL", {|| OG250ROLL() } )
Return( oView )

/** {Protheus.doc} fAftViewActiv
Função para setar o ambiente na ativação da view, chamada no SetAfterViewActivate()

@param: 	oModel
@return:	NIL
@author: 	Marlon Richard Trettin
@since: 	26/01/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fAftViewActiv( oModel )
	Local oView			:= FwViewActive()
	Local nOpc 			:= oModel:GetOperation()
	Local oNJJ 			:= oModel:GetModel( "NJJUNICO" )
	Local lSimbolico 	:= ( oNJJ:GetValue( "NJJ_TIPENT" ) == "2" ) // 2=Simbólico


	lF10Exec		:= .f.
	lTemNFTrans	:= .F.


	//--Ajustando Qdo o Grid da NJM, Ganhar e Perder o Foco--//
	oView:GetViewObj("V250_NJM")[3]:obrowse:obrowse:bGotfocus:={||lFcoGrdNjm:=.t.}
	oView:GetViewObj("V250_NJM")[3]:obrowse:obrowse:bLostFocus:={||lFcoGrdNjm:=.f.}


Return NIL

/** {Protheus.doc} fAftOKButton
Função para setar a variavel private lF10Exec de volta para .T., chamada no SetAfterOkButton() da view

@param: 	oModel
@return:	.T. ou .F.
@author: 	Marlon Richard Trettin
@since: 	26/01/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fAftOKButton( oModel )

	lF10Exec := .t.

Return .T.

/** {Protheus.doc} fVldActivate
Função que valida a execução de operações de Alteração ou Exclusão.

@param: 	oModel
@return:	.T. ou .F.
@author: 	Marlon Richard Trettin
@since: 	30/07/2014
@Uso: 		OGA250 - Romaneio
*/
Static Function fVldActivate( oModel )

	Local nOpc := oModel:GetOperation()

	/* --- Alteração --- */
	If nOpc == MODEL_OPERATION_UPDATE
		If NJJ->( NJJ_STATUS ) $ "2|3|4" .and. !lExecAgoClas //2=Atualizado; 3=Confirmado; 4=Cancelado
			Help( ,, STR0021,, STR0108+NJJ->( NJJ_STATUS )+" - "+X3CboxDesc( "NJJ_STATUS", NJJ->( NJJ_STATUS ) ), 1, 0,) //"HELP"##"Operação não permitida para Romaneio com status "
			Return( .F. )
		EndIf
	EndIf

	/* --- Exclusão  --- */
	If nOpc == MODEL_OPERATION_DELETE 
		If .Not. ( NJJ->( NJJ_STATUS ) $ "0|1" ) //0=Pendente; 1=Completo
			Help( ,, STR0021,, STR0108+NJJ->( NJJ_STATUS )+" - "+X3CboxDesc( "NJJ_STATUS", NJJ->( NJJ_STATUS ) ), 1, 0,) //"HELP"##"Operação não permitida para Romaneio com status "
			Return( .F. )
		EndIf
	EndIf

Return( .T. )


/** {Protheus.doc} PreLGrdNJM
Pre-edição da linha do grid NJM.

@param: 	oGridModel - Grid do modelo de dados
@param: 	nLine - número da linha do grid
@param: 	cAction - "DELETE" / "UNDELETE" / "SETVALUE"
@param: 	cIDField - identificador do campo que está sendo atualizado
@param: 	xValue -  valor que está sendo atribuido
@param: 	xCurrentValue - valor que está atualmente no campo

@return:	lRetorno - verdadeiro ou falso
@author: 	Marlon Richard Trettin
@since: 	22/01/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function PreLGrdNJM(oNJM, nLine, cAction, cIDField, xValue, xCurrentValue)
	Local oNJJ	 := oNJM:GetModel():GetModel( "NJJUNICO" )

	If cAction == "SETVALUE";
	.Or. cAction == "DELETE"

		If oNJM:GetValue( "NJM_STAFIS" ) == "2" .and. !lExecAgoClas // Se linha do NJM já possui fiscal
			Help(, , STR0021, , STR0116, 1, 0 ) //"Operação não permitida para Romaneios com itens que já possuam Documento Fiscal."
			Return( .F. )
		EndIf

		If .Not. Empty( oNJM:GetValue( "NJM_PEDIDO" ) ) .and. !lExecAgoClas // Se linha do NJM já possui pedido de venda
			Help(, , STR0021, , STR0117, 1, 0 ) //"Operação não permitida para Itens de Romaneio que já possuam Pedido de Venda."
			Return( .F. )
		EndIf

	EndIf

	If cAction == "SETVALUE"
		If oNJJ:GetValue( "NJJ_STATUS" ) $ "2|3"
			If AllTrim(cIDField) $ "NJM_PERDIV,NJM_QTDFCO,NJM_QTDFIS" .and. !lExecAgoClas
				Help(, , STR0021, , STR0122, 1, 0 ) //"Não é permitido alterar quantidades de Romaneio com Status -Atualizado- ou -Confirmado-."
				Return( .F. )
			EndIf
			If AllTrim(cIDField) $ "NJM_TPFORM,NJM_VLRUNI,NJM_VLRTOT" .and. !lExecAgoClas
				Help(, , STR0021, , STR0131, 1, 0 ) //"Não é permitido alterar este campo em Romaneio com Status -Atualizado- ou -Confirmado-."
				Return( .F. )
			EndIf
		EndIf
	EndIf

Return( .T. )


/** {Protheus.doc} PreFldNJJ
Pre-edição do structure NJJ.

@param: 	oFieldModel - Field do modelo de dados
@param: 	cAction - "SETVALUE" / "CANSETVALUE"
@param: 	cIDField - identificador do campo que está sendo atualizado
@param: 	xValue -  valor que está sendo atribuido

@return:	lRetorno - verdadeiro ou falso
@author: 	Marlon Richard Trettin
@since: 	06/03/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function PreFldNJJ(oNJJ, cAction, cIDField, xValue)
	Local xValueAnt	

	If cAction == "SETVALUE"

		If oNJJ:GetValue( "NJJ_STAFIS" ) == "2" .and. !lExecAgoClas // Se linha do NJJ já possui fiscal
			Help(, , STR0021, , STR0116, 1, 0 ) //"Operação não permitida para Romaneios com itens que já possuam Documento Fiscal."
			Return( .F. )
		EndIf

		If oNJJ:GetValue( "NJJ_STATUS" ) $ "2|3"
			xValueAnt := oNJJ:GetValue( cIDField )

			If AllTrim(cIDField) $ "NJJ_TPFORM,NJJ_QTDFIS,NJJ_VLRUNI,NJJ_VLRTOT"
				If xValue <> xValueAnt
					Help(, , STR0021, , STR0131, 1, 0 ) //"Não é permitido alterar este campo em Romaneio com Status -Atualizado- ou -Confirmado-."
					Return( .F. )
				EndIf
			EndIf
		EndIf

	EndIf

Return( .T. )

/** {Protheus.doc} PreGrdNJM
Pre-edição do grid NJM.

@param: 	oGridModel - Grid do modelo de dados
@param: 	nLine - número da linha do grid
@param: 	cAction - "DELETE" / "UNDELETE" / "SETVALUE" / "ADDLINE"
@param: 	cIDField - identificador do campo que está sendo atualizado
@param: 	xValue -  valor que está sendo atribuido
@param: 	xCurrentValue - valor que está atualmente no campo

@return:	lRetorno - verdadeiro ou falso
@author: 	Marlon Richard Trettin
@since: 	24/01/2015
@Uso: 		OGA250 - Romaneio

Static Function PreGrdNJM(oNJM, nLine, cAction, cIDField, xValue, xCurrentValue)

Local oModel 	:= FwModelActive()
Local oNJJ 	:= oModel:GetModel( "NJJUNICO" )
Local nQtdFco	:= 0
Local nPerDiv	:= 0
Local nLinha	:= 0
Local nX 		:= 0

If cAction == "ADDLINE"

nLinha := oNJM:GetLine()
For nX := 1 to oNJM:Length()
oNJM:GoLine( nX )
If .Not. oNJM:IsDeleted()

nQtdFco += oNJM:GetValue( "NJM_QTDFCO" )
nPerDiv += oNJM:GetValue( "NJM_PERDIV" )

EndIf
Next nX
oNJM:GoLine( nLinha )

oNJM:SetValue( "NJM_QTDFCO", oNJJ:GetValue( "NJJ_PSLIQU" ) - nQtdFco )
oNJM:LoadValue( "NJM_PERDIV", 100 - nPerDiv )

If oNJM:GetValue( "NJM_TPFORM" ) == "1" 

oNJM:SetValue( "NJM_QTDFIS", oNJJ:GetValue( "NJJ_PSLIQU" ) - nQtdFco )	

EndIf

EndIf

Return( .T. )
*/

/** {Protheus.doc} fIniPerDiv
Inicialização do campo NJM_PERDIV no grid.

@param: 	oNJM - model ativo
@return:	xReturn - valor para o campo NJM_PERDIV
@author: 	Marlon Richard Trettin
@since: 	24/01/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fIniPerDiv( oNJM )
	Local nPerDiv	:= 0
	Local nLinha	:= 0
	Local nX 		:= 0
	Local xReturn := 0

	nLinha := oNJM:GetLine()
	For nX := 1 to oNJM:Length()
		oNJM:GoLine( nX )
		If .Not. oNJM:IsDeleted()

			nPerDiv += oNJM:GetValue( "NJM_PERDIV" )

		EndIf
	Next nX
	oNJM:GoLine( nLinha )

	xReturn := 100 - nPerDiv

Return( xReturn )


/** {Protheus.doc} fIniQtdFco
Inicialização do campo NJM_QTDFCO no grid.

@param: 	oNJM - model ativo
@return:	xReturn - valor para o campo NJM_QTDFCO
@author: 	Marlon Richard Trettin
@since: 	24/01/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fIniQtdFco( oNJM )
	Local nQtdFco	:= 0
	Local nLinha	:= 0
	Local nX 		:= 0
	Local xReturn := 0
	Local oNJJ		:= oNJM:GetModel():GetModel( "NJJUNICO" )

	nLinha := oNJM:GetLine()
	For nX := 1 to oNJM:Length()
		oNJM:GoLine( nX )
		If .Not. oNJM:IsDeleted()

			nQtdFco += oNJM:GetValue( "NJM_QTDFCO" )

		EndIf
	Next nX
	oNJM:GoLine( nLinha )
	//Utiliza o valor do novo campo NJJ_PESO3 para os calculos - DAGROGAP-446
	//xReturn := oNJJ:GetValue( "NJJ_PSLIQU" ) - nQtdFco
	xReturn := oNJJ:GetValue( "NJJ_PESO3" ) - nQtdFco

Return( xReturn )

/** {Protheus.doc} fIniFrete
Inicialização do campo NJM_FRETE no grid com 
os dados do campo NJJ_FRETE

@param: 	oNJM - model ativo
@return:	NJM_FRETE Atualizado na View;
@author: 	Emerson Coelho
@since: 	23/02/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fIniFrete( oView )
	Local oNJM      := oView:GetModel():GetModel( "NJMUNICO" )

	oNJM:LoadValue('NJM_FRETE', FWFLDGET("NJJ_FRETE") )

	oView:Refresh()
Return( nil )

/** {Protheus.doc} fIniSeguro
Inicialização do campo NJM_SEGURO no grid com 
os dados do campo NJJ_SEGURO

@param: 	oNJM - model ativo
@return:	NJM_SEGURO = Atualizado na View.
@author: 	Emerson Coelho
@since: 	23/02/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fIniseguro( oView )
	Local oNJM		:= oView:GetModel():GetModel( "NJMUNICO" )

	oNJM:LoadValue('NJM_SEGURO', FWFLDGET("NJJ_SEGURO") )

	oView:Refresh()

Return( nil )
/** {Protheus.doc} fIniDespes
Inicialização do campo NJM_DESPES no grid com 
os dados do campo NJJ_DESPES

@param: 	oNJM - model ativo
@return:	NJM_DESPES Atualizado na View
@author: 	Emerson Coelho
@since: 	23/02/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fIniDespes( oView )
	Local oNJM		:= oView:GetModel():GetModel( "NJMUNICO" )

	oNJM:LoadValue('NJM_DESPES', FWFLDGET("NJJ_DESPES") )

	oView:Refresh()

Return( nil )

/** {Protheus.doc} fIniMsgNf
Inicialização do campo NJM_MSGNFS no grid com 
os dados do campo NJJ_MSGNFS

@param: 	oNJM - model ativo
@return:	NJM_MSGNFS Atualizado na view;
@author: 	Emerson Coelho
@since: 	23/02/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fIniMsgNf( oView )
	Local oNJM		:= oView:GetModel():GetModel( "NJMUNICO" )

	oNJM:LoadValue('NJM_MSGNFS', FWFLDGET("NJJ_MSGNFS") )

	oView:Refresh()

Return( nil )

/** {Protheus.doc} fIniCodAut
Inicialização do campo NJM_CODAUT no grid com 
os dados do campo NJJ_CODAUT

@param: 	oNJM - model ativo
@return:	NJM_CODAUT Atualizado na view;
@author: 	Gilson Venturi
@since: 	09/05/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fIniCodAut( oView )
	Local oNJM		:= oView:GetModel():GetModel( "NJMUNICO" )

	oNJM:LoadValue('NJM_CODAUT', FWFLDGET("NJJ_CODAUT") )

	oView:Refresh()

Return( nil )
/** {Protheus.doc} fVldTipo
Obtenção dos dados do tipo  

@param:     oNJJ - model ativo
@return:    NJJ_CODENT Atualizado na view;
@author:    Agroindustria
@since:     02/10/2015
@Uso:       OGA250 - Romaneio
*/
Static Function fVldTipo( oView )
	Local oNJJ  := oView:GetModel():GetModel( "NJJUNICO" )

	if FWFLDGET("NJJ_TIPO") == "1" //romaneio por produção
		if empty(FWFLDGET("NJJ_CODENT")) .or. empty(FWFLDGET("NJJ_LOJENT")) //entidade vazia
			//busca a primeira entidade  
			DbSelectArea( "NJ0" ) // Classificaçõe do romaneio
			DbSetOrder( 5 ) //NJ0_FILIAL+NJ0_CLASSE
			If MsSeek( xFilial( "NJ0" ) + cFilAnt ) //filial logada
				oNJJ:SetValue('NJJ_CODENT', NJ0->NJ0_CODENT )
				oNJJ:SetValue('NJJ_LOJENT', NJ0->NJ0_LOJENT )
				oView:Refresh()
			endif 
		endif
	endif     

Return( nil )

/** {Protheus.doc} PosLGrdNJM
Pós validação da linha do grid NJM

@param: 	oNJM - Gride do modelo de dados
@return:	lRetorno - verdadeiro ou falso
@author: 	Marlon Richard Trettin
@since: 	24/01/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function PosLGrdNJM( oNJM )
	Local lRetorno	:= .T.
	Local nX      	:= 0
	Local aCposObr 	:= { "NJM_DOCNUM", "NJM_DOCESP", "NJM_DOCEMI", "NJM_QTDFIS", "NJM_VLRUNI", "NJM_VLRTOT" }
	Local oNJJ		:= oNJM:GetModel():GetModel( "NJJUNICO" )
	Local cProduto	:= oNJM:GetValue( "NJM_CODPRO" )
	Local cLote		:= oNJM:GetValue( "NJM_LOTCTL" )	

	If Rastro(cProduto,.F.) .And. Empty(cLote)
		Help( , , STR0021, , STR0207, 1, 0 ) //"AJUDA"#"Produto possui rastro por lote. Favor informar lote pra este produto!"
		lRetorno := .F.
	EndIf 

	If oNJJ:GetValue( "NJJ_STATUS" ) == "1" .And. lRetorno // 1=Completo
		If .Not. oNJM:IsDeleted() .And. oNJM:GetValue( "NJM_TPFORM" ) == "2" // 2=Não (form. próprio)
			If (cPaisLoc == "PAR" .or. cPaisLoc == "ARG") //dekalpar não obriga que tenha valor unitário e valor total
				aCposObr 	 := { "NJM_DOCNUM", "NJM_DOCESP", "NJM_DOCEMI" }
			endIF
			For nX := 1 to Len( aCposObr )
				If Empty( oNJM:GetValue( aCposObr[ nX ] ) )
					Help(, , STR0021, , STR0022, 1, 0 ) //"Em caso de formulario de terceiro( nao proprio ), favor prencher todos os campos referentes a este."
					lRetorno := .F.
					Exit
				EndIf
			Next nX
		EndIf
	EndIf

Return( lRetorno )


/** {Protheus.doc} PosGrdNJM
Pós validação do grid NJM

@param: 	oNJM - Gride do modelo de dados
@return:	lRetorno - verdadeiro ou falso
@author: 	Marlon Richard Trettin
@since: 	24/01/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function PosGrdNJM( oNJM )
	Local lRetorno	:= .t.
	Local oNJJ		:= oNJM:GetModel():GetModel( "NJJUNICO" )
	Local aRet		:= {}
	Local nPerDiv 	:= 0
	Local nQtdFco	:= 0
	Local cProduto	:= oNJM:GetValue( "NJM_CODPRO" )
	Local cLote		:= oNJM:GetValue( "NJM_LOTCTL" )
	Local nX		:= 0

	nLinha := oNJM:GetLine()
	For nX := 1 to oNJM:Length()
		oNJM:GoLine( nX )
		If .Not. oNJM:IsDeleted()
			If Rastro(cProduto,.F.) .And. Empty(cLote)
				Help( , , STR0021, , STR0207, 1, 0 ) //"AJUDA"#"Produto possui rastro por lote. Favor informar lote pra este produto!"
				lRetorno := .F.
				Exit
			EndIf 
		EndIf
	Next nX
	oNJM:GoLine( nLinha )

	If oNJJ:GetValue( "NJJ_STATUS" ) = "1" .And. lRetorno

		// Recalcula e atualiza as qtdes dos itens do romaneio
		aRet := fAtuQtdNJM() 	
		nPerDiv := aRet[1] 
		nQtdFco := aRet[2] 

		If nPerDiv <> 100
			If nQtdFco <> oNJJ:GetValue( "NJJ_PSLIQU" )
				Help(, , STR0021, , STR0028, 1, 0 ) //"Ajuda"###"A soma do percentual de rateio por Entidade/Contrato deve ser igual a 100%."
				lRetorno := .F.
			EndIf
		EndIf

	EndIf

Return( lRetorno )


/** {Protheus.doc} PosFldNJJ
Pós validação dos fields da NJJ.

@param: 	oNJJ - Enchoice do modelo de dados
@return:	lRetorno - verdadeiro ou falso
@author: 	Marlon Richard Trettin
@since: 	24/01/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function PosFldNJJ()
	Local lRetorno 	:= .t.
	Local nX		:= 0
	Local aCposObr	:= {}
	Local cProduto	:= Alltrim(NJJ->NJJ_CODPRO)
	If AGRTPALGOD(cProduto)
		//Se produto for algodão - não precisa tratar tabela de classificação
		aCposObr := { "NJJ_CODSAF", "NJJ_LOCAL", "NJJ_PSSUBT" }
	Else 
		aCposObr := { "NJJ_CODSAF", "NJJ_TABELA", "NJJ_LOCAL", "NJJ_PSSUBT" }
	EndIf 

	If NJJ->( NJJ_TIPENT ) == "0" //0=Físico;1=Gerencial;2=Simbolico;3=Retenção
		If NJJ->NJJ_STATUS = "1"
			For nX := 1 to Len( aCposObr )
				If Empty( &("NJJ->"+aCposObr[nX]) )
					If AGRTPALGOD(cProduto)
						//Se produto for algodão - não precisa tratar tabela de classificação
						Help(, , STR0021, , STR0341, 1, 0 )	//Para fechamento do romaneio os campos de Safra, Local e Peso Subtotal são obrigatórios.
					Else
						Help(, , STR0021, , STR0342, 1, 0 )	//Para fechamento do romaneio os campos de Safra, Tabela, Local e Peso Subtotal são obrigatórios.
					EndIF              
					lRetorno := .f.
					Exit
				EndIf
			Next nX
		EndIf
	EndIf

Return( lRetorno )

/** {Protheus.doc} wVldNJJ1

@param:     oNJJ - Enchoice do modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Marlon Richard Trettin
@since:     24/01/2015
@Uso:       OGA250 - Romaneio
*/
Static Function wVldNJJ1(tpVld)
	Local lRetorno  	:= .T.
	Local oModel		:= FwModelActive()
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )

	//***Se campos tipo 1
	If tpVld == '1'
		If oNJJ:GetValue("NJJ_TPFORM") == '2'
			lRetorno  := .T.
		Else
			lRetorno  := .F.  
		EndIf 

		//***Se campo NJJ_NFPSER e NJJ_NFPNUM
	ElseIf tpVld == '3'  
		If oNJJ:GetValue("NJJ_TPFORM") == '2'
			lRetorno  := .F.
		Else 
			lRetorno  := .T.
		EndIf
	EndIf

Return( lRetorno )

/** {Protheus.doc} wVldNJJ2

@param:     oNJJ - Enchoice do modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Marlon Richard Trettin
@since:     24/01/2015
@Uso:       OGA250 - Romaneio
*/
Static Function wVldNJJ2(tpVld)
	Local lRetorno  := .T.
	Local oModel	:= FwModelActive()
	Local oNJJ		:= oModel:GetModel( "NJJUNICO" )

	If tpVld == '1'
		If oNJJ:GetValue("NJJ_TPFORM") == '2' .AND. Alltrim(oNJJ:GetValue("NJJ_DOCESP")) == 'SPED'                               
			lRetorno  := .T. 				
		Else
			lRetorno  := .F.
		EndIf 
	ElseIf tpVld == "NJJ_PESO3"
		If oNJJ:GetValue("NJJ_TIPO") <> '4' .or. (oNJJ:GetValue("NJJ_TIPO") = '4' .and. !lChkAgoClas) .or. oNJJ:GetValue("NJJ_PESO3") <= 0 .or. (oNJJ:GetValue("NJJ_TIPO") = '4' .and. !lExecAgoClas)
			//se for venda e o parametro MV_AGOCLASS não estiver ativo
			// se NJJ_PESO3 não tiver valor - para tratar os registros antes de implementar controle fisico/fiscal, neste caso NJJ_PESO3 não existia e quando criado seu valor é em branco
			lRetorno  := .F. //desabilita campo NJJ_PESO3
		EndIf
	EndIf
Return( lRetorno )

/** {Protheus.doc} fTrgNJJTp1
Função criada para realizar gatilho em branco para os campos quando formulario for proprio.
@return:    cRet - conteudo para limpar campo
@author:    Ana Laura Olegini
@since:     17/05/2017
@Uso:       OGA250 - Romaneio
*/
Static Function fTrgNJJTp1()
	Local oModel	:= FwModelActive()
	Local oNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local cRetorno	:= ""

	If oNJJ:GetValue("NJJ_TPFORM") == '1'	//SIM
		cRetorno := ""
	EndIf	
Return( cRetorno )

/** {Protheus.doc} fTrgNJJTp2
Função criada para realizar gatilho em branco para os campos quando formulario for proprio.
@return:    cRet - conteudo para limpar campo
@author:    Ana Laura Olegini
@since:     17/05/2017
@Uso:       OGA250 - Romaneio
*/
Static Function fTrgNJJTp2()
	Local oModel	:= FwModelActive()
	Local oNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local cRetorno	:= ""

	If oNJJ:GetValue("NJJ_TPFORM") == '1'	//SIM
		cRetorno := ""
	EndIf	
Return( cRetorno )

/** {Protheus.doc} fTrgNJJTp3
Função criada para realizar gatilho em branco para os campos quando formulario for proprio.
@return:    cRet - conteudo para limpar campo
@author:    Ana Laura Olegini
@since:     17/05/2017
@Uso:       OGA250 - Romaneio
*/
Static Function fTrgNJJTp3()
	Local oModel	:= FwModelActive()
	Local oNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local dRetorno	:= CtoD("//")

	If oNJJ:GetValue("NJJ_TPFORM") == '1'	//SIM
		dRetorno	:= CtoD("//")
	EndIf	
Return( dRetorno )

/** {Protheus.doc} fTrgNJJTp4
Função criada para realizar gatilho em branco para os campos quando formulario for proprio.
@return:    cRet - conteudo para limpar campo
@author:    Ana Laura Olegini
@since:     17/05/2017
@Uso:       OGA250 - Romaneio
*/
Static Function fTrgNJJTp4()
	Local oModel	:= FwModelActive()
	Local oNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local cRetorno	:= ""

	If oNJJ:GetValue("NJJ_TPFORM") == '1'	//SIM
		cRetorno := ""
	EndIf	
Return( cRetorno )

/** {Protheus.doc} fTrgNJJTp5
Função criada para realizar gatilho em branco para os campos quando formulario for proprio.
@return:    cRet - conteudo para limpar campo
@author:    Ana Laura Olegini
@since:     17/05/2017
@Uso:       OGA250 - Romaneio
*/
Static Function fTrgNJJTp5()
	Local oModel	:= FwModelActive()
	Local oNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local cRetorno	:= ""

	If oNJJ:GetValue("NJJ_TPFORM") == '1'	//SIM
		cRetorno := ""
	EndIf	
Return( cRetorno )

/** {Protheus.doc} fTrgNJJTp6
Função criada para realizar gatilho em branco para os campos quando formulario for proprio.
@return:    cRet - conteudo para limpar campo
@author:    Ana Laura Olegini
@since:     17/05/2017
@Uso:       OGA250 - Romaneio
*/
Static Function fTrgNJJTp6()
	Local oModel		:= FwModelActive()
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )
	Local nRetorno		:= 0

	If oNJJ:GetValue("NJJ_TPFORM") == '1'	//SIM
		nRetorno := 0
	EndIf	

Return( nRetorno )

/** {Protheus.doc} fTrgNJJTp7
Função criada para realizar gatilho em branco para os campos quando formulario for proprio.
@return:    cRet - conteudo para limpar campo
@author:    Ana Laura Olegini
@since:     17/05/2017
@Uso:       OGA250 - Romaneio
*/
Static Function fTrgNJJTp7()
	Local oModel	:= FwModelActive()
	Local oNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local nRetorno	:= 0

	If oNJJ:GetValue("NJJ_TPFORM") == '1'	//SIM
		nRetorno	:= 0
	EndIf	
Return( nRetorno )

/** {Protheus.doc} fTrgNJJTp8
Função criada para realizar gatilho em branco para os campos quando formulario for proprio.
@return:    cRet - conteudo para limpar campo
@author:    Ana Laura Olegini
@since:     17/05/2017
@Uso:       OGA250 - Romaneio
*/
Static Function fTrgNJJTp8()
	Local oModel	:= FwModelActive()
	Local oNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local nRetorno	:= 0

	If oNJJ:GetValue("NJJ_TPFORM") == '1'	//SIM
		nRetorno := 0
	EndIf	
Return( nRetorno )


/** {Protheus.doc} fTrgNJJTp9
Função criada para realizar gatilho em branco para os campos quando formulario for proprio.
@return:    cRet - conteudo para limpar campo
@author:    Ana Laura Olegini
@since:     17/05/2017
@Uso:       OGA250 - Romaneio
*/
Static Function fTrgNJJTp9()
	Local oModel	:= FwModelActive()
	Local oNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local cRetorno	:= ""

	If oNJJ:GetValue("NJJ_TPFORM") == '2'	//NAO
		cRetorno := ""
	EndIf	
Return( cRetorno )

/** {Protheus.doc} fTrgNJJTp0
Função criada para realizar gatilho em branco para os campos quando formulario for proprio.
@return:    cRet - conteudo para limpar campo
@author:    Ana Laura Olegini
@since:     17/05/2017
@Uso:       OGA250 - Romaneio
*/
Static Function fTrgNJJTp0()
	Local oModel	:= FwModelActive()
	Local oNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local cRetorno	:= ""

	If oNJJ:GetValue("NJJ_TPFORM") == '2'	//NAO
		cRetorno := ""
	EndIf	
Return( cRetorno )

/** {Protheus.doc} fTrgNJJTp0
Função criada para realizar gatilho em branco para os campos quando formulario for proprio.
@return:    cRet - conteudo para limpar campo
@author:    Ana Laura Olegini
@since:     17/05/2017
@Uso:       OGA250 - Romaneio
*/
Static Function fTrgNJJTpA()
	Local oModel	:= FwModelActive()
	Local oNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local cRetorno	:= ""

	If oNJJ:GetValue("NJJ_TPFORM") == '2'	//NAO
		If .NOT. Alltrim(oNJJ:GetValue("NJJ_DOCESP")) == 'SPED'
			cRetorno := ""
		EndIf
	EndIf

Return( cRetorno )

/** {Protheus.doc} GrvModelo
Funcao para gravar dados adicionais e o modelo de dados

@param:     oModel - Modelo de Dados
@return:    .t.
@author:    Equipe AgroIndustria
@since:     01/01/2015
@Uso:       OGA250 – Romaneio
@Ponto de Entrada: Bruna Rocio
@Data: 25/08/2014
*/
Static Function GrvModelo( oModel )
	Local aAreaAtu		:= GetArea()
	Local aAreaNNI      := NNI->( GetArea() )
	Local lRetorno		:= .T.
	Local lRecLock		:= .F.
	Local nLinha		:= 0
	Local nCount		:= 0
	Local nRegNJJ		:= 0
	Local nX			:= 0
	Local nOperation	:= oModel:GetOperation()
	Local oModelNJJ   	:= oModel:GetModel( "NJJUNICO" )
	Local oModelNJM   	:= oModel:GetModel( "NJMUNICO" )

	If lRetorno .And. (ExistBlock("OGA250GRV"))
		lRetorno := ExecBlock("OGA250GRV",.F.,.F.,{oModel,"PosModelo","OGA250"})
	EndIf

	If lRetorno
		// Gravar Histórico Automaticamente
		If nOperation == MODEL_OPERATION_INSERT
			AGRGRAVAHIS(,,,,{"NJJ",xFilial("NJJ")+oModelNJJ:Getvalue('NJJ_CODROM'),"3",STR0008})// Incluir
			//		elseIf nOperation == MODEL_OPERATION_UPDATE
			//AGRGRAVAHIS(,,,,{"NJJ",NJJ->NJJ_FILIAL+NJJ->NJJ_CODROM,"4",STR0009}) //Alterar 
		elseIf nOperation == MODEL_OPERATION_DELETE
			AGRGRAVAHIS(,,,,{"NJJ",NJJ->NJJ_FILIAL+NJJ->NJJ_CODROM,"5",STR0012}) //Excluir
		Endif

		If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE

			nLinha := oModelNJM:GetLine()
			For nX := 1 to oModelNJM:Length()
				oModelNJM:GoLine( nX )
				If .Not. oModelNJM:IsDeleted()
					//*GRAVA O TIPO DO ROMANEIO
					oModelNJM:LoadValue("NJM_TIPO" , oModelNJJ:GetValue('NJJ_TIPO') )
				EndIF
			Next nX
			oModelNJM:GoLine( nLinha )

			DbSelectArea("NNI")
			DbSetOrder(1)
			Dbseek(xFilial("NNI")+oModelNJJ:Getvalue('NJJ_TABELA'))
			//se qualidade = 1 (nao) 
			If NNI->NNI_QLDANA =='1'		
				//o status do parecer fica como não se aplica
				oModelNJJ:LoadValue('NJJ_LIBQLD', '0')  
				lRetorno := .T.
				//se tipo do romaneio for igual a entrada e qualidade for igual a saída
			ElseIf oModelNJJ:Getvalue('NJJ_TIPO') $ '1|3|5|7|9' .and. NNI->NNI_QLDANA =='3'
				//o status do parecer fica como não se aplica
				oModelNJJ:LoadValue('NJJ_LIBQLD', '0')  
				lRetorno := .T.
				//se tipo do romaneio for igual a saída e qualidade for igual a entrada
			ElseIf oModelNJJ:Getvalue('NJJ_TIPO') $ '2|4|6|8' .and. NNI->NNI_QLDANA =='2'
				//o status do parecer fica como não se aplica
				oModelNJJ:LoadValue('NJJ_LIBQLD', '0')  
				lRetorno := .T.
				//se qualidade = 4 entrada/saida 
				//ElseIf NNI->NNI_QLDANA =='4'		
				//o status do parecer fica como requer parecer 
				//   	oModelNJJ:LoadValue('NJJ_LIBQLD', '4')  
				//   	lRetorno := .T.
			EndIf 
		EndiF

		// Se for Exclusão
		IF nOperation == MODEL_OPERATION_DELETE	    

			OGA245AtRom( NJJ->( Recno() ) , .f.) //// Atualiza o número do romaneio na Ordem de Trânsito vinculada (se houver) , .f. Remove vinculo

			// Atualiza os dados do romaneio na NF relacionada, em caso de romaneio simbólico
			OGA251Del( NJJ->( Recno() ) ) 

		EndIF	

		lRetorno := FWFormCommit( oModel )
		RestArea( aAreaNNI )
		/** Zera variavel de calculo de descontos com matriz de melhoramentos */
		aMtzDes := { { "", "" }, { "", "" }, { "", "" } }

		// Grava Historico de Classificações do Romaneio
		For nCount := 1 to LEN( aVetNK4 )

			dbSelectArea( 'NK4' )
			dbSetOrder( 1 ) // NK4_FILIAL+NK4_CODROM+STR(NK4_SEQCLA,3,0)+NK4_ITEM
			If !DbSeek( FwxFilial("NK4") + aVetNK4[nCount,2] + STR(aVetNK4[nCount,3],3,0) + aVetNK4[nCount,4] )
				If RecLock('NK4', .t.)
					NK4->( NK4_FILIAL ) := FwxFilial("NK4") //aVetNK4[nCount,  1]
					NK4->( NK4_CODROM ) := aVetNK4[nCount,  2]
					NK4->( NK4_SEQCLA ) := aVetNK4[nCount,  3]
					NK4->( NK4_ITEM )   := aVetNK4[nCount,  4]
					lRecLock := .T.
				EndIf
			Else
				If RecLock('NK4', .F.)
					lRecLock := .T.
				EndIf
			EndIf
			If lRecLock
				NK4->( NK4_CODDES ) := aVetNK4[nCount,  5]
				NK4->( NK4_BASDES ) := aVetNK4[nCount,  7]
				NK4->( NK4_PERDES ) := aVetNK4[nCount,  8]
				NK4->( NK4_READES ) := aVetNK4[nCount,  9]
				NK4->( NK4_QTDDES ) := aVetNK4[nCount, 10]
				NK4->( NK4_DESRES ) := aVetNK4[nCount, 11]
				NK4->( NK4_TABALT ) := aVetNK4[nCount, 12]
				NK4->( NK4_PROALT ) := aVetNK4[nCount, 13]				
				MsUnlock()
				lRecLock := .F.
			EndIf				

		Next nCount	

		/** Chama rotina para fechamento automatico, caso parametro esteja verdadeiro */
		If nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE 

			dbSelectArea( "NJJ" ) // Romaneios
			dbSetOrder( 1 ) 
			nRegNJJ := NJJ->( Recno() )

			OGA245AtRom( nRegNJJ, .T. ) // Atualiza o número do romaneio na Ordem de Trânsito vinculada (se houver)	      

			//// Retirado porque já está sendo iniciado com MODEL_FIELD_INIT
			//			If RecLock('NJJ', .f.)
			//				NJJ->( NJJ_TIPENT ) := '0' //0=Físico	
			//				MsUnLock()
			//			Endif
			////

			//			If NJJ->( NJJ_STATUS ) = "1"
			//				If SuperGetMV( "MV_OG250FE", .f., .f. )
			//					OGA250ATUC( Alias(), Recno(), 4, .t. )
			//				EndIf
			//			EndIf		        
		EndIf

		//Lógica que grava o código do Romaneio e o Item do Romaneio do Campos:
		// DXI_ROMSAI e DXI_ITROMS
		If __lLib1221 .and. NJJ->( NJJ_TIPO ) == "4" .and. AGRTPALGOD(NJJ->( NJJ_CODPRO ))//romaneio de venda e produto algodao
			If !(Empty(aFardRom))
				OGA250BGRV(.F.)
			EndIf
		EndIf

		If lExecAgoClas //se esta alterando o NJJ_PESO apos romaneio confirmado
			//Atualiza a quantidade e o saldo do contrato 
			atuQtdSldCtr()

			If __lLib1221 .and. NJJ->( NJJ_TIPO ) == "4" .and. AGRTPALGOD(NJJ->( NJJ_CODPRO ))//romaneio de venda e produto algodao
				lRetorno := RatFard(NJJ->( NJJ_CODROM ),2) //RATEIO FARDINHOS DE ALGODÃO PESO CHEGADA
			EndIf

		EndIf	

	Endif



	lF10Exec := .t.

	RestArea( aAreaAtu )
Return( lRetorno )

/** {Protheus.doc} fVldNFTrans
Validação dos campos Serie e Número de NF Transito 

@param: 	oParModel - modelo de dados
@return:	.T. / .F.
@author: 	Marlon Richard Trettin
@since: 	05/01/15
@Uso: 		OGA250
*/
Static Function fVldNFTrans( oParModel )

	Local oModel		:= FwModelActive()
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )
	Local oNJM			:= oModel:GetModel( "NJMUNICO" )
	Local oView			:= FwViewActive()
	Local cSerNFT		:= oNJJ:GetValue( "TMP_SERNFT" )
	Local cNumNFT		:= oNJJ:GetValue( "TMP_NUMNFT" )
	Local _NJJNFPSER	:= oNJJ:GetValue( "NJJ_NFPSER" )
	Local _NJJNFPNUM	:= oNJJ:GetValue( "NJJ_NFPNUM" )

	lTemNFTrans  := .F.

	If !Empty( cSerNFT ) .Or. !Empty( cNumNFT ) 
		DbSelectArea( "NK2" ) // Ordens de Transito
		DbSetOrder( 2 ) //NK2_FILIAL+NK2_SERNFT+NK2_NUMNFT
		If DbSeek( xFilial( "NK2" ) + cSerNFT + cNumNFT )

			//Seta a flag que utiliza NF de Transito para .T., para depois buscar o tipo do romaneio de acordo com o tipo de contrato
			lTemNFTrans  := .T.

			If _NJJNFPSER <> cSerNFT .Or. _NJJNFPNUM <> cNumNFT

				If NK2->( NK2_STATUS ) == '2' //2=NFT Emitida

					If oNJM:LENGTH() == 0 // Se não possuir nenhuma linha no grid

						oNJM:AddLine() // Insere uma linha

					Else // Senão, se já possui uma linha no grid, posiciona nela

						oNJM:GoLine( 1 )

					EndIf

					oNJJ:SetValue( "NJJ_CODCTR",  NK2->( NK2_CODCTR ) )
					oNJJ:SetValue( "NJJ_CODAUT", "")
					oNJJ:SetValue( "NJJ_PLACA",  NK2->( NK2_PLACA ) )
					oNJJ:SetValue( "NJJ_CODMOT", NK2->( NK2_CODMOT ) )
					oNJJ:SetValue( "NJJ_CODTRA", NK2->( NK2_CODTRA ) )
					oNJJ:SetValue( "NJJ_CODENT", NK2->( NK2_CODENT ) )
					oNJJ:SetValue( "NJJ_LOJENT", NK2->( NK2_LOJENT ) )
					oNJJ:SetValue( "NJJ_ENTENT", NK2->( NK2_CODENT ) )
					oNJJ:SetValue( "NJJ_ENTLOJ", NK2->( NK2_LOJENT ) )
					oNJJ:SetValue( "NJJ_NFPSER", NK2->( NK2_SERNFT ) )
					oNJJ:SetValue( "NJJ_NFPNUM", NK2->( NK2_NUMNFT ) )
					oNJJ:SetValue( "NJJ_CODSAF", NK2->( NK2_CODSAF ) )

					oNJM:SetValue( "NJM_CODCTR", NK2->( NK2_CODCTR ) )
					oNJM:SetValue( "NJM_CODENT", NK2->( NK2_CODENT ) )
					oNJM:SetValue( "NJM_LOJENT", NK2->( NK2_LOJENT ) )
					oNJM:SetValue( "NJM_NFPSER", NK2->( NK2_SERNFT ) )
					oNJM:SetValue( "NJM_NFPNUM", NK2->( NK2_NUMNFT ) )
					oNJM:SetValue( "NJM_PERDIV", 100 )
					oView:Refresh()

				Else
					Help(, , STR0021, , STR0201 + X3CboxDesc( "NK2_STATUS", NK2->( NK2_STATUS ) ), 1, 0 ) //"Ajuda"###"Não existe o -Contrato- informado."
					Return .F. 
				EndIf
			EndIf

		Else
			Help(, , STR0021, , STR0202, 1, 0 ) //"Ajuda"###"Nota de Trânsito e Série não encontrada."
			Return .F. 
		EndIf
	EndIf

Return .T. 

/** {Protheus.doc} fTrgPlaca
Gatilho no campo Placa que busca o código do motorista

@param: 	oParModel - modelo de dados
@return:	cCodMot
@author: 	Marlon Richard Trettin
@since: 	25/09/14
@Uso: 		OGA250
*/
Static Function fTrgPlaca( oParModel )

	Local oModel		:= oParModel:GetModel()
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )
	Local oView			:= FwViewActive()
	Local cPlaca		:= oNJJ:GetValue( "NJJ_PLACA" )
	Local cCodMot		:= oNJJ:GetValue( "NJJ_CODMOT" )

	If !Empty( cPlaca ) .And. !lTemNFTrans

		dbSelectArea( "DA3" ) // Cadastro de veículos
		dbSetOrder( 1 )
		If dbSeek( xFilial( "DA3" ) + cPlaca )

			cCodMot := DA3->( DA3_MOTORI )

		EndIf

		oNJJ:SetValue( "NJJ_CODMOT", cCodMot )
		IF valType(oView) == 'O' .AND. oView:ACURRENTSELECT[1] == "V250_NJJ"
			oView:Refresh()
		EndIF
	EndIf

Return( cCodMot )


/** {Protheus.doc} OGA250VCTR
Valida contrato para romaneios Fisicos e Simbólicos. Chamado do X3_VALID do campo NJM_CODCTR.

@param: 	Nil
@return:	Nil
@author: 	Marlon Richard Trettin
@since: 	01/01/2015
@Uso: 		OGA250 - Romaneio
*/
Function OGA250VCTR()
	Local aAreaAtu 		:= GetArea()
	Local aAreaNJR 		:= NJR->( GetArea() )
	Local aAreaNNY 		:= NNY->( GetArea() )
	Local lRetorno 		:= .t.
	Local lCadenciaFis  := .t.
	Local oModel		:= FwModelActive()
	Local nLinha		:= 0
	Local nX			:= 0

	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )
	Local cTipo			:= oNJJ:GetValue( "NJJ_TIPO" )
	Local cCodSaf		:= oNJJ:GetValue( "NJJ_CODSAF" )
	Local cTabela		:= oNJJ:GetValue( "NJJ_TABELA" )

	Local oNJM			:= oModel:GetModel( "NJMUNICO" )
	Local cCodCtr		:= oNJM:GetValue( "NJM_CODCTR" )
	Local cOpeFis    	:= oNJM:GetValue( "NJM_OPEFIS" )
	Local cCodEnt		:= oNJM:GetValue( "NJM_CODENT" )
	Local cLojEnt		:= oNJM:GetValue( "NJM_LOJENT" )

	If .Not. Empty( cCodCtr )
		dbSelectArea( "NJR" )
		dbSetOrder( 1 )
		If .Not. dbSeek( xFilial( "NJR" ) + cCodCtr )
			Help(, , STR0021, , STR0030, 1, 0 ) //"Ajuda"###"Não existe o -Contrato- informado."
			lRetorno := .f.
		Else
			// Se tipo do contrato for incompatível com tipo do romaneio
			If NJR->( NJR_TIPO ) <> OGX010TC( cTipo )  
				Help(, , STR0021, , STR0123 + "[ " + X3CboxDesc( "NJR_TIPO", NJR->( NJR_TIPO ) ) + " ]", 1, 0 ) //"Ajuda"###"O -Contrato- informado não pode ser utilizado neste romaneio, pois é um contrato do tipo "
				lRetorno := .f.
			EndIf

			// Se produto do contrato for diferente do produto do item do romaneio
			If  NJR->( NJR_CODPRO ) <> oNJM:GetValue( "NJM_CODPRO" )
				Help(, , STR0021, , STR0124 + Chr(10) + Chr(13) + "[ " + NJR->( NJR_CODPRO )+ " ]", 1, 0 ) //"Ajuda"###"O -Produto- do contrato informado é diferente do produto informado na linha do item do romaneio."
				lRetorno := .f.
			EndIf

			// Se o contrato pertence a outra entidade
			If NJR->( NJR_CODENT + NJR_LOJENT ) <> cCodEnt + cLojEnt
				Help(, , STR0021, , STR0118 + Chr(10) + Chr(13) + "[ " + NJR->( NJR_CODENT ) +" / " + NJR->( NJR_LOJENT ) + " ]", 1, 0 ) //"Ajuda"###"O -Contrato- informado pertence a outra Entidade / Loja."
				lRetorno := .f.
			EndIf

			// Verifica se o contrato possui cadência Física
			dbSelectArea( "NNY" )
			dbSetOrder( 1 )		
			dbSeek( xFilial( "NNY" ) + cCodCtr)
			While .Not. NNY->( Eof() ) .And. NNY->( NNY_FILIAL ) + NNY->( NNY_CODCTR ) == xFilial( "NNY" ) + cCodCtr
				If NNY->( NNY_TIPENT ) == '1' //Gerencial
					lCadenciaFis := .f.
				Endif
				NNY->( dbSkip() )
			EndDo
			If .Not. lCadenciaFis
				Help(, , STR0021, , STR0092 + cCodCtr, 1, 0 ) //"Ajuda"###"Somente contratos que possuem cadência do tipo -Física- podem ser utilizados neste romaneio. Retire o contrato: "+cCodCtr
				lRetorno := .f.
			Endif

			If lRetorno

				// Se possui nota de transito
				If lTemNFTrans
					If 	   NJR->( NJR_TIPO ) == "1" ; cTipo := "5"
					ElseIf NJR->( NJR_TIPO ) == "2" ; cTipo := "4"
					ElseIf NJR->( NJR_TIPO ) == "3" ; cTipo := "3"
					ElseIf NJR->( NJR_TIPO ) == "4" ; cTipo := "2"
					EndIf
					oNJJ:SetValue( "NJJ_TIPO"	, cTipo )
				EndIf		
				cCodSaf := NJR->( NJR_CODSAF )
				cTabela := NJR->( NJR_TABELA )
				cOpeFis := NJR->( NJR_OPEFIS )

				If NJR->( NJR_CODSAF ) <> cCodSaf .And. !Empty( cCodSaf )
					Help(, , STR0021, , STR0033, 1, 0 ) //"Ajuda"###"O contrato esta com -Safra- diferente do romaneio."
					lRetorno := .f.
				Else
					If NJR->( NJR_TABELA ) <> cTabela .And. !Empty( cTabela )
						Help(, , STR0021, , STR0034, 1, 0 ) //"Ajuda"###"O contrato esta com -Tabela de Descontos- diferente do romaneio."
						lRetorno := .f.
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	If lRetorno

		/////////////////////////////////////////////
		// Atualiza status de contrato do romaneio
		/////////////////////////////////////////////
		oNJJ:SetValue( "NJJ_STACTR"	, '2' ) //2=Com CTR

		nLinha := oNJM:GetLine()
		For nX := 1 to oNJM:Length()
			oNJM:GoLine( nX )

			// Se algum item do romaneio NÃO tem contrato, passa o status para 1=Sem CTR
			If Empty( oNJM:GetValue( "NJM_CODCTR" ) )
				oNJJ:SetValue( "NJJ_STACTR"	, '1' ) //1=Sem CTR
			EndIf
		Next nX
		oNJM:GoLine( nLinha )

	EndIf

	RestArea( aAreaNNY )
	RestArea( aAreaNJR )
	RestArea( aAreaAtu )
Return( lRetorno )

/** {Protheus.doc} OGA250PROD
Função para validação do campo produto com tabela

@param: 	Nil
@author: 	Ana Laura Olegini
@since: 	27/11/2015
@Uso: 		SIGAARM - Originação de Grãos
*/
/*Function OGA250PROD()
Local lRet			:= .T.
Local aAreaAtu 		:= GetArea()
Local oModel		:= FwModelActive()
Local oFldNJJ		:= oModel:GetModel( "NJJUNICO" )
Local cTabela		:= oFldNJJ:GetValue( "NJJ_TABELA" )	
Local cCodPro		:= oFldNJJ:GetValue( "NJJ_CODPRO" )	

//para o campo de cod. do produto vazio
If cCodPro <>
//verifica na tabela de produto pelo grupo se o grupo é existente
//se grupo não existir apresenta mensagem para informar o grupo
If !AGRIFDBSEEK("SB1",NNI->( NNI_PRODGR ),4,.F.)
AGRHELPNC("","","AJUDA")
lRet := .F.
EndIf
EndIf 
Return lRet
*/

/** {Protheus.doc} OGA250VTAB
Função para validação do código da tabela de descontos e carregar o gride de classificação
Chamada do valid do campo NJJ_TABELA

@param: 	Nil
@return:	lRetorno - .T. ou .F.
@author: 	Equipe AgroIndustria
@since: 	01/01/2015
@Uso: 		OGA250 - Romaneio
*/
Function OGA250VTAB( )
	Local lRetorno 		:= .t.
	Local aAreaAtu 		:= GetArea()
	Local oModel		:= FwModelActive()
	Local oFldNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local oGrdNJK		:= oModel:GetModel( "NJKUNICO" )
	Local cProduto		:= oFldNJJ:GetValue( 'NJJ_CODPRO' )
	Local cTabela		:= oFldNJJ:GetValue( "NJJ_TABELA" )
	Local oView			:= FWViewActive()
	Local cItem    		:= ""
	Local nLinha 		:= oGrdNJK:Length()
	Local nCount		:= 0
	Local nX			:= 0
	Local nAuxCount  	:= 0
	Local cRomaneio  	:= oFldNJJ:GetValue( "NJJ_CODROM" )
	Local nSequencia 	:= 0
	Local aDescont		:= {}   // Array que Irá conter : { Cod.Classificação,Resultado Classif,Se foi informado ou não }
	Local nOperation	:= oModel:GetOperation()

	////////////////////
	// Popula o array de histórico de classificações do romaneio (aNK4)
	////////////////////
	aVetNK4 := {}

	//Validação para alteração [Parecer Qualidade]
	If nOperation == MODEL_OPERATION_UPDATE 
		If !Empty(oFldNJJ:Getvalue('NJJ_QPAREC'))
			DbSelectArea( 'NKJ' )
			DbSetOrder( 1 )
			If dbSeek( xFilial('NKJ')+oFldNJJ:Getvalue('NJJ_QPAREC'))
				If NKJ->NKJ_LIBQLD == '1'	//1=SIM 
					Help(, , STR0021, , STR0203, 1, 0 )	//"AJUDA"###"Esse romaneio esta aprovado pelo parecer da qualidade. Não pode ser alterado tabela e/ou classificação."
					lRetorno := .F.	
				EndIf 
			EndIf 
		EndIf
	EndIf

	dbSelectArea( 'NK4' )
	dbSetOrder( 1 )
	If dbSeek( xFilial('NK4') + cRomaneio )
		While !NK4->(Eof()) .And. NK4->NK4_FILIAL + NK4->NK4_CODROM == xFilial('NK4') + cRomaneio
			nSequencia := NK4->( NK4_SEQCLA )
			NK4->(DbSkip())
		EndDo		
	EndIf

	/**
	Se já existem descontos anteriormente cadastrados para o romaneio
	**/

	oGrdNJK:SetNoInsert( .f. )
	oGrdNJK:SetNoDelete( .f. )

	nSequencia += 1	

	//oGrdNJK:ClearData()
	//oView:Refresh()

	/****
	For nX := 1 to oGrdNJK:Length()
	oGrdNJK:GoLine( nX )
	If !oGrdNJK:IsDeleted()
	aAdd( aDescont, { oGrdNJK:GetValue( "NJK_CODDES" ), oGrdNJK:GetValue( "NJK_PERDES" ) } )
	aAdd( aVetNK4, { xFilial('NJK'), cRomaneio, nSequencia, oGrdNJK:GetValue( "NJK_ITEM" ), ;
	oGrdNJK:GetValue( "NJK_CODDES" ), " " , oGrdNJK:GetValue( "NJK_BASDES" ),  ; 
	oGrdNJK:GetValue( "NJK_PERDES" ), oGrdNJK:GetValue( "NJK_READES" ), oGrdNJK:GetValue( "NJK_QTDDES" ),  ;
	oGrdNJK:GetValue( "NJK_DESRES" ), cTabela, ;
	oFldNJJ:GetValue( 'NJJ_CODPRO' )})

	oGrdNJK:LoadValue( "NJK_PERDES", 0 )		
	oGrdNJK:DeleteLine()
	EndIf	
	Next nX
	***/
	dbSelectArea( 'NNI' ) // Tabelas de descontos
	dbSetOrder( 1 )
	If dbSeek( xFilial( 'NNI' ) + cTabela )
		If !Empty( NNI->( NNI_CODPRO ) )
			If cProduto <> NNI->( NNI_CODPRO )
				Help(, , STR0025, , STR0178, 1, 0 )	//"Produto não compatível com produto da tabela."##"Favor informar um produto válido."##"AJUDA"
				lRetorno := .F.
			EndIf
			If NNI->(NNI_QLDANA) == '1'
				oFldNJJ:LoadValue( "NJJ_LIBQLD", "0" )
			ElseIf NNI->(NNI_QLDANA) $ "2|3|4"
				oFldNJJ:LoadValue( "NJJ_LIBQLD", "3" )
			EndIf
		Else	
			//verifica na tabela de produto pelo grupo se o grupo é existente
			//se grupo não existir apresenta mensagem para informar o grupo
			cGrupo := ''
			dbSelectArea( 'SB1' )
			dbSetOrder( 1 )
			dbSeek( xFilial('SB1') + cProduto)
			cGrupo := SB1->( B1_GRUPO )
			If NNI->( NNI_PRODGR ) <> cGrupo
				Help(, , STR0025, , STR0182 , 1, 0 )	//"Produto não faz parte do grupo informado na tabela."##"Favor informar um produto válido."##"AJUDA"
				lRetorno := .F.
			EndIf 
			If NNI->(NNI_QLDANA) == '1'
				oFldNJJ:LoadValue( "NJJ_LIBQLD", "0" )
			ElseIf NNI->(NNI_QLDANA) $ "2|3|4"
				oFldNJJ:LoadValue( "NJJ_LIBQLD", "3" )
			EndIf
		EndIf 
		IF lRetorno
			// Apos Validar a Tabela, Limpo o Grid Caso já tenha descontos ref. a uma outra tabela //
			//oGrdNJK:ClearData()  comentado 18/01/16, pois ao trocar tabela de descontos, ocorre erro.
			For nX := 1 to oGrdNJK:Length()
				oGrdNJK:GoLine( nX )
				If !oGrdNJK:IsDeleted()
					// ADescont Utilizado na Troca de tabela para aproveitar o resultado, e se o resultado foi informado par aum item do desconto
					aAdd( aDescont, { oGrdNJK:GetValue( "NJK_CODDES" ), oGrdNJK:GetValue( "NJK_PERDES" ), oGrdNJK:GetValue( "NJK_RESINF") } )
					aAdd( aVetNK4, { xFilial('NJK'), cRomaneio, nSequencia, oGrdNJK:GetValue( "NJK_ITEM" ), ;
					oGrdNJK:GetValue( "NJK_CODDES" ), " " , oGrdNJK:GetValue( "NJK_BASDES" ),  ; 
					oGrdNJK:GetValue( "NJK_PERDES" ), oGrdNJK:GetValue( "NJK_READES" ), oGrdNJK:GetValue( "NJK_QTDDES" ),  ;
					oGrdNJK:GetValue( "NJK_DESRES" ), cTabela, ;
					oFldNJJ:GetValue( 'NJJ_CODPRO' )})

					oGrdNJK:LoadValue( "NJK_PERDES", 0 )		
					oGrdNJK:DeleteLine()
				EndIf	
			Next nX

			ItensClass(aDescont)

			//Seta o status da classificacao como não classificado
			oFldNJJ:SetValue( "NJJ_STSCLA", "0" )		
		EndIF
	Else
		Help(, , STR0025, , STR0037, 1, 0 ) //"Ajuda"###"Não existe -Tabela de Descontos- cadastrada!!!"
		lRetorno := .f.
	EndIf

	oGrdNJK:SetNoInsert( .t. )
	oGrdNJK:SetNoDelete( .t. )
	oGrdNJK:GoLine( 1 )


	IF !Type('oView') == 'U'	//Tratamento para Execauto, ( a View não Existe no Execauto)
		oView:Refresh("V250_NJK")
	EndIF


	RestArea( aAreaAtu )
Return( lRetorno )

/** {Protheus.doc} fTrgQtdFis
Gatilho para atribuir a quantidade fiscal (NJJ_QTDFIS) ao peso subtotal (NJJ_PSSUBT) em caso de romaneio simbolico

@param: 	Nil
@return:	nPsSubt - Peso subtotal
@author: 	Marlon Richard Trettin
@since: 	05/05/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fTrgQtdFis( oParModel )
	Local oModel		:= oParModel:GetModel()
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )

	oNJJ:SetValue( "NJJ_PSSUBT", oNJJ:GetValue( "NJJ_QTDFIS" ) )

Return( oNJJ:GetValue( "NJJ_QTDFIS" ) )

/** {Protheus.doc} fTrgQtdFia
Gatilho para atribuir  peso subtotal (NJJ_PSSUBT) a quantidade fiscal (NJM_QTDFIS) em caso de romaneio simbolico

@param: 	Nil
@return:	nPsSubt - Peso subtotal
@author: 	Marcelo Wesan
@since: 	29/05/2017
@Uso: 		OGA250 - Romaneio

*/
Static Function fTrgQtdFia( oParModel )
	Local oModel		:= oParModel:GetModel()
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )

	nRetorno := oNJJ:GetValue( "NJJ_PSSUBT" )

Return( nRetorno )

/** {Protheus.doc} fTrgPesoLiq
Gatilho para recalcular quantidades de desconto e retornar o Peso Liquido (NJJ_PSLIQU)

@param: 	Nil
@return:	nPsLiqu - Peso liquido para o romaneio
@author: 	Marlon Richard Trettin
@since: 	05/05/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fTrgPesoLiq( oParModel )
	Local oModel		:= oParModel:GetModel()
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )
	Local nRetorno	:= 0
	Local lSimbolico	:= ( oNJJ:GetValue( "NJJ_TIPENT" ) == "2" ) //0=Físico;1=Gerencial;2=Simbolico;3=Retenção
	Local nPsSubt		:= oNJJ:GetValue( "NJJ_PSSUBT" )

	// Calcula os descontos
	OGA250ATUG()

	//Carrega o novo campo NJJ_PESO3 com o valor do campo NJJ_PSLIQU - DAGROGAP-446
	oNJJ:LoadValue( "NJJ_PESO3", oNJJ:GetValue( "NJJ_PSLIQU" ) ) 

	// Se for romaneio simbólico
	If lSimbolico
		//		If nPsSubt > 0
		oNJJ:SetValue( "NJJ_STSPES", "2" ) // 0=Sem Pesagem; 1=Primeira Pesagem; 2=Segunda Pesagem 
		oNJJ:SetValue( "NJJ_DATPS1", dDataBase )
		oNJJ:SetValue( "NJJ_HORPS1", Substr( Time(), 1, 5 ) )
		oNJJ:SetValue( "NJJ_PESO1" , nPsSubt )
		oNJJ:SetValue( "NJJ_MODPS1", "M" )
		oNJJ:SetValue( "NJJ_DATPS2", dDataBase )
		oNJJ:SetValue( "NJJ_HORPS2", Substr( Time(), 1, 5 ) )
		oNJJ:SetValue( "NJJ_PESO2" , 0 )
		oNJJ:SetValue( "NJJ_MODPS2", "M" )
		//		EndIf
	EndIf

	nRetorno := oNJJ:GetValue( "NJJ_PSLIQU" )

Return( nRetorno )

/** {Protheus.doc} cDefClasDesc(cTipoRom)
Define quem é o mandante da classificação para desconto do romaneio
1 = fisica --- padrao
2 = fiscal

@param: 	cTipoRom - NJJ_TIPO - tipo de romaneio
@return:	Caracter
@author: 	Claudineia Heerdt Reinert
@Uso: 		OGA250 - Romaneio
*/
Function cDefClasDesc (cTipoRom) 
	//Obtem o mandante da classificação para calculo dos descontos - DAGROGAP-514
	Local cRet 		:= "1" //1-fisica - padrão
	Local lFiscal 	:= .F. //se tem class fiscal na NJK
	Local oModel	:= FwModelActive()
	Local oNJJ		
	Local oNJK			
	Local nOperation	
	Local nLinha
	Local nX

	If oModel <> nil
		oNJJ		:= oModel:GetModel( "NJJUNICO" )
		oNJK		:= oModel:GetModel( "NJKUNICO" )	
		nOperation	:= oModel:GetOperation()
		//TODO Revisar este trecho abaixo, Informações não são passadas para o Model corretamente.
		If oNJK <> nil .And. oNJK:Length() > 0 
			If cTipoRom = "4" .and. nOperation = MODEL_OPERATION_UPDATE
				//procura se tem itens de classificação com class fiscal
				nLinha := oNJK:GetLine()
				For nX := 1 to oNJK:Length()
					oNJK:GoLine( nX )
					If .Not. oNJK:IsDeleted() .And. oNJK:GetValue("NJK_TPCLAS") = "2"
						lFiscal := .T.
					EndIf
				Next nX
				oNJK:GoLine( nLinha )

				If lFiscal //se tiver class fiscal
					cRet := "2" //2-Fiscal
				EndIf

			ElseIf cTipoRom = "4" .and. nOperation = MODEL_OPERATION_INSERT .and. lChkAgoClas
				//se é romaneio de saida de venda, é inclusão e o parametro MV_AGOCLAS esta ativo
				cRet := "2" //2-Fiscal
			EndIf
		EndIf
	EndIf
	//Integridade da função
	If oModel <> Nil
		If cTipoRom = "4"
			DbSelectArea( "NJK" ) // Classificaçõe do romaneio
			DbSetOrder( 1 ) //NJK_FILIAL+NJK_CODROM+NJK_ITEM
			If dbSeek( xFilial( "NJK" ) + NJJ->( NJJ_CODROM ) )
				While !( NJK->( Eof() ) ) .And. NJK->( NJK_FILIAL ) + NJK->( NJK_CODROM ) == xFilial( "NJK" ) + NJJ->( NJJ_CODROM )
					If NJK->( NJK_TPCLAS ) = "2"
						cRet := "2"
					EndIf
					NJK->( DbSkip())	
				EndDo 
			EndIf
		EndIf
	EndIf

Return cRet

/** {Protheus.doc} CalcDescBrw()
Calcula quantidades de desconto quando a pesagem é feita direto no browser, e grava

@param: 	Nil
@return:	Nil
@author: 	Marlon Richard Trettin
@since: 	16/12/2014
@Uso: 		OGA250 - Romaneio
*/
Static Function CalcDescBrw()

	Local nY		:= 0
	Local cTabela := ""
	Local aDescont	:= {}
	Local aDesconAux:= {}
	Local aProcess	:= {}

	Local nPsSubt	:= NJJ->( NJJ_PSSUBT )
	Local nPsDesc	:= 0
	Local nPsBase	:= nPsSubt - nPsDesc
	Local nPsExtr	:= 0
	Local nPsLiqu	:= nPsSubt - ( nPsDesc + nPsExtr )
	Local nSomaNJM := 0
	Local nNJMRECNO := 0

	Local lSimbolico	:= ( NJJ->( NJJ_TIPENT ) == "2" ) //0=Físico;1=Gerencial;2=Simbolico;3=Retenção
	Local lClassOK	:= lSimbolico
	Local lMudaCtr	:= .f.
	Local cClassCtr := cDefClasDesc(NJJ->( NJJ_TIPO)) //Obtem o mandante da classificação para calculo dos descontos - DAGROGAP-514
	Local aAreaAtu  := GetArea()

	DbSelectArea( "NJK" ) // Classificaçõe do romaneio
	DbSetOrder( 1 ) //NJK_FILIAL+NJK_CODROM+NJK_ITEM
	If dbSeek( xFilial( "NJK" ) + NJJ->( NJJ_CODROM ) )
		While !( NJK->( Eof() ) ) .And. NJK->( NJK_FILIAL ) + NJK->( NJK_CODROM ) == xFilial( "NJK" ) + NJJ->( NJJ_CODROM )

			aAdd( aDescont, { NJK->( NJK_CODDES ), NJK->( NJK_PERDES ) } )

			If cClassCtr = NJK->(NJK_TPCLAS)// aDesconAux - contem somente os dados do mandante
				aAdd(aDesconAux,{ NJK->( NJK_CODDES ), NJK->( NJK_PERDES ) } )
			EndIf

			NJK->( DbSkip())	

		EndDo 

		aProcess := OGX004DESC( NJJ->( NJJ_TABELA ), nPsSubt, aDesconAux)

		If Len( aProcess ) > 0

			dbSeek( xFilial( "NJK" ) + NJJ->( NJJ_CODROM ) )
			While !( NJK->( Eof() ) ) .And. NJK->( NJK_FILIAL ) + NJK->( NJK_CODROM ) == xFilial( "NJK" ) + NJJ->( NJJ_CODROM )

				nY := aScan( aProcess, { | x | AllTrim( x[ 1 ] ) = AllTrim( NJK->( NJK_CODDES ) ) } )
				If nY > 0
					If RecLock( "NJK", .F. )
						If cClassCtr = NJK->(NJK_TPCLAS)// Grava na base somente calculo do mandante - DAGROGAP-446
							NJK->( NJK_BASDES ) := aProcess[ nY, 2 ] 
							NJK->( NJK_PERDES ) := aProcess[ nY, 3 ] 
							NJK->( NJK_READES ) := aProcess[ nY, 4 ] 
							NJK->( NJK_QTDDES ) := aProcess[ nY, 5 ] 
							nPsDesc += aProcess[ nY, 5 ]
						Else
							NJK->( NJK_QTDDES ) := 0 
						EndIf
						// Busca descrição do resultado do desconto
						__nDesOGA250 := AGRDESCRINNK( NJJ->( NJJ_TABELA ), NJK->( NJK_CODDES ), NJK->( NJK_PERDES ) )
						NJK->( NJK_DESRES ) := __nDesOGA250

						//Ao preencher a pesagem 
						If aProcess[ nY, 3 ] > 0
							lClassOK := .t.
						EndIf

						If .Not. Empty( aProcess[ nY, 7 ] ) .and. NJJ->( NJJ_TABELA ) <> aProcess[ nY, 7 ]
							cTabela  := aProcess[ nY, 7 ]
							lMudaCtr := .t.
						EndIf	

						NJK->( MsUnLock() )
					EndIf
				EndIf

				NJK->( DbSkip() )
			EndDo

		EndIf

	Endif	

	If RecLock( "NJJ", .F. )
		NJJ->( NJJ_PSDESC ) := nPsDesc 
		NJJ->( NJJ_PSBASE ) := nPsSubt - nPsDesc 
		NJJ->( NJJ_PSEXTR ) := nPsExtr 
		NJJ->( NJJ_PSLIQU ) := nPsSubt - ( nPsDesc + nPsExtr ) 

		//Valor do novo campo NJJ_PESO3 deve ser igual ao valor do campo NJJ_PSLIQU - DAGROGAP-446
		If !lEntrAtual .and. !lExecAgoClas
			NJJ->( NJJ_PESO3 ) := NJJ->( NJJ_PSLIQU ) 
		EndIf

		if lMudaCtr
			NJJ->( NJJ_STSCTR ) := "1"  //1=Sem Ctr.
		EndIf

		If !Empty(cTabela)
			//MsgAlert( "A tabela de classificação foi alterada de " + NJJ->( NJJ_TABELA ) + " para " + cTabela + ", que é a tabela alternativa." )
			//NJJ->( NJJ_TABELA ) := cTabela
			DbSelectArea( 'NNI' )
			DbSetOrder( 1 )
			If DbSeek( xFilial('NNI') + cTabela)
				NJJ->NJJ_TABELA	:= cTabela
				NJJ->NJJ_CODPRO := NNI->NNI_CODPRO			
				MsgAlert( STR0195 + NJJ->( NJJ_TABELA ) + STR0196 + cTabela + STR0197 ) //"A tabela de classificação foi alterada de " + NJJ->( NJJ_TABELA ) + " para " + cTabela + ", que é a tabela alternativa."

				OGA250VTAB()
			EndIf
		Else
			//Atualiza campo "Status" na aba "Amostra" para "Classificado" caso seja "Verdadeiro" .T.
			If lClassOK
				NJJ->( NJJ_STSCLA ) := "1" //1=Classificada
			Else
				NJJ->( NJJ_STSCLA ) := "0" //0=Não Classificada
			EndIf
		EndIf

		NJJ->( MsUnLock() )
	EndIf

	//Salva a area atual - DAGROGAP-446
	aAreaAtu := NJM->(GetArea())

	nSomaNJM := 0
	DbSelectArea( "NJM" ) // Comercializações do romaneio
	DbSetOrder( 1 ) //NJM_FILIAL+NJM_CODROM+NJM_ITEROM
	If dbSeek( xFilial( "NJM" ) + NJJ->( NJJ_CODROM ) )
		While !( NJM->( Eof() ) ) .And. NJM->( NJM_FILIAL ) + NJM->( NJM_CODROM ) == xFilial( "NJK" ) + NJJ->( NJJ_CODROM )

			If RecLock( "NJM", .F. )
				//Utiliza o valor do novo campo NJJ_PESO3 para realizar os calculos - DAGROGAP-446
				NJM->( NJM_QTDFCO ) := Round( ( NJJ->( NJJ_PESO3 ) * ( NJM->( NJM_PERDIV ) / 100 ) ), nDecPeso )

				nSomaNJM += NJM->( NJM_QTDFCO )
				if lMudaCtr
					NJM->( NJM_CODCTR ) := " "
				EndIf
				NJM->( MsUnLock() )
				nNJMRECNO := NJM->( Recno() )
			EndIf

			NJM->( DbSkip() )					
		EndDo

		// Se deu alguma diferença no total por conta de arredondamento
		//Utiliza o novo campo NJJ_PESO3 para os calculos - DAGROGAP-446
		If nSomaNJM <> NJJ->( NJJ_PESO3 )
			NJM->( DbGoTo( nNJMRECNO ) )
			If RecLock( "NJM", .F. )
				NJM->( NJM_QTDFCO ) += ( NJJ->( NJJ_PESO3 ) - nSomaNJM ) // Ajusta a diferença no último item do romaneio
				NJM->( MsUnLock() )
			EndIf
		EndIf
	EndIf
	//Restaura a area salva anteriormente - DAGROGAP-446
	RestArea(aAreaAtu)

Return( NIL )


/** {Protheus.doc} fTrgPerDiv
Gatilho disparado pelo campo NJM_PERDIV, para atualizar o campo de quantidade (NJM_QTDFCO)

@param: 	oParModel 
@return:	nQtdLiq - Quantidade para NJM_QTDFCO
@author: 	Marlon Richard Trettin
@since: 	02/02/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fTrgPerDiv( oParModel )
	Local oModel		:= oParModel:GetModel()
	Local oNJJ 		:= oModel:GetModel( "NJJUNICO" )
	Local oNJM 		:= oModel:GetModel( "NJMUNICO" )
	Local nQtdLiq		:= 0

	//Utiliza o valor do novo campo NJJ_PESO3 para realizar os calculos - DAGROGAP-446
	//nQtdLiq := Round( ( oNJJ:GetValue( "NJJ_PSLIQU" ) * ( oNJM:GetValue( "NJM_PERDIV" ) / 100 ) ), nDecPeso )
	nQtdLiq := Round( ( oNJJ:GetValue( "NJJ_PESO3" ) * ( oNJM:GetValue( "NJM_PERDIV" ) / 100 ) ), nDecPeso )

	oNJM:SetValue( "NJM_QTDFCO", nQtdLiq )

	If (oNJM:GetValue( "NJM_TPFORM" ) == "1" .and. oNJJ:GetValue( "NJJ_TIPENT" ) <> "1") .or. (cPaisLoc == "PAR" .or. cPaisLoc == "ARG")//0=Físico;1=Gerencial;2=Simbolico;3=Retenção  Dekalpar
		oNJM:LoadValue( "NJM_QTDFIS", nQtdLiq )	
		oNJM:LoadValue( "NJM_VLRUNI", oNJJ:GetValue( "NJJ_VLRUNI" ) )	
		oNJM:LoadValue( "NJM_VLRTOT", oNJJ:GetValue( "NJJ_VLRUNI" ) * nQtdLiq )	
	EndIf

Return( nQtdLiq )


/** {Protheus.doc} fTrgQtdFco
Gatilho disparado pelo campo NJM_QTDFCO, para atualizar o campo de percentual (NJM_PERDIV) 

@param: 	oParModel
@return:	nPerLiq - Percentual para NJM_PERDIV
@author: 	Marlon Richard Trettin
@since: 	02/02/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fTrgQtdFco( oParModel )
	Local oModel		:= oParModel:GetModel()
	Local oNJJ 		:= oModel:GetModel( "NJJUNICO" )
	Local oNJM 		:= oModel:GetModel( "NJMUNICO" )
	Local nPerLiq		:= 0

	//Fazer os calculos usando o novo campo NJJ_PESO3 - DAGROGAP-446
	//nPerLiq := Round( ( 100 * ( oNJM:GetValue( "NJM_QTDFCO" ) / oNJJ:GetValue( "NJJ_PSLIQU" ) ) ), TamSX3( "NJM_PERDIV" )[2] )
	nPerLiq := Round( ( 100 * ( oNJM:GetValue( "NJM_QTDFCO" ) / oNJJ:GetValue( "NJJ_PESO3" ) ) ), TamSX3( "NJM_PERDIV" )[2] )

	oNJM:LoadValue("NJM_PERDIV", nPerLiq ) // Usado LoadValue() pra não disparar novamente o gatilho

Return( nPerLiq )


/** {Protheus.doc} fVldNJJ1
Função de validação de vários campos da NJJ e preenchimento automatico da NJM

@param: 	Nil
@author: 	Marlon Richarda trettin
@since: 	16/07/2015
@Uso: 		SIGAAGR
*/
Static Function fVldNJJ1( oField, cCpo )
	Local oModel		:= FwModelActive()
	Local oNJM			:= oModel:GetModel( "NJMUNICO" )
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )
	Local nLinha 		:= oNJM:GetLine()

	oNJM:GoLine( 1 )

	If cCpo == 'NJJ_CODENT'
		If !Empty( oNJJ:GetValue( "NJJ_CODENT" ) )  
			oNJM:SetValue( "NJM_CODENT", oNJJ:GetValue( "NJJ_CODENT" ) )
		EndIf

		If Empty( oNJJ:GetValue( "NJJ_ENTENT" ) )  
			oNJJ:SetValue( "NJJ_ENTENT", oNJJ:GetValue( "NJJ_CODENT" ) )
		EndIf	

	ElseIf cCpo == 'NJJ_LOJENT'

		If !Empty( oNJJ:GetValue( "NJJ_LOJENT" ) )  
			If ExistCpo( 'NJ0', oNJJ:GetValue( "NJJ_CODENT" ) + oNJJ:GetValue( "NJJ_LOJENT" ) )
				oNJM:SetValue( "NJM_LOJENT", oNJJ:GetValue( "NJJ_LOJENT" ) )
			Else
				Return( .F. )
			EndIf
		EndIf

		If Empty( oNJJ:GetValue( "NJJ_ENTLOJ" ) )
			oNJJ:SetValue( "NJJ_ENTLOJ", oNJJ:GetValue( "NJJ_LOJENT" ) )
		EndIf

	ElseIf cCpo == 'NJJ_CODSAF'
		If !Empty( oNJJ:GetValue( "NJJ_CODSAF" )  )
			If ExistCpo('NJU', oNJJ:GetValue( "NJJ_CODSAF" ) ) .And. OGA250ACTR()
				oNJM:SetValue( "NJM_CODSAF", oNJJ:GetValue( "NJJ_CODSAF" ) )
			Else
				Return( .F. )
			EndIf
		EndIf

	ElseIf cCpo == 'NJJ_CODPRO'
		If !Empty( oNJJ:GetValue( "NJJ_CODPRO" ) )
			If ExistCpo( "SB1", oNJJ:GetValue( "NJJ_CODPRO" ) )
				oNJM:SetValue( "NJM_CODPRO", oNJJ:GetValue( "NJJ_CODPRO" ) )
			Else
				Return( .F. )
			EndIf
		EndIf

	ElseIf cCpo == 'NJJ_LOCAL'
		If !Empty(oNJJ:GetValue( "NJJ_LOCAL" ))
			If ExistCpo('NNR', oNJJ:GetValue( "NJJ_LOCAL" ) )
				oNJM:SetValue( "NJM_LOCAL", oNJJ:GetValue( "NJJ_LOCAL" ) )
			Else
				Return( .F. )
			EndIf
		EndIf
	EndIf

	oNJM:GoLine( nLinha )
Return( .T. )

/** {Protheus.doc} fVldNJJ2
Função de validação de vários campos da NJJ e preenchimento automatico da NJM

@param: 	Nil
@author: 	Marlon Richarda trettin
@since: 	16/07/2015
@Uso: 		SIGAAGR
*/
Static Function fVldNJJ2( oField, cCpo )
	Local oModel		:= FwModelActive()
	Local oNJM			:= oModel:GetModel( "NJMUNICO" )
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )
	Local nLinha 		:= oNJM:GetLine()
	Local lRet := .T.

	oNJM:GoLine( 1 )

	If !Empty(oNJJ:GetValue( "NJJ_DOCSER" )) .and. NJJ -> NJJ_TPFORM = "2"
		oNJM:SetValue( "NJM_DOCSER", oNJJ:GetValue( "NJJ_DOCSER" ) )
	EndIf
	If !Empty(oNJJ:GetValue( "NJJ_DOCNUM" ))
		oNJM:SetValue( "NJM_DOCNUM", oNJJ:GetValue( "NJJ_DOCNUM" ) )
	EndIf
	If !Empty(oNJJ:GetValue( "NJJ_DOCEMI" ))
		oNJM:SetValue( "NJM_DOCEMI", oNJJ:GetValue( "NJJ_DOCEMI" ) )
	EndIf
	If !Empty(oNJJ:GetValue( "NJJ_DOCESP" ))
		oNJM:SetValue( "NJM_DOCESP", oNJJ:GetValue( "NJJ_DOCESP" ) )
	EndIf
	If !Empty(oNJJ:GetValue( "NJJ_NFPSER" ))
		oNJM:SetValue( "NJM_NFPSER", oNJJ:GetValue( "NJJ_NFPSER" ) )
	EndIf
	If !Empty(oNJJ:GetValue( "NJJ_NFPNUM" ))
		oNJM:SetValue( "NJM_NFPNUM", oNJJ:GetValue( "NJJ_NFPNUM" ) )
	EndIf

	If !Empty(oNJJ:GetValue( "NJJ_TES" ))
		oNJM:SetValue( "NJM_TES", oNJJ:GetValue( "NJJ_TES" ) )
	EndIf

	If cCpo == 'NJJ_DOCESP' .And. !Empty(oNJJ:GetValue( "NJJ_DOCESP" )) .And.;
	!ExistCpo('SX5','42'+oNJJ:GetValue("NJJ_DOCESP"))
		lRet := .F.
	EndIf

	If cCpo == 'NJJ_CHVNFE'
		lRet := OGA250CHNF()
		If lRet
			oNJM:SetValue( "NJM_CHVNFE", oNJJ:GetValue( "NJJ_CHVNFE" ) )
		EndIf
	EndIf

	oNJM:GoLine( nLinha )
Return lRet

/** {Protheus.doc} fVldNJJ3
Função de validação de vários campos da NJJ e preenchimento automatico da NJM

@param: 	Nil
@author: 	Marlon Richarda trettin
@since: 	16/07/2015
@Uso: 		SIGAAGR
*/
Static Function fVldNJJ3( oField )

	Local oModel		:= FwModelActive()
	Local oNJM			:= oModel:GetModel( "NJMUNICO" )
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )
	Local nLinha 		:= oNJM:GetLine()
	Local oView			:= FWViewActive()

	oNJM:GoLine( 1 )

	If oNJJ:GetValue( "NJJ_STATUS" ) $ "2|3" .and. !lExecAgoClas
		Help(, , STR0021, , STR0131, 1, 0 ) //"Não é permitido alterar este campo em Romaneio com Status -Atualizado- ou -Confirmado-."
		Return( .F. )
	EndIf

	If oNJJ:GetValue( "NJJ_TIPO" ) $ "2|4|6|8"; // Se tipo do romaneio for de SAÍDA
	.And. oNJJ:GetValue( "NJJ_TPFORM" ) <> "1"  // e Formulário Próprio for diferente de SIM
		Help(, , STR0021, , STR0138 , 1, 0 ) //"Para romaneios de SAÍDA, é obrigatório informar o Formulário Próprio igual a SIM."
		Return( .F. )
	Else
		oNJM:SetValue( "NJM_TPFORM", oNJJ:GetValue( "NJJ_TPFORM" ) )
	EndIf

	If !Empty(oNJJ:GetValue( "NJJ_QTDFIS" ))
		oNJM:LoadValue( "NJM_QTDFIS", oNJJ:GetValue( "NJJ_QTDFIS" ) )
	EndIf
	If !Empty(oNJJ:GetValue( "NJJ_VLRUNI" ))
		oNJM:LoadValue( "NJM_VLRUNI", oNJJ:GetValue( "NJJ_VLRUNI" ) )
	EndIf
	If !Empty(oNJJ:GetValue( "NJJ_VLRTOT" ))
		oNJM:LoadValue( "NJM_VLRTOT", oNJJ:GetValue( "NJJ_VLRTOT" ) )
	EndIf
	If !Empty(oNJJ:GetValue( "NJJ_FRETE" ))
		oNJM:LoadValue( "NJM_FRETE", oNJJ:GetValue( "NJJ_FRETE" ) )
	EndIf
	If !Empty(oNJJ:GetValue( "NJJ_SEGURO" ))
		oNJM:LoadValue( "NJM_SEGURO", oNJJ:GetValue( "NJJ_SEGURO" ) )
	EndIf

	//Atualizar o campo NJM_QTDFCO com o informado no campo NJJ_PESO3 - DAGROGAP-446
	oNJM:SetValue( "NJM_QTDFCO", oNJJ:GetValue( "NJJ_PESO3" ))  

	//If lExecAgoClas .and. !vlQtdPeso3(oModel) //valida a quantidade fisica NJJ_PESO3 - DAGROGAP-446
	If lExecAgoClas .and. !vlQtdPeso3(oModel) //valida a quantidade fisica NJJ_PESO3 - DAGROGAP-446
		Return ( .f. )
	EndIf

	oView:Refresh()

	oNJM:GoLine( nLinha )
Return( .T. )


/** {Protheus.doc} OGA250PESA
Função auxililar para executar a rotina de pesagem

@param: 	oModel - Modelo de Dados
@return:	Nil
@author: 	Vitor Alexandre de Barba
@since: 	08/10/2014
@Uso: 		OGA250 - Romaneio
*/
Function OGA250PESA( oModel, cOrigem )
	Local oView			:= FWViewActive()
	//Local oModel		:= FwModelActive()
	Local oFiltro 		:= oBrowseNJJ:FWFilter()
	Local nNJJRECNO 	:= 0
	Local nOperation	:= oModel:GetOperation()
	Local oFldNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local oFldNJK		:= oModel:GetModel( "NJKUNICO" )

	Local nPeso1 		:= 0
	Local nPeso2 		:= 0
	Local lPeso1 		:= .F.
	Local lPeso2		:= .F.
	Local lPeso3		:= .F.

	Local oDlg 			:= Nil
	Local oCombo		:= Nil
	Local cCombo		:= ""
	Local nItem			:= 1
	Local nPeso			:= 0
	Local lPesagManu	:= .f.

	IF aParBal == nIl     // Para Ser Inicializado Somente Qdo ainda não foi 
		aParBal := AGRX003E( .f., 'OGA050001' )
	EndIF	   

	IF _CHKQLDPES		// PARAMETRO QUE INDICA, A NECESSIDADE DE VERIFICAR, O LCAMENTO DO PARECER DE QUALIDADE ANTES DA PESAGEM.
		/*FUçãO PARA VALIDAR PARECER DA QUALIDADE*/
		IF !FPARQUALID()
			RETURN( .F. )
		ENDIF
	ENDIF

	If cOrigem == "GRID"	
		nPeso1 := NJJ->( NJJ_PESO1 )
		nPeso2 := NJJ->( NJJ_PESO2 )
	Else
		nPeso1 := oFldNJJ:GetValue( "NJJ_PESO1" )
		nPeso2 := oFldNJJ:GetValue( "NJJ_PESO2" )
	EndIf

	lPeso1 := ( nPeso1 == 0 )
	lPeso2	:= ( nPeso2 == 0 )
	lPeso3	:= ( nPeso1 > 0 .And. nPeso2 > 0 )

	If cOrigem == "GRID"	
		nNJJRECNO 	:= NJJ->( Recno() )
		If .Not. NJJ->( NJJ_STATUS ) $ "0,1"		
			Help(, , STR0021, , STR0087 + Chr(13)+Chr(10) + "Rom. [ "+NJJ->( NJJ_FILIAL )+" - "+NJJ->( NJJ_CODROM )+" ]; Status [ "+NJJ->( NJJ_STATUS )+"-"+X3CboxDesc( "NJJ_STATUS", NJJ->( NJJ_STATUS ) )+" ]", 1, 0 ) //"Status do Romaneio não permite alteração na Pesagem."
			Return( Nil )
		EndIf
	Else
		If .Not. oFldNJJ:GetValue( "NJJ_STATUS" ) $ "0,1"		
			Help(, , STR0021, , STR0087 + Chr(13)+Chr(10) + "Rom. [ "+xFilial('NJJ')+" - "+oFldNJJ:GetValue( "NJJ_CODROM" )+" ]; Status [ "+oFldNJJ:GetValue( "NJJ_STATUS" )+"-"+X3CboxDesc( "NJJ_STATUS", oFldNJJ:GetValue( "NJJ_STATUS" ) )+" ]", 1, 0 ) //"Status do Romaneio não permite alteração na Pesagem."
			Return( Nil )
		EndIf
	Endif	

	If ( nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == 4)
		/*FUçãO PARA VALIDAR PARECER DA QUALIDADE*/
		/** Ja possui as duas pesagens */
		If lPeso3 .And. .Not. aParBal[ 4 ]
			oDlg 	:= TDialog():New(0,0,24,300,STR0109,,,,,CLR_BLACK,CLR_WHITE,,,.T.) //"Refazer:"
			oCombo 	:= TComboBox():New( 001, 001, { |u| If( PCount() > 0, cCombo := u, cCombo ) }, {STR0038, STR0039}, 100, 020, oDlg, , { || nItem := oCombo:nAt }, , , , .t., , , , , , , , , 'cCombo' ) //"Primeira Pesagem"###"Segunda Pesagem"
			oTButt 	:= TButton():New( 001, 104, STR0040, oDlg, { || oDlg:End() }, 040, 010, , , .f., .t., .f., , .f., , , .f. ) //"Confirma"
			oDlg:Activate( , , , .t., { | | nAcao := 1, .t. }, , { || } )

			If nAcao < 1; Return( ); EndIf

			If nItem = 1
				lPeso1 := .t.
				lPeso2 := .f.
			ElseIf nItem = 2
				lPeso1 := .f.
				lPeso2 := .t.
			EndIf
		EndIf
		// Abre a tela para pesagem
		AGRX003A( @nPeso,.t., aParBal, /*cMask*/,@lPesagManu )
		// Se o peso lido for maior que zero
		If nPeso > 0	

			/** Executa primeira pesagem ou repesagem do primeiro peso **/
			If lPeso1

				If nPeso <> nPeso2 // Consistência para não permitir 2 pesos iguais

					If cOrigem == "VIEW"	
						oFldNJJ:SetValue( "NJJ_DATPS1", dDataBase )
						oFldNJJ:SetValue( "NJJ_HORPS1", Substr( Time(), 1, 5 ) )
						oFldNJJ:SetValue( "NJJ_PESO1" , nPeso )
						oFldNJJ:SetValue( "NJJ_MODPS1", IIf( lPesagManu, "M", "A" ) )
						oFldNJJ:SetValue( "NJJ_STSPES", IIf( lPeso3, "2", "1" ) )	
						oFldNJJ:SetValue( "NJJ_STATUS", IIf( lPeso3, "1", "0" ) )	
					Else
						dbSelectArea( "NJJ" )
						If RecLock( "NJJ", .f. )
							NJJ->NJJ_DATPS1 := dDataBase
							NJJ->NJJ_HORPS1 := Substr( Time(), 1, 5 ) 
							NJJ->NJJ_PESO1  := nPeso
							NJJ->NJJ_MODPS1 := IIf( lPesagManu, "M", "A" )
							NJJ->NJJ_STSPES := IIf( lPeso3, "2", "1" ) 
							NJJ->NJJ_STATUS := IIf( lPeso3, "1", "0" ) 
							msUnLock()
						End	
					Endif

					If lPeso3
						If cOrigem == "VIEW"
							oFldNJJ:SetValue( "NJJ_PSSUBT", Abs( nPeso - nPeso2 ) )
						Else
							BEGIN TRANSACTION

								dbSelectArea( "NJJ" )
								If RecLock( "NJJ", .f. )
									NJJ->NJJ_PSSUBT := Abs( nPeso - nPeso2 )
									msUnLock()
								Endif				

								CalcDescBrw() // Atualiza descontos

							END TRANSACTION
						Endif	
					EndIf
					If nOperation == MODEL_OPERATION_UPDATE .AND. (cOrigem == "GRID" .OR. oFldNJJ:GetValue( "NJJ_PESO1" ) > 0)
						AGRGRAVAHIS(,,,,{"NJJ",xFilial("NJJ")+FwFldGet('NJJ_CODROM'),"4",STR0176})
					EndIF	
				Else
					Help(, , STR0021, , STR0127 + Chr(13)+Chr(10) + "Rom. [ "+xFilial('NJJ')+" - "+NJJ->( NJJ_CODROM )+" ]", 1, 0 ) //"O romaneio não pode receber 2 pesagens iguais."
					Return( Nil )
				Endif			
			Else
				/** Executa segunda pesagem ou repesagem do segundo peso **/
				If lPeso2

					If nPeso <> nPeso1 // Consistência para não permitir 2 pesos iguais

						If cOrigem == "VIEW"	
							oFldNJJ:SetValue( "NJJ_DATPS2", dDataBase )
							oFldNJJ:SetValue( "NJJ_HORPS2", Substr( Time(), 1, 5 ) )
							oFldNJJ:SetValue( "NJJ_PESO2" , nPeso )
							oFldNJJ:SetValue( "NJJ_MODPS2", IIf( lPesagManu, "M", "A" ) )
							oFldNJJ:SetValue( "NJJ_STSPES", "2" )	
							oFldNJJ:SetValue( "NJJ_STATUS", "1" ) //1=Completo	
							oFldNJJ:SetValue( "NJJ_PSSUBT", Abs( nPeso - nPeso1 ) )	
						Else
							BEGIN TRANSACTION
								dbSelectArea( "NJJ" )
								If RecLock( "NJJ", .f. )
									NJJ->( NJJ_DATPS2 ) := dDataBase
									NJJ->( NJJ_HORPS2 ) := Substr( Time(), 1, 5 ) 
									NJJ->( NJJ_PESO2  ) := nPeso
									NJJ->( NJJ_MODPS2 ) := IIf( lPesagManu, "M", "A" )
									NJJ->( NJJ_PSSUBT ) := Abs( nPeso - nPeso1 ) 
									NJJ->( NJJ_STSPES ) := "2" 
									NJJ->( NJJ_STATUS ) := "1" //1=Completo
									msUnLock()
								EndIf

								CalcDescBrw() // Atualiza descontos
							END TRANSACTION
						EndIf

						If nOperation == MODEL_OPERATION_UPDATE .AND. (cOrigem == "GRID" .OR. oFldNJJ:GetValue( "NJJ_PESO2" ) > 0)
							AGRGRAVAHIS(,,,,{"NJJ",xFilial("NJJ")+FwFldGet('NJJ_CODROM'),"4",STR0177})
						EndIF
					Else
						Help(, , STR0021, , STR0127 + Chr(13)+Chr(10) + "Rom. [ "+xFilial('NJJ')+" - "+NJJ->( NJJ_CODROM )+" ]", 1, 0 ) //"O romaneio não pode receber 2 pesagens iguais."
						Return( Nil )
					Endif
				EndIf		
			EndIf

		EndIf
	EndIf

	If .Not. lF10Exec
		oView:Refresh()
	Else
		//	oFiltro:ExecuteFilter()
		NJJ->( DbGoTo( nNJJRECNO ) )
		oBrowseNJJ:Refresh()
	Endif
Return(.t.)


/** {Protheus.doc} OGA250INIT
Rotina para atualizar dados de inicializadores padrão em romaneios

@return:	Array com os parametros de [1]-Safra e [2]-Tabela e [3]-Local de Carga/Descarga
@param: 	Nil
@author: 	Equipe AgroIndustria
@since: 	01/01/2015
@Uso: 		OGA250 - Romaneio
*/
Function OGA250INIT( lPergunta )
	Local aAreaAtu	:= GetArea()
	Local __cSafra	:= ""
	Local __cProduto	:= ""
	Local __cTabela	:= ""
	Local __cLocal	:= ""

	Default lPergunta	:= .t.

	Pergunte( "OGA2500001", lPergunta )

	__cSafra 	:= mv_par01
	__cProduto	:= mv_par02
	__cTabela	:= mv_par03
	__cLocal	:= mv_par04

	RestArea( aAreaAtu )

Return( { __cSafra, __cProduto, __cTabela, __cLocal } )


/** {Protheus.doc} fTrgStatus
Gatilho para atualizar o campo NJJ_STATUS

@return:	cStatus - Status geral do romaneio
@param: 	Nil
@author: 	Marlon Richard Trettin
@since: 	05/05/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fTrgStatus( )
	Local oModel	:= FwModelActive()
	Local oNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local cStsCla	:= oNJJ:GetValue( "NJJ_STSCLA" )
	Local cStsPes	:= oNJJ:GetValue( "NJJ_STSPES" )
	Local nPsSubt	:= oNJJ:GetValue( "NJJ_PSSUBT" )
	Local cStatus 	:= oNJJ:GetValue( "NJJ_STATUS" )
	Local lSimbolico:= ( oNJJ:GetValue( "NJJ_TIPENT" ) == "2" ) //0=Físico;1=Gerencial;2=Simbolico;3=Retenção

	If nPsSubt > 0 .Or. lSimbolico
		oNJJ:LoadValue( "NJJ_STSPES", "2" ) // 0=Sem Pesagem; 1=Primeira Pesagem; 2=Segunda Pesagem 
		cStsPes := "2"
	EndIf

	If cStsCla == "1" .And. cStsPes == "2"
		cStatus := "1"
	EndIf

Return( cStatus )


/** {Protheus.doc} OGA250ATUG
Calcula os descontos

@return:	cStatus - Status geral do romaneio
@param: 	Nil
@author: 	Equipe AgroIndustria
@since: 	01/01/2015
@Uso: 		OGA250 - Romaneio
*/
Function OGA250ATUG( )
	Local oView		:= FWViewActive()
	Local oModel	:= FwModelActive()
	Local oNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local oNJK		:= oModel:GetModel( "NJKUNICO" )
	Local oNJM		:= oModel:GetModel( "NJMUNICO" )
	Local nY		:= 0
	Local nX		:= 0
	Local nLinha	:= 0
	Local cTabela 	:= ""
	Local aDescont	:= {}
	Local aProcess	:= {}

	Local nPsSubt	:= oNJJ:GetValue( "NJJ_PSSUBT" )
	Local nAnPsDesc	:= oNJJ:GetValue( "NJJ_PSDESC" )
	Local nPsDesc 	:= 0
	Local nPsBase	:= oNJJ:GetValue( "NJJ_PSBASE" )
	Local nPsExtr	:= oNJJ:GetValue( "NJJ_PSEXTR" )
	Local nPsLiqu	:= oNJJ:GetValue( "NJJ_PSLIQU" )
	Local nQtdLiq 	:= 0

	Local lSimbolico:= ( oNJJ:GetValue( "NJJ_TIPENT" ) == "2" ) //0=Físico;1=Gerencial;2=Simbolico;3=Retenção
	Local lClassOK	:= lSimbolico 
	Local lMudaCtr	:= .f.
	Local lClassUpd := .T.
	Local cClassCtr := cDefClasDesc(oNJJ:GetValue( "NJJ_TIPO" )) //Obtem o mandante da classificação para calculo dos descontos - DAGROGAP-514
	Local nPsSubt    := 0
	Local aDesconAux := {}

	nLinha := oNJK:GetLine()
	For nX := 1 to oNJK:Length()
		oNJK:GoLine( nX )
		If .Not. oNJK:IsDeleted() .And. oNJK:GetValue("NJK_TPCLAS") = cClassCtr
			aAdd( aDesconAux, { oNJK:GetValue( "NJK_CODDES" ), oNJK:GetValue( "NJK_PERDES" ) } )
		EndIf
	Next nX
	oNJK:GoLine( nLinha )

	nPsSubt	:= oNJJ:GetValue( "NJJ_PSSUBT" )

	aProcess := OGX004DESC( oNJJ:GetValue( "NJJ_TABELA" ), nPsSubt, aDesconAux)

	If Len( aProcess ) > 0 //.And. lClassUpd 

		nPsDesc := 0
		For nY := 1 to Len( aProcess )
			nPsDesc += aProcess[ nY, 5 ]
		Next nY

		If nAnPsDesc <> nPsDesc	// Se alterou a quantidade de descontos romaneio
			If fNJMStaFis("VIEW") == "2" .and. !lExecAgoClas // E possui Doc Fiscal em alguma linha no NJM, não permite alterar
				Help(, , STR0021, , STR0116, 1, 0 ) //"Operação não permitida para Romaneios com itens que já possuam Documento Fiscal."
				Return( .F. )
			EndIf
		EndIf

		nPsDesc := 0
		nLinha := oNJK:GetLine()
		For nX := 1 to oNJK:Length()
			oNJK:GoLine( nX )
			If .Not. oNJK:IsDeleted()
				nY := aScan( aProcess, { | x | AllTrim( x[ 1 ] ) = AllTrim( oNJK:GetValue( "NJK_CODDES" ) ) } )
				//Mostra somente os descontos do mandante - DAGROGAP-446
				If oNJK:GetValue("NJK_TPCLAS") = cClassCtr 
					oNJK:LoadValue( "NJK_BASDES", aProcess[ nY, 2 ] )
					oNJK:LoadValue( "NJK_PERDES", aProcess[ nY, 3 ] )
					oNJK:LoadValue( "NJK_READES", aProcess[ nY, 4 ] )
					oNJK:LoadValue( "NJK_QTDDES", aProcess[ nY, 5 ] )
					nPsDesc += aProcess[ nY, 5 ]
				Else
					oNJK:LoadValue( "NJK_READES", 0 )
					oNJK:LoadValue( "NJK_QTDDES", 0 )
				EndIf

				__nDesOGA250 := AGRDESCRINNK(oNJJ:GetValue("NJJ_TABELA"),oNJK:GetValue("NJK_CODDES"),oNJK:GetValue("NJK_PERDES"))
				oNJK:LoadValue( "NJK_DESRES", __nDesOGA250 )

				If .Not. Empty( aProcess[ nY, 7 ] ) .and. oNJJ:GetValue( "NJJ_TABELA" ) <> aProcess[ nY, 7 ]
					cTabela := aProcess[ nY, 7 ]
					lMudaCtr := .t.
				EndIf	
			EndIf
		Next nX
		oNJK:GoLine( nLinha )
	EndIf

	IF !Type('oView') == 'U'		//Tratamento para Execauto a View não Existe
		oView:Refresh("V250_NJK")
	EndIF

	oNJJ:LoadValue( "NJJ_PSDESC", nPsDesc )
	oNJJ:LoadValue( "NJJ_PSBASE", nPsSubt - nPsDesc )
	oNJJ:LoadValue( "NJJ_PSEXTR", nPsExtr )
	oNJJ:LoadValue( "NJJ_PSLIQU", nPsSubt - ( nPsDesc + nPsExtr ) )

	//Sugerir o valor do novo campo NJJ_PESO3 com base no NJJ_PSLIQU - DAGROGAP-446
	If !lEntrAtual .and. !lExecAgoClas
		oNJJ:LoadValue( "NJJ_PESO3", oNJJ:GetValue( "NJJ_PSLIQU" ))
	EndIf

	// Recalcula e atualiza as qtdes dos itens do romaneio
	fAtuQtdNJM() 	

	If lMudaCtr
		nLinha := oNJM:GetLine()
		For nX := 1 to oNJM:Length()
			oNJM:GoLine( nX )
			oNJM:LoadValue( "NJM_CODCTR", " " )
		Next nX
		oNJM:GoLine( nLinha )
	EndIf

	nLinha := oNJK:GetLine()
	For nX := 1 to oNJK:Length()
		oNJK:GoLine( nX )
		If .Not. oNJK:IsDeleted()
			// Garantindo que resultados copiados de uma tab. informada previamente
			// Sejam considerados como resultados informados (( Pois ao trocar uma tabela que ja tenha class informada
			// o sistema aproveita os resultados )
			IF oNJK:GetValue( "NJK_RESINF" ) == '2' .AND. oNJK:GetValue( "NJK_PERDES" ) > 0
				oNJK:SetValue( "NJK_RESINF" , '1' )
			EndIF
			//aAdd( aDescont, { oNJK:GetValue( "NJK_CODDES" ), oNJK:GetValue( "NJK_PERDES" ) } )
			//verifica se deve troca o status da classificação
			//Se o campo obrigatorio for 1=sim e resultado informado for 1=informado - classifica
			//If oNJK:GetValue( "NJK_OBRGT" ) == '1' .AND. oNJK:GetValue( "NJK_RESINF" ) == '1'
			//     lClassUpd := .T.

			//Esse IF é somente para manter o legado onde o campo NJK_OBRGT pode estar vazio
			If oNJK:GetValue( "NJK_OBRGT" ) == " " .AND. oNJK:GetValue( "NJK_RESINF" ) == '1'
				lClassUpd := .T.
			EndIf 

			//Se o campo obrigatorio for 1=sim e resultado informado for 2=não informado - não classifica e sai
			//Verifica se as classificações obrigatórias do mandante foram informadas - DAGROGAP-446
			If oNJK:GetValue( "NJK_OBRGT" ) == '1' .AND. oNJK:GetValue( "NJK_RESINF" ) == '2'
				lClassUpd := .F.
				//Esse IF é somente para manter o legado onde o campo NJK_OBRGT pode estar vazio
				//ElseIf oNJK:GetValue( "NJK_OBRGT" ) == '' .AND. oNJK:GetValue( "NJK_PERDES" ) > 0 
				//	lClassUpd := .T.
			EndIf    
		EndIf
	Next nX
	oNJK:GoLine( nLinha )

	If lClassUpd  .and. ! lSimbolico  // Indica que todos os itens de classificação obrigatorios foram preenchidos
		lClassOk := lClassUpd 
	EndIf

	If !Empty(cTabela)
		//		MsgAlert( STR0195 + oNJJ:GetValue( "NJJ_TABELA" ) + STR0196 + cTabela + STR0197 ) "A tabela de classificação foi alterada de "  " para "  ", que é a tabela alternativa."
		//		oNJJ:SetValue( "NJJ_TABELA", cTabela )
		DbSelectArea( 'NNI' )
		DbSetOrder( 1 )
		If DbSeek( xFilial('NNI') + cTabela)
			oNJJ:SetValue( "NJJ_CODPRO", NNI->NNI_CODPRO )
			oNJJ:LoadValue( "NJJ_TABELA", cTabela )	
			MsgAlert( STR0195 + oNJJ:GetValue( "NJJ_TABELA" ) + STR0196 + cTabela + STR0197 ) 

			OGA250VTAB()
		EndIf 
	Else
		//Atualiza campo "Status" na aba "Amostra" para "Classificado" caso seja "Verdadeiro" .T.
		//If lClassOK .or. lClassUpd
		If lClassOK
			oNJJ:SetValue( "NJJ_STSCLA", "1" )
		Else
			oNJJ:SetValue( "NJJ_STSCLA", "0" )
		EndIf
	EndIf

Return( .t. )

/** {Protheus.doc} fNJMStaFis
Retorna se alguma linha de NJM possui fiscal

@param: 	NIL
@return:	xRet - "1"=Sem Fiscal; "2"=Com Fiscal
@author: 	Marlon Richard Trettin
@since: 	04/02/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fNJMStaFis( pcOrigem )
	Local xRet 		:= "1" // Sem Fiscal
	Local nX 			:= 0
	Local nLinha 		:= 0

	If pcOrigem == "GRID"

		// Verifica se tem algum romaneio com NJM_STAFIS = "2" 	
		If fTemFiscal( NJJ->( NJJ_CODROM ) )
			xRet := "2" // Com Fiscal
		EndIf

	Else // pcOrigem == "VIEW"

		Private oModel	:= FwModelActive()
		Private oNJM		:= oModel:GetModel( "NJMUNICO" )

		nLinha := oNJM:GetLine()
		For nX := 1 to oNJM:Length()
			oNJM:GoLine( nX )
			If .Not. oNJM:IsDeleted()
				If oNJM:GetValue("NJM_STAFIS") == "2" //Se possui fiscal
					xRet := "2" // Com Fiscal
				EndIf
			EndIf
		Next nX
		oNJM:GoLine( nLinha )

	EndIf

Return( xRet )

/** {Protheus.doc} fAtuQtdNJM
Recalcula e atualiza as qtdes dos itens do romaneio

@param: 	NIL
@return:	aRet - { nPerDiv, nQtdFco } 
@author: 	Marlon Richard Trettin
@since: 	04/02/2015
@Uso: 		OGA250 - Romaneio
*/
Static Function fAtuQtdNJM()
	Local oModel	:= FwModelActive()
	Local oNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local oNJM		:= oModel:GetModel( "NJMUNICO" )
	Local nPerDiv := 0
	Local nQtdFco := 0
	Local nQtdAux := 0
	Local nX 		:= 0
	Local nLinha	:= 0

	// Ajusta as quantidades nos itens do romaneio (NJM)
	nLinha := oNJM:GetLine()
	For nX := 1 to oNJM:Length()
		oNJM:GoLine( nX )
		If .Not. oNJM:IsDeleted()

			//Fazer os calculos usando o novo campo NJJ_PESO3 - DAGROGAP-446
			//nQtdAux := Round( ( oNJJ:GetValue( "NJJ_PSLIQU" ) * ( oNJM:GetValue( "NJM_PERDIV" ) / 100 ) ), nDecPeso )
			nQtdAux := Round( ( oNJJ:GetValue( "NJJ_PESO3" ) * ( oNJM:GetValue( "NJM_PERDIV" ) / 100 ) ), nDecPeso )

			oNJM:SetValue( "NJM_QTDFCO", nQtdAux )

			nQtdFco += nQtdAux
			nPerDiv += oNJM:GetValue( "NJM_PERDIV" )
		EndIf
	Next nX

	// Ajusta a ultima linha de NJM em caso de diferença de arredondamento
	If oNJJ:GetValue( "NJJ_PSLIQU" ) <> nQtdFco 
		//Fazer os calculos usando o novo campo NJJ_PESO3 - DAGROGAP-446
		//oNJM:SetValue( "NJM_QTDFCO", oNJM:GetValue( "NJM_QTDFCO" ) + ( oNJJ:GetValue( "NJJ_PSLIQU" ) - nQtdFco ) )
		oNJM:SetValue( "NJM_QTDFCO", oNJM:GetValue( "NJM_QTDFCO" ) + ( oNJJ:GetValue( "NJJ_PESO3" ) - nQtdFco ) )
	EndIf

Return { nPerDiv, nQtdFco } 

/** {Protheus.doc} fCliForOK
Rotina para verificar dados do cliente e fornecedor associado a entidade informada

@param: 	NIL
@return:	.T. ou .F. 
@author: 	Marlon Richard Trettin
@since: 	07/12/2014
@Uso: 		OGA250 - Romaneio
*/
Static Function fCliForOK()
	Local aAreaAtu  := GetArea()
	Local lContinua	:= .T.
	Local cTipoNF	:= ''
	Local cCliFor	:= ''
	Local cLoja 	:= ''
	Local cAliasE	:= ''

	dbSelectArea( "NJM" ) // Comercializações do romaneio
	dbSetOrder( 1 )
	dbSeek( xFilial( "NJM" ) + NJJ->( NJJ_CODROM ) )
	While .Not. NJM->( Eof() ) .And. NJM->( NJM_FILIAL ) + NJM->( NJM_CODROM ) == xFilial( "NJM" ) + NJJ->( NJJ_CODROM ) 

		// Verifica se a entidade está ok
		//If .Not. AgrEntidOk( NJM->( NJM_CODENT ), NJM->( NJM_LOJENT ), NJJ->( NJJ_TIPO ) )
		//	Return( .F. )
		//EndIf

		//Retorna o Cliente ou Fornecedor, conforme o tipo do movimento do romaneio
		aCliFor := OGA250ClFr( NJM->( NJM_CODENT ), NJM->( NJM_LOJENT ), NJM->( NJM_TES ), NJM->( NJM_TIPO ), NJM->( NJM_QTDFIS ) )
		cTipoNF	:= aCliFor[ 1 ]
		cCliFor	:= aCliFor[ 2 ]
		cLoja 	:= aCliFor[ 3 ]
		cAliasE	:= aCliFor[ 4 ]

		lContinua := AgrEntidOk( cAliasE, cCliFor, cLoja )

		NJM->( dbSkip() )
	EndDo

	RestArea( aAreaAtu )
Return( lContinua )

/** {Protheus.doc} OGA250VQTD
Rotina para validar as quantidades e valores do romaneio

@param: 	NIL
@return:	lRetorno - .T. ou .F. 
@author: 	Marlon Richard Trettin
@since: 	02/02/2015
@Uso: 		OGA250 - Romaneio
*/
Function OGA250VQTD()
	Local aAreaAtu  	:= GetArea()
	Local lRetorno	:= .T.
	Local nPerDiv 	:= 0
	Local nQtdFco	 	:= 0
	Local lSimbolico	:= IsInCallStack( "OGA251" ) // Se foi chamado pelo OGA251, é romaneio simbólico

	If NJJ->( NJJ_TIPENT ) $ "0|2" //0=Físico;1=Gerencial;2=Simbolico;3=Retenção

		dbSelectArea( "NJM" ) // Comercializações do romaneio
		dbSetOrder( 1 )
		dbSeek( xFilial( "NJM" ) + NJJ->( NJJ_CODROM ) )
		While .Not. NJM->( Eof() ) .And. NJM->( NJM_FILIAL ) + NJM->( NJM_CODROM ) == xFilial( "NJM" ) + NJJ->( NJJ_CODROM ) 

			If NJJ->( NJJ_TIPENT ) <> "2" //0=Físico;1=Gerencial;2=Simbolico;3=Retenção
				If NJM->( NJM_QTDFCO ) == 0 
					Help( ,, STR0119,, STR0125 + "[ " + NJM->( NJM_ITEROM ) + " ]", 1, 0) //"Romaneio inconsistente"###"Informe a Qtde Física do item do romaneio "
					lRetorno := .F.
				EndIf
				If NJM->( NJM_PERDIV ) == 0 
					Help( ,, STR0119,, STR0126 + "[ " + NJM->( NJM_ITEROM ) + " ]", 1, 0) //"Romaneio inconsistente"###"Informe o Percentual de Divisão do item do romaneio "
					lRetorno := .F.
				EndIf
			EndIf

			nPerDiv += NJM->( NJM_PERDIV )
			nQtdFco += NJM->( NJM_QTDFCO )

			NJM->( dbSkip() )
		EndDo

		If ( nPerDiv < 99 .Or. nPerDiv > 101 ) .And. nQtdFco > 0
			Help( ,, STR0119,, STR0028, 1, 0) //"Romaneio inconsistente"###"A soma do percentual de rateio por Entidade/Contrato deve ser igual a 100%."
			lRetorno := .F.
		EndIf

		//Considera o novo campo NJJ_PESO3 para realizar a validação - DAGROGAP-446
		If nQtdFco <> NJJ->( NJJ_PESO3 )
			Help( ,, STR0119,, STR0120, 1, 0) //"Romaneio inconsistente"###"Soma da Qtde Física dos  itens do romaneio não fecha com o Peso Liquido do romaneio."
			lRetorno := .F.
		EndIf

		If ABS( NJJ->( NJJ_PESO1 - NJJ_PESO2 ) ) <> NJJ->( NJJ_PSSUBT )
			Help( ,, STR0119,, "["+RetTitle("NJJ_PESO1")+"] - ["+RetTitle("NJJ_PESO1")+"] "+STR0121+" ["+RetTitle("NJJ_PSSUBT")+"].", 1, 0) //"Romaneio inconsistente"###"está diferente de"
			lRetorno := .F.
		EndIf

		If NJJ->( NJJ_PSBASE ) <> NJJ->( NJJ_PSSUBT - NJJ_PSDESC )
			Help( ,, STR0119,, "["+RetTitle("NJJ_PSBASE")+"] "+STR0121+" ["+RetTitle("NJJ_PSSUBT")+"] - ["+RetTitle("NJJ_PSDESC")+"].", 1, 0) //"Romaneio inconsistente"###"está diferente de"
			lRetorno := .F.
		EndIf

		If NJJ->( NJJ_PSLIQU ) <> NJJ->( NJJ_PSBASE - NJJ_PSEXTR )
			Help( ,, STR0119,, "["+RetTitle("NJJ_PSLIQU")+"] "+STR0121+" ["+RetTitle("NJJ_PSBASE")+"] - ["+RetTitle("NJJ_PSEXTR")+"].", 1, 0) //"Romaneio inconsistente"###"está diferente de"
			lRetorno := .F.
		EndIf
	EndIf

	If NJJ->( NJJ_TIPENT ) == "2" //0=Físico;1=Gerencial;2=Simbolico;3=Retenção
		If .NOT. lSimbolico  //valida se o romaneio é simbolico  e altera a validação das quantidades
			If NJJ->( NJJ_PSLIQU ) <> 0 
				If NJJ->( NJJ_PSLIQU ) <> NJJ->( NJJ_QTDFIS ) .And. NJJ->( NJJ_TPFORM ) == "1"  .And. NJJ->( NJJ_TIPO ) <> "1"// Teste Camila. Se quantidade Física <> de Fiscal e Form. Próprio = SIM
					Help( ,, STR0119,, "["+RetTitle("NJJ_QTDFIS")+"] "+STR0121+" ["+RetTitle("NJM_QTDFCO")+"] " + STR0144, 1, 0) //"Romaneio inconsistente"###"está diferente de"###" em romaneio com Form. Proprio = SIM."
					lRetorno := .F.
				EndIf
			EndIf
		Else

			If NJJ->( NJJ_PSLIQU ) <> 0
				If NJJ->( NJJ_PSLIQU ) <> NJJ->( NJJ_PSSUBT ) .And. NJJ->( NJJ_TPFORM ) == "1"  .And. NJJ->( NJJ_TIPO ) <> "1"// Teste Camila. Se quantidade Física <> de Fiscal e Form. Próprio = SIM
					Help( ,, STR0119,, "["+RetTitle("NJJ_PSSUBT")+"] "+STR0121+" ["+RetTitle("NJM_QTDFCO")+"] " + STR0144, 1, 0) //"Romaneio inconsistente"###"está diferente de"###" em romaneio com Form. Proprio = SIM."
					lRetorno := .F.
				EndIf
			EndIf

		EndIf
	EndIf
	RestArea( aAreaAtu )
Return( lRetorno )


/** {Protheus.doc} OGA250ATUC
Rotina para Atualizar o romaneio Valida e atualiza dados do contrato

@param: 	cAlias - Tabela do Romaneio
@param: 	nReg - Registro para atualizacao
@param: 	nAcao - Tipo de atualizacao
@param: 	lAuto - Se automatica para nao exibir mensagens
@return:	Nil
@author: 	Vitor Alexandre de Barba
@since: 	15/10/2014
@Uso: 		OGA250 - Romaneio
*/
Function OGA250ATUC( cAlias, nReg, nAcao, lAuto )
	Local lRetorno		:= .t.
	Local aAreaAtu  	:= GetArea()
	Local _NK1VALOR  	:= 0
	local nVlrUni		:= 0
	Local nItens		:= 0
	Local nX   			:= 0
	Local cCodCtr		:= ""
	Local cCodAutorz	:= ""
	Local cMsgErro		:= ""
	Local lGerencial	:= ( NJJ->NJJ_TIPENT == "1" ) // 1=Gerencial
	Local lSimbolico	:= ( NJJ->NJJ_TIPENT == "2" ) // 2=Simbolico
	Local cNfpSer := ""
	Local cNfpNum := ""
	Local lErrExc   := .F.
	Local nQtdEContr := 0
	Local nQtdSContr := 0
	Local nQtdRoman  := 0 	
	Local nTotAdtv   := 0
	Local nQtdCons	 := 0
	Local nQtdAdt    := 0	
	Local nQtdResta  := 0
	Local nSaldCrt   := 0
	Local nQtAtuAut  := 0
	Local lUtiNfp    := SuperGetMV("MV_AGRO205",.T.,.F.)

	Private aDocFis		:= {}

	Default lAuto		:= .f.

	lEntrAtual := .T.
	//Salvando area atual
	aAreaNJJ := NJJ->(GetArea())
	aAreaNJM := NJM->(GetArea())

	If (ExistBlock("OG250ATUC"))
		If ExecBlock("OG250ATUC",.F.,.F.) = .f. 
			Return .F.
		EndIF
	EndIf
	//Restaurando area antes da chamada do PE.
	RestArea(aAreaNJJ)
	RestArea(aAreaNJM)

	If !PosFldNJJ()
		Return .F.
	EndIF

	If !Empty(NJM->NJM_CODCTR)
		dbSelectArea( "NJR" )
		dbSetOrder( 1 )
		If dbSeek( xFilial( "NJR" ) + NJM->NJM_CODCTR )
			// Se tipo do contrato for incompatível com tipo do romaneio
			If NJR->( NJR_TIPO ) <> OGX010TC( NJJ->NJJ_TIPO )  
				Help(, , STR0021, , STR0123 + "[ " + X3CboxDesc( "NJR_TIPO", NJR->( NJR_TIPO ) ) + " ]", 1, 0 ) //"Ajuda"###"O -Contrato- informado não pode ser utilizado neste romaneio, pois é um contrato do tipo "
				Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
			EndIf
		EndIf
	EndIf

	If NJJ->( NJJ_STATUS ) <> "1" .and. !lExecAgoClas //0=Pendente;1=Completo;2=Atualizado;3=Confirmado;4=Cancelado
		If .Not. lAuto
			Help( ,, STR0021,, STR0042, 1, 0) //'HELP'###"Somente Romaneios com status de -Completo- podem ser -Atualizados-."
		EndIf
		//Return( Nil )
		Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
	EndIf

	If Empty(NJJ->NJJ_TIPO) 
		If .Not. lAuto
			Help( ,, STR0021,, STR0335 , 1, 0) //'HELP'###""Informe o Tipo do Romaneio"
		EndIf
		Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
	EndIf

	If Empty(NJJ->NJJ_CODENT) .Or. Empty(NJJ->NJJ_LOJENT)
		If .Not. lAuto
			Help( ,, STR0021,, STR0336 , 1, 0) //'HELP'###"Informe o Codigo e Loja da Entidade"  
		EndIf
		Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
	EndIf

	If Empty(NJJ->NJJ_ENTENT) .Or. Empty(NJJ->NJJ_ENTLOJ)
		If .Not. lAuto
			Help( ,, STR0021,, STR0337, 1, 0) //'HELP'###"Informe o Codigo e Loja da Entidade de Entrega"  
		EndIf
		Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
	EndIf

	//Obriga informar as classificações somente depois de saber o mandante conforme o contrato - DAGROGAP-446
	If NJJ->( NJJ_STSCLA ) <> "1"  .And. !( NJJ->( NJJ_TIPO ) $ "2|4|6|8") .And. !Empty(NJJ->(NJJ_CODCTR)) .And. !SuperGetMV( "MV_AGOCLAS",, .F. )
		If .Not. lAuto
			Help( ,, STR0021,, STR0110, 1, 0) //'HELP'###"Falta classificar o romaneio."
		EndIf
		//Return( Nil )
		Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
	EndIf

	if NJJ->( NJJ_TIPO ) == "1" //romaneio de produto com lote - não passar
		If Rastro(NJJ->( NJJ_CODPRO )) // Valida informações do fornecedor associado a entidade
			//Return( Nil )
			If .Not. lAuto
				Help( ,, STR0021,, STR0206, 1, 0) //'HELP'###"Produto com controle de Lote não é permitido para este tipo de romaneio."
			EndIf
			Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
		EndIf
	endif  	

	If .Not. lAuto
		If .Not. MsgYesNo(STR0043, STR0044) //"Tem certeza que deseja fechar este romaneio?"###"Fechamento do Romaneio"
			//Return( Nil )
			Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
		EndIf
	EndIf

	// Valida as quantidades do romaneio: peso, descontos, classificação, qtdes na NJM, percentuais
	If .Not. OGA250VQTD()
		//Return( Nil )
		Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
	EndIf	

	If .Not. fCliForOK() // Valida informações do fornecedor associado a entidade
		//Return( Nil )
		Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
	EndIf

	/*Fução para validar parecer da qualidade*/
	If !fParQualid()
		Return( .f. )  
	EndIf

	//Função para gerar romaneio quando for entidade propria
	dbSelectArea( "NJ0" )
	dbSetOrder(1)
	If dbSeek( xFilial( "NJ0" ) + NJJ->NJJ_CODENT + NJJ->NJJ_LOJENT)	
		If NJ0->NJ0_CLASSE == '1' //Proprio
			//Busca a Filial 
			cFilEnt := NJ0->NJ0_CODCRP
			//Verifica se filial existe	
			lExiEmp  := FWFilExist(cEmpAnt,cFilEnt)
			If !lExiEmp
				Help( ,, STR0021, STR0242, 1, 0)	//"Ajuda"#"Filial informada no cadastro da entidade não existe."
				Return(.F.)
			EndIf 
			//Envia código do Romaneio e falso [para não realizar comit]
			lRetorno := OGA250GERO(.F., cFilEnt)			
			If !lRetorno
				Return(.F.)
			EndIf

		EndIf
	EndIf	

	BEGIN TRANSACTION
		//Gera subprodutos e NFs Financeiras
		BeginSql Alias "QryNJMTot"
			column NJM_DOCEMI As Date
			Select Count( * ) As Total 
			From %table:NJM% NJM
			Where NJM.NJM_FILIAL = %xFilial:NJM% 
			And NJM.NJM_CODROM = %Exp:NJJ->( NJJ_CODROM )%
			And NJM.%NotDel%
		EndSql
		dbGoTop()

		While .Not. QryNJMTot->( Eof() )
			nItens 	:= QryNJMTot->( Total ) 
			QryNJMTot->( dbSkip() )
		Enddo		

		QryNJMTot->( dbCloseArea( ) )

		//Gera subprodutos e NFs Financeiras
		BeginSql Alias "QryNJM"
			column NJM_DOCEMI As Date
			Select *
			From %table:NJM% NJM
			Where NJM.NJM_FILIAL = %xFilial:NJM% 
			And NJM.NJM_CODROM = %Exp:NJJ->( NJJ_CODROM )%
			And NJM.%NotDel%
		EndSql
		dbGoTop()

		While .Not. QryNJM->( Eof() )
			// Gera dados do SubProduto
			dbSelectArea( "NJK" )
			dbSetOrder( 1 )
			dbSeek( xFilial( "NJK" ) + QryNJM->( NJM_CODROM ) )
			While .Not. Eof() .And. NJK->NJK_FILIAL = xFilial( "NJK" ) .And. NJK->NJK_CODROM = QryNJM->( NJM_CODROM )
				If NJK->NJK_QTDDES <> 0
					dbSelectArea( "NNH" )
					dbSetOrder( 1 )
					If dbSeek(FWxFilial( "NNH" ) + NJK->NJK_CODDES)
						IF !Empty( NNH->NNH_CODPRO )
							nItens 	+= 1
							geraSubPr(nItens)
						EndIf
					EndIf
				EndIf
				dbSelectArea( "NJK" )
				dbSkip()
			EndDo
			// TODO: VERIFICAR COMO IRÁ FICAR ISTO
			// Gera Financeiro caso o Romaneio seja com Terceiros e Não seja entrega Futura.
			If NJM->( NJM_TIPMOV ) = "1" .And. (NJJ->( NJJ_CODENT ) + NJJ->(NJJ_LOJENT)) != (NJJ->(NJJ_ENTENT) + NJJ->( NJJ_ENTLOJ ))
				//nItens 	+= 1 
				//geraFinanceiro(nItens)
			EndIF

			QryNJM->( dbSkip() )
		Enddo		

		QryNJM->( dbCloseArea( ) )

		if NJJ->( NJJ_TIPO ) <> "1" //romaneio de produção não tem validação na NJM
			dbSelectArea( "NJM" )
			dbSetOrder( 1 )
			dbSeek( FWxFilial( "NJM" ) + NJJ->( NJJ_CODROM ) )
			While .Not. Eof() .And. NJM->(NJM_FILIAL) = FWxFilial( "NJM" ) .And. NJM->(NJM_CODROM) = NJJ->( NJJ_CODROM ) .And. lRetorno

				// Se contrato não foi informado
				If Empty(NJM->( NJM_CODCTR ))	

					// Tenta buscar o contrato automaticamente, se houver APENAS UM para a condição: mesma entidade, loja, safra e produto. 
					// OGX010BC = Rotina auxiliar para seleção de contratos;   OGX010TC = Converte o tipo do romaneio no tipo do contrato.
					cCodCtr := OGX010BC( OGX010TC( NJJ->( NJJ_TIPO ) ) , NJM->( NJM_CODENT ), NJM->( NJM_LOJENT ), NJM->( NJM_CODSAF ), NJM->( NJM_CODPRO ) )

					// Caso não encontre somente 1 contrato válido, abre tela para informar o contrato.
					If Empty( cCodCtr )
						OGX010CT( OGX010TC( NJJ->( NJJ_TIPO ) ) , NJM->( NJM_CODENT ), NJM->( NJM_LOJENT ), NJM->( NJM_CODSAF ), NJM->( NJM_CODPRO ), .T. )
						cCodCtr := __cCodigo
					EndIf

					If Empty( cCodCtr )
						cMsgErro += Chr(13) + STR0027	//"Um ou mais contratos nao foram informados, ou o sistema nao pode determinar um contrato automaticamente."
						lRetorno := .f.
						Exit
					EndIf

				Else
					cCodCtr := NJM->( NJM_CODCTR )
				EndIf

				If lGerencial
					// Verifica se o contrato é válido para um Romaneio Gerencial
					If ! OGA255VCTR( "GRID", cCodCtr )
						lRetorno := .f.
						Exit
					EndIf
				EndIf

				// Posiciona no contrato
				NJR->( dbSetOrder( 1 ) )
				If 	NJR->( dbSeek( FWxFilial( "NJR" ) + cCodCtr ) )

					/* Validar a quantidade autorizada apenas para contratos que não sejam automáticos */
					If   NJR->( NJR_MODELO ) <> "3" ;   // 3= Automatico 
					.or. NJJ->NJJ_TIPO       == "6" ;   // 6= (S) Devolucao de Deposito
					.or. NJJ->NJJ_TIPO       == "7" ;   // 7= (E) Devolucao de Remessa     
					.or. NJJ->NJJ_TIPO       == "8" ;   // 8= (S) Devolucao de Compra       
					.or. NJJ->NJJ_TIPO       == "9"     // 9= (E) Devolucao de Venda     

						If NJR->NJR_CLASSP == "2"
							nQtdEContr := NJR->NJR_QTEFIS
							nQtdSContr := NJR->NJR_QTSFIS

							If NJM->( NJM_TPFORM ) = "1" .and. !lGerencial .and. !lSimbolico
								nQtdRoman := NJM->( NJM_QTDFCO )
							Else
								nQtdRoman := NJM->( NJM_QTDFIS )
							EndIf		

						Else
							nQtdEContr := NJR->NJR_QTEFCO
							nQtdSContr := NJR->NJR_QTSFCO
							nQtdRoman  := NJM->NJM_QTDFCO
						EndIf     

						// saldo contrato 
						Do Case         
							Case NJJ->NJJ_TIPO == "2" // 2= (S) Remessa para Deposito
							nQtSdoCtr := NJR->NJR_QTDCTR - ( nQtdSContr + nQtdRoman )
							Case NJJ->NJJ_TIPO == "3" // 3= (E) Entrada para Deposito
							nQtSdoCtr := NJR->NJR_QTDCTR - ( nQtdEContr + nQtdRoman )
							Case NJJ->NJJ_TIPO == "4" // 4= (S) Saida por Venda   
							nQtSdoCtr := (NJR->NJR_QTDCTR + nQtdEContr )  - ( nQtdSContr + nQtdRoman ) 
							Case NJJ->NJJ_TIPO == "5" // 5= (E) Entrada por Compra
							nQtSdoCtr := (NJR->NJR_QTDCTR + nQtdSContr )  - ( nQtdEContr + nQtdRoman )
						EndCase 

						If  NJJ->NJJ_TIPO $ "2|3|4|5" .AND. nQtSdoCtr < 0 

							lErrExc := .T.


							//Verifica se contrato permite excedente ==> 1-Não permite;2-Última Carga;3-%Tolerância
							If AGRColPos('NJR_TPEXC') .AND. NJR->NJR_TPEXC == '2' //Última Carga
								//Gera Aditivo no Contrato
								lErrExc := !(AdiExcCtr(nQtSdoCtr * -1 )) 
								nQtAtuAut := nQtSdoCtr * -1
							ElseIf AGRColPos('NJR_TPEXC') .AND. NJR->NJR_TPEXC == '3' //% Tolerância DAGROGAP-708
								DbSelectArea("NNW")
								dbGoTop("NNW")
								While !Eof()
									If NNW->(NNW_ADEXCE) = "1" .And. NNW->(NNW_CODCTR) = NJR->NJR_CODCTR .And.;
									NNW->(NNW_TIPO) == "1" .And. NNW->(NNW_STATUS) = "2"
										nTotAdtv += NNW->NNW_QTDALT
									EndIf
									("NNW")->( dbSkip() )
								EndDo
								dbCloseArea("NNW")

								//Verifica se o contrato controla o saldo por 1-Física, 2=Fiscal
								If NJR->(NJR_CLASSP) == "1"
									nSaldCrt := NJR->(NJR_QSLFCO)
								Else
									nSaldCrt := NJR->(NJR_SLDFIS)
								EndIf

								//Quantidade a considerar do contrato
								nQtdCons := NJR->(NJR_QTDCTR) - nTotAdtv
								//Quantidade excedente tolerada
								nQtdExcTo := (nQtdCons * (NJR->(NJR_TOLENT)/100))
								//Quantidade restante do contrato
								nQtdResta := (nSaldCrt  + nQtdExcTo - nTotAdtv)																
								//Cria o aditivo conforme quantidade restante do contrato vs. peso liq. romaneio  
								If nSaldCrt > 0 .And. nQtdRoman <= nQtdResta
									nQtAtuAut := nQtdRoman - nSaldCrt 
									lErrExc := !(AdiExcCtr(nQtAtuAut)) 
								ElseIf nQtdRoman <= nQtdResta 
									lErrExc := !(AdiExcCtr(nQtdRoman))
									nQtAtuAut := nQtdRoman
								EndIf
							EndIF

							If lErrExc
								cMsgErro += Chr(13) + STR0096	//"Quantidade do romaneio maior que saldo físico do contrato. Ajuste o contrato antes de prosseguir."
								lRetorno := .f.
								Exit
							Else
								// Buscar a Autorização referente ao contrato selecionado 
								cCodAutorz := OGX010SAut( cCodCtr, NJJ->( NJJ_TIPO ) )

								dbSelectArea( "NJP" ) // Autorização
								dbSetOrder( 1 )
								If dbSeek( xFilial( "NJP" ) + NJR->( NJR_CODCTR ) + cCodAutorz )
									If RecLock( "NJP", .f. )
										NJP->( NJP_QTDAUT ) += nQtAtuAut //atualiza com o valor do aditivo
										NJP->( msUnLock() )
									EndIf
								EndIf
								dbCloseArea( "NJP" )

								// Atualiza autorizações
								OGX010QAut()

							EndIf  
						EndIf

						// reservas 
						if   (NJJ->NJJ_TIPO == "6" ;   // 6= (S) Devolucao de Deposito
						.AND.  (nQtdEContr - (nQtdSContr + NJR->NJR_QTDRES + nQtdRoman ) < 0)) ;
						.or. (NJJ->NJJ_TIPO == "7" ;   // 7= (E) Devolucao de Remessa     
						.AND.  (nQtdSContr - (nQtdEContr + NJR->NJR_QTDRES + nQtdRoman ) < 0)) ;
						.or. (NJJ->NJJ_TIPO == "8" ;   // 8= (S) Devolucao de Compra       
						.AND.  (nQtdEContr - (nQtdSContr + NJR->NJR_QTDRES + nQtdRoman ) < 0)) ;
						.or. (NJJ->NJJ_TIPO == "9" ;   // 9= (E) Devolucao de Venda     
						.AND.  (nQtdSContr - (nQtdEContr + NJR->NJR_QTDRES + nQtdRoman ) < 0)) 
							cMsgErro += Chr(13) + STR0102	//"Quantidade Disponível no contrato insuficiente!"
							lRetorno := .f.
							Exit
						EndIf 
						// Quando for retenção não exigir que seja informada autorização
						If NJJ->NJJ_TIPENT  <> "3" //0=Físico;1=Gerencial;2=Simbolico;3=Retenção

							// Se não foi informada Autorização Tenta Buscar Automaticamente
							IF NJR->( NJR_CTRLLG ) = "1" /* Ctrl.Logist -> 1=Sim */ .And. ;
							NJR->( NJR_CTRLCD ) <> "0" /* Ctrl.Ent/Sai -> 0=Nenhum */ .And. ;
							Empty(NJM->NJM_CODAUT)

								// Buscar a Autorização referente ao contrato selecionado 
								cCodAutorz := OGX010SAut( cCodCtr, NJJ->( NJJ_TIPO ) )

								If RecLock('NJM', .F.)
									If Empty(NJM->( NJM_CODCTR ))
										NJM->( NJM_CODCTR ) := cCodCtr
									EndIf

									NJM->NJM_CODAUT := cCodAutorz 
									NJM->( msUnLock() )
								Endif

								If !Empty(NJJ->( NJJ_CODCTR ))
									If RecLock('NJJ', .F.)
										NJJ->NJJ_CODAUT := cCodAutorz 
										NJJ->( msUnLock() )
									Endif
								Endif
							Endif

							// Se mandante da classificação é 2-Fiscal então obriga informar a Qtd. Física - NJJ_PESO3 - DAGROGAP-446
							If  NJR->(NJR_CLASSP) = "2"
								If Empty(NJJ->( NJJ_PESO3 ))
									Help(, , STR0021, , STR0325, 1, 0 )
									cMsgErro := STR0119 + STR0327
									lRetorno := .f.
									Exit 
								EndIf
							EndIF

							//salva a area da NJM posicionada - DAGROGAP-446
							aAreaNJM := NJM->(GetArea())

							//Grava o mandante da classificação na NJJ conforme NJR - DAGROGAP-446
							If  NJR->(NJR_CLASSP) = "1" .Or. NJR->(NJR_CLASSP) = ""
								If RecLock('NJJ', .F.)
									NJJ->(NJJ_TPCLAS) := "1"
									NJJ->( msUnLock() )
								EndIf
							Else
								If RecLock('NJJ', .F.)
									NJJ->(NJJ_TPCLAS) := "2"
									NJJ->( msUnLock() )
								EndIf
							EndIf

							//Grava o Valor dos campos nas variaveis para utilizar mais adiante - DAGROGAP-446
							cNfpSer := AllTrim(NJM->(NJM_NFPSER))

							cNfpNum := AllTrim(NJM->(NJM_NFPNUM))

							//Refaz os calculos dos descontos conforme o mandante da classificação - DAGROGAP-446
							CalcDescBrw()

							//Verifica as classificações obrigatórias confore mandante do romaneio - DAGROGAP-446
							If lRetorno
								lRetorno := PosFldNJK(cCodCtr)
								If !lRetorno
									cMsgErro += Chr(13) + STR0119	//Romaneio inconsistente
									lRetorno := .F.
									Exit
								EndIf   
							EndIf

						Endif

						// Valida quantidade do romaneio com as quantidades do contrato e autorizações
						If ! OGA250VAUT( cCodCtr, nQtAtuAut, nTotAdtv )
							cMsgErro += Chr(13) + STR0119	//Romaneio inconsistente

							lRetorno := .F.
							Exit
						EndIf

					EndIf
				Else
					cMsgErro += Chr(13) + STR0030 + "[" + FWxFilial( "NJR" ) +" - " + cCodCtr + "]" //"Não existe o -Contrato- informado."
					lRetorno := .f.
					Exit
				EndIf	

				If !OGA330VLD( cCodCtr, NJJ->( NJJ_TIPO ) )
					cMsgErro += Chr(13) + STR0045 + "[" + FWxFilial( "NJR" ) +" - " + cCodCtr + "]" //"Dados do contrato inválido. Favor Verifique!"
					lRetorno := .f.
					Exit
				EndIf

				//Restaura a area da NJM posicionada anteriormente - DAGROGAP-446
				RestArea(aAreaNJM)

				//Utiliza as variaveis alimentadas anteriormente - DAGROGAP-446

				If cPaisLoc <> "PAR" .And. cPaisLoc <> "ARG"
					If lUtiNfp == .F.	
						If NJM->NJM_TPFORM = "1";			// 1=Sim (form. próprio) 
						.And. NJJ->( NJJ_TIPO ) $ "3|5" 	// 3=(E) Entrada para Deposito; 5=(E) Entrada por Compra
							if ( Empty( cNfpSer ) .Or. Empty( cNfpNum));
							.And. NJJ->NJJ_TIPENT == "0" 	// 0=Fisico 
								cMsgErro += Chr(13) + STR0047 //"Em caso de formulario proprio, favor prencher os campos referentes a Nota Fiscal do Produtor."
								lRetorno := .f.
								Exit
							Endif
						EndIf
					EndIf
				EndIf
				If NJM->NJM_TPFORM = "2" ;			// 2=Não
				.And. NJJ->( NJJ_TIPO ) $ "1|3|5"	// 1=(E) Entrada por Producao; 3=(E) Entrada para Deposito; 5=(E) Entrada por Compra
					If cPaisLoc <> "PAR" .And. cPaisLoc <> "ARG"
						If Empty( AllTrim(NJM->NJM_DOCSER) ) .Or. Empty( AllTrim(NJM->NJM_DOCNUM) )
							cMsgErro += Chr(13) + STR0059 //"Em caso de NF de Terceiro/Transito, favor prencher os campos referentes a Nota Fiscal do Terceiro/Transito."
							lRetorno := .f.
							Exit
						EndIf
					EndIf

					If NJM->NJM_DOCESP = "SPED" .And. Empty( AllTrim(NJM->NJM_CHVNFE) )
						cMsgErro += Chr(13) + STR0060 //"É obrigatório informar a Chave NFE quando a Especie do Documento Fiscal é SPED."
						lRetorno := .f.
						Exit
					EndIf

					If Empty(NJM->( NJM_LOCAL )) .And. Empty(NJJ->( NJJ_LOCAL ))
						cMsgErro += Chr(13) + STR0137 //"O campo Local deve ser informado!"
						lRetorno := .f.
						Exit
					EndIf
				EndIf

				RecLock( "NJM", .f. )
				NJM->( NJM_TIPO ) := NJJ->( NJJ_TIPO )

				If Empty(NJM->( NJM_TIPMOV ))
					NJM->( NJM_TIPMOV ) := "1" //1=Fisico; 2=Financeiro
				EndIf 

				If Empty(NJM->( NJM_CODCTR ))	
					NJM->( NJM_CODCTR ) := cCodCtr
				EndIf

				If Empty(NJM->( NJM_LOCAL ))	
					NJM->( NJM_LOCAL ) := NJJ->( NJJ_LOCAL )
				EndIf

				NJR->( dbSetOrder( 1 ) )
				NJR->( dbSeek( FWxFilial( "NJR" ) + NJM->( NJM_CODCTR ) ) )

				// Se Formulário próprio = "SIM" e Tipo de Entrada <> "Gerencial"
				If (NJM->( NJM_TPFORM ) = "1" .and. NJJ->( NJJ_TIPENT ) <> "1") .or. (cPaisLoc == "PAR" .or. cPaisLoc == "ARG") //Dekalpar atualizar valor e quantidade 

					If .Not. lSimbolico
						if (cPaisLoc == "PAR" .or. cPaisLoc == "ARG") 
							if NJM->( NJM_QTDFIS ) == 0
								NJM->( NJM_QTDFIS ) := NJM->( NJM_QTDFCO )
							EndIf
						else
							NJM->( NJM_QTDFIS ) := NJM->( NJM_QTDFCO )
						EndIf
					EndIf

					If NJM->( NJM_VLRUNI ) == 0 .or. (cPaisLoc != "PAR" .and. cPaisLoc != "ARG") //Dekalpar
						If .Not. Empty( NJR->( NJR_CODIDX ) )
							NK0->( dbSetOrder( 1 ) )
							If NK0->( dbSeek( xFilial( "NK0" ) + NJR->( NJR_CODIDX ) ) )

								// Busca valor do índice de acordo com o tipo de cotação (diária ou mais atual)
								nVlrUni := AgrGetInd( NK0->NK0_INDICE, NK0->NK0_TPCOTA, dDataBase )

								If Empty( nVlrUni )
									IF NK0->NK0_TPCOTA == 'A'
										cMsgErro += Chr(13) + STR0170 + NJR->( NJR_CODIDX )	//"Não existe Cotação ou a Cotação mais Atual está com valor zero. Verifique a Cotação do Indice"
										lRetorno := .f.
										Exit						   
									Else // 'D'
										cMsgErro += Chr(13) + STR0058 + NJR->( NJR_CODIDX )	//"Não existe cotação de indice para o dia na tabela: "
										lRetorno := .f.
										Exit
									EndIF
								EndIf
								// Converte a Cotação do Índice (NK1) da unidade de medida do indice (NK0) para a unidade de medida do Contrato (NJR)
								//_NK1VALOR := AGRX001( NJR->NJR_UM1PRO, NK0->NK0_UM1PRO, NK1->NK1_VALOR )
								_NK1VALOR := AGRX001( NJR->NJR_UM1PRO, NK0->NK0_UM1PRO, nVlrUni )
								//nVlrUni := IIf( NK0->( NK0_MOEDA ) != 1, xMoeda( _NK1VALOR, NK0->( NK0_MOEDA ), 1, dDataBase ), _NK1VALOR )
								IF ! NK0->( NK0_MOEDA ) = 1   // Moeda do indice é diferente de 1;
									nVlrUni :=  xMoeda( _NK1VALOR, NK0->( NK0_MOEDA ), 1, dDataBase )
									IF ! nVlrUni > 0
										cMsgErro += Chr(13) + STR0171				//#'O indice que está sendo Utilizado no Contrato está com moeda '  
										cMsgErro += ' ' + STRZERO(NK0->NK0_MOEDA,1) + '.'
										cMsgErro += STR0172							//#'Favor cadastrar o Vr. da moeda no sistema' 
										lRetorno := .f.
										Exit
									EndIF
								Else
									nVlrUni := _NK1VALOR
								EndIF 
							Else
								cMsgErro += Chr(13) + STR0132 + NJR->( NJR_CODIDX )	//"Índice não encontrado na tabela de Índices (NK0): "
								lRetorno := .f.
								Exit
							EndIf
						Else
							//nVlrUni := IIf( NJR->( NJR_MOEDA ) != 1, xMoeda( NJR->NJR_VLRBAS, NJR->NJR_MOEDA, 1, dDataBase ), NJR->( NJR_VLRBAS ) )

							IF ! NJR->( NJR_MOEDA ) = 1
								nVlrUni := xMoeda( NJR->NJR_VLRBAS, NJR->NJR_MOEDA, 1, dDataBase )
								IF ! nVlrUni > 0
									cMsgErro += Chr(13) + STR0173					//#'A moeda do contrato, não possui valor cadastrado no sistema.Favor cadastrar valor para a moeda '  
									cMsgErro += ' ' + STRZERO(NJR->NJR_MOEDA,1) + '.'
									lRetorno := .f.
									Exit
								EndIF					  	
							Else
								nVlrUni := NJR->NJR_VLRBAS
							EndIF

							IF ! Alltrim(NJR->NJR_UMPRC) = Alltrim( NJJ->NJJ_UM1PRO )//--<< UM do produto não é Igual  a UM de Preço do Contrato >>--
								nQTUmPRC := AGRX001( NJR->NJR_UMPRC , NJJ->NJJ_UM1PRO ,1) 
								nVlrUni := nVlrUni / nQTUmPRC
							EndIF

							If nVlrUni <= 0
								cMsgErro += Chr(13) + STR0056 + NJM->( NJM_CODCTR ) + STR0057	//'Valor base do contrato: '###' não pode ser 0.'
								lRetorno := .f.
								Exit
							EndIf
						EndIf
						If  .NOT. Empty("NJM_VLRUNI") .AND. .NOT. NJM->( NJM_VLRUNI ) = 0 //correção para usar o valor unitário informado no romaneio
							NJM->( NJM_VLRUNI ) :=  NJM->( NJM_VLRUNI ) 
						Else
							NJM->( NJM_VLRUNI ) := Round( nVlrUni, TamSX3( "NJM_VLRUNI" )[2] ) // se valor unitario no romaneio for vazio ou 0 utiliza-se o valor unitario do contrato
						EndIf
						NJM->( NJM_VLRTOT ) := NJM->( NJM_VLRUNI ) * NJM->( NJM_QTDFIS )
					Else

						// Se romaneio tem pesagem (físico) e o tipo de frete é FOB (por conta da empresa), 
						// significa que a qtde física foi pesada na origem, então não pode penalizar o produtor
						If .Not. lSimbolico
							//Retirado emerson, Rever no futuro pois, devemos identificar no contrato qual o peso será considerado na entrata
							// hj 03/09/2015, o cliente SG. estava considerando o peso de destino (deles) e ai o sistema estava pegando o
							// peso de origem, o q ficava errado; (É preciso averiguar qdo frete for FOB, e criar um cpo no ctrato para identificar 
							// q peso fisico deve-se considerar para nf. de terceiro na entrada, o Peso do Terceiro ou Peso destino )
							/***If NJR->( NJR_TPFRET ) == "F"
							NJM->( NJM_QTDFCO	) := NJM->( NJM_QTDFIS )
							EndIf***/
						EndIf
					EndIf
				EndIf

				If NJJ->( NJJ_TIPO ) $ "1|2|3|4|5"
					NJM->( NJM_TRANS ) := "1" // 1=Entrega
				Else
					NJM->( NJM_TRANS ) := "2" // 2=Devolução
				EndIf

				If NJR->NJR_TIPO = "2" //Venda
					If Empty(NJM->( NJM_CONDPG ))
						NJM->( NJM_CONDPG ) := SuperGetMV( "MV_AGRCPVD", .f., " " ) 

						If Empty(NJM->( NJM_CONDPG ))
							NJM->( NJM_CONDPG ) := SuperGetMV( "MV_CONDPAD", .f., "001" )
						Endif
					EndIf
				Else
					If Empty(NJM->( NJM_CONDPG ))
						NJM->( NJM_CONDPG ) := SuperGetMV( "MV_CONDPAD", .f., "001" ) 
					EndIf
				Endif

				/////////////////////////
				/// Tratamento da TES ///
				/////////////////////////

				// Se o usuário não informou a TES no item do romaneio (NJM)
				IF Empty(NJM->( NJM_TES ))

					// Se foi informada a TES no cabeçalho do romaneio
					If ! Empty( NJJ->( NJJ_TES ) )
						// Atribui a TES do cabeçalho do romaneio ao item
						NJM->( NJM_TES ) 	:= NJJ->( NJJ_TES )

					Else // Senão, usuário não informou nenhuma TES. 
						// Então busca a TES automaticamente do contrato, e caso for romaneio tipo 6 ou 7

						If NJM->( NJM_TIPMOV ) = "2" //1=Física;2=Financeira
							NJM->( NJM_TES ) 	:= NJR->( NJR_TESFIN )
						Else
							NJM->( NJM_TES )	:= NJR->( NJR_TESEST )
						EndIf

						If NJM->NJM_TRANS = "2" // 2=Devolução
							//TES DEVOLUCAO
							dbSelectArea("SF4")
							SF4->( dbSetOrder( 1 ) )
							If SF4->( dbSeek( FWxFilial( "SF4" ) + NJM->( NJM_TES ) ) )

								NJM->( NJM_TES ) := ""

								If !Empty (SF4->(F4_TESDV))
									NJM->( NJM_TES ) := SF4->(F4_TESDV)
								EndIf
							Else
								NJM->( NJM_TES ) := ""							
							EndIf
						EndIf

						If Empty( NJM->( NJM_TES ) ) .Or. NJJ->( NJJ_TIPO ) $ "6|7" // 6 - (S) Devolução de Depósito | 7 - (E) Devolução de Remessa

							// Abre a tela de diálogo para o usuário confirmar a TES
							NJM->( NJM_TES ) := fTelaGetTES( NJM->( NJM_TES ), NJJ->( NJJ_TIPO ) )

						EndIf

					EndIf

				Else  // Senão, se a TES já foi informada no item do romaneio (NJM), valida abaixo...

					// Verifica se a TES informada está de acordo com o tipo do romaneio
					If .Not. fValidTES( NJM->( NJM_TES ), NJJ->( NJJ_TIPO ) )

						// Se não estiver ok, abre a tela para o usuário informar a TES
						NJM->( NJM_TES ) := fTelaGetTES( NJM->( NJM_TES ), NJJ->( NJJ_TIPO ) )

					EndIf	

				EndIf

				/////////////////////////

				If lGerencial
					NJM->( NJM_DTRANS ) := dDataBase
				EndIf

				NJM->( msUnLock() )

				//Atualiza Contrato caso tipo de movimento do romaneio seja fisico 
				If NJM->( NJM_TIPMOV ) = "1" // 1=Fisico

					NJR->( dbSetOrder( 1 ) )
					NJR->( dbSeek( FWxFilial( "NJR" ) + NJM->( NJM_CODCTR ) ) )
					If RecLock( "NJR", .f. )
						If NJJ->( NJJ_TIPO ) $ "1|3|5|7|9"
							NJR->( NJR_QTEFCO ) += NJM->( NJM_QTDFCO )
							NJR->( NJR_QTEFIS ) += NJM->( NJM_QTDFIS ) 
							NJR->( NJR_VLEFIS ) += NJM->( NJM_VLRTOT ) 
						Else
							NJR->( NJR_QTSFCO ) += NJM->( NJM_QTDFCO )
							NJR->( NJR_QTSFIS ) += NJM->( NJM_QTDFIS ) 
							NJR->( NJR_VLSFIS ) += NJM->( NJM_VLRTOT )
						EndIf
						NJR->( msUnLock() )
					EndIf

					// Atualiza qtdes do contrato				
					OGX010QTDS()

				EndIf

				// Atualizando Autorizacoes
				If !Empty( NJM->NJM_CODAUT )
					dbSelectArea( "NJP" ) // Autorizacao
					dbSetOrder( 1 )
					If dbSeek( xFilial( "NJP" ) + NJM->( NJM_CODCTR ) + NJM->( NJM_CODAUT ) )

						If RecLock( "NJP", .f. )

							NJP->( NJP_QTDFCO ) += NJM->( NJM_QTDFCO )
							NJP->( NJP_QTDFIS ) += NJM->( NJM_QTDFIS )
							NJP->( msUnLock() )
						EndIf
					EndIf
				EndIf
				//Retorna area para evitar problemas de saldo/posição do laço
				RestArea(aAreaNJM)
				// Passa para o próximo registro de NJM
				NJM->( dbSkip() )
			EndDo

			If __lLib1221 .and. NJJ->( NJJ_TIPO ) == "4" .and. AGRTPALGOD(NJJ->( NJJ_CODPRO ))//romaneio de venda
				MsgRun( STR0340, STR0044 , {|| lRetorno := RatFard(NJJ->( NJJ_CODROM ),1) } )  //RATEIO FARDINHOS DE ALGODÃO
			EndIf

		endif

		If .Not. lRetorno
			If !empty(cMsgErro)
				Help( ,, STR0021,, cMsgErro, 1, 0) //'HELP'###
			EndIf
			DisarmTransaction()
		Else

			If NJJ->( NJJ_TIPO ) $ '3|5'
				If !OGA200GrRsv( NJJ->(NJJ_CODROM) ) //caso não consiga criar a reserva se houver
					DisarmTransaction()
					lRetorno := .f.
				EndIf
			EndIf

			If lRetorno
				dbSelectArea( "NJJ" )
				If RecLock( "NJJ", .f. )
					If lGerencial
						NJJ->( NJJ_STATUS ) := "3" //0=Pendente;1=Completo;2=Atualizado;3=Confirmado;4=Cancelado
						NJJ->( NJJ_DTRANS ) := dDataBase
					Else
						NJJ->( NJJ_STATUS ) := "2" //0=Pendente;1=Completo;2=Atualizado;3=Confirmado;4=Cancelado
					EndIf
					If Empty(NJJ->( NJJ_CODCTR ))	
						NJJ->( NJJ_CODCTR ) := cCodCtr
					EndIf
					NJJ->( NJJ_STACTR ) := "2" //1=Sem CTR;2=Com CTR
					msUnLock()
				EndIf
			EndIf
		EndIf

	END TRANSACTION

	AGRGRAVAHIS(,,,,{"NJJ",xFilial("NJJ")+NJJ->( NJJ_CODROM ),"T", STR0081 + " " + cMsgErro})	//"Atualizar"

	If ! lGerencial
		If SuperGetMV( "MV_OG250FE", .f., .f. ) .and. lRetorno
			lRetorno := OGA250NF( Alias(), Recno(), 4, .t. )		
		EndIf
	EndIf

	lEntrAtual := .F.

	RestArea( aAreaAtu )
Return( lRetorno )

/** {Protheus.doc} fTelaGetTES
Abre a tela de diálogo para o usuário confirmar a TES

@param: 	pcTES			TES atual
@param: 	pcTipo			Tipo do romaneio
@return:	aRetTES[3]		3o. elemento do array de retorno (nova TES)
@author: 	Marlon Richard Trettin
@since: 	11/05/15
@Uso: 		OGA250 - Romaneio
*/
Static Function fTelaGetTES( pcTES, pcTipo )
	Local aPergs 		:= {}
	Local aRetTES		:= {}
	Private cCadastro	:= STR0001		//"Romaneios"

	aAdd( aPergs ,{ 9, STR0145+" "+NJJ->( NJJ_CODROM ), 110, 40, .T. } ) //"Confirme / Altere a TES que será utilizada na geração da NF do Romaneio"
	aAdd( aPergs ,{ 9, " ", 70, 10, .T. } ) 
	aAdd( aPergs ,{ 1, RetTitle( "NJM_TES" ), pcTES , PesqPict( "NJM", "NJM_TES" ), "ExistCpo('SF4')", "SF4", ".T.", TamSX3( "NJM_TES" )[1], .T. } ) 

	While .T.
		If ParamBox( aPergs , STR0146, @aRetTES, , , .T./*lCentered*/, /*nPosx*/, /*nPosy*/, ; //"Confirmação de TES"
		/*oDlgWizard*/, /*cLoad*/, .F./*lCanSave*/, .F./*lUserSave*/ )
			// Verifica se a TES informada está de acordo com o tipo do romaneio
			If fValidTES( aRetTES[3], pcTipo )
				Exit
			EndIf
		EndIf
	EndDo

Return( aRetTES[3] ) 

/** {Protheus.doc} fValidTES
Verifica se a TES informada está de acordo com o tipo do romaneio

@param: 	pcTES			TES atual
@param: 	pcTipo			Tipo do romaneio
@return:	.T. / .F. 
@author: 	Marlon Richard Trettin
@since: 	11/05/15
@Uso: 		OGA250 - Romaneio
*/
Static Function fValidTES( pcTES, pcTipo )
	If pcTipo $ "2|4|6|8" .And. pcTES < "500"  // Se for romaneio de Saida e TES < "500"
		Help( , , STR0021, , STR0147, 1, 0 ) //"AJUDA"###"Você deve selecionar uma TES de Saída ( maior ou igual a 500 ) para um Romaneio de Saída."
		Return( .F. )
	ElseIf pcTipo == "3|5|7|9" .And. pcTES >= "500" // Se for romaneio de Entrada e TES >= "500"
		Help( , , STR0021, , STR0148, 1, 0 ) //"AJUDA"###"Você deve selecionar uma TES de Entrada ( menor que 500 ) para um Romaneio de Entrada."
		Return( .F. )
	EndIf								
Return( .T. ) 

/** {Protheus.doc} OGA250VAUT
Valida quantidade do romaneio com as quantidades do contrato e autorizações

@param: 	cCodCTR (Codigo do Contrato escolhido no momento da Atualização )
@return:	lRetorno - .T. / .F.
@author: 	Marlon Richard Trettin
@since: 	11/02/15
@Uso: 		OGA250 - Romaneio
*/
Function OGA250VAUT( cCodCTR, nQtAtuAut, nTotAdtv )
	Local nQtdDev		:= 0
	Local nQtdSld		:= 0
	Local nQtalocada	:= 0
	LOCAL nQtFixada		:= 0
	Local cItCadenci	:= ''
	Local cQryNN8		:= ''

	Local nQtdEContr 	:= 0
	Local nQtdSContr 	:= 0
	Local nQtdRoman 	:= 0 
	Local nQtdAutor	:= 0

	Default cCodCTR := '' 

	Private cPicPeso	:= SuperGetMV("MV_OGPICPS",,"@E 999,999,999")

	If NJR->NJR_CLASSP == "2"
		nQtdEContr := NJR->NJR_QTEFIS
		nQtdSContr := NJR->NJR_QTSFIS

		If NJM->( NJM_TPFORM ) = "1" .and. NJJ->NJJ_TIPENT <> "1" .and. NJJ->NJJ_TIPENT <> "2"
			nQtdRoman := NJM->( NJM_QTDFCO )
		Else
			nQtdRoman := NJM->( NJM_QTDFIS )
		EndIf			
	Else
		nQtdEContr := NJR->NJR_QTEFCO
		nQtdSContr := NJR->NJR_QTSFCO
		nQtdRoman  := NJM->NJM_QTDFCO
	EndIf	

	If   NJJ->( NJJ_TIPO ) == "3" ;		// 3= (E) Entrada para Deposito
	.OR. NJJ->( NJJ_TIPO ) == "5"		// 5= (E) Entrada por Compra                   

		nQtdDev  := 0
		If NJR->( NJR_TIPO ) == "1"		// 1=Compra
			nQtdDev := nQtdSContr
		EndIf		

		If AGRColPos('NJR_TPEXC') .and. NJR->NJR_TPEXC == '3' .and. NJR->(NJR_TOLENT) > 0   //12.1.17 projeto SJC - dicionario diferencial de outubro aplicado
			nQtdSld := ((NJR->( NJR_AUTENT ) - nTotAdtv - nQtAtuAut) - ( nQtdEContr - nTotAdtv - nQtdDev )) + ((NJR->( NJR_AUTENT ) - nTotAdtv - nQtAtuAut) * (NJR->(NJR_TOLENT)/100))
		Else
			nQtdSld := (NJR->( NJR_AUTENT ) - ( nQtdEContr - nQtdDev ))
		EndIf 

		If nQtdRoman > nQtdSld 
			Help( , , STR0021, , STR0090 + Chr(10) + Chr(13) + STR0128 + ": "+ Transform( nQtdSld, cPicPeso ), 1, 0 ) //"AJUDA"###"Quantidade autorizada de entrada no contrato insuficiente!"##"Disponível: "
			Return .f.
		EndIf

	ElseIf NJJ->( NJJ_TIPO ) == "6" ;	// 6= (S) Devolucao de Deposito
	.OR. NJJ->( NJJ_TIPO ) == "8"		// 8= (S) Devolucao de Compra

		nQtdSld := nQtdEContr - nQtdSContr

		If nQtdRoman > nQtdSld 
			Help( , , STR0021, , STR0091 + Chr(10) + Chr(13) + STR0128 + ": "+ Transform( nQtdSld, cPicPeso ), 1, 0 ) //"AJUDA"###"Quantidade autorizada de saída no contrato insuficiente!"##"Disponível: "
			Return .f.
		EndIf

		//0=Físico;1=Gerencial;2=Simbolico;3=Retenção
		IF NJJ->NJJ_TIPENT  <> "3" .And. nQtdRoman > NJR->( NJR_AUTSAI ) 
			Help( , , STR0021, , STR0091 + Chr(10) + Chr(13) + STR0128 + ": "+ Transform( NJR->( NJR_AUTSAI ), cPicPeso ), 1, 0 ) //"AJUDA"###"Quantidade autorizada de saída no contrato insuficiente!"##"Disponível: "
			Return .f.
		EndIf

		IF NJJ->( NJJ_TIPO ) == "8" .and. NJR->NJR_MODELO == '3' // Romaneio de dev. Compra e Contrato automatico
			cItCadenci := Replicate("0",TamSx3('NNY_ITEM')[1])
			cItCadenci := Soma1(cItCadenci)	//Sempre será a 1a (001) pois contratos automaticos somente possuem 1 cadencia
			// Tipo de Contrato 2 , para identificar os contratos de venda vinculados ao contrato de compra q esta sendo passado
			nQtalocada := OG285CTRV(NJR->NJR_CODCTR,cItCadenci, NJR->NJR_QTDINI, '2' )
			IF nQtalocada > 0							//Indica que tem Qtidade Vinculada ( Verificando vinculo das Cadencias ...)
				IF nQtAlocada > (nQtdSld - nQtdRoman )
					Help( , , STR0021, , STR0313 + NJR->NJR_CODCTR + " " + STR0314 + Transform( nQtalocada, cPicPeso ) , 1, 0 ) //"AJUDA"###'O contrato'#### 'possui qtd. vinculada, em um ou mais contratos de vendas. Favor excluir o vinculo. Qt. Vinculada='
					Return .f.
				EndIF
			ElseIF (nQtFixada := fQtFixCtr( NJR->NJR_codctr ) ) > 0		// Indica que Tem Qt Fixada no contrato Automatico ( Verificando se possui Fixação ... )
				IF nQtFixada > (nQtdSld - nQtdRoman )
					Help( , , STR0021, , STR0313 + NJR->NJR_CODCTR + " " + STR0316 + Transform( nQtFixada, cPicPeso ) , 1, 0 ) //"AJUDA"###'O contrato'###''Possui Quantidade Fixada. Favor Alterar/Exluir Fixação; Quantidade Fixada: '
					Return .f.
				EndIF 			   
			EndIF
		EndIF
	ElseIf NJJ->( NJJ_TIPO ) == "2" ;	// 2= (S) Remessa para Deposito
	.OR. NJJ->( NJJ_TIPO ) == "4"		// 4= (S) Saida por Venda             

		nQtdDev := 0
		If NJR->( NJR_TIPO ) $ "1|2"	// 1=Compra; 2=Venda
			nQtdDev := nQtdEContr
		EndIf

		If AGRColPos('NJR_TPEXC') .and. NJR->NJR_TPEXC == '3' .and. NJR->(NJR_TOLENT) > 0   //12.1.17 projeto SJC - dicionario diferencial de outubro aplicado
			nQtdSld := ((NJR->( NJR_AUTSAI ) - nTotAdtv - nQtAtuAut) - ( nQtdSContr - nTotAdtv - nQtdDev )) + ((NJR->( NJR_AUTSAI ) - nTotAdtv - nQtAtuAut) * (NJR->(NJR_TOLENT)/100))
		Else 
			nQtdSld := (NJR->( NJR_AUTSAI ) - ( nQtdSContr - nQtdDev ))
		EndIf

		If nQtdRoman > nQtdSld
			Help( , , STR0021, , STR0091 + Chr(10) + Chr(13) + STR0128 + ": "+ Transform( nQtdSld, cPicPeso ), 1, 0 ) //"AJUDA"###"Quantidade autorizada de saída no contrato insuficiente!"##"Disponível: "
			Return .f.
		EndIf

	ElseIf NJJ->( NJJ_TIPO ) == "7" ;	// 7= (E) Devolucao de Remessa
	.OR. NJJ->( NJJ_TIPO ) == "9"		// 9= (E) Devolucao de Venda

		nQtdSld := nQtdSContr - nQtdEContr

		If nQtdRoman > nQtdSld 
			Help( , , STR0021, , STR0090 + Chr(10) + Chr(13) + STR0128 + ": "+ Transform( nQtdSld, cPicPeso ), 1, 0 ) //"AJUDA"###"Quantidade autorizada de entrada no contrato insuficiente!"##"Disponível: "
			Return .f.
		EndIf
		If nQtdRoman > NJR->( NJR_AUTENT ) 
			Help( , , STR0021, , STR0090 + Chr(10) + Chr(13) + STR0128 + ": "+ Transform( NJR->( NJR_AUTSAI ), cPicPeso ), 1, 0 ) //"AJUDA"###"Quantidade autorizada de entrada no contrato insuficiente!"##"Disponível: "
			Return .f.
		EndIf

		IF NJJ->NJJ_TIPO == "9" .and. NJR->NJR_MODELO == '3' 		// Romaneio de dev. de Venda de Contrato automatico
			cItCadenci := Replicate("0",TamSx3('NNY_ITEM')[1])
			cItCadenci := Soma1(cItCadenci)	//Sempre será a 1a (001) pois contratos automaticos somente possuem 1 cadencia
			// Tipo de Contrato 1 , para identificar os contratos de compra vinculados ao contrato de compra q esta sendo passado
			nQtalocada := OG285CTRV(NJR->NJR_CODCTR,cItCadenci, NJR->NJR_QTDINI, '1' )
			IF nQtalocada > 0							//Indica que tem Qtidade Vinculada ( Verificando vinculo das Cadencias ...)
				IF nQtAlocada > (nQtdSld - nQtdRoman )
					Help( , , STR0021, , STR0313 + NJR->NJR_CODCTR + " " + STR0315 + Transform( nQtalocada, cPicPeso ) , 1, 0 ) //"AJUDA"###'Este contrato possui qtd. vinculada, em um ou mais contratos de compras. Favor excluir o vinculo. Qt. Vinculada:'
					Return .f.
				EndIF
			ElseIF (nQtFixada := fQtFixCtr( NJR->NJR_codctr ) ) > 0		// Indica que Tem Qt Fixada no contrato Automatico ( Verificando se possui Fixação ... )
				IF nQtFixada > (nQtdSld - nQtdRoman )
					Help( , , STR0021, , STR0313 + NJR->NJR_CODCTR + " " + STR0316 + Transform( nQtFixada, cPicPeso ) , 1, 0 ) //"AJUDA"###'O Contrato' + ''Possui Quantidade Fixada. Favor Alterar/Exluir Fixação; Quantidade Fixada: '
					Return .f.
				EndIF 			   
			EndIF
		EndIF

	EndIf


	// ***
	// *** Validação para Controle de AUTORIZAÇÃO
	// ***

	// Quando for retenção não exigir que seja informada autorização
	If NJJ->NJJ_TIPENT  <> "3" //0=Físico;1=Gerencial;2=Simbolico;3=Retenção

		IF NJR->( NJR_CTRLLG ) = "1" /* Ctrl.Logist -> 1=Sim */

			If Empty(NJM->NJM_CODAUT) .And. ;
			(( NJJ->( NJJ_TIPO) $ "1|3|5|7|9" .And. NJR->( NJR_CTRLCD ) $ "2|3" ) .Or.  ;
			( NJJ->( NJJ_TIPO) $ "2|4|6|8"   .And. NJR->( NJR_CTRLCD ) $ "1|3" )) 

				Help( ,, STR0119,, STR0157, 1, 0) //"Romaneio inconsistente"###"Contrato selecionado exige que seja informada autorização"
				Return .F.
			Endif
		ElseIF !Empty(NJM->NJM_CODAUT)
			Help( ,, STR0119,, STR0158, 1, 0) //"Romaneio inconsistente"###"Contrato selecionado não exige autorização, portanto, a mesma não deve ser informada"
			Return .F.
		Endif
	Endif

	// Validar para que contrato/autorizacao do romaneio (se informado) seja igual ao contrato/autorizacao na comercializacao
	//IF !Empty( NJJ->NJJ_CODCTR ) .And. (NJJ->NJJ_CODCTR <> NJM->NJM_CODCTR .Or. NJJ->NJJ_CODAUT <> NJM->NJM_CODAUT)
	IF !Empty( NJJ->NJJ_CODCTR ) .And. ( (NJJ->NJJ_CODCTR <> NJM->NJM_CODCTR .and. Empty(cCodCtr) ) .Or. NJJ->NJJ_CODAUT <> NJM->NJM_CODAUT)	
		//"Romaneio inconsistente"###" Contrato/Autorizacao informado no romaneio difere do contrato/autorizacao informado na comercializacao do romaneio"
		Help( ,, STR0119,, STR0151, 1, 0)
		Return .F.
	EndIf

	// Validar se a Autorizacao informada possui saldo suficiente para o romaneio
	IF !Empty( NJM->NJM_CODAUT )
		dbSelectArea( "NJP" ) // Autorizacao
		dbSetOrder( 1 )
		IF dbSeek( xFilial( "NJP" ) + NJM->( NJM_CODCTR ) + NJM->( NJM_CODAUT ) )

			//Validar para que o tipo do Romaneio seja igual ao tipo da Autorizacao
			If   ( NJJ->( NJJ_TIPO ) $ "1|3|5|7|9" .And. NJP->(NJP_TIPO) <> "E" );   // Entrada
			.Or. ( NJJ->( NJJ_TIPO ) $ "2|4|6|8"   .And. NJP->(NJP_TIPO) <> "S" )    // Saída

				Help( ,, STR0119,, STR0156, 1, 0) //"Romaneio inconsistente"###"Tipo da Autorização selecionada é diferente do tipo do Romaneio 
				Return .F.
			Else
				IF NJP->( NJP_STATUS ) == "E" // E=Encerrada
					Help( ,, STR0119,, STR0154, 1, 0) //"Romaneio inconsistente"###"Autorização informada encontra-se encerrada"
					Return .F.
				Endif

				IF !Empty(NJP->( NJP_TALHAO )) .And. ( !Empty(NJM->NJM_TALHAO) .AND. NJP->( NJP_TALHAO ) <> NJM->NJM_TALHAO )
					Help( ,, STR0119,, STR0150, 1, 0) //"Romaneio inconsistente"###"Talhao informado no romaneio é diferente do talhao da autorizacao"
					Return .F.
				EndIf

				IF ( dDataBase < NJP->(NJP_DATINI) .Or. dDataBase > NJP->(NJP_DATFIM) )
					Help( ,, STR0119,, STR0155, 1, 0) //"Romaneio inconsistente"###"Autorização informada encontra-se fora do periodo de validade"
					Return .F.
				Endif

				If NJR->NJR_CLASSP == "2"
					nQtdAutor := NJP->NJP_QTDFIS
				Else
					nQtdAutor := NJP->NJP_QTDFCO
				EndIf

				IF ( NJP->(NJP_QTDAUT) + NJP->(NJP_QTDEXC) ) < ( nQtdAutor + nQtdRoman )
					nQtdSld = (NJP->(NJP_QTDAUT) + NJP->(NJP_QTDEXC)) - ( nQtdAutor + nQtdRoman )

					//"AJUDA"###"Quantidade informada no romaneio é superior a quantidade autorizada!"##"Disponível: "
					Help( , , STR0021, , STR0152 + Chr(10) + Chr(13) + STR0128 + ": " + Transform( nQtdSld, cPicPeso ), 1, 0 )
					Return .F.
				EndIf
			EndIf

		Else
			Help( ,, STR0119,, STR0153, 1, 0) //"Romaneio inconsistente"###"Autorização informada não foi encontrada"
			Return .F.
		EndIf
	EndIf

Return .T.


/////////////////////////////////////////////////////////////////////////////

Static Function geraSubPr( nItens )
	Local lRetorno := .t.

	dbSelectArea( "NJM" )
	If RecLock( "NJM", .t. )
		cItemSeq	:= StrZero( nItens, TamSX3( "NJM_ITEROM" )[1] )
		NJM->( NJM_FILIAL ) := QryNJM->NJM_FILIAL
		NJM->( NJM_CODROM ) := QryNJM->NJM_CODROM
		NJM->( NJM_TIPO )   := QryNJM->NJM_TIPO
		NJM->( NJM_ITEROM ) := cItemSeq
		NJM->( NJM_CODENT ) := QryNJM->( NJM_CODENT )
		NJM->( NJM_LOJENT ) := QryNJM->( NJM_LOJENT )
		NJM->( NJM_TRANS )  := QryNJM->( NJM_TRANS )
		NJM->( NJM_CODSAF ) := QryNJM->( NJM_CODSAF )
		NJM->( NJM_CODPRO ) := NNH->( NNH_CODPRO )
		NJM->( NJM_PERDIV ) := QryNJM->( NJM_PERDIV )
		NJM->( NJM_QTDFCO ) := (NJK->( NJK_QTDDES ) * QryNJM->( NJM_PERDIV )) / 100 
		NJM->( NJM_QTDFIS ) := (NJK->( NJK_QTDDES ) * QryNJM->( NJM_PERDIV )) / 100 
		NJM->( NJM_TPFORM ) := QryNJM->( NJM_TPFORM )  
		NJM->( NJM_DOCSER ) := QryNJM->( NJM_DOCSER  )
		NJM->( NJM_DOCNUM ) := QryNJM->( NJM_DOCNUM )
		NJM->( NJM_DOCEMI ) := QryNJM->( NJM_DOCEMI )
		NJM->( NJM_DOCESP ) := QryNJM->( NJM_DOCESP )
		NJM->( NJM_CHVNFE ) := QryNJM->( NJM_CHVNFE )
		msUnLock()
	EndIf

Return( lRetorno )
/*
Static Function geraFinanceiro( nItens )
Local lRetorno := .t.

dbSelectArea( "NJM" )
If RecLock( "NJM", .t. )
nItens 	+= 1
cItemSeq	:= StrZero( nItens, TamSX3( "NJM_ITEROM" )[1] )
NJM->( NJM_FILIAL ) := QryNJM->NJM_FILIAL
NJM->( NJM_CODROM ) := QryNJM->NJM_CODROM
NJM->( NJM_TIPO )   := QryNJM->NJM_TIPO
NJM->( NJM_ITEROM ) := cItemSeq
NJM->( NJM_CODCTR ) := QryNJM->( NJM_CODCTR )
NJM->( NJM_CODENT ) := NJJ->( NJJ_CODENT )
NJM->( NJM_LOJENT ) := NJJ->( NJJ_LOJENT )
NJM->( NJM_TRANS )  := QryNJM->( NJM_TRANS )
NJM->( NJM_TIPMOV ) := "2"
NJM->( NJM_CODSAF ) := QryNJM->( NJM_CODSAF )
NJM->( NJM_CODPRO ) := QryNJM->( NJM_CODPRO )		
NJM->( NJM_UM1PRO ) := QryNJM->( NJM_UM1PRO )
NJM->( NJM_PERDIV ) := QryNJM->( NJM_PERDIV )
NJM->( NJM_QTDFCO ) := QryNJM->( NJM_QTDFCO )
NJM->( NJM_QTDFIS ) := QryNJM->( NJM_QTDFIS )
NJM->( NJM_TPFORM ) := QryNJM->( NJM_TPFORM )  
NJM->( NJM_DOCSER ) := QryNJM->( NJM_DOCSER )
NJM->( NJM_DOCNUM ) := QryNJM->( NJM_DOCNUM )
NJM->( NJM_DOCEMI ) := QryNJM->( NJM_DOCEMI )
NJM->( NJM_DOCESP ) := QryNJM->( NJM_DOCESP )
NJM->( NJM_CHVNFE ) := QryNJM->( NJM_CHVNFE )
msUnLock()
EndIf

Return( lRetorno )
*/

/** {Protheus.doc} OGA250NF
Rotina para fechamento do romaneio

@param: 	cAlias - Tabela do Romaneio
@param: 	nReg - Registro para atualizacao
@param: 	nAcao - Tipo de atualizacao
@param: 	lAuto - Se automatica para nao exibir mensagens
@return:	Nil
@author: 	Vitor Alexandre de Barba
@since: 	13/10/2014
@Uso: 		OGA250 - Romaneio
*/
Function OGA250NF( cAlias, nReg, nAcao, lAuto )
	Local lRetorno	:= .T.
	Local lRetArm		:= .T.
	Local aAreaAtu  	:= GetArea()
	Local cQryNJMNf	:= GetNextAlias() 
	Local cSerie		:= " "
	Local aRet 		:= {}
	Local aChvNJM		:= {}
	Local nX			:= 0
	Local cMsgErro	:= ""

	//jean romaneio por produçao
	If NJJ->( NJJ_TIPO ) == "1" //romaneio de produção

		If NJJ->( NJJ_STATUS ) != "2" //0=Pendente;1=Completo;2=Atualizado;3=Confirmado;4=Cancelado
			If .Not. lAuto
				Help( ,, STR0021,, STR0023, 1, 0) //'HELP'###"Somente Romaneios com status de -Atualizado- podem ser -Confirmados-."
			EndIf
			RestArea( aAreaAtu )
			//Return( Nil )
			Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
		EndIf           

		If(AGRGRAVAHIS(,,,,{"NJJ",NJJ->NJJ_FILIAL+NJJ->NJJ_CODROM,"N",STR0040}))= 1
			lRetorno := OGX013() //realiza a movimentação 
		endif

		RestArea( aAreaAtu )
		Return( lRetorno ) //encerra o processo de romaneio de produção.
	EndIf

	If NJJ->( NJJ_STATUS ) != "2" 
		/* a partir de hoje 14/12/2015 não iremos mais executar o autocura para romaneios já confirmados
		iremos acompanhar *Emerson/Fernanda*
		.And. NJJ->( NJJ_STATUS ) != "3"  //0=Pendente;1=Completo;2=Atualizado;3=Confirmado;4=Cancelado
		*/
		If .Not. lAuto
			Help( ,, STR0021,, STR0023, 1, 0) //'HELP'###"Somente Romaneios com status de -Atualizado- podem ser -Confirmados-."
		EndIf
		RestArea( aAreaAtu )
		//Return( Nil )
		Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
	EndIf

	If .Not. fCliForOK() // Valida informações do fornecedor associado a entidade
		RestArea( aAreaAtu )
		//Return( Nil )
		Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
	EndIf

	// Função para auto-healing (auto-cura) do romaneio, caso o mesmo já tenha NF gerada
	If .Not. fAjustaFiscal( NJJ->(NJJ_CODROM) )
		AGRGRAVAHIS(,,,,{"NJJ",xFilial("NJJ")+NJJ->( NJJ_CODROM ),"N", STR0010 + " " + STR0168})	//"Confirmar"###"(auto-cura)"
		RestArea( aAreaAtu )
		//Return( Nil )
		Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
	EndIf

	// Agrupa para geração do Pedido de Venda e Documento de Entrada
	//// 29/01/15 - Incluido o campo NJM_CODCTR no group by, para gerar uma NF por contrato, caso contrário dá problema com o financeiro

	If(AGRGRAVAHIS(,,,,{"NJJ",NJJ->NJJ_FILIAL+NJJ->NJJ_CODROM,"N",STR0040}))= 1

		BeginSql Alias cQryNJMNf
			Select NJM_CODROM, NJM_CODENT, NJM_LOJENT, NJM_TIPMOV, NJM_DOCNUM, NJM_DOCSER, NJM_TIPO, NJM_CODCTR, NJM_TES, MIN(NJM_ITEROM) AS NJM_ITEROM 
			From %table:NJM% NJM
			Where NJM.NJM_FILIAL = %xFilial:NJM% 
			And NJM.NJM_CODROM = %Exp:NJJ->( NJJ_CODROM )%
			And NJM.NJM_STAFIS = %Exp:"1"%		  
			And NJM.%NotDel%
			Group By NJM_CODROM, NJM_CODENT, NJM_LOJENT, NJM_TIPMOV, NJM_DOCNUM, NJM_DOCSER, NJM_TIPO, NJM_CODCTR, NJM_TES
			order BY NJM_CODROM, NJM_CODENT, NJM_LOJENT, NJM_TIPMOV DESC, NJM_DOCNUM, NJM_DOCSER, NJM_TIPO, NJM_CODCTR
		EndSql
		dbGoTop()
		While .Not. (cQryNJMNf)->( Eof() )

			aAdd( aChvNJM, xFilial( "NJM" ) + (cQryNJMNf)->( NJM_CODROM ) + (cQryNJMNf)->( NJM_ITEROM ) )

			If Empty( (cQryNJMNf)->( NJM_CODCTR ) )
				Help( ,, STR0021,, STR0027 + Chr(10) + Chr(13) + STR0014 + ": " + (cQryNJMNf)->( NJM_CODROM ) +" "+  (cQryNJMNf)->( NJM_ITEROM ), 1, 0) //'HELP'###"Um ou mais contratos nao foram informados, ou o sistema nao pode determinar um contrato automaticamente."###"Romaneio: "
				RestArea( aAreaAtu )
				//Return( Nil )
				Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
			EndIf
			IF Empty( (cQryNJMNf)->( NJM_TES ) )
				Help( ,, STR0021,, STR0107 + (cQryNJMNf)->( NJM_CODROM ) +" "+  (cQryNJMNf)->( NJM_ITEROM ), 1, 0) //'HELP'###"Informe o campo TES na aba -Comercialização- do Romaneio "
				RestArea( aAreaAtu )
				//Return( Nil )
				Return( .f. )  // A lRetorno ira retornar .t. ou .f. aqui nao posso retornar nil tenho q padronizar
			EndIf	

			/*Verifica lote*/
			IF !fVerifLote((cQryNJMNf)->( NJM_CODROM ),(cQryNJMNf)->( NJM_ITEROM ))
				Help( ,, STR0021,, STR0210, 1, 0) //"Ajuda"#"Romaneio não confirmado!"
				RestArea( aAreaAtu )				
				RETURN( .F. )
			ENDIF		


			(cQryNJMNf)->( dbSkip() )
		Enddo
		(cQryNJMNf)->( dbCloseArea( ) )

		If Len( aChvNJM ) > 0
			For nX := 1 to Len( aChvNJM )	

				dbSelectArea( "NJM" )
				dbSetOrder( 1 )
				IF dbSeek( aChvNJM[ nX ] )
					IF ! NJM->NJM_STAFIS  = '1' // Indica que Item já Possui fiscal
						LOOP
					EndIF

					If NJM->( NJM_TIPO ) $ "3|5|7|9" // Se for romaneio de ENTRADA

						//////////////////////////////
						// Gera Nota Fiscal de Entrada
						//////////////////////////////

						MsgRun( STR0049, STR0050 , {|| lRetorno := OGX009A( ) } ) //"Gerando Documento de Entrada......"###"Movimentando"

						If !lRetorno
							cMsgErro += Chr(13) + STR0097 + NJM->( NJM_CODROM ) +" "+  NJM->( NJM_ITEROM ) //"Não foi possível gerar o Documento de Entrada para o Romaneio "
							lRetorno := .F.
							Exit
						EndIf
						If NJM->NJM_TIPO = '3' //Entrada para depósito
							MsgRun( STR0115, STR0050 , {|| lRetArm := OGX262NF() } ) //"Calculando Serviços de Armazenagem......"###"Movimentando"
							If !lRetArm	
								cMsgErro += Chr(13) + STR0167 + NJM->( NJM_CODROM ) +" "+  NJM->( NJM_ITEROM ) //"Não foi calculado serviço de armazenagem para o romaneio "
							EndIf
						EndIf

					Else // Senão, se for romaneio de SAIDA

						If cPaisLoc == "PAR" .And. !(NJM->NJM_TIPO $ "6|8")

							MsgRun( STR0328	, STR0329 , {|| lRetorno := OGX008PAR( ) } ) //"Gerando Remito... "###"Movimentando"

							If !lRetorno
								cMsgErro += Chr(13) + STR0330 + NJM->NJM_CODROM +" "+  NJM->NJM_ITEROM //"Não foi possível gerar o Remito para o Romaneio "
								lRetorno := .F.
								Exit
							EndIf

						Else
							//////////////////////////////
							// Gera Pedido de Venda	
							//////////////////////////////
							If Empty( AllTrim( NJM->( NJM_PEDIDO ) ) )

								MsgRun( STR0048, STR0050 , {|| lRetorno := OGX008A( ) } ) //"Gerando Pedido de Venda..."###"Movimentando"

								If !lRetorno
									cMsgErro += Chr(13) + STR0098 + NJM->( NJM_CODROM ) +" "+  NJM->( NJM_ITEROM ) //"Não foi possível gerar o Pedido de Venda para o Romaneio "
									lRetorno := .F.
									Exit
								EndIf
							EndIf

							cSerie := NJM->( NJM_DOCSER )

							If NJM->( NJM_TPFORM ) == "1" .and. Empty(cSerie)		// 1=Sim (form. próprio)
								//Busca serie de nota de Saida 	*Parametro*
								cSerie	:= SuperGetMV("MV_OGASERS",," ")
							EndIf

							//////////////////////////////
							// Gera Nota Fiscal de Saída	
							//////////////////////////////
							SC5->( dbSetOrder( 1 ) )
							If SC5->( dbSeek( xFilial( "SC5" ) + NJM->( NJM_PEDIDO ) ) )

								DbSelectArea( "SF2" )
								DbSetOrder( 1 ) //F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
								If ! DbSeek( xFilial( "SF2" ) + SC5->( C5_NOTA ) + SC5->( C5_SERIE ) + SC5->( C5_CLIENTE ) + SC5->( C5_LOJACLI ) )

									MsgRun( "Gerando NF de Saida..."	, "Romaneio" 	, {|| aRet := AgrGeraNFS( NJM->( NJM_PEDIDO ), cSerie ) } )

									If Len( aRet ) == 0
										cMsgErro += Chr(13) + STR0099 + NJM->( NJM_CODROM ) +" "+  NJM->( NJM_ITEROM ) //"Não foi possível gerar o Documento de Saída para o Romaneio "
										lRetorno := .F.
										Exit
									EndIf
									If NJM->NJM_TIPO = '6' //Devolução de Depósito 
										MsgRun( STR0115, STR0050 , {|| lRetArm := OGX262NF() } ) //"Calculando Serviços de Armazenagem......"###"Movimentando"	
										If !lRetArm	
											cMsgErro += Chr(13) + STR0167 + NJM->( NJM_CODROM ) +" "+  NJM->( NJM_ITEROM ) //"Não foi calculado serviço de armazenagem para o romaneio "
										EndIf
									EndIf
								EndIf

							EndIf
						EndIf
					EndIf

				EndIf

			Next nX		

			//////////////////////////////
			// Consistências da rotina
			//////////////////////////////
			If lRetorno

				// Verifica se o romaneio realmente possui os documentos fiscais relacionados. Caso não, ajusta os status do romaneio (auto-healing).
				fTemFiscal( NJJ->( NJJ_CODROM ) )

				// Função para auto-healing (auto-cura) do romaneio: ajusta o romaneio que já tenha NF gerada, mas não está com status fiscal = 2
				fAjustaFiscal( NJJ->( NJJ_CODROM ) )

				// Função para auto-healing (auto-cura) do romaneio: ajusta o romaneio que já tenha NF gerada, mas não está com a chave da nota.
				//fAjusDcFis()
			Else
				Help( ,, STR0021,, cMsgErro, 1, 0) //'HELP'###
			EndIf		
		EndIf

		RestArea( aAreaAtu )
	EndIf


	//Função para gerar romaneio quando for entidade propria
	If lRetorno .AND. !Empty(AllTrim(Posicione("NJ0",1,FWxFilial("NJ0")+NJJ->(NJJ_CODENT)+NJJ->(NJJ_LOJENT),"NJ0_CODCRP")))		
		cFilEnt := Posicione("NJ0",1,FWxFilial("NJ0")+NJJ->(NJJ_CODENT)+NJJ->(NJJ_LOJENT),"NJ0_CODCRP")
		//Envia código do Romaneio e falso [para não realizar comit]
		lRetorno := OGA250GERO(.T., cFilEnt)
	EndIf

	//Chamada para o OGA250B
	If __lLib1221 .and. lRetorno 
		lRetorno := MOVIESTQ()
	EndIf

Return( lRetorno )

/** {Protheus.doc} fTemFiscal
Verifica se o romaneio realmente possui os documentos fiscais relacionados. Caso não, ajusta os status do romaneio (auto-healing).

@param: 	pcCodRom - Código do romaneio
@return:	lTemFiscal = .T. romaneio tem fiscal / .F. romaneio não tem fiscal
@author: 	Marlon Richard Trettin
@since: 	24/03/2015
@Uso: 		SIGAAGR
*/
Static Function fTemFiscal( pcCodRom )
	Local lTemFiscal 	:= .F.
	Local aAreaAtu  	:= GetArea()
	Local cQryNJM		:= GetNextAlias() 
	Local aCliFor		:= {}
	Local cTipoNF		:= ""
	Local cCliFor		:= ""
	Local cLoja 		:= ""

	// Verifica se para todos os registros de NJM_STAFIS = 2 há realmente um documento fiscal relacionado
	BeginSql Alias cQryNJM
		Select NJM_CODROM, NJM_TIPO, NJM_DOCNUM, NJM_DOCSER, NJM_CODENT, NJM_LOJENT, NJM_TES, NJM_QTDFIS, NJM_PEDIDO, R_E_C_N_O_ AS NJM_RECNO
		From %table:NJM% NJM
		Where NJM.NJM_FILIAL = %xFilial:NJM% 
		And NJM.NJM_CODROM = %Exp:pcCodRom%
		And NJM.NJM_STAFIS = %Exp:"2"%		  
		And NJM.%NotDel%
	EndSql
	dbGoTop()
	// Se achou algum NJM_STAFIS == "2"
	If !(cQryNJM)->( Eof() )

		While !(cQryNJM)->( Eof() )

			//Retorna o Cliente ou Fornecedor, conforme o tipo do movimento do romaneio
			aCliFor := OGA250ClFr( (cQryNJM)->( NJM_CODENT ), (cQryNJM)->( NJM_LOJENT ), (cQryNJM)->( NJM_TES ), (cQryNJM)->( NJM_TIPO ), (cQryNJM)->( NJM_QTDFIS ) )
			cTipoNF	:= aCliFor[ 1 ]
			cCliFor	:= aCliFor[ 2 ]
			cLoja 	:= aCliFor[ 3 ]

			If (cQryNJM)->( NJM_TIPO ) $ "3|5|7|9" // Se for romaneio de ENTRADA

				DbSelectArea( "SF1" )
				DbSetOrder( 1 ) //F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
				If ! DbSeek( xFilial( "SF1" ) + (cQryNJM)->( NJM_DOCNUM ) + (cQryNJM)->( NJM_DOCSER ) + cCliFor + cLoja )

					// Reabre o romaneio de entrada que não possui documento fiscal relacionado
					OGX145Reabre( xFilial( "NJM" ), pcCodRom, (cQryNJM)->( NJM_DOCSER ), (cQryNJM)->( NJM_DOCNUM ) )

				Else
					lTemFiscal := .T.
				EndIf

			Else	// Se for romaneio de SAIDA

				If cPaisLoc <> "PAR"
					DbSelectArea( "SC5" )
					DbSetOrder( 1 ) //C5_FILIAL+C5_NUM
					If DbSeek( xFilial( "SC5" ) + (cQryNJM)->( NJM_PEDIDO ) )

						DbSelectArea( "SF2" )
						DbSetOrder( 1 ) //F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
						If ! DbSeek( xFilial( "SF2" ) + SC5->( C5_NOTA ) + SC5->( C5_SERIE ) + SC5->( C5_CLIENTE ) + SC5->( C5_LOJACLI ) )

							// Reabre o romaneio de saída que não possui documento fiscal relacionado
							OGX165Reabre( xFilial( "NJM" ), pcCodRom, (cQryNJM)->( NJM_RECNO ), (cQryNJM)->( NJM_PEDIDO ) )

						Else
							lTemFiscal := .T.
						EndIf

					Else // Se não achou pedido de venda
						DbSelectArea( "SF2" )
						DbSetOrder( 1 ) //F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
						If ! DbSeek( xFilial( "SF2" ) + SC5->( C5_NOTA ) + SC5->( C5_SERIE ) + SC5->( C5_CLIENTE ) + SC5->( C5_LOJACLI ) )

							// Reabre o romaneio de saída que não possui documento fiscal relacionado
							OGX165Reabre( xFilial( "NJM" ), pcCodRom, (cQryNJM)->( NJM_RECNO ), (cQryNJM)->( NJM_PEDIDO ) )
						Else
							lTemFiscal := .T.
						EndIf
						// Reabre o romaneio de saída que não possui documento fiscal relacionado
						OGX165Reabre( xFilial( "NJM" ), pcCodRom, (cQryNJM)->( NJM_RECNO ), "" )

					EndIf
				Else //Para localização Paraguai, não é gerado pedido de venda
					DbSelectArea( "SF2" )
					DbSetOrder( 1 ) //F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
					If ! DbSeek( xFilial( "SF2" ) + (cQryNJM)->( NJM_DOCNUM ) + (cQryNJM)->( NJM_DOCSER ) + cCliFor + cLoja )

						// Reabre o romaneio de saída que não possui documento fiscal relacionado
						OGX165Reabre( xFilial( "NJM" ), pcCodRom, (cQryNJM)->( NJM_RECNO ), (cQryNJM)->( NJM_PEDIDO ) )

					Else
						lTemFiscal := .T.
					EndIf	

				EndIf

			EndIf	

			(cQryNJM)->( DbSkip() )
		EndDo				

		NJJ->( DbSetOrder( 1 ) )
		If NJJ->( DbSeek( xFilial( "NJJ" ) + pcCodRom ) )
			If lTemFiscal		// Se TEM fiscal

				// Atualiza o registro de NJJ com o primeiro de NJM
				OGX140AtNJJ( xFilial( "NJJ" ), pcCodRom )

			Else				// Senão, NÃO tem fiscal
				If RecLock( "NJJ", .f. )
					NJJ->( NJJ_STATUS ) := iIf( NJJ->( NJJ_STATUS )=="3", "2", NJJ->( NJJ_STATUS ) ) //0=Pendente;1=Completo;2=Atualizado;3=Confirmado;4=Cancelado
					NJJ->( NJJ_STAFIS ) := "1" //1=Sem Fiscal;2=Com Fiscal;3=Gerencial
					NJJ->( msUnLock() )
				EndIf
			EndIf
		EndIf

	Else // Se não achou nenhum NJM_STAFIS = "2" (ou seja, NÃO tem fiscal )

		NJJ->( DbSetOrder( 1 ) )
		If NJJ->( DbSeek( xFilial( "NJJ" ) + pcCodRom ) )
			If NJJ->( NJJ_STAFIS ) == "2" // Se NJJ_STAFIS="2" (Com Fiscal)
				If RecLock( "NJJ", .f. )				
					NJJ->( NJJ_STATUS ) := iIf( NJJ->( NJJ_STATUS )=="3", "2", NJJ->( NJJ_STATUS ) ) //0=Pendente;1=Completo;2=Atualizado;3=Confirmado;4=Cancelado
					NJJ->( NJJ_STAFIS ) := "1" //1=Sem Fiscal;2=Com Fiscal;3=Gerencial
					NJJ->( msUnLock() )
				EndIf 
			ElseIf	NJJ->( NJJ_STAFIS ) == "1" .And. NJJ->( NJJ_STATUS )=="3" // Se NJJ_STAFIS="1" (Sem Fiscal) e NJJ_STATUS="3" (Confirmado)
				If RecLock( "NJJ", .f. )				
					NJJ->( NJJ_STATUS ) := "2" //0=Pendente;1=Completo;2=Atualizado;3=Confirmado;4=Cancelado
					NJJ->( msUnLock() )
				EndIf
			EndIf
		EndIf

	EndIf
	(cQryNJM)->( dbCloseArea( ) )

	RestArea( aAreaAtu )
Return( lTemFiscal )

/** {Protheus.doc} fAjustaFiscal
Função para auto-healing (auto-cura) do romaneio: ajusta o romaneio que já tenha NF gerada, mas não está com status fiscal = 2

@param:     pcCodRom - Código do romaneio
@return:    .T. se foi tudo OK / .F. se houver algum erro de divergência entre NF e Romaneio
@author:    Marlon Richard Trettin
@since:     24/03/2015
@Uso:             SIGAAGR
*/
Static Function fAjustaFiscal( pcCodRom )
	Local aAreaAtu    := GetArea()
	Local cQryNJM     := GetNextAlias() 
	Local cQrySF1     := ""
	Local cQrySF1b    := ""
	Local cQrySC6     := ""
	Local cQrySD2     := ""
	Local aRetClFr    := {}
	Local cCliFor     := ""
	Local cLoja       := ""
	Local cTipoNF     := ""

	// Verifica se há registros de NJM_STAFIS = 1 com documento fiscal relacionado, porém não relacionado na tabela do romaneio
	BeginSql Alias cQryNJM
		Select NJM_CODROM, NJM_ITEROM, NJM_TIPO, NJM_CODCTR, NJM_CODPRO, NJM_CODSAF, NJM_DOCNUM, NJM_DOCSER, 
		NJM_CODENT, NJM_LOJENT, NJM_TES, NJM_QTDFIS, NJM_PEDIDO, R_E_C_N_O_ AS NJM_RECNO
		From %table:NJM% NJM
		Where NJM.NJM_FILIAL = %xFilial:NJM% 
		And NJM.NJM_CODROM = %Exp:pcCodRom%
		And NJM.NJM_STAFIS = %Exp:"1"%          
		And NJM.%NotDel%
	EndSql

	(cQryNJM)->( dbGoTop() )
	If !(cQryNJM)->( Eof() )

		While !(cQryNJM)->( Eof() )

			If (cQryNJM)->( NJM_TIPO ) $ "3|5|7|9" // Se for romaneio de ENTRADA

				cQrySF1 := GetNextAlias()

				// Verifica se tem nota fiscal emitida para o romaneio / item do romaneio
				BeginSql Alias cQrySF1
					Select Distinct SF1.R_E_C_N_O_ as F1_RECNO 
					From %table:SD1% SD1
					Inner Join %table:SF1% SF1
					on SF1.F1_FILIAL  = SD1.D1_FILIAL 
					And SF1.F1_DOC     = SD1.D1_DOC
					And SF1.F1_SERIE   = SD1.D1_SERIE
					And SF1.F1_FORNECE = SD1.D1_FORNECE
					And SF1.F1_LOJA    = SD1.D1_LOJA
					And SF1.F1_TIPO    = SD1.D1_TIPO
					And SF1.%NotDel%
					Where SD1.D1_FILIAL  = %xFilial:SD1% 
					And SD1.D1_CODROM  = %Exp:(cQryNJM)->( NJM_CODROM )%
					And SD1.D1_ITEROM  = %Exp:(cQryNJM)->( NJM_ITEROM )%
					And SD1.D1_CTROG   = %Exp:(cQryNJM)->( NJM_CODCTR )%
					And SD1.%NotDel%
				EndSql
				(cQrySF1)->( dbGoTop() )
				If !(cQrySF1)->( Eof() )

					DbSelectArea( "SF1" )
					DbGoTo( (cQrySF1)->( F1_RECNO ) )

					// Chama a função OGX140, com a tabela SF1 posicionada, para fazer as gravações inerentes ao romaneio de entrada
					OGX140( .T. )

				Else  // Se não achou

					//Retorna o Cliente ou Fornecedor, conforme o tipo do movimento do romaneio
					aRetClFr    := OGA250ClFr( (cQryNJM)->( NJM_CODENT ), (cQryNJM)->( NJM_LOJENT ), (cQryNJM)->( NJM_TES ), (cQryNJM)->( NJM_TIPO ), (cQryNJM)->( NJM_QTDFIS ) )
					cTipoNF     := aRetClFr[ 1 ]
					cCliFor     := aRetClFr[ 2 ]
					cLoja       := aRetClFr[ 3 ]

					// Verifica se encontra a Nota pelo número da NF informada no Romaneio
					cQrySF1b := GetNextAlias()
					BeginSql Alias cQrySF1b
						Select SF1.R_E_C_N_O_ as F1_RECNO 
						,SD1.R_E_C_N_O_ as D1_RECNO
						From %table:SD1% SD1
						Inner Join %table:SF1% SF1
						on SF1.F1_FILIAL  = SD1.D1_FILIAL 
						And SF1.F1_DOC     = SD1.D1_DOC
						And SF1.F1_SERIE   = SD1.D1_SERIE
						And SF1.F1_FORNECE = SD1.D1_FORNECE
						And SF1.F1_LOJA    = SD1.D1_LOJA
						And SF1.F1_TIPO    = SD1.D1_TIPO
						And SF1.%NotDel%
						Where SD1.D1_FILIAL  = %xFilial:SD1% 
						And SD1.D1_DOC     = %Exp:(cQryNJM)->( NJM_DOCNUM )%
						And SD1.D1_SERIE   = %Exp:(cQryNJM)->( NJM_DOCSER )%
						And SD1.D1_FORNECE = %Exp:cCLiFor%
						And SD1.D1_LOJA    = %Exp:cLoja%
						And SD1.D1_TIPO    = %Exp:cTipoNF%
						And SD1.D1_DOC     != " "
						And SD1.%NotDel%
					EndSql

					(cQrySF1b)->( dbGoTop() )
					If !(cQrySF1b)->( Eof() )

						DbSelectArea( "SD1" )
						DbGoTo( (cQrySF1b)->( D1_RECNO ) )

						// Verifica se a quantidade da NF fecha com a quantidade do Romaneio
						If SD1->( D1_QUANT ) <> (cQryNJM)->( NJM_QTDFIS )
							Help( ,, STR0021,, STR0139 + Chr(13) + STR0140 + Chr(10) + Chr(13) + ; //'HELP'###"Não foi possível associar Romaneio à Nota Fiscal já gerada, informada no Romaneio."###"Quantidade Fiscal do Romaneio difere da Quantidade da NF."###
							STR0014 + ": " + pcCodRom + " ; " + STR0141 +": " + Transform( NJJ->( NJJ_QTDFIS ), PesqPict( "NJJ", "NJJ_QTDFIS" ) ) + Chr(10) + Chr(13) + ; //"Romaneio":### ; "Qtde. Fiscal":
							STR0136 + ": " + (cQryNJM)->( NJM_DOCNUM ) + "/" +(cQryNJM)->( NJM_DOCSER ) + " ; " + STR0141 +": " + Transform( SD1->( D1_QUANT ), PesqPict( "SD1", "D1_QUANT" ) ) ; //"Docto. Fiscal":####/### ; ""Qtde. Fiscal":
							, 1, 0) 
							(cQrySF1b)->( dbCloseArea( ) )
							(cQrySF1)->( dbCloseArea( ) )
							RestArea( aAreaAtu )
							Return( .F. )
						EndIf

						// Verifica se o Produto do Romaneio é o mesmo da NF
						If SD1->( D1_COD ) <> (cQryNJM)->( NJM_CODPRO )
							Help( ,, STR0021,, STR0139 + Chr(13) + STR0142 + Chr(10) + Chr(13) + ; //'HELP'###"Não foi possível associar Romaneio à Nota Fiscal já gerada, informada no Romaneio."###"Produto do Romaneio difere do Produto da NF."###
							STR0014 + ": " + pcCodRom + " ; " + STR0143 +": " + (cQryNJM)->( NJM_CODPRO ) + Chr(10) + Chr(13) + ; //"Romaneio":### ; "Produto":
							STR0136 + ": " + (cQryNJM)->( NJM_DOCNUM ) + "/" +(cQryNJM)->( NJM_DOCSER ) + " ; " + STR0143 +": " + SD1->( D1_COD ) ; //"Docto. Fiscal":####/### ; "Produto":
							, 1, 0) 
							(cQrySF1b)->( dbCloseArea( ) )
							(cQrySF1)->( dbCloseArea( ) )
							Return( .F. )
						EndIf

						// Verifica NF informada não pertence a outro romaneio
						If ! Empty( SD1->( D1_CODROM ) )
							DbSelectArea( "NJJ" )
							DbSetOrder( 1 )
							If DbSeek( xFilial( "NJJ" ) + SD1->( D1_CODROM ) )
								If NJJ->( NJJ_STATUS ) $ "2|3" 	// 2=Atualizado; 3=Confirmado
									Help( ,, STR0021,, STR0139 + Chr(13) + STR0142 + Chr(10) + Chr(13) + ; 	//"HELP"###"Não foi possível associar Romaneio à Nota Fiscal já gerada, informada no Romaneio."###"NF informada já está associada a outro romaneio"###
									STR0014 + ": " + SD1->( D1_CODROM ), 1, 0) 						 	//"Romaneio"
									(cQrySF1b)->( dbCloseArea( ) )
									(cQrySF1)->( dbCloseArea( ) )
									Return( .F. )
								EndIf
							EndIf
						EndIf

						// Associa o romaneio à SD1 
						If RecLock( "SD1", .F. )
							SD1->( D1_CTROG )       := (cQryNJM)->( NJM_CODCTR )
							SD1->( D1_CODSAF )      := (cQryNJM)->( NJM_CODSAF )
							SD1->( D1_CODROM )      := (cQryNJM)->( NJM_CODROM )
							SD1->( D1_ITEROM )      := (cQryNJM)->( NJM_ITEROM )
							SD1->( MsUnLock() )
						EndIf

						DbSelectArea( "SF1" )
						DbGoTo( (cQrySF1b)->( F1_RECNO ) )

						// Associa o romaneio à SF1
						If RecLock( "SF1", .F. )
							SF1->( F1_CODROM )      := NJJ->( NJJ_CODROM )
							SF1->( MsUnLock() )
						EndIf

						// Chama a função OGX140, com a tabela SF1 posicionada, para fazer as gravações inerentes ao romaneio de entrada
						OGX140( .T. )

					EndIf
					(cQrySF1b)->( dbCloseArea( ) )

				EndIf
				(cQrySF1)->( dbCloseArea( ) )

			Else  // Se for romaneio de SAIDA

				DbSelectArea( "SC5" )
				DbSetOrder( 1 ) //C5_FILIAL+C5_NUM
				If DbSeek( xFilial( "SC5" ) + (cQryNJM)->( NJM_PEDIDO ) )

					// Se C5_CODROM está vazio, quer dizer que a NF foi gerada antes do romaneio
					If Empty( SC5->( C5_CODROM ) )

						// Associa Romaneio ao PV
						If RecLock( "SC5", .F. )
							SC5->( C5_CODROM )      := (cQryNJM)->( NJM_CODROM )
							SC5->( MsUnLock() )
						EndIf

						// Associa Romaneio ao Item do PV
						cQrySC6 := GetNextAlias()
						BeginSql Alias cQrySC6
							Select SC6.R_E_C_N_O_ as C6_RECNO 
							From %table:SC6% SC6
							Where SC6.C6_FILIAL  = %xFilial:SC6% 
							And SC6.C6_NUM     = %Exp:(cQryNJM)->( NJM_PEDIDO )%
							And SC6.C6_PRODUTO = %Exp:(cQryNJM)->( NJM_CODPRO )%
							And SC6.C6_QTDVEN  = %Exp:(cQryNJM)->( NJM_QTDFIS )%
							And SC6.%NotDel%
						EndSql
						(cQrySC6)->( dbGoTop() )
						If !(cQrySC6)->( Eof() )
							DbSelectArea( "SC6" )
							DbGoTo( (cQrySC6)->( C6_RECNO ) )
							If RecLock( "SC6", .F. )
								SC6->( C6_CTROG )       := (cQryNJM)->( NJM_CODCTR )
								SC6->( C6_CODSAF )      := (cQryNJM)->( NJM_CODSAF )
								SC6->( C6_CODROM )      := (cQryNJM)->( NJM_CODROM )
								SC6->( C6_ITEROM )      := (cQryNJM)->( NJM_ITEROM )
								SC6->( MsUnLock() )
							EndIf
						EndIf 
						(cQrySC6)->( dbCloseArea() )

					EndIf

					DbSelectArea( "SF2" )
					DbSetOrder( 1 ) //F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
					If DbSeek( xFilial( "SF2" ) + SC5->( C5_NOTA ) + SC5->( C5_SERIE ) + SC5->( C5_CLIENTE ) + SC5->( C5_LOJACLI ) )

						// Chama a função OGX155, com a tabela SF2 posicionada, para fazer as gravações inerentes ao romaneio de saída
						OGX155() 

					EndIf

				Else // Se não encontrou pedido de venda, pode ser NF de saída inserida pelos Livros Fiscais, 
					// então verifica se a NF foi associada a um romaneio simbólico

					// Procura o item da NF de saída
					cQrySD2 := GetNextAlias()
					BeginSql Alias cQrySD2
						Select SD2.R_E_C_N_O_ as D2_RECNO 
						From %table:SD2% SD2
						Where SD2.D2_FILIAL  = %xFilial:SD2% 
						And SD2.D2_CTROG   = %Exp:(cQryNJM)->( NJM_CODCTR )%
						And SD2.D2_COD     = %Exp:(cQryNJM)->( NJM_CODPRO )%
						And SD2.D2_CODROM  = %Exp:(cQryNJM)->( NJM_CODROM )%
						And SD2.D2_ITEROM  = %Exp:(cQryNJM)->( NJM_ITEROM )%
						And SD2.%NotDel%
					EndSql
					(cQrySD2)->( dbGoTop() )
					If !(cQrySD2)->( Eof() )
						DbSelectArea( "SD2" )
						DbGoTo( (cQrySD2)->( D2_RECNO ) )

						// Garante a existência da SF2
						DbSelectArea( "SF2" )
						DbSetOrder( 1 ) //F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
						If DbSeek( xFilial( "SF2" ) + SD2->( D2_DOC ) + SD2->( D2_SERIE ) + SD2->( D2_CLIENTE ) + SD2->( D2_LOJA ) )

							// Atualiza o item do romaneio (NJM)
							DbSelectArea( "NJM" )
							DbGoTo( (cQryNJM)->( NJM_RECNO ) )
							If RecLock( "NJM", .f. )
								NJM->( NJM_DOCSER ) := SF2->( F2_SERIE   )
								NJM->( NJM_DOCNUM ) := SF2->( F2_DOC     )
								NJM->( NJM_DOCEMI ) := SF2->( F2_EMISSAO )
								NJM->( NJM_DOCESP ) := SF2->( F2_ESPECIE )
								NJM->( NJM_CHVNFE ) := SF2->( F2_CHVNFE )
								NJM->( NJM_STAFIS ) := "2"
								NJM->( NJM_DTRANS ) := dDatabase
								NJM->( msUnLock() )
							EndIf

							// Atualiza o registro de NJJ com o primeiro de NJM
							OGX140AtNJJ( xFilial( "NJJ" ), pcCodRom )

						EndIf
					EndIf
					(cQrySD2)->( dbCloseArea() )

				EndIf
			EndIf

			(cQryNJM)->( DbSkip() )
		EndDo                   

	Else // Se não achou nenhum NJM_STAFIS = "1" (ou seja, TEM fiscal )

		// Para garantir, atualiza o registro de NJJ com o primeiro de NJM
		OGX140AtNJJ( NJJ->( NJJ_FILIAL ), pcCodRom )

	EndIf
	(cQryNJM)->( dbCloseArea() )

	RestArea( aAreaAtu )
Return( .T. )


/** {Protheus.doc} OGA250ATUF
Rotina para atualização dos valores financeiros provisorios do contrato

@param: 	Nil
@author: 	Vitor Alexandre de Barba
@since: 	08/11/2014
@Uso: 		OG - Originação de Grãos
*/
Function OGA250ATUF(cCodCtr, nQuant, cTipo)
	Local nSldAD	:= 0
	Local nVlrUni := 0

	NJR->( dbSetOrder( 1 ) )
	NJR->( dbSeek( FWxFilial( "NJR" ) + cCodCtr ) )

	nVlrUni := IIf( NJR->( NJR_MOEDA ) != 1, xMoeda( NJR->( NJR_VLRUNI ), NJR->NJR_MOEDA, 1, dDataBase ), NJR->( NJR_VLRUNI ) )

	nSldAD := xMoeda(((nQuant * nVlrUni) / AGRX001( NJR->NJR_UMPRC , NJR->NJR_UM1PRO ,1)), 1, NJR->( NJR_MOEDA ), dDataBase ) 

	NJ0->( dbSetORder( 1 ) )
	NJ0->( dbSeek( FWxFilial( "NJ0" ) + NJR->( NJR_CODENT ) + NJR->( NJR_LOJENT ) ) )

	If NJR->( NJR_TIPO ) = "1"

		BeginSql Alias "QrySE2"
			Select
			SE2.*
			From
			%table:SE2% SE2
			Where
			SE2.E2_FILIAL = %xFilial:SE2% And
			SE2.E2_PREFIXO = 'CTR' And
			SE2.E2_NUM = %Exp:NJR->( NJR_CODCTR )% And
			SE2.E2_TIPO = 'PR' And
			SE2.E2_FORNECE = %Exp:NJ0->( NJ0_CODFOR )% And
			SE2.E2_LOJA = %Exp:NJ0->( NJ0_LOJFOR )% And
			SE2.%NotDel%
			Order By
			SE2.E2_PARCELA
		EndSql

		//Lógica de Baixa de Saldo e Eliminação de Título - Contas a Pagar
		While .Not. QrySE2->( Eof() ) .And. nSldAD > 0

			SE2->( dbSetOrder( 1 ) )
			SE2->( dbGoto( QrySE2->( R_E_C_N_O_ ) ) )

			IF cTipo == "1"	//aditamento		    
				SE2->( RecLock( "SE2", .f. ) )
				SE2->( E2_VALOR ) += nSldAD 
				SE2->( E2_SALDO ) += nSldAD 
				SE2->( msUnlock() )

				nSldAD := 0 
			Else 
				If SE2->( E2_VALOR ) > nSldAD

					SE2->( RecLock( "SE2", .f. ) )
					SE2->( E2_VALOR ) -= nSldAD 
					SE2->( E2_SALDO ) -= nSldAD 
					SE2->( msUnlock() )

					nSldAD := 0
				Else
					nSldAD -= SE2->( E2_VALOR )

					SE2->( RecLock( "SE2", .f. ) )
					SE2->( dbDelete() )
					SE2->( msUnlock() )

				EndIf
			Endif	
			QrySE2->( dbSkip() )
		EndDo
		QrySE2->( dbCloseArea( ) )
	EndIf

	If NJR->( NJR_TIPO ) = "2"
		BeginSql Alias "QrySE1"
			Select
			SE1.*
			From
			%table:SE1% SE1
			Where
			SE1.E1_FILIAL = %xFilial:SE1% And
			SE1.E1_PREFIXO = 'CTR' And
			SE1.E1_NUM = %Exp:NJR->( NJR_CODCTR )% And
			SE1.E1_TIPO = 'PR' And
			SE1.E1_CLIENTE = %Exp:NJ0->( NJ0_CODCLI )% And
			SE1.E1_LOJA = %Exp:NJ0->( NJ0_LOJCLI )% And
			SE1.%NotDel%
			Order By
			SE1.E1_PARCELA
		EndSql

		//Lógica de Baixa de Saldo e Eliminação de Título - Contas a Receber
		While .Not. QrySE1->( Eof() ) .And. nSldAD > 0

			SE1->( dbSetOrder( 1 ) )
			SE1->( dbGoto( QrySE1->( R_E_C_N_O_ ) ) )

			If SE1->( E1_VALOR ) > nSldAD
				SE1->( RecLock( "SE1", .f. ) )
				SE1->( E1_VALOR ) -= nSldAD * IIf( cTipo == "2", 1, -1 )
				SE1->( E1_SALDO ) -= nSldAD * IIf( cTipo == "2", 1, -1 )
				SE1->( msUnlock() )

				nSldAD := 0
			Else
				nSldAD -= SE1->( E1_VALOR )

				SE1->( RecLock( "SE1", .f. ) )
				SE1->( dbDelete() )
				SE1->( msUnlock() )
			EndIf

			QrySE1->( dbSkip() )
		EndDo
		QrySE1->( dbCloseArea( ) )
	EndIf

Return( Nil )

/** {Protheus.doc} OGA250REA
Rotina para estorno do fechamento do romaneio

@param: 	cAlias - Tabela do Romaneio
@param: 	nReg - Registro para atualizacao
@param: 	nAcao - Tipo de atualizacao
@param: 	lAuto - Se automatica para nao exibir mensagens
@return:	Nil
@author: 	Vitor Alexandre de Barba
@since: 	24/10/2014
@Uso: 		OGA250 - Romaneio
*/
Function OGA250REA( cAlias, nReg, nOpcao )
	Local aAreaAtu  	:= GetArea()

	If NJJ->( NJJ_STATUS ) $ "0|1" //0=Pendente; 1=Completo
		Help( ,, STR0021,, STR0051, 1, 0) //'HELP'###"Somente romaneios com status de -Atualizado- e Status Fiscal diferente de Com Fiscal podem ser -Reabertos-."
		Return( Nil )
	EndIf

	If fNJMStaFis("GRID") == "2"
		Help( ,, STR0021,, STR0051, 1, 0) //'HELP'###"Somente romaneios com status de -Atualizado- e Status Financeiro diferente de Com Fiscal podem ser -Reabertos-."
		Return( Nil )
	EndIf	

	If AGRGRAVAHIS(STR0052,"NJJ",NJJ->NJJ_FILIAL+NJJ->NJJ_CODROM,"B") = 1		//"Tem certeza que deseja reabrir este romaneio?"
		// Reabre o romaneio
		If ReabreNJJ()
			MsgInfo(STR0160, STR0161)
		EndIf
	EndIf

	RestArea( aAreaAtu )
Return( Nil )


/** {Protheus.doc} OGA250CAN
Rotina para Cancelamento do Romaneio

@param: 	cAlias - Tabela do Romaneio
@param: 	nReg - Registro para atualizacao
@param: 	nAcao - Tipo de atualizacao
@param: 	lAuto - Se automatica para nao exibir mensagens
@return:	Nil
@author: 	Vitor Alexandre de Barba
@since: 	24/10/2014
@Uso: 		OGA250 - Romaneio
*/
Function OGA250CAN( cAlias, nReg, nOpcao )
	Local lRetorno	:= .t.
	Local aAreaAtu  	:= GetArea()


	If NJJ->( NJJ_STATUS ) == "4" // Se romaneio já cancelado (NJJ_STATUS = "4"), não permite cancelar novamente
		Help( ,, STR0021,, STR0101, 1, 0) //'HELP'###"Somente romaneios com status de -Pendente, Completo ou Atualizado (sem fiscal)- podem ser -Cancelados-."
		Return( Nil )
	EndIf

	If .Not. ( NJJ->( NJJ_STATUS ) $ "0|1" )
		If   fNJMStaFis("GRID") == "2" // Se possui Doc Fiscal, não permite cancelar
			Help( ,, STR0021,, STR0101, 1, 0) //'HELP'###"Somente romaneios com status de -Pendente, Completo ou Atualizado (sem fiscal)- podem ser -Cancelados-."
			Return( Nil )
		EndIf
	EndIf

	If AGRGRAVAHIS(STR0085,"NJJ",NJJ->NJJ_FILIAL+NJJ->NJJ_CODROM,"C") = 1	//"Tem certeza que deseja cancelar este romaneio?"	

		If  .Not. ( NJJ->( NJJ_STATUS ) $ "0|1" )
			// Reabre o romaneio
			lRetorno := ReabreNJJ()
		EndIf


		If lRetorno
			// Cancela o romaneio
			dbSelectArea( "NJJ" )
			If RecLock( "NJJ", .f. )
				NJJ->( NJJ_STATUS ) := "4" //4=Cancelado
				msUnLock()
			EndIf
			MsgInfo( STR0162, STR0163)
		EndIf
	EndIf

	RestArea( aAreaAtu )
Return( Nil )


/** {Protheus.doc} ReabreNJJ
Rotina para reabertura do romaneio: atualizações na base de dados

@return:	Nil
@author: 	Marlon Richard Trettin
@since: 	08/12/2014
@Uso: 		OGA250 - Romaneio
*/
Static Function ReabreNJJ()

	Local lRetorno := .T.
	Local aDelNJM  := {}
	Local nX 		 := 0
	Local cNumPV 	 := ""
	Local cStatus  := ""
	Local lGerencial	:= ( NJJ->NJJ_TIPENT == "1" ) // 1=Gerencial
	Local aFrdDXI := {}
	Local cCodIE := ""

	//Romaneio por Produção
	If NJJ->( NJJ_TIPO ) == "1" .and. .not. empty(NJJ->(NJJ_DOCEST)) //romaneio de produção e com documento.
		lRetorno := OGX013(.t.) //estorna os valores
		Return( lRetorno ) //encerra o processo de romaneio de produção.
	EndIf


	BEGIN TRANSACTION
		dbSelectArea( "NJM" )
		dbSetOrder( 1 )
		dbSeek( xFilial( "NJM" ) + NJJ->( NJJ_CODROM ) )
		While .Not. NJM->( Eof() ) .And. NJM->( NJM_FILIAL + NJM_CODROM ) == xFilial( "NJM" ) + NJJ->( NJJ_CODROM )

			cNumPV := NJM->( NJM_PEDIDO )

			// Se romaneio tem pedido de venda, exclui o pedido
			If !Empty( cNumPV )

				// Exclui o pedido de venda
				If AgrExcluPV( cNumPV )

					// Verifica se a exclusão do pedido foi bem sucedida
					SC5->( dbSetOrder( 1 ) ) // C5_FILIAL+C5_NUM
					If SC5->( dbSeek( xFilial( "SC5" ) + cNumPV ) )
						Help( ,, STR0021,, STR0130 + Chr(10) + Chr(13) + "[ " + cNumPV + " ]", 1, 0) //'HELP'###"Romaneio não pode ser reaberto, pois ocorreu um problema ao excluir o Pedido de Venda. Exclua o pedido de venda para poder reabrir o romaneio."
						lRetorno := .F.
						DisarmTransaction()
						Exit
					EndIf	

				Else
					Help( ,, STR0021,, STR0130 + Chr(10) + Chr(13) + "[ " + cNumPV + " ]", 1, 0) //'HELP'###"Romaneio não pode ser reaberto, pois ocorreu um problema ao excluir o Pedido de Venda. Exclua o pedido de venda para poder reabrir o romaneio."
					lRetorno := .F.
					DisarmTransaction()
					Exit
				EndIf

			EndIf

			/***********************************************************/
			//Validar a existência de cálculo de serviço
			dbSelectArea('NKG')
			dbSetOrder(2)
			dbSeek( xFilial('NKG') + NJM->NJM_CODROM + NJM->NJM_ITEROM )
			While ! NKG->( Eof() ) .And. NKG->( NKG_FILIAL + NKG_CODROM + NKG_ITEROM ) == xFilial('NKG') + NJM->( NJM_CODROM + NJM_ITEROM )

				If ! Empty( NKG->NKG_FECSER ) .Or. NKG->NKG_FECSER == '0'
					//Se o serviço já estiver vinculado a um fechamento, o romaneio não pode ser reaberto
					Help( ,, STR0021,, STR0100, 1, 0) //'HELP'###"Romaneio não pode ser reaberto pois há fechamento de cálculo de serviço relacionado"
					lRetorno := .F.
					DisarmTransaction()
					Exit
				Else
					//Se não houver serviço relacionado, o registro do calculo é excluído e a operação prossegue
					If RecLock( 'NKG', .f. )	
						NKG->( dbDelete() )
						NKG->( MsUnlock() )
					Endif
				Endif

				NKG->( dbSkip() )
			EndDo	
			/***********************************************************/

			If NJJ->( NJJ_STATUS ) <> '4' //4=Cancelado

				dbSelectArea('NJR')
				NJR->( dbSetOrder( 1 ) )
				If NJR->( dbSeek( FWxFilial( "NJR" ) + NJM->( NJM_CODCTR ) ) )

					If RecLock( "NJR", .f. )
						If NJJ->( NJJ_TIPO ) $ "1|3|5|7|9"
							NJR->( NJR_QTEFCO ) -= NJM->( NJM_QTDFCO )
							NJR->( NJR_QTEFIS ) -= NJM->( NJM_QTDFIS ) 
							NJR->( NJR_VLEFIS ) -= NJM->( NJM_VLRTOT ) 
						Else
							NJR->( NJR_QTSFCO ) -= NJM->( NJM_QTDFCO )
							NJR->( NJR_QTSFIS ) -= NJM->( NJM_QTDFIS ) 
							NJR->( NJR_VLSFIS ) -= NJM->( NJM_VLRTOT )
						EndIf
						NJR->( msUnLock() )
					EndIf

					// Atualiza qtdes do contrato
					OGX010QTDS()


					If RecLock( "NJR", .f. )
						/**********************************/
						/** Excluir reservas automáticas **/
						dbSelectArea('NJB')
						dbSetOrder(3)
						dbSeek( xFilial('NJB') + NJM->( NJM_CODROM ) + NJM->(NJM_ITEROM) )
						While ! NJB->( Eof() ) .And. NJB->( NJB_FILIAL + NJB_CODROM + NJB_ITEROM ) == xFilial('NJB') + NJM->( NJM_CODROM + NJM_ITEROM	)

							If NJB->NJB_CODCTR == NJR->NJR_CODCTR 

								If NJB->NJB_STATUS == '1'  // RESERVADO
									NJR->NJR_QTDRES := NJR->NJR_QTDRES - NJB->NJB_QTDPRO
								EndIf

								RecLock('NJB',.f.)
								NJB->( dbDelete() )
								NJB->( MsUnlock('NJB') )

							Endif	

							NJB->( dbSkip() )	
						EndDo
						/*********************************/      	
						NJR->( msUnLock() )
					EndIf

				EndIf

				// Voltar o saldo da Autorizacao
				If !Empty( NJM->NJM_CODAUT )
					dbSelectArea( "NJP" ) // Autorizacao
					dbSetOrder( 1 )
					If dbSeek( xFilial( "NJP" ) + NJM->( NJM_CODCTR ) + NJM->( NJM_CODAUT ) )

						If RecLock( "NJP", .f. )

							NJP->( NJP_QTDFCO ) -= NJM->( NJM_QTDFCO )
							NJP->( NJP_QTDFIS ) -= NJM->( NJM_QTDFIS )

						EndIf
						NJP->( msUnLock() )
					EndIf
				EndIf

				//limpa campo rateio de saida do fardinho
				If __lLib1221 .and. NJJ->( NJJ_TIPO ) == "4" .and. AGRTPALGOD(NJJ->( NJJ_CODPRO ))

					dbSelectArea( "DXI" ) 
					DXI->(dbSetOrder(6)) //FILIAL+DXI_CODROM+DXI_ITEROM	
					If DXI->(dbSeek( xFilial( "DXI" ) + NJJ->( NJJ_CODROM ) ))
						While DXI->(!Eof()) .and. DXI->( DXI_FILIAL ) = NJJ->( NJJ_FILIAL ) .AND. Alltrim(DXI->( DXI_ROMSAI )) == AllTrim(NJJ->( NJJ_CODROM )) 

							If Empty(DXI->DXI_CODINE)
								cCodIE := LocalIE(DXI->DXI_FILIAL, DXI->DXI_BLOCO, DXI->DXI_SAFRA) //BUSCA UMA IE PARA O FARDO
							Else
								cCodIE := DXI->DXI_CODINE
							EndIF

							Aadd( aFrdDXI, { ;
							cCodIE,;
							DXI->DXI_FILIAL,;
							DXI->DXI_BLOCO ,; 
							DXI->DXI_SAFRA ,;
							DXI->DXI_CODIGO,;
							DXI->DXI_PSBRUT,;
							DXI->DXI_PSLIQU,;
							0,;
							DXI->DXI_PESSAI; //peso rateio
							}) //gera array com os fardinhos para subtrair peso remetido N7Q_QTDREM

							If RecLock( "DXI", .F. )
								DXI->( DXI_PESSAI ) := 0
								DXI->( msUnLock() )
							EndIf	

							DXI->( dbSkip() )
						EndDo		
					EndIf	

					lRetorno := AtuQtdIE(aFrdDXI,1,.F.)

				EndIf

			EndIf

			IF NJM->( NJM_CODPRO ) != NJJ->( NJJ_CODPRO ) .OR. NJM->( NJM_TIPMOV ) = "2"

				aAdd( aDelNJM, NJM->( Recno() ) )

			EndIF

			If lGerencial
				If RecLock( "NJM", .f. )
					NJM->( NJM_DTRANS ) := CtoD("//")
					msUnLock()
				EndIf
			EndIf

			NJM->( dbSkip() )
		EndDo

		If lRetorno

			DbSelectArea( "NJM" )
			For nX := 1 to Len( aDelNJM )

				DbGoTo( aDelNJM[ nX ] )
				If RecLock( "NJM", .f. )
					NJM-> (dbdelete())
					msUnLock()
				EndIf

			Next nX

			If NJJ->( NJJ_TIPENT ) == "0" // Se romaneio for Fisico
				If NJJ->( NJJ_STSPES ) == "2" // Se status pesagem = '2-Segunda pesagem'
					cStatus := "1" // Então status romaneio = '1-Completo'
				Else 
					cStatus := "0" // Senão, status romaneio = '0-Pendente'
				EndIf
			Else // Senão, se romaneio não for Físico
				cStatus := "1" // Então status romaneio = '1-Completo'
			EndIf

			dbSelectArea( "NJJ" )
			If RecLock( "NJJ", .f. )
				//			NJJ->( NJJ_OBS    ) := cObs
				NJJ->( NJJ_STATUS ) := cStatus
				//			NJJ->( NJJ_LIBQLD ) := cStsQld
				If lGerencial
					NJJ->( NJJ_DTRANS ) := CtoD("//")
				EndIf
				msUnLock()
			EndIf
			If AGRColPos('NJR_TPEXC')  //12.1.17 projeto SJC - dicionario diferencial de outubro aplicado
				ChecarNNW(NJJ->( NJJ_CODCTR ),NJJ->( NJJ_CODROM ))
			EndIf
		Else
			DisarmTransaction()
		EndIf

	END TRANSACTION

Return( lRetorno ) 


/** {Protheus.doc} OGA250ACTR

//**   X3_VALID->NJJ_TIPO  **\\

@param: 	Nil
@return:	lRetorno - verdadeiro ou falso
@author: 	Ana Laura Olegini
@since: 	15/07/2014
@Uso: 		OGA250 - Romaneio
*/
Function OGA250ACTR()
	Local lRetorno		:= .T.
	Local nLinha		:= 0
	Local nX      		:= 0
	Local cCtrBnc     	:= Space(TAMSX3("NJM_CODCTR")[1])
	Local cDtrBnc     	:= Space(TAMSX3("NJR_DESCRI")[1])
	Local oModel		:= FwModelActive()
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )
	Local oNJM			:= oModel:GetModel( "NJMUNICO" )
	Local nOperation	:= oModel:GetOperation()

	//*4=Alteracao
	If nOperation = 4
		//Se o tipo que ja existe for ENTRADA - entra
		If NJJ->( NJJ_TIPO ) $ "1|3|5|7|9"

			//Se o tipo informado em tela for SAIDA - não valida
			If oNJJ:GetValue( "NJJ_TIPO" ) $ "2|4|6|8" 
				Help(, ,STR0021, ,STR0065 , 1, 0 ) //"AJUDA"###"Alteração permitida somente para outro tipo ENTRADA"		
				lRetorno := .F.
			Else
				//*Se contrato nao for vazio faz a condicao abaixo
				If !Empty(oNJM:GetValue( "NJM_CODCTR" ))
					//*Zera os campos Cod. e Desc. de Contrato quando o TIPO/SAFRA for alterado.
					nLinha := oNJM:GetLine()
					For nX := 1 to oNJM:Length()
						oNJM:GoLine( nX )
						oNJM:LoadValue( "NJM_CODCTR", cCtrBnc )	//Codigo do Contrato
						oNJM:LoadValue( "NJM_DESCTR", cDtrBnc )	//Descrição do Contrato
					Next nX
					oNJM:GoLine( nLinha )
					lRetorno		:= .T.					
					//*** 28/01/2016 ****************************************************** 
					// Foi comentada essa funcionalidade, pois ao alterar o campo NJJ_SAFRA e em seguida clicar em fechar,
					// estava salvando o que alterava no modelo de dados, ocorrendo alterações inconsistentes 
					//FWFormCommit( oModel )
				EndIf
			EndIf

			//Se o tipo que ja existe for SAIDA - entra		
		ElseIf NJJ->( NJJ_TIPO ) $ "2|4|6|8" 

			//Se o tipo informado em tela for ENTRADA - não valida
			If oNJJ:GetValue( "NJJ_TIPO" ) $ "1|3|5|7|9"  
				Help(, ,STR0021, ,STR0041 , 1, 0 ) //"AJUDA"###"Alteração permitida somente para outro tipo SAIDA"
				lRetorno := .F. 
			Else
				//*Se contrato nao for vazio faz a condicao abaixo
				If !Empty(oNJM:GetValue( "NJM_CODCTR" ))
					//*Zera os campos Cod. e Desc. de Contrato quando o TIPO/SAFRA for alterado.
					nLinha := oNJM:GetLine()
					For nX := 1 to oNJM:Length()
						oNJM:GoLine( nX )
						oNJM:LoadValue( "NJM_CODCTR", cCtrBnc )	//Codigo do Contrato
						oNJM:LoadValue( "NJM_DESCTR", cDtrBnc )	//Descrição do Contrato
					Next nX
					oNJM:GoLine( nLinha )
					lRetorno		:= .T.									
					//*** 28/01/2016 ****************************************************** 
					// Foi comentada essa funcionalidade, pois ao alterar o campo NJJ_SAFRA e em seguida clicar em fechar,
					// estava salvando o que alterava no modelo de dados, ocorrendo alterações inconsistentes 
					//FWFormCommit( oModel )
				EndIf
			EndIf			
		EndIf
	EndIf
Return ( lRetorno )

/** {Protheus.doc} OGA250NNKF3
Consulta customizada para os itens de classificação

@param:	Nil
@author: 	Bruna Rocio
@since: 	25/06/2014
@Uso: 		OGA250 - Romaneio
*/
Function OGA250NNKF3( cTabela, cCodDes)
	Local aAreaAtu	:= GetArea()
	Local nOpcX		:= 0
	Local nOpcao		:= 0
	Local aButtons	:= {}
	Local nTamH 		:= ( GetScreenRes()[1] - 400 )
	Local nTamV 		:= ( GetScreenRes()[2] - 400 )
	Local aItens	    := {}
	Local oModel		:= FwModelActive()

	Private oDlg		:= Nil
	Private oBrowse	:= Nil
	Private aColunas	:= { STR0071, STR0072, STR0073, STR0074, STR0075, STR0076, STR0077, STR0078 } 


	Public __nResOGA250	:= &( ReadVar() )
	Public __nDesOGA250  := &( ReadVar() )
	Public __nReaOGA250  := &( ReadVar() )

	BeginSql Alias "NNKPes"

		Select *
		From %Table:NNK% NNK 
		Where
		NNK.NNK_FILIAL  = %xFilial:NNK%  And
		NNK.NNK_CODTAB  = %Exp:cTabela%  And
		NNK.NNK_CODDES  = %Exp:cCodDes%  And
		NNK.%notDel%
	EndSql 

	While .Not. NNKPes->( Eof() )
		aAdd(aItens , { NNKPes->( NNK_SEQ ), NNKPes->( NNK_PERINI), NNKPes->( NNK_PERFIM ), NNKPes->( NNK_DESRES ), NNKPes->( NNK_PERDES ), NNKPes->( NNK_TABALT ), NNKPes->( NNK_PROALT )})
		NNKPes->( dbSkip() )
	EndDo 
	NNKPes->(dbCloseArea())

	If Len( aItens ) > 0
		oDlg := TDialog():New( 0, 0, nTamV, nTamH, STR0006, , , , , CLR_BLACK, CLR_WHITE, , , .t. ) //"Consulta Personalizada"
		oDlg:lEscClose := .f.

		oPnlT := TPanel():New( 1, 1, , oDlg, , , , , , 0, 0, .f., .t. )
		oPnlT:Align := CONTROL_ALIGN_ALLCLIENT

		oPnlB := TPanel():New( 0, 0, , oPnlT, , , , , RGB(67,70,87), 15, 15, .f., .f. )
		oPnlB:Align := CONTROL_ALIGN_LEFT

		oBrowse := TCBrowse():New( 1, 1, 260, 156, , , , oPnlT, , , , {|| nOpcao := oBrowse:nAt }, {|| nOpcao := oBrowse:nAt, nOpcX := 1, oDlg:End() }, , , , , , , .f., ,.t., ,.f., , , )
		oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

		oBrowse:AddColumn( TCColumn():New( aColunas[1], { || aItens[oBrowse:nAt,1] }, , , , "LEFT" , , .f., .t., , , ,.f., ) )
		oBrowse:AddColumn( TCColumn():New( aColunas[2], { || aItens[oBrowse:nAt,2] }, , , , "RIGHT" , , .f., .t., , , ,.f., ) )
		oBrowse:AddColumn( TCColumn():New( aColunas[3], { || aItens[oBrowse:nAt,3] }, , , , "RIGHT" , , .f., .t., , , ,.f., ) )
		oBrowse:AddColumn( TCColumn():New( aColunas[4], { || aItens[oBrowse:nAt,4] }, , , , "LEFT", , .f., .t., , , ,.f., ) )
		oBrowse:AddColumn( TCColumn():New( aColunas[5], { || aItens[oBrowse:nAt,5] }, , , , "RIGHT" , , .f., .t., , , ,.f., ) )
		oBrowse:AddColumn( TCColumn():New( aColunas[6], { || aItens[oBrowse:nAt,6] }, , , , "LEFT" , , .f., .t., , , ,.f., ) )
		oBrowse:AddColumn( TCColumn():New( aColunas[7], { || aItens[oBrowse:nAt,7] }, , , , "LEFT" , , .f., .t., , , ,.f., ) )

		oBrowse:SetArray( aItens )

		oDlg:Activate( , , , .t., { || .t. }, , { || EnchoiceBar( oDlg, {|| nOpcX := 1, oDlg:End() },{|| nOpcX := 0, oDlg:End() },, @aButtons ) } )

		If nOpcX > 0 .And. Len( aItens ) > 0
			__nResOGA250 := aItens[ nOpcao, 3 ]
			__nDesOGA250 := aItens[ nOpcao, 4 ]
			If FUNNAME() $ "OGA250|OGA251"			
				FwFldPut('NJK_DESRES', __nDesOGA250)
			Else
				FwFldPut('NJG_DESRES', __nDesOGA250)
			EndIf   				
		EndIf
	End

	RestArea( aAreaAtu )
Return( .t. )


/** {Protheus.doc} OGA250VKF10
Função auxililar para chamar a rotina de pesagem

@param: 	oModel - Modelo de Dados
@return:	Nil
@author: 	Bruna Rocio
@since: 	11/11/2014
@Uso: 		OGA250 - Romaneio
*/
Function OGA250VKF10( cRomaneio )
	LOCAL AAREAATU	:= GETAREA()
	LOCAL OMODEL    := FWMODELACTIVE()

	IF LF10EXEC = .T.
		DBSELECTAREA("NJJ")
		DBSETORDER(1)
		IF DBSEEK( XFILIAL('NJJ') + CROMANEIO)

			OMODEL := FWLOADMODEL( "OGA250" )

			OMODEL:SETOPERATION( MODEL_OPERATION_UPDATE )
			OMODEL:ACTIVATE()

			////RECLOCK('NJJ', .F.)   // pRECISO ANALISAR ESSE RECLOCK PERDIDO SEM MSUNLOCK, EMERSON TIREI CREIO Q N. TEM O PQ DELE AQUI.

			OGA250PESA( OMODEL, "GRID" )

		ELSE
			HELP(, , PROCNAME(), , STR0200 + CROMANEIO, 1, 0 ) //"ROMANEIO NãO LOCALIZADO NA TABELA DE ROMANEIOS (NJJ) "
		ENDIF

		OMODEL:DEACTIVATE()
	ELSE
		OGA250PESA( OMODEL, "VIEW" )
	ENDIF

	DBSELECTAREA('NJJ')

	RESTAREA( AAREAATU )


Return .t.

/*
+=================================================================================================+
| Função    : OGA250PER                                                                           |
| Descrição : Carrega a descrição do desconto                                                     |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 07/11/2014                                                                          |
+=================================================================================================+                                                                           |  
*/
Function OGA250PER()
	Local oModel		:= FwModelActive()
	Local oGrdNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local oGrdNJK		:= oModel:GetModel( "NJKUNICO" )
	__nDesOGA250 := AGRDESCRINNK(oGrdNJJ:GetValue("NJJ_TABELA"),oGrdNJK:GetValue("NJK_CODDES"),oGrdNJK:GetValue("NJK_PERDES"))
	oGrdNJK:LoadValue( "NJK_DESRES",  __nDesOGA250) 
Return .T.


/** {Protheus.doc} OGA250ClFr
Retorna o Cliente ou Fornecedor, conforme o tipo do movimento do romaneio

@param:	pcCodEnt	Codigo da enditidade
@param:	pcLojEnt	Loja da enditidade
@param:	pcTes		TES 
@param:	pcTipoNJJ	Tipo do romaneio (NJJ_TIPO)
@param:	pnQtdFis	Quantidade fiscal

@return:	aRet		{ cTipoNF, cCliFor, cLoja, cAliasRet }
@return:	cTipoNF	Tipo de nota fiscal a ser gerada
@return:	cCliFor	Código do cliente ou fornecedor
@return:	cLoja		Loja do cliente ou fornecedor
@return:	cAliasRet	Alias de retorno (SA1 ou SA2)

@author: 	Marlon Richard Trettin
@since: 	07/01/2015
@Uso: 		OG
*/
Function OGA250ClFr( pcCodEnt, pcLojEnt, pcTes, pcTipoNJJ, pnQtdFis )
	Local cTipoNF		:= ""
	Local cCliFor		:= ""
	Local cLoja			:= ""
	Local cAliasRet 	:= ""
	Local aRet			:= {}

	NJ0->( dbSetOrder( 1 ) )
	NJ0->( dbSeek( xFilial( "NJ0" ) + pcCodEnt + pcLojEnt ) )

	SF4->( dbSetOrder( 1 ) )
	SF4->( dbSeek( xFilial( "SF4" ) + pcTes ) )

	Do Case
		//// Tipos de entrada
		Case pcTipoNJJ = "3" //Deposito de 3
		If SF4->( F4_PODER3 ) $ "R"
			cTipoNF		:= "B"
			cCliFor		:= NJ0->( NJ0_CODCLI )
			cLoja 		:= NJ0->( NJ0_LOJCLI )
			cAliasRet 	:= "SA1"
		Else
			cTipoNF		:= "N"
			cCliFor		:= NJ0->( NJ0_CODFOR )
			cLoja 		:= NJ0->( NJ0_LOJFOR )
			cAliasRet 	:= "SA2"
		EndIf

		Case pcTipoNJJ = "5" //Compra
		If pnQtdFis = 0
			cTipoNF	:= "C"
		Else
			cTipoNF	:= "N"
		EndIf
		cCliFor		:= NJ0->( NJ0_CODFOR )
		cLoja 		:= NJ0->( NJ0_LOJFOR )
		cAliasRet 	:= "SA2"

		Case pcTipoNJJ = "7" //Devolução de Remessa de 3
		If SF4->( F4_PODER3 ) $ "D"
			cTipoNF		:= "N"
			cCliFor		:= NJ0->( NJ0_CODFOR )
			cLoja 		:= NJ0->( NJ0_LOJFOR )
			cAliasRet 	:= "SA2"
		Else
			cTipoNF	:= "D"
			cCliFor	:= NJ0->( NJ0_CODCLI )
			cLoja 		:= NJ0->( NJ0_LOJCLI )
			cAliasRet 	:= "SA1"
		EndIf

		Case pcTipoNJJ = "9" //Devolução de Venda
		cTipoNF 	:= "D"
		cCliFor		:= NJ0->( NJ0_CODCLI )
		cLoja 		:= NJ0->( NJ0_LOJCLI )
		cAliasRet 	:= "SA1"

		//// Tipos de Saída
		Case pcTipoNJJ = "2" //Remessa
		If SF4->( F4_PODER3 ) $ "R"
			cTipoNF		:= "B"
			cCliFor 	:= NJ0->( NJ0_CODFOR )
			cLoja 		:= NJ0->( NJ0_LOJFOR )
			cAliasRet 	:= "SA2"
		Else
			cTipoNF		:= "N"
			cCliFor 	:= NJ0->( NJ0_CODCLI )
			cLoja 		:= NJ0->( NJ0_LOJCLI )
			cAliasRet 	:= "SA1"
		EndIf

		Case pcTipoNJJ = "4" //Venda
		If pnQtdFis = 0
			cTipoNF 	:= "C"
		Else
			cTipoNF	:= "N"
		EndIf
		cCliFor 	:= NJ0->( NJ0_CODCLI )
		cLoja 		:= NJ0->( NJ0_LOJCLI )
		cAliasRet 	:= "SA1"

		Case pcTipoNJJ = "6" //Devolução de Deposito
		If SF4->( F4_PODER3 ) $ "D"
			cTipoNF		:= "N"
			cCliFor 	:= NJ0->( NJ0_CODCLI )
			cLoja 		:= NJ0->( NJ0_LOJCLI )	
			cAliasRet 	:= "SA1"
		Else
			cTipoNF		:= "D"
			cCliFor 	:= NJ0->( NJ0_CODFOR )
			cLoja 		:= NJ0->( NJ0_LOJFOR )				
			cAliasRet 	:= "SA2"
		EndIf

		Case pcTipoNJJ = "8" //Devolução de Compra
		cTipoNF		:= "D"
		cCliFor 	:= NJ0->( NJ0_CODFOR )
		cLoja 		:= NJ0->( NJ0_LOJFOR )
		cAliasRet 	:= "SA2"
	EndCase

	aRet := { cTipoNF, cCliFor, cLoja, cAliasRet }

Return( aRet )


/** {Protheus.doc} fVldFrete
Função de validação do tipo de frete

@param: 	Nil
@author: 	Ana Laura Olegini
@since: 	12/08/2014
@Uso: 		SIGAAGR
*/
Static Function fVldFrete ( oField )

	Local oModel		:= FwModelActive()
	Local oNJM			:= oModel:GetModel( "NJMUNICO" )
	Local nLinha 		:= oNJM:GetLine()
	Local nVrFrete	:= FWFLDGET("NJM_FRETE", nLinha )
	Local cTpFrete	:= FWFLDGET("NJJ_TPFRET" )
	Local lRet			:= .t. 

	If ( nVrFrete > 0 ) .and. !(cTpFrete  $ "C|F|T" )
		Help(, , STR0021, , STR0129, 1, 0 ) //"#Ajuda,#Foi informado valor de frete com tipo de frete Vazio ou Sem Frete"	   
		lRet := .f.
	EndIF	

Return( lRet )

/** {Protheus.doc} fDocFiscal
Abre o documento fiscal, conforme o tipo do romaneio

@param: 	Nil
@return: 	Nil
@author: 	Marlon Richard Trettin
@since: 	09/04/2015
@Uso: 		SIGAAGR
*/
Static Function fDocFiscal()

	Local aAreaAtu	:= GetArea()
	Local oModel		:= FwModelActive()
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )
	Local cTipo		:= oNJJ:GetValue( "NJJ_TIPO" )
	Local oNJM			:= oModel:GetModel( "NJMUNICO" )
	Local cCodEnt		:= oNJM:GetValue( "NJM_CODENT" )
	Local cLojEnt		:= oNJM:GetValue( "NJM_LOJENT" )
	Local cTes			:= oNJM:GetValue( "NJM_TES" )
	Local nQtdFis		:= oNJM:GetValue( "NJM_QTDFIS" )
	Local cDocNum		:= oNJM:GetValue( "NJM_DOCNUM" )
	Local cDocSer		:= oNJM:GetValue( "NJM_DOCSER" )
	Local cPedido		:= oNJM:GetValue( "NJM_PEDIDO" )

	Local aCliFor		:= {}
	Local cTipoNF		:= ""
	Local cCliFor		:= ""
	Local cLoja 		:= ""

	Private aRotina := { { "", "", 0, 1 }, { "", "", 0, 1 } }

	//Retorna o Cliente ou Fornecedor, conforme o tipo do movimento do romaneio
	aCliFor    := OGA250ClFr( cCodEnt, cLojEnt, cTes, cTipo, nQtdFis )
	cTipoNF	:= aCliFor[ 1 ]
	cCliFor	:= aCliFor[ 2 ]
	cLoja 		:= aCliFor[ 3 ]

	If cTipo $ "3|5|7|9" // Se for romaneio de ENTRADA

		DbSelectArea( "SF1" )
		DbSetOrder( 1 ) //F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
		If DbSeek( xFilial( "SF1" ) + cDocNum + cDocSer + cCliFor + cLoja )

			A103NFiscal( "SF1", SF1->( Recno() ), 2 )		// Visualização da NF de Entrada 

		Else
			Help(, , STR0021, , STR0133 + Chr(10) + Chr(13) + "[ " + cDocNum + "/" + cDocSer + " ]", 1, 0 ) //"#Ajuda"###"Documento fiscal não encontrado."	   
		EndIf

	Else	// Se for romaneio de SAIDA

		DbSelectArea( "SC5" )
		DbSetOrder( 1 ) //C5_FILIAL+C5_NUM
		If DbSeek( xFilial( "SC5" ) + cPedido ) .or. (cPaisLoc == "PAR" .or. cPaisLoc == "ARG")

			DbSelectArea( "SF2" )
			DbSetOrder( 1 ) //F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
			If DbSeek( xFilial( "SF2" ) + cDocNum + cDocSer + cCliFor + cLoja )

				Mc090Visual( "SF2", SF2->( recno() ), 1 ) // Visualização da NF de Saída 

			Else
				If (cPaisLoc == "PAR" .or. cPaisLoc == "ARG")
					Help(, , STR0021, , STR0133 + Chr(10) + Chr(13) +  "[ " + cDocNum + "/" + cDocSer + " ]", 1, 0 ) //"#Ajuda"###"Documento fiscal não encontrado."
				Else
					A410Visual( "SC5", SC5->( Recno() ), 2 )	// Visualização do Pedido de Vendas
				EndIf 	   
			EndIf

		Else // Se não achou pedido de venda
			Help(, , STR0021, , STR0133 + Chr(10) + Chr(13) +  "[ " + cDocNum + "/" + cDocSer + " ]", 1, 0 ) //"#Ajuda"###"Documento fiscal não encontrado."	   
		EndIf

	EndIf	

	RestArea( aAreaAtu )
Return( NIL )

/** {Protheus.doc} OGA250HIS
Descrição: Mostra em tela de Historico do contrato

@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	12/05/2015
@Uso: 		OGA250 
*/
Function OGA250HIS()
	Local cChaveI := "NJJ->("+Alltrim(AGRSEEKDIC("SIX","NJJ1",1,"CHAVE"))+")"
	Local cChaveA := &(cChaveI)+Space(Len(NK9->NK9_CHAVE)-Len(&cChaveI))

	AGRHISTTABE("NJJ",cChaveA)
Return

/** {Protheus.doc} fTrgIncCtr
Função para atualizar de forma automática alguns campos do romaneio com dados do contrato.

@param: 	Nil
@author: 	Gilson Venturi
@since: 	15/05/2015
@Uso: 		OGA250
*/
Static Function fTrgIncCtr ( oParModel )
	Local aAreaNJR  := NJR->( GetArea() )
	Local oModel    := oParModel:GetModel()
	Local oNJJ      := oModel:GetModel( "NJJUNICO" )
	Local oNJM      := oModel:GetModel( "NJMUNICO" )
	Local cCodCtr   := oNJJ:GetValue( "NJJ_CODCTR" )
	Local cCodEnt   := space( TAMSX3("NJR_CODENT")[1] )
	Local nLinha    := oNJM:GetLine()

	If .Not. Empty( cCodCtr )
		dbSelectArea( "NJR" )
		dbSetOrder( 1 )
		If dbSeek( xFilial( "NJR" ) + cCodCtr )            
			cCodEnt := NJR->NJR_CODENT
			oNJJ:SetValue( "NJJ_CODENT", NJR->NJR_CODENT )
			oNJJ:SetValue( "NJJ_LOJENT", NJR->NJR_LOJENT )
			oNJJ:SetValue( "NJJ_CODSAF", NJR->NJR_CODSAF )          
			oNJJ:SetValue( "NJJ_CODPRO", NJR->NJR_CODPRO )
			If Empty(oNJJ:GetValue( "NJJ_TABELA" ))
				oNJJ:SetValue( "NJJ_TABELA", NJR->NJR_TABELA )
			EndIf
			oNJJ:SetValue( "NJJ_TPFRET", NJR->NJR_TPFRET )
			oNJJ:SetValue( "NJJ_TES",    NJR->NJR_TESEST )

			oNJM:GoLine(1)
			oNJM:SetValue( "NJM_CODCTR", oNJJ:GetValue( "NJJ_CODCTR" ) )
			oNJM:GoLine(nLinha)
		Endif
	Endif

	RestArea( aAreaNJR )
Return( cCodEnt )

/** {Protheus.doc} fInicTra
Função para atualizar transportadora de acordo com autorizacao informada.

@param: 	Nil
@author: 	Gilson Venturi
@since: 	15/05/2015
@Uso: 		OGA250
*/
Static Function fInicTra ( oField )
	Local aAreaNJP	:= NJP->( GetArea() )
	Local oModel	:= FwModelActive()
	Local oNJJ 		:= oModel:GetModel( "NJJUNICO" )
	Local cCodCtr 	:= oNJJ:GetValue( "NJJ_CODCTR" )
	Local cCodAUT 	:= oNJJ:GetValue( "NJJ_CODAUT" )

	If .Not. Empty( cCodCtr ) .And. .Not. Empty( cCodAut ) 

		dbSelectArea( "NJP" )
		dbSetOrder( 1 )
		If dbSeek( xFilial( "NJP" ) + cCodCtr + cCodAut )
			oNJJ:SetValue( "NJJ_CODTRA", NJP->( NJP_CODTRA ) )
		Endif
	Endif

	RestArea( aAreaNJP )
Return( .T. )

/**{Protheus.doc}
Rotina que Mostra o Saldo do Produto, pode ser utilizada tanto
no cabeçalho do romaneio qto nos itens do romaneio;

@param oVIEW
@return Consulta de Saldos
@author Emerson Coelho
@since 09/092015
@version 1.0
/*/

Static Function fShowSaldo( )

	Local oView			:= FwViewActive()
	Local oModel        := FWModelActive()
	Local oModeLNJJ		:= oModel:GetModel("NJJUNICO")
	Local oModeLNJM		:= oModel:GetModel("NJMUNICO")
	Local cProduto		:= Criavar('B1_COD', .F. )
	Local nHdlCodPro	:= oView:GetViewObj("V250_NJJ")[3]:GetFWEditCTRL("NJJ_CODPRO"):OCtrl:OGet:HWND 	//Get o Handle do NJJ_CODPRO
	//Local nHdlGrdNJM    := oView:GetViewObj("V250_NJM")[3]:Obrowse:Obrowse:HWND							//Get o Handle do Grid do NJM

	Local lConsultar	:=.t.
	Local nObjHasFoc	:= Getfocus()
	//Local nPJMCodPro 	:= gdFieldPos('NJM_CODPRO', oView:GetViewObj("V250_NJM")[3]:obrowse:Aheader ) 	//Encontra a coluna onde esta o NJM_CODPRO. no Grid
	Local aViewNJMCp    := aclone(oview:GetViewStruct('V250_NJM'):Getfields())
	Local nPJMCodPro 	:= aScan( aViewNJMCp, { |x| AllTrim( x[ MVC_VIEW_IDFIELD ] ) ==  AllTrim( 'NJM_CODPRO' ) } )
	Local nLinNJM 		:= oModeLNJM:GetLine()															//Linha no Momento do click   do F4 Qdo no Grid
	Local nColNJM		:= oView:GetViewObj("V250_NJM")[3]:obrowse:obrowse:ColPos()						//Coluna no Momento do click  do F4, Qdo no Grid

	IF nObjHasFoc == nHdlCodPro
		cProduto	:= oModelNJJ:GetValue("NJJ_CODPRO")
	ElseIF ( Type("lFcoGrdNjm") <> "U"  .and. lFcoGrdNjm )		//Indica que o Grid esta Com o Foco.
		IF nColNJM == nPJMCodPro		// Se a Coluna em q o Foco se encontra for igual a Coluna do NJM_CODPRO no Grid
			cProduto	:= cProduto	:= oModelNJM:GetValue("NJM_CODPRO",nLinNJM)
		Else
			lConsultar := .f.
		EndIF
	Else
		lConsultar := .f.
	EndIF

	IF lConsultar
		DbSelectArea('SB1')
		SB1->( DbSetOrder(1) )
		IF SB1->(DbSeek(Fwxfilial('SB1') + cProduto ))
			MaViewSB2( cProduto )
		Else
			Help( ,, STR0021,,STR0174 + cProduto, 1, 0,) //"HELP"##"'Produto não Cadastrado'"
		EndIF
	Else
		Help( ,, STR0021,,STR0175, 1, 0,) //"HELP"##"Para utilizar a consulta poicione o cursor em um campo de codigo do produto"
	EndIF

Return ( nil )


/** {Protheus.doc} 
Função que Inicializa / Activate o modelo de dados

@param: 	oModel - Modelo de dados
@param: 	nOperation - Opcao escolhida pelo usuario no menu (incluir/alterar/excluir)
@return:	lRetorno - verdadeiro ou falso
@author: 	E Coelho
@since: 	10/09/2015
@Uso: 		AgroIndustria
*/
Static Function finimodelo( oModel , nOperation )
	Local oView			:= FwViewActive()
	Local oNJJ 			:= oModel:GetModel( "NJJUNICO" )
	Local nOpc 			:= oModel:GetOperation()
	Local lSimbolico 	:= ( oNJJ:GetValue( "NJJ_TIPENT" ) == "2" ) // 2=Simbólico	

	SetKey( VK_F4, { || fShowSaldo() } ) 		// Setanto F4 para Mosrar,Consulta de Saldos

	If nOpc == MODEL_OPERATION_UPDATE .or. nOpc == MODEL_OPERATION_VIEW 
		// Se o parâmetro de que a empresa usa NF de Transito estiver habilitado, inicializa os campos com os valores da tabela
		If SuperGetMV( "MV_OGUSANT",, .F. ) .And. ! lSimbolico
			oNJJ:LoadValue( "TMP_SERNFT" , oNJJ:GetValue( "NJJ_NFPSER" ) )
			oNJJ:LoadValue( "TMP_NUMNFT" , oNJJ:GetValue( "NJJ_NFPNUM" ) )
		EndIf
	ElseIf nOpc == MODEL_OPERATION_INSERT

		Pergunte("OGA2500001",.F.)
		If !Empty(MV_PAR01)
			FwFldPut( "NJJ_CODSAF" , MV_PAR01 ) //Safra
		Endif
		If !Empty(MV_PAR02)
			FwFldPut( "NJJ_CODPRO" , MV_PAR02 ) //Produto
		Endif
		If !Empty(MV_PAR03)
			FwFldPut( "NJJ_TABELA" , MV_PAR03 ) //Tabela
		Endif
		If !Empty(MV_PAR04)
			FwFldPut( "NJJ_LOCAL"  , AllTrim(MV_PAR04) ) //Local
		Endif

	EndIf 

	//DAGROGAP-1427
	//Modo criado para evitar a mensagem do modelo: Formulário não foi alterado - Alteração 
	If nOpc == MODEL_OPERATION_UPDATE
		oNJJ:SetValue("NJJ_CODCTR", NJJ->NJJ_CODCTR)
	EndIf

	/*Fução para validar parecer da qualidade*/
	fNJKGotFoc(oModel,oView)

Return( .t. )

/** {Protheus.doc} 7 ffimModelo
Função executada no Deactivate do modelo de dados

@param: 	oModel - Modelo de dados
@param: 	nOperation - Opcao escolhida pelo usuario no menu (incluir/alterar/excluir)
@return:	lRetorno - verdadeiro ou falso
@author: 	E Coelho
@since: 	10/09/2015
@Uso: 		AgroIndustria
*/
Static Function fFimModelo( oModel )

	SetKey (VK_F4, nil)
	lFcoGrdNjm := Nil

Return( .t. )

/** {Protheus.doc} OGA250CT1
Validação aplicada no Campo NJJ_CODCTR
chamada no valid do NJJ_CODCTR;

@param:  Nil
@return: Nil
@author:  Emerson Coelho
@since:  01/01/2015
@Uso:   OGA250 - Romaneio
*/
Function OGA250CT1()
	Local aAreaAtu   := GetArea()
	Local aAreaNJR   := NJR->( GetArea() )
	Local aAreaNNY   := NNY->( GetArea() ) 
	Local oModel  := FwModelActive()
	Local oNJJ   := oModel:GetModel( "NJJUNICO" )
	Local cCodCtr  := oNJJ:GetValue( "NJJ_CODCTR" )
	Local cTipo   := oNJJ:GetValue( "NJJ_TIPO" )
	Local lContinua  := .t.
	Local lCadenFis     := .t.


	IF Empty( cTipo )
		// -- É preciso ter o tipo do romaneio para validar se o Ctrato,
		// -- pode ser usado neste tipo de romaneio
		Help(, , STR0021, , STR0179 , 1, 0 ) //"Ajuda"###"Antes de informar o Contrato, favor informar o tipo do romaneio."
		lContinua := .f.
	ElseIf .Not. Empty( cCodCtr )
		dbSelectArea( "NJR" )
		dbSetOrder( 1 )
		If .Not. dbSeek( xFilial( "NJR" ) + cCodCtr )
			Help(, , STR0021, , STR0030, 1, 0 ) //"Ajuda"###"Não existe o -Contrato- informado."
			lContinua := .f.
		Else
			// Se tipo do contrato for incompatível com tipo do romaneio
			If NJR->( NJR_TIPO ) <> OGX010TC( cTipo )  
				Help(, , STR0021, , STR0123 + "[ " + X3CboxDesc( "NJR_TIPO", NJR->( NJR_TIPO ) ) + " ]", 1, 0 ) //"Ajuda"###"O -Contrato- informado não pode ser utilizado neste romaneio, pois é um contrato do tipo "
				lContinua := .f.
			ElseIF NJR->NJR_STATUS $ "P=Previsto;E=Cancelado;F=Finalizado"
				Help(, , STR0021, , STR0180, 1, 0 ) //"Ajuda"###"Contrato não pode ser utilizado. O contrato informado deve,estar:Previsto,Cancelado ou Finalizado;Somente contratos com status de Aberto e Iniciado podem ser utilizados"
				lContinua := .f.
			EndIf
		EndIF

		IF lContinua
			// Verifica se o contrato possui cadência Física
			dbSelectArea( "NNY" )
			dbSetOrder( 1 )  
			dbSeek( xFilial( "NNY" ) + cCodCtr)
			While .Not. NNY->( Eof() ) .And. NNY->( NNY_FILIAL ) + NNY->( NNY_CODCTR ) == xFilial( "NNY" ) + cCodCtr
				If NNY->( NNY_TIPENT ) == '1' //Gerencial
					lCadenFis := .f.
				Endif
				NNY->( dbSkip() )
			EndDo
			If .Not. lCadenFis
				Help(, , STR0021, , STR0181, 1, 0 ) //"Ajuda"###"Somente contratos que possuem cadência do tipo -Física- podem ser utilizados neste romaneio"
				lContinua := .f.
			Endif
		EndIF  
	EndIF
	RestArea( aAreaNNY )
	RestArea( aAreaNJR )
	RestArea( aAreaAtu )
Return( lContinua )

/** {Protheus.doc} OGA250Leg
Legenda para status do campo NJJ_LIBQLD

@param.:  Nil
@return:  Nil
@author:  Ana Laura Olegini
@since.:  16/12/2015
@Uso...:  OGA250 - Romaneio
*/
Function OGA250Leg()
	Local oLegenda  :=  FWLegend():New()     // Objeto FwLegend.

	oLegenda:Add("","BR_CINZA" 		, X3CboxDesc("NJJ_LIBQLD",'0')) // "Não se aplica"
	oLegenda:Add("","BR_VERDE" 		, X3CboxDesc("NJJ_LIBQLD",'1')) // "Aprovado"
	oLegenda:Add("","BR_VERMELHO" 	, X3CboxDesc("NJJ_LIBQLD",'2')) // "Reprovado"
	oLegenda:Add("","BR_AMARELO" 	, X3CboxDesc("NJJ_LIBQLD",'3')) // "Requer Parecer"

	oLegenda:Activate()
	oLegenda:View()
	oLegenda:DeActivate()

Return(.T.)

/** {Protheus.doc} fParQualid
Validação do Parecer da Qualidade

@param.:  Nil
@return:  Nil
@author:  Ana Laura Olegini
@since.:  16/12/2015
@Uso...:  OGA250 - Romaneio
*/
Static Function fParQualid()
	Local aAreaAtu	:= GetArea()
	Local lRetorno	:= .T.
	Local cTipRom	:= ''	
	Local cTipQld	:= ''

	cTipRom := IIF(NJJ->NJJ_TIPO $ "1|3|5|7|9","2"/*entrada*/,"3"/*saida*/)

	If !Empty(NJJ->NJJ_TABELA)  		
		DbSelectArea("NNI")
		DbSetOrder(1)
		If Dbseek(xFilial("NNI")+NJJ->NJJ_TABELA)
			cTipQld := NNI->NNI_QLDANA
			If cTipQld == "2" .AND. cTipQld == cTipRom	//Entrada
				If Empty(NJJ->NJJ_QPAREC)
					Help(, , STR0021, , STR0184, 1, 0 ) //"Ajuda""Romaneio requer parecer de inspenção de entrada."
					lRetorno := .F.
				ElseIf !Empty(NJJ->NJJ_QPAREC)
					DbSelectArea("NKJ")
					DbSetOrder(1)
					If Dbseek(xFilial("NKJ")+NJJ->NJJ_QPAREC)
						If NKJ->NKJ_LIBQLD = '2'	//Não
							Help(, , STR0021, , STR0185, 1, 0 ) //"Ajuda""Entrada reprovada pela inspenção de entrada."
							lRetorno := .F.
						EndIf
					EndIf
				EndIf			
			ElseIf cTipQld == "3" .AND. cTipQld == cTipRom	//Saída
				If Empty(NJJ->NJJ_QPAREC)
					Help(, , STR0021, , STR0186, 1, 0 ) //"Ajuda""Romaneio requer parecer de inspenção de saída."
					lRetorno := .F.
				ElseIf !Empty(NJJ->NJJ_QPAREC)
					DbSelectArea("NKJ")
					DbSetOrder(1)
					If Dbseek(xFilial("NKJ")+NJJ->NJJ_QPAREC)
						If NKJ->NKJ_LIBQLD = '2'	//Não
							Help(, , STR0021, , STR0187, 1, 0 ) //"Ajuda""Saída reprovada pela inspenção de saída."
							lRetorno := .F.
						EndIf
					EndIf					
				EndIf	
			ElseIf cTipQld == "4"	//Entrada/Saída
				If Empty(NJJ->NJJ_QPAREC)
					Help(, , STR0021, , STR0188, 1, 0 ) //"Ajuda""Romaneio requer parecer de inspenção de entrada ou saída."
					lRetorno := .F.
				ElseIf !Empty(NJJ->NJJ_QPAREC)
					DbSelectArea("NKJ")
					DbSetOrder(1)
					If Dbseek(xFilial("NKJ")+NJJ->NJJ_QPAREC)
						If NKJ->NKJ_LIBQLD = '2'	//Não
							Help(, , STR0021, , STR0189, 1, 0 ) //"Ajuda""Entrada/Saída reprovada pela inspenção de entrada/saída."
							lRetorno := .F.
						EndIf
					EndIf					
				EndIf	
			EndIf
		EndIf
	EndIf

	RestArea( aAreaAtu )
Return lRetorno

/** {Protheus.doc} OGA250ANA
Inlusão do parecer da qualidade

@param.:  Nil
@return:  Nil
@author:  Ana Laura Olegini
@since.:  16/12/2015
@Uso...:  OGA250 - Romaneio
*/
Function OGA250ANA()
	Local lRetorno	:= .F.
	Local lContinua := .F.
	Local lInclui 	:= .F.
	Local oDlg		:= Nil

	Private cParQld	:= Space( TamSX3( "NKJ_PAREC" )[1] )

	If !NJJ->NJJ_STATUS $ '0|1'
		Help(, , STR0021, , STR0198, 1, 0 ) //"AJUDA""Não é Possível Alterar o Parecer de Qualdiade, Romaneio Fechado!!!"
		lRetorno := .F.
	ElseIf NJJ->NJJ_LIBQLD == '0' .OR. Empty(NJJ->NJJ_LIBQLD)
		Help(, , STR0021, , STR0199, 1, 0 )	//"AJUDA""A tabela de classifcação do romaneio não requer parecer da qualidade!"
		lRetorno := .F.
	Else 
		If Empty(NJJ->NJJ_QPAREC)
			lInclui := .T.
			cParQld := NJJ->NJJ_QPAREC
			cDesc	:= Posicione( "NKJ", 1, xFilial("NKJ")+cParQld, "NKJ_DESCRI" )
		Else 
			cParQld := NJJ->NJJ_QPAREC
			cDesc	:= Posicione( "NKJ", 1, xFilial("NKJ")+cParQld, "NKJ_DESCRI" )
		EndIf 

		While .t.
			oDlg := MSDialog():New(100,100,210, 540,STR0190,,,,/*nOr(WS_VISIBLE,WS_POPUP)*/,,,,,.T.) //"Parecer da Qualidade"

			oDlg:lEscClose := .F.
			//--<< Cria Layer >>--
			oFwLayer := FwLayer():New()
			oFwLayer:Init( oDlg, .f., .t. )
			//--<<Cria  1  colunas no Layer>>--
			oFwLayer:addCollumn('Col01',100,.F.)
			//--<< Cria 1 Janela na Coluna do Layerr >>--
			oFwLayer:addWindow('Col01','C1_Win01',STR0191,100,.f.,.F.,,,)	//'Informe o Parecer da Qualidade'
			//--<< pega o Painel da Janela do Layer >>>--	
			oPanelJan := oFwLayer:getWinPanel('Col01','C1_Win01')  // Get panel da Janela esquerda de cima

			@ 005, 002 SAY oSay1 PROMPT STR0192 SIZE 30, 10 OF oPanelJan COLORS 0, 16777215 PIXEL	//"Parecer:"
			@ 005, 030 MSGET cParQld Picture PesqPict('NKJ',"NKJ_PAREC") SIZE 30,8 FONT oDlg:OFont PIXEL F3 "NKJ" Of oPanelJan
			//cDesc:= Posicione( "NKJ", 1, xFilial("NKJ")+cParQld, "NKJ_DESCRI" ) 
			@ 005, 065 MSGET Posicione("NKJ",1,xFilial("NKJ")+cParQld,"NKJ_DESCRI") Picture PesqPict('NKJ',"NKJ_DESCRI") SIZE 143,8 FONT oDlg:OFont PIXEL WHEN .F. Of oPanelJan
			oBtn1 := TButton():New( 018,170,"OK",oPanelJan,{|| lContinua := .T., oDlg:End()},037,010,,,,.T.,,"",,,,.F. )

			ACTIVATE MSDIALOG oDlg CENTERED 

			If lContinua 
				DbSelectArea("NKJ")
				DbSetOrder(1)
				If Dbseek(xFilial("NKJ")+cParQld)
					BEGIN TRANSACTION
						If RecLock( "NJJ", .F. )
							NJJ->NJJ_QPAREC := cParQld
							NJJ->NJJ_QUSUAR	:= UsrRetName(RetCodUsr())											//NJJ = 0=Nao se aplica;1=Aprovado;2=Reprovado;3=Requer Parecer
							NJJ->NJJ_LIBQLD	:= IIF(NKJ->NKJ_LIBQLD=='1','1',IIF(NKJ->NKJ_LIBQLD=='2','2','0'))  //NKJ = 1=Sim;2=Não
							NJJ->(MsUnLock()) 
							lRetorno := .T.
						EndIf
						If lInclui
							AGRGRAVAHIS(,,,,{"NJJ",xFilial("NJJ")+NJJ->NJJ_CODROM,"3",STR0192+Alltrim(NJJ->NJJ_QPAREC)+" - "+Alltrim(NKJ->NKJ_DESCRI)})
						Else
							AGRGRAVAHIS(,,,,{"NJJ",xFilial("NJJ")+NJJ->NJJ_CODROM,"4",STR0192+Alltrim(NJJ->NJJ_QPAREC)+" - "+Alltrim(NKJ->NKJ_DESCRI)})
						EndIf 
					END TRANSACTION
					If lRetorno  
						Exit
					EndIf
				Else
					lRetorno := .F.
					Exit
				EndIf
			Else
				lRetorno := .F.
				Exit
			EndIf 
		Enddo
	EndIf 

	If (ExistBlock("OG250ANA"))
		ExecBlock("OG250ANA",.F.,.F.) 
	EndIf

Return lRetorno

/*{Protheus.doc} fNJKGotFoc
Validação Para o Grid Ganhar o Focus a GridNJK só deverá Ganhar 
o Foco se estiver pelo menso uma linha no Grid NJK

@author  Emerson coelho
@version P11 
@Since   26/06/15
*/
Static Function fNJKGotFoc(oModel,oView)
	Local aAreaAtu		:= GetArea()
	Local oModel		:= FwModelActive()
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )
	Local oNJK			:= oModel:GetModel( "NJKUNICO" )
	Local nOperation	:= oModel:GetOperation()
	Local lOKFoco		:= .T.

	//Validação para alteração [Parecer Qualidade]
	If nOperation == MODEL_OPERATION_UPDATE 
		IF (!Empty(FwFldGet("NJK_PERDES") ) )
			If !Empty(oNJJ:Getvalue('NJJ_QPAREC'))
				DbSelectArea("NKJ")
				DbSetOrder(1)
				If Dbseek(xFilial("NKJ")+oNJJ:Getvalue('NJJ_QPAREC'))
					If NKJ->NKJ_LIBQLD == '1'	//1=SIM 
						lOkFoco := .F.
					EndIf 
				EndIf
			EndIf			
		EndIF
	EndIf

	oModel:GetModel("NJKUNICO"):GetStruct():SetProperty( '*' , MODEL_FIELD_WHEN, {||lOkFoco} )
	RestArea( aAreaAtu )
Return ( lOKFoco )

/** {Protheus.doc} fNJKMsgGri
Validação para mensagem da grid

@param.:  oModel, oView
@return:  lOKFoco
@author:  Ana Laura Olegini
@since.:  17/12/2015
@Uso...:  OGA250 - Romaneio
*/
Static Function fNJKMsgGri(oModel,oView)
	Local aAreaAtu		:= GetArea()
	//Local oModel		:= FwModelActive()
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )
	Local nOperation	:= oModel:GetOperation()
	Local lOKFoco		:= .T.

	//Validação para alteração [Parecer Qualidade]
	If nOperation == MODEL_OPERATION_UPDATE 
		//IF (!Empty(FwFldGet("NJK_PERDES") ) )
		If !Empty(oNJJ:Getvalue('NJJ_QPAREC'))
			DbSelectArea("NKJ")
			DbSetOrder(1)
			If Dbseek(xFilial("NKJ")+oNJJ:Getvalue('NJJ_QPAREC'))
				If NKJ->NKJ_LIBQLD == '1'	//1=SIM 
					Help(, , STR0021, , STR0193, 1, 0 )	//"AJUDA""Esse romaneio esta aprovado pelo parecer da qualidade. Não pode ser alterado tabela e/ou classificação."	
					lOkFoco := .F.
				EndIf 
			EndIf
		EndIf			
		//EndIF
	EndIf			
	RestArea( aAreaAtu )			
Return ( lOKFoco )

/** {Protheus.doc} OG250Lot
Verifica se produto possui rastro por lote e campo NJM_LOTCTL esta vazio

Retorno:    .t. ou .f. 
@author: 	Ana Laura Olegini
@since: 	15/02/2016
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OG250Lot()
	Local aAreaAtu	:= GetArea()
	Local oModel	:= FWModelActive()
	Local oNJM		:= oModel:GetModel( "NJMUNICO" )
	Local cProduto	:= oNJM:Getvalue('NJM_CODPRO')
	Local cLote		:= oNJM:GetValue( "NJM_LOTCTL" )
	Local lRetorno	:= .T.

	If Rastro(cProduto,.F.) .And. Empty(cLote)
		Help( , , STR0021, , STR0207, 1, 0 ) //"AJUDA"#"Produto possui rastro por lote. Favor informar lote pra este produto!"
		lRetorno := .F.
	EndIf 

	RestArea( aAreaAtu )
Return( lRetorno )

/** {Protheus.doc} fVerifLote				   
Função para verificação de informações do lote

Retorno:    .T. ou .F. 
@author: 	Ana Laura Olegini
@since: 	15/02/2016
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function fVerifLote(cRomaneio, cItemRom)
	Local aAreaAtu	:= GetArea()
	Local lRetorno	:= .T.

	Local cTes		:= ''
	Local cProduto	:= ''
	Local cLote		:= ''
	Local cLocal	:= ''

	DbSelectArea("NJM")
	DbSetOrder(1)
	If Dbseek(xFilial("NJM")+cRomaneio+cItemRom) 
		cTes		:= NJM->NJM_TES	
		cProduto	:= NJM->NJM_CODPRO
		cLote		:= NJM->NJM_LOTCTL
		cLocal		:= NJM->NJM_LOCAL
		cTipRom		:= NJM->NJM_TIPO

		/*============================================================*\
		Se o produto controla lote, a Tes tem q movimentar Estoque 
		\*============================================================*/
		IF Rastro(cProduto,.F.) .And. Empty(cLote)
			DbSelectArea("SF4")
			DbSetOrder(1)
			If Dbseek(xFilial("SF4")+cTes) .And. SF4->F4_ESTOQUE=="N" .And. lRetorno
				Help( , , STR0021, , STR0208, 1, 0 ) //"AJUDA"#"TES informada não movimenta estoque. Favor informar uma TES com movimento de estoque."
				lRetorno := .F.
			EndIf
		EndIF		

		/*=======================================*\
		Verifica se é um Romaneio de Saída com 
		Data de Validade do Lote ok
		\*=======================================*/
		DbSelectArea("SD8")
		DbSetOrder(1)
		If Dbseek(xFilial("SD8")+cProduto+cLocal) .And. cTipRom $ "2|4|6|8" .And. lRetorno
			If SB8->B8_DTVALID < dDataBase 
				Help( , , STR0021, , STR0209, 1, 0 ) //"AJUDA"#"Lote esta vencido. Favor informar um lote válido."
				lRetorno := .F.
			EndIf
		EndIf
	Endif

	RestArea( aAreaAtu )
Return lRetorno


/** {Protheus.doc} sfPreValLin(oModelGrid, nLinha, cAcao, cCampo,xVrNovo,xVrNovo)			   
Rotina de Pre validação do modelo NJK(Classificação)

@Param..:	oModelGrid Modelo
@Param..:	nLinha Linha corrente
@Param..:	cAcao  Ação ("DELETE", "SETVALUE", e etc)
@Param..:	cCampo Campo atualizado
@Param..:	Vr. inserido no Campo
@Param..:	Vr. que do Cpos antes da Inserção do novo vr.
@Retorno:   lRet 
@Author.: 	Ana Laura Olegini
@Since..: 	23/03/2016
@Uso....: 	SIGAAGR - Originação de Grãos
*/
Function sfPreValLin(oNJK, nLinha, cAcao, cCampo,xVrNovo,xVrAnt)
	Local oModel    	:= FWModelActive()
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )
	Local oNJK			:= oModel:GetModel( "NJKUNICO" )
	Local aSaveLines  := FWSaveRows()
	Local lContinua		:= .T.

	//se lContinua = .T. e ação for modificação e campo for de resultado
	IF lContinua .AND. cAcao == 'SETVALUE' .AND. cCampo == "NJK_PERDES"	
		oNJK:SetValue( "NJK_RESINF" , '1' ) //1='INFORMADO'

		OGA250ATUG()
	EndIF

	If lExecAgoClas //se a função AGOCLASS esta em execução
		cClasRom := cDefClasDesc(oNJJ:GetValue("NJJ_TIPO")) //busca qual classificação rege os descontos 
		If cCampo == "NJK_PERDES" .and. (oNJK:GetValue( "NJK_TPCLAS") == cClasRom .or. empty(oNJK:GetValue( "NJK_TPCLAS")))
			lContinua := .f.  
		ElseIf cCampo == "NJK_BASDES" .and. (oNJK:GetValue( "NJK_TPCLAS") == cClasRom .or. empty(oNJK:GetValue( "NJK_TPCLAS")))
			lContinua := .f.
		endIf
	EndIf


	FWRestRows(aSaveLines)

Return(lContinua)

//-------------------------------------------------------------------
/*{Protheus.doc}OG250ROLL()
Evento Cancela no Processo de Ajuste a Valor Positivo / Negativo Societario
@author Vinicius Beche Pagung
@since  29/04/2016
*/
//-------------------------------------------------------------------

Static Function OG250ROLL()

	If __lSX8 
		RollBackSX8()
	EndIf

Return

/** {Protheus.doc} fAjusDcFis
Verifica se o Romaneio possui chave da nota fiscal, Caso o Romaneio estiver completo e sem chave, 
essa rotina irá associar a chave ao romaneio.

@param:     Nil
@return:    Nil
@author:    Vinícius Becher Pagung
@since:     30/03/2016
@Uso:       SIGAAGR
*/
/*
Static Function fAjusDcFis()
Local aAreaAtu      := GetArea()
Local oModel        := FwModelActive()
Local aCliFor       := {}
Local cTipoNF       := ""
Local cCliFor       := ""
Local cLoja         := ""

Private cAliasNJM   := ''  

cAliasNJM := GetNextAlias()
QryBaka := " SELECT NJM.NJM_TIPO, NJM.NJM_DOCNUM, NJM.NJM_DOCSER, NJM.NJM_PEDIDO, NJM.NJM_QTDFIS, NJM.NJM_CODENT, NJM.NJM_LOJENT, NJM.NJM_TES, NJM.R_E_C_N_O_"
QryBaka += " FROM " + RetSqlName('NJM')+ " NJM "
QryBaka += " WHERE NJM.D_E_L_E_T_ ='' "
QryBaka += " AND NJM.NJM_CHVNFE  = '' "
QryBaka += " AND NJM.NJM_STAFIS  = '2'"
QryBaka += " AND NJM.NJM_DOCSER != '' "
QryBaka += " AND NJM.NJM_DOCNUM != '' "
QryBaka := ChangeQuery(QryBaka)

If select("cAliasNJM") <> 0
cAliasNJM->( dbCloseArea() )
EndIf

dbUseArea(.T.,"TOPCONN",TCGenQry(,,QryBaka),cAliasNJM,.T.,.T.)
DbSelectArea( cAliasNJM )  
(cAliasNJM)->( dbGoTop() )

While .Not. (cAliasNJM)->( Eof() )

//Retorna o Cliente ou Fornecedor, conforme o tipo do movimento do romaneio
aCliFor := OGA250ClFr( (cAliasNJM)->NJM_CODENT, (cAliasNJM)->NJM_LOJENT, (cAliasNJM)->NJM_TES, (cAliasNJM)->NJM_TIPO, (cAliasNJM)->NJM_QTDFIS )
cTipoNF := aCliFor[ 1 ]
cCliFor := aCliFor[ 2 ]
cLoja   := aCliFor[ 3 ]

If (cAliasNJM)->NJM_TIPO $ "3|5|7|9" // Se for romaneio de ENTRADA
DbSelectArea( "SF1" )
DbSetOrder( 1 ) //F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
If DbSeek( xFilial( "SF1" ) + (cAliasNJM)->NJM_DOCNUM + (cAliasNJM)->NJM_DOCSER + cCliFor + cLoja )  
IF empty((cAliasNJM)->NJM_CHVNFE)
NJM->(dbGoTo(nRecno))
RecLock("NJM", .F.)
NJM->NJM_CHVNFE := SF1->SF1_CHVNFE
NJM->(MsUnlock)
EndIf
EndIf

Else    // Se for romaneio de SAIDA
DbSelectArea( "SC5" )
DbSetOrder( 1 ) //C5_FILIAL+C5_NUM
If DbSeek( xFilial( "SC5" ) + (cAliasNJM)->NJM_PEDIDO )

DbSelectArea( "SF2" )
DbSetOrder( 1 ) //F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
If DbSeek( xFilial( "SF2" ) + SC5->C5_NOTA + SC5->C5_SERIE + SC5->C5_CLIENTE + SC5->C5_LOJACLI )
IF empty((cAliasNJM)->NJM_CHVNFE)
NJM->(dbGoTo(nRecno))
RecLock("NJM", .F.)
NJM->NJM_CHVNFE := SF2->SF2_CHVNFE
NJM->(MsUnlock)
EndIf
EndIf
Endif
EndIf 
AGRDBSELSKIP(cAliasNJM)  
EndDo
RestArea( aAreaAtu )
Return( NIL )
*/
/*
+=================================================================================================+
| Função    : OGA250CP                                                                            |
| Descrição : Confirma carta de porte                                                             |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 05/02/2016                                                                          |
+=================================================================================================+                                                                           |  
*/
Function OGA250CP()
	Local nCarta := NJJ->NJJ_CARTA,nCTG := NJJ->NJJ_CODCTG,nPesoB,nOpc,cCodtr := Space(6)
	Private cNomtr := Space(40)
	Store 0 To nPesoB,nOpc

	DEFINE MSDIALOG oDlg FROM 50,40  TO 285,541 TITLE OemToAnsi(STR0211) Of oMainWnd PIXEL
	@5,4  Say OemToAnsi(STR0219)	 SIZE 45 ,9 Of oDlg PIXEL  							  										 	
	@5,50 MSGET nCarta 				 SIZE 55 ,9 Of oDlg PIXEL Valid Naovazio(nCarta) .and. Positivo(nCarta) Picture "@!" When .f.	 

	@5,120 Say OemToAnsi("CTG") 	 SIZE 10 ,9 Of oDlg PIXEL  
	@5,135 MSGET nCTG 					 SIZE 55 ,9 Of oDlg PIXEL Valid Naovazio(nCTG).and. Positivo(nCTG) 		 Picture "@!"	When .f.

	@20,4  Say OemToAnsi(STR0220) SIZE 40 ,9 Of oDlg PIXEL 
	@20,50 MSGET cCodtr  			 SIZE 12 ,9 Of oDlg PIXEL Valid OGA250VTR(cCodtr) F3 "SA4"					 Picture "@!"							 	
	@20,90 MSGET cNomtr  			 SIZE 120,9 Of oDlg PIXEL	      															 Picture "@!" When .f.

	@35,4 Say OemToAnsi(STR0221)	 SIZE 30 ,9 Of oDlg PIXEL 
	@35,50 MSGET nPesoB  			 SIZE 50 ,9 Of oDlg PIXEL Valid Naovazio(nPesoB) .and. Positivo(nPesoB) Picture "@E 99,999,999.99"

	DEFINE SBUTTON FROM 90,125 TYPE 1 ENABLE OF oDlg ACTION (nOpc := 1, If(!AGROBRICAMP({nCarta,nCTG,nPesoB,cCodtr}),nOpc := 0,oDlg:End()))
	DEFINE SBUTTON FROM 90,160 TYPE 2 ENABLE OF oDlg ACTION (oDlg:End())
	ACTIVATE MSDIALOG oDlg CENTERED

	If nOpc = 1

		DbSelectArea("NJJ")
		RecLock("NJJ",.f.)
		NJJ->NJJ_STACTP := "2"
		MsUnlock()

		Alert("CONFIMAÇÃO SOLICITADA")
		// Chamar a função para buscar os dados da carta e testar de houve erro
		// deve retornar : data,hora e código da operação
	Endif	
Return

/*
+=================================================================================================+
| Função    : OGA250VTR                                                                           |
| Descrição : Validação da transportadora                                                         |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 11/02/2016                                                                          |
+=================================================================================================+   
*/
Static Function OGA250VTR(cCod)
	cNomtr := Space(40)
	If !ExistCpo("SA4",cCod)
		Return .f.
	EndIf
	cNomtr := Posicione("SA4",1,xFilial("SA4")+cCod,"A4_NOME")
Return .T.

/*
+=================================================================================================+
| Função    : OGA250DD                                                                            |
| Descrição : Desvido da Destino                                                                  |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 11/02/2016                                                                          |
+=================================================================================================+                                                                           |  
*/
Function OGA250DD()
	Local nCarta := NJJ->NJJ_CARTA,nCTG := NJJ->NJJ_CODCTG,nPesoB,nOpc,cCodtr := Space(6),cCodDes := Space(6)
	Private cNomtr := Space(40),cNomDeN := Space(40)
	Store 0 To nPesoB,nOpc

	DEFINE MSDIALOG oDlg FROM 50,40  TO 285,541 TITLE OemToAnsi(STR0213) Of oMainWnd PIXEL
	@5,4  Say OemToAnsi(STR0219)	 SIZE 45 ,9 Of oDlg PIXEL  							  										 	
	@5,50 MSGET nCarta 				 SIZE 55 ,9 Of oDlg PIXEL Valid Naovazio(nCarta) .and. Positivo(nCarta) Picture "@!"	When .f. 

	@5,120 Say OemToAnsi("CTG") 	 SIZE 10 ,9 Of oDlg PIXEL  
	@5,135 MSGET nCTG 					 SIZE 55 ,9 Of oDlg PIXEL Valid Naovazio(nCTG).and. Positivo(nCTG)		 Picture "@!" When .f.	

	@20,4  Say OemToAnsi(STR0220) SIZE 40 ,9 Of oDlg PIXEL 
	@20,50 MSGET cCodtr  			 SIZE 12 ,9 Of oDlg PIXEL Valid OGA250VTR(cCodtr) F3 "SA4"					 Picture "@!"							 	
	@20,90 MSGET cNomtr  			 SIZE 120,9 Of oDlg PIXEL																	  	 Picture "@!" When .f.

	@35,4  Say OemToAnsi(STR0221) SIZE 30 ,9 Of oDlg PIXEL 
	@35,50 MSGET nPesoB  			 SIZE 50 ,9 Of oDlg PIXEL Valid Naovazio(nPesoB) .and. Positivo(nPesoB) Picture "@E 99,999,999.99"

	@50,4  Say OemToAnsi(STR0222) SIZE 40 ,9 Of oDlg PIXEL 
	@50,50 MSGET cCodDes  			 SIZE 12 ,9 Of oDlg PIXEL Valid Naovazio(cCodDes)									 Picture "@!"
	@50,90 MSGET cNomDeN  			 SIZE 120,9 Of oDlg PIXEL																	  	 Picture "@!" When .f.

	DEFINE SBUTTON FROM 90,125 TYPE 1 ENABLE OF oDlg ACTION (nOpc := 1, If(!AGROBRICAMP({nCarta,nCTG,nPesoB,cCodtr,cCodDes}),nOpc := 0,oDlg:End()))
	DEFINE SBUTTON FROM 90,160 TYPE 2 ENABLE OF oDlg ACTION (oDlg:End())
	ACTIVATE MSDIALOG oDlg CENTERED

	If nOpc = 1
		DbSelectArea("NJJ")
		RecLock("NJJ",.f.)
		NJJ->NJJ_STACTP := "4"
		MsUnlock()

		Alert("CONFIMAÇÃO DO NOVO DESTINO")
		// Chamar a função para buscar os dados do novo destino e testar de houve erro
		// deve retornar : data,hora e código da operação 
	EndIf	
Return

/*
+=================================================================================================+
| Função    : OGA250CD                                                                            |
| Descrição : Validação e envio de informações para buscar os dados confirmação definitivaHTML...)|
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 11/02/2016                                                                          |
+=================================================================================================+                                                                           |  
*/
Function OGA250CD()
	Local nCarta := NJJ->NJJ_CARTA,nCTG := NJJ->NJJ_CODCTGnPesoB,nOpc,cCodes := Space(6),cEstabe := Space(6),cCodSa := Space(15)
	Private cNomEst := Space(40),cNomEsp := cNomEst
	Store 0 To nPesoB,nOpc

	DEFINE MSDIALOG oDlg FROM 50,40  TO 285,541 TITLE OemToAnsi(STR0212) Of oMainWnd PIXEL
	@5,4  Say OemToAnsi(STR0219)	  SIZE 45 ,9 Of oDlg PIXEL  							  										 	
	@5,50 MSGET nCarta 				  SIZE 55 ,9 Of oDlg PIXEL Valid Naovazio(nCarta) .and. Positivo(nCarta) Picture "@!" When .f.

	@5,120 Say OemToAnsi("CTG") 	  SIZE 10 ,9 Of oDlg PIXEL  
	@5,135 MSGET nCTG 					  SIZE 55 ,9 Of oDlg PIXEL Valid Naovazio(nCTG).and. Positivo(nCTG) 			Picture "@!" When .f.

	@20,4  Say OemToAnsi(STR0223)  SIZE 40 ,9 Of oDlg PIXEL 
	@20,50 MSGET cEstabe  			  SIZE 12 ,9 Of oDlg PIXEL Valid Naovazio(cEstabe)									Picture "@!"		
	@20,90 MSGET cNomEst  			  SIZE 120,9 Of oDlg PIXEL																	   	Picture "@!" When .f.	

	@35,4  Say OemToAnsi(STR0224)  SIZE 40 ,9 Of oDlg PIXEL 
	@35,50 MSGET cCodes  			  SIZE 12 ,9 Of oDlg PIXEL Valid Naovazio(cCodes)										Picture "@!"	
	@35,90 MSGET cNomEsp  			  SIZE 120,9 Of oDlg PIXEL																	   	Picture "@!" When .f.	

	@50,4  Say OemToAnsi(STR0225)  SIZE 40 ,9 Of oDlg PIXEL 
	@50,50 MSGET cCodSa  			  SIZE 60 ,9 Of oDlg PIXEL Valid ExistCpo("NJU",cCodSa) F3 "NJU"			   Picture "@!"

	@50,115 Say OemToAnsi(STR0221) SIZE 30 ,9 Of oDlg PIXEL 
	@50,145 MSGET nPesoB  			  SIZE 50 ,9 Of oDlg PIXEL Valid Naovazio(nPesoB) .and. Positivo(nPesoB)	 Picture "@E 99,999,999.99"

	DEFINE SBUTTON FROM 90,125 TYPE 1 ENABLE OF oDlg ACTION (nOpc := 1, If(!AGROBRICAMP({nCarta,nCTG,nPesoB,cCodes,cEstabe,cCodSa}),nOpc := 0,oDlg:End()))
	DEFINE SBUTTON FROM 90,160 TYPE 2 ENABLE OF oDlg ACTION (oDlg:End())
	ACTIVATE MSDIALOG oDlg CENTERED

	If nOpc = 1

		DbSelectArea("NJJ")
		RecLock("NJJ",.f.)
		NJJ->NJJ_STACTP := "3"
		MsUnlock()

		Alert("CONFIMAÇÃO DEFINITIVA DA CARTA DE PORTE")	
		// Chamar a função para buscar os dados do novo destino e testar de houve erro
		// deve retornar : data,hora,carta e CTG 
	EndIf	
Return

/*
+=================================================================================================+
| Função    : OGA250DE                                                                            |
| Descrição : Validação e envio de informações para buscar os dados confirmação definitivaHTML...)|
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 11/02/2016                                                                          |
+=================================================================================================+                                                                           |  
*/
Function OGA250DE()
	Local nCarta := NJJ->NJJ_CARTA,nCTG := NJJ->NJJ_CODCTGnPesoB,nOpc,cCodes := Space(6),cLocal := Space(12),cCodesN := Space(6),cEstabe := Space(6)
	Private cNomDes,cNomLoc,cNomeEst,cNomDeN
	Store Space(40) To cNomDes,cNomLoc,cNomEst,cNomDeN 
	Store 0 To nPesoB,nOpc

	DEFINE MSDIALOG oDlg FROM 50,40  TO 285,541 TITLE OemToAnsi(STR0214) Of oMainWnd PIXEL
	@5,4  Say OemToAnsi(STR0219)	 SIZE 45 ,9 Of oDlg PIXEL  							  										 	
	@5,50 MSGET nCarta 				 SIZE 55 ,9 Of oDlg PIXEL Valid Naovazio(nCarta) .and. Positivo(nCarta) Picture "@!" When .f.	 

	@5,120 Say OemToAnsi("CTG")	 SIZE 10 ,9 Of oDlg PIXEL  
	@5,135 MSGET nCTG  				 SIZE 55 ,9 Of oDlg PIXEL Valid Naovazio(nCTG).and. Positivo(nCTG)      Picture "@!" When .f.

	@20,4  Say OemToAnsi(STR0222) SIZE 40 ,9 Of oDlg PIXEL 
	@20,50 MSGET cCodes  			 SIZE 12 ,9 Of oDlg PIXEL Valid Naovazio(cCodes)									   Picture "@!"		
	@20,90 MSGET cNomDes  			 SIZE 120,9 Of oDlg PIXEL 		                									   Picture "@!" When .f.				

	@35,4  Say OemToAnsi(STR0226) SIZE 40 ,9 Of oDlg PIXEL 
	@35,50 MSGET cLocal  			 SIZE 20 ,9 Of oDlg PIXEL Valid Naovazio(cLocal)									 	Picture "@!"
	@35,90 MSGET cNomLoc  			 SIZE 120,9 Of oDlg PIXEL 																		Picture "@!" When .f.

	@50,4 Say OemToAnsi(STR0221)	 SIZE 30 ,9 Of oDlg PIXEL 
	@50,50 MSGET nPesoB  			 SIZE 50 ,9 Of oDlg PIXEL Valid Naovazio(nPesoB) .and. Positivo(nPesoB) Picture "@E 99,999,999.99"

	@65,4  Say OemToAnsi(STR0223) SIZE 40 ,9 Of oDlg PIXEL 
	@65,50 MSGET cEstabe  			 SIZE 20 ,9 Of oDlg PIXEL Valid Naovazio(cEstabe)									Picture "@!"
	@65,90 MSGET cNomEst  			 SIZE 120,9 Of oDlg PIXEL																		Picture "@!" When .f.	

	@80,4  Say OemToAnsi(STR0227) SIZE 40 ,9 Of oDlg PIXEL 
	@80,50 MSGET cCodesN  			 SIZE 20 ,9 Of oDlg PIXEL Valid Naovazio(cCodesN)									Picture "@!"
	@80,90 MSGET cNomDeN  			 SIZE 120,9 Of oDlg PIXEL																		Picture "@!" When .f.	

	DEFINE SBUTTON FROM 100,125 TYPE 1 ENABLE OF oDlg ACTION (nOpc := 1, If(!AGROBRICAMP({nCarta,nCTG,nPesoB,cCodes,cLocal,cCodesN,cEstabe}),nOpc := 0,oDlg:End()))
	DEFINE SBUTTON FROM 100,160 TYPE 2 ENABLE OF oDlg ACTION (oDlg:End())
	ACTIVATE MSDIALOG oDlg CENTERED

	If nOpc = 1

		DbSelectArea("NJJ")
		RecLock("NJJ",.f.)
		NJJ->NJJ_STACTP := "5"
		MsUnlock()

		Alert("CONFIMAÇÃO DESVIO PARA OUTRO ESTABELECIMENTO")
		// Chamar a função para buscar os dados do novo destino e testar de houve erro
		// deve retornar : data,hora,carta,CTG e número da solicitação 
	EndIf
Return

/*
+=================================================================================================+
| Função    : OGA250EC                                                                            |
| Descrição : Validação e rechazar CTG                                                   (HTML...)|
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 11/02/2016                                                                          |
+=================================================================================================+                                                                           |  
*/
Function OGA250EC()
	Local oMsg,nCarta := NJJ->NJJ_CARTA,nCTG := NJJ->NJJ_CODCTG,nOpc := 0,cMotivo := CriaVar("NK9_MSGMEM")

	DEFINE MSDIALOG oDlg FROM 50,40  TO 285,541 TITLE OemToAnsi(STR0215) Of oMainWnd PIXEL
	@5,4  Say OemToAnsi(STR0219)	 SIZE 45 ,9  Of oDlg           PIXEL  							  										 	
	@5,50 MSGET nCarta					 SIZE 55 ,9  Of oDlg           PIXEL Valid Naovazio(nCarta) .and. Positivo(nCarta) Picture "@!" When .f.	 

	@5,120 Say OemToAnsi("CTG")	 SIZE 10 ,9  Of oDlg           PIXEL  
	@5,135 MSGET nCTG					 SIZE 55 ,9  Of oDlg           PIXEL Valid Naovazio(nCTG).and. Positivo(nCTG)      Picture "@!" When .f.	

	@20,4  Say OemToAnsi(STR0228) SIZE 40 ,9  Of oDlg           PIXEL
	@20,50 GET oMsg Var cMotivo	 SIZE 180,80 Of oDlg Multiline PIXEL Valid Naovazio(cMotivo)

	DEFINE SBUTTON FROM 105,125 TYPE 1 ENABLE OF oDlg ACTION (nOpc := 1, If(!AGROBRICAMP({nCarta,nCTG,cMotivo}),nOpc := 0,oDlg:End()))
	DEFINE SBUTTON FROM 105,160 TYPE 2 ENABLE OF oDlg ACTION (oDlg:End())
	ACTIVATE MSDIALOG oDlg CENTERED				

	If nOpc = 1

		DbSelectArea("NJJ")
		RecLock("NJJ",.f.)
		NJJ->NJJ_STACTP := "8"
		MsUnlock()

		Alert("CONFIMAÇÃO RECAHZAR CTG")
		// Chamar a função para buscar os dados do novo destino e testar de houve erro
		// deve retornar : data,hora,carta,Código transação e número da solicitação 
	Endif	
Return

/*
+=================================================================================================+
| Função    : OGA250RECH                                                                          |
| Descrição : Validação e rechazar CTG (Origem ou Destino)                               (HTML...)|
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 15/02/2016                                                                          |
+=================================================================================================+                                                                           |  
*/
Function OGA250RECH(lOrigem)
	Local oMsg,nCarta := NJJ->NJJ_CARTA,nCTG := NJJ->NJJ_CODCTG,nOpc := 0,nKMSR := 0
	Local cTitulo := If(lOrigem,STR0217,STR0216)	
	Local cLocal  := Space(6),cOrigem := Space(6),cLocalD := Space(6),cDestino := Space(6),cDesnata := Space(6),cDestinoN := Space(6)
	Local nTipoD  := If(lOrigem,1,2)

	DEFINE MSDIALOG oDlg FROM 50,40  TO 405,541 TITLE OemToAnsi(cTitulo) Of oMainWnd  PIXEL
	@2,5 TO 33,250 LABEL STR0229							Of oDlg PIXEL
	@15,10  Say OemToAnsi(STR0219)	SIZE 45,9		Of oDlg PIXEL  							  										 	
	@15,60 MSGET nCarta 					SIZE 55,9		Of oDlg PIXEL Valid Naovazio(nCarta) .and. Positivo(nCarta)	Picture "@!" When .f.	 

	@15,140 Say OemToAnsi("CTG")		SIZE 10,9		Of oDlg PIXEL  
	@15,155 MSGET nCTG  					SIZE 55,9		Of oDlg PIXEL Valid Naovazio(nCTG).and. Positivo(nCTG)			Picture "@!" When .f.	

	@40,5 TO 180,250 LABEL STR0230 Of oDlg PIXEL
	@50,009 RADIO oRad VAR nTipoD ITEMS STR0231,STR0232 3D SIZE 120,10 of oDlg Pixel	when .f.
	@75,7 TO 100,245 LABEL " "+STR0231+" "			Of oDlg PIXEL
	@85,15 Say OemToAnsi(STR0233)	SIZE 65,9		Of oDlg PIXEL  							  										 	
	@85,70 MSGET cOrigem 				SIZE 55,9		Of oDlg PIXEL 																		Picture "@!" When lOrigem	 

	@85,130 Say OemToAnsi(STR0234)	SIZE 65,9		Of oDlg PIXEL  							  										 	
	@85,185 MSGET cLocal 				SIZE 55,9		Of oDlg PIXEL	          															Picture "@!" When lOrigem	 

	@105,7 TO 145,245 LABEL " "+STR0232+" "   	Of oDlg Pixel
	@115,15 Say OemToAnsi(STR0235)	SIZE 65,9		Of oDlg PIXEL  							  										 	
	@115,70 MSGET cDestino 				SIZE 55,9 		Of oDlg PIXEL																			Picture "@!" When !lOrigem	 

	@115,130 Say OemToAnsi(STR0236)	SIZE 65,9 		Of oDlg PIXEL  							  										 	
	@115,185 MSGET cLocalD 				SIZE 55,9 		Of oDlg PIXEL																			Picture "@!" When !lOrigem	 

	@130,15 Say OemToAnsi(STR0237)	SIZE 65,9 		Of oDlg PIXEL  							  										 	
	@130,70 MSGET cDestinoN				SIZE 55,9		Of oDlg PIXEL																			Picture "@!" When !lOrigem	 

	@130,130 Say OemToAnsi(STR0238)	SIZE 65,9		Of oDlg PIXEL  							  										 	
	@130,185 MSGET cDesnata				SIZE 55,9		Of oDlg PIXEL																			Picture "@!" When !lOrigem

	@150,10 Say OemToAnsi(STR0239)	SIZE 65,9		Of oDlg PIXEL  							  										 	
	@150,70 MSGET nKMSR     			SIZE 55,9		Of oDlg PIXEL Valid Naovazio(nKMSR) .and. Positivo(nKMSR)		Picture "@E 99,999,999.99"

	DEFINE SBUTTON FROM 160,155 TYPE 1 ENABLE OF oDlg ACTION (nOpc := 1,;
	If(!AGROBRICAMP(If(lOrigem,{nCarta,nCTG,cOrigem,cLocal,nKMSR},{nCarta,nCTG,cDestino,cLocalD,cDestinoN,cDesnata,nKMSR})),nOpc := 0,oDlg:End()))
	DEFINE SBUTTON FROM 160,190 TYPE 2 ENABLE OF oDlg ACTION (oDlg:End())
	ACTIVATE MSDIALOG oDlg CENTERED		 

	If nOpc = 1

		DbSelectArea("NJJ")
		RecLock("NJJ",.f.)
		NJJ->NJJ_STACTP := If(lOrigem,"7","6")
		MsUnlock()

		Alert(cTitulo)
		// Chamar a função para buscar os dados do novo destino e testar de houve erro
		// deve retornar : data,hora,carta,Código transação e número da solicitação

	Endif
Return .t. 

/** {Protheus.doc} OGA250ENT
Descrição:  Validação para verificar se entidade está valida
@param:     Nil
@author:    Ana Laura Olegini
@since:     03/05/2016
@Uso:       OGA260 
*/
Function OGA250ENT()
	Local aAreaAtu  := GetArea()
	Local lContinua := .T.
	Local oModel    := FwModelActive()
	Local oNJJ 		:= oModel:GetModel("NJJUNICO")
	Local oNJM 		:= oModel:GetModel("NJMUNICO")

	Local cTipo		:= oNJJ:GetValue("NJJ_TIPO")
	Local cCodEnt   := oNJJ:GetValue("NJJ_CODENT")
	Local cLojEnt   := oNJJ:GetValue("NJJ_LOJENT")   
	Local cTes		:= oNJJ:GetValue("NJJ_TES") 
	Local nQtdFis	:= oNJJ:GetValue("NJJ_QTDFIS") 

	If !Empty(cCodEnt)
		//Acessa a tabela de entidades para a verificação
		DbSelectArea("NJ0") // Entidades
		NJ0->(dbSetOrder(1))
		If NJ0->(dbSeek(xFilial("NJ0")+cCodEnt+cLojEnt))
			//Verifica se esta ativo
			If NJ0->(NJ0_ATIVO) == '2' // 1=Ativo; 2=Inativo
				Help(,,STR0026,,STR0068+NJ0->(NJ0_CODENT)+" "+NJ0->(NJ0_LOJENT),1,0) 		//"AJUDA"#"Cadastro de Entidade está INATIVO e não pode ser usado para esta função. Verifique o cadastro da entidade: "
				Return( .F. )
			EndIf		

			/*  Emerson Retirado a  validação pois a mesma será feita no momento de atualziar/confirmar o romaneio.
			//Retorna o Cliente ou Fornecedor, conforme o tipo do movimento do romaneio
			aCliFor := OGA250ClFr( cCodEnt, cLojEnt, cTes, cTipo, nQtdFis )
			cTipoNF	:= aCliFor[ 1 ]
			cCliFor	:= aCliFor[ 2 ]
			cLoja 	:= aCliFor[ 3 ]
			cAliasE	:= aCliFor[ 4 ]

			lContinua := AgrEntidOk( cAliasE, cCliFor, cLoja )

			If lContinua
			*/
			oNJM:SetValue( "NJM_CODENT", oNJJ:GetValue( "NJJ_CODENT" ) )
			oNJM:SetValue( "NJM_LOJENT", oNJJ:GetValue( "NJJ_LOJENT" ) )
			oNJJ:SetValue( "NJJ_ENTENT", oNJJ:GetValue( "NJJ_CODENT" ) )
			oNJJ:SetValue( "NJJ_ENTLOJ", oNJJ:GetValue( "NJJ_LOJENT" ) )	

		EndIf
	EndIf
	RestArea (aAreaAtu)
Return(lContinua)

/** {Protheus.doc} PosModelo
Função que valida o modelo de dados após a confirmação

@param:     oModel - Modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Equipe Agroindustria
@since:     12/05/2016
@Uso:       OGA250
*/
Static Function PosModelo( oModel )
	Local lContinua     := .T.
	Local nOperation    := oModel:GetOperation()
	Local oNJJ 			:= oModel:GetModel("NJJUNICO")

	If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE
		//Função para validar entidade 
		lContinua := OGA250ENT() 

		If __lLib1221 .and. lExecAgoClas .and. oNJJ:GetValue('NJJ_TIPO') == "4" .and. (Empty(oNJJ:GetValue('NJJ_DATCHE')) .OR. Empty(StrTran(oNJJ:GetValue('NJJ_HORCHE' ),":")) )
			Help(" ", 1, "OGA250DTHRCHEG") //##Problema: O campo Data Chegada ou o campo Hora Chegada não foi informado. ##Solução: Informe o campo Data Chegada e o campo Hora Chegada. 
			lContinua := .F.
		EndIf		
	EndIf	

Return(lContinua)

/*{Protheus.doc} OGA250DES
Função para tratar quando o tipo for Faixa ou Percentual 
da tabela de classificação/descontos
Função validação do campo NJK_PERDES

@author 	ana.olegini
@since 		23/06/2016
@version 	1.0
@return 	lContinua, Lógico [.T. = True - .F. = Falso]
*/
Function OGA250DES()
	Local lContinua := .T.
	Local oModel	:= FwModelActive()
	Local oNJJ 		:= oModel:GetModel("NJJUNICO")
	Local oNJK		:= oModel:GetModel("NJKUNICO")

	Local cTabela	:= oNJJ:GetValue("NJJ_TABELA")
	Local cDescon	:= oNJK:GetValue("NJK_CODDES")
	Local nPerDes	:= oNJK:GetValue("NJK_PERDES")

	Local cTipoRes	:= Posicione( "NNJ", 1, xFilial("NNJ") + cTabela + cDescon, "NNJ_TIPRES" )
	Local nPerIni	:= Posicione( "NNK", 1, xFilial("NNK") + cTabela + cDescon, "NNK_PERINI" )
	Local nPerFim	:= Posicione( "NNK", 1, xFilial("NNK") + cTabela + cDescon, "NNK_PERFIM" )

	//-- Se o Tipo do Resultado for Percentual [P]
	If cTipoRes == "P"
		//-- Se o Percentual Inicial OU Final for maior que 99.99 - retorna Falso
		If nPerDes > 99.99 
			lContinua := .F.
			oModel:GetModel():SetErrorMessage( oNJJ:GetId(), , oNJJ:GetId(), "", "", STR0287, STR0288, "", "")	//"O tipo de resultado é percentual."#"Por Favor, informe um valor até 99,99"	
		EndIf 		
	EndIf 

	//-- Se o Tipo do Resultado for Faixa [F]
	If cTipoRes == "F"
		//-- Se a Faixa Inicial OU Final for maior que 99999.99 - retorna Falso
		If nPerDes > 99999.99 
			lContinua := .F.
			oModel:GetModel():SetErrorMessage( oNJJ:GetId(), , oNJJ:GetId(), "", "", STR0289, STR0290, "", "")	//"O tipo de resultado é faixa."#"Por Favor, informe um valor até 99999,99"
		EndIf 		
	EndIf 

Return(lContinua)

/*{Protheus.doc} fQtfixCtr
Função que Retorna a Qtidade Fixada Total do Contrato 
@author 	Emerson Coelho
@since 		04/08/2016
@return 	nQtFix -> Qtidadade Fixada
*/
Static Function fQtFixCtr( cCodctr )
	Local  cQryNN8 	:= GetNextAlias()
	Local  nQtFixada	:= 0

	BeginSql Alias cQryNN8
		SELECT 
		SUM(NN8_QTDFIX) as NN8_QTDFIX
		FROM 	%Table:NN8% NN8
		WHERE 	NN8.%notDel%
		AND NN8_FILIAL = %XFilial:NN8%
		AND NN8_CODCTR = %exp:cCodctr%
		AND NN8_TIPOFX = '1'
	EndSQL

	nQtFixada := (cQryNN8)->NN8_QTDFIX

Return( nQtFixada )			

/*/{Protheus.doc} ItensClass
//TODO Descrição auto-gerada.
@author rafael.kleestadt
@since 05/04/2017
@version undefined
@param aDescont, array, descricao
@type function
/*/
Static Function ItensClass(aDescont)
	Local oModel    := FwModelActive()
	Local oFldNJJ   := oModel:GetModel( "NJJUNICO" )
	Local oGrdNJK   := oModel:GetModel( "NJKUNICO" )
	Local nCount    := 0
	Local nCountNJJ := NNJ->(RECCOUNT())
	Local nCount2   := 1
	Local nX

	If SuperGetMV( "MV_AGOCLAS",, .F. )
		nCount2 := 2
	EndIf

	For nX := 1 To nCount2  

		dbSelectArea( 'NNJ' ) // Itens da tabela de classificação 
		dbSetOrder( 2 )
		dbGoTop()
		If dbSeek( xFilial( 'NNJ' ) + NNI->( NNI_CODIGO ) )

			While .Not. Eof() .And. NNJ->( NNJ_FILIAL ) = xFilial('NNJ') .And. NNJ->( NNJ_CODTAB ) = NNI->( NNI_CODIGO )

				nCount++
				cItem := StrZero( nCount, TamSX3( "NJK_ITEM" )[1] )
				if nCount <= oGrdNJK:Length() 
					oGrdNJK:GoLine( nCount )
					oGrdNJK:UnDeleteLine()
				Else
					oGrdNJK:AddLine()
				EndIf

				oGrdNJK:SetValue( "NJK_ITEM" 	, cItem 	)
				oGrdNJK:SetValue( "NJK_CODDES"	, NNJ_CODDES)
				oGrdNJK:SetValue( "NJK_OBRGT"	, NNJ_OBRGT )
				oGrdNJK:SetValue( "NJK_RESINF"	, '2' )	//gravar como "2=Não Informado" - campo é tratado na função sfPreValLin

				/** Carrega matriz de melhoramento de descontos */
				If NNJ->( NNJ_MATRIZ ) = "1"; aMtzDes[ 1, 1 ] := NNJ->( NNJ_CODDES ); EndIf
				If NNJ->( NNJ_MATRIZ ) = "2"; aMtzDes[ 2, 1 ] := NNJ->( NNJ_CODDES ); EndIf
				If NNJ->( NNJ_MATRIZ ) = "3"; aMtzDes[ 3, 1 ] := NNJ->( NNJ_CODDES );	EndIf

				//				If !Empty(aDescont)
				//					nY := aScan( aDescont, { | x | AllTrim( x[ 1 ] ) = AllTrim( NNJ->( NNJ_CODDES ) ) } )
				//					If nY != 0
				//						If !empty(aDescont[ nY, 2 ])
				//							oGrdNJK:LoadValue( "NJK_PERDES", aDescont[ nY, 2 ] )
				//							oGrdNJK:LoadValue( "NJK_RESINF", aDescont[ nY, 3 ] )
				//						EndIf
				//					EndIf
				//				EndIf

				If nX != 1
					oGrdNJK:LoadValue( "NJK_TPCLAS", "2" )
				Else
					oGrdNJK:LoadValue( "NJK_TPCLAS", "1" )	
				EndIf

				dbSkip()
			EndDo
			//Seta o status da classificacao como não classificado
			oFldNJJ:SetValue( "NJJ_STSCLA", "0" )

		EndIf
	Next nX 
Return()

/*/{Protheus.doc} PosFldNJK
//TODO Descrição auto-gerada.
@author rafael.kleestadt - DAGROGAP-446
@since 05/04/2017
@version undefined
@param cCodCtr, characters, descricao
@type function
/*/
Static Function PosFldNJK(cCodCtr)	
	Local lRetorno  := .t.
	Local nX        := 0	
	Local aAreaAtu 	:= GetArea()
	Local aAreaNJJ 	:= NJJ->( GetArea() )
	Local aAreaNJK 	:= NJK->( GetArea() )
	Local cClassCtr := cDefClasDesc(NJJ->(NJJ_TIPO)) //Obtem o mandante da classificação para calculo dos descontos - DAGROGAP-514

	DbSelectArea( "NJK" ) // Classificaçõe do romaneio
	DbSetOrder( 1 ) //NJK_FILIAL+NJK_CODROM+NJK_ITEM
	dbGoTop()
	If dbSeek( xFilial( "NJK" ) + NJJ->( NJJ_CODROM ) )	
		While .Not. Eof() .And. xFilial( "NJK" ) + NJJ->(NJJ_CODROM) == NJK->(NJK_FILIAL) + NJK->(NJK_CODROM) 
			nX++
			If cClassCtr = NJK->(NJK_TPCLAS)
				If Empty(NJK->(NJK_PERDES)) .And. NJK->(NJK_OBRGT) = "1"
					Help(, , STR0021, , STR0326, 1, 0 )
					lRetorno := .f.
					Exit
				EndIf
			EndIf
			dbSkip()
		EndDo
	EndIf 
	RestArea( aAreaNJJ )
	RestArea( aAreaNJK )

Return(lRetorno)


/*/{Protheus.doc} AGOCLAS
Função que permite após romaneio confirmado a atualização
do peso fisico e a classificação fisica ou fiscal

@author claudineia.reinert	
@since 17/05/2017
@version 1.0
@type function
/*/
Function AGOCLAS()
	Local aCoors    := FWGetDialogSize(oMainWnd) //array com tamanho da window
	Local oFWMVCWindo
	Local oStruNJK 	
	Local oView
	Local oModel    
	Local aAreaAtu  	:= GetArea()
	Private nPeso3Ant := NJJ->NJJ_PESO3	

	If !lChkAgoClas //se parametro não estiver ativo
		Help(, , STR0021, , STR0333, 1, 0 )
		Return .f.	 
	ElseIf !(NJJ->( NJJ_TIPO ) $ "4|5") //se romaneio não for 4-venda e 5-compra
		Help(, , STR0021, , STR0332, 1, 0 )
		Return .f.	
	ElseIf  NJJ->( NJJ_STATUS ) != "3" //se romaenio não for 3-confirmado
		Help(, , STR0021, , STR0108+NJJ->( NJJ_STATUS ) + " - " + X3CboxDesc( "NJJ_STATUS", NJJ->( NJJ_STATUS ) ), 1, 0,) //"HELP"##"Operação não permitida para Romaneio com status "
		Return .f.	
	Else 
		lF10Exec := .f.
		lExecAgoClas := .T. //seta variavel para informar que a função AgoClas esta em execução

		//oModel	:= FWLoadModel( "OGA250" )
		//oModel:SetOperation(MODEL_OPERATION_UPDATE)
		//oModel:Activate()	

		oView :=  FWLoadView( "OGA250" ) //carrega a view do OGA250
		//oView:SetModel(oModel)
		oView:SetOperation(MODEL_OPERATION_UPDATE) //se que é alteração para a view
		oStrucNJK := oView:GetViewStruct("NJKUNICO") //carrega a estrutura da NJK da view
		oStrucNJK:SetProperty( "NJK_BASDES" , MVC_VIEW_CANCHANGE, .T. )
		If __lLib1221 
			oStrucNJJ := oView:GetViewStruct("NJJUNICO") //carrega a estrutura da NJJ da view
			oStrucNJJ:SetProperty( "NJJ_DATCHE" , MVC_VIEW_CANCHANGE, .T. )
			oStrucNJJ:SetProperty( "NJJ_HORCHE" , MVC_VIEW_CANCHANGE, .T. )
		EndIf

		//DESABILITA FOLDERS QUE NÃO DEVEM APARECER, DEVE APARECER APENAS PESAGEM E CLASSIFICAÇÃO
		oView:SetAfterViewActivate({|oModel|oView:HideFolder("V250_NJJ",1,1),oView:HideFolder("V250_NJJ",2,1),oView:HideFolder("V250_NJJ",4,1),oView:HideFolder("V250_NJJ",5,1),oView:HideFolder("GRADES",2,2),oView:HideFolder("GRADES",3,2)})

		oFWMVCWindow := FWMVCWindow():New()
		oFWMVCWindow:SetUseControlBar(.T.)
		oFWMVCWindow:SetView(oView)
		oFWMVCWindow:SetCentered(.T.)
		oFWMVCWindow:SetPos(aCoors[1],aCoors[2])
		oFWMVCWindow:SetSize(aCoors[3],aCoors[4])

		aButtons  := {{.F.,nil},{.f.,nil},{.f.,nil},{.f.,nil},{.f.,nil},{.f.,nil}, {.T.,nil},{.T.,nil},{.f.,nil},{.f.,nil},{.f.,nil},;
		{.f.,nil},{.f.,nil},{.f.,nil},{.f.,nil},{.f.,nil},{.f.,nil},{.f.,nil},{.f.,nil},{.f.,nil},{.f.,nil}}
		oFWMVCWindow:Activate(,,abuttons) 
		//oFWMVCWindow:Activate()      

		oView:DeActivate()
		FreeObj(oView)
		oFWMVCWindow:DeActivate()
		FreeObj(oFWMVCWindow)

		//seta variavel para informar que a função AgoClas não esta mais em execução
		//necessario pois a variavel é private e mantem valor .t. se não setar .f. o que interfere na chamada de outras funções
		lExecAgoClas := .f. 

	EndIf 	

Return

/** {Protheus.doc} vlQtdPeso3
Função que valida a quantidade fisica - NJJ_PESO3

@author: 	claudineia.reinert	
@since: 	02/06/2017
@Uso: 		OGA250
*/
Function vlQtdPeso3(oModel)
	Local oNJM			:= oModel:GetModel( "NJMUNICO" )
	Local oNJJ			:= oModel:GetModel( "NJJUNICO" )
	Local cQryNNC		:= GetNextAlias() 
	Local aAreaAtu 		:= GetArea()
	Local aAreaNJR 		:= NJR->( GetArea() )
	Local nPeso3Ant 	:= NJJ->NJJ_PESO3
	Local nLinha
	Local nX

	BeginSql Alias cQryNNC
		Select NNC.NNC_CODROM, NNC.NNC_QTDENT ,SUM(NNC.NNC_QTDFIX) AS NNC_QTDTOTFIX
		From %table:NNC% NNC
		Where 
		NNC.%NotDel%  
		and NNC.NNC_FILIAL = %xFilial:NNC% 
		and NNC.NNC_CODROM = %Exp:oNJJ:GetValue( "NJJ_CODROM" )%
		GROUP BY NNC.NNC_CODROM, NNC.NNC_QTDENT
	EndSql

	(cQryNNC)->( dbGoTop() )
	If !(cQryNNC)->( Eof() )
		While !(cQryNNC)->( Eof() )
			If oNJJ:GetValue( "NJJ_PESO3" ) < (cQryNNC)->( NNC_QTDTOTFIX ) 

				Help( ,, STR0021,, STR0334, 1, 0)
				Return ( .f. )

			endif
			(cQryNNC)->( DbSkip() )
		EndDo   
	EndIf
	(cQryNNC)->( dbCloseArea() )

	dbSelectArea( "NJR" )
	dbSetOrder( 1 )
	If dbSeek( xFilial( "NJR" ) + oNJJ:GetValue( "NJJ_CODCTR" ) )
		IF  (NJJ->NJJ_TIPO == "4" ; 
		.and. ((NJR->NJR_QTDCTR + NJR->NJR_QTEFCO )  - ( NJR->NJR_QTSFCO + (oNJJ:GetValue( "NJJ_PESO3" ) - nPeso3Ant) ) < 0) ) ;
		.or. (NJJ->NJJ_TIPO == "5" ;     // 5= (E) Entrada por Compra
		.and. ((NJR->NJR_QTDCTR + NJR->NJR_QTSFCO )  - ( NJR->NJR_QTEFCO + (oNJJ:GetValue( "NJJ_PESO3" ) - nPeso3Ant) ) < 0) )

			Help(, , STR0021, , STR0096, 1, 0 )	
			Return ( .f. )

		ENDIF

	EndIf

	If oNJJ:GetValue( "NJJ_PESO3" ) <= 0
		Help( ,, STR0119,, STR0125 , 1, 0) //"Romaneio inconsistente"###"Informe a Qtde Física do item do romaneio "
		Return ( .f. )
	EndIf				

	//atualiza o Quantidade fisica da NJM 
	nLinha := oNJM:GetLine()
	For nX := 1 to oNJM:Length()
		oNJM:GoLine( nX )

		oNJM:SetValue( "NJM_QTDFCO", ( oNJJ:GetValue( "NJJ_PESO3" ) * ( oNJM:GetValue( "NJM_PERDIV" ) / 100 ) )  )

	Next nX
	oNJM:GoLine( nLinha )


	RestArea( aAreaNJR )
	RestArea( aAreaAtu )

Return ( .t. )

/** {Protheus.doc} atuQtdFCOCtr
Função que atualiza o saldo do contrato
na confirmação do modelo na execução da função AgoClas()

@author: 	claudineia.reinert	
@since: 	02/06/2017
@Uso: 		OGA250
*/
function atuQtdSldCtr() 
	Local aAreaAtu 		:= GetArea()
	Local aAreaNJR 		:= NJR->( GetArea() )
	Local aAreaNJM 		:= NJM->( GetArea() )
	Local nDifPeso3 := NJJ->NJJ_PESO3 - nPeso3Ant

	If lExecAgoClas .and. nDifPeso3 <> 0

		BEGIN TRANSACTION
			dbSelectArea( "NJM" )
			dbSetOrder( 1 )
			dbSeek( xFilial( "NJM" ) + NJJ->( NJJ_CODROM ) )
			While .Not. Eof() .And. NJM->(NJM_FILIAL) = xFilial( "NJM" ) .And. NJM->(NJM_CODROM) = NJJ->( NJJ_CODROM ) 
				If NJM->( NJM_TIPMOV ) = "1" // 1=Fisico

					NJR->( dbSetOrder( 1 ) )
					NJR->( dbSeek( FWxFilial( "NJR" ) + NJM->( NJM_CODCTR ) ) )
					If RecLock( "NJR", .f. )
						If NJJ->( NJJ_TIPO ) = "5" //compra
							NJR->( NJR_QTEFCO ) += ( nDifPeso3 * (NJM->(NJM_PERDIV) / 100) )  //atualiza apena com a diferença do valor anterior para o novo
						ElseIf NJJ->( NJJ_TIPO ) = "4" //venda
							NJR->( NJR_QTSFCO ) += ( nDifPeso3 * (NJM->(NJM_PERDIV) / 100) ) //atualiza apena com a diferença do valor anterior para o novo
						EndIf
						NJR->( msUnLock() )
					EndIf

					// Atualiza qtdes do contrato				
					OGX010QTDS()

				EndIf	

				// Atualizando Autorizacoes
				If !Empty( NJM->NJM_CODAUT )
					dbSelectArea( "NJP" ) // Autorizacao
					dbSetOrder( 1 )
					If dbSeek( xFilial( "NJP" ) + NJM->( NJM_CODCTR ) + NJM->( NJM_CODAUT ) )
						If RecLock( "NJP", .f. )
							NJP->( NJP_QTDFCO ) += nDifPeso3 //atualiza apena com a diferença do valor anterior para o novo
							NJP->( msUnLock() )
						EndIf
					EndIf
				EndIf

				// Passa para o próximo registro de NJM
				NJM->( dbSkip() )
			EndDo
		END TRANSACTION
	EndIf

	RestArea( aAreaNJM )
	RestArea( aAreaNJR )
	RestArea( aAreaAtu )

Return 

/*{Protheus.doc} QtfixCtr
Função que Gera uma Adição por Excedente de Carga no Contrato
@author 	Tamyris Ganzenmueller
@since 		28/06/2017
@return 
*/

Static Function AdiExcCtr(nValExc)

	Local cCodMtv := ''
	Local cSeq    := ''
	Local oModelNNW :=FwLoadModel('OGA335')
	Local lRet   := .T.
	Local lExced := .F.

	cAliasQry := GetNextAlias()
	cQry :=    " SELECT NNQ.NNQ_CODMTV"
	cQry +=    " FROM " + RetSQLName("NNQ") + " NNQ "
	cQry +=    " WHERE NNQ.NNQ_FILIAL = '" + XFilial("NNQ") + "' "
	cQry +=    "   AND NNQ.NNQ_ADEXCE = '1' " //Sim
	cQry +=    "   AND NNQ.D_E_L_E_T_ = ' ' "
	cQry := ChangeQuery( cQry ) 
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	(cAliasQry)->( dbGoTop() )      
	If (cAliasQry)->( !Eof() )        
		cCodMtv := (cAliasQry)->NNQ_CODMTV
	EndIf
	(cAliasQry)->(dbCloseArea())

	If Empty(cCodMtv) 
		Return .F.
	EndIF

	cAliasQry := GetNextAlias()
	cQry :=    " SELECT NNW_ADEXCE"
	cQry +=    " FROM " + RetSQLName("NNW") + " NNW "
	cQry +=    " WHERE NNW.NNW_FILIAL = '" + XFilial("NNW") + "' "
	cQry +=    "   AND NNW.NNW_CODCTR = '" + NJR->NJR_CODCTR + "' "
	cQry +=    "   AND NNW.NNW_SEQ = (SELECT MAX(NNW_SEQ) FROM " + RetSQLName("NNW") + " 
	cQry +=    "                       WHERE NNW_CODCTR = '" + NJR->NJR_CODCTR + "' ) "
	cQry +=    "   AND NNW.D_E_L_E_T_ = ' ' "
	cQry := ChangeQuery( cQry ) 
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	(cAliasQry)->( dbGoTop() )      
	If (cAliasQry)->( !Eof() )        
		lExced := IIf( (cAliasQry)->NNW_ADEXCE == '1', .T., .F.)
	EndIf
	(cAliasQry)->(dbCloseArea())

	If lExced .And. !NJR->(NJR_TPEXC) == "3"
		Return .F.
	EndIf

	oModelNNW:SetOperation(MODEL_OPERATION_INSERT)
	If oModelNNW:Activate()
		oModelNNW:SetValue('NNWUNICO','NNW_CODCTR', NJR->NJR_CODCTR)
		oModelNNW:SetValue('NNWUNICO','NNW_CODROM', NJJ->NJJ_CODROM)		
		oModelNNW:SetValue('NNWUNICO','NNW_DATA'  , dDataBase )
		oModelNNW:SetValue('NNWUNICO','NNW_QTDALT', nValExc )
		oModelNNW:SetValue('NNWUNICO','NNW_ADEXCE', '1') //Sim
		oModelNNW:SetValue('NNWUNICO','NNW_TIPO'  , '1') //Adição
		oModelNNW:SetValue('NNWUNICO','NNW_CODMTV', cCodMtv )		

		If oModelNNW:VldData()
			If !oModelNNW:CommitData()
				lRet:=.F.
			Else
				cSeq := oModelNNW:GetValue('NNWUNICO','NNW_SEQ')

				dbSelectArea("NNW")
				NNW->(dbSetOrder(1))             
				If NNW->(dbSeek(xFilial("NNW")+NJR->NJR_CODCTR+cSeq) )
					lRet := OGA335C()
					If !LRet
						oModelNNW:Deactivate()
						oModelNNW:SetOperation(MODEL_OPERATION_DELETE)
						If oModelNNW:Activate()
							If oModelNNW:VldData()
								oModelNNW:CommitData()
							EndIf
						EndIf

						Return .F.
					EndIF
				EndIf
				dbCloseArea("NNW")
			Endif
		Else
			lRet:=.F.
		Endif
	Else
		lRet:=.F.
	Endif

	oModelNNW:Deactivate()
	oModelNNW:Destroy()
	oModelNNW:=nil

Return lRet

Static Function IntegDef( cXML, nTypeTrans, cTypeMessage )
	Local aRet := {}

	aRet := OGI250(cXml, nTypeTrans, cTypeMessage)

Return aRet


/** {Protheus.doc} ChecarNNW
Na reabertura do romaneio, checa se romaneio tem aditação por excedente no contrato, 
caso tiver excluir a aditação e atualiza as quantidades do contrato

@return:	Nil
@author: 	Claudineia Heerdt Reinert
@since: 	06/07/2017
@Uso: 		OGA250 - Romaneio
*/
Function ChecarNNW(cCodCtr,cCodRom)
	Local aAreaAtu    := GetArea()
	Local aAreaNJR    := NJR->( GetArea()  )
	Local aAreaNNW    := NNW->( GetArea()  )
	Local cTipo		  := ""
	Local nQuant      := 0  
	Local cCodAutorz  := "" 

	dbSelectArea( "NJR" ) // Contratos
	dbSetOrder( 1 )
	If dbSeek( xFilial( "NJR" ) + cCodCtr )
		dbSelectArea( "NNW" ) 
		dbSetOrder( 2 )
		If dbSeek( xFilial( "NNW" ) + cCodCtr + cCodRom )
			cTipo  := Alltrim(NNW->( NNW_TIPO ))
			nQuant -= NNW->( NNW_QTDALT ) //NEGATIVO POIS SERÁ DELETADO O REGISTRO é deve atualizar o saldo do contrato

			If cTipo == "1"
				If RecLock( "NNW", .f. )
					NNW->( dbDelete() )
					NNW->( MsUnlock('NNW') )
				EndIf

				// Buscar a Autorização referente ao contrato selecionado 
				cCodAutorz := OGX010SAut( cCodCtr, NJJ->( NJJ_TIPO ) )

				dbSelectArea( "NJP" ) // Autorização
				dbSetOrder( 1 )
				If dbSeek( xFilial( "NJP" ) + cCodCtr + cCodAutorz )
					If RecLock( "NJP", .f. )
						NJP->( NJP_QTDAUT ) += nQuant //atualiza com a qdt da aditação
						NJP->( msUnLock() )
					EndIf
				EndIf
				dbCloseArea( "NJP" )

				// Atualiza quantidades do contrato de acordo com as aditações / supressões
				OGA335AtuQtd()

				//atualiza as fixações
				StaticCall(OGA335, OGA335UpFx, cTipo, NJR->( NJR_QTDCTR ))

				// Atualiza qtdes do contrato e saldos
				OGX010QTDS()

				// Atualiza autorizações
				OGX010QAut()

				// Atualiza Previsão financeira
				OGA250ATUF( cCodCtr, nQuant, cTipo )
			EndIf

		EndIf  

	EndIf

return .T.

/** {Protheus.doc} OGA250CHNF
Validação do campo "Chave NFE"

@return:	Nil
@author: 	Marcos Wagner Junior
@since: 	12/02/2018
@Uso: 		OGA250 - Romaneio
*/
Function OGA250CHNF()
	Local oModel	:= FwModelActive()
	Local oNJJ		:= oModel:GetModel( "NJJUNICO" )
	Local nTamanho 	:= Len(AllTrim(oNJJ:GetValue("NJJ_CHVNFE")))
	Local lRet		:= .t.

	If nTamanho > 0 .AND. nTamanho <> 44
		oModel:GetModel():SetErrorMessage( oNJJ:GetId(), , oNJJ:GetId(), "", "", STR0350, STR0349, "", "") //"Valor digitado inválido!"###"Deverá ser informado 44 caracteres para o campo 'Chave NFe' !"
		lRet := .f.
	EndIf

Return lRet						