#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA268.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA268

Cadastro MVC de Atividades desempenhadas 

@author Leandro Prado
@since 23/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA268()

Local cMensagem	  := ""
Local cEnter	  := Chr(13) + Chr(10)  
Local oBrw := FwMBrowse():New()


// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo	:= STR0003 // #"Dicionário Incompatível"
	cMensagem	:= TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0004 }, 3 ) // #"Encerrar"
	
Else

	oBrw:SetDescription(STR0001) //"Atividades desempenhadas "
	oBrw:SetAlias("CRK")
	oBrw:SetMenuDef("TAFA268")
	oBrw:SetFilterDefault( "(CRK_ATIVO == '1')" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	
	oBrw:AddLegend( "CRK_EVENTO == 'I' ", "GREEN", "Registro Incluído" )
	oBrw:AddLegend( "CRK_EVENTO == 'A' ", "YELLOW", "Registro Alterado" )
	oBrw:AddLegend( "CRK_EVENTO == 'E' ", "RED", "Registro Excluído" )
	
	oBrw:Activate()

EndIf

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 23/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF268Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf268Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'CMG', 'TAFA268' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA268' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA268" , , aFuncao)
EndIf
Return( aRotina )
//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC
@author Leandro Prado
@since 23/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruCRK := FwFormStruct(1,"CRK")
Local oStruCMG := FwFormStruct(1,"CMG")
Local oModel   := MpFormModel():New("TAFA268",,,{|oModel| SaveModel(oModel)})


lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCRK:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields("MODEL_CRK",/*cOwner*/,oStruCRK)

oModel:AddGrid("MODEL_CMG","MODEL_CRK",oStruCMG)
oModel:GetModel("MODEL_CMG"):SetOptional(.T.)
oModel:GetModel("MODEL_CMG"):SetUniqueLine({"CMG_CODSEQ"})

oModel:SetRelation("MODEL_CMG",{ {"CMG_FILIAL","xFilial('CMG')"}, {"CMG_ID","CRK_ID"}, {"CMG_VERSAO","CRK_VERSAO"} },CMG->(IndexKey(1)) )

oModel:GetModel("MODEL_CRK"):SetPrimaryKey({"CRK_FILIAL","CRK_ID", "CRK_VERSAO"})

Return oModel


//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Leandro Prado
@since 23/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local oModel    	:= FWLoadModel("TAFA268")
Local oStruCMG	:= Nil
Local oStruCRK	:= Nil
Local oView    	:= FWFormView():New()
Local cCmpFil   	:= ""

oView:SetModel(oModel)

cCmpFil := "CRK_ID|CRK_VERSAO|CRK_CODFUN|CRK_DCODFU|CRK_DTALDE|"
oStruCRK := FwFormStruct(2,"CRK",{|x| AllTrim(x) + "|" $ cCmpFil } )

cCmpFil := "CMG_ID|CMG_VERSAO|CMG_CODSEQ|CMG_DESATV|"
oStruCMG := FwFormStruct(2,"CMG",{|x| AllTrim(x) + "|" $ cCmpFil } ) 


oView:AddField("VIEW_CRK",oStruCRK,"MODEL_CRK")
oView:EnableTitleView("VIEW_CRK",STR0001)//"Atividades desempenhadas "

oView:AddGrid("VIEW_CMG",oStruCMG,"MODEL_CMG")
oView:EnableTitleView("VIEW_CMG",STR0002) //"Descrição das atividades desempenhadas"

oView:CreateHorizontalBox("CRK",30)
oView:CreateHorizontalBox("CMG",70)

oView:SetOwnerView("VIEW_CRK","CRK")
oView:SetOwnerView("VIEW_CMG","CMG")

oView:AddIncrementField( 'VIEW_CMG', 'CMG_CODSEQ' )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCRK,"CRK")		 
EndIf


Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no fin1al, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Leandro Prado
@since 09/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local cVerAnt    := ""  
Local cProtocolo := ""
Local cVersao    := ""  
Local cChvRegAnt := ""
Local cEvento	 := ""
Local nOperation := oModel:GetOperation()

Local nlI, nlY   := 0 
Local aGrava     := {}
Local aGravaCMG  := {}

Local oModelCRK  := Nil
Local oModelCMG  := Nil

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CRK', 'CRK_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CRK->( DbSetOrder( 3 ) )
	    If CRK->( MsSeek( xFilial( 'CRK' ) + M->CRK_ID + '1' ) )
	    	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CRK->CRK_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
					oModel:DeActivate()
					oModel:SetOperation( 4 ) 	
					oModel:Activate()
		        EndIf
		        
				oModelCRK := oModel:GetModel( 'MODEL_CRK' )     
				oModelCMG := oModel:GetModel( 'MODEL_CMG' )     						
										
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt   	:= oModelCRK:GetValue( "CRK_VERSAO" )				
				cProtocolo	:= oModelCRK:GetValue( "CRK_PROTUL" )
				cEvento	:= oModelCRK:GetValue( "CRK_EVENTO" )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To 1
					For nlY := 1 To Len( oModelCRK:aDataModel[ nlI ] )			
						Aadd( aGrava, { oModelCRK:aDataModel[ nlI, nlY, 1 ], oModelCRK:aDataModel[ nlI, nlY, 2 ] } )									
					Next
				Next 
				  																			
	
				For nlI := 1 To oModel:GetModel( 'MODEL_CMG' ):Length() 
					oModel:GetModel( 'MODEL_CMG' ):GoLine(nlI)
	
					If !oModel:GetModel( 'MODEL_CMG' ):IsDeleted()								
						aAdd (aGravaCMG ,{oModelCMG:GetValue('CMG_CODSEQ'),;
											oModelCMG:GetValue('CMG_DESATV')} )
					EndIf	
				Next
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³ 
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FAltRegAnt( 'CRK', '2' )
			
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
					oModel:LoadValue( 'MODEL_CRK', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
				Next        
	
				For nlI := 1 To Len( aGravaCMG )
					If nlI > 1
						oModel:GetModel( 'MODEL_CMG' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_CMG", "CMG_CODSEQ", 	aGravaCMG[nlI][1] )
					oModel:LoadValue( "MODEL_CMG", "CMG_DESATV", 	aGravaCMG[nlI][2] )
	           				            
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
				oModel:LoadValue( 'MODEL_CRK', 'CRK_VERSAO', cVersao )
				oModel:LoadValue( 'MODEL_CRK', 'CRK_VERANT', cVerAnt )
				oModel:LoadValue( 'MODEL_CRK', 'CRK_PROTPN', cProtocolo )
				oModel:LoadValue( 'MODEL_CRK', 'CRK_PROTUL', "" )
				
				If nOperation == MODEL_OPERATION_DELETE 		
					oModel:LoadValue( 'MODEL_CRK', 'CRK_EVENTO', "E" )                                               		                    		
				Else
					If cEvento == "E"
						oModel:LoadValue( 'MODEL_CRK', 'CRK_EVENTO', "I" )
					Else
						oModel:LoadValue( 'MODEL_CRK', 'CRK_EVENTO', "A" )
					EndIf			
				EndIf
				    
				FwFormCommit( oModel )
				
			Else         
				cChvRegAnt := CRK->(CRK_ID + CRK_VERANT)              
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If CRK->CRK_EVENTO == "E"
	                If nOperation == MODEL_OPERATION_DELETE
	                	If Aviso( "Registro Excluído", "O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?", { "Excuir", "Manter" }, 1 ) == 2 
	                		cChvRegAnt := ""
	                	EndIf
		            Else
	                	oModel:LoadValue( "MODEL_CRK", "CRK_EVENTO", "A" )
	                EndIf
				EndIf
													
				If !Empty( cChvRegAnt )
					TAFAltStat( 'CRK', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If CRK->CRK_EVENTO == "A" .Or. CRK->CRK_EVENTO == "E"
							TAFRastro( 'CRK', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf				
		EndIf
	EndIf      
			
End Transaction 

Return ( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF268Xml
Funcao de geracao do XML para aten der o registro S-2360/S-2365
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cLayout - Informa qual é o layout que deverá ser gerado
lJob - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2360/S-2365

@author Leandro Prado
@since 25/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF268Xml(cAlias,nRecno,nOpc,lJob, cLayout)

Local cXml			:= ""
Local cInfEvt		:= ""
Default lJob		:= .F.
Default cLayout	:= "2420"


cInfEvt := CRK->CRK_VERSAO

("C9V")->( DbSetOrder( 3 ) )
("C9V")->( DbSeek ( xFilial("C9V")+CRK->CRK_CODFUN+"1") )

cXml :="<ideVinculo>"
cXml +=		xTafTag("cpfTrab",C9V->C9V_CPF)
cXml +=		xTafTag("nisTrab",C9V->C9V_NIS)
cXml +=		xTafTag("matricula",C9V->C9V_MATRIC)
cXml +="</ideVinculo>"
cXml +="<infoAtivDesemp>"
cXml +=	xTafTag("dtAltAtivDesemp",CRK->CRK_DTALDE)

("CMG")->( DbSetOrder( 1 ) )
("CMG")->( DbSeek ( xFilial("CMG")+CRK->CRK_ID+CRK->CRK_VERSAO) )
//Laço para geração dos registros filhos
While CMG->( !Eof()) .And. (CRK->CRK_ID+CRK->CRK_VERSAO == CMG->CMG_ID+CMG->CMG_VERSAO)
	cXml +="<descAtividade>"
	cXml +=	xTafTag("descAtivDesemp",CMG->(CMG_DESATV))
	cXml +="</descAtividade>"

	CMG->( dbSkip() )
End

cXml +="</infoAtivDesemp>"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml, "CRK",cLayout, "AtivDesemp", cInfEvt)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF268Grv    
Funcao de gravacao para atender o registro S-2365

@parametros:                
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP para onde as informacoes deverao ser importadas
oDados -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )  

@Return    
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as 
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao 

@author Leandro Prado
@since 26/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF268Grv( cLayout, nOpc, cFilEv, oXML )
       
Local cCmpsNoUpd	:= "|CRK_FILIAL|CRK_ID|CRK_VERSAO|CRK_DTALDE|CRK_VERANT|CRK_PROTPN|CRK_EVENTO|CRK_STATUS|CRK_ATIVO|"
Local nlI       	:= 0
Local lRet 		:= .F.
Local aIncons		:= {}
Local aRules 	   	:= {}
Local aChave  	:= {}
Local oModel  	:= Nil
Local nCMG			:= 0
Local nJ			:= 0
Local cEnter		:= Chr(13) + Chr(10)
Local cMensagem  	:= ""

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  	:= {}

Default cLayout	:= ""
Default nOpc 		:= 1
Default cFilEv 	:= ""
Default oXML		:= Nil


// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem := STR0003 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else


	oDados := oXML
	
	Aadd( aChave, { "C", "CRK_CODFUN", FGetIdInt( "cpfTrab","matricula", "/evtAtivDesemp/infEvento/ideVinculo/cpfTrab",;
		 																		"/evtAtivDesemp/infEvento/ideVinculo/matricula"), .T. } )
	Aadd( aChave, { "D", "CRK_DTALDE", "/evtAtivDesemp/infEvento/infoAtivDesemp/dtAltAtivDesemp", .F.}  )	
		
	nIndice := 2	
	
	Begin Transaction
	//Funcao para validar se a operacao desejada pode ser realizada
		If FTafVldOpe( 'CRK', nIndice, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA268', cCmpsNoUpd,1 )
	   	      				     		    	      	    		    		    		    		    					
																
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF268Rul( cLayout )
	        		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5
				oModel:LoadValue( "MODEL_CRK", "CRK_FILIAL", CRK->CRK_FILIAL ) 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )
					oModel:LoadValue( "MODEL_CRK", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
				Next
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se trata de uma alteracao deleto todas as linhas do Grid³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (nOpc == 4) 
					For nJ := 1 to oModel:GetModel( 'MODEL_CMG' ):Length()
						oModel:GetModel( 'MODEL_CMG' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CMG' ):DeleteLine()
					Next nJ
				EndIf	
				
				
				/* Esse layout, possui registros 'filhos'(fatoresRisco) e 'netos'(epi). Então faço o controle para salvar
			 	a quantidade de nós que estiverem no xml para os 'filhos' e seus respectivos 'netos'.*/
			 	// CMG			 	
			 	nCMG := 1
				While oDados:XPathHasNode( "/evtAtivDesemp/infEvento/infoAtivDesemp/descAtividade[" + CVALTOCHAR(nCMG) + "]"  )
					If (nCMG > 1)  .Or. (nOpc == 4)			
						// é necessário atribuir LVALID para que permita o addline();
			          	oModel:GetModel( "MODEL_CMG" ):LVALID := .T.            			
						oModel:GetModel( "MODEL_CMG" ):AddLine()					
					EndIf
					//Começa a salvar as informações;
					oModel:LoadValue( "MODEL_CMG", "CMG_CODSEQ", STRZERO(nCMG, 6) )
					oModel:LoadValue( "MODEL_CMG", "CMG_DESATV", FTafGetVal( "/evtAtivDesemp/infEvento/infoAtivDesemp/descAtividade[" + CVALTOCHAR(nCMG) + "]/descAtivDesemp","C", .F., @aIncons, .F. ) )				
					nCMG := nCMG + 1
				EndDo					        							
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
	aChave	:= Nil
	
	oModel	:= Nil

EndIf

Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF268Rul           

Regras para gravacao das informacoes do registro S-2365

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes

@author Leandro Prado
@since 26/09/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF268Rul( cTagOper )
Local aRull	:= {}

// Campos da tabela CRK	
Aadd( aRull, { "CRK_CODFUN", FGetIdInt( "cpfTrab","matricula","/evtAtivDesemp/infEvento/ideVinculo/cpfTrab",;
	 																		"/evtAtivDesemp/infEvento/ideVinculo/matricula"), "C", .T. } ) //Funcionario
Aadd( aRull, { "CRK_DTALDE", "/evtAtivDesemp/infEvento/infoAtivDesemp/dtAltAtivDesemp", "D", .F. } )	//dtFimCondicao
   
Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf268Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Leandro Prado
@since 09/10/2013
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf268Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro   := {}
Local aDadosUtil := {}
Local lValida    := .F.

Default lJob     := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CRK->( Recno() )

lValida := ( CRK->CRK_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"CRK_ID","000305","CRK",nRecno}) //STR305 - "Registros que já foram transmitidos ao Fisco, não podem ser validados"
Else
	If Empty(CRK->CRK_CODFUN)
		aAdd(aLogErro,{"CRK_CODFUN","000295","CRK",nRecno}) //STR0295 - "Informação obrigatória para geração do arquivo XML"
	Else
		aAdd(aDadosUtil,{CRK->CRK_CODFUN,CRK->CRK_DTALDE})
		xVldRegra("CRK","REGRA_EXISTE_CAT_OBITO_ANTERIOR",aLogErro,aDadosUtil, "CRK" )
		xVldRegra("CRK","REGRA_EXISTE_VINCULO",aLogErro,aDadosUtil, "CRK")
		xVldRegra("CRK","REGRA_VINCULO_ATIVO_NA_DTEVENTO",aLogErro,aDadosUtil, "CRK")

		aDadosUtil := {}
		("C9V")->(DBSetOrder(3))
		If ("C9V")->(MsSeek(xFilial("C9V") + CRK->CRK_CODFUN + "1"))
			If DToS(CRK->CRK_DTALDE) < DToS(C9V->C9V_DTADMI)
				aAdd(aLogErro,{"CRK_DTALDE","000003","CRK",nRecno}) //STR0003 - "Verifique a data Inicial do Registro"
			EndIf
		Else
			aAdd(aLogErro,{"CRK_CODFUN","000295","CRK",nRecno}) //STR0295 - "Informação obrigatória para geração do arquivo XML"
		EndIf
	EndIf

	//Data obrigatoria para a geracao do XML
	If Empty(DTOS(CRK->CRK_DTALDE))
		aAdd(aLogErro,{"CRK_DTALDE","000003","CRK",nRecno}) //STR0003 - "Verifique a data Inicial do Registro"
	EndIf

	//ATUALIZO O STATUS DO REGISTRO
	If Len(aLogErro) > 0
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("CRK",.F.)
			CRK->CRK_STATUS := "1"	
		CRK->( MsUnlock() )
	Else
		RecLock("CRK",.F.)
		CRK->CRK_STATUS := "0"
		CRK->( MsUnlock() )
	EndIf
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)