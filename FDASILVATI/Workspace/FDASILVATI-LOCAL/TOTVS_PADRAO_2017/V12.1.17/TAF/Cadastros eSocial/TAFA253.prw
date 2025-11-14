#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA253.CH'

//----------------------------------------------------------------------
/*/{Protheus.doc} TAFA253
Cadastro MVC para atender o registro S - 1005 (Tabela de Estabelecimentos, Obras ou Unidades de Órgãos Públicos) do e-Social.

@author Leandro Prado 
@since 26/08/2013
@version 1.0
/*/ 
//----------------------------------------------------------------------
Function TAFA253()

Local oBrw	as object

oBrw		:= FWmBrowse():New()

// Função que indica se o ambiente é válido para o eSocial 2.3
If TafAtualizado() 

	oBrw:SetDescription( STR0001 ) //Tabela de Estabelecimentos
	oBrw:SetAlias( 'C92' )
	oBrw:SetMenuDef( 'TAFA253' )
	oBrw:SetFilterDefault( "C92_ATIVO == '1' .Or. (C92_EVENTO == 'E' .And. C92_STATUS = '4' .And. C92_ATIVO = '2')" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )

	oBrw:AddLegend( "C92_EVENTO == 'I' ", "GREEN" , STR0006 ) //"Registro Incluído"
	oBrw:AddLegend( "C92_EVENTO == 'A' ", "YELLOW", STR0007 ) //"Registro Alterado"
	oBrw:AddLegend( "C92_EVENTO == 'E' .And. C92_STATUS <> '4' ", "RED"   , STR0008 ) //"Registro excluído não transmitido"
	oBrw:AddLegend( "C92_EVENTO == 'E' .And. C92_STATUS == '4' .And. C92_ATIVO = '2' ", "BLACK"   , STR0008 ) //"Registro excluído não transmitido"
	
	oBrw:Activate()

EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef
Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 26/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAF253Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf253Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'C92', 'TAFA253' )" , "3" } )
aAdd( aFuncao, { "" , "TAFXmlLote( 'C92', 'S-1005' , 'evtTabEstab' , 'TAF253Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'C92' )" , "10" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0009 Action 'VIEWDEF.TAFA253' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA253" , , aFuncao ) 
EndIf

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Leandro Prado
@since 26/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	

Local oStruC92	as object
Local oStruT0Z	as object
Local oModel		as object

oStruC92	:= FWFormStruct( 1, 'C92' )// Cria a estrutura a ser usada no Modelo de Dados
oStruT0Z	:= FWFormStruct( 1, 'T0Z' )
oModel		:= MPFormModel():New("TAFA235",,,{|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC92:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_C92', /*cOwner*/, oStruC92)
oModel:GetModel( 'MODEL_C92' ):SetPrimaryKey({ 'C92_TPINSC' , 'C92_NRINSC' , 'C92_DTINI' , 'C92_DTFIN' })

oModel:AddGrid( "MODEL_T0Z", "MODEL_C92", oStruT0Z )
oModel:GetModel( "MODEL_T0Z" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T0Z" ):SetUniqueLine( { "T0Z_CNPJEE"} )

oModel:SetRelation( "MODEL_T0Z",{ { "T0Z_FILIAL", "xFilial('T0Z')" }, { "T0Z_ID", "C92_ID" }, { "T0Z_VERSAO", "C92_VERSAO" } },T0Z->( IndexKey( 1 ) ) )


Return oModel             
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Leandro Prado
@since 26/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   	as object

Local oStruC92	as object
Local oStruT0Z	as object

Local oView   	as object

oModel		:= FWLoadModel( 'TAFA253' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado

oStruC92	:= FWFormStruct( 2, 'C92' )// Cria a estrutura a ser usada na View
oStruT0Z	:= FWFormStruct( 2, 'T0Z' )// Cria a estrutura a ser usada na View

oView		:= FWFormView():New()

oView:SetModel( oModel )

// Seto a ordem dos campos em tela
oStruC92:SetProperty( "C92_TPINSC", MVC_VIEW_ORDEM, "04" )
oStruC92:SetProperty( "C92_NRINSC", MVC_VIEW_ORDEM, "05" )
oStruC92:SetProperty( "C92_DTINI" , MVC_VIEW_ORDEM, "06" )
oStruC92:SetProperty( "C92_DTFIN" , MVC_VIEW_ORDEM, "07" )
oStruC92:SetProperty( "C92_CNAE"  , MVC_VIEW_ORDEM, "08" )
oStruC92:SetProperty( "C92_ALQRAT", MVC_VIEW_ORDEM, "09" )
oStruC92:SetProperty( "C92_FAP"   , MVC_VIEW_ORDEM, "10" )
oStruC92:SetProperty( "C92_AJURAT", MVC_VIEW_ORDEM, "11" )
oStruC92:SetProperty( "C92_PRORAT", MVC_VIEW_ORDEM, "12" )
oStruC92:SetProperty( "C92_DPRORA", MVC_VIEW_ORDEM, "12" )
oStruC92:SetProperty( "C92_CODSUR", MVC_VIEW_ORDEM, "13" )
oStruC92:SetProperty( "C92_PROFAP", MVC_VIEW_ORDEM, "14" )
oStruC92:SetProperty( "C92_DPROFA", MVC_VIEW_ORDEM, "15" )
oStruC92:SetProperty( "C92_CODSUF", MVC_VIEW_ORDEM, "16" )
oStruC92:SetProperty( "C92_TPCAEP", MVC_VIEW_ORDEM, "17" )
oStruC92:SetProperty( "C92_SUBPAT", MVC_VIEW_ORDEM, "18" )
oStruC92:SetProperty( "C92_REGPT" , MVC_VIEW_ORDEM, "19" )
oStruC92:SetProperty( "C92_CONTAP", MVC_VIEW_ORDEM, "20" )
oStruC92:SetProperty( "C92_PROCAP", MVC_VIEW_ORDEM, "21" )
oStruC92:SetProperty( "C92_DPROCA", MVC_VIEW_ORDEM, "22" )
oStruC92:SetProperty( "C92_CTENTE", MVC_VIEW_ORDEM, "23" )
oStruC92:SetProperty( "C92_CONPCD", MVC_VIEW_ORDEM, "24" )
oStruC92:SetProperty( "C92_PROCPD", MVC_VIEW_ORDEM, "25" )
oStruC92:SetProperty( "C92_DPRCPD", MVC_VIEW_ORDEM, "26" )
oStruC92:SetProperty( "C92_INDOBR", MVC_VIEW_ORDEM, "27" )


If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruC92,"C92")
EndIf

oView:AddField( 'VIEW_C92', oStruC92, 'MODEL_C92' )
oView:EnableTitleView( 'VIEW_C92',  STR0001 ) //Tabela de Estabelecimentos

oView:AddGrid( 'VIEW_T0Z', oStruT0Z, 'MODEL_T0Z' )
oView:EnableTitleView( 'VIEW_T0Z', STR0013 ) //Identificação das entidades educativas

oView:CreateHorizontalBox( 'FIELDSC92', 70 )
oView:CreateHorizontalBox( 'FIELDST0Z', 30 )

oView:SetOwnerView( 'VIEW_C92', 'FIELDSC92' )
oView:SetOwnerView( 'VIEW_T0Z', 'FIELDST0Z' )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruC92, 'C92')
EndIf

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Felipe C. Seolin
@Since 24/09/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt    	as character
Local cProtocolo 	as character
Local cEvento    	as character
Local cVersao    	as character
Local cChvRegAnt 	as character
Local nOperation	as numeric
Local nI         	as numeric
Local nX		    as numeric
Local aGrava     	as array
Local aGravaT0Z	    as array 
Local oModelC92  	as object
Local lRetorno   	as logical
Local oModelT0Z	    as array

cVerAnt    := ""
cProtocolo := ""
cEvento    := ""
cVersao    := ""
cChvRegAnt := ""
nOperation := oModel:GetOperation()
nI         := 0
nX         := 0
aGrava     := {}
oModelC92  := Nil
lRetorno   := .T.
aGravaT0Z	 := {} 
oModelT0Z	 := Nil

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( "MODEL_C92", "C92_VERSAO", xFunGetVer() )
		FwFormCommit( oModel )

	ElseIf nOperation == MODEL_OPERATION_UPDATE .or. nOperation == MODEL_OPERATION_DELETE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    C92->( DbSetOrder( 5 ) )
	    If C92->( MsSeek( xFilial( 'C92' ) + FwFldGet( "C92_ID" ) + '1' ) )
	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If C92->C92_STATUS == "4" 
	
				If nOperation == MODEL_OPERATION_DELETE
					oModel:DeActivate()
					oModel:SetOperation( 4 )
					oModel:Activate()
		       EndIf
	
				oModelT0Z := oModel:GetModel("MODEL_T0Z")	
				oModelC92 := oModel:GetModel( "MODEL_C92" )
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt    := oModelC92:GetValue( "C92_VERSAO" )
				cProtocolo := oModelC92:GetValue( "C92_PROTUL" )
				cEvento    := oModelC92:GetValue( "C92_EVENTO" )
	
				If nOperation == MODEL_OPERATION_DELETE .And. cEvento == "E" 
					// Não é possível excluir um evento de exclusão já transmitido
					TAFMsgVldOp(oModel,"4")
					lRetorno := .F.
				Else
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas na tela³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nI := 1 to Len( oModelC92:aDataModel[ 1 ] )
						aAdd( aGrava, { oModelC92:aDataModel[ 1, nI, 1 ], oModelC92:aDataModel[ 1, nI, 2 ] } )
					Next nI
					
					// --> Entidade Educativas
					For nX := 1 To oModelT0Z:Length() 
						oModelT0Z:GoLine(nX)
						If !( oModelT0Z:IsEmpty() )
							If !( oModelT0Z:IsDeleted() )
								Aadd(aGravaT0Z, oModelT0Z:GetValue("T0Z_CNPJEE") )
							EndIf
						EndIf
					Next nX					

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FAltRegAnt( 'C92', '2' ,.F.,FwFldGet("C92_DTFIN"),FwFldGet("C92_DTINI"),C92->C92_DTINI )
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu preciso setar a operacao do model como Inclusao³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oModel:DeActivate()
					oModel:SetOperation( 3 )
					oModel:Activate()
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu realizo a inclusao do novo registro ja³
					//³contemplando as informacoes alteradas pelo usuario     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nI := 1 to Len( aGrava )
						oModel:LoadValue( "MODEL_C92", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
					Next nI
					
					// --> Entidade Educativas
					For nX := 1 To Len(aGravaT0Z)
						If nX > 1
							oModel:GetModel("MODEL_T0Z"):AddLine()
						EndIf
						
						oModel:LoadValue("MODEL_T0Z", "T0Z_CNPJEE", aGravaT0Z[nX] )
					Next nX					
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao que sera gravada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVersao := xFunGetVer()
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oModel:LoadValue( "MODEL_C92", "C92_VERSAO", cVersao )
					oModel:LoadValue( "MODEL_C92", "C92_VERANT", cVerAnt )
					oModel:LoadValue( "MODEL_C92", "C92_PROTPN", cProtocolo )
					oModel:LoadValue( "MODEL_C92", "C92_PROTUL", "" )
					// Tratamento para limpar o ID unico do xml
					cAliasPai := "C92"
					If TAFColumnPos( cAliasPai+"_XMLID" )
						oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
					EndIf
	
					If nOperation == MODEL_OPERATION_DELETE
						oModel:LoadValue( "MODEL_C92", "C92_EVENTO", "E" )
					Else
						If cEvento == "E"
							oModel:LoadValue( "MODEL_C92", "C92_EVENTO", "I" )
						Else
							oModel:LoadValue( "MODEL_C92", "C92_EVENTO", "A" )
						EndIf
					EndIf
					FwFormCommit( oModel )
				
				Endif
			
			Elseif C92->C92_STATUS == "2"
				//Não é possível alterar um registro com aguardando validação
				TAFMsgVldOp(oModel,"2")
				lRetorno := .F.	
				
			Else
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso o registro nao tenha sido transmitido ainda eu gravo sua chave³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cChvRegAnt := C92->( C92_ID + C92_VERANT )
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If C8V->C8V_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( xValStrEr("000754"), xValStrEr("000755"), { xValStrEr("000756"), xValStrEr("000757") }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
								cChvRegAnt := ""
						EndIf
					Else
						oModel:LoadValue( "MODEL_C92", "C92_EVENTO", "A" )
					EndIf
				EndIf

				//Executo a operacao escolhida
				If !Empty( cChvRegAnt )
					//Funcao responsavel por setar o Status do registro para Branco
					TAFAltStat( "C92", " " )
					FwFormCommit( oModel )

					//Caso a operacao seja uma exclusao
					If nOperation == MODEL_OPERATION_DELETE
						TAFRastro( "C92", 1, cChvRegAnt, .T. )
					EndIf
				EndIf	
			EndIf   		
		
		Elseif TafIndexInDic("C92", '9', .T.)

			C92->( DbSetOrder( 9 ) )
	    	If C92->( MsSeek( xFilial( 'C92' ) + FwFldGet('C92_ID')+ 'E42' ) ) 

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
/*/{Protheus.doc} TAF253Grv
Funcao de gravacao para atender o registro S-1005 (Tabela de Estabelecimentos, Obras ou Unidades de Órgãos Públicos)

@Parametros:
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP, de onde as informacoes deverao ser importadas
oXML   -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )

@Return
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as
          informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao

@author Felipe C. Seolin
@since 26/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF253Grv( cLayout, nOpc, cFilEv, oXML, cOwner )

Local cTagOper	as character
Local cCmpsNoUpd	as character
Local cCabec		as character
Local cValChv		as character
Local cNewDtIni	as character
Local cNewDtFin	as character
Local cEnter		as character
Local cMensagem	as character
Local cInconMsg	as character
Local cCodEvent 	as character
Local cChave		as character
Local cPerIni		as character
Local cPerFin		as character
Local cPerIniOri	as character

Local nIndex		as numeric
Local nIndIDVer	as numeric
Local nI			as numeric
Local nT0Z			as numeric
Local nSeqErrGrv	as numeric
Local nTamTpInsc	as numeric
Local nTamNrInsc	as numeric

Local lRet			as logical

Local aIncons		as array
Local aRules		as array
Local aChave		as array
Local aNewData	as array

Local oModel		as object

Private oDados	as object
Private lVldModel	as logical

Default cLayout  	:= ""
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil
Default cOwner	:= ""

cTagOper	:= ""
cCmpsNoUpd	:= "|C92_FILIAL|C92_ID|C92_VERSAO|C92_DTINI|C92_DTFIN|C92_VERANT|C92_PROTUL|C92_PROTPN|C92_EVENTO|C92_STATUS|C92_ATIVO|C92_CDFPAS|"
cCabec		:= "/eSocial/evtTabEstab/infoEstab"
cValChv	:= ""
cNewDtIni	:= ""
cNewDtFin	:= ""
cEnter		:= Chr(13) + Chr(10)
cMensagem	:= ""
cInconMsg	:= ""
cCodEvent 	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")
cChave	 	:= ""
cPerIni	:= ""
cPerFin	:= ""
cPerIniOri	:= ""

nIndex		:= 2
nIndIDVer	:= 1
nI			:= 0
nT0Z		:= 1
nSeqErrGrv	:= 0
nTamTpInsc	:= TamSx3("C92_TPINSC")[1]
nTamNrInsc	:= TamSx3("C92_NRINSC")[1]

lRet		:= .F.

aIncons	:= {}
aRules		:= {}
aChave		:= {}
aNewData	:= { Nil, Nil }

oModel		:= Nil

oDados		:= Nil
lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")
	cMensagem := STR0011 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else
	oDados := oXML
	
	If nOpc == 3
		cTagOper := "/inclusao"
	ElseIf nOpc == 4
		cTagOper := "/alteracao"
	ElseIf nOpc == 5
		cTagOper := "/exclusao"
	EndIf

	//Verificar se o tpInsc foi informado para a chave ( Obrigatorio ser informado )
	cValChv := FTafGetVal( cCabec + cTagOper + '/ideEstab/tpInsc', 'C', .F., @aIncons, .F., '', '' )
	If !Empty( cValChv )
		Aadd( aChave, { "C", "C92_TPINSC", cValChv, .T.} )
		nIndex := 6 //C92_FILIAL+ C92_TPINSC+ C92_NRINSC+C92_ATIVO
		cChave += Padr(cValChv,nTamTpInsc) 
	EndIf
	
	//Verificar se o nrInsc foi informado para a chave ( Obrigatorio ser informado )
	cValChv := FTafGetVal( cCabec + cTagOper + '/ideEstab/nrInsc', 'C', .F., @aIncons, .F., '', '' )
	If !Empty( cValChv )
		Aadd( aChave, { "C", "C92_NRINSC", cValChv, .T. } )
		nIndex := 6 //C92_FILIAL+ C92_TPINSC+ C92_NRINSC+C92_ATIVO
		cChave += Padr(cValChv,nTamNrInsc)
	EndIf
	
	//Verificar se o iniValid foi informado para a chave 
	cValChv := FTafGetVal( cCabec + cTagOper + '/ideEstab/iniValid', 'C', .F., @aIncons, .F., '', '' )
	cValChv := TAF253Format("C92_DTINI", cValChv)
	If !Empty( cValChv )
		Aadd( aChave, { "C", "C92_DTINI", cValChv, .T. } )
		nIndex := 7 //C92_FILIAL+C92_TPINSC+C92_NRINSC+C92_DTINI+C92_ATIVO
		cPerIni 	:= cValChv
		cPerIniOri	:= cValChv 
	EndIf                                                                                                   
	
	//Verificar se a data final foi informado para a chave( Se nao informado sera adotado vazio )
	cValChv := FTafGetVal( cCabec + cTagOper + '/ideEstab/fimValid', 'C', .F., @aIncons, .F., '', '' )
	cValChv := TAF253Format("C92_DTFIN", cValChv)
	If !Empty( cValChv )
		Aadd( aChave, { "C", "C92_DTFIN", cValChv, .T.} )
		nIndex := 2 //C92_FILIAL+ C92_TPINSC+ C92_NRINSC+C92_DTINI+C92_DTFIN+C92_ATIVO  
		cPerFin := cValChv                                                                                  
	EndIf
	
	If nOpc == 4
		If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', ''  )
			cNewDtIni 	:= FTafGetVal( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', '' )
			cNewDtIni 	:= TAF253Format("C92_DTINI", cNewDtIni)
			cPerIni	:= cNewDtIni
			aNewData[1] := cNewDtIni
		EndIf
		
		If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', ''  )
			cNewDtFin 	:= 	FTafGetVal( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', '' )
			cNewDtFin 	:= 	TAF253Format("C92_DTFIN", cNewDtFin)
			cPerFin 	:=	cNewDtFin 
			aNewData[2] := cNewDtFin
		EndIf
	EndIf
	
	//Valida as regras da nova validade
	If Empty(aIncons)	
		VldEvTab( "C92", 7, cChave, cPerIni, cPerFin, 2, nOpc, @aIncons, cPerIniOri )	
	EndIf
	
	If Empty(aIncons)

		Begin Transaction
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Funcao para validar se a operacao desejada pode ser realizada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If FTafVldOpe( "C92", nIndex, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA253", cCmpsNoUpd, nIndIDVer, .T., aNewData )
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
				//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nOpc <> 5
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Carrego array com os campos De/Para de gravacao das informacoes³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aRules := TAF253Rul( cTagOper, @cInconMsg, @nSeqErrGrv, cCodEvent, cOwner )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Rodo o aRules para gravar as informacoes³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nI := 1 to Len( aRules )
					 	oModel:LoadValue( "MODEL_C92", aRules[ nI, 01 ], FTafGetVal( aRules[ nI, 02 ], aRules[nI, 03], aRules[nI, 04], @aIncons, .F., ,aRules[ nI, 01 ] ) )
					Next nI
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Quando se trata de uma alteracao deleto todas as linhas do Grid³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nOpc == 4
						For nI := 1 to oModel:GetModel("MODEL_T0Z" ):Length()
							oModel:GetModel( "MODEL_T0Z" ):GoLine( nI )
							oModel:GetModel( "MODEL_T0Z" ):DeleteLine()
						Next nI
					EndIf
		
					While oDados:XPathHasNode( cCabec + cTagOper + "/dadosEstab/infoTrab/infoApr/infoEntEduc[" + cValToChar( nT0Z ) + "]")
						If (nT0Z > 1) .or. (nOpc == 4)
							// Necessario atribuir lValid para que permita o Addline
							oModel:GetModel( "MODEL_T0Z" ):lValid := .T.
							oModel:GetModel( "MODEL_T0Z" ):AddLine()
						EndIf
						//Grava as informacoes
						oModel:LoadValue( "MODEL_T0Z", "T0Z_CNPJEE", FTafGetVal(cCabec + cTagOper + "/dadosEstab/infoTrab/infoApr/infoEntEduc[" + cValToChar( nT0Z ) + "]/nrInsc", "C", .F., @aIncons, .F. ) )
						nT0Z ++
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
	aRules := Nil
	
	aSize( aChave, 0 )
	aChave := Nil

EndIf

Return{ lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF253Rul

Regras para gravacao das informacoes do registro S-1005 do E-Social

@Param
cTagOper - Tag de indicacao da operacao

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin
@since 26/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF253Rul( cTagOper, cInconMsg, nSeqErrGrv, cCodEvent, cOwner  )

Local aRull	as array
Local cCabec	as character

Default cTagOper		:= ""
Default cInconMsg		:= ""
Default nSeqErrGrv	:= 0
Default cCodEvent		:= ""
Default cOwner		:= ""

aRull   := {}
cCabec  := "/eSocial/evtTabEstab/infoEstab"

if TafXNode( oDados, cCodEvent, cOwner,( cCabec + cTagOper + "/ideEstab/tpInsc"  ))
	aAdd( aRull, { "C92_TPINSC", cCabec + cTagOper + "/ideEstab/tpInsc"      , "C", .F. } ) //tpInscricao
EndIf

if TafXNode( oDados, cCodEvent, cOwner,( cCabec + cTagOper + "/ideEstab/nrInsc" ))
	aAdd( aRull, { "C92_NRINSC", cCabec + cTagOper + "/ideEstab/nrInsc"      , "C", .F. } ) //nrInscricao
EndIf

if TafXNode( oDados, cCodEvent, cOwner,( cCabec + cTagOper + "/dadosEstab/cnaePrep" ))
	aAdd( aRull, { "C92_CNAE"  , cCabec + cTagOper + "/dadosEstab/cnaePrep", "C", .F. } ) //cnaePrep
EndIf

if TafXNode( oDados, cCodEvent, cOwner,( cCabec + cTagOper + "/dadosEstab/aliqGilrat/aliqRat" ))
	aAdd( aRull, { "C92_ALQRAT", cCabec + cTagOper + "/dadosEstab/aliqGilrat/aliqRat", "N", .F. } ) //aliqRat
EndIf

if TafXNode( oDados, cCodEvent, cOwner,( cCabec + cTagOper + "/dadosEstab/aliqGilrat/aliqRatAjust" ))
	aAdd( aRull, { "C92_AJURAT", cCabec + cTagOper + "/dadosEstab/aliqGilrat/aliqRatAjust", "N", .F. } ) //aliqRatAjustada
EndIf

if TafXNode( oDados, cCodEvent, cOwner,( cCabec + cTagOper + "/dadosEstab/aliqGilrat/fap" ))
	aAdd( aRull, { "C92_FAP", cCabec + cTagOper + "/dadosEstab/aliqGilrat/fap", "N", .F. } ) //fap
EndIf

If TafXNode( oDados, cCodEvent, cOwner,(	cCabec + cTagOper + "/dadosEstab/infoObra/indSubstPatrObra"	))
	aAdd( aRull, { "C92_SUBPAT", cCabec + cTagOper + "/dadosEstab/infoObra/indSubstPatrObra", "C", .F. } ) //indSubstPatronalObra 
EndIf

If TafXNode( oDados, cCodEvent, cOwner,( cCabec + cTagOper + "/dadosEstab/infoCaepf/tpCaepf" ))
	aAdd( aRull, { "C92_TPCAEP", cCabec + cTagOper + "/dadosEstab/infoCaepf/tpCaepf", "C", .F. } ) //indSubstPatronalObra 
EndIf

If TafXNode( oDados, cCodEvent, cOwner,( cCabec + cTagOper + "/dadosEstab/infoTrab/regPt"))
	aAdd( aRull, { "C92_REGPT", cCabec + cTagOper + "/dadosEstab/infoTrab/regPt", "C", .F. } ) //indSubstPatronalObra 
EndIf

If TafXNode( oDados, cCodEvent, cOwner,( cCabec + cTagOper + "/dadosEstab/aliqGilrat/procAdmJudRat/tpProc" )) .or. TafXNode( oDados , cCodEvent, cOwner,( cCabec + cTagOper + "/dadosEstab/aliqGilrat/procAdmJudRat/nrProc" )) 
	aAdd( aRull, { "C92_PRORAT", FGetIdInt( "tpProc", "nrProc", cCabec + cTagOper + "/dadosEstab/aliqGilrat/procAdmJudRat/tpProc", ;
		cCabec + cTagOper + "/dadosEstab/aliqGilrat/procAdmJudRat/nrProc",,,@cInconMsg, @nSeqErrGrv ), "C", .T. } ) //procAdmJudRat 
EndIf

If TafXNode( oDados, cCodEvent, cOwner,(cCabec + cTagOper + "/dadosEstab/aliqGilrat/procAdmJudRat/codSusp"))
	aAdd( aRull, { "C92_CODSUR", cCabec + cTagOper + "/dadosEstab/aliqGilrat/procAdmJudRat/codSusp", "C", .F. } ) //codSusp
EndIf

If TafXNode( oDados, cCodEvent, cOwner,( cCabec + cTagOper + "/dadosEstab/aliqGilrat/procAdmJudFap/tpProc" )) .or. TafXNode( oDados , cCodEvent, cOwner,( cCabec + cTagOper + "/dadosEstab/aliqGilrat/procAdmJudFap/nrProc" )) 
	aAdd( aRull, { "C92_PROFAP", FGetIdInt( "tpProc", "nrProc", cCabec + cTagOper + "/dadosEstab/aliqGilrat/procAdmJudFap/tpProc",;
	 	cCabec + cTagOper + "/dadosEstab/aliqGilrat/procAdmJudFap/nrProc",,,@cInconMsg, @nSeqErrGrv), "C", .T. } ) //procAdmJudFap
EndIf

If TafXNode( oDados, cCodEvent, cOwner,(cCabec + cTagOper + "/dadosEstab/aliqGilrat/procAdmJudFap/codSusp"))
	aAdd( aRull, { "C92_CODSUF", cCabec + cTagOper + "/dadosEstab/aliqGilrat/procAdmJudFap/codSusp", "C", .F. } ) //codSusp
EndIf

If TafXNode( oDados, cCodEvent, cOwner,(cCabec + cTagOper + "/dadosEstab/infoTrab/infoApr/contApr"))
	aAdd( aRull, { "C92_CONTAP", cCabec + cTagOper + "/dadosEstab/infoTrab/infoApr/contApr", "C", .F. } )
EndIf
If TafXNode( oDados, cCodEvent, cOwner,(cCabec + cTagOper + "/dadosEstab/infoTrab/infoApr/nrProcJud"))
	aAdd( aRull, { "C92_PROCAP", FGetIdInt("nrProcJ",,cCabec + cTagOper + "/dadosEstab/infoTrab/infoApr/nrProcJud"), "C", .T. } )
EndIf
If TafXNode( oDados, cCodEvent, cOwner,(cCabec + cTagOper + "/dadosEstab/infoTrab/infoApr/contEntEd"))
	aAdd( aRull, { "C92_CTENTE",xFunTrcSN(TAFExisTag(cCabec + cTagOper + "/dadosEstab/infoTrab/infoApr/contEntEd"),2), "C", .T. } )
EndIf
If TafXNode( oDados, cCodEvent, cOwner,(cCabec + cTagOper + "/dadosEstab/infoTrab/infoPCD/contPCD"))	
	aAdd( aRull, { "C92_CONPCD", cCabec + cTagOper + "/dadosEstab/infoTrab/infoPCD/contPCD", "C", .F. } )
EndIf
If TafXNode( oDados, cCodEvent, cOwner,(cCabec + cTagOper + "/dadosEstab/infoTrab/infoPCD/nrProcJud"))	
	aAdd( aRull, { "C92_PROCPD", FGetIdInt("nrProcJ",,cCabec + cTagOper + "/dadosEstab/infoTrab/infoPCD/nrProcJud"), "C", .T. } )
EndIf

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF253Format

Formata os campos do registro S-1005 do E-Social

@Param
cCampo 	  - Campo que deve ser formatado
cValorXml - Valor a ser formatado

@Return
cFormatValue - Valor já formatado

@author Anderson Costa
@since 09/12/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF253Format(cCampo, cValorXml)

Local cFormatValue	as character
Local cRet				as character

cFormatValue	:= ""
cRet			:= ""

If (cCampo == 'C92_DTINI' .OR. cCampo == 'C92_DTFIN')
	cFormatValue := StrTran( StrTran( cValorXml, "-", "" ), "/", "")
	cRet := Substr(cFormatValue, 5, 2) + Substr(cFormatValue, 1, 4)
Else
	cRet := cValorXml
EndIf

Return( cRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF253Xml
Funcao de geracao do XML para atender o registro S-1005
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-1005

@author Felipe C. Seolin
@since 24/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF253Xml(cAlias,nRecno,nOpc,lJob)	

Local cXml			as character
Local cLayout 	as character
Local cReg    	as character
Local cEvento 	as character
Local cDtIni  	as character
Local cDtFin  	as character
Local cId 			as character
Local cVerAnt 	as character
Local cTpProc		as character
Local cCodSusp	as character
Local cCNPJMatriz	as character

Default lJob := .F.

cXml     		:= ""
cLayout  		:= "1005"
cReg     		:= "TabEstab"
cEvento  		:= ""
cDtIni   		:= ""
cDtFin   		:= ""
cId 			:= ""
cVerAnt 		:= ""
cTpProc		:= ""
cCodSusp		:= ""
cCNPJMatriz	:= ""

DBSelectArea("C1E")
C1E->( DBSetOrder(3) )
If C1E->( MSSeek( xFilial("C1E") + PadR( SM0->M0_CODFIL, TamSX3( "C1E_FILTAF" )[1] ) + "1" ) )
	If C1E->C1E_MATRIZ == .T.
		cCNPJMatriz := SM0->M0_CGC
	EndIf
EndIf

dbSelectArea("C1G")
C1G->( DBSetOrder(8) )

dbSelectArea("T5L")
T5L->( DBSetOrder(1) )

If C92->C92_EVENTO $ "I|A"

	If C92->C92_EVENTO == "A"
		cEvento := "alteracao"

		cId := C92->C92_ID 
		cVerAnt := C92->C92_VERANT
		
		BeginSql alias 'C92TEMP'
			SELECT C92.C92_DTINI,C92.C92_DTFIN
			FROM %table:C92% C92
			WHERE C92.C92_FILIAL= %xfilial:C92% AND
			C92.C92_ID = %exp:cId% AND C92.C92_VERSAO = %exp:cVerAnt% AND 
			C92.%notDel%
		EndSql  
		
		//***********************************************************************************
		//Tratamento do formato da data (C92_DTINI e C92_DTFIN) para geração do XML de acordo 
		//com a nova fomulação do eSocial. Formato: AAAA-MM 
		//***********************************************************************************
		cDtIni := Substr(('C92TEMP')->C92_DTINI,3,4) +"-"+ Substr(('C92TEMP')->C92_DTINI,1,2)
		If ! Empty(('C92TEMP')->C92_DTFIN)
			cDtFin := Substr(('C92TEMP')->C92_DTFIN,3,4) +"-"+ Substr(('C92TEMP')->C92_DTFIN,1,2)
		EndIf
		//-----------

		('C92TEMP')->( DbCloseArea() )
	Else
		cEvento := "inclusao"
			
		//***********************************************************************************
		//Tratamento do formato da data (C92_DTINI e C92_DTFIN) para geração do XML de acordo 
		//com a nova fomulação do eSocial. Formato: AAAA-MM 
		//***********************************************************************************
		cDtIni := Substr(C92->C92_DTINI,3,4) +"-"+ Substr(C92->C92_DTINI,1,2)
		If ! Empty(C92->C92_DTFIN)
			cDtFin := Substr(C92->C92_DTFIN,3,4) +"-"+ Substr(C92->C92_DTFIN,1,2)
		EndIF
		//-----------
		
	EndIf
	
	cXml +=			"<infoEstab>"
	cXml +=				"<" + cEvento + ">"
	cXml +=					"<ideEstab>"
	cXml +=						xTafTag("tpInsc",C92->C92_TPINSC)
	cXml +=						xTafTag("nrInsc",C92->C92_NRINSC)
	cXml +=						xTafTag("iniValid",cDtIni)

	If !Empty(cDtFin)
		cXml +=				xTafTag("fimValid",cDtFin)
	EndIf
	
	cXml +=					"</ideEstab>"
	cXml +=					"<dadosEstab>"
	cXml +=							xTafTag("cnaePrep",C92->C92_CNAE)
	cXml +=						"<aliqGilrat>"
	cXml +=							xTafTag("aliqRat",C92->C92_ALQRAT)
	If !Empty(C92->C92_FAP)
		cXml +=							xTafTag("fap",C92->C92_FAP,PesqPict("C92","C92_FAP"))
	EndIf
	
	If !Empty(C92->C92_AJURAT)
		cXml +=							xTafTag("aliqRatAjust",C92->C92_AJURAT,PesqPict("C92","C92_AJURAT"))
	EndIf
	
	If !Empty(C92->C92_PRORAT)
		
		cTpProc	:= Posicione("C1G",8,xFilial("C1G")+C92->C92_PRORAT+"1","C1G_TPPROC")
		//Inverto os códigos para atender o layout do eSocial
		if !empty( cTpProc )
			cTpProc := Iif(alltrim(cTpProc) == "1", "2", Iif(alltrim(cTpProc) == "2", "1", cTpProc) ) 
		endif
				
		cXml +=								"<procAdmJudRat>"		
		cXml +=									xTafTag("tpProc",cTpProc)																						
		cXml +=									xTafTag("nrProc", Alltrim(Posicione("C1G",8,xFilial("C1G")+C92->C92_PRORAT+"1","C1G_NUMPRO")))
		cXml +=									xTafTag("codSusp",Alltrim(C92->C92_CODSUR),,.T.)
		cXml +=								"</procAdmJudRat>"
	EndIf
			
	If 	!Empty(C92->C92_PROFAP)	
		
		cTpProc	:= Posicione("C1G",8,xFilial("C1G")+C92->C92_PROFAP+"1","C1G_TPPROC")
		//Inverto os códigos para atender o layout do eSocial
		if !empty( cTpProc )
			cTpProc := Iif(alltrim(cTpProc) == "1", "2", Iif(alltrim(cTpProc) == "2", "1", cTpProc) ) 
		endif
						
		cXml +=								"<procAdmJudFap>"
		cXml +=									xTafTag("tpProc",cTpProc)
		cXml +=									xTafTag("nrProc", Alltrim(Posicione("C1G",8,xFilial("C1G")+C92->C92_PROFAP+"1","C1G_NUMPRO")))
		cXml +=									xTafTag("codSusp", Alltrim(C92->C92_CODSUF),,.T.)
		cXml +=								"</procAdmJudFap>"		
	EndIf
	
	cXml +=						"</aliqGilrat>"
		
	If !Empty(C92->C92_TPCAEP)	
		cXml +=						"<infoCaepf>"
		cXml +=							xTafTag("tpCaepf",C92->C92_TPCAEP)
		cXml +=						"</infoCaepf>"	
	EndIf
	
	If !Empty(C92->C92_SUBPAT)	
		cXml +=						"<infoObra>"
		cXml +=							xTafTag("indSubstPatrObra",C92->C92_SUBPAT)
		cXml +=						"</infoObra>"	
	EndIf
	
	cXml += 							"<infoTrab>
	cXml +=								xTafTag("regPt",C92->C92_REGPT)
	cXml += 								"<infoApr>"
	
	cXml += 									xTafTag("contApr",C92->C92_CONTAP)
	cXml += 									xTafTag("nrProcJud",AllTrim(Posicione("C1G",8,xFilial("C1G")+C92->C92_PROCAP+"1","C1G_NUMPRO")),,.T.)
	If !Empty(C92->C92_CTENTE)
		cXml += 								xTafTag("contEntEd",xFunTrcSN(C92->C92_CTENTE,1),,.T.)
	EndIf
	
	T0Z->( DBSetOrder( 1 ) )
	If T0Z->( MsSeek ( C92->C92_FILIAL + C92->C92_ID + C92->C92_VERSAO ) )
		While T0Z->( !Eof() ) .and. C92->C92_FILIAL + C92->(C92_ID + C92->C92_VERSAO) == T0Z->(T0Z_FILIAL + T0Z_ID + T0Z_VERSAO)

			cXml += "<infoEntEduc>"
			cXml +=		xTafTag( "nrInsc", T0Z->T0Z_CNPJEE )
			cXml += "</infoEntEduc>"
			T0Z->( DBSkip() )
		EndDo
	EndIf
	
	cXml += 							"</infoApr>"
	
	If Alltrim(cCNPJMatriz) == Alltrim(C92->C92_NRINSC)
		If !Empty(C92->C92_CONPCD) .OR. !Empty(C92->C92_PROCPD)
			cXml += 								"<infoPCD>"
			cXml += 									xTafTag("contPCD",C92->C92_CONPCD)
			cXml += 									xTafTag("nrProcJud",AllTrim(Posicione("C1G",8,xFilial("C1G")+C92->C92_PROCPD+"1","C1G_NUMPRO")),,.T.)
			cXml += 								"</infoPCD>"
		EndIf
	EndIf
	cXml += 							"</infoTrab>
	cXml +=					"</dadosEstab>"
	
	If C92->C92_EVENTO == "A"
		If TafAtDtVld("C92", C92->C92_ID, C92->C92_DTINI, C92->C92_DTFIN, C92->C92_VERANT)
			cXml +=			"<novaValidade>"
			cXml +=				TafGetDtTab(C92->C92_DTINI,C92->C92_DTFIN)
			cXml +=			"</novaValidade>"
		EndIf
	EndIf

	cXml +=				"</" + cEvento + ">"
	cXml +=			"</infoEstab>"

ElseIf C92->C92_EVENTO == "E"		
	cXml +=			"<infoEstab>"
	cXml +=				"<exclusao>"
	cXml +=					"<ideEstab>"
	cXml +=						xTafTag("tpInsc",C92->C92_TPINSC)
	cXml +=						xTafTag("nrInsc",C92->C92_NRINSC)
	cXml +=						TafGetDtTab(C92->C92_DTINI,C92->C92_DTFIN)
	cXml +=					"</ideEstab>"
	cXml +=				"</exclusao>"
	cXml +=			"</infoEstab>"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"C92",cLayout,cReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF253Vld

Validacao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author Felipe C. Seolin
@since 09/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF253Vld(cAlias,nRecno,nOpc,lJob)

Local cChave    	as character
Local cStatus   	as character
Local cCodNatJur	as character
Local lValida   	as logical
Local aDadosUtil	as array
Local aLogErro		as array
Local cCNPJMatriz	as char
Local lMatriz		as logical
Local aAreaC92		as array

aLogErro	:= {}
cChave		:= ""
cStatus		:= ""
cCNPJMatriz := ""
lValida		:= .F.
lMatriz		:= .F.
aDadosUtil	:= {}
aAreaC92	:= C92->(GetArea())

Default lJob    := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C92->( Recno() )

lValida := ( C92->C92_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"C92","000305", "C92", nRecno }) //STR305 - "Registros que já foram transmitidos ao Fisco, não podem ser validados"
Else

	DBSelectArea("C1E")
	C1E->( DBSetOrder(3) )
	If C1E->( MSSeek( xFilial("C1E") + PadR( SM0->M0_CODFIL, TamSX3( "C1E_FILTAF" )[1] ) + "1" ) )
		If C1E->C1E_MATRIZ == .T.
			cCNPJMatriz := SM0->M0_CGC			
		EndIf
	EndIf
	
	// --> Restaura o Alias anterior, pois pelo posicionamento na C1E acima, estava gerando error.log quando o campo da C92 era macroexecutado na função xVldRegra().
	RestArea(aAreaC92)	

	If C92->C92_EVENTO == "I"
		xVldRegra("C92","REGRA_TABGERAL_INCLUSAO_PERIODO_CONFLITANTE",@aLogErro,,"C92")
	ElseIf C92->C92_EVENTO == "A"
		xVldRegra("C92","REGRA_TABGERAL_EXISTE_REGISTRO_ALTERADO",@aLogErro,,"C92",)
		xVldRegra("C92","REGRA_TABGERAL_ALTERACAO_PERIODO_CONFLITANTE",@aLogErro,, "C92")
	ElseIf C92->C92_EVENTO == "E"
		xVldRegra("C92","REGRA_TABGERAL_EXISTE_REGISTRO_EXCLUIDO",@aLogErro,,"C92")
	EndIf

	aAdd(aDadosUtil, {xFunDtPer(C92->C92_DTINI), xFunDtPer(C92->C92_DTFIN,.T.), C92->C92_FILIAL}) 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil,"C92") 
	
	//REGRA_TABESTAB_VALIDA_ESTABELECIMENTO
	//Para empregador cuja natureza jurídica seja igual a [102-3, 103-1, 105-8, 106-6, 108-2, 117-1, 118-0, 119-8, 120-1, 121-0, 123-6, 124-4], 
	//o número de inscrição do estabelecimento informado deve pertencer ao mesmo EFR - Ente Federativo Responsável do Empregador (definido em S-1000)
	//no cadastro CNPJ da RFB.
	If C92->C92_TPINSC == "1"
		aDadosUtil := { "C92_FILIAL", "C92_NRINSC", "C92" }
		xVldRegra( "C92", "REGRA_TABESTAB_VALIDA_ESTABELECIMENTO", @aLogErro, { aDadosUtil }, "C92" )	
	EndIf

	//Tag obrigatoria para a geracao do XML
	If Empty(C92->C92_TPINSC)
		aAdd(aLogErro,{"C92_TPINSC","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If !(C92->C92_TPINSC $ "134")
			aAdd(aLogErro,{"C92_TPINSC","000006","C92",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
		EndIf
	EndIf
	
	If !Empty ( C92->C92_TPCAEP )
		If !(C92->C92_TPCAEP $ "123")
			aAdd(aLogErro,{"C92_TPCAEP","000006","C92",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
		EndIf
	Endif
	
	If Empty(C92->C92_NRINSC)
		aAdd(aLogErro,{"C92_NRINSC","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C92->C92_DTINI)
		aAdd(aLogErro,{"C92_DTINI","000009","C92",nRecno}) //STR0009 - "Data Inconsistente ou Vazia"
	ElseIf !xVldFormDt(C92->C92_DTINI, "MMAAAA")
		aAdd( aLogErro, { "C92_DTINI", "000432", "C92", nRecno } ) //000432 - O valor do campo difere do formato esperado.
	EndIf

	If Empty(C92->C92_CNAE)
		aAdd(aLogErro,{"C92_CNAE","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C92->C92_ALQRAT)
		If Empty(C92->C92_PRORAT) // Caso haja processo cadastrado para Alíquota, libera lançamento 0, valida o tipo de processo na procAdmJudRat
			aAdd(aLogErro,{"C92_ALQRAT","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
		EndIf
	EndIf

	If !Empty(C92->C92_AJURAT) .And.  !Empty(C92->C92_ALQRAT)
		If !(C92->C92_AJURAT == C92->C92_ALQRAT * C92->C92_FAP)
			aAdd(aLogErro,{"C92_AJURAT","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
		EndIf
	EndIf
	
	If C92->C92_TPINSC == '1' .AND. Empty(C92->C92_FAP)
		If Empty(C92->C92_PROFAP) // Caso haja processo cadastrado para Alíquota, libera lançamento 0, valida o tipo de processo na procAdmJudRat
			aAdd(aLogErro,{"C92_FAP","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"	
		EndIf	
	ElseIf	C92->C92_TPINSC == '1' .AND. !Empty(C92->C92_FAP) 
		If  !(C92->C92_FAP >= 0.5 .And. C92->C92_FAP <= 2)
			AADD(aLogErro,{"C92_FAP","000873", "C92", nRecno}) //STR0873 - "Fap Informado deve ser um número maior ou igual a 0,5000 e menor ou igual a 2,0000"       
		EndIf	
	EndIf
	
	// --> Valida o grupo procAdmJudRat
	If !Empty(C92->C92_PRORAT)
		
		If Empty(C92->C92_CODSUR)
			aAdd(aLogErro,{"C92_CODSUR","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
		EndIf
		
		C1G->( DBSetOrder(8) )	
		If C1G->( MsSeek( xFilial("C1G") + C92->C92_PRORAT + '1' ) )
			
			If !( AllTrim( TAFGetValue("LE7", 3, xFilial("LE7")+C1G->C1G_INDMAT, "LE7_CODIGO") ) == "1" ) 
				AADD(aLogErro,{"C92_PRORAT","000980","C92", nRecno }) //000980 - "Informar um número de processo cadastrado através do evento S-1070, cujo Indicativo da matéria do processo seja igual a 1."
			EndIf
			
			T5L->( DBSetOrder(1) )	
			If !T5L->( MsSeek( xFilial("T5L") + C1G->(C1G_ID+C1G_VERSAO)+C92->C92_CODSUR) )							
				AADD(aLogErro,{"C92_CODSUR","000926","C92", nRecno }) //STR0926 - "A informação prestada deve estar de acordo com o que foi informado no evento S-1070."
			EndIf
		EndIf
		
	EndIf
	
	// --> Valida o grupo procAdmJudFap
	If !Empty(C92->C92_PROFAP)
	
		If Empty(C92->C92_CODSUF)
			aAdd(aLogErro,{"C92_CODSUF","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
		EndIf  
		
		C1G->( DBSetOrder(8) )
		If C1G->( MsSeek( xFilial("C1G") + C92->C92_PROFAP + '1' ) )
		
			If !( AllTrim( TAFGetValue("LE7", 3, xFilial("LE7")+C1G->C1G_INDMAT, "LE7_CODIGO") ) == "1" ) 
				AADD(aLogErro,{"C92_PRORAT","000980","C92", nRecno }) //000980 - "Informar um número de processo cadastrado através do evento S-1070, cujo Indicativo da matéria do processo seja igual a 1."
			EndIf
		
			T5L->( DBSetOrder(1) )	
			If !T5L->( MsSeek( xFilial("T5L") + C1G->(C1G_ID+C1G_VERSAO)+C92->C92_CODSUF) )							
				AADD(aLogErro,{"C92_CODSUF","000926","C92", nRecno }) //STR0926 - "A informação prestada deve estar de acordo com o que foi informado no evento S-1070."
			EndIf
		EndIf
	
	EndIf
	
	//(C92->C92_ALQRAT)
	//Validação não realizada pois necessita de informação do CNAE que vem do governo
	
	If (C92->C92_TPINSC <> '1' .And. C92->C92_TPINSC <> '4') .AND. !Empty(C92->C92_FAP)
		aAdd(aLogErro,{"C92_FAP","000933","C92",nRecno}) //STR0933 - "O campo é de preenchimento obrigatório apenas para Pessoa Jurídica."
	EndIf
	
	If Empty(C92->C92_REGPT) .Or. !(C92->C92_REGPT $ "0|1|2|3|4|5|6" ) 
		aAdd(aLogErro,{"C92_REGPT","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"	
	EndIf
	
	If Empty(C92->C92_CONTAP)
		aAdd(aLogErro,{"C92_CONTAP","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"	
	ElseIf C92->C92_CONTAP $ '2|1'
		
		If Empty(C92->C92_CTENTE)
			aAdd(aLogErro,{"C92_CTENTE","000016","C92",nRecno}) //STR0016 - "O preenchimento é obrigatório se o Indicativo de Contratação de Aprendiz for igual a 1 ou 2"
		
		ElseIf C92->C92_CTENTE == "1" 
		
			T0Z->( DbSetOrder(1) )
			If !( T0Z->( DbSeek( xFilial("T0Z") + C92->( C92_ID + C92_VERSAO ) ) ) )  
				aAdd(aLogErro,{"T0Z_CNPJEE","000979","C92",nRecno}) //STR0979 - "Preenchimento obrigatório quando a empresa contrata e aprendiz por intermédio de entidade educativa "
			EndIf
				
		EndIf
	
		If C92->C92_CONTAP == '1' .And. Empty(C92->C92_PROCAP)
			aAdd(aLogErro,{"C92_PROCAP","000017","C92",nRecno}) //STR0017 - "O preenchimento é obrigatório se o Indicativo de Contratação de Aprendiz for igual a 1"
		EndIf
		
	EndIf

	If Empty(C92->C92_CONPCD) .AND. !Empty(C92->C92_PROCPD)
		aAdd(aLogErro,{"C92_CONPCD","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"	
	EndIf
				
	If Alltrim(cCNPJMatriz) == Alltrim(C92->C92_NRINSC)
		
		If Empty(C92->C92_CONPCD)
			aAdd(aLogErro,{"C92_CONPCD","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"	
		Else
			If C92->C92_CONPCD == '1' .AND. Empty(C92->C92_PROCPD)
				aAdd(aLogErro,{"C92_PROCPD","000967","C92",nRecno}) //STR0967 - "Informação obrigatória se {contPCD} = [1]."
			EndIf
		EndIf
		
		If Empty(C92->C92_CONPCD) .AND. !Empty(C92->C92_PROCPD)
			aAdd(aLogErro,{"C92_CONPCD","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"	
		EndIf
	Else
	
		If !Empty(C92->C92_CONPCD)
			aAdd(aLogErro,{"C92_CONPCD","000966","C92",nRecno}) //STR0966 - "Essa informação deve ser prestada apenas no estabelecimento 'Matriz'."	
		EndIf
		
		If !Empty(C92->C92_PROCPD) 
			aAdd(aLogErro,{"C92_PROCPD","000966","C92",nRecno}) //STR0966 - "Essa informação deve ser prestada apenas no estabelecimento 'Matriz'."	
		EndIf
	EndIf

	//Campos nao obrigatorios serao validados somente se nao estiverem vazios
	If !Empty(C92->C92_DTFIN)
		If (Len(C92->C92_DTFIN) < 6) .Or. (xFunDtPer(C92->C92_DTFIN,.T.) < xFunDtPer(C92->C92_DTINI))
			AADD(aLogErro,{"C92_DTFIN","000004", "C92", nRecno}) //STR0004 - "Verifique a data Final do Registro"    
		EndIf
		If !xVldFormDt(C92->C92_DTFIN, "MMAAAA")
			aAdd( aLogErro, { "C92_DTFIN", "000432", "C92", nRecno } ) //000432 - O valor do campo difere do formato esperado.
		EndIf
	EndIf

	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("C92",.F.)
		C92->C92_STATUS := cStatus
		C92->(MsUnlock())
	EndIf
EndIf

//Nao apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} VldChvEst           
Função que chama a validação das regras inclusão e alteração de eventos de tabelas 
do e-social (VldEvTab), para a rotina de Estabelecimentos, Obras ou Unidades 
de Órgãos Públicos

@Param
cCampo		- Campo posicionado na tela

@author Denis R. de Oliveira
@since 28/12/2017
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Function VldChvEst( cCampo )

Local lRet as logical 

Default cCampo := ""

lRet := .T.
		
	If cCampo == "C92_TPINSC"  
		lRet	:= VldEvTab("C92",2,M->C92_TPINSC+FWFLDGET("C92_NRINSC"),FWFLDGET("C92_DTINI"),FWFLDGET("C92_DTFIN"),1)        
	ElseIf cCampo == "C92_NRINSC" 
		lRet 	:= VldEvTab("C92",2,FWFLDGET("C92_TPINSC")+M->C92_NRINSC,FWFLDGET("C92_DTINI"),FWFLDGET("C92_DTFIN"),1)  
	ElseIf cCampo == "C92_DTINI"
	 	lRet	:= VldEvTab("C92",2,FWFLDGET("C92_TPINSC")+FWFLDGET("C92_NRINSC"),M->C92_DTINI,FWFLDGET("C92_DTFIN"),1)  
	ElseIf cCampo == "C92_DTFIN"
		lRet	:= VldEvTab("C92",2,FWFLDGET("C92_TPINSC")+FWFLDGET("C92_NRINSC"),FWFLDGET("C92_DTINI"),M->C92_DTFIN,1)  
	EndIf

Return lRet
