#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA281.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA281
Alteração de Motivo de Afastamento

@author Fabio V. Santana
@since 24/10/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA281()

Local cTitulo, cMensagem	:= ""
Private oBrw := FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0002 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0003 }, 3 ) // #"Encerrar"
Else
	oBrw:SetDescription(STR0001)  
	oBrw:SetAlias( 'CRE')
	oBrw:SetMenuDef( 'TAFA281' )
	oBrw:SetFilterDefault( "CRE_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	
	oBrw:AddLegend( "CRE_EVENTO == 'I' ", "GREEN"	, "Registro Incluído" )
	oBrw:AddLegend( "CRE_EVENTO == 'A' ", "YELLOW"	, "Registro Alterado" )
	oBrw:AddLegend( "CRE_EVENTO == 'E' ", "RED"		, "Registro Excluído" ) 
	
	oBrw:Activate()
EndIf

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Fabio V. Santana
@since 24/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "" , "TAF281Xml" , "1" }, { "" , "TAF281Vld" , "2" }, { "" , "xFunHisAlt( 'CRE' , 'TAFA281' )", "3" }}
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA281' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA281" , , aFuncao)
EndIf

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Fabio V. Santana
@since 24/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruCRE	:=  FWFormStruct( 1, 'CRE' )
Local oModel 		:= MPFormModel():New( 'TAFA281' , , , {|oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )
            
If lVldModel
	oStruCRE:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_CRE', /*cOwner*/, oStruCRE)
oModel:GetModel("MODEL_CRE"):SetPrimaryKey({"CRE_FILIAL","CRE_ID","CRE_VERSAO"})

Return oModel 
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Fabio V. Santana
@since 24/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   	:= FwLoadModel("TAFA281")
Local oStruCRE	:= FwFormStruct(2,"CRE")
Local oView    	:= FwFormView():New()

oView:SetModel(oModel)
oView:AddField("VIEW_CRE",oStruCRE,"MODEL_CRE")

oView:EnableTitleView("VIEW_CRE",STR0001)
oView:CreateHorizontalBox("FIELDSCRE",100)
oView:SetOwnerView("VIEW_CRE","FIELDSCRE")

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCRE,"CRE")
EndIf

Return(oView)
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@author Fabio V. Santana
@since 24/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt    	:= ""  
Local cProtocolo	:= ""
Local cVersao    	:= ""  
Local cChvRegAnt 	:= ""
Local cEvento	 	:= ""
Local nOperation 	:= oModel:GetOperation()
Local nlI, nlY   	:= 0   
Local aGrava     	:= {}
Local oModelCRE  	:= Nil

Local lRetorno	:= .T.

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CRE', 'CRE_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	    CRE->( DbSetOrder( 3 ) )
	    If CRE->( MsSeek( xFilial( 'CRE' ) + M->CRE_ID + '1' ) )
	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CRE->CRE_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
					lRetorno := .F.	
				Else
		        
					oModelCRE := oModel:GetModel( 'MODEL_CRE' )      						
											
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt    := oModelCRE:GetValue( "CRE_VERSAO" )				
					cProtocolo := oModelCRE:GetValue( "CRE_PROTUL" )
					cEvento	   := oModelCRE:GetValue( "CRE_EVENTO" )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To 1
						For nlY := 1 To Len( oModelCRE:aDataModel[ nlI ] )			
							Aadd( aGrava, { oModelCRE:aDataModel[ nlI, nlY, 1 ], oModelCRE:aDataModel[ nlI, nlY, 2 ] } )									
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
					FAltRegAnt( 'CRE', '2' )
				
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
						oModel:LoadValue( 'MODEL_CRE', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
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
					oModel:LoadValue( 'MODEL_CRE', 'CRE_VERSAO', cVersao )
					oModel:LoadValue( 'MODEL_CRE', 'CRE_VERANT', cVerAnt )
					oModel:LoadValue( 'MODEL_CRE', 'CRE_PROTPN', cProtocolo )
					oModel:LoadValue( 'MODEL_CRE', 'CRE_PROTUL', "" )
					oModel:LoadValue( 'MODEL_CRE', 'CRE_EVENTO', "A" )
					    
					FwFormCommit( oModel )
				EndIf							
			Else         
	
				cChvRegAnt := CRE->(CRE_ID+CRE_VERANT)
				
				If !Empty( cChvRegAnt )
					TAFAltStat( 'CRE', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If CRE->CRE_EVENTO == "A"
							TAFRastro( 'CRE', 1, cChvRegAnt, .T. )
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
/*/{Protheus.doc} TAF261Xml
Funcao de geracao do XML para atender o registro S-1080
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-2325

@author Fabio V. Santana
@since 24/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF281Xml(cAlias,nRecno,nOpc,lJob)

Local cXml		:= ""
Local cLayout	:= "2325"
Local cReg		:= "AltMotAfast"
Local cInfEvt := CRE->CRE_VERSAO

If CRE->CRE_EVENTO $ "I|A"
    
	C9V->( DbSetOrder( 2 ) )
	C9V->( MsSeek ( xFilial("C9V")+CRE->CRE_FUNC+"1") )    

	cXml +=		"<ideVinculo>"
	cXml += 		xTafTag("cpfTrab",C9V->C9V_CPF )
	cXml +=			xTafTag("nisTrab",C9V->C9V_NIS)
	cXml +=			xTafTag("matricula",Posicione("CUP",1,xFilial("CUP")+C9V->C9V_ID+C9V->C9V_VERSAO,"CUP_MATRIC"))		
	cXml +=		"</ideVinculo>"

	cXml +=		"<infoAltMotivo>"
	cXml +=			xTafTag("dtAltMotivo",CRE->CRE_DTALTM)		
	cXml +=			xTafTag("codMotivoAnterior",POSICIONE("C8N",1, xFilial("C8N")+CRE->CRE_MOTANT,"C8N_CODIGO"))
	cXml +=			xTafTag("codMotAfastamento",POSICIONE("C8N",1, xFilial("C8N")+CRE->CRE_MOTVAF,"C8N_CODIGO"))
	cXml +=			xTafTag("indEfeitoRetroativo",CRE->CRE_INDERT)									
	cXml +=		"</infoAltMotivo>"

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CRE", cLayout,cReg, cInfEvt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)  

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF281Grv    
Funcao de gravacao para atender o registro S-2325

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
@since 24/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF281Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd 	:= "|CRE_FILIAL|CRE_ID|CRE_VERSAO|CRE_VERANT|CRE_PROTPN|CRE_EVENTO|CRE_STATUS|CRE_ATIVO|"
Local cMensagem	:= ""
Local cInconMsg	:= ""
Local nlI       	:= 0  
Local lRet 	   	:= .F. 			
Local aIncons  	:= {} 			
Local aRules    	:= {} 
Local aChave    	:= {}
Local oModel   	:= Nil 

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  	:= {}

Default cLayout	:= ""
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
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chave do registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aChave, {"C", "CRE_FUNC"	, FGetIdInt( "cpfTrab"			, "matricula","/eSocial/evtAltMotAfast/ideVinculo/cpfTrab","/eSocial/evtAltMotAfast/ideVinculo/matricula"), .T.} ) 
	Aadd( aChave, {"C", "CRE_MOTVAF", FGetIdInt( "codMotAfastamento", "","/eSocial/evtAltMotAfast/infoAltMotivo/codMotivoAnterior" ), .T. } )  
	
	Begin Transaction	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para validar se a operacao desejada pode ser realizada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTafVldOpe( 'CRE', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA281', cCmpsNoUpd )	 	    	      				     		    	      	    		    		    		    		    																					
																	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrego array com os campos De/Para de gravacao das informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRules := TAF281Rul()								                
		        		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
				//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nOpc <> 5 
	
					oModel:LoadValue( "MODEL_CRE", "CRE_FUNC", 	 CRE->CRE_FUNC)              
					oModel:LoadValue( "MODEL_CRE", "CRE_MOTVAF", CRE->CRE_MOTVAF)               
		            			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Rodo o aRules para gravar as informacoes³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To Len( aRules )                 					
					 	oModel:LoadValue( "MODEL_CRE", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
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
/*/{Protheus.doc} TAF281Rul           

Regras para gravacao das informacoes do registro S-2325 do E-Social

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes

@author Fabio V. Santana
@since 24/10/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF281Rul( )

Local aRull 	:= {} 

Aadd( aRull, {"CRE_FUNC"  , FGetIdInt( "cpfTrab"			, "matricula","/eSocial/evtAltMotAfast/ideVinculo/cpfTrab","/eSocial/evtAltMotAfast/ideVinculo/matricula"), "C" , .T.} )
Aadd( aRull, {"CRE_MOTANT", FGetIdInt( "codMotAfastamento", "","/eSocial/evtAltMotAfast/infoAltMotivo/codMotivoAnterior" ) , "C" , .T. } )
Aadd( aRull, {"CRE_MOTVAF", FGetIdInt( "codMotAfastamento", "","/eSocial/evtAltMotAfast/infoAltMotivo/codMotAfastamento" ) , "C" , .T. } )
Aadd( aRull, {"CRE_DTALTM", "/eSocial/evtAltMotAfast/infoAltMotivo/dtAltMotivo" 			,"D", .F. } )
Aadd( aRull, {"CRE_INDERT", "/eSocial/evtAltMotAfast/infoAltMotivo/indEfeitoRetroativo" 	,"C", .F. } )
	
Return ( aRull ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf281Vld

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
Function Taf281Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos := {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
Local aLogErro:= {}
Local lValida	:= .F.
Local aArea   := {}

Default lJob   := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CRE->( Recno() )

lValida := ( CRE->CRE_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"CRE", "000305", "CRE", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else
	
	aArea := CRE->(GetArea())
	aAdd(aCampos,{CRE->CRE_DTALTM,,CRE->CRE_FILIAL}) 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro,aCampos, "CRE") 
	aCampos  := {}
	aAdd(aCampos,{CRE->CRE_FUNC,CRE->CRE_DTALTM})
	xVldRegra("CRE","REGRA_EXISTE_VINCULO",@aLogErro,aCampos, "CRE")
	xVldRegra("CRE","REGRA_VINCULO_ATIVO_NA_DTEVENTO",@aLogErro,aCampos, "CRE")
	xVldRegra("CRE","REGRA_EXISTE_CAT_OBITO_ANTERIOR",@aLogErro,aCampos, "CRE")

	aCampos := {}
	aAdd(aCampos,{CRE->CRE_EVENTO,CRE->CRE_FUNC,CRE->CRE_ID,CRE->CRE_VERANT})
	xVldRegra("CRE","REGRA_RETIFICA_MESMO_VINCULO",@aLogErro,aCampos, "CRE")  
	
	/*REGRA_EVENTO_EXT_SEM_IMPACTO_FOPAG --- Não é necessário validar essa regra */	
	
	RestArea(aArea)
	
	dbSelectArea("CM6")   
	CM6->( DbSetOrder( 2 ) )   	
	If CM6->(MsSeek(xFilial("CM6")+CRE->CRE_FUNC+CRE->CRE_MOTANT)) 

	    xVldRegra("CRE","REGRA_EXISTE_EVENTO_AFASTAMENTO",@aLogErro,{{CRE->CRE_FUNC,CRE->CRE_DTALTM,CRE->CRE_MOTVAF}}, "CRE") 
	      
		/****************************************
	     ******REGRA_VALIDA_MOTIVO_ANTERIOR******
	     ****************************************/ 
		If CRE->CRE_MOTANT <> CM6->CM6_MOTVAF 
			aAdd(aLogErro,{"CRE_MOTANT","000354","CRE",nRecno}) //Motivo do afastamento anterior diferente do motivo de afastamento atual    	
		EndIf
		/*FIM REGRA_VALIDA_MOTIVO_ANTERIOR*/ 
		
	    /*****************************************
	     ****REGRA_PERMITE_ALT_MOT_AFASTAMENTO****
	     *****************************************/ 		
		If Posicione("C8N",1, xFilial("C8N")+CM6->CM6_MOTVAF,"C8N_CODIGO") == "01" 
			If !(Posicione("C8N",1, xFilial("C8N")+CRE->CRE_MOTVAF,"C8N_CODIGO") $ "03|14") 
				aAdd(aLogErro,{"CRE_MOTVAF","000355","CRE",nRecno}) //Alteração do motivo de afastamento deve conter os valores 03 ou 14 quando o motivo de afastamento for igual a 01
			EndIf
		ElseIf C8N->C8N_CODIGO == "03"
			If !(Posicione("C8N",1, xFilial("C8N")+CRE->CRE_MOTVAF,"C8N_CODIGO") $ "01|14") 
				aAdd(aLogErro,{"CRE_MOTVAF","000356","CRE",nRecno}) //Alteração do motivo de afastamento deve conter os valores 01 ou 14 quando o motivo de afastamento for igual a 03
			EndIf
		Else
			aAdd(aLogErro,{"CM6_MOTVAF","000357","CRE",nRecno, "CRE"}) //A alteração do motivo de afastamento é permitida desde que evento de afastamento tenha ocorrido pelos motivos 01 ou 03.
		EndIf 
		/*FIM REGRA_PERMITE_ALT_MOT_AFASTAMENTO*/   	
	Else
		aAdd(aLogErro,{"CRE_MOTANT","000010","CRE",nRecno}) //Campo Inconsistente ou Vazio
	EndIf 
	           
	//ATUALIZO O STATUS DO REGISTRO
	If Len(aLogErro) > 0
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("CRE",.F.)
			CRE->CRE_STATUS := "1"
		CRE->( MsUnlock() )
	Else
		RecLock("CRE",.F.)
			CRE->CRE_STATUS := "0"
		CRE->( MsUnlock() )
	EndIf
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)