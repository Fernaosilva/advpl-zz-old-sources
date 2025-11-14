#Include 'Protheus.ch'
#Include 'FwMVCDef.CH' 
#Include "TAFA286.CH" 
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAFA286
Cancelamento do Aviso Prévio
	
@author Evandro dos Santos Oliveira
@since 25/10/2013
@version 1.0		
/*/
//-------------------------------------------------------------------
Function TAFA286()

Local cTitulo, cMensagem	:= ""
Local oBrw	:=  FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0002 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0003 }, 3 ) // #"Encerrar"
	
Else
	oBrw:SetDescription(STR0001) //"Cancelamento do Aviso Previo"
	oBrw:SetAlias( 'CRG')
	oBrw:SetMenuDef('TAFA286')
	oBrw:SetFilterDefault( "CRG_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	oBrw:AddLegend( "CRG_EVENTO == 'I' ", "GREEN"	, "Registro Incluído" )
	oBrw:AddLegend( "CRG_EVENTO == 'A' ", "YELLOW"	, "Registro Alterado" )
	oBrw:AddLegend( "CRG_EVENTO == 'E' ", "RED"		, "Registro Excluído" ) 
	oBrw:Activate()

EndIf
	
Return Nil
//-------------------------------------------------------------------	
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu
	
@author Evandro dos Santos Oliveira
@since 25/10/2013
@version 1.0		
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := {{ "" , "TAF286Xml" , "1" }, { "" , "TAF286Vld" , "2" },{ "" , "xFunHisAlt( 'CRG','TAFA286' )", "3" }}
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA286' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA286" , , aFuncao)
EndIf
	
Return (aRotina )
//-------------------------------------------------------------------	
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model
	
@author Evandro dos Santos Oliveira
@since 25/10/2013
@version 1.0		
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruCRG  	:= 	FWFormStruct( 1, 'CRG' )
Local oModel    	:= 	MPFormModel():New( 'TAFA286',,,{|oModel| SaveModel(oModel)})

oModel:AddFields('MODEL_CRG', /*cOwner*/, oStruCRG)
oModel:GetModel ('MODEL_CRG'):SetPrimaryKey({'CRG_FILIAL', 'CRG_ID', 'CRG_VERSAO'})

Return oModel
//-------------------------------------------------------------------	
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View
	
@author Evandro dos Santos Oliveira
@since 25/10/2013
@version 1.0		
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local   oModel  	:=  FWLoadModel( 'TAFA286' )
Local   oStruCRG	:=  FWFormStruct( 2, 'CRG' )
Local   oView   	:=  FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_CRG', oStruCRG, 'MODEL_CRG' )

oView:EnableTitleView( 'VIEW_CRG',STR0001) //'Cancelamento do Aviso Previo' 
oView:CreateHorizontalBox( 'FIELDSCRG', 100 )
oView:SetOwnerView( 'VIEW_CRG', 'FIELDSCRG' )

xFunRmFStr(@oStruCRG, 'CRG')
	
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
Local oModelCRG  := oModel:GetModel("MODEL_CRG") 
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
		oModel:LoadValue( 'MODEL_CRG', 'CRG_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel ) 
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CRG->( DbSetOrder( 3 ) )
	    If CRG->( MsSeek( xFilial( 'CRG' ) + M->CRG_ID + '1' ) )
	
			If CRG->CRG_STATUS $ ( "2|3|4" )   
			
				If nOperation == MODEL_OPERATION_DELETE 
					lRetorno := .F.	
				Else
			
					oModelCRG := oModel:GetModel( 'MODEL_CRG' )  
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt   	:= oModelCRG:GetValue( "CRG_VERSAO" )				
					cProtocolo	:= oModelCRG:GetValue( "CRG_PROTUL" )
					cEvento	:= oModelCRG:GetValue( "CRG_EVENTO" )   
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas    ³
					//³na tela, pois o usuario ja fez as modificacoes que precisava  ³
					//³mesmas estao armazenadas em memoria, ou seja, nao devem ser   ³
					//³consideradas agora.					                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nX := 1 To 1
						For nY := 1 To Len( oModelCRG:aDataModel[ nX ] )			
							Aadd( aGrava, { oModelCRG:aDataModel[ nX, nY, 1 ], oModelCRG:aDataModel[ nX, nY, 2 ] } )									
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
					FAltRegAnt( 'CRG', '2' ) 
					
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
						oModel:LoadValue( 'MODEL_CRG', aGrava[ nX, 1 ], aGrava[ nX, 2 ] )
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
					oModel:LoadValue( 'MODEL_CRG', 'CRG_VERSAO', cVersao )
					oModel:LoadValue( 'MODEL_CRG', 'CRG_VERANT', cVerAnt )
					oModel:LoadValue( 'MODEL_CRG', 'CRG_PROTPN', cProtocolo )
					oModel:LoadValue( 'MODEL_CRG', 'CRG_PROTUL', "" )
					
					If cEvento == "E"
						oModel:LoadValue( 'MODEL_CRG', 'CRG_EVENTO', "I" )
					Else
						oModel:LoadValue( 'MODEL_CRG', 'CRG_EVENTO', "A" )
					EndIf
	
					If nOperation == MODEL_OPERATION_DELETE 		
						oModel:LoadValue( 'MODEL_CRG', 'CRG_EVENTO', "E" )                                               		                    		
					Else
						If cEvento == "E"
							oModel:LoadValue( 'MODEL_CRG', 'CRG_EVENTO', "I" )
						Else
							oModel:LoadValue( 'MODEL_CRG', 'CRG_EVENTO', "A" )
						EndIf			
					EndIf		
						    
					FwFormCommit( oModel ) 
				EndIf
			Else
				cChvRegAnt := CRG->CRG_ID + CRG_VERANT              
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If CRG->CRG_EVENTO == "E"
	                If nOperation == MODEL_OPERATION_DELETE
	                	If Aviso( "Registro Excluído", "O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?", { "Excuir", "Manter" }, 1 ) == 2 
	                		cChvRegAnt := ""
	                	EndIf
		            Else
	                	oModel:LoadValue( "MODEL_CRG", "CRG_EVENTO", "A" )
	                EndIf
				EndIf
													
				If !Empty( cChvRegAnt )
					TAFAltStat( 'CRG', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If CRG->CRG_EVENTO == "A" .Or. CRG->CRG_EVENTO == "E"
							TAFRastro( 'CRG', 1, cChvRegAnt, .T. )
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
/*/{Protheus.doc} TAF286Grv
	
@author Evandro dos Santos Oliveira
@since 25/10/2013
@version 1.0
		
@param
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
Function TAF286Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd 	:= '|CRG_FILIAL|CRG_ID|CRG_VERSAO|CRG_VERANT|CRG_PROTUL|CRG_PROTPN|CRG_EVENTO|CRG_STATUS|CRG_ATIVO|'
Local cCabec     	:= '/eSocial/evtCancAvisoPrevio/'
Local cMensagem	:= ""
Local cInconMsg	:= ""
Local lRet       	:= .F.
Local aIncons    	:= {}
Local aRules     	:= {}
Local aChave     	:= {}
Local oModel     	:= Nil
Local nX			:= 0   

Private oDados   	:= {}
Private lVldModel 	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.

Default cLayout 	:= ''
Default nOpc     	:= 1
Default cFilEv   	:= ''
Default oXML     	:= Nil

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem := STR0002 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)
	
Else
	oDados := oXML
	
	If nOpc <> 5                      
		
		Aadd( aChave, { 'C', 'CRG_TRABAL',FGetIdInt( "cpfTrab","matricula", cCabec + "/ideVinculo/cpfTrab",cCabec + "/ideVinculo/matricula"), .T. } )			
		aAdd( aChave, { 'C', 'CRG_DTCANC',cCabec  + '/infoCancAvisoPrevio/dtCancAvisoPrevio' ,.F.} )
		
		Begin Transaction 
			
			If FTafVldOpe( 'CRG', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA286', cCmpsNoUpd )
			
				//*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrego array com os campos De/Para de gravacao das informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				aRules := TAF286Rul(cCabec)	
				
				oModel:LoadValue( "MODEL_CRG", "CRG_FILIAL", CRG->CRG_FILIAL )	
				
				//*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				For nX := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_CRG", aRules[ nX, 01 ], FTafGetVal( aRules[ nX, 02 ], aRules[nX, 03], aRules[nX, 04], @aIncons, .F. ) )
				Next nX
					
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
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 ) 
aRules	:= Nil

aSize( aChave, 0 ) 
aChave	:= Nil    
oModel	:= Nil
		
Return { lRet, aIncons }   
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF286Vld
@author Evandro dos Santos Oliveira
@since 28/10/2013
@version 1.0
		
@Param:
lJob - Informa se foi chamado por Job

@return:
.T.
/*/
//-------------------------------------------------------------------
Function TAF286Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro	:= {} 
Local aCampos   	:= {}
Local cStatus		:= 0

Default nRecno := (cAlias)->(Recno())

If CRG->CRG_STATUS $ ( " |1" )
	
	dbSelectArea("C9V")  
	C9V->(dbSetOrder(2))
	C9V->(MsSeek(xFilial("C9V")+CRG->CRG_TRABAL+"1"))   
	
	If Empty(C9V->C9V_CPF)
		aAdd(aLogErro,{"C9V_CPF","000010","C9V",C9V->( Recno() ), "CRG" }) //Campo Inconsistente ou Vazio
	Else
		aCampos := {}
		aAdd(aCampos,{"C9V_CPF"   ,1}) //Valida CPF
		aAdd(aCampos,{"C9V_NIS"   ,3}) //Valida campo vazio

		cChave := CRG->CRG_TRABAL + "1"

		xValRegTab("C9V",cChave,2,aCampos,@aLogErro,,{ "C9V", "CRG_TRABAL", nRecno })
	EndIf
	
  	("CM8")->(DBSetOrder(3))
	If (("CM8")->( MsSeek( xFilial("CM8")+CRG->CRG_TRABAL+"1")) )
		If CM8->CM8_STATUS $ '2|4'
			If (CRG->CRG_DTCANC < CM8->CM8_DTAVIS) .Or. Empty(CM8->CM8_DTAVIS)
				aAdd(aLogErro,{"CRG_DTCANC"	,"000321","CRG",nRecno})	//STR0321  - A Data do cancelamento do aviso Previo deve ser posterior a data do aviso previo
			EndIf
		Else
			//REGRA_EXISTE_EVENTO_AVISO_PREVIO - De acordo com o Rodrigo, passar o alias na primeira posição para esse caso.
			aAdd(aLogErro,{"CRG"	,"000422","CRG",nRecno})	//STR0422  - "É necessário que exista um aviso prévio ativo e transmitido.	
		EndIf
	Else
		//REGRA_EXISTE_EVENTO_AVISO_PREVIO
		aAdd(aLogErro,{"CRG"	,"000422","CRG",nRecno})	//STR0422  - "É necessário que exista um aviso prévio ativo e transmitido.
	EndIf
	If !(CRG->CRG_MOTCAN $ "1|2|3|9")
		aAdd(aLogErro,{"CRG_MOTCAN"	,"000006","CRG",nRecno})	//STR0006 - Conteudo do campo nao condiz com as opcoes possiveis 
	EndIf
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ATUALIZO O STATUS DO REGISTRO³
	  ³1 = Registro Invalido        ³
	  ³0 = Registro Valido          ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	
	Begin Transaction 
	If RecLock("CRG",.F.)
		CRG->CRG_STATUS := cStatus
		CRG->(MsUnlock())
	EndIf
	End Transaction 
Else
	AADD(aLogErro,{"CRG","000305","CRG",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados	
EndIf

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Nao apresento o alert quando utilizo o JOB para validar³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !lJob
	xValLogEr(aLogErro)
EndIf  
		
Return (aLogErro)
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF286Rul
Regras para gravacao das informacoes do registro S-2400 do E-Social
	
@author Evandro dos Santos Oliveira
@since 25/10/2013
@version 1.0
		
@return
aRull  - Regras para a gravacao das informacoes
/*/
//-------------------------------------------------------------------
Static Function TAF286Rul (_cCabec)
                              
Local aRull 	:= {}  
Local cIdTrab	:= ""  
Local cCdTrab	:= ""

cIdTrab  := FGetIdInt(  "cpfTrab","matricula",_cCabec  + "/ideVinculo/cpfTrab",_cCabec  + "/ideVinculo/matricula")	
cCdTrab  := Posicione("CM8",3,xFilial("CM8")+cIdTrab+"1","CM8_TRABAL")  

Aadd( aRull, {'CRG_TRABAL' , cIdTrab 														, "C"	, .T. } ) 
Aadd( aRull, {'CRG_DTCANC' , _cCabec  + '/infoCancAvisoPrevio/dtCancAvisoPrevio' 			, 'D'	, .F. } ) 
Aadd( aRull, {'CRG_OBSERV' , _cCabec  + '/infoCancAvisoPrevio/observacao' 					, 'M'	, .F. } ) 
Aadd( aRull, {'CRG_MOTCAN' , _cCabec  + '/infoCancAvisoPrevio/motivoCancAvisoPrevio' 		, 'C'	, .F. } )
		
Return (aRull)
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF286Xml
Retorna o Xml do Registro Posicionado 
	
@author Evandro dos Santos Oliveira
@since 28/10/2013
@version 1.0
		
@Param:
lJob - Informa se foi chamado por Job

@return
cXml - Estrutura do Xml do Layout S-2405 
/*/
//-------------------------------------------------------------------
Function TAF286Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    	:= ""
Local cLayout 	:= "2405"
Local cReg    	:= "CancAvisoPrevio" 

Default lJob 		:= .F.
Default cAlias 	:= "CRG"
Default nRecno	:= 1
Default nOpc		:= 1

DBSelectArea("C9V")  
C9V->(DBSetOrder(2))
C9V->(MsSeek(CRG->CRG_FILIAL+CRG->CRG_TRABAL+"1"))
cXml := 	"<ideVinculo>"
cXml +=			xTafTag("cpfTrab"	,C9V->C9V_CPF)	
cXml +=			xTafTag("nisTrab"	,C9V->C9V_NIS)

CUP->(DBSetOrder(1))
CUP->(MsSeek(C9V->C9V_FILIAL+C9V->C9V_ID+C9V->C9V_VERSAO)) 
cXml +=			xTafTag("matricula",CUP->CUP_MATRIC)	

cXml += 	"</ideVinculo>"
cXml += 	"<infoCancAvisoPrevio>"
cXml +=	 		xTafTag("dtCancAvisoPrevio"	,CRG->CRG_DTCANC)
cXml +=			xTafTag("observacao"			,CRG->CRG_OBSERV)
cXml +=			xTafTag("motivoCancAvisoPrevio",CRG->CRG_MOTCAN)
cXml += 	"</infoCancAvisoPrevio>"

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Estrutura do cabecalho³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cXml := xTafCabXml(cXml,"CRG",cLayout,cReg)

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Executa gravacao do registro³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf
	
Return(cXml)   