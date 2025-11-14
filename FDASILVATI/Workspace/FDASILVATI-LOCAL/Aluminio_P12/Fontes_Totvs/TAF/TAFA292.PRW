#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA292.CH'          

//--------------------------------------------------------------------
/*/{Protheus.doc} TAFA292
Cadastro MVC para atender o registro S-1390 (Eventos Periódicos - Receita de Atividades Concomitantes) do e-Social.

@author Paulo Sérgio V.B. Santana
@since 24/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA292()

Local cTitulo, cMensagem	:= ""
Local oBrw	:=  FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0013 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0014 }, 3 ) // #"Encerrar"
	
Else
	oBrw:SetDescription( STR0001 ) //Receita de Atividades Concomitantes 
	oBrw:SetAlias( 'CRV')
	oBrw:SetMenuDef( 'TAFA292' )
	oBrw:SetFilterDefault( "CRV_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	
	oBrw:AddLegend( "CRV_EVENTO == 'I' ", "GREEN", STR0006 ) //"Registro Incluído"
	oBrw:AddLegend( "CRV_EVENTO == 'A' ", "YELLOW", STR0007 ) //"Registro Alterado"
	oBrw:AddLegend( "CRV_EVENTO == 'E' ", "RED", STR0002 ) //"Registro Excluído"
	
	oBrw:Activate()
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef                                     
Funcao generica MVC com as opcoes de menu

@author Paulo Sérgio V.B. Santana
@since 21/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()

Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF292Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf292Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'CRV', 'TAFA292' )" , "3" } )   

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0008 Action 'VIEWDEF.TAFA292' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA292" , , aFuncao)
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

Local oStruCRV:= FWFormStruct( 1, 'CRV' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel 	:= MPFormModel():New("TAFA292",,,{|oModel| SaveModel(oModel)})

/*lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCRV:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf*/

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_CRV', /*cOwner*/, oStruCRV)
oModel:GetModel( 'MODEL_CRV' ):SetPrimaryKey( { 'CRV_FILIAL' , 'CRV_ID', 'CRV_VERSAO' } )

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

Local oModel		:= FWLoadModel( 'TAFA292' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruCRV	:= FWFormStruct( 2, 'CRV' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_CRV', oStruCRV, 'MODEL_CRV' )
oView:EnableTitleView( 'VIEW_CRV',  STR0001 ) //Receita de Atividades Concomitantes 
oView:CreateHorizontalBox( 'FIELDSCRV', 100 )
oView:SetOwnerView( 'VIEW_CRV', 'FIELDSCRV' )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCRV, 'CRV')
EndIf

Return oView      

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Paulo Sérgio V.B. Santana
@since 24/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)
                     
Local cVerAnt    	:= ""  
Local cProtocolo 	:= ""
Local cVersao    	:= ""  
Local cChvRegAnt 	:= ""
Local cEvento		:= ""
Local nOperation 	:= oModel:GetOperation()

Local nlI, nlY   	:= 0   
Local aGrava     	:= {}

Local oModelCRV  	:= Nil

Local lRetorno	:= .T.

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CRV', 'CRV_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 
	    	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CRV->( DbSetOrder( 1 ) )
 	    If CRV->( MsSeek( xFilial( 'CRV' ) + FWFLDGET("CRV_ID") + FWFLDGET("CRV_VERSAO") +  '1' ) ) // Ja esta posicionado no registro correto
	    		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CRV->CRV_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
					lRetorno := .F.	
				Else
		       
		        
					oModelCRV := oModel:GetModel( 'MODEL_CRV' )     
											
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt    := oModelCRV:GetValue( "CRV_VERSAO" )				
					cProtocolo := oModelCRV:GetValue( "CRV_PROTUL" )				
					cEvento := oModelCRV:GetValue( "CRV_EVENTO" )				
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas                                                 ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que                                               ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,                                              ³ 
					//³nao devem ser consideradas neste momento                                                                                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To 1
						For nlY := 1 To Len( oModelCRV:aDataModel[ nlI ] )			
							Aadd( aGrava, { oModelCRV:aDataModel[ nlI, nlY, 1 ], oModelCRV:aDataModel[ nlI, nlY, 2 ] } )
						Next
					Next	       						
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
					For nlI := 1 To Len( aGrava )	
						oModel:LoadValue( 'MODEL_CRV', aGrava[ nlI, 1 ], CRV->&( aGrava[ nlI, 1 ] ) )
					Next                        
							
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³ 
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oModel:LoadValue( 'MODEL_CRV', 'CRV_ATIVO', "2" )   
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
						oModel:LoadValue( 'MODEL_CRV', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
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
					oModel:LoadValue( 'MODEL_CRV', 'CRV_VERSAO', cVersao )  
					oModel:LoadValue( 'MODEL_CRV', 'CRV_VERANT', cVerAnt )									          				    
					oModel:LoadValue( 'MODEL_CRV', 'CRV_PROTPN', cProtocolo )									          						
					oModel:LoadValue( 'MODEL_CRV', 'CRV_PROTUL', "" )									          				
					
					If nOperation == MODEL_OPERATION_DELETE 		
						oModel:LoadValue( 'MODEL_CRV', 'CRV_EVENTO', "E" )                                               		                    		
					Else
						If cEvento == "E"
							oModel:LoadValue( 'MODEL_CRV', 'CRV_EVENTO', "I" )
						Else
							oModel:LoadValue( 'MODEL_CRV', 'CRV_EVENTO', "A" )
						EndIf                                               		                    
					EndIf    
					FwFormCommit( oModel )
				EndIf
			Else         
				cChvRegAnt := CRV->CRV_ID + CRV->CRV_VERANT             
				If CRV->CRV_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( STR0002, STR0003, { STR0004, STR0005 }, 1 ) == 2 // ##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior?" ##"Excluir" ##"Manter"
	                		cChvRegAnt := ""
						EndIf			
					Else
	                	oModel:LoadValue( "MODEL_CRV", "CRV_EVENTO", "A" )
	                EndIf				
				EndIf
				
				If !Empty( cChvRegAnt )
					TAFAltStat( 'CRV', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If CRV->CRV_EVENTO == "A" .Or. CRV->CRV_EVENTO == "E"
							TAFRastro( 'CRV', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf	 
		EndIf			
	EndIf      
			
End Transaction 

If !lRetorno 
	// Define a mensagem de erro que será exibida após o Return do SaveModel
	TAFMsgDel(oModel)
EndIf

Return ( lRetorno )

//----------------------------------------------------------------------
/*/{Protheus.doc} TAF292Xml
Funcao de geracao do XML para atender o registro S-1390
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-1390

@author Paulo Sérgio V.B. Santana
@since 24/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF292Xml(cAlias,nRecno,nOpc,lJob)
Local cXml    := ""
Local cLayout := "1390"
Local cReg		:= "FpRecAtivConcomitante"
Local aMensal := {CRV->CRV_INDAPU,CRV->CRV_PERAPU}

cXml +=			"<recAtivConcomitante>"
cXml += 			   		xTafTag("recBrutaTotMes",CRV->CRV_TOTMES,PesqPict("CRV","CRV_TOTMES"))
cXml +=					xTafTag("recBrutaTotAno",CRV->CRV_TOTANO,PesqPict("CRV","CRV_TOTANO"))
cXml +=					xTafTag("recBrutaAtssMes",CRV->CRV_ASSMES,PesqPict("CRV","CRV_ASSMES"))
cXml +=					xTafTag("recBrutaAtssAno",CRV->CRV_ASSANO,PesqPict("CRV","CRV_ASSANO"))
cXml +=					xTafTag("fatorMes",CRV->CRV_FATMES,PesqPict("CRV","CRV_FATMES"))
cXml +=					xTafTag("fator13",CRV->CRV_FAT13 ,PesqPict("CRV","CRV_FAT13"))
cXml +=			"</recAtivConcomitante>"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CRV", cLayout,cReg, aMensal)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF292Grv    
Funcao de gravacao para atender o registro S-1390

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
@since 24/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF292Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd	:= "|CRV_FILIAL|CRV_ID|CRV_VERSAO|CRV_VERANT|CRV_PROTPN|CRV_EVENTO|CRV_STATUS|CRV_ATIVO|"
Local cMensagem	:= ""
Local cInconMsg	:= ""
Local nIndChv		:= 2
Local nIndIDVer	:= 1
Local nlI     	:= 0  
Local lRet 	  	:= .F. 			
Local aIncons		:= {} 			
Local aRules 	   	:= {} 
Local aChave  	:= {} 
Local cCabec    	:= "/eSocial/evtFpRecAtivConcomitante"

Local oModel  	:= Nil 

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  	:= {}

Default cLayout	:= ""
Default nOpc 		:= 1 			
Default cFilEv 	:= ""			
Default oXML		:= Nil 			

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem := STR0013 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)
	
Else
	oDados := oXML
	
	Aadd( aChave, { "C", "CRV_INDAPU", cCabec + "/ideEvento/indApuracao", .F. } )
	Aadd( aChave, { "C", "CRV_PERAPU", cCabec + "/ideEvento/perApuracao", .F. } )	            
	
	Begin Transaction	
		
		//Funcao para validar se a operacao desejada pode ser realizada
			If FTafVldOpe( "CRV", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA292", cCmpsNoUpd, nIndIDVer, .F.)
		   	      				     		    	      	    		    		    		    		    																						        		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
				//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nOpc <> 5 
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Carrego array com os campos De/Para de gravacao das informacoes³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aRules := TAF292Rul( )								                
	
				   	oModel:LoadValue( "MODEL_CRV", "CRV_FILIAL", CRV->CRV_FILIAL )															
		            			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Rodo o aRules para gravar as informacoes³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To Len( aRules )                 					
					 	oModel:LoadValue( "MODEL_CRV", aRules[ nlI , 01 ], FTafGetVal( aRules[ nlI , 02 ], aRules[nlI , 03], aRules[nlI , 04], @aIncons, .F., , aRules[ nlI , 01 ] ) )
					Next			        							
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Efetiva a operacao desejada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				If Empty (cInconMsg)
					If TafFormCommit ( oModel )	
		      			Aadd(aIncons, "ERRO19")
			       Else
			      		lRet  := .T.
			    	End
		       Else
		       	Aadd (aIncons, cInconMsg)
		       EndIf	 				 			   
			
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
	
EndIf

Return { lRet, aIncons } 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF292Rul           

Regras para gravacao das informacoes do registro S-1390 do E-Social

@Return	
aRull  - Regras para a gravacao das informacoes


@author Paulo V.B. Santana
@since 24/01/2014
@version 1.0

/*/                        	
//-------------------------------------------------------------------

Static Function TAF292Rul( )
                                 
Local aRull 	:= {}          
Local cCabec	:= "/eSocial/evtFpRecAtivConcomitante/recAtivConcomitante"
				   			  			   			  
//Regras de Inclusao dos campos da tabela de Fechamento                            
Aadd( aRull, { "CRV_INDAPU",  "/eSocial/evtFpRecAtivConcomitante/ideEvento/indApuracao", "C", .F. } )  
					
Aadd( aRull, { "CRV_PERAPU",  "/eSocial/evtFpRecAtivConcomitante/ideEvento/perApuracao","C", .F. } )

Aadd( aRull, { "CRV_TOTMES", cCabec + "/recBrutaTotMes", "N", .F. } ) 

Aadd( aRull, { "CRV_TOTANO",cCabec +"/recBrutaTotAno","N",.F. } ) 

Aadd( aRull, { "CRV_ASSMES",cCabec + "/recBrutaAtssMes", "N", .F. } )    	       
					
Aadd( aRull, { "CRV_ASSANO",cCabec + "/recBrutaAtssAno", "N", .F. } )  
			
Aadd( aRull, { "CRV_FATMES", cCabec + "/fatorMes", "N", .F. } )    
					
Aadd( aRull, { "CRV_FAT13",cCabec + "/fator13", "N", .F. } )     
					
					
Return ( aRull )


//-------------------------------------------------------------------
/*/{Protheus.doc} Taf292Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Paulo V.B. Santana
@since 13/01/2014
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf292Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro	:= {}
Local cStatus    	:= ""
Local aCampos 	:= {} 
Local aDadosUtil 	:= {}   

Default lJob    	:= .F.
Default nRecno 	:= (cAlias)->(Recno())

If !CRV->CRV_STATUS $ (" |1" )
	aAdd(aLogErro,{"CRV","000305", "CRV", nRecno }) //STR305 - "Registros que já foram transmitidos ao Fisco, não podem ser validados"
Else                                        

	/*
	REGRA_EVE_FOPAG_IND_RETIFICACAO - Validação não é necessária pois o sistema não permite retificar um evento que ainda não foi transmitido
	REGRA_EVE_FOPAG_CONTROLE_DUPLICIDADE - Validação não é necessária pois o sistema previne contra duplicidade de registro
	REGRA_EVE_FOPAG_INCOMPAT_DECTERCEIRO - Validação não é necessária pois não faz sentido
	*/
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGRA_EXISTE_INFO_EMPREGADOR³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If CRV->CRV_INDAPU == "1"	
	    aAdd(aDadosUtil, {xFunDtPer(CRV->CRV_PERAPU), xFunDtPer(CRV->CRV_PERAPU,.T.), CRV->CRV_FILIAL}) 
	    xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "CRV") 
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGRA_EVE_FOPAG_INFO_COMPAT_CLASSTRIB³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDadosUtil := {}
	AADD(aDadosUtil,{"S1390"}) 
	xVldRegra("CRV","REGRA_EVE_FOPAG_INFO_COMPAT_CLASSTRIB",@aLogErro,aDadosUtil, "CRV") 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGRA_EVE_FOPAG_EXIGE_ABERTURA³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	AADD(aCampos,{"CRV_INDAPU","CRV_PERAPU"}) 
	xVldRegra("CRV","REGRA_EVE_FOPAG_EXIGE_ABERTURA",@aLogErro,aCampos, "CRV") 
    
	If EMPTY(CRV->CRV_INDAPU)
   		aAdd(aLogErro,{"CRV_INDAPU","000010","CRV",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"		
	Elseif !CRV->CRV_INDAPU$(" |1|2")
		aAdd(aLogErro,{"CRV_INDAPU","000006","CRV",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis" 
	Endif      
	
	//Valida o perApuracao
	If Empty(CRV->CRV_PERAPU)
		AADD(aLogErro,{"CRV_PERAPU","000010","CRV", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If CRV->CRV_INDAPU == "1"
			If Left(CRV->CRV_PERAPU,2) < "01" .Or. Left(CRV->CRV_PERAPU,2) > "12" .Or. Len(AllTrim(CRV->CRV_PERAPU)) <> 6 //Formato MMAAAA
				AADD(aLogErro,{"CRV_PERAPU","000318","CRV", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		ElseIf CRV->CRV_INDAPU == "2"
			If Len(AllTrim(CRV->CRV_PERAPU)) <> 4 //Formato AAAA
				AADD(aLogErro,{"CRV_PERAPU","000318","CRV", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		EndIf
	EndIf
	
    If CRV->CRV_INDAPU=="2" .and. CRV->CRV_TOTMES<>0
   		aAdd(aLogErro,{"CRV_TOTMES","000372","CRV",nRecno}) //STR0372 - "No caso de folha de pagamento relativa ao 13º Salário, o valor deve ser informado como zero."
   	Elseif CRV->CRV_INDAPU=="1" .and. (CRV->CRV_TOTMES==0 .or. Empty(CRV->CRV_TOTMES)) 
   		aAdd(aLogErro,{"CRV_TOTMES","000010","CRV",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"    
    Endif                             
    
    If Empty(CRV->CRV_TOTANO) .or. CRV->CRV_TOTANO==0
   		aAdd(aLogErro,{"CRV_TOTANO","000010","CRV",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
   	ElseIf CRV->CRV_TOTANO<CRV->CRV_TOTMES
   		aAdd(aLogErro,{"CRV_TOTANO","000373","CRV",nRecno}) //STR0373 - "Campo 'Total Ano' não pode ser inferior ao valor informado no campo 'Total Mês'." 
    Endif      
    
    If CRV->CRV_INDAPU=="2" .and. CRV->CRV_ASSMES<>0
   		aAdd(aLogErro,{"CRV_ASSMES","000372","CRV",nRecno}) //STR0372 - "No caso de folha de pagamento relativa ao 13º Salário, o valor deve ser informado como zero."
   	Elseif CRV->CRV_INDAPU=="1" .and. (CRV->CRV_ASSMES==0 .or. Empty(CRV->CRV_ASSMES)) 
   		aAdd(aLogErro,{"CRV_ASSMES","000010","CRV",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
    Endif                                                                                   
    
	If Empty(CRV->CRV_ASSANO) .or. CRV->CRV_ASSANO==0
   		aAdd(aLogErro,{"CRV_ASSANO","000010","CRV",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
   	ElseIf CRV->CRV_ASSANO< CRV->CRV_ASSMES
   		aAdd(aLogErro,{"CRV_ASSANO","000374","CRV",nRecno}) //STR0374 - "Campo 'Sem Sub Ano' não pode ser inferior ao valor informado no campo 'Sem Sub Mes' "
    Endif
    
    If Empty(CRV->CRV_FATMES) .or. CRV->CRV_FATMES==0
   		aAdd(aLogErro,{"CRV_FATMES","000010","CRV",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
   	ElseIf ROUND(CRV->CRV_ASSMES/CRV->CRV_TOTMES,4)<>CRV->CRV_FATMES
   		aAdd(aLogErro,{"CRV_FATMES","000375","CRV",nRecno}) //STR0375 - "Deve corresponder ao resultado da divisão entre a 'Sem Sub Mes' e 'Total Mês'." 
    Endif        
       
    If Empty(CRV->CRV_FAT13) .or. CRV->CRV_FAT13==0
   		aAdd(aLogErro,{"CRV_FAT13","000010","CRV",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
   	ElseIf ROUND(CRV->CRV_ASSANO/CRV->CRV_TOTANO,4)<>CRV->CRV_FAT13
   		aAdd(aLogErro,{"CRV_FAT13","000376","CRV",nRecno}) //STR0376 - "Deve corresponder ao resultado da divisão entre a 'Sem Sub Mes' e 'Total Mês'." 
    Endif    
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("CRV",.F.)
		CRV->CRV_STATUS := cStatus
		CRV->(MsUnlock())
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)
