#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA291.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA291
RETORNO Afastamento Temporario.

@author Fabio V. Santana
@since 24/10/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA291()

Local cTitulo, cMensagem	:= ""
Local oBrw	:=  FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0002 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0003 }, 3 ) // #"Encerrar"
	
Else
	oBrw:SetDescription(STR0001)  
	oBrw:SetAlias( 'CRF')
	oBrw:SetMenuDef( 'TAFA291' )
	oBrw:SetFilterDefault( "CRF_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	
	oBrw:AddLegend( "CRF_EVENTO == 'I' ", "GREEN", "Registro Incluído" )
	oBrw:AddLegend( "CRF_EVENTO == 'A' ", "YELLOW", "Registro Alterado" )
	oBrw:AddLegend( "CRF_EVENTO == 'E' ", "RED", "Registro Excluído" ) 
	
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

Local aFuncao := { { "" , "TAF291Xml" , "1" }, { "" , "TAF291Vld" , "2" }, { "" , "xFunHisAlt( 'CRF' , 'TAFA291' )", "3" }}
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA291' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA291" , , aFuncao)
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

Local oStruCRF  :=  FWFormStruct( 1, 'CRF' )
Local oModel 	:= MPFormModel():New( 'TAFA291' , , , {|oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )
            
If lVldModel
	oStruCRF:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_CRF', /*cOwner*/, oStruCRF)
oModel:GetModel("MODEL_CRF"):SetPrimaryKey({"CRF_FILIAL","CRF_ID","CRF_VERSAO"})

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

Local oModel   := FwLoadModel("TAFA291")
Local oStruCRF := FwFormStruct(2,"CRF")
Local oView    := FwFormView():New()

oView:SetModel(oModel)
oView:AddField("VIEW_CRF",oStruCRF,"MODEL_CRF")

oView:EnableTitleView("VIEW_CRF",STR0001)
oView:CreateHorizontalBox("FIELDSCRF",100)
oView:SetOwnerView("VIEW_CRF","FIELDSCRF")

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCRF,"CRF")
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
Local cProtocolo 	:= ""
Local cVersao    	:= ""  
Local cChvRegAnt 	:= ""
Local cEvento	 	:= ""
Local nOperation 	:= oModel:GetOperation()

Local nlI, nlY   	:= 0   
Local aGrava     	:= {}

Local oModelCRF  	:= Nil

Local lRetorno	:= .T.

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CRF', 'CRF_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 
	    	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o registro ja foi transmitido³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If CRF->CRF_STATUS $ ( "2|3|4" ) 
			
			If nOperation == MODEL_OPERATION_DELETE 
				lRetorno := .F.	
			Else
	        
				oModelCRF := oModel:GetModel( 'MODEL_CRF' )      						
										
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt    := oModelCRF:GetValue( "CRF_VERSAO" )				
				cProtocolo := oModelCRF:GetValue( "CRF_PROTUL" )
				cEvento	   := oModelCRF:GetValue( "CRF_EVENTO" )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To 1
					For nlY := 1 To Len( oModelCRF:aDataModel[ nlI ] )			
						Aadd( aGrava, { oModelCRF:aDataModel[ nlI, nlY, 1 ], oModelCRF:aDataModel[ nlI, nlY, 2 ] } )									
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
				FAltRegAnt( 'CRF', '2' )
			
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
					oModel:LoadValue( 'MODEL_CRF', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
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
				oModel:LoadValue( 'MODEL_CRF', 'CRF_VERSAO', cVersao )
				oModel:LoadValue( 'MODEL_CRF', 'CRF_VERANT', cVerAnt )
				oModel:LoadValue( 'MODEL_CRF', 'CRF_PROTPN', cProtocolo )
				oModel:LoadValue( 'MODEL_CRF', 'CRF_PROTUL', "" )
				oModel:LoadValue( 'MODEL_CRF', 'CRF_EVENTO', "A" )
				    
				FwFormCommit( oModel )
			EndIf							
		Else         

			cChvRegAnt := CRF->(CRF_ID+CRF_VERANT)
			
			If !Empty( cChvRegAnt )
				TAFAltStat( 'CRF', " " )
				FwFormCommit( oModel )				
				If nOperation == MODEL_OPERATION_DELETE
					If CRF->CRF_EVENTO == "A"
						TAFRastro( 'CRF', 1, cChvRegAnt, .T. )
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
cXml - Estrutura do Xml do Layout S-2330

@author Fabio V. Santana
@since 07/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF291Xml(cAlias,nRecno,nOpc,lJob)

Local cXml		:= ""
Local cLayout	:= "2330"
Local cReg		:= "AfastRetorno"
Local cInfEvt 	:= CRF->CRF_VERSAO

If CRF->CRF_EVENTO $ "I|A"
    
	C9V->( DbSetOrder( 2 ) )// No caso do Funcionario faço o seek para evitar que sejam efetuados mais de um posicione
	C9V->( MsSeek ( xFilial("C9V")+CRF->CRF_FUNC + "1") )    

	cXml +=		"<ideVinculo>"
	cXml += 		xTafTag("cpfTrab"	,C9V->C9V_CPF )
	cXml +=			xTafTag("nisTrab"	,C9V->C9V_NIS)
	cXml +=			xTafTag("matricula"	,Posicione("CUP",1,xFilial("CUP")+C9V->C9V_ID+C9V->C9V_VERSAO,"CUP_MATRIC"))		
	cXml +=		"</ideVinculo>"

	cXml +=		"<infoRetorno>"
	cXml +=			xTafTag("dtRetorno"			,CRF->CRF_DTRETO)		
	cXml +=			xTafTag("codMotAfastamento"	,POSICIONE("C8N",1, xFilial("C8N")+CRF->CRF_MOTVAF,"C8N_CODIGO"))
	cXml +=			xTafTag("observacao"		,xTafMemo(CRF->CRF_OBSRET))									
	cXml +=		"</infoRetorno>"

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CRF", cLayout,cReg, cInfEvt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml) 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF291Grv    
Funcao de gravacao para atender o registro S-2330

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
Function TAF291Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd	:= "|CRF_FILIAL|CRF_ID|CRF_VERSAO|CRF_VERANT|CRF_PROTPN|CRF_EVENTO|CRF_STATUS|CRF_ATIVO|"
Local cMensagem	:= ""
Local cInconMsg	:= ""
Local nlI       	:= 0  
Local lRet 		:= .F. 			
Local aIncons		:= {} 			
Local aRules    	:= {} 
Local aChave   	:= {}
Local oModel  	:= Nil 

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
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chave do registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	Aadd( aChave, {"C", "CRF_FUNC"  , FGetIdInt( "cpfTrab"			, "matricula","/eSocial/evtAfastRetorno/ideVinculo/cpfTrab","/eSocial/evtAfastRetorno/ideVinculo/matricula")	, .T.} ) 
	Aadd( aChave, {"C", "CRF_MOTVAF", FGetIdInt( "codMotAfastamento", "","/eSocial/evtAfastRetorno/infoRetorno/codMotAfastamento" )													, .T.} )  
	
	Begin Transaction	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para validar se a operacao desejada pode ser realizada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTafVldOpe( 'CRF', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA291', cCmpsNoUpd )		    	      				     		    	      	    		    		    		    		    																					
																	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF291Rul()								                
	        		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 
	
				oModel:LoadValue( "MODEL_CRF", "CRF_FUNC"	 , CRF->CRF_FUNC)              
				oModel:LoadValue( "MODEL_CRF", "CRF_MOTVAF", CRF->CRF_MOTVAF)               
	            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_CRF", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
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
/*/{Protheus.doc} TAF291Rul           

Regras para gravacao das informacoes do registro S-2330 do E-Social

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes

@author Fabio V. Santana
@since 24/10/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF291Rul()

Local aRull 	:= {} 
Local cIdTrab	:= ""
Local cIdMot	:= ""

cIdTrab	:= FGetIdInt( "cpfTrab"			, "matricula","/eSocial/evtAfastRetorno/ideVinculo/cpfTrab","/eSocial/evtAfastRetorno/ideVinculo/matricula")
cIdMot 	:= FGetIdInt( "codMotAfastamento"	, "","/eSocial/evtAfastRetorno/infoRetorno/codMotAfastamento" )	

Aadd( aRull, {"CRF_FUNC"  , cIdTrab, "C" , .T.} )
Aadd( aRull, {"CRF_DTRETO", "/eSocial/evtAfastRetorno/infoRetorno/dtRetorno" ,"D", .F. } )
Aadd( aRull, {"CRF_MOTVAF", cIdMot , "C" , .T. } )
Aadd( aRull, {"CRF_OBSRET", "/eSocial/evtAfastRetorno/infoRetorno/observacao" ,"C", .F. } )
	
Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf291Vld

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
Function Taf291Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos := {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
Local aLogErro:= {}
Local lValida := .F.
Local aArea	:= {}

Default lJob  := .F.
Default nRecno:= (cAlias)->(Recno())

lValida := ( CRF->CRF_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"CRF_ID", "000305", "CRF", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else
	aArea := CRF->(GetArea())
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro,{{CRF->CRF_DTRETO,,CRF->CRF_FILIAL}}, "CRF")

	aAdd(aCampos,{CRF->CRF_FUNC,CRF->CRF_DTRETO})
	xVldRegra("CRF","REGRA_EXISTE_VINCULO",@aLogErro,aCampos, "CRF")
	xVldRegra("CRF","REGRA_VINCULO_ATIVO_NA_DTEVENTO",@aLogErro,aCampos, "CRF")
	xVldRegra("CRF","REGRA_EXISTE_CAT_OBITO_ANTERIOR",@aLogErro,aCampos, "CRF")

	aCampos := {}
	aAdd(aCampos,{CRF->CRF_EVENTO,CRF->CRF_FUNC,CRF->CRF_ID,CRF->CRF_VERANT})
	xVldRegra("CRF","REGRA_RETIFICA_MESMO_VINCULO",@aLogErro,aCampos, "CRF") 
	
	/***************************************
     ****REGRA_VALIDA_MOTIVO_AFASTAMENTO****
 	 ***************************************/
   	If !(Posicione("CRE",5,xFilial("CRE")+CRF->CRF_FUNC+CRF->CRF_MOTVAF+"1","CRE_MOTVAF") == CRF->CRF_MOTVAF) 
 		If !(Posicione("CM6",5,xFilial("CM6")+CRF->CRF_FUNC+CRF->CRF_MOTVAF+"1","CM6_MOTVAF") == CRF->CRF_MOTVAF)
 	 		aAdd(aLogErro,{"CRF_MOTVAF","000364","CRF",nRecno}) //Motivo do afastamento do evento não corresponde com o motivo de afastamento ativo do trabalhador 	
 	  	EndIf
	EndIf
	xVldRegra("CRF","REGRA_EXISTE_EVENTO_AFASTAMENTO",@aLogErro,{{CRF->CRF_FUNC,CRF->CRF_DTRETO,CRF->CRF_MOTVAF}}, "CRF") 	 
	RestArea(aArea)
	
	//REGRA_EVENTO_EXT_SEM_IMPACTO_FOPAG  - Não é necessário a Validação  
	//REGRA_VALIDA_DT_RETORNO_AFASTAMENTO
	If Date() < CRF->CRF_DTRETO
		aAdd(aLogErro,{"CRF_MOTVAF","000421","CRF",nRecno}) //Motivo do afastamento do evento não corresponde com o motivo de afastamento ativo do trabalhador
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aLogErro) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("CRF",.F.)
		CRF->CRF_STATUS := "1"
		MsUnlock()
	Else
		RecLock("CRF",.F.)
		CRF->CRF_STATUS := "0"
		MsUnlock()
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)