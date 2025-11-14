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

Local aButtons as array

Private oBrw      as object 
Private lExistAlt as logical
Private lFirstOpe as logical

aButtons := {}
oBrw      := FwMBrowse():New()
lExistAlt := .F.
lFirstOpe := .F.

oBrw:SetAlias('C9V') 
oBrw:SetOnlyFields( { 'C9V_ID', 'C9V_NOME', 'C9V_PROTUL' } )

	DBSelectArea("C9V")
	C9V->( DBSetOrder( 6 ) )
	
	oBrw:SetDescription( STR0001  ) //"Trabalhadores Sem Vínculo de Emprego - Término"
	oBrw:SetMenuDef( "TAFA280" )
	oBrw:SetCacheView( .F. ) 
	
	oBrw:SetAlias( "C9V" )
	oBrw:SetFilterDefault( "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2399'" ) 
	
	TafLegend(2,"C9V",@oBrw)
	
	If MsSeek( xFilial( "C9V" ) + "S2300" + "1" )
		If !MsSeek( xFilial( "C9V" ) + "S2399" + "1" )
			lFirstOpe := .T.
			aButtons := { { .F., Nil }, { .F., Nil }, { .F., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., STR0025 }, { .T., STR0026 }, { .T., Nil }, { .T., Nil },{ .T., Nil }, { .T. , Nil }, { .T., Nil }, { .T., Nil } } //#"Salvar" #"Cancelar"
			If FwExecView( "Inclusão", "TAFA280VIEW", MODEL_OPERATION_UPDATE, , { || .T. }, , , aButtons ) == 0 //"Inclusão por FwExecView"
				oBrw:Activate()
			EndIf
		Else
			oBrw:Activate()
		EndIf
	Else
		MsgAlert( STR0022 ) //"Não existem trabalhadores cadastrados, operação de alteração não pode ser realizada."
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

Local aFuncao as array
Local aRotina as array
Local nPosDel	as numeric
Local cNmFun  as char

aFuncao := {}
aRotina := {}
nPosDel	:= 0
cNmFun  := FunName()

Aadd( aFuncao, { "" , "TAF280XML" , "1" } )
Aadd( aFuncao, { "" , "TAF280Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'C9V' , 'TAFA280' )", "3" } )
Aadd( aFuncao, { "" , "TAFXmlLote( 'CMR', 'S-1250' , 'evtAqProd' , 'TAF272Xml' )" , "5" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action "VIEWDEF.TAFA280" OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA280", , aFuncao)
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

Local oStruC9V as object
Local oStruCUU as object
Local oStruC9J as object
Local oStruCMK as object
Local oStruT3I as object
Local oStruT3J as object
Local oStruT3H as object
Local oStruT15 as object
Local oStruT16 as object
Local oModel   as object

oStruC9V := FwFormStruct( 1, "C9V" )
oStruCUU := FwFormStruct( 1, "CUU" )
oStruC9J := FwFormStruct( 1, "C9J" )
oStruCMK := FwFormStruct( 1, "CMK" )
oStruT3I := FwFormStruct( 1, "T3I" )
oStruT3J := FwFormStruct( 1, "T3J" )
oStruT3H := FwFormStruct( 1, "T3H" )
oStruT15 := FwFormStruct( 1, "T15" )
oStruT16 := FwFormStruct( 1, "T16" )
oModel   := MpFormModel():New( "TAFA280", ,{ |oModel| TAF280Chv( oModel ) }, { |oModel| SaveModel( oModel ) } )

lExistAlt := .F.
lFirstOpe := .F.
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	//oStruC9V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCUU:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCMK:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields( "MODEL_C9V", /*cOwner*/, oStruC9V )

oModel:AddFields( "MODEL_CUU", "MODEL_C9V", oStruCUU )

oStruC9V:SetProperty( "C9V_CPF", MODEL_FIELD_NOUPD , .T.  )
oStruC9V:SetProperty( "C9V_CPF", MODEL_FIELD_INIT, { |oModel| TAF280Init( MV_PAR01, oModel ) } )
oStruC9V:SetProperty( "*", MODEL_FIELD_OBRIGAT, .F.)
oStruC9V:SetProperty( "C9V_ID", MODEL_FIELD_OBRIGAT, .T.)

oStruCUU:SetProperty( "CUU_DTINAV", MODEL_FIELD_OBRIGAT, .F.)
oStruCUU:SetProperty( "CUU_CATAV", MODEL_FIELD_OBRIGAT, .F.)
oStruCUU:SetProperty( "CUU_DCATAV", MODEL_FIELD_OBRIGAT, .F.)
oStruCUU:SetProperty( "CUU_DTINCI", MODEL_FIELD_OBRIGAT, .F.)

oModel:AddGrid("MODEL_T3I", "MODEL_CUU", oStruT3I)
oModel:GetModel( "MODEL_T3I" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T3I" ):SetUniqueLine( { "T3I_IDEDMD" } )
oModel:GetModel('MODEL_T3I'):SetMaxLine(50) 

oModel:AddGrid("MODEL_C9J", "MODEL_CUU", oStruC9J)
oModel:GetModel( "MODEL_C9J" ):SetOptional( .T. )
oModel:GetModel( "MODEL_C9J" ):SetUniqueLine( { "C9J_TPINSC", "C9J_NRINSC" } )
oModel:GetModel('MODEL_C9J'):SetMaxLine(10) 

oModel:AddGrid("MODEL_T3H", "MODEL_CUU", oStruT3H)
oModel:GetModel( "MODEL_T3H" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T3H" ):SetUniqueLine( { "T3H_TPTRIB","T3H_IDPROC" } )
oModel:GetModel('MODEL_T3H'):SetMaxLine(99) 

oModel:AddGrid("MODEL_T3J", "MODEL_T3I", oStruT3J)
oModel:GetModel( "MODEL_T3J" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T3J" ):SetUniqueLine( { "T3J_ESTABE","T3J_LOTTRB" } )
oModel:GetModel('MODEL_T3J'):SetMaxLine(10) 
		
oModel:AddGrid("MODEL_CMK", "MODEL_T3J", oStruCMK)
oModel:GetModel( "MODEL_CMK" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CMK" ):SetUniqueLine( { "CMK_CODRUB" } )
oModel:GetModel('MODEL_CMK'):SetMaxLine(200) 

oModel:AddGrid("MODEL_T15", "MODEL_T3J", oStruT15)
oModel:GetModel( "MODEL_T15" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T15" ):SetUniqueLine( { "T15_CNPJOP" } )                                                                             
oModel:GetModel('MODEL_T15'):SetMaxLine(99) 

oModel:AddGrid("MODEL_T16", "MODEL_T3J", oStruT16)
oModel:GetModel( "MODEL_T16" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T16"):SetUniqueLine( { "T16_SEQUEN", "T16_CPFDEP" } )
oModel:GetModel('MODEL_T16'):SetMaxLine(99) 


oModel:SetRelation("MODEL_CUU",{ {"CUU_FILIAL","xFilial('CUU')"}, {"CUU_ID","C9V_ID"}, {"CUU_VERSAO","C9V_VERSAO"}},CUU->(IndexKey(1)))
oModel:SetRelation("MODEL_C9J",{ {"C9J_FILIAL","xFilial('C9J')"}, {"C9J_ID","C9V_ID"}, {"C9J_VERSAO","C9V_VERSAO"}},C9J->(IndexKey(1)))
oModel:SetRelation("MODEL_T3H",{ {"T3H_FILIAL","xFilial('T3H')"}, {"T3H_ID","C9V_ID"}, {"T3H_VERSAO","C9V_VERSAO"}},T3H->(IndexKey(1)))
oModel:SetRelation("MODEL_T3I",{ {"T3I_FILIAL","xFilial('T3I')"}, {"T3I_ID","C9V_ID"}, {"T3I_VERSAO","C9V_VERSAO"}},T3I->(IndexKey(1)))
oModel:SetRelation("MODEL_T3J",{ {"T3J_FILIAL","xFilial('T3J')"}, {"T3J_ID","C9V_ID"}, {"T3J_VERSAO","C9V_VERSAO"}, {"T3J_IDEDMD","T3I_IDEDMD"} },T3J->(IndexKey(1)))
oModel:SetRelation("MODEL_CMK",{ {"CMK_FILIAL","xFilial('CMK')"}, {"CMK_ID","C9V_ID"}, {"CMK_VERSAO","C9V_VERSAO"}, {"CMK_IDEDMD","T3I_IDEDMD"}, {"CMK_ESTABE","T3J_ESTABE"}, {"CMK_LOTTRB","T3J_LOTTRB"}},CMK->(IndexKey(1)))
oModel:SetRelation("MODEL_T15",{ {"T15_FILIAL","xFilial('T15')"}, {"T15_ID","C9V_ID"}, {"T15_VERSAO","C9V_VERSAO"}, {"T15_RECIBO","T3I_IDEDMD"}, {"T15_ESTABE","T3J_ESTABE"}, {"T15_LOTACA","T3J_LOTTRB"}},T15->(IndexKey(1)))
oModel:SetRelation("MODEL_T16",{ {"T16_FILIAL","xFilial('T16')"}, {"T16_ID","C9V_ID"}, {"T16_VERSAO","C9V_VERSAO"}, {"T16_RECIBO","T3I_IDEDMD"}, {"T16_ESTABE","T3J_ESTABE"}, {"T16_LOTACA","T3J_LOTTRB"}, {"T16_CNPJOP","T15_CNPJOP"}},T16->(IndexKey(1)))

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

Local oModel    as object
Local oView     as object
Local oStruC9Va as object
Local oStruC9Vb as object
Local oStruCUUa as object
Local oStruCUUb as object
Local oStruCMK  as object
Local oStruT3I  as object
Local oStruT3J  as object
Local oStruC9J  as object
Local oStruT3H  as object
Local oStruT15  as object
Local oStruT16  as object
Local cCmpTrab1 as char
Local cCmpTrab2 as char
Local cCmpFil   as char
Local cCmpTSV1  as char
Local cCmpTSV2  as char
Local cCmpTSV3  as char
Local cCmpT15	  as char
Local cCmpT16	  as char
Local cCmpT3H	  as char
Local cCmpC9J	  as char
Local nI        as numeric 
Local aCmpGrp   as array

oModel    := FWLoadModel( "TAFA280" )
oView     := FWFormView():New()
oStruC9Va := Nil
oStruC9Vb := Nil
oStruCUUa := Nil
oStruCUUb := Nil
oStruCMK  := FWFormStruct( 2, "CMK" )
oStruT3I  := FWFormStruct( 2, "T3I" )
oStruT3J  := FWFormStruct( 2, "T3J" )
oStruC9J  := Nil
oStruT3H  := Nil
oStruT15  := Nil
oStruT16  := NIl
cCmpTrab1 := ""
cCmpTrab2 := ""
cCmpFil   := ""
cCmpTSV2  := ""
cCmpTSV3  := ""
cCmpT15   := ""
cCmpT16   := ""
cCmpT3H   := ""
cCmpC9J   := ""
nI        := 0
aCmpGrp   := {}

oView:SetModel( oModel )
oView:SetContinuousForm(.T.)

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador
-------------------------------------------------------------------------------------*/

cCmpTrab1 := "C9V_CPF|"

cCmpFil   := cCmpTrab1
oStruC9Va := FwFormStruct( 2, "C9V", { |x| AllTrim( x ) + "|" $ cCmpFil } )

// Campos do folder do número do ultimo protocolo
cCmpFil := 'C9V_PROTUL|
oStruC9Vb := FwFormStruct( 2, 'C9V', {|x| AllTrim( x ) + "|" $ cCmpFil } )



/*-----------------------------------------------------------------------------------
					Estrutura da View das Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
cCmpTSV1 := "CUU_DTERAV|CUU_MOTDES|CUU_DMOTDE|"
cCmpTSV2 := "CUU_DTQUA|"
cCmpTSV3 := "CUU_INDMVI|"


cCmpFil := cCmpTSV1 + cCmpTSV2
oStruCUUa := FwFormStruct( 2, "CUU", { |x| AllTrim( x ) + "|" $ cCmpFil } )

cCmpFil := cCmpTSV3
oStruCUUb := FwFormStruct( 2, "CUU", { |x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
					Estrutura da View Operadoras de Saude
-------------------------------------------------------------------------------------*/
cCmpT15  := "T15_CNPJOP|T15_REGANS|T15_VLPGTI|"
oStruT15 := FwFormStruct( 2, "T15", { |x| AllTrim( x ) + "|" $ cCmpT15 } )


/*-----------------------------------------------------------------------------------
					Estrutura da View Dependentes
-------------------------------------------------------------------------------------*/
cCmpT16  := "T16_SEQUEN|T16_CPFDEP|T16_NOMDEP|T16_DTNDEP|T16_VPGDEP|"
oStruT16 := FwFormStruct( 2, "T16", { |x| AllTrim( x ) + "|" $ cCmpT16 } )

/*-----------------------------------------------------------------------------------
					Estrutura da View Processo Judiciario
-------------------------------------------------------------------------------------*/
cCmpT3H  := " T3H_TPTRIB|T3H_IDPROC|T3H_NRPROC|T3H_CODSUS|"
oStruT3H := FwFormStruct( 2, "T3H", { |x| AllTrim( x ) + "|" $ cCmpT3H } )

/*-----------------------------------------------------------------------------------
					Estrutura da View Remuneração Outra Empresa
-------------------------------------------------------------------------------------*/
cCmpC9J := "C9J_TPINSC|C9J_NRINSC|C9J_CODCAT|C9J_DCODCA|C9J_VLREMU|"
oStruC9J := FwFormStruct( 2, "C9J", { |x| AllTrim( x ) + "|" $ cCmpC9J } )

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
oStruC9Va:AddGroup( "GRP_TRABALHADOR_01", STR0028 , "", 1 ) //  "Identificação do Tralhador"

aCmpGrp := StrToKarr( cCmpTrab1, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC9Va:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TRABALHADOR_01" )
Next nI

/*-----------------------------------------------------------------------------------
				Grupo de campos do Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
oStruCUUa:AddGroup( "GRP_TSV_01", STR0027, "", 1 ) //"Informações de Término"
oStruCUUa:AddGroup( "GRP_TSV_02", STR0029, "", 1 ) //"Quarentena"
oStruCUUb:AddGroup( "GRP_TSV_03", STR0030, "", 1 ) //Informações de Multiplus Vínculos 


aCmpGrp := StrToKArr( cCmpTSV1, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUa:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_01" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV2, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUa:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_02" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV3, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUb:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_03" )
Next nI

/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/

oView:AddField( "VIEW_C9Va", oStruC9Va, "MODEL_C9V")
//oView:EnableTitleView("VIEW_C9Va","Identificação do Tralhador") //"Identificação do Tralhador"

oView:AddField( "VIEW_CUUa", oStruCUUa,"MODEL_CUU")

oView:AddField( "VIEW_CUUb", oStruCUUb,"MODEL_CUU")

oView:AddGrid ( 'VIEW_T3I' , oStruT3I,  'MODEL_T3I')
oView:EnableTitleView("VIEW_T3I",STR0031) //Identificação dos demonstrativos dos pagamentos 

oView:AddGrid ( 'VIEW_C9J' , oStruC9J,  'MODEL_C9J')
oView:EnableTitleView("VIEW_C9J",STR0032) //"Remuneração de Outra Empresa"

oView:AddGrid ( 'VIEW_T3H' , oStruT3H,  'MODEL_T3H')
oView:EnableTitleView("VIEW_T3H",STR0033) //"Informações de processos judiciais do trabalhador" 

oView:AddGrid ( 'VIEW_T3J' , oStruT3J,  'MODEL_T3J')
oView:EnableTitleView("VIEW_T3J",STR0034) //"Identificação do Estabelecimento/Lotação" 

oView:AddGrid ( 'VIEW_CMK' , oStruCMK,  'MODEL_CMK')

oView:AddGrid ( 'VIEW_T15' , oStruT15,  'MODEL_T15')
oView:EnableTitleView("VIEW_T15",STR0035) //"Operadoras de Planos de Saúde"

oView:AddGrid ( 'VIEW_T16' , oStruT16,  'MODEL_T16')
oView:EnableTitleView("VIEW_T16",STR0036) //"Dependente do Plano Privado de Saúde" 
oView:AddIncrementField( 'VIEW_T16', 'T16_SEQUEN' ) 

oView:AddField("VIEW_C9Vb", oStruC9Vb, 'MODEL_C9V')

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/

oView:CreateHorizontalBox( "PAINEL_SUPERIOR", 100 )

oView:CreateFolder( 'FOLDER_GERAL', 'PAINEL_SUPERIOR' )

oView:AddSheet( 'FOLDER_GERAL', 'ABA01', STR0037 ) //"Identificação do TSV"
oView:AddSheet( 'FOLDER_GERAL', 'ABA02', STR0038 ) //"Verbas Rescisórias" 
oView:AddSheet( 'FOLDER_GERAL', 'ABA03', STR0039 ) //"Protocolo de Transmissão" 

//Aba 1	
oView:CreateHorizontalBox( 'PAINEL_INFOIMV', 100,,, 'FOLDER_GERAL', 'ABA01' ) //"Informações do Término"/"Informações de Multiplus Vínculos"

oView:CreateFolder( 'FOLDER_INFOIMV', 'PAINEL_INFOIMV' )
	
oView:AddSheet( "FOLDER_INFOIMV", "ABA01", STR0040 ) //"Informações do Trabalhador/Término"
oView:CreateHorizontalBox( "C9Va",020,,, "FOLDER_INFOIMV" , "ABA01" )
oView:CreateHorizontalBox( "CUUa",080,,, "FOLDER_INFOIMV" , "ABA01" )

oView:AddSheet( "FOLDER_INFOIMV", "ABA02", STR0030 ) //Informações de Multiplus Vínculos
oView:CreateHorizontalBox( "CUUb",015,,, "FOLDER_INFOIMV" , "ABA02" ) //Indicador de Multiplus Vínculos
oView:CreateHorizontalBox( "C9J" ,085,,, "FOLDER_INFOIMV" , "ABA02" ) //"Remuneração de Outra Empresa"

//Aba 2
oView:CreateHorizontalBox( 'PAINEL_VR', 100,,, 'FOLDER_GERAL', 'ABA02' ) //"Informações do Término"/"Informações de Multiplus Vínculos"

oView:CreateFolder( 'FOLDER_VR', 'PAINEL_VR' )

oView:AddSheet( 'FOLDER_VR', 'ABA01', STR0041 )//"Informações de processos judiciais do trabalhador" 
oView:CreateHorizontalBox( "T3H", 100,,, "FOLDER_VR" , "ABA01" )

oView:AddSheet( 'FOLDER_VR', 'ABA02', STR0038 )//"Verbas Rescisórias do Trabalhador" 
oView:CreateHorizontalBox( "T3I", 030,,, "FOLDER_VR" , "ABA02" ) 
oView:CreateHorizontalBox( "T3J", 030,,, "FOLDER_VR" , "ABA02" )
oView:CreateHorizontalBox("PAINEL_RUBOPE",040,,,"FOLDER_VR","ABA02") //Rubricas/Operadoras de Saude

oView:CreateFolder( 'FOLDER_RUBOPE', 'PAINEL_RUBOPE' )
oView:AddSheet( 'FOLDER_RUBOPE', 'ABA01', STR0042 ) //"Informações Relativas às Verbas Rescisórias do Trabalhador"
oView:CreateHorizontalBox( 'CMK', 100,,, 'FOLDER_RUBOPE'  , 'ABA01' )

oView:AddSheet( 'FOLDER_RUBOPE', 'ABA02', STR0043 ) //"Informações de Plano Privado Coletivo Empresarial de Assistência à Saúde" 
oView:CreateHorizontalBox( 'T15', 050,,, 'FOLDER_RUBOPE'  , 'ABA02' )
oView:CreateHorizontalBox( 'T16', 050,,, 'FOLDER_RUBOPE'  , 'ABA02' )

//Aba 3
oView:CreateHorizontalBox( "C9Vb",100, , , "FOLDER_GERAL", "ABA03" )

/*-----------------------------------------------------------------------------------
						Amarracao para exibicao das informacoes
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_C9Va","C9Va")
oView:SetOwnerView( "VIEW_CUUa","CUUa")
oView:SetOwnerView( "VIEW_CUUb","CUUb")
oView:SetOwnerView( "VIEW_C9J","C9J")
oView:SetOwnerView( "VIEW_T3I","T3I")
oView:SetOwnerView( "VIEW_T3H","T3H")
oView:SetOwnerView( "VIEW_T3J","T3J")
oView:SetOwnerView( "VIEW_CMK","CMK")
oView:SetOwnerView( "VIEW_T15","T15")
oView:SetOwnerView( "VIEW_T16","T16")
oView:SetOwnerView( "VIEW_C9Vb","C9Vb")
 
///Tratamento para que alguns campos de controle interno não sejam exibidos na tela
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )



If !lMenuDif
	xFunRmFStr(@oStruC9Va,"C9V")
	
	oStruT3H:RemoveField('T3H_IDSUSP')
	oStruT3I:RemoveField('T3I_ID')
	oStruT3I:RemoveField('T3I_VERSAO')
	oStruCUUa:RemoveField('CUU_VERSAO')
	oStruCUUb:RemoveField('CUU_VERSAO')
	oStruT3J:RemoveField('T3J_ID')
	oStruT3J:RemoveField('T3J_VERSAO')
	oStruT3J:RemoveField('T3J_IDEDMD')
	oStruCMK:RemoveField('CMK_LOTTRB')
	oStruCMK:RemoveField('CMK_IDEDMD')
Endif
 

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

Local cVerAnt	 	as char
Local cProtocolo	as char
Local cVersao	 	as char
Local cChvRegAnt	as char
Local cEvento	 	as char
Local cNewId    	as char
Local nOperation	as numeric
Local nI        	as numeric
Local nII       	as numeric
Local nIJ      	as numeric
Local nIK			as numeric
Local nIJAdd	 	as numeric
Local nIKAdd	 	as numeric
Local aGrava		as array
Local aGravaCUU 	as array
Local aGravaT3H	as array
Local aGravaC9J	as array
Local aGravaT3I	as array
Local aGravaT3J	as array
Local aGravaCMK  	as array
Local aGravaT15  	as array
Local aGravaT16	as array
Local oModelC9V  	as object 
Local oModelCUU	as object 
Local oModelC9J 	as object 
Local oModelT3H	as object 
Local oModelT3I	as object 
Local oModelT3J	as object 
Local oModelCMK	as object 
Local oModelT15	as object 
Local oModelT16	as object 
Local lInclui 	as logical
Local lRetorno 	as logical

cVerAnt	:= ""
cProtocolo	:= ""
cVersao	:= ""
cChvRegAnt	:= ""
cEvento	:= ""
cNewId    	:= ""
nOperation	:= oModel:GetOperation()
nI        	:= 0
nII       	:= 0
nIJ      	:= 0
nIK			:= 0
nIJAdd	 	:= 0
nIKAdd	 	:= 0
aGrava		:= {}
aGravaCUU 	:= {}
aGravaT3H	:= {}
aGravaC9J	:= {}
aGravaT3I	:= {}
aGravaT3J	:= {}
aGravaCMK	:= {}
aGravaT15 	:= {}
aGravaT16 	:= {}
oModelC9V 	:= oModel:GetModel( "MODEL_C9V" )
oModelCUU	:= oModel:GetModel( "MODEL_CUU" )
oModelC9J 	:= oModel:GetModel( "MODEL_C9J" )
oModelT3H 	:= oModel:GetModel( "MODEL_T3H" )
oModelT3I 	:= oModel:GetModel( "MODEL_T3I" )
oModelT3J 	:= oModel:GetModel( "MODEL_T3J" )
oModelCMK	:= oModel:GetModel( "MODEL_CMK" )
oModelT15	:= oModel:GetModel( "MODEL_T15" )
oModelT16	:= oModel:GetModel( "MODEL_T16" )
lInclui 	:= ( ( nOperation == MODEL_OPERATION_UPDATE .and. lFirstOpe ) .or. ;
				( nOperation == MODEL_OPERATION_UPDATE .and. lExistAlt ) )

lRetorno	:= .T.

Begin Transaction
	
	If 	lInclui

		//Funcao para carregar os valores correntes do cadastro
	 	TAF280Carr( oModel, oModelC9V, oModelCUU, oModelC9J, oModelT3H, oModelT3I, oModelT3J, oModelCMK, oModelT15, oModelT16, aGrava, aGravaCUU, aGravaC9J, aGravaT3H, aGravaT3I, aGravaT3J, aGravaCMK, aGravaT15, aGravaT16 )

		//Esta funcao desativa o model corrente e inicia a operacao de inclusao das operacoes realizadas
		TAF280Comm( oModel, oModelC9V, oModelCUU, oModelC9J, oModelT3H, oModelT3I, oModelT3J, oModelCMK, oModelT15, oModelT16, aGrava, aGravaCUU, aGravaC9J, aGravaT3H, aGravaT3I, aGravaT3J, aGravaCMK, aGravaT15, aGravaT16, lInclui )
		
		//Volto a variavel para o valor original, aguardando a proxima operacao a ser realizada
		lExistAlt := .F.
	
	//Alteracao ou exclusao manual do evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE

		//Posicionando no registro para que nao ocorra erros durante o processo de validacao
		C9V->( DBSetOrder( 2 ) )
		If C9V->( MsSeek( xFilial( "C9V" ) + M->C9V_ID + "1" ) )

			//Verifica se o evento ja foi trasmitido ao RET
			If C9V->C9V_STATUS $ ( "4" )
				
				//Funcao para carregar os valores correntes do cadastro
	 			TAF280Carr( oModel, oModelC9V, oModelCUU, oModelC9J, oModelT3H, oModelT3I, oModelT3J, oModelCMK, oModelT15, oModelT16, aGrava, aGravaCUU, aGravaC9J, aGravaT3H, aGravaT3I, aGravaT3J, aGravaCMK, aGravaT15, aGravaT16 )	 	
				
				//Seto o registro corrente como Inativo
				FAltRegAnt( "C9V", "2" )
				
				//Esta funcao desativa o model corrente e inicia a operacao de inclusao das operacoes realizadas
				TAF280Comm( oModel, oModelC9V, oModelCUU, oModelC9J, oModelT3H, oModelT3I, oModelT3J, oModelCMK, oModelT15, oModelT16, aGrava, aGravaCUU, aGravaC9J, aGravaT3H, aGravaT3I, aGravaT3J, aGravaCMK, aGravaT15, aGravaT16, lInclui )
					
			ElseIf C9V->C9V_STATUS == ( "2" )
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno := .F.
			Elseif C9V->C9V_STATUS == ( "6" )
				TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
				lRetorno := .F.
			Endif
			
			If lRetorno
				FwFormCommit( oModel )
			Endif			
		EndIf 
	ElseIf nOperation == MODEL_OPERATION_DELETE 
		
		If C9V->C9V_STATUS == "4" .AND. C9V_EVENTO == "E"
			TAFMsgVldOp(oModel,"4")//"Registro não pode ser excluído, pois o evento de exclusão já se encontra base do RET"  
			lRetorno := .F.
		
		Elseif C9V->C9V_STATUS == "7" .AND. C9V_EVENTO == "E" 
     		TAFMsgVldOp(oModel,"4")//"Registro não pode ser excluído, pois o evento de exclusão já se encontra base do RET"
			lRetorno := .F.
		Else
			oModel:DeActivate()
			oModel:SetOperation( 5 ) 	
			oModel:Activate()
			FwFormCommit( oModel )
		Endif
		
	EndIf

End Transaction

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
Static Function TAF280Carr( oModel, oModelC9V, oModelCUU, oModelC9J, oModelT3H, oModelT3I, oModelT3J, oModelCMK, oModelT15, oModelT16, aGrava, aGravaCUU, aGravaC9J, aGravaT3H, aGravaT3I, aGravaT3J, aGravaCMK, aGravaT15, aGravaT16 )

Local nI    as numeric
Local nII   as numeric
Local nT3I  as numeric
Local nT3H  as numeric
Local nT3J  as numeric
Local nC9J  as numeric
Local nCMK  as numeric
Local nT15  as numeric
Local nT16  as numeric

 nI    := 0
 nII   := 0
 nT3I  := 0
 nT3H  := 0
 nT3J  := 0
 nC9J  := 0
 nCMK  := 0
 nT15  := 0
 nT16  := 0

For nI := 1 to Len( oModelC9V:aDataModel[1] )
	aAdd( aGrava, { oModelC9V:aDataModel[1,nI,1], oModelC9V:aDataModel[1,nI,2] } )
Next nI					

For nI := 1 to Len( oModelCUU:aDataModel[1] )
	aAdd( aGravaCUU, { oModelCUU:aDataModel[1,nI,1], oModelCUU:aDataModel[1,nI,2] } )
Next nI

For nT3I := 1 to oModel:GetModel( "MODEL_T3I" ):Length()
	oModel:GetModel( "MODEL_T3I" ):GoLine(nT3I)
	If !oModel:GetModel( "MODEL_T3I" ):IsDeleted()		
		aAdd(aGravaT3I,{oModelT3I:GetValue("T3I_IDEDMD")})
		For nT3J := 1 to oModel:GetModel( "MODEL_T3J" ):Length()
			oModel:GetModel( "MODEL_T3J" ):GoLine(nT3J)
			If !oModel:GetModel( "MODEL_T3J" ):IsEmpty()	
				If !oModel:GetModel( "MODEL_T3J" ):IsDeleted()
					
						aAdd (aGravaT3J ,{oModelT3I:GetValue("T3I_IDEDMD"),;
											oModelT3J:GetValue('T3J_ESTABE'),;											
				  							oModelT3J:GetValue("T3J_LOTTRB"),;
											oModelT3J:GetValue('T3J_GRAUEX'),;
											oModelT3J:GetValue('T3J_INDCSU')}) 
																	
					For nCMK := 1 to oModel:GetModel( "MODEL_CMK" ):Length()
							oModel:GetModel( "MODEL_CMK" ):GoLine(nCMK)
						If !oModel:GetModel( "MODEL_CMK" ):IsEmpty()	
							If !oModel:GetModel( "MODEL_CMK" ):IsDeleted()
								
									aAdd (aGravaCMK ,{oModelT3I:GetValue("T3I_IDEDMD"),;
				  										oModelT3J:GetValue("T3J_ESTABE"),;
				  										oModelT3J:GetValue('T3J_LOTTRB'),;
														oModelCMK:GetValue('CMK_CODRUB'),;
														oModelCMK:GetValue('CMK_QTDRUB'),;
														oModelCMK:GetValue('CMK_VLRUNI'),;					
														oModelCMK:GetValue('CMK_VLRRUB'),;
														oModelCMK:GetValue('CMK_FATORR')}) 
							EndIf
						EndIf
					Next //nCMK		
						
					For nT15 := 1 to oModel:GetModel( "MODEL_T15" ):Length()
							oModel:GetModel( "MODEL_T15" ):GoLine(nT15)
						If !oModel:GetModel( "MODEL_T15" ):IsEmpty()	
							If !oModel:GetModel( "MODEL_T15" ):IsDeleted()
								
									aAdd (aGravaT15 ,{oModelT3I:GetValue("T3I_IDEDMD"),;
				  										oModelT3J:GetValue("T3J_ESTABE"),;
				  										oModelT3J:GetValue('T3J_LOTTRB'),; 
														oModelT15:GetValue('T15_CNPJOP'),;
														oModelT15:GetValue('T15_REGANS'),;
														oModelT15:GetValue('T15_VLPGTI')}) 
														
								For nT16 := 1 to oModel:GetModel( "MODEL_T16" ):Length()
										oModel:GetModel( "MODEL_T16" ):GoLine(nT16)
									If !oModel:GetModel( "MODEL_T16" ):IsEmpty()	
										If !oModel:GetModel( "MODEL_T16" ):IsDeleted()
												aAdd (aGravaT16 ,{oModelT3I:GetValue("T3I_IDEDMD"),;
				  													oModelT3J:GetValue("T3J_ESTABE"),;
				  													oModelT3J:GetValue('T3J_LOTTRB'),;
																	oModelT15:GetValue('T15_CNPJOP'),;	
																	oModelT16:GetValue('T16_SEQUEN'),;																
																	oModelT16:GetValue('T16_CPFDEP'),;
																	oModelT16:GetValue('T16_DTNDEP'),;
																	oModelT16:GetValue('T16_NOMDEP'),;
																	oModelT16:GetValue('T16_VPGDEP')}) 
										EndIf
									EndIf
								Next //nT16
																			
							EndIf
						EndIf
					Next //nT15		
							
				EndIf
			EndIf
		Next //nT3J					               
	EndIf
Next //nT3I			


For nT3H := 1 to oModel:GetModel( "MODEL_T3H" ):Length()
					  oModel:GetModel( "MODEL_T3H" ):GoLine(nT3H)
	If !oModel:GetModel( "MODEL_T3H" ):IsEmpty()	
		If !oModel:GetModel( "MODEL_T3H" ):IsDeleted()
			aAdd (aGravaT3H ,{oModelT3H:GetValue("T3H_TPTRIB"),;
								   	oModelT3H:GetValue('T3H_IDPROC'),; 
								   	oModelT3H:GetValue('T3H_CODSUS'),;
								   	"S2399"})
		EndIf
	EndIF
Next//nT3H		

For nC9J := 1 to oModel:GetModel( "MODEL_C9J" ):Length()
				   oModel:GetModel( "MODEL_C9J" ):GoLine(nC9J)
	If !oModel:GetModel( "MODEL_C9J" ):IsEmpty()	
		If !oModel:GetModel( "MODEL_C9J" ):IsDeleted()
				aAdd (aGravaC9J ,{oModelC9J:GetValue("C9J_TPINSC"),;
									oModelC9J:GetValue("C9J_NRINSC"),;
									oModelC9J:GetValue("C9J_CODCAT"),;
									oModelC9J:GetValue("C9J_VLREMU")})
		EndIf
	EndIF
Next//nC9J	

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
Static Function 	TAF280Comm( oModel, oModelC9V, oModelCUU, oModelC9J, oModelT3H, oModelT3I, oModelT3J, oModelCMK, oModelT15, oModelT16, aGrava, aGravaCUU, aGravaC9J, aGravaT3H, aGravaT3I, aGravaT3J, aGravaCMK, aGravaT15, aGravaT16, lFirsOpe )

Local cVersao    as char
Local cVerAnt    as char
Local cProtocolo as char
Local cEvento    as char
Local cNewId     as char
Local nI         as numeric
Local nII        as numeric
Local nIJ        as numeric
Local nIK        as numeric
Local nT3I       as numeric
Local nT3H       as numeric
Local nT3J       as numeric
Local nC9J       as numeric
Local nCMK       as numeric
Local nT15       as numeric
Local nT16       as numeric
Local nT3IAdd	   as numeric
Local nT3HAdd	   as numeric
Local nT3JAdd	   as numeric
Local nC9JAdd	   as numeric
Local nCMKAdd	   as numeric
Local nT15Add	   as numeric
Local nT16Add	   as numeric
Local nIJAdd	   as numeric
Local nIKAdd	   as numeric

cVersao    := ""
cVerAnt    := oModelC9V:GetValue( "C9V_VERSAO" )
cProtocolo := oModelC9V:GetValue( "C9V_PROTUL" )
cEvento    := oModelC9V:GetValue( "C9V_EVENTO" )
cNewId     := ""
nI         := 0
nII        := 0
nIJ        := 0
nIK        := 0
nT3I       := 0
nT3H       := 0
nT3J       := 0
nC9J       := 0
nCMK       := 0
nT15       := 0
nT16       := 0
nT3IAdd	:= 0
nT3HAdd	 := 0
nT3JAdd	 := 0
nC9JAdd	 := 0
nCMKAdd	 := 0
nT15Add	 := 0
nT16Add	 := 0
nIJAdd	 	 := 0
nIKAdd	     := 0

oModel:DeActivate()
oModel:SetOperation( 3 )
oModel:Activate()

For nI := 1 to Len( aGrava )
	oModel:LoadValue( "MODEL_C9V", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
Next nI

For nI := 1 to Len( aGravaCUU )
	oModel:LoadValue( "MODEL_CUU", aGravaCUU[nI,1], aGravaCUU[nI,2] )
Next nI
	
For nT3I := 1 to Len( aGravaT3I )
	
	If nT3I > 1
		oModel:GetModel( "MODEL_T3I" ):AddLine()
	EndIf
	
	oModel:LoadValue( "MODEL_T3I", "T3I_IDEDMD", aGravaT3I[nT3I][1] )
	
	nT3JAdd := 1
	For nT3J := 1 to Len( aGravaT3J )
	
		If aGravaT3J[nT3J][1] == aGravaT3I[nT3I][1] 
			If nT3JAdd > 1
				oModel:GetModel( "MODEL_T3J" ):AddLine()
			EndIf
	
			oModel:LoadValue( "MODEL_T3J", "T3J_ESTABE", aGravaT3J[nT3J][2] )
			oModel:LoadValue( "MODEL_T3J", "T3J_LOTTRB", aGravaT3J[nT3J][3] )
			oModel:LoadValue( "MODEL_T3J", "T3J_GRAUEX", aGravaT3J[nT3J][4] )
			oModel:LoadValue( "MODEL_T3J", "T3J_INDCSU", aGravaT3J[nT3J][5] )
			
			nCMKAdd := 1		
			For nCMK := 1 to Len( aGravaCMK )
				IF aGravaCMK[nCMK][3] == aGravaT3J[nT3J][3] .and. aGravaCMK[nCMK][2] == aGravaT3J[nT3J][2] .and. aGravaCMK[nCMK][1] == aGravaT3I[nT3I][1]
					
					If nCMKAdd > 1
						oModel:GetModel( "MODEL_CMK" ):AddLine()
					EndIf
	
					oModel:LoadValue( "MODEL_CMK", "CMK_CODRUB", aGravaCMK[nCMK][4] )
					oModel:LoadValue( "MODEL_CMK", "CMK_QTDRUB", aGravaCMK[nCMK][5] )
					oModel:LoadValue( "MODEL_CMK", "CMK_VLRUNI", aGravaCMK[nCMK][6] )
					oModel:LoadValue( "MODEL_CMK", "CMK_VLRRUB", aGravaCMK[nCMK][7] )				
					oModel:LoadValue( "MODEL_CMK", "CMK_FATORR", aGravaCMK[nCMK][8] )
				
				nCMKAdd++
				EndIf										
		   Next //nCMK
		   
		  	nT15Add := 1		
			For nT15 := 1 to Len( aGravaT15 )
				IF aGravaT15[nT15][3] == aGravaT3J[nT3J][3] .and. aGravaT15[nT15][2] == aGravaT3J[nT3J][2] .and. aGravaT15[nT15][1] == aGravaT15[nT3I][1]
					
					If nT15Add > 1
						oModel:GetModel( "MODEL_T15" ):AddLine()
					EndIf
	
					oModel:LoadValue( "MODEL_T15", "T15_CNPJOP", aGravaT15[nT15][4] )
					oModel:LoadValue( "MODEL_T15", "T15_REGANS", aGravaT15[nT15][5] )
					oModel:LoadValue( "MODEL_T15", "T15_VLPGTI", aGravaT15[nT15][6] )
					oModel:LoadValue( "MODEL_T15", "T15_NOMEVE", "S2399")
					
					nT16Add := 1		
					For nT16 := 1 to Len( aGravaT16 )
						IF aGravaT16[nT16][4] == aGravaT3J[nT3J][4] .and. aGravaT16[nT16][3] == aGravaT3J[nT3J][3] .and. aGravaT16[nT16][2] == aGravaT3J[nT3J][2] .and. aGravaT16[nT16][1] == aGravaT3I[nT3I][1]
					
							If nT16Add > 1
								oModel:GetModel( "MODEL_T16" ):AddLine()
							EndIf
							oModel:LoadValue( "MODEL_T16", "T16_SEQUEN",	aGravaT6M[nT16][1] )
							oModel:LoadValue( "MODEL_T16", "T16_CPFDEP", aGravaT16[nT16][5] )
							oModel:LoadValue( "MODEL_T16", "T16_DTNDEP", aGravaT16[nT16][6] )
							oModel:LoadValue( "MODEL_T16", "T16_NOMDEP", aGravaT16[nT16][7] )
							oModel:LoadValue( "MODEL_T16", "T16_VPGDEP", aGravaT16[nT16][8] )
							oModel:LoadValue( "MODEL_T16", "T16_NOMEVE", "S2399" )
				
							nT16Add++
						EndIf										
		   			Next //nT16
		   
				nT15Add++
				EndIf										
		   Next //nT15
		  	   	
		   nT3JAdd++  
		Endif		
	Next //nT3J
	  
Next //nT3I		

For nT3H := 1 to Len( aGravaT3H )

	oModel:GetModel( "MODEL_T3H" ):LVALID := .T.	
	
	If nT3H > 1
		oModel:GetModel( "MODEL_T3H" ):AddLine()
	EndIf
	
	oModel:LoadValue( "MODEL_T3H", "T3H_TPTRIB", aGravaT3H[nT3H][1] )
	oModel:LoadValue( "MODEL_T3H", "T3H_IDPROC", aGravaT3H[nT3H][2] )
	oModel:LoadValue( "MODEL_T3H", "T3H_CODSUS", aGravaT3H[nT3H][3] )
	oModel:LoadValue( "MODEL_T3H", "T3H_NOMEVE", "S2399" )
	
Next 

For nC9J := 1 to Len( aGravaC9J )
	
	oModel:GetModel( "MODEL_C9J" ):LVALID := .T.	
	
	If nC9J > 1
		oModel:GetModel( "MODEL_C9J" ):AddLine()
	EndIf
	
	oModel:LoadValue( "MODEL_C9J", "C9J_TPINSC", aGravaC9J[nC9J][1] )
	oModel:LoadValue( "MODEL_C9J", "C9J_NRINSC", aGravaC9J[nC9J][2] )
	oModel:LoadValue( "MODEL_C9J", "C9J_CODCAT", aGravaC9J[nC9J][3] )
	oModel:LoadValue( "MODEL_C9J", "C9J_VLREMU", aGravaC9J[nC9J][4] )
	oModel:LoadValue( "MODEL_C9J", "C9J_NOMEVE", "S2399" )
	
Next          
         
cVersao := xFunGetVer()

oModel:LoadValue( "MODEL_C9V", "C9V_VERSAO", cVersao )
oModel:LoadValue( "MODEL_C9V", "C9V_STATUS", "" )
oModel:LoadValue( "MODEL_CUU", "CUU_NOMEVE", "S2399" )
oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2399" )


If !lFirsOpe
	oModel:LoadValue( "MODEL_C9V", "C9V_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_C9V", "C9V_PROTPN", cProtocolo )
	oModel:LoadValue( "MODEL_C9V", "C9V_PROTUL", "" )
	oModel:LoadValue( "MODEL_C9V", "C9V_STATUS", "" )

	If cEvento == "E"
		oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "I" )
	Else
		oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "A" )
	EndIf
	
Else	
	cNewId := GetSX8Num( "C9V", "C9V_ID" )
	oModel:LoadValue( "MODEL_C9V", "C9V_ID", cNewId )
	C9V->( ConfirmSX8() )
	oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "I" )

EndIf

IF lFirsOpe
	FwFormCommit( oModel )
EndIF

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF280Cad

Regras cadastrais para gravacao das informacoes do registro S-2399 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin
@since 04/02/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF280Cad( cCabec, aChave, lTransmit, oModel )

Local nC9V		as numeric
Local aRull   as array
Local aCmpTrb	as array

nC9V		:= 0
aRull   	:= {}
aCmpTrb	:= {"C9V_NOME","C9V_SEXO","C9V_RCCOR","C9V_ESTCIV","C9V_GRINST","C9V_DTNASC","C9V_CODPAI","C9V_CODUF","C9V_CODMUN","C9V_PAINAC","C9V_NOMMAE","C9V_NOMPAI",;
					"C9V_NRCTPS","C9V_SERCTP","C9V_UFCTPS","C9V_NRRIC","C9V_OREMRI","C9V_DTEXRI","C9V_NRRG","C9V_OREMRG","C9V_DTEMRG","C9V_NRRNE","C9V_OREMRN","C9V_DTEMRN",;
					"C9V_NUMOC","C9V_OREMOC","C9V_DTEXOC","C9V_DTVLOC","C9V_NRCNH","C9V_DTEXCN","C9V_DTVLCN","C9V_PAIS","C9V_UF","C9V_MUN","C9V_NOMCID","C9V_TPLOGR",;
   					"C9V_LOGRAD","C9V_NRLOG","C9V_COMLOG","C9V_BAIRRO","C9V_CEP","C9V_DTCHEG","C9V_CASBRA","C9V_FILBRA","C9V_DEFFIS","C9V_DEFVIS","C9V_DEFAUD",;
					"C9V_DEFMEN","C9V_DEFINT","C9V_REABIL","C9V_OBSDEF","C9V_APOSEN","C9V_DDDFPR","C9V_FONPRC","C9V_DDDFAL","C9V_FONALT","C9V_EMAILP","C9V_EMAILA","C9V_DTALT","C9V_UFCNH",;
					"C9V_DTPCNH","C9V_CATCNH","C9V_CCTRAE","C9V_PRIEMP","C9V_MATRIC"}

if oDados:XPathHasNode(cCabec + "ideTrabSemVinculo/cpfTrab")
	aAdd( aRull, { "C9V_CPF"  , FTafGetVal( cCabec + "ideTrabSemVinculo/cpfTrab", "C", .F. )} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_C9V", "C9V_CPF" , C9V->C9V_CPF )	
Endif	
	
if oDados:XPathHasNode(cCabec + "ideTrabSemVinculo/nisTrab")	
	aAdd( aRull, { "C9V_NIS"  , FTafGetVal( cCabec + "ideTrabSemVinculo/nisTrab", "C", .F. )} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_C9V", "C9V_NIS" , C9V->C9V_NIS )	
Endif

//Incluir os dados dos campos que não fazem parte do evento S2399, mas estão na tabela C9V.
DBSelectArea("C9V")
C9V->(DBSetOrder(4))
If C9V->(MsSeek( xFilial( "C9V" ) + FTafGetVal( aChave[1][3]) + "S2300" + "1" ))
		For nC9V := 1 to Len(aCmpTrb)
			aAdd( aRull, { aCmpTrb[nC9V] , &("C9V->" + aCmpTrb[nC9V])} )
		Next
EndIf
C9V->(DbCloseArea())


Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF280Rul

Regras para gravacao das informacoes do registro S-2399 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF280Rul(cCabec, aChave, cInconMsg, nSeqErrGrv, lTransmit, oModel)

Local cIdMotDes as char
Local cCatci	  as char
Local nCUU		  as numeric
Local aRull  	  as array
Local aIncons   as array
Local aCmpTVS	  as array

cIdMotDes := ""
cCatci	  := ""
nCUU		  := 0
aRull  	  := {}
aIncons   := {}
aCmpTVS	  := 	{"CUU_DTINAV","CUU_CATAV","CUU_DTINCI","CUU_CARCI","CUU_FUNCI","CUU_CBOCI","CUU_VLSLCI","CUU_UNSLCI","CUU_DSVRCI","CUU_OPFGCI","CUU_DTFGCI","CUU_DTINSP","CUU_CATSP",;
						"CUU_CARSP","CUU_FUNSP","CUU_CBOSP","CUU_VLSLSP","CUU_UNSLSP","CUU_DSVRSP","CUU_DTINDS","CUU_CATDS","CUU_CATODS","CUU_CNPJDS","CUU_DTADDS","CUU_MATODS","CUU_DTINES","CUU_CATES",;
 						"CUU_NATEES","CUU_NIVEES","CUU_AREAES","CUU_NRAPES","CUU_VLBLES","CUU_DTTEES","CUU_CNPEES","CUU_NOMEES","CUU_LOGEES","CUU_NLGEES","CUU_BAREES","CUU_CEPES","CUU_UFES","CUU_MUNES",;
 						"CUU_CNPAES","CUU_NOMAES","CUU_LOGAES","CUU_NLGAES","CUU_BARAES","CUU_CEPAES","CUU_UFAES","CUU_MUNAES","CUU_CPFCES","CUU_NOMCES","CUU_DTERCI","CUU_TPDDCI","CUU_BCCPCI",;
 						"CUU_BCIRCI","CUU_BCFGCI","CUU_BCMACI","CUU_VDCPCI","CUU_VPRVCI","CUU_VDESCI","CUU_VLIQCI","CUU_DTTESP","CUU_DTTEDS","CUU_DTERES","CUU_NATATV","CUU_ONUSCE","CUU_CNPJTC","CUU_MATRCE",;
 						"CUU_DTADTC"}

//Informacoes Trabalhador Avulso
if oDados:XPathHasNode(cCabec + "infoTSVTermino/dtTerm")
	aAdd( aRull, { "CUU_DTERAV", FTafGetVal( cCabec + "infoTSVTermino/dtTerm"				, "D", .F. )} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_CUU", "CUU_DTERAV", CUU->CUU_DTERAV )	
Endif

if oDados:XPathHasNode(cCabec + "infoTSVTermino/mtvDesligTSV")
	aAdd( aRull, {"CUU_MOTDES", FGetIdInt( "tpDesligDiretorNaoEmpregado","", cCabec + "infoTSVTermino/mtvDesligTSV",,,,@cInconMsg, @nSeqErrGrv )})
ElseIf lTransmit
	oModel:LoadValue( "MODEL_CUU", "CUU_MOTDES", CUU->CUU_MOTDES )	
Endif

if oDados:XPathHasNode(cCabec + "infoTSVTermino/quarentena/dtFimQuar")
	aAdd( aRull, { "CUU_DTQUA" , FTafGetVal( cCabec + "infoTSVTermino/quarentena/dtFimQuar"	, "D", .F.)} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_CUU", "CUU_DTQUA", CUU->CUU_DTQUA )	
Endif

if oDados:XPathHasNode( cCabec + "ideTrabSemVinculo/codCateg" )
	aAdd( aRull, { "CUU_CATCI" , FGetIdInt( "codCateg","", cCabec + "ideTrabSemVinculo/codCateg",,,,@cInconMsg, @nSeqErrGrv )} )
ElseIf lTransmit
		oModel:LoadValue( "MODEL_CUU", "CUU_CATCI", CUU->CUU_CATCI )	
Endif

if oDados:XPathHasNode( cCabec + "ideTrabSemVinculo/codCateg" )
	aAdd( aRull, { "CUU_CATCI" , FGetIdInt( "codCateg","", cCabec + "ideTrabSemVinculo/codCateg",,,,@cInconMsg, @nSeqErrGrv )} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_CUU", "CUU_CATCI", CUU->CUU_CATCI )	
Endif

if oDados:XPathHasNode( cCabec + "infoTSVTermino/verbasResc/infoMV/indMV" )
	aAdd( aRull, { "CUU_INDMVI" , FTafGetVal( cCabec + "infoTSVTermino/verbasResc/infoMV/indMV" , "C", .F. )} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_CUU", "CUU_INDMVI", CUU->CUU_INDMVI )	
Endif

//Incluir os dados dos campos que não fazem parte do evento S2399, mas estão na tabela CUU.
DBSelectArea("C9V")
C9V->(DBSetOrder(4))
If C9V->(MsSeek( xFilial( "C9V" ) + FTafGetVal( aChave[1][3]) + "S2300" + "1" ))
	DBSelectArea("CUU")
	CUU->(DBSetOrder(1))
	//CUU_FILIAL+CUU_ID+CUU_VERSAO+CUU_NOMEVE    
	If CUU->(MsSeek( xFilial( "CUU" ) + C9V->C9V_ID + C9V->C9V_VERSAO  + "S2300" ))  
		For nCUU := 1 to Len(aCmpTVS)
			aAdd( aRull, { aCmpTVS[nCUU], &("CUU->" + aCmpTVS[nCUU])} )
		Next
	EndIf
	CUU->(DbCloseArea())
EndIf
C9V->(DbCloseArea())


Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF280Grv    

Funcao de gravacao para atender o registro S-2399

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

Local cCmpsNoUpd 	as char
Local nI         	as numeric
Local n3		  	as numeric
Local nSeqErrGrv 	as numeric
Local lTransmit	as logical
Local lRet  		as logical
Local aIncons    	as array
Local aRulesCad	as array
Local aRulesTSV	as array
Local aChave		as array				
Local aCmpTSV		as array
Local oModel		as object
Local cCabec     	as char
Local cCMKPath   	as char
Local cT3IPath	as char
Local cT3JPath	as char
Local cC9JPath	as char
Local cT3HPath 	as char
Local cCMKPath	as char
Local cT15Path 	as char
Local cT16Path 	as char
Local nCMK       	as numeric
Local nT3I       	as numeric
Local nT3J       	as numeric
Local nC9V			as numeric
Local nC9J			as numeric
Local nT3H			as numeric
Local nT15			as numeric
Local nT16			as numeric
Local nTIndC	 	as numeric
Local nIndChv	   	as numeric
Local cIdFunc    	as char
Local cInconMsg  	as char
Local cIdProc		as char
Local cIdTabRub	as char	

Private lVldModel as logical
Private oDados    as object

Default cLayout   := ""
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil

cCmpsNoUpd  := "|C9V_FILIAL|C9V_ID|C9V_VERSAO|C9V_VERANT|C9V_PROTUL|C9V_PROTPN|C9V_EVENTO|C9V_STATUS|C9V_ATIVO|"
nI         	:= 0
n3		  	:= 0
nSeqErrGrv 	:= 0
lTransmit	:= .F.
lRet  		:= .F.
aIncons    	:= {}
aRulesCad	:= {}
aRulesTSV	:= {}
aChave		:= {}					
aCmpTSV		:= {,}
oModel     	:= Nil
cCabec     	:= "/eSocial/evtTSVTermino/" 
cCMKPath   	:= ""
cT3IPath   	:= ""
cT3JPath   	:= ""
cC9JPath    := ""
cT3HPath 	:= ""
cCMKPath	:= ""
cT15Path 	:= ""
cT16Path 	:= ""
nCMK       	:= 0
nT3I       	:= 0
nT3J       	:= 0
nC9V			:= 0
nC9J			:= 0
nT3H			:= 0
nT15			:= 0
nT16			:= 0
nTIndC	 	:= 1
nIndChv		:= 4
cIdFunc    	:= ""
cMensagem	:= ""
cEnter		:= Chr(13) + Chr(10)  
cInconMsg  	:= ""
lVldModel := .T. 
oDados    := {}


	oDados := oXML
	
	//cIdFunc	  := FGetIdInt( "cpfTrab", "matricula", cCabec + "ideTrabSemVinculo/cpfTrab", cCabec + "ideVinculo/matricula" )
	//cIdMotDes := FGetIdInt( "tpDesligDiretorNaoEmpregado" , "", cCabec + "infoTSVTermino/mtvDesligTSV" )
	
	
	//Chave do Registro
	aAdd( aChave, { "C", "C9V_CPF"   , cCabec + "ideTrabSemVinculo/cpfTrab", .F. } )
	aAdd( aChave, { "C", "C9V_NOMEVE", "S2399"                           , .T. } )
	
	cCPF	:= oDados:XPathGetNodeValue( cCabec + "ideTrabSemVinculo/cpfTrab" )
	
	cChave := cCPF + "S2399"
	
	//Verifica se o evento ja existe na base
	("C9V")->( DbSetOrder( nIndChv ) )
	If ("C9V")->( MsSeek( FTafGetFil( cFilEv , @aIncons , "C9V" ) + cChave + '1' ) )
		nOpc		:= 4
		lTransmit	:= IIF(C9V->C9V_STATUS == '4',.T.,.F.)
	EndIf
	
	If !(('C9V')->( MsSeek( FTafGetFil( cFilEv , @aIncons , "C9V" ) + Padr(cCPF, TamSX3("C9V_CPF")[1]) + "S2300" + "1" )))
		Aadd( aIncons, "000011")	//'Para a integração do evento de alteração S-2306 (Trabalhador Sem Vínculo - Alteração Contratual) ou 
									//término S-2399 (Trabalhador Sem Vínculo - Término), é necessário que exista o evento S-2300 (Trabalhador 
									//Sem Vínculo - Início) correspondente ao evento de alteração ou término do trabalhador sem vínculo.'
	Else
		If C9V->C9V_STATUS == "3"
			Aadd( aIncons, "000013") //'O evento de alteração ou término do trabalhador sem vínculo integrado, S-2305 (Trabalhador Sem Vínculo - Alteração Contratual) ou S-2399 (Trabalhador Sem Vínculo - Término), possui o evento pai S-2300 (Trabalhador Sem Vínculo - Início) rejeitado pelo Governo.'
		
//		Elseif C9V->C9V_STATUS <> '4'
//			Aadd( aIncons, "000023") //'O evento de alteração ou término do trabalhador sem vínculo integrado, S-2305 (Trabalhador Sem Vínculo - Alteração Contratual) ou S-2399 (Trabalhador Sem Vínculo - Término), possui o evento pai S-2300 (Trabalhador Sem Vínculo - Início) aguardando retorno do Governo.'
		EndIf
	EndIf
	Begin Transaction
	
		//Funcao para validar se a operacao desejada pode ser realizada
		If FTafVldOpe( "C9V", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA280", cCmpsNoUpd )
		
			//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais - C9V )
			aRulesCad := TAF280Cad( cCabec, aChave, lTransmit, oModel)
	
			//Carrego array com os campos De/Para de gravacao das informacoes ( Sem Vinculo - CUU )
			aRulesTSV := TAF280Rul( cCabec, aChave,@cInconMsg, @nSeqErrGrv, lTransmit, oModel )
		
			//Caso se trate de uma inclusão gravo o evento na tabela C9V
			If nOpc == 3 .or. nOpc == 4
				oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2399" )
				oModel:LoadValue( "MODEL_CUU", "CUU_NOMEVE", "S2399" )
			EndIf
	
			//Quando se tratar de uma exclusao direta apenas preciso realizar
			//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
			If nOpc <> 5
	
				oModel:LoadValue( "MODEL_C9V", "C9V_FILIAL", C9V->C9V_FILIAL )
		
				//Rodo o aRulesCad para gravar as informacoes cadastrais
				For nI := 1 to Len( aRulesCad )
					oModel:LoadValue( "MODEL_C9V", aRulesCad[nI,1], aRulesCad[nI,2] )
				Next nI
	
				//Rodo o aRulesTSV para gravar as informacoes contratuais
				For nI := 1 to Len( aRulesTSV )
					oModel:LoadValue( "MODEL_CUU", aRulesTSV[nI,1], aRulesTSV[nI,2] )
				Next nI
	
				//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Cadastro de Descrição da Atividade )
	
				nT3I := 1
				cT3IPath := cCabec + "infoTSVTermino/verbasResc/dmDev[" + AllTrim(Str(nT3I)) + "]"
				
				If nOpc == 4 .and. oDados:XPathHasNode( cT3IPath )
					For n3 := 1 to oModel:GetModel( "MODEL_T3I" ):Length()
						oModel:GetModel( "MODEL_T3I" ):GoLine(n3)
						oModel:GetModel( "MODEL_T3I" ):DeleteLine()
					Next n3
				EndIf
					
				nT3I := 1
				While oDados:XPathHasNode(cT3IPath)
					
					oModel:GetModel( "MODEL_T3I" ):lValid:= .T.
				
					If nOpc == 4 .Or. nT3I > 1
						oModel:GetModel( "MODEL_T3I" ):AddLine()
					EndIf
					
					if oDados:XPathHasNode(cT3IPath + "/ideDmDev")
						oModel:LoadValue( "MODEL_T3I", "T3I_IDEDMD", FTafGetVal( cT3IPath + "/ideDmDev", "C", .F., @aIncons, .F. ) )
					ElseIf lTransmit
	 					oModel:LoadValue( "MODEL_T3I", "T3I_IDEDMD", T3I->T3I_IDEDMD ) 					
	 				EndIf
					
					nT3J := 1
					cT3JPath := cT3IPath + "/ideEstabLot[" + AllTrim(Str(nT3J)) + "]"
					
					If nOpc == 4 .and. oDados:XPathHasNode( cT3JPath )
						For n3 := 1 to oModel:GetModel( "MODEL_T3J" ):Length()
							oModel:GetModel( "MODEL_T3J" ):GoLine(n3)
							oModel:GetModel( "MODEL_T3J" ):DeleteLine()
						Next n3
					EndIf
	
					nT3J := 1					
					While oDados:XPathHasNode(cT3JPath)
						
						oModel:GetModel( "MODEL_T3J" ):lValid:= .T.
						
						If nOpc == 4 .Or. nT3J > 1
							oModel:GetModel( "MODEL_T3J" ):AddLine()
						EndIf
						
						if oDados:XPathHasNode(	cT3JPath + "/tpInsc" , cT3JPath + "/nrInsc" )
							oModel:LoadValue( "MODEL_T3J", "T3J_ESTABE", FGetIdInt( "tpInsc", "nrInsc", cT3JPath + "/tpInsc" , cT3JPath + "/nrInsc",,,@cInconMsg, @nSeqErrGrv) ) 
						ElseIf lTransmit
	 						oModel:LoadValue( "MODEL_T3J", "T3J_ESTABE", T3J->T3J_ESTABE ) 					
						EndIf
						
						if oDados:XPathHasNode(cT3JPath + "/codLotacao")				
							oModel:LoadValue( "MODEL_T3J", "T3J_LOTTRB", FGetIdInt( "codLotacao", "", cT3JPath + "/codLotacao",,,,@cInconMsg, @nSeqErrGrv ))
		 				ElseIf lTransmit
	 						oModel:LoadValue( "MODEL_T3J", "T3J_LOTTRB", T3J->T3J_LOTTRB ) 					
	 					EndIf

							 		
						if oDados:XPathHasNode(cT3JPath + "/infoAgNocivo/grauExp")
		 					oModel:LoadValue( "MODEL_T3J", "T3J_GRAUEX", FGetIdInt( "grauExp", "", cT3JPath + "/infoAgNocivo/grauExp",,,,@cInconMsg, @nSeqErrGrv))
		 				ElseIf lTransmit
	 						oModel:LoadValue( "MODEL_T3J", "T3J_GRAUEX", T3J->T3J_GRAUEX ) 					
	 					EndIf
							 		
						if oDados:XPathHasNode( cT3JPath + "/infoSimples/indSimples")
		 					oModel:LoadValue( "MODEL_T3J", "T3J_INDCSU", FTafGetVal( cT3JPath + "/infoSimples/indSimples", "C", .F., @aIncons, .F. ) )
		 				ElseIf lTransmit
	 						oModel:LoadValue( "MODEL_T3J", "T3J_INDCSU", T3J->T3J_INDCSU ) 					
	 					EndIf
							 		
						nCMK := 1
						cCMKPath := cT3JPath + "/detVerbas[" + AllTrim(Str(nCMK)) + "]"
			
						If nOpc == 4 .and. oDados:XPathHasNode( cCMKPath )
							For n3 := 1 to oModel:GetModel( "MODEL_CMK" ):Length()
								oModel:GetModel( "MODEL_CMK" ):GoLine( n3 )
								oModel:GetModel( "MODEL_CMK" ):DeleteLine()
							Next n3
						EndIf
			
						//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Descrição da Atividade )
						nCMK := 1
						While oDados:XPathHasNode(cCMKPath)
							
							oModel:GetModel( "MODEL_CMK" ):lValid:= .T.
							
							If nOpc == 4 .or. nCMK > 1
								oModel:GetModel( "MODEL_CMK" ):AddLine()
							EndIf
							
							cIdTabRub := FGetIdInt( "ideTabRubr",,FTafGetVal( cCMKPath + "/ideTabRubr", "C", .F., @aIncons,.F.),,.F.,,@cInconMsg, @nSeqErrGrv)
								
							If oDados:XPathHasNode(cCMKPath + "/codRubr")
								oModel:LoadValue("MODEL_CMK","CMK_CODRUB",FGetIdInt( "codRubr","ideTabRubr",FTafGetVal(cCMKPath + "/codRubr", "C", .F., @aIncons,.F.),cIdTabRub,.F.,,@cInconMsg, @nSeqErrGrv) )	                              
							ElseIf lTransmit     
	 							oModel:LoadValue("MODEL_CMK", "CMK_CODRUB", CMK->CMK_CODRUB) 					
	 						EndIf

							if oDados:XPathHasNode(cCMKPath + "/qtdRubr")
								oModel:LoadValue( "MODEL_CMK", "CMK_QTDRUB", FTafGetVal( cCMKPath + "/qtdRubr"		, "N", .F., @aIncons, .F. ) )
		 					ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_CMK", "CMK_QTDRUB", CMK->CMK_QTDRUB ) 					
	 						EndIf
							if oDados:XPathHasNode(cCMKPath + "/vrUnit")
								oModel:LoadValue( "MODEL_CMK", "CMK_VLRUNI", FTafGetVal( cCMKPath + "/vrUnit"		, "N", .F., @aIncons, .F. ) )
							ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_CMK", "CMK_VLRUNI", CMK->CMK_VLRUNI ) 					
	 						EndIf
							
							if oDados:XPathHasNode(cCMKPath + "/vrRubr")							
								oModel:LoadValue( "MODEL_CMK", "CMK_VLRRUB", FTafGetVal( cCMKPath + "/vrRubr"		, "N", .F., @aIncons, .F. ) )
							ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_CMK", "CMK_VLRRUB", CMK->CMK_VLRRUB ) 					
	 						EndIf
							
							if oDados:XPathHasNode(cCMKPath + "/fatorRubr")							
								oModel:LoadValue( "MODEL_CMK", "CMK_FATORR", FTafGetVal( cCMKPath + "/fatorRubr"		, "N", .F., @aIncons, .F. ) )
							ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_CMK", "CMK_FATORR", CMK->CMK_FATORR ) 					
	 						EndIf
							
							nCMK++
							cCMKPath := cT3JPath + "/detVerbas[" + AllTrim(Str(nCMK)) + "]"
						EndDo
						
						nT15 := 1
						cT15Path := cT3JPath + "/infoSaudeColet/detOper[" + AllTrim(Str(nT15)) + "]"
						
						If nOpc == 4 .and. oDados:XPathHasNode( cT15Path )
							For nI := 1 to oModel:GetModel( "MODEL_T15" ):Length()
								oModel:GetModel( "MODEL_T15" ):GoLine( nT15 )
								oModel:GetModel( "MODEL_T15" ):DeleteLine()
							Next nI
						EndIf
						
						nT15 := 1
						While oDados:XPathHasNode(cT15Path)
							
							oModel:GetModel( "MODEL_T15" ):lValid:= .T.
							
							If nOpc == 4 .or. nT15 > 1
								oModel:GetModel( "MODEL_T15" ):AddLine()
							EndIf
								
							if oDados:XPathHasNode(cT15Path + "/cnpjOper"	)
								oModel:LoadValue( "MODEL_T15", "T15_CNPJOP", FTafGetVal( cT15Path + "/cnpjOper"	, "C", .F., @aIncons, .F. ) )
							ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T15", "T15_CNPJOP", T15->T15_CNPJOP ) 					
	 						EndIf
							
							if oDados:XPathHasNode(cT15Path + "/regANS"	)
								oModel:LoadValue( "MODEL_T15", "T15_REGANS", FTafGetVal( cT15Path + "/regANS"		, "C", .F., @aIncons, .F. ) )
							ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T15", "T15_REGANS", T15->T15_REGANS ) 					
	 						EndIf
							
							if oDados:XPathHasNode(cT15Path + "/vrPgTit"	)
								oModel:LoadValue( "MODEL_T15", "T15_VLPGTI", FTafGetVal( cT15Path + "/vrPgTit"		, "N", .F., @aIncons, .F. ) )
							ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T15", "T15_VLPGTI", T15->T15_VLPGTI ) 					
	 						EndIf
	 						
							oModel:LoadValue( "MODEL_T15", "T15_NOMEVE", "S2399" )

							nT16 := 1
							cT16Path := cT15Path + "/detPlano[" + AllTrim(Str(nT16)) + "]"
			
							If nOpc == 4 .and. oDados:XPathHasNode( cT16Path )
								For n3 := 1 to oModel:GetModel( "MODEL_T16" ):Length()
									oModel:GetModel( "MODEL_T16" ):GoLine( nT16 )
									oModel:GetModel( "MODEL_T16" ):DeleteLine()
								Next n3
							EndIf
			
							
							//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Descrição da Atividade )
							nT16 := 1
							While oDados:XPathHasNode(cT16Path)
							
								oModel:GetModel( "MODEL_T16" ):lValid:= .T.
							
								If nOpc == 4 .or. nT16 > 1
									oModel:GetModel( "MODEL_T16" ):AddLine()
								EndIf
								
								oModel:LoadValue( "MODEL_T16", "T16_SEQUEN", STRZERO(nT16,3) )	
					
								
								if oDados:XPathHasNode(cT16Path + "/cpfDep")
									oModel:LoadValue( "MODEL_T16", "T16_CPFDEP", FTafGetVal( cT16Path + "/cpfDep"	, "C", .F., @aIncons, .F. ) )
								ElseIf lTransmit
	 								oModel:LoadValue( "MODEL_T16", "T16_CPFDEP", T16->T16_CPFDEP ) 					
	 							EndIf
	 							
	 							if oDados:XPathHasNode(cT16Path + "/nmDep")
									oModel:LoadValue( "MODEL_T16", "T16_NOMDEP", FTafGetVal( cT16Path + "/nmDep"	, "C", .F., @aIncons, .F. ) )
								ElseIf lTransmit
	 								oModel:LoadValue( "MODEL_T16", "T16_NOMDEP", T16->T16_NOMDEP ) 					
	 							EndIf
	 							
	 							if oDados:XPathHasNode(cT16Path + "/dtNascto")
									oModel:LoadValue( "MODEL_T16", "T16_DTNDEP", FTafGetVal( cT16Path + "/dtNascto"	, "D", .F., @aIncons, .F. ) )
								ElseIf lTransmit
	 								oModel:LoadValue( "MODEL_T16", "T16_DTNDEP", T16->T16_DTNDEP ) 					
	 							EndIf
							
								if oDados:XPathHasNode(cT16Path + "/vlrPgDep")
									oModel:LoadValue( "MODEL_T16", "T16_VPGDEP", FTafGetVal( cT16Path + "/vlrPgDep"		, "N", .F., @aIncons, .F. ) )
								ElseIf lTransmit
	 								oModel:LoadValue( "MODEL_T16", "T16_VPGDEP", T16->T16_VPGDEP ) 					
	 							EndIf
	 							
								oModel:LoadValue( "MODEL_T16", "T16_NOMEVE", "S2399" )
								
								nT16++
								cT16Path := cT15Path + "/detPlano[" + AllTrim(Str(nT16)) + "]"
							EndDo
														
							nT15++
							cT15Path := cT3JPath + "/infoSaudeColet/detOper[" + AllTrim(Str(nT15)) + "]"
						EndDo
						
						nT3J++
						cT3JPath := cT3IPath + "/ideEstabLot[" + AllTrim(Str(nT3J)) + "]"
					EndDo
					nT3I++
					cT3IPath := cCabec + "infoTSVTermino/verbasResc/dmDev[" + AllTrim(Str(nT3I)) + "]"
				EndDo	
	
				nT3H := 1
				cT3HPath := cCabec + "infoTSVTermino/verbasResc/procJudTrab[" + AllTrim(Str(nT3H)) + "]"
				If nOpc == 4 .and. oDados:XPathHasNode( cT3HPath )
					For n3 := 1 to oModel:GetModel( "MODEL_T3H" ):Length()
						oModel:GetModel( "MODEL_T3H" ):GoLine( n3 )
						oModel:GetModel( "MODEL_T3H" ):DeleteLine()
					Next n3
				EndIf
			
							
				//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Descrição da Atividade )
				nT3H := 1
				While oDados:XPathHasNode(cT3HPath)
				
					oModel:GetModel( "MODEL_T3H" ):lValid:= .T.
					
					If nOpc == 4 .or. nT3H > 1
						oModel:GetModel( "MODEL_T3H" ):AddLine()
					EndIf
			
					if oDados:XPathHasNode(cT3HPath + "/tpTrib")
						oModel:LoadValue( "MODEL_T3H", "T3H_TPTRIB", FTafGetVal( cT3HPath + "/tpTrib", "C", .F., @aIncons, .F. ) )
					ElseIf lTransmit
	 					oModel:LoadValue( "MODEL_T3H", "T3H_TPTRIB", T3H->T3H_TPTRIB ) 					
	 				EndIf
						
	 				If oDados:XPathHasNode(cT3HPath + "/nrProcJud")
						cIdProc := FGetIdInt( "nrProcJ", , cT3HPath + "/nrProcJud",,,,@cInconMsg, @nSeqErrGrv)
						oModel:LoadValue("MODEL_T3H", "T3H_IDPROC", cIdProc )	
					ElseIf lTransmit
						oModel:LoadValue( "MODEL_T3H", "T3H_IDPROC", T3H->T3H_IDPROC ) 										
					EndIf
						
					If !Empty(cIdProc)
						If oDados:XPathHasNode(cT3HPath + "/codSusp" )
							oModel:LoadValue("MODEL_T3H", "T3H_IDSUSP", FGetIdInt( "codSusp","",FTafGetVal( cT3HPath + "/", "C", .F., @aIncons, .F. ),cIdProc,.F.,,@cInconMsg, @nSeqErrGrv) )							
						ElseIf lTransmit
							oModel:LoadValue( "MODEL_T3H", "T3H_IDSUSP", T3H->T3H_IDSUSP )
						EndIf
					EndIf
	 				
								
					oModel:LoadValue( "MODEL_T3H", "T3H_NOMEVE", "S2399" )
								
					nT3H++
					cT3HPath := cCabec + "infoTSVTermino/verbasResc/procJudTrab[" + AllTrim(Str(nT3H)) + "]"
				EndDo
				
				nC9J := 1
				cC9JPath := cCabec + "infoTSVTermino/verbasResc/infoMV/remunOutrEmpr[" + AllTrim(Str(nC9J)) + "]"
				If nOpc == 4 .and. oDados:XPathHasNode( cC9JPath )
					For n3 := 1 to oModel:GetModel( "MODEL_C9J" ):Length()
						oModel:GetModel( "MODEL_C9J" ):GoLine( n3 )
						oModel:GetModel( "MODEL_C9J" ):DeleteLine()
					Next n3
				EndIf
			
			
							
				//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Descrição da Atividade )
				nC9J := 1
				While oDados:XPathHasNode(cC9JPath)
					
					oModel:GetModel( "MODEL_C9J" ):lValid:= .T.
					
					If nOpc == 4 .or. nC9J > 1
						oModel:GetModel( "MODEL_C9J" ):AddLine()
					EndIf
								
					if oDados:XPathHasNode(cC9JPath + "/tpInsc")
						oModel:LoadValue( "MODEL_C9J", "C9J_TPINSC", FTafGetVal( cC9JPath + "/tpInsc"	, "C", .F., @aIncons, .F. ) )
					ElseIf lTransmit
	 					oModel:LoadValue( "MODEL_C9J", "C9J_TPINSC", C9J->C9J_TPINSC ) 					
	 				EndIf
							
					if oDados:XPathHasNode(cC9JPath + "/nrInsc")
						oModel:LoadValue( "MODEL_C9J", "C9J_NRINSC", FTafGetVal( cC9JPath + "/nrInsc"  ,"C", .F., @aIncons, .F. ) )
					ElseIf lTransmit
	 					oModel:LoadValue( "MODEL_C9J", "C9J_NRINSC", C9J->C9J_NRINSC ) 					
	 				EndIf

					if oDados:XPathHasNode(cC9JPath + "/codCateg")
						oModel:LoadValue( "MODEL_C9J", "C9J_CODCAT", FGetIdInt( "codCateg", "", cC9JPath + "/codCateg",,,,@cInconMsg, @nSeqErrGrv ) )
					ElseIf lTransmit
	 					oModel:LoadValue( "MODEL_C9J", "C9J_CODCAT", C9J->C9J_CODCAT ) 					
	 				EndIf
								
					if oDados:XPathHasNode(cC9JPath + "/vlrRemunOE")
						oModel:LoadValue( "MODEL_C9J", "C9J_VLREMU", FTafGetVal( cC9JPath + "/vlrRemunOE","N", .F., @aIncons, .F. ) )
					ElseIf lTransmit
	 					oModel:LoadValue( "MODEL_C9J", "C9J_VLREMU", C9J->C9J_VLREMU ) 					
	 				EndIf
							
					oModel:LoadValue( "MODEL_C9J", "C9J_NOMEVE", "S2399" )
					
					nC9J++
					cC9JPath := cCabec + "infoTSVTermino/verbasResc/infoMV/remunOutrEmpr[" + AllTrim(Str(nC9J)) + "]"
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
			EndIf
			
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
/*/{Protheus.doc} TAF280Xml

Funcao de geracao do XML para atender os registros S-2399.
Quando a rotina for chamada o registro deve estar posicionado.

@Param:
cAlias  - Alias da Tabela
nRecno  - Recno do Registro corrente
nOpc    - Operacao a ser realizada
lJob    - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2399

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF280Xml( cAlias, nRecno, nOpc, lJob)

Local cXml    		as char
Local cReg    		as char
Local cLayout 		as char
Local aIndCsu 		as array
Local nI	   			as numeric
Local cCatci  		as char
Local cXmlDetVerb		as char
Local cXmlDPlan		as char
Local cXmlSaude		as char
Local cXmlIdePer		as char
Local cXmlIdeABC		as char
Local cXmlNocivo		as char
Local cXmlISimp		as char
Local cXmlIdeEst		as char
Local cXmlPerApur		as char
Local cXmlIdeABC		as char
Local cXmlPerAnt		as char
Local cXmlProcJud		as char
Local cXmlInfMV		as char
Local cXmlEstLot		as char
Local cXmlDev			as char
Local cCodSusp		as char

cXml    		:= ""
cReg    		:= "TSVTermino"
cLayout 		:= "2399"
aIndCsu 		:= {}
nI	  			:= 0
cCatci  		:= ""
cXmlIdeEst		:= ""
cXmlDetVerb	:= ""
cXmlDPlan		:= ""
cXmlSaude		:= ""
cXmlIdeABC		:= ""
cXmlNocivo		:= ""
cXmlISimp		:= ""
cXmlPerApur	:= ""
cXmlIdeABC		:= ""
cXmlPerAnt		:= ""
cXmlProcJud	:= ""
cXmlInfMV		:= ""
cXmlIdePer		:= ""
cXmlEstLot		:= ""
cXmlDev		:= ""
cCodSusp		:= ""

Default lJob  := .F.

//DBSelectArea("C9V")
//C9V->(DBSetOrder(2))

DBSelectArea("T3H")
T3H->(DBSetOrder(1))

DBSelectArea("T3I")
T3I->(DBSetOrder(1))

DBSelectArea("C9J")
C9J->(DBSetOrder(1))


DBSelectArea("T3J")
T3J->(DBSetOrder(1))

DBSelectArea("CMK")
CMK->(DBSetOrder(1))

DBSelectArea("T15")
T15->(DBSetOrder(1))

DBSelectArea("T16")
T16->(DBSetOrder(1))

DBSelectArea("CUU")
CUU->( DBSetOrder( 1 ) )



cXml +=	"<ideTrabSemVinculo>"
//If C9V->( MSSeek( xFilial("C9V") + ALLTRIM(C9V->C9V_ID) + "1" ) )
cXml +=	xTafTag("cpfTrab" ,C9V->C9V_CPF )
cXml +=	xTafTag("nisTrab" ,C9V->C9V_NIS,,.T. )
If !Empty(Posicione("CUU",1,xFilial("CUU") + ALLTRIM(C9V->C9V_ID),"CUU_CATCI"))
	cCatci:= Posicione("CUU",1,xFilial("CUU") + ALLTRIM(C9V->C9V_ID),"CUU_CATCI")
Elseif !Empty(Posicione("CUU",1,xFilial("CUU") + ALLTRIM(C9V->C9V_ID),"CUU_CATAV"))
	cCatci:= Posicione("CUU",1,xFilial("CUU") + ALLTRIM(C9V->C9V_ID),"CUU_CATAV") 
Endif
cXml += xTafTag("codCateg", Posicione("C87",1,xFilial("C87") + cCatci,"C87_CODIGO"))
cXml +=	"</ideTrabSemVinculo>"

if CUU->(MSSeek(xFilial("CUU")+C9V->C9V_ID+C9V->C9V_VERSAO))
	cXml += "<infoTSVTermino>"
	cXml += 	xTafTag( "dtTerm"	   , CUU->CUU_DTERAV )
	cXml +=	xTafTag( "mtvDesligTSV", Posicione("CML",1,xFilial("CML") + CUU->CUU_MOTDES,"CML_CODIGO"),.T.,.T.)
	
	If T3I->( MSSeek( xFilial("T3I") + CUU->(CUU_ID + CUU_VERSAO )))	
		While T3I->(!Eof()) .and. T3I->(T3I_FILIAL + T3I_ID + T3I_VERSAO) == xFilial("T3I") + CUU->(CUU_ID + CUU_VERSAO )				
			cXmlDev +=	 "<dmDev>"
			cXmlDev +=		xTafTag( "ideDmDev", T3I->T3I_IDEDMD, PesqPict("T3I","T3I_IDEDMD") )
			
			If T3J->( MSSeek( xFilial("T3J") + T3I->(T3I_ID + T3I_VERSAO + T3I_IDEDMD) )) 
				 While T3J->(!Eof()) .and. T3J->(T3J_FILIAL + T3J_ID + T3J_VERSAO + T3J_IDEDMD) == xFilial("T3J") + T3I->(T3I_ID + T3I_VERSAO+T3I_IDEDMD)
	
					cXmlDev += "<ideEstabLot>"
					cXmlDev += 	xTafTag( "tpInsc", POSICIONE("C92",1, xFilial("C92")+T3J->T3J_ESTABE,"C92_TPINSC") )
					cXmlDev += 	xTafTag( "nrInsc", POSICIONE("C92",1, xFilial("C92")+T3J->T3J_ESTABE,"C92_NRINSC") )
					cXmlDev += 	xTafTag( "codLotacao", Posicione("C99",4, xFilial("C99") + T3J->T3J_LOTTRB + '1',"C99_CODIGO") )
	
					If CMK->( MSSeek( xFilial("CMK") + T3J->(T3J_ID + T3J_VERSAO + T3J_IDEDMD + T3J_ESTABE + T3J_LOTTRB) ) )	                                                                                                                                                                                 
						While CMK->(!Eof()) .and. CMK->(CMK_FILIAL + CMK_ID + CMK_VERSAO + CMK_IDEDMD + CMK_ESTABE + CMK_LOTTRB) == xFilial("CMK") + T3J->(T3J_ID + T3J_VERSAO + T3J_IDEDMD + T3J_ESTABE + T3J_LOTTRB) 
							
							cXmlDev += "<detVerbas>"
							cXmlDev += 	xTafTag( "codRubr"   , Posicione("C8R",5,xFilial("C8R") + Alltrim(CMK->CMK_CODRUB) + "1","C8R_CODRUB"), PesqPict("C8R","C8R_CODRUB") )
							cXmlDev +=		xTafTag( "ideTabRubr", C8R->C8R_IDTBRU,,.T.)	
							cXmlDev +=		xTafTag( "qtdRubr"	, CMK->CMK_QTDRUB , PesqPict( "CMK", "CMK_QTDRUB" ),.T.,.T. )
							cXmlDev +=		xTafTag( "fatorRubr"	, CMK->CMK_FATORR,,.T. )
							cXmlDev +=		xTafTag( "vrUnit" 	, CMK->CMK_VLRUNI , PesqPict( "CMK", "CMK_VLRUNI" ),.T.,.T. )
							cXmlDev +=		xTafTag( "vrRubr" 	, CMK->CMK_VLRRUB , PesqPict( "CMK", "CMK_VLRRUB" ) )
							cXmlDev += "</detVerbas>"
		
							CMK->(DBSkip())
						EndDo
					Endif
									
					If T15->( MSSeek( xFilial("T15") + T3J->(T3J_ID + T3J_VERSAO + T3J_IDEDMD + T3J_ESTABE + T3J_LOTTRB) ) )
						While T15->(!Eof()) .and. T15->( T15_FILIAL + T15_ID + T15_VERSAO + T15_RECIBO + T15_ESTABE + T15_LOTACA)  == xFilial("T15") + T3J->(T3J_ID + T3J_VERSAO + T3J_IDEDMD +  T3J_ESTABE  + T3J_LOTTRB) 
							
							cXmlDPlan += "<detOper>"
							cXmlDPlan +=		xTafTag( "cnpjOper", T15->T15_CNPJOP )
							cXmlDPlan +=		xTafTag( "regANS",   T15->T15_REGANS )
							cXmlDPlan +=		xTafTag( "vrPgTit",  T15->T15_VLPGTI )		
							
							If T16->(MSSeek( xFilial("T15") + T15->(T15_ID + T15_VERSAO + T15_RECIBO + T15_ESTABE + T15_LOTACA + T15_CNPJOP) ))
								While T16->(!Eof()) .and. T16->( T16_FILIAL + T16_ID + T16_VERSAO + T16_RECIBO + T16_ESTABE + T16_LOTACA + T16_CNPJOP) == xFilial("T15") + T15->(T15_ID + T15_VERSAO + T15_RECIBO + T15_ESTABE + T15_LOTACA + T15_CNPJOP)
					
									cXmlDPlan += "<detPlano>"
									cXmlDPlan +=		xTafTag( "cpfDep",   T16->T16_CPFDEP,,.T. )
									cXmlDPlan +=		xTafTag( "nmDep", 	 T16->T16_NOMDEP )
									cXmlDPlan +=		xTafTag( "dtNascto", T16->T16_DTNDEP )
									cXmlDPlan +=		xTafTag( "vlrPgDep", T16->T16_VPGDEP )
									cXmlDPlan +=	"</detPlano>"	
									
									T16->(DBSkip())
								EndDo
							EndIF							
	
							cXmlDPlan += "</detOper>"			
							
							T15->(DBSkip())
						EndDo
					EndIf	
					
					If !Empty(cXmlDPlan)
						cXmlDev += "<infoSaudeColet>"
						cXmlDev += 	cXmlDPlan
						cXmlDev += "</infoSaudeColet>"
					EndIf								
	
					xTafTagGroup("infoAgNocivo"	,{{"grauExp",Posicione("C88",1,xFilial("C88") + T3J->T3J_GRAUEX,"C88_CODIGO"),,.F.}};
													, @cXmlDev)	
					
					xTafTagGroup("infoSimples"	,{{"indSimples",T3J->T3J_INDCSU,,.F.}};
													, @cXmlDev)		
	
					cXmlDev += "</ideEstabLot>"
					
					T3J->(DBSkip())
				EndDo
			ENDIF			
			
			cXmlDev += "</dmDev>"				
			
			T3I->(DBSkip())
		EndDo
	EndIf
				
	If T3H->( MSSeek( xFilial("T3H") + CUU->(CUU_ID + CUU_VERSAO )))	
		While T3H->(!Eof()) .and. T3H->(T3H_FILIAL + T3H_ID + T3H_VERSAO) == xFilial("T3H") +  CUU->(CUU_ID + CUU_VERSAO )											
			
			cXmlProcJud += "<procJudTrab>"			
			cXmlProcJud +=	xTafTag( "tpTrib", T3H->T3H_TPTRIB)	
			cXmlProcJud +=	xTafTag( "nrProcJud",Posicione("C1G",8,xFilial("C1G")+T3H->T3H_IDPROC+'1',"C1G_NUMPRO"))	
	
			cCodSusp := Posicione("T5L",1,xFilial("T5L")+T3H->T3H_IDSUSP,"T5L_CODSUS")
    		
    		If !Empty(cCodSusp) 
   	   			cXmlProcJud += xTafTag("codSusp", Alltrim(cCodSusp)) 
   			EndIf
    
			cXmlProcJud += "</procJudTrab>"	
	
			T3H->(DBSkip())	
		EndDo
	EndIf
				
	If !Empty(CUU->CUU_INDMVI)
		
		cXmlInfMV += "<infoMV>"
		cXmlInfMV +=		xTafTag( "indMV", CUU->CUU_INDMVI)	
		
		If C9J->( MSSeek( xFilial("C9J") + CUU->(CUU_ID + CUU_VERSAO )))	
			While C9J->(!Eof()) .and. C9J->(C9J_FILIAL + C9J_ID + C9J_VERSAO) == xFilial("C9J") + CUU->(CUU_ID + CUU_VERSAO )		
			
				cXmlInfMV += "<remunOutrEmpr>"
				cXmlInfMV +=		xTafTag( "tpInsc", C9J->C9J_TPINSC)	
				cXmlInfMV +=		xTafTag( "nrInsc", C9J->C9J_NRINSC)
				cXmlInfMV +=		xTafTag("codCateg",Posicione("C87",1,xFilial("C87") + C9J->C9J_CODCAT,"C87_CODIGO"))
				cXmlInfMV +=		xTafTag( "vlrRemunOE", C9J->C9J_VLREMU)
				cXmlInfMV +=	"</remunOutrEmpr>"
				
				C9J->(DBSkip())	
			EndDo
		EndIf
		
		cXmlInfMV += "</infoMV>"	
	Endif
	
	If !Empty(cXmlDev)
		cXml += "<verbasResc>"
		cXml += cXmlDev + cXmlProcJud + cXmlInfMV
		cXml += "</verbasResc>"
	EndIf
	
	xTafTagGroup("quarentena"	, { {"dtFimQuar",CUU->CUU_DTQUA,,.F.}};
									, @cXml)
	
	
	cXml += 	"</infoTSVTermino>"
EndIf

//C9V->(DbCloseArea())
T3I->(DbCloseArea())
CMK->(DbCloseArea())
T3J->(DbCloseArea())
T3H->(DbCloseArea())
C9J->(DbCloseArea())
T3J->(DbCloseArea())
T15->(DbCloseArea())
T16->(DbCloseArea())
CUU->(DbCloseArea())


//Estrutura do cabecalho
cXml := xTafCabXml( cXml, "C9V", cLayout, cReg )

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

Local aLogErro	as array
Local aAreaCUU	as array
Local aAreaC9V	as array
Local aDadosUtil	as array
Local cStatus		as char
Local lValida		as logical
Local cCateg		as char
Local cSomRub 	as char

Default lJob      := .F.

aLogErro	:= {}
aAreaCUU	:= {}
aAreaC9V   := {}
aDadosUtil	:= {}
cStatus	:= ""
lValida	:= .F.
cCateg		:= ""
cSomRub 	:= 0	

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C9V->( Recno() )

lValida := ( C9V->C9V_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"C9V_ID", "000305", "C9V", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	If !Empty(CUU->CUU_DTERAV)
		
		aDadosUtil  := {}
		AADD(aDadosUtil, {C9V->C9V_ID, CUU->CUU_DTERAV, "CUU_DTERAV"})
		xVldRegra("C9V","REGRA_TSV_ATIVO_NA_DTEVENTO"	,@aLogErro, aDadosUtil, "C9V")
		xVldRegra("C9V","REGRA_EXISTE_EVENTO_TSV_INICIO",@aLogErro, aDadosUtil, "C9V")
		
		aDadosUtil  := {}
		aAdd(aDadosUtil,{CUU->CUU_DTERAV,,C9V->C9V_FILIAL}) 
		xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro,aDadosUtil, "C9V")
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tag obrigatoria para a geracao do XML³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If Empty(C9V->C9V_CPF)
		aAdd(aLogErro,{"C9V_CPF","000010","C9V",nRecno}) //"Campo Inconsistente ou Vazio"
	ElseIf !CGC(C9V->C9V_CPF,,.F.)
		aAdd(aLogErro,{"C9V_CPF","000891","C9V", nRecno }) //"O CPF é inválido."
	Else
	
		aAreaCUU := CUU->(getArea())
		CUU->( DbSetOrder( 1 ) )
		//CUU_FILIAL+CUU_ID+CUU_VERSAO+CUU_NOMEVE  
		If CUU->(MsSeek(xFilial("CUU") + C9V->(C9V_ID+C9V_VERSAO) + "S2399"  ))
			aCampos := {}
			aAdd(aCampos,{"C9V_CPF"   ,1}) //Valida CPF
			cChave := Alltrim(C9V->C9V_CPF) + "1"
			
			IF !Empty(Posicione("C87",1,xFilial("C87") + CUU->CUU_CATCI,"C87_CODIGO"))
				cCateg := Posicione("C87",1,xFilial("C87") + CUU->CUU_CATCI,"C87_CODIGO")		
			Endif
			
			If Empty(cCateg)
				aAdd(aLogErro,{"CUU_CATCI","000010","CUU",nRecno}) //Campo Inconsistente ou Vazio
			Else
				dbSelectArea('C87') 
				dbSetOrder(2)
				If C87->(MsSeek(xFilial("C87") + cCateg))
					IF !(cCateg == '901')
						aAdd(aCampos,{"C9V_NIS"   ,3}) //Valida campo vazio
					Endif
					IF cCateg $ ("721")
						If Empty(CUU->CUU_MOTDES)
							aAdd(aLogErro,{"CUU_MOTDES","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
						Else 
							If !(Posicione("CML",1,xFilial("CML") + CUU->CUU_MOTDES,"CML_CODIGO") $ ("01|02|03|04|05|06|99"))
								aAdd(aLogErro,{"CUU_MOTDES", "000006","C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
							EndIf
						Endif
					Else
						If !Empty(CUU->CUU_MOTDES)
							aAdd(aLogErro,{"CUU_MOTDES","000762","C9V",nRecno}) //"O motivo de desligamento não deve ser preenchido quando o código da categoria for diferente de 721."
						Endif
					EndIf
				Else
					aAdd(aLogErro,{"CUU_CATCI","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
				Endif 
			EndIf
			
			// REGRA_DESLIG_VALIDA_DT_DESLIGAMENTO
			If !Empty(CUU->CUU_DTERAV)
			
				If (CUU->CUU_DTERAV > Date())
					aAdd(aLogErro,{"CUU_DTERAV","000367","C9V",nRecno}) //A data do desligamento não pode ser posterior à data atual
				EndIf
				
			EndIf
			
			//**********************************
			//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/infoMV#
			//**********************************
			If !Empty(CUU->CUU_INDMVI)
				If !(CUU->CUU_INDMVI $ ("1|2|3|"))
					aAdd(aLogErro,{"CUU_INDMVI", "000006","C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				Else
					//**********************************
					//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/infoMV#
					//**********************************
					DBSelectArea("C9J")
					C9J->(DBSetOrder(1))
					If C9J->( MSSeek( xFilial("C9J") + CUU->(CUU_ID + CUU_VERSAO )))	
						While C9J->(!Eof()) .and. C9J->(C9J_FILIAL + C9J_ID + C9J_VERSAO) == xFilial("C9J") + CUU->(CUU_ID + CUU_VERSAO )					
							If Empty(C9J->C9J_TPINSC)
								aAdd(aLogErro,{"C9J_TPINSC","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
							ElseIf !(C9J->C9J_TPINSC $ ("1|2|"))
								aAdd(aLogErro,{"C9J_TPINSC", "000006","C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
							Else
								If Empty(C9J->C9J_NRINSC)
									aAdd(aLogErro,{"C9J_NRINSC","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
								ElseIf !XVldTNrIns( C9J->C9J_TPINSC, C9J->C9J_NRINSC, .T. )
									aAdd( aLogErro, { "C9J_NRINSC", "000739", "C9V", nRecno } ) //STR0739 - "Se o 'Tipo de inscrição' for igual a '1-CNPJ', deve ser um número de CNPJ válido, caso o 'Tipo de inscrição' for igual a '2-CPF', deve ser um CPF válido."                                                                                                                                                                                                                                                                                                                                                         
								EndIf
							EndIf
							
							If Empty(C9J->C9J_VLREMU)
								aAdd(aLogErro,{"C9J_VLREMU","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
							EndIf
							
							C9J->(DBSkip())	
						EndDo
					EndIF
					C9J->(DbCloseArea())
					//----------------//----------------
				EndIf	
			EndIf
			//--------------------//--------------
			
			
				
			//**********************************
			//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/procJudTrab#
			//**********************************
			DBSelectArea("T3H")
			T3H->(DBSetOrder(1))
			If T3H->( MSSeek( xFilial("T3H") + CUU->(CUU_ID + CUU_VERSAO )))	
				While T3H->(!Eof()) .and. T3H->(T3H_FILIAL + T3H_ID + T3H_VERSAO) == xFilial("T3H") +  CUU->(CUU_ID + CUU_VERSAO )
					If Empty(T3H->T3H_TPTRIB)
						aAdd(aLogErro,{"T3H_TPTRIB","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
					Else
						If !(T3H->T3H_TPTRIB $ ("1|2|"))
							aAdd(aLogErro,{"T3H_TPTRIB", "000006","C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
						EndIf
					EndIf	
					If Empty(T3H->T3H_IDPROC)
					 	aAdd(aLogErro,{"T3H_IDPROC","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
					Else
						DBSelectArea("C93")
						C93->(DBSetOrder(5))
						If !( C93->( MSSeek(xFilial("C93") + T3H->T3H_IDPROC + '1' ) ) )
							aAdd(aLogErro,{"T3H_IDPROC","000817","C9V",nRecno}) //"O Processo Judicial deve existir na Tabela de Processos (S-1070)."  
						Else 
							If !(C93->C93_STATUS $ ("0|4|"))
								aAdd(aLogErro,{"T3H_IDPROC","000818","C9V",nRecno})//"Número de inscrição não válido. Faça a validação do registro S-1070 (Tabela de Processos Administrativos/Judiciais)." 							
							EndIf	
						EndIF
						C93->(DbCloseArea())
					EndIf
					T3H->(DBSkip())	
				EndDo
			EndIf
			T3H->(DbCloseArea())
			//--------------------//--------------		
			
			//**********************************
			//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/procJudTrab#
			//**********************************
			DBSelectArea("T3I")
			T3I->(DBSetOrder(1))
			If T3I->(MSSeek(xFilial("T3I")+CUU->(CUU_ID+CUU_VERSAO)))	
				While T3I->(!Eof()) .and. T3I->(T3I_FILIAL+T3I_ID+T3I_VERSAO) == xFilial("T3I") + CUU->(CUU_ID+CUU_VERSAO)
					If Empty(T3I->T3I_IDEDMD)
						aAdd(aLogErro,{"T3I_IDEDMD","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
					EndIf
					
					//**********************************
					//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/dmDev/ideEstabLot#
					//**********************************
					DBSelectArea("T3J")
					T3J->(DBSetOrder(1))                                                                                               
					If T3J->(MSSeek(xFilial("T3J")+T3I->(T3I_ID+T3I_VERSAO+T3I_IDEDMD)))	
						While T3J->(!Eof()) .and. T3J->(T3J_FILIAL+T3J_ID+T3J_VERSAO+T3J_IDEDMD) == xFilial("T3J") + T3I->(T3I_ID+T3I_VERSAO+T3I_IDEDMD)			
							If Empty(T3J->T3J_ESTABE)
								aAdd(aLogErro,{"T3J_ESTABE","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
							Else
								DBSelectArea("C92")
								C92->(DBSetOrder(5))
								If !(C92->(MSSeek(xFilial("C92")+T3J->T3J_ESTABE+"1")))
									aAdd(aLogErro,{"T3J_ESTABE","000704","C9V",nRecno}) //"O número de inscrição não consta na tabela S-1005(Tabela de Estabelecimentos e Obras)." 
								Else
									If !(C92->C92_STATUS $ ("0|4"))
										aAdd(aLogErro,{"T3J_ESTABE","000724","C9V",nRecno}) //"Número de inscrição não válido. Faça a validação do registro S-1005 (Tabela de Estabelecimentos e Obras)."
									EndIf
								EndIf
								C92->(DbCloseArea())
							EndIf
							If Empty(T3J->T3J_LOTTRB)
								aAdd(aLogErro,{"T3J_LOTTRB","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
							Else
								DBSelectArea("C99")
								C99->(DBSetOrder(4))
								If !(C99->(MSSeek(xFilial("C99")+T3J->T3J_LOTTRB+"1")))
									aAdd(aLogErro,{"T3J_LOTTRB","000670","C9V",nRecno}) // "O código de Lotação deve ser um código existente em S-1020 - Tabela deLotações Tributárias."	
								Else
									If !(C99->C99_STATUS $ ("0|4"))
										aAdd(aLogErro,{"T3J_LOTTRB","000701","C9V",nRecno}) //"Número de inscrição não válido. Faça a validação do registro S-1020 (Tabela de Lotações Tributárias)."  
									EndIf
								EndIf
							EndIf
							
							//**********************************
							//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/dmDev/ideEstabLot/detVerbas#
							//**********************************			
							DBSelectArea("CMK")
							CMK->(DBSetOrder(1))                                                                                               
							If CMK->(MSSeek(xFilial("CMK")+T3J->(T3J_ID+T3J_VERSAO+T3J_IDEDMD+T3J_ESTABE+T3J_LOTTRB)))                                                                                                                                                                              
								While CMK->(!Eof()) .and. CMK->(CMK_FILIAL+CMK_ID+CMK_VERSAO+CMK_IDEDMD+CMK_ESTABE+CMK_LOTTRB) == xFilial("T3J") + T3J->(+T3J_ID+T3J_VERSAO+T3J_IDEDMD+T3J_ESTABE+T3J_LOTTRB)
									If Empty(CMK->CMK_CODRUB)
										aAdd(aLogErro,{"CMK_CODRUB","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
									Else
										DBSelectArea("C8R")
										C8R->(DBSetOrder(5)) 
										//C8R_FILIAL+C8R_ID+C8R_ATIVO
										IF C8R->(MSSeek(xFilial("C8R")+CMK->CMK_CODRUB+"1"))
											If !(C8R->C8R_STATUS $ ("0|4|"))
												aAdd(aLogErro,{"CMK_CODRUB","000882","C9V",nRecno})//"O código não é válido. Faça a validação no evento S-1010 - Tabela de Rubricas."
											EndIf
										Else 
											aAdd(aLogErro,{"CMK_CODRUB","000889","C9V",nRecno}) //"O código informado deve existir na tabela S-1010 - Tabela de Rubricas."
										EndIf
										C8R->(DbCloseArea())
										If CMK->CMK_VLRRUB == 0 
											aAdd(aLogErro,{"CMK_VLRRUB","000520","C9V",nRecno})  //"O valor informado no campo deve ser maior que 0 (zero)"	
										EndIf
									EndIf
									
								CMK->(DBSkip())
								EndDo
							EndIf
							CMK->(DbCloseArea())
							//--------------------//--------------	
							
							//**********************************
							//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/dmDev/ideEstabLot/infoSaudeColet/detOper#
							//**********************************	
							DBSelectArea("T15")
							T15->(DBSetOrder(1))                                                                                               
							If T15->(MSSeek(xFilial("CMK")+T3J->(T3J_ID+T3J_VERSAO+T3J_IDEDMD+T3J_ESTABE+T3J_LOTTRB)))                                                                                                                                                                              
								While T15->(!Eof()) .and. T15->(T15_FILIAL+T15_ID+T15_VERSAO+T15_RECIBO+T15_ESTABE+T15_LOTACA) == xFilial("T15") + T3J->(+T3J_ID+T3J_VERSAO+T3J_IDEDMD+T3J_ESTABE+T3J_LOTTRB)
										If Empty(T15->T15_CNPJOP)
											aAdd(aLogErro,{"T15_CNPJOP","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
										Else
											If !CGC(T15->T15_CNPJOP,,.F.)
												aAdd(aLogErro,{"T15_CNPJOP","000651","C9V",nRecno})	//"O CNPJ é inválido."
											Else
												If Empty(T15->T15_REGANS)
													aAdd(aLogErro,{"T15_REGANS","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
												EndIf
												If T15->T15_VLPGTI == 0
													aAdd(aLogErro,{"T15_VLPGTI","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
												EndIf
											EndIf
										EndIf
									//**********************************
									//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/dmDev/ideEstabLot/infoSaudeColet/detOper/detPlano#
									//**********************************	
									DBSelectArea("T16")
									T16->(DBSetOrder(1))                                                                                               
									If T16->(MSSeek(xFilial("CMK")+T15->(T15_ID+T15_VERSAO+T15_RECIBO+T15_ESTABE+T15_LOTACA+T15_CNPJOP)))                                                                                                                                                                              
										While T16->(!Eof()) .and. T16->(T16_FILIAL+T16_ID+T16_VERSAO+T16_RECIBO+T16_ESTABE+T16_LOTACA+T16_CNPJOP) == xFilial("T15") + T15->(T15_ID+T15_VERSAO+T15_RECIBO+T15_ESTABE+T15_LOTACA+T15_CNPJOP)
											If Calc_Idade(DATE(),T16->T16_DTNDEP) > 12  
												If Empty(T16->T16_CPFDEP) 
													aAdd(aLogErro,{"T16_DTNDEP","000939","C9V", nRecno }) //"O preenchimento é obrigatório se for maior de doze anos."
												Else
													If !CGC(T16->T16_CPFDEP,,.F.)
														aAdd(aLogErro,{"T16_CPFDEP","000891","C9V", nRecno }) //"O CPF é inválido."													                       
													Else 
														If 	xVldCPFDep("T16", T16->T16_CPFDEP, "2399" )
															Aadd( aLogErro, { "T16_CPFDEP", "000968", "C9V", nRecno } ) // STR0968 - Não pode haver mais de um dependente com o mesmo número do CPF.
														EndIf
													EndIf
												EndIf
											EndIf
											If Empty(T16->T16_VPGDEP)
												aAdd(aLogErro,{"T16_VPGDEP","000010","C9V",nRecno}) //"Campo Inconsistente ou Vazio"
											EndIf
											T16->(DBSkip())
										EndDo
									EndIf
									T16->(DbCloseArea())
									//--------------------//--------------			
								T15->(DBSkip())
								EndDo
							EndIf
							T15->(DbCloseArea())
							//--------------------//--------------
							
							//**********************************
							//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/dmDev/ideEstabLot/infoAgNocivo#
							//**********************************						
							If !Empty(T3J->T3J_GRAUEX)
								xValRegTab( "C88", T3J->T3J_GRAUEX, 1, , @aLogErro, /*Data validacao periodo*/, { "C9V", "T3J_GRAUEX", nRecno } )
							EndIf
							//--------------------//--------------	
									
							//**********************************
							//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/dmDev/ideEstabLot/infoSimples#
							//**********************************
							If !Empty(T3J->T3J_INDCSU)
								If !(T3J->T3J_INDCSU $ ("1|2|3|"))
									aAdd(aLogErro,{"T3J_INDCSU", "000006","C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
								EndIf
							EndIf
							//--------------------//--------------	
								
							T3J->(DBSkip())
						EndDo
					EndIf
					T3J->(DbCloseArea())
					//--------------------//--------------
					
					T3I->(DBSkip())
				EndDo
			EndIf
			T3I->(DbCloseArea())
			//--------------------//--------------	
		EndIf
		RestArea(aAreaCUU)
	ENDIF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	
	C9V->(dbGoto(nRecno))
	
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

Local nOperation as numeric
Local lRet       as logical
Local lInclui    as logical

nOperation := oModel:GetOperation()
lRet       := .T.
lInclui    := ( ( nOperation == MODEL_OPERATION_UPDATE .and. lFirstOpe ) .or. ;
		       ( nOperation == MODEL_OPERATION_UPDATE .and. lExistAlt ) )

//Apenas realizao a operacao quando se tratar de uma operação de inclusao
If lInclui
	lRet := xFunVldUni( "C9V", 4, C9V->C9V_CPF + "S2399" + "1" )
EndIf

Return( lRet )



//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@Author Vitor Henrique Ferreira
@Since 30/06/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc  )

Local cVerAnt	 	as char
Local cProtocolo as char
Local cVersao	 	as char
Local cChvRegAnt as char
Local cEvento	   as char
Local cNewId     as char
Local nOperation as numeric
Local nI         as numeric
Local nII        as numeric
Local nIJ        as numeric
Local nIK        as numeric
Local nIJAdd	 	as numeric
Local nIKAdd	 	as numeric
Local aGrava		as array
Local aGravaCUU 	as array
Local aGravaT3H	as array
Local aGravaC9J	as array
Local aGravaT3I	as array
Local aGravaT3J	as array
Local aGravaCMK  	as array
Local aGravaT15  	as array
Local aGravaT16 	as array
Local oModelC9V  	as object
Local oModelCUU	as object
Local oModelC9J 	as object
Local oModelT3H	as object
Local oModelT3I	as object
Local oModelT3J	as object
Local oModelCMK	as object
Local oModelT15	as object
Local oModelT16	as object
Local lInclui 	as logical			

cVerAnt	 := ""
cProtocolo := ""
cVersao	 := ""
cChvRegAnt := ""
cEvento	 := ""
cNewId     := ""
nOperation := oModel:GetOperation()
nI         := 0
nII        := 0
nIJ        := 0
nIK        := 0
nIJAdd	 := 0
nIKAdd	 := 0
aGrava		:= {}
aGravaCUU 	:= {}
aGravaT3H	:= {}
aGravaC9J	:= {}
aGravaT3I	:= {}
aGravaT3J	:= {}
aGravaCMK  	:= {}
aGravaT15  	:= {}
aGravaT16 	:= {}
oModelC9V  	:= oModel:GetModel( "MODEL_C9V" )
oModelCUU	:= oModel:GetModel( "MODEL_CUU" )
oModelC9J 	:= oModel:GetModel( "MODEL_C9J" )
oModelT3H  	:= oModel:GetModel( "MODEL_T3H" )
oModelT3I  	:= oModel:GetModel( "MODEL_T3I" )
oModelT3J  	:= oModel:GetModel( "MODEL_T3J" )
oModelCMK	:= oModel:GetModel( "MODEL_CMK" )
oModelT15	:= oModel:GetModel( "MODEL_T15" )
oModelT16	:= oModel:GetModel( "MODEL_T16" )
lInclui := ( ( nOperation == MODEL_OPERATION_UPDATE .and. lFirstOpe ) .or. ;
						( nOperation == MODEL_OPERATION_UPDATE .and. lExistAlt ) )					


	//Posiciona o item
	("C9V")->( DBGoTo( nRecno ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt    := oModelC9V:GetValue( "C9V_VERSAO" )
	cProtocolo := oModelC9V:GetValue( "C9V_PROTUL" )
	cEvento    := oModelC9V:GetValue( "C9V_EVENTO" )
	
	//Funcao para carregar os valores correntes do cadastro
	TAF280Carr( oModel, oModelC9V, oModelCUU, oModelC9J, oModelT3H, oModelT3I, oModelT3J, oModelCMK, oModelT15, oModelT16, aGrava, aGravaCUU, aGravaC9J, aGravaT3H, aGravaT3I, aGravaT3J, aGravaCMK, aGravaT15, aGravaT16 )	 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seto o campo como Inativo e gravo a versao do novo registro³
	//³no registro anterior                                       ³
	//|                                                           |
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FAltRegAnt( "C9V", "2" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu preciso setar a operacao do model³
	//³como Inclusao                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oModel:DeActivate()
	oModel:SetOperation( 3 )
	oModel:Activate()
			
	//Esta funcao desativa o model corrente e inicia a operacao de inclusao das operacoes realizadas
	TAF280Comm( oModel, oModelC9V, oModelCUU, oModelC9J, oModelT3H, oModelT3I, oModelT3J, oModelCMK, oModelT15, oModelT16, aGrava, aGravaCUU, aGravaC9J, aGravaT3H, aGravaT3I, aGravaT3J, aGravaCMK, aGravaT15, aGravaT16, lInclui )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao que sera gravada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVersao := xFunGetVer()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oModel:LoadValue( "MODEL_C9V"	, "C9V_VERSAO", cVersao    )
	oModel:LoadValue( "MODEL_C9V"	, "C9V_VERANT", cVerAnt    )
	oModel:LoadValue( "MODEL_C9V"	, "C9V_PROTPN", cProtocolo )
	oModel:LoadValue( "MODEL_C9V"	, "C9V_PROTUL", ""         )
	oModel:LoadValue( "MODEL_C9V"	, "C9V_NOMEVE", "S2399"    )
	
	oModel:LoadValue( "MODEL_CUU"	, "CUU_VERSAO", cVersao    )
	oModel:LoadValue( "MODEL_CUU"	, "CUU_NOMEVE", "S2399"    )
	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "E" )
	oModel:LoadValue( "MODEL_C9V", "C9V_ATIVO", "1" )
		
	
	FwFormCommit( oModel )
	TAFAltStat( 'C9V',"6" )
	
	//Seto o registro corrente como Inativo
	aAreaC9V := C9V->(getArea())
	C9V->( DbSetOrder( 8 ) )
	//C9V_FILIAL+C9V_PROTUL+C9V_ATIVO   
	If C9V->(MsSeek(xFilial("C9V")+ cProtocolo+"1"))
		oModel:LoadValue( "MODEL_C9V", "C9V_ATIVO", "2" )
		FwFormCommit( oModel )
	EndIf
	RestArea(aAreaC9V)
	//FAltRegAnt( "C9V", "2" )

Return ( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF280Init

@Param  oModel  -> Modelo de dados


@Return .T.

@Author Daniel Schimidt
@Since 07/03/2017
@Version 1.0
/*/
//-------------------------------------------------------------------

Static Function TAF280Init( cId )

Local aAreaC9V	as array
Local cRet			as char

aAreaC9V := C9V->(getArea())
cRet 	  := ""

C9V->( DbSetOrder( 16 ) ) //C9V_FILIAL, C9V_ID, C9V_NOMEVE, C9V_ATIVO, R_E_C_N_O_, D_E_L_E_T_
If C9V->(MsSeek(xFilial("C9V")+ Alltrim(cId)+"S2300"+"1"))	
	cRet := C9V->C9V_CPF
EndIf
RestArea(aAreaC9V)

Return ( cRet )
