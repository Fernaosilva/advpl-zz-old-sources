#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA277.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA277

Cadastro MVC de Trabalhadores Sem Vinculo de Emprego - Alteracao Contratual

@author Felipe C. Seolin
@since 25/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA277()

Local aButtons := {}

Private oBrw      := FwMBrowse():New()
Private lExistAlt := .F.
Private lFirstOpe := .F.

DBSelectArea("C9V")
C9V->( DBSetOrder( 6 ) )

oBrw:SetDescription( "Trabalhador Sem Vínculo de Emprego - Alt. Contratual"  ) //"Trabalhador Sem Vínculo de Emprego - Alt. Contratual"
oBrw:SetMenuDef( "TAFA277" )
oBrw:SetCacheView( .F. ) 

oBrw:SetAlias( "C9V" )
oBrw:SetFilterDefault( "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2620'" )

oBrw:AddLegend( "C9V_EVENTO == 'I' ", "GREEN" , "Registro Incluído" ) //"Registro Incluído"
oBrw:AddLegend( "C9V_EVENTO == 'A' ", "YELLOW", "Registro Alterado" ) //"Registro Alterado"
oBrw:AddLegend( "C9V_EVENTO == 'E' ", "RED"   , "Registro Excluído" ) //"Registro Excluído"

If MsSeek( xFilial( "C9V" ) + "S2600" + "1" )
	If !MsSeek( xFilial( "C9V" ) + "S2620" + "1" )
		lFirstOpe := .T.
		aButtons := { { .F., Nil }, { .F., Nil }, { .F., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., "Salvar" }, { .T., "Cancelar" }, { .T., Nil }, { .T., Nil },{ .T., Nil }, { .T. , Nil }, { .T., Nil }, { .T., Nil } } //#"Salvar" #"Cancelar"
		If FwExecView( "Inclusão por FwExecView", "TAFA277VIEW", MODEL_OPERATION_UPDATE, , { || .T. }, , , aButtons ) == 0 //"Inclusão por FwExecView"
			oBrw:Activate()
		EndIf
	Else
		oBrw:Activate()
	EndIf
Else
	MsgAlert( "Não existem trabalhadores cadastrados, operação de alteração não pode ser realizada." ) //"Não existem trabalhadores cadastrados, operação de alteração não pode ser realizada."
EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Felipe C. Seolin
@since 26/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "" , "TAF277XML" , "1" }, { "" , "TAF277Vld" , "2" }, { "" , "xFunHisAlt( 'C9V' , 'TAFA277' )", "3" } }
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action "VIEWDEF.TAFA277" OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA277" , , aFuncao, .F. )

	Add Option aRotina Title "Incluir" Action "VIEWDEF.TAFA277VIEW" Operation 4  Access 0 //"Incluir"
	Add Option aRotina Title "Visualizar" Action "VIEWDEF.TAFA277" Operation 2 Access 0 //"Visualizar"
	Add Option aRotina Title "Alterar" Action "VIEWDEF.TAFA277" Operation 4 Access 0 //"Alterar"
	Add Option aRotina Title "Excluir" Action "VIEWDEF.TAFA277" Operation 5 Access 0 //"Excluir"
	Add Option aRotina Title "Imprimir" Action "VIEWDEF.TAFA277" Operation 8 Access 0 //"Imprimir"
EndIf

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Felipe C. Seolin
@since 26/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruC9V := FwFormStruct( 1, "C9V" )
Local oStruCUU := FwFormStruct( 1, "CUU" )
Local oModel   := MpFormModel():New( "TAFA277", ,{ |oModel| TAF277Chv( oModel ) }, { |oModel| SaveModel( oModel ) } )

lExistAlt := .F.
lFirstOpe := .F.
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC9V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCUU:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields( "MODEL_C9V", /*cOwner*/, oStruC9V )

oModel:AddFields( "MODEL_CUU", "MODEL_C9V", oStruCUU )

oStruC9V:SetProperty( "C9V_DTALT", MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( "C9V_CPF", MODEL_FIELD_NOUPD , .T.  )

oModel:SetRelation( "MODEL_CUU",{ { "CUU_FILIAL", "xFilial('CUU')" }, { "CUU_ID", "C9V_ID" }, { "CUU_VERSAO", "C9V_VERSAO" } },CUU->( IndexKey( 1 ) ) )

oModel:GetModel( "MODEL_C9V" ):SetPrimaryKey( { "C9V_CPF" }, { "C9V_DTALT" } )

Return( oModel )

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Felipe C. Seolin
@since 26/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( "TAFA277" )
Local oView    := FWFormView():New()
Local oStruC9V := Nil
Local oStruCUU := Nil
Local cCmpFil  := ""
Local cCmpTSV1 := ""
Local cCmpTSV2 := ""
Local cCmpTSV3 := ""
Local nI       := 0
Local aCmpGrp  := {}

oView:SetModel( oModel )

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
cCmpFil := "C9V_CPF|C9V_DTALT|"
oStruC9V := FwFormStruct( 2, "C9V", { |x| AllTrim( x ) + "|" $ cCmpFil } )

oStruC9V:AddGroup( "GRP_DTALT", "Informações de Alteração", "", 1 ) //"Informações de Alteração"

aCmpGrp := StrToKarr( cCmpFil, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC9V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_DTALT" )
Next nI

/*-----------------------------------------------------------------------------------
					Grupo de campos das Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
cCmpTSV1 := "CUU_CATCI|CUU_DCATCI|CUU_CARCI|CUU_DCARCI|CUU_FUNCI|CUU_DFUNCI|CUU_CBOCI|CUU_DCBOCI|CUU_VLSLCI|CUU_UNSLCI|CUU_DSVRCI|"
cCmpTSV2 := "CUU_CARSP|CUU_DCARSP|CUU_FUNSP|CUU_DFUNSP|CUU_CBOSP|CUU_DCBOSP|CUU_VLSLSP|CUU_UNSLSP|CUU_DSVRSP|"
cCmpTSV3 := "CUU_NATEES|CUU_NIVEES|CUU_AREAES|CUU_NRAPES|CUU_VLBLES|CUU_DTTEES|CUU_CNPEES|CUU_NOMEES|CUU_LOGEES|CUU_NLGEES|CUU_BAREES|CUU_CEPES|CUU_UFES|CUU_DUFES|CUU_MUNES|CUU_DMUNES|CUU_CNPAES|CUU_NOMAES|CUU_LOGAES|CUU_NLGAES|CUU_BARAES|CUU_CEPAES|CUU_UFAES|CUU_DUFAES|CUU_MUNAES|CUU_DMUNAE|CUU_CPFCES|CUU_NOMCES|"

cCmpFil := cCmpTSV1 + cCmpTSV2 + cCmpTSV3
oStruCUU := FwFormStruct( 2, "CUU", { |x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
				Grupo de campos do Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
oStruCUU:AddGroup( "GRP_TSV_01", "Contribuinte Individual", "", 1 ) //"Contribuinte Individual"
oStruCUU:AddGroup( "GRP_TSV_02", "Servidor Público", "", 1 ) //"Servidor Público"
oStruCUU:AddGroup( "GRP_TSV_03", "Estagiário", "", 1 ) //"Estagiário"


aCmpGrp := StrToKArr( cCmpTSV1, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUU:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_01" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV2, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUU:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_02" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV3, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUU:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_03" )
Next nI

/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_C9V", oStruC9V, "MODEL_C9V" )
oView:AddField( "VIEW_CUU", oStruCUU, "MODEL_CUU" )

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox( "PAINEL_PRINCIPAL", 100 )
oView:CreateFolder( "FOLDER_PRINCIPAL", "PAINEL_PRINCIPAL" )

oView:AddSheet( "FOLDER_PRINCIPAL", "ABA01", "Sem Vínculo - Informações do Contrato" ) //"Sem Vínculo - Informações do Contrato"

oView:CreateHorizontalBox( "C9V", 10, , , "FOLDER_PRINCIPAL" , "ABA01" )
oView:CreateHorizontalBox( "CUU", 90, , , "FOLDER_PRINCIPAL" , "ABA01" )

/*-----------------------------------------------------------------------------------
						Amarracao para exibicao das informacoes
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_C9V", "C9V" )
oView:SetOwnerView( "VIEW_CUU", "CUU" )

///Tratamento para que alguns campos de controle interno não sejam exibidos na tela
//lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

Return( oView )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param oModel -> Modelo de dados

@Return .T.

@Author Felipe C. Seolin
@Since 26/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cChvRegAnt := ""

Local aGrava     := {}
Local aGravaCUU  := {}

Local nOperation := oModel:GetOperation()

Local oModelC9V := oModel:GetModel( "MODEL_C9V" )
Local oModelCUU := oModel:GetModel( "MODEL_CUU" )

Local lInclui := ( ( nOperation == MODEL_OPERATION_UPDATE .and. lFirstOpe ) .or. ;
						( nOperation == MODEL_OPERATION_UPDATE .and. lExistAlt ) )

Local lRetorno	:= .T.

Begin Transaction

	If lInclui

		//Funcao para carregar os valores correntes do cadastro
		TAF277Carr( oModelC9V, oModelCUU, @aGrava, @aGravaCUU )

		//Esta funcao desativa o model corrente e inicia a operacao de inclusao das operacoes realizadas
		TAF277Comm( oModel, oModelC9V, oModelCUU, aGrava, aGravaCUU, lInclui )

		//Volto a variavel para o valor original, aguardando a proxima operacao a ser realizada
		lExistAlt := .F.

	//Alteracao ou exclusao manual do evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE .or. nOperation == MODEL_OPERATION_DELETE

		//Posicionando no registro para que nao ocorra erros durante o processo de validacao
		C9V->( DBSetOrder( 2 ) )
		If C9V->( MsSeek( xFilial( "C9V" ) + C9V->C9V_ID + "1" ) )

			//Verifica se o evento ja foi trasmitido ao RET
			If C9V->C9V_STATUS $ ( "2|3|4" )

				//Tratamento para operação de exclusao
				If nOperation == MODEL_OPERATION_DELETE
					lRetorno := .F.	

				//Operacao de alteracao
				Else

					//Funcao para carregar os valores correntes do cadastro
					TAF277Carr( oModelC9V, oModelCUU, @aGrava, @aGravaCUU )

					//Seto o registro corrente como Inativo
					FAltRegAnt( "C9V", "2" )

					//Esta funcao desativa o model corrente e inicia a operação de inclusao das operacoes realizadas
					TAF277Comm( oModel, oModelC9V, oModelCUU, aGrava, aGravaCUU, lInclui )
				EndIf

			Else

				/*---------------------------------------------------------
				Armazeno as informacoes do registro corrente
				para realizar alteracao no rastro
				-----------------------------------------------------------*/
				cChvRegAnt := C9V->( C9V_ID + C9V_VERANT )

				/*---------------------------------------------------------
				Caso o evento atual do registro seja uma exclusao e a
				operacao a ser realizada tambem seja uma exclusao eh exibida
				uma mensagem para que o usuario indique se deseja excluir
				esse registro ou mante-lo para posterior trasmissao ao RET
				-----------------------------------------------------------*/
				If C9V->C9V_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( "Registro Excluído", "O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?", { "Excluir", "Manter" }, 1 ) == 2 //"Registro Excluído" #"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" #"Excluir" #"Manter"
							cChvRegAnt := ""
						EndIf
					Else
						oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "A" )
					EndIf
				EndIf

				/*--------------------------------------------------------------------
				Verifico se ainda possuo a chave do registro ( Caso entre no IF acima
				a variavel pode estar vazia )
				---------------------------------------------------------------------*/
				If !Empty( cChvRegAnt )

					//Altero o Status do registro para "Novo"
					TAFAltStat( "C9V", " " )

					//Realizo as alteracoes feitas no cadastro
					FwFormCommit( oModel )

					/*--------------------------------------------------------------------
					Caso o usuario esteja excluindo um registro que se trata de uma
					alteracao ou exclusao eu seto o registro anterior novamente como ativo
					---------------------------------------------------------------------*/
					If nOperation == MODEL_OPERATION_DELETE
						If C9V->C9V_EVENTO == "A" .or. C9V->C9V_EVENTO == "E"
							TAFRastro( "C9V", 1, cChvRegAnt, .T. )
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
/*{Protheus.doc} TAF277Carr

Funcao que armazena nos arrays as informacoes correntes do cadastro

@Param

oModelC9V - Model da tabela C9V
oModelCUU - Model da tabela CUU
aGrava    - Array que armazena as informacoes da tabela C9V
aGravaCUU - Array que armazena as informacoes da tabela CUU

@Return .T.

@Author Felipe C. Seolin
@Since 03/02/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF277Carr( oModelC9V, oModelCUU, aGrava, aGravaCUU )

Local nI := 0

For nI := 1 to Len( oModelC9V:aDataModel[1] )
	aAdd( aGrava, { oModelC9V:aDataModel[1,nI,1], oModelC9V:aDataModel[1,nI,2] } )
Next nI

For nI := 1 to Len( oModelCUU:aDataModel[1] )
	aAdd( aGravaCUU, { oModelCUU:aDataModel[1,nI,1], oModelCUU:aDataModel[1,nI,2] } )
Next nI

Return()

//-------------------------------------------------------------------
/*{Protheus.doc} TAF277Comm

Funcao que realiza a gravacao das informacoes

@Param

oModel    - Model que esta sendo editado
oModelC9V - Model da tabela C9V
oModelCUU - Model da tabela CUU
aGrava    - Array que armazena as informações da tabela C9V
aGravaCUU - Array que armazena as informações da tabela CUU
lFirsOpe  - Indica se a operacao que esta sendo realizada se refere a uma inclusao, neste caso os campos
			de controle de rastro nao devem ser gravados

@Return .T.

@Author Felipe C. Seolin
@Since 03/02/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF277Comm( oModel, oModelC9V, oModelCUU, aGrava, aGravaCUU, lFirsOpe )

Local cVersao    := ""
Local cVerAnt    := oModelC9V:GetValue( "C9V_VERSAO" )
Local cProtocolo := oModelC9V:GetValue( "C9V_PROTUL" )
Local cEvento    := oModelC9V:GetValue( "C9V_EVENTO" )
Local cNewId     := ""
Local nI         := 0

oModel:DeActivate()
oModel:SetOperation( 3 )
oModel:Activate()

For nI := 1 to Len( aGrava )
	oModel:LoadValue( "MODEL_C9V", aGrava[nI,1], aGrava[nI,2] )
Next nI

For nI := 1 to Len( aGravaCUU )
	oModel:LoadValue( "MODEL_CUU", aGravaCUU[nI,1], aGravaCUU[nI,2] )
Next nI

cVersao := xFunGetVer()

oModel:LoadValue( "MODEL_C9V", "C9V_VERSAO", cVersao )

If !lFirsOpe
	oModel:LoadValue( "MODEL_C9V", "C9V_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_C9V", "C9V_PROTPN", cProtocolo )
	oModel:LoadValue( "MODEL_C9V", "C9V_PROTUL", "" )

	If cEvento == "E"
		oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "I" )
	Else
		oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "A" )
	EndIf
Else
	cNewId := GetSX8Num( "C9V", "C9V_ID" )
	oModel:LoadValue( "MODEL_C9V", "C9V_ID", cNewId )
	C9V->( ConfirmSX8() )
	oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2620" )
	oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "I" )
EndIf

FwFormCommit( oModel )

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF277Cad

Regras cadastrais para gravacao das informacoes do registro S-2620 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin
@since 03/02/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF277Cad( cCabec )

Local aRull  := {}

aAdd( aRull, { "C9V_CPF"  , cCabec + "/infoTSVAlteracao/cpfTrab"    , "C", .F. } )
aAdd( aRull, { "C9V_DTALT", cCabec + "/infoTSVAlteracao/dtAlteracao", "D", .F. } )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF277Rul

Regras contratuais para gravacao das informacoes do registro S-2620 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin
@since 26/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF277Rul( cCabec )

Local aRull  := {}

//Informacoes Contribuinte Individual
aAdd( aRull, { "CUU_CATCI" , FGetIdInt( "codCateg"  , "", cCabec + "/infoTSVAlteracao/contribIndividual/codCateg"  ), "C", .T. } )
aAdd( aRull, { "CUU_CARCI" , FGetIdInt( "codCargo"  , "", cCabec + "/infoTSVAlteracao/contribIndividual/codCargo"  ), "C", .T. } )
aAdd( aRull, { "CUU_FUNCI" , FGetIdInt( "codFuncao" , "", cCabec + "/infoTSVAlteracao/contribIndividual/codFuncao" ), "C", .T. } )
aAdd( aRull, { "CUU_CBOCI" , FGetIdInt( "codCBO"    , "", cCabec + "/infoTSVAlteracao/contribIndividual/codCBO"    ), "C", .T. } )
aAdd( aRull, { "CUU_VLSLCI", cCabec + "/infoTSVAlteracao/contribIndividual/remuneracao/vlrSalFixo"                  , "N", .F. } )
aAdd( aRull, { "CUU_UNSLCI", cCabec + "/infoTSVAlteracao/contribIndividual/remuneracao/unidSalFixo"                 , "C", .F. } )
aAdd( aRull, { "CUU_DSVRCI", cCabec + "/infoTSVAlteracao/contribIndividual/remuneracao/descSalVariavel"             , "C", .F. } )

//Informacoes Servidor Publico
aAdd( aRull, { "CUU_CARSP" , FGetIdInt( "codCargo"  , "", cCabec + "/infoTSVAlteracao/servPubIndConselho/codCargo"  ), "C", .T. } )
aAdd( aRull, { "CUU_FUNSP" , FGetIdInt( "codFuncao" , "", cCabec + "/infoTSVAlteracao/servPubIndConselho/codFuncao" ), "C", .T. } )
aAdd( aRull, { "CUU_CBOSP" , FGetIdInt( "codCBO"    , "", cCabec + "/infoTSVAlteracao/servPubIndConselho/codCBO"    ), "C", .T. } )
aAdd( aRull, { "CUU_VLSLSP", cCabec + "/infoTSVAlteracao/servPubIndConselho/remuneracao/vlrSalFixo"                  , "N", .F. } )
aAdd( aRull, { "CUU_UNSLSP", cCabec + "/infoTSVAlteracao/servPubIndConselho/remuneracao/unidSalFixo"                 , "C", .F. } )
aAdd( aRull, { "CUU_DSVRSP", cCabec + "/infoTSVAlteracao/servPubIndConselho/remuneracao/descSalVariavel"             , "C", .F. } )

//Informacoes Estagiario
aAdd( aRull, { "CUU_NATEES", cCabec + "/infoTSVAlteracao/estagiario/natEstagio"                              , "C", .F. } )
aAdd( aRull, { "CUU_NIVEES", cCabec + "/infoTSVAlteracao/estagiario/nivEstagio"                              , "C", .F. } )
aAdd( aRull, { "CUU_AREAES", cCabec + "/infoTSVAlteracao/estagiario/areaAtuacao"                             , "C", .F. } )
aAdd( aRull, { "CUU_NRAPES", cCabec + "/infoTSVAlteracao/estagiario/nrApolice"                               , "C", .F. } )
aAdd( aRull, { "CUU_VLBLES", cCabec + "/infoTSVAlteracao/estagiario/vlrBolsa"                                , "N", .F. } )
aAdd( aRull, { "CUU_DTTEES", cCabec + "/infoTSVAlteracao/estagiario/dtPrevistaTermino"                       , "D", .F. } )
aAdd( aRull, { "CUU_CNPEES", cCabec + "/infoTSVAlteracao/estagiario/instEnsino/cnpjInstEnsino"               , "C", .F. } )
aAdd( aRull, { "CUU_NOMEES", cCabec + "/infoTSVAlteracao/estagiario/instEnsino/nomeRazao"                    , "C", .F. } )
aAdd( aRull, { "CUU_LOGEES", cCabec + "/infoTSVAlteracao/estagiario/instEnsino/descLogradouro"               , "C", .F. } )
aAdd( aRull, { "CUU_NLGEES", cCabec + "/infoTSVAlteracao/estagiario/instEnsino/nrLogradouro"                 , "C", .F. } )
aAdd( aRull, { "CUU_BAREES", cCabec + "/infoTSVAlteracao/estagiario/instEnsino/bairro"                       , "C", .F. } )
aAdd( aRull, { "CUU_CEPES" , cCabec + "/infoTSVAlteracao/estagiario/instEnsino/cep"                          , "C", .F. } )
aAdd( aRull, { "CUU_MUNES" , FGetIdInt( "uf", "codMunicipio",;
                                        cCabec + "/infoTSVAlteracao/estagiario/instEnsino/uf",;
                                        cCabec + "/infoTSVAlteracao/estagiario/instEnsino/codMunicipio"      ), "C", .T. } )
aAdd( aRull, { "CUU_UFES"  , FGetIdInt( "uf", "", cCabec + "/infoTSVAlteracao/estagiario/instEnsino/uf"     ), "C", .T. } )
aAdd( aRull, { "CUU_CNPAES", cCabec + "/infoTSVAlteracao/estagiario/ageIntegracao/cnpjAgenteIntegracao"      , "C", .F. } )
aAdd( aRull, { "CUU_NOMAES", cCabec + "/infoTSVAlteracao/estagiario/ageIntegracao/nomeRazao"                 , "C", .F. } )
aAdd( aRull, { "CUU_LOGAES", cCabec + "/infoTSVAlteracao/estagiario/ageIntegracao/descLogradouro"            , "C", .F. } )
aAdd( aRull, { "CUU_NLGAES", cCabec + "/infoTSVAlteracao/estagiario/ageIntegracao/nrLogradouro"              , "C", .F. } )
aAdd( aRull, { "CUU_BARAES", cCabec + "/infoTSVAlteracao/estagiario/ageIntegracao/bairro"                    , "C", .F. } )
aAdd( aRull, { "CUU_CEPAES", cCabec + "/infoTSVAlteracao/estagiario/ageIntegracao/cep"                       , "C", .F. } )
aAdd( aRull, { "CUU_MUNAES", FGetIdInt( "uf", "codMunicipio",;
                                        cCabec + "/infoTSVAlteracao/estagiario/ageIntegracao/uf",;
                                        cCabec + "/infoTSVAlteracao/estagiario/ageIntegracao/codMunicipio"   ), "C", .T. } )
aAdd( aRull, { "CUU_UFAES" , FGetIdInt( "uf", "", cCabec + "/infoTSVAlteracao/estagiario/ageIntegracao/uf"  ), "C", .T. } )
aAdd( aRull, { "CUU_CPFCES", cCabec + "/infoTSVAlteracao/estagiario/supervisorEstagio/cpfSupervisor"         , "C", .F. } )
aAdd( aRull, { "CUU_NOMCES", cCabec + "/infoTSVAlteracao/estagiario/supervisorEstagio/nomeSupervisor"        , "C", .F. } )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF277Grv

Funcao de gravacao para atender o registro S-2620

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
@since 30/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF277Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd  := "|C9V_FILIAL|C9V_ID|C9V_VERSAO|C9V_VERANT|C9V_PROTUL|C9V_PROTPN|C9V_EVENTO|C9V_STATUS|C9V_ATIVO|"
Local cCabec      := "/eSocial/evtTSVAltContratual"
Local nI          := 0
Local lRet        := .F.
Local aIncons     := {}
Local aRulesCad   := {}
Local aRulesTSV   := {}
Local aChave      := {}
Local oModel      := Nil

Private lVldModel := .T. 
Private oDados    := {}

Default cLayout   := ""
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil

oDados := oXML

//Chave do Registro
aAdd( aChave, { "C", "C9V_CPF"   , cCabec + "/infoTSVAlteracao/cpfTrab"                                                    , .F. } )
aAdd( aChave, { "D", "C9V_DTALT" , FTafGetVal( cCabec + "/infoTSVAlteracao/dtAlteracao", "D", .F., @aIncons, .F., "", "" ), .T. } )
aAdd( aChave, { "C", "C9V_NOMEVE", "S2620"                                                                                 , .T. } )

Begin Transaction

	//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
	aRulesCad := TAF277Cad( cCabec )

	//Carrego array com os campos De/Para de gravacao das informacoes ( Sem Vinculo )
	aRulesTSV := TAF277Rul( cCabec )

	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( "C9V", 7, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA277", cCmpsNoUpd )

		//Caso se trate de uma inclusão gravo o evento na tabela C9V
		If nOpc == 3
			oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2620" )
		EndIf

		//Quando se tratar de uma exclusao direta apenas preciso realizar
		//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
		If nOpc <> 5

			oModel:LoadValue( "MODEL_C9V", "C9V_FILIAL", C9V->C9V_FILIAL )

			//Rodo o aRulesCad para gravar as informacoes cadastrais
			For nI := 1 to Len( aRulesCad )
				oModel:LoadValue( "MODEL_C9V", aRulesCad[nI,1], FTafGetVal( aRulesCad[nI,2], aRulesCad[nI,3], aRulesCad[nI,4], @aIncons, .F. ) )
			Next nI

			//Rodo o aRulesTSV para gravar as informacoes contratuais
			For nI := 1 to Len( aRulesTSV )
				oModel:LoadValue( "MODEL_CUU", aRulesTSV[nI,1], FTafGetVal( aRulesTSV[nI,2], aRulesTSV[nI,3], aRulesTSV[nI,4], @aIncons, .F. ) )
			Next nI

		EndIf

		//Efetiva a operacao desejada
		FwFormCommit( oModel )
		lRet := .T.

	EndIf

End Transaction

//Zerando os arrays e os Objetos utilizados no processamento
aSize( aRulesCad, 0 )
aRulesCad := Nil

aSize( aRulesTSV, 0 )
aRulesTSV := Nil

aSize( aChave, 0 )
aChave := Nil

oModel := Nil

Return{ lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF277Xml

Funcao de geracao do XML para atender os registros S-2620.
Quando a rotina for chamada o registro deve estar posicionado.

@Param:
cAlias  - Alias da Tabela
nRecno  - Recno do Registro corrente
nOpc    - Operacao a ser realizada
lJob    - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2620

@author Felipe C. Seolin
@since 26/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF277Xml( cAlias, nRecno, nOpc, lJob )

Local cXml    := ""
Local cReg    := "TSVAltContratual"
Local cLayout := "2620"

Default lJob  := .F.

DBSelectArea("CUU")
CUU->( DBSetOrder( 1 ) )

DBSelectArea("C87")
C87->( DBSetOrder( 1 ) )

DBSelectArea("C8V")
C8V->( DBSetOrder( 1 ) )

DBSelectArea("C8X")
C8X->( DBSetOrder( 1 ) )

DBSelectArea("C8Z")
C8Z->( DBSetOrder( 1 ) )

DBSelectArea("C09")
C09->( DBSetOrder( 3 ) )

DBSelectArea("C07")
C07->( DBSetOrder( 3 ) )

//Posiciono no vinculo referente ao trabalhador
CUU->( MsSeek( xFilial("CUU") + C9V->( C9V_ID + C9V_VERSAO ) ) )

cXml += "<infoTSVAlteracao>"
cXml +=		xTafTag( "cpfTrab", C9V->C9V_CPF )
cXml +=		xTafTag( "nisTrab", C9V->C9V_NIS )
cXml +=		xTafTag( "dtAlteracao", C9V->C9V_DTALT )

//Informacoes Contribuinte Individual
cXml += 	"<contribIndividual>"

If C87->( MsSeek( xFilial("C87") + CUU->CUU_CATCI ) )
	cXml +=		xTafTag( "codCateg", C87->C87_CODIGO )
Else
	cXml +=		xTafTag( "codCateg", "" )
EndIf

If C8V->( MsSeek( xFilial("C8V") + CUU->CUU_CARCI ) )
	cXml +=		xTafTag( "codCargo", C8V->C8V_CODIGO )
Else
	cXml +=		xTafTag( "codCargo", "" )
EndIf

If C8X->( MsSeek( xFilial("C8X") + CUU->CUU_FUNCI ) )
	cXml +=		xTafTag( "codFuncao", C8X->C8X_CODIGO )
Else
	cXml +=		xTafTag( "codFuncao", "" )
EndIf

If C8Z->( MsSeek( xFilial("C8Z") + CUU->CUU_CBOCI ) )
	cXml +=		xTafTag( "codCBO", C8Z->C8Z_CODIGO )
Else
	cXml +=		xTafTag( "codCBO", "" )
EndIf

cXml +=			"<remuneracao>"
cXml +=				xTafTag( "vlrSalFixo", CUU->CUU_VLSLCI,PesqPict( "CUU", "CUU_VLSLCI" ) )
cXml +=				xTafTag( "unidSalFixo", CUU->CUU_UNSLCI )
cXml +=				xTafTag( "descSalVariavel", CUU->CUU_DSVRCI )
cXml +=			"</remuneracao>"
cXml += 	"</contribIndividual>"

//Informacoes Servidor Público
cXml += 	"<servPubIndConselho>"

If C8V->( MsSeek( xFilial("C8V") + CUU->CUU_CARSP ) )
	cXml +=		xTafTag( "codCargo", C8V->C8V_CODIGO )
Else
	cXml +=		xTafTag( "codCargo", "" )
EndIf

If C8X->( MsSeek( xFilial("C8X") + CUU->CUU_FUNSP ) )
	cXml +=		xTafTag( "codFuncao", C8X->C8X_CODIGO )
Else
	cXml +=		xTafTag( "codFuncao", "" )
EndIf

If C8Z->( MsSeek( xFilial("C8Z") + CUU->CUU_CBOSP ) )
	cXml +=			xTafTag( "codCBO", C8Z->C8Z_CODIGO )
Else
	cXml +=			xTafTag( "codCBO", "" )
EndIf

cXml +=			"<remuneracao>"
cXml +=				xTafTag( "vlrSalFixo", CUU->CUU_VLSLSP,PesqPict( "CUU", "CUU_VLSLSP" ) )
cXml +=				xTafTag( "unidSalFixo", CUU->CUU_UNSLSP )
cXml +=				xTafTag( "descSalVariavel", CUU->CUU_DSVRSP )
cXml +=			"</remuneracao>"
cXml += 	"</servPubIndConselho>"

//Informacoes Estagiario
cXml += 	"<estagiario>"
cXml +=			xTafTag( "natEstagio", CUU->CUU_NATEES )
cXml +=			xTafTag( "nivEstagio", CUU->CUU_NIVEES )
cXml +=			xTafTag( "areaAtuacao", CUU->CUU_AREAES )
cXml +=			xTafTag( "nrApolice", CUU->CUU_NRAPES )
cXml +=			xTafTag( "vlrBolsa", CUU->CUU_VLBLES, PesqPict( "CUU", "CUU_VLBLES" ) )
cXml +=			xTafTag( "dtPrevistaTermino", CUU->CUU_DTTEES )
cXml +=			"<instEnsino>"
cXml +=				xTafTag( "cnpjInstEnsino", CUU->CUU_CNPEES )
cXml +=				xTafTag( "nomeRazao", CUU->CUU_NOMEES )
cXml +=				xTafTag( "descLogradouro", CUU->CUU_LOGEES )
cXml +=				xTafTag( "nrLogradouro", CUU->CUU_NLGEES )
cXml +=				xTafTag( "bairro", CUU->CUU_BAREES )
cXml +=				xTafTag( "cep", CUU->CUU_CEPES )

If C07->( MsSeek( xFilial("C07") + CUU->CUU_MUNES ) )
	If C09->( MsSeek( xFilial("C09") + C07->C07_UF ) )
		cXml +=		xTafTag( "codMunicipio", C09->C09_CODIGO + C07->C07_CODIGO )
		cXml +=		xTafTag( "uf", C09->C09_UF)
	EndIf
EndIf

cXml +=			"</instEnsino>"
cXml +=			"<ageIntegracao>"
cXml +=				xTafTag( "cnpjAgenteIntegracao", CUU->CUU_CNPAES )
cXml +=				xTafTag( "nomeRazao", CUU->CUU_NOMAES )
cXml +=				xTafTag( "descLogradouro", CUU->CUU_LOGAES )
cXml +=				xTafTag( "nrLogradouro", CUU->CUU_NLGAES )
cXml +=				xTafTag( "bairro", CUU->CUU_BARAES )
cXml +=				xTafTag( "cep", CUU->CUU_CEPAES )

If C07->( MsSeek( xFilial("C07") + CUU->CUU_MUNAES ) )
	If C09->( MsSeek( xFilial("C09") + C07->C07_UF ) )
		cXml +=		xTafTag( "codMunicipio", C09->C09_CODIGO + C07->C07_CODIGO )
		cXml +=		xTafTag( "uf", C09->C09_UF )
	EndIf
EndIf

cXml +=			"</ageIntegracao>"
cXml +=			"<coordEstagio>"
cXml +=				xTafTag( "cpfCoordenador", CUU->CUU_CPFCES )
cXml +=				xTafTag( "nomeCoordenador", CUU->CUU_NOMCES )
cXml +=			"</coordEstagio>"
cXml += 	"</estagiario>"
cXml += "</infoTSVAlteracao>"

//Estrutura do cabecalho
cXml := xTafCabXml( cXml, cAlias, cLayout, cReg )

//Executa gravacao do registro
If !lJob
	xTafGerXml( cXml, cLayout )
EndIf

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF277Vld

Validacao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author Felipe C. Seolin
@since 01/11/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF277Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro := {}
Local aDadosUtil := {}
Local cStatus  := ""
Local lValida  := .F.
Default lJob   := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C9V->( Recno() )

lValida := ( C9V->C9V_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"C9V", "000305", "C9V", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

/*
	REGRA_EXISTE_INFO_EMPREGADOR
	REGRA_EXISTE_EVENTO_TSV_INICIO
*/
/*
	If C9V->C9V_EVENTO $ "I|A"

		xVldRegra( "C9V", "REGRA_EVETRAB_VALIDA_OPCAO_FGTS", @aLogErro, { { "C9V_DTFGTS", "C9V_CODCAT", "C9V_DTADMI" } } )

	EndIf
*/
/*
	codCateg
	contribIndividual
	Preencher com o código da categoria do trabalhador, conforme tabela 1
	Validação: Deve ser uma categoria relativa a diretor não empregado ou a cooperado, para a qual tenha havido envio de evento de início.
*/

	AADD(aDadosUtil, {C9V->C9V_ID, C9V->C9V_DTALT, "C9V_DTALT"})
	xVldRegra("C9V","REGRA_TSV_ATIVO_NA_DTEVENTO",@aLogErro, aDadosUtil, "C9V" )
	xVldRegra("C9V","REGRA_EXISTE_EVENTO_TSV_INICIO",@aLogErro, aDadosUtil, "C9V" )

	If !Empty(CUU->CUU_CARCI)
		xValRegTab("C8V",CUU->CUU_CARCI,4,,@aLogErro,/*Data validacao periodo*/, { "C9V", "CUU_CARCI", nRecno } ) //deve ser revisto validacao de periodo
	EndIf

	If !Empty(CUU->CUU_FUNCI)
		xValRegTab("C8X",CUU->CUU_FUNCI,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "CUU_FUNCI", nRecno }) //deve ser revisto validacao de periodo
	EndIf

/*
	dtPrevistaTermino
	estagiario
	Data prevista para o término do estágio
	Validação: Deve ser uma data posterior a data de início do estágio.
*/

	If !Empty(CUU->CUU_MUNES)
		xValRegTab("C07",CUU->CUU_MUNES,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "CUU_MUNES", nRecno }) //deve ser revisto validacao de periodo
	EndIf

	If !Empty(CUU->CUU_UFES)
		xValRegTab("C09",CUU->CUU_UFES,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "CUU_UFES", nRecno }) //deve ser revisto validacao de periodo
	EndIf

	If !Empty(CUU->CUU_MUNAES)
		xValRegTab("C07",CUU->CUU_MUNAES,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "CUU_MUNAES", nRecno }) //deve ser revisto validacao de periodo
	EndIf

	If !Empty(CUU->CUU_UFAES)
		xValRegTab("C09",CUU->CUU_UFAES,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "CUU_UFAES", nRecno }) //deve ser revisto validacao de periodo
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("C9V",.F.)
		C9V->C9V_STATUS := cStatus
		C9V->(MsUnlock())
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)

//-------------------------------------------------------------------
/* /{Protheus.doc} TAF277Chv

Funcao apra validacao da chave unica do registro

@Param:
oModel - Model Utilizado

@Return:
lRet - Status da Validacao 

@author Felipe C. Seolin
@since 03/02/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF277Chv( oModel )

Local nOperation := oModel:GetOperation()
Local lRet       := .T.
Local lInclui    := ( ( nOperation == MODEL_OPERATION_UPDATE .and. lFirstOpe ) .or. ;
						( nOperation == MODEL_OPERATION_UPDATE .and. lExistAlt ) )

//Apenas realizao a operacao quando se tratar de uma operação de inclusao
If lInclui
	lRet := xFunVldUni( "C9V", 7, C9V->C9V_CPF + DToS( FwFldGet( "C9V_DTALT" ) ) + "S2620" + "1" )
EndIf

Return( lRet )
