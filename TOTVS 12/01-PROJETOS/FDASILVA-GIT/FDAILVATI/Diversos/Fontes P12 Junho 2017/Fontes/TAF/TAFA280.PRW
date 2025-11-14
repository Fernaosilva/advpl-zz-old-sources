#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA280.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA280

Cadastro MVC de Trabalhadores Sem Vinculo de Emprego - Termino

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA280()

Local aButtons := {}

Private oBrw      := FwMBrowse():New()
Private lExistAlt := .F.
Private lFirstOpe := .F.

DBSelectArea("C9V")
C9V->( DBSetOrder( 6 ) )

oBrw:SetDescription( "Trabalhadores Sem Vínculo de Emprego - Término"  ) //"Trabalhadores Sem Vínculo de Emprego - Término"
oBrw:SetMenuDef( "TAFA280" )
oBrw:SetCacheView( .F. ) 

oBrw:SetAlias( "C9V" )
oBrw:SetFilterDefault( "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2680'" )

oBrw:AddLegend( "C9V_EVENTO == 'I' ", "GREEN" , "Registro Incluído" ) //"Registro Incluído"
oBrw:AddLegend( "C9V_EVENTO == 'A' ", "YELLOW", "Registro Alterado" ) //"Registro Alterado"
oBrw:AddLegend( "C9V_EVENTO == 'E' ", "RED"   , "Registro Excluído" ) //"Registro Excluído"

If MsSeek( xFilial( "C9V" ) + "S2600" + "1" )
	If !MsSeek( xFilial( "C9V" ) + "S2680" + "1" )
		lFirstOpe := .T.
		aButtons := { { .F., Nil }, { .F., Nil }, { .F., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., "Salvar" }, { .T., "Cancelar" }, { .T., Nil }, { .T., Nil },{ .T., Nil }, { .T. , Nil }, { .T., Nil }, { .T., Nil } } //#"Salvar" #"Cancelar"
		If FwExecView( "Inclusão por FwExecView", "TAFA280VIEW", MODEL_OPERATION_UPDATE, , { || .T. }, , , aButtons ) == 0 //"Inclusão por FwExecView"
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
@since 28/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "" , "TAF280XML" , "1" }, { "" , "TAF280Vld" , "2" }, { "" , "xFunHisAlt( 'C9V' , 'TAFA280' )", "3" } }
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action "VIEWDEF.TAFA280" OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA280", , aFuncao, .F. )

	Add Option aRotina Title "Incluir" Action "VIEWDEF.TAFA280VIEW" Operation 4  Access 0 //"Incluir"
	Add Option aRotina Title "Visualizar" Action "VIEWDEF.TAFA280" Operation 2 Access 0 //"Visualizar"
	Add Option aRotina Title "Alterar" Action "VIEWDEF.TAFA280" Operation 4 Access 0 //"Alterar"
	Add Option aRotina Title "Excluir" Action "VIEWDEF.TAFA280" Operation 5 Access 0 //"Excluir"
	Add Option aRotina Title "Imprimir" Action "VIEWDEF.TAFA280" Operation 8 Access 0 //"Imprimir"
	
EndIf

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruC9V := FwFormStruct( 1, "C9V" )
Local oStruCUU := FwFormStruct( 1, "CUU" )
Local oStruCMK := FwFormStruct( 1, "CMK" )
Local oModel   := MpFormModel():New( "TAFA280", ,{ |oModel| TAF280Chv( oModel ) }, { |oModel| SaveModel( oModel ) } )

lExistAlt := .F.
lFirstOpe := .F.
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC9V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCUU:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCMK:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields( "MODEL_C9V", /*cOwner*/, oStruC9V )

oModel:AddFields( "MODEL_CUU", "MODEL_C9V", oStruCUU )

oStruC9V:SetProperty( "C9V_CPF", MODEL_FIELD_NOUPD , .T.  )

oModel:AddGrid( "MODEL_CMK", "MODEL_CUU", oStruCMK )
oModel:GetModel( "MODEL_CMK" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CMK" ):SetUniqueLine( { "CMK_CODRUB"} )

oModel:SetRelation( "MODEL_CUU",{ { "CUU_FILIAL", "xFilial('CUU')" }, { "CUU_ID", "C9V_ID" }, { "CUU_VERSAO", "C9V_VERSAO" } },CUU->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_CMK",{ { "CMK_FILIAL", "xFilial('CMK')" }, { "CMK_ID", "C9V_ID" }, { "CMK_VERSAO", "C9V_VERSAO" } },CMK->( IndexKey( 1 ) ) )

oModel:GetModel( "MODEL_C9V" ):SetPrimaryKey( { "C9V_CPF" } )

Return( oModel )

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( "TAFA280" )
Local oView    := FWFormView():New()
Local oStruC9V := Nil
Local oStruCUU := Nil
Local oStruCMK := FWFormStruct( 2, "CMK" )
Local cCmpFil  := ""
Local cCmpTSV1 := ""
Local cCmpTSV2 := ""
Local cCmpTSV3 := ""
Local cCmpTSV4 := ""
Local cCmpTSV5 := ""
Local nI       := 0
Local aCmpGrp  := {}

oView:SetModel( oModel )

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador
-------------------------------------------------------------------------------------*/
cCmpFil := "C9V_CPF|"
oStruC9V := FwFormStruct( 2, "C9V", { |x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
					Grupo de campos das Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
cCmpTSV1 := "CUU_DTERAV|"
cCmpTSV2 := "CUU_DTERCI|CUU_CATCI|CUU_DCATCI|CUU_TPDDCI|CUU_DTPDDC|CUU_BCCPCI|CUU_BCIRCI|CUU_BCFGCI|CUU_BCMACI|CUU_VDCPCI|CUU_VPRVCI|CUU_VDESCI|CUU_VLIQCI|"
cCmpTSV3 := "CUU_DTTESP|"
cCmpTSV4 := "CUU_DTTEDS|"
cCmpTSV5 := "CUU_DTERES|"

cCmpFil := cCmpTSV1 + cCmpTSV2 + cCmpTSV3 + cCmpTSV4 + cCmpTSV5
oStruCUU := FwFormStruct( 2, "CUU", { |x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
oStruC9V:AddGroup( "GRP_TRABALHADOR", "Informações de Término", "", 1 ) //"Informações de Término"

cCmpFil := "C9V_CPF|"
aCmpGrp := StrToKarr( cCmpFil, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC9V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TRABALHADOR" )
Next nI

/*-----------------------------------------------------------------------------------
				Grupo de campos do Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
oStruCUU:AddGroup( "GRP_TSV_01", "Trabalhador Avulso", "", 1 ) //"Trabalhador Avulso"
oStruCUU:AddGroup( "GRP_TSV_02", "Contribuinte Individual", "", 1 ) //"Contribuinte Individual"
oStruCUU:AddGroup( "GRP_TSV_03", "Servidor Público", "", 1 ) //"Servidor Público"
oStruCUU:AddGroup( "GRP_TSV_04", "Dirigente Sindical", "", 1 ) //"Dirigente Sindical"
oStruCUU:AddGroup( "GRP_TSV_05", "Estagiário", "", 1 ) //"Estagiário"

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

aCmpGrp := StrToKArr( cCmpTSV4, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUU:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_04" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV5, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUU:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_05" )
Next nI

/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_C9V", oStruC9V, "MODEL_C9V" )
oView:AddField( "VIEW_CUU", oStruCUU, "MODEL_CUU" )
oView:AddGrid( "VIEW_CMK", oStruCMK, "MODEL_CMK" )

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox( "PAINEL_PRINCIPAL", 100 )
oView:CreateFolder( "FOLDER_PRINCIPAL", "PAINEL_PRINCIPAL" )

oView:AddSheet( "FOLDER_PRINCIPAL", "ABA01", "Sem Vínculo - Informações do Contrato" ) //"Sem Vínculo - Informações do Contrato"

oView:CreateHorizontalBox( "C9V", 10, , , "FOLDER_PRINCIPAL" , "ABA01" )
oView:CreateHorizontalBox( "CUU", 65, , , "FOLDER_PRINCIPAL" , "ABA01" )
oView:CreateHorizontalBox( "CMK", 25, , , "FOLDER_PRINCIPAL" , "ABA01" )

/*-----------------------------------------------------------------------------------
						Amarracao para exibicao das informacoes
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_C9V", "C9V" )
oView:SetOwnerView( "VIEW_CUU", "CUU" )
oView:SetOwnerView( "VIEW_CMK", "CMK" )

///Tratamento para que alguns campos de controle interno não sejam exibidos na tela
//lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

Return( oView )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cChvRegAnt := ""

Local aGrava     := {}
Local aGravaCUU  := {}
Local aGravaCMK  := {}

Local nOperation := oModel:GetOperation()

Local oModelC9V := oModel:GetModel( "MODEL_C9V" )
Local oModelCUU := oModel:GetModel( "MODEL_CUU" )
Local oModelCMK := oModel:GetModel( "MODEL_CMK" )

Local lInclui := ( ( nOperation == MODEL_OPERATION_UPDATE .and. lFirstOpe ) .or. ;
						( nOperation == MODEL_OPERATION_UPDATE .and. lExistAlt ) )

Local lRetorno	:= .T.

Begin Transaction

	If lInclui

		//Funcao para carregar os valores correntes do cadastro
		TAF280Carr( oModelC9V, oModelCUU, oModelCMK, @aGrava, @aGravaCUU, @aGravaCMK )

		//Esta funcao desativa o model corrente e inicia a operacao de inclusao das operacoes realizadas
		TAF280Comm( oModel, oModelC9V, oModelCUU, oModelCMK, aGrava, aGravaCUU, aGravaCMK, lInclui )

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
					TAF280Carr( oModelC9V, oModelCUU, oModelCMK, @aGrava, @aGravaCUU, @aGravaCMK )

					//Seto o registro corrente como Inativo
					FAltRegAnt( "C9V", "2" )

					//Esta funcao desativa o model corrente e inicia a operação de inclusao das operacoes realizadas
					TAF280Comm( oModel, oModelC9V, oModelCUU, oModelCMK, aGrava, aGravaCUU, aGravaCMK, lInclui )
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
/*{Protheus.doc} TAF280Carr

Funcao que armazena nos arrays as informacoes correntes do cadastro

@Param

oModelC9V - Model da tabela C9V
oModelCUU - Model da tabela CUU
oModelCMK - Model da tabela CMK
aGrava    - Array que armazena as informacoes da tabela C9V
aGravaCUU - Array que armazena as informacoes da tabela CUU
aGravaCMK - Array que armazena as informacoes da tabela CMK

@Return .T.

@Author Felipe C. Seolin
@Since 04/02/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF280Carr( oModelC9V, oModelCUU, oModelCMK, aGrava, aGravaCUU, aGravaCMK )

Local nI := 0

For nI := 1 to Len( oModelC9V:aDataModel[1] )
	aAdd( aGrava, { oModelC9V:aDataModel[1,nI,1], oModelC9V:aDataModel[1,nI,2] } )
Next nI

For nI := 1 to Len( oModelCUU:aDataModel[1] )
	aAdd( aGravaCUU, { oModelCUU:aDataModel[1,nI,1], oModelCUU:aDataModel[1,nI,2] } )
Next nI

For nI := 1 to oModelCMK:Length()
	oModelCMK:GoLine( nI )

	If !oModelCMK:IsDeleted()
		aAdd( aGravaCMK, { oModelCMK:GetValue( "CMK_CODRUB" ),;
							oModelCMK:GetValue( "CMK_QTDRUB" ),;
							oModelCMK:GetValue( "CMK_VLRUNI" ),;
							oModelCMK:GetValue( "CMK_VLRRUB" ) } )
	EndIf
Next nI

Return()

//-------------------------------------------------------------------
/*{Protheus.doc} TAF280Comm

Funcao que realiza a gravacao das informacoes

@Param

oModel    - Model que esta sendo editado
oModelC9V - Model da tabela C9V
oModelCUU - Model da tabela CUU
oModelCMK - Model da tabela CMK
aGrava    - Array que armazena as informações da tabela C9V
aGravaCUU - Array que armazena as informações da tabela CUU
aGravaCMK - Array que armazena as informações da tabela CMK
lFirsOpe  - Indica se a operacao que esta sendo realizada se refere a uma inclusao, neste caso os campos
			de controle de rastro nao devem ser gravados

@Return .T.

@Author Felipe C. Seolin
@Since 04/02/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF280Comm( oModel, oModelC9V, oModelCUU, oModelCMK, aGrava, aGravaCUU, aGravaCMK, lFirsOpe )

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

For nI := 1 to Len( aGravaCMK )
	If nI > 1
		oModelCMK:AddLine()
	EndIf

	oModel:LoadValue( "MODEL_CMK", "CMK_CODRUB", aGravaCMK[nI,1] )
	oModel:LoadValue( "MODEL_CMK", "CMK_QTDRUB", aGravaCMK[nI,2] )
	oModel:LoadValue( "MODEL_CMK", "CMK_VLRUNI", aGravaCMK[nI,3] )
	oModel:LoadValue( "MODEL_CMK", "CMK_VLRRUB", aGravaCMK[nI,4] )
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
	oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2680" )
	oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "I" )
EndIf

FwFormCommit( oModel )

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF280Cad

Regras cadastrais para gravacao das informacoes do registro S-2680 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin
@since 04/02/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF280Cad( cCabec )

Local aRull  := {}

aAdd( aRull, { "C9V_CPF"  , cCabec + "/infoTSVTermino/cpfTrab"    , "C", .F. } )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF280Rul

Regras para gravacao das informacoes do registro S-2680 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF280Rul( cCabec )

Local aRull  := {}

//Informacoes Trabalhador Avulso
aAdd( aRull, { "CUU_DTERAV", cCabec + "/infoTSVTermino/trabalhadorAvulso/dtTermino","D", .F. } )

//Informacoes Contribuinte Individual
aAdd( aRull, { "CUU_CATCI" , FGetIdInt( "codCateg"  , "", cCabec + "/infoTSVTermino/contribIndividual/codCateg"  ),"C", .T.} )
aAdd( aRull, { "CUU_DTERCI", cCabec + "/infoTSVTermino/contribIndividual/dtTermino"                                ,"D", .F.} )
aAdd( aRull, { "CUU_TPDDCI", FGetIdInt( "tpDesligDiretorNaoEmpregado" , "",;
                                        cCabec + "/infoTSVTermino/contribIndividual/tpDesligDiretorNaoEmpregado" ) ,"C", .T.} )
aAdd( aRull, { "CUU_BCCPCI", cCabec + "/infoTSVTermino/contribIndividual/verbasRescisorias/bcCP"                   ,"N", .F. } )
aAdd( aRull, { "CUU_BCIRCI", cCabec + "/infoTSVTermino/contribIndividual/verbasRescisorias/bcIRRF"                 ,"N", .F. } )
aAdd( aRull, { "CUU_BCFGCI", cCabec + "/infoTSVTermino/contribIndividual/verbasRescisorias/bcFGTS"                 ,"N", .F. } )
aAdd( aRull, { "CUU_BCMACI", cCabec + "/infoTSVTermino/contribIndividual/verbasRescisorias/bcFgtsMesAnt"           ,"N", .F. } )
aAdd( aRull, { "CUU_VDCPCI", cCabec + "/infoTSVTermino/contribIndividual/verbasRescisorias/descCP"                 ,"N", .F. } )
aAdd( aRull, { "CUU_VPRVCI", cCabec + "/infoTSVTermino/contribIndividual/verbasRescisorias/vlrProventos"           ,"N", .F. } )
aAdd( aRull, { "CUU_VDESCI", cCabec + "/infoTSVTermino/contribIndividual/verbasRescisorias/vlrDescontos"           ,"N", .F. } )
aAdd( aRull, { "CUU_VLIQCI", cCabec + "/infoTSVTermino/contribIndividual/verbasRescisorias/vlrLiquido"             ,"N", .F. } )

//Informacoes Trabalhador Avulso
aAdd( aRull, { "CUU_DTTESP", cCabec + "/infoTSVTermino/servPubIndConselho/dtTermino", "D", .F. } )

//Informacoes Trabalhador Avulso
aAdd( aRull, { "CUU_DTTEDS", cCabec + "/infoTSVTermino/dirigenteSindical/dtTermino", "D", .F. } )

//Informacoes Trabalhador Avulso
aAdd( aRull, { "CUU_DTERES", cCabec + "/infoTSVTermino/estagiario/dtTermino", "D", .F. } )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF280Grv    

Funcao de gravacao para atender o registro S-2680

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
@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF280Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd  := "|C9V_FILIAL|C9V_ID|C9V_VERSAO|C9V_VERANT|C9V_PROTUL|C9V_PROTPN|C9V_EVENTO|C9V_STATUS|C9V_ATIVO|"
Local cCabec      := "/eSocial/evtTSVTermino"
Local cCMKPath    := ""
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
aAdd( aChave, { "C", "C9V_CPF"   , cCabec + "/infoTSVTermino/cpfTrab", .F. } )
aAdd( aChave, { "C", "C9V_NOMEVE", "S2680"                           , .T. } )

Begin Transaction

	//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
	aRulesCad := TAF280Cad( cCabec )

	//Carrego array com os campos De/Para de gravacao das informacoes ( Sem Vinculo )
	aRulesTSV := TAF280Rul( cCabec )

	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( "C9V", 7, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA280", cCmpsNoUpd )

		//Caso se trate de uma inclusão gravo o evento na tabela C9V
		If nOpc == 3
			oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2680" )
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

			//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Cadastro de Descrição da Atividade )
			cCMKPath := cCabec + "infoTSVTermino/contribIndividual/verbasRescisorias/itensRemuneracao[1]"

			If nOpc == 4 .and. oDados:XPathHasNode( cCMKPath )
				For nI := 1 to oModel:GetModel( "MODEL_CMK" ):Length()
					oModel:GetModel( "MODEL_CMK" ):GoLine( nI )
					oModel:GetModel( "MODEL_CMK" ):DeleteLine()
				Next nI
			EndIf

			//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Descrição da Atividade )
			nI := 1
			While oDados:XPathHasNode(cCabec + "infoTSVTermino/contribIndividual/verbasRescisorias/itensRemuneracao[" + cValToChar( nI )+ "]" )
				If nOpc == 4 .or. nI > 1
					oModel:GetModel( "MODEL_CMK" ):lValid:= .T.
					oModel:GetModel( "MODEL_CMK" ):AddLine()
				EndIf

				oModel:LoadValue( "MODEL_CMK", "CMK_CODRUB", FTafGetVal( FGetIdInt( "codRubrica", "", cCabec + "infoTSVTermino/contribIndividual/verbasRescisorias/itensRemuneracao[" + cValToChar( nI ) + "]/codRubrica"), "C", .T., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CMK", "CMK_QTDRUB", FTafGetVal( cCabec + "infoTSVTermino/contribIndividual/verbasRescisorias/itensRemuneracao[" + cValToChar( nI ) + "]/qtdRubrica"                               , "N", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CMK", "CMK_VLRUNI", FTafGetVal( cCabec + "infoTSVTermino/contribIndividual/verbasRescisorias/itensRemuneracao[" + cValToChar( nI ) + "]/vlrUnitario"                              , "N", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CMK", "CMK_VLRRUB", FTafGetVal( cCabec + "infoTSVTermino/contribIndividual/verbasRescisorias/itensRemuneracao[" + cValToChar( nI ) + "]/vlrRubrica"                               , "N", .F., @aIncons, .F. ) )

				nI ++
			EndDo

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
/*/{Protheus.doc} TAF280Xml

Funcao de geracao do XML para atender os registros S-2680.
Quando a rotina for chamada o registro deve estar posicionado.

@Param:
cAlias  - Alias da Tabela
nRecno  - Recno do Registro corrente
nOpc    - Operacao a ser realizada
lJob    - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2680

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF280Xml( cAlias, nRecno, nOpc, lJob)

Local cXml    := ""
Local cReg    := "TSVTermino"
Local cLayout := "2680"

Default lJob  := .F.

DBSelectArea("CUU")
CUU->( DBSetOrder( 1 ) )

DBSelectArea("C87")
C87->( DBSetOrder( 1 ) )

DBSelectArea("CML")
CML->( DBSetOrder( 1 ) )

DBSelectArea("CMK")
CMK->( DBSetOrder( 1 ) )

DBSelectArea("C8R")
C8R->( DBSetOrder( 1 ) )

//Posiciono no vinculo referente ao trabalhador
CUU->( MsSeek( xFilial("CUU") + C9V->( C9V_ID + C9V_VERSAO ) ) )

cXml += "<infoTSVTermino>"
cXml +=		xTafTag( "cpfTrab", C9V->C9V_CPF )
cXml +=		xTafTag( "nisTrab", C9V->C9V_NIS )

//Informacoes Trabalhador Avulso
cXml += 	"<trabalhadorAvulso>"
cXml +=			xTafTag( "dtTermino", CUU->CUU_DTERAV )
cXml += 	"</trabalhadorAvulso>"

//Informacoes Contribuinte Individual
cXml += 	"<contribIndividual>"

If C87->( MsSeek( xFilial("C87") + CUU->CUU_CATCI ) )
	cXml +=		xTafTag( "codCateg", C87->C87_CODIGO )
EndIf

cXml +=			xTafTag( "dtTermino", CUU->CUU_DTERCI )

If CML->( MsSeek( xFilial("CML") + CUU->CUU_TPDDCI ) )
	cXml +=		xTafTag( "tpDesligDiretorNaoEmpregado", CML->CML_CODIGO )
EndIf

cXml += 		"<verbasRescisorias>"
cXml +=				xTafTag( "bcCP"        , CUU->CUU_BCCPCI, PesqPict( "CUU", "CUU_BCCPCI" ) )
cXml +=				xTafTag( "bcIRRF"      , CUU->CUU_BCIRCI, PesqPict( "CUU", "CUU_BCIRCI" ) )
cXml +=				xTafTag( "bcFGTS"      , CUU->CUU_BCFGCI, PesqPict( "CUU", "CUU_BCFGCI" ) )
cXml +=				xTafTag( "bcFgtsMesAnt", CUU->CUU_BCMACI, PesqPict( "CUU", "CUU_BCMACI" ) )
cXml +=				xTafTag( "descCP"      , CUU->CUU_VDCPCI, PesqPict( "CUU", "CUU_VDCPCI" ) )
cXml +=				xTafTag( "vlrProventos", CUU->CUU_VPRVCI, PesqPict( "CUU", "CUU_VPRVCI" ) )
cXml +=				xTafTag( "vlrDescontos", CUU->CUU_VDESCI, PesqPict( "CUU", "CUU_VDESCI" ) )
cXml +=				xTafTag( "vlrLiquido"  , CUU->CUU_VLIQCI, PesqPict( "CUU", "CUU_VLIQCI" ) )

If CMK->( MsSeek( xFilial("CMK") + CUU->( CUU_ID + CUU_VERSAO ) ) )
	While CMK->(!Eof()) .and. CMK->( CMK_FILIAL + CMK_ID + CMK_VERSAO ) == xFilial("CMK") + CUU->( CUU_ID + CUU_VERSAO )
		cXml +=		"<itensRemuneracao>"

		If C8R->( MsSeek( xFilial("C8R") + CMK->CMK_CODRUB ) )
			cXml +=		xTafTag( "codRubrica", C8R->C8R_CODRUB )
		EndIf

		cXml +=			xTafTag( "qtdRubrica" , CMK->CMK_QTDRUB )
		cXml +=			xTafTag( "vlrUnitario", CMK->CMK_VLRUNI, PesqPict( "CMK", "CMK_VLRUNI" ) )
		cXml +=			xTafTag( "vlrRubrica" , CMK->CMK_VLRRUB, PesqPict( "CMK", "CMK_VLRRUB" ) )
		cXml +=		"</itensRemuneracao>"

		CMK->( DBSkip() )
	EndDo
EndIf

cXml += 		"</verbasRescisorias>"
cXml += 	"</contribIndividual>"

//Informacoes Servidor Público
cXml += 	"<servPubIndConselho>"
cXml +=			xTafTag( "dtTermino", CUU->CUU_DTTESP )
cXml += 	"</servPubIndConselho>"

//Informacoes Dirigente Sindical
cXml += 	"<dirigenteSindical>"
cXml +=			xTafTag( "dtTermino", CUU->CUU_DTTEDS )
cXml += 	"</dirigenteSindical>"

//Informacoes Estagiario
cXml += 	"<estagiario>"
cXml +=			xTafTag( "dtTermino", CUU->CUU_DTERES )
cXml += 	"</estagiario>"
cXml += "</infoTSVTermino>"

//Estrutura do cabecalho
cXml := xTafCabXml( cXml, cAlias, cLayout, cReg )

//Executa gravacao do registro
If !lJob
	xTafGerXml( cXml, cLayout )
EndIf

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF280Vld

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
Function TAF280Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro := {}
Local aDadosUtil := {}
Local cStatus  := ""
Local lValida  := .F.

Default lJob   := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C9V->( Recno() )

lValida := ( C9V->C9V_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"C9V_ID", "000305", "C9V", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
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

	If !Empty(CUU->CUU_DTERAV)
		AADD(aDadosUtil, {C9V->C9V_ID, CUU->CUU_DTERAV, "CUU_DTERAV"})
		xVldRegra("C9V","REGRA_TSV_ATIVO_NA_DTEVENTO",@aLogErro, aDadosUtil, "C9V" )
		xVldRegra("C9V","REGRA_EXISTE_EVENTO_TSV_INICIO",@aLogErro, aDadosUtil, "C9V")
	ElseIf !Empty(CUU->CUU_DTERCI)
		AADD(aDadosUtil, {C9V->C9V_ID, CUU->CUU_DTERCI, "CUU_DTERCI"})
		xVldRegra("C9V","REGRA_TSV_ATIVO_NA_DTEVENTO",@aLogErro, aDadosUtil, "C9V")
		xVldRegra("C9V","REGRA_EXISTE_EVENTO_TSV_INICIO",@aLogErro, aDadosUtil, "C9V")
	ElseIf !Empty(CUU->CUU_DTTESP)
		AADD(aDadosUtil, {C9V->C9V_ID, CUU->CUU_DTTESP, "CUU_DTTESP"})
		xVldRegra("C9V","REGRA_TSV_ATIVO_NA_DTEVENTO",@aLogErro, aDadosUtil, "C9V")
		xVldRegra("C9V","REGRA_EXISTE_EVENTO_TSV_INICIO",@aLogErro, aDadosUtil, "C9V")
	ElseIf !Empty(CUU->CUU_DTTEDS)
		AADD(aDadosUtil, {C9V->C9V_ID, CUU->CUU_DTTEDS, "CUU_DTTEDS"})
		xVldRegra("C9V","REGRA_TSV_ATIVO_NA_DTEVENTO",@aLogErro, aDadosUtil, "C9V")
		xVldRegra("C9V","REGRA_EXISTE_EVENTO_TSV_INICIO",@aLogErro, aDadosUtil, "C9V")
	ElseIf !Empty(CUU->CUU_DTERES)
		AADD(aDadosUtil, {C9V->C9V_ID, CUU->CUU_DTERES, "CUU_DTERES"})
		xVldRegra("C9V","REGRA_TSV_ATIVO_NA_DTEVENTO",@aLogErro, aDadosUtil, "C9V")
		xVldRegra("C9V","REGRA_EXISTE_EVENTO_TSV_INICIO",@aLogErro, aDadosUtil, "C9V")
	EndIf 

	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("C9V",.F.)
		C9V->C9V_STATUS := cStatus
		C9V->(MsUnlock())
	EndIf

EndIf

//Nao apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)

//-------------------------------------------------------------------
/* /{Protheus.doc} TAF280Chv

Funcao apra validacao da chave unica do registro

@Param:
oModel - Model Utilizado

@Return:
lRet - Status da Validacao 

@author Felipe C. Seolin
@since 04/02/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF280Chv( oModel )

Local nOperation := oModel:GetOperation()
Local lRet       := .T.
Local lInclui    := ( ( nOperation == MODEL_OPERATION_UPDATE .and. lFirstOpe ) .or. ;
						( nOperation == MODEL_OPERATION_UPDATE .and. lExistAlt ) )

//Apenas realizao a operacao quando se tratar de uma operação de inclusao
If lInclui
	lRet := xFunVldUni( "C9V", 4, C9V->C9V_CPF + "S2680" + "1" )
EndIf

Return( lRet )