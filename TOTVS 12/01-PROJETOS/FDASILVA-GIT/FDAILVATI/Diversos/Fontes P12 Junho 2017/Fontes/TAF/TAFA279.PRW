#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA279.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA279

Cadastro MVC de Trabalhadores Sem Vinculo de Emprego - Inicio

@author Felipe C. Seolin
@since 25/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA279()

Local oBrw := FwMBrowse():New()

oBrw:SetDescription( STR0001 ) //"Trabalhador Sem Vínculo de Emprego - Início"
oBrw:SetAlias( "C9V" )
oBrw:SetMenuDef( "TAFA279" )
oBrw:SetFilterDefault( "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2600'" )
oBrw:AddLegend( "C9V_EVENTO == 'I' ", "GREEN" , STR0002 ) //"Registro Incluído"
oBrw:AddLegend( "C9V_EVENTO == 'A' ", "YELLOW", STR0003 ) //"Registro Alterado"
oBrw:AddLegend( "C9V_EVENTO == 'E' ", "RED"   , STR0004 ) //"Registro Excluído"

oBrw:Activate()

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Felipe C. Seolin
@since 25/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "", "TAF279XML", "1" }, { "", "TAF279Vld", "2" }, { "", "xFunHisAlt( 'C9V' , 'TAFA279' )", "3" } }

Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.TAFA279' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina := xFunMnuTAF( "TAFA279", , aFuncao ) 
EndIf

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Felipe C. Seolin
@since 25/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruC9V := FwFormStruct( 1, "C9V" )
Local oStruC9Y := FwFormStruct( 1, "C9Y" )
Local oStruCUU := FwFormStruct( 1, "CUU" )
Local oModel   := MpFormModel():New( "TAFA279", , , { |oModel| SaveModel( oModel ) } )

//Indica se o Model devera ser validado quando realizada operações
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC9V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruC9Y:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCUU:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

//C9V - Informacoes genericas do trabalhador
oModel:AddFields( "MODEL_C9V", /*cOwner*/, oStruC9V )

//CUU - Informacoes Trabalhador Sem Vinculo
oModel:AddFields( "MODEL_CUU", "MODEL_C9V", oStruCUU )

//C9Y - Cadastro de Dependentes
oModel:AddGrid( "MODEL_C9Y", "MODEL_C9V", oStruC9Y )
oModel:GetModel( "MODEL_C9Y" ):SetOptional( .T. )
oModel:GetModel( "MODEL_C9Y" ):SetUniqueLine( { "C9Y_IDDEP" } )

/*-----------------------------------------------------------------
Abaixo realiza-se a amarracao das tabelas, no caso deste cadastro
a tabela CUU nao eh filha da tabela C9V, porem por questoes de
normalizacao as informacoes foram desmembradas em duas tabelas.
-----------------------------------------------------------------*/

oModel:SetRelation( "MODEL_C9Y", { { "C9Y_FILIAL", "xFilial('C9Y')" }, { "C9Y_ID", "C9V_ID" }, { "C9Y_VERSAO", "C9V_VERSAO" }, { "C9Y_NOMEVE", "C9V_NOMEVE" } },C9Y->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_CUU", { { "CUU_FILIAL", "xFilial('CUU')" }, { "CUU_ID", "C9V_ID" }, { "CUU_VERSAO", "C9V_VERSAO" } },CUU->( IndexKey( 1 ) ) )

//Define a chave única de gravação das informações
oModel:GetModel( "MODEL_C9V" ):SetPrimaryKey( { "C9V_CPF" } )

Return( oModel )

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Felipe C. Seolin
@since 25/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local oModel    := FWLoadModel( "TAFA279" )
Local oView     := FWFormView():New()
Local oStruC9Va := Nil
Local oStruC9Vb := Nil
Local oStruC9Vc := Nil
Local oStruC9Y  := FWFormStruct( 2, "C9Y" )
Local oStruCUU  := Nil

Local cCmpFil   := ""
Local cGrpTra1  := ""
Local cGrpTra2  := ""
Local cGrpTra3  := ""
Local cGrpTra4  := ""
Local cGrpTra5  := ""
Local cGrpTra6  := ""
Local cCmpTSV1  := ""
Local cCmpTSV2  := ""
Local cCmpTSV3  := ""
Local cCmpTSV4  := ""
Local cCmpTSV5  := ""

Local nI        := 0

Local aCmpGrp   := {}

oView:SetModel( oModel )

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador
-------------------------------------------------------------------------------------*/
cGrpTra1 := "C9V_ID|C9V_VERSAO|C9V_VERANT|C9V_PROTUL|C9V_PROTPN|C9V_EVENTO|C9V_ATIVO|C9V_CPF|C9V_NOME|C9V_SEXO|C9V_RCCOR|C9V_ESTCIV|C9V_GRINST|C9V_DGRINS|"
cGrpTra2 := "C9V_DTNASC|C9V_CODPAI|C9V_DCODPA|C9V_CODUF|C9V_DCODUF|C9V_CODMUN|C9V_DCODMU|C9V_PAINAC|C9V_DPAINA|C9V_NOMMAE|C9V_NOMPAI|"
cGrpTra3 := "C9V_NIS|C9V_NRCTPS|C9V_SERCTP|C9V_UFCTPS|C9V_DUFCTP|C9V_NRRIC|C9V_OREMRI|C9V_DTEXRI|C9V_NRRG|C9V_OREMRG|C9V_DTEMRG|C9V_NRRNE|C9V_OREMRN|C9V_DTEMRN|C9V_NUMOC|C9V_OREMOC|C9V_DTEXOC|C9V_DTVLOC|C9V_NRCNH|C9V_OREMCN|C9V_DTEXCN|C9V_DTVLCN|"
cGrpTra4 := "C9V_PAIS|C9V_DPAIS|C9V_UF|C9V_DUF|C9V_MUN|C9V_DMUN|C9V_NOMCID|C9V_TPLOGR|C9V_DTPLOG|C9V_LOGRAD|C9V_NRLOG|C9V_COMLOG|C9V_BAIRRO|C9V_CEP|"
cGrpTra5 := "C9V_DDDFPR|C9V_FONPRC|C9V_DDDFAL|C9V_FONALT|C9V_EMAILP|C9V_EMAILA|"
cGrpTra6 := "C9V_PROTUL|"

cCmpFil := cGrpTra1 + cGrpTra2 + cGrpTra3 + cGrpTra4 + cGrpTra5
oStruC9Va := FwFormStruct( 2, "C9V",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes do Trabalhador

cCmpFil := "C9V_DTCHEG|C9V_DTNATU|C9V_CASBRA|C9V_FILBRA|"
oStruC9Vb := FwFormStruct( 2, "C9V",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes de Trabalhador Estrangeiro

cCmpFil := "C9V_DEFINT|C9V_DEFFIS|C9V_DEFMOT|C9V_DEFVIS|C9V_DEFAUD|C9V_REABIL|C9V_DEFMEN|C9V_OBSDEF|"
oStruC9Vc := FwFormStruct( 2, "C9V",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes de Deficiencias

/*-----------------------------------------------------------------------------------
					Grupo de campos das Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
cCmpTSV1 := "CUU_DTINAV|CUU_CATAV|CUU_DCATAV|"
cCmpTSV2 := "CUU_DTINCI|CUU_CATCI|CUU_DCATCI|CUU_CARCI|CUU_DCARCI|CUU_FUNCI|CUU_DFUNCI|CUU_CBOCI|CUU_DCBOCI|CUU_VLSLCI|CUU_UNSLCI|CUU_DSVRCI|CUU_OPFGCI|CUU_DTFGCI|"
cCmpTSV3 := "CUU_DTINSP|CUU_CATSP|CUU_DCATSP|CUU_CARSP|CUU_DCARSP|CUU_FUNSP|CUU_DFUNSP|CUU_CBOSP|CUU_DCBOSP|CUU_VLSLSP|CUU_UNSLSP|CUU_DSVRSP|"
cCmpTSV4 := "CUU_DTINDS|CUU_CATDS|CUU_DCATDS|CUU_CATODS|CUU_DCATOD|CUU_CNPJDS|CUU_DTADDS|CUU_MATODS|"
cCmpTSV5 := "CUU_DTINES|CUU_CATES|CUU_DCATES|CUU_NATEES|CUU_NIVEES|CUU_AREAES|CUU_NRAPES|CUU_VLBLES|CUU_DTTEES|CUU_CNPEES|CUU_NOMEES|CUU_LOGEES|CUU_NLGEES|CUU_BAREES|CUU_CEPES|CUU_UFES|CUU_DUFES|CUU_MUNES|CUU_DMUNES|CUU_CNPAES|CUU_NOMAES|CUU_LOGAES|CUU_NLGAES|CUU_BARAES|CUU_CEPAES|CUU_UFAES|CUU_DUFAES|CUU_MUNAES|CUU_DMUNAE|CUU_CPFCES|CUU_NOMCES|"

cCmpFil := cCmpTSV1 + cCmpTSV2 + cCmpTSV3 + cCmpTSV4 + cCmpTSV5
oStruCUU := FwFormStruct( 2, "CUU", { |x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
oStruC9Va:AddGroup( "GRP_TRABALHADOR_01", STR0006, "", 1 ) //"Dados do Trabalhador"
oStruC9Va:AddGroup( "GRP_TRABALHADOR_02", STR0007, "", 1 ) //"Informações de Nascimento"
oStruC9Va:AddGroup( "GRP_TRABALHADOR_03", STR0008, "", 1 ) //"Documentos"
oStruC9Va:AddGroup( "GRP_TRABALHADOR_04", STR0009, "", 1 ) //"Endereço"
oStruC9Va:AddGroup( "GRP_TRABALHADOR_05", STR0010, "", 1 ) //"Informações do Contato"
oStruC9Va:AddGroup( "GRP_TRABALHADOR_06", STR0011, "", 1 ) //"Informações de Transmissão"

aCmpGrp := StrToKArr( cGrpTra1, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC9Va:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TRABALHADOR_01" )
Next nI

aCmpGrp := StrToKArr( cGrpTra2, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC9Va:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TRABALHADOR_02" )
Next nI

aCmpGrp := StrToKArr( cGrpTra3, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC9Va:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TRABALHADOR_03" )
Next nI

aCmpGrp := StrToKArr( cGrpTra4, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC9Va:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TRABALHADOR_04" )
Next nI

aCmpGrp := StrToKArr( cGrpTra5, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC9Va:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TRABALHADOR_05" )
Next nI

aCmpGrp := StrToKArr( cGrpTra6, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC9Va:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TRABALHADOR_06" )
Next nI

/*-----------------------------------------------------------------------------------
				Grupo de campos do Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/

oStruCUU:AddGroup( "GRP_TSV_01", STR0012, "", 1 ) //"Trabalhador Avulso"
oStruCUU:AddGroup( "GRP_TSV_02", STR0013, "", 1 ) //"Contribuinte Individual"
oStruCUU:AddGroup( "GRP_TSV_03", STR0014, "", 1 ) //"Servidor Público"
oStruCUU:AddGroup( "GRP_TSV_04", STR0015, "", 1 ) //"Dirigente Sindical"
oStruCUU:AddGroup( "GRP_TSV_05", STR0016, "", 1 ) //"Estagiário"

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
oView:AddField( "VIEW_C9Va", oStruC9Va, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vb", oStruC9Vb, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vc", oStruC9Vc, "MODEL_C9V" )

oView:AddField( "VIEW_CUU", oStruCUU, "MODEL_CUU" )

oView:AddGrid( "VIEW_C9Y", oStruC9Y, "MODEL_C9Y" )
oView:AddIncrementField( "VIEW_C9Y", "C9Y_IDDEP" )

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox( "PAINEL_PRINCIPAL", 100 )
oView:CreateFolder( "FOLDER_PRINCIPAL", "PAINEL_PRINCIPAL" )

oView:AddSheet( "FOLDER_PRINCIPAL", "ABA01", STR0017 ) //"Trabalhador"

	oView:CreateHorizontalBox( "PAINEL_TRABALHADOR", 100, , , "FOLDER_PRINCIPAL", "ABA01" )
	oView:CreateFolder( "TRABALHADOR", "PAINEL_TRABALHADOR" )

	oView:AddSheet( "TRABALHADOR", "ABA01", STR0018 ) //"Informações do Trabalhador"
	oView:CreateHorizontalBox( "C9Va", 100, , , "TRABALHADOR", "ABA01" )

	oView:AddSheet( "TRABALHADOR", "ABA02", STR0019 ) //"Informações de Trabalhador Estrangeiro"
	oView:CreateHorizontalBox( "C9Vb", 100, , , "TRABALHADOR", "ABA02" )

	oView:AddSheet( "TRABALHADOR", "ABA03", STR0020 ) //"Informações Deficiência"
	oView:CreateHorizontalBox( "C9Vc", 100, , , "TRABALHADOR", "ABA03" )

	oView:AddSheet( "TRABALHADOR", "ABA05", STR0021 ) //"Dependentes"
	oView:CreateHorizontalBox( "C9Y", 100, , , "TRABALHADOR", "ABA05" )
	
oView:AddSheet( "FOLDER_PRINCIPAL", "ABA02", STR0022 )//"Sem Vínculo"

	oView:CreateHorizontalBox( "PAINEL_VINCULO", 100, , , "FOLDER_PRINCIPAL", "ABA02" )
	oView:CreateFolder( "VINCULO", "PAINEL_VINCULO" )

	oView:AddSheet( "VINCULO", "ABA01", STR0023 ) //"Informações do Trabalhador Sem Vínculo"
	oView:CreateHorizontalBox( "CUU", 100, , , "VINCULO", "ABA01" )


/*-----------------------------------------------------------------------------------
						Amarracao para exibicao das informacoes
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_C9Va", "C9Va" )
oView:SetOwnerView( "VIEW_C9Vb", "C9Vb" )
oView:SetOwnerView( "VIEW_C9Vc", "C9Vc" )
oView:SetOwnerView( "VIEW_CUU", "CUU" )
oView:SetOwnerView( "VIEW_C9Y", "C9Y" )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr( @oStruC9Va, "C9V" )
EndIf

Return( oView )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param oModel -> Modelo de dados

@Return .T.

@Author Felipe C. Seolin
@Since 25/10/2013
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
Local aGravaC9Y  := {}
Local aGravaCUU  := {}

Local oModelC9V  := Nil
Local oModelC9Y  := Nil
Local oModelCUU  := Nil

Local lRetorno	:= .T.

Begin Transaction

	//Inclusao Manual do Evento
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( "MODEL_C9V", "C9V_VERSAO", xFunGetVer() )
		oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2600" )
		FwFormCommit( oModel )

	//Alteracao ou exclusao Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE

		//Posicionando no registro para que nao ocorra erros durante o processo de validacao
	    C9V->( DBSetOrder( 2 ) )
	    If C9V->( MsSeek( xFilial( "C9V" ) + C9V->C9V_ID + "1" ) )

			//Verifica se o evento ja foi trasmitido ao RET
		    If C9V->C9V_STATUS $ ( "2|3|4" )

				//Tratamento para operacao de exclusao
				If nOperation == MODEL_OPERATION_DELETE
					lRetorno := .F.	

		        Else

					//Carrego a Estrutura dos Models a serem gravados
					oModelC9V := oModel:GetModel( "MODEL_C9V" )
					oModelC9Y := oModel:GetModel( "MODEL_C9Y" )
					oModelCUU := oModel:GetModel( "MODEL_CUU" )

					//Guardo as informacoes do registro corrente para rastro do registro
					cVerAnt    := oModelC9V:GetValue( "C9V_VERSAO" )
					cProtocolo := oModelC9V:GetValue( "C9V_PROTUL" )
					cEvento	   := oModelC9V:GetValue( "C9V_EVENTO" )

					//Armazeno as informacoes correntes do cadastro( Depois da alteracao do Usuario )
					For nI := 1 to Len( oModelC9V:aDataModel[1] )
						aAdd( aGrava, { oModelC9V:aDataModel[1,nI,1], oModelC9V:aDataModel[1,nI,2] } )
					Next nI
	
					For nI := 1 to oModel:GetModel( "MODEL_C9Y" ):Length()
						oModel:GetModel( "MODEL_C9Y" ):GoLine( nI )
	
						If !oModel:GetModel( 'MODEL_C9Y' ):IsEmpty()
							If !oModel:GetModel( "MODEL_C9Y" ):IsDeleted()
								aAdd(aGravaC9Y,{oModelC9Y:GetValue( "C9Y_IDDEP" ),;
								                oModelC9Y:GetValue( "C9Y_TPDEP" ),;
								                oModelC9Y:GetValue( "C9Y_NOMDEP" ),;
								                oModelC9Y:GetValue( "C9Y_DTNASC" ),;
								                oModelC9Y:GetValue( "C9Y_CPFDEP" ),;
								                oModelC9Y:GetValue( "C9Y_DEPIRF" ),;
								                oModelC9Y:GetValue( "C9Y_DEPSFA" )})
							EndIf
						EndIf
					Next nI

					For nI := 1 to Len( oModelCUU:aDataModel[1] )
						aAdd( aGravaCUU, { oModelCUU:aDataModel[1,nI,1], oModelCUU:aDataModel[1,nI,2] } )
					Next nI

					/*---------------------------------------------------------- 
					Seto o campo como Inativo e gravo a versao do novo registro
					no registro anterior

					ATENCAO -> A alteracao destes campos deve sempre estar
					abaixo do Loop do For, pois devem substituir as informacoes
					que foram armazenadas no Loop acima
					-----------------------------------------------------------*/
					FAltRegAnt( "C9V", "2" )

					/*----------------------------------------------------------
					Apos deixar o registro corrente como inativo eu seto a
					operacao de inclusao para o novo registro
					-----------------------------------------------------------*/
					oModel:DeActivate()
					oModel:SetOperation( 3 )
					oModel:Activate()

					/*----------------------------------------------------------
					Neste momento eu realizo a gravacao de um novo registro
					identico ao original, apenas com as alteracoes nos campos
					modificados pelo usuario no cadastro
					-----------------------------------------------------------*/
					For nI := 1 to Len( aGrava )
						oModel:LoadValue( "MODEL_C9V", aGrava[nI,1], aGrava[nI,2] )
					Next nI
		
					For nI := 1 to Len( aGravaC9Y )
						If nI > 1
							oModel:GetModel( "MODEL_C9Y" ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_C9Y", "C9Y_IDDEP" , aGravaC9Y[nI,1] )
						oModel:LoadValue( "MODEL_C9Y", "C9Y_TPDEP" , aGravaC9Y[nI,2] )
						oModel:LoadValue( "MODEL_C9Y", "C9Y_NOMDEP", aGravaC9Y[nI,3] )
						oModel:LoadValue( "MODEL_C9Y", "C9Y_DTNASC", aGravaC9Y[nI,4] )
						oModel:LoadValue( "MODEL_C9Y", "C9Y_CPFDEP", aGravaC9Y[nI,5] )
						oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPIRF", aGravaC9Y[nI,6] )
						oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPSFA", aGravaC9Y[nI,7] )
		            Next nI

					For nI := 1 to Len( aGravaCUU )
						oModel:LoadValue( "MODEL_CUU", aGravaCUU[nI,1], aGravaCUU[nI,2] )
					Next nI

					//Busco a nova versao do registro
					cVersao := xFunGetVer()

					/*---------------------------------------------------------
					ATENCAO -> A alteracao destes campos deve sempre estar
					abaixo do Loop do For, pois devem substituir as informacoes
					que foram armazenadas no Loop acima
					-----------------------------------------------------------*/
					oModel:LoadValue( "MODEL_C9V", "C9V_VERSAO", cVersao )
					oModel:LoadValue( "MODEL_C9V", "C9V_VERANT", cVerAnt )
					oModel:LoadValue( "MODEL_C9V", "C9V_PROTPN", cProtocolo )
					oModel:LoadValue( "MODEL_C9V", "C9V_PROTUL", "" )

					/*---------------------------------------------------------
					Tratamento para que caso o Evento Anterior fosse de
					exclusao seta-se o novo evento como uma "nova inclusao",
					caso contrario o evento passar a ser uma alteracao
					-----------------------------------------------------------*/
					If cEvento == "E"
						oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "I" )
					Else
						oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "A" )
					EndIf

					//Realizo as alteracoes feitas no cadastro
					FwFormCommit( oModel )

				EndIf

			Else

				/*---------------------------------------------------------
				Armazeno as informacoes do registro corrente
				para realizar alteracao no rastro
				-----------------------------------------------------------*/
				cChvRegAnt := C9V->(C9V_ID + C9V_VERANT)

				/*---------------------------------------------------------
				Caso o evento atual do registro seja uma exclusao e a
				operacao a ser realizada tambem seja uma exclusao eh exibida
				uma mensagem para que o usuario indique se deseja excluir
				esse registro ou mante-lo para posterior trasmissao ao RET
				-----------------------------------------------------------*/
				If C9V->C9V_EVENTO == "E"
	                If nOperation == MODEL_OPERATION_DELETE
	                	If Aviso( STR0004, STR0028, { STR0029, STR0030 }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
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
/*/{Protheus.doc} TAF279Rul

Regras para gravacao das informacoes do registro S-2600 do E-Social

@Param
cCabec - Cabecalho de busca das informacoes no Xml

@Return
aRull - Regras para integracao de informacoes do trabalhador sem vinculo

@author Felipe C. Seolin
@since 25/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF279Rul( cCabec )

Local aRull  := {}

//Informacoes Trabalhador Avulso
aAdd( aRull, { "CUU_DTINAV", cCabec + "/infoTSVInicio/trabalhadorAvulso/dtInicio"                               , "D", .F. } )
aAdd( aRull, { "CUU_CATAV" , FGetIdInt( "codCateg" , "", cCabec + "/infoTSVInicio/trabalhadorAvulso/codCateg" ), "C", .T. } )

//Informacoes Contribuinte Individual
aAdd( aRull, { "CUU_DTINCI", cCabec + "/infoTSVInicio/contribIndividual/dtInicio"                                , "D", .F. } )
aAdd( aRull, { "CUU_CATCI" , FGetIdInt( "codCateg"  , "", cCabec + "/infoTSVInicio/contribIndividual/codCateg"  ), "C", .T. } )
aAdd( aRull, { "CUU_CARCI" , FGetIdInt( "codCargo"  , "", cCabec + "/infoTSVInicio/contribIndividual/codCargo"  ), "C", .T. } )
aAdd( aRull, { "CUU_FUNCI" , FGetIdInt( "codFuncao" , "", cCabec + "/infoTSVInicio/contribIndividual/codFuncao" ), "C", .T. } )
aAdd( aRull, { "CUU_CBOCI" , FGetIdInt( "codCBO"    , "", cCabec + "/infoTSVInicio/contribIndividual/codCBO"    ), "C", .T. } )
aAdd( aRull, { "CUU_VLSLCI", cCabec + "/infoTSVInicio/contribIndividual/remuneracao/vlrSalFixo"                  , "N", .F. } )
aAdd( aRull, { "CUU_UNSLCI", cCabec + "/infoTSVInicio/contribIndividual/remuneracao/unidSalFixo"                 , "C", .F. } )
aAdd( aRull, { "CUU_DSVRCI", cCabec + "/infoTSVInicio/contribIndividual/remuneracao/descSalVariavel"             , "C", .F. } )
aAdd( aRull, { "CUU_OPFGCI", cCabec + "/infoTSVInicio/contribIndividual/fgts/optanteFGTS"                        , "C", .F. } )
aAdd( aRull, { "CUU_DTFGCI", cCabec + "/infoTSVInicio/contribIndividual/fgts/dtOpcaoFGTS"                        , "D", .F. } )

//Informacoes Servidor Publico
aAdd( aRull, { "CUU_DTINSP", cCabec + "/infoTSVInicio/servPubIndConselho/dtInicio"                                , "D", .F. } )
aAdd( aRull, { "CUU_CATSP" , FGetIdInt( "codCateg"  , "", cCabec + "/infoTSVInicio/servPubIndConselho/codCateg"  ), "C", .T. } )
aAdd( aRull, { "CUU_CARSP" , FGetIdInt( "codCargo"  , "", cCabec + "/infoTSVInicio/servPubIndConselho/codCargo"  ), "C", .T. } )
aAdd( aRull, { "CUU_FUNSP" , FGetIdInt( "codFuncao" , "", cCabec + "/infoTSVInicio/servPubIndConselho/codFuncao" ), "C", .T. } )
aAdd( aRull, { "CUU_CBOSP" , FGetIdInt( "codCBO"    , "", cCabec + "/infoTSVInicio/servPubIndConselho/codCBO"    ), "C", .T. } )
aAdd( aRull, { "CUU_VLSLSP", cCabec + "/infoTSVInicio/servPubIndConselho/remuneracao/vlrSalFixo"                  , "N", .F. } )
aAdd( aRull, { "CUU_UNSLSP", cCabec + "/infoTSVInicio/servPubIndConselho/remuneracao/unidSalFixo"                 , "C", .F. } )
aAdd( aRull, { "CUU_DSVRSP", cCabec + "/infoTSVInicio/servPubIndConselho/remuneracao/descSalVariavel"             , "C", .F. } )

//Informacoes Dirigente Sindical
aAdd( aRull, { "CUU_DTINDS", cCabec + "/infoTSVInicio/dirigenteSindical/dtInicio"                                                   , "D", .F. } )
aAdd( aRull, { "CUU_CATDS" , FGetIdInt( "codCateg"    , "", cCabec + "/infoTSVInicio/dirigenteSindical/codCateg"                   ), "C", .T. } )
aAdd( aRull, { "CUU_CATODS", FGetIdInt( "categOrigem" , "", cCabec + "/infoTSVInicio/dirigenteSindical/empresaOrigem/categOrigem"  ), "C", .T. } )
aAdd( aRull, { "CUU_CNPJDS", cCabec + "/infoTSVInicio/dirigenteSindical/empresaOrigem/cnpjOrigem"                                   , "C", .F. } )
aAdd( aRull, { "CUU_DTADDS", cCabec + "/infoTSVInicio/dirigenteSindical/empresaOrigem/dtAdmissaoOrigem"                             , "D", .F. } )
aAdd( aRull, { "CUU_MATODS", cCabec + "/infoTSVInicio/dirigenteSindical/empresaOrigem/matricOrigem"                                 , "C", .F. } )

//Informacoes Estagiario
aAdd( aRull, { "CUU_DTINES", cCabec + "/infoTSVInicio/estagiario/dtInicio"                                , "D", .F. } )
aAdd( aRull, { "CUU_CATES" , FGetIdInt( "codCateg"  , "", cCabec + "/infoTSVInicio/estagiario/codCateg"  ), "C", .T. } )
aAdd( aRull, { "CUU_NATEES", cCabec + "/infoTSVInicio/estagiario/natEstagio"                              , "C", .F. } )
aAdd( aRull, { "CUU_NIVEES", cCabec + "/infoTSVInicio/estagiario/nivEstagio"                              , "C", .F. } )
aAdd( aRull, { "CUU_AREAES", cCabec + "/infoTSVInicio/estagiario/areaAtuacao"                             , "C", .F. } )
aAdd( aRull, { "CUU_NRAPES", cCabec + "/infoTSVInicio/estagiario/nrApolice"                               , "C", .F. } )
aAdd( aRull, { "CUU_VLBLES", cCabec + "/infoTSVInicio/estagiario/vlrBolsa"                                , "N", .F. } )
aAdd( aRull, { "CUU_DTTEES", cCabec + "/infoTSVInicio/estagiario/dtPrevistaTermino"                       , "D", .F. } )
aAdd( aRull, { "CUU_CNPEES", cCabec + "/infoTSVInicio/estagiario/instEnsino/cnpjInstEnsino"               , "C", .F. } )
aAdd( aRull, { "CUU_NOMEES", cCabec + "/infoTSVInicio/estagiario/instEnsino/nomeRazao"                    , "C", .F. } )
aAdd( aRull, { "CUU_LOGEES", cCabec + "/infoTSVInicio/estagiario/instEnsino/descLogradouro"               , "C", .F. } )
aAdd( aRull, { "CUU_NLGEES", cCabec + "/infoTSVInicio/estagiario/instEnsino/nrLogradouro"                 , "C", .F. } )
aAdd( aRull, { "CUU_BAREES", cCabec + "/infoTSVInicio/estagiario/instEnsino/bairro"                       , "C", .F. } )
aAdd( aRull, { "CUU_CEPES" , cCabec + "/infoTSVInicio/estagiario/instEnsino/cep"                          , "C", .F. } )
aAdd( aRull, { "CUU_MUNES" , FGetIdInt( "uf", "codMunicipio",;
                                        cCabec + "/infoTSVInicio/estagiario/instEnsino/uf",;
                                        cCabec + "/infoTSVInicio/estagiario/instEnsino/codMunicipio"      ), "C", .T. } )
aAdd( aRull, { "CUU_UFES"  , FGetIdInt( "uf", "", cCabec + "/infoTSVInicio/estagiario/instEnsino/uf"     ), "C", .T. } )
aAdd( aRull, { "CUU_CNPAES", cCabec + "/infoTSVInicio/estagiario/ageIntegracao/cnpjAgenteIntegracao"      , "C", .F. } )
aAdd( aRull, { "CUU_NOMAES", cCabec + "/infoTSVInicio/estagiario/ageIntegracao/nomeRazao"                 , "C", .F. } )
aAdd( aRull, { "CUU_LOGAES", cCabec + "/infoTSVInicio/estagiario/ageIntegracao/descLogradouro"            , "C", .F. } )
aAdd( aRull, { "CUU_NLGAES", cCabec + "/infoTSVInicio/estagiario/ageIntegracao/nrLogradouro"              , "C", .F. } )
aAdd( aRull, { "CUU_BARAES", cCabec + "/infoTSVInicio/estagiario/ageIntegracao/bairro"                    , "C", .F. } )
aAdd( aRull, { "CUU_CEPAES", cCabec + "/infoTSVInicio/estagiario/ageIntegracao/cep"                       , "C", .F. } )
aAdd( aRull, { "CUU_MUNAES", FGetIdInt( "uf", "codMunicipio",;
                                        cCabec + "/infoTSVInicio/estagiario/ageIntegracao/uf",;
                                        cCabec + "/infoTSVInicio/estagiario/ageIntegracao/codMunicipio"   ), "C", .T. } )
aAdd( aRull, { "CUU_UFAES" , FGetIdInt( "uf", "", cCabec + "/infoTSVInicio/estagiario/ageIntegracao/uf"  ), "C", .T. } )
aAdd( aRull, { "CUU_CPFCES", cCabec + "/infoTSVInicio/estagiario/supervisorEstagio/cpfSupervisor"         , "C", .F. } )
aAdd( aRull, { "CUU_NOMCES", cCabec + "/infoTSVInicio/estagiario/supervisorEstagio/nomeSupervisor"        , "C", .F. } )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF279Grv    

Funcao de gravacao para atender o registro S-2600

@Param:
cLayout -  Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
            alimenta mais de um registro do E-Social, para estes casos serao necessarios
            tratamentos de acordo com o layout que esta sendo enviado.
            
nOpc    -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )

cFilEv  -  Filial do ERP para onde as informacoes deverao ser importadas

oXML    -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )

@Return
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as
		  informacoes foram gravadas no banco de dados
		  
aIncons - Array com as inconsistencias encontradas durante a importacao

@author Felipe C. Seolin
@since 26/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF279Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd := "|C9V_FILIAL|C9V_ID|C9V_VERSAO|C9V_NOMEVE|C9V_VERANT|C9V_PROTUL|C9V_PROTPN|C9V_EVENTO|C9V_STATUS|C9V_ATIVO|"

Local nI          := 0
Local nJ          := 0

Local lRet        := .F.

Local aIncons     := {}
Local aRulesCad   := {}
Local aRulesTSV   := {}
Local aChave      := {}

Local oModel      := Nil

Local cCabec      := "/eSocial/evtTSVInicio"
Local cC9YPath    := ""

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados    := {}

Default cLayout   := ""
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil

oDados := oXML

aAdd( aChave, { "C", "C9V_CPF"   ,cCabec + "/trabalhador/cpfTrab"  , .F. } )
aAdd( aChave, { "C", "C9V_NOMEVE","S2600"                          , .T. } )

Begin Transaction

	//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
	aRulesCad := FRulCad( cCabec )

	//Carrego array com os campos De/Para de gravacao das informacoes ( Trabalhador Sem Vinculo )
	aRulesTSV := TAF279Rul( cCabec )

	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( "C9V", 4, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA279", cCmpsNoUpd )

		//Caso se trate de uma inclusao gravo o evento na tabela C9V
		If nOpc == 3
			oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2600" )
		EndIf

		//Quando se tratar de uma Exclusao direta apenas preciso realizar
		//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
		If nOpc <> 5

			oModel:LoadValue( "MODEL_C9V", "C9V_FILIAL", C9V->C9V_FILIAL )

			//Rodo o aRulesCad para gravar as informacoes
			For nI := 1 to Len( aRulesCad )
			 	oModel:LoadValue( "MODEL_C9V", aRulesCad[nI,1], FTafGetVal( aRulesCad[nI,2], aRulesCad[nI,3], aRulesCad[nI,4], @aIncons, .F. ) )
			Next nI

			//Rodo o aRulesTSV para gravar as informacoes
			For nI := 1 to Len( aRulesTSV )
			 	oModel:LoadValue( "MODEL_CUU", aRulesTSV[nI,1], FTafGetVal( aRulesTSV[nI,2], aRulesTSV[nI,3], aRulesTSV[nI,4], @aIncons, .F. ) )
			Next nI

			//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Cadastro de Dependentes )
			cC9YPath := cCabec + "/trabalhador/dependente[1]"
			If nOpc == 4 .and. oDados:XPathHasNode( cC9YPath )
				For nJ := 1 to oModel:GetModel( "MODEL_C9Y" ):Length()
					oModel:GetModel( "MODEL_C9Y" ):GoLine( nJ )
					oModel:GetModel( "MODEL_C9Y" ):DeleteLine()
				Next nJ
			EndIf

			//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Dependentes )
			nJ := 1
			While oDados:XPathHasNode( cCabec + "/trabalhador/dependente[" + cValToChar( nJ )+ "]" )

				If nOpc == 4 .or. nJ > 1
					oModel:GetModel( "MODEL_C9Y" ):lValid:= .T.
					oModel:GetModel( "MODEL_C9Y" ):AddLine()
				EndIf

				oModel:LoadValue( "MODEL_C9Y", "C9Y_IDDEP" , StrZero(nJ,6) )
				oModel:LoadValue( "MODEL_C9Y", "C9Y_TPDEP" , FTafGetVal( FGetIdInt( "tpDep", "", cCabec + "/trabalhador/dependente[" + cValToChar(nJ) + "]/tpDep")      , "C", .T., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9Y", "C9Y_NOMDEP", FTafGetVal( cCabec + "/trabalhador/dependente[" + cValToChar(nJ) + "]/nomeDep"                              , "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9Y", "C9Y_DTNASC", FTafGetVal( cCabec + "/trabalhador/dependente[" + cValToChar(nJ) + "]/dtNascto"                             , "D", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9Y", "C9Y_CPFDEP", FTafGetVal( cCabec + "/trabalhador/dependente[" + cValToChar(nJ) + "]/cpfDep"                               , "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPIRF", FTafGetVal( xFunTrcSN( TAFExisTag( cCabec + "/trabalhador/dependente[" + cValToChar(nJ) + "]/depIRRF" ) ,2), "C", .T., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPSFA", FTafGetVal( xFunTrcSN( TAFExisTag( cCabec + "/trabalhador/dependente[" + cValToChar(nJ) + "]/depSF"   ) ,2), "C", .T., @aIncons, .F. ) )

				nJ ++

			EndDo

		EndIf

		//Efetiva a operacao desejada
		FwFormCommit( oModel )
		lRet := .T.

		oModel:DeActivate()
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
/*/{Protheus.doc} TAF279Xml

Funcao de geracao do XML para atender os registros S-2600.
Quando a rotina for chamada o registro deve estar posicionado.

@Param:
cAlias  - Alias da Tabela
nRecno  - Recno do Registro corrente
nOpc    - Operacao a ser realizada
lJob    - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2600

@author Felipe C. Seolin
@since 25/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF279Xml( cAlias, nRecno, nOpc, lJob )

Local cXml    := ""
Local cReg    := "TSVInicio"
Local cLayout := "2600"

Default lJob  := .F.

cXml += FGetCad( cLayout, cAlias )

cXml += FGetSVinc( cLayout, "CUU" )

//Estrutura do cabecalho
cXml := xTafCabXml( cXml, cAlias, cLayout, cReg )

//Executa gravacao do registro
If !lJob
	xTafGerXml( cXml, cLayout )
EndIf

Return( cXml )
    
//-------------------------------------------------------------------
/*/{Protheus.doc} FGetSVinc

Funcao para estrutura dos dados de vinculo do Xml 2600

@Param:
cLayout - Layout para montagem da estrutura
cAlias  - Alias da Tabela

@Return:
cXml - Estrutura dos dados de vinculo do Xml

@author Felipe C. Seolin
@since 25/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function FGetSVinc( cLayout, cAlias )

Local cXml := ""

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

cXml += "<infoTSVInicio>"

//Informacoes Trabalhador Avulso
cXml += 	"<trabalhadorAvulso>"
cXml +=			xTafTag( "dtInicio", ( cAlias )->&( cAlias + "_DTINAV" ) )

If C87->( MsSeek( xFilial("C87") + ( cAlias )->&( cAlias + "_CATAV" ) ) )
	cXml +=		xTafTag( "codCateg", C87->C87_CODIGO )
Else
	cXml +=		xTafTag( "codCateg", "" )
EndIf

cXml += 	"</trabalhadorAvulso>"

//Informacoes Contribuinte Individual
cXml += 	"<contribIndividual>"

If C87->( MsSeek( xFilial("C87") + ( cAlias )->&( cAlias + "_CATCI" ) ) )
	cXml +=		xTafTag( "codCateg", C87->C87_CODIGO )
Else
	cXml +=		xTafTag( "codCateg", "" )
EndIf

cXml +=			xTafTag( "dtInicio",(  cAlias )->&( cAlias + "_DTINCI" ) )

If C8V->( MsSeek( xFilial("C8V") + ( cAlias )->&( cAlias + "_CARCI" ) ) )
	cXml +=		xTafTag( "codCargo", C8V->C8V_CODIGO )
Else
	cXml +=		xTafTag( "codCargo", "" )
EndIf

If C8X->( MsSeek( xFilial("C8X") + ( cAlias )->&( cAlias + "_FUNCI" ) ) )
	cXml +=			xTafTag( "codFuncao", C8X->C8X_CODIGO )
Else
	cXml +=			xTafTag( "codFuncao", "" )
EndIf

If C8Z->( MsSeek( xFilial("C8Z") + ( cAlias )->&( cAlias + "_CBOCI" ) ) )
	cXml +=			xTafTag( "codCBO", C8Z->C8Z_CODIGO )
Else
	cXml +=			xTafTag( "codCBO", "" )
EndIf

cXml +=			"<remuneracao>"
cXml +=				xTafTag( "vlrSalFixo", ( cAlias )->&( cAlias + "_VLSLCI" ),PesqPict( cAlias, cAlias + "_VLSLCI" ) )
cXml +=				xTafTag( "unidSalFixo", ( cAlias )->&( cAlias + "_UNSLCI" ) )
cXml +=				xTafTag( "descSalVariavel", ( cAlias )->&( cAlias + "_DSVRCI" ) )
cXml +=			"</remuneracao>"
cXml +=			"<fgts>"
cXml +=				xTafTag( "optanteFGTS", ( cAlias )->&( cAlias + "_OPFGCI" ) )
cXml +=				xTafTag( "dtOpcaoFGTS", ( cAlias )->&( cAlias + "_DTFGCI" ) )
cXml +=			"</fgts>"
cXml += 	"</contribIndividual>"

//Informacoes Servidor Público
cXml += 	"<servPubIndConselho>"
cXml +=			xTafTag( "dtInicio", ( cAlias )->&( cAlias + "_DTINSP" ) )

If C87->( MsSeek( xFilial("C87") + ( cAlias )->&( cAlias + "_CATSP" ) ) )
	cXml +=		xTafTag( "codCateg", C87->C87_CODIGO )
Else
	cXml +=		xTafTag( "codCateg", "" )
EndIf

If C8V->( MsSeek( xFilial("C8V") + ( cAlias )->&( cAlias + "_CARSP" ) ) )
	cXml +=		xTafTag( "codCargo", C8V->C8V_CODIGO )
Else
	cXml +=		xTafTag( "codCargo", "" )
EndIf

If C8X->( MsSeek( xFilial("C8X") + ( cAlias )->&( cAlias + "_FUNSP" ) ) )
	cXml +=		xTafTag( "codFuncao", C8X->C8X_CODIGO )
Else
	cXml +=		xTafTag( "codFuncao", "" )
EndIf

If C8Z->( MsSeek( xFilial("C8Z") + ( cAlias )->&( cAlias + "_CBOSP" ) ) )
	cXml +=			xTafTag( "codCBO", C8Z->C8Z_CODIGO )
Else
	cXml +=			xTafTag( "codCBO", "" )
EndIf

cXml +=			"<remuneracao>"
cXml +=				xTafTag( "vlrSalFixo", ( cAlias )->&( cAlias + "_VLSLSP" ),PesqPict( cAlias, cAlias + "_VLSLSP" ) )
cXml +=				xTafTag( "unidSalFixo", ( cAlias )->&( cAlias + "_UNSLSP" ) )
cXml +=				xTafTag( "descSalVariavel", ( cAlias )->&( cAlias + "_DSVRSP" ) )
cXml +=			"</remuneracao>"
cXml += 	"</servPubIndConselho>"

//Informacoes Dirigente Sindical
cXml += 	"<dirigenteSindical>"
cXml +=			xTafTag( "dtInicio",( cAlias )->&( cAlias + "_DTINDS" ) )

If C87->( MsSeek( xFilial("C87") + ( cAlias )->&( cAlias + "_CATDS" ) ) )
	cXml +=		xTafTag( "codCateg", C87->C87_CODIGO )
Else
	cXml +=		xTafTag( "codCateg", "" )
EndIf

cXml +=			"<empresaOrigem>"

If C87->( MsSeek( xFilial("C87") + ( cAlias )->&( cAlias + "_CATODS" ) ) )
	cXml +=				xTafTag( "categOrigem", C87->C87_CODIGO )
Else
	cXml +=				xTafTag( "categOrigem", "" )
EndIf

cXml +=				xTafTag( "cnpjOrigem", ( cAlias )->&( cAlias + "_CNPJDS" ) )
cXml +=				xTafTag( "dtAdmissaoOrigem", ( cAlias )->&( cAlias + "_DTADDS" ) )
cXml +=				xTafTag( "matricOrigem", ( cAlias )->&( cAlias + "_MATODS" ) )
cXml +=			"</empresaOrigem>"
cXml += 	"</dirigenteSindical>"

//Informacoes Estagiario
cXml += 	"<estagiario>"
cXml +=			xTafTag( "dtInicio", ( cAlias )->&( cAlias + "_DTINES" ) )

If C87->( MsSeek( xFilial("C87") + ( cAlias )->&( cAlias + "_CATES" ) ) )
	cXml +=		xTafTag( "codCateg", C87->C87_CODIGO )
Else
	cXml +=		xTafTag( "codCateg", "" )
EndIf

cXml +=			xTafTag( "natEstagio", ( cAlias )->&( cAlias + "_NATEES" ) )
cXml +=			xTafTag( "nivEstagio", ( cAlias )->&( cAlias + "_NIVEES" ) )
cXml +=			xTafTag( "areaAtuacao", ( cAlias )->&( cAlias + "_AREAES" ) )
cXml +=			xTafTag( "nrApolice", ( cAlias )->&( cAlias + "_NRAPES" ) )
cXml +=			xTafTag( "vlrBolsa", ( cAlias )->&( cAlias + "_VLBLES" ), PesqPict( cAlias, cAlias + "_VLBLES" )  )
cXml +=			xTafTag( "dtPrevistaTermino", ( cAlias )->&( cAlias + "_DTTEES" ) )
cXml +=			"<instEnsino>"
cXml +=				xTafTag( "cnpjInstEnsino", ( cAlias )->&( cAlias + "_CNPEES" ) )
cXml +=				xTafTag( "nomeRazao", ( cAlias )->&( cAlias + "_NOMEES" ) )
cXml +=				xTafTag( "descLogradouro", ( cAlias )->&( cAlias + "_LOGEES" ) )
cXml +=				xTafTag( "nrLogradouro", ( cAlias )->&( cAlias + "_NLGEES" ) )
cXml +=				xTafTag( "bairro", ( cAlias )->&( cAlias + "_BAREES" ) )
cXml +=				xTafTag( "cep", ( cAlias )->&( cAlias + "_CEPES" ) )

If C07->( MsSeek( xFilial("C07") + ( cAlias )->&( cAlias + "_MUNES" ) ) )
	If C09->( MsSeek( xFilial("C09") + C07->C07_UF ) )
		cXml +=	xTafTag( "codMunicipio", C09->C09_CODIGO + C07->C07_CODIGO )
		cXml +=	xTafTag( "uf", C09->C09_UF )
	EndIf
EndIf

cXml +=			"</instEnsino>"
cXml +=			"<ageIntegracao>"
cXml +=				xTafTag( "cnpjAgenteIntegracao", ( cAlias )->&( cAlias + "_CNPAES" ) )
cXml +=				xTafTag( "nomeRazao", ( cAlias )->&( cAlias + "_NOMAES" ) )
cXml +=				xTafTag( "descLogradouro", ( cAlias )->&( cAlias + "_LOGAES" ) )
cXml +=				xTafTag( "nrLogradouro", ( cAlias )->&( cAlias + "_NLGAES" ) )
cXml +=				xTafTag( "bairro", ( cAlias )->&( cAlias + "_BARAES" ) )
cXml +=				xTafTag( "cep", ( cAlias )->&( cAlias + "_CEPAES" ) )

If C07->( MsSeek( xFilial("C07") + ( cAlias )->&( cAlias + "_MUNAES" ) ) )
	If C09->( MsSeek( xFilial("C09") + C07->C07_UF ) )
		cXml +=	xTafTag( "codMunicipio", C09->C09_CODIGO + C07->C07_CODIGO )
		cXml +=	xTafTag( "uf", C09->C09_UF )
	EndIf
EndIf

cXml +=			"</ageIntegracao>"
cXml +=			"<supervisorEstagio>"
cXml +=				xTafTag( "cpfSupervisor", ( cAlias )->&( cAlias + "_CPFCES" ) )
cXml +=				xTafTag( "nomeSupervisor", ( cAlias )->&( cAlias + "_NOMCES" ) )
cXml +=			"</supervisorEstagio>"
cXml += 	"</estagiario>"
cXml += "</infoTSVInicio>"

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF279Vld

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
Function TAF279Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro := {}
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
	REGRA_VALIDA_TRABALHADOR_BASE_CPF
	REGRA_VALIDA_TRABALHADOR_BASE_CNIS
	REGRA_TSV_RETIFICA_EVENTO_INICIO
	REGRA_TSV_COMPATIBILIDADE_CLASSTRIB_TPTRAB
	REGRA_TSV_COMPATIBILIDADE_CATEG_TPTRAB
	REGRA_TSV_VALIDA_ORIGEM_DIRIGENTE_SINDICAL
	REGRA_EXCLUI_EVENTO_TSV_INICIO
	REGRA_TSV_VERIFICA_DUPLICIDADE
*/

	("CUU")->(DBSetOrder(1))
	("CUU")->(MsSeek( xFilial("CUU") + C9V->C9V_ID + C9V->C9V_VERSAO ) )
	
	If C9V->C9V_EVENTO $ "I|A"

		If !Empty(CUU->CUU_DTFGCI)
			xVldRegra( "C9V", "REGRA_EVETRAB_VALIDA_OPCAO_FGTS", @aLogErro, { { "CUU_DTFGCI", "CUU_CATCI", "CUU_DTINCI" , "CUU"} }, "C9V" )
		EndIf

	EndIf

	If Empty(CUU->CUU_DTINES)
		If Empty(C9V->C9V_NIS)
			aAdd(aLogErro,{"C9V_NIS","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
		EndIf
	EndIf

	xValRegTab("CMH",C9V->C9V_GRINST,1,,@aLogErro,/*Data validacao periodo*/, { "C9V", "C9V_GRINST", nRecno } ) //deve ser revisto validacao de periodo

	xValRegTab("C08",C9V->C9V_CODPAI,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "C9V_CODPAI", nRecno }) //deve ser revisto validacao de periodo

	If !Empty(C9V->C9V_CODUF)
		xValRegTab("C09",C9V->C9V_CODUF,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "C9V_CODUF", nRecno }) //deve ser revisto validacao de periodo
	EndIf

	If !Empty(C9V->C9V_CODMUN)
		xValRegTab("C07",C9V->C9V_CODMUN,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "C9V_CODMUN", nRecno }) //deve ser revisto validacao de periodo
	EndIf

	xValRegTab("C08",C9V->C9V_PAINAC,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "C9V_PAINAC", nRecno }) //deve ser revisto validacao de periodo

	If !Empty(C9V->C9V_UFCTPS)
		xValRegTab("C09",C9V->C9V_UFCTPS,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "C9V_UFCTPS", nRecno }) //deve ser revisto validacao de periodo
	EndIf

	If !Empty(C9V->C9V_DTEXOC)
		If C9V->C9V_DTVLOC < C9V->C9V_DTEXOC
			aAdd(aLogErro,{"C9V_DTVLOC","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
		EndIf
	EndIf

	If !Empty(C9V->C9V_DTEXCN)
		If C9V->C9V_DTVLCN < C9V->C9V_DTEXCN
			aAdd(aLogErro,{"C9V_DTVLCN","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
		EndIf
	EndIf

	If !Empty(C9V->C9V_TPLOGR)
		xValRegTab("C06",C9V->C9V_TPLOGR,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "C9V_TPLOGR", nRecno }) //deve ser revisto validacao de periodo
	EndIf

	If !Empty(C9V->C9V_MUN)
		xValRegTab("C07",C9V->C9V_MUN,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "C9V_MUN", nRecno }) //deve ser revisto validacao de periodo
	EndIf

	If !Empty(C9V->C9V_UF)
		xValRegTab("C09",C9V->C9V_UF,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "C9V_UF", nRecno }) //deve ser revisto validacao de periodo
	EndIf

	If !Empty(C9V->C9V_PAIS)
		xValRegTab("C08",C9V->C9V_PAIS,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "C9V_PAIS", nRecno }) //deve ser revisto validacao de periodo
	EndIf

/*
	DEPENDENTES
*/

	If !Empty(CUU->CUU_DTINAV)
		If C9V->C9V_DTNASC >= CUU->CUU_DTINAV
			aAdd(aLogErro,{"CUU_DTINAV","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
		EndIf
	EndIf

/*
	codCateg
	contribIndividual
	Preencher com o código da categoria do trabalhador, conforme tabela 1
	Validação: Deve ser uma categoria relativa a diretor não empregado ou cooperado.
*/

	If !Empty(CUU->CUU_DTINCI)
		If C9V->C9V_DTNASC >= CUU->CUU_DTINCI
			aAdd(aLogErro,{"CUU_DTINCI","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
		EndIf
	EndIf

	If !Empty(CUU->CUU_CARCI)
		xValRegTab("C8V",CUU->CUU_CARCI,4,,@aLogErro,/*Data validacao periodo*/, { "C9V", "CUU_CARCI", nRecno } ) //deve ser revisto validacao de periodo
	EndIf

	If !Empty(CUU->CUU_FUNCI)
		xValRegTab("C8X",CUU->CUU_FUNCI,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "CUU_FUNCI", nRecno } ) //deve ser revisto validacao de periodo
	EndIf

	If CUU->CUU_OPFGCI == "1"
		If CUU->CUU_DTFGCI < CUU->CUU_DTINCI
			aAdd(aLogErro,{"CUU_DTFGCI","000429","C9V",nRecno}) //"A data de opção deve ser sempre igual ou posterior a data de admissão."
		EndIf

		If CUU->CUU_DTINCI > CToD("04/10/1988")
			If CUU->CUU_DTFGCI <> CUU->CUU_DTINCI
				aAdd(aLogErro,{"CUU_DTFGCI","000430","C9V",nRecno}) //"Quando a data de admissão for posterior a 04/10/1988, a data de opção do FGTS deve ser igual à data de admissão."
			EndIf
		EndIf

	Else

		If CUU->CUU_DTINCI > CToD("04/10/1988")
			aAdd(aLogErro,{"CUU_OPFGCI","000428","C9V",nRecno}) //Para trabalhador admitido a partir De 04/10/1988, o campo deve ser preenchido como "Optante"
		EndIf		
	EndIf

	If !Empty(CUU->CUU_DTINSP)
		If C9V->C9V_DTNASC >= CUU->CUU_DTINSP
			aAdd(aLogErro,{"CUU_DTINSP","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
		EndIf
	EndIf

/*
	codCateg
	servPubIndConselho
	Preencher com o código da categoria do trabalhador, conforme tabela 1
	Validação: Verificar compatibilidade entre a categoria informada e o tipo de trabalhador sem vínculo, conforme regra de validação.
*/

	If !Empty(CUU->CUU_CATSP)
		xValRegTab("C87",CUU->CUU_CATSP,1,,@aLogErro,/*Data validacao periodo*/, { "C9V", "CUU_CATSP", nRecno }) //deve ser revisto validacao de periodo
	EndIf

	If !Empty(CUU->CUU_FUNSP)
		xValRegTab("C8X",CUU->CUU_FUNSP,3,,@aLogErro,/*Data validacao periodo*/, { "C9V", "CUU_FUNSP", nRecno }) //deve ser revisto validacao de periodo
	EndIf

	If !Empty(CUU->CUU_DTINSP)
		If C9V->C9V_DTNASC >= CUU->CUU_DTINSP
			aAdd(aLogErro,{"CUU_DTINSP","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
		EndIf
	EndIf

/*
	codCateg
	dirigenteSindical
	Preencher com o código da categoria do trabalhador, conforme tabela 1
	Validação: Verificar compatibilidade entre a categoria informada e o tipo de trabalhador sem vínculo, conforme regra de validação.

	categOrigem
	empresaOrigem
	preencher com o código correspondente à categoria de origem do dirigente sindical
	Validação: Deve ser uma categoria diferente de "Dirigente Sindical"

	cnpjOrigem
	empresaOrigem
	Preencher com o CNPJ da empresa de origem do dirigente sindical.
	Validação: O preenchimento é obrigatório se a categoria de origem do trabalhador corresponder a "empregado".

	dtAdmissaoOrigem
	empresaOrigem
	Preencher com a data de admissão do dirigente sindical na empresa de origem.
	Validação: O preenchimento é obrigatório se a categoria de origem do Dirigente for "empregado"

	matricOrigem
	empresaOrigem
	Preencher com a matrícula do trabalhador na empresa de origem.
	Validação: Preenchimento obrigatório se a categoria de origem do trabalhador corresponder a "empregado".
*/
/*
	If C9V->C9V_OPFGDS == "1"
		If C9V->C9V_DTFGDS < C9V->C9V_DTADMI
			aAdd(aLogErro,{"C9V_DTFGDS","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
		EndIf

		If C9V->C9V_DTADMI > CToD("04/10/1988")
			If C9V->C9V_DTFGDS <> C9V->C9V_DTADMI
				aAdd(aLogErro,{"C9V_DTFGDS","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
			EndIf
		EndIf

	Else

		If C9V->C9V_DTADMI > CToD("04/10/1988")
			aAdd(aLogErro,{"C9V_OPFGDS","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
		EndIf		
	EndIf
*/
	If !Empty(CUU->CUU_DTINES)
		If C9V->C9V_DTNASC >= CUU->CUU_DTINES
			aAdd(aLogErro,{"CUU_DTINES","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
		EndIf
	EndIf

/*
	codCateg
	estagiario
	Preencher com o código da categoria do trabalhador, conforme tabela 1
	Validação: Verificar compatibilidade entre a categoria informada e o tipo de trabalhador sem vínculo, conforme regra de validação.
*/
	If !Empty(CUU->CUU_DTTEES)
		If CUU->CUU_DTTEES <= CUU->CUU_DTINES
			aAdd(aLogErro,{"CUU_DTTEES","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
		EndIf
	EndIf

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
