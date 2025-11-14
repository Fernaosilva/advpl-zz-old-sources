#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA249.CH'
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA249
Cadastro MVC do evento S-1100 do e-Social (Abertura da Folha de Pagamento)

@author Leandro Prado
@since 27/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA249()

Local oBrw			:= FWmBrowse():New()
Local cTitulo		:= ""
Local cMensagem	:= ""

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0014 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0015 }, 3 ) // #"Encerrar"
	
Else

	oBrw:SetDescription( STR0001 ) //Abertura da Folha de Pagamento
	oBrw:SetAlias( 'C8Y')
	oBrw:SetMenuDef( 'TAFA249' )
	oBrw:SetFilterDefault( "C8Y_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	
	oBrw:AddLegend( "C8Y_EVENTO == 'I' ", "GREEN"		, STR0006 ) //"Registro Incluído"
	oBrw:AddLegend( "C8Y_EVENTO == 'A' ", "YELLOW"	, STR0007 ) //"Registro Alterado"
	oBrw:AddLegend( "C8Y_EVENTO == 'E' ", "RED"		, STR0008 ) //"Registro Excluído"
	
	oBrw:Activate()
	
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef
Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 27/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()
Local aFuncao := {} 
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF249Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf249Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'C8Y', 'TAFA249' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0009 Action 'VIEWDEF.TAFA249' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA249" , , aFuncao)
EndIf
	
Return (aRotina )                                                                       

//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Leandro Prado
@since 27/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	

Local oStruC8Y := FWFormStruct( 1, 'C8Y' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel := MPFormModel():New('TAFA249',,,{|oModel| SaveModel(oModel)})

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_C8Y', /*cOwner*/, oStruC8Y)
oModel:GetModel( 'MODEL_C8Y' ):SetPrimaryKey( { 'C8Y_FILIAL' , 'C8Y_ID', 'C8Y_VERSAO' } )

Return oModel             
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Leandro Prado
@since 27/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel		:= FWLoadModel( 'TAFA249' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruC8Y	:= FWFormStruct( 2, 'C8Y' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C8Y', oStruC8Y, 'MODEL_C8Y' )
oView:EnableTitleView( 'VIEW_C8Y',  STR0001 ) //Abertura da Folha de Pagamento
oView:CreateHorizontalBox( 'FIELDSC8Y', 100 )
oView:SetOwnerView( 'VIEW_C8Y', 'FIELDSC8Y' )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruC8Y, 'C8Y')
EndIf

Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Evandro dos Santos Oliveira
@since 31/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local cVerAnt    	:= ""  
Local cProtocolo	:= ""
Local cVersao    	:= ""    
Local cEvento	 	:= "" 
Local cChvRegAnt	:= ""
Local nOperation := oModel:GetOperation()

Local nX,nY		:= 0
Local aGrava	 	:= {}

Local oModelC8Y 	:= Nil 

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_C8Y', 'C8Y_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel ) 

	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    C8Y->( DbSetOrder( 5 ) )
	    If C8Y->( MsSeek( xFilial( 'C8Y' ) + C8Y_ID + '1' ) )		
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If C8Y->C8Y_STATUS $ ( "2|3|4" )   
			
				If nOperation == MODEL_OPERATION_DELETE 
				   	Aviso( STR0010, STR0011+CRLF+CRLF+STR0012, { STR0013 } )
		       Else
			
					oModelC8Y := oModel:GetModel( 'MODEL_C8Y' )  
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt   	:= oModelC8Y:GetValue( "C8Y_VERSAO" )				
					cProtocolo	:= oModelC8Y:GetValue( "C8Y_PROTUL" )
					cEvento	:= oModelC8Y:GetValue( "C8Y_EVENTO" )   
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas    ³
					//³na tela, pois o usuario ja fez as modificacoes que precisava  ³
					//³mesmas estao armazenadas em memoria, ou seja, nao devem ser   ³
					//³consideradas agora.					                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nX := 1 To 1
						For nY := 1 To Len(	oModelC8Y:aDataModel[ nX ] )			
							Aadd( aGrava, { 	oModelC8Y:aDataModel[ nX, nY, 1 ], oModelC8Y:aDataModel[ nX, nY, 2 ] } )									
						Next
					Next  
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
					For nX := 1 To Len( aGrava )	
						oModel:LoadValue( 'MODEL_C8Y', aGrava[ nX, 1 ], C8Y->&( aGrava[ nX, 1 ] ) )
					Next                        
					
					FAltRegAnt( 'C8Y', '2' )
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
						oModel:LoadValue( 'MODEL_C8Y', aGrava[ nX, 1 ], aGrava[ nX, 2 ] )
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
					oModel:LoadValue( 'MODEL_C8Y', 'C8Y_VERSAO', cVersao )
					oModel:LoadValue( 'MODEL_C8Y', 'C8Y_VERANT', cVerAnt )
					oModel:LoadValue( 'MODEL_C8Y', 'C8Y_PROTPN', cProtocolo )
					oModel:LoadValue( 'MODEL_C8Y', 'C8Y_PROTUL', "" )
					
					If nOperation == MODEL_OPERATION_DELETE 		
						oModel:LoadValue( 'MODEL_C8Y', 'C8Y_EVENTO', "E" )                                               		                    		
					Else
						If cEvento == "E"
							oModel:LoadValue( 'MODEL_C8Y', 'C8Y_EVENTO', "I" )
						Else
							oModel:LoadValue( 'MODEL_C8Y', 'C8Y_EVENTO', "A" )     
						EndIf                                          		                    
					EndIf    
					FwFormCommit( oModel )
				EndIf
			Else
				cChvRegAnt := C8Y->C8Y_ID + C8Y->C8Y_VERANT              
				If C8Y->C8Y_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( STR0002, STR0003, { STR0004, STR0005 }, 1 ) == 2 // ##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior?" ##"Excluir" ##"Manter"
	                		cChvRegAnt := ""
	                	EndIf
					Else
	                	oModel:LoadValue( "MODEL_C8Y", "C8Y_EVENTO", "A" )
					EndIf
				EndIf
													
				If !Empty( cChvRegAnt )
					TAFAltStat( "C8Y", " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If C8Y->C8Y_EVENTO == "A" .Or. C8Y->C8Y_EVENTO == "E"
							TAFRastro( 'C8Y', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf  
		EndIf
	EndIf 
End Transaction       
		 	
Return (.T.)	    
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF249Xml
@author Evandro dos Santos Oliveira
@since 31/10/2013
@version 1.0
		
@Param:
lJob - Informa se foi chamado por Job

@return
cXml - Estrutura do Xml do Layout S-2280 
/*/
//-------------------------------------------------------------------
Function TAF249Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    	:= ""
Local cLayout 	:= "1100"
Local cReg    	:= "FpAbertura" 
Local aMensal	:= {}

Default lJob 	:= .F.
Default cAlias 	:= "C8Y"
Default nRecno	:= 1
Default nOpc	:= 1
	
DBSelectArea("C9F")  
C9F->(DBSetOrder(1))
C9F->(MsSeek(xFilial("C9F")+C8Y->C8Y_RESPON)) 

cXml := 	"<ideRespInformacao>"
cXml +=			xTafTag("nomeResponsavel"		,C9F->C9F_NOME)
cXml +=			xTafTag("cpfResponsavel"   		,C9F->C9F_CPF,PesqPict("C9F","C9F_CPF"))
cXml +=			xTafTag("telefone"				,AllTrim(C9F->C9F_DDDTEL) + AllTrim(C9F->C9F_TEL))
cXml +=			xTafTag("fax"						,AllTrim(C9F->C9F_DDDFAX) + AllTrim(C9F->C9F_FAX))
cXml +=			xTafTag("email"					,C9F->C9F_EMAIL)
cXml += 	"</ideRespInformacao>"   
cXml +=   	"<infoApuracao>" 
cXml +=			xTafTag("infoApurGrauRisco"		,C8Y->C8Y_FALRAT)
cXml +=			xTafTag("indApurAliqFap"			,C8Y->C8Y_FALFAP)		
cXml +=   	"</infoApuracao>"

If C8Y->C8Y_INDAPU == '1'	 
	aAdd(aMensal,C8Y->C8Y_INDAPU) 
	aAdd(aMensal,C8Y->C8Y_PERAPU)
ElseIf C8Y->C8Y_INDAPU == '2'	
	aAdd(aMensal,C8Y->C8Y_INDAPU)  
	aAdd(aMensal,Substr(C8Y->C8Y_PERAPU,3,4))
Endif

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Estrutura do cabecalho³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cXml := xTafCabXml(cXml,cAlias,cLayout,cReg,aMensal)

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Executa gravacao do registro³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf
	
Return(cXml)              
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF249Grv
Funcao de gravacao para atender o registro S-1100	
@author Evandro dos Santos Oliveira
@since 31/10/2013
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
Function TAF249Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd 	:= "|C8Y_FILIAL|C8Y_ID|C8Y_VERSAO|C8Y_VERANT|C8Y_PROTUL|C8Y_PROTPN|C8Y_EVENTO|C8Y_STATUS|C8Y_ATIVO|"
Local cCabec     	:= "/eSocial/evtFpAbertura"
Local lRet       	:= .F.
Local aIncons    	:= {}
Local aRules     	:= {}
Local aChave     	:= {}
Local oModel     	:= Nil
Local nX			:= 0
Local cEnter		:= Chr(13) + Chr(10)
Local cMensagem  	:= ""

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados   	:= {}

Default cLayout 	:= ""
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil


// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem :=  STR0014 + cEnter // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aadd(aIncons, cMensagem)

Else

	oDados := oXML
	  
	Aadd( aChave, { "C", "C8Y_INDAPU"	, cCabec +  "/ideEvento/indApuracao", .F. } )
	Aadd( aChave, { "C", "C8Y_PERAPU"	, cCabec +  "/ideEvento/perApuracao", .F. } )
	
	Begin Transaction 
		If FTafVldOpe( "C8Y", 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA249", cCmpsNoUpd )
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                                    
			  ³Carrego array com os campos De/Para de gravacao das informacoes  ³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			aRules := TAF249Rul(cCabec)
			oModel:LoadValue( "MODEL_C8Y", "C8Y_FILIAL", C8Y->C8Y_FILIAL )															
	            			
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Rodo o aRules para gravar as informacoes³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			For nX := 1 To Len( aRules )                 					
			 	oModel:LoadValue( "MODEL_C8Y", aRules[ nX, 01 ], FTafGetVal( aRules[ nX, 02 ], aRules[nX, 03], aRules[nX, 04], @aIncons, .F. ) )
			Next 
		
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

EndIf

Return { lRet, aIncons }     
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF249Rul
Regras para gravacao das informacoes do registro S-1100 do E-Social
	
@author Evandro dos Santos Oliveira
@since 31/10/2013
@version 1.0		

@param
_cCabec - Cabecalho do XML

@return
aRull  - Regras para a gravacao das informacoes
/*/
//-------------------------------------------------------------------
Static Function TAF249Rul (_cCabec)
                                 
Local aRull 	:= {} 
Local aInfResp  := {}
Local cDDDTel	:= ''
Local cDDDFax	:= ''
Local cTel		:= ''
Local cFax		:= ''                        
    
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Tratamento dos campos de Fax e Telefone conforme especificação do Layout ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cDDDTel := Substr(oDados:XPathGetNodeValue(_cCabec + "/ideRespInformacao/telefone" ),01,02)
cTel    := Substr(oDados:XPathGetNodeValue(_cCabec + "/ideRespInformacao/telefone" ),03,11)
cDDDFax := Substr(oDados:XPathGetNodeValue(_cCabec + "/ideRespInformacao/fax" ),01,02)
cFax	:= Substr(oDados:XPathGetNodeValue(_cCabec + "/ideRespInformacao/fax" ),03,10) 
    
aAdd(aInfResp,{'C9F_NOME'	,oDados:XPathGetNodeValue(_cCabec + "/ideRespInformacao/nomeResponsavel" )})  
aAdd(aInfResp,{'C9F_EMAIL'	,oDados:XPathGetNodeValue(_cCabec + "/ideRespInformacao/email" )})
aAdd(aInfResp,{'C9F_DDDTEL'	,cDDDTel		}) 
aAdd(aInfResp,{'C9F_TEL' 	,AllTrim(cTel)	}) 
aAdd(aInfResp,{'C9F_DDDFAX'	,cDDDFax		})  
aAdd(aInfResp,{'C9F_FAX' 	,AllTrim(cFax)	})
  	  	
Aadd( aRull, {'C8Y_INDAPU' 	, _cCabec + "/ideEvento/indApuracao", "C"	, .F. } ) 
Aadd( aRull, {'C8Y_PERAPU' 	, _cCabec + "/ideEvento/perApuracao", "C"	, .F. } ) 
Aadd( aRull, {'C8Y_RESPON' 	, FGetIdInt("cpfResponsavel", "", _cCabec + "/ideRespInformacao/cpfResponsavel",,,aInfResp)	, "C"	, .T. } )        
Aadd( aRull, {'C8Y_FALRAT'	, _cCabec +	"/infoApuracao/infoApurGrauRisco", "C"	, .F. } ) 
Aadd( aRull, {'C8Y_FALFAP'	, _cCabec +	"/infoApuracao/indApurAliqFap", "C"	, .F. } ) 

Return (aRull)    
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF249Vld
@author Evandro dos Santos Oliveira
@since 31/10/2013
@version 1.0

@Param:
lJob - Informa se foi chamado por Job

@return:
.T.
/*/
//-------------------------------------------------------------------
Function TAF249Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro	:= {} 
Local cStatus		:= 0   
Local aDadosUtil	:= {} 

Default lJob := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C8Y->( Recno() )
	
If (C8Y->C8Y_STATUS) $ " 1"

	// REGRA_RETIFICA_ABERTURA_FOPAG - O sistema não permite refiticar um evento ainda não transmitido, portanto não é preciso validar se a folha a ser retificada está fechada
	
	//REGRA_EXISTE_INFO_EMPREGADOR
	If C8Y->C8Y_INDAPU == "1"	
	    aAdd(aDadosUtil, {xFunDtPer(C8Y->C8Y_PERAPU), xFunDtPer(C8Y->C8Y_PERAPU,.T.), C8Y->C8Y_FILIAL}) 
	    xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "C8Y") 
	EndIf
		
	//REGRA_ABREFOPAG_APURACAO_FAP
	If C8Y->C8Y_FALFAP == "2"
		// Posiciona no empregrador
		C1E->( DBSetOrder( 3 ) )
		If C1E->( MsSeek( xFilial("C1E") + C8Y->C8Y_FILIAL) )
			// Verifica se tem processo judicial relativo ao FAP
			C93->( DBSetOrder( 5 ) )
			If C93->( MsSeek( xFilial("C93") + C1E->C1E_PRFFAP + "1") )
				If !C93->C93_TPPROC == "J"
					aAdd(aLogErro,{'C8Y_FALFAP',"000401","C8Y",nRecno}) //STR0401 - O campo Forma FAP somente pode ser igual a [2] se houver informação sobre a existência de processo judicial relativo ao FAP nas informações do empregador.
				EndIf  
			EndIf
		EndIf
	EndIf


	//Valida o perApuracao.
	If Empty(C8Y->C8Y_PERAPU)
		AADD(aLogErro,{"C8Y_PERAPU","000010","C8Y", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If C8Y->C8Y_INDAPU == "1"
			If Left(C8Y->C8Y_PERAPU,2) < "01" .Or. Left(C8Y->C8Y_PERAPU,2) > "12" .Or. Len(AllTrim(C8Y->C8Y_PERAPU)) <> 6 //Formato MMAAAA
				AADD(aLogErro,{"C8Y_PERAPU","000318","C8Y", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		ElseIf C8Y->C8Y_INDAPU == "2"
			If Len(AllTrim(C8Y->C8Y_PERAPU)) <> 4 //Formato AAAA
				AADD(aLogErro,{"C8Y_PERAPU","000318","C8Y", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		EndIf
	EndIf
	
	//ATUALIZO O STATUS DO REGISTRO
	If Len(aLogErro)>0	
		
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("C8Y",.F.)
	    	C8Y->C8Y_STATUS := "1" 
	    C8Y->( MsUnlock() )    
	Else
		RecLock("C8Y",.F.)
	    	C8Y->C8Y_STATUS := "0" 
	    C8Y->( MsUnlock() )        
	EndIf	
Else		
	AADD(aLogErro,{"C8Y_ID","000305","C8Y",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados		
EndIF	
	
//Nao apresento o alert quando utilizo o JOB para validarS
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)