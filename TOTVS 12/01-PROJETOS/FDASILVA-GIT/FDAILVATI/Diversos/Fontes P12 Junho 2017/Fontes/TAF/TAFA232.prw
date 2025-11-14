#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA232.CH'
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA232
Cadastro MVC para atender o registro S-1010 (Tabela de Rúbricas) do e-Social.

@author Leandro Prado
@since 19/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA232()
Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Tabela de Rúbricas
oBrw:SetAlias( 'C8R')
oBrw:SetMenuDef( 'TAFA232' )

oBrw:SetFilterDefault( "C8R_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )

oBrw:AddLegend( "C8R_EVENTO == 'I' ", "GREEN", "Registro Incluído" )
oBrw:AddLegend( "C8R_EVENTO == 'A' ", "YELLOW", "Registro Alterado" )
oBrw:AddLegend( "C8R_EVENTO == 'E' ", "RED", "Registro Excluído" )


oBrw:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef                                     
Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 19/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()
Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF232Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf232Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'C8R', 'TAFA232' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA232' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA232" , , aFuncao)
EndIf
Return( aRotina )      
//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Leandro Prado
@since 19/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	
Local oStruC8R := FWFormStruct( 1, 'C8R' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel := MPFormModel():New('TAFA232',,,{|oModel| SaveModel(oModel)} )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC8R:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_C8R', /*cOwner*/, oStruC8R)
oModel:GetModel( 'MODEL_C8R' ):SetPrimaryKey( { 'C8R_FILIAL' , 'C8R_ID', 'C8R_VERSAO' } )


Return oModel             


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Leandro Prado
@since 19/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel		:= FWLoadModel( 'TAFA232' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruC8R		:= FWFormStruct( 2, 'C8R' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_C8R', oStruC8R, 'MODEL_C8R' )

oView:EnableTitleView( 'VIEW_C8R',  STR0001 ) //Tabela de Rúbricas

oView:CreateHorizontalBox( 'FIELDSC8R', 100 )

oView:SetOwnerView( 'VIEW_C8R', 'FIELDSC8R' )


lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruC8R, 'C8R')
EndIf


Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Leandro Prado
@since 08/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)
                     
Local aModels := {}

Begin Transaction

	aAdd(aModels, {'MODEL_C8R', 1} )
	
	IntESocial(oModel, aModels, 5)
			
End Transaction 


Return ( .T. )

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
Function TAF232Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    := ""
Local cLayout := "1010"
Local cEvento := ""
Local cReg		:= "TabRubrica"
Local cDtIni  := ""
Local cDtFin  := ""
Local cId := ""
Local cVerAnt := ""
Local cRecno  := ""
Local cInfEvt := C8R->C8R_VERSAO
Local cIdeTbRb:= ""


dbSelectArea("C1E")
C1E->( DBSetOrder(1) )
C1E->(MsSeek(xFilial("C1E")))
	
dbSelectArea("C92")
C92->( DBSetOrder(1) )
C92->(MsSeek(xFilial("C92")))
	
If C1E->C1E_MTBRUB == "1"
	cIdeTbRb:= PADL(C92->C92_ID, 8, "0")
Else
	cIdeTbRb:= ""
EndIf

If C8R->C8R_EVENTO $ "I|A"

	If C8R->C8R_EVENTO == "A"
		cEvento := "alteracao"

		cId := C8R->C8R_ID 
		cVerAnt := C8R->C8R_VERANT
		
		BeginSql alias 'C8RTEMP'
			SELECT C8R.C8R_DTINI,C8R.C8R_DTFIN
			FROM %table:C8R% C8R
			WHERE C8R.C8R_FILIAL= %xfilial:C8R% AND
			C8R.C8R_ID = %exp:cId% AND C8R.C8R_VERSAO = %exp:cVerAnt% AND 
			C8R.%notDel%
		EndSql  
		cDtIni := Substr(('C8RTEMP')->C8R_DTINI,3,4) +"-"+ Substr(('C8RTEMP')->C8R_DTINI,1,2)
		cDtFin	:= Iif(Empty(('C8RTEMP')->C8R_DTFIN), "", Substr(('C8RTEMP')->C8R_DTFIN,3,4) +"-"+ Substr(('C8RTEMP')->C8R_DTFIN,1,2)) //Faço o Iif pois se a data estiver vazia a string recebia '  -  '
		
		('C8RTEMP')->( DbCloseArea() )
	Else
		cEvento:= "inclusao"
		cDtIni	:= Substr(C8R->C8R_DTINI,3,4) +"-"+ Substr(C8R->C8R_DTINI,1,2)
		cDtFin	:= Iif(Empty(C8R->C8R_DTFIN), "", Substr(C8R->C8R_DTFIN,3,4) +"-"+ Substr(C8R->C8R_DTFIN,1,2)) //Faço o Iif pois se a data estiver vazia a string recebia '  -  '
	EndIf
	
	cXml +=			"<infoRubrica>"
	cXml +=				"<" + cEvento + ">"
	cXml +=					"<ideRubrica>"
	cXml += 						xTafTag("codRubr",C8R->C8R_CODRUB)
	
	If ! Empty(cIdeTbRb)
			cXml += 				xTafTag("ideTabRubr",cIdeTbRb)
	EndIf
	
	cXml +=						xTafTag("iniValid",cDtIni)	
	
	If ! Empty(cDtFin)
			cXml +=				xTafTag("fimValid",cDtFin)
	EndIf
	
	cXml +=					"</ideRubrica>"
	cXml +=					"<dadosRubrica>"
	cXml +=						xTafTag("dscRubr",C8R->C8R_DESRUB)
	cXml +=						xTafTag("natRubr",Posicione("C89",1,xFilial("C89") + C8R->C8R_NATRUB,"C89_CODIGO"))
	cXml +=						xTafTag("tpRubr",C8R->C8R_INDTRB)
	cXml +=						xTafTag("codIncCP",Posicione("C8T",1, xFilial("C8T")+C8R->C8R_CINTPS,"C8T_CODIGO"))
	cXml +=						xTafTag("codIncIRRF",Posicione("C8U",1, xFilial("C8U")+C8R->C8R_CINTIR,"C8U_CODIGO"))
	cXml +=						xTafTag("codIncFGTS",C8R->C8R_CINTFG)
	cXml +=						xTafTag("codIncSIND",C8R->C8R_CINTSL)
	cXml +=						xTafTag("repDSR",		xFunTrcSN(C8R->C8R_REPDSR,1))
	cXml +=						xTafTag("rep13",		xFunTrcSN(C8R->C8R_REPDTE,1))
	cXml +=						xTafTag("repFerias",	xFunTrcSN(C8R->C8R_REPFER,1))
	cXml +=						xTafTag("repResc",	xFunTrcSN(C8R->C8R_REPREC,1))
	
	If ! Empty(C8R->C8R_FATRUB)
			cXml +=				xTafTag("fatorRubr",C8R->C8R_FATRUB, PesqPict( "C8R", "C8R_FATRUB" ) )
	EndIf
	
	If ! Empty(C8R->C8R_OBS)
			cXml +=				xTafTag("observacao",C8R->C8R_OBS)
	EndIf  
	                                     
	C93->(DbSetOrder(5))
	If C93->(MsSeek(xFilial("C93") + C8R->C8R_PROCCP + "1"))
			cXml +=				"<ideProcessoCP>"
			cXml +=					xTafTag("nrProc",C93->C93_NRPROC)
			cXml +=					xTafTag("extDecisao",C93->C93_EPROCC)
			cXml +=				"</ideProcessoCP>"
	EndIf
	
	If C93->(MsSeek(xFilial("C93") + C8R->C8R_PROCIR + "1"))
			cXml +=				"<ideProcessoIRRF>" 
			cXml +=					xTafTag("nrProc",C93->C93_NRPROC)
			cXml +=				"</ideProcessoIRRF>"
	EndIf
	
	If C93->(MsSeek(xFilial("C93") + C8R->C8R_PROCFG + "1"))	
			cXml +=				"<ideProcessoFGTS>" 
			cXml +=					xTafTag("nrProc",C93->C93_NRPROC)
			cXml +=				"</ideProcessoFGTS>"
	EndIf
	
	If C93->(MsSeek(xFilial("C93") + C8R->C8R_PROCCS + "1"))	
			cXml +=				"<ideProcessoSIND>"  
			cXml +=					xTafTag("nrProc",C93->C93_NRPROC)
			cXml +=				"</ideProcessoSIND>"
	EndIF		
	
	cXml +=					"</dadosRubrica>"


	If C8R->C8R_EVENTO == "A"
		cXml +=				"<novaValidade>"
		cXml +=					xTafTag("iniValid",Substr(C8R->C8R_DTINI,3,4) +"-"+ Substr(C8R->C8R_DTINI,1,2))
		
		If ! Empty(C8R->C8R_DTFIN)
				cXml +=			xTafTag("fimValid",Substr(C8R->C8R_DTFIN,3,4) +"-"+ Substr(C8R->C8R_DTFIN,1,2))
		EndIf		
		
		cXml +=				"</novaValidade>"
	EndIf

	cXml +=				"</" + cEvento + ">"
	cXml +=			"</infoRubrica>"

ElseIf C8R->C8R_EVENTO == "E"
	cXml +=			"<infoRubrica>"
	cXml +=				"<exclusao>"
	cXml += 					xTafTag("codRubr",C8R->C8R_CODRUB)
	
	If ! Empty(cIdeTbRb)
			cXml +=			xTafTag("ideTabRubr",cIdeTbRb)
	EndIf
	
	cXml +=					xTafTag("iniValid",Substr(C8R->C8R_DTINI,3,4) +"-"+ Substr(C8R->C8R_DTINI,1,2))
	
	If ! Empty(C8R->C8R_DTFIN)
			cXml +=			xTafTag("fimValid",Substr(C8R->C8R_DTFIN,3,4) +"-"+ Substr(C8R->C8R_DTFIN,1,2))
	EndIf
	
	cXml +=				"</exclusao>"
	cXml +=			"</infoRubrica>"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"C8R", cLayout,cReg, cInfEvt)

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
Function TAF232Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd	:= "|C8R_FILIAL|C8R_ID|C8R_VERSAO|C8R_DTINI|C8R_DTFIN|C8R_VERANT|C8R_PROTPN|C8R_EVENTO|C8R_STATUS|C8R_ATIVO|"
Local cValChv		:= ""
Local cNewDtIni	:= ""
Local cNewDtFin	:= ""
Local nIndChv		:= 2
Local nIndIDVer	:= 1
Local nlI       	:= 0  
Local lRet 		:= .F. 			
Local aIncons		:= {} 			
Local aRules 	   	:= {} 
Local aChave  	:= {}
Local aNewData   := { Nil, Nil }
Local oModel  	:= Nil 

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  	:= {}

Default cLayout	:= ""
Default nOpc 	:= 1 			
Default cFilEv 	:= ""			
Default oXML	:= Nil 			

oDados := oXML	

If nOpc == 3
	cTagOper := "/inclusao"	
ElseIf nOpc == 4
	cTagOper := "/alteracao"	
ElseIf nOpc == 5	
	cTagOper := "/exclusao"
EndIf

//Verificar se o codigo foi informado para a chave ( Obrigatorio ser informado )
cValChv := FTafGetVal( '/eSocial/evtTabRubrica/infoRubrica' + cTagOper + '/ideRubrica/codRubr', 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C8R_CODRUB", cValChv, .T.} )
	nIndChv := 3
EndIf

//Verificar se a data inicial foi informado para a chave( Se nao informado sera adotada a database internamente )
cValChv := FTafGetVal( '/eSocial/evtTabRubrica/infoRubrica' + cTagOper + '/ideRubrica/iniValid', 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C8R_DTINI", cValChv, .T. } )
	nIndChv := 4
EndIf

//Verificar se a data final foi informado para a chave( Se nao informado sera adotado vazio )
cValChv := FTafGetVal( '/eSocial/evtTabRubrica/infoRubrica' + cTagOper + '/ideRubrica/fimValid', 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C8R_DTFIN", cValChv, .T.} )
	nIndChv := 2
EndIf

If nOpc == 4	
	If oDados:XPathHasNode( "/evtTabRubrica/infoRubrica" + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', ''  )
		cNewDtIni := FTafGetVal( "/evtTabRubrica/infoRubrica" + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', '' )	
		aAdd( aNewData, cNewDtIni )
	Endif
	
	If oDados:XPathHasNode( "/evtTabRubrica/infoRubrica" + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', ''  )
		cNewDtFin := FTafGetVal( "/evtTabRubrica/infoRubrica" + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', '' )
		aAdd( aNewData, cNewDtFin )
	EndIf
EndIf

Begin Transaction	
	
	//Funcao para validar se a operacao desejada pode ser realizada
		If FTafVldOpe( "C8R", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA232", cCmpsNoUpd, nIndIDVer, .T., aNewData )
	   	      				     		    	      	    		    		    		    		    																						        		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrego array com os campos De/Para de gravacao das informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRules := TAF232Rul( cTagOper )								                

			   	oModel:LoadValue( "MODEL_C8R", "C8R_FILIAL", C8R->C8R_FILIAL )															
	            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_C8R", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., , aRules[ nlI, 01 ] ) )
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

Static Function TAF232Rul( cTagOper )
                                 
Local aRull     := {}   
Local aInfoComp := {}       

//O campo referente a extensao da decisao judicial sera gravado na tabela de processos e nao
//faz parte da referida tabela, sendo assim, sera gravado como uma informacao complementar do
//Processo Referenciado.
Aadd( aInfoComp, { 'extDecisao',+;
				   FTafGetVal( '/eSocial/evtTabRubrica/infoRubrica' + cTagOper + '/dadosRubrica/ideProcessoCP/extDecisao',+;
				    'C',.F., , , , 'C93_EPROCC' ) } )
				   			  			   			  
//Regras de Inclusao dos campos da tabela de Rubrica
Aadd( aRull, { "C8R_CODRUB", "/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/ideRubrica/codRubr", "C", .F. } )    	 

Aadd( aRull, { "C8R_DESRUB", "/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/dscRubr", "C", .F. } )   

Aadd( aRull, { "C8R_NATRUB",  +;
				 FGetIdInt( "natRubr", "",+;
				 "/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/natRubr"), "C", .T. } )    	 
				 
Aadd( aRull, { "C8R_INDTRB", "/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/tpRubr", "C", .F. } ) 

Aadd( aRull, { "C8R_CINTPS", +;
				FGetIdInt( "codIncCP", "",+;
				"/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/codIncCP"), "C", .T. } )    	 
				
Aadd( aRull, { "C8R_CINTIR", +;
				FGetIdInt( "codIncIRRF", "",+;
				"/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/codIncIRRF"), "C", .T. } )    

Aadd( aRull, { "C8R_CINTFG", "/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/codIncFGTS", "C", .F. } ) 		

Aadd( aRull, { "C8R_CINTSL", "/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/codIncSIND", "C", .F. } ) 		

Aadd( aRull, { "C8R_REPDSR", +;
				xFunTrcSN( TAFExisTag( "/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/repDSR" ) ,2), "C", .T. } )
				
Aadd( aRull, { "C8R_REPDTE", +;
				xFunTrcSN( TAFExisTag( "/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/rep13" ),2), "C", .T. } )   	
				
Aadd( aRull, { "C8R_REPFER", +;
				xFunTrcSN( TAFExisTag( "/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/repFerias" ),2), "C", .T. } )  	
				
Aadd( aRull, { "C8R_REPREC", +;
				xFunTrcSN( TAFExisTag( "/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/repResc" ),2), "C", .T. } )   
				
Aadd( aRull, { "C8R_FATRUB", "/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/fatorRubr", "N", .F. } ) 			   
	
Aadd( aRull, {"C8R_PROCCP", +;
				FGetIdInt( "tpProcesso", "nrProc", +;
				"/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/ideProcessoCP/tpProcesso", +;
				"/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/ideProcessoCP/nrProc", ,aInfoComp ), "C", .T. } )
				
Aadd( aRull, {"C8R_PROCIR",  +;
				FGetIdInt(  "tpProcesso", "nrProc", +;
				"/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/ideProcessoIRRF/tpProcesso", +;
				"/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/ideProcessoIRRF/nrProc"), "C", .T. } )   	
				
Aadd( aRull, {"C8R_PROCFG",  +;
				FGetIdInt( "tpProcesso", "nrProc", +;
				"/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/ideProcessoFGTS/tpProcesso", +;
				"/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/ideProcessoFGTS/nrProc"), "C", .T. } ) 
				
Aadd( aRull, {"C8R_PROCCS",  +;
				FGetIdInt( "tpProcesso", "nrProc", +;
				"/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/ideProcessoSIND/tpProcesso", +;
				"/eSocial/evtTabRubrica/infoRubrica" + cTagOper + "/dadosRubrica/ideProcessoSIND/nrProc"), "C", .T. } )
	
	                      
Return ( aRull )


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
Function Taf232Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos 	:= {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
Local aLogErro	:= {} 
Local aDadosUtil	:= {}
Local cChave 	:= ""
                 
Default lJob   	:= .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C8R->( Recno() )
 
If (C8R->C8R_STATUS $ (' 1'))	     
	
	//---------------------------------
	// Validações das regras genéricas
	//---------------------------------   
	If C8R->C8R_EVENTO == "E"
		xVldRegra("C8R","REGRA_TABGERAL_EXISTE_REGISTRO_EXCLUIDO",@aLogErro,,"C8R")
	
	ElseIF C8R->C8R_EVENTO == "A"  
		xVldRegra("C8R","REGRA_TABGERAL_EXISTE_REGISTRO_ALTERADO",@aLogErro,,"C8R")
		xVldRegra("C8R","REGRA_TABGERAL_ALTERACAO_PERIODO_CONFLITANTE",@aLogErro,,"C8R")
	
	ElseIF C8R->C8R_EVENTO == "I"  
		xVldRegra("C8R","REGRA_TABGERAL_INCLUSAO_PERIODO_CONFLITANTE",@aLogErro,,"C8R")  
	EndIf
 	       
	aAdd(aDadosUtil, {CtoD("01/" + Substr(C8R->C8R_DTINI,1,2) + "/" + Substr(C8R->C8R_DTINI,3,4)), ;
		LastDate(CtoD("01/" + Substr(C8R->C8R_DTFIN,1,2) + "/" + Substr(C8R->C8R_DTFIN,3,4))), C8R->C8R_FILIAL}) 
	
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "C8R" )       

	//-----------------------------
	// Valido o campo do tipo DATA
	//-----------------------------
	If Empty(C8R->C8R_DTINI)                                           
		//Data obrigatoria para a geracao do XML
		AADD(aLogErro,{"C8R_DTINI","000003","C8R", nRecno }) 	//STR0003 - "Verifique a data Inicial do Registro" 
	ElseIf !xVldFormDt(C8R->C8R_DTINI, "MMAAAA")
		Aadd( aLogErro, { "C8R_DTINI", "000432", "C8R", nRecno } ) //000432 - O valor do campo difere do formato esperado.
	EndIf

	If !Empty(C8R->C8R_DTFIN) 
		If (Len((C8R->C8R_DTFIN)) < 6) .Or. (xFunDtPer(C8R->C8R_DTFIN, .T.) < xFunDtPer(C8R->C8R_DTINI))
			AADD(aLogErro,{"C8R_DTFIN","000004", "C8R", nRecno }) //STR0004 - "Verifique a data Final do Registro"    
		EndIf
		If !xVldFormDt(C8R->C8R_DTFIN, "MMAAAA")
			Aadd( aLogErro, { "C8R_DTFIN", "000432", "C8R", nRecno } ) //000432 - O valor do campo difere do formato esperado.
		EndIf		
	EndIf   
	
	//---------------------
	// Campos obrigatórios
	//---------------------
	If Empty(C8R->C8R_CODRUB)
		AADD(aLogErro,{"C8R_CODRUB","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	ElseIf Substr(C8R->C8R_CODRUB,1,7) == 'ESOCIAL'
		AADD(aLogErro,{"C8R_CODRUB","000602","C8R",nRecno}) //STR0602 - "O código de rúbrica não pode conter a expressão "eSocial" nas 7 (sete) primeiras posições."	
	EndIf 
	
	If Empty(C8R->C8R_DESRUB)
		AADD(aLogErro,{"C8R_DESRUB","000010","C8R",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
	EndIf
	
	//----------------------------------------
	// Valido as opçoes dos campos tipo COMBO
	//----------------------------------------
	If !(C8R->C8R_INDTRB $ "1|2|3|4")
		AADD(aLogErro,{"C8R_INDTRB","000006", "C8R", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	If !(C8R->C8R_CINTFG $ "00|11|91")
		AADD(aLogErro,{"C8R_CINTFG","000006", "C8R",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	If !(C8R->C8R_CINTSL $ "00|11|31|91")
		AADD(aLogErro,{"C8R_CINTSL","000006", "C8R",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	If !(C8R->C8R_REPDSR $ "1|2")
		AADD(aLogErro,{"C8R_REPDSR","000006", "C8R", nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	If !(C8R->C8R_REPDTE $ "1|2")
		AADD(aLogErro,{"C8R_REPDTE","000006", "C8R",nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	If !(C8R->C8R_REPFER $ "1|2")
		AADD(aLogErro,{"C8R_REPFER","000006", "C8R", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	If !(C8R->C8R_REPREC $ "1|2")
		AADD(aLogErro,{"C8R_REPREC","000006", "C8R",nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	
	//--------------------------------
	// Validações de consultas padrão
	//--------------------------------
	If !Empty(C8R->C8R_NATRUB)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8R->C8R_NATRUB
		xValRegTab("C89",cChave,1,aCampos,@aLogErro, cTod( "01/" + Substr( C8R->C8R_DTINI, 1, 2 ) + "/" + Substr( C8R->C8R_DTINI, 3, 4 ) ), { "C8R", "C8R_NATRUB", nRecno })
	EndIf
	
	If !Empty(C8R->C8R_CINTPS)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8R->C8R_CINTPS
		xValRegTab("C8T",cChave,1,aCampos,@aLogErro, cTod( "01/" + Substr( C8R->C8R_DTINI, 1, 2 ) + "/" + Substr( C8R->C8R_DTINI, 3, 4 ) ), { "C8R", "C8R_CINTPS", nRecno })
	EndIf
	
	If !Empty(C8R->C8R_CINTIR)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8R->C8R_CINTIR
		xValRegTab("C8U",cChave,1,aCampos,@aLogErro, cTod( "01/" + Substr( C8R->C8R_DTINI, 1, 2 ) + "/" + Substr( C8R->C8R_DTINI, 3, 4 ) ), { "C8R", "C8R_CINTIR", nRecno })
	EndIf
	
	If !Empty(C8R->C8R_PROCCP)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8R->C8R_PROCCP+"1"
		xValRegTab("C93",cChave,5,aCampos,@aLogErro, cTod( "01/" + Substr( C8R->C8R_DTINI, 1, 2 ) + "/" + Substr( C8R->C8R_DTINI, 3, 4 ) ), { "C8R", "C8R_CINTIR", nRecno })
	EndIf
	
	//Como a consulta padrao se relaciona com a mesma tabela, nao preciso realizar a busca se a informacao for a mesma que a anterior
	If !Empty(C8R->C8R_PROCIR) .And. ( C8R->C8R_PROCCP <> C8R->C8R_PROCIR )  
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8R->C8R_PROCIR+"1"
		xValRegTab("C93",cChave,5,aCampos,@aLogErro, cTod( "01/" + Substr( C8R->C8R_DTINI, 1, 2 ) + "/" + Substr( C8R->C8R_DTINI, 3, 4 ) ), { "C8R", "C8R_PROCIR", nRecno } )
	EndIf
	
	//Como a consulta padrao se relaciona com a mesma tabela, nao preciso realizar a busca se a informacao for a mesma que a anterior
	If !Empty(C8R->C8R_PROCFG) .And. ( C8R->C8R_PROCFG <> C8R->C8R_PROCCP ) .And. ( C8R->C8R_PROCFG <> C8R->C8R_PROCIR ) 
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8R->C8R_PROCFG+"1"
		xValRegTab("C93",cChave,5,aCampos,@aLogErro, cTod( "01/" + Substr( C8R->C8R_DTINI, 1, 2 ) + "/" + Substr( C8R->C8R_DTINI, 3, 4 ) ), { "C8R", "C8R_PROCFG", nRecno })
	EndIf
	
	//Como a consulta padrao se relaciona com a mesma tabela, nao preciso realizar a busca se a informacao for a mesma que a anterior
	IF !Empty(C8R->C8R_PROCCS) .And. ( C8R->C8R_PROCCS <> C8R->C8R_PROCCP ) .And. ( C8R->C8R_PROCCS <> C8R->C8R_PROCIR ) .And. ( C8R->C8R_PROCCS <> C8R->C8R_PROCFG )  
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8R->C8R_PROCCS+"1"
		xValRegTab("C93",cChave,5,aCampos,@aLogErro, cTod( "01/" + Substr( C8R->C8R_DTINI, 1, 2 ) + "/" + Substr( C8R->C8R_DTINI, 3, 4 ) ), { "C8R", "C8R_PROCCS", nRecno } )
	EndIf
	
	//ATUALIZO O STATUS DO REGISTRO
	If Len(aLogErro)>0	
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("C8R",.F.)
	    	C8R->C8R_STATUS := "1" 
	    C8R->( MsUnlock() )    
	Else
		RecLock("C8R",.F.)
	    	C8R->C8R_STATUS := "0" 
	    C8R->( MsUnlock() )        
	EndIf

Else
	AADD(aLogErro,{"C8R_ID","000305", "C8R", nRecno })   
EndIf	

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)