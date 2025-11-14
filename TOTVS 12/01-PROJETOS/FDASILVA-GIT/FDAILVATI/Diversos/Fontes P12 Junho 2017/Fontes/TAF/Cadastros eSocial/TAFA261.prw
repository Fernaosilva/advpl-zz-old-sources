#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA261.CH" 
//-------------------------------------------------------------------

/*/{Protheus.doc} TAFA261
Afastamento Temporario

@author Leandro Prado
@since 05/09/2013
@version 1.0
/*/ 
//-------------------------------------------------------------------
Function TAFA261()

Private oBrw as object 

oBrw :=  FWmBrowse():New()

If TAFAlsInDic( "T6M" )

	oBrw:SetDescription(STR0001)    //Afastamento Temporario
	oBrw:SetAlias( 'CM6')
	oBrw:SetMenuDef( 'TAFA261' )
	oBrw:SetCacheView(.F.)
	oBrw:DisableDetails()
	oBrw:SetFilterDefault( "CM6_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	
	TafLegend(3,"CM6",@oBrw)
	
	oBrw:Activate() 
	
Else
	Aviso( STR0013, TafAmbInvMsg(), { STR0014 }, 2 ) //##"Dicionário Incompatível" ##"Encerrar"
EndIf

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 05/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAF261Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf261Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'CM6', 'TAFA261' )" , "3" } )
Aadd( aFuncao, { "" , "TAFXmlLote( 'CM6', 'S-2230' , 'evtAfastTemp' , 'TAF261Xml' )" , "5" } )

lMenuDIf := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDIf )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA261' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA261" , , aFuncao, ,STR0009,STR0010,STR0011) //"Retificar Evento" "Alterar Motivo" "Alterar Fim do Período"
EndIf

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Leandro Prado
@since 05/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruCM6 as object
Local oStruT6M as object
Local oModel 	 as object

oStruCM6	:= FWFormStruct( 1, 'CM6' )
oStruT6M	:= FWFormStruct( 1, 'T6M' )

oModel 	:= MPFormModel():New( 'TAFA261' , , , {|oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCM6:SetProperty( "*", MODEL_FIELD_VALID, ) 		
EndIf

If Type("cOperEvnt") <> "U"
	If cOperEvnt == '1' .AND. CM6->CM6_STATUS <> '4' .AND. CM6->CM6_EVENTO == 'I'
		oStruCM6:SetProperty( "CM6_ADTAFA",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_AMOTAF",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_DAMOTA",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_EFRETR",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_ORIALT",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_IDPROC",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_DPROCJ",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_DTFAFA",MODEL_FIELD_WHEN,{|| .F. })
	ElseIf cOperEvnt $ '2|3'
	
		oStruCM6:SetProperty( "CM6_FUNC"  ,MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_DFUNC" ,MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_DTAFAS",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_MOTVAF",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_DMOTVA",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_INFMTV",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_TPACID",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_INFOCE",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_CNPJCE",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_CNPJSD",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_INFOSD",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_OBSERV",MODEL_FIELD_WHEN,{|| .F. })
		
		If cOperEvnt $ '2'
			oStruCM6:SetProperty( "CM6_DTFAFA",MODEL_FIELD_WHEN,{|| .F. })
		Else
			oStruT6M:SetProperty( "T6M_CODCID",MODEL_FIELD_WHEN,{|| .F. })
			oStruT6M:SetProperty( "T6M_DCODCI",MODEL_FIELD_WHEN,{|| .F. })
			oStruT6M:SetProperty( "T6M_DIASAF",MODEL_FIELD_WHEN,{|| .F. })
			oStruT6M:SetProperty( "T6M_IDPROF",MODEL_FIELD_WHEN,{|| .F. })
			oStruT6M:SetProperty( "T6M_DIDPRO",MODEL_FIELD_WHEN,{|| .F. })						
			oStruCM6:SetProperty( "CM6_ADTAFA",MODEL_FIELD_WHEN,{|| .F. })
			oStruCM6:SetProperty( "CM6_AMOTAF",MODEL_FIELD_WHEN,{|| .F. })
			oStruCM6:SetProperty( "CM6_DAMOTA",MODEL_FIELD_WHEN,{|| .F. })
			oStruCM6:SetProperty( "CM6_EFRETR",MODEL_FIELD_WHEN,{|| .F. })
			oStruCM6:SetProperty( "CM6_ORIALT",MODEL_FIELD_WHEN,{|| .F. })
			oStruCM6:SetProperty( "CM6_IDPROC",MODEL_FIELD_WHEN,{|| .F. })
			oStruCM6:SetProperty( "CM6_DPROCJ",MODEL_FIELD_WHEN,{|| .F. })
		Endif
	Endif
Else
	//Em caso de inclusão eu bloqueio os campos de alteração e finalização de afastamento 		
	oStruCM6:SetProperty( "CM6_ADTAFA",MODEL_FIELD_WHEN,{|| .F. })
	oStruCM6:SetProperty( "CM6_AMOTAF",MODEL_FIELD_WHEN,{|| .F. })
	oStruCM6:SetProperty( "CM6_DAMOTA",MODEL_FIELD_WHEN,{|| .F. })
	oStruCM6:SetProperty( "CM6_EFRETR",MODEL_FIELD_WHEN,{|| .F. })
	oStruCM6:SetProperty( "CM6_ORIALT",MODEL_FIELD_WHEN,{|| .F. })
	oStruCM6:SetProperty( "CM6_IDPROC",MODEL_FIELD_WHEN,{|| .F. })
	oStruCM6:SetProperty( "CM6_DPROCJ",MODEL_FIELD_WHEN,{|| .F. })
	oStruCM6:SetProperty( "CM6_DTFAFA",MODEL_FIELD_WHEN,{|| .F. })
Endif

// INFORMAÇÕES DO AFASTAMENTO TEMPORÁRIO 
oModel:AddFields('MODEL_CM6', /*cOwner*/, oStruCM6)

// INFO ATESTADO
oModel:AddGrid('MODEL_T6M', 'MODEL_CM6', oStruT6M)
oModel:GetModel('MODEL_T6M'):SetOptional(.T.)
oModel:GetModel('MODEL_T6M'):SetUniqueLine({'T6M_SEQUEN'})
oModel:GetModel('MODEL_T6M'):SetMaxLine(9) 


//PRIMARY KEY
oModel:GetModel('MODEL_CM6'):SetPrimaryKey({'CM6_FILIAL', 'CM6_FUNC', 'CM6_DTAFAS'})

// RELATIONS
oModel:SetRelation('MODEL_T6M', {{'T6M_FILIAL','xFilial("T6M")'}, {'T6M_ID','CM6_ID'}, {'T6M_VERSAO','CM6_VERSAO'}}, T6M->(IndexKey(1)))



Return oModel 
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Leandro Prado
@since 05/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   	as object
Local oStruCM6a 	as object
Local oStruCM6b	as object
Local oStruT6M	as object
Local oView    	as object

Local cCmpFil  	as char
Local cGrupo  	as char

oModel		:= FwLoadModel("TAFA261")
oStruCM6a	:= Nil
oStruCM6b	:= Nil
oStruT6M	:= FWFormStruct( 2, 'T6M' )

cCmpFil	:= ""
cGrupo	 	:= 'GRP_INICIO'

oView		:= FWFormView():New()

oView:SetModel( oModel )
oView:SetContinuousForm()


// Campos do folder Informacoes do Afastamento

cCmpFil	:= 'CM6_ID|CM6_FUNC|CM6_DFUNC|CM6_DTAFAS|CM6_MOTVAF|CM6_DMOTVA|CM6_INFMTV|CM6_TPACID|CM6_OBSERV|'
cCmpFil	+= 'CM6_CNPJCE|CM6_INFOCE|CM6_CNPJSD|CM6_INFOSD|CM6_ADTAFA|CM6_AMOTAF|CM6_DAMOTA|CM6_EFRETR|"
cCmpFil	+= 'CM6_DTFAFA|CM6_ORIALT|CM6_IDPROC|CM6_DPROCJ|'

oStruCM6a	:= FwFormStruct( 2, 'CM6', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Informações do Afastamento
	
// Campos do folder Protocolo de Transmissão
cCmpFil	:= 'CM6_PROTUL|'
oStruCM6b	:= FwFormStruct( 2, 'CM6', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Protocolo de Transmissão


/*----------------------------------------------------------------------------------
									Esrutura da View
------------------------------------------------------------------------------------*/
oView:AddField("VIEW_CM6a",oStruCM6a,"MODEL_CM6")
oView:EnableTitleView("VIEW_CM6a",STR0005) //Afastamento Temporario

oView:AddField("VIEW_CM6b",oStruCM6b,"MODEL_CM6")
oView:EnableTitleView("VIEW_CM6b",STR0008) //Protocolo de Transmissão

oView:AddGrid( 'VIEW_T6M', oStruT6M, 'MODEL_T6M' )
oView:EnableTitleView( 'VIEW_T6M',STR0015) //"Informações do Atestado"
oView:AddIncrementField( 'VIEW_T6M', 'T6M_SEQUEN' ) 


/*----------------------------------------------------------------------------------
								Estrutura do Folder
------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox("PAINEL_CM6",100)

oView:CreateFolder("FOLDER_CM6","PAINEL_CM6")  

oView:AddSheet( 'FOLDER_CM6', "ABA01", STR0005 ) //"Informações do Afastamento"  
oView:CreateHorizontalBox("PAINEL_CM6a",60,,,"FOLDER_CM6","ABA01")
oView:CreateHorizontalBox("PAINEL_T6M" ,40,,,"FOLDER_CM6","ABA01")

oView:AddSheet( 'FOLDER_CM6', "ABA02", STR0008 ) //"Protocolo de Transmissão"
oView:CreateHorizontalBox("PAINEL_CM6b",100,,,"FOLDER_CM6","ABA02")

/*----------------------------------------------------------------------------------
							  Estrutura de Amarração
------------------------------------------------------------------------------------*/
oView:SetOwnerView("VIEW_CM6a","PAINEL_CM6a")
oView:SetOwnerView("VIEW_T6M" ,"PAINEL_T6M" )
oView:SetOwnerView("VIEW_CM6b","PAINEL_CM6b")

/*----------------------------------------------------------------------------------
------------------------------------------------------------------------------------*/
oStruCM6a:AddGroup ( 'GRP_INICIO', STR0012 , '' , 1 )	//'Início'
oStruCM6a:AddGroup ( 'GRP_ALTERA', STR0006 , '' , 1 )	//'Alteração'
oStruCM6a:AddGroup ( 'GRP_FINAL' , STR0007 , '' , 1 )	//'Fim/Retorno'

oStruCM6a:SetProperty( 'CM6_FUNC'    , MVC_VIEW_GROUP_NUMBER , 'GRP_INICIO' )
oStruCM6a:SetProperty( 'CM6_ID'      , MVC_VIEW_GROUP_NUMBER , 'GRP_INICIO' )
oStruCM6a:SetProperty( 'CM6_DFUNC'   , MVC_VIEW_GROUP_NUMBER , 'GRP_INICIO' )
oStruCM6a:SetProperty( 'CM6_DTAFAS'  , MVC_VIEW_GROUP_NUMBER , 'GRP_INICIO' )
oStruCM6a:SetProperty( 'CM6_MOTVAF'  , MVC_VIEW_GROUP_NUMBER , 'GRP_INICIO' )
oStruCM6a:SetProperty( 'CM6_DMOTVA'  , MVC_VIEW_GROUP_NUMBER , 'GRP_INICIO' )
oStruCM6a:SetProperty( 'CM6_TPACID'  , MVC_VIEW_GROUP_NUMBER , 'GRP_INICIO' )
oStruCM6a:SetProperty( 'CM6_INFOCE'  , MVC_VIEW_GROUP_NUMBER , 'GRP_INICIO' )
oStruCM6a:SetProperty( 'CM6_CNPJCE'  , MVC_VIEW_GROUP_NUMBER , 'GRP_INICIO' )
oStruCM6a:SetProperty( 'CM6_CNPJSD'  , MVC_VIEW_GROUP_NUMBER , 'GRP_INICIO' )
oStruCM6a:SetProperty( 'CM6_INFOSD'  , MVC_VIEW_GROUP_NUMBER , 'GRP_INICIO' )
oStruCM6a:SetProperty( 'CM6_OBSERV'  , MVC_VIEW_GROUP_NUMBER , 'GRP_INICIO' )

oStruCM6a:SetProperty( 'CM6_ADTAFA'  , MVC_VIEW_GROUP_NUMBER , 'GRP_ALTERA' )
oStruCM6a:SetProperty( 'CM6_AMOTAF'  , MVC_VIEW_GROUP_NUMBER , 'GRP_ALTERA' )
oStruCM6a:SetProperty( 'CM6_DAMOTA'  , MVC_VIEW_GROUP_NUMBER , 'GRP_ALTERA' )
oStruCM6a:SetProperty( 'CM6_EFRETR'  , MVC_VIEW_GROUP_NUMBER , 'GRP_ALTERA' )
oStruCM6a:SetProperty( 'CM6_ORIALT'  , MVC_VIEW_GROUP_NUMBER , 'GRP_ALTERA' )
oStruCM6a:SetProperty( 'CM6_IDPROC'  , MVC_VIEW_GROUP_NUMBER , 'GRP_ALTERA' )
oStruCM6a:SetProperty( 'CM6_DPROCJ'  , MVC_VIEW_GROUP_NUMBER , 'GRP_ALTERA' )

oStruCM6a:SetProperty( 'CM6_DTFAFA'  , MVC_VIEW_GROUP_NUMBER , 'GRP_FINAL' )

//Tratamento para saber para qual grupo os campos vão na view
If Type("cOperEvnt") <> "U"
	If cOperEvnt == '2'	
		cGrupo := "GRP_ALTERA"
	ElseIf cOperEvnt == '3'	
		cGrupo := "GRP_FINAL"
	EndIf
EndIf

oStruCM6a:SetProperty( 'CM6_INFMTV'  , MVC_VIEW_GROUP_NUMBER , cGrupo )


Return(oView)
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Fabio V. Santana
@Since 08/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt    	as char  
Local cProtocolo 	as char
Local cVersao    	as char  
Local cChvRegAnt 	as char
Local cEvento	 	as char
Local cStatus    	as char

Local nOperation 	as numeric
Local nlI, nlY   	as numeric   
Local nT6M			as numeric

Local aGrava     	as array
Local aGravaT6M  	as array

Local oModelCM6  	as object
Local oModelT6M  	as object

Local lReturn    	as logical


cVerAnt   	:= ""  
cProtocolo	:= ""
cVersao   	:= ""  
cChvRegAnt	:= ""
cEvento	:= ""
cStatus   	:= ""

nOperation	:= oModel:GetOperation()
nlI   	   	:= 0
nlY   	   	:= 0 
nT6M		:= 0   

aGrava    	:= {}
aGravaT6M	:= {}

oModelCM6 	:= Nil
oModelT6M 	:= Nil

lReturn   	:= .T.


If Type("cOperEvnt") <> "U"
	If cOperEvnt == '1'
		cEvento := "R"
	ElseIf cOperEvnt == '2'
		cEvento := "A" 
	Else
		cEvento := "F" 
	Endif
Endif


Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CM6', 'CM6_VERSAO', xFunGetVer() )
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CM6->( DbSetOrder( 3 ) )
	    If CM6->( MsSeek( xFilial( 'CM6' ) + M->CM6_ID + '1' ) )
	    	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CM6->CM6_STATUS $ ( "4" ) 
						        
				oModelCM6 := oModel:GetModel( 'MODEL_CM6' )       
				oModelT6M := oModel:GetModel( 'MODEL_T6M' ) 
										
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt   := oModelCM6:GetValue( "CM6_VERSAO" )				
				cProtocolo:= oModelCM6:GetValue( "CM6_PROTUL" )				
	        	       		        						
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To 1
					For nlY := 1 To Len( oModelCM6:aDataModel[ nlI ] )			
						Aadd( aGrava, { oModelCM6:aDataModel[ nlI, nlY, 1 ], oModelCM6:aDataModel[ nlI, nlY, 2 ] } )									
					Next
				Next 
				
				/*------------------------------------------
					T6M - Informações do Atestado
				--------------------------------------------*/
				For nT6M := 1 To oModel:GetModel( 'MODEL_T6M' ):Length() 
					oModel:GetModel( 'MODEL_T6M' ):GoLine(nT6M)
					
					If !oModel:GetModel( 'MODEL_T6M' ):IsDeleted()								
						aAdd (aGravaT6M ,{oModelT6M:GetValue('T6M_SEQUEN'),;
										    oModelT6M:GetValue('T6M_CODCID'),;
										    oModelT6M:GetValue('T6M_DIASAF'),;
										    oModelT6M:GetValue('T6M_IDPROF') })  
					EndIf					
				Next	
				  																									                                                     
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³ 
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FAltRegAnt( 'CM6', '2' )   
			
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
				For nlI := 1 To Len( aGrava )	
					oModel:LoadValue( 'MODEL_CM6', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
				Next        
				
				/*------------------------------------------
					T6M - Informações do Atestado 
				--------------------------------------------*/				
				For nT6M := 1 To Len( aGravaT6M )
					If nT6M > 1
						oModel:GetModel( 'MODEL_T6M' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_T6M", "T6M_SEQUEN" ,	aGravaT6M[nT6M][1] )
					oModel:LoadValue( "MODEL_T6M", "T6M_CODCID" ,	aGravaT6M[nT6M][2] )
					oModel:LoadValue( "MODEL_T6M", "T6M_DIASAF" ,	aGravaT6M[nT6M][3] )
					oModel:LoadValue( "MODEL_T6M", "T6M_IDPROF" ,	aGravaT6M[nT6M][4] )
				Next	
				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao que sera gravada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVersao := xFunGetVer()		 
				                                   
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
				oModel:LoadValue( 'MODEL_CM6', 'CM6_VERSAO', cVersao )
				oModel:LoadValue( 'MODEL_CM6', 'CM6_VERANT', cVerAnt )
				oModel:LoadValue( 'MODEL_CM6', 'CM6_PROTPN', cProtocolo )
				oModel:LoadValue( 'MODEL_CM6', 'CM6_PROTUL', "" )
				oModel:LoadValue( 'MODEL_CM6', 'CM6_EVENTO', cEvento )
							    												
			ElseIf	CM6->CM6_STATUS == ( "2" )
				TAFMsgVldOp( oModel, "2" )
				lReturn := .F.
			
			ElseIf CM6->CM6_STATUS == ( "6" )
				TAFMsgVldOp( oModel, "6" )
				lReturn := .F.	
		
			ElseIf CM6->CM6_STATUS == ( "7" )
				TAFMsgVldOp( oModel, "7" )
				lReturn := .F.	
			
			Endif
				
			If lReturn
				If CM6->CM6_STATUS ==  "4" 
					oModel:LoadValue( 'MODEL_CM6', 'CM6_EVENTO', cEvento )
				EndIf
				FwFormCommit( oModel )
			EndIf
			 
		EndIf				
	ElseIf nOperation == MODEL_OPERATION_DELETE 
	
		cChvRegAnt := CM6->(CM6_ID + CM6_VERANT)              
											
		If !Empty( cChvRegAnt ) 
			TAFAltStat( 'CM6', " " )
			FwFormCommit( oModel )				
			If nOperation == MODEL_OPERATION_DELETE
				If CM6->CM6_EVENTO == "A" .Or. CM6->CM6_EVENTO == "E"
					TAFRastro( 'CM6', 1, cChvRegAnt, .T. )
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

Return ( lReturn )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF261Xml
Funcao de geracao do XML para atender o registro S-2230
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-2230

@author Fabio V. Santana
@since 07/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF261Xml(cAlias,nRecno,nOpc,lJob)

Local cXml				as char
Local cLayout			as char
Local cReg				as char
Local cCodMotAfast		as char
Local cIdMot  			as char
Local cCodMotAnt		as char  
Local cCodMotAlt		as char
Local cInfEvt 			as char
Local cSelect			as char
Local cSelect2			as char
Local cTpEvtAnt			as char
Local cXml				as char
Local cXmlEmi			as char
Local cXmlAtes			as char
Local cXmlCes			as char
Local cXmlMan			as char

cXml			:= ""
cLayout			:= "2230"
cReg			:= "AfastTemp"
cCodMotAfast	:= ""
cIdMot  		:= ""
cCodMotAnt		:= ""  
cCodMotAlt		:= ""
cInfEvt 		:= CM6->CM6_VERSAO
cSelect			:= ""
cSelect2		:= ""
cTpEvtAnt		:= ""
cXml			:= ""
cXmlEmi			:= ""
cXmlAtes		:= ""
cXmlCes			:= ""
cXmlMan			:= ""
    
C9V->( DbSetOrder( 2 ) )
C9V->( MsSeek ( xFilial("C9V")+CM6->CM6_FUNC + "1") )   

cCodMotAfast := Posicione( "C8N", 1, xFilial( "C8N" ) + CM6->CM6_MOTVAF, "C8N_CODIGO" )

cXml +=		"<ideVinculo>"
cXml += 		xTafTag("cpfTrab", C9V->C9V_CPF )
cXml +=			xTafTag("nisTrab", C9V->C9V_NIS,, .T.)
cXml +=			xTafTag("matricula", C9V->C9V_MATRIC,,.T.)		
cXml +=		"</ideVinculo>"

cXml +=		"<infoAfastamento>"

If CM6->CM6_EVENTO == "I" .or. ( CM6->CM6_EVENTO == 'R' .and.  !empty( CM6->CM6_DTAFAS )  ) .or. ( CM6->CM6_EVENTO == 'F' .and.  !empty( CM6->CM6_DTAFAS ) ) 
	
	If T6M->(MsSeek(xFilial("T6M") + CM6->(CM6_ID+CM6_VERSAO)))
		
		While T6M->( !Eof()) .And. T6M->(T6M_FILIAL+T6M_ID+T6M_VERSAO) == xFilial("CM6")+CM6->(CM6_ID+CM6_VERSAO)
		
			CM7->( DbSetOrder( 1 ) )
			CM7->( MsSeek ( xFilial("CM7")+T6M->T6M_IDPROF) )
			xTafTagGroup("emitente",{ { "nmEmit",CM7->CM7_NOME																						,,.F. }; 
							  	   ,  { "ideOC" ,CM7->CM7_IDEOC			                                   									,,.F. };
							       ,  {	"nrOc"  ,CM7->CM7_NRIOC                                  			 									,,.F. };
							       ,  {	"ufOC"  ,POSICIONE("C09",3, xFilial("C09")+CM7->CM7_NRIUF,"C09_UF") 									,,.T. }};
							  	   ,  @cXmlEmi)

		
			xTafTagGroup("infoAtestado"	,{ 		{ "codCID",StrTran(POSICIONE("CMM",1, xFilial("CMM")+T6M->T6M_CODCID,"CMM_CODIGO"),".","")		,,.T. }; 
											,	{ "qtdDiasAfast",T6M->T6M_DIASAF			                                  						,,.T. }};
						  					,  @cXmlAtes, { {"emitente", cXmlEmi, 0 } })
		
			T6M->(DbSkip())	
		
		EndDo
		
	EndIf

	xTafTagGroup("infoCessao"	,{  	{ "cnpjCess",CM6->CM6_CNPJCE																				 ,,.F. }; 
									,	{ "infOnus",CM6->CM6_INFOCE			                                  						 		 ,,.F. }};
						  			,  @cXmlCes )

	xTafTagGroup("infoMandSind"	,{ 		{ "cnpjSind",CM6->CM6_CNPJSD																				 ,,.F. }; 
									,	{ "infOnusRemun",CM6->CM6_INFOSD			                                  						 ,,.F. }};
						  			,  @cXmlMan )

	xTafTagGroup("iniAfastamento",{ 	{ "dtIniAfast",CM6->CM6_DTAFAS	 																	 	 ,,.F. }; 
									,	{ "codMotAfast",cCodMotAfast			                                  					 		 ,,.F. };
									,	{ "infoMesmoMtv",xFunTrcSN(CM6->CM6_INFMTV,1)			                                  			 ,,.F. };
									,	{ "tpAcidTransito",CM6->CM6_TPACID		                                  					 	 	 ,,.T. };
									,	{ "observacao",xTafMemo(CM6->CM6_OBSERV)                                 					 	 	 ,,.T. }};
						  			,  @cXml, {  {"infoAtestado", cXmlAtes, 0 }, {"infoCessao", cXmlCes, 0 }, {"infoMandSind", cXmlMan, 0 } })		
Endif

If CM6->CM6_EVENTO == "A" .or. ( CM6->CM6_EVENTO == 'R' .and.  !empty( CM6->CM6_ADTAFA )  ) 
			
	cIdMot     := CM6->CM6_AMOTAF
	cCodMotAlt := Posicione( "C8N", 1, xFilial( "C8N" ) + cIdMot, "C8N_CODIGO" )
	
	cXml +=			"<altAfastamento>"	
	cXml +=				xTafTag("dtAltMot"		,CM6->CM6_ADTAFA )
	cXml +=				xTafTag("codMotAnt"		,cCodMotAfast    )
	cXml +=				xTafTag("codMotAfast"	,cCodMotAlt      )
	cXml +=				xTafTag("infoMesmoMtv"	,xFunTrcSN(CM6->CM6_INFMTV,1))
	cXml +=				xTafTag("indEfRetroativo",xFunTrcSN(CM6->CM6_EFRETR,1))	
	cXml +=				xTafTag("origAlt"		,CM6->CM6_ORIALT)
	cXml +=				xTafTag("nrProcJud"		,POSICIONE("C1G",8, xFilial("C1G")+CM6->CM6_IDPROC+"1","C1G_NUMPRO"),,.T.)
	
	CM7->( DbSetOrder( 1 ) )
	CM7->( MsSeek ( xFilial("CM7")+T6M->T6M_IDPROF) )
	cXml +=				"<altEmpr>"
	cXml +=					xTafTag("codCID"			,StrTran(POSICIONE("CMM",1, xFilial("CMM")+CM6->CM6_CODCID,"CMM_CODIGO"),".",""))
	cXml +=					xTafTag("qtdDiasAfast"	,CM6->CM6_DIASAF)
	cXml +=					xTafTag("nmEmit" 	,CM7->CM7_NOME)
	cXml +=					xTafTag("ideOC"  	,CM7->CM7_IDEOC)
	cXml +=					xTafTag("nrOc"   	,CM7->CM7_NRIOC)
	cXml +=			   		xTafTag("ufOC"	,POSICIONE("C09",3, xFilial("C09")+CM7->CM7_NRIUF,"C09_UF"),,.T.)						
	cXml +=				"</altEmpr>"
	
	cXml +=			"</altAfastamento>"
	
EndIf	

If CM6->CM6_EVENTO == "F" .or. ( CM6->CM6_EVENTO == 'R' .and. !empty( CM6->CM6_DTFAFA )  )
		cXml +=			"<fimAfastamento>"	
		cXml +=				xTafTag("dtTermAfast"	,CM6->CM6_DTFAFA)
		cXml +=				xTafTag("codMotAfast"	,cCodMotAfast)
		cXml +=				xTafTag("infoMesmoMtv"	,xFunTrcSN(CM6->CM6_INFMTV,1))
		cXml +=			"</fimAfastamento>"
EndIf
		
cXml +=		"</infoAfastamento>"


//------------------------
//³Estrutura do cabecalho
//------------------------
cXml := xTafCabXml(cXml,"CM6", cLayout,cReg, cInfEvt)

//------------------------------
//³Executa gravacao do registro
//------------------------------
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF261Grv    
Funcao de gravacao para atender o registro S-2320

@parametros
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP para onde as informacoes deverao ser importadas
oXML   -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )  

@Return    
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as 
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao 

@author Fabio V. Santana
@since 07/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF261Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local nlI			as numeric
Local nJ			as numeric
Local nT6M			as numeric
Local nIndIDVer		as numeric
Local nIndChv		as numeric
Local nSeqErrGrv 	as numeric

Local cCmpsNoUpd	as char
Local cCabec    	as char
Local cCabec02	as char
Local cChave		as char
Local cIdFunc 	as char
Local cEvento		as char
Local cTagAlt		as char
Local cTagFim		as char
Local cTagInicio	as char
Local cInconMsg  	as char
Local cDtInicio	as char
Local cEvenAtivo	as char
Local cErro 		as char
Local cErro1 		as char
Local cErro2		as char
Local cT6MPath	as char
Local cMotAfast as char
		
Local aIncons		as array		
Local aRules		as array
Local aChave		as array

Local lRet			as logical 	 

Local oModel		as object 

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados	:= {}

Default cLayout	:= ""
Default nOpc		:= 1 			
Default cFilEv	:= ""			
Default oXML		:= Nil 			

nlI				:= 0 
nJ  			:= 0 
nT6M			:= 0
nIndIDVer		:= 2 
nIndChv		:= 9
nSeqErrGrv 	:= 0

cCmpsNoUpd		:= "|CM6_FILIAL|CM6_ID|CM6_VERSAO|CM6_VERANT|CM6_PROTPN|CM6_EVENTO|CM6_STATUS|CM6_ATIVO|"
cCabec    		:= "/eSocial/evtAfastTemp/infoAfastamento"
cCabec02		:= "/eSocial/evtAfastTemp/ideVinculo"
cChave			:= ""
cIdFunc 		:= ""
cEvento		:= "" //Novo evento que será integrado
cTagAlt		:= cCabec + "/altAfastamento/dtAltMot"
cTagFim		:= cCabec + "/fimAfastamento/dtTermAfast"
cTagInicio		:= cCabec + "/iniAfastamento/dtIniAfast"
cInconMsg  	:= ""
cEvenAtivo		:= "" //Evento Ativo na base
cErro 			:= "ERRO15"
cErro1 		:= "ERRO16"
cErro2			:= "ERRO17"
cT6MPath		:= ""
	
aIncons		:= {} 			
aRules			:= {} 
aChave			:= {}

lRet			:= .F.  

oModel			:= Nil 

oDados   		:= oXML

//------------------
//Chave do registro
//------------------
cIdFunc		:= FGetIdInt( "cpfTrab" , "matricula", cCabec02 +"/cpfTrab", cCabec02 + "/matricula",,, @cInconMsg, @nSeqErrGrv )

Aadd( aChave, { "C", "CM6_FUNC"  , cIdFunc, .T.	  } ) 
cChave	:= Padr( cIdFunc, Tamsx3( aChave[ 1, 2 ])[1] ) 

lFindReg := .F.
lTrasmit := .F.

//-----------------------------------------------------------------------------
// * * * Verifico se já existe um evento para o trabalhador ativo no TAF * * *
//-----------------------------------------------------------------------------
CM6->( DbSetOrder( nIndChv ) )
if CM6->( MsSeek( FTafGetFil( cFilEv , @aIncons , "CM6" ) + cChave + '1'  ) )
	
	lFindReg    := .T.										//Registro já existe na base do TAF
	lTrasmit    := iif( CM6->CM6_STATUS == '4', .T., .F. )	//Verifico se o evento já foi transmitido para a base do RET
	cEvenAtivo	:= CM6->CM6_EVENTO							//Guardo o evento atual do registro na base de dados
	
endif

//---------------------------------------------------------------------------------
//* * * Verifico qual operação que o usuário enviou no XML para processamento * * *
//---------------------------------------------------------------------------------
lRetif 		:= .F.
lRetIniTer  := .F.
lRetIni 	:= .F.
lRetTerm 	:= .F.
lRetAltM 	:= .F.
lInicio 	:= .F.
lTermino 	:= .F.
lAltMot  	:= .F.

//Busca a TAG de retificação
if oDados:XPathHasNode( "/eSocial/evtAfastTemp/ideEvento/indRetif" ) 

	if FTafGetVal( "/eSocial/evtAfastTemp/ideEvento/indRetif", "C", .F., @aIncons, .F. ) == '2' //Verifico se foi enviada a tag de retificação
		lRetif := .T.
		
		if oDados:XPathHasNode( cTagInicio ) .and. oDados:XPathHasNode( cTagFim  )
			lRetIniTer   := .T.
			
		elseif oDados:XPathHasNode( cTagInicio )
			lRetIni  := .T.
		
		elseif oDados:XPathHasNode( cTagFim )
			lRetTerm := .T.
		
		elseif oDados:XPathHasNode( cTagAlt )
			lRetAltM := .T.
		
		endif
	endif
endif
	
if oDados:XPathHasNode( cTagInicio ) .and. oDados:XPathHasNode( cTagFim  )
	lInicio  := .T.
	lTermino := .T.

elseif oDados:XPathHasNode( cTagInicio )
	lInicio  := .T.

elseif oDados:XPathHasNode( cTagFim )
	lTermino := .T.

elseif oDados:XPathHasNode( cTagAlt )
	lAltMot  := .T.
	
endif

//-----------------------------------------------------------------------------------------------------------------------
//* * * Verifico qual operação será realizada no TAF seguindo a regra Evento enviado x Evento atual na base do TAF * * *
//-----------------------------------------------------------------------------------------------------------------------
if lFindReg 
	
	//Se na base do TAF o evento vigente é referente a um inicio de afastamento
	if cEvenAtivo == 'I' 	
		
		//Se foi enviada uma retificação no XML
		if lRetif

			//Se a retificação enviada se refere apenas a um evento de inicio do afastamento eu aceito, nos demais caso não devo aceitar a integração
			if lRetIni
				nOpc 	:= 4
				
				//Se o evento de inclusão contido no TAF estiver transmitido eu aceito a retificação, caso contrário realizo apenas a alteração das informações mantendo o evento como 'I'
				if lTrasmit
					cEvento := "R"
				else
					cEvento := 'I'
				endif	
							
			else 
				aadd( aIncons, "Não é possível realizar a integração da retificação pois existe um evento de inicio de afastamento vigente no TAF" )
		
			endif

		elseif 	lInicio .and. lTermino
			aadd( aIncons, "Não é possível realizar a integração pois já existe um evento de ínicio de afastamento vigente no TAF, a integração só aceita a retificação desse evento, alteração do motivo ou término do respectivo afastamento" )
		
		elseif lInicio 
			aadd( aIncons, "Não é possível realizar a integração pois já existe um evento de ínicio de afastamento vigente no TAF, a integração só aceita a retificação desse evento, alteração do motivo ou término do respectivo afastamento" )
		
		elseif lAltMot
			
			//Se o evento de inclusão contido no TAF estiver transmitido eu aceito a alteração de motivo, caso contrário não aceito a integração
			if lTrasmit
				nOpc 	:= 4
				cEvento := "A"	
						
			else
				aadd( aIncons, "Não é possível realizar a integração de uma alteração de motivo de afastamento pois existe no TAF um início de afastamento pendente de transmissão com o RET" )						
			endif
			
		elseif lTermino
			
			//Se o evento de inclusão contido no TAF estiver transmitido eu aceito o término, caso contrário não aceito a integração
			if lTrasmit
				nOpc 	:= 4
				cEvento := "F"
			
			else
				aadd( aIncons, "Não é possível realizar a integração de um término de afastamento pois existe no TAF um início de afastamento pendente de transmissão com o RET" )
				
			endif
		endif
		
	//Se na base do TAF o evento vigente é referente a uma alteração de motivo do afastamento
	elseif cEvenAtivo == 'A' 	

		//Se foi enviada uma retificação no XML
		if lRetif

			//Se a retificação enviada se refere a um evento de alteração do motivo de afastamento eu aceito, nos demais caso não devo aceitar a integração
			if lRetAltM
				nOpc 	:= 4
				
				//Se o evento já foi transmitido seto a operação a ser enviada como retificação, caso contrário mantenho o evento atual da base
				if lTrasmit
					cEvento := "R"
					
				else
					cEvento := "A"
					
				endif					
							
			else 
				aadd( aIncons, "Não é possível realizar a integração da retificação pois existe um evento de alteração do motivo de afastamento vigente no TAF" )
		
			endif

		elseif 	lInicio .and. lTermino
			aadd( aIncons, "Não é possível realizar a integração pois já existe um evento de ínicio de afastamento vigente no TAF, a integração só aceita a retificação desse evento, alteração do motivo ou término do respectivo afastamento" )
		
		elseif lInicio 
			aadd( aIncons, "Não é possível realizar a integração pois já existe um evento de ínicio de afastamento vigente no TAF, a integração só aceita a retificação desse evento, alteração do motivo ou término do respectivo afastamento" )
		
		elseif lAltMot
			aadd( aIncons, "Não é possível realizar a integração pois já existe um evento de alteração do motivo de afastamento vigente no TAF, a integração só aceita a retificação desse evento ou o término do respectivo afastamento" )
		
		elseif lTermino
			nOpc 	:= 4
			
			//Se o evento de alteração contido no TAF estiver transmitido aceito a integração do término, caso contrário barro a integração
			if lTrasmit
				cEvento := "F"
				
			else
				aadd( aIncons, "Não é possível realizar a integração de um término de afastamento pois existe no TAF uma alteração de motivo de afastamento pendente de transmissão com o RET" )	
				
			endif
			
		endif

	//Se na base do TAF o evento vigente é referente a um término do afastamento
	elseif cEvenAtivo == 'F' 	

		//Se foi enviada uma retificação no XML
		if lRetif

			//Neste caso preciso verificar qual evento de fato esta vigente no TAF, pois o tipo de evento 'F' pode ocorrer para um afastamento onde existe apenas as TAGs de término preenchidas ou um afastamento
			//onde foram enviadas as TAGs de inicio e término no mesmo momento
			if !empty( CM6->CM6_DTAFAS ) //Se existir a data de inicio do afastamento o usuário me mandou o inicio e termino no mesmo XML
				
				//Se foi enviada a retificação com as TAGs de inicio término aceito a integração, nos demais casoa acuso o erro
				if lRetIniTer
					nOpc 	:= 4
					
					//Se o evento já foi transmitido seto a operação a ser enviada como retificação, caso contrário mantenho o evento atual da base
					if lTrasmit
						cEvento := "R"
					
					else
						cEvento := 'F'
						
					endif	
				
				else
					aadd( aIncons, "Não é possível realizar a integração da retificação pois existe um evento de Início e Término do afastamento vigente no TAF, a integração só aceita a retificação desse evento ou a inclusão de um novo afastamento" )			
							
				endif
			
			//Se a data estiver vazia significa que na base existe apenas o evento de término
			else
			
				//Se foi enviada a retificação apenas com a TAG de término aceito a integração, nos demais casoa acuso o erro
				if lRetTerm
					nOpc 	:= 4
					
					//Se o evento já foi transmitido seto a operação a ser enviada como retificação, caso contrário mantenho o evento atual da base
					if lTrasmit
						cEvento := "R"
					
					else
						cEvento := 'F'
						
					endif		
				
				else
					aadd( aIncons, "Não é possível realizar a integração da retificação pois existe um evento de término do afastamento vigente no TAF" )
					
				endif
				
			endif
							
		elseif 	lInicio .and. lTermino
			
			if lTrasmit			
				nOpc 	:= 4
				cEvento := "F"
			
			else
				aadd( aIncons, "Existe evento de afastamento pendente de transmissão com o RET, não é possível realizar a integração de um novo afastamento" )
				
			endif	
			
		elseif lInicio 
			
			if lTrasmit	
				nOpc 	:= 4
				cEvento := "I"
					
			else
				aadd( aIncons, "Existe evento de afastamento pendente de transmissão com o RET, não é possível realizar a integração de um novo afastamento" )
								
			endif
			
		elseif lAltMot
			aadd( aIncons, "Não é possível realizar a integração pois existe um evento de término de afastamento vigente no TAF, a integração só aceita a retificação desse evento ou o início de um novo afastamento" )
		
		elseif lTermino
			aadd( aIncons, "Não é possível realizar a integração pois existe um evento de término de afastamento vigente no TAF, a integração só aceita a retificação desse evento ou o início de um novo afastamento" )	
			
		endif	

	//Se na base do TAF o evento vigente é referente a uma retificação
	elseif cEvenAtivo == 'R' 	

		//Se foi enviada uma retificação no XML
		if lRetif

			//Neste caso preciso verificar qual evento de fato esta vigente no TAF, pois o tipo de evento 'R' pode se referir a qualquer tipo de evento
			
			if !empty( CM6->CM6_DTAFAS ) //Se Existir a data de início do afastamento
				
				if !empty( CM6->CM6_DTFAFA ) // Se também existir a data de término do afastamento sei que o evento vigente no TAF é uma retificação de um Inicio e término
					
					//Se foi enviada a retificação com as TAGs de inicio e término aceito a integração, nos demais casoa acuso o erro
					if lRetIniTer
						nOpc 	:= 4
						cEvento := "R"
					
					else
						aadd( aIncons, "Não é possível realizar a integração da retificação pois existe um evento de retificaçaõ de Início e Término do afastamento vigente no TAF, a integração só aceita a retificação desse evento ou a inclusão de um novo afastamento" )			
								
					endif	
					
				else //Se não existir a data de término do afastamento sei que o evento vigente no TAF é uma retificação de um início de término
					
					//Se foi enviada a retificação com a TAG de início aceito a integração, nos demais casos acuso o erro
					if lRetIni
						nOpc 	:= 4
						cEvento := "R"
											
					else
						aadd( aIncons, "Não é possível realizar a integração da retificação pois existe um evento de retificação de Início do afastamento vigente no TAF, a integração só aceita a retificação desse evento ou a inclusão de um término do afastamento" )
						
					endif
					
				endif
				
			
			//Se a data estiver vazia significa que na base existe apenas o evento de término
			else
			
				//Se foi enviada a retificação apenas com a TAG de término aceito a integração, nos demais casoa acuso o erro
				if lRetTerm
					nOpc 	:= 4
					cEvento := "R"
				
				else
					aadd( aIncons, "Não é possível realizar a integração da retificação pois existe um evento de retificação do término do afastamento vigente no TAF, a integração só aceita a retificação desse evento ou a inclusão de um novo afastamento" )
					
				endif
				
			endif
							
		elseif 	lInicio .and. lTermino

			//Neste caso preciso verificar qual evento de fato esta vigente no TAF, pois o tipo de evento 'R' pode se referir a qualquer tipo de evento
			
			if !empty( CM6->CM6_DTAFAS ) //Se Existir a data de início do afastamento
				
				if !empty( CM6->CM6_DTFAFA ) // Se também existir a data de término do afastamento sei que o evento vigente no TAF é uma retificação de um Inicio e término
					
					nOpc 	:= 4
					cEvento := "F"
					
				else //Se não existir a data de término do afastamento sei que o evento vigente no TAF é uma retificação de um início de AFASTAMENTO
					
					aadd( aIncons, "Não é possível realizar a integração pois existe um evento de retificação de Início do afastamento vigente no TAF, a integração só aceita a retificação desse evento ou a inclusão de um término do afastamento" )
					
				endif
				
			
			//Se a data estiver vazia significa que na base existe apenas o evento de término
			else			
				nOpc 	:= 4
				cEvento := "F"
				
			endif
									
		elseif lInicio 
			
			//Neste caso preciso verificar qual evento de fato esta vigente no TAF, pois o tipo de evento 'R' pode se referir a qualquer tipo de evento
			
			if !empty( CM6->CM6_DTAFAS ) //Se Existir a data de início do afastamento
				
				if !empty( CM6->CM6_DTFAFA ) // Se também existir a data de término do afastamento sei que o evento vigente no TAF é uma retificação de um Inicio e término
					
					nOpc 	:= 4
					cEvento := "I"
					
				else //Se não existir a data de término do afastamento sei que o evento vigente no TAF é uma retificação de um início de AFASTAMENTO
					
					aadd( aIncons, "Não é possível realizar a integração pois existe um evento de retificação de Início do afastamento vigente no TAF, a integração só aceita a retificação desse evento ou a inclusão de um término do afastamento" )
					
				endif
				
			
			//Se a data estiver vazia significa que na base existe apenas o evento de término
			else
			
				nOpc 	:= 4
				cEvento := "I"
				
			endif
			
		elseif lAltMot
			aadd( aIncons, "Não é possível realizar a integração pois existe um evento de retificação vigente no TAF" )
		
		elseif lTermino
			if !empty( CM6->CM6_DTAFAS ) //Se Existir a data de início do afastamento
				
				if !empty( CM6->CM6_DTFAFA ) // Se também existir a data de término do afastamento sei que o evento vigente no TAF é uma retificação de um Inicio e término
					
					aadd( aIncons, "Não é possível realizar a integração pois existe um evento de retificação de Início e término do afastamento vigente no TAF, a integração só aceita a retificação desse evento ou a inclusão de um novo afastamento" )	
					
				else //Se não existir a data de término do afastamento sei que o evento vigente no TAF é uma retificação de um início de AFASTAMENTO
					
					nOpc 	:= 4
					cEvento := "F"				
					
				endif				
			
			//Se a data estiver vazia significa que na base existe apenas o evento de término
			else
			
				nOpc 	:= 4
				cEvento := "F"	
				
			endif	
			
		endif	
				
	endif

//Quando registro ainda não existe na base do TAF
else
	
	//Se foi enviada uma retificação no XML
	if lRetif
		aadd( aIncons, "Não existe um evento de afastamento vigente no TAF para ser retificado, não foi possível realizar a integração" )
	
	elseif 	lInicio .and. lTermino
		nOpc 	:= 3
		cEvento := "F"			
	
	elseif lInicio 

       	//Verifico se existe um trabalhador cadastrado no S-2100 com data de afastamento preenchido, esse cenário se aplica para trabalhadores que já entraram no e-Social afastados e assim o término do afastamento deve
       	//ser aceito pelo TAF
       	C9V->( dbSetOrder( 16 ) )
       	if C9V->( MsSeek( FTafGetFil( cFilEv , @aIncons , "C9V" ) + cIdFunc + 'S2100' + '1' ) )
       		if CUP->( MsSeek( FTafGetFil( cFilEv , @aIncons , "C9V" ) + C9V->C9V_ID ) )
       		
	       		//Verifico se a data de afastamento do S-2100 esta preenchida, se sim, não permito a integração
	       		if !empty( CUP->CUP_DTINIA )	
	       			aadd( aIncons, "Já existe um afastamento vigente no TAF para esse trabalhador via evento S-2100, não é possível realizar a integração de outro ínicio de afastamento" )
	       				       			
       			endif
       		
       		else
       			aadd( aIncons, "O término de afastamento enviado não possui início de afastamento cadastrado no TAF" )
       			
       		endif	       		
        else
        	aadd( aIncons, "O término de afastamento enviado não possui início de afastamento cadastrado no TAF" )
        	
        endif	
        
	   nOpc 	  := 3
	   cEvento   := "I"        
		
	elseif lAltMot
		aadd( aIncons, "Não existe um evento de afastamento vigente no TAF para ter o motivo alterado, não foi possível realizar a integração" )	
	
	elseif lTermino

       	//Verifico se existe um trabalhador cadastrado no S-2100 com data de afastamento preenchido, esse cenário se aplica para trabalhadores que já entraram no e-Social afastados e assim o término do afastamento deve
       	//ser aceito pelo TAF
       	C9V->( dbSetOrder( 16 ) )
       	if C9V->( MsSeek( FTafGetFil( cFilEv , @aIncons , "C9V" ) + cIdFunc + 'S2100' + '1' ) )
       		if CUP->( MsSeek( FTafGetFil( cFilEv , @aIncons , "C9V" ) + C9V->C9V_ID ) )
       		
	       		//Verifico se a data de afastamento do S-2100 esta preenchida, se sim, integro o dado, caso contrário informo o erro ao usuário
	       		if !empty( CUP->CUP_DTINIA )
	       			nOpc      := 3
	       			cEvento   := "F"
	       			cMotAfast := CUP->CUP_MOTVAF //Motivo do afastamento do trabalhador, será gravado na tabela de afastamento temporário
	       		else
	       			aadd( aIncons, "O trabalhador informado nesse término de afastamento não possui inicio de afastamento cadastrado no TAF e não possui campo de data de início de afastamento cadastrado no seu respectivo evento S-2100" )
       			endif
       		
       		else
       			aadd( aIncons, "O término de afastamento enviado não possui início de afastamento cadastrado no TAF" )
       			
       		endif	       		
        else
        	aadd( aIncons, "O término de afastamento enviado não possui início de afastamento cadastrado no TAF" )
        	
        endif
        		
	endif	
endif
	
Begin Transaction	
	
	//---------------------------------------------------------------
	//Funcao para validar se a operacao desejada pode ser realizada
	//---------------------------------------------------------------
	If Empty(aIncons) .And. FTafVldOpe( 'CM6', nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA261', cCmpsNoUpd, nIndIDVer, .F. )		    	      				     		    	      	    		    		    		    		    																					
				
		//-----------------------------------------------------------------
		//Carrego array com os campos De/Para de gravacao das informacoes
		//-----------------------------------------------------------------
		aRules := TAF261Rul(@cInconMsg, @nSeqErrGrv, @oModel, cMotAfast)							                
        		
		//-------------------------------------------------------------------
		//Quando se tratar de uma Exclusao direta apenas preciso realizar 
		//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
		//-------------------------------------------------------------------
		If nOpc <> 5 
		
			CM7->( dbSetOrder ( 4 ) )
			
			oModel:LoadValue( "MODEL_CM6", "CM6_EVENTO", cEvento )
			
			//-------------------------------------------
			//Rodo o aRules para gravar as informacoes
			//-------------------------------------------
			For nlI := 1 To Len( aRules )    						 
				oModel:LoadValue( "MODEL_CM6", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
			Next
				
			/*-----------------------------------------	 		
	 				T6M - Informações do Atestado
			------------------------------------------*/				
			nT6M := 1
			cT6MPathIni := "/eSocial/evtAfastTemp/infoAfastamento/iniAfastamento/infoAtestado[" + CVALTOCHAR(nT6M) + "]"
					
			If nOpc == 4 .And. oDados:XPathHasNode( cT6MPathIni ) 
				For nJ := 1 to oModel:GetModel( 'MODEL_T6M' ):Length()
					oModel:GetModel( 'MODEL_T6M' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_T6M' ):DeleteLine()
				Next nJ
			EndIf
						
			While oDados:XPathHasNode(cT6MPathIni)  
									
				oModel:GetModel( 'MODEL_T6M' ):LVALID	:= .T.					

				If nOpc == 4 .Or. nT6M > 1
					oModel:GetModel( 'MODEL_T6M' ):AddLine()
   				EndIf  
   				
				oModel:LoadValue( "MODEL_T6M", "T6M_SEQUEN", STRZERO(nT6M,3) )	
									
				if oDados:XPathHasNode( cT6MPathIni + "/codCID" )
					oModel:LoadValue( "MODEL_T6M", "T6M_CODCID", FGetIdInt( "codCID" , "",  cT6MPathIni + "/codCID",,,,@cInconMsg, @nSeqErrGrv))						
				EndIf
				
				if oDados:XPathHasNode( cT6MPathIni + "/qtdDiasAfast" )
					oModel:LoadValue( "MODEL_T6M", "T6M_DIASAF", FTafGetVal( cT6MPathIni + "/qtdDiasAfast", "C", .F., @aIncons, .F. ) )									
				EndIf
														
				if oDados:XPathHasNode( cT6MPathIni + "/emitente/nrOc" )
					
					aInfoComp := {}
					
					if oDados:XPathHasNode( cT6MPathIni + "/emitente/nmEmit" )
						aadd( aInfoComp, { "CM7_NOME", FTafGetVal( cT6MPathIni + "/emitente/nmEmit", "C", .F., @aIncons, .F. ) } )
					endif
					
					if oDados:XPathHasNode( cT6MPathIni + "/emitente/ideOC" )
						aadd( aInfoComp, { "CM7_IDEOC", FTafGetVal( cT6MPathIni + "/emitente/ideOC", "C", .F., @aIncons, .F. ) } )
					endif
					
					if oDados:XPathHasNode( cT6MPathIni + "/emitente/ufOC" )
						aadd( aInfoComp, { "CM7_NRIUF", FGetIdInt( "uf" , "",  cT6MPathIni + "/emitente/ufOC",,,,@cInconMsg, @nSeqErrGrv) } )
					endif
					
					cNrIoc := oDados:XPathGetNodeValue( cT6MPathIni + "/emitente/nrOc" )
					
					//Tratamento para que quando ja exista o médico na base realize a alteração dos dados enviados e se não existir inclua como
					//um médico novo
					if !CM7->( MsSeek( xFilial( 'CM7' ) + cNrIoc ) ) 				
						oModel:LoadValue( "MODEL_T6M", "T6M_IDPROF", FGetIdInt( "nrOc"	, "",  cNrIoc,,.F.,aInfoComp,@cInconMsg, @nSeqErrGrv ) )
					
					else
						if RecLock( 'CM7', .F. )
							for nJ := 1 to len( aInfoComp )
								&('CM7->' + aInfoComp[nJ,1] ) := aInfoComp[nJ,2]
							next
							
							CM7->( MsUnlock() )
						endif
						
						oModel:LoadValue( "MODEL_T6M", "T6M_IDPROF", CM7->CM7_ID )
					endif
					  								
				EndIf
				
				nT6M++
				cT6MPathIni := "/eSocial/evtAfastTemp/infoAfastamento/iniAfastamento/infoAtestado[" + CVALTOCHAR(nT6M) + "]"
			EndDo 

			nT6M := 1
			cT6MPathAlt := "/eSocial/evtAfastTemp/infoAfastamento/altAfastamento/altEmpr[" + CVALTOCHAR(nT6M) + "]"
					
			If nOpc == 4 .And. oDados:XPathHasNode( cT6MPathAlt ) 
				For nJ := 1 to oModel:GetModel( 'MODEL_T6M' ):Length()
					oModel:GetModel( 'MODEL_T6M' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_T6M' ):DeleteLine()
				Next nJ
			EndIf
								
			While oDados:XPathHasNode(cT6MPathAlt)  
									
				oModel:GetModel( 'MODEL_T6M' ):LVALID	:= .T.					

				If nOpc == 4 .Or. nT6M > 1
					oModel:GetModel( 'MODEL_T6M' ):AddLine()
   				EndIf  
   				
				oModel:LoadValue( "MODEL_T6M", "T6M_SEQUEN", STRZERO(nT6M,3) )	
									
				if oDados:XPathHasNode( cT6MPathAlt + "/codCID" )
					oModel:LoadValue( "MODEL_T6M", "T6M_CODCID", FGetIdInt( "codCID" , "",  cT6MPathAlt + "/codCID",,,,@cInconMsg, @nSeqErrGrv))						
				EndIf
				
				if oDados:XPathHasNode( cT6MPathAlt + "/qtdDiasAfast" )
					oModel:LoadValue( "MODEL_T6M", "T6M_DIASAF", FTafGetVal( cT6MPathAlt + "/qtdDiasAfast", "C", .F., @aIncons, .F. ) )									
				EndIf
														
				if oDados:XPathHasNode( cT6MPathAlt + "/emitente/nrOc" )
					
					aInfoComp := {}
					
					if oDados:XPathHasNode( cT6MPathAlt + "/emitente/nmEmit" )
						aadd( aInfoComp, { "CM7_NOME", FTafGetVal( cT6MPathAlt + "/emitente/nmEmit", "C", .F., @aIncons, .F. ) } )
					endif
					
					if oDados:XPathHasNode( cT6MPathAlt + "/emitente/ideOC" )
						aadd( aInfoComp, { "CM7_IDEOC", FTafGetVal( cT6MPathAlt + "/emitente/ideOC", "C", .F., @aIncons, .F. ) } )
					endif
					
					if oDados:XPathHasNode( cT6MPathAlt + "/emitente/ufOC" )
						aadd( aInfoComp, { "CM7_NRIUF", FGetIdInt( "uf" , "",  cT6MPathAlt + "/emitente/ufOC",,,,@cInconMsg, @nSeqErrGrv) } )
					endif

					cNrIoc := oDados:XPathGetNodeValue( cT6MPathAlt + "/emitente/nrOc" )
					
					//Tratamento para que quando ja exista o médico na base realize a alteração dos dados enviados e se não existir inclua como
					//um médico novo
					if !CM7->( MsSeek( xFilial( 'CM7' ) + cNrIoc ) ) 				
						oModel:LoadValue( "MODEL_T6M", "T6M_IDPROF", FGetIdInt( "nrOc"	, "",  cNrIoc,,.F.,aInfoComp,@cInconMsg, @nSeqErrGrv ) )
					
					else
						if RecLock( 'CM7', .F. )
							for nJ := 1 to len( aInfoComp )
								&('CM7->' + aInfoComp[nJ,1] ) := aInfoComp[nJ,2]
							next
							
							CM7->( MsUnlock() )
						endif
						
						oModel:LoadValue( "MODEL_T6M", "T6M_IDPROF", CM7->CM7_ID )
					endif
								
				EndIf
				
				nT6M++
				cT6MPathAlt := "/eSocial/evtAfastTemp/infoAfastamento/altAfastamento/altEmpr[" + CVALTOCHAR(nT6M) + "]"
				
			EndDo 
											        							
		EndIf
		
		//-----------------------------
		//Efetiva a operacao desejada
		//-----------------------------
		If Empty(cInconMsg)			
			If TafFormCommit( oModel )
				Aadd(aIncons, "ERRO19")
			Else
				lRet := .T.
			EndIf	 
		Else			
			Aadd(aIncons, cInconMsg)		
		EndIf								 			   
	
		oModel:DeActivate()		         			    								 				
	EndIf                                                                           	

End Transaction

//-----------------------------------------------------------
//Zerando os arrays e os Objetos utilizados no processamento
//-----------------------------------------------------------
aSize( aRules, 0 ) 
aRules     := Nil

aSize( aChave, 0 ) 
aChave     := Nil    

oModel     := Nil
      
Return { lRet, aIncons } 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF261Rul           

Regras para gravacao das informacoes do registro S-2320 do E-Social

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes


@author Fabio V. Santana
@since 07/10/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF261Rul(cInconMsg, nSeqErrGrv, oModel, cMotAfast)

Local aRull			as array
Local aInfComp		as array
Local cCabec			as char
Local cCabec02		as char
Local cCodAltAfast	as char 
Local aIncons 		as array

aRull			:= {}
aInfComp		:= {}
cCabec			:= "/eSocial/evtAfastTemp/infoAfastamento"
cCabec02		:= "/eSocial/evtAfastTemp/ideVinculo"
cCodAltAfast	:= FGetIdInt( "codMotAfastamento" , "", cCabec   +"/altAfastamento/codMotAfast",,,,@cInconMsg, @nSeqErrGrv )     

Aadd( aRull, {"CM6_FUNC"  , FGetIdInt( "cpfTrab" , "matricula", cCabec02 +"/cpfTrab", cCabec02 + "/matricula",,, @cInconMsg, @nSeqErrGrv )			  , "C", .T.} ) 

//dtIniAfast
If oDados:XPathHasNode(cCabec + "/iniAfastamento/dtIniAfast")				
	Aadd( aRull, {"CM6_DTAFAS", cCabec + "/iniAfastamento/dtIniAfast"																					, "D", .F. } )
endif

//codMotAfast
if !empty( cMotAfast ) //Somente entrará nessa condição quando estiver sendo enviado um término de um trabalhador que ja entrou no eSocial afastado, assim gravo o código do afastamento contido no evento S-2100 no afastamento 2230
	Aadd( aRull, {"CM6_MOTVAF", cMotAfast, "C", .T.} )
elseIf oDados:XPathHasNode(cCabec   +"/iniAfastamento/codMotAfast")
	Aadd( aRull, {"CM6_MOTVAF", FGetIdInt( "codMotAfastamento" , "", cCabec   +"/iniAfastamento/codMotAfast",,,,@cInconMsg, @nSeqErrGrv ) 			    ,"C", .T.} ) 	
endif

//infoMesmoMtv
If oDados:XPathHasNode(cCabec + "/iniAfastamento/infoMesmoMtv")
	cInfMtv := oDados:XPathGetNodeValue( cCabec + "/iniAfastamento/infoMesmoMtv" )
	Aadd( aRull, {"CM6_INFMTV", iif( cInfMtv == 'N', '2', '1' ), "C", .T. } )
endif

//tpAcidTransito
If oDados:XPathHasNode(cCabec + "/iniAfastamento/tpAcidTransito")         
	Aadd( aRull, {"CM6_TPACID", cCabec + "/iniAfastamento/tpAcidTransito"					    														, "C", .F. } )	
endif

//observacao
If oDados:XPathHasNode(cCabec + "/iniAfastamento/observacao")
	Aadd( aRull, {"CM6_OBSERV", cCabec + "/iniAfastamento/observacao"																					, "C", .F. } )
endif

//-- infoCessao
//cnpjCess
If oDados:XPathHasNode( cCabec + "/iniAfastamento/infoCessao/cnpjCess")
	Aadd( aRull, {"CM6_CNPJCE", cCabec + "/iniAfastamento/infoCessao/cnpjCess"												   							, "C", .F. } )
endif

//infOnus
If oDados:XPathHasNode(cCabec + "/iniAfastamento/infoCessao/infOnus")
	Aadd( aRull, {"CM6_INFOCE", cCabec + "/iniAfastamento/infoCessao/infOnus"				   									   						, "C", .F. } )
endif

//-- infoMandSind
//cnpjSind
If oDados:XPathHasNode(cCabec + "/iniAfastamento/infoMandSind/cnpjSind")
	Aadd( aRull, {"CM6_CNPJSD", cCabec + "/iniAfastamento/infoMandSind/cnpjSind"									   		 	   						, "C", .F. } )
endif

//infOnusRemun
If oDados:XPathHasNode(cCabec + "/iniAfastamento/infoMandSind/infOnusRemun")
	Aadd( aRull, {"CM6_INFOSD", cCabec + "/iniAfastamento/infoMandSind/infOnusRemun"										       						, "C", .F. } )
endif


//-- altAfastamento
//dtAltMot		
If oDados:XPathHasNode(cCabec + "/altAfastamento/dtAltMot")
	Aadd( aRull, {"CM6_ADTAFA", cCabec + "/altAfastamento/dtAltMot"																						, "D", .F. } )
endif

//codMotAfast
If oDados:XPathHasNode(cCabec + "/altAfastamento/codMotAfast")
	Aadd( aRull, {"CM6_AMOTAF", FGetIdInt("codMotAfastamento","", cCabec + "/altAfastamento/codMotAfast",,,,@cInconMsg, @nSeqErrGrv)				 	, "C", .T. } )
endif

//infoMesmoMtv
If oDados:XPathHasNode(cCabec + "/altAfastamento/infoMesmoMtv")
	cInfMtv := oDados:XPathGetNodeValue( cCabec + "/altAfastamento/infoMesmoMtv" )
	Aadd( aRull, {"CM6_INFMTV", iif( cInfMtv == 'N', '2', '1' ), "C", .T. } )	
endif

//indEfRetroativo
If oDados:XPathHasNode(cCabec + "/altAfastamento/indEfRetroativo")
	Aadd( aRull, {"CM6_EFRETR", xFunTrcSN(oDados:XPathGetNodeValue( cCabec + "/altAfastamento/indEfRetroativo" ),2)										, "C", .T. } )
endif	   

//origAlt
If oDados:XPathHasNode(cCabec + "/altAfastamento/origAlt")
	Aadd( aRull, {"CM6_ORIALT", cCabec + "/altAfastamento/origAlt"																						, "C", .F. } )
endif

//nrProcJud
If oDados:XPathHasNode(cCabec + "/altAfastamento/nrProcJud")
	Aadd( aRull, {"CM6_IDPROC", FGetIdInt("nrProcJ", "", cCabec + "/altAfastamento/nrProcJud",,,,@cInconMsg, @nSeqErrGrv)				 				, "C", .T. } )
endif

//-- altEmpr
//codCID
If oDados:XPathHasNode(cCabec + "/altAfastamento/altEmpr/codCID")
	Aadd( aRull, {"CM6_CODCID", FGetIdInt( "codCID"	, "",  cCabec + "/altAfastamento/altEmpr/codCID",,,,@cInconMsg, @nSeqErrGrv )				  		, "C", .T. } )	
endif

//qtdDiasAfast
If oDados:XPathHasNode(cCabec + "/altAfastamento/altEmpr/qtdDiasAfast")
	Aadd( aRull, {"CM6_DIASAF", cCabec + "/altAfastamento/altEmpr/qtdDiasAfast"										 									, "C", .F. } )					
endif
			
//-- fimAfastamento
//dtTermAfast
if oDados:XPathHasNode(cCabec + "/fimAfastamento/dtTermAfast")
	Aadd( aRull, {"CM6_DTFAFA", cCabec + "/fimAfastamento/dtTermAfast"																					, "D", .F. } )
endif

//codMotAfast
if oDados:XPathHasNode(cCabec + "/fimAfastamento/codMotAfast")
	Aadd( aRull, {"CM6_MOTVAF", FGetIdInt( "codMotAfast"	, "",  cCabec + "/fimAfastamento/codMotAfast",,,,@cInconMsg, @nSeqErrGrv )			, "C", .T. } )
endif

//infoMesmoMtv
If oDados:XPathHasNode(cCabec + "/fimAfastamento/infoMesmoMtv")
	cInfMtv := oDados:XPathGetNodeValue( cCabec + "/fimAfastamento/infoMesmoMtv" )
	Aadd( aRull, {"CM6_INFMTV", iif( cInfMtv == 'N', '2', '1' ), "C", .T. } )
endif

Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf261Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos 
caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Fabio V. Santana
@since 05/09/2013
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf261Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos  as array
Local aLogErro as array
Local aArea	 as array

Local lValida  as logical  
Local lFoundCt as logical 

Local dDtIniAf as date

Local cIdRegCor as character

Local nRecnoCM6 as numeric

aCampos  	:= {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
aLogErro 	:= {}
aArea 		:= {}

lValida  	:= .F.  
lFoundCt	:= .F.

dDtIniAf	:= Date()	

cIdRegCor	:= ""

nRecnoCM6	:= 0

Default lJob   := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CM6->( Recno() )

lValida := ( CM6->CM6_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"CM6", "000305", "CM6", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else 


	aAdd(aCampos,{CM6->CM6_DTAFAS,,CM6->CM6_FILIAL}) 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro,aCampos, "CM6") 
	aCampos  := {}
	
	aAdd(aCampos,{CM6->CM6_FUNC,CM6->CM6_DTAFAS})   	
	xVldRegra("CM6","REGRA_VINCULO_ATIVO_NA_DTEVENTO",@aLogErro,aCampos, "CM6")
	xVldRegra("CM6","REGRA_EXISTE_CAT_OBITO_ANTERIOR",@aLogErro,aCampos, "CM6")

	aCampos := {}
	aAdd(aCampos,{CM6->CM6_EVENTO,CM6->CM6_FUNC,CM6->CM6_ID,CM6->CM6_VERANT})
	xVldRegra("CM6","REGRA_RETIFICA_MESMO_VINCULO",@aLogErro,aCampos, "CM6")  
	
	
	aCampos := {}
	cCodMot	   := POSICIONE("C8N",1, xFilial("C8N")+CM6->CM6_MOTVAF,"C8N_CODIGO")
	cIdMotAnt  := POSICIONE("CM6",1, xFilial("CM6")+CM6->CM6_ID + CM6->CM6_VERANT,"CM6_MOTVAF")
	cCodMotAnt := POSICIONE("C8N",1, xFilial("C8N")+cIdMotAnt,"C8N_CODIGO")
	
	('CM6')->( DBGoTo( nRecno ) )
	aAdd(aCampos,{cCodMotAnt,cCodMot, CM6->CM6_EVENTO })
	xVldRegra("CM6","REGRA_PERMITE_ALT_MOT_AFASTAMENTO",@aLogErro,aCampos, "CM6")  
	
	
	/***********************************
	 *****REGRA_EXISTE_CAT_ANTERIOR*****
	 ***********************************/
	If Posicione("C8N",1, xFilial("C8N")+CM6->CM6_MOTVAF,"C8N_CODIGO") == '01'  
		If CM6->CM6_DTAFAS > xIniESoc()      
			dbSelectArea("CM0")
			CM0->(dbSetOrder(4))
			If MsSeek(xFilial("CM0")+CM6->CM6_FUNC) 
				While CM0->(!Eof()) .And. CM0->CM0_TRABAL == CM6->CM6_FUNC
				    If CM0->CM0_ATIVO == '1' .And. CM0->CM0_STATUS $ '234'
				    	If CM0->CM0_DTACID > CM6->CM6_DTAFAS
   							aAdd(aLogErro,{"CM6_DTAFAS","000349", "CM6", nRecno }) //Data da CAT superior a data do afastamento
							CM0->(dbGoBottom())
			   			EndIf
			   			lFoundCt := .T. 
				    EndIf	
					CM0->(DbSkip())
				EndDo
		 	EndIf
		 	If !lFoundCt
				aAdd(aLogErro,{"CM6_DTAFAS","000350", "CM6", nRecno }) //Não foi encontrado uma CAT ativa para o trabalhador  
			EndIf
		//Else
		//	aAdd(aLogErro,{"CM6_DTAFAS","000431", "CM6", nRecno }) //A data do afastamento deve ser maior do que a data de início do eSocial.		
		EndIf 
		
	EndIf     
	/* FIM REGRA_EXISTE_CAT_ANTERIOR */
	
	C9V->( DbSetOrder( 2 ) )
	C9V->( MsSeek ( xFilial("C9V")+CM6->CM6_FUNC + "1") ) 
	/***********************************
	 ******** VALIDA MATRICULA *********
	 ***********************************/
	//cCUPMatric := Posicione("CUP", 1, xFilial("CUP")+C9V->C9V_ID+C9V->C9V_VERSAO,"CUP_MATRIC")	
	If Empty(C9V->C9V_MATRIC) .AND. C9V->C9V_NOMEVE != 'S2300'
		aAdd(aLogErro,{"CM6_FUNC","000715", "CM6", nRecno }) //STR0715 - A matricula do profissional é obrigatória, exceto no caso de estagiário, o qual deve estar na condição de ativo com cadastramento efetuado através do evento s-2300.
	EndIf
	
	/***********************************
	 ***  VALIDA DATA DE AFASTAMENTO ***
	 ***********************************/
	//-- dtIniAfast 
	//a)
	cCUPDtadmi := Posicione("CUP", 1, xFilial("CUP")+C9V->C9V_ID+C9V->C9V_VERSAO,"CUP_DTADMI")
	If !Empty(cCUPDtadmi)
		If !(CM6->CM6_DTAFAS >= cCUPDtadmi)
			aAdd(aLogErro,{"CM6_DTAFAS","000716", "CM6", nRecno }) //STR0716 - A data deve ser igual ou posterior a data de admissão do vínculo ao qual se refere o evento.
		EndIf
	EndIf
	
	//b)
	If CM6->CM6_DTAFAS > DATE()		
		cC8NCod := Posicione("C8N", 1, xFilial("C8N")+CM6->CM6_MOTVAF,"C8N_CODIGO")
		
		If !(cC8NCod == "15" .And. CM6->CM6_DTAFAS <= DATE()+60)	
				aAdd(aLogErro,{"CM6_DTAFAS","000932", "CM6", nRecno }) //STR0932 - Não pode ser superior à data atual exceto se {codMotAfast} = [15] (férias), situação em que pode ser até 60 dias superior à data atual.
		EndIf
	EndIf
	
	//c)
	dDtIniAf	:= CM6->CM6_DTAFAS //Pego a data do ínicio do afastamento 
	cIdRegCor	:= CM6->CM6_ID //Id do registro corrente
	
	aArea := CM6->(GetArea())
	
	CM6->(dbSetOrder(9))
	CM6->(dbGoTop())
	
	While CM6->(!Eof())
	 	
	 	// --> Necessário guardar o recno para posicionar abaixo, pois o seek efetuado abaixo desposiciona o ponteiro do registro.
	 	nRecnoCM6 := CM6->( Recno() )
		
		If CM6->(DbSeek(xFilial("CM6")+CM6->CM6_FUNC+"1"))
			If !(CM6->CM6_ID == cIdRegCor) .And. Empty(CM6->CM6_DTFAFA) .OR. dDtIniAf < CM6->CM6_DTFAFA
				aAdd(aLogErro,{"CM6_DTAFAS","000717", "CM6", nRecno }) //STR0717 - Não pode existir evento de afastamento anterior a {dtIniAfast} sem que este tenha sido encerrado.
			EndIf	
		EndIf
		
		// --> Reposiciona o ponteiro antes de efetuar o skip
		// --> Antes de reposicionar, verifica se o ponteiro foi alterado para não onerar performance
		If CM6->( Recno() ) <> nRecnoCM6
			CM6->( DbGoTo(nRecnoCM6) )
		EndIf
		
		CM6->(DbSkip()) 
	EndDo
	
	RestArea(aArea)
		
	/***********************************
	 ********   infoAtestado    ********
	 ***********************************/
	 cC8NCod := Posicione("C8N", 1, xFilial("C8N")+CM6->CM6_MOTVAF,"C8N_CODIGO")
	 If cC8NCod == "01" .OR. cC8NCod == "03"
	 
		// ----------------------------------------------------
		// 			INFORMAÇÕES DE ATESTADO - T6M
		// ----------------------------------------------------
		T6M->( DbSetOrder( 1 ) )	                            
		If T6M->( MsSeek ( xFilial("T6M")+CM6->(CM6_ID+CM6_VERSAO)))   
		 	While !T6M->(Eof()) .And. AllTrim(CM6->(CM6_ID+CM6_VERSAO)) == AllTrim(T6M->(T6M_ID+T6M_VERSAO))
		 		
				//codCID
				If Empty(T6M->T6M_CODCID)
					Aadd( aLogErro, { "T6M_CODCID", "000001", "T6M", nRecno } ) //000010 - Campo Inconsistente ou Vazio
				Else			
					//Chave de busca na tabela FILHO ou Consulta padrao
					cChave := T6M->T6M_CODCID
					xValRegTab("CMM",cChave,1,,@aLogErro,, { "T6M", "T6M_CODCID", nRecno } ) 		
				EndIf
				
				//qtdDiasAfast
				If Empty(T6M->T6M_DIASAF)
					Aadd( aLogErro, { "T6M_DIASAF", "000001", "T6M", nRecno } ) //000010 - Campo Inconsistente ou Vazio
				EndIf		
				
				//emitente
				If Empty(T6M->T6M_IDPROF)
					Aadd( aLogErro, { "T6M_IDPROF", "000001", "T6M", nRecno } ) //000010 - Campo Inconsistente ou Vazio
				Else			
					//Chave de busca na tabela FILHO ou Consulta padrao
					cChave := T6M->T6M_IDPROF
					xValRegTab("CM7",cChave,1,,@aLogErro,, { "T6M", "T6M_IDPROF", nRecno } ) 		
				EndIf	
			
				T6M->(DbSkip())
			
			EndDo				 
		 EndIf
	
	EndIf
	
	/***********************************
	 ******** VALIDA OBSERVACAO ********
	 ***********************************/
	cC8NCod := Posicione("C8N", 1, xFilial("C8N")+CM6->CM6_MOTVAF,"C8N_CODIGO")
	If  cC8NCod == '21' .AND. Empty(CM6->CM6_OBSERV)
		aAdd(aLogErro,{"CM6_OBSERV","000010", "CM6", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio." 
	EndIf
	
	/***********************************
	 ******** VALIDA CNPJ CESSIO *******
	 ***********************************/
	If SM0->M0_CGC == CM6->CM6_CNPJCE
		aAdd(aLogErro,{"CM6_CNPJCE","000718", "CM6", nRecno }) //STR0718 - "Deve ser um CNPJ diferente do CNPJ do empregador." 
	EndIf
	
	("C92")->( DBSetOrder( 3 ) )
	If ("C92")->( MsSeek( xFilial("CM6") + CM6->CM6_CNPJCE) )
		aAdd(aLogErro,{"CM6_CNPJCE","000719", "CM6", nRecno }) //STR0719 - "Deve ser um CNPJ diferente dos estabelecimentos informados através do evento S-1005(Tabela de Estabelecimentos e Obras)" 
	EndIf
	
	/***********************************
	 ******** VALIDA CNPJ SIND ********
	 ***********************************/
	If SM0->M0_CGC == CM6->CM6_CNPJSD
		aAdd(aLogErro,{"CM6_CNPJSD","000718", "CM6", nRecno }) //STR0718 - "Deve ser um CNPJ diferente do CNPJ do empregador." 
	EndIf
	
	("C92")->( DBSetOrder( 3 ) )
	If ("C92")->( MsSeek( xFilial("CM6") + CM6->CM6_CNPJSD) )
		aAdd(aLogErro,{"CM6_CNPJSD","000719", "CM6", nRecno }) //STR0719 - "Deve ser um CNPJ diferente dos estabelecimentos informados através do evento S-1005(Tabela de Estabelecimentos e Obras)" 
	EndIf
	
	/***********************************
	 ******* VALIDA DT ALT AFAST *******
	 ***********************************/
	 If !Empty(CM6->CM6_ADTAFA)
		 If (CM6->CM6_ADTAFA < CM6->CM6_DTAFAS) .OR. (CM6->CM6_ADTAFA > CM6->CM6_DTFAFA)
			aAdd(aLogErro,{"CM6_ADTAFA","000720", "CM6", nRecno }) //STR0720 - "Deve ser uma data igual ou posterior a data do afastamento que está sendo alterado e menor que a data de término do afastamento, caso esta já tenha sido informada."
		 EndIf
	 EndIf
	 
	 /***********************************
	 ******** VALIDA DT FIM AFAST *******
	 ***********************************/
	 If !Empty(CM6->CM6_DTFAFA)
		 If (CM6->CM6_DTFAFA < CM6->CM6_DTAFAS) .OR. (CM6->CM6_DTFAFA > DATE())
			aAdd(aLogErro,{"CM6_DTFAFA","000721", "CM6", nRecno }) //STR0721 - "Deve ser uma data igual ou posterior a data de início do afastamento do trabalhador e igual ou inferior à data atual."
		 EndIf
	 EndIf
	 
	 If !Empty(CM6->CM6_DTFAFA) .AND. Empty(CM6->CM6_OBSFIM)
	 	aAdd(aLogErro,{"CM6_OBSERV","000010", "CM6", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio." 
	 EndIf 
	 If Empty(CM6->CM6_DTFAFA) .AND. !Empty(CM6->CM6_OBSFIM)
	 	aAdd(aLogErro,{"CM6_DTFAFA","000010", "CM6", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio." 
	 EndIf  
	 
	                                                                                                                                                                                                                                                                                                                                                                                    
	//ATUALIZO O STATUS DO REGISTRO
	If Len(aLogErro) > 0
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("CM6",.F.)
			CM6->CM6_STATUS := "1"
		CM6->( MsUnlock() )
	Else
		RecLock("CM6",.F.)
			CM6->CM6_STATUS := "0"
		CM6->( MsUnlock() )
	EndIf
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que 

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@Author Vitor Henrique Ferreira
@Since 30/06/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc  )

Local cVerAnt   	as char
Local cProtocolo 	as char
Local cVersao    	as char
Local cEvento	 	as char
Local cId		 	as char

Local nOperation 	as numeric
Local nlY        	as numeric
Local nlI		 	as numeric
Local nT6M		 	as numeric

Local aCampos    	as array
Local aGrava     	as array
Local aGravaT6M  	as array

Local oModelCM6  	as object
Local oModelT6M  	as object

cVerAnt    	:= ""
cProtocolo 	:= ""
cVersao    	:= ""
cEvento	 	:= ""
cId				:= ""

nOperation 	:= oModel:GetOperation()
nlY        	:= 0
nlI		 		:= 0
nT6M	 		:= 0

aCampos    	:= {}
aGrava     	:= {}
aGravaT6M		:= {}

oModelCM6  	:= Nil
oModelT6M  	:= Nil

//Abro as tabelas
dbSelectArea("CM6")
dbSelectArea("T6M")


Begin Transaction

	//Posiciona o item
	("CM6")->( DBGoTo( nRecno ) )
	
	oModelCM6 := oModel:GetModel( 'MODEL_CM6' )    
	oModelT6M := oModel:GetModel( 'MODEL_T6M' )    
										
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt	:= oModelCM6:GetValue( "CM6_VERSAO" )				
	cProtocolo	:= oModelCM6:GetValue( "CM6_PROTUL" )
	cEvento	:= oModelCM6:GetValue( "CM6_EVENTO" )		
	
	       		        						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu gravo as informacoes que foram carregadas       ³
	//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
	//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
	//³nao devem ser consideradas neste momento                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nlI := 1 To 1
		For nlY := 1 To Len( oModelCM6:aDataModel[ nlI ] )			
			Aadd( aGrava, { oModelCM6:aDataModel[ nlI, nlY, 1 ], oModelCM6:aDataModel[ nlI, nlY, 2 ] } )									
		Next
	Next 
	
	/*---------------------------------------------------------
			      T6M - Informações do Atestado
	----------------------------------------------------------*/
	For nT6M := 1 To oModel:GetModel( 'MODEL_T6M' ):Length() 
		oModel:GetModel( 'MODEL_T6M' ):GoLine(nT6M)
		
		If !oModel:GetModel( 'MODEL_T6M' ):IsDeleted()								
			aAdd (aGravaT6M ,{oModelT6M:GetValue('T6M_SEQUEN'),;
				             	oModelT6M:GetValue('T6M_CODCID'),;
							   	oModelT6M:GetValue('T6M_DIASAF'),;  
							   	oModelT6M:GetValue('T6M_IDPROF') }) 
		EndIf					
	Next	
	  		
	  																									                                                     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seto o campo como Inativo e gravo a versao do novo registro³
	//³no registro anterior                                       ³ 
	//|                                                           |
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FAltRegAnt( 'CM6', '2' )   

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
	For nlI := 1 To Len( aGrava )	
		oModel:LoadValue( 'MODEL_CM6', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
	Next   

	/*------------------------------------------
		   T6M - Informações do Atestado 
	--------------------------------------------*/				
	For nT6M := 1 To Len( aGravaT6M )
		If nT6M > 1
			oModel:GetModel( 'MODEL_T6M' ):AddLine()
		EndIf
		oModel:LoadValue( "MODEL_T6M", "T6M_SEQUEN" ,	aGravaT6M[nT6M][1] )
		oModel:LoadValue( "MODEL_T6M", "T6M_CODCID" ,	aGravaT6M[nT6M][2] )
		oModel:LoadValue( "MODEL_T6M", "T6M_DIASAF" ,	aGravaT6M[nT6M][3] )
		oModel:LoadValue( "MODEL_T6M", "T6M_IDPROF" ,	aGravaT6M[nT6M][4] )
	Next	
				    
	       
	//Busco a nova versao do registro
	cVersao := xFunGetVer()
	
	/*---------------------------------------------------------
	ATENCAO -> A alteracao destes campos deve sempre estar     
	abaixo do Loop do For, pois devem substituir as informacoes
	que foram armazenadas no Loop acima                        
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_CM6", "CM6_VERSAO", cVersao )
	oModel:LoadValue( "MODEL_CM6", "CM6_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_CM6", "CM6_PROTPN", cProtocolo )
	
	
	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_CM6", "CM6_EVENTO", "E" )
	oModel:LoadValue( "MODEL_CM6", "CM6_ATIVO", "1" )
		
	
	FwFormCommit( oModel )
	TAFAltStat( 'CM6',"6" )
	

End Transaction

Return ( .T. )
