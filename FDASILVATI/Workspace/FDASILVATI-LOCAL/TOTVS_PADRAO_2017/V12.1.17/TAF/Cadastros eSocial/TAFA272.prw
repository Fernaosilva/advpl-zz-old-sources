#include "TAFA272.CH"
#include "PROTHEUS.CH"
#include "FWMVCDEF.CH"          

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA272
Cadastro de Outras Informacoes - Aquisicao de Producao

@author Daniel Magalhaes
@since 15/10/2013
@version MP11.8, MP12
/*/ 
//-------------------------------------------------------------------
Function TAFA272()

Local oBrw as object

oBrw        :=  FWmBrowse():New()

oBrw:SetDescription(STR0001) //"Outras Informações - Aquisição de Produção"
oBrw:SetAlias( "CMR" )
oBrw:SetCacheView(.F.) // Faz com que sempre passe pelo viewdef;
oBrw:SetMenuDef( "TAFA272" )
oBrw:SetFilterDefault( "CMR_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
oBrw:SetOnlyFields( { 'CMR_FILIAL', 'CMR_ID','CMR_INDAPU','CMR_PERAPU','CMR_TPINSC','CMR_INSCES'} )

TafLegend(2,"CMR",@oBrw) //Trata as Legendas de Inclusão - Alteração - Exclusão

oBrw:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Daniel Magalhaes
@since 15/10/2013
@version MP11.8, MP12
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAF272Xml" , "1" } )
Aadd( aFuncao, { "" , "TAF272Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'CMR' )" , "10" } )

//Chamo a Browse do Histórico
If FindFunction( "xNewHisAlt" ) 
	Aadd( aFuncao, { "" , "xNewHisAlt( 'CMR', 'TAFA272' )" , "3" } )
Else
	Aadd( aFuncao, { "" , "xFunHisAlt( 'CMR', 'TAFA272' )" , "3" } )
EndIf

Aadd( aFuncao, { "" , "TAFXmlLote( 'CMR', 'S-1250' , 'evtAqProd' , 'TAF272Xml' )" , "5" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0010 Action 'VIEWDEF.TAFA272' OPERATION 2 ACCESS 0 //"Visualizar"
	
	// Menu dos extemporâneos
	If FindFunction( "xNewHisAlt" ) .AND. FindFunction( "xTafExtmp" ) .And. xTafExtmp()
		aRotina	:= xMnuExtmp( "TAFA272", "CMR" )
	EndIf
	
Else
	aRotina	:=	xFunMnuTAF( "TAFA272" , , aFuncao)
EndIf

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel, Objeto do Modelo MVC

@author Daniel Magalhaes
@since 15/10/2013
@version MP11.8, MP12
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruCMR as object
Local oStruCMT as object
Local oStruCMU as object
Local oStruCMV as object
Local oStruT1Z as object

Local oModel   as object

oStruCMR := FWFormStruct( 1, 'CMR' )
oStruCMT := FWFormStruct( 1, 'CMT' )
oStruCMU := FWFormStruct( 1, 'CMU' )
oStruCMV := FWFormStruct( 1, 'CMV' )
oStruT1Z := FWFormStruct( 1, 'T1Z' )

oModel   := MPFormModel():New( 'TAFA272' ,,,{|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCMR:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 			
	oStruCMT:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCMU:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCMV:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT1Z:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

//Modelo de indicador de apuracao
oModel:AddFields('MODEL_CMR', /*cOwner*/, oStruCMR)
oModel:GetModel('MODEL_CMR'):SetPrimaryKey({'CMR_FILIAL', 'CMR_ID', 'CMR_VERSAO'})

//Modelo de Tipo de Aquisicao
oModel:AddGrid('MODEL_CMT', 'MODEL_CMR', oStruCMT)
oModel:GetModel('MODEL_CMT'):SetOptional(.T.)
oModel:GetModel('MODEL_CMT'):SetUniqueLine({'CMT_INDAQU'})
oModel:GetModel('MODEL_CMT'):SetMaxLine(3)

//Modelo de Id Produtor
oModel:AddGrid('MODEL_CMU', 'MODEL_CMT', oStruCMU)
oModel:GetModel('MODEL_CMU'):SetOptional(.T.)
oModel:GetModel('MODEL_CMU'):SetUniqueLine({'CMU_INSCPR'})
oModel:GetModel('MODEL_CMU'):SetMaxLine(9999)

//Modelo de Notas fiscais
oModel:AddGrid('MODEL_CMV', 'MODEL_CMU', oStruCMV)
oModel:GetModel('MODEL_CMV'):SetOptional(.T.)
oModel:GetModel('MODEL_CMV'):SetUniqueLine({'CMV_SERIE', 'CMV_NUMDOC'})
oModel:GetModel('MODEL_CMV'):SetMaxLine(9999)

//Modelo de Processo Judicial
oModel:AddGrid('MODEL_T1Z', 'MODEL_CMU', oStruT1Z)
oModel:GetModel('MODEL_T1Z'):SetOptional(.T.)
oModel:GetModel('MODEL_T1Z'):SetUniqueLine({'T1Z_IDPROC'})
oModel:GetModel('MODEL_T1Z'):SetMaxLine(9999)

oModel:SetRelation('MODEL_CMT', {{'CMT_FILIAL' , 'xFilial( "CMT" )'}, {'CMT_ID' , 'CMR_ID'}, {'CMT_VERSAO' , 'CMR_VERSAO'}}, CMT->(IndexKey(1)))
oModel:SetRelation('MODEL_CMU', {{'CMU_FILIAL' , 'xFilial( "CMU" )'}, {'CMU_ID' , 'CMR_ID'}, {'CMU_VERSAO' , 'CMR_VERSAO'}, {'CMU_INDAQU' , 'CMT_INDAQU'}}, CMU->(IndexKey(1)))
oModel:SetRelation('MODEL_CMV', {{'CMV_FILIAL' , 'xFilial( "CMV" )'}, {'CMV_ID' , 'CMR_ID'}, {'CMV_VERSAO' , 'CMR_VERSAO'}, {'CMV_INDAQU' , 'CMT_INDAQU'}, {'CMV_INSCPR' , 'CMU_INSCPR'}}, CMV->(IndexKey(1)))
oModel:SetRelation('MODEL_T1Z', {{'T1Z_FILIAL' , 'xFilial( "T1Z" )'}, {'T1Z_ID' , 'CMR_ID'}, {'T1Z_VERSAO' , 'CMR_VERSAO'}, {'T1Z_INDAQU' , 'CMT_INDAQU'}, {'T1Z_INSCPR' , 'CMU_INSCPR'}}, T1Z->(IndexKey(1)))


Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView, Objeto da View MVC

@author Daniel Magalhaes
@since 15/10/2013
@version MP11.8, MP12
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel    as object
Local oStruCMRa as object
Local oStruCMRb as object
Local oStruCMT  as object
Local oStruCMU  as object
Local oStruCMV  as object
Local oStruT1Z  as object
Local oView     as object
Local cCmpFil   as char
Local nI        as numeric
Local aCmpGrp   as array
Local cGrpCom1  as char
Local cGrpCom2  as char

oModel    := FWLoadModel( 'TAFA272' )
oStruCMRa := Nil
oStruCMRb := Nil
oStruCMT  := FWFormStruct( 2, 'CMT' )
oStruCMU  := FWFormStruct( 2, 'CMU' )
oStruCMV  := FWFormStruct( 2, 'CMV' )
oStruT1Z  := FWFormStruct( 2, 'T1Z' )
oView     := FWFormView():New()
cCmpFil   := ''
nI        := 0
aCmpGrp   := {}
cGrpCom1  := "" 
cGrpCom2  := ""


oView:SetModel( oModel )
oView:SetContinuousForm(.T.)

//Informações de Apuração
cGrpCom1  := 'CMR_ID|CMR_VERSAO|CMR_VERANT|CMR_PROTPN|CMR_EVENTO|CMR_ATIVO|CMR_INDAPU|CMR_PERAPU|CMR_PERAPU|CMR_TPINSC|CMR_INSCES|'
cCmpFil   := cGrpCom1 
oStruCMRa := FwFormStruct( 2, 'CMR', {|x| AllTrim( x ) + "|" $ cCmpFil } )

//"Protocolo de Transmissão"
cGrpCom2 := 'CMR_PROTUL|'
cCmpFil   := cGrpCom2
oStruCMRb := FwFormStruct( 2, 'CMR', {|x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
			      Grupo de campos da Aquisição de Produção Rural
-------------------------------------------------------------------------------------*/

oStruCMRa:AddGroup( "GRP_AQUISICAO", STR0002, "", 1 ) //Informações de Apuração 

aCmpGrp := StrToKArr(cGrpCom1,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCMRa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_AQUISICAO")
Next nI

/*--------------------------------------------------------------------------------------------
									Esrutura da View
---------------------------------------------------------------------------------------------*/

oView:AddField( 'VIEW_CMRa', oStruCMRa, 'MODEL_CMR' )
oView:AddField( 'VIEW_CMRb', oStruCMRb, 'MODEL_CMR' )

oView:AddGrid(  'VIEW_CMT', oStruCMT, 'MODEL_CMT' )
oView:EnableTitleView( 'VIEW_CMT', STR0004 ) //"Tipo de Aquisição"

oView:AddGrid(  'VIEW_CMU', oStruCMU, 'MODEL_CMU' )
oView:EnableTitleView( 'VIEW_CMU', STR0005 ) //"Produtor"

oView:AddGrid(  'VIEW_CMV', oStruCMV, 'MODEL_CMV' )
oView:EnableTitleView( 'VIEW_CMV', STR0006 ) //"Notas Fiscais"

oView:AddGrid(  'VIEW_T1Z', oStruT1Z, 'MODEL_T1Z' )
oView:EnableTitleView( 'VIEW_T1Z', STR0019 ) //"Processo Judicial"


/*-----------------------------------------------------------------------------------
								Estrutura do Folder
-------------------------------------------------------------------------------------*/

oView:CreateHorizontalBox("PAINEL_SUPERIOR",100)
oView:CreateFolder("FOLDER_SUPERIOR","PAINEL_SUPERIOR")

oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA01', STR0002 )   //"Informação de Aquisição de Produção Rural"
oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', STR0021 )   //"Protocolo de Transmissão"

oView:CreateHorizontalBox( 'CMRa',  015,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'CMT' ,  025,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'CMU' ,  030,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'CMRb',  100,,, 'FOLDER_SUPERIOR', 'ABA02' )

oView:CreateHorizontalBox("PAINEL_INFOPROD",30,,,"FOLDER_SUPERIOR","ABA01")
oView:CreateFolder( 'FOLDER_INFOPROD', 'PAINEL_INFOPROD' )
oView:AddSheet( 'FOLDER_INFOPROD', 'ABA01', STR0006 ) //"Notas Fiscais"  	
oView:AddSheet( 'FOLDER_INFOPROD', 'ABA02', STR0019 ) //"Processo Judicial"  

oView:CreateHorizontalBox ( 'CMV', 100,,, 'FOLDER_INFOPROD'  , 'ABA01' )
oView:CreateHorizontalBox ( 'T1Z', 100,,, 'FOLDER_INFOPROD'  , 'ABA02' )

oView:SetOwnerView( "VIEW_CMRa", "CMRa")
oView:SetOwnerView( "VIEW_CMRb", "CMRb")
oView:SetOwnerView( "VIEW_CMT",  "CMT" )
oView:SetOwnerView( 'VIEW_CMU' , "CMU" )
oView:SetOwnerView( "VIEW_CMV",  "CMV" )
oView:SetOwnerView( "VIEW_T1Z",  "T1Z" )

//Processar Dados Automáticamente
oView:AddUserButton( STR0025, 'CLIPS', {|oView| ImportDataNF(oModel) } ) //"Buscar Docs Fiscais"

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif .OR. ( FindFunction( "xTafExtmp" ) .And. xTafExtmp() )
	xFunRmFStr(@oStruCMRa, 'CMR')
	oStruT1Z:RemoveField('T1Z_IDSUSP')
EndIf

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel, object, Modelo de dados
@return logic, Sempre .T.

@author Daniel Magalhaes
@since 15/10/2013
@version MP11.8, MP12
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)
                          
Local cVerAnt    	as char
Local cProtocolo 	as char
Local cVersao    	as char
Local cEvento    	as char
Local cChvRegAnt 	as char
Local cId			as char

Local nOperation 	as numeric
Local nlI			as numeric
Local nlY   		as numeric
Local nCMT			as numeric
Local nCMTAdd 		as numeric
Local nCMU			as numeric
Local nCMUAdd 		as numeric
Local nCMV			as numeric
Local nCMVAdd 		as numeric
Local nT1Z			as numeric
Local nT1ZAdd 		as numeric
   
Local aGravaCMR 	as array
Local aGravaCMT 	as array
Local aGravaCMU 	as array
Local aGravaCMV 	as array
Local aGravaT1Z 	as array

Local oModelCMR  	as object
Local oModelCMT  	as object
Local oModelCMU  	as object
Local oModelCMV  	as object
Local oModelT1Z  	as object

Local lRetorno		as logical

cVerAnt   	:= ""  
cProtocolo	:= ""
cVersao   	:= ""
cEvento   	:= ""
cChvRegAnt	:= ""
cId			:= ""

nOperation	:= oModel:GetOperation()
nlI 		:= 0
nlY   		:= 0
nCMT		:= 0
nCMTAdd 	:= 0
nCMU		:= 0
nCMUAdd 	:= 0
nCMV		:= 0
nCMVAdd 	:= 0
nT1Z		:= 0
nT1ZAdd 	:= 0
   
aGravaCMR 	:= {}
aGravaCMT 	:= {}
aGravaCMU 	:= {}
aGravaCMV 	:= {}
aGravaT1Z 	:= {}

oModelCMR 	:= Nil
oModelCMT	:= Nil
oModelCMU	:= Nil
oModelCMV 	:= Nil
oModelT1Z 	:= Nil

lRetorno	:= .T.

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction 
	
	//Inclusao Manual do Evento
	If nOperation == MODEL_OPERATION_INSERT
	
		oModel:LoadValue( 'MODEL_CMR', 'CMR_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	//Alteração Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CMR->( DbSetOrder( 3 ) )
	    cId := oModel:GetValue('MODEL_CMR', "CMR_ID")
	    If lGoExtemp .OR. CMR->( MsSeek( xFilial( 'CMR' ) + cId + '1' ) )
	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CMR->CMR_STATUS $ ( "4" ) 
				
				oModelCMR := oModel:GetModel( 'MODEL_CMR' )      
				oModelCMT := oModel:GetModel( 'MODEL_CMT' )     
				oModelCMU := oModel:GetModel( 'MODEL_CMU' )     
				oModelCMV := oModel:GetModel( 'MODEL_CMV' )
				oModelT1Z := oModel:GetModel( 'MODEL_T1Z' )
										
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt    := oModelCMR:GetValue( "CMR_VERSAO" )				
				cProtocolo := oModelCMR:GetValue( "CMR_PROTUL" )
				cEvento    := oModelCMR:GetValue( "CMR_EVENTO" )				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To 1
					For nlY := 1 To Len( oModelCMR:aDataModel[ nlI ] )			
						Aadd( aGravaCMR, { oModelCMR:aDataModel[ nlI, nlY, 1 ], oModelCMR:aDataModel[ nlI, nlY, 2 ] } )									
					Next
				Next	       						
							
				For nCMT := 1 To oModel:GetModel( 'MODEL_CMT' ):Length() 
					oModel:GetModel( 'MODEL_CMT' ):GoLine(nCMT)
					
					If !oModel:GetModel( 'MODEL_CMT' ):IsDeleted()
							aAdd (aGravaCMT ,{oModelCMT:GetValue("CMT_INDAQU"),;		
											  oModelCMT:GetValue("CMT_VLAQUI")} )
	
						For nCMU := 1 To oModel:GetModel( 'MODEL_CMU' ):Length() 
							oModel:GetModel( 'MODEL_CMU' ):GoLine(nCMU)
							
							If !oModel:GetModel( 'MODEL_CMU' ):IsDeleted()
								 	aAdd (aGravaCMU ,{oModelCMT:GetValue("CMT_INDAQU"),;
													  oModelCMU:GetValue("CMU_TPINSC"),;		
													  oModelCMU:GetValue("CMU_INSCPR"),;
													  oModelCMU:GetValue("CMU_VLBRUT"),;
													  oModelCMU:GetValue("CMU_VLCONT"),;
													  oModelCMU:GetValue("CMU_VLGILR"),;
													  oModelCMU:GetValue("CMU_VLSENA")} )
													  
								For nCMV := 1 To oModel:GetModel( 'MODEL_CMV' ):Length() 
									oModel:GetModel( 'MODEL_CMV' ):GoLine(nCMV)
									
									If !oModel:GetModel( 'MODEL_CMV' ):IsDeleted()
										aAdd (aGravaCMV ,{oModelCMT:GetValue("CMT_INDAQU"),;
														  oModelCMU:GetValue("CMU_INSCPR"),;
														  oModelCMV:GetValue("CMV_SERIE"),;
														  oModelCMV:GetValue("CMV_NUMDOC"),;
														  oModelCMV:GetValue("CMV_DTEMIS"),;
														  oModelCMV:GetValue("CMV_VLBRUT"),;
														  oModelCMV:GetValue("CMV_VLCONT"),;
														  oModelCMV:GetValue("CMV_VLGILR"),;
														  oModelCMV:GetValue("CMV_VLSENA")} )
									EndIf
									
								Next // Fim - CMV
								//Grava T1Z
								For nT1Z := 1 To oModel:GetModel( 'MODEL_T1Z' ):Length()
									oModel:GetModel( 'MODEL_T1Z' ):Goline(nT1Z)
									
									If !oModel:GetModel( 'MODEL_T1Z' ):IsDeleted()
									aAdd (aGravaT1Z ,{	oModelCMT:GetValue("CMT_INDAQU"),;
														oModelCMU:GetValue("CMU_INSCPR"),;
														oModelT1Z:GetValue("T1Z_IDPROC"),;
														oModelT1Z:GetValue("T1Z_CODSUS"),;
													  	oModelT1Z:GetValue("T1Z_VLRPRV"),;
													  	oModelT1Z:GetValue("T1Z_VLRRAT"),;
													  	oModelT1Z:GetValue("T1Z_VLRSEN")} )
									EndIf
									
								Next // Fim - T1Z		
												 
							EndIf
						Next // Fim - CMU
					EndIf
				Next // Fim - CMT
					

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³ 
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FAltRegAnt( 'CMR', '2' )   	
				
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
				For nlI := 1 To Len( aGravaCMR )	
					oModel:LoadValue( 'MODEL_CMR', aGravaCMR[ nlI, 1 ], aGravaCMR[ nlI, 2 ] )
				Next        
				
				For nCMT := 1 To Len( aGravaCMT )
					oModel:GetModel( 'MODEL_CMT' ):LVALID	:= .T.
		
					If nCMT > 1
						oModel:GetModel( 'MODEL_CMT' ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_CMT", "CMT_INDAQU", aGravaCMT[nCMT][1] )
					oModel:LoadValue( "MODEL_CMT", "CMT_VLAQUI", aGravaCMT[nCMT][2] )				
		
					nCMUAdd := 1
					For nCMU := 1 To Len( aGravaCMU )
						// Grava apenas o CMU pertencente ao CMT
						If aGravaCMU[nCMU][1] == aGravaCMT[nCMT][1]
							oModel:GetModel( 'MODEL_CMU' ):LVALID	:= .T.
	
							If nCMUAdd > 1
								oModel:GetModel( 'MODEL_CMU' ):AddLine()
							EndIf
								oModel:LoadValue( "MODEL_CMU", "CMU_TPINSC", aGravaCMU[nCMU][2] )
								oModel:LoadValue( "MODEL_CMU", "CMU_INSCPR", aGravaCMU[nCMU][3] )
								oModel:LoadValue( "MODEL_CMU", "CMU_VLBRUT", aGravaCMU[nCMU][4] )
								oModel:LoadValue( "MODEL_CMU", "CMU_VLCONT", aGravaCMU[nCMU][5] )
								oModel:LoadValue( "MODEL_CMU", "CMU_VLGILR", aGravaCMU[nCMU][6] )
								oModel:LoadValue( "MODEL_CMU", "CMU_VLSENA", aGravaCMU[nCMU][7] )

								nCMVAdd := 1
								For nCMV := 1 To Len( aGravaCMV )
									// Grava apenas o CMV pertencente ao CMU
									If  aGravaCMV[nCMV][1] == aGravaCMT[nCMT][1] .And. aGravaCMV[nCMV][2] == aGravaCMU[nCMU][3]
										oModel:GetModel( 'MODEL_CMV' ):LVALID	:= .T.
				
										If nCMVAdd > 1
											oModel:GetModel( 'MODEL_CMV' ):AddLine()
										EndIf
											oModel:LoadValue( "MODEL_CMV", "CMV_SERIE", aGravaCMV[nCMV][3] )
											oModel:LoadValue( "MODEL_CMV", "CMV_NUMDOC", aGravaCMV[nCMV][4] )
											oModel:LoadValue( "MODEL_CMV", "CMV_DTEMIS", aGravaCMV[nCMV][5] )
											oModel:LoadValue( "MODEL_CMV", "CMV_VLBRUT", aGravaCMV[nCMV][6] )
											oModel:LoadValue( "MODEL_CMV", "CMV_VLCONT", aGravaCMV[nCMV][7] )
											oModel:LoadValue( "MODEL_CMV", "CMV_VLGILR", aGravaCMV[nCMV][8] )
											oModel:LoadValue( "MODEL_CMV", "CMV_VLSENA", aGravaCMV[nCMV][9] )
		
										nCMVAdd++
									EndIf
					            Next // Fim - CMV
					            
								nT1ZAdd := 1
								For nT1Z := 1 To Len( aGravaT1Z )
									// Grava apenas o T1Z pertencente ao CMU
									If aGravaT1Z[nT1Z][1] == aGravaCMT[nCMT][1] .And. aGravaT1Z[nT1Z][2] == aGravaCMU[nCMU][3]
										oModel:GetModel( 'MODEL_T1Z' ):LVALID	:= .T.
				
										If nT1ZAdd > 1
											oModel:GetModel( 'MODEL_T1Z' ):AddLine()
										EndIf
											oModel:LoadValue( "MODEL_T1Z", "T1Z_IDPROC", aGravaT1Z[nT1Z][3] )
											oModel:LoadValue( "MODEL_T1Z", "T1Z_CODSUS", aGravaT1Z[nT1Z][4] )
											oModel:LoadValue( "MODEL_T1Z", "T1Z_VLRPRV", aGravaT1Z[nT1Z][5] )
											oModel:LoadValue( "MODEL_T1Z", "T1Z_VLRRAT", aGravaT1Z[nT1Z][6] )
											oModel:LoadValue( "MODEL_T1Z", "T1Z_VLRSEN", aGravaT1Z[nT1Z][7] )
		
										nT1ZAdd++
									EndIf
					            Next // Fim - T1Z
	
							nCMUAdd++
						EndIf
		            Next // Fim - CMU
				Next // Fim - CMT
				     
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao que sera gravada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVersao := xFunGetVer()		 
				                                   
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
				oModel:LoadValue( 'MODEL_CMR', 'CMR_VERSAO', cVersao )  
				oModel:LoadValue( 'MODEL_CMR', 'CMR_VERANT', cVerAnt )									          				    
				oModel:LoadValue( 'MODEL_CMR', 'CMR_PROTPN', cProtocolo )									          						
				oModel:LoadValue( 'MODEL_CMR', 'CMR_PROTUL', "" )									          				
				oModel:LoadValue( "MODEL_CMR", "CMR_EVENTO", "A" )
				
				// Tratamento para limpar o ID unico do xml
				cAliasPai := "CMR"
				If TAFColumnPos( cAliasPai+"_XMLID" )
					oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
				EndIf

				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_CMR', 'CMR' )			
				Endif	
				
				FwFormCommit( oModel )
				TAFAltStat( 'CMR', " " ) 					

			ElseIf	CMR->CMR_STATUS == "2"                                                                 
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno:= .F.
			ElseIf CMR->CMR_STATUS == "6"                                                                                                                                                                                                                                                                                                                               
				TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
				lRetorno:= .F.
			Elseif CMR->CMR_STATUS == "7"
				TAFMsgVldOp(oModel,"7") //"Registro não pode ser alterado, pois o evento já se encontra na base do RET"  
				lRetorno:= .F.
			Else
				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_CMR', 'CMR' )			
				Endif	
											
				FwFormCommit( oModel )
				TAFAltStat( 'CMR', " " )  
			EndIf
		EndIf
		//Exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_DELETE	  

		cChvRegAnt := CMR->(CMR_ID + CMR_VERANT)  	  

		If !Empty( cChvRegAnt ) 
			TAFAltStat( 'CMR', " " )
			FwFormCommit( oModel )				
			If nOperation == MODEL_OPERATION_DELETE
				If CMR->CMR_EVENTO == "A" .Or. CMR->CMR_EVENTO == "E"
					TAFRastro( 'CMR', 1, cChvRegAnt, .T. )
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

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF272Xml
Funcao de geracao do XML para atender o registro S-1250
Quando a rotina for chamada o registro deve estar posicionado

@param cAlias, character, Alias corrente (Parametro padrao MVC)
@param nRecno, numeric,   Recno corrente (Parametro padrao MVC)
@param nOpc,   numeric,   Opcao selecionada (Parametro padrao MVC)
@param lJob,   logic,     Informa se foi chamado por Job

@return cXml, Estrutura do Xml do Layout S-1250

@author Daniel Magalhaes
@since 22/10/2013
@version MP11.8, MP12
/*/
//-------------------------------------------------------------------
Function TAF272Xml( cAlias, nRecno, nOpc, lJob )

Local cXml     as char
Local cLayout  as char
Local cReg     as char
Local cInfEvt  as char
Local cIndRet  as char
Local cNrRec   as char
Local cIndApu  as char
Local cPerApur as char
Local cCMRKey  as char
Local cCMTKey  as char
Local cCMUKey  as char
Local cCMVKey  as char
Local aMensal  as array
	
Default lJob   := .F.

cXml    := ""
cLayout := "1250"
cReg    := "AqProd"
cInfEvt := ""
cIndRet := ""
cNrRec  := ""
cIndApu := ""
cPerApur:= "" 
cCMRKey := ""
cCMTKey := ""
cCMUKey := ""
cCMVKey := ""
aMensal	:= {}

cInfEvt := CMR->CMR_VERSAO

If CMR->CMR_EVENTO == "A"
	cIndRet := "2"
	cNrRec  := CMR->CMR_PROTPN
Else
	cIndRet := "1"
EndIf

cIndApu := CMR->CMR_INDAPU

If CMR->CMR_INDAPU == '1'	 
	aAdd(aMensal, CMR->CMR_INDAPU)
	If Len(Alltrim(CMR->CMR_PERAPU)) <= 4
		AADD(aMensal,CMR->CMR_PERAPU)  
	Else 
		AADD(aMensal,substr(CMR->CMR_PERAPU, 1, 4) + '-' + substr(CMR->CMR_PERAPU, 5, 2) )
	EndIf
EndIf

cPerApur := CMR->CMR_PERAPU

cXml += "<infoAquisProd>"
 
CMT->( DbSetOrder(1) ) 
CMU->( DbSetOrder(1) ) 
CMV->( DbSetOrder(1) ) 
C1G->( DbSetOrder(8) ) 

cCMRKey := CMR->CMR_FILIAL + CMR->CMR_ID + CMR->CMR_VERSAO

cXml +=   "<ideEstabAdquir>"
cXml +=	    xTafTag("tpInscAdq",CMR->CMR_TPINSC)
cXml +=	    xTafTag("nrInscAdq",CMR->CMR_INSCES)
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³INICIO CMT - <tpAquis>³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If CMT->( MsSeek( xFilial("CMT") + CMR->CMR_ID + CMR->CMR_VERSAO ) )
	
	Do While !CMT->( Eof() ) .And. Alltrim(cCMRKey) == Alltrim(CMT->CMT_FILIAL + CMT->CMT_ID + CMT->CMT_VERSAO)

		cXml +=     "<tpAquis>"
		cXml +=       xTafTag("indAquis"     ,CMT->CMT_INDAQU)
		cXml +=       xTafTag("vlrTotAquis"  ,CMT->CMT_VLAQUI,PesqPict("CMT","CMT_VLAQUI"))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³INICIO CMU - <ideProdutor>³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If CMU->( MsSeek( xFilial("CMU") + CMT->CMT_ID + CMT->CMT_VERSAO + CMT->CMT_INDAQU ) )
			cCMTKey := CMT->CMT_FILIAL + CMT->CMT_ID + CMT->CMT_VERSAO + CMT->CMT_INDAQU
		
			Do While !CMU->( Eof() ) .And. Alltrim(cCMTKey) == Alltrim(CMU->CMU_FILIAL + CMU->CMU_ID + CMU->CMU_VERSAO + CMU->CMU_INDAQU)
			
				cXml +=       "<ideProdutor>"
				cXml +=         xTafTag("tpInscProd"	,CMU->CMU_TPINSC)
				cXml +=         xTafTag("nrInscProd"	,CMU->CMU_INSCPR)
				cXml +=         xTafTag("vlrBruto"		,CMU->CMU_VLBRUT,PesqPict("CMU","CMU_VLBRUT"))
				cXml +=         xTafTag("vrCPDescPR"	,CMU->CMU_VLCONT,PesqPict("CMU","CMU_VLCONT"),,,.T.)
				cXml +=         xTafTag("vrRatDescPR"	,CMU->CMU_VLGILR,PesqPict("CMU","CMU_VLGILR"),,,.T.)
				cXml +=         xTafTag("vrSenarDesc"	,CMU->CMU_VLSENA,PesqPict("CMU","CMU_VLSENA"),,,.T.)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³INICIO CMV - <nfs>³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If CMV->( MsSeek( xFilial( "CMV" ) + CMU->CMU_ID + CMU->CMU_VERSAO + CMU->CMU_INDAQU ) )
					cCMUKey := CMU->CMU_FILIAL + CMU->CMU_ID + CMU->CMU_VERSAO + CMU->CMU_INDAQU
				
					Do While !CMV->( Eof() ) .And. Alltrim(cCMUKey) == Alltrim(CMV->CMV_FILIAL + CMV->CMV_ID + CMV->CMV_VERSAO + CMV->CMV_INDAQU + CMV->CMV_INSCPR)
						
						cXml +=         "<nfs>"
						cXml +=           xTafTag("serie"         ,CMV->CMV_SERIE,,.T.)
						cXml +=           xTafTag("nrDocto"       ,CMV->CMV_NUMDOC)
						cXml +=           xTafTag("dtEmisNF"      ,CMV->CMV_DTEMIS,PesqPict("CMV","CMV_DTEMIS"))
						cXml +=           xTafTag("vlrBruto"      ,CMV->CMV_VLBRUT,PesqPict("CMV","CMV_VLBRUT"))
						cXml +=           xTafTag("vrCPDescPR"	  ,CMV->CMV_VLCONT,PesqPict("CMV","CMV_VLCONT"),,,.T.)
						cXml +=           xTafTag("vrRatDescPR"   ,CMV->CMV_VLGILR,PesqPict("CMV","CMV_VLGILR"),,,.T.)
						cXml +=           xTafTag("vrSenarDesc"   ,CMV->CMV_VLSENA,PesqPict("CMV","CMV_VLSENA"),,,.T.)
						cXml +=         "</nfs>"
						
						CMV->( DbSkip() )								
					EndDo
				EndIf
				//ÚÄÄÄÄÄÄÄ¿
				//³FIM CMV³
				//ÀÄÄÄÄÄÄÄÙ

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³INICIO T1Z - <Processo Judicial>³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If T1Z->( MsSeek( xFilial( "T1Z" ) + CMU->CMU_ID + CMU->CMU_VERSAO + CMU->CMU_INDAQU + CMU->CMU_INSCPR ) )
					cCMUKey := CMU->CMU_FILIAL + CMU->CMU_ID + CMU->CMU_VERSAO + CMU->CMU_INDAQU + CMU->CMU_INSCPR
				
					Do While !T1Z->( Eof() ) .And. Alltrim(cCMUKey) == Alltrim(T1Z->T1Z_FILIAL + T1Z->T1Z_ID + T1Z->T1Z_VERSAO + T1Z->T1Z_INDAQU + T1Z->T1Z_INSCPR)
						
						cXml +=         "<infoProcJud>"
						cXml +=           xTafTag("nrProcJud" 		,POSICIONE("C1G",3, xFilial("C1G")+T1Z->T1Z_IDPROC,"C1G_NUMPRO"))

						cCodSusp    := Posicione("T5L",1,xFilial("T5L")+T1Z->T1Z_IDSUSP,"T5L_CODSUS")
				        If !Empty(cCodSusp) 
				       		cXml += xTafTag("codSusp", Alltrim(cCodSusp)) 
				       	EndIf
				       
						cXml +=           xTafTag("vrCPNRet"		,T1Z->T1Z_VLRPRV,PesqPict("T1Z","T1Z_VLRPRV"))
						cXml +=           xTafTag("vrRatNRet"		,T1Z->T1Z_VLRRAT,PesqPict("T1Z","T1Z_VLRRAT"))
						cXml +=           xTafTag("vrSenarNRet"		,T1Z->T1Z_VLRSEN,PesqPict("T1Z","T1Z_VLRSEN"))										
						cXml +=         "</infoProcJud>"
						
						T1Z->( DbSkip() )								
					EndDo

				EndIf
				//ÚÄÄÄÄÄÄÄ¿
				//³FIM T1Z³
				//ÀÄÄÄÄÄÄÄÙ
				cXml += "</ideProdutor>"
				CMU->( DbSkip() )
			EndDo
		
		EndIf
		//ÚÄÄÄÄÄÄÄ¿
		//³FIM CMU³
		//ÀÄÄÄÄÄÄÄÙ
	
		cXml += "</tpAquis>"
		CMT->( DbSkip() )
	EndDo
	
EndIf
//ÚÄÄÄÄÄÄÄ¿
//³FIM CMT³
//ÀÄÄÄÄÄÄÄÙ

cXml += 	"</ideEstabAdquir>"	
cXml += "</infoAquisProd>"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml( cXml, "CMR", cLayout, cReg, aMensal)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml( cXml, cLayout )
EndIf

Return cXml

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF272Vld
Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos 
caso seja necessario gerar um XML (Layout S-1250)

@param cAlias, character, Alias corrente (Parametro padrao MVC)
@param nRecno, numeric,   Recno corrente (Parametro padrao MVC)
@param nOpc,   numeric,   Opcao selecionada (Parametro padrao MVC)
@param lJob,   logic,     Informa se foi chamado por Job

@return logic, Sempre .T.

@author Daniel Magalhaes
@since 22/10/2013
@version MP11.8, MP12
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function TAF272Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos  	 as array
Local aLogErro 	 as array
Local aDadosUtil as array

Local cStatus  	 as char

Local cChave     as char
Local cCMRKey    as char
Local cCMTKey    as char
Local cCMUKey    as char
Local cCMVKey    as char
Local cDtPerApur as char

Local nTotVlBrut as numeric
Local nSumVlBrut as numeric

Local nAnoApu  	 as numeric
Local nMesApu    as numeric
Local dDtIni     as date
Local dDtFim     as date
Local lValida  	 as logical

Default lJob := .F. 


aCampos  	 := {} 
aLogErro 	 := {} 
aDadosUtil 	 := {}
cStatus      := ""
cChave       := ""
cCMRKey      := ""
cCMTKey      := ""
cCMUKey      := ""
cCMVKey      := ""
cDtPerApur   := ""
nTotVlBrut 	 := 0
nSumVlBrut   := 0
nAnoApu      := 0
nMesApu      := 0
dDtIni       := Date() 
dDtFim	     := Date() 
lValida      := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CMR->( Recno() )

lValida := ( CMR->CMR_STATUS $ ( " |1" ) )

If lValida

	// ----------------------------------------------------------
	// 				REGRA_EXISTE_INFO_EMPREGADOR 
	// ----------------------------------------------------------
	If !Empty(CMR->CMR_PERAPU)
		If Len(Alltrim(CMR->CMR_PERAPU)) == 6 //CONSIDERAR MES/ANO
			cDtPerApur	 :=  Substr(CMR->CMR_PERAPU,5,2) + Substr(CMR->CMR_PERAPU,1,4)
			 		
		ElseIf Len(Alltrim(CMR->CMR_PERAPU)) == 4 //CONSIDERAR ANO
			cDtPerApur	 := Substr(cDtIniC1E,1,2) + Alltrim(CMR->CMR_PERAPU) // PEGA O MESMO MES DT INICIO DO COMPLEM. EMPRESA
		EndIf		
	EndIf
	
	aCampos := {}
	aAdd(aCampos, {xFunDtPer(cDtPerApur,.T.), , CMR->CMR_FILIAL}) 
    xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aCampos, "CMR")
	
	aCampos := {}
	AADD(aCampos,{"S1250"}) 
	xVldRegra("CMR","REGRA_EVE_FOPAG_INFO_COMPAT_CLASSTRIB",@aLogErro,aCampos, "CMR") 

	/*** Inicio CMR - <infEvento> ***/

	//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
	//INICIO CMR - <infEvento>

	//indApuracao
	//-----------
	//Indicativo de periodo de apuracao:
	//1 - Mensal.
	//Valores Válidos: 1
	If Empty(CMR->CMR_INDAPU)
		AADD(aLogErro,{"CMR_INDAPU","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	ElseIf !( CMR->CMR_INDAPU $ ("1") )
		AADD(aLogErro,{"CMR_INDAPU","000006","CMR", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
	EndIf

	//perApuracao
	//-----------
	//Informar o mês/ano (formato AAAA-MM) de referência das informações.
	//Validação: Deve ser um mês/ano válido, igual ou posterior a implementação do eSocial.
	If Empty(CMR->CMR_PERAPU)	
		AADD(aLogErro,{"CMR_PERAPU","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
	Else
		If CMR->CMR_INDAPU == "1"
			If SubStr(CMR->CMR_PERAPU,5,2) < "01" .Or. SubStr(CMR->CMR_PERAPU,5,2) > "12" .Or. Len(AllTrim(CMR->CMR_PERAPU)) <> 6 //Formato MMAAAA
				AADD(aLogErro,{"CMR_PERAPU","STR0805","CMR", nRecno }) //STR0805 - "Deve ser um mês/ano válido e estar no formato AAAA-MM (Ano-Mês)."
			EndIf
		EndIf
	EndIf
	
	//tpInscAdq
	//-----------
	//Preencher com [1] (CNPJ) ou [2] (CPF)
	//Validacao: Se {indAquis} informado no registro superior
	//correspondente for igual a [1,2], {tpInscAdq} deve ser igual a
	//[2]. Se {indAquis} informado for igual a [3], {tpInscAdq}
	//deve ser igual a [1]
	If Empty(CMR->CMR_TPINSC)
		AADD(aLogErro,{"CMR_TPINSC","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
	ElseIf !( CMR->CMR_TPINSC $ ("1|3|") )
		AADD(aLogErro,{"CMR_TPINSC","000006","CMR", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
	EndIf

	//FIM CMR
	//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
	//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
	//INICIO CMT - <tpAquis>
	CMT->( DBSetOrder(1) )
		
	cCMRKey := CMR->CMR_ID + CMR->CMR_VERSAO 
		
	If CMT->( MsSeek( xFilial("CMT") + cCMRKey ) )

		Do While !CMT->( Eof() ) .And. cCMRKey == CMT->CMT_ID + CMT->CMT_VERSAO

	    	//tpAquis
			//-------------				
			If Empty(CMT->CMT_INDAQU)
				AADD(aLogErro,{"CMT_INDAQU","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
			Else
				If !( CMT->CMT_INDAQU $ ("1|2|3|") )
					AADD(aLogErro,{"CMT_INDAQU","000006","CMR", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
				EndIf
			EndIf
						
			If Empty(CMT->CMT_VLAQUI)
				AADD(aLogErro,{"CMT_VLAQUI","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
			EndIf
			
			
			//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&		
			//INICIO CMU - <ideProdutor>
			CMU->( DBSetOrder(1) )	
			cCMTKey := CMT->CMT_ID + CMT->CMT_VERSAO + CMT->CMT_INDAQU	
			
			If CMU->( MsSeek( xFilial("CMU") + cCMTKey ) )	
			
				nTotVlBrut := 0
					
				Do While !CMU->( Eof() ) .And. cCMTKey == CMU->CMU_ID + CMU->CMU_VERSAO + CMU->CMU_INDAQU
					
					//tpInscProd
					//-----------
					//Preencher com [1] (CNPJ) ou [2] (CPF)
					//Validacao: Se {indAquis} informado no registro superior
					//correspondente for igual a [1,2], {tpInscProd} deve ser igual a
					//[2]. Se {indAquis} informado for igual a [3], {tpInscProd}
					//deve ser igual a [1]
					If Empty(CMU->CMU_TPINSC)
						AADD(aLogErro,{"CMU_TPINSC","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
					Else
						if !( CMU->CMU_TPINSC $ ("1|2|") )
							AADD(aLogErro,{"CMU_TPINSC","000006","CMR", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
						EndIf
						
						If CMT->CMT_INDAQU $ ("1|2|")
							if !( CMU->CMU_TPINSC == '2') 
								AADD(aLogErro,{"CMU_TPINSC","000930","CMR", nRecno }) // STR0930 - "Conteúdo do campo não condiz. Se a Indicativo da Aquisição for igual a 1 ou 2, o Tipo do Produto deve ser 2." 
							EndIf
						Elseif CMT->CMT_INDAQU == '3'
							if !( CMU->CMU_TPINSC == "1" )
								AADD(aLogErro,{"CMU_TPINSC","000931","CMR", nRecno }) // STR0931 - "Conteúdo do campo não condiz. Se a Indicativo da Aquisição for igual a 3, o Tipo do Produto deve ser 1." 
							EndIf
						EndIf							
					EndIf
					
					If Empty(CMU->CMU_INSCPR)
						AADD(aLogErro,{"CMU_INSCPR","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
					Else
						If !XVldTNrIns( CMU->CMU_TPINSC, CMU->CMU_INSCPR, .T. )
							aAdd( aLogErro, { "CMU_INSCPR", "000739", "CMR", nRecno } ) //STR0739 - "Se o 'Tipo de inscrição' for igual a '1-CNPJ', deve ser um número de CNPJ válido, caso o 'Tipo de inscrição' for igual a '2-CPF', deve ser um CPF válido."                                                                                                                                                                                                                                                                                                                                                         
						EndIf
					EndIf
					
					If Empty(CMU->CMU_VLBRUT)
						AADD(aLogErro,{"CMU_VLBRUT","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
					EndIf

					If Empty(CMU->CMU_VLCONT)
						AADD(aLogErro,{"CMU_VLCONT","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
					EndIf

					If Empty(CMU->CMU_VLGILR)
						AADD(aLogErro,{"CMU_VLGILR","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
					EndIf

					If Empty(CMU->CMU_VLSENA)
						AADD(aLogErro,{"CMU_VLSENA","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
					EndIf

					//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&					
					//INICIO CMV - <nfs>
					CMV->( DBSetOrder(1) )						
					cCMUKey := CMU->CMU_ID + CMU->CMU_VERSAO + CMU->CMU_INDAQU + CMU->CMU_INSCPR
								
					If CMV->( MsSeek( xFilial("CMV") + cCMUKey ) )
						
						nSumVlBrut := 0

						Do While !CMV->( Eof() ) .And. cCMUKey == CMV->CMV_ID + CMV->CMV_VERSAO + CMV->CMV_INDAQU + CMV->CMV_INSCPR
							

							//nrDocto
							//--------
							//Numero da Nota Fiscal/Fatura
							If Empty(CMV->CMV_NUMDOC)
								AADD(aLogErro,{"CMV_NUMDOC","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
							EndIf
								
							//dtEmisNF
							//-----------
							//Data de Emissao da Nota Fiscal/Fatura
							//Validaca: O mes/ano da emissao da nota fiscal deve ser igual
							//ao mes/ano indicado no registro de abertura do arquivo.
							If Empty(CMV->CMV_DTEMIS)
								AADD(aLogErro,{"CMV_DTEMIS","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 							
							Else			
								//Folha de pagamento mensal: Formato MMAAAA
								If CMR->CMR_INDAPU == "1"
									//Encontro o Ano e o Mes do periodo e converto para numerico
									nAnoApu := Val( SubStr(CMR->CMR_PERAPU,0,4) )
									nMesApu := Val( SubStr(CMR->CMR_PERAPU,5,2) )
								
									If nAnoApu <> Year(CMV->CMV_DTEMIS) .Or. nMesApu <> Month(CMV->CMV_DTEMIS)
										AADD(aLogErro,{"CMV_DTEMIS","001032","CMR", nRecno }) //STR1032 - "O mês/ano da emissão da nota fiscal deve ser igual ao mês/ano indicado no registro de abertura do arquivo." 
									EndIf
										
								//Folhe de decimo terceiro salario: Formato AAAA
								Else
									nAnoApu := Val( Alltrim(CMR->CMR_PERAPU) )
									If nAnoApu <> Year(CMV->CMV_DTEMIS)
										AADD(aLogErro,{"CMV_DTEMIS","001033","CMR", nRecno  }) //STR1033 - "O ano da emissão da nota fiscal deve ser igual ao ano indicado no registro de abertura do arquivo." 
									EndIf											
								EndIf
							EndIf

							//vlrBruto
							//--------
							//Preencher com o valor bruto da(s) nota(s) fiscal(is)
							If Empty(CMV->CMV_VLBRUT)
								AADD(aLogErro,{"CMV_VLBRUT","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 									
							Else	
								nSumVlBrut += CMV->CMV_VLBRUT
							EndIf

							CMV->( DbSkip() )
						EndDo
					EndIf
					//FIM CMV
					//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&					
					
					//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&						
					//INICIO T1Z - <Processo Judicial>
					T1Z->( DBSetOrder(1) )										
					If T1Z->( MsSeek( xFilial("T1Z") + cCMUKey ) )
						Do While !T1Z->( Eof() ) .And. cCMUKey == T1Z->T1Z_ID + T1Z->T1Z_VERSAO + T1Z->T1Z_INDAQU + T1Z->T1Z_INSCPR
							
							
							If Empty(T1Z->T1Z_IDPROC)
								AADD(aLogErro,{"T1Z_IDPROC","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
							Else						
								C1G->( DBSetOrder(8) )	
								If C1G->( MsSeek( xFilial("C1G") + T1Z->T1Z_IDPROC + '1' ) )
								
									T5L->( DBSetOrder(1) )	
									If !T5L->( MsSeek( xFilial("T5L") + C1G->(C1G_ID+C1G_VERSAO)+T1Z->T1Z_IDSUSP ) )							
										AADD(aLogErro,{"T1Z_CODSUS","000926","T1Z", nRecno }) //STR0926 - "A informação prestada deve estar de acordo com o que foi informado no evento S-1070."
									EndIf
								EndIf
							EndIf
							
							If Empty(T1Z->T1Z_VLRPRV)
								AADD(aLogErro,{"T1Z_VLRPRV","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 									
							EndIf
							
							If Empty(T1Z->T1Z_VLRRAT)
								AADD(aLogErro,{"T1Z_VLRRAT","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 									
							EndIf
							
							If Empty(T1Z->T1Z_VLRSEN)
								AADD(aLogErro,{"T1Z_VLRSEN","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 									
							EndIf
							
							T1Z->( DbSkip() )	
						EndDo
					EndIf
					//FIM T1z
					//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&					
					
					//vlrBruto
					//--------
					//Validacao: Deve ser maior que zero. Se houver detalhamento
					//das notas fiscais, o valor deve corresponder a soma do campo
					//{vlrBruto} dos registros vinculados.
					nTotVlBrut += CMU->CMU_VLBRUT
										
						
					CMU->( DbSkip() )
					EndDo
				EndIf
				//FIM CMU
				//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&					
				
				//vlrTotAquis
				//-----------------
				//Valor total da aquisicao correspondente ao indicativo informado
				//Validacao: Deve corresponder a soma de {vlrBruto} dos
				//registros vinculados
				If ( CMT->CMT_VLAQUI <> nTotVlBrut ) .Or. Empty(CMT->CMT_VLAQUI)
					AADD(aLogErro,{"CMT_VLAQUI","000316","CMR", nRecno }) //STR0316 - "Deve corresponder a soma de {vlrBruto} dos registros vinculados."
				EndIf
			
			CMT->( DbSkip() )
		EndDo
	EndIf
	//FIM CMT
	//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&											
		
	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("CMR",.F.)
		CMR->CMR_STATUS := cStatus
		CMR->( MsUnlock() )
	EndIf
Else
	AADD(aLogErro,{"CMR","000305","CMR",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF272Grv    
Funcao de gravacao para atender o registro S-1250 (Outras Informacoes - Aquisicao de Producao)

@param cLayout, character, Nome do Layout que esta sendo enviado
@param nOpc,    numeric,   Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
@param cFilEv,  character, Filial do ERP para onde as informacoes deverao ser importadas
@param oDados,  object,    Objeto com as informacoes a serem manutenidas ( Outras Integracoes )

@return aRet, aRet[1] - lRet: Variavel que indica se a importacao foi realizada. aRet[2] - aIncons: Array com as inconsistencias encontradas durante a importacao.

@author Daniel Magalhaes
@since 22/10/2013
@version MP11.8, MP12
/*/
//-------------------------------------------------------------------
Function TAF272Grv( cLayout, nOpc, cFilEv, oXML, cOwner )

Local oModel     	as object

Local cInfEvento 	as char
Local cCmpsNoUpd 	as char
Local cCMRPath 		as char
Local cCMTPath   	as char
Local cCMUPath   	as char
Local cCMVPath   	as char
Local cT1ZPath   	as char
Local cChave     	as char
Local cInconMsg  	as char
Local cCodEvent  	as char
Local cIdProc		as char
Local cPeriodo		as char

Local nCMR 			as numeric
Local nCMT 			as numeric
Local nCMU 			as numeric
Local nCMV 			as numeric
Local nT1Z 			as numeric
Local nGetId 	 	as numeric
Local nJ     	 	as numeric
Local nSeqErrGrv	as numeric
Local nlI        	as numeric

Local aIncons    	as array
Local aRules     	as array
Local aChave     	as array

Local lRet       	as logical
  
Private lVldModel	as logical
Private oDados   	as object

Default cLayout  := ""
Default nOpc     := 1
Default cFilEv   := ""
Default oXML     := Nil
Default cOwner   := ""

oModel       	:= Nil

cInfEvento   	:= "/eSocial/evtAqProd/infoAquisProd/"
cCmpsNoUpd   	:= "|CMR_FILIAL|CMR_ID|CMR_VERSAO|CMR_VERANT|CMR_PROTUL|CMR_PROTPN|CMR_EVENTO|CMR_STATUS|CMR_ATIVO|"
cCMRPath 	 	:= ""
cCMTPath     	:= ""
cCMUPath     	:= ""
cCMVPath     	:= ""
cT1ZPath     	:= ""
cChave       	:= ""
cInconMsg    	:= ""
cIdProc			:= ""
cCodEvent  		:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

nCMR 		 	:= 0
nCMT 		 	:= 0
nCMU 		 	:= 0
nCMV 		 	:= 0
nT1Z 		 	:= 0
nGetId 	  		:= 0
nJ     	 		:= 0
nSeqErrGrv   	:= 0
nlI          	:= 0

aIncons      	:= {}
aRules       	:= {}
aChave       	:= {}

lRet         	:= .F.
  
lVldModel    	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
oDados       	:= Nil

oDados			:= oXML
cPeriodo		:= FTafGetVal( "/eSocial/evtAqProd/ideEvento/perApur", "C", .F., @aIncons, .F. )
  
Aadd( aChave, {"C", "CMR_INDAPU", FTafGetVal( "/eSocial/evtAqProd/ideEvento/indApuracao", "C", .F., @aIncons, .F. )  , .T.} ) 
cChave += Padr( aChave[ 1, 3 ], Tamsx3( aChave[ 1, 2 ])[1])

If At("-", cPeriodo) > 0
	Aadd( aChave, {"C", "CMR_PERAPU", StrTran(cPeriodo, "-", "" ),.T.} )
	cChave += Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1])	
Else
	Aadd( aChave, {"C", "CMR_PERAPU", cPeriodo  , .T.} ) 
	cChave += Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1])		
EndIf

Aadd( aChave, {"C", "CMR_TPINSC", FTafGetVal( "/eSocial/evtAqProd/infoAquisProd/ideEstabAdquir/tpInscAdq", "C", .F., @aIncons, .F. )  , .T.} ) 
cChave += Padr( aChave[ 3, 3 ], Tamsx3( aChave[ 3, 2 ])[1])

Aadd( aChave, {"C", "CMR_INSCES", FTafGetVal( "/eSocial/evtAqProd/infoAquisProd/ideEstabAdquir/nrInscAdq", "C", .F., @aIncons, .F. )  , .T.} ) 
cChave += Padr( aChave[ 4, 3 ], Tamsx3( aChave[ 4, 2 ])[1])

//Verifica se o evento ja existe na base
("CMR")->( DbSetOrder( 3 ) )
If ("CMR")->( MsSeek( xFilial("CMR") + cChave + '1' ) )
	nOpc := 4
EndIf

Begin Transaction
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrego array com os campos De/Para de gravacao das informacoes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRules 	:= TAF272Rul( cCodEvent, cOwner )								                       
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao para validar se a operacao desejada pode ser realizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FTafVldOpe( 'CMR', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA272', cCmpsNoUpd , , , , )		    	      				     		    	      	    		    		    		    		    																					
							
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5 
		
		   	oModel:LoadValue( "MODEL_CMR", "CMR_FILIAL", CMR->CMR_FILIAL )
            			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nlI := 1 To Len( aRules )
			 	oModel:LoadValue( "MODEL_CMR", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
			Next			        									        										
			
			//#################################################
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³INICIO CMT - <tpAquis>³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//Quando se trata de uma alteracao, deleto todas as linhas do Grid
		   	If nOpc == 4
				For nCMT := 1 to oModel:GetModel( "MODEL_CMT" ):Length()
					oModel:GetModel( "MODEL_CMT" ):GoLine(nCMT)
					oModel:GetModel( "MODEL_CMT" ):DeleteLine()
				Next nCMT
		 	EndIf
			
			nCMT := 1
			cCMTPath := cInfEvento + "ideEstabAdquir/tpAquis[" + cValToChar(nCMT) + "]"			
			While oDados:XPathHasNode( cCMTPath )

				If nOpc == 4 .Or. nCMT > 1
					// Informa que a linha está válida para que seja incluída uma nova linha
					oModel:GetModel( "MODEL_CMT" ):LVALID := .T.
					// Inclui uma linha a cada volta do laço
					oModel:GetModel( "MODEL_CMT" ):AddLine()
				EndIf
					
				// Grava dados no model				
				If oDados:XPathHasNode(cCMTPath + "/indAquis")
					oModel:LoadValue( "MODEL_CMT", "CMT_INDAQU", FTafGetVal( cCMTPath + "/indAquis"     , "C", .F., @aIncons, .T. ) )
				EndIf
				
				If oDados:XPathHasNode(cCMTPath + "/vlrTotAquis")
					oModel:LoadValue( "MODEL_CMT", "CMT_VLAQUI", FTafGetVal( cCMTPath + "/vlrTotAquis"	 , "N", .F., @aIncons, .T. ) )
				EndIf
				
				//#################################################	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³INICIO CMU - <ideProdutor>³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//Quando se trata de uma alteracao, deleto todas as linhas do Grid
			   	If nOpc == 4
					For nCMU := 1 to oModel:GetModel( "MODEL_CMU" ):Length()
						oModel:GetModel( "MODEL_CMU" ):GoLine(nCMU)
						oModel:GetModel( "MODEL_CMU" ):DeleteLine()
					Next nCMU
			 	EndIf
				
				nCMU := 1
				cCMUPath := cCMTPath + "/ideProdutor[" + cValToChar(nCMU) + "]"														
				While oDados:XPathHasNode( cCMUPath )
	
					If nOpc == 4 .Or. nCMU > 1
						// Informa que a linha está válida para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_CMU" ):LVALID := .T. 
						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_CMU" ):AddLine()
					EndIf
	
					// Grava dados no model
					If oDados:XPathHasNode(cCMUPath + "/tpInscProd")
						oModel:LoadValue( "MODEL_CMU", "CMU_TPINSC", FTafGetVal( cCMUPath + "/tpInscProd"     , "C", .F., @aIncons, .T. ) )
					EndIf
					
					If oDados:XPathHasNode(cCMUPath + "/nrInscProd")
						oModel:LoadValue( "MODEL_CMU", "CMU_INSCPR", FTafGetVal( cCMUPath + "/nrInscProd"     , "C", .F., @aIncons, .T. ) )
					EndIf
					
					If oDados:XPathHasNode(cCMUPath + "/vlrBruto")
						oModel:LoadValue( "MODEL_CMU", "CMU_VLBRUT", FTafGetVal( cCMUPath + "/vlrBruto"       , "N", .F., @aIncons, .T. ) )
					EndIf
					
					If oDados:XPathHasNode(cCMUPath + "/vrCPDescPR")
						oModel:LoadValue( "MODEL_CMU", "CMU_VLCONT", FTafGetVal( cCMUPath + "/vrCPDescPR"	  , "N", .F., @aIncons, .T. ) )
					EndIf
					
					If oDados:XPathHasNode(cCMUPath + "/vrRatDescPR")
						oModel:LoadValue( "MODEL_CMU", "CMU_VLGILR", FTafGetVal( cCMUPath + "/vrRatDescPR" 	  , "N", .F., @aIncons, .T. ) )
					EndIf
					
					If oDados:XPathHasNode(cCMUPath + "/vrSenarDesc")
						oModel:LoadValue( "MODEL_CMU", "CMU_VLSENA", FTafGetVal( cCMUPath + "/vrSenarDesc"    , "N", .F., @aIncons, .T. ) )
			   		EndIf
			   		
					
					//#################################################	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³INICIO CMV - <nfs>³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
					//Quando se trata de uma alteracao, deleto todas as linhas do Grid
				   	If nOpc == 4
						For nCMV := 1 to oModel:GetModel( "MODEL_CMV" ):Length()
							oModel:GetModel( "MODEL_CMV" ):GoLine(nCMV)
							oModel:GetModel( "MODEL_CMV" ):DeleteLine()
						Next nCMV
				 	EndIf

					nCMV := 1					
					cCMVPath := cCMUPath + "/nfs[" + cValToChar(nCMV) + "]"								
					While oDados:XPathHasNode( cCMVPath )
					
						If nOpc == 4 .Or. nCMV > 1
							// Informa que a linha está válida para que seja incluída uma nova linha
							oModel:GetModel( "MODEL_CMV" ):LVALID := .T. 
							// Inclui uma linha a cada volta do laço
							oModel:GetModel( "MODEL_CMV" ):AddLine()
						EndIf
					
						// Grava dados no model						
						If oDados:XPathHasNode(cCMVPath + "/serie")
							oModel:LoadValue( "MODEL_CMV", "CMV_SERIE ", FTafGetVal( cCMVPath + "/serie"           	, "C", .F., @aIncons, .T. ) )
						EndIf
						If oDados:XPathHasNode(cCMVPath + "/nrDocto")
							oModel:LoadValue( "MODEL_CMV", "CMV_NUMDOC", FTafGetVal( cCMVPath + "/nrDocto"        	, "C", .F., @aIncons, .T. ) )
						EndIf
						If oDados:XPathHasNode(cCMVPath + "/dtEmisNF")
							oModel:LoadValue( "MODEL_CMV", "CMV_DTEMIS", FTafGetVal( cCMVPath + "/dtEmisNF"     	, "D", .F., @aIncons, .T. ) )
						EndIf
						If oDados:XPathHasNode(cCMVPath + "/vlrBruto")
							oModel:LoadValue( "MODEL_CMV", "CMV_VLBRUT", FTafGetVal( cCMVPath + "/vlrBruto"     	, "N", .F., @aIncons, .T. ) )
						EndIf
						If oDados:XPathHasNode(cCMVPath + "/vrCPDescPR")
							oModel:LoadValue( "MODEL_CMV", "CMV_VLCONT", FTafGetVal( cCMVPath + "/vrCPDescPR"		, "N", .F., @aIncons, .T. ) )
						EndIf
						If oDados:XPathHasNode(cCMVPath + "/vrRatDescPR")
							oModel:LoadValue( "MODEL_CMV", "CMV_VLGILR", FTafGetVal( cCMVPath + "/vrRatDescPR"		, "N", .F., @aIncons, .T. ) )
						EndIf
						If oDados:XPathHasNode(cCMVPath + "/vrSenarDesc")
							oModel:LoadValue( "MODEL_CMV", "CMV_VLSENA", FTafGetVal( cCMVPath + "/vrSenarDesc"  	, "N", .F., @aIncons, .T. ) )
						EndIf
								
						nCMV++
						cCMVPath := cCMUPath + "/nfs[" + cValToChar(nCMV) + "]"
					EndDo
								
					//#################################################	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³INICIO T1Z - <infoProcJud>³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
					//Quando se trata de uma alteracao, deleto todas as linhas do Grid
				   	If nOpc == 4
						For nT1Z := 1 to oModel:GetModel( "MODEL_T1Z" ):Length()
							oModel:GetModel( "MODEL_T1Z" ):GoLine(nT1Z)
							oModel:GetModel( "MODEL_T1Z" ):DeleteLine()
						Next nT1Z
				 	EndIf
						
					nT1Z := 1				
					cT1ZPath := cCMUPath + "/infoProcJud[" + cValToChar(nT1Z) + "]"	
					While oDados:XPathHasNode( cT1ZPath )
		
						If nOpc == 4 .Or. nT1Z > 1
							// Informa que a linha está válida para que seja incluída uma nova linha
							oModel:GetModel( "MODEL_T1Z" ):LVALID := .T. 
							// Inclui uma linha a cada volta do laço
							oModel:GetModel( "MODEL_T1Z" ):AddLine()
						EndIf
													
						// Grava dados no model						
						If oDados:XPathHasNode(cT1ZPath + "/nrProcJud")
							cIdProc := FGetIdInt( "", "nrProcJud",,  cT1ZPath + "/nrProcJud",,,@cInconMsg, @nSeqErrGrv)
							oModel:LoadValue( "MODEL_T1Z", "T1Z_IDPROC", cIdProc)
						EndIf
						If oDados:XPathHasNode(cT1ZPath + "/codSusp")
							oModel:LoadValue( "MODEL_T1Z", "T1Z_IDSUSP", FGetIdInt( "codSusp","",FTafGetVal(cT1ZPath + "/codSusp", "C", .F., @aIncons, .F., '', '' ), cIdProc, .F.,, @cInconMsg, @nSeqErrGrv ) )					
						EndIf
						If oDados:XPathHasNode(cT1ZPath + "/vrCPNRet")
							oModel:LoadValue( "MODEL_T1Z", "T1Z_VLRPRV", FTafGetVal( cT1ZPath + "/vrCPNRet"          , "N", .F., @aIncons, .T. ) )
						EndIf
						If oDados:XPathHasNode(cT1ZPath + "/vrRatNRet")
							oModel:LoadValue( "MODEL_T1Z", "T1Z_VLRRAT", FTafGetVal( cT1ZPath + "/vrRatNRet"         , "N", .F., @aIncons, .T. ) )
						EndIf
						If oDados:XPathHasNode(cT1ZPath + "/vrSenarNRet")
							oModel:LoadValue( "MODEL_T1Z", "T1Z_VLRSEN", FTafGetVal( cT1ZPath + "/vrSenarNRet"     	 , "N", .F., @aIncons, .T. ) )
						EndIf
								
						nT1Z++
						cT1ZPath := cCMUPath + "/infoProcJud[" + cValToChar(nT1Z) + "]"	
					EndDo
					
					nCMU++ 
					cCMUPath := cCMTPath + "/ideProdutor[" + cValToChar(nCMU) + "]"
				EndDo
				
				nCMT++
				cCMTPath := cInfEvento + "ideEstabAdquir/tpAquis[" + cValToChar(nCMT) + "]" 	
			EndDo	
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 ) 
aRules := Nil

aSize( aChave, 0 ) 
aChave := Nil

Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF274Rul           
Regras para gravacao das informacoes do registro S-1400 do E-Social

@Return	
aRull  - Regras para a gravacao das informacoes

@author Anderson Costa
@since 27/09/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF272Rul( cCodEvent, cOwner )
                                 
Local aRull    	as array
Local cPeriodo	as char

Default cCodEvent	:= ""
Default cOwner	:= ""

aRull		:= {}
cPeriodo 	:= ""

//**********************************
//eSocial/evtComProd/ideEvento/
//**********************************	
If TafXNode( oDados, cCodEvent, cOwner, ( "/eSocial/evtAqProd/ideEvento/indApuracao" ) )	
	Aadd( aRull, { "CMR_INDAPU", "/eSocial/evtAqProd/ideEvento/indApuracao", "C", .F. } )		//indApuracao	
EndIf

If TafXNode( oDados, cCodEvent, cOwner, ( "/eSocial/evtAqProd/ideEvento/perApur" ) )
	cPeriodo := FTafGetVal("/eSocial/evtAqProd/ideEvento/perApur", "C", .F.,, .F. )
	If At("-", cPeriodo) > 0
		Aadd( aRull, {"CMR_PERAPU", StrTran(cPeriodo, "-", "" ) ,"C",.T.} )	
	Else
		Aadd( aRull, {"CMR_PERAPU", cPeriodo ,"C", .T.} )		
	EndIf
EndIf

If TafXNode( oDados, cCodEvent, cOwner, ( "/eSocial/evtAqProd/infoAquisProd/ideEstabAdquir/tpInscAdq" ) )
	Aadd( aRull, { "CMR_TPINSC", "/eSocial/evtAqProd/infoAquisProd/ideEstabAdquir/tpInscAdq", "C", .F. } )	//nrInscEstabRural
EndIf

If TafXNode( oDados, cCodEvent, cOwner, ( "/eSocial/evtAqProd/infoAquisProd/ideEstabAdquir/tpInscAdq" ) )
	Aadd( aRull, { "CMR_INSCES", "/eSocial/evtAqProd/infoAquisProd/ideEstabAdquir/nrInscAdq", "C", .F. } )	//nrInscEstabRural
EndIF
	                      
Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que gera a exclusão do evento (S-3000)

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@author Daniel Schmidt 
@since 29/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc )

Local cVerAnt		as char
Local cProtocolo	as char
Local cVersao		as char
Local cChvRegAnt	as char
Local cEvento	 	as char
Local cId		 	as char

Local nOperation	as numeric
Local nI			as numeric
Local nlI			as numeric
Local nlY			as numeric
Local nCMU			as numeric
Local nCMV			as numeric
Local nCMT			as numeric
Local nT1Z			as numeric

Local aCampos		as array
Local aGrava		as array
Local aGravaCMU		as array
Local aGravaCMT		as array
Local aGravaCMR		as array
Local aGravaCMV 	as array
Local aGravaT1Z		as array

Local oModelCMR 	as object
Local oModelCMT 	as object
Local oModelCMU 	as object
Local oModelCMV 	as object
Local oModelT1Z 	as object

cVerAnt		:= ""
cProtocolo	:= ""
cVersao		:= ""
cChvRegAnt	:= ""
cEvento		:= ""
cId		 	:= ""

nOperation	:= oModel:GetOperation()
nI			:= 0
nlI			:= 0
nlY			:= 0
nCMU		:= 0
nCMV		:= 0
nCMT		:= 0
nT1Z		:= 0

aCampos		:= {}
aGrava		:= {}
aGravaCMU	:= {}
aGravaCMT	:= {}
aGravaCMR	:= {}
aGravaCMV 	:= {}
aGravaT1Z	:= {}

oModelCMR 	:= Nil
oModelCMT	:= Nil
oModelCMU	:= Nil
oModelCMV 	:= Nil
oModelT1Z 	:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	//Posiciona o item
	("CMR")->( DBGoTo( nRecno ) )
					
	oModelCMR := oModel:GetModel( 'MODEL_CMR' )       
	oModelCMT := oModel:GetModel( 'MODEL_CMT' )     
	oModelCMU := oModel:GetModel( 'MODEL_CMU' )     
	oModelCMV := oModel:GetModel( 'MODEL_CMV' )
	oModelT1Z := oModel:GetModel( 'MODEL_T1Z' )
							
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt    := oModelCMR:GetValue( "CMR_VERSAO" )				
	cProtocolo := oModelCMR:GetValue( "CMR_PROTUL" )
	cEvento    := oModelCMR:GetValue( "CMR_EVENTO" )				
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu gravo as informacoes que foram carregadas       ³
	//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
	//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
	//³nao devem ser consideradas neste momento                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nlI := 1 To 1
		For nlY := 1 To Len( oModelCMR:aDataModel[ nlI ] )			
			Aadd( aGravaCMR, { oModelCMR:aDataModel[ nlI, nlY, 1 ], oModelCMR:aDataModel[ nlI, nlY, 2 ] } )									
		Next
	Next	       						
				
	For nCMT := 1 To oModel:GetModel( 'MODEL_CMT' ):Length() 
		oModel:GetModel( 'MODEL_CMT' ):GoLine(nCMT)
		
		If !oModel:GetModel( 'MODEL_CMT' ):IsDeleted()
				aAdd (aGravaCMT ,{oModelCMT:GetValue("CMT_INDAQU"),;		
								  oModelCMT:GetValue("CMT_VLAQUI")} )

			For nCMU := 1 To oModel:GetModel( 'MODEL_CMU' ):Length() 
				oModel:GetModel( 'MODEL_CMU' ):GoLine(nCMU)
				
				If !oModel:GetModel( 'MODEL_CMU' ):IsDeleted()
					 	aAdd (aGravaCMU ,{oModelCMT:GetValue("CMT_INDAQU"),;
										  oModelCMU:GetValue("CMU_TPINSC"),;		
										  oModelCMU:GetValue("CMU_INSCPR"),;
										  oModelCMU:GetValue("CMU_VLBRUT"),;
										  oModelCMU:GetValue("CMU_VLCONT"),;
										  oModelCMU:GetValue("CMU_VLGILR"),;
										  oModelCMU:GetValue("CMU_VLSENA")} )
										  
					For nCMV := 1 To oModel:GetModel( 'MODEL_CMV' ):Length() 
						oModel:GetModel( 'MODEL_CMV' ):GoLine(nCMV)
						
						If !oModel:GetModel( 'MODEL_CMV' ):IsDeleted()
							aAdd (aGravaCMV ,{oModelCMT:GetValue("CMT_INDAQU"),;
											  oModelCMU:GetValue("CMU_INSCPR"),;
											  oModelCMV:GetValue("CMV_SERIE"),;
											  oModelCMV:GetValue("CMV_NUMDOC"),;
											  oModelCMV:GetValue("CMV_DTEMIS"),;
											  oModelCMV:GetValue("CMV_VLBRUT"),;
											  oModelCMV:GetValue("CMV_VLCONT"),;
											  oModelCMV:GetValue("CMV_VLGILR"),;
											  oModelCMV:GetValue("CMV_VLSENA")} )
						EndIf
						
					Next // Fim - CMV
					//Grava T1Z
					For nT1Z := 1 To oModel:GetModel( 'MODEL_T1Z' ):Length()
						oModel:GetModel( 'MODEL_T1Z' ):Goline(nT1Z)
						
						If !oModel:GetModel( 'MODEL_T1Z' ):IsDeleted()
						aAdd (aGravaT1Z ,{	oModelCMT:GetValue("CMT_INDAQU"),;
											oModelCMU:GetValue("CMU_INSCPR"),;
											oModelT1Z:GetValue("T1Z_IDPROC"),;
											oModelT1Z:GetValue("T1Z_CODSUS"),;
										  	oModelT1Z:GetValue("T1Z_VLRPRV"),;
										  	oModelT1Z:GetValue("T1Z_VLRRAT"),;
										  	oModelT1Z:GetValue("T1Z_VLRSEN")} )
						EndIf				
					Next // Fim - T1Z								 
				EndIf
			Next // Fim - CMU
		EndIf
	Next // Fim - CMT

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seto o campo como Inativo e gravo a versao do novo registro³
	//³no registro anterior                                       ³ 
	//|                                                           |
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FAltRegAnt( 'CMR', '2' )   
	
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
	For nlI := 1 To Len( aGravaCMR )	
		oModel:LoadValue( 'MODEL_CMR', aGravaCMR[ nlI, 1 ], aGravaCMR[ nlI, 2 ] )
	Next        
	
	For nCMT := 1 To Len( aGravaCMT )
		oModel:GetModel( 'MODEL_CMT' ):LVALID	:= .T.

		If nCMT > 1
			oModel:GetModel( 'MODEL_CMT' ):AddLine()
		EndIf
		
		oModel:LoadValue( "MODEL_CMT", "CMT_INDAQU", aGravaCMT[nCMT][1] )
		oModel:LoadValue( "MODEL_CMT", "CMT_VLAQUI", aGravaCMT[nCMT][2] )				

		nCMUAdd := 1
		For nCMU := 1 To Len( aGravaCMU )
			// Grava apenas o CMU pertencente ao CMT
			If aGravaCMU[nCMU][1] == aGravaCMT[nCMT][1]
				oModel:GetModel( 'MODEL_CMU' ):LVALID	:= .T.

				If nCMUAdd > 1
					oModel:GetModel( 'MODEL_CMU' ):AddLine()
				EndIf
					oModel:LoadValue( "MODEL_CMU", "CMU_TPINSC", aGravaCMU[nCMU][2] )
					oModel:LoadValue( "MODEL_CMU", "CMU_INSCPR", aGravaCMU[nCMU][3] )
					oModel:LoadValue( "MODEL_CMU", "CMU_VLBRUT", aGravaCMU[nCMU][4] )
					oModel:LoadValue( "MODEL_CMU", "CMU_VLCONT", aGravaCMU[nCMU][5] )
					oModel:LoadValue( "MODEL_CMU", "CMU_VLGILR", aGravaCMU[nCMU][6] )
					oModel:LoadValue( "MODEL_CMU", "CMU_VLSENA", aGravaCMU[nCMU][7] )

					nCMVAdd := 1
					For nCMV := 1 To Len( aGravaCMV )
						// Grava apenas o CMV pertencente ao CMU
						If  aGravaCMV[nCMV][1] == aGravaCMT[nCMT][1] .And. aGravaCMV[nCMV][2] == aGravaCMU[nCMU][3]
							oModel:GetModel( 'MODEL_CMV' ):LVALID	:= .T.
	
							If nCMVAdd > 1
								oModel:GetModel( 'MODEL_CMV' ):AddLine()
							EndIf
								oModel:LoadValue( "MODEL_CMV", "CMV_SERIE", aGravaCMV[nCMV][3] )
								oModel:LoadValue( "MODEL_CMV", "CMV_NUMDOC", aGravaCMV[nCMV][4] )
								oModel:LoadValue( "MODEL_CMV", "CMV_DTEMIS", aGravaCMV[nCMV][5] )
								oModel:LoadValue( "MODEL_CMV", "CMV_VLBRUT", aGravaCMV[nCMV][6] )
								oModel:LoadValue( "MODEL_CMV", "CMV_VLCONT", aGravaCMV[nCMV][7] )
								oModel:LoadValue( "MODEL_CMV", "CMV_VLGILR", aGravaCMV[nCMV][8] )
								oModel:LoadValue( "MODEL_CMV", "CMV_VLSENA", aGravaCMV[nCMV][9] )

							nCMVAdd++
						EndIf
		            Next // Fim - CMV
		            
					nT1ZAdd := 1
					For nT1Z := 1 To Len( aGravaT1Z )
						// Grava apenas o T1Z pertencente ao CMU
						If aGravaT1Z[nT1Z][1] == aGravaCMT[nCMT][1] .And. aGravaT1Z[nT1Z][2] == aGravaCMU[nCMU][3]
							oModel:GetModel( 'MODEL_T1Z' ):LVALID	:= .T.
	
							If nT1ZAdd > 1
								oModel:GetModel( 'MODEL_T1Z' ):AddLine()
							EndIf
								oModel:LoadValue( "MODEL_T1Z", "T1Z_IDPROC", aGravaT1Z[nT1Z][3] )
								oModel:LoadValue( "MODEL_T1Z", "T1Z_CODSUS", aGravaT1Z[nT1Z][4] )
								oModel:LoadValue( "MODEL_T1Z", "T1Z_VLRPRV", aGravaT1Z[nT1Z][5] )
								oModel:LoadValue( "MODEL_T1Z", "T1Z_VLRRAT", aGravaT1Z[nT1Z][6] )
								oModel:LoadValue( "MODEL_T1Z", "T1Z_VLRSEN", aGravaT1Z[nT1Z][7] )

							nT1ZAdd++
						EndIf
		            Next // Fim - T1Z

				nCMUAdd++
			EndIf
        Next // Fim - CMU
	Next // Fim - CMT
	     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao que sera gravada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVersao := xFunGetVer()		 
	                                   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
	oModel:LoadValue( 'MODEL_CMR', 'CMR_VERSAO', cVersao )  
	oModel:LoadValue( 'MODEL_CMR', 'CMR_VERANT', cVerAnt )									          				    
	oModel:LoadValue( 'MODEL_CMR', 'CMR_PROTPN', cProtocolo )									          						
	oModel:LoadValue( 'MODEL_CMR', 'CMR_PROTUL', "" )									          				
	
	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_CMR", "CMR_EVENTO", "E" )
	oModel:LoadValue( "MODEL_CMR", "CMR_ATIVO", "1" )

	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_CMR', 'CMR' )	
	EndIf
		
	FwFormCommit( oModel )
	TAFAltStat( 'CMR',"6" )

End Transaction

Return ( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} ImportDataNF
Função responsável por realizar importação de Notas Fiscais para 
Consumidor / Comerciante Rural.
Eventos : S-2150  

@author Ricardo
@since 23/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ImportDataNF(oModel)

Local oModelCMR 	as object
Local cTemp			as char
Local cArea			as char
Local cQtdRet		as char
Local cQuery		as char
Local cPerApur		as char 
Local cTpInscr		as char 
Local cInscrPr		as char 
Local nCMV			as numeric

oModelCMR	:= Nil 
cTemp		:= GetNextAlias()
cArea		:= ""
cQtdRet		:= ""
cQuery		:= ""
cPerApur	:= "" 
cTpInscr	:= ""  
cInscrPr	:= "" 
nCMV		:= 0

oModelCMR 	:= oModel:GetModel( 'MODEL_CMR' )     
cPerApur  	:= oModelCMR:GetValue("CMR_PERAPU")

If !EMPTY(cPerApur)
		
	ImportCMR(oModel,cPerApur)
	ImportCMT(oModel,cPerApur)
	ImportCMU(oModel,cPerApur)
	ImportCMV(oModel,cPerApur)
	
	MsgAlert(STR0023)//"Processo de Importação de Notas Fiscais Concluído" 
Else
	MsgAlert(STR0024)//" Informar o periodo para importação das Notas Fiscais( Per.Apuração )" 
EndIf

Return(.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} ImportCMR
Função responsável por realizar importação de Notas Fiscais para 
Consumidor / Comerciante Rural.
Eventos : S-2150 e S-2160 

@author Ricardo
@since 13/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ImportCMR(oModel)

Local aAreaSM0 as array 

aAreaSM0 := {}
aAreaSM0 := SM0->( getArea() )

If SM0->(MsSeek (cEmpAnt+cFilAnt, .T.))
	oModel:LoadValue( "MODEL_CMR", "CMR_TPINSC", "1" )
	oModel:LoadValue( "MODEL_CMR", "CMR_INSCES", SM0->M0_CGC )
EndIf

RestArea( aAreaSM0 )

Return(Nil)

//-------------------------------------------------------------------
/*/{Protheus.doc} ImportCMU
Função responsável por realizar importação de Notas Fiscais para 
Consumidor / Comerciante Rural.
Eventos : S-2150  

@author Ricardo
@since 23/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ImportCMU(oModel,cPerApur)

Local oModelCMU 	as object
Local cTemp			as char
Local cArea			as char
Local cQtdRet		as char
Local cQuery		as char
Local cTpInscr		as char 
Local cInscrPr		as char 
Local cTipoDoc		as char 
Local cNumeDoc		as char 
Local lRet			as Logical
Local nCMU			as Numeric
Local cBd			as char

Default cPerApur	:= ""

oModelCMU 			:= Nil 
cTemp				:= GetNextAlias()
cArea				:= ""
cQtdRet				:= ""
cQuery				:= ""
cTpInscr			:= ""  
cInscrPr			:= ""
cTipoDoc			:= "" 
cNumeDoc			:= "" 
cBd					:= TcGetDb()
 
oModelCMU := oModel:GetModel( 'MODEL_CMU' )     

cQuery	+=	"SELECT TAB1.C20_FILIAL, "
cQuery	+=	"       TAB1.C1H_CNPJ, "
cQuery	+=	"       TAB1.C1H_CPF, "
cQuery	+=	"       SUM(TAB1.VLTOT) AS VLTOT, "
cQuery	+=	"       SUM(TAB1.GILRAT) AS GILRAT, "
cQuery	+=	"       SUM(TAB1.SENAR) AS SENAR "
cQuery	+=	"FROM "
cQuery	+=	"  (SELECT C20.C20_FILIAL, "
cQuery	+=	"          C1H.C1H_CNPJ, "
cQuery	+=	"          C1H.C1H_CPF, "
cQuery	+=	"          SUM(C20.C20_VLDOC) AS VLTOT, "
cQuery	+=	"          SUM(C35.C35_VALOR) AS GILRAT, "
cQuery	+=	"         0 AS SENAR "
cQuery	+=	"   FROM " + RetSqlName( 'C20' ) +" C20 "
cQuery	+=	"   INNER JOIN " + RetSqlName( 'C1H' ) + " C1H ON C1H.C1H_FILIAL = '" + xFilial('C1H') + "'"
cQuery	+=	"   AND C1H.C1H_ID = C20.C20_CODPAR "
cQuery	+=	"   AND C1H.C1H_RAMO = '4' "
cQuery	+=	"   AND C1H.D_E_L_E_T_ = ' ' "
cQuery	+=	"   LEFT JOIN " + RetSqlName( 'C35' ) + " C35 ON C35.C35_FILIAL = '" + xFilial('C35') + "'"
cQuery	+=	"   AND  C20.C20_CHVNF = C35.C35_CHVNF "
cQuery	+=	"   AND (C35.C35_CODTRI = '000024') "
cQuery	+=	"   WHERE (C20.C20_FILIAL = '" + xFilial('C20') + "' ) "

If cBd $ "ORACLE|DB2"
	cQuery	+=	"     AND (SUBSTR(C20.C20_DTDOC, 1, 6) >='" + cPerApur + "') "
	cQuery	+=	"     AND (SUBSTR(C20.C20_DTDOC, 1, 6) <='" + cPerApur + "') "
Else
	cQuery	+=	"     AND (SUBSTRING(C20.C20_DTDOC, 1, 6) >='" + cPerApur + "') "
	cQuery	+=	"     AND (SUBSTRING(C20.C20_DTDOC, 1, 6) <='" + cPerApur + "') "
EndIf

cQuery	+=	"     AND (C20.D_E_L_E_T_ = ' ') "
cQuery	+=	"   GROUP BY C20.C20_FILIAL, "
cQuery	+=	"           C1H.C1H_CNPJ, "
cQuery	+=	"            C1H.C1H_CPF, "
cQuery	+=	"            C35.C35_CODTRI "
cQuery	+=	"   UNION ALL SELECT C20.C20_FILIAL, "
cQuery	+=	"                    C1H.C1H_CNPJ, "
cQuery	+=	"                    C1H.C1H_CPF, "
cQuery	+=	"                    0 AS VLTOT, "
cQuery	+=	"                    0 AS GILRAT, "
cQuery	+=	"                    SUM(C35.C35_VALOR) AS SENAR "
cQuery	+=	"   FROM " + RetSqlName( 'C20' ) + " C20 "
cQuery	+=	"   INNER JOIN " + RetSqlName( 'C1H' ) + " C1H ON C1H.C1H_FILIAL = '" + xFilial('C1H') + "' "
cQuery	+=	"   AND C1H.C1H_ID = C20.C20_CODPAR "
cQuery	+=	"   AND C1H.C1H_RAMO = '4' "
cQuery	+=	"   AND C1H.D_E_L_E_T_ = ' ' "
cQuery	+=	"   LEFT JOIN " + RetSqlName( 'C35' ) + " C35 ON C35.C35_FILIAL = '" + xFilial('C35') + "' " 
cQuery	+=	"   AND C20.C20_CHVNF = C35.C35_CHVNF "
cQuery	+=	"   AND (C35.C35_CODTRI = '000025') "
cQuery	+=	"   WHERE (C20.C20_FILIAL = '" + xFilial('C20') + "') "

If cBd $ "ORACLE|DB2"
	cQuery	+=	"     AND (SUBSTR(C20.C20_DTDOC, 1, 6) >='" + cPerApur + "') "
	cQuery	+=	"     AND (SUBSTR(C20.C20_DTDOC, 1, 6) <='" + cPerApur + "') "
Else
	cQuery	+=	"     AND (SUBSTRING(C20.C20_DTDOC, 1, 6) >='" + cPerApur + "') "
	cQuery	+=	"     AND (SUBSTRING(C20.C20_DTDOC, 1, 6) <='" + cPerApur + "') "
EndIF

cQuery	+=	"     AND (C20.D_E_L_E_T_ = ' ') "
cQuery	+=	"   GROUP BY C20.C20_FILIAL, "
cQuery	+=	"            C1H.C1H_CNPJ, "
cQuery	+=	"            C1H.C1H_CPF, "
cQuery	+=	"            C35.C35_CODTRI ) TAB1 "
cQuery	+=	"GROUP BY TAB1.C20_FILIAL, "
cQuery	+=	"         TAB1.C1H_CNPJ, "
cQuery	+=	"         TAB1.C1H_CPF "
	
	// Executa a Query.  
	DBUseArea( .T., "TOPCONN", TCGenQry( ,, ChangeQuery( cQuery ) ), cTemp, .F., .T. )	

	nCMU := 1
	While ( cTemp )->( !Eof() )
		
		If !EMPTY((cTemp)->C1H_CNPJ)
			cTipoDoc := "1" 
			cNumeDoc := (cTemp)->C1H_CNPJ
		Else
			cTipoDoc := "2" 
			cNumeDoc := (cTemp)->C1H_CPF
		End
		
		If nCMU > 1
			oModel:GetModel( 'MODEL_CMU' ):AddLine()
		EndIf
		oModel:LoadValue( "MODEL_CMU", "CMU_TPINSC", cTipoDoc	)
		oModel:LoadValue( "MODEL_CMU", "CMU_INSCPR", cNumeDoc	)
		oModel:LoadValue( "MODEL_CMU", "CMU_VLBRUT", (cTemp)->VLTOT )
		oModel:LoadValue( "MODEL_CMU", "CMU_VLCONT", (cTemp)->VLTOT )
		oModel:LoadValue( "MODEL_CMU", "CMU_VLGILR", (cTemp)->GILRAT)
		oModel:LoadValue( "MODEL_CMU", "CMU_VLSENA", (cTemp)->SENAR)
	
		( cTemp )->( dbSkip() )	
		nCMU++
	Enddo

	(cTemp)->( DBCloseArea() )	
	oModel:GetModel( 'MODEL_CMU' ):GoLine( 1 )
	

Return(Nil)

//-------------------------------------------------------------------
/*/{Protheus.doc} ImportCMT
Função responsável por realizar importação de Notas Fiscais para 
Consumidor / Comerciante Rural.
Eventos : S-2150 

@author Ricardo
@since 23/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ImportCMT(oModel,cPerApur)

Local oModelCMT 	as object
Local cTemp			as char
Local cArea			as char
Local cQtdRet		as char
Local cQuery		as char
Local cTipoPart		as char 
Local lRet			as Logical
Local nCMT			as Numeric
Local cBd			as char

Default cPerApur	:= ""

oModelCMT 			:= Nil 
cTemp				:= GetNextAlias()
cArea				:= ""
cQtdRet				:= ""
cQuery				:= ""
cTipoPart			:= "1" 
cBd					:= TcGetDb() 

oModelCMT := oModel:GetModel( 'MODEL_CMT' )     

	cQuery	+=	"SELECT "
	cQuery	+=	"C1H.C1H_CNPJ,"
	cQuery	+=	"C1H.C1H_CPF,"
	
	If TAFColumnPos("C1H_PAA")
		cQuery	+=	"C1H.C1H_PAA, " // Criar Campo na Totvs - ATUSX
	EndIf
	
	cQuery	+=	"SUM(C20.C20_VLDOC) AS VALTOT "
	cQuery	+=	"FROM " + RetSqlName( 'C20' ) + " C20 "
	cQuery	+=	"JOIN " + RetSqlName( 'C1H' ) + " C1H "     
	cQuery  +=  " ON(C1H.C1H_FILIAL='" + xFilial('C1H') + "' AND "
	cQuery  +=  	"C1H.C1H_ID = C20.C20_CODPAR AND "
	cQuery  +=		"C1H.C1H_RAMO = '4' AND C1H.D_E_L_E_T_=' ') "
	cQuery	+=	"WHERE  "
	cQuery	+=	"C20.C20_FILIAL='" + xFilial('C20') + "' AND "
	cQuery	+=	"C20.C20_INDOPE ='0' AND " //Entrada

	If cBd $ "ORACLE|DB2"
		cQuery	+=	"SUBSTR(C20.C20_DTDOC,1,6) >='" + cPerApur + "' AND " 	
		cQuery	+=	"SUBSTR(C20.C20_DTDOC,1,6) <='" + cPerApur + "' AND " 
	Else	
		cQuery	+=	"SUBSTRING(C20.C20_DTDOC,1,6) >='" + cPerApur + "' AND " 	
		cQuery	+=	"SUBSTRING(C20.C20_DTDOC,1,6) <='" + cPerApur + "' AND " 
	EndIf	
	
	cQuery	+=	"C20.D_E_L_E_T_=' ' "
	cQuery	+=  "GROUP BY C1H.C1H_CNPJ, C1H.C1H_CPF"
	
	If TAFColumnPos("C1H_PAA")
		cQuery	+=	", C1H.C1H_PAA " // Criar Campo na Totvs - ATUSX
	EndIf
	
	// Executa a Query.  
	DBUseArea( .T., "TOPCONN", TCGenQry( ,, ChangeQuery( cQuery ) ), cTemp, .F., .T. )	

	nCMT := 1
	While ( cTemp )->( !Eof() )
		
		If !EMPTY((cTemp)->C1H_CNPJ)
			cTipoPart := "3" 
		Else
			If TAFColumnPos("C1H_PAA")
				If (cTemp)->C1H_PAA == '1' //PAA = SIM 
					cTipoPart := "2" 
				EndIf
			EndIf
		EndIf
		
		If nCMT > 1
			oModel:GetModel( 'MODEL_CMT' ):AddLine()
		EndIf
		
		oModel:LoadValue( "MODEL_CMT", "CMT_INDAQU", cTipoPart	)
		oModel:LoadValue( "MODEL_CMT", "CMT_VLAQUI", (cTemp)->VALTOT )
	
	
		( cTemp )->( dbSkip() )	
		nCMT++
	Enddo

	(cTemp)->( DBCloseArea() )	
	oModel:GetModel( 'MODEL_CMT' ):GoLine( 1 )


Return(Nil)

//-------------------------------------------------------------------
/*/{Protheus.doc} ImportCMV

Função responsável por realizar importação de Notas Fiscais para 
Consumidor / Comerciante Rural.
Eventos : S-2150 e S-2160 

@author Ricardo
@since 09/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ImportCMV(oModel,cPerApur)

Local oModelCMV 	as object
Local cTemp			as char
Local cArea			as char
Local cQtdRet		as char
Local cQuery		as char
Local cTipoPart		as char 
Local lRet			as Logical
Local nCMT			as Numeric
Local cBd			as char

Default cPerApur	:= ""

oModelCMV 			:= Nil 
cTemp				:= GetNextAlias()
cArea				:= ""
cQtdRet				:= ""
cQuery				:= ""
cTipoPart			:= "1" 
cBd					:= TcGetDb()  

oModelCMV := oModel:GetModel( 'MODEL_CMV' )     

	cQuery	+=	"SELECT "
	cQuery	+=	"C20.C20_FILIAL, "
	cQuery	+=	"C20.C20_CHVNF, "
	cQuery	+=	"C20.C20_SERIE, "
	cQuery	+=	"C20.C20_NUMDOC, " 
	cQuery	+=	"C20.C20_DTDOC, "
	cQuery	+=	"C20.C20_DTES, "
	cQuery	+=	"C20.C20_VLDOC, "
	cQuery	+=	"(SELECT SUM(TRIB.C35_VALOR) FROM " + RetSqlName( 'C35' ) + " TRIB, " + RetSqlName( 'C3S' ) + " C3S WHERE C3S.C3S_FILIAL='" + xFilial('C3S') + "' AND TRIB.C35_CODTRI=C3S.C3S_ID AND C3S.D_E_L_E_T_=' ' AND C3S.C3S_CODIGO='24' AND TRIB.C35_FILIAL=C20.C20_FILIAL AND TRIB.C35_CHVNF=C20.C20_CHVNF AND TRIB.D_E_L_E_T_=' ') GILRAT, "
	cQuery	+=	"(SELECT SUM(TRIB.C35_VALOR) FROM " + RetSqlName( 'C35' ) + " TRIB, " + RetSqlName( 'C3S' ) + " C3S WHERE C3S.C3S_FILIAL='" + xFilial('C3S') + "' AND TRIB.C35_CODTRI=C3S.C3S_ID AND C3S.D_E_L_E_T_=' ' AND C3S.C3S_CODIGO='25' AND TRIB.C35_FILIAL=C20.C20_FILIAL AND TRIB.C35_CHVNF=C20.C20_CHVNF AND TRIB.D_E_L_E_T_=' ') SENAR "
	cQuery	+=	"FROM " + RetSqlName( 'C20' ) + " C20 "
	cQuery	+=	"JOIN " + RetSqlName( 'C1H' ) + " C1H "
	cQuery  +=  " ON(C1H.C1H_FILIAL='" + xFilial('C1H') + "' AND "
	cQuery  +=  	"C1H.C1H_ID = C20.C20_CODPAR AND "
	cQuery  +=  	"C1H.C1H_RAMO = '4' AND C1H.D_E_L_E_T_=' ') "
	cQuery	+=	"WHERE  "
	cQuery	+=	"C20.C20_FILIAL='" + xFilial('C20') + "' AND "
	cQuery	+=	"C20.C20_INDOPE ='0' AND " //Entrada
	
	If cBd $ "ORACLE|DB2"
		cQuery	+=	"SUBSTR(C20.C20_DTDOC,1,6) >='" + cPerApur + "' AND " 	
		cQuery	+=	"SUBSTR(C20.C20_DTDOC,1,6) <='" + cPerApur + "' AND " 
	Else	
		cQuery	+=	"SUBSTRING(C20.C20_DTDOC,1,6) >='" + cPerApur + "' AND " 	
		cQuery	+=	"SUBSTRING(C20.C20_DTDOC,1,6) <='" + cPerApur + "' AND " 
	EndIF
	
	cQuery	+=	"C20.D_E_L_E_T_=' '"
	
	// Executa a Query.  
	DBUseArea( .T., "TOPCONN", TCGenQry( ,, ChangeQuery( cQuery ) ), cTemp, .F., .T. )	

	nCMV := 1
	While ( cTemp )->( !Eof() )
		
		If nCMV > 1
			oModel:GetModel( 'MODEL_CMV' ):AddLine()
		EndIf
		oModel:LoadValue( "MODEL_CMV", "CMV_SERIE",  ALLTRIM((cTemp)->C20_SERIE))
		oModel:LoadValue( "MODEL_CMV", "CMV_NUMDOC", ALLTRIM((cTemp)->C20_NUMDOC))
		oModel:LoadValue( "MODEL_CMV", "CMV_DTEMIS", STOD((cTemp)->C20_DTDOC))
		oModel:LoadValue( "MODEL_CMV", "CMV_VLBRUT", (cTemp)->C20_VLDOC )
		oModel:LoadValue( "MODEL_CMV", "CMV_VLCONT", (cTemp)->C20_VLDOC )
		oModel:LoadValue( "MODEL_CMV", "CMV_VLGILR", (cTemp)->GILRAT )
		oModel:LoadValue( "MODEL_CMV", "CMV_VLSENA", (cTemp)->SENAR )
	
		( cTemp )->( dbSkip() )	
		nCMV++
	Enddo

	(cTemp)->( DBCloseArea() )	
	oModel:GetModel( 'MODEL_CMV' ):GoLine( 1 )

Return(Nil)
