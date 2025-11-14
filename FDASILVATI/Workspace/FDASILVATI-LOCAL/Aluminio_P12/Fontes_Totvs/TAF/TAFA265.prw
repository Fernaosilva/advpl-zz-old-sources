#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA265.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA265
Comunicação de Fato Relevante

@author Leandro Prado
@since 06/09/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA265()

Local cTitulo		:= ""
Local cMensagem	:= ""
Local oBrw := FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo	:= STR0002 // #"Dicionário Incompatível"
	cMensagem	:= TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0003 }, 3 ) // #"Encerrar"
	
Else

	oBrw:SetDescription( STR0001 )    //"Comunicação de Fato Relevante"
	oBrw:SetAlias( 'CMC')
	oBrw:SetMenuDef( 'TAFA265' )
	
	oBrw:SetFilterDefault( "CMC_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	
	oBrw:AddLegend( "CMC_EVENTO == 'I' ", "GREEN", 	STR0004 )
	oBrw:AddLegend( "CMC_EVENTO == 'A' ", "YELLOW", 	STR0005 )
	oBrw:AddLegend( "CMC_EVENTO == 'E' ", "RED", 		STR0006 )
	
	oBrw:Activate()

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

Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF265Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf265Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'CMC', 'TAFA265' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA265' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA265" , , aFuncao)
EndIf

Return( aRotina )      
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Leandro Prado
@since 06/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruCMC  :=  FWFormStruct( 1, 'CMC' )

Local oModel    :=  MPFormModel():New( 'TAFA265' ,,,{|oModel| SaveModel(oModel)})

oModel:AddFields('MODEL_CMC', /*cOwner*/, oStruCMC)

oModel:GetModel('MODEL_CMC'):SetPrimaryKey({'CMC_FILIAL', 'CMC_ID', 'CMC_VERSAO'})


Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Leandro Prado
@since 06/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel   := FWLoadModel( 'TAFA265' )
Local oStruCMC := FWFormStruct( 2, 'CMC' )
Local oView    := FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_CMC', oStruCMC, 'MODEL_CMC' )
oView:EnableTitleView( 'VIEW_CMC', STR0001)     //Comunicação de Fato Relevante


oView:CreateHorizontalBox( 'FIELDSCMC', 100)  

oView:SetOwnerView( 'VIEW_CMC', 'FIELDSCMC' )

xFunRmFStr(oStruCMC, 'CMC')//Retira campos de controle da visualização da tela

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Leandro Prado
@since 06/09/2013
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

Local oModelCMC  := Nil

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CMC', 'CMC_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CMC->( DbSetOrder( 3 ) )
	    If CMC->( MsSeek( xFilial( 'CMC' ) + M->CMC_ID + '1' ) )
	    	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CMC->CMC_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
					oModel:DeActivate()
					oModel:SetOperation( 4 ) 	
					oModel:Activate()
		        EndIf
		        
				oModelCMC := oModel:GetModel( 'MODEL_CMC' )     
										
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt   	:= oModelCMC:GetValue( "CMC_VERSAO" )				
				cProtocolo	:= oModelCMC:GetValue( "CMC_PROTUL" )				
				cEvento 	:= oModelCMC:GetValue( "CMC_EVENTO" )				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To 1
					For nlY := 1 To Len( oModelCMC:aDataModel[ nlI ] )			
						Aadd( aGrava, { oModelCMC:aDataModel[ nlI, nlY, 1 ], oModelCMC:aDataModel[ nlI, nlY, 2 ] } )
					Next
				Next	       						
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				For nlI := 1 To Len( aGrava )	
					oModel:LoadValue( 'MODEL_CMC', aGrava[ nlI, 1 ], CMC->&( aGrava[ nlI, 1 ] ) )
				Next                        
						
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³ 
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oModel:LoadValue( 'MODEL_CMC', 'CMC_ATIVO', "2" )   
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
					oModel:LoadValue( 'MODEL_CMC', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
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
				oModel:LoadValue( 'MODEL_CMC', 'CMC_VERSAO', cVersao )  
				oModel:LoadValue( 'MODEL_CMC', 'CMC_VERANT', cVerAnt )									          				    
				oModel:LoadValue( 'MODEL_CMC', 'CMC_PROTPN', cProtocolo )									          						
				oModel:LoadValue( 'MODEL_CMC', 'CMC_PROTUL', "" )									          				
				
				If nOperation == MODEL_OPERATION_DELETE 		
					oModel:LoadValue( 'MODEL_CMC', 'CMC_EVENTO', "E" )                                               		                    		
				Else
					If cEvento == "E"
						oModel:LoadValue( 'MODEL_CMC', 'CMC_EVENTO', "I" )
					Else
						oModel:LoadValue( 'MODEL_CMC', 'CMC_EVENTO', "A" )
					EndIf                                               		                    
				EndIf    
				FwFormCommit( oModel )
			Else         
				cChvRegAnt := CMC->CMC_ID + CMC->CMC_VERANT             
				If CMC->CMC_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( 'Registro Excluído', 'O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?', { "Excuir", "Manter" }, 1 ) == 2
	                		cChvRegAnt := ""
						EndIf			
					Else
	                	oModel:LoadValue( "MODEL_CMC", "CMC_EVENTO", "A" )
	                EndIf				
				EndIf
				
				If !Empty( cChvRegAnt )
					TAFAltStat( 'CMC', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If CMC->CMC_EVENTO == "A" .Or. CMC->CMC_EVENTO == "E"
							TAFRastro( 'CMC', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf  
		EndIf				
	EndIf      
			
End Transaction 

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF265Xml
Funcao de geracao do XML para atender o registro S-2440
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-2440

@author Leandro Prado
@since 15/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF265Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    := ""
Local cLayout := "2440"
Local cReg		:= "ComunicFatoRelevante"
Local cInfEvt := CMC->CMC_VERSAO


DBSelectArea("C9V")
C9V->(DBSetOrder(3))

cXml :=	"<ideVinculo>"

If C9V->( MSSeek( xFilial("C9V") + CMC->CMC_TRABAL + "1" ) )
	cXml +=	xTafTag("cpfTrab",C9V->C9V_CPF)
	cXml +=	xTafTag("nisTrab",C9V->C9V_NIS)
	cXml +=	xTafTag("matricula",C9V->C9V_MATRIC)
EndIf

cXml +=	"</ideVinculo>"

cXml += "<infoComunicFato>"
cXml += 	xTafTag("dtFatoRelevante",CMC->CMC_DTFATO)
cXml +=		xTafTag("tpFatoRelevante",CMC->CMC_TPFATO)
cXml +=		xTafTag("descFatoRelevante",CMC->CMC_DESFAT)
cXml +=	 "</infoComunicFato>"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CMC", cLayout,cReg, cInfEvt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF232Grv    
Funcao de gravacao para atender o registro S-1010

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

@author Leandro Prado
@since 26/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF265Grv( cLayout, nOpc, cFilEv, oXML )    

Local cCmpsNoUpd := "|CMC_FILIAL|CMC_ID|CMC_VERSAO|CMC_VERANT|CMC_PROTPN|CMC_PROTUL|CMC_EVENTO|CMC_STATUS|CMC_ATIVO|"
Local nlI       	:= 0  
Local lRet 		:= .F. 			
Local aIncons		:= {} 			
Local aRules 	   	:= {} 
Local aChave  	:= {}
Local oModel  	:= Nil 
Local cEnter		:= Chr(13) + Chr(10)
Local cMensagem  	:= ""

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  	:= {}

Default cLayout	:= ""
Default nOpc 		:= 1 			
Default cFilEv 	:= ""			
Default oXML		:= Nil 			

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem := STR0002 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else

	oDados := oXML	
	
	Aadd( aChave, { "C", "CMC_TRABAL", FGetIdInt( "cpfTrab", "matricula", "/evtComunicFatoRelevante/infEvento/ideVinculo/cpfTrab",;
		 																		"/evtComunicFatoRelevante/infEvento/ideVinculo/matricula"), .T. } ) 
	Aadd( aChave, { "D", "CMC_DTFATO", "/evtComunicFatoRelevante/infEvento/infoComunicFato/dtFatoRelevante", .F. } )
	Aadd( aChave, { "C", "CMC_TPFATO", "/evtComunicFatoRelevante/infEvento/infoComunicFato/tpFatoRelevante", .F. } ) 	
		
	Begin Transaction	
		//Funcao para validar se a operacao desejada pode ser realizada
		If FTafVldOpe( 'CMC', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA265', cCmpsNoUpd,1 )
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF265Rul( '' )								                
		        		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 
			   	oModel:LoadValue( "MODEL_CMC", "CMC_FILIAL", CMC->CMC_FILIAL )															
		            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_CMC", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., , aRules[ nlI, 01 ] ) )
				Next			        							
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
			EndIf							 			   						 			   
		
			oModel:DeActivate()		         			    								 				
		EndIf                                                                           	
	End Transaction  	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zerando os arrays e os Objetos utilizados no processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize( aRules, 0 ) 
	aRules	:= Nil
	
	aSize( aChave, 0 ) 
	aChave := Nil    
	
	oModel := Nil

EndIf

Return { lRet, aIncons } 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF232Rul           

Regras para gravacao das informacoes do registro S-1010 do E-Social

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes


@author Leandro Prado
@since 26/09/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------

Static Function TAF265Rul( cTagOper )
                 
Local aRull := {}          
Local lIncAlt := .F.

Aadd( aRull, { "CMC_TRABAL", FGetIdInt( "cpfTrab", "matricula","/evtComunicFatoRelevante/infEvento/ideVinculo/cpfTrab",;
	 																	 "/evtComunicFatoRelevante/infEvento/ideVinculo/matricula"), "C", .T. } ) 
Aadd( aRull, { "CMC_DTFATO", "/evtComunicFatoRelevante/infEvento/infoComunicFato/dtFatoRelevante", "D", .F. } )
Aadd( aRull, { "CMC_TPFATO", "/evtComunicFatoRelevante/infEvento/infoComunicFato/tpFatoRelevante", "C", .F. } )    
Aadd( aRull, { "CMC_DESFAT", "/evtComunicFatoRelevante/infEvento/infoComunicFato/descFatoRelevante", "C", .F. } )    

Return aRull
//-------------------------------------------------------------------
/*/{Protheus.doc} Taf232Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Leandro Prado
@since 07/09/2013
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf265Vld(cAlias,nRecno,nOpc,lJob)

Local aDadosUtil 	:= {} 
Local aLogErro	:= {} 
                 
Default lJob   	:= .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CMC->( Recno() )

If (CMC->CMC_STATUS $ (' 1'))	 
	 		                        
	If Empty(CMC->CMC_TRABAL)
		AADD(aLogErro,{"CMC_TRABAL","000295","CMC", nRecno }) 	//STR0295  //Informação obrigatória para geração do arquivo XML
	Else
	                                                                                         	
		("C9V")->(DbSetOrder(2))
		If !("C9V")->( MsSeek(xFilial("C9V") + CMC->CMC_TRABAL + "1"))
			AADD(aLogErro,{"CMC_TRABAL","000295","CMC", nRecno }) 	//STR0295  //Informação obrigatória para geração do arquivo XML
		EndIf
	
	EndIf
		 
	If !(CMC->CMC_TPFATO $ "1239")
		AADD(aLogErro,{"CMC_TPFATO", "000006", "CMC",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	
	If Empty(CMC->CMC_DESFAT)               
		AADD(aLogErro,{"CMC_DESFAT","000010","CMC", nRecno }) 	//STR0010 "Campo Inconsistente ou Vazio" 
	EndIf
	
	//ATUALIZO O STATUS DO REGISTRO
	If Len(aLogErro)>0	
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("CMC",.F.)
	    	CMC->CMC_STATUS := "1" 
	    CMC->( MsUnlock() )    
	Else
		RecLock("CMC",.F.)
	    	CMC->CMC_STATUS := "0" 
	    CMC->( MsUnlock() )        
	EndIf

Else
	AADD(aLogErro,{"CMC", "000305", "CMC", nRecno })   
EndIf	

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)
