#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA260.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA260
Estabilidade - Inicio

@author Fabio V. Santana
@since 25/10/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA260()

Local cTitulo		:= ""
Local cMensagem	:= ""
Private oBrw 		:= FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo	:= STR0004 // #"Dicionário Incompatível"
	cMensagem	:= TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0005 }, 3 ) // #"Encerrar"
	
Else

	oBrw:SetDescription( STR0001 )   //Estabilidade - Inicio
	oBrw:SetAlias( 'CM5')
	oBrw:SetMenuDef( 'TAFA260' )
	oBrw:SetFilterDefault( "CM5_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	
	oBrw:AddLegend( "CM5_EVENTO == 'I' ", "GREEN", STR0006 ) 	//"Registro Incluído"
	oBrw:AddLegend( "CM5_EVENTO == 'A' ", "YELLOW", STR0007 ) 	//"Registro Alterado" 
	oBrw:AddLegend( "CM5_EVENTO == 'E' ", "RED", STR0008 ) 		//"Registro Excluído"   
	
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

Local aFuncao := { { "" , "TAF260Xml" , "1" }, { "" , "TAF260Vld" , "2" }, { "" , "xFunHisAlt( 'CM5' , 'TAFA260' )", "3" }}
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA260' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA260" , , aFuncao)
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
Local oStruCM5  :=  FWFormStruct( 1, 'CM5' )
Local oModel 	:= MPFormModel():New( 'TAFA260' , , , {|oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )
            
If lVldModel
	oStruCM5:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_CM5', /*cOwner*/, oStruCM5)

oModel:GetModel('MODEL_CM5'):SetPrimaryKey({'CM5_FILIAL', 'CM5_ID', 'CM5_VERSAO'})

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

Local oModel   := FwLoadModel("TAFA260")
Local oStruCM5 := FwFormStruct(2,"CM5")
Local oView    := FwFormView():New()

oView:SetModel(oModel)
oView:AddField("VIEW_CM5",oStruCM5,"MODEL_CM5")

oView:EnableTitleView("VIEW_CM5","Estabilidade - Início") //Estabilidade - Inicio
oView:CreateHorizontalBox("FIELDSCM5",100)
oView:SetOwnerView("VIEW_CM5","FIELDSCM5")

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCM5,"CM5")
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

Local cVerAnt    := ""  
Local cProtocolo := ""
Local cVersao    := ""  
Local cChvRegAnt := ""
Local cEvento	 := ""
Local nOperation := oModel:GetOperation()

Local nlI, nlY   := 0   
Local aGrava     := {}

Local oModelCM5  := Nil

Local lRetorno	:= .T.
Local cHelp		:= ""
Local cMens		:= ""
Local nLin			:= 1

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CM5', 'CM5_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CM5->( DbSetOrder( 4 ) )
	    If CM5->( MsSeek( xFilial( 'CM5' ) + M->CM5_ID + '1' ) )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If CM5->CM5_STATUS $ ( "2|3|4" ) 
				If nOperation == MODEL_OPERATION_DELETE 
					lRetorno := .F.
				Else
					oModelCM5 := oModel:GetModel( 'MODEL_CM5' )      						
											
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt    := oModelCM5:GetValue( "CM5_VERSAO" )				
					cProtocolo := oModelCM5:GetValue( "CM5_PROTUL" )
					cEvento	   := oModelCM5:GetValue( "CM5_EVENTO" )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To 1
						For nlY := 1 To Len( oModelCM5:aDataModel[ nlI ] )			
							Aadd( aGrava, { oModelCM5:aDataModel[ nlI, nlY, 1 ], oModelCM5:aDataModel[ nlI, nlY, 2 ] } )									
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
					FAltRegAnt( 'CM5', '2' )
				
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
						oModel:LoadValue( 'MODEL_CM5', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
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
					oModel:LoadValue( 'MODEL_CM5', 'CM5_VERSAO', cVersao )
					oModel:LoadValue( 'MODEL_CM5', 'CM5_VERANT', cVerAnt )
					oModel:LoadValue( 'MODEL_CM5', 'CM5_PROTPN', cProtocolo )
					oModel:LoadValue( 'MODEL_CM5', 'CM5_PROTUL', "" )
					oModel:LoadValue( 'MODEL_CM5', 'CM5_EVENTO', "A" )
					    
					FwFormCommit( oModel )
				EndIf							
			Else         
				cChvRegAnt := CM5->(CM5_ID + CM5_VERANT)
				
				If !Empty( cChvRegAnt )
					TAFAltStat( 'CM5', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If CM5->CM5_EVENTO == "A"
							TAFRastro( 'CM5', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf				
		EndIf
	EndIf      
		
End Transaction

If !lRetorno 
	// Define a mensagem de erro que será exibida após o Return do SaveModel
 	oModel:SetErrorMessage(, , , , , STR0002, STR0003, , ) // "Este evento encontra-se transmitido." + "A exclusão deste registro deverá ser feita através do evento S-2900."
EndIf

Return ( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF260Xml
Funcao de geracao do XML para atender o registro S-1080
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-2340

@author Fabio V. Santana
@since 25/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF260Xml(cAlias,nRecno,nOpc,lJob)

Local cXml		:= ""
Local cLayout	:= "2340"
Local cReg		:= "EstabInicio"
Local cInfEvt 	:= CM5->CM5_VERSAO

If Alltrim( CM5->CM5_EVENTO ) $ "I|A"

	C9V->( DbSetOrder( 1 ) )
	C9V->( MsSeek ( xFilial("C9V")+CM5->CM5_TRABAL) )    

	cXml +=		"<ideVinculo>"
	cXml +=          xTafTag("cpfTrab",C9V->C9V_CPF)
	cXml +=          xTafTag("nisTrab",C9V->C9V_NIS)
	cXml +=          xTafTag("matricula",Posicione("CUP",1,xFilial("CUP")+CM5->CM5_TRABAL,"CUP_MATRIC"))			
	cXml +=		"</ideVinculo>"

	cXml +=		"<infoEstabInicio>"
	cXml +=			xTafTag("dtIniEstabilidade",CM5->CM5_DTESTA)
	cXml +=			xTafTag("codMotivoEstabilidade",Posicione("CUR",1,xFilial("CUR") + CM5->CM5_CODEST,"CUR_CODIGO"))
	cXml +=			xTafTag("observacao",xTafMemo(CM5->CM5_OBSERV))
	cXml +=		"</infoEstabInicio>"

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CM5", cLayout,cReg, cInfEvt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF260Grv    
Funcao de gravacao para atender o registro S-2340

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
Function TAF260Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd	:= "|CM5_FILIAL|CM5_ID|CM5_VERSAO|CM5_VERANT|CM5_PROTUL|CM5_PROTPN|CM5_EVENTO|CM5_STATUS|CM5_ATIVO|"
Local nlI  		:= 0  
Local lRet 		:= .F. 			
Local aIncons		:= {} 			
Local aRules  	:= {} 
Local aChave  	:= {}
Local oModel  	:= Nil 
Local cEnter		:= Chr(13) + Chr(10)
Local cMensagem  	:= ""

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados 	:= {}

Default cLayout	:= ""
Default nOpc		:= 1 			
Default cFilEv	:= ""			
Default oXML		:= Nil 			


// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem := STR0004 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else		

	oDados := oXML
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chave do registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aChave, {"C", "CM5_TRABAL"  , FGetIdInt( "cpfTrab", "matricula", "/eSocial/evtEstabInicio/ideVinculo/cpfTrab","/eSocial/evtEstabInicio/ideVinculo/matricula"), .T.} ) 
	Aadd( aChave, {"D", "CM5_DTESTA"  , "/eSocial/evtEstabInicio/infoEstabInicio/dtIniEstabilidade", .F. } ) 
	
	Begin Transaction	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para validar se a operacao desejada pode ser realizada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTafVldOpe( 'CM5', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA260', cCmpsNoUpd )		    	      				     		    	      	    		    		    		    		    																					
																	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF260Rul()								                
		        		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 
	
				oModel:LoadValue( "MODEL_CM5", "CM5_TRABAL", CM5->CM5_TRABAL)              
				oModel:LoadValue( "MODEL_CM5", "CM5_DTESTA", CM5->CM5_DTESTA)              
		           			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_CM5", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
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
/*/{Protheus.doc} TAF260Rul           

Regras para gravacao das informacoes do registro S-2340 do E-Social

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes


@author Fabio V. Santana
@since 25/10/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF260Rul( )

Local aRull := {} 
          
Aadd( aRull, {"CM5_TRABAL"  , FGetIdInt( "cpfTrab", "matricula", "/eSocial/evtEstabInicio/ideVinculo/cpfTrab","/eSocial/evtEstabInicio/ideVinculo/matricula"), "C",.T.} ) 
Aadd( aRull, {"CM5_DTESTA"  , "/eSocial/evtEstabInicio/infoEstabInicio/dtIniEstabilidade", "D", .F. } ) 
          
Aadd( aRull, {"CM5_CODEST", FGetIdInt( "codMotivoEstabilidade", , ;
								"/eSocial/evtEstabInicio/infoEstabInicio/codMotivoEstabilidade"), "C", .T. } )
Aadd( aRull, {"CM5_OBSERV", "/eSocial/evtEstabInicio/infoEstabInicio/observacao", "C", .F. } )
		
Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf260Vld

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
Function Taf260Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos 	:= {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
Local aLogErro	:= {}
Local aDadosUtil	:= {}
Local cChave		:= ""
Local cId			:= ""

Default lJob   	:= .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CM5->( Recno() ) 

If (CM5->CM5_STATUS) $ ( " |1" )     

	aAdd(aDadosUtil, {CM5->CM5_DTESTA, CM5->CM5_DTESTA, CM5->CM5_FILIAL}) 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "CM5")       

	AADD(aCampos,{CM5->CM5_TRABAL,CM5->CM5_DTESTA}) 
	xVldRegra("CM5","REGRA_EXISTE_VINCULO",@aLogErro,aCampos, "CM5")      
	xVldRegra("CM5","REGRA_VINCULO_ATIVO_NA_DTEVENTO",@aLogErro,aCampos, "CM5")      
	xVldRegra("CM5","REGRA_EXISTE_CAT_OBITO_ANTERIOR",@aLogErro,aCampos, "CM5")
	
	aCampos 	:= {}
	AADD(aCampos,{CM5->CM5_EVENTO,CM5->CM5_TRABAL,CM5->CM5_ID,CM5->CM5_VERANT})	
	xVldRegra("CM5","REGRA_RETIFICA_MESMO_VINCULO",@aLogErro,aCampos, "CM5")
	
	//REGRA_EVENTO_EXT_SEM_IMPACTO_FOPAG -> Regra não necessária.
	
   /**************************REGRA_DUPLICIDADE_EVENTO_ESTABILIDADE*****************************************
   **                                                                                                     **	
   ** Não é permitido o envio de evento de aquisição de estabilidade se já houver evento idêntico (pelo   **
   ** mesmo motivo) para o mesmo vínculo com data anterior e sem o respectivo evento indicando o retorno  **
   ** da estabilidade. A regra também deve ser aplicada em relação aos motivos 07, 08 e 09, os quais são  **
   ** mutuamente excludentes, não podendo haver dois eventos de início sem o respectivo encerramento para **
   ** estes códigos.																		                       **
   ********************************************************************************************************/	
  	cChave	:=	CM5->CM5_TRABAL + CM5->CM5_CODEST + '1'
  	cId		:=	CM5->CM5_ID
  	("CM5")->(DBSetOrder(3))
   If (("CM5")->( MsSeek( xFilial( 'CM5' ) + cChave )) )
   		("CRH")->(DBSetOrder(4))
   		If CM5->CM5_ID != cId
   			If !(("CRH")->( MsSeek( xFilial( 'CRH' ) + cChave )) ) 
   				AADD(aLogErro,{"CM5","000346","CM5",nRecno})
   			EndIf
   		EndIf   
   EndIf
   // FIM da REGRA_DUPLICIDADE_EVENTO_ESTABILIDADE	

	//ATUALIZO O STATUS DO REGISTRO
	If Len(aLogErro)>0	
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("CM5",.F.)
	    	CM5->CM5_STATUS := "1" 
	    CM5->( MsUnlock() )    
	Else
		RecLock("CM5",.F.)
	    	CM5->CM5_STATUS := "0" 
	    CM5->( MsUnlock() )        
	EndIf
Else
	AADD(aLogErro,{"CM5","000305","CM5",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf  

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return (aLogErro)