#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA236.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA236

Cadastro de Funções

@author Anderson Costa
@since 20/08/2013
@version 1.0
/*/ 
//-------------------------------------------------------------------
Function TAFA236()

Local oBrw := FWmBrowse():New()

oBrw:SetDescription(STR0001) //"Cadastro de Funções"
oBrw:SetAlias( "C8X" )
oBrw:SetMenuDef( "TAFA236" )
oBrw:SetFilterDefault( "C8X_ATIVO == '1' .Or. (C8X_EVENTO == 'E' .And. C8X_STATUS = '4' .And. C8X_ATIVO = '2')" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
oBrw:AddLegend( "C8X_EVENTO == 'I' ", "GREEN" , STR0006 ) //"Registro Incluído"
oBrw:AddLegend( "C8X_EVENTO == 'A' ", "YELLOW", STR0007 ) //"Registro Alterado"
oBrw:AddLegend( "C8X_EVENTO == 'E' .And. C8X_STATUS <> '4' ", "RED"   , STR0008 ) //"Registro excluído não transmitido"
oBrw:AddLegend( "C8X_EVENTO == 'E' .And. C8X_STATUS == '4' .And. C8X_ATIVO = '2' ", "BLACK"   , STR0008 ) //"Registro excluído não transmitido"

oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Anderson Costa
@since 20/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF236Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf236Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'C8X', 'TAFA236' )" , "3" } )
aAdd( aFuncao, { "" , "TAFXmlLote( 'C8X', 'S-1040' , 'evtTabFuncao' , 'TAF236Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'C8X' )" , "10" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA236' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA236" , , aFuncao)
EndIf

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Anderson Costa
@since 20/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC8X := FWFormStruct( 1, 'C8X' )
Local oModel   := MPFormModel():New( 'TAFA236' , , , {|oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC8X:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_C8X', /*cOwner*/, oStruC8X)
oModel:GetModel('MODEL_C8X'):SetPrimaryKey({'C8X_FILIAL', 'C8X_CODIGO', 'C8X_DTINI', 'C8X_DTFIN'})

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Anderson Costa
@since 20/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel   := FWLoadModel( 'TAFA236' )
Local oStruC8X := FWFormStruct( 2, 'C8X' )
Local oView    := FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C8X', oStruC8X, 'MODEL_C8X' )

oView:EnableTitleView( 'VIEW_C8X', STR0001 )    //"Cadastro de Funções"
oView:CreateHorizontalBox( 'FIELDSC8X', 100 )
oView:SetOwnerView( 'VIEW_C8X', 'FIELDSC8X' )

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruC8X,"C8X")
EndIf

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruC8X, 'C8X')
EndIf

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF236Grv    
Funcao de gravacao para atender o registro S-1040 (Tabela de Funcoes)

@parametros:                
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

@author Anderson Costa
@since 04/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF236Grv( cLayout, nOpc, cFilEv, oXML, cOwner )    

Local cCabec     	:= "/eSocial/evtTabFuncao/infoFuncao"
Local cCmpsNoUpd 	:= "|C8X_FILIAL|C8X_ID|C8X_VERSAO|C8X_DTINI|C8X_DTFIN|C8X_VERANT|C8X_PROTUL|C8X_PROTPN|C8X_EVENTO|C8X_STATUS|C8X_ATIVO|"
Local cValChv    	:= ""
Local cNewDtIni  	:= ""
Local cNewDtFin  	:= ""
Local cValorXml	:= ""
Local cInconMsg  	:= ""
Local cCodEvent	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")
Local cChave	 	:= ""
Local cPerIni	 	:= ""
Local cPerFin	 	:= ""
Local cPerIniOri	:= ""

Local nIndChv    	:= 2
Local nIndIDVer  	:= 1
Local nlI        	:= 0
Local nSeqErrGrv 	:= 0
Local nTamCod	 	:= TamSx3("C8X_CODIGO")[1]

Local lRet       	:= .F.

Local aIncons    	:= {}
Local aRules     	:= {}
Local aChave     	:= {}
Local aNewData   	:= { Nil, Nil }

Local oModel     	:= Nil 

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  	:= Nil

Default cLayout 	:= ""
Default nOpc 		:= 1 			
Default cFilEv  	:= ""			
Default oXML		:= Nil 
Default cOwner	:= ""			

oDados := oXML

If nOpc == 3
	cTagOper := "/inclusao"  
ElseIf nOpc == 4        
	cTagOper := "/alteracao"    
ElseIf nOpc == 5
	cTagOper := "/exclusao"     
EndIf

//Verificar se o codigo foi informado para a chave ( Obrigatorio ser informado )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideFuncao/codFuncao", 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C8X_CODIGO", cValChv, .T.} )
	nIndChv := 4
	cChave += Padr(cValChv,nTamCod)
EndIf

//Verificar se a data inicial foi informado para a chave( Se nao informado sera adotada a database internamente )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideFuncao/iniValid", 'C', .F., @aIncons, .F., '', '' )
cValChv := TAF236Format("C8X_DTINI", cValChv)
If !Empty( cValChv )
	Aadd( aChave, { "C", "C8X_DTINI", cValChv, .T. } )
	nIndChv := 5
	cPerIni := cValChv
	cPerIniOri := cValChv
EndIf

//Verificar se a data final foi informado para a chave( Se nao informado sera adotado vazio )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideFuncao/fimValid", 'C', .F., @aIncons, .F., '', '' )
cValChv := TAF236Format("C8X_DTFIN", cValChv)
If !Empty( cValChv )
	Aadd( aChave, { "C", "C8X_DTFIN", cValChv, .T.} )
	nIndChv := 2
	cPerFin := cValChv 
EndIf

If nOpc == 4	
	If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', ''  )
		cNewDtIni := TAF236Format("C8X_DTINI", FTafGetVal( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', '' ))	
		aNewData[1] := cNewDtIni
	EndIf

	If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', ''  )
		cNewDtFin := TAF236Format("C8X_DTFIN", FTafGetVal( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', '' ))
		aNewData[2] := cNewDtFin
	EndIf
EndIf

//Valida as regras da nova validade
If Empty(aIncons)
	VldEvTab( "C8X", 5, cChave, cPerIni, cPerFin, 2, nOpc, @aIncons, cPerIniOri ) 
EndIf

If Empty(aIncons)

	Begin Transaction											
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para validar se a operacao desejada pode ser realizada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTafVldOpe( "C8X", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA236", cCmpsNoUpd, nIndIDVer, .T., aNewData )
								
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrego array com os campos De/Para de gravacao das informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRules := TAF236Rul( cTagOper, @cInconMsg, @nSeqErrGrv, cCodEvent, cOwner )
	
			   	oModel:LoadValue( "MODEL_C8X", "C8X_FILIAL", C8X->C8X_FILIAL )
	            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
				 	cValorXml := FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., , aRules[ nlI, 01 ] )
				 	oModel:LoadValue( "MODEL_C8X", aRules[ nlI, 01 ], cValorXml )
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
				DisarmTransaction()	
			EndIf						 			   
			
			oModel:DeActivate()
			If FindFunction('TafClearModel')
				TafClearModel(oModel)      			    							
			EndIf
		EndIf  
	End Transaction  	 				

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 ) 
aRules     := Nil

aSize( aChave, 0 ) 
aChave     := Nil
 
Return { lRet, aIncons } 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF236Rul           

Regras para gravacao das informacoes do registro S-1040 do E-Social

@Param
cTagOper - Tag de indicacao da operacao

@Return	
aRull  - Regras para a gravacao das informacoes

@author Anderson Costa
@since 04/10/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF236Rul( cTagOper, cInconMsg, nSeqErrGrv, cCodEvent, cOwner )

Local aRull  := {}
Local cCabec := "/eSocial/evtTabFuncao/infoFuncao"

Default cTagOper		:= ""
Default cInconMsg		:= ""
Default nSeqErrGrv	:= 0
Default cCodEvent		:= ""
Default cOwner		:= ""

if TafXNode(oDados , cCodEvent, cOwner,(cCabec + cTagOper + "/ideFuncao/codFuncao"))
	aAdd( aRull, { "C8X_CODIGO", cCabec + cTagOper + "/ideFuncao/codFuncao"   , "C", .F. } ) //codFuncao
EndIf

if TafXNode(oDados , cCodEvent, cOwner,(cCabec + cTagOper + "/dadosFuncao/dscFuncao"))
	aAdd( aRull, { "C8X_DESCRI", cCabec + cTagOper + "/dadosFuncao/dscFuncao", "C", .F. } ) //dscFuncao
EndIf

if TafXNode(oDados , cCodEvent, cOwner,(cCabec + cTagOper + "/dadosFuncao/codCBO"))
	aAdd( aRull, { "C8X_CODCBO", FGetIdInt( "codCBO", , cCabec + cTagOper + "/dadosFuncao/codCBO",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } ) //codCBO
EndIf

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF236Format

Formata os campos do registro S-1040 do E-Social

@Param
cCampo 	  - Campo que deve ser formatado
cValorXml - Valor a ser formatado

@Return
cFormatValue - Valor já formatado

@author Vitor Siqueira
@since 07/10/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF236Format(cCampo, cValorXml)

Local cFormatValue, cRet := ''

If (cCampo == 'C8X_DTINI' .OR. cCampo == 'C8X_DTFIN')
	cFormatValue := StrTran( StrTran( cValorXml, "-", "" ), "/", "")
	cRet := Substr(cFormatValue, 5, 2) + Substr(cFormatValue, 1, 4)
Else
	cRet := cValorXml
EndIf

Return( cRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Vitor Henrique Ferreira
@Since 04/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt		:= ""
Local cProtocolo	:= ""
Local cEvento		:= ""
Local cVersao		:= ""
Local cChvRegAnt	:= ""
Local nOperation	:= oModel:GetOperation()
Local nC8X			:= 0
Local aGrava		:= {}
Local oModelC8X		:= Nil
Local lRetorno		:= .T.

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( "MODEL_C8X", "C8X_VERSAO", xFunGetVer() )
		FwFormCommit( oModel )

	ElseIf nOperation == MODEL_OPERATION_UPDATE .or. nOperation == MODEL_OPERATION_DELETE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta posicionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    C8X->( DbSetOrder( 3 ) )
	    If C8X->( MsSeek( xFilial( 'C8X' ) + FwFldGet('C8X_ID') + '1' ) )
	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If C8X->C8X_STATUS == "4" 
	
				oModelC8X := oModel:GetModel( "MODEL_C8X" )
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt    := oModelC8X:GetValue( "C8X_VERSAO" )
				cProtocolo := oModelC8X:GetValue( "C8X_PROTUL" )
				cEvento    := oModelC8X:GetValue( "C8X_EVENTO" )
		
				If nOperation == MODEL_OPERATION_DELETE .And. cEvento == "E" 
					// Não é possível excluir um evento de exclusão já transmitido
					TAFMsgVldOp(oModel,"4")
					lRetorno := .F.
				Else
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas na tela³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nC8X := 1 to Len( oModelC8X:aDataModel[ 1 ] )
						aAdd( aGrava, { oModelC8X:aDataModel[ 1, nC8X, 1 ], oModelC8X:aDataModel[ 1, nC8X, 2 ] } )
					Next nC8X

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FAltRegAnt( 'C8X', '2' ,.F.,FwFldGet("C8X_DTFIN"),FwFldGet("C8X_DTINI"),C8X->C8X_DTINI )
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu preciso setar a operacao do model como Inclusao³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oModel:DeActivate()
					oModel:SetOperation( 3 )
					oModel:Activate()
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento o usuario ja fez as modificacoes que          ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,³
					//³nao devem ser consideradas agora                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nC8X := 1 to Len( aGrava )
						oModel:LoadValue( "MODEL_C8X", aGrava[ nC8X, 1 ], aGrava[ nC8X, 2 ] )
					Next nC8X
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu realizo a inclusao do novo registro ja³
					//³contemplando as informacoes alteradas pelo usuario     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nC8X := 1 to Len( aGrava )
						oModel:LoadValue( "MODEL_C8X", aGrava[ nC8X, 1 ], aGrava[ nC8X, 2 ] )
					Next nC8X

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao que sera gravada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVersao := xFunGetVer()
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oModel:LoadValue( "MODEL_C8X", "C8X_VERSAO", cVersao )
					oModel:LoadValue( "MODEL_C8X", "C8X_VERANT", cVerAnt )
					oModel:LoadValue( "MODEL_C8X", "C8X_PROTPN", cProtocolo )
					oModel:LoadValue( "MODEL_C8X", "C8X_PROTUL", "" )
					// Tratamento para limpar o ID unico do xml
					cAliasPai := "C8X"
					If TAFColumnPos( cAliasPai+"_XMLID" )
						oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
					EndIf

					If nOperation == MODEL_OPERATION_DELETE
						oModel:LoadValue( 'MODEL_C8X', 'C8X_EVENTO', "E" )
					ElseIf cEvento == "E"
						oModel:LoadValue( 'MODEL_C8X', 'C8X_EVENTO', "I" )
					Else
						oModel:LoadValue( 'MODEL_C8X', 'C8X_EVENTO', "A" )
					EndIf

					FwFormCommit( oModel )
				EndIf
			
			Elseif C8X->C8X_STATUS == "2"
				//Não é possível alterar um registro com aguardando validação
				TAFMsgVldOp(oModel,"2")
				lRetorno := .F. 			
			
			Else
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso o registro nao tenha sido transmitido ainda, gravo sua chave³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cChvRegAnt := C8X->( C8X_ID + C8X_VERANT )
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao deve-se perguntar ao usuario se ele realmente deseja realizar a exclusao.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If C8X->C8X_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( xValStrEr("000754"), xValStrEr("000755"), { xValStrEr("000756"), xValStrEr("000757") }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
								cChvRegAnt := ""
						EndIf
					Else
						oModel:LoadValue( "MODEL_C8X", "C8X_EVENTO", "A" )
					EndIf
				EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executo a operacao escolhida³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty( cChvRegAnt )
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Funcao responsavel por setar o Status do registro para Branco³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TAFAltStat( "C8X", " " )
					FwFormCommit( oModel )
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Caso a operacao seja uma exclusao...³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nOperation == MODEL_OPERATION_DELETE
						//Funcao para setar o registro anterior como Ativo
						TAFRastro( "C8X", 1, cChvRegAnt, .T. )
					EndIf
	
				EndIf
	
			EndIf 
		Elseif TafIndexInDic("C8X", 6, .T.)

			C8X->( DbSetOrder( 6 ) )
	    	If C8X->( MsSeek( xFilial( 'C8X' ) + FwFldGet('C8X_ID')+ 'E42' ) ) 

				If nOperation == MODEL_OPERATION_DELETE 
					// Não é possível excluir um evento de exclusão já transmitido
					TAFMsgVldOp(oModel,"4")
					lRetorno := .F.
				EndIf

			EndIF

		EndIf
	EndIf

End Transaction

Return( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF236Xml
Funcao de geracao do XML para atender o registro S-1040
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias corrente (Parametro padrao MVC)
nRecno - Recno corrente (Parametro padrao MVC)
nOpc   - Opcao selecionada (Parametro padrao MVC)
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-1040

@author Anderson Costa
@since 04/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF236Xml(cAlias,nRecno,nOpc,lJob)

Local cXml     := ""
Local cLayout  := "1040"
Local cReg     := "TabFuncao"
Local cEvento  := ""
Local cDtIni   := ""
Local cDtFin   := ""

Local aAreaC8X := {}
Local cId := ""
Local cVerAnt := ""

Default lJob   := .F.

If C8X->C8X_EVENTO $ "I|A"

	If C8X->C8X_EVENTO == "A"
		cEvento := "alteracao"

		cId := C8X->C8X_ID 
		cVerAnt := C8X->C8X_VERANT
		
		BeginSql alias 'C8XTEMP'
			SELECT C8X.C8X_DTINI,C8X.C8X_DTFIN
			FROM %table:C8X% C8X
			WHERE C8X.C8X_FILIAL= %xfilial:C8X% AND
			C8X.C8X_ID = %exp:cId% AND C8X.C8X_VERSAO = %exp:cVerAnt% AND 
			C8X.%notDel%
		EndSql
		
		//***********************************************************************************
		//Tratamento do formato da data (C8X_DTINI e C8X_DTFIN) para geração do XML de acordo 
		//com a nova fomulação do eSocial. Formato: AAAA-MM 
		//***********************************************************************************
		cDtIni := Substr(('C8XTEMP')->C8X_DTINI,3,4) +"-"+ Substr(('C8XTEMP')->C8X_DTINI,1,2)
		
		If ! Empty(('C8XTEMP')->C8X_DTFIN)
			cDtFin := Substr(('C8XTEMP')->C8X_DTFIN,3,4) +"-"+ Substr(('C8XTEMP')->C8X_DTFIN,1,2)
		EndIF
		//-----------
		
		('C8XTEMP')->( DbCloseArea() )
	Else
		cEvento := "inclusao"

		//***********************************************************************************
		//Tratamento do formato da data (C8X_DTINI e C8X_DTFIN) para geração do XML de acordo 
		//com a nova fomulação do eSocial. Formato: AAAA-MM 
		//***********************************************************************************
		cDtIni := Substr(C8X->C8X_DTINI,3,4) +"-"+ Substr(C8X->C8X_DTINI,1,2)
		
		if ! Empty(C8X->C8X_DTFIN)
			cDtFin := Substr(C8X->C8X_DTFIN,3,4) +"-"+ Substr(C8X->C8X_DTFIN,1,2)
		EndIF
		//-----------
	EndIf

	cXml +=			"<infoFuncao>"
	cXml +=				"<" + cEvento + ">"
	cXml +=					"<ideFuncao>"
	cXml +=						xTafTag("codFuncao",C8X->C8X_CODIGO)
	cXml +=						xTafTag("iniValid",cDtIni)	
	cXml +=						xTafTag("fimValid",cDtFin,,.T.)
	cXml +=					"</ideFuncao>"
	cXml +=					"<dadosFuncao>"
	cXml +=						xTafTag("dscFuncao",FwCutOff(C8X->C8X_DESCRI, .T.))
	cXml +=						xTafTag("codCBO",Posicione("C8Z",1,xFilial("C8Z")+C8X->C8X_CODCBO,"C8Z_CODIGO"))
	cXml +=					"</dadosFuncao>"
	
	If C8X->C8X_EVENTO == "A"
		If TafAtDtVld("C8X", C8X->C8X_ID, C8X->C8X_DTINI, C8X->C8X_DTFIN, C8X->C8X_VERANT)
			cXml +=			"<novaValidade>"
			cXml +=				TafGetDtTab(C8X->C8X_DTINI,C8X->C8X_DTFIN)		
			cXml +=			"</novaValidade>"
		EndIf
	EndIf
	cXml +=				"</" + cEvento + ">"
	cXml +=			"</infoFuncao>"

ElseIf C8X->C8X_EVENTO == "E"
	cXml +=			"<infoFuncao>"
	cXml +=				"<exclusao>"
	cXml +=					"<ideFuncao>"
	cXml +=						xTafTag("codFuncao",C8X->C8X_CODIGO)
	cXml +=						TafGetDtTab(C8X->C8X_DTINI,C8X->C8X_DTFIN)
	cXml +=					"</ideFuncao>"
	cXml +=				"</exclusao>"
	cXml +=			"</infoFuncao>"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"C8X",cLayout,cReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf236Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos 
caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Anderson Costa
@since 07/10/2013
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf236Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro   := {} 
Local cStatus    := ""
Local lValida    := .F.
Local aDadosUtil := {} 
                 
Default lJob := .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C8X->( Recno() )

lValida := ( C8X->C8X_STATUS $ ( " |1" ) )

If lValida
	If C8X->C8X_EVENTO == "I"
		xVldRegra( "C8X","REGRA_TABGERAL_INCLUSAO_PERIODO_CONFLITANTE",@aLogErro,,"C8X" )		

	ElseIf C8X->C8X_EVENTO == "A"
		xVldRegra( "C8X", "REGRA_TABGERAL_EXISTE_REGISTRO_ALTERADO", @aLogErro,,"C8X" )
		xVldRegra( "C8X", "REGRA_TABGERAL_ALTERACAO_PERIODO_CONFLITANTE", @aLogErro,,"C8X" )

	ElseIf C8X->C8X_EVENTO == "E"
		xVldRegra( "C8X", "REGRA_TABGERAL_EXISTE_REGISTRO_EXCLUIDO", @aLogErro,,"C8X" )
	EndIf
	
	aAdd(aDadosUtil, {xFunDtPer(C8X->C8X_DTINI, .F.), xFunDtPer(C8X->C8X_DTINI, .F.), C8X->C8X_FILIAL})
		 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro,aDadosUtil,"C8X")       
		    
	//Tag obrigatoria para a geracao do XML

	//Codigo obrigatorio para a geracao do XML
	If Empty(C8X->C8X_CODIGO)                                           
		AADD(aLogErro,{"C8X_CODIGO","000010","C8X",nRecno}) 	//STR000010 - "Campo Inconsistente ou Vazio" 
	Else
		If Upper(Substr(C8X->C8X_CODIGO,1,7)) == "ESOCIAL"
			AADD(aLogErro,{"C8X_CODIGO","000597","C8X",nRecno }) // "O código atribuído não pode conter a expressão 'eSocial' nas 7 (sete) primeiras posições." 
		EndIf
	EndIf
	
	//Descricao obrigatoria para a geracao do XML
	If Empty(C8X->C8X_DESCRI)
		AADD(aLogErro,{"C8X_DESCRI","000010","C8X",nRecno}) 	//STR000010 - "Campo Inconsistente ou Vazio"
	EndIf
	
	//Validacao da data inicial
	If Empty(C8X->C8X_DTINI)
		Aadd( aLogErro, {"C8X_DTINI","000009","C8X",nRecno} ) //000009 - "Data Inconsistente ou Vazia"
	ElseIf !xVldFormDt(C8X->C8X_DTINI, "MMAAAA")
		aAdd( aLogErro, { "C8X_DTINI", "000432", "C8X", nRecno } ) //000432 - O valor do campo difere do formato esperado.
	EndIf
	
	//Campos nao obrigatorios serao validados somente se nao estiverem vazios

	//Validacao se a data Final eh menor que a data Inicial
	If !Empty(C8X->C8X_DTFIN)
		If xFunDtPer(C8X->C8X_DTFIN,.T.) < xFunDtPer(C8X->C8X_DTINI)
			Aadd( aLogErro, {"C8X_DTINI","000294","C8X",nRecno} ) //000294 - A Data Final ( Se Informada ) deve ser posterior a Data Inicial
		EndIf
		If !xVldFormDt(C8X->C8X_DTFIN, "MMAAAA")
			aAdd( aLogErro, { "C8X_DTFIN", "000432", "C8X", nRecno } ) //000432 - O valor do campo difere do formato esperado.
		EndIf
	EndIf
	
	//Consulta padrão
	If Empty(C8X->C8X_CODCBO)
		Aadd(aLogErro,{"C8X_CODCBO","000001","C8X",nRecno}) //STR0001 - "Campo inconsistente ou vazio."
	Else
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8X->C8X_CODCBO
		xVldECFTab("C8Z",cChave,1,,@aLogErro,{ "C8X","C8X_CODCBO", nRecno })
	EndIf

	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("C8X",.F.)
		C8X->C8X_STATUS := cStatus
		C8X->(MsUnlock())
	EndIf
Else
	AADD(aLogErro,{"C8X_ID","000305","C8X",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)
