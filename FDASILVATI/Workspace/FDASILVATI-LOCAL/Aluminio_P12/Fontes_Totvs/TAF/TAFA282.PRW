#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA282.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA282

Cadastro MVC de Condicao Diferenciada de Trabalho - Termino

@author Leandro Prado
@since 23/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA282()

Local oBrw := FwMBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0011 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0012 }, 3 ) // #"Encerrar"
	
Else
	oBrw:SetDescription( STR0001 ) //"Condição Diferenciada de Trabalho - Término"
	oBrw:SetAlias( "CRI" )
	oBrw:SetMenuDef( "TAFA282" )
	oBrw:SetFilterDefault( "(CRI_ATIVO == '1')" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1 = Ativo, 2 = Inativo )
	
	oBrw:AddLegend( "CRI_EVENTO == 'I' ", "GREEN" , STR0002 ) //"Registro Incluído"
	oBrw:AddLegend( "CRI_EVENTO == 'A' ", "YELLOW", STR0003 ) //"Registro Alterado"
	oBrw:AddLegend( "CRI_EVENTO == 'E' ", "RED"   , STR0004 ) //"Registro Excluído"
	
	oBrw:Activate()
EndIf

Return()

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

aAdd( aFuncao, { "" , "TAF282Xml"                      , "1" } )
aAdd( aFuncao, { "" , "Taf282Vld"                      , "2" } )
aAdd( aFuncao, { "" , "xFunHisAlt( 'CRI', 'TAFA282' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.TAFA282' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:= xFunMnuTAF( "TAFA282" , , aFuncao )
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

Local oStruCRI := FwFormStruct( 1, "CRI" )
Local oStruCRJ := FwFormStruct( 1, "CRJ" )
Local oModel   := MpFormModel():New( "TAFA282", , , { |oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCRI:SetProperty( "*", MODEL_FIELD_VALID, { || lVldModel } )
EndIf

oModel:AddFields( "MODEL_CRI", /*cOwner*/, oStruCRI )

oModel:AddGrid( "MODEL_CRJ", "MODEL_CRI", oStruCRJ )
oModel:GetModel( "MODEL_CRJ" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CRJ" ):SetUniqueLine( { "CRJ_CODAGE" } )

oModel:SetRelation( "MODEL_CRJ", { { "CRJ_FILIAL", "xFilial('CRJ')" }, { "CRJ_ID", "CRI_ID" }, { "CRJ_VERSAO", "CRI_VERSAO" } }, CRJ->(IndexKey( 1 ) ) )

oModel:GetModel( "MODEL_CRI" ):SetPrimaryKey( { "CRI_FUNC" }, { "CRI_TPCOND" } )

Return( oModel )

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

Local oModel   := FwLoadModel( "TAFA282" )
Local oView    := FwFormView():New()
Local oStruCRI := Nil
Local oStruCRJ := Nil
Local cCmpFil  := ""

oView:SetModel( oModel )

cCmpFil  := "CRI_ID|CRI_VERSAO|CRI_FUNC|CRI_DFUNC|CRI_DTFIN|CRI_TPCOND|CRI_DTPCON|CRI_VERANT|CRI_STATUS|CRI_PROTUL|CRI_PROTPN|CRI_EVENTO|CRI_ATIVO|"
oStruCRI := FwFormStruct( 2, "CRI", { |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Condicao Diferenciada de Trabalho

cCmpFil  := "CRJ_ID|CRJ_VERSAO|CRJ_CODAGE|CRJ_DCODAG|"
oStruCRJ := FwFormStruct( 2, "CRJ", { |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Fatores de Riscos

oView:AddField( "VIEW_CRI", oStruCRI, "MODEL_CRI" )
oView:EnableTitleView( "VIEW_CRI", STR0006 ) //"Condição Diferenciada de Trabalho"

oView:AddGrid( "VIEW_CRJ", oStruCRJ, "MODEL_CRJ" )
oView:EnableTitleView( "VIEW_CRJ", STR0007 ) //"Fatores de Riscos"

oView:CreateHorizontalBox( "PAINEL_FOLDER1", 100 )
oView:CreateFolder( "FOLDER1", "PAINEL_FOLDER1" )

oView:AddSheet( "FOLDER1", "ABA01", STR0006 ) //"Condição Diferenciada de Trabalho"
oView:AddSheet( "FOLDER1", "ABA02", STR0007 ) //"Fatores de Riscos"

oView:CreateHorizontalBox( "CRI", 100, , , "FOLDER1", "ABA01" )
oView:CreateHorizontalBox( "CRJ", 100, , , "FOLDER1", "ABA02" )

oView:SetOwnerView( "VIEW_CRI", "CRI" )
oView:SetOwnerView( "VIEW_CRJ", "CRJ" )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr( @oStruCRI, "CRI" )
EndIf

Return( oView )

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
Static Function SaveModel( oModel )

Local cVerAnt    := ""
Local cProtocolo := ""
Local cVersao    := ""
Local cChvRegAnt := ""
Local cEvento    := ""
Local nOperation := oModel:GetOperation()
Local nI         := 0
Local aGrava     := {}
Local aGravaCRJ  := {}
Local oModelCRI  := Nil
Local oModelCRJ  := Nil

Local lRetorno	:= .T.

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( "MODEL_CRI", "CRI_VERSAO", xFunGetVer() )
		FwFormCommit( oModel )

	ElseIf nOperation == MODEL_OPERATION_UPDATE .or. nOperation == MODEL_OPERATION_DELETE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CRI->( DBSetOrder( 3 ) )
		If CRI->( MsSeek( xFilial( "CRI" ) + M->CRI_ID + "1" ) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If CRI->CRI_STATUS $ ( "2|3|4" )

				If nOperation == MODEL_OPERATION_DELETE
					lRetorno := .F.	
				Else

					oModelCRI := oModel:GetModel( "MODEL_CRI" )
					oModelCRJ := oModel:GetModel( "MODEL_CRJ" )
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt    := oModelCRI:GetValue( "CRI_VERSAO" )
					cProtocolo := oModelCRI:GetValue( "CRI_PROTUL" )
					cEvento    := oModelCRI:GetValue( "CRI_EVENTO" )
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nI := 1 to Len( oModelCRI:aDataModel[ 1 ] )
						aAdd( aGrava, { oModelCRI:aDataModel[ 1, nI, 1 ], oModelCRI:aDataModel[ 1, nI, 2 ] } )
					Next nI
	
					For nI := 1 to oModel:GetModel( "MODEL_CRJ" ):Length()
						oModel:GetModel( "MODEL_CRJ" ):GoLine( nI )
	
						If !oModel:GetModel( "MODEL_CRJ" ):IsDeleted()
							aAdd( aGravaCRJ, { oModelCRJ:GetValue( "CRJ_CODAGE" ) } )
						EndIf
					Next nI
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FAltRegAnt( "CRI", "2" )
	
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
					For nI := 1 to Len( aGrava )
						oModel:LoadValue( "MODEL_CRI", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
					Next nI
	
					For nI := 1 to Len( aGravaCRJ )
						If nI > 1
							oModel:GetModel( "MODEL_CRJ" ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_CRJ", "CRJ_CODAGE", aGravaCRJ[ nI, 1 ] )
					Next nI
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao que sera gravada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVersao := xFunGetVer()
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oModel:LoadValue( "MODEL_CRI", "CRI_VERSAO", cVersao    )
					oModel:LoadValue( "MODEL_CRI", "CRI_VERANT", cVerAnt    )
					oModel:LoadValue( "MODEL_CRI", "CRI_PROTPN", cProtocolo )
					oModel:LoadValue( "MODEL_CRI", "CRI_PROTUL", ""         )
	
					If nOperation == MODEL_OPERATION_DELETE
						oModel:LoadValue( "MODEL_CRI", "CRI_EVENTO", "E" )
					Else
						If cEvento == "E"
							oModel:LoadValue( "MODEL_CRI", "CRI_EVENTO", "I" )
						Else
							oModel:LoadValue( "MODEL_CRI", "CRI_EVENTO", "A" )
						EndIf
					EndIf
	
					FwFormCommit( oModel )
				
				EndIf
				
			Else
				cChvRegAnt := CRI->(CRI_ID + CRI_VERANT)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If CRI->CRI_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( STR0004, STR0008, { STR0009, STR0010 }, 1 ) == 2 //##Registro Excluído ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
							cChvRegAnt := ""
						EndIf
					Else
						oModel:LoadValue( "MODEL_CRI", "CRI_EVENTO", "A" )
					EndIf
				EndIf

				If !Empty( cChvRegAnt )
					TAFAltStat( "CRI", " " )
					FwFormCommit( oModel )
					If nOperation == MODEL_OPERATION_DELETE
						If CRI->CRI_EVENTO == "A" .or. CRI->CRI_EVENTO == "E"
							TAFRastro( "CRI", 1, cChvRegAnt, .T. )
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
/*/{Protheus.doc} TAF282Xml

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
Function TAF282Xml( cAlias, nRecno, nOpc, lJob, cLayout )

Local cXml    := ""
Local cInfEvt	:= CRI->CRI_VERSAO

Default lJob   	:= .F.
Default cLayout	:= "2365"

C9V->( DBSetOrder( 2 ) )
If C9V->( MsSeek( xFilial("C9V") + CRI->CRI_FUNC + "1" ) )
	CUP->( DBSetOrder( 1 ) )
	If CUP->( MsSeek( xFilial("CUP") + C9V->C9V_ID + C9V->C9V_VERSAO ) )
		cXml := "<ideVinculo>"
		cXml += 	xTafTag( "cpfTrab", C9V->C9V_CPF )
		cXml += 	xTafTag( "nisTrab", C9V->C9V_NIS )
		cXml += 	xTafTag( "matricula", CUP->CUP_MATRIC )
		cXml += "</ideVinculo>"
	EndIf
EndIf

cXml += "<infoCDTTermino>"
cXml += 	xTafTag( "dtFimCondicao", CRI->CRI_DTFIN )
cXml +=		xTafTag( "tpCondicao", Posicione( "CUN", 1, xFilial("CUN") + CRI->CRI_TPCOND, "CUN_CODIGO" ) )

CRJ->( DBSetOrder( 1 ) )
If CRJ->( MsSeek ( xFilial("CRJ") + CRI->CRI_ID + CRI->CRI_VERSAO ) )
	While CRJ->( !Eof() ) .and. xFilial("CRJ") + CRI->(CRI_ID + CRI->CRI_VERSAO) == CRJ->(CRJ_FILIAL + CRJ_ID + CRJ_VERSAO)
		cXml += "<fatoresRisco>"
		cXml +=		xTafTag( "codAgente", Posicione( "C98", 1, xFilial("C98") + CRJ->CRJ_CODAGE, "C98_CODIGO" ) )
		cXml += "</fatoresRisco>"

		CRJ->( DBSkip() )
	EndDo
EndIf

cXml += "</infoCDTTermino>"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml( cXml, "CRI", cLayout, "CDTTermino", cInfEvt )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml( cXml, cLayout )
EndIf

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF282Grv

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
Function TAF282Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd 	:= "|CRI_FILIAL|CRI_ID|CRI_VERSAO|CRI_DTFIN|CRI_VERANT|CRI_PROTPN|CRI_EVENTO|CRI_STATUS|CRI_ATIVO|"
Local cCabec     	:= "/eSocial/evtCDTTermino"
Local cMensagem  	:= ""
Local cInconMsg	:= ""
Local nI         	:= 0
Local nCRJ       	:= 1
Local lRet       	:= .F.
Local aIncons    	:= {}
Local aRules     	:= {}
Local aChave     	:= {}
Local oModel     	:= Nil

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados   	:= {}

Default cLayout	:= ""
Default nOpc    	:= 1
Default cFilEv  	:= ""
Default oXML    	:= Nil

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem := STR0011 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)
	
Else
	oDados := oXML
	
	aAdd( aChave, { "C", "CRI_FUNC"  , FGetIdInt( "cpfTrab"   , "matricula", cCabec + "/ideVinculo/cpfTrab", cCabec + "/ideVinculo/matricula" ), .T. } )
	aAdd( aChave, { "C", "CRI_TPCOND", FGetIdInt( "tpCondicao", ""         , cCabec + "/infoCDTTermino/tpCondicao" )                           , .T. } )
	
	nIndice := 2
	
	Begin Transaction
	
		//Funcao para validar se a operacao desejada pode ser realizada
		If FTafVldOpe( "CRI", nIndice, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA282", cCmpsNoUpd, 1 )
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF282Rul( cCabec )
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5
				oModel:LoadValue( "MODEL_CRI", "CRI_FILIAL", CRI->CRI_FILIAL )
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nI := 1 to Len( aRules )
					oModel:LoadValue( "MODEL_CRI", aRules[ nI, 01 ], FTafGetVal( aRules[ nI, 02 ], aRules[nI, 03], aRules[nI, 04], @aIncons, .F. ) )
				Next nI
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se trata de uma alteracao deleto todas as linhas do Grid³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nOpc == 4
					For nI := 1 to oModel:GetModel( "MODEL_CRJ" ):Length()
						oModel:GetModel( "MODEL_CRJ" ):GoLine( nI )
						oModel:GetModel( "MODEL_CRJ" ):DeleteLine()
					Next nI
				EndIf
	
				While oDados:XPathHasNode( cCabec + "/infoCDTTermino/fatoresRisco[" + cValToChar( nCRJ ) + "]"  )
					If (nCRJ > 1) .or. (nOpc == 4)
						// Necessario atribuir lValid para que permita o Addine
						oModel:GetModel( "MODEL_CRJ" ):lValid := .T.
						oModel:GetModel( "MODEL_CRJ" ):AddLine()
					EndIf
					//Grava as informacoes
					oModel:LoadValue( "MODEL_CRJ", "CRJ_CODAGE", FTafGetVal( FGetIdInt( "codAgente", "", cCabec + "/infoCDTTermino/fatoresRisco[" + cValToChar( nCRJ ) + "]/codAgente"), "C", .T., @aIncons, .F. ) )
	
					nCRJ ++
				EndDo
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
	//³Zerando os arrays e os objetos utilizados no processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize( aRules, 0 )
	aRules := Nil
	
	aSize( aChave, 0 )
	aChave := Nil
	
	oModel := Nil
	
EndIf

Return{ lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF282Rul

Regras para gravacao das informacoes do registro S-2365

@Param
cCabec - Cabecalho do caminho do arquivo XML

@Return
aRull  - Regras para a gravacao das informacoes

@author Leandro Prado
@since 26/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF282Rul( cCabec )

Local aRull	:= {}

aAdd( aRull, { "CRI_FUNC"  , FGetIdInt( "cpfTrab", "matricula", cCabec + "/ideVinculo/cpfTrab", cCabec + "/ideVinculo/matricula" ), "C", .T. } ) //cpfTrab
aAdd( aRull, { "CRI_DTFIN" , cCabec + "/infoCDTTermino/dtFimCondicao"                                                              , "D", .F. } ) //dtFimCondicao
aAdd( aRull, { "CRI_TPCOND", FGetIdInt( "tpCondicao", "", cCabec + "/infoCDTTermino/tpCondicao" )                                 , "C", .T. } ) //tpCondicao

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf282Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Leandro Prado
@since 09/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function Taf282Vld( cAlias, nRecno, nOpc, lJob )

Local aLogErro   	:= {}
Local aDadosUtil 	:= {}
Local aCodAg     	:= {}

Default lJob 		:= .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CRI->( Recno() )

If CRI->CRI_STATUS $ " 1"

	If Empty( CRI->CRI_FUNC )
		aAdd( aLogErro, { "CRI_FUNC", "000295", "CRI", nRecno } ) //STR0295  //Informação obrigatória para geração do arquivo XML
	Else

		C9V->( DBSetOrder( 2 ) )
		If !C9V->( MsSeek( xFilial("C9V") + CRI->CRI_FUNC + "1" ) )
			aAdd( aLogErro, { "CRI_FUNC", "000295", "CRI", nRecno } ) //STR0295  //Informação obrigatória para geração do arquivo XML
		EndIf
	EndIf

	If !Empty( CRI->CRI_DTFIN )
		If Len( DToS( CRI->CRI_DTFIN ) ) < 8
			aAdd( aLogErro, { "CRI_DTFIN", "000004", "CRI", nRecno } ) //STR0004 - "Verifique a data Final do Registro"
		EndIf
	Else
		aAdd( aLogErro, { "CRI_DTFIN", "000004", "CRI", nRecno } ) //STR0004 - "Verifique a data Final do Registro"
	EndIf

	CRJ->( DBSetOrder( 1 ) )
	If CRJ->( MsSeek( xFilial("CRJ") + CRI->CRI_ID + CRI->CRI_VERSAO ) )
		While CRJ->( !Eof() ) .and. xFilial("CRJ") + CRI->(CRI_ID + CRI_VERSAO) == CRJ->(CRJ_FILIAL + CRJ_ID + CRJ_VERSAO)
			If !Empty( CRJ->CRJ_CODAGE )

				C98->( DBSetOrder( 1 ) )
				If C98->( MsSeek( xFilial("C98") + CRJ->CRJ_CODAGE ) )
					aAdd( aCodAg, C98->C98_CODIGO )
				Else
					aAdd( aLogErro, { "CRJ_CODAGE", "000008", "CRI", nRecno } ) //STR0008   //Registro não encontrado na tabela
				EndIf

			EndIf
			CRJ->( DBSkip() )
		EndDo
	EndIf

	aAdd( aDadosUtil, { CRI->CRI_FUNC, CRI->CRI_TPCOND, CRI->CRI_DTFIN, aCodAg } )
	xVldRegra( "CRI", "REGRA_EXISTE_EVENTO_INICIO_CDT", @aLogErro, aDadosUtil, "CRI" )

	//ATUALIZO O STATUS DO REGISTRO
	If Len( aLogErro ) > 0
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		If RecLock( "CRI", .F. )
			CRI->CRI_STATUS := "1"
			CRI->( MsUnlock() )
		EndIf
	Else
		If RecLock( "CRI", .F. )
			CRI->CRI_STATUS := "0"
			CRI->( MsUnlock() )
		EndIf
	EndIf
Else
	aAdd( aLogErro, { "CRI", "000305", "CRI", nRecno } ) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr( aLogErro )
EndIf

Return( aLogErro )