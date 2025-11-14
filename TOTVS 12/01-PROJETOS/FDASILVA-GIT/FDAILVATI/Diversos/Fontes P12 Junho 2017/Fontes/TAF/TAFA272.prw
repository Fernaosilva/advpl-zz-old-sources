#include "tafa272.ch"
#include "protheus.ch"
#include "fwmvcdef.ch"          

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA272
Cadastro de Outras Informacoes - Aquisicao de Producao

@author Daniel Magalhaes
@since 15/10/2013
@version MP11.8, MP12
/*/ 
//-------------------------------------------------------------------
Function TAFA272()
Local oBrw := FWmBrowse():New()

oBrw:SetDescription(STR0001) //"Outras Informações - Aquisição de Produção"
oBrw:SetAlias( "CMR" )
oBrw:SetCacheView(.F.) // Faz com que sempre passe pelo viewdef;
oBrw:SetMenuDef( "TAFA272" )
oBrw:SetFilterDefault( "CMR_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
oBrw:AddLegend( "CMR_EVENTO == 'I' ", "GREEN" , STR0007 ) //"Registro Incluído"
oBrw:AddLegend( "CMR_EVENTO == 'A' ", "YELLOW", STR0008 ) //"Registro Alterado"
oBrw:AddLegend( "CMR_EVENTO == 'E' ", "RED"   , STR0009 ) //"Registro Excluído"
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
Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF272Xml" , "1" } )
Aadd( aFuncao, { "" , "TAF272Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'CMR', 'TAFA272' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0010 Action 'VIEWDEF.TAFA272' OPERATION 2 ACCESS 0 //"Visualizar"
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
Local oStruCMR := FWFormStruct( 1, 'CMR' )
Local oStruCMS := FWFormStruct( 1, 'CMS' )
Local oStruCMT := FWFormStruct( 1, 'CMT' )
Local oStruCMU := FWFormStruct( 1, 'CMU' )
Local oStruCMV := FWFormStruct( 1, 'CMV' )
Local oModel   := MPFormModel():New( 'TAFA272' ,,,{|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCMR:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCMS:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCMT:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCMU:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	oStruCMV:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

//Modelo de indicador de apuracao
oModel:AddFields('MODEL_CMR', /*cOwner*/, oStruCMR)
oModel:GetModel('MODEL_CMR'):SetPrimaryKey({'CMR_FILIAL', 'CMR_ID', 'CMR_VERSAO'})

//Modelo de estabelecimento adquirente
oModel:AddGrid('MODEL_CMS', 'MODEL_CMR', oStruCMS)
oModel:GetModel('MODEL_CMS'):SetOptional(.T.)
oModel:GetModel('MODEL_CMS'):SetUniqueLine({'CMS_TPINSC', 'CMS_INSCES'})

//Modelo de Tipo de Aquisicao
oModel:AddGrid('MODEL_CMT', 'MODEL_CMS', oStruCMT)
oModel:GetModel('MODEL_CMT'):SetOptional(.T.)
oModel:GetModel('MODEL_CMT'):SetUniqueLine({'CMT_INDAQU'})

//Modelo de Id Produtor
oModel:AddGrid('MODEL_CMU', 'MODEL_CMT', oStruCMU)
oModel:GetModel('MODEL_CMU'):SetOptional(.T.)
oModel:GetModel('MODEL_CMU'):SetUniqueLine({'CMU_INSCPR'})

//Modelo de Notas fiscais
oModel:AddGrid('MODEL_CMV', 'MODEL_CMU', oStruCMV)
oModel:GetModel('MODEL_CMV'):SetOptional(.T.)
oModel:GetModel('MODEL_CMV'):SetUniqueLine({'CMV_SERIE', 'CMV_NUMDOC', 'CMV_DTEMIS'})

oModel:SetRelation('MODEL_CMS', {{'CMS_FILIAL' , 'xFilial( "CMS" )'}, {'CMS_ID' , 'CMR_ID'}, {'CMS_VERSAO' , 'CMR_VERSAO'}}, CMS->(IndexKey(1)))
oModel:SetRelation('MODEL_CMT', {{'CMT_FILIAL' , 'xFilial( "CMT" )'}, {'CMT_ID' , 'CMR_ID'}, {'CMT_VERSAO' , 'CMR_VERSAO'}, {'CMT_INSCES' , 'CMS_INSCES'}}, CMT->(IndexKey(1)))
oModel:SetRelation('MODEL_CMU', {{'CMU_FILIAL' , 'xFilial( "CMU" )'}, {'CMU_ID' , 'CMR_ID'}, {'CMU_VERSAO' , 'CMR_VERSAO'}, {'CMU_INSCES' , 'CMS_INSCES'}, {'CMU_INDAQU' , 'CMT_INDAQU'}}, CMU->(IndexKey(1)))
oModel:SetRelation('MODEL_CMV', {{'CMV_FILIAL' , 'xFilial( "CMV" )'}, {'CMV_ID' , 'CMR_ID'}, {'CMV_VERSAO' , 'CMR_VERSAO'}, {'CMV_INSCES' , 'CMS_INSCES'}, {'CMV_INDAQU' , 'CMT_INDAQU'}, {'CMV_INSCPR' , 'CMU_INSCPR'}}, CMV->(IndexKey(1)))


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
Local oModel   := FWLoadModel( 'TAFA272' )
Local oStruCMR := FWFormStruct( 2, 'CMR' )
Local oStruCMS := FWFormStruct( 2, 'CMS' )
Local oStruCMT := FWFormStruct( 2, 'CMT' )
Local oStruCMU := FWFormStruct( 2, 'CMU' )
Local oStruCMV := FWFormStruct( 2, 'CMV' )
Local oView    := FWFormView():New()
Local cCmpFil  := ''

oView:SetModel( oModel )

//GetTpReg(oModel)

oView:AddField( 'VIEW_CMR', oStruCMR, 'MODEL_CMR' )
oView:AddGrid(  'VIEW_CMS', oStruCMS, 'MODEL_CMS' )
oView:AddGrid(  'VIEW_CMT', oStruCMT, 'MODEL_CMT' )
oView:AddGrid(  'VIEW_CMU', oStruCMU, 'MODEL_CMU' )
oView:AddGrid(  'VIEW_CMV', oStruCMV, 'MODEL_CMV' )

oView:EnableTitleView( 'VIEW_CMR', STR0002 ) //"Indicador de Apuração"
oView:EnableTitleView( 'VIEW_CMS', STR0003 ) // "Notas Fiscais" //"Estabelecimento Adquirinte"
oView:EnableTitleView( 'VIEW_CMT', STR0004 ) // "Notas Fiscais" //"Tipo de Aquisição"
oView:EnableTitleView( 'VIEW_CMU', STR0005 ) // "Notas Fiscais" //"Produtor"
oView:EnableTitleView( 'VIEW_CMV', STR0006 ) // "Notas Fiscais" //"Notas Fiscais"

oView:CreateHorizontalBox( 'BOXCMR', 15 )
oView:CreateHorizontalBox( 'BOXCMS', 21 )
oView:CreateHorizontalBox( 'BOXCMT', 21 )
oView:CreateHorizontalBox( 'BOXCMU', 21 )
oView:CreateHorizontalBox( 'BOXCMV', 22 )

oView:SetOwnerView( 'VIEW_CMR' , 'BOXCMR')
oView:SetOwnerView( 'VIEW_CMS' , 'BOXCMS')
oView:SetOwnerView( 'VIEW_CMT' , 'BOXCMT')
oView:SetOwnerView( 'VIEW_CMU' , 'BOXCMU')
oView:SetOwnerView( 'VIEW_CMV' , 'BOXCMV')

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCMR, 'CMR')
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
                          
Local cVerAnt    := ""  
Local cProtocolo := ""
Local cVersao    := ""
Local cEvento    := ""
Local cChvRegAnt := ""
Local cId			:= ""
Local nOperation := oModel:GetOperation()

Local nlI, nlY   := 0

Local nCMS := 0
Local nCMT, nCMTAdd := 0
Local nCMU, nCMUAdd := 0
Local nCMV, nCMVAdd := 0
   
Local aGravaCMR := {}
Local aGravaCMS := {}
Local aGravaCMT := {}
Local aGravaCMU := {}
Local aGravaCMV := {}

Local oModelCMR  := Nil
Local oModelCMS  := Nil
Local oModelCMT  := Nil
Local oModelCMU  := Nil
Local oModelCMV  := Nil

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CMR', 'CMR_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CMR->( DbSetOrder( 3 ) )
	    cId := oModel:GetValue('MODEL_CMR', "CMR_ID")
	    If CMR->( MsSeek( xFilial( 'CMR' ) + cId + '1' ) )
	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CMR->CMR_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
				
	             	Aviso( STR0015, STR0016+CRLF+CRLF+STR0017, { STR0018 } )
	
				Else
		       
		        
					oModelCMR := oModel:GetModel( 'MODEL_CMR' )     
					oModelCMS := oModel:GetModel( 'MODEL_CMS' )     
					oModelCMT := oModel:GetModel( 'MODEL_CMT' )     
					oModelCMU := oModel:GetModel( 'MODEL_CMU' )     
					oModelCMV := oModel:GetModel( 'MODEL_CMV' )
											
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
					
					For nCMS := 1 To oModel:GetModel( 'MODEL_CMS' ):Length()
						oModel:GetModel( 'MODEL_CMS' ):Goline(nCMS) 
		
						If !oModel:GetModel( 'MODEL_CMS' ):IsDeleted()								
							aAdd (aGravaCMS ,{oModelCMS:GetValue("CMS_TPINSC"),;		
												oModelCMS:GetValue("CMS_INSCES")} )
			
							For nCMT := 1 To oModel:GetModel( 'MODEL_CMT' ):Length() 
								oModel:GetModel( 'MODEL_CMT' ):GoLine(nCMT)
								
								If !oModel:GetModel( 'MODEL_CMT' ):IsDeleted()
									aAdd (aGravaCMT ,{oModelCMS:GetValue("CMS_INSCES"),;
													  oModelCMT:GetValue("CMT_INDAQU"),;		
													  oModelCMT:GetValue("CMT_VLAQUI")} )
				
									For nCMU := 1 To oModel:GetModel( 'MODEL_CMU' ):Length() 
										oModel:GetModel( 'MODEL_CMU' ):GoLine(nCMU)
										
										If !oModel:GetModel( 'MODEL_CMU' ):IsDeleted()
											aAdd (aGravaCMU ,{oModelCMS:GetValue("CMS_INSCES"),;
															  oModelCMT:GetValue("CMT_INDAQU"),;
															  oModelCMU:GetValue("CMU_TPINSC"),;		
															  oModelCMU:GetValue("CMU_INSCPR"),;
															  oModelCMU:GetValue("CMU_VLBRUT"),;
															  oModelCMU:GetValue("CMU_VLCONT"),;
															  oModelCMU:GetValue("CMU_VLGILR"),;
															  oModelCMU:GetValue("CMU_VLSENA"),;
															  oModelCMU:GetValue("CMU_NRPROC"),;
															  oModelCMU:GetValue("CMU_DNRPRO")} )
		
											For nCMV := 1 To oModel:GetModel( 'MODEL_CMV' ):Length() 
												oModel:GetModel( 'MODEL_CMV' ):GoLine(nCMV)
												
												If !oModel:GetModel( 'MODEL_CMV' ):IsDeleted()
													aAdd (aGravaCMV ,{oModelCMS:GetValue("CMS_INSCES"),;
																	  oModelCMT:GetValue("CMT_INDAQU"),;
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
										EndIf
									Next // Fim - CMU
								EndIf
							Next // Fim - CMT
						EndIf
					Next // Fim - CMS
		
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
					
					For nCMS := 1 To Len( aGravaCMS )
						oModel:GetModel( 'MODEL_CMS' ):LVALID	:= .T.
		
						If nCMS > 1
							oModel:GetModel( 'MODEL_CMS' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_CMS", "CMS_TPINSC", aGravaCMS[nCMS][1] )
						oModel:LoadValue( "MODEL_CMS", "CMS_INSCES", aGravaCMS[nCMS][2] )
		
						nCMTAdd := 1
						For nCMT := 1 To Len( aGravaCMT )
							// Grava apenas o CMT pertencente ao CMS
							If aGravaCMT[nCMT][1] == aGravaCMS[nCMS][2]
								oModel:GetModel( 'MODEL_CMT' ):LVALID	:= .T.
		
								If nCMTAdd > 1
									oModel:GetModel( 'MODEL_CMT' ):AddLine()
								EndIf
								oModel:LoadValue( "MODEL_CMT", "CMT_INDAQU", aGravaCMT[nCMT][2] )
								oModel:LoadValue( "MODEL_CMT", "CMT_VLAQUI", aGravaCMT[nCMT][3] )
		
								nCMUAdd := 1
								For nCMU := 1 To Len( aGravaCMU )
									// Grava apenas o CMU pertencente ao CMT
									If aGravaCMU[nCMU][1] == aGravaCMS[nCMS][2] .And. aGravaCMU[nCMU][2] == aGravaCMT[nCMT][2]
										oModel:GetModel( 'MODEL_CMU' ):LVALID	:= .T.
				
										If nCMUAdd > 1
											oModel:GetModel( 'MODEL_CMU' ):AddLine()
										EndIf
											oModel:LoadValue( "MODEL_CMU", "CMU_TPINSC", aGravaCMU[nCMU][3] )
											oModel:LoadValue( "MODEL_CMU", "CMU_INSCPR", aGravaCMU[nCMU][4] )
											oModel:LoadValue( "MODEL_CMU", "CMU_VLBRUT", aGravaCMU[nCMU][5] )
											oModel:LoadValue( "MODEL_CMU", "CMU_VLCONT", aGravaCMU[nCMU][6] )
											oModel:LoadValue( "MODEL_CMU", "CMU_VLGILR", aGravaCMU[nCMU][7] )
											oModel:LoadValue( "MODEL_CMU", "CMU_VLSENA", aGravaCMU[nCMU][8] )
											oModel:LoadValue( "MODEL_CMU", "CMU_NRPROC", aGravaCMU[nCMU][9] )
											oModel:LoadValue( "MODEL_CMU", "CMU_DNRPRO", aGravaCMU[nCMU][10] )
		
											nCMVAdd := 1
											For nCMV := 1 To Len( aGravaCMV )
												// Grava apenas o CMV pertencente ao CMU
												If aGravaCMV[nCMV][1] == aGravaCMS[nCMS][2] .And. aGravaCMV[nCMV][2] == aGravaCMT[nCMT][2] .And. aGravaCMV[nCMV][3] == aGravaCMU[nCMU][4]
													oModel:GetModel( 'MODEL_CMV' ):LVALID	:= .T.
							
													If nCMVAdd > 1
														oModel:GetModel( 'MODEL_CMV' ):AddLine()
													EndIf
														oModel:LoadValue( "MODEL_CMV", "CMV_SERIE", aGravaCMV[nCMV][4] )
														oModel:LoadValue( "MODEL_CMV", "CMV_NUMDOC", aGravaCMV[nCMV][5] )
														oModel:LoadValue( "MODEL_CMV", "CMV_DTEMIS", aGravaCMV[nCMV][6] )
														oModel:LoadValue( "MODEL_CMV", "CMV_VLBRUT", aGravaCMV[nCMV][7] )
														oModel:LoadValue( "MODEL_CMV", "CMV_VLCONT", aGravaCMV[nCMV][8] )
														oModel:LoadValue( "MODEL_CMV", "CMV_VLGILR", aGravaCMV[nCMV][9] )
														oModel:LoadValue( "MODEL_CMV", "CMV_VLSENA", aGravaCMV[nCMV][10] )
					
													nCMVAdd++
												EndIf
								            Next // Fim - CMV
				
										nCMUAdd++
									EndIf
					            Next // Fim - CMU
		
								nCMTAdd++
							EndIf
			            Next // Fim - CMT
						
					Next // Fim - CMS
					     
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
					
					If nOperation == MODEL_OPERATION_DELETE 		
						oModel:LoadValue( 'MODEL_CMR', 'CMR_EVENTO', "E" )                                               		                    		
					Else
						If cEvento == "E"
							oModel:LoadValue( 'MODEL_CMR', 'CMR_EVENTO', "I" )
						Else
							oModel:LoadValue( 'MODEL_CMR', 'CMR_EVENTO', "A" )
						EndIf                                               		                    
					EndIf    
					FwFormCommit( oModel )	
				EndIf
			Else 
						        
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso o registro nao tenha sido transmitido ainda eu gravo sua³
				//³chave                                                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cChvRegAnt := CMR->( CMR_ID + CMR_VERANT )            
							
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status     ³
				//³'Excluido' deve-se perguntar ao usuario se ele realmente deseja³
				//³realizar a inclusao.                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If CMR->CMR_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( STR0011, STR0012, { STR0013, STR0014 }, 1 ) == 2 // ##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior?" ##"Excluir" ##"Manter"
		                	cChvRegAnt := ""
						EndIf
					Else
						oModel:LoadValue( "MODEL_CMR", "CMR_EVENTO", "A" )
					EndIf
				EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executo a operacao escolhida³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty( cChvRegAnt )                  
													
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Funcao responsave por setar o Status do registro para Branco³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TAFAltStat( 'CMR', " " )											
					FwFormCommit( oModel )				    
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Caso a operacao seja uma exclusao...³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nOperation == MODEL_OPERATION_DELETE
										
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³...de um registro com status de alterado/excluido³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If CMR->CMR_EVENTO == "A" .Or. CMR->CMR_EVENTO == "E"
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Funcao para setar o registro anterior como Ativo³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							TAFRastro( 'CMR', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf				
	EndIf      
			
End Transaction 

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF272Xml
Funcao de geracao do XML para atender o registro S-1350
Quando a rotina for chamada o registro deve estar posicionado

@param cAlias, character, Alias corrente (Parametro padrao MVC)
@param nRecno, numeric,   Recno corrente (Parametro padrao MVC)
@param nOpc,   numeric,   Opcao selecionada (Parametro padrao MVC)
@param lJob,   logic,     Informa se foi chamado por Job

@return cXml, Estrutura do Xml do Layout S-1350

@author Daniel Magalhaes
@since 22/10/2013
@version MP11.8, MP12
/*/
//-------------------------------------------------------------------
Function TAF272Xml( cAlias, nRecno, nOpc, lJob )

Local cXml    := ""
Local cLayout := "1350"
Local cReg    := "FpAquisProducao"
Local cInfEvt := ""
Local cIndRet := ""
Local cNrRec  := ""
Local cIndApu := ""
Local cPerApu := "" 
Local cCMRKey := ""
Local cCMSKey := ""
Local cCMTKey := ""
Local cCMUKey := ""
Local cCMVKey := ""

Default lJob   := .F.

cInfEvt := CMR->CMR_VERSAO

If CMR->CMR_EVENTO == "A"
	cIndRet := "2"
	cNrRec  := CMR->CMR_PROTPN
Else
	cIndRet := "1"
EndIf

cIndApu := CMR->CMR_INDAPU
cPerApu := CMR->CMR_PERAPU

cXml += "<infoAquisProducao>"

CMS->( DbSetOrder(1) ) // xFilial( "CMS" ) + CMS_ID + CMS_VERSAO 
CMT->( DbSetOrder(1) ) // xFilial( "CMT" ) + CMT_ID + CMT_VERSAO + CMT_INSCES
CMU->( DbSetOrder(1) ) // xFilial( "CMU" ) + CMU_ID + CMU_VERSAO + CMU_INSCES + CMU_INDAQU 
CMV->( DbSetOrder(1) ) // xFilial( "CMV" ) + CMV_ID + CMV_VERSAO + CMV_INSCES + CMV_INDAQU + CMV_INSCPR

C93->( DbSetOrder(5) ) // xFilial( "C93" ) + C93_ID + ATIVO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³INICIO CMS - <ideEstabAdquirente>³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If CMS->( MsSeek( xFilial("CMS") + CMR->CMR_ID + CMR->CMR_VERSAO ) )

	cCMSKey := CMR->CMR_ID + CMR->CMR_VERSAO
	
	Do While !CMS->( Eof() ) .And. cCMSKey == CMS->CMS_ID + CMS->CMS_VERSAO

			cXml +=   "<ideEstabAdquirente>"
			cXml +=	    xTafTag("tpInscricao",CMS->CMS_TPINSC)
			cXml +=	    xTafTag("nrInscricao",CMS->CMS_INSCES)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³INICIO CMT - <tipoAquisicao>³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If CMT->( MsSeek( xFilial("CMT") + CMS->CMS_ID + CMS->CMS_VERSAO + CMS->CMS_INSCES ) )
				cCMTKey := CMS->CMS_ID + CMS->CMS_VERSAO + CMS->CMS_INSCES
				
				Do While !CMT->( Eof() ) .And. cCMTKey == CMT->CMT_ID + CMT->CMT_VERSAO + CMT->CMT_INSCES

					cXml +=     "<tipoAquisicao>"
					cXml +=       xTafTag("indAquisicao"     ,CMT->CMT_INDAQU)
					cXml +=       xTafTag("vlrTotalAquisicao",CMT->CMT_VLAQUI,'@E 9,999,999,999,999.99')
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³INICIO CMU - <ideProdutor>³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If CMU->( MsSeek( xFilial("CMU") + CMT->CMT_ID + CMT->CMT_VERSAO + CMT->CMT_INSCES + CMT->CMT_INDAQU ) )
						cCMUKey := CMT->CMT_ID + CMT->CMT_VERSAO + CMT->CMT_INSCES + CMT->CMT_INDAQU
					
						Do While !CMU->( Eof() ) .And. cCMUKey == CMU->CMU_ID + CMU->CMU_VERSAO + CMU->CMU_INSCES + CMU->CMU_INDAQU
						
							cXml +=       "<ideProdutor>"
							cXml +=         xTafTag("tpInscricao"     ,CMU->CMU_TPINSC)
							cXml +=         xTafTag("nrInscricao"     ,CMU->CMU_INSCPR)
							cXml +=         xTafTag("vlrBruto"        ,CMU->CMU_VLBRUT,'@E 9,999,999,999,999.99')
							cXml +=         xTafTag("vlrContribDescPR",CMU->CMU_VLCONT,'@E 9,999,999,999,999.99')
							cXml +=         xTafTag("vlrGilratDescPR" ,CMU->CMU_VLGILR,'@E 9,999,999,999,999.99')
							cXml +=         xTafTag("vlrSenarDescPR"  ,CMU->CMU_VLSENA,'@E 9,999,999,999,999.99')

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³INICIO CMV - <notasFiscais>³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If CMV->( MsSeek( xFilial( "CMV" ) + CMU->CMU_ID + CMU->CMU_VERSAO + CMU->CMU_INSCES + CMU->CMU_INDAQU + CMU->CMU_INSCPR ) )
								cCMVKey := CMT->CMT_ID + CMU->CMU_ID + CMU->CMU_VERSAO + CMU->CMU_INSCES + CMU->CMU_INDAQU + CMU->CMU_INSCPR
							
								Do While !CMV->( Eof() ) .And. cCMVKey == CMV->CMV_ID + CMV->CMV_ID + CMV->CMV_VERSAO + CMV->CMV_INSCES + CMV->CMV_INDAQU + CMV->CMV_INSCPR
									
									cXml +=         "<notasFiscais>"
									cXml +=           xTafTag("serie"           ,CMV->CMV_SERIE )
									cXml +=           xTafTag("numDocto"        ,CMV->CMV_NUMDOC)
									cXml +=           xTafTag("dtEmissaoNF"     ,CMV->CMV_DTEMIS)
									cXml +=           xTafTag("vlrBruto"        ,CMV->CMV_VLBRUT,'@E 9,999,999,999,999.99')
									cXml +=           xTafTag("vlrContribDescPR",CMV->CMV_VLCONT,'@E 9,999,999,999,999.99')
									cXml +=           xTafTag("vlrGilratDescPR" ,CMV->CMV_VLGILR,'@E 9,999,999,999,999.99')
									cXml +=           xTafTag("vlrSenarDescPR"  ,CMV->CMV_VLSENA,'@E 9,999,999,999,999.99')
									cXml +=         "</notasFiscais>"
									
									CMV->( DbSkip() )								
								EndDo

							EndIf
							//ÚÄÄÄÄÄÄÄ¿
							//³FIM CMV³
							//ÀÄÄÄÄÄÄÄÙ

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Relacionamento com tabela de processos - C93³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If C93->( MsSeek( xFilial("C93") + CMU->CMU_NRPROC + '1' ) )
								cXml +=         "<infoProcJudicial>"
								cXml +=           xTafTag("nrProcJud" ,C93->C93_NRPROC)
								cXml +=         "</infoProcJudicial>"
							EndIf

							cXml += "</ideProdutor>"
							CMU->( DbSkip() )
						EndDo
					
					EndIf
					//ÚÄÄÄÄÄÄÄ¿
					//³FIM CMU³
					//ÀÄÄÄÄÄÄÄÙ
				
					cXml += "</tipoAquisicao>"
					CMT->( DbSkip() )
				EndDo
				
			EndIf
			//ÚÄÄÄÄÄÄÄ¿
			//³FIM CMT³
			//ÀÄÄÄÄÄÄÄÙ

		cXml += "</ideEstabAdquirente>"	
		CMS->( DbSkip() )
	EndDo

EndIf
//ÚÄÄÄÄÄÄÄ¿
//³FIM CMS³
//ÀÄÄÄÄÄÄÄÙ

cXml += "</infoAquisProducao>"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml( cXml, "CMR", cLayout, cReg, { cIndApu, cPerApu } )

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
caso seja necessario gerar um XML (Layout S-1350)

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

Local aCampos  := {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
Local aLogErro := {} 
Local cStatus  := ""
Local lValida  := .F.
Local cChave   := ""
Local cCMRKey  := ""
Local cCMSKey  := ""
Local cCMTKey  := ""
Local cCMUKey  := ""
Local cCMVKey  := ""

Local nTotVlBrut := 0
Local nSumVlBrut := 0
Local nSumVlCont := 0
Local nSumVlGilr := 0
Local nSumVlSena := 0
Local lDetalhaNF := .F.

Local nPercCont := 0.02  //Percentual da aliquota da Contribuicao Previdenciaria
Local nPercGilr := 0.001 //Percentual da aliquota da contribuicao destinada ao financiamento dos beneficios concedidos em razao do grau de incidencia da incapacidade laborativa decorrente dos riscos ambientais do trabalho
Local nPercSena := 0.002 //Percentual da aliquota da contribuicao destinada ao SENAR
Local nToleranc := 0.1   //Tolerancia para calculo com numeros arredondados

Local nAnoApu  := 0
Local nMesApu  := 0
Local dDtIni
Local dDtFim

Default lJob := .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CMR->( Recno() )

lValida := ( CMR->CMR_STATUS $ ( " |1" ) )

If lValida

	/*
	REGRA_EXISTE_INFO_EMPREGADOR
	REGRA_EVE_FOPAG_IND_RETIFICACAO
	REGRA_EVE_FOPAG_CONTROLE_DUPLICIDADE
	REGRA_EVE_FOPAG_INCOMPAT_ DECTERCEIRO
	REGRA_EVE_FOPAG_AQUISPRODUCAO_VALIDA_TOTAL
	REGRA_EVE_FOPAG_AQUISPRODUCAO_VALIDA_NF
	*/

	AADD(aCampos,{"CMR_INDAPU","CMR_PERAPU"}) 
	xVldRegra("CMR","REGRA_EVE_FOPAG_EXIGE_ABERTURA",@aLogErro,aCampos, "CMR") 

	aCampos := {}
	AADD(aCampos,{"S1350"}) 
	xVldRegra("CMR","REGRA_EVE_FOPAG_INFO_COMPAT_CLASSTRIB",@aLogErro,aCampos, "CMR") 

	/*** Inicio CMR - <infEvento> ***/

	//INICIO CMR - <infEvento>

	//indApuracao
	//-----------
	//Indicativo de periodo de apuracao:
	//1 - Folha de Pagamento Mensal
	//2 - Folha do Decimo Terceiro Salario
	//Valores Validos: 1, 2
	If Empty(CMR->CMR_INDAPU)
	
		AADD(aLogErro,{"CMR_INDAPU","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
		
	ElseIf !( CMR->CMR_INDAPU $ ("1|2") )
	
		AADD(aLogErro,{"CMR_INDAPU","000006","CMR", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
		
	EndIf

	//perApuracao
	//-----------
	//Informar o mes/ano (formato MMAAAA) da folha de
	//pagamento, se {indApuracao} for igual a [1], ou apenas o ano
	//(formato AAAA), se {indApuracao} for igual a [2]
	//Validacao: Deve ser um mes/ano ou ano valido, posterior a
	//implementacao da EFD-Social.
	If Empty(CMR->CMR_PERAPU)
	
		AADD(aLogErro,{"CMR_PERAPU","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
		
	Else
	
		If CMR->CMR_INDAPU == "1"
		
			If Left(CMR->CMR_PERAPU,2) < "01" .Or. Left(CMR->CMR_PERAPU,2) > "12" .Or. Len(AllTrim(CMR->CMR_PERAPU)) <> 6 //Formato MMAAAA
			
				AADD(aLogErro,{"CMR_PERAPU","000318","CMR", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} for igual a [1], ou apenas o ano (formato AAAA), se {indApuracao} for igual a [2]"
			
			EndIf
		
		ElseIf CMR->CMR_INDAPU == "2"
		
			If Len(AllTrim(CMR->CMR_PERAPU)) <> 4 //Formato AAAA
			
				AADD(aLogErro,{"CMR_PERAPU","000318","CMR", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} for igual a [1], ou apenas o ano (formato AAAA), se {indApuracao} for igual a [2]"
			
			EndIf
		
		EndIf
		
	EndIf

	//FIM CMR

	//INICIO CMS - <ideEstabAdquirente>
	CMS->( DBSetOrder(1) )
	
	cCMSKey := CMR->CMR_ID + CMR->CMR_VERSAO
	
	If CMS->( MsSeek( xFilial("CMS") + cCMSKey ) )

		Do While !CMS->( Eof() ) .And. cCMSKey == CMS->CMS_ID + CMS->CMS_VERSAO

			//tpInscricao
			//-----------
			//Preencher com [1] (CNPJ) ou [2] (CPF)
			//Validacao: Se {indAquisicao} informado no registro superior
			//correspondente for igual a [1,2], {tpInscricao} deve ser igual a
			//[2]. Se {indAquisicao} informado for igual a [3], {tpInscricao}
			//deve ser igual a [1]
			If Empty(CMS->CMS_TPINSC)

				AADD(aLogErro,{"CMS_TPINSC","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 

			ElseIf !( CMS->CMS_TPINSC $ ("1|2|") )

				AADD(aLogErro,{"CMS_TPINSC","000006","CMR", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"

			EndIf

			//nrInscricao
			//-----------
			//Indicar o numero de inscricao do contribuinte, conforme
			//indicado no campo {tpInscricao}
			//Validacao: A inscricao informada deve ser compativel com o
			//{tpInscricao}.
			If Empty(CMS->CMS_INSCES)

				AADD(aLogErro,{"CMS_INSCES","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 

			EndIf

			//INICIO CMT - <tipoAquisicao>
			CMT->( DBSetOrder(1) )
			
			cCMTKey := CMS->CMS_ID + CMS->CMS_VERSAO + CMS->CMS_INSCES
			
			If CMT->( MsSeek( xFilial("CMT") + cCMTKey ) )

				Do While !CMT->( Eof() ) .And. cCMTKey == CMT->CMT_ID + CMT->CMT_VERSAO + CMT->CMT_INSCES

					//tipoAquisicao
					//-------------
					//Indicativo da Aquisicao:
					//1 - Aquisicao da producao de produtor rural pessoa fisica ou
					//segurado especial em geral;
					//2 - Aquisicao da producao de produtor rural pessoa fisica ou
					//segurado especial em geral por Entidade do PAA;
					//3 - Aquisicao da producao de produtor rural pessoa juridica por
					//Entidade do PAA;
					//Validacao: Os indicativos [2,3] somente podem ser utilizados se
					//o declarante for Pessoa Juridica.
					//Valores Validos: 1, 2, 3
					If Empty(CMT->CMT_INDAQU)

						AADD(aLogErro,{"CMT_INDAQU","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 

					ElseIf !( CMT->CMT_INDAQU $ ("1|2|3|") )

						AADD(aLogErro,{"CMT_INDAQU","000006","CMR", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
					
					ElseIf CMT->CMT_INDAQU $ ("2|3|") .And. CMS->CMS_TPINSC == "2"
								
						AADD(aLogErro,{"CMT_INDAQU","000317","CMR", nRecno }) //STR0317 - "Os indicativos [2,3] somente podem ser utilizados se o declarante for Pessoa Juridica."

					EndIf
					
					//INICIO CMU - <ideProdutor>
					CMU->( DBSetOrder(1) )
					
					cCMUKey := CMT->CMT_ID + CMT->CMT_VERSAO + CMT->CMT_INSCES + CMT->CMT_INDAQU
					
					If CMU->( MsSeek( xFilial("CMU") + cCMUKey ) )
					
						nTotVlBrut := 0
						
						Do While !CMU->( Eof() ) .And. cCMUKey == CMU->CMU_ID + CMU->CMU_VERSAO + CMU->CMU_INSCES + CMU->CMU_INDAQU
						
							//tpInscricao
							//-----------
							//Preencher com [1] (CNPJ) ou [2] (CPF)
							//Validacao: Se {indAquisicao} informado no registro superior
							//correspondente for igual a [1,2], {tpInscricao} deve ser igual a
							//[2]. Se {indAquisicao} informado for igual a [3], {tpInscricao}
							//deve ser igual a [1]
							If Empty(CMU->CMU_TPINSC)

								AADD(aLogErro,{"CMU_TPINSC","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 

							ElseIf !( CMU->CMU_TPINSC $ ("1|2|") )

								AADD(aLogErro,{"CMU_TPINSC","000006","CMR", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"

							EndIf

							//nrInscricao
							//-----------
							//Indicar o numero de inscricao do contribuinte, conforme
							//indicado no campo {tpInscricao}
							//Validacao: A inscricao informada deve ser compativel com o
							//{tpInscricao}.
							If Empty(CMU->CMU_INSCPR)

								AADD(aLogErro,{"CMU_INSCPR","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 

							EndIf
						
							//nrProcJud
							//---------
							//Registro preenchido quando o Produtor Rural (pessoa fisica ou
							//segurado especial), identificado em {ideProdutor}, possuir
							//processo judicial com decisao/senten‡a determinando a nao
							//retencao, pelo adquirente, das contribuicoes incidentes sobre a
							//aquisicao de producao.
							//---------------------------------------------------------------
							//Validacao: Validar DV do numero informado. O processo deve
							//existir na tabela de PROCESSOS
							If !Empty(CMU->CMU_NRPROC)

								//Chave de busca na tabela FILHO ou Consulta padrao
								cChave := CMU->CMU_NRPROC
								xValRegTab( "C93", cChave, 1, Nil, @aLogErro, , { "CMR", "CMU_NRPROC", nRecno }  ) //CMR->CMR_DTINI) - Verificar qual data sera utilizada para validar

							EndIf

							//INICIO CMV - <notasFiscais>
							CMV->( DBSetOrder(1) )						
							cCMVKey := CMU->CMU_ID + CMU->CMU_VERSAO + CMU->CMU_INSCES + CMU->CMU_INDAQU + CMU->CMU_INSCPR
							
							lDetalhaNF := .F.
							
							If CMV->( MsSeek( xFilial("CMV") + cCMVKey ) )
							
								lDetalhaNF := .T.
								nSumVlBrut := 0
								nSumVlCont := 0
								nSumVlGilr := 0
								nSumVlSena := 0
							
								Do While !CMV->( Eof() ) .And. cCMVKey == CMV->CMV_ID + CMV->CMV_VERSAO + CMV->CMV_INSCES + CMV->CMV_INDAQU + CMV->CMV_INSCPR
								
									//serie
									//-----
									//Informar o numero de serie da nota fiscal/fatura
									If Empty(CMV->CMV_SERIE)

										AADD(aLogErro,{"CMV_SERIE","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 

									EndIf
									
									//numDocto
									//--------
									//Numero da Nota Fiscal/Fatura
									If Empty(CMV->CMV_NUMDOC)

										AADD(aLogErro,{"CMV_NUMDOC","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 

									EndIf
									
									//dtEmissaoNF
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
											nAnoApu := Val( SubStr(CMR->CMR_PERAPU,3,4) )
											nMesApu := Val( SubStr(CMR->CMR_PERAPU,1,2) )
										
											If nAnoApu <> Year(CMV->CMV_DTEMIS) .Or. nMesApu <> Month(CMV->CMV_DTEMIS)
												
												AADD(aLogErro,{"CMV_DTEMIS","000009","CMR", nRecno }) //STR0009 - "Data Inconsistente ou Vazia" 
											
											EndIf
											
								
										//Folhe de decimo terceiro salario: Formato AAAA
										Else
										
											nAnoApu := Val( Alltrim(CMR->CMR_PERAPU) )
											
											If nAnoApu <> Year(CMV->CMV_DTEMIS)
												
												AADD(aLogErro,{"CMV_DTEMIS","000009","CMR", nRecno  }) //STR0009 - "Data Inconsistente ou Vazia" 
											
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

									//vlrContribDescPR
									//----------------
									//Validacao: Se {indAquisicao} do registro correspondente for
									//igual a [1], deve corresponder a 2% do {vlrBruto}. Caso
									//contrario, preencher com zero;
									If CMV->CMV_INDAQU == "1"

										If Empty(CMV->CMV_VLCONT)

											AADD(aLogErro,{"CMV_VLCONT","000010","CMR", nRecno  }) //STR0010 - "Campo Inconsistente ou Vazio" 

										Else

											nSumVlCont += CMV->CMV_VLCONT

											If !( CMV->CMV_VLCONT == Round( (CMV->CMV_VLBRUT * nPercCont), 2) )

												AADD(aLogErro,{"CMV_VLCONT","000313","CMR", nRecno }) //STR0313 - "O valor da Contribuição Previdenciária deve correponder a 2% sobre o valor bruto da nota"

											EndIf

										EndIf
									
									Else
									
										If !Empty(CMV->CMV_VLCONT)
										
											AADD(aLogErro,{"CMV_VLCONT","000314","CMR", nRecno  }) //STR0314 - "Se {indAquisicao} do registro correspondente for igual a [2] ou [3], preencher com zero."
										
										EndIf
									
									EndIf

									//vlrGilratDescPR
									//---------------
									//Validacao: Se {indAquisicao} do registro correspondente for
									//igual a [1], deve corresponder a 0,1% do {vlrBruto}. Caso
									//contrario, preencher com zero;
									If CMV->CMV_INDAQU == "1"

										If Empty(CMV->CMV_VLGILR)

											AADD(aLogErro,{"CMV_VLGILR","000010","CMR", nRecno  }) //STR0010 - "Campo Inconsistente ou Vazio" 

										Else

											nSumVlGilr += CMV->CMV_VLGILR

											If !( CMV->CMV_VLGILR == Round( (CMV->CMV_VLBRUT * nPercGilr), 2) )

												AADD(aLogErro,{"CMV_VLGILR","000312","CMR", nRecno  }) //STR0312 - "O valor da contribuição destinada ao financiamento dos benefícios concedidos em razão do grau de incidência da incapacidade laborativa decorrente dos riscos ambientais do trabalho deve corresponder a 0,1% sobre o valor bruto da nota"

											EndIf

										EndIf
									
									Else
									
										If !Empty(CMV->CMV_VLGILR)
										
											AADD(aLogErro,{"CMV_VLGILR","000314","CMR", nRecno  }) //STR0314 - "Se {indAquisicao} do registro correspondente for igual a [2] ou [3], preencher com zero."
										
										EndIf
									
									EndIf

									//vlrSenarDescPR
									//--------------
									//Validacao: Se {indAquisicao} do registro correspondente for
									//igual a [1], deve corresponder a 0,2% do {vlrBruto}. Caso
									//contrario, preencher com zero;
									If CMV->CMV_INDAQU == "1"

										If Empty(CMV->CMV_VLSENA)

											AADD(aLogErro,{"CMV_VLSENA","000010","CMR", nRecno  }) //STR0010 - "Campo Inconsistente ou Vazio" 

										Else

											nSumVlSena += CMV->CMV_VLSENA

											If !( CMV->CMV_VLSENA == Round( (CMV->CMV_VLBRUT * nPercSena), 2) )

												AADD(aLogErro,{"CMV_VLSENA","000311","CMR", nRecno  }) //STR0311 - "O valor da contribuição destinada ao SENAR deve correponder a 0,2% sobre o valor bruto da nota"

											EndIf

										EndIf
									
									Else
									
										If !Empty(CMV->CMV_VLSENA)
										
											AADD(aLogErro,{"CMV_VLSENA","000314","CMR", nRecno  }) //STR0314 - "Se {indAquisicao} do registro correspondente for igual a [2] ou [3], preencher com zero."
										
										EndIf
									
									EndIf
								
								
									CMV->( DbSkip() )
								EndDo
							EndIf
							//FIM CMV
							
							//vlrBruto
							//--------
							//Validacao: Deve ser maior que zero. Se houver detalhamento
							//das notas fiscais, o valor deve corresponder a soma do campo
							//{vlrBruto} dos registros vinculados.
							nTotVlBrut += CMU->CMU_VLBRUT
							
							If lDetalhaNF
							
								If ( CMU->CMU_VLBRUT > (nSumVlBrut + nToleranc) .Or. CMU->CMU_VLBRUT < (nSumVlBrut - nToleranc) ) .Or. Empty(CMU->CMU_VLBRUT)
								
									AADD(aLogErro,{"CMU_VLBRUT","000315","CMR", nRecno }) //STR0315 - "Se houver detalhamento das notas fiscais, o valor deve corresponder a soma do campo correspondente dos registros vinculados."
								
								EndIf
							
							Else
							
								If Empty(CMU->CMU_VLBRUT)

									AADD(aLogErro,{"CMU_VLBRUT","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
								
								EndIf

							EndIf

							//vlrContribDescPR
							//----------------
							//Validacao: Se houver detalhamento das notas fiscais, o valor
							//deve corresponder a soma do campo {vlrContribDescPR} dos
							//registros vinculados.
							If lDetalhaNF

								If ( CMU->CMU_VLCONT > (nSumVlCont + nToleranc) .Or. CMU->CMU_VLCONT < (nSumVlCont - nToleranc) )
								
									AADD(aLogErro,{"CMU_VLCONT","000315","CMR", nRecno }) //STR0315 - "Se houver detalhamento das notas fiscais, o valor deve corresponder a soma do campo correspondente dos registros vinculados."
								
								EndIf

							Else
							
								If Empty(CMU->CMU_VLCONT)

									AADD(aLogErro,{"CMU_VLCONT","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 

								EndIf

							EndIf

							//vlrGilratDescPR
							//---------------
							//Validacao: Se houver detalhamento das notas fiscais, o valor
							//deve corresponder a soma do campo {vlrGilratDescPR} dos
							//registros vinculados.
							If lDetalhaNF
							
								If ( CMU->CMU_VLGILR > (nSumVlGilr + nToleranc) .Or. CMU->CMU_VLGILR < (nSumVlGilr - nToleranc) ) //( CMU->CMU_VLGILR <> nSumVlGilr )
								
									AADD(aLogErro,{"CMU_VLGILR","000315","CMR", nRecno }) //STR0315 - "Se houver detalhamento das notas fiscais, o valor deve corresponder a soma do campo correspondente dos registros vinculados."
								
								EndIf
							
							Else
							
								If Empty(CMU->CMU_VLGILR)

									AADD(aLogErro,{"CMU_VLGILR","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 

								EndIf

							EndIf

							//vlrSenarDescPR
							//--------------
							//Validacao: Se houver detalhamento das notas fiscais, o valor
							//deve corresponder a soma do campo {vlrSenarDescPR} dos
							//registros vinculados.
							If lDetalhaNF
							
								If ( CMU->CMU_VLSENA > (nSumVlSena + nToleranc) .Or. CMU->CMU_VLSENA < (nSumVlSena - nToleranc) ) //( CMU->CMU_VLSENA <> nSumVlSena )
								
									AADD(aLogErro,{"CMU_VLSENA","000315","CMR", nRecno }) //STR0315 - "Se houver detalhamento das notas fiscais, o valor deve corresponder a soma do campo correspondente dos registros vinculados."
								
								EndIf
							
							Else
							
								If Empty(CMU->CMU_VLSENA)

									AADD(aLogErro,{"CMU_VLSENA","000010","CMR", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 

								EndIf

							EndIf

							CMU->( DbSkip() )
						EndDo
					EndIf
					//FIM CMU
					
					//vlrTotalAquisicao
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

			CMS->( DbSkip() )
		EndDo
	EndIf
	//FIM CMS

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
/*
{Protheus.doc} TAF272Grv    
Funcao de gravacao para atender o registro S-1350 (Outras Informacoes - Aquisicao de Producao)

@param cLayout, character, Nome do Layout que esta sendo enviado
@param nOpc,    numeric,   Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
@param cFilEv,  character, Filial do ERP para onde as informacoes deverao ser importadas
@param oDados,  object,    Objeto com as informacoes a serem manutenidas ( Outras Integracoes )

@return aRet, aRet[1] - lRet: Variavel que indica se a importacao foi realizada. aRet[2] - aIncons: Array com as inconsistencias encontradas durante a importacao.

@author Daniel Magalhaes
@since 22/10/2013
@version MP11.8, MP12
*/
//-------------------------------------------------------------------
Function TAF272Grv( cLayout, nOpc, cFilEv, oXML )

Local cInfEvento := "/eSocial/evtFpAquisProducao"
Local cCmpsNoUpd := "|CMR_FILIAL|CMR_ID|CMR_VERSAO|CMR_VERANT|CMR_PROTUL|CMR_PROTPN|CMR_EVENTO|CMR_STATUS|CMR_ATIVO|"
Local nlI        := 0
Local lRet       := .F.
Local aIncons    := {}
Local aRules     := {}
Local aChave     := {}
Local oModel     := Nil

Local nCMR := 0
Local nCMS := 0
Local nCMT := 0
Local nCMU := 0
Local nCMV := 0
  
Local cCMRPath := ""
Local cCMSPath := ""
Local cCMTPath := ""
Local cCMUPath := ""
Local cCMVPath := ""

Local nGetId := 0
Local nJ     := 0
  
Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados    := {}

Default cLayout  := ""
Default nOpc     := 1
Default cFilEv   := ""
Default oXML     := Nil

oDados := oXML

Aadd( aChave, { "C", "CMR_INDAPU", cInfEvento + "/ideEvento/indApuracao", .F. } )
Aadd( aChave, { "C", "CMR_PERAPU", cInfEvento + "/ideEvento/perApuracao", .F. } )

Begin Transaction
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao para validar se a operacao desejada pode ser realizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FTafVldOpe( 'CMR', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA272', cCmpsNoUpd )		    	      				     		    	      	    		    		    		    		    																					
							
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrego array com os campos De/Para de gravacao das informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRules := TAF272Rul()								                
        		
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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³INICIO CMS - <ideEstabAdquirente>³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nCMS := 1
			cCMSPath := cInfEvento + "/infoAquisProducao/ideEstabAdquirente[" + AllTrim(Str(nCMS)) + "]"

			//Deleta as linhas existentes se for alteraca
			If nOpc == 4 .And. oDados:XPathHasNode( cCMSPath )
				For nJ := 1 to oModel:GetModel( 'MODEL_CMS' ):Length()
					oModel:GetModel( 'MODEL_CMS' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_CMS' ):DeleteLine()
				Next nJ
			EndIf 

			//Alimenta o modelo CMS
			While oDados:XPathHasNode( cCMSPath )
				
				If nOpc == 4 .Or. nCMS > 1
					// Informa que a linha está válida para que seja incluída uma nova linha
					oModel:GetModel( "MODEL_CMS" ):LVALID := .T. 

					// Inclui uma linha a cada volta do laço
					oModel:GetModel( "MODEL_CMS" ):AddLine()
				EndIf
				
				// Grava dados no model
            	oModel:LoadValue( "MODEL_CMS", "CMS_TPINSC", FTafGetVal( cCMSPath + "/tpInscricao", "C", .F., @aIncons, .T. ) )
            	oModel:LoadValue( "MODEL_CMS", "CMS_INSCES", FTafGetVal( cCMSPath + "/nrInscricao", "C", .F., @aIncons, .T. ) )
            	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³INICIO CMT - <tipoAquisicao>³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nCMT := 1
				cCMTPath := cCMSPath + "/tipoAquisicao[" + AllTrim(Str(nCMT)) + "]"

				//Deleta as linhas existentes se for alteraca
				If nOpc == 4 .And. oDados:XPathHasNode( cCMTPath )
					For nJ := 1 to oModel:GetModel( 'MODEL_CMT' ):Length()
						oModel:GetModel( 'MODEL_CMT' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CMT' ):DeleteLine()
					Next nJ
				EndIf
				
				//Alimenta o modelo CMT
				While oDados:XPathHasNode( cCMTPath )

					If nOpc == 4 .Or. nCMT > 1
						// Informa que a linha está válida para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_CMT" ):LVALID := .T. 

						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_CMT" ):AddLine()
					EndIf
					
					// Grava dados no model
					oModel:LoadValue( "MODEL_CMT", "CMT_INDAQU", FTafGetVal( cCMTPath + "/indAquisicao"     , "C", .F., @aIncons, .T. ) )
					oModel:LoadValue( "MODEL_CMT", "CMT_VLAQUI", FTafGetVal( cCMTPath + "/vlrTotalAquisicao", "N", .F., @aIncons, .T. ) )
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³INICIO CMU - <ideProdutor>³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nCMU := 1
					cCMUPath := cCMTPath + "/ideProdutor[" + AllTrim(Str(nCMU)) + "]"
					
					//Deleta as linhas existentes se for alteraca
					If nOpc == 4 .And. oDados:XPathHasNode( cCMUPath )
						For nJ := 1 to oModel:GetModel( 'MODEL_CMU' ):Length()
							oModel:GetModel( 'MODEL_CMU' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_CMU' ):DeleteLine()
						Next nJ
					EndIf
					
					While oDados:XPathHasNode( cCMUPath )

						If nOpc == 4 .Or. nCMU > 1
							// Informa que a linha está válida para que seja incluída uma nova linha
							oModel:GetModel( "MODEL_CMU" ):LVALID := .T. 

							// Inclui uma linha a cada volta do laço
							oModel:GetModel( "MODEL_CMU" ):AddLine()
						EndIf

						// Grava dados no model
						oModel:LoadValue( "MODEL_CMU", "CMU_TPINSC", FTafGetVal( cCMUPath + "/tpInscricao"     , "C", .F., @aIncons, .T. ) )
						oModel:LoadValue( "MODEL_CMU", "CMU_INSCPR", FTafGetVal( cCMUPath + "/nrInscricao"     , "C", .F., @aIncons, .T. ) )
						oModel:LoadValue( "MODEL_CMU", "CMU_VLBRUT", FTafGetVal( cCMUPath + "/vlrBruto"        , "N", .F., @aIncons, .T. ) )
						oModel:LoadValue( "MODEL_CMU", "CMU_VLCONT", FTafGetVal( cCMUPath + "/vlrContribDescPR", "N", .F., @aIncons, .T. ) )
						oModel:LoadValue( "MODEL_CMU", "CMU_VLGILR", FTafGetVal( cCMUPath + "/vlrGilratDescPR" , "N", .F., @aIncons, .T. ) )
						oModel:LoadValue( "MODEL_CMU", "CMU_VLSENA", FTafGetVal( cCMUPath + "/vlrSenarDescPR"  , "N", .F., @aIncons, .T. ) )

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³INICIO CMV - <notasFiscais>³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
						nCMV := 1
						cCMVPath := cCMUPath + "/notasFiscais[" + AllTrim(Str(nCMV)) + "]"

						//Deleta as linhas existentes se for alteraca
						If nOpc == 4 .And. oDados:XPathHasNode( cCMVPath )
							For nJ := 1 to oModel:GetModel( 'MODEL_CMV' ):Length()
								oModel:GetModel( 'MODEL_CMV' ):GoLine(nJ)
								oModel:GetModel( 'MODEL_CMV' ):DeleteLine()
							Next nJ
						EndIf
						
						While oDados:XPathHasNode( cCMVPath )

							If nOpc == 4 .Or. nCMV > 1
								// Informa que a linha está válida para que seja incluída uma nova linha
								oModel:GetModel( "MODEL_CMV" ):LVALID := .T. 

								// Inclui uma linha a cada volta do laço
								oModel:GetModel( "MODEL_CMV" ):AddLine()
							EndIf
							
							// Grava dados no model
							oModel:LoadValue( "MODEL_CMV", "CMV_SERIE ", FTafGetVal( cCMVPath + "/serie"           , "C", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMV", "CMV_NUMDOC", FTafGetVal( cCMVPath + "/numDocto"        , "C", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMV", "CMV_DTEMIS", FTafGetVal( cCMVPath + "/dtEmissaoNF"     , "D", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMV", "CMV_VLBRUT", FTafGetVal( cCMVPath + "/vlrBruto"        , "N", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMV", "CMV_VLCONT", FTafGetVal( cCMVPath + "/vlrContribDescPR", "N", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMV", "CMV_VLGILR", FTafGetVal( cCMVPath + "/vlrGilratDescPR" , "N", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMV", "CMV_VLSENA", FTafGetVal( cCMVPath + "/vlrSenarDescPR"  , "N", .F., @aIncons, .T. ) )
						
							nCMV++
							cCMVPath := cCMUPath + "/notasFiscais[" + AllTrim(Str(nCMV)) + "]"
						EndDo
						
						//ÚÄÄÄÄÄÄÄ¿
						//³FIM CMV³
						//ÀÄÄÄÄÄÄÄÙ

						If oDados:XPathHasNode( cCMUPath + "/infoProcJudicial" )
				
							oModel:LoadValue( "MODEL_CMU", "CMU_NRPROC", FTafGetVal( FGetIdInt( "", "nrProcJud", "J", cCMUPath + "/infoProcJudicial/nrProcJud"),"C", .T., @aIncons, .F. ) )							
				
						EndIf

						nCMU++
						cCMUPath := cCMTPath + "/ideProdutor[" + AllTrim(Str(nCMU)) + "]"
					EndDo
					//ÚÄÄÄÄÄÄÄ¿
					//³FIM CMU³
					//ÀÄÄÄÄÄÄÄÙ
					
					nCMT++
					cCMTPath := cCMSPath + "/tipoAquisicao[" + AllTrim(Str(nCMT)) + "]"
				EndDo            	
				//ÚÄÄÄÄÄÄÄ¿
				//³FIM CMT³
				//ÀÄÄÄÄÄÄÄÙ            	
            	
            	nCMS++
            	cCMSPath := cInfEvento + "/infoAquisProducao/ideEstabAdquirente[" + AllTrim(Str(nCMS)) + "]"
            EndDo
			//ÚÄÄÄÄÄÄÄ¿
			//³FIM CMS³
			//ÀÄÄÄÄÄÄÄÙ

		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetiva a operacao desejada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FWFormCommit( oModel )	 
		lRet := .T.							 			   
		
		oModel:DeActivate()		         			    							
	EndIf  
End Transaction  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 ) 
aRules := Nil

aSize( aChave, 0 ) 
aChave := Nil

oModel := Nil
      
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
Static Function TAF272Rul()
                                 
Local aRull := {}
Local cInfEvento := "/eSocial/evtFpAquisProducao"

Aadd( aRull, { "CMR_INDAPU", cInfEvento + "/ideEvento/indApuracao", "C", .F. } ) //indApuracao
Aadd( aRull, { "CMR_PERAPU", cInfEvento + "/ideEvento/perApuracao", "C", .F. } ) //perApuracao
	                      
Return ( aRull )