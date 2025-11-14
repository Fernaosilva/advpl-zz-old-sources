#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA261.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA261
Afastamento Temporario

@author Leandro Prado
@since 05/09/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA261()

Private oBrw :=  FWmBrowse():New()

oBrw:SetDescription(STR0001)    //Afastamento Temporario
oBrw:SetAlias( 'CM6')
oBrw:SetMenuDef( 'TAFA261' )
oBrw:SetFilterDefault( "CM6_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )

oBrw:AddLegend( "CM6_EVENTO == 'I' ", "GREEN"	, "Registro Incluído" )
oBrw:AddLegend( "CM6_EVENTO == 'A' ", "YELLOW"	, "Registro Alterado" )
oBrw:AddLegend( "CM6_EVENTO == 'E' ", "RED"		, "Registro Excluído" ) 

oBrw:Activate()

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

Local aFuncao := { { "" , "TAF261Xml" , "1" }, { "" , "TAF261Vld" , "2" }, { "" , "xFunHisAlt( 'CM6' , 'TAFA261' )", "3" }}
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA261' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA261" , , aFuncao)
EndIf

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Leandro Prado
@since 05/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruCM6  :=  FWFormStruct( 1, 'CM6' )
Local oModel 	:= MPFormModel():New( 'TAFA261' , , , {|oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )
            
If lVldModel
	oStruCM6:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_CM6', /*cOwner*/, oStruCM6)

oModel:GetModel('MODEL_CM6'):SetPrimaryKey({'CM6_FILIAL', 'CM6_ID', 'CM6_VERSAO'})

Return oModel 
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Leandro Prado
@since 05/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FwLoadModel("TAFA261")
Local oStruCM6 := FwFormStruct(2,"CM6")
Local oView    := FwFormView():New()

oView:SetModel(oModel)
oView:AddField("VIEW_CM6",oStruCM6,"MODEL_CM6")

oView:EnableTitleView("VIEW_CM6",STR0001) //Afastamento Temporario
oView:CreateHorizontalBox("FIELDSCM6",100)
oView:SetOwnerView("VIEW_CM6","FIELDSCM6")

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCM6,"CM6")
EndIf

Return(oView)
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Fabio V. Santana
@Since 08/10/2013
@Version 1.0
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

Local oModelCM6  := Nil

Local lRetorno	:= .T.

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CM6', 'CM6_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CM6->( DbSetOrder( 3 ) )
	    If CM6->( MsSeek( xFilial( 'CM6' ) + M->CM6_ID + '1' ) )
	    	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CM6->CM6_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
					lRetorno := .F.	
		        Else
		        
					oModelCM6 := oModel:GetModel( 'MODEL_CM6' )      						
											
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt    := oModelCM6:GetValue( "CM6_VERSAO" )				
					cProtocolo := oModelCM6:GetValue( "CM6_PROTUL" )
					cEvento	   := oModelCM6:GetValue( "CM6_EVENTO" )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To 1
						For nlY := 1 To Len( oModelCM6:aDataModel[ nlI ] )			
							Aadd( aGrava, { oModelCM6:aDataModel[ nlI, nlY, 1 ], oModelCM6:aDataModel[ nlI, nlY, 2 ] } )									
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
					FAltRegAnt( 'CM6', '2' )
				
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
						oModel:LoadValue( 'MODEL_CM6', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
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
					oModel:LoadValue( 'MODEL_CM6', 'CM6_VERSAO', cVersao )
					oModel:LoadValue( 'MODEL_CM6', 'CM6_VERANT', cVerAnt )
					oModel:LoadValue( 'MODEL_CM6', 'CM6_PROTPN', cProtocolo )
					oModel:LoadValue( 'MODEL_CM6', 'CM6_PROTUL', "" )
					oModel:LoadValue( 'MODEL_CM6', 'CM6_EVENTO', "A" )
					    
					FwFormCommit( oModel )
				EndIf							
			Else         
				cChvRegAnt := CM6->(CM6_ID + CM6_VERANT)
				
				If !Empty( cChvRegAnt )
					TAFAltStat( 'CM6', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If CM6->CM6_EVENTO == "A"
							TAFRastro( 'CM6', 1, cChvRegAnt, .T. )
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
cXml - Estrutura do Xml do Layout S-2320

@author Fabio V. Santana
@since 07/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF261Xml(cAlias,nRecno,nOpc,lJob)

Local cXml		:= ""
Local cLayout	:= "2320"
Local cReg		:= "AfastTemp"
Local cInfEvt 	:= CM6->CM6_VERSAO

If CM6->CM6_EVENTO $ "I|A"
    
	C9V->( DbSetOrder( 2 ) )
	C9V->( MsSeek ( xFilial("C9V")+CM6->CM6_FUNC + "1") )    

	cXml +=		"<ideVinculo>"
	cXml += 		xTafTag("cpfTrab",C9V->C9V_CPF )
	cXml +=			xTafTag("nisTrab",C9V->C9V_NIS)
	cXml +=			xTafTag("matricula",Posicione("CUP",1,xFilial("CUP")+C9V->C9V_ID+C9V->C9V_VERSAO,"CUP_MATRIC"))		
	cXml +=		"</ideVinculo>"

	cXml +=		"<infoAfastamento>"
	cXml +=			xTafTag("dtAfastamento",CM6->CM6_DTAFAS)			
	cXml +=			xTafTag("codMotAfastamento",POSICIONE("C8N",1, xFilial("C8N")+CM6->CM6_MOTVAF,"C8N_CODIGO"))

	cXml +=			xTafTag("tpAcidenteTransito",CM6->CM6_TPACID)			
	cXml +=			xTafTag("observacao",(	xTafMemo(CM6->CM6_OBSERV)))
	cXml +=			"<infoAtestado>"
	cXml +=				xTafTag("codCID",POSICIONE("CMM",1, xFilial("CMM")+CM6->CM6_CODCID,"CMM_CODIGO"))
	cXml +=				xTafTag("qtdDiasAfastamento",CM6->CM6_DIASAF)		
	CM7->( DbSetOrder( 1 ) )
	CM7->( MsSeek ( xFilial("CM7")+CM6->CM6_IDPROF) )
	cXml +=				"<emitente>"
	cXml +=					xTafTag("nomeEmitente",CM7->CM7_NOME)
	cXml +=					xTafTag("nrOC",CM7->CM7_NRIOC)
	cXml +=			   		xTafTag("ufOC",POSICIONE("C09",3, xFilial("C09")+CM7->CM7_NRIUF,"C09_UF"))							
	cXml +=				"</emitente>"
	cXml +=			"</infoAtestado>"

	cXml +=			"<infoCessao>"
	cXml +=				xTafTag("cnpjCessionario",CM6->CM6_CNPJCE)
	cXml +=				xTafTag("infoOnus",CM6->CM6_INFOCE)	
	cXml +=			"</infoCessao>"	
	cXml +=			"<infoMandadoSindical>"
	cXml +=				xTafTag("cnpjSindicato",CM6->CM6_CNPJSD)
	cXml +=				xTafTag("infoOnusRemuneracao",CM6->CM6_INFOSD)
	cXml +=			"</infoMandadoSindical>"
	cXml +=		"</infoAfastamento>"

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CM6", cLayout,cReg, cInfEvt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF261Grv    
Funcao de gravacao para atender o registro S-2320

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
@since 07/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF261Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd := "|CM6_FILIAL|CM6_ID|CM6_VERSAO|CM6_VERANT|CM6_PROTPN|CM6_EVENTO|CM6_STATUS|CM6_ATIVO|"

Local nlI       := 0  

Local lRet 		:= .F. 			

Local aIncons	:= {} 			
Local aRules    := {} 
Local aChave    := {}

Local oModel  := Nil 

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  := {}

Default cLayout := ""
Default nOpc 	:= 1 			
Default cFilEv  := ""			
Default oXML	:= Nil 			

oDados := oXML

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
Aadd( aChave, {"C", "CM6_FUNC"	, FGetIdInt( "cpfTrab"			, "matricula","/eSocial/evtAfastTemp/ideVinculo/cpfTrab","/eSocial/evtAfastTemp/ideVinculo/matricula")	, .T.} ) 
Aadd( aChave, {"C", "CM6_MOTVAF", FGetIdInt( "codMotAfastamento", "","/eSocial/evtAfastTemp/infoAfastamento/infoAfastamento/codMotAfastamento" )						, .T.} ) 

Begin Transaction	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao para validar se a operacao desejada pode ser realizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FTafVldOpe( 'CM6', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA261', cCmpsNoUpd )		    	      				     		    	      	    		    		    		    		    																					
																
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF261Rul()								                
	        		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 

				oModel:LoadValue( "MODEL_CM6", "CM6_FUNC", 	 CM6->CM6_FUNC)              
				oModel:LoadValue( "MODEL_CM6", "CM6_DTAFAS", CM6->CM6_DTAFAS)              
				oModel:LoadValue( "MODEL_CM6", "CM6_MOTVAF", CM6->CM6_MOTVAF)               
	            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_CM6", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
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
/*/{Protheus.doc} TAF261Rul           

Regras para gravacao das informacoes do registro S-2320 do E-Social

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes


@author Fabio V. Santana
@since 07/10/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF261Rul( )

Local aRull 	:= {} 
Local aInfComp	:= {}
Local aIncons	:= {}   

      
Aadd( aRull, {"CM6_FUNC"  , FGetIdInt( "cpfTrab"			, "matricula","/eSocial/evtAfastTemp/ideVinculo/cpfTrab","/eSocial/evtAfastTemp/ideVinculo/matricula"),"C", .T.} ) 
Aadd( aRull, {"CM6_MOTVAF", FGetIdInt( "codMotAfastamento"	, "","/eSocial/evtAfastTemp/infoAfastamento/codMotAfastamento" ),"C", .T.} ) 
	
//Preenchendo array com informações que deverão ser gravadas caso não encontre o médico.
Aadd( aInfComp,{'CM7_NRIUF',FGetIdInt( "uf", "", +;
					"/eSocial/evtAfastTemp/infoAfastamento/infoAtestado/emitente/ufOC")}) 
		
Aadd( aInfComp,{'CM7_NOME',;
		FTafGetVal( "/eSocial/evtAfastTemp/infoAfastamento/infoAtestado/emitente/nomeEmitente",;
		 "C", .F., aIncons, .F.)}) 
		 
Aadd( aInfComp,{'CM7_NRIOC',;
		FTafGetVal( "/eSocial/evtAfastTemp/infoAfastamento/infoAtestado/emitente/nrOC",;
		 "C", .F., aIncons, .F.)}) 
//Fim do preenchimento do array auxiliar.
		
Aadd( aRull, {"CM6_IDPROF", FGetIdInt( "nrOC"	, "", "/eSocial/evtAfastTemp/infoAfastamento/infoAtestado/emitente/nrOC",,,aInfComp)	, "C", .T. } )   
Aadd( aRull, {"CM6_CODCID", FGetIdInt( "codCID"	, "", "/eSocial/evtAfastTemp/infoAfastamento/infoAtestado/codCID")						, "C", .T. } )

Aadd( aRull, {"CM6_DTAFAS", "/eSocial/evtAfastTemp/infoAfastamento/dtAfastamento"							, "D", .F. } )
Aadd( aRull, {"CM6_TPACID", "/eSocial/evtAfastTemp/infoAfastamento/tpAcidenteTransito"						, "C", .F. } )
Aadd( aRull, {"CM6_OBSERV", "/eSocial/evtAfastTemp/infoAfastamento/observacao"								, "C", .F. } )
Aadd( aRull, {"CM6_DIASAF", "/eSocial/evtAfastTemp/infoAfastamento/infoAtestado/qtdDiasAfastamento"			, "C", .F. } )
Aadd( aRull, {"CM6_CNPJCE", "/eSocial/evtAfastTemp/infoAfastamento/infoCessao/cnpjCessionario"				, "C", .F. } )
Aadd( aRull, {"CM6_INFOCE", "/eSocial/evtAfastTemp/infoAfastamento/infoCessao/infoOnus"				   		, "C", .F. } )
Aadd( aRull, {"CM6_CNPJSD", "/eSocial/evtAfastTemp/infoAfastamento/infoMandadoSindical/cnpjSindicato"		, "C", .F. } )
Aadd( aRull, {"CM6_INFOSD", "/eSocial/evtAfastTemp/infoAfastamento/infoMandadoSindical/infoOnusRemuneracao"	, "C", .F. } )

Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf261Vld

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
Function Taf261Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos  := {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
Local aLogErro := {}
Local aArea	 := Nil
Local lValida  := .F.  
Local lFoundCt := .F.
Local cFunc	:= ""
Local nContCM6 := 0
Local nContCRF := 0

Default lJob   := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CM6->( Recno() )

lValida := ( CM6->CM6_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"CM6", "000305", "CM6", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else 

	aArea := CM6->(GetArea())

	aAdd(aCampos,{CM6->CM6_DTAFAS,,CM6->CM6_FILIAL}) 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro,aCampos, "CM6") 
	aCampos  := {}
	aAdd(aCampos,{CM6->CM6_FUNC,CM6->CM6_DTAFAS})   
	xVldRegra("CM6","REGRA_EXISTE_VINCULO",@aLogErro,aCampos, "CM6")
	xVldRegra("CM6","REGRA_VINCULO_ATIVO_NA_DTEVENTO",@aLogErro,aCampos, "CM6")
	xVldRegra("CM6","REGRA_EXISTE_CAT_OBITO_ANTERIOR",@aLogErro,aCampos, "CM6")

	aCampos := {}
	aAdd(aCampos,{CM6->CM6_EVENTO,CM6->CM6_FUNC,CM6->CM6_ID,CM6->CM6_VERANT})
	xVldRegra("CM6","REGRA_RETIFICA_MESMO_VINCULO",@aLogErro,aCampos, "CM6")  
	
	RestArea(aArea)
	
	/***********************************
	 *****REGRA_EXISTE_CAT_ANTERIOR*****
	 ***********************************/
	If Posicione("C8N",1, xFilial("C8N")+CM6->CM6_MOTVAF,"C8N_CODIGO") == '01'  
		If CM6->CM6_DTAFAS > xIniESoc()      
			dbSelectArea("CM0")
			CM0->(dbSetOrder(4))
			If MsSeek(xFilial("CM0")+CM6->CM6_FUNC) 
				While CM0->(!Eof()) .And. CM0->CM0_TRABAL == CM6->CM6_FUNC
				    If CM0->CM0_ATIVO == '1' .And. CM0->CM0_STATUS $ '234'
				    	If CM0->CM0_DTACID > CM6->CM6_DTAFAS
   							aAdd(aLogErro,{"CM6_DTAFAS","000349", "CM6", nRecno }) //Data da CAT superior a data do afastamento
							CM0->(dbGoBottom())
			   			EndIf
			   			lFoundCt := .T. 
				    EndIf	
					CM0->(DbSkip())
				EndDo
		 	EndIf
		 	If !lFoundCt
				aAdd(aLogErro,{"CM6_DTAFAS","000350", "CM6", nRecno }) //Não foi encontrado uma CAT ativa para o trabalhador  
			EndIf
		Else
			aAdd(aLogErro,{"CM6_DTAFAS","000431", "CM6", nRecno }) //A data do afastamento deve ser maior do que a data de início do eSocial.		
		EndIf 
		
	EndIf     
	/* FIM REGRA_EXISTE_CAT_ANTERIOR */
	
	//REGRA_EVENTO_EXT_SEM_IMPACTO_FOPAG - Não é necessário validar essa regra
	
	//REGRA_EXISTE_AFASTAMENTO_ANTERIOR  
	aArea := CM6->(GetArea())
	nContCM6 := 0
	nContCRF := 0
	cFunc := CM6->CM6_FUNC
	cId	:= CM6->CM6_ID
	CM6->(dbSetOrder(6))
	If MsSeek(xFilial("CM6")+cFunc+"1")
		While CM6->(!Eof()) .And. CM6->CM6_FUNC == cFunc
			If (CM6->CM6_ID <> cId)
				nContCM6 := nContCM6 + 1
			EndIf
			CM6->(DbSkip())
		EndDo
		CRF->(dbSetOrder(5))
		If MsSeek(xFilial("CRF")+cFunc+"1")
			While CRF->(!Eof()) .And. CRF->CRF_FUNC == cFunc
				nContCRF := nContCRF + 1
				CRF->(DbSkip())
			EndDo
		EndIf
		If (nContCM6 <> nContCRF)
			aAdd(aLogErro,{"CM6","000425", "CM6", nRecno }) //"Existem um ou mais afastamentos sem seu(s) respectivo(s) retorno(s). Não é possível transmitir outro afastamento sem que o trabalhador esteja em atividade."  
		EndIf
	EndIf
	RestArea(aArea)
	
	//ATUALIZO O STATUS DO REGISTRO
	If Len(aLogErro) > 0
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("CM6",.F.)
			CM6->CM6_STATUS := "1"
		CM6->( MsUnlock() )
	Else
		RecLock("CM6",.F.)
			CM6->CM6_STATUS := "0"
		CM6->( MsUnlock() )
	EndIf
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)