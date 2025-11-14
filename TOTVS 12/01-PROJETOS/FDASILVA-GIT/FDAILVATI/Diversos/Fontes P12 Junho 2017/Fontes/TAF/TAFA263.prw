#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA263.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA263
Aviso Prévio (S-2400)

@author Anderson Costa
@since 10/09/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA263()
Local oBrw := FWmBrowse():New()

oBrw:SetDescription(STR0001)    //"Aviso Prévio"
oBrw:SetAlias( 'CM8')
oBrw:SetMenuDef( 'TAFA263' )
oBrw:SetFilterDefault( "CM8_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )

oBrw:AddLegend( "CM8_EVENTO == 'I' ", "GREEN"	, "Registro Incluído" )
oBrw:AddLegend( "CM8_EVENTO == 'A' ", "YELLOW"	, "Registro Alterado" )
oBrw:AddLegend( "CM8_EVENTO == 'E' ", "RED"		, "Registro Excluído" ) 

oBrw:Activate()
	
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Anderson Costa
@since 10/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "" , "TAF263Xml" , "1" }, { "" , "Taf263Vld" , "2" },{ "" , "xFunHisAlt( 'CM8','TAFA263' )", "3" }} 
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA263' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA263" , , aFuncao)
EndIf

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Anderson Costa
@since 10/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruCM8  :=  FWFormStruct( 1, 'CM8' )

Local oModel    :=  MPFormModel():New( 'TAFA263' ,,,{|oModel| SaveModel(oModel)})

oModel:AddFields('MODEL_CM8', /*cOwner*/, oStruCM8)

oModel:GetModel('MODEL_CM8'):SetPrimaryKey({'CM8_FILIAL', 'CM8_ID', 'CM8_VERSAO'})

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Anderson Costa
@since 10/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel   := FWLoadModel( 'TAFA263' )
Local oStruCM8 := FWFormStruct( 2, 'CM8' )
Local oView    := FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_CM8', oStruCM8, 'MODEL_CM8' )
oView:EnableTitleView( 'VIEW_CM8', STR0001)     //"Aviso Prévio e Cancelamento de Aviso Prévio"
                                           
oView:CreateHorizontalBox( 'FIELDSCM8', 100)  

oView:SetOwnerView( 'VIEW_CM8', 'FIELDSCM8' )

xFunRmFStr(oStruCM8, 'CM8')//Retira campos de controle da visualização da tela

Return oView
//-------------------------------------------------------------------	
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo	

@author Evandro dos Santos Oliveira
@since 25/10/2013
@version 1.0
		
@param  oModel - Modelo de dados
@return .T.
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

	Local nOperation := oModel:GetOperation()
	Local oModelCM8  := oModel:GetModel("MODEL_CM8") 
	Local cVerAnt    := ""  
	Local cProtocolo := ""
	Local cVersao    := ""    
	Local cEvento	 := "" 
	Local cChvRegAnt := ""
	Local nX,nY		 := 0
	Local aGrava	 := {}
	Local lRetorno	:= .T.

	Begin Transaction	
		If nOperation == MODEL_OPERATION_INSERT
			oModel:LoadValue( 'MODEL_CM8', 'CM8_VERSAO', xFunGetVer() ) 
			FwFormCommit( oModel ) 
		ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Seek para posicionar no registro antes de realizar as validacoes,³
			//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
			//³os campos nao usados como _STATUS                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    CM8->( DbSetOrder( 4 ) )
		    If CM8->( MsSeek( xFilial( 'CM8' ) + M->CM8_ID + '1' ) )
	    		
				If CM8->CM8_STATUS $ ( "2|3|4" )   
				
					If nOperation == MODEL_OPERATION_DELETE 
						lRetorno := .F.	
					Else
				
						oModelCM8 := oModel:GetModel( 'MODEL_CM8' )  
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Busco a versao anterior do registro para gravacao do rastro³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cVerAnt   	:= oModelCM8:GetValue( "CM8_VERSAO" )				
						cProtocolo	:= oModelCM8:GetValue( "CM8_PROTUL" )
						cEvento	:= oModelCM8:GetValue( "CM8_EVENTO" )   
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Neste momento eu gravo as informacoes que foram carregadas    ³
						//³na tela, pois o usuario ja fez as modificacoes que precisava  ³
						//³mesmas estao armazenadas em memoria, ou seja, nao devem ser   ³
						//³consideradas agora.					                         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nX := 1 To 1
							For nY := 1 To Len( oModelCM8:aDataModel[ nX ] )			
								Aadd( aGrava, { oModelCM8:aDataModel[ nX, nY, 1 ], oModelCM8:aDataModel[ nX, nY, 2 ] } )									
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
						FAltRegAnt( 'CM8', '2' ) 
						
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
						For nX := 1 To Len( aGrava )	
							oModel:LoadValue( 'MODEL_CM8', aGrava[ nX, 1 ], aGrava[ nX, 2 ] )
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
						oModel:LoadValue( 'MODEL_CM8', 'CM8_VERSAO', cVersao )
						oModel:LoadValue( 'MODEL_CM8', 'CM8_VERANT', cVerAnt )
						oModel:LoadValue( 'MODEL_CM8', 'CM8_PROTPN', cProtocolo )
						oModel:LoadValue( 'MODEL_CM8', 'CM8_PROTUL', "" )
						
						If cEvento == "E"
							oModel:LoadValue( 'MODEL_CM8', 'CM8_EVENTO', "I" )
						Else
							oModel:LoadValue( 'MODEL_CM8', 'CM8_EVENTO', "A" )
						EndIf
		
						If nOperation == MODEL_OPERATION_DELETE 		
							oModel:LoadValue( 'MODEL_CM8', 'CM8_EVENTO', "E" )                                               		                    		
						Else
							If cEvento == "E"
								oModel:LoadValue( 'MODEL_CM8', 'CM8_EVENTO', "I" )
							Else
								oModel:LoadValue( 'MODEL_CM8', 'CM8_EVENTO', "A" )
							EndIf			
						EndIf		
							    
						FwFormCommit( oModel ) 
					EndIf
				Else
					cChvRegAnt := CM8->CM8_ID + CM8_VERANT              
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
					//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If CM8->CM8_EVENTO == "E"
		                If nOperation == MODEL_OPERATION_DELETE
		                	If Aviso( "Registro Excluído", "O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?", { "Excuir", "Manter" }, 1 ) == 2 
		                		cChvRegAnt := ""
		                	EndIf
			            Else
		                	oModel:LoadValue( "MODEL_CM8", "CM8_EVENTO", "A" )
		                EndIf
					EndIf
														
					If !Empty( cChvRegAnt )
						TAFAltStat( 'CM8', " " )
						FwFormCommit( oModel )				
						If nOperation == MODEL_OPERATION_DELETE
							If CM8->CM8_EVENTO == "A" .Or. CM8->CM8_EVENTO == "E"
								TAFRastro( 'CM8', 1, cChvRegAnt, .T. )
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
/*/{Protheus.doc} TAF263Vld	
@author Evandro dos Santos Oliveira
@since 28/10/2013
@version 1.0
		
@Param:
lJob - Informa se foi chamado por Job

@return:
.T.
/*/
//-------------------------------------------------------------------
Function TAF263Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro		:= {} 
Local aCampos   	:= {}
Local cStatus		:= 0 
Local cChaveFun     := ""

Default lJob := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CM8->( Recno() )

If (CM8->CM8_STATUS) $ " 1"
	
	If nOpc <> 5	
		DBSelectArea("C9V")  
		C9V->(DBSetOrder(2))
		If !C9V->(MsSeek(CM8->CM8_FILIAL+CM8->CM8_TRABAL+"1"))
			aAdd(aLogErro,{"CM8_TRABAL","000010","CM8", nRecno }) //Campo Inconsistente ou Vazio		
		Else
		  	cChaveFun := C9V->C9V_FILIAL+C9V->C9V_ID+C9V->C9V_VERSAO
		EndIf
				
		CUP->(DBSetOrder(1))
		CUP->(MsSeek(cChaveFun)) 					
		If CM8->CM8_DTAVIS < CUP->CUP_DTADMI
			aAdd(aLogErro,{"CM8_DTAVIS"	,"000319","CM8",nRecno})	//STR0319 - A Data do Aviso Previo deve ser posterior a data de admissao do funcionario
		EndIf
		
		If CM8->CM8_DTAFAS < CM8->CM8_DTAVIS 
			aAdd(aLogErro,{"CM8_DTAFAS"	,"000320","CM8",nRecno})	//STR0320 - Data projetada para o afastamento deve ser posterior a data do Aviso Previo
		EndIf
		
		If !(CM8->CM8_TPAVIS $ "1|2|3|4")
			aAdd(aLogErro,{"CM8_TPAVIS"	,"000006","CM8",nRecno})	//STR0006 - Conteudo do campo nao condiz com as opcoes possiveis 
		EndIf
		
	EndIf
    
	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	
	Begin Transaction 
		If RecLock("CM8",.F.)
			CM8->CM8_STATUS := cStatus
			CM8->(MsUnlock())
		EndIf
	End Transaction 
Else
	AADD(aLogErro,{"CM8","000305","CM8",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf
		
//Nao apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	
	
Return(aLogErro)


//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF263Xml
Retorna o Xml do Registro Posicionado 
	
@author Evandro dos Santos Oliveira
@since 28/10/2013
@version 1.0
		
@Param:
lJob - Informa se foi chamado por Job

@return
cXml - Estrutura do Xml do Layout S-2400 
/*/
//-------------------------------------------------------------------
Function TAF263Xml(cAlias,nRecno,nOpc,lJob)

	Local cXml    	:= ""
	Local cLayout 	:= "2400"
	Local cReg    	:= "AvisoPrevio" 
	
	Default lJob 		:= .F.
	Default cAlias 	:= "CM8"
	Default nRecno	:= 1
	Default nOpc		:= 1
		
	DBSelectArea("C9V")  
	C9V->(DBSetOrder(2))
	C9V->(MsSeek(CM8->CM8_FILIAL+CM8->CM8_TRABAL+"1"))
	cXml +=		"<ideVinculo>"    
	cXml +=	    	xTafTag("cpfTrab",C9V->C9V_CPF)  
	cXml +=			xTafTag("nisTrab",C9V->C9V_NIS)

	CUP->(DBSetOrder(1))
	CUP->(MsSeek(C9V->C9V_FILIAL+C9V->C9V_ID+C9V->C9V_VERSAO)) 
	cXml +=			xTafTag("matricula",CUP->CUP_MATRIC)	

	cXml +=		"</ideVinculo>"
	cXml +=		"<infoAvisoPrevio>"
	cXml +=			xTafTag("dtAvisoPrevio",CM8->CM8_DTAVIS)	
	cXml +=			xTafTag("dtPrevDesligamento",CM8->CM8_DTAFAST)
	cXml +=			xTafTag("tpAvisoPrevio",CM8->CM8_TPAVIS)	
	cXml +=			xTafTag("observacao",CM8->CM8_OBSERV)	
	cXml +=		"</infoAvisoPrevio>"
		
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³Estrutura do cabecalho³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cXml := xTafCabXml(cXml,"CM8",cLayout,cReg)
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³Executa gravacao do registro³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If !lJob
		xTafGerXml(cXml,cLayout)
	EndIf
	
Return(cXml)
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF263Grv
	
@author Evandro dos Santos Oliveira
@since 25/10/2013
@version 1.0
		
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
/*/
//-------------------------------------------------------------------
Function TAF263Grv( cLayout, nOpc, cFilEv, oXML )

	Local cCmpsNoUpd 	:= "|CM8_FILIAL|CM8_ID|CM8_VERSAO|CM8_VERANT|CM8_PROTUL|CM8_PROTPN|CM8_EVENTO|CM8_STATUS|CM8_ATIVO|"
	Local cCabec     	:= "/eSocial/evtAvisoPrevio"
	Local lRet       	:= .F.
	Local aIncons    	:= {}
	Local aRules     	:= {}
	Local aChave     	:= {}
	Local oModel     	:= Nil
	Local nX			:= 0
	
	Private oDados   	:= {}
	Private lVldModel 	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
	
	Default cLayout 	:= ""
	Default nOpc     	:= 1
	Default cFilEv   	:= ""
	Default oXML     	:= Nil
	
	oDados := oXML
	
	If nOpc <> 5
		Aadd( aChave, { "C", "CM8_TRABAL"	, FGetIdInt( "cpfTrab", "", cCabec + "/ideVinculo/cpfTrab" ), .T. } )
		aAdd( aChave, { "D", "CM8_DTAVIS"	, cCabec +  "/infoAvisoPrevio/dtAvisoPrevio", .F. } )
		
		Begin Transaction 
			If FTafVldOpe( "CM8", 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA263", cCmpsNoUpd )
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                                    
				  ³Carrego array com os campos De/Para de gravacao das informacoes  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				aRules := TAF263Rul(cCabec)
				oModel:LoadValue( "MODEL_CM8", "CM8_FILIAL", CM8->CM8_FILIAL )															
		            			
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³Rodo o aRules para gravar as informacoes³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				For nX := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_CM8", aRules[ nX, 01 ], FTafGetVal( aRules[ nX, 02 ], aRules[nX, 03], aRules[nX, 04], @aIncons, .F. ) )
				Next 
			
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³Efetiva a operacao desejada³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				FWFormCommit( oModel )	 
				lRet := .T.							 			   
				oModel:DeActivate()
		
			EndIf
		End Transaction	
	EndIf

Return { lRet, aIncons } 
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF263Rul
Regras para gravacao das informacoes do registro S-2400 do E-Social
	
@author Evandro dos Santos Oliveira
@since 25/10/2013
@version 1.0
		
@return
aRull  - Regras para a gravacao das informacoes
/*/
//-------------------------------------------------------------------
Function TAF263Rul(_cCabec)

	Local aRull   := {}

  	aAdd( aRull, { "CM8_TRABAL"  	, FGetIdInt( "cpfTrab", "", _cCabec + "/ideVinculo/cpfTrab")    		, "C", .T. } ) //Id.Funcionário
	aAdd( aRull, { "CM8_DTAVIS" 	, _cCabec +  "/infoAvisoPrevio/dtAvisoPrevio"					   		, "D", .F. } ) //Data Aviso
	aAdd( aRull, { "CM8_DTAFAS" 	, _cCabec +  "/infoAvisoPrevio/dtPrevAfastamento"					   	, "D", .F. } ) //Data Afastamento
	aAdd( aRull, { "CM8_TPAVIS" 	, _cCabec +  "/infoAvisoPrevio/tpAvisoPrevio"					 	  	, "C", .F. } ) //Tipo de Aviso
	aAdd( aRull, { "CM8_OBSERV" 	, _cCabec +  "/infoAvisoPrevio/observacao"					 	  		, "C", .F. } ) //Observacao

Return(aRull)