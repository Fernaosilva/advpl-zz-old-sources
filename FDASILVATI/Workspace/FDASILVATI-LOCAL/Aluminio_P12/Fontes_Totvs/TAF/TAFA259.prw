#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA259.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA259
Aviso de Férias

@author Leandro Prado
@since 06/09/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA259()

Local cTitulo		:= ""
Local cMensagem	:= ""
Local oBrw 		:= FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo	:= STR0004 // #"Dicionário Incompatível"
	cMensagem	:= TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0005 }, 3 ) // #"Encerrar"
	
Else

	oBrw:SetDescription( STR0001 )    //"Aviso de Férias"
	oBrw:SetAlias( 'CM4' )
	oBrw:SetMenuDef( 'TAFA259' )
	
	oBrw:SetFilterDefault( "CM4_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	
	oBrw:AddLegend( "CM4_EVENTO == 'I' ", "GREEN",  	STR0006 ) //"Registro Incluído"
	oBrw:AddLegend( "CM4_EVENTO == 'A' ", "YELLOW", 	STR0007 ) //"Registro Alterado"
	oBrw:AddLegend( "CM4_EVENTO == 'E' ", "RED", 		STR0008 ) //"Registro Excluído"
	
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

Aadd( aFuncao, { "" , "TAF259Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf259Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'CM4', 'TAFA259' )" , "3" } )
//Aadd( aFuncao, { "" , "TstTAF259" , "4" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA259' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA259" , , aFuncao)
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

Local oStruCM4  :=  FWFormStruct( 1, 'CM4' )
Local oModel    :=  MPFormModel():New( 'TAFA259' ,,,{|oModel| SaveModel(oModel)})

oModel:AddFields('MODEL_CM4', /*cOwner*/, oStruCM4)

oModel:GetModel('MODEL_CM4'):SetPrimaryKey({'CM4_FILIAL', 'CM4_ID', 'CM4_VERSAO'})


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

Local oModel   := FWLoadModel( 'TAFA259' )
Local oStruCM4 := FWFormStruct( 2, 'CM4' )
Local oView    := FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_CM4', oStruCM4, 'MODEL_CM4' )
oView:EnableTitleView( 'VIEW_CM4', STR0001)     //"Aviso de Férias"


oView:CreateHorizontalBox( 'FIELDSCM4', 100)  

oView:SetOwnerView( 'VIEW_CM4', 'FIELDSCM4' )

xFunRmFStr(oStruCM4, 'CM4')//Retira campos de controle da visualização da tela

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

Local oModelCM4  := Nil

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CM4', 'CM4_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CM4->( DbSetOrder( 3 ) )
	    If CM4->( MsSeek( xFilial( 'CM4' ) + M->CM4_ID + '1' ) )
	    	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CM4->CM4_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
					oModel:DeActivate()
					oModel:SetOperation( 4 ) 	
					oModel:Activate()
		        EndIf
		        
				oModelCM4 := oModel:GetModel( 'MODEL_CM4' )     
										
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt   	:= oModelCM4:GetValue( "CM4_VERSAO" )				
				cProtocolo	:= oModelCM4:GetValue( "CM4_PROTUL" )				
				cEvento 	:= oModelCM4:GetValue( "CM4_EVENTO" )				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To 1
					For nlY := 1 To Len( oModelCM4:aDataModel[ nlI ] )			
						Aadd( aGrava, { oModelCM4:aDataModel[ nlI, nlY, 1 ], oModelCM4:aDataModel[ nlI, nlY, 2 ] } )
					Next
				Next	       						
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				For nlI := 1 To Len( aGrava )	
					oModel:LoadValue( 'MODEL_CM4', aGrava[ nlI, 1 ], CM4->&( aGrava[ nlI, 1 ] ) )
				Next                        
						
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³ 
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oModel:LoadValue( 'MODEL_CM4', 'CM4_ATIVO', "2" )   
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
					oModel:LoadValue( 'MODEL_CM4', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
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
				oModel:LoadValue( 'MODEL_CM4', 'CM4_VERSAO', cVersao )  
				oModel:LoadValue( 'MODEL_CM4', 'CM4_VERANT', cVerAnt )									          				    
				oModel:LoadValue( 'MODEL_CM4', 'CM4_PROTPN', cProtocolo )									          						
				oModel:LoadValue( 'MODEL_CM4', 'CM4_PROTUL', "" )									          				
				
				If nOperation == MODEL_OPERATION_DELETE 		
					oModel:LoadValue( 'MODEL_CM4', 'CM4_EVENTO', "E" )                                               		                    		
				Else
					If cEvento == "E"
						oModel:LoadValue( 'MODEL_CM4', 'CM4_EVENTO', "I" )
					Else
						oModel:LoadValue( 'MODEL_CM4', 'CM4_EVENTO', "A" )
					EndIf                                               		                    
				EndIf    
				FwFormCommit( oModel )
			Else         
				cChvRegAnt := CM4->CM4_ID + CM4->CM4_VERANT             
				If CM4->CM4_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( 'Registro Excluído', 'O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?', { "Excuir", "Manter" }, 1 ) == 2
	                		cChvRegAnt := ""
						EndIf			
					Else
	                	oModel:LoadValue( "MODEL_CM4", "CM4_EVENTO", "A" )
	                EndIf				
				EndIf
				
				If !Empty( cChvRegAnt )
					TAFAltStat( 'CM4', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If CM4->CM4_EVENTO == "A" .Or. CM4->CM4_EVENTO == "E"
							TAFRastro( 'CM4', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf	 
		EndIf			
	EndIf      
			
End Transaction 

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF232Xml
Funcao de geracao do XML para atender o registro S-1010
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-1000

@author Leandro Prado
@since 20/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF259Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    := ""
Local cLayout := "2300"
Local cReg		:= "AvisoFerias"
Local cInfEvt := CM4->CM4_VERSAO

DBSelectArea("C9V")
C9V->(DBSetOrder(3))

cXml :=	"<ideVinculo>"

If C9V->( MSSeek( xFilial("C9V") + CM4->CM4_TRABAL + "1" ) )
	cXml +=	xTafTag("cpfTrab",C9V->C9V_CPF)
	cXml +=	xTafTag("nisTrab",C9V->C9V_NIS)
	If ! Empty(Posicione("CUP",1,xFilial("CUP")+C9V->C9V_ID+C9V->C9V_VERSAO,"CUP_MATRIC"))
		cXml +=			xTafTag("matricula",Posicione("CUP",1,xFilial("CUP")+C9V->C9V_ID+C9V->C9V_VERSAO,"CUP_MATRIC"))	
	EndIf		
EndIf

cXml +=	"</ideVinculo>"
cXml +=	"<infoAviso>"
cXml +=		xTafTag("dtAvisoFerias",CM4->CM4_DTAVIS)
cXml +=		xTafTag("dtIniGozo",CM4->CM4_DTINI)	
cXml +=		xTafTag("dtFimGozo",CM4->CM4_DTFIM)
cXml +=		xTafTag("dtIniPerAquisicao",CM4->CM4_DTIPER)
cXml +=		xTafTag("dtFimPerAquisicao",CM4->CM4_DTFPER)
cXml +=		xTafTag("indAbonoPecuniario",CM4->CM4_ABONO)
cXml +=		xTafTag("tpFerias",CM4->CM4_TPFERI)
cXml +=		xTafTag("observacao",CM4->CM4_OBSERV)
cXml +=	"</infoAviso>"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CM4", cLayout,cReg, cInfEvt)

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
Function TAF259Grv( cLayout, nOpc, cFilEv, oXML )    
       
Local cCmpsNoUpd	:= "|CM4_FILIAL|CM4_ID|CM4_VERSAO|CM4_VERANT|CM4_PROTUL|CM4_PROTPN|CM4_EVENTO|CM4_STATUS|CM4_ATIVO|"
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

	cMensagem := STR0004 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else		
	
	oDados := oXML	
	
	Aadd( aChave, { "C", "CM4_TRABAL", FGetIdInt( "cpfTrab", "matricula","/evtAvisoFerias/infEvento/ideVinculo/cpfTrab",;
		 																		"/evtAvisoFerias/infEvento/ideVinculo/matricula"), .T. } ) 
	Aadd( aChave, { "D", "CM4_DTAVIS", "/evtAvisoFerias/infEvento/infoAviso/dtAvisoFerias", .F. } )
	Aadd( aChave, { "D", "CM4_DTINI", "/evtAvisoFerias/infEvento/infoAviso/dtIniGozo", .F. } )    
	Aadd( aChave, { "D", "CM4_DTFIM", "/evtAvisoFerias/infEvento/infoAviso/dtFimGozo", .F. } ) 	
		
	Begin Transaction	
		//Funcao para validar se a operacao desejada pode ser realizada
		If FTafVldOpe( 'CM4', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA259', cCmpsNoUpd,1 )
		   	      				     		    	      	    		    		    		    		    																			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF259Rul( '' )								                
		        		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 
			  	oModel:LoadValue( "MODEL_CM4", "CM4_FILIAL", CM4->CM4_FILIAL )															
		            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_CM4", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., , aRules[ nlI, 01 ] ) )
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

Static Function TAF259Rul( cTagOper )
                 
Local aRull := {}          
Local lIncAlt := .F.

Aadd( aRull, { "CM4_TRABAL", FGetIdInt(  "cpfTrab", "matricula","/evtAvisoFerias/infEvento/ideVinculo/cpfTrab",;
	 																		"/evtAvisoFerias/infEvento/ideVinculo/matricula"), "C", .T. } ) 
Aadd( aRull, { "CM4_DTAVIS", "/evtAvisoFerias/infEvento/infoAviso/dtAvisoFerias", "D", .F. } )
Aadd( aRull, { "CM4_DTINI", "/evtAvisoFerias/infEvento/infoAviso/dtIniGozo", "D", .F. } )    
Aadd( aRull, { "CM4_DTFIM", "/evtAvisoFerias/infEvento/infoAviso/dtFimGozo", "D", .F. } )    
Aadd( aRull, { "CM4_DTIPER", "/evtAvisoFerias/infEvento/infoAviso/dtIniPerAquisicao", "D", .F. } )    
Aadd( aRull, { "CM4_DTFPER", "/evtAvisoFerias/infEvento/infoAviso/dtFimPerAquisicao", "D", .F. } )    
Aadd( aRull, { "CM4_ABONO", +;
					xFunTrcSN( TAFExisTag( "/evtAvisoFerias/infEvento/infoAviso/indAbonoPecuniario" ),2), "C", .T. } )   
Aadd( aRull, { "CM4_TPFERI", "/evtAvisoFerias/infEvento/infoAviso/tpFerias", "C", .F. } )    
Aadd( aRull, { "CM4_OBSERV", "/evtAvisoFerias/infEvento/infoAviso/observacao", "C", .F. } )    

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
Function Taf259Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos 	:= {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
Local aLogErro	:= {} 
Local cChave 		:= ""
                 
Default lJob   	:= .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CM4->( Recno() ) 
 
If (CM4->CM4_STATUS $ (' 1'))	 
		                        
	If Empty(CM4->CM4_TRABAL)
		AADD(aLogErro,{"CM4_TRABAL","000295","CM4", nRecno }) 	//STR0295  //Informação obrigatória para geração do arquivo XML
	EndIf
		 	 
	If Empty(DTOS(CM4->CM4_DTAVIS))               
		AADD(aLogErro,{"CM4_DTAVIS","000010","CM4", nRecno }) 	//STR0010 "Campo Inconsistente ou Vazio" 
	EndIf
	
	If Empty(DTOS(CM4->CM4_DTINI))               
		AADD(aLogErro,{"CM4_DTINI","000010","CM4", nRecno }) 	//STR0010 "Campo Inconsistente ou Vazio" 
	EndIf
	
	If Empty(DTOS(CM4->CM4_DTFIM))               
		AADD(aLogErro,{"CM4_DTFIM","000010","CM4", nRecno }) 	//STR0010 "Campo Inconsistente ou Vazio" 
	EndIf
	
	If Empty(DTOS(CM4->CM4_DTIPER))               
		AADD(aLogErro,{"CM4_DTIPER","000010","CM4", nRecno }) 	//STR0010 "Campo Inconsistente ou Vazio" 
	EndIf
	
	If Empty(DTOS(CM4->CM4_DTFPER))               
		AADD(aLogErro,{"CM4_DTFPER","000010","CM4", nRecno }) 	//STR0010 "Campo Inconsistente ou Vazio" 
	EndIf
	
	If Empty(CM4->CM4_ABONO)               
		AADD(aLogErro,{"CM4_ABONO","000010","CM4", nRecno }) 	//STR0010 "Campo Inconsistente ou Vazio" 
	EndIf
	
	If Empty(CM4->CM4_TPFERI)               
		AADD(aLogErro,{"CM4_TPFERI","000010","CM4", nRecno }) 	//STR0010 "Campo Inconsistente ou Vazio" 
	EndIf

	//ATUALIZO O STATUS DO REGISTRO
	If Len(aLogErro)>0	
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("CM4",.F.)
	    	CM4->CM4_STATUS := "1" 
	    CM4->( MsUnlock() )    
	Else
		RecLock("CM4",.F.)
	    	CM4->CM4_STATUS := "0" 
	    CM4->( MsUnlock() )        
	EndIf

Else
	AADD(aLogErro,{"CM4", "000305", "CM4", nRecno })   
EndIf	

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)
