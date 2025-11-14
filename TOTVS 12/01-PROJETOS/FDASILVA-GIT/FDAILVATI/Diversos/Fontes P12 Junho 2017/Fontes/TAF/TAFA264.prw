#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA264.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA264

Cadastro MVC de Condicao Diferenciada de Trabalho

@author Leandro Prado
@since 23/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA264()

Local oBrw := FwMBrowse():New()

oBrw:SetDescription( STR0001 ) //"Condição Diferenciada de Trabalho"
oBrw:SetAlias( "CM9" )
oBrw:SetMenuDef( "TAFA264" )
oBrw:SetFilterDefault( "(CM9_ATIVO == '1')" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1 = Ativo, 2 = Inativo )

oBrw:AddLegend( "CM9_EVENTO == 'I' ", "GREEN" , STR0002 ) //"Registro Incluído"
oBrw:AddLegend( "CM9_EVENTO == 'A' ", "YELLOW", STR0003 ) //"Registro Alterado"
oBrw:AddLegend( "CM9_EVENTO == 'E' ", "RED"   , STR0004 ) //"Registro Excluído"

oBrw:Activate()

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

aAdd( aFuncao, { "" , "TAF264Xml"                      , "1" } )
aAdd( aFuncao, { "" , "Taf264Vld"                      , "2" } )
aAdd( aFuncao, { "" , "xFunHisAlt( 'CM9', 'TAFA264' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.TAFA264' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina := xFunMnuTAF( "TAFA264" , , aFuncao )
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

Local oStruCM9 := FwFormStruct( 1, "CM9" )
Local oStruCMA := FwFormStruct( 1, "CMA" )
Local oStruCMB := FwFormStruct( 1, "CMB" )
Local oModel   := MpFormModel():New( "TAFA264", , , { |oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCM9:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel } )
	oStruCMB:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel } )
EndIf

oModel:AddFields( "MODEL_CM9", /*cOwner*/, oStruCM9 )

oModel:AddGrid( "MODEL_CMA", "MODEL_CM9", oStruCMA )
oModel:GetModel( "MODEL_CMA" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CMA" ):SetUniqueLine( { "CMA_CODAGE" } )

oModel:AddGrid( "MODEL_CMB", "MODEL_CMA", oStruCMB )
oModel:GetModel( "MODEL_CMB" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CMB" ):SetUniqueLine( { "CMB_CAEPI" } )

oModel:SetRelation( "MODEL_CMA", { { "CMA_FILIAL", "xFilial('CMA')" }, { "CMA_ID", "CM9_ID" }, { "CMA_VERSAO", "CM9_VERSAO" } }, CMA->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_CMB", { { "CMB_FILIAL", "xFilial('CMB')" }, { "CMB_ID", "CM9_ID" }, { "CMB_VERSAO", "CM9_VERSAO" }, { "CMB_CODAGE", "CMA_CODAGE" } }, CMB->( IndexKey( 1 ) ) )

oModel:GetModel( "MODEL_CM9" ):SetPrimaryKey( { "CM9_FUNC" }, { "CM9_TPCOND" } )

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

Local oModel    := FWLoadModel("TAFA264")
Local oStruCM9	:= Nil
Local oStruCM9a	:= Nil
Local oStruCMA	:= Nil
Local oStruCMB	:= Nil
Local oView    	:= FWFormView():New()
Local cCmpFil   := ""

oView:SetModel(oModel)

cCmpFil  := "CM9_ID|CM9_VERSAO|CM9_FUNC|CM9_DFUNC|CM9_DTINI|CM9_TPCOND|CM9_DTPCON|CM9_VERANT|CM9_STATUS|CM9_PROTUL|CM9_PROTPN|CM9_EVENTO|CM9_ATIVO|"
oStruCM9 := FwFormStruct( 2, "CM9", { |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Condicao Diferenciada de Trabalho

cCmpFil   := "CM9_MEDPRT|CM9_CNDFUN|CM9_PRZVLD|CM9_PERTRC|CM9_HIGIEN|"
oStruCM9a := FwFormStruct( 2, "CM9", { |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Requisitos EPI

cCmpFil  := "CMA_ID|CMA_VERSAO|CMA_CODAGE|CMA_DCODAG|CMA_INTCON|CMA_TECMED|CMA_UTLEPC|CMA_UTLEPI|"
oStruCMA := FwFormStruct( 2, "CMA", { |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Fatores de Riscos

cCmpFil  := "CMB_ID|CMB_VERSAO|CMB_CODAGE|CMB_CAEPI|"
oStruCMB := FwFormStruct( 2, "CMB", { |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do box Epis (dentro do folder Fatores de Riscos)

oView:AddField( "VIEW_CM9", oStruCM9, "MODEL_CM9" )
oView:EnableTitleView( "VIEW_CM9", STR0001 ) //"Condição Diferenciada de Trabalho"

oView:AddField( "VIEW_CM9a", oStruCM9a, "MODEL_CM9" )
oView:EnableTitleView( "VIEW_CM9a", STR0006 ) //"Requisitos EPI"

oView:AddGrid( "VIEW_CMA", oStruCMA, "MODEL_CMA" )
oView:EnableTitleView( "VIEW_CMA", STR0007 ) //"Fatores de Riscos"

oView:AddGrid( "VIEW_CMB", oStruCMB, "MODEL_CMB" )
oView:EnableTitleView( "VIEW_CMB", STR0011 ) //"EPI(s)"

oView:CreateHorizontalBox( "PAINEL_FOLDER1", 100 )
oView:CreateFolder( "FOLDER1", "PAINEL_FOLDER1" )

oView:AddSheet( "FOLDER1", "ABA01", STR0001 ) //"Condição Diferenciada de Trabalho"
oView:AddSheet( "FOLDER1", "ABA03", STR0006 ) //"Requisitos EPI"
oView:AddSheet( "FOLDER1", "ABA02", STR0007 ) //"Fatores de Riscos"

oView:CreateHorizontalBox( "CM9" , 100, , , "FOLDER1", "ABA01" )
oView:CreateHorizontalBox( "CMA" , 60 , , , "FOLDER1", "ABA02" )
oView:CreateHorizontalBox( "CMB" , 40 , , , "FOLDER1", "ABA02" )
oView:CreateHorizontalBox( "CM9a", 100, , , "FOLDER1", "ABA03" )

oView:SetOwnerView( "VIEW_CM9" , "CM9"  )
oView:SetOwnerView( "VIEW_CM9a", "CM9a" )
oView:SetOwnerView( "VIEW_CMA" , "CMA"  )
oView:SetOwnerView( "VIEW_CMB" , "CMB"  )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr( @oStruCM9, "CM9" )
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
Local nJ         := 0
Local lNewLine	 := .F.
Local aGrava     := {}
Local aGravaCMA  := {}
Local aGravaCMB  := {}
Local oModelCM9  := Nil
Local oModelCMA  := Nil
Local oModelCMB  := Nil
Local lRetorno	:= .T.

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( "MODEL_CM9", "CM9_VERSAO", xFunGetVer() )
		FwFormCommit( oModel )

	ElseIf nOperation == MODEL_OPERATION_UPDATE .or. nOperation == MODEL_OPERATION_DELETE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CM9->( DBSetOrder( 3 ) )
		If CM9->( MsSeek( xFilial( "CM9" ) + M->CM9_ID + "1" ) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If CM9->CM9_STATUS $ ( "2|3|4" )

				If nOperation == MODEL_OPERATION_DELETE
					lRetorno := .F.	
				Else

					oModelCM9 := oModel:GetModel( "MODEL_CM9" )
					oModelCMA := oModel:GetModel( "MODEL_CMA" )
					oModelCMB := oModel:GetModel( "MODEL_CMB" )
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt    := oModelCM9:GetValue( "CM9_VERSAO" )
					cProtocolo := oModelCM9:GetValue( "CM9_PROTUL" )
					cEvento    := oModelCM9:GetValue( "CM9_EVENTO" )
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nI := 1 to Len( oModelCM9:aDataModel[ 1 ] )
						aAdd( aGrava, { oModelCM9:aDataModel[ 1, nI, 1 ], oModelCM9:aDataModel[ 1, nI, 2 ] } )
					Next
	
					For nI := 1 to oModel:GetModel( "MODEL_CMA" ):Length()
						oModel:GetModel( "MODEL_CMA" ):GoLine( nI )
	
						If !oModel:GetModel( "MODEL_CMA" ):IsDeleted()
							aAdd( aGravaCMA, { oModelCMA:GetValue( "CMA_CODAGE" ),;
												oModelCMA:GetValue( "CMA_INTCON" ),;
												oModelCMA:GetValue( "CMA_TECMED" ),;
												oModelCMA:GetValue( "CMA_UTLEPC" ),;
												oModelCMA:GetValue( "CMA_UTLEPI" ) } )
						EndIf
	
						For nJ := 1 to oModel:GetModel( "MODEL_CMB" ):Length()
							oModel:GetModel( "MODEL_CMB" ):GoLine( nJ )
	
							If !oModel:GetModel( "MODEL_CMB" ):IsDeleted()
								aAdd( aGravaCMB, { oModelCMA:GetValue( "CMA_CODAGE" ),; //Pego o CMA_CODAGE para poder ter o controle de quem o registro é filho.
													oModelCMB:GetValue( "CMB_CAEPI" ) } )
							EndIf
						Next nJ
	
					Next nI
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FAltRegAnt( "CM9", "2" )
	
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
						oModel:LoadValue( "MODEL_CM9", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
					Next nI
	
					For nI := 1 to Len( aGravaCMA )
						If nI > 1
							oModel:GetModel( "MODEL_CMA" ):lValid := .T.
							oModel:GetModel( 'MODEL_CMA' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_CMA", "CMA_CODAGE", aGravaCMA[ nI, 1 ] )
						oModel:LoadValue( "MODEL_CMA", "CMA_INTCON", aGravaCMA[ nI, 2 ] )
						oModel:LoadValue( "MODEL_CMA", "CMA_TECMED", aGravaCMA[ nI, 3 ] )
						oModel:LoadValue( "MODEL_CMA", "CMA_UTLEPC", aGravaCMA[ nI, 4 ] )
						oModel:LoadValue( "MODEL_CMA", "CMA_UTLEPI", aGravaCMA[ nI, 5 ] )
	
						lNewLine := .F.
						For nJ := 1 to Len( aGravaCMB )
							If aGravaCMB[ nJ, 1 ] == aGravaCMA[ nI, 1 ]
								If lNewLine
									oModel:GetModel( "MODEL_CMB" ):lValid := .T.
									oModel:GetModel( 'MODEL_CMB' ):AddLine()
								EndIf
								lNewLine := .T.
								oModel:LoadValue( "MODEL_CMB", "CMB_CAEPI", aGravaCMB[ nJ, 2 ] )
							EndIf
						Next nJ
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
					oModel:LoadValue( "MODEL_CM9", "CM9_VERSAO", cVersao    )
					oModel:LoadValue( "MODEL_CM9", "CM9_VERANT", cVerAnt    )
					oModel:LoadValue( "MODEL_CM9", "CM9_PROTPN", cProtocolo )
					oModel:LoadValue( "MODEL_CM9", "CM9_PROTUL", ""         )
	
					If nOperation == MODEL_OPERATION_DELETE
						oModel:LoadValue( "MODEL_CM9", "CM9_EVENTO", "E" )
					Else
						If cEvento == "E"
							oModel:LoadValue( "MODEL_CM9", "CM9_EVENTO", "I" )
						Else
							oModel:LoadValue( "MODEL_CM9", "CM9_EVENTO", "A" )
						EndIf
					EndIf
	
					FwFormCommit( oModel )
				EndIf
			Else
				cChvRegAnt := CM9->(CM9_ID + CM9_VERANT)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If CM9->CM9_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( STR0004, STR0008, { STR0009, STR0010 }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
							cChvRegAnt := ""
						EndIf
					Else
						oModel:LoadValue( "MODEL_CM9", "CM9_EVENTO", "A" )
					EndIf
				EndIf

				If !Empty( cChvRegAnt )
					TAFAltStat( "CM9", " " )
					FwFormCommit( oModel )
					If nOperation == MODEL_OPERATION_DELETE
						If CM9->CM9_EVENTO == "A" .or. CM9->CM9_EVENTO == "E"
							TAFRastro( "CM9", 1, cChvRegAnt, .T. )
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
/*/{Protheus.doc} TAF264Xml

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
Function TAF264Xml( cAlias, nRecno, nOpc, lJob, cLayout )

Local cXml    := ""
Local cInfEvt := CM9->CM9_VERSAO

Default lJob    := .F.
Default cLayout := "2360"

C9V->( DBSetOrder( 2 ) )
If C9V->( MsSeek( xFilial("C9V") + CM9->CM9_FUNC + "1" ) )

	CUP->( DBSetOrder( 1 ) )
	If CUP->( MsSeek( xFilial("CUP") + C9V->C9V_ID + C9V->C9V_VERSAO ) )

		cXml := "<ideVinculo>"
		cXml += 	xTafTag( "cpfTrab", C9V->C9V_CPF )
		cXml += 	xTafTag( "nisTrab", C9V->C9V_NIS )
		cXml += 	xTafTag( "matricula", CUP->CUP_MATRIC )
		cXml += "</ideVinculo>"
	EndIf

EndIf

cXml += "<infoCDTInicio>"
cXml +=		xTafTag( "dtIniCondicao", CM9->CM9_DTINI )
cXml +=		xTafTag( "tpCondicao", Posicione( "CUN", 1, xFilial("CUN") + CM9->CM9_TPCOND, "CUN_CODIGO" ) )

CMA->( DBSetOrder( 1 ) )
If CMA->( MsSeek( xFilial("CMA") + CM9->CM9_ID + CM9->CM9_VERSAO ) )
	While CMA->( !Eof() ) .and. xFilial("CMA") + CM9->(CM9_ID + CM9_VERSAO) == CMA->(CMA_FILIAL + CMA_ID + CMA_VERSAO)
		cXml += "<fatoresRisco>"
		cXml +=		xTafTag( "codAgente",Posicione( "C98", 1, xFilial("C98") + CMA->CMA_CODAGE, "C98_CODIGO" ) )
		cXml +=		xTafTag( "intensidConcentracao", CMA->CMA_INTCON )
		cXml +=		xTafTag( "tecMedicao", CMA->CMA_TECMED )
		cXml +=		xTafTag( "utilizacaoEPC", CMA->CMA_UTLEPC )
		cXml +=		xTafTag( "utilizacaoEPI", CMA->CMA_UTLEPI )

		CMB->( DBSetOrder( 1 ) )
		If CMB->( MsSeek ( xFilial("CMB") + CMA->CMA_ID + CMA->CMA_VERSAO + CMA->CMA_CODAGE ) )
			While CMB->( !Eof() ) .and. xFilial("CMB") + CMA->(CMA_ID + CMA_VERSAO + CMA_CODAGE) == CMB->(CMB_FILIAL + CMB_ID + CMB_VERSAO + CMB_CODAGE)
				cXml += "<epi>"
				cXml +=		xTafTag( "caEPI", CMB->CMB_CAEPI )
				cXml +=	"</epi>"
				CMB->( DBSkip() )
			EndDo
		EndIf

		cXml += "</fatoresRisco>"

		CMA->( DBSkip() )
	EndDo
EndIf

cXml +=	"<requisitosEPI>"
cXml +=		xTafTag( "medProtecao", xFunTrcSN( CM9->CM9_MEDPRT, 1 ) )
cXml +=		xTafTag( "condFuncionamento", xFunTrcSN( CM9->CM9_CNDFUN, 1 ) )
cXml +=		xTafTag( "prazoValidade", xFunTrcSN( CM9->CM9_PRZVLD, 1 ) )
cXml +=		xTafTag( "periodicTroca", xFunTrcSN( CM9->CM9_PERTRC, 1 ) )
cXml +=		xTafTag( "higienizacao", xFunTrcSN( CM9->CM9_HIGIEN, 1 ) )
cXml +=	"</requisitosEPI>"

cXml += "</infoCDTInicio>"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml( cXml, "CM9", cLayout, "CDTInicio", cInfEvt )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml( cXml, cLayout )
EndIf

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF264Grv

Funcao de gravacao para atender o registro S-2360/2365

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
Function TAF264Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd := "|CM9_FILIAL|CM9_ID|CM9_VERSAO|CM9_DTINI|CM9_VERANT|CM9_PROTPN|CM9_EVENTO|CM9_STATUS|CM9_ATIVO|"
Local cCabec     := "/eSocial/evtCDTInicio"
Local nCMA       := 0
Local nCMB       := 0
Local nI         := 0
Local nJ         := 0
Local lRet       := .F.
Local aIncons    := {}
Local aRules     := {}
Local aChave     := {}
Local oModel     := Nil

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados    := {}

Default cLayout	:= ""
Default cFilEv 	:= ""
Default nOpc    := 1
Default oXML    := Nil

oDados := oXML

aAdd( aChave, { "C", "CM9_FUNC"  , FGetIdInt( "cpfTrab"   , "matricula", cCabec + "/ideVinculo/cpfTrab" )      , .T. } )
aAdd( aChave, { "C", "CM9_TPCOND", FGetIdInt( "tpCondicao", ""         , cCabec + "/infoCDTInicio/tpCondicao" ), .T. } )

nIndice := 2

Begin Transaction

	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( "CM9", nIndice, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA264", cCmpsNoUpd, 1 )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrego array com os campos De/Para de gravacao das informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRules := TAF264Rul( cCabec )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5
			oModel:LoadValue( "MODEL_CM9", "CM9_FILIAL", CM9->CM9_FILIAL )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nI := 1 to Len( aRules )
				oModel:LoadValue( "MODEL_CM9", aRules[ nI, 01 ], FTafGetVal( aRules[ nI, 02 ], aRules[ nI, 03 ], aRules[ nI, 04 ], @aIncons, .F. ) )
			Next nI

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se trata de uma alteracao deleto todas as linhas do Grid³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc == 4
				For nJ := 1 to oModel:GetModel( "MODEL_CMA" ):Length()
					oModel:GetModel( "MODEL_CMA" ):GoLine( nJ )
					oModel:GetModel( "MODEL_CMA" ):DeleteLine()
				Next nJ
			EndIf

			/* Esse layout, possui registros 'filhos'(fatoresRisco) e 'netos'(epi). Então faço o controle para salvar
			a quantidade de nós que estiverem no xml para os 'filhos' e seus respectivos 'netos'.*/
			//CMA
			nCMA := 1
			While oDados:XPathHasNode( cCabec + "/infoCDTInicio/fatoresRisco[" + cValToChar(nCMA) + "]"  )
				If (nCMA > 1) .or. (nOpc == 4)
					//Necessario atribuir lValid para que permita o AddLine
					oModel:GetModel( "MODEL_CMA" ):lValid := .T.
					oModel:GetModel( "MODEL_CMA" ):AddLine()
				EndIf

				//Começa a salvar as informações;
				oModel:LoadValue( "MODEL_CMA", "CMA_CODAGE", FTafGetVal( FGetIdInt( "codAgente", "",cCabec + "/infoCDTInicio/fatoresRisco[" + cValToChar(nCMA) + "]/codAgente" ), "C", .T., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CMA", "CMA_INTCON", FTafGetVal( cCabec + "/infoCDTInicio/fatoresRisco[" + cValToChar(nCMA) + "]/intensidConcentracao"                   , "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CMA", "CMA_TECMED", FTafGetVal( cCabec + "/infoCDTInicio/fatoresRisco[" + cValToChar(nCMA) + "]/tecMedicao"                             , "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CMA", "CMA_UTLEPC", FTafGetVal( cCabec + "/infoCDTInicio/fatoresRisco[" + cValToChar(nCMA) + "]/utilizacaoEPC"                          , "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CMA", "CMA_UTLEPI", FTafGetVal( cCabec + "/infoCDTInicio/fatoresRisco[" + cValToChar(nCMA) + "]/utilizacaoEPI"                          , "C", .F., @aIncons, .F. ) )

				//CMB
				If nOpc == 4
					For nJ := 1 to oModel:GetModel( "MODEL_CMB" ):Length()
						oModel:GetModel( "MODEL_CMB" ):GoLine( nJ )
						oModel:GetModel( "MODEL_CMB" ):DeleteLine()
					Next nJ
				EndIf

				nCMB := 1
				While oDados:XPathHasNode( cCabec + "/infoCDTInicio/fatoresRisco[" + cValToChar(nCMA) + "]/epi[" + cValToChar(nCMB) + "]"  )
					If (nCMB > 1) .Or. (nOpc == 4)
						oModel:GetModel( "MODEL_CMB" ):lValid := .T.
						oModel:GetModel( "MODEL_CMB" ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_CMB", "CMB_CAEPI", FTafGetVal( cCabec + "/infoCDTInicio/fatoresRisco[" + cValToChar(nCMA) + "]/epi[" + cValToChar(nCMB) + "]/caEPI", "C", .F., @aIncons, .F. ) )
					nCMB ++
				EndDo

				nCMA ++
			EndDo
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
aRules := Nil

aSize( aChave, 0 )
aChave := Nil

oModel := Nil

Return{ lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF264Rul

Regras para gravacao das informacoes do registro S-2360/2365

@Param
cCabec - Cabecalho do caminho do arquivo XML

@Return
aRull  - Regras para a gravacao das informacoes

@author Leandro Prado
@since 26/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF264Rul( cCabec )

Local aRull	:= {}

//Campos da tabela CM9
aAdd( aRull, { "CM9_FUNC"  , FGetIdInt( "cpfTrab", "matricula", cCabec + "/ideVinculo/cpfTrab" )                , "C", .T. } ) //cpfTrab
aAdd( aRull, { "CM9_DTINI" , cCabec + "/infoCDTInicio/dtIniCondicao"                                             , "D", .F. } ) //dtIniCondicao
aAdd( aRull, { "CM9_TPCOND", FGetIdInt( "tpCondicao", "", cCabec + "/infoCDTInicio/tpCondicao" )                , "C", .T. } ) //tpCondicao
aAdd( aRull, { "CM9_MEDPRT", xFunTrcSN(TAFExisTag(cCabec + "/infoCDTInicio/requisitosEPI/medProtecao"      ), 2), "C", .T. } ) //medProtecao
aAdd( aRull, { "CM9_CNDFUN", xFunTrcSN(TAFExisTag(cCabec + "/infoCDTInicio/requisitosEPI/condFuncionamento"), 2), "C", .T. } ) //condFuncionamento
aAdd( aRull, { "CM9_PRZVLD", xFunTrcSN(TAFExisTag(cCabec + "/infoCDTInicio/requisitosEPI/prazoValidade"    ), 2), "C", .T. } ) //prazoValidade
aAdd( aRull, { "CM9_PERTRC", xFunTrcSN(TAFExisTag(cCabec + "/infoCDTInicio/requisitosEPI/periodicTroca"    ), 2), "C", .T. } ) //periodicTroca
aAdd( aRull, { "CM9_HIGIEN", xFunTrcSN(TAFExisTag(cCabec + "/infoCDTInicio/requisitosEPI/higienizacao"     ), 2), "C", .T. } ) //higienizacao

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf264Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Leandro Prado
@since 09/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function Taf264Vld( cAlias, nRecno, nOpc, lJob )

Local aLogErro   := {}

Default lJob := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CM9->( Recno() )

If CM9->CM9_STATUS $ " 1"

	If Empty( CM9->CM9_FUNC )
		aAdd( aLogErro, { "CM9_FUNC", "000295", "CM9", nRecno } ) //STR0295  //Informação obrigatória para geração do arquivo XML
	Else

		xVldRegra( "C1E", "REGRA_EXISTE_INFO_EMPREGADOR"   , @aLogErro, { { CM9->CM9_DTINI , CM9->CM9_DTINI , CM9->CM9_FILIAL } }, "CM9" )
		xVldRegra( "CM9", "REGRA_EXISTE_VINCULO"           , @aLogErro, { { CM9->CM9_FUNC  , CM9->CM9_DTINI } }, "CM9" )
		xVldRegra( "CM9", "REGRA_VINCULO_ATIVO_NA_DTEVENTO", @aLogErro, { { CM9->CM9_FUNC  , CM9->CM9_DTINI } }, "CM9" )
		xVldRegra( "CM9", "REGRA_RETIFICA_MESMO_VINCULO"   , @aLogErro, { { CM9->CM9_EVENTO, CM9->CM9_FUNC, CM9->CM9_ID, CM9->CM9_VERANT } }, "CM9" )

		//A regra "REGRA_EVENTO_EXT_SEM_IMPACTO_FOPAG" nao foi desenvolvida pois ela se trata apenas de um
		//alerta de que as acoes no evento apos o fechamento da folha, nao terao impacto na propria folha.
		//xVldRegra( "CM9", "REGRA_EVENTO_EXT_SEM_IMPACTO_FOPAG", aLogErro, {} )

		xVldRegra( "CM9", "REGRA_EXISTE_CAT_OBITO_ANTERIOR", @aLogErro, { { CM9->CM9_FUNC, CM9->CM9_DTINI } }, "CM9" )

		//A regra "REGRA_EXCLUI_EVENTO_CDT_INICIO" nao foi desenvolvida pois sempre que um evento
		//de termino tiver sua transmissao valida, o respectivo evento de inicio sera inativado. 
		//xVldRegra( "CM9", "REGRA_EXCLUI_EVENTO_CDT_INICIO", aLogErro, {} )

		//A regra "REGRA_DUPLICIDADE_EVENTO_CDT" nao foi desenvolvida pois nunca teremos dois motivos de 
		//condicao diferenciada de trabalho por vinculo, ja que a mesma e a chave da aplicacao do evento.
		//xVldRegra( "CM9", "REGRA_DUPLICIDADE_EVENTO_CDT", aLogErro, {} )

		C9V->( DBSetOrder( 2 ) )
		If C9V->( MsSeek( xFilial("C9V") + CM9->CM9_FUNC + "1" ) )
			CUP->( DBSetOrder( 1 ) )
			If CUP->( MsSeek( xFilial("CUP") + C9V->C9V_ID + C9V->C9V_VERSAO ) )
				If DToS( CM9->CM9_DTINI ) < DToS( CUP->CUP_DTADMI )
					aAdd( aLogErro, { "CM9_DTINI", "000003", "CM9", nRecno } ) //STR0003 - "Verifique a data Inicial do Registro"
				EndIf
			Else
				aAdd( aLogErro, { "CM9_FUNC", "000295", "CM9", nRecno } ) //STR0295  //Informação obrigatória para geração do arquivo XML
			EndIf
		EndIf
	EndIf

	If Empty( DToS( CM9->CM9_DTINI ) )
		aAdd( aLogErro, { "CM9_DTINI", "000003", "CM9", nRecno } ) //STR0003 - "Verifique a data Inicial do Registro"
	EndIf

	CMA->( DBSetOrder( 1 ) )
	If CMA->( MsSeek( xFilial( "CMA" ) + CM9->CM9_ID + CM9->CM9_VERSAO ) )
		While CMA->( !Eof() ) .and. ( CM9->CM9_ID + CM9->CM9_VERSAO == CMA->CMA_ID + CMA->CMA_VERSAO )
			If !Empty( CMA->CMA_CODAGE )

				C98->( DBSetOrder( 1 ) )
				If !C98->( MsSeek( xFilial( "C98" ) + CMA->CMA_CODAGE ) )
					aAdd( aLogErro, { "CMA_CODAGE", "000008", "CM9", nRecno } ) //STR0008   //Registro não encontrado na tabela
				EndIf

				If !( CMA->CMA_UTLEPC $ "012" )
					aAdd( aLogErro, { "CMA_UTLEPC", "000006", "CM9", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
				EndIf

				If !( CMA->CMA_UTLEPI $ "012" )
					aAdd( aLogErro,{ "CMA_UTLEPI", "000006", "CM9", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
				EndIf

				If CMA->CMA_UTLEPI $ "12"

					CMB->( DBSetOrder( 1 ) )
					If CMB->( MsSeek( xFilial( "CMB" ) + CMA->CMA_ID + CMA->CMA_VERSAO + CMA->CMA_CODAGE ) )
						While CMB->( !Eof() ) .and. ( CMA->CMA_ID + CMA->CMA_VERSAO + CMA->CMA_CODAGE == CMB->CMB_ID + CMB->CMB_VERSAO + CMB->CMB_CODAGE )
							If Empty( CMB->CMB_CAEPI )
								aAdd( aLogErro, { "CMB_CAEPI", "000006", "CM9", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
							EndIf
							CMB->( DBSkip() )
						EndDo
					EndIf

					If !( CM9->CM9_MEDPRT $ "12" )
						aAdd( aLogErro, { "CM9_MEDPRT", "000006", "CM9", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
					EndIf

					If !( CM9->CM9_CNDFUN $ "12" )
						aAdd( aLogErro, { "CM9_CNDFUN", "000006", "CM9", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
					EndIf

					If !( CM9->CM9_PRZVLD $ "12" )
						aAdd( aLogErro, { "CM9_PRZVLD", "000006", "CM9", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
					EndIf

					If !( CM9->CM9_PERTRC $ "12" )
						aAdd( aLogErro, { "CM9_PERTRC", "000006", "CM9", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
					EndIf

					If !( CM9->CM9_HIGIEN $ "12" )
						aAdd( aLogErro, { "CM9_MEDPRT", "000006", "CM9", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
					EndIf

				EndIf
			EndIf
			CMA->( DBSkip() )
		EndDo
	EndIf

	//ATUALIZO O STATUS DO REGISTRO
	If Len( aLogErro ) > 0
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		If RecLock( "CM9", .F. )
				CM9->CM9_STATUS := "1"
			CM9->( MsUnlock() )
		EndIf
	Else
		If RecLock( "CM9", .F. )
				CM9->CM9_STATUS := "0"
			CM9->( MsUnlock() )
		EndIf
	EndIf

Else
	aAdd( aLogErro, { "CM9", "000305", "CM9", nRecno } ) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr( aLogErro )
EndIf

Return( aLogErro )