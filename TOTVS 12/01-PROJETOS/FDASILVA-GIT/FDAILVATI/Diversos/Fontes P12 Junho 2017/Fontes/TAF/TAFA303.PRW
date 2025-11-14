#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA303.CH'     

/*/{Protheus.doc} TAFA303
Cadastro MVC para atender o registro S-1399 (Eventos Periódicos - Fechamento) do e-Social.

@author Paulo Sérgio V.B. Santana
@since 10/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA303()
Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Receita de Atividades Concomitantes 
oBrw:SetAlias( 'CUO')
oBrw:SetMenuDef( 'TAFA303' )

oBrw:SetFilterDefault( "CUO_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )

oBrw:AddLegend( "CUO_EVENTO == 'I' ", "GREEN", STR0006 )
oBrw:AddLegend( "CUO_EVENTO == 'A' ", "YELLOW", STR0007 )
oBrw:AddLegend( "CUO_EVENTO == 'E' ", "RED", STR0008 )


oBrw:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef                                     
Funcao generica MVC com as opcoes de menu

@author Paulo Sérgio V.B. Santana
@since 10/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()
Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF303Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf303Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'CUO', 'TAFA303' )" , "3" } )
Aadd( aFuncao, { "" , "Taf303Prg" , "4" } )   

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA303' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA303" , , aFuncao)
EndIf
Return( aRotina )      
//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model 

@author Paulo Sérgio V.B. Santana
@since 10/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	
Local oStruCUO := FWFormStruct( 1, 'CUO' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel := MPFormModel():New('TAFA303',,,{|oModel| SaveModel(oModel)} )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCUO:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_CUO', /*cOwner*/, oStruCUO)
oModel:GetModel( 'MODEL_CUO' ):SetPrimaryKey( { 'CUO_FILIAL' , 'CUO_ID', 'CUO_VERSAO' } )


Return oModel             


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View 

@author Paulo Sérgio V.B. Santana
@since 10/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel		:= FWLoadModel( 'TAFA303' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruCUO	:= FWFormStruct( 2, 'CUO' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_CUO', oStruCUO, 'MODEL_CUO' )

oView:EnableTitleView( 'VIEW_CUO',  STR0001 ) //Receita de Atividades Concomitantes 

oView:CreateHorizontalBox( 'FIELDSCUO', 100 )

oView:SetOwnerView( 'VIEW_CUO', 'FIELDSCUO' )


lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCUO, 'CUO')
EndIf


Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Paulo Sérgio V.B. Santana
@since 10/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)
                     
Local cVerAnt    := ""  
Local cProtocolo := ""
Local cVersao    := ""  
Local cChvRegAnt := ""
Local cEvento		:= ""
Local nOperation := oModel:GetOperation()

Local nlI, nlY   := 0   
Local aGrava     := {}

Local oModelCUO  := Nil

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CUO', 'CUO_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 
	    	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CUO->( DbSetOrder( 1 ) )
 	    If CUO->( MsSeek( xFilial( 'CUO' ) + FWFLDGET("CUO_ID") + FWFLDGET("CUO_VERSAO") +  '1' ) ) // Ja esta posicionado no registro correto
	    		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CUO->CUO_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
				   	Aviso( STR0009, STR0010+CRLF+CRLF+STR0011, { STR0012 } )
				Else
			        
					oModelCUO := oModel:GetModel( 'MODEL_CUO' )     
											
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt    := oModelCUO:GetValue( "CUO_VERSAO" )				
					cProtocolo := oModelCUO:GetValue( "CUO_PROTUL" )				
					cEvento := oModelCUO:GetValue( "CUO_EVENTO" )				
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To 1
						For nlY := 1 To Len( oModelCUO:aDataModel[ nlI ] )			
							Aadd( aGrava, { oModelCUO:aDataModel[ nlI, nlY, 1 ], oModelCUO:aDataModel[ nlI, nlY, 2 ] } )
						Next
					Next	       						
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
					For nlI := 1 To Len( aGrava )	
						oModel:LoadValue( 'MODEL_CUO', aGrava[ nlI, 1 ], CUO->&( aGrava[ nlI, 1 ] ) )
					Next                        
							
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³ 
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oModel:LoadValue( 'MODEL_CUO', 'CUO_ATIVO', "2" )   
					FwFormCommit( oModel )		
					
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
						oModel:LoadValue( 'MODEL_CUO', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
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
					oModel:LoadValue( 'MODEL_CUO', 'CUO_VERSAO', cVersao )  
					oModel:LoadValue( 'MODEL_CUO', 'CUO_VERANT', cVerAnt )									          				    
					oModel:LoadValue( 'MODEL_CUO', 'CUO_PROTPN', cProtocolo )									          						
					oModel:LoadValue( 'MODEL_CUO', 'CUO_PROTUL', "" )									          				
					
					If nOperation == MODEL_OPERATION_DELETE 		
						oModel:LoadValue( 'MODEL_CUO', 'CUO_EVENTO', "E" )                                               		                    		
					Else
						If cEvento == "E"
							oModel:LoadValue( 'MODEL_CUO', 'CUO_EVENTO', "I" )
						Else
							oModel:LoadValue( 'MODEL_CUO', 'CUO_EVENTO', "A" )
						EndIf                                               		                    
					EndIf    
					FwFormCommit( oModel )
				EndIf
			Else         
				cChvRegAnt := CUO->CUO_ID + CUO->CUO_VERANT             
				If CUO->CUO_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( STR0002, STR0003, { STR0004, STR0005 }, 1 ) == 2 // ##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior?" ##"Excluir" ##"Manter"
	                		cChvRegAnt := ""
						EndIf			
					Else
	                	oModel:LoadValue( "MODEL_CUO", "CUO_EVENTO", "A" )
	                EndIf				
				EndIf
				
				If !Empty( cChvRegAnt )
					TAFAltStat( 'CUO', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If CUO->CUO_EVENTO == "A" .Or. CUO->CUO_EVENTO == "E"
							TAFRastro( 'CUO', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf	 
		EndIf			
	EndIf      
			
End Transaction 

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF303Xml
Funcao de geracao do XML para atender o registro S-1399
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-1399

@author Paulo Sérgio V.B. Santana
@since 14/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF303Xml(cAlias,nRecno,nOpc,lJob)
Local cXml    := ""
Local cLayout := "1399"
Local cReg		:= "FpFechamento"
Local aMensal := {CUO->CUO_INDAPU,CUO->CUO_PERAPU}

cXml +=	"<infoFechamento>"
cXml += 		xTafTag("evtRemuneracao",xFunTrcSN(CUO->CUO_REMUN,1))
cXml +=		xTafTag("evtPagamentosDiversos",xFunTrcSN(CUO->CUO_PAGDIV,1))
cXml +=		xTafTag("evtServTomadosCMO",xFunTrcSN(CUO->CUO_SRVTCM,1))
cXml +=		xTafTag("evtServPrestadosCMO",xFunTrcSN(CUO->CUO_SRVPCM,1))
cXml +=		xTafTag("evtServTomadosCOOP",xFunTrcSN(CUO->CUO_SRVTCO,1))
cXml +=		xTafTag("evtServPrestadosCOOP",xFunTrcSN(CUO->CUO_SRVPCO,1))
cXml +=		xTafTag("evtAquisProdRural",xFunTrcSN(CUO->CUO_AQUPRU,1))
cXml +=		xTafTag("evtComercProducao",xFunTrcSN(CUO->CUO_COMPRO,1))
cXml +=		xTafTag("evtRepasseClubeFutebol",xFunTrcSN(CUO->CUO_REPACF,1))
cXml +=		xTafTag("evtInfoDesoneracao",xFunTrcSN(CUO->CUO_INFDES,1))
cXml +=		xTafTag("evtReceitaAtivConcomitantes",xFunTrcSN(CUO->CUO_RECCON,1))
cXml +=	"</infoFechamento>"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CUO", cLayout,cReg, aMensal)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF303Grv    
Funcao de gravacao para atender o registro S-1399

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

@author Paulo Sérgio V.B. Santana
@since 14/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF303Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd	:= "|CUO_FILIAL|CUO_ID|CUO_VERSAO|CUO_VERANT|CUO_PROTPN|CUO_EVENTO|CUO_STATUS|CUO_ATIVO|"
Local nIndChv		:= 2
Local nIndIDVer	:= 1
Local nlI           	:= 0  
Local lRet 	    	:= .F. 			
Local aIncons		:= {} 			
Local aRules 	   	:= {} 
Local aChave  	:= {} 
Local cCabec      := "/eSocial/evtFpFechamento"

Local oModel  	:= Nil 

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  	:= {}

Default cLayout	:= ""
Default nOpc 	:= 1 			
Default cFilEv 	:= ""			
Default oXML	:= Nil 			

oDados := oXML
Aadd( aChave, { "C", "CUO_INDAPU", cCabec + "/ideEvento/indApuracao", .F. } )
Aadd( aChave, { "C", "CUO_PERAPU", cCabec + "/ideEvento/perApuracao", .F. } )	            

Begin Transaction	
	
	//Funcao para validar se a operacao desejada pode ser realizada
		If FTafVldOpe( "CUO", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA303", cCmpsNoUpd, nIndIDVer, .F.)
	   	      				     		    	      	    		    		    		    		    																						        		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrego array com os campos De/Para de gravacao das informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRules := TAF303Rul( )								                

			   	oModel:LoadValue( "MODEL_CUO", "CUO_FILIAL", CUO->CUO_FILIAL )															
	            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_CUO", aRules[ nlI , 01 ], FTafGetVal( aRules[ nlI , 02 ], aRules[nlI , 03], aRules[nlI , 04], @aIncons, .F., , aRules[ nlI , 01 ] ) )
				Next			        							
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
aRules     := Nil

aSize( aChave, 0 ) 
aChave     := Nil    

oModel     := Nil

Return { lRet, aIncons } 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF303Rul           

Regras para gravacao das informacoes do registro S-1399 do E-Social

@Return	
aRull  - Regras para a gravacao das informacoes


@author Paulo V.B. Santana
@since 15/01/2014
@version 1.0

/*/                        	
//-------------------------------------------------------------------

Static Function TAF303Rul( )
                                 
Local aRull     := {}          
Local cCabec  := "/eSocial/evtFpFechamento/infoFechamento"
				   			  			   			  
//Regras de Inclusao dos campos da tabela de Fechamento                            
Aadd( aRull, { "CUO_INDAPU",  "/eSocial/evtFpFechamento/ideEvento/indApuracao", "C", .F. } )  
					
Aadd( aRull, { "CUO_PERAPU",  "/eSocial/evtFpFechamento/ideEvento/perApuracao","C", .F. } )

Aadd( aRull, { "CUO_REMUN", +;
				    xFunTrcSN( TAFExisTag(cCabec + "/evtRemuneracao") , 2), "C", .T. } ) 

Aadd( aRull, { "CUO_PAGDIV", +;    
					 xFunTrcSN( TAFExisTag(cCabec +"/evtPagamentosDiversos") , 2), "C", .T. } ) 

Aadd( aRull, { "CUO_SRVTCM",  +;
					xFunTrcSN( TAFExisTag(cCabec + "/evtServTomadosCMO"),2), "C", .T. } )    	       
					
Aadd( aRull, { "CUO_SRVPCM",  +;
					xFunTrcSN( TAFExisTag(cCabec + "/evtServPrestadosCMO"),2), "C", .T. } )  
			
Aadd( aRull, { "CUO_SRVTCO",  +;
					xFunTrcSN( TAFExisTag(cCabec + "/evtServTomadosCOOP"),2), "C", .T. } )    
					
Aadd( aRull, { "CUO_SRVPCO",  +;
					xFunTrcSN( TAFExisTag(cCabec + "/evtServPrestadosCMO"),2), "C", .T. } )     
					
Aadd( aRull, { "CUO_AQUPRU",  +;
					xFunTrcSN( TAFExisTag(cCabec + "/evtAquisProdRural"),2), "C", .T. } )      

Aadd( aRull, { "CUO_COMPRO",  +;
					xFunTrcSN( TAFExisTag(cCabec + "/evtComercProducao"),2), "C", .T. } )  
					
Aadd( aRull, { "CUO_REPACF",  +;
					xFunTrcSN( TAFExisTag(cCabec + "/evtRepasseClubeFutebol"),2), "C", .T. } )       

Aadd( aRull, { "CUO_INFDES",  +;
					xFunTrcSN( TAFExisTag(cCabec + "/evtInfoDesoneracao"),2), "C", .T. } )    

Aadd( aRull, { "CUO_RECCON",  +;
					xFunTrcSN( TAFExisTag(cCabec + "/evtReceitaAtivConcomitantes"),2), "C", .T. } )      
					
Return ( aRull )


//-------------------------------------------------------------------
/*/{Protheus.doc} Taf303Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Paulo V.B. Santana
@since 13/01/2014
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf303Vld(cAlias,nRecno,nOpc,lJob)
Local aLogErro	:= {} 
Local aDadosUtil	:= {}    
Local cChave   	:= "" 
Local lachou     	:= .F.  
Local i          	:= 0 
Local cClastrb   	:= Posicione("C1E",3, xFilial ("C1E")+SM0->M0_CODFIL,"C1E_CLAFIS")  //Verifica a classificação tributária, pois caso a classificação tributária para os campos CUO_INFDES e CUO_RECCON, não seja a especificada no manual e-social não é necessário executar a validação.       
Local aCampos 	:=	{	{ 	"C91", "CUO_REMUN" ,	""		},;
							{ 	"CRW", "CUO_PAGDIV",	""		},;
	                		{	"CMN",	"CUO_SRVTCM",	"S1310"},;     
	                		{	"CMN",	"CUO_SRVPCM",	"S1320"},;
	                 		{ 	"CMN",	"CUO_SRVTCO",	"S1330"},; 
	                 		{ 	"CMN",	"CUO_SRVPCO",	"S1340"},;
	                 		{	"CMR",	"CUO_AQUPRU",	"" 		},;
	                 		{	"C8Q",	"CUO_COMPRO",	""		},;
	                 		{	"C9B",	"CUO_REPACF",	""  	}} 
                 			     
                 			     /******************************************************************************************************************************************************************
                 			     ||  Falta criar as tabelas do layout S-1380 e S-1390 para válidar os campos abaixo.                                                                                   ||
                 			     ||	{ "CRR" ,"CUO_INFDES", "" },;  //O preenchimento do campo é exclusivo por empresa cuja classificação tributária seja igual a [05,12].||
                 			     ||	{ "CRV" ,"CUO_RECCON",""  }} //O preenchimento do campo é exclusivo para empresa cuja classificação tributária seja igual a [03].  ||
                 			     ******************************************************************************************************************************************************************/
                 			   

Default lJob   	:= .F. 
Default nRecno := (cAlias)->(Recno())

If (CUO->CUO_STATUS $ (' 1'))	  
   
   //Valida o perApuracao
	If Empty(CUO->CUO_PERAPU)
		AADD(aLogErro,{"CUO_PERAPU","000010","CUO", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If CUO->CUO_INDAPU == "1"
			If Left(CUO->CUO_PERAPU,2) < "01" .Or. Left(CUO->CUO_PERAPU,2) > "12" .Or. Len(AllTrim(CUO->CUO_PERAPU)) <> 6 //Formato MMAAAA
				AADD(aLogErro,{"CUO_PERAPU","000318","CUO", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		ElseIf CUO->CUO_INDAPU == "2"
			If Len(AllTrim(CUO->CUO_PERAPU)) <> 4 //Formato AAAA
				AADD(aLogErro,{"CUO_PERAPU","000318","CUO", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		EndIf
	EndIf
	   
 	/***********************************************************************************************
	** Valida Registro do Cadastro de Complemento de Empresa                             **
	***********************************************************************************************/    
	cChave:= AllTrim(SM0->M0_CODFIL)
	xValRegTab("C1E",cChave,3,,@aLogErro,,{ "CUO", "C1E_CODFIL", nRecno })     
   
	/**********************************************************************************
	** Validação_dos_Campos_do_aCampos                                           	**
	**	Se o campo for igual a Sim (1) deve existir um evento relaciondo ao campo 	**
	**	dentro do período de apuração. Caso contrário, não deve existir o evento  	**
	**	referente ao campo dentro do período de puração.**                           **
	**********************************************************************************/	                                                             
	For i :=1 to len(aCampos)
		cAlias:=aCampos[ i ][1]
		dbSelectarea(cAlias)
    	(cAlias)->(dbSetorder(1))
    	(cAlias)->(dbGotop())
       while !(cAlias)->(eof()) .and. !lachou               
    		    
    		/********************************************** ***************************************************
			** Campos não obrigatorios serao validados somente se não estiverem vazios  **
			*************************************************************************************************/
			If ( aCampos[ i ][2]=="CUO_RECCON" .and. empty(CUO->CUO_RECCON) ) .Or. aCampos[ i ][2] <> "CUO_RECCON"
    		                                                                                                                                                                                                                             
    			/********************************************************************************************************
				** Caso o campo seja CUO_INFDES ou CUO_RECCON apenas será feita a validação  **
				** caso a classificação tributária seja a especificada no manual do e-social (S-1399) **
				********************************************************************************************************/ 
				If  ( !aCampos[ i ][2]$("CUO_INFDES|CUO_RECCON") ) .OR. (aCampos[ i ][2]=="CUO_INFDES" .AND. cClastrb $ ("05|12")) .OR. (aCampos[ i ][2]=="CUO_RECCON" .AND. cClastrb $ ("03"))    
    		         
    					/********************************************************************************************************
						** Verifico se existe um regitro válido para este evento e se o registro é referente ao **
						**	mesmo período do registro em validação                                                                     **
		   				********************************************************************************************************/
    				If (cAlias)->&(cAlias + "_STATUS") $ ('2|3|4') .AND. (cAlias)->&(cAlias + "_PERAPU") == CUO->CUO_PERAPU 
    					If aCampos[ i ][1]=="CMN"  
    						If aCampos[ i ][3]==Alltrim(CMN->CMN_NOMEVE) //Verifico o campo CMN_NOMEVE refere-se ao evento correto, pois a tabela CMN é utilizada para diferentes eventos.
    							lAchou:=.T.
    				   		else
    				   			lAchou:=.F.	
    				   		Endif
    		   			Else
    		   				lAchou:=.T. 
    					endif				
    		        endif
				 endif
    		
    			(cAlias)->(dbskip())

    		Endif
    				 
    	end 
    	
        /****************************************************************************************************************
        ** É gerado  log de erro, caso NÃO ENCONTRE informações referente ao campo informado **
        ** como "1=Sim", ou ENCONTRE informações referente ao campo informado como "2=Não   ** 
        ****************************************************************************************************************/
    	If (&("CUO->"+aCampos[ i ][2]) =="1".and. !lachou) .or. (&("CUO->"+aCampos[ i ][2]) =="2" .and. lachou)  		
			AADD(aLogErro,{aCampos[ i ][2],"000434", "CUO",nRecno })
		Endif                                            
		lAchou:=.F.
	next	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aLogErro)>0	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("CUO",.F.)
	    CUO->CUO_STATUS := "1" 
	    MsUnlock()    
	Else
		RecLock("CUO",.F.)
	    CUO->CUO_STATUS := "0" 
	    MsUnlock()        
	EndIf

Else
	AADD(aLogErro,{"CUO","000305", "CUO", nRecno })   
EndIf	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)



//-------------------------------------------------------------------
/*/{Protheus.doc} Taf303Prg

Funcao que Mostra o pergunte e chama a geração automatica do registro.

@param
@return 
@author Leandro Prado 
@since 07/05/2014
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf303Prg()
	If Pergunte("TAF303PER",.T.)
		Taf303Ger(ALLTRIM(STR(MV_PAR01)), ALLTRIM(MV_PAR02), .T.)        
	EndIf
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} Taf303Ger

Funcao que gera automaticamente um registro se baseando nas informações na base de dados.

@param cInd - Indicador do periodo (1 - Folha Mensal; 2 - Décimo Terceiro)
		cPer - Periodo
		lMsg - Mostra Msg caso já tenha fechamento para o periodo informado.
@return lRet - Falso se tiver fechamento para o período informado. True caso contrario.

@author Leandro Prado 
@since 07/05/2014
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf303Ger(cInd, cPer, lMsg)
Local aCampos 	:=	{	{ 	"C91", 2, "CUO_REMUN" ,	""		, "2"},;
							{ 	"CRW", 2, "CUO_PAGDIV",	""		, "2"},;
	                		{	"CMN",	2, "CUO_SRVTCM",	"S1310", "2"},;     
	                		{	"CMN",	2, "CUO_SRVPCM",	"S1320", "2"},;
	                 		{ 	"CMN",	2, "CUO_SRVTCO",	"S1330", "2"},; 
	                 		{ 	"CMN",	2, "CUO_SRVPCO",	"S1340", "2"},;
	                 		{	"CMR",	2, "CUO_AQUPRU",	"" 		, "2"},;
	                 		{	"C8Q",	2, "CUO_COMPRO",	""		, "2"},;
	                 		{	"C9B",	2, "CUO_REPACF",	""  	, "2"},;
	                 		{	"CRR",	2, "CUO_INFDES",	""		, "2"},;
	                 		{	"CRV",	2, "CUO_RECCON",	""  	, "2"}}

Local i := 0
Local cChv := ""
Local cChvCmp := ""
Local cNomEve := ""
Local lRet := .T.

Default cInd := ""
Default cPer := ""
Default lMsg := .F.

("CUO")->(DbSetOrder(2))
If !("CUO")->(MsSeek(xFilial("CUO") + cInd + cPer + "1")) 
	For i := 1 to Len(aCampos)
		(aCampos[i, 1])->(DbSetOrder(aCampos[i,2]))
		If (aCampos[i, 1])->(MsSeek(xFilial(aCampos[i, 1]) + aCampos[i, 4] + cInd + cPer)) 
			cChv := xFilial(aCampos[i, 1]) + aCampos[i, 4] + cInd + cPer
			
			cChvCmp := xFilial(aCampos[i, 1]) + aCampos[i, 4] + &(aCampos[i, 1] + '->' + aCampos[i, 1] + "_INDAPU") ;
													 		  	+ &(aCampos[i, 1] + '->' + aCampos[i, 1] + "_PERAPU")
			
			While !(aCampos[i, 1])->(Eof()) .And. (cChv = cChvCmp)
				If  !Empty(aCampos[i, 4])
					cNomEve := &(aCampos[i, 1] + '->' + aCampos[i, 1] + "_NOMEVE")
				Else
					cNomEve := ""
				EndIf
				If &(aCampos[i, 1] + '->' + aCampos[i, 1] + "_ATIVO") = '1' .And. &(aCampos[i, 1] + '->' + aCampos[i, 1] + "_STATUS") $ ' 2349'
					aCampos[i, 5] := "1"
				EndIf
				(aCampos[i, 1])->(dbSkip())
				
				cChvCmp := xFilial(aCampos[i, 1]) + cNomEve + &(aCampos[i, 1] + '->' + aCampos[i, 1] + "_INDAPU") ;
													 		  	+ &(aCampos[i, 1] + '->' + aCampos[i, 1] + "_PERAPU")
			EndDo
			 
		EndIf
	Next	                 		
	
	Begin Transaction 
		If RecLock("CUO",.T.)
			CUO->CUO_FILIAL := xFilial("CUO")
			CUO->CUO_ID 	  := GetSx8Num("CUO","CUO_ID")
			CUO->CUO_VERSAO := xFunGetVer()
			CUO->CUO_INDAPU := cInd
			CUO->CUO_PERAPU := cPer
			CUO->CUO_REMUN  := aCampos[1, 5]
			CUO->CUO_PAGDIV := aCampos[2, 5]
			CUO->CUO_SRVTCM := aCampos[3, 5]
			CUO->CUO_SRVPCM := aCampos[4, 5]
			CUO->CUO_SRVTCO := aCampos[5, 5]
			CUO->CUO_SRVPCO := aCampos[6, 5]
			CUO->CUO_AQUPRU := aCampos[7, 5]
			CUO->CUO_COMPRO := aCampos[8, 5]
			CUO->CUO_REPACF := aCampos[9, 5]
			CUO->CUO_INFDES := aCampos[10, 5]
			CUO->CUO_RECCON := aCampos[11, 5]
			CUO->CUO_EVENTO := "I"
			CUO->CUO_ATIVO  := "1"
			CUO->(MsUnlock())
		EndIf
	End Transaction
Else
	If lMsg
			Aviso( "Registro Existente", "Já existe registro ativo para esse período. Não será possível criar um registro automatico.", { "Fechar" } )
	EndIf
	lRet := .F.
EndIf
Return lRet