#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TAFA266.CH"


//----------------------------------------------------------------------
/*/{Protheus.doc} TAFA266

Cadastro MVC de Desligamento

@author Felipe C. Seolin
@since 16/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA266()

Local oBrw := FwMBrowse():New()

oBrw:SetDescription(STR0001) //"Desligamento"
oBrw:SetAlias("CMD")
oBrw:SetMenuDef("TAFA266")
oBrw:SetFilterDefault( "CMD_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos (1 = Ativo, 2 = Inativo)
oBrw:AddLegend( "CMD_EVENTO == 'I' ", "GREEN" , STR0002 ) //"Registro Incluído"
oBrw:AddLegend( "CMD_EVENTO == 'A' ", "YELLOW", STR0003 ) //"Registro Alterado"
oBrw:AddLegend( "CMD_EVENTO == 'E' ", "RED"   , STR0004 ) //"Registro Excluído"

oBrw:Activate()

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Felipe C. Seolin
@since 16/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "" , "TAF266Xml" , "1" }, { "" , "TAF266Vld" , "2" }, { "" , "xFunHisAlt( 'CMD' , 'TAFA266' )", "3" } }

Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.TAFA266' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA266" , , aFuncao)
EndIf

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Felipe C. Seolin
@since 16/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruCMD := FwFormStruct(1,"CMD")
Local oStruCME := FwFormStruct(1,"CME")
Local oModel   := MpFormModel():New("TAFA266",,,{|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCMD:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields("MODEL_CMD",/*cOwner*/,oStruCMD)

oModel:AddGrid("MODEL_CME","MODEL_CMD",oStruCME)
oModel:GetModel("MODEL_CME"):SetOptional(.T.)
oModel:GetModel("MODEL_CME"):SetUniqueLine({"CME_CODRUB"})

oModel:SetRelation("MODEL_CME",{ {"CME_FILIAL","xFilial('CME')"}, {"CME_ID","CMD_ID"}, {"CME_VERSAO","CMD_VERSAO"} },CME->(IndexKey(1)) )

oModel:GetModel("MODEL_CMD"):SetPrimaryKey({"CMD_FUNC","CMD_MOTDES","CMD_DTDESL","CMD_INDPAG"})

Return(oModel)

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Felipe C. Seolin
@since 16/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local oModel    := FWLoadModel("TAFA266")
Local oStruCMDa := Nil
Local oStruCMDb := Nil
Local oStruCME  := FWFormStruct(2,"CME")
Local oView     := FWFormView():New()
Local cCmpFil   := ""

oView:SetModel(oModel)

cCmpFil := "CMD_ID|CMD_VERSAO|CMD_FUNC|CMD_DFUNC|CMD_MOTDES|CMD_DMOTDE|CMD_DTDESL|CMD_INDPAG|CMD_TERAPI|CMD_NRATES|CMD_NRPROC|CMD_FGTSME|CMD_CNPJSU|CMD_OBSERV|CMD_CODASO|"
oStruCMDa := FwFormStruct(2,"CMD",{|x| AllTrim(x) + "|" $ cCmpFil } ) //Campos do folder Informacoes Desligamento

cCmpFil := "CMD_BCCP|CMD_BCIRRF|CMD_BCFGTS|CMD_BCVERB|CMD_DESCCP|CMD_VLPROV|CMD_VLDESC|CMD_VLLIQU|CMD_GRAUEX|CMD_DGRAUE|"
oStruCMDb := FwFormStruct(2,"CMD",{|x| AllTrim(x) + "|" $ cCmpFil } ) //Campos do folder Verbas Rescisorias

oView:AddField("VIEW_CMDa",oStruCMDa,"MODEL_CMD")
oView:AddField("VIEW_CMDb",oStruCMDb,"MODEL_CMD")

oView:AddGrid("VIEW_CME",oStruCME,"MODEL_CME")
oView:EnableTitleView("VIEW_CME",STR0006) //"Itens Remuneração"

oView:CreateHorizontalBox("PAINEL_GERAL",100)

oView:CreateFolder("FOLDER_GERAL","PAINEL_GERAL")

oView:AddSheet("FOLDER_GERAL","ABA01",STR0007) //"Informações Desligamento"
oView:CreateHorizontalBox("CMDa",100,,,"FOLDER_GERAL","ABA01")

oView:AddSheet("FOLDER_GERAL","ABA02",STR0008) //"Rescisão"

	oView:CreateHorizontalBox("PAINEL_FOLDER2",100,,,"FOLDER_GERAL","ABA02")
	oView:CreateFolder("FOLDER2","PAINEL_FOLDER2")

	oView:AddSheet("FOLDER2","ABA01",STR0009) //"Verbas Rescisórias"
	oView:CreateHorizontalBox("CMDb",35,,,"FOLDER2","ABA01")
	oView:CreateHorizontalBox("CME",65,,,"FOLDER2","ABA01")

oView:SetOwnerView("VIEW_CMDa","CMDa")
oView:SetOwnerView("VIEW_CMDb","CMDb")
oView:SetOwnerView("VIEW_CME","CME")

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCMDa,"CMD")
EndIf

Return(oView)

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param oModel -> Modelo de dados

@Return .T.

@Author Felipe C. Seolin
@Since 29/10/2013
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
Local nI         := 0

Local aGrava     := {}
Local aGravaCME  := {}

Local oModelCMD  := Nil
Local oModelCME  := Nil

Local lRetorno	:= .T.

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( "MODEL_CMD", "CMD_VERSAO", xFunGetVer() )
		FwFormCommit( oModel )

	ElseIf nOperation == MODEL_OPERATION_UPDATE .or. nOperation == MODEL_OPERATION_DELETE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CMD->( DbSetOrder( 3 ) )
	    If CMD->( MsSeek( xFilial( 'CMD' ) + M->CMD_ID + '1' ) )
	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CMD->CMD_STATUS $ ( "2|3|4" )
	
				If nOperation == MODEL_OPERATION_DELETE
					lRetorno := .F.	
				Else
	
					oModelCMD := oModel:GetModel( "MODEL_CMD" )
					oModelCME := oModel:GetModel( "MODEL_CME" )
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt    := oModelCMD:GetValue( "CMD_VERSAO" )
					cProtocolo := oModelCMD:GetValue( "CMD_PROTUL" )
					cEvento	   := oModelCMD:GetValue( "CMD_EVENTO" )
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nI := 1 to Len( oModelCMD:aDataModel[ 1 ] )
						aAdd( aGrava, { oModelCMD:aDataModel[ 1, nI, 1 ], oModelCMD:aDataModel[ 1, nI, 2 ] } )
					Next nI
	
					For nI := 1 to oModel:GetModel( "MODEL_CME" ):Length()
						oModel:GetModel( "MODEL_CME" ):GoLine(nI)
	
						If !oModel:GetModel( "MODEL_CME" ):IsDeleted()
							aAdd(aGravaCME,{oModelCME:GetValue("CME_CODRUB"),;
							                oModelCME:GetValue("CME_QTDRUB"),;
							                oModelCME:GetValue("CME_VLRUNI"),;
							                oModelCME:GetValue("CME_VLRRUB")})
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
					FAltRegAnt( "CMD", "2" )
	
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
						oModel:LoadValue( "MODEL_CMD", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
					Next nI
		
					For nI := 1 to Len( aGravaCME )
	
						If nI > 1
							oModel:GetModel( "MODEL_CME" ):AddLine()
						EndIf
	
						oModel:LoadValue( "MODEL_CME", "CME_CODRUB", aGravaCME[nI][1] )
						oModel:LoadValue( "MODEL_CME", "CME_QTDRUB", aGravaCME[nI][2] )
						oModel:LoadValue( "MODEL_CME", "CME_VLRUNI", aGravaCME[nI][3] )
						oModel:LoadValue( "MODEL_CME", "CME_VLRRUB", aGravaCME[nI][4] )
	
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
					oModel:LoadValue( "MODEL_CMD", "CMD_VERSAO", cVersao )
					oModel:LoadValue( "MODEL_CMD", "CMD_VERANT", cVerAnt )
					oModel:LoadValue( "MODEL_CMD", "CMD_PROTPN", cProtocolo )
					oModel:LoadValue( "MODEL_CMD", "CMD_PROTUL", "" )
	
					If cEvento == "E"
						oModel:LoadValue( "MODEL_CMD", "CMD_EVENTO", "I" )
					Else
						oModel:LoadValue( "MODEL_CMD", "CMD_EVENTO", "A" )
					EndIf
	
					FwFormCommit( oModel )
	
				EndIf
	
			Else
				cChvRegAnt := CMD->(CMD_ID + CMD_VERANT)
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If CMD->CMD_EVENTO == "E"
	                If nOperation == MODEL_OPERATION_DELETE
	                	If Aviso( STR0004, STR0014, { STR0015, STR0016 }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
	                		cChvRegAnt := ""
	                	EndIf
		            Else
	                	oModel:LoadValue( "MODEL_CMD", "CMD_EVENTO", "A" )
	                EndIf
				EndIf
	
				If !Empty( cChvRegAnt )
					TAFAltStat( "CMD", " " )
					FwFormCommit( oModel )
					If nOperation == MODEL_OPERATION_DELETE
						If CMD->CMD_EVENTO == "A" .or. CMD->CMD_EVENTO == "E"
							TAFRastro( "CMD", 1, cChvRegAnt, .T. )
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
/*/{Protheus.doc} TAF266Rul

Regras para gravacao das informacoes do registro S-2800 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin
@since 29/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF266Rul()

Local aRull := {}
Local cCabec := "/eSocial/evtDesligamento/"
Local cIdFunc := ""
Local cIdMotDes := ""

cIdFunc := FGetIdInt( "cpfTrab", "matricula", cCabec + "ideVinculo/cpfTrab", cCabec + "ideVinculo/matricula" )
cIdMotDes := FGetIdInt( "motivoDesligamento" , "", cCabec + "infoDesligamento/motivoDesligamento" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aRull, {"CMD_FUNC"  , cIdFunc                                                                               , "C", .T.} )
aAdd( aRull, {"CMD_MOTDES", cIdMotDes                                                                             , "C", .T.} )
aAdd( aRull, {"CMD_DTDESL", cCabec + "infoDesligamento/dtDesligamento"                                            , "D", .F.} )
aAdd( aRull, {"CMD_INDPAG", xFunTrcSN( TAFExisTag( cCabec + "infoDesligamento/indPagtoAPI" ) ,2)                  , "C", .T.} )
aAdd( aRull, {"CMD_TERAPI", cCabec + "infoDesligamento/dtTerminoAPI"                                              , "D", .F.} )
aAdd( aRull, {"CMD_NRATES", cCabec + "infoDesligamento/nrAtestadoObito"                                           , "C", .F.} )
aAdd( aRull, {"CMD_NRPROC", cCabec + "infoDesligamento/nrProcTrabalhista"                                         , "C", .F.} )
aAdd( aRull, {"CMD_FGTSME", cCabec + "infoDesligamento/bcFgtsMesAnt"                                              , "N", .F.} )
aAdd( aRull, {"CMD_OBSERV", cCabec + "infoDesligamento/observacao"                                                , "M", .F.} )

aAdd( aRull, {"CMD_CNPJSU", cCabec + "infoDesligamento/sucessaoVinculo/cnpjSucessora", "C", .F.} )

aAdd( aRull, {"CMD_BCCP"  , cCabec + "infoDesligamento/verbasRescisorias/bcCP"               , "N", .F.} )
aAdd( aRull, {"CMD_BCIRRF", cCabec + "infoDesligamento/verbasRescisorias/bcIRRF"             , "N", .F.} )
aAdd( aRull, {"CMD_BCFGTS", cCabec + "infoDesligamento/verbasRescisorias/bcFGTS"             , "N", .F.} )
aAdd( aRull, {"CMD_BCVERB", cCabec + "infoDesligamento/verbasRescisorias/bcFGTSVerbasIndeniz", "N", .F.} )
aAdd( aRull, {"CMD_DESCCP", cCabec + "infoDesligamento/verbasRescisorias/descCP"             , "N", .F.} )
aAdd( aRull, {"CMD_VLPROV", cCabec + "infoDesligamento/verbasRescisorias/vlrProventos"       , "N", .F.} )
aAdd( aRull, {"CMD_VLDESC", cCabec + "infoDesligamento/verbasRescisorias/vlrDescontos"       , "N", .F.} )
aAdd( aRull, {"CMD_VLLIQU", cCabec + "infoDesligamento/verbasRescisorias/vlrLiquido"         , "N", .F.} )

aAdd( aRull, {"CMD_GRAUEX", FGetIdInt( "grauExp", "", cCabec + "infoDesligamento/verbasRescisorias/infoAgenteNocivo/grauExp" ), "C", .T.} )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF266Grv    

Funcao de gravacao para atender o registro S-2800

@Param:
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

@author Felipe C. Seolin
@since 29/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF266Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd := "|CMD_FILIAL|CMD_ID|CMD_VERSAO|CMD_VERANT|CMD_PROTUL|CMD_PROTPN|CMD_EVENTO|CMD_STATUS|CMD_ATIVO|"

Local nI          := 0
Local nJ          := 0

Local lRet        := .F.

Local aIncons     := {}
Local aRules      := {}
Local aChave      := {}
Local aCmpsCM7    := {}
Local aCmpsC9W    := {}

Local oModel      := Nil

Local cCabec      := "/eSocial/evtDesligamento/"
Local cCMEPath    := ""
Local nCME        := 0
Local cIdFunc     := ""
Local cIdMotDes   := ""
Local cIdMedico   := ""
Local dDtAso      := ""

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados    := {}

Default cLayout   := ""
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil

oDados := oXML

cIdFunc := FGetIdInt( "cpfTrab", "matricula", cCabec + "ideVinculo/cpfTrab", cCabec + "ideVinculo/matricula" )
cIdMotDes := FGetIdInt( "motivoDesligamento" , "", cCabec + "infoDesligamento/motivoDesligamento" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aChave, {"C", "CMD_FUNC"  ,cIdFunc                                                         , .T. } )
aAdd( aChave, {"C", "CMD_MOTDES",cIdMotDes                                                       , .T. } )
aAdd( aChave, {"D", "CMD_DTDESL",cCabec + "infoDesligamento/dtDesligamento"                      , .F. } )
aAdd( aChave, {"C", "CMD_INDPAG",xFunTrcSN(TAFExisTag(cCabec + "infoDesligamento/indPagtoAPI"),2), .T. } )
//aAdd( aChave, {"C", "CMD_INDPAG",cCabec + "infoDesligamento/indPagtoAPI"                         , .F. } )

Begin Transaction
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao para validar se a operacao desejada pode ser realizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FTafVldOpe( "CMD", 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA266", cCmpsNoUpd )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF266Rul()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5

				oModel:LoadValue( "MODEL_CMD", "CMD_FILIAL", CMD->CMD_FILIAL )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nI := 1 to Len( aRules )
				 	oModel:LoadValue( "MODEL_CMD", aRules[ nI, 01 ], FTafGetVal( aRules[ nI, 02 ], aRules[nI, 03], aRules[nI, 04], @aIncons, .F. ) )
				Next nI

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se trata de uma alteracao, deleto todas as linhas do Grid³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nCME := 1
				cCMEPath := cCabec + "infoDesligamento/verbasRescisorias/itemRemuneracao[" + AllTrim(Str(nCME)) + "]"

				If nOpc == 4 .and. oDados:XPathHasNode( cCMEPath )
					For nJ := 1 to oModel:GetModel( "MODEL_CME" ):Length()
						oModel:GetModel( "MODEL_CME" ):GoLine(nJ)
						oModel:GetModel( "MODEL_CME" ):DeleteLine()
					Next nJ
				EndIf

				While oDados:XPathHasNode(cCMEPath)

					If nOpc == 4 .Or. nCME > 1
						oModel:GetModel( "MODEL_CME" ):lValid:= .T.
						oModel:GetModel( "MODEL_CME" ):AddLine()
					EndIf

 					oModel:LoadValue( "MODEL_CME", "CME_CODRUB", FTafGetVal( FGetIdInt( "codRubrica", "", cCMEPath + "/codRubrica") , "C", .T., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_CME", "CME_QTDRUB", FTafGetVal( cCMEPath + "/qtdRubrica"                               , "N", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_CME", "CME_VLRUNI", FTafGetVal( cCMEPath + "/vlrUnitario"                              , "N", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_CME", "CME_VLRRUB", FTafGetVal( cCMEPath + "/vlrRubrica"                               , "N", .F., @aIncons, .F. ) )

					nCME++
					cCMEPath := cCabec + "infoDesligamento/verbasRescisorias/itemRemuneracao[" + AllTrim(Str(nCME)) + "]"
				EndDo

				// Obtenho a data da ASO
				dDtAso := FTafGetVal( cCabec + "infoDesligamento/aso/dtAso", "D", , {}, , ,  )
		 
		 		//Verifica se as informações obrigatórias foram informadas
				If !Empty( cIdFunc ) .And. !Empty( dDtAso )
					
					//Busco pelo Trabalhador com Vinculo ( S-2100 ) no cadastro através do CPF
					DBSelectArea("C9V")
					C9V->(DbSetOrder(2))
					
					If C9V->( MsSeek( xFilial( "C9V" ) + CMD->CMD_FUNC + "1"  ) )
						//Busco o Id do médico com as informações enviadas													
						cIdMedico := FGetIdInt( "nrOC", "", "INTEGRACAO", , .F., aCmpsCM7 )
						
						//Armazeno as informações do cadastro de ASO e Exames
						aCmpsC9W := {}
						Aadd( aCmpsC9W, { "C9W_DTEXAM", FTafGetVal( cCabec + "infoDesligamento/aso/exame/dtExame", "D", .F., aIncons, .F.) } )
						Aadd( aCmpsC9W, { "C9W_DESEXM", FTafGetVal( cCabec + "infoDesligamento/aso/exame/descExame", "C", .F., aIncons, .F.) } )
						Aadd( aCmpsC9W, { "C8B_CODMED", cIdMedico } )
	
						//Armazeno as informações do cadastro de Médico para possível inclusão caso não exista
						aCmpsCM7 := {}
						Aadd( aCmpsCM7, { "CM7_NOME",  FTafGetVal( cCabec + "infoDesligamento/aso/medico/nomeMedico", "C", .F., aIncons, .F.) } )
						Aadd( aCmpsCM7, { "CM7_TEL",   FTafGetVal( cCabec + "infoDesligamento/aso/medico/foneContato", "C", .F., aIncons, .F.) } )
						Aadd( aCmpsCM7, { "CM7_NRIOC", FTafGetVal( cCabec + "infoDesligamento/aso/medico/crm/nrCRM", "C", .F., aIncons, .F.) } )
						Aadd( aCmpsCM7, { "CM7_NRIUF", FGetIdInt( "uf", "", cCabec + "infoDesligamento/aso/medico/crm/ufCRM" ) } )
														
						//Gravo o ID da ASO										 							 
						oModel:LoadValue( "MODEL_CMD", "CMD_CODASO", FGetIdInt( "dtAso", "", C9V->C9V_ID, DToS( dDtAso ) , .F.,  aCmpsC9W ) )
					EndIf
				EndIf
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

Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF266Xml

Funcao de geracao do XML para atender o registro S-2800
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2800

@author Felipe C. Seolin
@since 18/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF266Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    := ""
Local cLayout := "2800"
Local cReg    := "Desligamento"

Default lJob  := .F.

DBSelectArea("C9V")
C9V->(DBSetOrder(2))

DBSelectArea("CME")
CME->(DBSetOrder(1))

DBSelectArea("C8B")
C8B->(DBSetOrder(2))

DBSelectArea("C9W")
C9W->(DBSetOrder(1))

DBSelectArea("CM7")
CM7->(DBSetOrder(1))

DBSelectArea("C09")
C09->(DBSetOrder(3))

cXml +=	"<ideVinculo>"

If C9V->( MSSeek( xFilial("C9V") + CMD->CMD_FUNC + "1" ) )
	cXml +=	xTafTag("cpfTrab",C9V->C9V_CPF)
	cXml +=	xTafTag("nisTrab",C9V->C9V_NIS)
	cXml +=	xTafTag("matricula",Posicione("CUP",1,xFilial("CUP")+CMD->CMD_FUNC,"CUP_MATRIC"))
EndIf

cXml +=	"</ideVinculo>"
cXml +=	"<infoDesligamento>"
cXml +=		xTafTag("motivoDesligamento",Posicione("C8O",1,xFilial("C8O") + CMD->CMD_MOTDES,"C8O_CODIGO"))
cXml +=		xTafTag("dtDesligamento",CMD->CMD_DTDESL)
cXml +=		xTafTag("indPagtoAPI",xFunTrcSN(CMD->CMD_INDPAG))
cXml +=		xTafTag("dtTerminoAPI",CMD->CMD_TERAPI)
cXml +=		xTafTag("nrAtestadoObito",CMD->CMD_NRATES)
cXml +=		xTafTag("nrProcTrabalhista",CMD->CMD_NRPROC)
cXml +=		xTafTag("bcFgtsMesAnt",CMD->CMD_FGTSME,PesqPict("CMD","CMD_FGTSME"))
cXml +=		xTafTag("observacao",xTafMemo(SubStr(AllTrim(CMD->CMD_OBSERV),1,255)))
cXml +=		"<sucessaoVinculo>"
cXml +=			xTafTag("cnpjSucessora",CMD->CMD_CNPJSU)
cXml +=		"</sucessaoVinculo>"
cXml +=		"<verbasRescisorias>"
cXml +=			xTafTag("bcCP",CMD->CMD_BCCP,PesqPict("CMD","CMD_BCCP"))
cXml +=			xTafTag("bcIRRF",CMD->CMD_BCIRRF,PesqPict("CMD","CMD_BCIRRF"))
cXml +=			xTafTag("bcFGTS",CMD->CMD_BCFGTS,PesqPict("CMD","CMD_BCFGTS"))
cXml +=			xTafTag("bcFGTSVerbasIndeniz",CMD->CMD_BCVERB,PesqPict("CMD","CMD_BCVERB"))
cXml +=			xTafTag("descCP",CMD->CMD_DESCCP,PesqPict("CMD","CMD_DESCCP"))
cXml +=			xTafTag("vlrProventos",CMD->CMD_VLPROV,PesqPict("CMD","CMD_VLPROV"))
cXml +=			xTafTag("vlrDescontos",CMD->CMD_VLDESC,PesqPict("CMD","CMD_VLDESC"))
cXml +=			xTafTag("vlrLiquido",CMD->CMD_VLLIQU,PesqPict("CMD","CMD_VLLIQU"))

If CME->(MsSeek(xFilial("CME") + CMD->(CMD_ID + CMD_VERSAO)))

	While CME->(!Eof()) .and. CME->(CME_FILIAL + CME_ID + CME_VERSAO) == xFilial("CME") + CMD->(CMD_ID + CMD_VERSAO)
		cXml +=	"<itemRemuneracao>"
		cXml +=		xTafTag("codRubrica",Posicione("C8R",1,xFilial("C8R") + CME->CME_CODRUB,"C8R_CODRUB"))
		cXml +=		xTafTag("qtdRubrica",CME->CME_QTDRUB,PesqPict("CME","CME_QTDRUB"))
		cXml +=		xTafTag("vlrUnitario",CME->CME_VLRUNI,PesqPict("CME","CME_VLRUNI"))
		cXml +=		xTafTag("vlrRubrica",CME->CME_VLRRUB,PesqPict("CME","CME_VLRRUB"))
		cXml +=	"</itemRemuneracao>"

		CME->(DBSkip())
	EndDo

EndIf

cXml +=			"<infoAgenteNocivo>"
cXml +=				xTafTag("grauExp",Posicione("C88",1,xFilial("C88") + CMD->CMD_GRAUEX,"C88_CODIGO"))
cXml +=			"</infoAgenteNocivo>"
cXml +=		"</verbasRescisorias>"

If C8B->(MsSeek(xFilial("C8B") + CMD->(CMD_ID) ) )
	cXml +=	"<aso>"
	cXml +=		xTafTag("dtAso",C8B->C8B_DTASO)

	If C9W->(MsSeek(xFilial("C9W") + C8B->(C8B_ID + C8B_VERSAO)))
		While C9W->(!Eof()) .and. C9W->(C9W_FILIAL + C9W_ID + C9W_VERSAO) == xFilial("C9W") + C8B->(C8B_ID + C8B_VERSAO)
			cXml += "<exame>"
			cXml +=		xTafTag("dtExame",C9W->C9W_DTEXAM)
			cXml +=		xTafTag("descExame",C9W->C9W_DESEXM)
			cXml +=	"</exame>"

			C9W->(DBSkip())
		EndDo
	EndIf

	If CM7->(MsSeek(xFilial("CM7") + C8B->C8B_CODMED))
		cXml += "<medico>"
		cXml +=		xTafTag("nomeMedico",CM7->CM7_NOME)
		cXml +=		xTafTag("foneContato",CM7->CM7_TEL)
		cXml += 	"<crm>"
		cXml +=			xTafTag("nrCRM",CM7->CM7_NRIOC)

		If C09->(MsSeek(xFilial("C09") + CM7->CM7_NRIUF))
			cXml +=		xTafTag("ufCRM",C09->C09_UF)
		EndIf

		cXml +=		"</crm>"
		cXml +=	"</medico>"
	EndIf

	cXml +=	"</aso>"
EndIf

cXml +=	"</infoDesligamento>"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CMD",cLayout,cReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF266Vld

Validacao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author Felipe C. Seolin
@since 18/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF266Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro 	:= {}
Local aCampos  	:= {}
Local cChave   	:= ""
Local cStatus  	:= ""
Local cMotDes 	:= ""
Local lValida  	:= .F.
Local cPerAfas 	:= ""
Local cQry    	:= ""
Local nCount     	:= 0
Local aAreaCMD   	:= CMD->(GetArea())
Local aDadosUtil  := {}

Default lJob   := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CMD->( Recno() )

lValida := ( CMD->CMD_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"CMD", "000305", "CMD", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	//REGRA_DESLIG_TRABALHADOR_AFASTADO (A regra não condiz com os códigos informados na tabela de motivos de desligamento.)

    aAdd(aDadosUtil, {CMD->CMD_DTDESL, CMD->CMD_DTDESL, CMD->CMD_FILIAL}) 
    xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "CMD" ) 

	xVldRegra("CMD","REGRA_EXISTE_VINCULO",@aLogErro,{{CMD->CMD_FUNC}}, "CMD")

	xVldRegra("CMD","REGRA_VINCULO_ATIVO_NA_DTEVENTO",@aLogErro,{{CMD->CMD_FUNC,CMD->CMD_DTDESL}}, "CMD")

	aCampos := {}
	aAdd(aCampos,{CMD->CMD_EVENTO,CMD->CMD_FUNC,CMD->CMD_ID,CMD->CMD_VERANT})
	xVldRegra("CMD","REGRA_RETIFICA_MESMO_VINCULO",@aLogErro,aCampos, "CMD" )

	xVldRegra("CMD","REGRA_EXIBE_ALERTA_EVENTO_FORA_DO_PRAZO",@aLogErro,{ { "DESLIGAMENTO" , "CMD_DTDESL" } }, "CMD")

	// REGRA_DESLIG_VALIDA_DT_DESLIGAMENTO
	If !Empty(CMD->CMD_DTDESL)
		If (CMD->CMD_DTDESL > Date())
			aAdd(aLogErro,{"CMD_DTDESL","000367","CMD",nRecno}) //A data do desligamento não pode ser posterior à data atual
		EndIf
	EndIf

	DBSelectArea("C8O")
	C8O->(DBSetOrder(1))
	If C8O->( MsSeek( xFilial("C8O") + CMD->CMD_MOTDES) )
		cMotDes := C8O->C8O_CODIGO
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tag obrigatoria para a geracao do XML³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If Empty(CMD->CMD_FUNC)
		aAdd(aLogErro,{"CMD_FUNC","000010","CMD",nRecno}) //Campo Inconsistente ou Vazio
	Else

		aCampos := {}
		aAdd(aCampos,{"C9V_CPF"   ,1}) //Valida CPF
		aAdd(aCampos,{"C9V_NIS"   ,3}) //Valida campo vazio
		aAdd(aCampos,{"C9V_MATRIC",3}) //Valida campo vazio

		cChave := CMD->CMD_FUNC + "1"

		xValRegTab("C9V",cChave,2,aCampos,@aLogErro,/*CMD->CMD_DTDESL*/, { "CMD", "CMD_FUNC", nRecno })
		//******************************************************************//
		//***************REGRA_DESLIG_EXISTE_EVENTO_POSTERIOR***************//
		//******************************************************************//
		dbSelectArea('C9V')
		dbSetOrder(3)
		dbSeek(xFilial('C9V')+cChave)                            
		/* Mesmo usando a chave Funcionario + Ativo faço o while por que a tabela é a mesma para vinculo e admissão */
		While C9V->(!Eof()) .And. CMD->CMD_FUNC == C9V->C9V_ID .And. C9V->C9V_ATIVO == '1'
			If C9V->C9V_DTADMI > CMD->CMD_DTDESL 
				aAdd(aLogErro,{"CMD_DTDESL","000339","CMD", nRecno })  //Foi encontrado eventos com data superior a data de desligamento
			EndIf   
			C9V->(dbSkip())
		EndDo
		//S-2220 - Alteracao de dados cadastrais do trabalhador
		dbSelectArea('CRA')
		dbSetOrder(2)
		dbSeek(xFilial('CRA')+CMD->CMD_FUNC) 
		While CRA->(!Eof()) .And. CMD->CMD_FUN == CRA->CRA_CODTRA
			If CRA->CRA_DTALTR > CMD->CMD_DTDESL .And. CRA->CRA_ATIVO == "1"   
		    	aAdd(aLogErro,{"CRA_DTALTR","000339","CMD", nRecno})  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
			EndIf
			CRA->(dbSkip())
		EndDo    
		//S-2240 - Alteracao de Contrato de Trabalho
		dbSelectArea('CRB')
		dbSetOrder(1)
		dbSeek(xFilial('CRB')+CMD->CMD_FUNC)
		While CRB->(!Eof()) .And. CMD->CMD_FUN == CRB->CRB_CODTRAB
			If CRB->CRB_DTALTC > CMD->CMD_DTDESL .And. CRB->CRB_ATIVO == "1"    
		    	aAdd(aLogErro,{"CRB_DTALTC","000339","CMD", nRecno})  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
			EndIf	
			CRB->(dbSkip())
		EndDo
		//S-2260 - Comunicacao de Acidente de Trabalho
		dbSelectArea('CM0') 
		dbSetOrder(4)
		dbSeek(xFilial('CM0')+CMD->CMD_FUNC)
		While CM0->(!Eof()) .And. CMD->CMD_FUNC == CM0->CM0_TRABAL 
			If CM0->CM0_DTACID > CMD->CMD_DTDESL .And. CM0->CM0_ATIVO == "1"    
		    	aAdd(aLogErro,{"CM0_DTACID","000339","CMD", nRecno})  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
			EndIf			            
			CM0->(dbSkip())
		EndDo   
		//S-2280 - Atestado de Saude Ocupacional
		dbSelectArea('C8B') 
		dbSetOrder(2)  
		dbSeek(xFilial('C8B')+CMD->CMD_FUNC)
		While C8B->(!Eof()) .And. CMD->CMD_FUNC == C8B->C8B_FUNC
			If C8B->C8B_DTASO > CMD->CMD_DTDESL .And. C8B->C8B_ATIVO == "1"    
		    	aAdd(aLogErro,{"C8B_DTASO","000339","CMD", nRecno})  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
			EndIf			
			C8B->(dbSkip())	
		EndDo   
		//S-2300 - Aviso de Ferias
		dbSelectArea('CM4') 
		dbSetOrder(2)  
		dbSeek(xFilial('CM4')+CMD->CMD_FUNC)
		While CM4->(!Eof()) .And. CMD->CMD_FUNC == CM4->CM4_TRABAL
			If CM4->CM4_DTAVIS > CMD->CMD_DTDESL .And. CM4->CM4_ATIVO == "1"     
		    	aAdd(aLogErro,{"CM4_DTAVIS","000339","CMD", nRecno})  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
			EndIf			
			CM4->(dbSkip())	
		EndDo 
		//S-2320 - Afastamento Temporario
		dbSelectArea('CM6') 
		dbSetOrder(2)  
		dbSeek(xFilial('CM6')+CMD->CMD_FUNC)
		While CM6->(!Eof()) .And. CMD->CMD_FUNC == CM6->CM6_FUNC
			If CM6->CM6_DTAFAS > CMD->CMD_DTDESL .And. CM6->CM6_ATIVO == "1"    
		    	aAdd(aLogErro,{"CM6_DTAFAS","000339","CMD", nRecno })  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
			EndIf			
			CM6->(dbSkip())	
		EndDo  
		//S-2325 - Alteracao de Motivo de Afastamento
		dbSelectArea('CRE') 
		dbSetOrder(2)  
		dbSeek(xFilial('CRE')+CMD->CMD_FUNC)
		While CRE->(!Eof()) .And. CMD->CMD_FUNC == CRE->CRE_FUNC
			If CRE->CRE_DTALTM > CMD->CMD_DTDESL .And. CRE->CRE_ATIVO == "1"     
		    	aAdd(aLogErro,{"CRE_DTALTM","000339","CMD", nRecno})  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
			EndIf			
			CRE->(dbSkip())	
		EndDo  
		//S-2330 - Retorno de Afastamento Temporario
		dbSelectArea('CRF') 
		dbSetOrder(2)  
		dbSeek(xFilial('CRF')+CMD->CMD_FUNC)
		While CRF->(!Eof()) .And. CMD->CMD_FUNC == CRF->CRF_FUNC
			If CRF->CRF_DTRETO > CMD->CMD_DTDESL .And. CRF->CRF_ATIVO == "1"    
		    	aAdd(aLogErro,{"CRF_DTRETO","000339","CMD", nRecno})  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
			EndIf			
			CRF->(dbSkip())	
		EndDo       
		//S-2340 - Estabilidade - Inicio
		dbSelectArea('CM5') 
		dbSetOrder(2)  
		dbSeek(xFilial('CM5')+CMD->CMD_FUNC)
		While CM5->(!Eof()) .And. CMD->CMD_FUNC == CM5->CM5_TRABAL
			If CM5->CM5_DTESTA > CMD->CMD_DTDESL .And. CM5->CM5_ATIVO == "1"    
		    	aAdd(aLogErro,{"CM5_DTESTA","000339","CMD", nRecno})  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
			EndIf
			
			//REGRA_DESLIG_TRABALHADOR_ESTAVEL
			// Executo essa validação aqui para aproveitar o SEEK na CM5
			If cMotDes $ "02|06" .And. CMD->CMD_DTDESL > CM5->CM5_DTESTA .And. CM5->CM5_ATIVO == "1"      
		    	aAdd(aLogErro,{"CM5_DTESTA","000365","CMD", nRecno })  //Não é possível haver desligamento com motivo igual a 'dispensa sem justa causa', se o trabalhador estiver na condição de estável na data do desligamento.
			EndIf
						
			CM5->(dbSkip())	
		EndDo  
		//S-2345 - Estabilidade - Termino
		dbSelectArea('CRH') 
		dbSetOrder(2)  
		dbSeek(xFilial('CRH')+CMD->CMD_FUNC)
		While CRH->(!Eof()) .And. CMD->CMD_FUNC == CRH->CRH_TRABAL
			If  CRH->CRH_DTFNES > CMD->CMD_DTDESL .And. CRH->CRH_ATIVO == "1"   
		    	aAdd(aLogErro,{"CRH_TRABAL","000339","CMD", nRecno})  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
			EndIf			
			CRH->(dbSkip())	
		EndDo 
		//S-2360 - Condicao Diferenciada de Trabalho - Inicio
		dbSelectArea('CM9') 
		dbSetOrder(2)  
		dbSeek(xFilial('CM9')+CMD->CMD_FUNC)
		While CM9->(!Eof()) .And. CMD->CMD_FUNC == CM9->CM9_FUNC
			If CM9->CM9_DTINI > CMD->CMD_DTDESL .And. CM9->CM9_ATIVO == "1"   
		    	aAdd(aLogErro,{"CM9_DTINI","000339","CMD", nRecno})  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
			EndIf			
			CM9->(dbSkip())	
		EndDo  
		//S-2365 - Condicao Diferenciada de Trabalho - Termino       
		dbSelectArea('CRI') 
		dbSetOrder(2)  
		dbSeek(xFilial('CRI')+CMD->CMD_FUNC)
		While CRI->(!Eof()) .And. CMD->CMD_FUNC == CRI->CRI_FUNC
			If CRI->CRI_DTFIN > CMD->CMD_DTDESL .And. CRI->CRI_ATIVO == "1"   
		    	aAdd(aLogErro,{"CRI_DTFIN","000339","CMD", nRecno})  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
			EndIf			
			CRI->(dbSkip())	
		EndDo
		//S-2400 - Aviso Previo 
		dbSelectArea('CM8') 
		dbSetOrder(3)  
		dbSeek(xFilial('CM8')+cChave) 
		If CM8->CM8_DTAVIS > CMD->CMD_DTDESL 
			aAdd(aLogErro,{"CM8_DTAVIS","000339","CMD", nRecno })  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
		EndIf 
		//S-2405 - Cancelamento Aviso Previo
		dbSelectArea('CRG') 
		dbSetOrder(2)  
		dbSeek(xFilial('CRG')+CMD->CMD_FUNC)
		While CRG->(!Eof()) .And. CMD->CMD_FUNC == CRG->CRG_TRABAL
			If CRG->CRG_DTCANC > CMD->CMD_DTDESL .And. CRG->CRG_ATIVO == "1"  
		    	aAdd(aLogErro,{"CRG_DTCANC","000339","CMD", nRecno})  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
			EndIf			
			CRG->(dbSkip())	
		EndDo    

		cPerAfas := AnoMes(CMD->CMD_DTDESL) 
		cPerAfas := Substr(cPerAfas,5,2) + Substr(cPerAfas,1,4)		
		//Remuneracao do Trabalhador
		cQry := " SELECT C91_ID, C91.R_E_C_N_O_ RECNO"  
		cQry += " FROM " + RETSQLNAME("C91") + " C91 "
		cQry += " WHERE C91_PERAPU > '" + cPerAfas+ "'"  
		cQry += " AND C91_TRABAL = '" + CMD->CMD_FUNC + "'"
		cQry += " AND D_E_L_E_T_ <> '*'"
		cQry += " AND C91_FILIAL = '" + xFilial('C91') + "'"
		
		cQry := ChangeQuery(cQry)
		TcQuery cQry New Alias 'TB91'
		
		Count To nCount		
			
		If nCount > 0 
			aAdd(aLogErro,{"C91_PERAPU","000339","CMD", nRecno }) //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
		EndIf
		
		TB91->(DbCloseArea())		
		//******************************************************************//
		//***********FIM - REGRA_DESLIG_EXISTE_EVENTO_POSTERIOR*************//
		//******************************************************************//

	EndIf
	
	DbSelectArea('CMD')
	RestArea(aAreaCMD)
	
	If Empty(CMD->CMD_MOTDES)
		aAdd(aLogErro,{"CMD_MOTDES","000010","CMD",nRecno}) //Campo Inconsistente ou Vazio
	Else
		cChave := CMD->CMD_MOTDES
		xValRegTab("C8O",cChave,1,,@aLogErro,/*C8V->C8V_DTINI,C8V->C8V_DTFIN*/, { "CMD", "CMD_MOTDES", nRecno }) //deve ser revisto validacao de periodo
	EndIf

	If Empty(CMD->CMD_INDPAG)
		aAdd(aLogErro,{"CMD_INDPAG","000010","CMD",nRecno}) //Campo Inconsistente ou Vazio
	Else
		If !(xFunTrcSN(CMD->CMD_INDPAG) $ "S|N")
			aAdd(aLogErro,{"CMD_INDPAG","000010","CMD",nRecno}) //Campo Inconsistente ou Vazio
		EndIf
	EndIf

	If Empty(CMD->CMD_FGTSME)
		aAdd(aLogErro,{"CMD_FGTSME","000010","CMD",nRecno}) //Campo Inconsistente ou Vazio
	Else
		/*
		Validação: Se informado, deve coincidir com o valor que consta
		no evento de remuneração do trabalhador relativo ao mês
		anterior ao desligamento.
		*/
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obrigatorios condicionais³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If cMotDes $ "11|12"
		// REGRA_DESLIG_POR_SUCESSAO - Inicio
		If !Empty(CMD->CMD_DTDESL)
			aAdd(aLogErro,{"CMD_DTDESL","000366","CMD",nRecno}) //No caso de sucessão de vínculo trabalhista (motivos de desligamento [11,12]), a data de desligamento não deverá ser preenchida.
		EndIf
		// REGRA_DESLIG_POR_SUCESSAO - Fim

		// REGRA_DESLIG_EXCLUI_DESLIGAMENTO_SUCESSAO - Inicio
		If CMD->CMD_EVENTO = "E"
			dbSelectArea('C1E')
			While C1E->(!Eof()) .And. C1E->C1E_ATIVO == '1'
				//S-2200 - Admissão de Trabalhador
				dbSelectArea('CUP') 
				dbSetOrder(2)  
				If CUP->(MsSeek(C1E->C1E_FILTAF+CMD->CMD_FUNC+CMD->CMD_CNPJSU))
					// Verifica se o tipo de admissão é sucessão e se a data de admissão é posterior à data do desligamento
					If CUP->CUP_TPADMI = "3" .And. CUP->CUP_DTADMI > CMD->CMD_DTDESL
						aAdd(aLogErro,{"CMD","000369","CMD",nRecno})  //A exclusão de evento deve ser rejeitada em caso de desligamento cujo motivo de seja igual a [11,12], e já exista evento de admissão por sucessão para o mesmo trabalhador na empresa indicada no campo CNPJ Sucessora.
					EndIf
				EndIf   
				
				C1E->(dbSkip())
			EndDo
		EndIf
		// REGRA_DESLIG_EXCLUI_DESLIGAMENTO_SUCESSAO - Fim

		If Empty(CMD->CMD_CNPJSU)
			aAdd(aLogErro,{"CMD_CNPJSU","000010","CMD",nRecno}) //Campo Inconsistente ou Vazio
		Else
			If !CGC(CMD->CMD_CNPJSU,,.F.)
				aAdd(aLogErro,{"CMD_CNPJSU","000005","CMD",nRecno}) //CPF/CNPJ Inconsistente
			EndIf
		EndIf
	Else
		If Empty(CMD->CMD_DTDESL)
			aAdd(aLogErro,{"CMD_DTDESL","000009","CMD",nRecno}) //Data Inconsistente ou Vazia
		EndIf
	EndIf

	If cMotDes $ "09|10"
		If Empty(CMD->CMD_NRATES)
			aAdd(aLogErro,{"CMD_DTDESL","000009","CMD",nRecno}) //Data Inconsistente ou Vazia
		EndIf
	EndIf

	If CMD->CMD_INDPAG == "S"
		If Empty(CMD->CMD_TERAPI)
			aAdd(aLogErro,{"CMD_TERAPI","000009","CMD",nRecno}) //Data Inconsistente ou Vazia
		ElseIf CMD->CMD_TERAPI > CMD->CMD_DTDESL
			aAdd(aLogErro,{"CMD_TERAPI","000009","CMD",nRecno}) //Data Inconsistente ou Vazia
		EndIf
	EndIf

	DBSelectArea("CME")
	CME->(DBSetOrder(1))
	If CME->( MSSeek( xFilial("CME") + CMD->(CMD_ID + CMD_VERSAO) ) )
		While CME->(!Eof()) .and. CME->(CME_FILIAL + CME_ID + CME_VERSAO) == xFilial("CME") + CMD->(CMD_ID + CMD_VERSAO)
			cChave := CME->CME_CODRUB
			xValRegTab("C8R",cChave,1,,@aLogErro,/*CMD->CMD_DTDESL*/, { "CMD", "CME_CODRUB", nRecno })
			CME->(DBSkip())
		EndDo
	EndIf

	If !Empty(CMD->CMD_GRAUEX)
		cChave := CMD->CMD_GRAUEX
		xValRegTab("C88",cChave,1,,@aLogErro,/*CMD->CMD_DTDESL*/, { "CMD", "CMD_GRAUEX", nRecno })
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("CMD",.F.)
		CMD->CMD_STATUS := cStatus
		CMD->(MsUnlock())
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)
