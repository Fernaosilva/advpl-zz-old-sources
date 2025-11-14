#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA264.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA264
Cadastro MVC de Condições Ambientais do Trabalho - Fatores de Risco (S-2240)

@author Mick William 
@since 15/03/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA264()
Local oBrw as object

oBrw := FwMBrowse():New()

oBrw:SetDescription( "Condições Ambientais do Trabalho - Fatores de Risco" ) //"Condições Ambientais do Trabalho - Fatores de Risco"
oBrw:SetAlias( "CM9" )
oBrw:SetMenuDef( "TAFA264" )
oBrw:SetOnlyFields( { 'CM9_FILIAL', 'CM9_ID','CM9_FUNC','CM9_DTINI', 'CM9_DTALT', 'CM9_DTFIM', 'CM9_PROTUL'} )

If FindFunction('TAFSetFilter')
	oBrw:SetFilterDefault(TAFBrwSetFilter("CM9","TAFA264","S-2240"))
Else
	oBrw:SetFilterDefault( "(CM9_ATIVO == '1')" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1 = Ativo, 2 = Inativo )
EndIf

TafLegend(3,"CM9",@oBrw)
oBrw:Activate()

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Mick William
@since 15/03/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

aAdd( aFuncao, { "" , "TAF264Xml"	, "1" } )
aAdd( aFuncao, { "" , "Taf264Vld"  , "2" } )

//Chamo a Browse do Histórico
If FindFunction( "xNewHisAlt" ) 
	Aadd( aFuncao, { "" , "xNewHisAlt( 'CM9', 'TAFA264' )" , "3" } )
Else
	Aadd( aFuncao, { "" , "xFunHisAlt( 'CM9', 'TAFA264' )" , "3" } )
EndIf

Aadd( aFuncao, { "" , "TAFXmlLote( 'CM9', 'S-2240' , 'evtExpRisco' , 'TAF264Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'CM9' )" , "10" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.TAFA264' OPERATION 2 ACCESS 0 //"Visualizar"
	
	// Menu dos extemporâneos
	If FindFunction( "xNewHisAlt" ) .AND. FindFunction( "xTafExtmp" ) .And. xTafExtmp()
		aRotina	:= xMnuExtmp( "TAFA264", "CM9" )
	EndIf
	
Else
	aRotina := xFunMnuTAF( "TAFA264" , , aFuncao, ,"Retificar Evento","Alterar Evento","Finalizar Evento" )
EndIf

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC
@author Mick William
@since 15/03/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruCM9  as object
Local oStruT3S  as object
Local oStruT0Q  as object
Local oStruCMA  as object
Local oStruLEA  as object
Local oStruCMB  as object
Local oStruLEB  as object
Local oModel    as object


oStruCM9 := FwFormStruct( 1, "CM9" )
oStruT3S := FwFormStruct( 1, "T3S" )
oStruT0Q := FwFormStruct( 1, "T0Q" )
oStruCMA := FwFormStruct( 1, "CMA" )
oStruLEA := FwFormStruct( 1, "LEA" )
oStruCMB := FwFormStruct( 1, "CMB" )
oStruLEB := FwFormStruct( 1, "LEB" )
oModel   := MpFormModel():New( "TAFA264", , , { |oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCM9:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel } )
	oStruCMB:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel } )
EndIf

oModel:AddFields( "MODEL_CM9", /*cOwner*/, oStruCM9 )

oModel:AddGrid("MODEL_T3S", "MODEL_CM9", oStruT3S)
oModel:GetModel( "MODEL_T3S" ):SetUniqueLine({"T3S_NISRES","T3S_DTINI","T3S_DTFIM"})
oModel:GetModel( 'MODEL_T3S' ):SetMaxLine(9)

oModel:AddGrid("MODEL_T0Q", "MODEL_CM9", oStruT0Q)
oModel:GetModel( "MODEL_T0Q" ):SetUniqueLine( { "T0Q_CODAMB" } )

oModel:AddGrid( "MODEL_CMA", "MODEL_T0Q", oStruCMA )
oModel:GetModel( "MODEL_CMA" ):SetUniqueLine( { "CMA_CODFAT" } )
oModel:GetModel( 'MODEL_CMA' ):SetMaxLine(999)

oModel:AddGrid( "MODEL_LEA", "MODEL_CMA", oStruLEA )
oModel:GetModel( "MODEL_LEA" ):SetUniqueLine( { "LEA_UTZEPI","LEA_UTZEPC" } )
oModel:GetModel( 'MODEL_LEA' ):SetMaxLine(1)

oModel:AddGrid(  "MODEL_CMB", "MODEL_LEA", oStruCMB )
oModel:GetModel( "MODEL_CMB" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CMB" ):SetUniqueLine( { "CMB_CAEPI" } )
oModel:GetModel( 'MODEL_CMB' ):SetMaxLine(50)

oModel:AddGrid( "MODEL_LEB", "MODEL_LEA", oStruLEB)
oModel:GetModel( "MODEL_LEB" ):SetOptional( .T. )
oModel:GetModel( "MODEL_LEB" ):SetUniqueLine( { "LEB_DESEPC" } )
oModel:GetModel( 'MODEL_LEB' ):SetMaxLine(50)

oModel:SetRelation( "MODEL_T3S" , { { "T3S_FILIAL", "xFilial('T3S')" }, { "T3S_ID", "CM9_ID" }, { "T3S_VERSAO", "CM9_VERSAO" } },T3S->(IndexKey(1) ) )
oModel:SetRelation( "MODEL_T0Q" , { { "T0Q_FILIAL", "xFilial('T0Q')" }, { "T0Q_ID", "CM9_ID" }, { "T0Q_VERSAO", "CM9_VERSAO" } },T0Q->(IndexKey(1) ) )
oModel:SetRelation( "MODEL_CMA" , { { "CMA_FILIAL", "xFilial('CMA')" }, { "CMA_ID", "CM9_ID" }, { "CMA_VERSAO", "CM9_VERSAO" }, { "CMA_CODAMB", "T0Q_CODAMB" } }, CMA->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_LEA" , { { "LEA_FILIAL", "xFilial('LEA')" }, { "LEA_ID", "CM9_ID" }, { "LEA_VERSAO", "CM9_VERSAO" }, { "LEA_CODAMB", "T0Q_CODAMB" }, { "LEA_CODFAT", "CMA_CODFAT" }}, LEA->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_CMB" , { { "CMB_FILIAL", "xFilial('CMB')" }, { "CMB_ID", "CM9_ID" }, { "CMB_VERSAO", "CM9_VERSAO" }, { "CMB_CODAMB", "T0Q_CODAMB" }, { "CMB_CODFAT", "CMA_CODFAT" }, { "CMB_UTZEPI", "LEA_UTZEPI" }}, CMB->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_LEB" , { { "LEB_FILIAL", "xFilial('LEB')" }, { "LEB_ID", "CM9_ID" }, { "LEB_VERSAO", "CM9_VERSAO" }, { "LEB_CODAMB", "T0Q_CODAMB" }, { "LEB_CODFAT", "CMA_CODFAT" }, { "LEB_UTZEPC", "LEA_UTZEPC" }}, LEB->( IndexKey( 1 ) ) )

oModel:GetModel( "MODEL_CM9" ):SetPrimaryKey( { "CM9_FUNC" } )

If Type("cOperEvnt") <> "U"
	
	If cOperEvnt == '1' .AND. CM9->CM9_STATUS <> '4' .AND. CM9->CM9_EVENTO == 'I'
		oStruCM9:SetProperty( 'CM9_DTALT' , MODEL_FIELD_WHEN,{|| .F. })	
		oStruCM9:SetProperty( 'CM9_DTFIM' , MODEL_FIELD_WHEN,{|| .F. })
		
	ElseIf cOperEvnt == '2'
		oStruCM9:SetProperty( 'CM9_DTINI' , MODEL_FIELD_WHEN,{|| .F. })
		oStruCM9:SetProperty( 'CM9_DTFIM' , MODEL_FIELD_WHEN,{|| .F. })
	
	ElseIf cOperEvnt == '3'	
		
		oStruCM9:SetProperty( 'CM9_DTINI' , MODEL_FIELD_WHEN,{|| .F. })
		oStruCM9:SetProperty( 'CM9_DTALT' , MODEL_FIELD_WHEN,{|| .F. })
		
		oStruT0Q:SetProperty( 'T0Q_CODAMB' , MODEL_FIELD_WHEN,{|| .F. })
		oStruT0Q:SetProperty( 'T0Q_DATIVD' , MODEL_FIELD_WHEN,{|| .F. })
		
		oStruCMA:SetProperty( 'CMA_CODFAT' , MODEL_FIELD_WHEN,{|| .F. })
		oStruCMA:SetProperty( 'CMA_INTCON' , MODEL_FIELD_WHEN,{|| .F. })
		oStruCMA:SetProperty( 'CMA_TECMED' , MODEL_FIELD_WHEN,{|| .F. })
	
		oStruCMB:SetProperty( 'CMB_CAEPI' , MODEL_FIELD_WHEN,{|| .F. })
		oStruCMB:SetProperty( 'CMB_EFIEPI' , MODEL_FIELD_WHEN,{|| .F. })
		oStruCMB:SetProperty( 'CMB_MEDPRT' , MODEL_FIELD_WHEN,{|| .F. })
		oStruCMB:SetProperty( 'CMB_CNDFUN' , MODEL_FIELD_WHEN,{|| .F. })
		oStruCMB:SetProperty( 'CMB_PRZVLD' , MODEL_FIELD_WHEN,{|| .F. })
		oStruCMB:SetProperty( 'CMB_PERTRC' , MODEL_FIELD_WHEN,{|| .F. })
		oStruCMB:SetProperty( 'CMB_HIGIEN' , MODEL_FIELD_WHEN,{|| .F. })
		
		oStruLEA:SetProperty( 'LEA_UTZEPI' , MODEL_FIELD_WHEN,{|| .F. })
		oStruLEA:SetProperty( 'LEA_UTZEPC' , MODEL_FIELD_WHEN,{|| .F. })
		
		oStruLEB:SetProperty( 'LEB_DESEPC' , MODEL_FIELD_WHEN,{|| .F. })
		oStruLEB:SetProperty( 'LEB_EFIEPC' , MODEL_FIELD_WHEN,{|| .F. })	
		
	EndIf
	
	oStruCM9:SetProperty( 'CM9_FUNC'  , MODEL_FIELD_WHEN,{|| .F. })
Else
	//Em caso de inclusão eu bloqueio os campos de alteração e finalização	
	oStruCM9:SetProperty( 'CM9_DTALT' , MODEL_FIELD_WHEN,{|| .F. })	
	oStruCM9:SetProperty( 'CM9_DTFIM' , MODEL_FIELD_WHEN,{|| .F. })
EndIf

Return( oModel )

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Mick William
@since 15/03/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local oModel    	as object
Local oStruCM9	as object
Local oStruCM9p	as object
Local oStruT3S	as object 
Local oStruT0Q	as object
Local oStruCMA	as object
Local oStruLEA  	as object
Local oStruCMB	as object
Local oStruLEB	as object
Local oView    	as object
Local cCmpFil   	as char

oModel    	:= FWLoadModel("TAFA264")
oStruCM9	:= Nil
oStruCM9p	:= Nil
oStruT3S	:= Nil 
oStruT0Q	:= Nil
oStruCMA	:= Nil
oStruLEA  	:= Nil
oStruCMB	:= Nil
oStruLEB	:= Nil
cCmpFil   	:= ""

oView		:= FWFormView():New()

oView:SetModel( oModel )
oView:SetContinuousForm()


oStruT3S := FWFormStruct(2,"T3S")

cCmpFil  	:= "CM9_ID|CM9_VERSAO|CM9_FUNC|CM9_DFUNC|CM9_DTINI|CM9_DTALT|CM9_DTFIM|CM9_STATUS|CM9_EVENTO|CM9_ATIVO|"
oStruCM9 	:= FwFormStruct( 2, "CM9", { |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos de Inclusão

cCmpFil  	:= "CM9_PROTUL|"
oStruCM9p 	:= FwFormStruct( 2, 'CM9', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Protocolo de Transmissão

cCmpFil		:="T0Q_CODAMB|T0Q_DCODAM|T0Q_DATIVD|"	
oStruT0Q	:= FwFormStruct( 2, "T0Q", { |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos da Aba 'Informações do ambiente do trabalho'

cCmpFil  	:= "CMA_CODFAT|CMA_DCODFA|CMA_INTCON|CMA_TECMED|CMA_UTLEPI|"
oStruCMA 	:= FwFormStruct( 2, "CMA", { |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do Aba Fatores de Riscos

cCmpFil 	:= "LEA_UTZEPC|LEA_UTZEPI|"
oStruLEA    := FwFormStruct( 2, "LEA", { |x| AllTrim( x ) + "|" $ cCmpFil } ) //Informações relativas ao IPI

cCmpFil  	:= "CMB_CAEPI|CMB_EFIEPI|CMB_MEDPRT|CMB_CNDFUN|CMB_PRZVLD|CMB_PERTRC|CMB_HIGIEN|"
oStruCMB 	:= FwFormStruct( 2, "CMB", { |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do Aba Epis

cCmpFil  	:= "LEB_DESEPC|LEB_EFIEPC|"
oStruLEB 	:= FwFormStruct( 2, "LEB", { |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do Aba Epcs

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruCM9p,"CM9")
EndIf

oView:AddField( "VIEW_CM9"	, oStruCM9	, "MODEL_CM9" )//"Condições Ambientais do Trabalho - Fatores de Risco"
oView:AddField( 'VIEW_CM9p' , oStruCM9p	, 'MODEL_CM9' )//'Protocolo de Última Transmissão'

If FindFunction("TafNmFolder")
	oView:EnableTitleView( 'VIEW_CM9p', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"  
EndIf 

oView:AddGrid ( 'VIEW_T3S'	, oStruT3S 	, 'MODEL_T3S' )//'Informações relativas ao responsável pelos registros ambientais'
oView:AddGrid ( 'VIEW_T0Q'	, oStruT0Q 	, 'MODEL_T0Q' )//'Informações do ambiente do trabalho'
oView:AddGrid ( 'VIEW_CMA'	, oStruCMA 	, 'MODEL_CMA' )//'Fatores de Riscos'
oView:AddGrid ( 'VIEW_LEA'  , oStruLEA	, 'MODEL_LEA' )//'Informações relativas ao EPI/EPC'
oView:AddGrid ( 'VIEW_CMB'  , oStruCMB	, 'MODEL_CMB' )//'EPI(s)'
oView:AddGrid ( 'VIEW_LEB' , oStruLEB	, 'MODEL_LEB' )//'EPC(s)'



//Painel Superior
oView:CreateHorizontalBox( 'PAINEL_SUPERIOR', 100 )

oView:CreateFolder( 'FOLDER_SUPERIOR', 'PAINEL_SUPERIOR' )

oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA01', STR0014) //"Informações sobre o ambiente de trabalho e exposição a fatores de risco"
oView:CreateHorizontalBox( 'PAINEL_01', 25,,, 'FOLDER_SUPERIOR', 'ABA01' )

If FindFunction("TafNmFolder")
	oView:AddSheet( 'FOLDER_SUPERIOR', "ABA02", TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', STR0015 ) //"Protocolo"
EndIf 

oView:CreateHorizontalBox( 'PAINEL_02', 100,,, 'FOLDER_SUPERIOR', 'ABA02' )

//Painel Superior/Painel Inferior

oView:CreateHorizontalBox( 'PAINEL_INFERIOR', 75,,, 'FOLDER_SUPERIOR', 'ABA01' ) 

oView:CreateFolder( 'FOLDER_INFERIOR', 'PAINEL_INFERIOR' )

oView:AddSheet( 'FOLDER_INFERIOR', 'ABA01', STR0016) //'Informações do ambiente do trabalho'
oView:CreateHorizontalBox( 'GRIDC_01', 25,,, 'FOLDER_INFERIOR', 'ABA01' )

oView:AddSheet( 'FOLDER_INFERIOR', 'ABA02', STR0017) //'Informações relativas ao responsável pelos registros ambientais'
oView:CreateHorizontalBox( 'GRIDR_01', 100,,, 'FOLDER_INFERIOR', 'ABA02' )

//Fator de Risco					
oView:EnableTitleView('VIEW_CMA',STR0018)						
oView:CreateHorizontalBox  ('GRIDC_02', 25,,, 'FOLDER_INFERIOR', 'ABA01' )	

//Informações relativas ao EPI/EPC
oView:EnableTitleView('VIEW_LEA',STR0019)
oView:CreateHorizontalBox  ('GRIDC_03', 20,,, 'FOLDER_INFERIOR', 'ABA01' )	

//Box para agrupamentos do EPI e do EPC
oView:CreateHorizontalBox( 'PAINEL_FATOR_RISCO', 30 ,,, 'FOLDER_INFERIOR', 'ABA01'  )

//Folder obrigatória para o sheet
oView:CreateFolder( 'FOLDER_EPI_EPC', 'PAINEL_FATOR_RISCO' )
oView:AddSheet( 'FOLDER_EPI_EPC', 'ABA01', STR0011) //'EPI(s)'
oView:CreateHorizontalBox  ('GRIDC_04', 100,,, 'FOLDER_EPI_EPC', 'ABA01' )	

oView:AddSheet( 'FOLDER_EPI_EPC', 'ABA02', STR0020 ) //'EPC(s)' 
oView:CreateHorizontalBox  ('GRIDC_05', 100,,, 'FOLDER_EPI_EPC', 'ABA02' )

oView:SetOwnerView( 'VIEW_CM9' 	, 'PAINEL_01')
oView:SetOwnerView( 'VIEW_CM9p'	, 'PAINEL_02')
oView:SetOwnerView( 'VIEW_T3S' 	, 'GRIDR_01' )
oView:SetOwnerView( 'VIEW_T0Q' 	, 'GRIDC_01' )
oView:SetOwnerView( 'VIEW_CMA' 	, 'GRIDC_02' )
oView:SetOwnerView( 'VIEW_LEA' 	, 'GRIDC_03' )
oView:SetOwnerView( 'VIEW_CMB' 	, 'GRIDC_04' )
oView:SetOwnerView( 'VIEW_LEB'	, 'GRIDC_05' )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr( @oStruCM9, "CM9" )
	xFunRmFStr( @oStruT0Q, "T0Q" )
	xFunRmFStr( @oStruCMA, "CMA" )
	xFunRmFStr( @oStruCMB, "CMB" ) 
	
EndIf

Return( oView )
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no fin1al, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Mick William
@since 15/03/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt    	as char
Local cProtocolo 	as char
Local cVersao    	as char
Local cChvRegAnt 	as char
Local cEvento    	as char
Local cStatus    	as char

Local nOperation 	as numeric
Local nI         	as numeric
Local nJ         	as numeric
Local nQ		 	as numeric
Local nIgAdd	 	as numeric
Local nI5Add	 	as numeric
Local nlI			as numeric
Local nlY   		as numeric
Local nT0Q			as numeric
Local nT3S			as numeric
Local nCMA			as numeric
Local nCMAAdd 	as numeric
Local nLEA			as numeric
Local nLEAAdd 	as numeric
Local nCMB			as numeric
Local nCMBAdd 	as numeric
Local nLEB			as numeric
Local nLEBAdd 	as numeric

Local aGravaCM9  	as array
Local aGravaT0Q	as array
Local aGravaCMA  	as array
Local aGravaCMB  	as array
Local aGravaLEA	as array
Local aGravaLEB	as array
Local aGravaT3S	as array

Local oModelCM9  	as object
Local oModelT0Q  	as object
Local oModelCMA  	as object
Local oModelLEA  	as object 
Local oModelCMB  	as object
Local oModelLEB  	as object 
Local oModelT3S	as object

Local lRetorno	as logical

cVerAnt   	:= ""
cProtocolo	:= ""
cVersao  	:= ""
cChvRegAnt	:= ""
cEvento   	:= ""
cStatus   	:= ""

nOperation	:= oModel:GetOperation()
nI        	:= 0
nJ        	:= 0
nQ		 	:= 0
nIgAdd	 	:= 0
nI5Add	 	:= 0
nlI			:= 0
nlY   		:= 0
nT0Q		:= 0
nT3S		:= 0
nCMA		:= 0
nCMAAdd 	:= 0
nLEA		:= 0
nLEAAdd 	:= 0
nCMB		:= 0
nCMBAdd 	:= 0
nLEB		:= 0
nLEBAdd 	:= 0

aGravaCM9	:= {}
aGravaT0Q	:= {}
aGravaCMA	:= {}
aGravaCMB 	:= {}
aGravaLEA	:= {}
aGravaLEB	:= {}
aGravaT3S	:= {}

oModelCM9 	:= Nil
oModelT0Q 	:= Nil
oModelCMA 	:= Nil
oModelLEA 	:= Nil 
oModelCMB 	:= Nil
oModelLEB 	:= Nil 
oModelT3S	:= Nil

lRetorno	:= .T.

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

If Type("cOperEvnt") <> "U"
	If cOperEvnt == '1'
		cStatus := "R"
	ElseIf cOperEvnt == '2'
		cStatus := "A" 
	Else
		cStatus := "F" 
	Endif
Endif

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT

		oModel:LoadValue( "MODEL_CM9", "CM9_VERSAO", xFunGetVer() )
		FwFormCommit( oModel )

	ElseIf nOperation == MODEL_OPERATION_UPDATE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CM9->( DBSetOrder( 3 ) )
		If lGoExtemp .OR. CM9->( MsSeek( xFilial( "CM9" ) + M->CM9_ID + "1" ) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If CM9->CM9_STATUS == "4"

				oModelCM9 := oModel:GetModel( "MODEL_CM9" )
				oModelT0Q := oModel:GetModel( "MODEL_T0Q" )
				oModelCMA := oModel:GetModel( "MODEL_CMA" )
				oModelLEA := oModel:GetModel( "MODEL_LEA" )
				oModelCMB := oModel:GetModel( "MODEL_CMB" )
				oModelLEB := oModel:GetModel( "MODEL_LEB" )
				oModelT3S := oModel:GetModel( "MODEL_T3S" )	
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt    := oModelCM9:GetValue( "CM9_VERSAO" )
				cProtocolo := oModelCM9:GetValue( "CM9_PROTUL" )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nI := 1 to Len( oModelCM9:aDataModel[ 1 ] )
					aAdd( aGravaCM9, { oModelCM9:aDataModel[ 1, nI, 1 ], oModelCM9:aDataModel[ 1, nI, 2 ] } )
				Next
				
				//T3S				  
				For nT3S := 1 To oModel:GetModel( 'MODEL_T3S' ):Length() 
					oModel:GetModel( 'MODEL_T3S' ):GoLine(nT3S)
					
					If !oModel:GetModel( 'MODEL_T3S' ):IsDeleted()
						aAdd( aGravaT3S, {  oModelT3S:GetValue( "T3S_DTINI" ),;
											oModelT3S:GetValue( "T3S_DTFIM" ),;
											oModelT3S:GetValue( "T3S_NISRES"),;
											oModelT3S:GetValue( "T3S_NROC"  ),;
											oModelT3S:GetValue( "T3S_UFOC"  ) } )
					EndIf										
				Next nT3S //Fim - T3S
							
				
				For nT0Q := 1 To oModel:GetModel( 'MODEL_T0Q' ):Length()
					oModel:GetModel( 'MODEL_T0Q' ):Goline(nT0Q) 
		
					If !oModel:GetModel( 'MODEL_T0Q' ):IsDeleted()								
						aAdd( aGravaT0Q, {  oModelT0Q:GetValue( "T0Q_CODAMB" ),;
											oModelT0Q:GetValue( "T0Q_DATIVD" ) } )
			
						For nCMA := 1 To oModel:GetModel( 'MODEL_CMA' ):Length() 
							oModel:GetModel( 'MODEL_CMA' ):GoLine(nCMA)
							
							If !oModel:GetModel( 'MODEL_CMA' ):IsDeleted()
									aAdd( aGravaCMA, { oModelT0Q:GetValue( "T0Q_CODAMB" ),;
													   oModelCMA:GetValue( "CMA_CODFAT" ),;
													   oModelCMA:GetValue( "CMA_INTCON" ),;
												 	   oModelCMA:GetValue( "CMA_TECMED" ) } )
			
								For nLEA := 1 To oModel:GetModel( 'MODEL_LEA' ):Length() 
									oModel:GetModel( 'MODEL_LEA' ):GoLine(nLEA)
									
									If !oModel:GetModel( 'MODEL_LEA' ):IsDeleted()
										 	aAdd( aGravaLEA, { oModelT0Q:GetValue( "T0Q_CODAMB" ),;
															   oModelCMA:GetValue( "CMA_CODFAT" ),;
															   oModelLEA:GetValue( "LEA_UTZEPC" ),;
															   oModelLEA:GetValue( "LEA_UTZEPI" )} )
										
										//CMB					  
										For nCMB := 1 To oModel:GetModel( 'MODEL_CMB' ):Length() 
											oModel:GetModel( 'MODEL_CMB' ):GoLine(nCMB)
											
											If !oModel:GetModel( 'MODEL_CMB' ):IsDeleted()
												aAdd (aGravaCMB ,{	  oModelT0Q:GetValue( "T0Q_CODAMB"),;
																	  oModelCMA:GetValue( "CMA_CODFAT"),;
																	  oModelLEA:GetValue( "LEA_UTZEPC"),;
																	  oModelCMB:GetValue( "CMB_CAEPI" ),;
																	  oModelCMB:GetValue( "CMB_EFIEPI"),;
																	  oModelCMB:GetValue( "CMB_MEDPRT"),;
																	  oModelCMB:GetValue( "CMB_CNDFUN"),;
																	  oModelCMB:GetValue( "CMB_PRZVLD"),;
																	  oModelCMB:GetValue( "CMB_PERTRC"),;
																	  oModelCMB:GetValue( "CMB_HIGIEN") } )
											EndIf										
										Next nCMB //Fim - CMB
										
										//Grava LEB
										For nLEB := 1 To oModel:GetModel( 'MODEL_LEB' ):Length()
											oModel:GetModel( 'MODEL_LEB' ):Goline(nLEB)
											
											If !oModel:GetModel( 'MODEL_LEB' ):IsDeleted()
												aAdd (aGravaLEB ,{  oModelT0Q:GetValue( "T0Q_CODAMB"),;
																	oModelCMA:GetValue( "CMA_CODFAT"),;
																	oModelLEA:GetValue( "LEA_UTZEPC"),;
																	oModelLEB:GetValue( "LEB_DESEPC"),;
																  	oModelLEB:GetValue( "LEB_EFIEPC") } )
											EndIf																	
										Next nLEB //Fim - LEB														 
									EndIf
								Next nLEA //Fim - LEA
							EndIf
						Next nCMA //Fim - CMA
					EndIf
				Next nT0Q //Fim - T0Q	
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FAltRegAnt( "CM9", "2" )	

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu preciso setar a operacao do model³
				//³como Inclusao                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oModel:DeActivate()
				oModel:SetOperation( 3 )
				oModel:Activate()

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu realizo a inclusao do novo registro ja³
				//³contemplando as informacoes alteradas pelo usuario     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aGravaCM9 )	
					oModel:LoadValue( 'MODEL_CM9', aGravaCM9[ nlI, 1 ], aGravaCM9[ nlI, 2 ] )
				Next  
				
				For nT3S := 1 To Len( aGravaT3S )
					oModel:GetModel( 'MODEL_T3S' ):LVALID	:= .T.
		
					If nT3S > 1
						oModel:GetModel( 'MODEL_T3S' ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_T3S", "T3S_DTINI" , aGravaT3S[nT3S][1] )
					oModel:LoadValue( "MODEL_T3S", "T3S_DTFIM" , aGravaT3S[nT3S][2] ) 
					oModel:LoadValue( "MODEL_T3S", "T3S_NISRES", aGravaT3S[nT3S][3] ) 
					oModel:LoadValue( "MODEL_T3S", "T3S_NROC"  , aGravaT3S[nT3S][4] ) 
					oModel:LoadValue( "MODEL_T3S", "T3S_UFOC"  , aGravaT3S[nT3S][5] ) 
					     
				Next nT3S //Fim - T3S
				
				
				For nT0Q := 1 To Len( aGravaT0Q )
					oModel:GetModel( 'MODEL_T0Q' ):LVALID	:= .T.
		
					If nT0Q > 1
						oModel:GetModel( 'MODEL_T0Q' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_T0Q", "T0Q_CODAMB", aGravaT0Q[nT0Q][1] )
					oModel:LoadValue( "MODEL_T0Q", "T0Q_DATIVD", aGravaT0Q[nT0Q][2] )
		
					nCMAAdd := 1
					For nCMA := 1 To Len( aGravaCMA )
						If aGravaCMA[nCMA][1] == aGravaT0Q[nT0Q][1]
							oModel:GetModel( 'MODEL_CMA' ):LVALID	:= .T.
		
							If nCMAAdd > 1
								oModel:GetModel( 'MODEL_CMA' ):AddLine()
							EndIf
							oModel:LoadValue( "MODEL_CMA", "CMA_CODFAT", aGravaCMA[nCMA][2] )
							oModel:LoadValue( "MODEL_CMA", "CMA_INTCON", aGravaCMA[nCMA][3] )
							oModel:LoadValue( "MODEL_CMA", "CMA_TECMED", aGravaCMA[nCMA][4] )					

							nLEAAdd := 1
							For nLEA := 1 To Len( aGravaLEA )
								If aGravaLEA[nLEA][1] == aGravaT0Q[nT0Q][1] .And. aGravaLEA[nLEA][2] == aGravaCMA[nCMA][2]
									oModel:GetModel( 'MODEL_LEA' ):LVALID	:= .T.
			
									If nLEAAdd > 1
										oModel:GetModel( 'MODEL_LEA' ):AddLine()
									EndIf
									
										oModel:LoadValue( "MODEL_LEA", "LEA_UTZEPI", aGravaLEA[nLEA][3] )
										oModel:LoadValue( "MODEL_LEA", "LEA_UTZEPC", aGravaLEA[nLEA][4] )
		
										nCMBAdd := 1
										For nCMB := 1 To Len( aGravaCMB )
											If aGravaCMB[nCMB][1] == aGravaT0Q[nT0Q][1] .And. aGravaCMB[nCMB][2] == aGravaCMA[nCMA][2] .And. aGravaCMB[nCMB][3] == aGravaLEA[nLEA][3]
												oModel:GetModel( 'MODEL_CMB' ):LVALID	:= .T.
						
												If nCMBAdd > 1
													oModel:GetModel( 'MODEL_CMB' ):AddLine()
												EndIf
													oModel:LoadValue( "MODEL_CMB", "CMB_CAEPI",  aGravaCMB[nCMB][4] )
													oModel:LoadValue( "MODEL_CMB", "CMB_EFIEPI", aGravaCMB[nCMB][5] )
													oModel:LoadValue( "MODEL_CMB", "CMB_MEDPRT", aGravaCMB[nCMB][6] )
													oModel:LoadValue( "MODEL_CMB", "CMB_CNDFUN", aGravaCMB[nCMB][7] )
													oModel:LoadValue( "MODEL_CMB", "CMB_PRZVLD", aGravaCMB[nCMB][8] )
													oModel:LoadValue( "MODEL_CMB", "CMB_PERTRC", aGravaCMB[nCMB][9] )
													oModel:LoadValue( "MODEL_CMB", "CMB_HIGIEN", aGravaCMB[nCMB][10] )												
				
												nCMBAdd++
											EndIf
							            Next nCMB //Fim - CMB
							            
										nLEBAdd := 1
										For nLEB := 1 To Len( aGravaLEB )
											If aGravaLEB[nLEB][1] == aGravaT0Q[nT0Q][1] .And. aGravaLEB[nLEB][2] == aGravaCMA[nCMA][2] .And. aGravaLEB[nLEB][3] == aGravaLEA[nLEA][3]
												oModel:GetModel( 'MODEL_LEB' ):LVALID	:= .T.
						
												If nLEBAdd > 1
													oModel:GetModel( 'MODEL_LEB' ):AddLine()
												EndIf
												
													oModel:LoadValue( "MODEL_LEB", "LEB_DESEPC", aGravaLEB[nLEB][4] )
													oModel:LoadValue( "MODEL_LEB", "LEB_EFIEPC", aGravaLEB[nLEB][5] )
				
												nLEBAdd++
											EndIf
							            Next nLEB //Fim - LEB
			
									nLEAAdd++
								EndIf
				            Next nLEA //Fim - LEA
		
							nCMAAdd++
						EndIf
			        Next nCMA //Fim - CMA				
				Next nT0Q //Fim - T0Q
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao que sera gravada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVersao := xFunGetVer()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oModel:LoadValue( "MODEL_CM9" , "CM9_VERSAO", cVersao    )
				oModel:LoadValue( "MODEL_CM9" , "CM9_VERANT", cVerAnt    )
				oModel:LoadValue( "MODEL_CM9" , "CM9_PROTPN", cProtocolo )
				oModel:LoadValue( "MODEL_CM9" , "CM9_PROTUL", ""         )
				oModel:LoadValue( 'MODEL_CM9' , 'CM9_EVENTO', cStatus )
				
				// Tratamento para limpar o ID unico do xml
				cAliasPai := "CM9"
				If TAFColumnPos( cAliasPai+"_XMLID" )
					oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
				EndIf

			ElseIf CM9->CM9_STATUS == ( "2" )
				TAFMsgVldOp( oModel, "2" )//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno := .F.
			Elseif CM9->CM9_STATUS == ( "6" )
				TAFMsgVldOp( oModel, "6" )//"Registro não pode ser alterado. Aguardando processo de transmissão do evento de Exclusão S-3000"
				lRetorno := .F.
			ElseIf CM9->CM9_STATUS == "7"
				TAFMsgVldOp( oModel, "7" )//"Registro não pode ser alterado, pois o evento de exclusão já se encontra na base do RET"
				lRetorno := .F.
			Else 
				TAFAltStat( 'CM9', " " )
			Endif
			
			If lRetorno
				If CM9->CM9_STATUS ==  "4" 
					oModel:LoadValue( 'MODEL_CM9', 'CM9_EVENTO', cStatus )
				EndIf
				
				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_CM9', 'CM9' )			
				Endif	
				
				FwFormCommit( oModel )
			EndIf			
		
		EndIf 
	ElseIf nOperation == MODEL_OPERATION_DELETE 
		cChvRegAnt := CM9->(CM9_ID + CM9_VERANT)              
											
		If !Empty( cChvRegAnt ) 
			TAFAltStat( 'CM9', " " )
			FwFormCommit( oModel )				
			If nOperation == MODEL_OPERATION_DELETE
				If CM9->CM9_EVENTO == "A" .Or. CM9->CM9_EVENTO == "E"
					TAFRastro( 'CM9', 1, cChvRegAnt, .T. )
				EndIf
			EndIf
		Else
			oModel:DeActivate()
			oModel:SetOperation( 5 ) 	
			oModel:Activate()
			FwFormCommit( oModel )
		EndIf
	
	EndIf  

End Transaction

Return ( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF264Xml

Funcao de geracao do XML para aten der o registro S-2240/S-2365
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cLayout - Informa qual é o layout que deverá ser gerado
lJob - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2240/S-2365

@author Mick William
@since 15/03/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF264Xml( cAlias, nRecno, nOpc, lJob, cLayout )

Local cXml			as char
Local cXml1		as char
Local cXml2		as char
Local cXml3		as char
Local cSelect		as char
Local cTpEvtAnt	as char
Local cInfEvt		as char
Local cAlias		as char

Default lJob    := .F.
Default cLayout := "2240"

cXml		:= ""
cXml1		:= ""
cXml2		:= ""
cXml3		:= ""
cSelect	:= ""
cTpEvtAnt	:= ""
cInfEvt	:= CM9->CM9_VERSAO
cAlias		:= GetNextAlias()


dbSelectArea("CMA")
CMA-> (DbSetOrder(1))

dbSelectArea("LEA")
LEA->(DbSetOrder(1))

dbSelectArea("LEB")
LEB->( DBSetOrder( 1 ) )

								
dbSelectArea("CMB")
CMB->( DBSetOrder( 1 ) )

If CM9->CM9_EVENTO == "R"
	cSelect =  "SELECT CM9_EVENTO FROM "  + RetSqlName("CM9") +" WHERE CM9_FILIAL = '" + xFilial("CM9")
	cSelect += "' AND CM9_ID = '" + CM9->CM9_ID + "' AND CM9_VERSAO = '"+ CM9->CM9_VERANT + "' AND D_E_L_E_T_ <> '*'"
	
	dbUseArea( .T. , "TOPCONN" , TcGenQry( , , cSelect ) , cAlias)
	(cAlias)->(dbGoTop())

	cTpEvtAnt := (cAlias)->CM9_EVENTO
EndIf

If CM9->CM9_EVENTO $ "I|A|F|R"

	C9V->( DBSetOrder( 2 ) )
	If C9V->( MsSeek( xFilial("C9V") + CM9->CM9_FUNC + "1" ) )
		cXml := "<ideVinculo>"
		cXml += 	xTafTag( "cpfTrab"	, C9V->C9V_CPF )
		cXml += 	xTafTag( "nisTrab"	, C9V->C9V_NIS,,.T. )
		cXml += 	xTafTag( "matricula", C9V->C9V_MATRIC,,.T. ) 
		cXml += "</ideVinculo>"
	EndIf
	
	cXml += "<infoExpRisco>"
	If CM9->CM9_EVENTO  == "I" .OR. (CM9->CM9_EVENTO == 'R' .AND. cTpEvtAnt == 'I')
  		If !Empty(CM9->CM9_DTINI)
	  		cXml += 	"<iniExpRisco>"
			cXml +=		xTafTag( "dtIniCondicao", CM9->CM9_DTINI )
		EndIf	
	ElseIf CM9->CM9_EVENTO  == "A" .OR. (CM9->CM9_EVENTO == 'R' .AND. cTpEvtAnt == 'A')
		If !Empty(CM9->CM9_DTALT)
			cXml += 	"<altExpRisco>"
			cXml +=			xTafTag( "dtAltCondicao", CM9->CM9_DTALT )
		EndIf
	ElseIf CM9->CM9_EVENTO  == "F" .OR. (CM9->CM9_EVENTO == 'R' .AND. cTpEvtAnt == 'F')
		If !Empty(CM9->CM9_DTFIM)
			cXml += 	"<fimExpRisco>"
			cXml +=			xTafTag( "dtFimCondicao", CM9->CM9_DTFIM )
		EndIf
	EndIf
	
	//Inicio/Alteração
	If CM9->CM9_EVENTO  $ "I|A" .OR. (CM9->CM9_EVENTO == 'R' .AND. cTpEvtAnt $ 'I|A')
		dbSelectArea("T0Q")
		T0Q->(dBSetOrder( 1 ))	
		If T0Q->(MsSeek( xFilial("T0Q") + CM9->CM9_ID + CM9->CM9_VERSAO ))
			While T0Q->( !Eof() ) .and. T0Q->(T0Q_FILIAL + T0Q_ID + T0Q_VERSAO) == xFilial("T0Q") + CM9->(CM9_ID + CM9_VERSAO)
				cXml += "<infoAmb>"
				cXml +=		xTafTag( "codAmb",Posicione( "T04", 1, xFilial("T04") + T0Q->T0Q_CODAMB, "T04_CODIGO" ) )
				cXml += 	"<infoAtiv>"
				cXml +=			xTafTag( "dscAtivDes", T0Q->T0Q_DATIVD )	
				cXml += 	"</infoAtiv>"			
				
				If CMA->(MsSeek( xFilial("CMA") + CM9->(CM9_ID + CM9->CM9_VERSAO) + T0Q->T0Q_CODAMB))
					While CMA->( !EOF() ) .And. CMA->(CMA_FILIAL + CMA_ID + CMA_VERSAO + CMA_CODAMB) == xFilial("CMA") + CM9->(CM9_ID + CM9_VERSAO) + T0Q->T0Q_CODAMB 
						cXml += "<fatRisco>"
						cXml +=		xTafTag( "codFatRis", Posicione( "T3E", 1, xFilial("T3E") + CMA->CMA_CODFAT, "T3E_CODIGO" ))
						cXml +=		xTafTag( "intConc"		, CMA->CMA_INTCON,,.T. )
						cXml +=		xTafTag( "tecMedicao"	, CMA->CMA_TECMED,,.T. )
						

						If LEA->(MsSeek(xFilial("LEA")+CM9->(CM9_ID + CM9->CM9_VERSAO) + T0Q->T0Q_CODAMB + CMA->CMA_CODFAT))
							
							While LEA->(!Eof()) .And. LEA->(LEA_FILIAL + LEA_ID + LEA_VERSAO + LEA_CODAMB + LEA_CODFAT ) == xFilial("CM9") + CM9->(CM9_ID + CM9_VERSAO) + T0Q->T0Q_CODAMB + CMA->CMA_CODFAT 
								cXml += "<epcEpi>"
								cXml += xTafTag( "utilizEPC" , LEA->LEA_UTZEPC )
								cXml += xTafTag( "utilizEPI" , LEA->LEA_UTZEPI )
								

								If LEB->( MsSeek( xFilial("LEB") + CM9->(CM9_ID + CM9->CM9_VERSAO) + T0Q->T0Q_CODAMB + CMA->CMA_CODFAT + LEA->LEA_UTZEPC) )
									While LEB->( !Eof() ) .And. LEB->(LEB_FILIAL + LEB_ID + LEB_VERSAO + LEB_CODAMB + LEB_CODFAT + LEB_UTZEPC ) == xFilial("CM9") + CM9->(CM9_ID + CM9_VERSAO) + T0Q->T0Q_CODAMB + CMA->CMA_CODFAT + LEA->LEA_UTZEPC
										cXml += "<epc>"
										cXml +=		xTafTag( "dscEpc"		, LEB->LEB_DESEPC )
										cXml +=		xTafTag( "eficEpc"	, xFunTrcSN(LEB->LEB_EFIEPC,1),,.T. )
										cXml += "</epc>"
										LEB->( DBSkip() )
									EndDo
								EndIf

								If CMB->( MsSeek( xFilial("CMB") + CM9->(CM9_ID + CM9->CM9_VERSAO) + T0Q->T0Q_CODAMB + CMA->CMA_CODFAT + LEA->LEA_UTZEPI) )
									While CMB->( !Eof() ) .And. CMB->(CMB_FILIAL + CMB_ID + CMB_VERSAO + CMB_CODAMB + CMB_CODFAT + CMB_UTZEPI ) == xFilial("CM9") + CM9->(CM9_ID + CM9_VERSAO) + T0Q->T0Q_CODAMB + CMA->CMA_CODFAT + LEA->LEA_UTZEPI
										cXml += "<epi>"
										cXml +=		xTafTag( "caEPI"				, CMB->CMB_CAEPI,,.T. )
										cXml +=		xTafTag( "efiEPI"				, xFunTrcSN(CMB->CMB_EFIEPI,1) )
										cXml +=		xTafTag( "medProtecao"		, xFunTrcSN(CMB->CMB_MEDPRT,1) )
										cXml +=		xTafTag( "condFuncto"		, xFunTrcSN(CMB->CMB_CNDFUN,1) )
										cXml +=		xTafTag( "przValid"			, xFunTrcSN(CMB->CMB_PRZVLD,1) )
										cXml +=		xTafTag( "periodicTroca"		, xFunTrcSN(CMB->CMB_PERTRC,1) )
										cXml +=		xTafTag( "higienizacao"		, xFunTrcSN(CMB->CMB_HIGIEN,1) )
										cXml +=	"</epi>"
										CMB->( DBSkip() )
									EndDo
								EndIf
								
								cXml += "</epcEpi>"
								LEA->(dbSkip())
							EndDo
						EndIf
							
						cXml += "</fatRisco>"
					CMA->(DbSkip() )
					EndDo
				EndIf
				cXml += "</infoAmb>"
			T0Q->( DBSkip() )
			EndDo
		EndIf
	EndIf
	
	//Finalização
	If CM9->CM9_EVENTO == "F" .OR. (CM9->CM9_EVENTO == 'R' .AND. cTpEvtAnt == 'F')
		dbSelectArea("T0Q")
		T0Q->(dBSetOrder( 1 ))
		If T0Q->(MsSeek( xFilial("T0Q") + CM9->CM9_ID + CM9->CM9_VERSAO ))
			While T0Q->( !Eof() ) .and. T0Q->(T0Q_FILIAL + T0Q_ID + T0Q_VERSAO) == xFilial("T0Q") + CM9->(CM9_ID + CM9_VERSAO)
				cXml += "<infoAmb>"
				cXml +=	xTafTag( "codAmb",Posicione( "T04", 1, xFilial("T04") + T0Q->T0Q_CODAMB, "T04_CODIGO" ) )
				cXml += "</infoAmb>"
				T0Q->( DBSkip() )
			EndDo
		EndIf
	EndIf
	
	dbSelectArea("T3S")
	T3S->(dBSetOrder( 1 ))
	If T3S->(MsSeek( xFilial("T3S") + CM9->CM9_ID + CM9->CM9_VERSAO ))
		While T3S->( !Eof() ) .and. T3S->(T3S_FILIAL + T3S_ID + T3S_VERSAO) == xFilial("T3S") + CM9->(CM9_ID + CM9_VERSAO)
			cXml3 += "<respReg>"
			cXml3 += xTafTag( "dtIni"	, T3S->T3S_DTINI )
			cXml3 += xTafTag( "dtFim"	, T3S->T3S_DTFIM,,.T. )
			cXml3 += xTafTag( "nisResp"	, T3S->T3S_NISRES )
			cXml3 += xTafTag( "nrOc"	, T3S->T3S_NROC )
			cXml3 += xTafTag( "ufOC"	, Posicione("C09",3,xFilial("C09")+T3S->T3S_UFOC,"C09_UF"),,.T.) 
			cXml3 += "</respReg>"
			T3S->(dbSkip())
		EndDo
	EndIf
			
	If CM9->CM9_EVENTO  == "I" .OR. (CM9->CM9_EVENTO == 'R' .AND. cTpEvtAnt == 'I')
  		If !Empty(CM9->CM9_DTINI)
  			cXml += 	"</iniExpRisco>"
  		EndIf
  		cXml += 	cXml3
  		cXml += 	"</infoExpRisco>"
	ElseIf CM9->CM9_EVENTO  == "A" .OR. (CM9->CM9_EVENTO == 'R' .AND. cTpEvtAnt == 'A')
		If !Empty(CM9->CM9_DTALT)
			cXml += 	"</altExpRisco>"
		EndIf
		cXml += 	cXml3
		cXml += 	"</infoExpRisco>"
	ElseIf CM9->CM9_EVENTO  == "F" .OR. (CM9->CM9_EVENTO == 'R' .AND. cTpEvtAnt == 'F')
		If !Empty(CM9->CM9_DTFIM)
			cXml += 	"</fimExpRisco>"
		EndIf
		cXml += 	cXml3
		cXml += "</infoExpRisco>"
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml( cXml, "CM9", cLayout, "ExpRisco", cInfEvt )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml( cXml, cLayout )
EndIf

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF264Grv
Funcao de gravacao para atender o registro S-2240/2365

@parametros:
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP para onde as informacoes deverao ser importadas
oDados -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )

@Return
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao

@author Mick William
@since 15/03/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF264Grv( cLayout, nOpc, cFilEv, oXML, cOwner )

Local cCmpsNoUpd 	as char
Local cCabec     	as char
Local cIdFunc 	as char
Local cEvento	 	as char
Local cTagRecibo 	as char
Local cDtInicio	as char
Local cDtAlter	as char
Local cDtFim	 	as char
Local cTagInicio 	as char
Local cTagAlt	 	as char
Local cTagFim	 	as char
Local cExpRisco	as char
Local cInconMsg  	as char
Local cPathLEA 	as char
Local cPathLEB 	as char
Local cPathT3S	as char
Local cEvenAtivo 	as char
Local cIdverAnt	as char
Local cErro 	 	as char
Local cErro1 	 	as char
Local cErro2	 	as char
Local cCodEvent  	as char

Local nCMA       	as numeric
Local nCMB    	as numeric
Local nLEA		 	as numeric
Local nLEB		 	as numeric
Local nT3S		 	as numeric
Local nI         	as numeric
Local nJ         	as numeric
Local nIndChv	 	as numeric
Local nSeqErrGrv 	as numeric
Local nRecno	 	as numeric

Local lRet      	as logical
Local lTransmit	as logical

Local aIncons   	as array
Local aRules    	as array
Local aChave    	as array
Local aGravaCM9	as array
Local aGravaT0Q	as array
Local aGravaCMA 	as array
Local aGravaCMB 	as array
Local aGravaLEA	as array
Local aGravaLEB	as array
Local aGravaT3S	as array

Local oModel    	as object

Private lVldModel	as logical
Private oDados   	as object

Default cLayout	:= ""
Default cFilEv 	:= ""
Default nOpc    	:= 1
Default oXML    	:= Nil
Default cOwner	:= ""

cCmpsNoUpd	:= "|CM9_FILIAL|CM9_ID|CM9_VERSAO|CM9_DTINI|CM9_VERANT|CM9_PROTPN|CM9_EVENTO|CM9_STATUS|CM9_ATIVO|"
cCabec    	:= "/eSocial/evtExpRisco/infoExpRisco"
cIdFunc 	:= ""
cEvento	:= ""
cTagRecibo	:= "/eSocial/evtExpRisco/ideEvento/nrRecibo"
cDtInicio	:= ""
cDtAlter	:= ""
cDtFim	 	:= ""
cTagInicio	:= cCabec + "/iniExpRisco/dtIniCondicao"
cTagAlt	:= cCabec + "/altExpRisco/dtAltCondicao"
cTagFim	:= cCabec + "/fimExpRisco/dtFimCondicao"
cExpRisco	:= ""
cInconMsg 	:= ""
cPathLEA 	:= ""
cPathLEB 	:= ""
cPathT3S	:= ""
cEvenAtivo	:= ""
cErro 		:= "ERRO15"
cErro1 	:= "ERRO16"
cErro2		:= "ERRO17"
cIdverAnt	:= ""
cCodEvent	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

nCMA      	:= 0
nCMB      	:= 0
nLEA		:= 0
nLEB		:= 0
nT3S		:= 0
nI        	:= 0
nJ        	:= 0
nIndChv	:= 5
nSeqErrGrv	:= 0
nRecno	 	:= ("CM9")->(Recno())

lRet      	:= .F.
lTransmit	:= .F. 

aIncons   	:= {}
aRules    	:= {}
aChave    	:= {}
aGravaCM9	:= {}
aGravaT0Q	:= {}
aGravaCMA 	:= {}
aGravaCMB 	:= {}
aGravaLEA	:= {}
aGravaLEB	:= {}
aGravaT3S	:= {}

oModel    	:= Nil

lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
oDados 	:= oXML

If oDados:XPathHasNode( cTagAlt )
	cDtAlter	:= FTafGetVal( cTagAlt, 'C', .F., @aIncons, .F., '', '' )
	cDtAlter	:= StrTran( cDtAlter, "-", "" )	
Endif

If oDados:XPathHasNode( cTagFim )
	cDtFim	:= FTafGetVal( cTagFim, 'C', .F., @aIncons, .F., '', '' )
	cDtFim	:= StrTran( cDtFim, "-", "" )	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oDados:XPathHasNode("/eSocial/evtExpRisco/ideVinculo/cpfTrab") .And. oDados:XPathHasNode("/eSocial/evtExpRisco/ideVinculo/matricula")
	cIdFunc	:= FGetIdInt( "cpfTrab"	, "matricula", "/eSocial/evtExpRisco/ideVinculo/cpfTrab", "/eSocial/evtExpRisco/ideVinculo/matricula")
ElseIf oDados:XPathHasNode("/eSocial/evtExpRisco/ideVinculo/cpfTrab") .And. !oDados:XPathHasNode("/eSocial/evtExpRisco/ideVinculo/matricula")
	cIdFunc	:= FGetIdInt( "cpfTrab"	,, "/eSocial/evtExpRisco/ideVinculo/cpfTrab")
EndIf

cDtInicio	:= FTafGetVal( cCabec + "/iniExpRisco/dtIniCondicao", 'C', .F., @aIncons, .F., '', '' )
cDtInicio	:= StrTran( cDtInicio, "-", "" )

Aadd( aChave, { "C", "CM9_FUNC"  , cIdFunc, .T.} ) 
Aadd( aChave, { "C", "CM9_DTINI", cDtInicio, .T. } )

cChave	:= Padr( cIdFunc, Tamsx3( aChave[ 1, 2 ])[1] ) + Padr( cDtInicio, Tamsx3( aChave[ 2, 2 ])[1] )

//Verifica se o evento ja existe na base
("CM9")->( DbSetOrder( 5 ) )
If ("CM9")->(MsSeek(FTafGetFil( cFilEv , @aIncons , "CM9" )+cChave+'1' ))      
	nOpc 		:= 4
	lTransmit 	:= IIf(CM9->CM9_STATUS == '4',.T.,.F.) 
	cEvenAtivo	:= CM9->CM9_EVENTO
	cIdverAnt	:= CM9->(CM9_ID+CM9_VERSAO)
	
EndIf

If lTransmit	
	If oDados:XPathHasNode( cTagInicio  ) .AND. (!oDados:XPathHasNode( cTagAlt  ) .AND. !oDados:XPathHasNode( cTagFim  ))
		If cEvenAtivo == "I" 
			cEvento := "R"
			cExpRisco := "/iniExpRisco"			
		Else
			//Não é possível integrar um evento de retificação, referente ao Início do Afastamento, quando houver uma Alteração ou Finalização ativa. 
			Aadd( aIncons, cErro1 )
		Endif
	Endif
	
	If oDados:XPathHasNode( cTagAlt ) 
		If cEvenAtivo $ "I|A"
			cEvento := IIf(cEvenAtivo == "A","R","A")
			cExpRisco := "/altExpRisco"
		Else
			Aadd( aIncons, cErro2 )//"Não é possível integrar um evento de Alteração quando houver uma Finalização ativa. 
		Endif
	Endif
	
	If oDados:XPathHasNode( cTagFim ) 
		If cEvenAtivo $ "I|F"
			cEvento := IIf(cEvenAtivo == "F","R","F")
			cExpRisco := "/iniExpRisco"	
		Else
			Aadd( aIncons, cErro ) //"Não é permitido a integração deste evento, enquanto houver outra alteração pendente de transmissão."
		EndIf
	Endif
Else
	If oDados:XPathHasNode( cTagInicio ) 
		cEvento := "I"
		cExpRisco := "/iniExpRisco"	
	EndIf
	If oDados:XPathHasNode( cTagAlt ) 
		cEvento := "A"
		cExpRisco := "/altExpRisco"
	EndIf
	If oDados:XPathHasNode( cTagFim ) 
		cEvento := "F"
		cExpRisco := "/iniExpRisco"	
	Endif
EndIf		

If Empty(aIncons)

	("CM9")->(dBGoTo(nRecno))
	Begin Transaction
		
		//Funcao para validar se a operacao desejada pode ser realizada
		If FTafVldOpe( "CM9", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA264", cCmpsNoUpd, 1, .F. )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF264Rul(cDtInicio,cDtAlter,cDtFim,@cInconMsg, @nSeqErrGrv, cCodEvent, cOwner )
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5
				oModel:LoadValue( "MODEL_CM9", "CM9_FILIAL", CM9->CM9_FILIAL )
				
				oModel:LoadValue( "MODEL_CM9", "CM9_EVENTO",	cEvento) 		       			
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nI := 1 to Len( aRules )
					oModel:LoadValue( "MODEL_CM9", aRules[ nI, 01 ], FTafGetVal( aRules[ nI, 02 ], aRules[ nI, 03 ], aRules[ nI, 04 ], @aIncons, .F. ) )
				Next nI
				
				nT3S := 1
				cT3SPath := cCabec + "/respReg[" + AllTrim(Str(nT3S)) + "]"				

				If nOpc == 4
					For nJ := 1 to oModel:GetModel( "MODEL_T3S" ):Length()
						oModel:GetModel( "MODEL_T3S" ):GoLine(nJ)
						oModel:GetModel( "MODEL_T3S" ):DeleteLine()
					Next nJ
				EndIf
				
				nT3S := 1
				While oDados:XPathHasNode(cT3SPath)
				
					If nOpc == 4 .Or. nT3S > 1
						oModel:GetModel( "MODEL_T3S" ):lValid:= .T.
						oModel:GetModel( "MODEL_T3S" ):AddLine()
					EndIf
 					
 					If oDados:XPathHasNode(cT3SPath + "/dtIni")
 						oModel:LoadValue( "MODEL_T3S", "T3S_DTINI", FTafGetVal( cT3SPath + "/dtIni", "D", .F., @aIncons, .F. ) )
					EndIf
					
					If oDados:XPathHasNode(cT3SPath + "/dtFim")
 						oModel:LoadValue( "MODEL_T3S", "T3S_DTFIM", FTafGetVal( cT3SPath + "/dtFim", "D", .F., @aIncons, .F. ) )
					EndIf
					
					If oDados:XPathHasNode(cT3SPath + "/nisResp")
 						oModel:LoadValue( "MODEL_T3S", "T3S_NISRES", FTafGetVal( cT3SPath + "/nisResp", "C", .F., @aIncons, .F. ) )
					EndIf
					
					If oDados:XPathHasNode(cT3SPath + "/nrOc")
 						oModel:LoadValue( "MODEL_T3S", "T3S_NROC", FTafGetVal( cT3SPath + "/nrOc", "C", .F., @aIncons, .F. ) )
					EndIf
											
					If oDados:XPathHasNode(cT3SPath + "/ufOC")
 						oModel:LoadValue( "MODEL_T3S", "T3S_UFOC", FGetIdInt( "uf","", cT3SPath + "/ufOC",,,,@cInconMsg, @nSeqErrGrv) )
					EndIf
					nT3S++
					cT3SPath := cCabec + "/respReg[" + AllTrim(Str(nT3S)) + "]"
				EndDo

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se trata de uma alteracao deleto todas as linhas do Grid³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nT0Q := 1
				cT0QPath := cCabec + cExpRisco + "/infoAmb[" + AllTrim(Str(nT0Q)) + "]"
				
				If nOpc == 4 		
					For nJ := 1 to oModel:GetModel( "MODEL_T0Q" ):Length()
						oModel:GetModel( "MODEL_T0Q" ):GoLine(nJ)
						oModel:GetModel( "MODEL_T0Q" ):DeleteLine()
					Next nJ
				EndIf
				

				nT0Q := 1
				While oDados:XPathHasNode(cT0QPath)

					If nOpc == 4 .Or. nT0Q > 1
						oModel:GetModel( "MODEL_T0Q" ):lValid:= .T.
						oModel:GetModel( "MODEL_T0Q" ):AddLine()
					EndIf
 					
 					if oDados:XPathHasNode(cT0QPath + "/codAmb")
 						oModel:LoadValue( "MODEL_T0Q", "T0Q_CODAMB", FGetIdInt( "codAmb"	 , "", cT0QPath + "/codAmb",,,,@cInconMsg, @nSeqErrGrv) )
					EndIf
					
					if oDados:XPathHasNode(cT0QPath + "/infoAtiv/dscAtivDes")
						oModel:LoadValue( "MODEL_T0Q", "T0Q_DATIVD", FTafGetVal( cT0QPath + "/infoAtiv/dscAtivDes", "C", .F., @aIncons, .F. ) )
 					EndIf
 					
 					nCMA := 1
					cCMAPath := cT0QPath + "/fatRisco[" + AllTrim(Str(nCMA)) + "]"
				
					If nOpc == 4
						For nJ := 1 to oModel:GetModel( "MODEL_CMA" ):Length()
							oModel:GetModel( "MODEL_CMA" ):GoLine( nJ )
							oModel:GetModel( "MODEL_CMA" ):DeleteLine()
						Next nJ
					EndIf


 					nCMA := 1					
					While oDados:XPathHasNode(cCMAPath)
						
						oModel:GetModel( "MODEL_CMA" ):lValid:= .T.
						If nOpc == 4 .Or. nCMA > 1
							oModel:GetModel( "MODEL_CMA" ):AddLine()
						EndIf				
						
						//if oDados:XPathHasNode(cT0QXPat + "/fatRisco[" + cValToChar(nCMA) + "]/codFatRis"))
						if oDados:XPathHasNode(cT0QPath + "/fatRisco[" + cValToChar(nCMA) + "]/codFatRis")
							oModel:LoadValue( "MODEL_CMA", "CMA_CODFAT", FGetIdInt( "codFatRis"	 , "",cT0QPath + "/fatRisco[" + cValToChar(nCMA) + "]/codFatRis",,,,@cInconMsg, @nSeqErrGrv))
						EndIf
						
						if oDados:XPathHasNode(cT0QPath + "/fatRisco[" + cValToChar(nCMA) + "]/intConc")
							oModel:LoadValue( "MODEL_CMA", "CMA_INTCON", FTafGetVal( cCMAPath + "/intConc" 	 , "C", .F., @aIncons, .F. ) )
						EndIf
						
						if oDados:XPathHasNode(cT0QPath + "/fatRisco[" + cValToChar(nCMA) + "]/tecMedicao")
							oModel:LoadValue( "MODEL_CMA", "CMA_TECMED", FTafGetVal( cCMAPath + "/tecMedicao", "C", .F., @aIncons, .F. ) )
						EndIf
						
						nLEA := 1
						cPathLEA := cCMAPath + "/epcEpi[" + cValToChar(nLEA) + "]"
						If nOpc == 4
							For nJ := 1 to oModel:GetModel( "MODEL_LEA" ):Length()
								oModel:GetModel( "MODEL_LEA" ):GoLine( nJ )
								oModel:GetModel( "MODEL_LEA" ):DeleteLine()
							Next nJ
						EndIf
						
						nLEA := 1
						While oDados:XPathHasNode(cPathLEA)
							
							oModel:GetModel( "MODEL_LEA" ):lValid:= .T.
							If nOpc == 4 .Or. nLEA > 1
								oModel:GetModel( "MODEL_LEA" ):AddLine()
							EndIf
						
							if oDados:XPathHasNode(cPathLEA + "/utilizEPC")
								oModel:LoadValue( "MODEL_LEA", "LEA_UTZEPC" , FTafGetVal(cPathLEA + "/utilizEPC" , "C", .F., @aIncons, .F. ) )
							EndIf
							
							if oDados:XPathHasNode(cPathLEA + "/utilizEPI")
								oModel:LoadValue( "MODEL_LEA", "LEA_UTZEPI" , FTafGetVal(cPathLEA + "/utilizEPI" , "C", .F., @aIncons, .F. ) )
							EndIf
							
							nLEB := 1
							cPathLEB := cPathLEA + "/epc[" + cValToChar(nLEB) + "]"
							If nOpc == 4
								For nJ := 1 to oModel:GetModel( "MODEL_LEB" ):Length()
									oModel:GetModel( "MODEL_LEB" ):GoLine( nJ )
									oModel:GetModel( "MODEL_LEB" ):DeleteLine()
								Next nJ
							EndIf
							
							nLEB := 1
							While oDados:XPathHasNode(cPathLEB)
								
								oModel:GetModel( "MODEL_LEB" ):lValid:= .T.
								If nOpc == 4 .Or. nLEB > 1
									oModel:GetModel( "MODEL_LEB" ):AddLine()
								EndIf
							
								if oDados:XPathHasNode(cPathLEB + "/dscEpc")
									oModel:LoadValue( "MODEL_LEB", "LEB_DESEPC" , FTafGetVal(cPathLEB + "/dscEpc" , "C", .F., @aIncons, .F. ) )
								EndIf
								
								if oDados:XPathHasNode(cPathLEB + "/eficEpc")
									oModel:LoadValue( "MODEL_LEB", "LEB_EFIEPC" , xFunTrcSN(FTafGetVal(cPathLEB + "/eficEpc" , "C", .F., @aIncons, .F. ),2) )
								EndIf
							
								nLEB++
								cPathLEB := cCMAPath + "/epcEpi[" + cValToChar(nLEA) + "]/epc[" + cValToChar(nLEB) + "]"
							EndDo

							nCMB := 1
							cCMBPath := cPathLEA + "/epi[" + AllTrim(Str(nCMB)) + "]"
							If nOpc == 4
								For nJ := 1 to oModel:GetModel( "MODEL_CMB" ):Length()
									oModel:GetModel( "MODEL_CMB" ):GoLine( nJ )
									oModel:GetModel( "MODEL_CMB" ):DeleteLine()
								Next nJ
							EndIf
							
							nCMB := 1					
							While oDados:XPathHasNode(cCMBPath)
								
								oModel:GetModel( "MODEL_CMB" ):lValid:= .T.
								If nOpc == 4 .Or. nCMB > 1
									oModel:GetModel( "MODEL_CMB" ):AddLine()
								EndIf				
								
								If oDados:XPathHasNode(cCMBPath + "/caEPI")
									oModel:LoadValue( "MODEL_CMB", "CMB_CAEPI" , FTafGetVal( cCMBPath + "/caEPI" 	 	 			, "C", .F., @aIncons, .F. ) )
								EndIf
								If oDados:XPathHasNode(cCMBPath + "/efiEPI")
									oModel:LoadValue( "MODEL_CMB", "CMB_EFIEPI", xFunTrcSN(FTafGetVal( cCMBPath + "/efiEPI" 	 	, "C", .F., @aIncons, .F. ),2) )
								EndIf
								If oDados:XPathHasNode(cCMBPath + "/medProtecao" )
									oModel:LoadValue( "MODEL_CMB", "CMB_MEDPRT", xFunTrcSN(FTafGetVal( cCMBPath + "/medProtecao" 	, "C", .F., @aIncons, .F. ),2) )
								EndIf
								If oDados:XPathHasNode(cCMBPath + "/condFuncto" )
									oModel:LoadValue( "MODEL_CMB", "CMB_CNDFUN", xFunTrcSN(FTafGetVal( cCMBPath + "/condFuncto" 	, "C", .F., @aIncons, .F. ),2) )
								EndIf
								If oDados:XPathHasNode(cCMBPath + "/przValid"	)
									oModel:LoadValue( "MODEL_CMB", "CMB_PRZVLD", xFunTrcSN(FTafGetVal( cCMBPath + "/przValid"		, "C", .F., @aIncons, .F. ),2) )
								EndIf
								If oDados:XPathHasNode(cCMBPath + "/periodicTroca")
									oModel:LoadValue( "MODEL_CMB", "CMB_PERTRC", xFunTrcSN(FTafGetVal( cCMBPath + "/periodicTroca"	, "C", .F., @aIncons, .F. ),2) )
								EndIf
								If oDados:XPathHasNode(cCMBPath + "/higienizacao" )
									oModel:LoadValue( "MODEL_CMB", "CMB_HIGIEN", xFunTrcSN(FTafGetVal( cCMBPath + "/higienizacao"	, "C", .F., @aIncons, .F. ),2) )
								EndIf
								nCMB++
								cCMBPath := cPathLEA + "/epi[" + AllTrim(Str(nCMB)) + "]"
							EndDo	
							
							nLEA++
							cPathLEA := cCMAPath + "/epcEpi[" + cValToChar(nLEA) + "]"
						EndDo

						nCMA++
						cCMAPath := cT0QPath + "/fatRisco[" + AllTrim(Str(nCMA)) + "]"

					EndDo
					
					nT0Q++
					cT0QPath := cCabec + cExpRisco + "/infoAmb[" + AllTrim(Str(nT0Q)) + "]"
				EndDo
			Endif 
			
			
			///ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetiva a operacao desejada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(cInconMsg)			
				If TafFormCommit( oModel )
					Aadd(aIncons, "ERRO19")
				Else
					lRet := .T.
				EndIf	 
			Else			
				Aadd(aIncons, cInconMsg)	
				DisarmTransaction()	
			EndIf								 			   
			oModel:DeActivate()
			If FindFunction('TafClearModel')
				TafClearModel(oModel)
			EndIf
		EndIf
	End Transaction
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 )
aRules := Nil

aSize( aChave, 0 )
aChave := Nil

Return{ lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF264Rul

Regras para gravacao das informacoes do registro S-2240/2365

@Param
cCabec - Cabecalho do caminho do arquivo XML

@Return
aRull  - Regras para a gravacao das informacoes

@author Mick William
@since 15/03/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF264Rul( cDtInicio, cDtAlter, cDtFim, cInconMsg, nSeqErrGrv, cCodEvent, cOwner )

Local aRull	as array

Default cDtInicio		:= ""
Default cDtAlter		:= ""
Default cDtFim		:= ""
Default cInconMsg		:= ""
Default nSeqErrGrv	:= 0
Default cCodEvent		:= ""
Default cOwner		:= ""

aRull	:= {}

//Campos da tabela CM9
If TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtExpRisco/ideVinculo/cpfTrab") ) .And. TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtExpRisco/ideVinculo/matricula") )
	aAdd( aRull, {"CM9_FUNC", FGetIdInt( "cpfTrab", "matricula","/eSocial/evtExpRisco/ideVinculo/cpfTrab" ,"/eSocial/evtExpRisco/ideVinculo/matricula",,,@cInconMsg, @nSeqErrGrv),"C",.T.}) //cpfTrab
ElseIf TafXNode( oDados, cCodEvent, cOwner, ("/eSocial/evtExpRisco/ideVinculo/cpfTrab"))
	aAdd( aRull, { "CM9_FUNC", FGetIdInt( "cpfTrab",, "/eSocial/evtExpRisco/ideVinculo/cpfTrab" ,,,,@cInconMsg, @nSeqErrGrv)                , "C", .T. } ) //cpfTrab
EndIf

	aAdd( aRull, { "CM9_DTINI", STOD(cDtInicio)                                          , "C", .T. } ) //dtIniCondicao

If !Empty(cDtAlter)
	aAdd( aRull, { "CM9_DTALT", STOD(cDtAlter)                                           , "D", .T. } ) //dtAltCondicao
Else
	If !Empty(CM9->CM9_DTALT)
		aAdd( aRull, { "CM9_DTALT", CM9->CM9_DTALT                                       , "D", .T. } ) //dtAltCondicao
	EndIf
EndIf

If !Empty(cDtFim)
	aAdd( aRull, { "CM9_DTFIM", STOD(cDtFim)                                             , "D", .T. } ) //dtFimCondicao
EndIf

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf264Vld
Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Leandro Prado
@since 09/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function Taf264Vld( cAlias, nRecno, nOpc, lJob )

Local aLogErro  as array
Local cIdCateg	as char
Local cCodCat	as char
Local lValid	as logical

Default lJob := .F.

aLogErro   := {}

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CM9->( Recno() )

If CM9->CM9_STATUS $ " 1"

	If Empty( CM9->CM9_FUNC )
		aAdd( aLogErro, { "CM9_FUNC", "000295", "CM9", nRecno } ) //STR0295  //Informação obrigatória para geração do arquivo XML
	Else

		xVldRegra( "C1E", "REGRA_EXISTE_INFO_EMPREGADOR"   , @aLogErro, { { CM9->CM9_DTINI , CM9->CM9_DTINI , CM9->CM9_FILIAL } }, "CM9" )
		xVldRegra( "CM9", "REGRA_EXISTE_VINCULO"           , @aLogErro, { { CM9->CM9_FUNC  , CM9->CM9_DTINI } }, "CM9" )
		xVldRegra( "CM9", "REGRA_VINCULO_ATIVO_NA_DTEVENTO", @aLogErro, { { CM9->CM9_FUNC  , CM9->CM9_DTINI } }, "CM9" )
		xVldRegra( "CM9", "REGRA_RETIFICA_MESMO_VINCULO"   , @aLogErro, { { CM9->CM9_EVENTO, CM9->CM9_FUNC, CM9->CM9_ID, CM9->CM9_VERANT } }, "CM9" )

		//A regra "REGRA_EVENTO_EXT_SEM_IMPACTO_FOPAG" nao foi desenvolvida pois ela se trata apenas de um
		//alerta de que as acoes no evento apos o fechamento da folha, nao terao impacto na propria folha.
		//xVldRegra( "CM9", "REGRA_EVENTO_EXT_SEM_IMPACTO_FOPAG", aLogErro, {} )

		xVldRegra( "CM9", "REGRA_EXISTE_CAT_OBITO_ANTERIOR", @aLogErro, { { CM9->CM9_FUNC, CM9->CM9_DTINI } }, "CM9" )

		//A regra "REGRA_EXCLUI_EVENTO_CDT_INICIO" nao foi desenvolvida pois sempre que um evento
		//de termino tiver sua transmissao valida, o respectivo evento de inicio sera inativado. 
		//xVldRegra( "CM9", "REGRA_EXCLUI_EVENTO_CDT_INICIO", aLogErro, {} )

		//A regra "REGRA_DUPLICIDADE_EVENTO_CDT" nao foi desenvolvida pois nunca teremos dois motivos de 
		//condicao diferenciada de trabalho por vinculo, ja que a mesma e a chave da aplicacao do evento.
		//xVldRegra( "CM9", "REGRA_DUPLICIDADE_EVENTO_CDT", aLogErro, {} )

		C9V->( DBSetOrder( 2 ) )
		If C9V->( MsSeek( xFilial("C9V") + CM9->CM9_FUNC + "1" ) )
			CUP->( DBSetOrder( 1 ) )
			If CUP->( MsSeek( xFilial("CUP") + C9V->C9V_ID + C9V->C9V_VERSAO ) )
				If DToS( CM9->CM9_DTINI ) < DToS( CUP->CUP_DTADMI )
					aAdd( aLogErro, { "CM9_DTINI", "000003", "CM9", nRecno } ) //STR0003 - "Verifique a data Inicial do Registro"
				EndIf
			Else
				aAdd( aLogErro, { "CM9_FUNC", "000295", "CM9", nRecno } ) //STR0295  //Informação obrigatória para geração do arquivo XML
			EndIf
		EndIf
	EndIf
	
	If !Empty( CM9->CM9_DTALT  )
		If CM9->CM9_DTALT < CM9->CM9_DTINI
			aAdd( aLogErro, { "CM9_DTALT", "000923", "CM9", nRecno } ) //STR0923 - "A data informada deve ser igual ou posterior à data de início na condição de exposição."
		EndIf
	EndIf

	If !Empty( CM9->CM9_DTFIM )
		If CM9->CM9_DTFIM < CM9->CM9_DTINI .OR. CM9->CM9_DTFIM < CM9->CM9_DTALT
			aAdd( aLogErro, { "CM9_DTFIM", "000924", "CM9", nRecno } ) //STR0924 - "A data informada deve ser uma data igual ou posterior a data de início da condição ou a data de alteração de condição quando for informada."
		EndIf
	EndIf
	
	T0Q->( DBSetOrder( 1 ) )
	If T0Q->( MsSeek( xFilial( "T0Q" ) + CM9->CM9_ID + CM9->CM9_VERSAO ) )
		While T0Q->( !Eof() ) .and. ( CM9->CM9_FILIAL + CM9_ID + CM9->CM9_VERSAO == T0Q->T0Q_FILIAL + T0Q->T0Q_ID + T0Q->T0Q_VERSAO )
			If Empty(T0Q->T0Q_DATIVD)
				aAdd( aLogErro, { "T0Q_DATIVD", "000010", "T0Q", nRecno } ) //Campo Inconsistente ou Vazio
			EndIf
			T04->( DBSetOrder( 1 ) )
			If !T04->( MsSeek( xFilial( "T04" ) + T0Q->T0Q_CODAMB ) )
				aAdd( aLogErro, { "T0Q_CODAMB", "000008", "T0Q", nRecno } ) //STR0008   //Registro não encontrado na tabela
			EndIf
			
			CMA->( DBSetOrder( 1 ) )
			If CMA->( MsSeek( xFilial( "CMA" ) + CM9->CM9_ID + CM9->CM9_VERSAO + T0Q->T0Q_CODAMB) )
				While CMA->( !Eof() ) .and. ( CM9->CM9_FILIAL + CM9->CM9_ID + CM9->CM9_VERSAO + T0Q->T0Q_CODAMB == CMA->CMA_FILIAL + CMA->CMA_ID + CMA->CMA_VERSAO + CMA->CMA_CODAMB)
					If !Empty( CMA->CMA_CODFAT )
						T09->( DBSetOrder( 1 ) )
						If T09->( MsSeek( xFilial( "T09" ) + T04->(T04_ID + T04_VERSAO)))
							While T09->( !Eof() ) .and. ( T09->(T09_FILIAL + T09_ID + T09_VERSAO + alltrim(T09_FATRIS)) == T04->(T04_FILIAL + T04_ID + T04_VERSAO) + CMA->CMA_CODFAT)
								T12->( DBSetOrder( 1 ) )
								If !T12->( MsSeek( xFilial( "T12" ) + CMA->CMA_CODFAT ) )
									aAdd( aLogErro, { "CMA_CODFAT", "000008", "CMA", nRecno } ) //STR0008   //Registro não encontrado na tabela
								EndIf
							T09->(DbSkip())
							EndDo
						EndIf
					Else
						aAdd( aLogErro, { "CMA_CODFAT", "000008", "CMA", nRecno } ) //STR0008   //Registro não encontrado na tabela
					EndIf
									CMA->( DBSkip() )
				EndDo
			EndIf
			
			CMB->( DBSetOrder( 1 ) )
			If CMB->( MsSeek( xFilial( "CMB" ) + CMB->CMB_ID + CMB->CMB_VERSAO + T0Q->T0Q_CODAMB ) )
				While CMB->( !Eof() ) .and. ( CMB->(CMB_ID + CMB_VERSAO + CMB_CODAMB == CM9->(CM9_ID + CM9_VERSAO) + T0Q->T0Q_CODAMB ))
					If Empty( CMB->CMB_CAEPI )
						aAdd( aLogErro, { "CMB_CAEPI", "000006", "CM9", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
					EndIf
					
					If !( CMB->CMB_EFIEPI $ "12" )
						aAdd( aLogErro, { "CMB_EFIEPI", "000006", "CMB", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
					EndIf
					
					If !( CMB->CMB_MEDPRT $ "12" )
						aAdd( aLogErro, { "CMB_MEDPRT", "000006", "CMB", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
					EndIf

					If !( CMB->CMB_CNDFUN $ "12" )
						aAdd( aLogErro, { "CMB_CNDFUN", "000006", "CMB", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
					EndIf

					If !( CMB->CMB_PRZVLD $ "12" )
						aAdd( aLogErro, { "CMB_PRZVLD", "000006", "CMB", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
					EndIf

					If !( CMB->CMB_PERTRC $ "12" )
						aAdd( aLogErro, { "CMB_PERTRC", "000006", "CMB", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
					EndIf

					If !( CMB->CMB_HIGIEN $ "12" )
						aAdd( aLogErro, { "CMB_HIGIEN", "000006", "CMB", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
					EndIf
				CMB->( DBSkip() )
				EndDo
			EndIf
		T0Q->( DBSkip() )
		EndDo
	EndIf

	//REGRA_VALIDA_TRABALHADOR_BASE_CNIS
	lValid := .T.
	C9V->( DbSetOrder( 2 ) )
	If C9V->( MsSeek ( xFilial("C9V") + CM9->CM9_FUNC + "1") )
		cIdCateg := Posicione("CUP",1,xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO), "CUP_CODCAT")

		If !Empty( cIdCateg )
			cCodCat := Posicione("C87",1,xFilial("C87") + cIdCateg, "C87_CODIGO")

			If !Empty(cCodCat) .And. !(cCodCat $ "901|903|904") .And. Empty( C9V->C9V_NIS )
				lValid := .F.
				AADD(aLogErro,{"C9V_NIS", "001049", "C9V", nRecno }) //STR1049 - "O preenchimento é obrigatório, exceto se o código de categoria do trabalhador for igual a [901, 903, 904]."
			Endif
		EndIf

		If (TafColumnPos('C9V_CATCI')) .And. lValid
			cCodCat := Posicione("C87",1,xFilial("C87") + C9V->C9V_CATCI, "C87_CODIGO")

			If !Empty(cCodCat) .And. !(cCodCat $ "901|903|904") .And. Empty( C9V->C9V_NIS )
				AADD(aLogErro,{"C9V_NIS", "001049", "C9V", nRecno }) //STR1049 - "O preenchimento é obrigatório, exceto se o código de categoria do trabalhador for igual a [901, 903, 904]."
			Endif
		EndIf
	Endif

	//ATUALIZO O STATUS DO REGISTRO
	If Len( aLogErro ) > 0
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		If RecLock( "CM9", .F. )
				CM9->CM9_STATUS := "1"
			CM9->( MsUnlock() )
		EndIf
	Else
		If RecLock( "CM9", .F. )
				CM9->CM9_STATUS := "0"
			CM9->( MsUnlock() )
		EndIf
	EndIf

Else
	aAdd( aLogErro, { "CM9", "000305", "CM9", nRecno } ) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr( aLogErro )
EndIf

Return( aLogErro )


//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que gera a exclusão do evento (S-3000)

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@author Mick William
@since 15/03/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc )

Local cVerAnt    	as char
Local cProtocolo 	as char
Local cVersao    	as char
Local cChvRegAnt 	as char
Local cEvento    	as char

Local nOperation 	as numeric
Local nI         	as numeric
Local nlI        	as numeric
Local nlY   		as numeric
Local nJ         	as numeric
Local nQ		 	as numeric
Local nIgAdd	 	as numeric
Local nI5Add	 	as numeric
Local nT0Q 		as numeric
Local nT3S			as numeric
Local nCMA 		as numeric
Local nCMAAdd 	as numeric
Local nLEA 		as numeric
Local nLEAAdd 	as numeric
Local nCMB 		as numeric 
Local nCMBAdd 	as numeric
Local nLEB 		as numeric 
Local nLEBAdd 	as numeric

Local aGravaCM9  	as array
Local aGravaT0Q	as array
Local aGravaCMA  	as array
Local aGravaCMB  	as array
Local aGravaLEA	as array
Local aGravaLEB	as array
Local aGravaT3S	as array

Local oModelCM9  	as object
Local oModelT0Q  	as object
Local oModelCMA  	as object
Local oModelLEA  	as object 
Local oModelCMB  	as object
Local oModelLEB  	as object 
Local oModelT3S	as object

cVerAnt    	:= ""
cProtocolo 	:= ""
cVersao    	:= ""
cChvRegAnt 	:= ""
cEvento    	:= ""

nOperation 	:= oModel:GetOperation()
nlI				:= 0
nlY				:= 0
nI        		:= 0
nJ        		:= 0
nQ		 		:= 0
nIgAdd	 		:= 0
nI5Add	 		:= 0
nT0Q			:= 0
nT3S			:= 0
nCMA			:= 0
nCMAAdd 		:= 0
nLEA			:= 0
nLEAAdd 		:= 0
nCMB			:= 0
nCMBAdd 		:= 0
nLEB			:= 0
nLEBAdd 		:= 0

aGravaCM9 		:= {}
aGravaT0Q		:= {}
aGravaCMA 		:= {}
aGravaCMB 		:= {}
aGravaLEB		:= {}
aGravaLEA		:= {}
aGravaT3S		:= {}

oModelCM9  	:= Nil
oModelT0Q  	:= Nil
oModelCMA  	:= Nil
oModelCMB  	:= Nil
oModelLEB		:= Nil
oModelLEA		:= NIl 
oModelT3S		:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	//Posiciona o item
	dbSelectArea("CM9")
	("CM9")->( DBGoTo( nRecno ) )

	//Carrego a Estrutura dos Models a serem gravados	

	oModelCM9 := oModel:GetModel( "MODEL_CM9" )
	oModelT0Q := oModel:GetModel( "MODEL_T0Q" )
	oModelCMA := oModel:GetModel( "MODEL_CMA" )
	oModelCMB := oModel:GetModel( "MODEL_CMB" )
	oModelLEA := oModel:GetModel( "MODEL_LEA" )
	oModelLEB := oModel:GetModel( "MODEL_LEB" )
	oModelT3S := oModel:GetModel( "MODEL_T3S" )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt    := oModelCM9:GetValue( "CM9_VERSAO" )
	cProtocolo := oModelCM9:GetValue( "CM9_PROTUL" )
	cEvento    := oModelCM9:GetValue( "CM9_EVENTO" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu gravo as informacoes que foram carregadas       ³
	//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
	//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
	//³nao devem ser consideradas neste momento                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to Len( oModelCM9:aDataModel[ 1 ] )
		aAdd( aGravaCM9, { oModelCM9:aDataModel[ 1, nI, 1 ], oModelCM9:aDataModel[ 1, nI, 2 ] } )
	Next
	
	//T3S				  
	For nT3S := 1 To oModel:GetModel( 'MODEL_T3S' ):Length() 
		oModel:GetModel( 'MODEL_T3S' ):GoLine(nT3S)
		
		If !oModel:GetModel( 'MODEL_T3S' ):IsDeleted()
			aAdd( aGravaT3S, {  oModelT3S:GetValue( "T3S_DTINI" ),;
								oModelT3S:GetValue( "T3S_DTFIM" ),;
								oModelT3S:GetValue( "T3S_NISRES"),;
								oModelT3S:GetValue( "T3S_NROC"  ),;
								oModelT3S:GetValue( "T3S_UFOC"  ) } )
		EndIf										
	Next nT3S //Fim - T3S
				
	
	For nT0Q := 1 To oModel:GetModel( 'MODEL_T0Q' ):Length()
		oModel:GetModel( 'MODEL_T0Q' ):Goline(nT0Q) 

		If !oModel:GetModel( 'MODEL_T0Q' ):IsDeleted()								
			aAdd( aGravaT0Q, {  oModelT0Q:GetValue( "T0Q_CODAMB" ),;
								oModelT0Q:GetValue( "T0Q_DATIVD" ) } )

			For nCMA := 1 To oModel:GetModel( 'MODEL_CMA' ):Length() 
				oModel:GetModel( 'MODEL_CMA' ):GoLine(nCMA)
				
				If !oModel:GetModel( 'MODEL_CMA' ):IsDeleted()
						aAdd( aGravaCMA, { oModelT0Q:GetValue( "T0Q_CODAMB" ),;
										   oModelCMA:GetValue( "CMA_CODFAT" ),;
										   oModelCMA:GetValue( "CMA_INTCON" ),;
									 	   oModelCMA:GetValue( "CMA_TECMED" ) } )

					For nLEA := 1 To oModel:GetModel( 'MODEL_LEA' ):Length() 
						oModel:GetModel( 'MODEL_LEA' ):GoLine(nLEA)
						
						If !oModel:GetModel( 'MODEL_LEA' ):IsDeleted()
							 	aAdd( aGravaLEA, { oModelT0Q:GetValue( "T0Q_CODAMB" ),;
												   oModelCMA:GetValue( "CMA_CODFAT" ),;
												   oModelLEA:GetValue( "LEA_UTZEPC" ),;
												   oModelLEA:GetValue( "LEA_UTZEPI" )} )
							
							//CMB					  
							For nCMB := 1 To oModel:GetModel( 'MODEL_CMB' ):Length() 
								oModel:GetModel( 'MODEL_CMB' ):GoLine(nCMB)
								
								If !oModel:GetModel( 'MODEL_CMB' ):IsDeleted()
									aAdd (aGravaCMB ,{	  oModelT0Q:GetValue( "T0Q_CODAMB"),;
														  oModelCMA:GetValue( "CMA_CODFAT"),;
														  oModelLEA:GetValue( "LEA_UTZEPC"),;
														  oModelCMB:GetValue( "CMB_CAEPI" ),;
														  oModelCMB:GetValue( "CMB_EFIEPI"),;
														  oModelCMB:GetValue( "CMB_MEDPRT"),;
														  oModelCMB:GetValue( "CMB_CNDFUN"),;
														  oModelCMB:GetValue( "CMB_PRZVLD"),;
														  oModelCMB:GetValue( "CMB_PERTRC"),;
														  oModelCMB:GetValue( "CMB_HIGIEN") } )
								EndIf										
							Next nCMB //Fim - CMB
							
							//Grava LEB
							For nLEB := 1 To oModel:GetModel( 'MODEL_LEB' ):Length()
								oModel:GetModel( 'MODEL_LEB' ):Goline(nLEB)
								
								If !oModel:GetModel( 'MODEL_LEB' ):IsDeleted()
									aAdd (aGravaLEB ,{  oModelT0Q:GetValue( "T0Q_CODAMB"),;
														oModelCMA:GetValue( "CMA_CODFAT"),;
														oModelLEA:GetValue( "LEA_UTZEPC"),;
														oModelLEB:GetValue( "LEB_DESEPC"),;
													  	oModelLEB:GetValue( "LEB_EFIEPC") } )
								EndIf
							Next nLEB //Fim - LEB
					
						EndIf
					Next nLEA //Fim - LEA
				
				EndIf
			Next nCMA //Fim - CMA
		
		EndIf
	Next nT0Q //Fim - T0Q
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seto o campo como Inativo e gravo a versao do novo registro³
	//³no registro anterior                                       ³
	//|                                                           |
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FAltRegAnt( "CM9", "2" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu preciso setar a operacao do model³
	//³como Inclusao                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oModel:DeActivate()
	oModel:SetOperation( 3 )
	oModel:Activate()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu realizo a inclusao do novo registro ja³
	//³contemplando as informacoes alteradas pelo usuario     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nlI := 1 To Len( aGravaCM9 )	
		oModel:LoadValue( 'MODEL_CM9', aGravaCM9[ nlI, 1 ], aGravaCM9[ nlI, 2 ] )
	Next  
	

	For nT3S := 1 To Len( aGravaT3S )
		oModel:GetModel( 'MODEL_T3S' ):LVALID	:= .T.

		If nT3S > 1
			oModel:GetModel( 'MODEL_T3S' ):AddLine()
		EndIf
		
		oModel:LoadValue( "MODEL_T3S", "T3S_DTINI" , aGravaT3S[nT3S][1] )
		oModel:LoadValue( "MODEL_T3S", "T3S_DTFIM" , aGravaT3S[nT3S][2] ) 
		oModel:LoadValue( "MODEL_T3S", "T3S_NISRES", aGravaT3S[nT3S][3] ) 
		oModel:LoadValue( "MODEL_T3S", "T3S_NROC"  , aGravaT3S[nT3S][4] ) 
		oModel:LoadValue( "MODEL_T3S", "T3S_UFOC"  , aGravaT3S[nT3S][5] ) 
		     
	Next nT3S //Fim - T3S
	
	
	For nT0Q := 1 To Len( aGravaT0Q )
		oModel:GetModel( 'MODEL_T0Q' ):LVALID	:= .T.

		If nT0Q > 1
			oModel:GetModel( 'MODEL_T0Q' ):AddLine()
		EndIf
		oModel:LoadValue( "MODEL_T0Q", "T0Q_CODAMB", aGravaT0Q[nT0Q][1] )
		oModel:LoadValue( "MODEL_T0Q", "T0Q_DATIVD", aGravaT0Q[nT0Q][2] )

		nCMAAdd := 1
		For nCMA := 1 To Len( aGravaCMA )
			If aGravaCMA[nCMA][1] == aGravaT0Q[nT0Q][1]
				oModel:GetModel( 'MODEL_CMA' ):LVALID	:= .T.

				If nCMAAdd > 1
					oModel:GetModel( 'MODEL_CMA' ):AddLine()
				EndIf
				oModel:LoadValue( "MODEL_CMA", "CMA_CODFAT", aGravaCMA[nCMA][2] )
				oModel:LoadValue( "MODEL_CMA", "CMA_INTCON", aGravaCMA[nCMA][3] )
				oModel:LoadValue( "MODEL_CMA", "CMA_TECMED", aGravaCMA[nCMA][4] )					

				nLEAAdd := 1
				For nLEA := 1 To Len( aGravaLEA )
					If aGravaLEA[nLEA][1] == aGravaT0Q[nT0Q][1] .And. aGravaLEA[nLEA][2] == aGravaCMA[nCMA][2]
						oModel:GetModel( 'MODEL_LEA' ):LVALID	:= .T.

						If nLEAAdd > 1
							oModel:GetModel( 'MODEL_LEA' ):AddLine()
						EndIf
						
							oModel:LoadValue( "MODEL_LEA", "LEA_UTZEPI", aGravaLEA[nLEA][3] )
							oModel:LoadValue( "MODEL_LEA", "LEA_UTZEPC", aGravaLEA[nLEA][4] )

							nCMBAdd := 1
							For nCMB := 1 To Len( aGravaCMB )
								If aGravaCMB[nCMB][1] == aGravaT0Q[nT0Q][1] .And. aGravaCMB[nCMB][2] == aGravaCMA[nCMA][2] .And. aGravaCMB[nCMB][3] == aGravaLEA[nLEA][3]
									oModel:GetModel( 'MODEL_CMB' ):LVALID	:= .T.
			
									If nCMBAdd > 1
										oModel:GetModel( 'MODEL_CMB' ):AddLine()
									EndIf
										oModel:LoadValue( "MODEL_CMB", "CMB_CAEPI",  aGravaCMB[nCMB][4] )
										oModel:LoadValue( "MODEL_CMB", "CMB_EFIEPI", aGravaCMB[nCMB][5] )
										oModel:LoadValue( "MODEL_CMB", "CMB_MEDPRT", aGravaCMB[nCMB][6] )
										oModel:LoadValue( "MODEL_CMB", "CMB_CNDFUN", aGravaCMB[nCMB][7] )
										oModel:LoadValue( "MODEL_CMB", "CMB_PRZVLD", aGravaCMB[nCMB][8] )
										oModel:LoadValue( "MODEL_CMB", "CMB_PERTRC", aGravaCMB[nCMB][9] )
										oModel:LoadValue( "MODEL_CMB", "CMB_HIGIEN", aGravaCMB[nCMB][10] )												
	
									nCMBAdd++
								EndIf
				            Next nCMB //Fim - CMB
				            
							nLEBAdd := 1
							For nLEB := 1 To Len( aGravaLEB )
								If aGravaLEB[nLEB][1] == aGravaT0Q[nT0Q][1] .And. aGravaLEB[nLEB][2] == aGravaCMA[nCMA][2] .And. aGravaLEB[nLEB][3] == aGravaLEA[nLEA][3]
									oModel:GetModel( 'MODEL_LEB' ):LVALID	:= .T.
			
									If nLEBAdd > 1
										oModel:GetModel( 'MODEL_LEB' ):AddLine()
									EndIf
									
										oModel:LoadValue( "MODEL_LEB", "LEB_DESEPC", aGravaLEB[nLEB][4] )
										oModel:LoadValue( "MODEL_LEB", "LEB_EFIEPC", aGravaLEB[nLEB][5] )
	
									nLEBAdd++
								EndIf
				            Next nLEB //Fim - LEB

						nLEAAdd++
					EndIf
	            Next nLEA //Fim - LEA

				nCMAAdd++
			EndIf
        Next nCMA //Fim - CMA				
	
	Next nT0Q //Fim - T0Q

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao que sera gravada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVersao := xFunGetVer()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oModel:LoadValue( "MODEL_CM9"	, "CM9_VERSAO", cVersao    )
	oModel:LoadValue( "MODEL_CM9"	, "CM9_VERANT", cVerAnt    )
	oModel:LoadValue( "MODEL_CM9"	, "CM9_PROTPN", cProtocolo )
	oModel:LoadValue( "MODEL_CM9"	, "CM9_PROTUL", ""         )
	
	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_CM9", "CM9_EVENTO", "E" )
	oModel:LoadValue( "MODEL_CM9", "CM9_ATIVO" , "1" )

	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_CM9', 'CM9' )	
	EndIf

	FwFormCommit( oModel )
	TAFAltStat( 'CM9',"6" )
	
End Transaction

Return ( .T. )

