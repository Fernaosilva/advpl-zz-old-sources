#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA287.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA287
Estabilidade - Final

@author Fabio V. Santana
@since 25/10/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA287()

Local cTitulo, cMensagem	:= ""
Local oBrw	:=  FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0002 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0003 }, 3 ) // #"Encerrar"
	
Else
	oBrw:SetDescription(STR0001)   //Estabilidade - Final
	oBrw:SetAlias( 'CRH')
	oBrw:SetMenuDef( 'TAFA287' )
	oBrw:SetFilterDefault( "CRH_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	
	oBrw:AddLegend( "CRH_EVENTO == 'I' ", "GREEN", "Registro Incluído" )
	oBrw:AddLegend( "CRH_EVENTO == 'A' ", "YELLOW", "Registro Alterado" )
	oBrw:AddLegend( "CRH_EVENTO == 'E' ", "RED", "Registro Excluído" ) 
	
	oBrw:Activate()
EndIf

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Fabio V. Santana
@since 25/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "" , "TAF287Xml" , "1" }, { "" , "TAF287Vld" , "2" }, { "" , "xFunHisAlt( 'CRH' , 'TAFA287' )", "3" }}
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA287' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA287" , , aFuncao)
EndIf

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Fabio V. Santana
@since 25/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruCRH	:=  FWFormStruct( 1, 'CRH' )
Local oModel 		:= MPFormModel():New( 'TAFA287' , , , {|oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )
            
If lVldModel
	oStruCRH:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_CRH', /*cOwner*/, oStruCRH)

oModel:GetModel('MODEL_CRH'):SetPrimaryKey({'CRH_FILIAL', 'CRH_ID', 'CRH_VERSAO'})

Return oModel 
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Fabio V. Santana
@since 25/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FwLoadModel("TAFA287")
Local oStruCRH := FwFormStruct(2,"CRH")
Local oView    := FwFormView():New()

oView:SetModel(oModel)
oView:AddField("VIEW_CRH",oStruCRH,"MODEL_CRH")

oView:EnableTitleView("VIEW_CRH",STR0001) //Estabilidade - Final
oView:CreateHorizontalBox("FIELDSCRH",100)
oView:SetOwnerView("VIEW_CRH","FIELDSCRH")

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCRH,"CRH")
EndIf

Return(oView)
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@author Fabio V. Santana
@since 25/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt    	:= ""  
Local cProtocolo 	:= ""
Local cVersao    	:= ""  
Local cChvRegAnt 	:= ""
Local cEvento	 	:= ""
Local nOperation 	:= oModel:GetOperation()

Local nlI, nlY   	:= 0   
Local aGrava     	:= {}

Local oModelCRH  	:= Nil

Local lRetorno		:= .T.

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CRH', 'CRH_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CRH->( DbSetOrder( 3 ) )
	    If CRH->( MsSeek( xFilial( 'CRH' ) + M->CRH_ID + '1' ) )
	    	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CRH->CRH_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
					lRetorno := .F.	
				Else
		        
					oModelCRH := oModel:GetModel( 'MODEL_CRH' )      						
											
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt    := oModelCRH:GetValue( "CRH_VERSAO" )				
					cProtocolo := oModelCRH:GetValue( "CRH_PROTUL" )
					cEvento	   := oModelCRH:GetValue( "CRH_EVENTO" )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To 1
						For nlY := 1 To Len( oModelCRH:aDataModel[ nlI ] )			
							Aadd( aGrava, { oModelCRH:aDataModel[ nlI, nlY, 1 ], oModelCRH:aDataModel[ nlI, nlY, 2 ] } )									
						Next
					Next 
					  																									                                                     
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³ 
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FAltRegAnt( 'CRH', '2' )
				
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
						oModel:LoadValue( 'MODEL_CRH', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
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
					oModel:LoadValue( 'MODEL_CRH', 'CRH_VERSAO', cVersao )
					oModel:LoadValue( 'MODEL_CRH', 'CRH_VERANT', cVerAnt )
					oModel:LoadValue( 'MODEL_CRH', 'CRH_PROTPN', cProtocolo )
					oModel:LoadValue( 'MODEL_CRH', 'CRH_PROTUL', "" )
					oModel:LoadValue( 'MODEL_CRH', 'CRH_EVENTO', "A" )
					    
					FwFormCommit( oModel )
				EndIf							
			Else         
				cChvRegAnt := CRH->(CRH_ID + CRH_VERANT)
				
				If !Empty( cChvRegAnt )
					TAFAltStat( 'CRH', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If CRH->CRH_EVENTO == "A"
							TAFRastro( 'CRH', 1, cChvRegAnt, .T. )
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

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF287Xml
Funcao de geracao do XML para atender o registro S-1080
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-2345

@author Fabio V. Santana
@since 25/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF287Xml(cAlias,nRecno,nOpc,lJob)

Local cXml		:= ""
Local cLayout	:= "2345"
Local cReg		:= "EstabTermino"
Local cInfEvt 	:= CRH->CRH_VERSAO

If CRH->CRH_EVENTO $ "I|A"
     
	C9V->( DbSetOrder( 2 ) )
	If C9V->( MsSeek ( xFilial("C9V")+CRH->CRH_TRABAL + '1' ) )    

		cXml +=		"<ideVinculo>"
		cXml += 			xTafTag("cpfTrab",C9V->C9V_CPF )
		cXml +=			xTafTag("nisTrab",C9V->C9V_NIS)
		cXml +=			xTafTag("matricula",Posicione("CUP",1,xFilial("CUP")+CRH->CRH_TRABAL,"CUP_MATRIC"))			
		cXml +=		"</ideVinculo>"
	
		cXml +=		"<infoEstabTermino>"
		cXml +=			xTafTag("dtFimEstabilidade",CRH->CRH_DTFNES)
		cXml +=			xTafTag("codMotivoEstabilidade",Posicione("CUR",1,xFilial("CUR") + CRH->CRH_CODEST,"CUR_CODIGO"))
		cXml +=			xTafTag("observacao",xTafMemo(CRH->CRH_OBSERV))
		cXml +=		"</infoEstabTermino>"
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CRH", cLayout,cReg, cInfEvt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF287Grv    
Funcao de gravacao para atender o registro S-2345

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
@since 25/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF287Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd := "|CRH_FILIAL|CRH_ID|CRH_VERSAO|CRH_VERANT|CRH_PROTUL|CRH_PROTPN|CRH_EVENTO|CRH_STATUS|CRH_ATIVO|"

Local nlI       	:= 0  
Local lRet 		:= .F. 			

Local aIncons		:= {} 			
Local aRules    	:= {} 
Local aChave    	:= {}

Local oModel  	:= Nil
Local cIdTrabal 	:= ""
Local cCodEst   	:= ""
Local cMensagem	:= ""
Local cInconMsg	:= ""

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  	:= {}

Default cLayout 	:= ""
Default nOpc 		:= 1 			
Default cFilEv  	:= ""			
Default oXML		:= Nil 			


// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem := STR0002 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)
	
Else
	oDados := oXML
	
	cIdTrabal := FGetIdInt( "cpfTrab","matricula","/eSocial/evtEstabTermino/ideVinculo/cpfTrab",;
														"/eSocial/evtEstabTermino/ideVinculo/matricula") 
														
	If oDados:XPathHasNode( "/eSocial/evtEstabTermino/infoEstabTermino/codMotivoEstabilidade"  )
		cCodEst := oDados:XPathGetNodeValue( "/eSocial/evtEstabTermino/infoEstabTermino/codMotivoEstabilidade" )
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chave do registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aChave, {"C", "CRH_TRABAL"  , cIdTrabal , .T.} )  
	
	
	Begin Transaction	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para validar se a operacao desejada pode ser realizada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTafVldOpe( 'CRH', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA287', cCmpsNoUpd )		    	      				     		    	      	    		    		    		    		    																					
																	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrego array com os campos De/Para de gravacao das informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRules := TAF287Rul()								                
		        		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
				//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nOpc <> 5 
	
					oModel:LoadValue( "MODEL_CRH", "CRH_TRABAL", CRH->CRH_TRABAL)              
					//oModel:LoadValue( "MODEL_CRH", "CRH_INIEST", CRH->CRH_INIEST)              
		            			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Rodo o aRules para gravar as informacoes³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To Len( aRules )                 					
					 	oModel:LoadValue( "MODEL_CRH", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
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
/*/{Protheus.doc} TAF287Rul           

Regras para gravacao das informacoes do registro S-2345 do E-Social

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes

@author Fabio V. Santana
@since 25/10/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF287Rul( )

Local aRull 	:= {} 
Local cCodEst   := ""
Aadd( aRull, {"CRH_TRABAL"  , FGetIdInt( "cpfTrab","matricula","/eSocial/evtEstabTermino/ideVinculo/cpfTrab",;
													"/eSocial/evtEstabTermino/ideVinculo/matricula") , "C" , .T.} )  

Aadd( aRull, {"CRH_DTFNES"  , "/eSocial/evtEstabTermino/infoEstabTermino/dtFimEstabilidade", "D", .F. } )
Aadd( aRull, {"CRH_CODEST"  , FGetIdInt( "codMotivoEstabilidade", , ;
								"/eSocial/evtEstabTermino/infoEstabTermino/codMotivoEstabilidade"), "C", .T. } )
Aadd( aRull, {"CRH_OBSERV"  , "/eSocial/evtEstabTermino/infoEstabTermino/observacao", "C", .F. } )                      
			
Return ( aRull )  

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf287Vld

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
Function Taf287Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos 	:= {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
Local aLogErro	:= {}   
Local cChave		:= "" 
Local nRecAlias 	:= ""
Local aDadosUtil	:= {}
Local aArea 		:= Nil

Default lJob   	:= .F. 
Default nRecno 	:= (cAlias)->(Recno())
     
If (CRH->CRH_STATUS) $ " 1"

	aAdd(aDadosUtil, {CRH->CRH_DTFNES, CRH->CRH_DTFNES, CRH->CRH_FILIAL}) 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "CRH")       

	AADD(aCampos,{CRH->CRH_TRABAL,CRH->CRH_DTFNES}) 
	xVldRegra("CRH","REGRA_EXISTE_VINCULO",@aLogErro,aCampos, "CRH")      
	xVldRegra("CRH","REGRA_VINCULO_ATIVO_NA_DTEVENTO",@aLogErro,aCampos, "CRH")      
	xVldRegra("CRH","REGRA_EXISTE_CAT_OBITO_ANTERIOR",@aLogErro,aCampos, "CRH")
	
	aArea := CRH->(GetArea())

	aCampos 	:= {}
	AADD(aCampos,{CRH->CRH_EVENTO,CRH->CRH_TRABAL,CRH->CRH_ID,CRH->CRH_VERANT})	
	xVldRegra("CRH","REGRA_RETIFICA_MESMO_VINCULO",@aLogErro,aCampos, "CRH")  
	
	RestArea(aArea)
	//REGRA_EVENTO_EXT_SEM_IMPACTO_FOPAG -> Regra não necessária

	//REGRA_EXISTE_EVENTO_INICIO_ESTABILIDADE
	cChave	:=	CRH->CRH_TRABAL + CRH->CRH_CODEST + '1'
  	("CM5")->(DBSetOrder(3))
	If (("CM5")->( MsSeek( xFilial( 'CM5' ) + cChave )) )
   		If (DTOS(CM5->CM5_DTESTA) > DTOS(CRH->CRH_DTFNES)) 
   			AADD(aLogErro,{"CRH","000347","CRH",nRecno})
   		EndIf
   		
   		//Tratamento para que apenas seja validado o termino quando o inicio estiver transmitido ao RET
   		If !( CM5->CM5_STATUS $ ( "2|4" ) )  
   			AADD(aLogErro,{"CRH","000433","CRH",nRecno})
   		EndIf
   		   		
	Else
		AADD(aLogErro,{"CRH","000347","CRH",nRecno})
	EndIf
	
	//REGRA_VALIDA_DT_TERMINO_ESTABILIDADE			
	If (DTOS(CRH->CRH_DTFNES) > DTOS(dDataBase))
   		AADD(aLogErro,{"CRH_DTFNES","000348","CRH",nRecno})
   	EndIf
   	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aLogErro)>0	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("CRH",.F.)
	    CRH->CRH_STATUS := "1" 
	    MsUnlock()    
	Else
		RecLock("CRH",.F.)
	    CRH->CRH_STATUS := "0" 
	    MsUnlock()        
	EndIf
Else
	AADD(aLogErro,{"CRH","000305","CRH",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados	
EndIf  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return (aLogErro)