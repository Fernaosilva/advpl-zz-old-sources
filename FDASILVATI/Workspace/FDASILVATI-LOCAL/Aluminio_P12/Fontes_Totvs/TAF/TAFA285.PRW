#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA285.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA285
Cadastro MVC de Pagamentos Diversos - 1300

@author Denis R. de Oliveira
@since 21/01/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA285()

Local cTitulo, cMensagem	:= ""
Local oBrw := FwMBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0061 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0062 }, 3 ) // #"Encerrar"
	
Else
	oBrw:SetDescription( STR0001 ) //"Cadasto Pagamento Diversos"
	oBrw:SetAlias( "CRW" )
	oBrw:SetMenuDef( "TAFA285" )
	oBrw:SetFilterDefault( "CRW_ATIVO == '1' " ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	oBrw:AddLegend( "CRW_EVENTO == 'I' ", "GREEN" , STR0002 ) //"Registro Incluído"
	oBrw:AddLegend( "CRW_EVENTO == 'A' ", "YELLOW", STR0003 ) //"Registro Alterado"
	oBrw:AddLegend( "CRW_EVENTO == 'E' ", "RED"   , STR0004 ) //"Registro Excluído"
	
	oBrw:Activate()
EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc}MenuDef
Funcao generica MVC com as opcoes de menu

@author Denis R. de Oliveira
@since15/01/2014
@version 1.0

/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "" , "TAF285XML" , "1" }, { "" , "TAF285Vld" , "2" }, { "" , "xFunHisAlt( 'CRW' , 'TAFA285' )", "3" } }
Local aRotina := {}

//Indica se o menu tera todas as opções de cadastro ou apenas a visualização
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.TAFA285' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA285" , , aFuncao )
EndIf

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@author Denis R. de Oliveira
@since15/01/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruCRW := FwFormStruct( 1, "CRW" )
Local oStruCRX := FwFormStruct( 1, "CRX" )
Local oStruCRY := FwFormStruct( 1, "CRY" )
Local oStruCRZ := FwFormStruct( 1, "CRZ" )
Local oStruCU2 := FwFormStruct( 1, "CU2" )
Local oStruCU3 := FwFormStruct( 1, "CU3" )
Local oStruCU4 := FwFormStruct( 1, "CU4" )
Local oStruCU5 := FwFormStruct( 1, "CU5" )
Local oStruCU6 := FwFormStruct( 1, "CU6" )
Local oStruCU7 := FwFormStruct( 1, "CU7" )
Local oStruCU8 := FwFormStruct( 1, "CU8" )
Local oStruCU9 := FwFormStruct( 1, "CU9" )
Local oModel   := MpFormModel():New( "TAFA285",,,{ |oModel| SaveModel( oModel ) } )

//Indica se o Model devera ser validado quando realizada operações
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCRW:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCRX:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCRY:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCRZ:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCU2:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCU3:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCU4:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCU5:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCU6:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCU7:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCU8:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCU9:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

//CRW - Pagamentos Diversos
oModel:AddFields( "MODEL_CRW", /*cOwner*/, oStruCRW) 

//CRX - Pgto Benef. PF Res. Brasil
oModel:AddGrid ( "MODEL_CRX", "MODEL_CRW", oStruCRX )
oModel:GetModel( "MODEL_CRX" ):SetOptional( .T. ) 
oModel:GetModel( "MODEL_CRX" ):SetUniqueLine({'CRX_CODIGO'})

//CRY - Detalhamento Deduções
oModel:AddGrid ( "MODEL_CRY", "MODEL_CRX", oStruCRY)
oModel:GetModel( "MODEL_CRY" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CRY" ):SetUniqueLine({'CRY_TPDEDU'})

//CRZ - Detalhamento Competência
oModel:AddGrid ( "MODEL_CRZ", "MODEL_CRX", oStruCRZ)
oModel:GetModel( "MODEL_CRZ" ):SetOptional( .T. ) 
oModel:GetModel( "MODEL_CRZ" ):SetUniqueLine({'CRZ_PERREF'}) 

//CU2 - Rendimentos Isentos
oModel:AddGrid ( "MODEL_CU2", "MODEL_CRX", oStruCU2)
oModel:GetModel( "MODEL_CU2" ):SetOptional( .T. ) 
oModel:GetModel( "MODEL_CU2" ):SetUniqueLine({'CU2_TPISEN'})    

//CU3 - Rendimentos Recebidos Acumuladamente
oModel:AddGrid ( "MODEL_CU3", "MODEL_CRX", oStruCU3)
oModel:GetModel( "MODEL_CU3" ):SetOptional( .T. )   
oModel:GetModel( "MODEL_CU3" ):SetUniqueLine({'CU3_IDPROC'})    

//CU4 - Advogado Rend. Recebidos Acumuladamente
oModel:AddGrid ( "MODEL_CU4", "MODEL_CU3", oStruCU4)
oModel:GetModel( "MODEL_CU4" ):SetOptional( .T. )  
oModel:GetModel( "MODEL_CU4" ):SetUniqueLine({'CU4_IDADV'}) 

//CU5 - Pagto Div. - Processo Judicial
oModel:AddGrid ( "MODEL_CU5", "MODEL_CRX", oStruCU5)
oModel:GetModel( "MODEL_CU5" ):SetOptional( .T. ) 
oModel:GetModel( "MODEL_CU5" ):SetUniqueLine({'CU5_IDPROC'})  

//CU6 - Advogado Proc. Judicial
oModel:AddGrid ( "MODEL_CU6", "MODEL_CU5", oStruCU6)
oModel:GetModel( "MODEL_CU6" ):SetOptional( .T. )  
oModel:GetModel( "MODEL_CU6" ):SetUniqueLine({'CU6_IDADV'}) 

//CU7 - Pgto Benef. Pessoa Jurídica Domic. Brasil
oModel:AddGrid ( "MODEL_CU7", "MODEL_CRW", oStruCU7)
oModel:GetModel( "MODEL_CU7" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CU7" ):SetUniqueLine({'CU7_DTPGTO'})  

//CU8 - Pgto Não Residente no Brasil
oModel:AddGrid ( "MODEL_CU8", "MODEL_CRW", oStruCU8)
oModel:GetModel( "MODEL_CU8" ):SetOptional( .T. )   
oModel:GetModel( "MODEL_CU8" ):SetUniqueLine({'CU8_DTPGTO'})  

//CU9 - Dependentes Plano Saúde
oModel:AddGrid ( "MODEL_CU9", "MODEL_CRW", oStruCU9)
oModel:GetModel( "MODEL_CU9" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CU9" ):SetUniqueLine({'CU9_IDDEP'})

/*-----------------------------------------------------------------------------------
Abaixo realiza-se a amarração das tabelas
-------------------------------------------------------------------------------------*/
//Define a chave única de gravação das informações
oModel:GetModel("MODEL_CRW"):SetPrimaryKey( { 'CRW_FILIAL' , 'CRW_ID' , 'CRW_VERSAO'} )

oModel:SetRelation( "MODEL_CRX",{ { "CRX_FILIAL", "xFilial('CRX')" },{ "CRX_ID", "CRW_ID" }, { "CRX_VERSAO", "CRW_VERSAO" } },CRX->( IndexKey(1)))

oModel:SetRelation( "MODEL_CRY",{ { "CRY_FILIAL", "xFilial('CRY')" },{ "CRY_ID", "CRW_ID" }, { "CRY_VERSAO", "CRW_VERSAO" },{ "CRY_CODIGO", "CRX_CODIGO" }},CRY->( IndexKey(1)))
oModel:SetRelation( "MODEL_CRZ",{ { "CRZ_FILIAL", "xFilial('CRZ')" },{ "CRZ_ID", "CRW_ID" }, { "CRZ_VERSAO", "CRW_VERSAO" },{ "CRZ_CODIGO", "CRX_CODIGO" }},CRZ->( IndexKey(1)))
oModel:SetRelation( "MODEL_CU2",{ { "CU2_FILIAL", "xFilial('CU2')" },{ "CU2_ID", "CRW_ID" }, { "CU2_VERSAO", "CRW_VERSAO" },{ "CU2_CODIGO", "CRX_CODIGO" }},CU2->( IndexKey(1)))
oModel:SetRelation( "MODEL_CU3",{ { "CU3_FILIAL", "xFilial('CU3')" },{ "CU3_ID", "CRW_ID" }, { "CU3_VERSAO", "CRW_VERSAO" },{ "CU3_CODIGO", "CRX_CODIGO" }},CU3->( IndexKey(1)))
oModel:SetRelation( "MODEL_CU4",{ { "CU4_FILIAL", "xFilial('CU4')" },{ "CU4_ID", "CRW_ID" }, { "CU4_VERSAO", "CRW_VERSAO" },{ "CU4_CODIGO", "CRX_CODIGO" },{ "CU4_IDPROC", "CU3_IDPROC" }},CU4->( IndexKey( 1 )))
oModel:SetRelation( "MODEL_CU5",{ { "CU5_FILIAL", "xFilial('CU5')" },{ "CU5_ID", "CRW_ID" }, { "CU5_VERSAO", "CRW_VERSAO" },{ "CU5_CODIGO", "CRX_CODIGO" }},CU5->( IndexKey(1)))
oModel:SetRelation( "MODEL_CU6",{ { "CU6_FILIAL", "xFilial('CU6')" },{ "CU6_ID", "CRW_ID" }, { "CU6_VERSAO", "CRW_VERSAO" },{ "CU6_CODIGO", "CRX_CODIGO" },{ "CU6_IDPROC", "CU5_IDPROC" }},CU6->( IndexKey( 1 )))
oModel:SetRelation( "MODEL_CU7",{ { "CU7_FILIAL", "xFilial('CU7')" },{ "CU7_ID", "CRW_ID" }, { "CU7_VERSAO", "CRW_VERSAO" } },CU7->( IndexKey(1) ) )
oModel:SetRelation( "MODEL_CU8",{ { "CU8_FILIAL", "xFilial('CU8')" },{ "CU8_ID", "CRW_ID" }, { "CU8_VERSAO", "CRW_VERSAO" } },CU8->( IndexKey(1) ) )
oModel:SetRelation( "MODEL_CU9",{ { "CU9_FILIAL", "xFilial('CU9')" },{ "CU9_ID", "CRW_ID" }, { "CU9_VERSAO", "CRW_VERSAO" } },CU9->( IndexKey(1) ) )


Return( oModel )

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Denis R. de Oliveira
@since 21/01/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local cCmpFil	:= ""
Local nI      := 0
Local aCmpGrp := {}

Local oModel	  	:= FWLoadModel( "TAFA285" )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruCRWa	:= Nil// Cria a estrutura a ser usada na View
Local oStruCRWb  	:= Nil// Cria a estrutura a ser usada na View
Local oStruCRWc  	:= Nil// Cria a estrutura a ser usada na View
Local oStruCRWd  	:= Nil// Cria a estrutura a ser usada na View
Local oStruCU3   	:= Nil// Cria a estrutura a ser usada na View
Local oStruCU5   	:= Nil// Cria a estrutura a ser usada na View 
Local oStruCU4   	:= Nil// Cria a estrutura a ser usada na View
Local oStruCU6   	:= Nil// Cria a estrutura a ser usada na View
Local oStruCRY   	:= Nil// Cria a estrutura a ser usada na View
Local oStruCRZ   	:= Nil// Cria a estrutura a ser usada na View
Local oStruCRX   	:= FWFormStruct( 2, "CRX")// Cria a estrutura a ser usada na View
Local oStruCU2   	:= FWFormStruct( 2, "CU2")// Cria a estrutura a ser usada na View
Local oStruCU7   	:= FWFormStruct( 2, "CU7")// Cria a estrutura a ser usada na View
Local oStruCU8   	:= FWFormStruct( 2, "CU8")// Cria a estrutura a ser usada na View
Local oStruCU9   	:= FWFormStruct( 2, "CU9")// Cria a estrutura a ser usada na View
Local oView      	:= FWFormView():New()

//Seto o Model que sera utilizado no processamento
oView:SetModel( oModel )

/*-----------------------------------------------------------------------------------
Estrutura da View de Apuração
-------------------------------------------------------------------------------------*/
cGrpPagDiv1  := "CRW_ID|CRW_INDAPU|CRW_PERAPU|"

cCmpFil   := cGrpPagDiv1
oStruCRWa := FwFormStruct( 2, "CRW",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder pagamentos de diversos

/*-----------------------------------------------------------------------------------
Estrutura da View de Beneficiario Residente
-------------------------------------------------------------------------------------*/
cGrpBenRes  := "CRW_IDREND|CRW_DIDREN|CRW_TPINSC|CRW_NRINSC|CRW_DTLAUD|"

cCmpFil   := cGrpBenRes
oStruCRWc := FwFormStruct( 2, "CRW",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder pagamentos de diversos

/*-----------------------------------------------------------------------------------
Estrutura da View de Pagamento Residente - Pessoa Física - CRX
-------------------------------------------------------------------------------------*/
cGrpPgtoResPF  := "CRX_CODIGO|CRX_DATA|CRX_EXISUS|CRX_DECTER|CRX_VLRRTR|CRX_VLRIRR|CRX_VLRCAC|CRX_VLRCCA|CRX_VLRDJU|"

cCmpFil   := cGrpPgtoResPF
oStruCRX := FwFormStruct( 2, "CRX",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder pagamentos de diversos

/*-----------------------------------------------------------------------------------
Estrutura da View de Detalhamento de Deduções - CRY
-------------------------------------------------------------------------------------*/
cGrpDelDed  := "CRY_TPDEDU|CRY_VLRDED|"

cCmpFil   := cGrpDelDed
oStruCRY := FwFormStruct( 2, "CRY",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Detalhamento de Deduções
                                                                                                                     

/*-----------------------------------------------------------------------------------
Estrutura da View de Detalhamento da CompetÊncia - CRZ
-------------------------------------------------------------------------------------*/
cGrpDelCpt  := "CRZ_PERREF|CRZ_REFER|CRZ_RENTRI|"

cCmpFil   := cGrpDelCpt
oStruCRZ:= FwFormStruct( 2, "CRZ",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Detalhamento da CompetÊncia 

/*-----------------------------------------------------------------------------------
Estrutura da View de Rendimentos Isentos - CU2
-------------------------------------------------------------------------------------*/
cGrpRedIst  := "CU2_TPISEN|CU2_DTPISE|CU2_VLRISE|CU2_REFER|"

cCmpFil   := cGrpRedIst
oStruCU2 := FwFormStruct( 2, "CU2",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder rendimentos isentos 

/*--------------------------------------------------------------------------------------------------------------------------------------------
Estrutura da View de Informações do Pagamento - Informações Complementares - Rendimentos Recebidos Acumuladamente - CU3
-----------------------------------------------------------------------------------------------------------------------------------------------*/
cGrprRendAcum1 := "CU3_IDPROC|CU3_DTPPRO|CU3_DNRPRO|CU3_NATRRA|CU3_QTDMES|CU3_VLRCUS|CU3_VLRADV|"

cCmpFil   := cGrprRendAcum1
oStruCU3 := FwFormStruct( 2, "CU3",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Info. Complementares - Rendimentos Recebidos Acumuladamente

/*-----------------------------------------------------------------------------------
Estrutura da View de identificação do Advogado - CU4
-------------------------------------------------------------------------------------*/
cGrpAdvCU4  := "CU4_IDADV|CU4_DIDADV|CU4_VLRADV|"

cCmpFil   := cGrpAdvCU4 
oStruCU4= FwFormStruct( 2, "CU4",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder identificação do advogado

/*--------------------------------------------------------------------------------------------------------------------------------------------
Estrutura da View de Informações do Pagamento - Informações Complementares - Demais rendimentos decorrentes de Decisão Judicial - CU5
-----------------------------------------------------------------------------------------------------------------------------------------------*/
cGrprRendJudic1:= "CU5_IDPROC|CU5_DTPPRO|CU5_DNRPRO|CU5_ORIREC|CU5_VLRCUS|CU5_VLRADV|CU5_CNPJOR|"

cCmpFil   := cGrprRendJudic1
oStruCU5:= FwFormStruct( 2, "CU5",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Info. Complementares - Demais rend. decorrentes de Decisão Judicial

/*-----------------------------------------------------------------------------------
Estrutura da View de identificação do Advogado - CU6
-------------------------------------------------------------------------------------*/
cGrpAdvCU6  := "CU6_IDADV|CU6_DIDADV|CU6_VLRADV|"

cCmpFil   := cGrpAdvCU6 
oStruCU6= FwFormStruct( 2, "CU6",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder identificação do advogado

/*-----------------------------------------------------------------------------------
Estrutura da View de Beneficiario Não Residente
-------------------------------------------------------------------------------------*/
cGrpBenNaoRes  := "CRW_NOMEBE|CRW_IDPAIS|CRW_DIDPAI|CRW_LOGRAD|CRW_NUMERO|CRW_COMPLE|CRW_BAIRRO|CRW_DCODMU|CRW_CEP|CRW_TPNIF|CRW_NIF|CRW_RELFON|CRW_DRELFO|"

cCmpFil   := cGrpBenNaoRes
oStruCRWd := FwFormStruct( 2, "CRW",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder pagamentos de diversos

/*-----------------------------------------------------------------------------------
Estrutura da View de Plano de Saúde Coletivo
-------------------------------------------------------------------------------------*/
cGrpPlSaud1  := "CRW_CNPJPS|CRW_VLRTIT|"

cCmpFil   :=  cGrpPlSaud1
oStruCRWb := FwFormStruct( 2, "CRW",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder com Informação do Plano Saúde Coletivo



/*-----------------------------------------------------------------------------------------
Grupo de campos de Apuração
-------------------------------------------------------------------------------------------*/
oStruCRWa:AddGroup( "GRP_PAGDIVERSOS", STR0006, "", 1 ) //Pagamentos Diversos - Apuração

aCmpGrp := StrToKArr(cGrpPagDiv1,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCRWa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_PAGDIVERSOS")
Next nI

/*-----------------------------------------------------------------------------------------
Grupo de campos de Beneficário Residente no Brasil
-------------------------------------------------------------------------------------------*/
oStruCRWc:AddGroup( "GRP_BENRESIDENT", STR0030, "", 1 ) //"Identificação do Beneficiário e do Rendimento" 

aCmpGrp := StrToKArr(cGrpBenRes,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCRWc:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_BENRESIDENT")
Next nI

/*-----------------------------------------------------------------------------------------
Grupo de campos de Beneficário Não Residente no Brasil
-------------------------------------------------------------------------------------------*/
oStruCRWd:AddGroup( "GRP_BENNAORESID", STR0031, "", 1 ) //Beneficário Não Residente

aCmpGrp := StrToKArr(cGrpBenNaoRes,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCRWd:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_BENNAORESID")
Next nI

/*-----------------------------------------------------------------------------------------
Grupo de campos de Informações Complementares - Detalhamento Deduções
-------------------------------------------------------------------------------------------*/
oStruCRY:AddGroup( "GRP_DEDUCOES", STR0008, "", 1 )  

oStruCRY:SetProperty('*', MVC_VIEW_GROUP_NUMBER,"GRP_DEDUCOES")

/*-----------------------------------------------------------------------------------------
Grupo de campos de Informações Complementares - Detalhamento Competência
-------------------------------------------------------------------------------------------*/
oStruCRZ:AddGroup( "GRP_COMPETENCIA", STR0009, "", 1 ) 

oStruCRZ:SetProperty('*', MVC_VIEW_GROUP_NUMBER,"GRP_COMPETENCIA")
 
/*-----------------------------------------------------------------------------------------
Grupo de campos de Informações Complementares - Rendimentos Isentos
-------------------------------------------------------------------------------------------*/
oStruCU2:AddGroup( "GRP_RESIDENTE_04", STR0010, "", 1 ) 

oStruCU2:SetProperty('*', MVC_VIEW_GROUP_NUMBER,"GRP_RESIDENTE_04")

/*-----------------------------------------------------------------------------------------
Grupo de campos de Informações Complementares - Rendimentos Recebidos Acumuladamente
-------------------------------------------------------------------------------------------*/
oStruCU3:AddGroup( "GRP_RENDACUMUL",STR0032, "", 1 )

oStruCU3:SetProperty('*', MVC_VIEW_GROUP_NUMBER,"GRP_RENDACUMUL")
                
/*-----------------------------------------------------------------------------------------
Grupo de campos de Informações Complementares - Advogado Rend. Recebidos Acumuladamente
-------------------------------------------------------------------------------------------*/
oStruCU4:AddGroup( "GRP_ADVOGADO_01", STR0012, "", 1 )

oStruCU4:SetProperty('*', MVC_VIEW_GROUP_NUMBER,"GRP_ADVOGADO_01")

/*-----------------------------------------------------------------------------------------
Grupo de campos de Informações Complementares - Demais rendimentos decorrentesde Decisão Judicial
-------------------------------------------------------------------------------------------*/
oStruCU5:AddGroup( "GRP_RENDJUDIC'",STR0033, "", 1 )

oStruCU5:SetProperty('*', MVC_VIEW_GROUP_NUMBER,"GRP_RENDJUDIC")
         
/*-----------------------------------------------------------------------------------------
Grupo de campos de Informações Complementares - Advogado Proc. Judicial
-------------------------------------------------------------------------------------------*/
oStruCU6:AddGroup( "GRP_ADVOGADO_02", STR0014, "", 1 ) 

oStruCU6:SetProperty('*', MVC_VIEW_GROUP_NUMBER,"GRP_ADVOGADO_02")

/*---------------------------------------------------------------------------------------------
Grupo de campos de Pagto. para Não Residentes no Brasil
----------------------------------------------------------------------------------------------*/

oStruCU8:AddGroup( "GRP_NAORESIDENTE", STR0026, "", 1 ) //Pagto. Não Residente no Brasil

oStruCU8:SetProperty('*', MVC_VIEW_GROUP_NUMBER, "GRP_NAORESIDENTE")

/*-----------------------------------------------------------------------------------
Grupo de campos de Plano de Saúde Coletivo
-------------------------------------------------------------------------------------*/     
oStruCRWb:AddGroup( "GRP_INFOPLNSAUDE", STR0028, "", 1 ) //Informação do Plano Saúde Coletivo
oStruCU9:AddGroup( "GRP_DEPEPLNSAUDE_", STR0029, "", 1 ) //Dependentes do Plano Saúde Coletivo

aCmpGrp := StrToKArr(cGrpPlSaud1,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCRWb:SetProperty(aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_INFOPLNSAUDE")
Next nI

oStruCU9:SetProperty('*', MVC_VIEW_GROUP_NUMBER, "GRP_DEPEPLNSAUDE")

/*-----------------------------------------------------------------------------------------
Grupo de campos - Demais
-------------------------------------------------------------------------------------------*/

oStruCRX:AddGroup( "GRP_RESIDENTE_01", STR0007, "", 1 ) //Pgto Benef. PF Res. Brasil
oStruCU7:AddGroup( "GRP_RESIDENTE_09", STR0015, "", 1 ) //Pgto Benef. Pessoa Jurídica Domic. Brasil

oStruCU2:SetProperty('*', MVC_VIEW_GROUP_NUMBER,"GRP_RESIDENTE_04")
oStruCU7:SetProperty('*', MVC_VIEW_GROUP_NUMBER,"GRP_RESIDENTE_09")  


/*----------------------------------------------------------------------------------
Esrutura da View
-------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_CRWa", oStruCRWa, "MODEL_CRW" )
oView:AddField( "VIEW_CRWb", oStruCRWb, "MODEL_CRW" )
oView:AddField( "VIEW_CRWc", oStruCRWc, "MODEL_CRW" )
oView:AddField( "VIEW_CRWd", oStruCRWd, "MODEL_CRW" )

oView:AddGrid( "VIEW_CRX", oStruCRX, "MODEL_CRX" )
oView:EnableTitleView( 'VIEW_CRX', STR0034 )
oView:AddIncrementField( "VIEW_CRX", ("CRX_ID", "CRX_VERSAO", "CRX_CODIGO" ))

oView:AddGrid( "VIEW_CRY", oStruCRY, "MODEL_CRY" )
oView:EnableTitleView( 'VIEW_CRY', STR0035 ) 

oView:AddGrid( "VIEW_CRZ", oStruCRZ, "MODEL_CRZ" )
oView:EnableTitleView( 'VIEW_CRZ', STR0036 )  

oView:AddGrid( "VIEW_CU2", oStruCU2, "MODEL_CU2" )
oView:EnableTitleView( "VIEW_CU2", STR0037 ) 

oView:AddGrid( "VIEW_CU3", oStruCU3, "MODEL_CU3" )
oView:EnableTitleView( "VIEW_CU3", STR0038 ) 

oView:AddGrid( "VIEW_CU4", oStruCU4, "MODEL_CU4" )
oView:EnableTitleView( "VIEW_CU4", STR0039 )

oView:AddGrid( "VIEW_CU5", oStruCU5, "MODEL_CU5" )
oView:EnableTitleView( "VIEW_CU5", STR0040 ) 

oView:AddGrid( "VIEW_CU6", oStruCU6, "MODEL_CU6" )
oView:EnableTitleView( "VIEW_CU6", STR0041 ) 

oView:AddGrid( "VIEW_CU7", oStruCU7, "MODEL_CU7" )
oView:EnableTitleView( "VIEW_CU7", STR0042 )

oView:AddGrid( "VIEW_CU8", oStruCU8, "MODEL_CU8" )
oView:EnableTitleView( 'VIEW_CU8', STR0043 )

oView:AddGrid( "VIEW_CU9", oStruCU9, "MODEL_CU9" )
oView:EnableTitleView( 'VIEW_CU9', STR0044)
oView:AddIncrementField( "VIEW_CU9", ("CU9_ID", "CU9_VERSAO", "CU9_CODIGO", "CU9_IDDEP" ))

/*-----------------------------------------------------------------------------------
Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox("PAINEL_PRINCIPAL",10)
oView:CreateFolder("FOLDER_PRINCIPAL","PAINEL_PRINCIPAL")//Apuração

oView:CreateHorizontalBox("PAINEL_CENTRO",25)
oView:CreateFolder("FOLDER_CENTRO"  ,"PAINEL_CENTRO") // Beneficiários

oView:CreateHorizontalBox("PAINEL_INFERIOR",65)
oView:CreateFolder("FOLDER_INFERIOR"  ,"PAINEL_INFERIOR") // Pagamentos Diversos

oView:AddSheet("FOLDER_CENTRO","ABA01",STR0045) //Pessoa Residente Brasil
oView:CreateHorizontalBox("PAINEL_RESIDENTBR",100,,,"FOLDER_CENTRO","ABA01")

oView:AddSheet("FOLDER_CENTRO","ABA02",STR0046) //"Informações complementares de beneficiário não residente"
oView:CreateHorizontalBox("PAINEL_NAO_RESIDENT",100,,,"FOLDER_CENTRO","ABA02")


//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

oView:AddSheet("FOLDER_INFERIOR","ABA01",STR0047) //Beneficiário Pessoa Física - Residente no Brasil
oView:CreateHorizontalBox("PAINEL_RESIDENT",100,,,"FOLDER_INFERIOR","ABA01")

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

oView:CreateFolder("FOLDER_INFERIOR_RESIDENTE","PAINEL_RESIDENT")

oView:AddSheet("FOLDER_INFERIOR_RESIDENTE","ABA01",STR0048) //Pagto. Benefícios a Pessoa Física Res. Brasil PF
oView:CreateHorizontalBox("PAINEL_RESID_BR",100,,,"FOLDER_INFERIOR_RESIDENTE","ABA01")
oView:CreateFolder("FOLDER_INFERIOR_RESID_PF","PAINEL_RESID_BR")

oView:AddSheet("FOLDER_INFERIOR_RESIDENTE","ABA02",STR0049) //Pagto. Benefícios a Pessoa Física Res. Brasil PJ
oView:CreateHorizontalBox("PAINEL_NAORESID_BR",100,,,"FOLDER_INFERIOR_RESIDENTE","ABA02")
oView:CreateFolder("FOLDER_INFERIOR_RESID_PJ","PAINEL_NAORESID_BR")

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

oView:AddSheet("FOLDER_INFERIOR_RESID_PF","ABA01",STR0050) //Pagto. Benefícios a Pessoa Física Res. Brasil
oView:CreateHorizontalBox("PAINEL_RESIDENT_1",50,,,"FOLDER_INFERIOR_RESID_PF","ABA01")
oView:CreateHorizontalBox("PAINEL_RESIDENT_DET",50,,,"FOLDER_INFERIOR_RESID_PF","ABA01")

oView:CreateFolder("FOLDER_INFERIOR_RESID_PF_DET","PAINEL_RESIDENT_DET")

oView:AddSheet("FOLDER_INFERIOR_RESID_PF_DET","ABA01",STR0017) //Detalhamento Deduções
oView:CreateHorizontalBox("PAINEL_RESIDENT_2",100,,,"FOLDER_INFERIOR_RESID_PF_DET","ABA01")
oView:AddSheet("FOLDER_INFERIOR_RESID_PF_DET","ABA02",STR0019) //Rendimentos Isentos
oView:CreateHorizontalBox("PAINEL_RESIDENT_3",100,,,"FOLDER_INFERIOR_RESID_PF_DET","ABA02")
oView:AddSheet("FOLDER_INFERIOR_RESID_PF_DET","ABA03",STR0018) //Detalhamento Competência
oView:CreateHorizontalBox("PAINEL_RESIDENT_4",100,,,"FOLDER_INFERIOR_RESID_PF_DET","ABA03")

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

oView:AddSheet("FOLDER_INFERIOR_RESID_PF","ABA07",STR0051) // Rendimentos Recebidos Acumuladamente
oView:CreateHorizontalBox("PAINEL_REND_ACUMUL_1",50,,,"FOLDER_INFERIOR_RESID_PF","ABA07")
oView:CreateHorizontalBox("PAINEL_REND_ACUMUL_2",50,,,"FOLDER_INFERIOR_RESID_PF","ABA07")

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

oView:AddSheet("FOLDER_INFERIOR_RESID_PF","ABA08",STR0054) //Demais rendimentos decorrentes Decisão Judicial
oView:CreateHorizontalBox("PAINEL_REND_DECJUD_1",50,,,"FOLDER_INFERIOR_RESID_PF","ABA08")
oView:CreateHorizontalBox("PAINEL_REND_DECJUD_2",50,,,"FOLDER_INFERIOR_RESID_PF","ABA08")


///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

oView:AddSheet("FOLDER_INFERIOR","ABA02",STR0025) //Pagto. Benefícios a Pessoa Não Residente Brasil
oView:CreateHorizontalBox("PAINEL_NAORESID",100,,,"FOLDER_INFERIOR","ABA02")

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

oView:AddSheet("FOLDER_INFERIOR","ABA03",STR0027) //Plano de Saúde Coletivo
oView:CreateHorizontalBox("PAINEL_PLNSAUDE",45,,,"FOLDER_INFERIOR","ABA03")
oView:CreateHorizontalBox("PAINEL_PLNSAUDE_INFERIOR",55,,,"FOLDER_INFERIOR","ABA03")

/*-----------------------------------------------------------------------------------
Amarração para exibição das informações
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_CRWa"  , "PAINEL_PRINCIPAL" )
oView:SetOwnerView( "VIEW_CRWc"  , "PAINEL_RESIDENTBR" )
oView:SetOwnerView( "VIEW_CRWd"  , "PAINEL_NAO_RESIDENT" )
oView:SetOwnerView( "VIEW_CRX"   , "PAINEL_RESIDENT_1" )
oView:SetOwnerView( "VIEW_CRY"   , "PAINEL_RESIDENT_2" )
oView:SetOwnerView( "VIEW_CU2"   , "PAINEL_RESIDENT_3" )
oView:SetOwnerView( "VIEW_CRZ"   , "PAINEL_RESIDENT_4" )
oView:SetOwnerView( "VIEW_CU3"   , "PAINEL_REND_ACUMUL_1" )
oView:SetOwnerView( "VIEW_CU4"   , "PAINEL_REND_ACUMUL_2" )
oView:SetOwnerView( "VIEW_CU5"   , "PAINEL_REND_DECJUD_1" )
oView:SetOwnerView( "VIEW_CU6"   , "PAINEL_REND_DECJUD_2" )
oView:SetOwnerView( "VIEW_CU7"   , "PAINEL_NAORESID_BR" )
oView:SetOwnerView( "VIEW_CU8"   , "PAINEL_NAORESID" )
oView:SetOwnerView( "VIEW_CRWb"  , "PAINEL_PLNSAUDE" )
oView:SetOwnerView( "VIEW_CU9"   , "PAINEL_PLNSAUDE_INFERIOR" )


/*-----------------------------------------------------------------------------------
Manipulacao de Campos
-------------------------------------------------------------------------------------*/

//Tratamento para que alguns campos de controle interno não sejam exibidos na tela
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCRWa,"CRW")
	
EndIf


Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param oModel -> Modelo de dados

@Return .T.

@Author Denis R. de Oliveira
@Since 24/01/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt    	:= ""
Local cProtocolo 	:= ""
Local cVersao    	:= ""
Local cChvRegAnt 	:= ""
Local cEvento	 	:= ""

Local nOperation := oModel:GetOperation()
Local nI         := 0

Local nCRX  := 0
Local nCU7  := 0
Local nCU8  := 0
Local nCU9  := 0
Local nCRY :=0, nCRYAdd := 0
Local nCRZ :=0, nCRZAdd := 0
Local nCU2 :=0, nCU2Add := 0
Local nCU3 :=0, nCU3Add := 0
Local nCU4 :=0, nCU4Add := 0
Local nCU5 :=0, nCU5Add := 0
Local nCU6 :=0, nCU6Add := 0

Local aGrava     	:= {}
Local aGravaCRX  	:= {}
Local aGravaCRY  	:= {}
Local aGravaCRZ  	:= {}
Local aGravaCU2  	:= {}
Local aGravaCU3  	:= {}
Local aGravaCU4  	:= {}
Local aGravaCU5  	:= {}
Local aGravaCU6  	:= {}
Local aGravaCU7  	:= {}
Local aGravaCU8  	:= {}
Local aGravaCU9  	:= {}

Local oModelCRW 	:= Nil
Local oModelCRX  	:= Nil
Local oModelCRY  	:= Nil
Local oModelCRZ  	:= Nil
Local oModelCU2  	:= Nil
Local oModelCU3  	:= Nil
Local oModelCU4  	:= Nil
Local oModelCU5  	:= Nil
Local oModelCU6  	:= Nil
Local oModelCU7  	:= Nil
Local oModelCU8  	:= Nil
Local oModelCU9  	:= Nil

Begin Transaction


If nOperation == MODEL_OPERATION_INSERT
	oModel:LoadValue( "MODEL_CRW", "CRW_VERSAO", xFunGetVer() )
	FwFormCommit( oModel )
	
ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE
	
	//Posicionando no registro
	CRW->(DbSetOrder(1))
	If CRW->(MsSeek(xFilial('CRW') + CRW->CRW_ID + CRW->CRW_VERSAO))
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o registro ja foi transmitido³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If CRW->CRW_STATUS $ ( "2|3|4" )
			
			If nOperation == MODEL_OPERATION_DELETE
				
				Aviso( STR0057, STR0058+CRLF+CRLF+STR0059, { STR0060 } )
		        
		   Else
				
				//Carrego a Estrutura dos Models a serem gravados
				
				oModelCRW := oModel:GetModel( "MODEL_CRW" )
				oModelCRX := oModel:GetModel( "MODEL_CRX" )
				oModelCRY := oModel:GetModel( "MODEL_CRY" )
				oModelCRZ := oModel:GetModel( "MODEL_CRZ" )
				oModelCU2 := oModel:GetModel( "MODEL_CU2" )
				oModelCU3 := oModel:GetModel( "MODEL_CU3" )
				oModelCU4 := oModel:GetModel( "MODEL_CU4" )
				oModelCU5 := oModel:GetModel( "MODEL_CU5" )
				oModelCU6 := oModel:GetModel( "MODEL_CU6" )
				oModelCU7 := oModel:GetModel( "MODEL_CU7" )
				oModelCU8 := oModel:GetModel( "MODEL_CU8" )
				oModelCU9 := oModel:GetModel( "MODEL_CU9" )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt    := oModelCRW:GetValue( "CRW_VERSAO" )
				cProtocolo := oModelCRW:GetValue( "CRW_PROTUL" )
				cEvento	   := oModelCRW:GetValue( "CRW_EVENTO" )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nI := 1 to Len( oModelCRW:aDataModel[ 1 ] )
					aAdd( aGrava, { oModelCRW:aDataModel[ 1, nI, 1 ], oModelCRW:aDataModel[ 1, nI, 2 ] } )
				Next nI
				
				//Posicionando no registro
				DBSelectArea("CRX")
				DBSetOrder(1)
				If CRX->(MsSeek(xFilial("CRX")+CRW->(CRW_ID + CRW_VERSAO) ) )
					
					For nCRX := 1 to oModel:GetModel( "MODEL_CRX" ):Length()
						oModel:GetModel( "MODEL_CRX" ):GoLine(nCRX)
						
						If !oModel:GetModel( "MODEL_CRX" ):IsDeleted()
							aAdd(aGravaCRX,{oModelCRX:GetValue("CRX_CODIGO") ,;
							oModelCRX:GetValue("CRX_DATA") ,;
							oModelCRX:GetValue("CRX_EXISUS") ,;
							oModelCRX:GetValue("CRX_DECTER") ,;
							oModelCRX:GetValue("CRX_VLRRTR") ,;
							oModelCRX:GetValue("CRX_VLRIRR") ,;
							oModelCRX:GetValue("CRX_VLRCAC") ,;
							oModelCRX:GetValue("CRX_VLRCCA") ,;
							oModelCRX:GetValue("CRX_VLRDJU")})
							
							For nCRY := 1 to oModel:GetModel( "MODEL_CRY" ):Length()
								oModel:GetModel( "MODEL_CRY" ):GoLine(nCRY)
								If !oModel:GetModel( 'MODEL_CRY' ):IsEmpty()	
									If !oModel:GetModel( "MODEL_CRY" ):IsDeleted()
										aAdd(aGravaCRY,{oModelCRX:GetValue("CRX_CODIGO") ,;
											oModelCRY:GetValue("CRY_TPDEDU") ,;
											oModelCRY:GetValue("CRY_VLRDED")})
									
									EndIf
								EndIf
							Next //nCRY
							
							
							For nCRZ := 1 to oModel:GetModel( "MODEL_CRZ" ):Length()
								oModel:GetModel( "MODEL_CRZ" ):GoLine(nCRZ)
								If !oModel:GetModel( 'MODEL_CRZ' ):IsEmpty()	
									If !oModel:GetModel( "MODEL_CRZ" ):IsDeleted()
										aAdd(aGravaCRZ,{oModelCRZ:GetValue("CRZ_PERREF"),;
										oModelCRZ:GetValue("CRZ_REFER"),;
										oModelCRZ:GetValue("CRZ_RENTRI")})
									EndIf
								EndIf
								
							Next //nCRZ
							
							
							For nCU2 := 1 to oModel:GetModel( "MODEL_CU2" ):Length()
								oModel:GetModel( "MODEL_CU2" ):GoLine(nCU2)
								If !oModel:GetModel( 'MODEL_CU2' ):IsEmpty()	
									If !oModel:GetModel( "MODEL_CU2" ):IsDeleted()
										aAdd(aGravaCU2,{oModelCU2:GetValue("CU2_TPISEN") ,;
										oModelCU2:GetValue("CU2_VLRISE") ,;
										oModelCU2:GetValue("CU2_REFER")})
									EndIf
								EndIf
							Next //nCU2
							
							
							For nCU3 := 1 to oModel:GetModel( "MODEL_CU3" ):Length()
								oModel:GetModel( "MODEL_CU3" ):GoLine(nCU3)
								If !oModel:GetModel( 'MODEL_CU3' ):IsEmpty()	
									If !oModel:GetModel( "MODEL_CU3" ):IsDeleted()
										aAdd(aGravaCU3,{oModelCRX:GetValue("CRX_CODIGO") ,;
											oModelCU3:GetValue("CU3_IDPROC") ,;
											oModelCU3:GetValue("CU3_NATRRA") ,;
											oModelCU3:GetValue("CU3_QTDMES") ,;
											oModelCU3:GetValue("CU3_VLRCUS") ,;
											oModelCU3:GetValue("CU3_VLRADV")})
										
										For nCU4 := 1 to oModel:GetModel( "MODEL_CU4" ):Length()
											oModel:GetModel( "MODEL_CU4" ):GoLine(nCU4)
											If !oModel:GetModel( 'MODEL_CU4' ):IsEmpty()	
												If !oModel:GetModel( "MODEL_CU4" ):IsDeleted()
													aAdd(aGravaCU4,{oModelCRX:GetValue("CRX_CODIGO") ,;
															oModelCU3:GetValue("CU3_IDPROC") ,;
															oModelCU4:GetValue("CU4_IDADV") ,;
															oModelCU4:GetValue("CU4_VLRADV")})
												EndIf
											EndIf
										Next //nCU4
										
									EndIf
								EndIf
							Next //nCU3
											
							
							For nCU5 := 1 to oModel:GetModel( "MODEL_CU5" ):Length()
								oModel:GetModel( "MODEL_CU5" ):GoLine(nCU5)
								If !oModel:GetModel( 'MODEL_CU5' ):IsEmpty()	
									If !oModel:GetModel( "MODEL_CU5" ):IsDeleted()
										aAdd(aGravaCU5,{oModelCRX:GetValue("CRX_CODIGO") ,;
											oModelCU5:GetValue("CU5_IDPROC") ,;
											oModelCU5:GetValue("CU5_ORIREC") ,;
											oModelCU5:GetValue("CU5_VLRCUS") ,;
											oModelCU5:GetValue("CU5_VLRADV") ,;
											oModelCU5:GetValue("CU5_CNPJOR")})
										
										For nCU6 := 1 to oModel:GetModel( "MODEL_CU6" ):Length()
											oModel:GetModel( "MODEL_CU6" ):GoLine(nCU6)
											If !oModel:GetModel( 'MODEL_CU6' ):IsEmpty()	
												If !oModel:GetModel( "MODEL_CU6" ):IsDeleted()
													aAdd(aGravaCU6,{oModelCRX:GetValue("CRX_CODIGO") ,;
														oModelCU5:GetValue("CU5_IDPROC") ,;
														oModelCU6:GetValue("CU6_IDADV") ,;
														oModelCU6:GetValue("CU6_VLRADV")})
												EndIf
											EndIf
										Next //nCU6
										
									EndIf
								EndIf
							Next //nCU5
							
						EndIf
						
					Next //nCRX
					
				EndIf
				
				For nCU7 := 1 to oModel:GetModel( "MODEL_CU7" ):Length()
					oModel:GetModel( "MODEL_CU7" ):GoLine(nCU7)
					If !oModel:GetModel( 'MODEL_CU7' ):IsEmpty()	
						If !oModel:GetModel( "MODEL_CU7" ):IsDeleted()
							aAdd(aGravaCU7,{oModelCU7:GetValue("CU7_DTPGTO") ,;
							oModelCU7:GetValue("CU7_VLRPGT") ,;
							oModelCU7:GetValue("CU7_VLRIRR")})
						EndIf
					EndIf
				Next //nCU7
				
				
				For nCU8 := 1 to oModel:GetModel( "MODEL_CU8" ):Length()
					oModel:GetModel( "MODEL_CU8" ):GoLine(nCU8)
					If !oModel:GetModel( 'MODEL_CU8' ):IsEmpty()	
						If !oModel:GetModel( "MODEL_CU8" ):IsDeleted()
							aAdd(aGravaCU8,{oModelCU8:GetValue("CU8_DTPGTO") ,;
							oModelCU8:GetValue("CU8_IDTPRE") ,;
							oModelCU8:GetValue("CU8_IDFTRI") ,;
							oModelCU8:GetValue("CU8_VLRPGT") ,;
							oModelCU8:GetValue("CU8_VLRIRR")})
						EndIf
					EndIf
				Next //nCU8
				
				
				For nCU9 := 1 to oModel:GetModel( "MODEL_CU9" ):Length()
					oModel:GetModel( "MODEL_CU9" ):GoLine(nCU9)
					If !oModel:GetModel( 'MODEL_CU9' ):IsEmpty()	
						If !oModel:GetModel( "MODEL_CU9" ):IsDeleted()
							aAdd(aGravaCU9,{oModelCU9:GetValue("CU9_IDDEP") ,;
							oModelCU9:GetValue("CU9_TPDEP") ,;
							oModelCU9:GetValue("CU9_NOMDEP") ,;
							oModelCU9:GetValue("CU9_DTNASC") ,;
							oModelCU9:GetValue("CU9_CPFDEP") ,;
							oModelCU9:GetValue("CU9_VLRPGT")})
						EndIf
					EndIf
				Next //nCU9
				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FAltRegAnt( "CRW", "2" )
				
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
					oModel:LoadValue( "MODEL_CRW", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
				Next nI
				
				For nCRX := 1 to Len( aGravaCRX )
					
					oModel:GetModel( 'MODEL_CRX' ):LVALID	:= .T.
					
					If nCRX > 1
						oModel:GetModel( "MODEL_CRX" ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_CRX", "CRX_CODIGO", aGravaCRX[nCRX][1] )
					oModel:LoadValue( "MODEL_CRX", "CRX_DATA"  , aGravaCRX[nCRX][2] )
					oModel:LoadValue( "MODEL_CRX", "CRX_EXISUS", aGravaCRX[nCRX][3] )
					oModel:LoadValue( "MODEL_CRX", "CRX_DECTER", aGravaCRX[nCRX][4] )
					oModel:LoadValue( "MODEL_CRX", "CRX_VLRRTR", aGravaCRX[nCRX][5] )
					oModel:LoadValue( "MODEL_CRX", "CRX_VLRIRR", aGravaCRX[nCRX][6] )
					oModel:LoadValue( "MODEL_CRX", "CRX_VLRCAC", aGravaCRX[nCRX][7] )
					oModel:LoadValue( "MODEL_CRX", "CRX_VLRCCA", aGravaCRX[nCRX][8] )
					oModel:LoadValue( "MODEL_CRX", "CRX_VLRDJU", aGravaCRX[nCRX][9] )
					
					nCRYAdd := 1
					
					For nCRY := 1 to Len( aGravaCRY )
						
						If aGravaCRY[nCRY][1] == aGravaCRX[nCRX][1]
							oModel:GetModel( 'MODEL_CRY' ):LVALID := .T.
							
							If nCRYAdd > 1
								oModel:GetModel( "MODEL_CRY" ):AddLine()
							EndIf
							
							//oModel:LoadValue( "MODEL_CRY", "CRY_CODIGO", aGravaCRY[nCRY][1] )
							oModel:LoadValue( "MODEL_CRY", "CRY_TPDEDU", aGravaCRY[nCRY][2] )
							oModel:LoadValue( "MODEL_CRY", "CRY_VLRDED", aGravaCRY[nCRY][3] )
							
							nCRYAdd++
							
						EndIf
						
					Next //nCRY
					
					nCRZAdd := 1
					
					For nCRZ := 1 to Len( aGravaCRZ )
						
						If aGravaCRZ[nCRZ][1] == aGravaCRX[nCRX][1]
							oModel:GetModel( 'MODEL_CRZ' ):LVALID := .T.
							
							If nCRZAdd > 1
								oModel:GetModel( "MODEL_CRZ" ):AddLine()
							EndIf
							
							//oModel:LoadValue( "MODEL_CRZ", "CRZ_CODIGO", aGravaCRZ[nCRZ][1] )
							oModel:LoadValue( "MODEL_CRZ", "CRZ_PERREF", aGravaCRZ[nCRZ][2] )
							oModel:LoadValue( "MODEL_CRZ", "CRZ_REFER" , aGravaCRZ[nCRZ][3] )
							oModel:LoadValue( "MODEL_CRZ", "CRZ_RENTRI", aGravaCRZ[nCRZ][4] )
							
							nCRZAdd++
							
						EndIf
						
					Next //nCRZ
					
					For nCU2 := 1 to Len( aGravaCU2 )
						
						If aGravaCU2[nCU2][1] == aGravaCRX[nCRX][1]
							oModel:GetModel( 'MODEL_CU2' ):LVALID := .T.
							
							If nCU2Add > 1
								oModel:GetModel( "MODEL_CU2" ):AddLine()
							EndIf
							
							//oModel:LoadValue( "MODEL_CU2", "CU2_CODIGO", aGravaCU2[nCU2][1] )
							oModel:LoadValue( "MODEL_CU2", "CU2_TPISEN", aGravaCU2[nCU2][2] )
							oModel:LoadValue( "MODEL_CU2", "CU2_VLRISE", aGravaCU2[nCU2][3] )
							oModel:LoadValue( "MODEL_CU2", "CU2_REFER" , aGravaCU2[nCU2][4] )
							
							nCU2Add++
							
						EndIf
						
					Next //nCU2
					
					For nCU3 := 1 to Len( aGravaCU3 )
						
						If aGravaCU3[nCU3][1] == aGravaCRX[nCRX][1]
							oModel:GetModel( 'MODEL_CU3' ):LVALID := .T.
							
							If nCU3Add > 1
								oModel:GetModel( "MODEL_CU3" ):AddLine()
							EndIf
							
							//oModel:LoadValue( "MODEL_CU3", "CU3_CODIGO", aGravaCU3[nCU3][1] )
							oModel:LoadValue( "MODEL_CU3", "CU3_IDPROC", aGravaCU3[nCU3][2] )
							oModel:LoadValue( "MODEL_CU3", "CU3_NATRRA", aGravaCU3[nCU3][3] )
							oModel:LoadValue( "MODEL_CU3", "CU3_QTDMES", aGravaCU3[nCU3][4] )
							oModel:LoadValue( "MODEL_CU3", "CU3_VLRCUS", aGravaCU3[nCU3][5] )
							oModel:LoadValue( "MODEL_CU3", "CU3_VLRADV", aGravaCU3[nCU3][6] )
							
							For nCU4 := 1 to Len( aGravaCU4 )
								
								If aGravaCU4[nCU4][1] == aGravaCU3[nCU3][1] .And. aGravaCU4[nCU4][2] == aGravaCU3[nCU3][2]
									oModel:GetModel( 'MODEL_CU4' ):LVALID := .T.
									
									If nCU4Add > 1
										oModel:GetModel( "MODEL_CU4" ):AddLine()
									EndIf
									
									//oModel:LoadValue( "MODEL_CU4", "CU4_CODIGO" , aGravaCU4[nCU4][1] ) 
									//oModel:LoadValue( "MODEL_CU4", "CU4_IDPROC" , aGravaCU4[nCU4][2] )
									oModel:LoadValue( "MODEL_CU4", "CU4_IDADV " , aGravaCU4[nCU4][3] )
									oModel:LoadValue( "MODEL_CU4", "CU4_VLRADV" , aGravaCU4[nCU4][4] )
									
									nCU4Add++
									
								EndIf
								
							Next //nCU4
							
							nCU3Add++
							
						EndIf
						
					Next //nCU3
					
					For nCU5 := 1 to Len( aGravaCU5 )
						
						If aGravaCU5[nCU5][1] == aGravaCRX[nCRX][1]
							oModel:GetModel( 'MODEL_CU5' ):LVALID := .T.
							
							If nCU5Add > 1
								oModel:GetModel( "MODEL_CU5" ):AddLine()
							EndIf
							
							//oModel:LoadValue( "MODEL_CU5", "CU5_CODIGO", aGravaCU5[nCU5][1] )
							oModel:LoadValue( "MODEL_CU5", "CU5_IDPROC", aGravaCU5[nCU5][2] )
							oModel:LoadValue( "MODEL_CU5", "CU5_ORIREC", aGravaCU5[nCU5][3] )
							oModel:LoadValue( "MODEL_CU5", "CU5_VLRCUS", aGravaCU5[nCU5][4] )
							oModel:LoadValue( "MODEL_CU5", "CU5_VLRADV", aGravaCU5[nCU5][5] )
							oModel:LoadValue( "MODEL_CU5", "CU5_CNPJOR", aGravaCU5[nCU5][6] )
							
							
							For nCU6 := 1 to Len( aGravaCU6 )
								
								If aGravaCU6[nCU6][1] == aGravaCU5[nCU5][1] .And. aGravaCU6[nCU6][2] == aGravaCU5[nCU5][2]
									oModel:GetModel( 'MODEL_CU6' ):LVALID := .T.
									
									If nCU6Add > 1
										oModel:GetModel( "MODEL_CU6" ):AddLine()
									EndIf
									
									//oModel:LoadValue( "MODEL_CU6", "CU6_CODIGO", aGravaCU6[nCU6][1] )
									//oModel:LoadValue( "MODEL_CU6", "CU6_IDPROC", aGravaCU6[nCU6][2] )
									oModel:LoadValue( "MODEL_CU6", "CU6_IDADV" , aGravaCU6[nCU6][3] )
									oModel:LoadValue( "MODEL_CU6", "CU6_VLRADV", aGravaCU6[nCU6][4] )
									
									nCU6Add++
									
								EndIf
								
							Next //nCU6
							
							nCU5Add++
							
						EndIf
						
					Next //nCU5
					
					
				Next //nCRX
				
				
				For nCU7 := 1 to Len( aGravaCU7 )
					
					If nCU7 > 1
						oModel:GetModel( "MODEL_CU7" ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_CU7", "CU7_DTPGTO" , aGravaCU7[nCU7][1] )
					oModel:LoadValue( "MODEL_CU7", "CU7_VLRPGT" , aGravaCU7[nCU7][2] )
					oModel:LoadValue( "MODEL_CU7", "CU7_VLRIRR" , aGravaCU7[nCU7][3] )
					
				Next //nCU7
				
				
				For nCU8 := 1 to Len( aGravaCU8 )
					
					If nCU8 > 1
						oModel:GetModel( "MODEL_CU8" ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_CU8", "CU8_DTPGTO" , aGravaCU8[nCU8][1] )
					oModel:LoadValue( "MODEL_CU8", "CU8_IDTPRE" , aGravaCU8[nCU8][2] )
					oModel:LoadValue( "MODEL_CU8", "CU8_IDFTRI" , aGravaCU8[nCU8][3] )
					oModel:LoadValue( "MODEL_CU8", "CU8_VLRPGT" , aGravaCU8[nCU8][4] )
					oModel:LoadValue( "MODEL_CU8", "CU8_VLRIRR" , aGravaCU8[nCU8][5] )
					
				Next //nCU8
				
				For nCU9 := 1 to Len( aGravaCU9 )
					
					If nCU9 > 1
						oModel:GetModel( "MODEL_CU9" ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_CU9", "CU9_IDDEP"  , aGravaCU9[nCU9][1] )
					oModel:LoadValue( "MODEL_CU9", "CU9_TPDEP"  , aGravaCU9[nCU9][2] )
					oModel:LoadValue( "MODEL_CU9", "CU9_NOMDEP" , aGravaCU9[nCU9][3] )
					oModel:LoadValue( "MODEL_CU9", "CU9_DTNASC" , aGravaCU9[nCU9][4] )
					oModel:LoadValue( "MODEL_CU9", "CU9_CPFDEP" , aGravaCU9[nCU9][5] )
					oModel:LoadValue( "MODEL_CU9", "CU9_VLRPGT" , aGravaCU9[nCU9][6] )
					
				Next //nCU9
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao que sera gravada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVersao := xFunGetVer()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oModel:LoadValue( "MODEL_CRW", "CRW_VERSAO", cVersao )
				oModel:LoadValue( "MODEL_CRW", "CRW_VERANT", cVerAnt )
				oModel:LoadValue( "MODEL_CRW", "CRW_PROTPN", cProtocolo )
				oModel:LoadValue( "MODEL_CRW", "CRW_PROTUL", "" )
				
				If cEvento == "E"
					oModel:LoadValue( "MODEL_CRW", "CRW_EVENTO", "I" )
				Else
					oModel:LoadValue( "MODEL_CRW", "CRW_EVENTO", "A" )
				EndIf
				
				FwFormCommit( oModel )
				
			EndIf
		  
		Else
			cChvRegAnt := CRW->(CRW_ID + CRW_VERANT)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
			//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If CRW->CRW_EVENTO == "E"
				If nOperation == MODEL_OPERATION_DELETE
					If Aviso( "Registro Excluído", "O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?", {"Excuir", "Manter" }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
						cChvRegAnt := ""
					EndIf
				Else
					oModel:LoadValue( "MODEL_CRW", "CRW_EVENTO", "A" )
				EndIf
			EndIf
			
			If !Empty( cChvRegAnt )
				TAFAltStat( "CRW", " " )
				FwFormCommit( oModel )
				If nOperation == MODEL_OPERATION_DELETE
					If CRW->CRW_EVENTO == "A" .or. CRW->CRW_EVENTO == "E"
						TAFRastro( "CRW", 1, cChvRegAnt, .T. )
					EndIf
				EndIf
				
			EndIf
			
		EndIf
		
	EndIf
	
EndIf

End Transaction


Return ( .T. )



//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA285Rul

Regras para gravacao das informacoes do registro S-1300 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Denis R. de Oliveira
@since 24/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF285Rul()

Local aRull  := {}
Local cCabec := "/eSocial/evtPagtosDiversos"

aAdd( aRull, {"CRW_INDAPU", cCabec + "/ideEvento/indApuracao", "C", .F.} )
aAdd( aRull, {"CRW_PERAPU", cCabec + "/ideEvento/perApuracao", "C", .F.} )

aAdd( aRull, {"CRW_IDREND", FGetIdInt("codRendimento", "", cCabec + "/ideBeneficiario/codRendimento" ), "C",  .T.} )
aAdd( aRull, {"CRW_TPINSC", cCabec + "/ideBeneficiario/tpInscBeneficiario"   ,"C", .F.} )
aAdd( aRull, {"CRW_NRINSC", cCabec + "/ideBeneficiario/nrInscBeneficiario"   ,"C", .F.} )

aAdd( aRull, {"CRW_NOMEBE", cCabec + "/ideBeneficiario/dadosNaoResidente/dadosPessoais/nomeBeneficiario"    ,"C", .F.} )
aAdd( aRull, {"CRW_IDPAIS", FGetIdInt("paisResidencia", "", cCabec + "/ideBeneficiario/dadosNaoResidente/dadosEndereco/paisResidencia"), "C",  .T.} )
aAdd( aRull, {"CRW_LOGRAD", cCabec + "/ideBeneficiario/dadosNaoResidente/dadosEndereco/descLogradouro"    ,"C", .F.} )
aAdd( aRull, {"CRW_NUMERO", cCabec + "/ideBeneficiario/dadosNaoResidente/dadosEndereco/nrLogradouro"    ,"C", .F.} )
aAdd( aRull, {"CRW_COMPLE", cCabec + "/ideBeneficiario/dadosNaoResidente/dadosEndereco/complemento"    ,"C", .F.} )
aAdd( aRull, {"CRW_BAIRRO", cCabec + "/ideBeneficiario/dadosNaoResidente/dadosEndereco/bairro"    ,"C", .F.} )
aAdd( aRull, {"CRW_DCODMU", cCabec + "/ideBeneficiario/dadosNaoResidente/dadosEndereco/nomeCidade","C", .F.} )
aAdd( aRull, {"CRW_CEP"   , cCabec + "/ideBeneficiario/dadosNaoResidente/dadosEndereco/codPostal"    ,"C", .F.} )
aAdd( aRull, {"CRW_TPNIF" , cCabec + "/ideBeneficiario/dadosNaoResidente/dadosFiscais/indNIF"    ,"C", .F.} )
aAdd( aRull, {"CRW_NIF"   , cCabec + "/ideBeneficiario/dadosNaoResidente/dadosFiscais/nifBeneficiario"    ,"C", .F.} )
aAdd( aRull, {"CRW_RELFON", FGetIdInt("relFontePagadora", "", cCabec + "/ideBeneficiario/dadosNaoResidente/dadosFiscais/relFontePagadora"), "C",  .T.})
aAdd( aRull, {"CRW_DTLAUD", cCabec + "/ideBeneficiario/dadosMolestiaGrave/dtLaudo"    ,"D", .F.} )

aAdd( aRull, {"CRW_CNPJPS", cCabec + "/infoPlanoSaudeColetivo/cnpjOperadora", "C", .F.} )
aAdd( aRull, {"CRW_VLRTIT", cCabec + "/infoPlanoSaudeColetivo/vlrPagoTitular", "N", .F.} )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF285Grv

Funcao de gravacao para atender o registro S-1300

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

@author Denis R. de Oliveira
@since 24/01/2014
@version 1.0
/*/

//-------------------------------------------------------------------
Function TAF285Grv( cLayout, nOpc, cFilEv, oXML )

Local cCabec    	:= "/eSocial/evtPagtosDiversos"
Local cCmpsNoUpd 	:= "|CRW_FILIAL|CRW_ID|CRW_VERSAO|CRW_NOMEVE|CRW_VERANT|CRW_PROTUL|CRW_PROTPN|CRW_EVENTO|CRW_STATUS|CRW_ATIVO|"
Local cMensagem	:= ""
Local cInconMsg	:= ""
Local nlI        	:= 0
Local lRet       	:= .F.
Local aIncons    	:= {}
Local aRules     	:= {}
Local aChave     	:= {}
Local oModel     	:= Nil

Local nCRX := 0
Local nCRY := 0
Local nCRZ := 0
Local nCU2 := 0
Local nCU3 := 0
Local nCU4 := 0
Local nCU5 := 0
Local nCU6 := 0
Local nCU7 := 0
Local nCU8 := 0
Local nCU9 := 0

Local cCRXPath := ""
Local cCRYPath := ""
Local cCRZPath := ""
Local cCU2Path := ""
Local cCU3Path := ""
Local cCU4Path := ""
Local cCU5Path := ""

Local cCU8Path := ""
Local cCU9Path := ""

Local nJ     	 := 0

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados   	:= {}

Default cLayout  	:= ""
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cMensagem := STR0061 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)
	
Else
	oDados := oXML
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chave do registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aChave, {"C", "CRW_PERAPU" ,cCabec + "/ideEvento/indApuracao" , .F. } )
	aAdd( aChave, {"C", "CRW_INDAPU",cCabec + "/ideEvento/perApuracao", .F. } )
	aAdd( aChave, {"C", "CRW_IDREND",FGetIdInt("codRendimento", "", cCabec + "/ideBeneficiario/codRendimento" ), .T. } )
	aAdd( aChave, {"C", "CRW_TPINSC",cCabec + "/ideBeneficiario/tpInscBeneficiario", .F. } )
	aAdd( aChave, {"C", "CRW_NRINSC",cCabec + "/ideBeneficiario/nrInscBeneficiario", .F. } )
	
	Begin Transaction
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao para validar se a operacao desejada pode ser realizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FTafVldOpe( "CRW", 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA285", cCmpsNoUpd )
		
		//³Carrego array com os campos De/Para de gravacao das informacoes³
		aRules := TAF285Rul()
		
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		If nOpc <> 5
			oModel:LoadValue( "MODEL_CRW", "CRW_FILIAL", CRW->CRW_FILIAL )
			
			//³Rodo o aRules para gravar as informacoes³
			For nlI := 1 To Len( aRules )
				oModel:LoadValue( "MODEL_CRW", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
			Next
			
			//³INICIO CRX- <pagtoBPF>           ³
			nCRX := 1
			cCRXPath := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]"
			
			//Deleta as linhas existentes se for alteraca
			If nOpc == 4 .And. oDados:XPathHasNode( cCRXPath )
				For nCRX := 1 to oModel:GetModel( 'MODEL_CRX' ):Length()
					oModel:GetModel( 'MODEL_CRX' ):GoLine(nCRX)
					oModel:GetModel( 'MODEL_CRX' ):DeleteLine()
				Next nCRX
			EndIf
			
			//Alimenta o modelo CRX
			While oDados:XPathHasNode( cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]" )
				cCRXPath := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]"
				If nOpc == 4 .Or. nCRX > 1
					// Informa que a linha está válida para que seja incluída uma nova linha
					oModel:GetModel( "MODEL_CRX" ):LVALID := .T.
					
					// Inclui uma linha a cada volta do laço
					oModel:GetModel( "MODEL_CRX" ):AddLine()
				EndIf
				
				// Grava dados no model
				oModel:LoadValue( "MODEL_CRX", "CRX_DATA"  , FTafGetVal( cCRXPath + "/dtPagto", "D", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CRX", "CRX_EXISUS", FTafGetVal( cCRXPath + "/indSuspExigibilidade", "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CRX", "CRX_DECTER", FTafGetVal( cCRXPath + "/indDecTerceiro", "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CRX", "CRX_VLRRTR", FTafGetVal( cCRXPath + "/vlrRendTributavel", "N", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CRX", "CRX_VLRIRR", FTafGetVal( cCRXPath + "/vlrIRRF", "N", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CRX", "CRX_VLRCAC", FTafGetVal( cCRXPath + "/compJudicial/vlrCompAnoCalendario", "N", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CRX", "CRX_VLRCCA", FTafGetVal( cCRXPath + "/compJudicial/vlrcompAnosAnteriores", "N", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CRX", "CRX_VLRDJU", FTafGetVal( cCRXPath + "/depJudicial/vlrDepJudicial", "N", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CRX", "CRX_CODIGO", Strzero(nCRX,2))
				
				//³INICIO CRY- <detDeducao>         ³
				nCRY := 1
				cCRYPath := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/detDeducao[" + cValToChar(nCRY) + "]
				
				//Deleta as linhas existentes se for alteraca
				If nOpc == 4 .And. oDados:XPathHasNode( cCRYPath )
					For nCRY := 1 to oModel:GetModel( 'MODEL_CRY' ):Length()
						oModel:GetModel( 'MODEL_CRY' ):GoLine(nCRY)
						oModel:GetModel( 'MODEL_CRY' ):DeleteLine()
					Next nCRY
				EndIf
				
				//Alimenta o modelo CRY
				While oDados:XPathHasNode( cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/detDeducao[" + cValToChar(nCRY) + "]" )
					cCRYPath := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/detDeducao[" + cValToChar(nCRY) + "]
					If nOpc == 4 .Or. nCRY > 1
						// Informa que a linha está válida para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_CRY" ):LVALID := .T.
						
						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_CRY" ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_CRY", "CRY_TPDEDU", FTafGetVal( cCRYPath + "/indTpDeducao", "C", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_CRY", "CRY_VLRDED", FTafGetVal( cCRYPath + "/vlrDeducao", "N", .F., @aIncons, .F. ) )
	//				oModel:LoadValue( "MODEL_CRY", "CRY_CODIGO",Strzero(nCRX,2))
					nCRY ++
				
				EndDo
				
				//³INICIO CRZ - <rendIsento>        ³
				nCRZ := 1
				cCRZPath := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/detCompetencia[" + cValToChar(nCRZ) + "]"
				
				//Deleta as linhas existentes se for alteracao
				If nOpc == 4 .And. oDados:XPathHasNode( cCRZPath )
					For nCRZ := 1 to oModel:GetModel( 'MODEL_CRZ' ):Length()
						oModel:GetModel( 'MODEL_CRZ' ):GoLine(nCRZ)
						oModel:GetModel( 'MODEL_CRZ' ):DeleteLine()
					Next nCRZ
				EndIf
				
				//Alimenta o modelo CRZ
				While oDados:XPathHasNode( cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/detCompetencia[" + cValToChar(nCRZ) + "]" )
					cCRZPath := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/detCompetencia[" + cValToChar(nCRZ) + "]"
					If nOpc == 4 .Or. nCRZ > 1
						// Informa que a linha está válida para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_CRZ" ):LVALID := .T.
						
						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_CRZ" ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_CRZ", "CRZ_PERREF", FTafGetVal( cCRZPath + "/indPerReferencia", "C", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_CRZ", "CRZ_REFER" , FTafGetVal( cCRZPath + "/perRefPagto", "C", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_CRZ", "CRZ_RENTRI", FTafGetVal( cCRZPath + "/vlrRendTributavel", "N", .F., @aIncons, .F. ) )
				//	oModel:LoadValue( "MODEL_CRZ", "CRZ_CODIGO", Strzero(nCRX,2))
					nCRZ ++
				
				EndDo
				
				//³INICIO CU2- <rendIsento>         ³
				nCU2 := 1
				cCU2Path := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/rendIsento[" + cValToChar(nCU2) + "]
				
				//Deleta as linhas existentes se for alteraca
				If nOpc == 4 .And. oDados:XPathHasNode( cCU2Path )
					For nCU2 := 1 to oModel:GetModel( 'MODEL_CU2' ):Length()
						oModel:GetModel( 'MODEL_CU2' ):GoLine(nCU2)
						oModel:GetModel( 'MODEL_CU2' ):DeleteLine()
					Next nCU2
				EndIf
				
				//Alimenta o modelo CU2
				While oDados:XPathHasNode( cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/rendIsento[" + cValToChar(nCU2) + "]" )
					cCU2Path := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/rendIsento[" + cValToChar(nCU2) + "]
					If nOpc == 4 .Or. nCU2 > 1
						// Informa que a linha está válida para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_CU2" ):LVALID := .T.
						
						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_CU2" ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_CU2", "CU2_TPISEN", FTafGetVal( FGetIdInt("tpIsencao","", cCU2Path +"/tpIsencao"),"C",.T., @aIncons, .F.))   
					oModel:LoadValue( "MODEL_CU2", "CU2_VLRISE", FTafGetVal( cCU2Path + "/vlrIsento", "N", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_CU2", "CU2_REFER" , FTafGetVal( cCU2Path + "/detOutros/descRendimento", "C", .F., @aIncons, .F. ) )
				//	oModel:LoadValue( "MODEL_CU2", "CU2_CODIGO", Strzero(nCRX,2))	
					nCU2 ++
				
				EndDo
				
				//³INICIO CU3 - <infoRRA>³
				nCU3 := 1
				cCU3Path := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/infoRRA[" + cValToChar(nCU3) + "]"
				
				//Deleta as linhas existentes se for alteracao
				if nOpc == 4 .And. oDados:XPathHasNode( cCU3Path )
					For nCU3 := 1 to oModel:GetModel( 'MODEL_CU3' ):Length()
						oModel:GetModel( 'MODEL_CU3' ):GoLine(nCU3)
						oModel:GetModel( 'MODEL_CU3' ):DeleteLine()
					Next nCU3
				EndIf
				
				//Alimenta o modelo CU3
				While oDados:XPathHasNode( cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/infoRRA[" + cValToChar(nCU3) + "]" )
					cCU3Path := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/infoRRA[" + cValToChar(nCU3) + "]"
					If nOpc == 4 .Or. nCU3 > 1
						// Informa que a linha está válida para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_CU3" ):LVALID := .T.
						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_CU3" ):AddLine()
					EndIf
					
					nIdPrc1 := FGetIdInt("tpProcRRA","nrProcRRA", cCU3Path + "/tpProcRRA", cCU3Path + "/nrProcRRA",.T.)				
				   	oModel:LoadValue( "MODEL_CU3", "CU3_IDPROC", nIdPrc1)
					oModel:LoadValue( "MODEL_CU3", "CU3_NATRRA", FTafGetVal( cCU3Path + "/natRRA", "C", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_CU3", "CU3_QTDMES", FTafGetVal( cCU3Path + "/qtdMesesRRA", "N", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_CU3", "CU3_VLRCUS", FTafGetVal( cCU3Path + "/despProcJudicial/vlrDespCustas", "N", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_CU3", "CU3_VLRADV", FTafGetVal( cCU3Path + "/despProcJudicial/vlrDespAdvogados", "N", .F., @aIncons, .F. ) )
			//		oModel:LoadValue( "MODEL_CU3", "CU3_CODIGO", Strzero(nCRX,2))
					
					//³INICIO CU4 - <ideAdvogado>       ³
					nCU4 := 1
					cCU4Path := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/infoRRA[" + cValToChar(nCU3) + "]/despProcJudicial/ideAdvogado[" + cValToChar(nCU4) + "]"
					
					//Deleta as linhas existentes se for alteracao
					If nOpc == 4 .And. oDados:XPathHasNode( cCU4Path )
						For nCU4 := 1 to oModel:GetModel( 'MODEL_CU4' ):Length()
							oModel:GetModel( 'MODEL_CU4' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_CU4' ):DeleteLine()
						Next nCU4
					EndIf
					
					//Alimenta o modelo CU4
					While oDados:XPathHasNode( cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/infoRRA[" + cValToChar(nCU3) + "]/despProcJudicial/ideAdvogado[" + cValToChar(nCU4) + "]" )
						cCU4Path := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/infoRRA[" + cValToChar(nCU3) + "]/despProcJudicial/ideAdvogado[" + cValToChar(nCU4) + "]"
						If nOpc == 4 .Or. nCU4 > 1
							// Informa que a linha está válida para que seja incluída uma nova linha
							oModel:GetModel( "MODEL_CU4" ):LVALID := .T.
							
							// Inclui uma linha a cada volta do laço
							oModel:GetModel( "MODEL_CU4" ):AddLine()
						EndIf
						nIdAdv1 := FGetIdInt("tpInscAdvogado","nrInscAdvogado", cCU4Path + "/tpInscAdvogado", cCU4Path + "/nrInscAdvogado",.T.)	
						oModel:LoadValue( "MODEL_CU4", "CU4_IDADV" , nIdAdv1) 
						oModel:LoadValue( "MODEL_CU4", "CU4_VLRADV", FTafGetVal( cCU4Path + "/vlrAdvogado", "N", .F., @aIncons, .F. ) )
						oModel:LoadValue( "MODEL_CU4", "CU4_CODIGO", Strzero(nCRX,2))
				//		oModel:LoadValue( "MODEL_CU4", "CU4_IDPROC", nIdPrc1)
						nCU4 ++
					
					EndDo
				
				nCU3 ++
				
				EndDo
				
				//³INICIO CU5 - <infoProcJudicial>  ³
				nCU5 := 1
				cCU5Path := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/infoProcJudicial[" + cValToChar(nCU5) + "]"
				
				//Deleta as linhas existentes se for alteracao
				If nOpc == 4 .And. oDados:XPathHasNode( cCU5Path )
					For nCU5 := 1 to oModel:GetModel( 'MODEL_CU5' ):Length()
						oModel:GetModel( 'MODEL_CU5' ):GoLine(nCU5)
						oModel:GetModel( 'MODEL_CU5' ):DeleteLine()
					Next nCU5
				EndIf
				
				//Alimenta o modelo CU5
				While oDados:XPathHasNode( cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/infoProcJudicial[" + cValToChar(nCU5) + "]" )
					cCU5Path := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/infoProcJudicial[" + cValToChar(nCU5) + "]"
					If nOpc == 4 .Or. nCU5 > 1
						// Informa que a linha está válida para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_CU5" ):LVALID := .T.
						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_CU5" ):AddLine()
					EndIf
					
					nIdPrc2 := FGetIdInt("","nrProcJud", "J", cCU5Path + "/nrProcJud",.T.)
					oModel:LoadValue( "MODEL_CU5", "CU5_IDPROC", nIdPrc2 )
					oModel:LoadValue( "MODEL_CU5", "CU5_ORIREC", FTafGetVal( cCU5Path + "/indOrigemRecursos", "C", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_CU5", "CU5_VLRCUS", FTafGetVal( cCU5Path + "/despProcJudicial/vlrDespCustas", "N", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_CU5", "CU5_VLRADV", FTafGetVal( cCU5Path + "/despProcJudicial/vlrDespAdvogados", "N", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_CU5", "CU5_CNPJOR", FTafGetVal( cCU5Path + "/origemRecursos/cnpjOrigemRecursos", "C", .F., @aIncons, .F. ) )
				//	oModel:LoadValue( "MODEL_CU5", "CU5_CODIGO", Strzero(nCRX,2))
					
					//³INICIO CU6 - <ideAdvogado>       ³
					nCU6 := 1
					cCU6Path := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/infoProcJudicial[" + cValToChar(nCU5) + "]/despProcJudicial/ideAdvogado[" + cValToChar(nCU6) + "]"
					
					//Deleta as linhas existentes se for alteracao
					If nOpc == 4 .And. oDados:XPathHasNode( cCU6Path )
						For nCU6 := 1 to oModel:GetModel( 'MODEL_CU6' ):Length()
							oModel:GetModel( 'MODEL_CU6' ):GoLine(nCU6)
							oModel:GetModel( 'MODEL_CU6' ):DeleteLine()
						Next nCU6
					EndIf
					
					//Alimenta o modelo CU6
					While oDados:XPathHasNode( cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/infoProcJudicial[" + cValToChar(nCU5) + "]/despProcJudicial/ideAdvogado[" + cValToChar(nCU6) + "]" )
						cCU6Path := cCabec  + "/infoPagto/pagtoResidente/pagtoBPF[" + cValToChar(nCRX) + "]/infoProcJudicial[" + cValToChar(nCU5) + "]/despProcJudicial/ideAdvogado[" + cValToChar(nCU6) + "]"
						If nOpc == 4 .Or. nCU6 > 1
							// Informa que a linha está válida para que seja incluída uma nova linha
							oModel:GetModel( "MODEL_CU6" ):LVALID := .T.
							
							// Inclui uma linha a cada volta do laço
							oModel:GetModel( "MODEL_CU6" ):AddLine()
						EndIf
						nIdAdv2 := FGetIdInt("tpInscAdvogado","nrInscAdvogado", cCU6Path + "/tpInscAdvogado", cCU6Path + "/nrInscAdvogado",.T.)	
						oModel:LoadValue( "MODEL_CU6", "CU6_IDADV" , nIdAdv2) 
						oModel:LoadValue( "MODEL_CU6", "CU6_VLRADV", FTafGetVal( cCU6Path + "/vlrAdvogado", "N", .F., @aIncons, .F. ) )
						oModel:LoadValue( "MODEL_CU6", "CU6_CODIGO", Strzero(nCRX,2))
					//	oModel:LoadValue( "MODEL_CU6", "CU6_IDPROC", nIdPrc2)
						nCU6 ++
					
					EndDo
					nCU5 ++
				
				EndDo
				nCRX ++
			
			EndDo
			
			//³INICIO CU7 - <pagtoBPJ>          ³
			nCU7 := 1
			cCU7Path := cCabec  + "/infoPagto/pagtoResidente/pagtoBPJ[" + cValToChar(nCU7) + "]"
			
			//Deleta as linhas existentes se for alteracao
			If nOpc == 4 .And. oDados:XPathHasNode( cCU7Path )
				For nCU7 := 1 to oModel:GetModel( 'MODEL_CU7' ):Length()
					oModel:GetModel( 'MODEL_CU7' ):GoLine(nCU7)
					oModel:GetModel( 'MODEL_CU7' ):DeleteLine()
				Next nCU7
			EndIf
			
			//Alimenta o modelo CU7
			While oDados:XPathHasNode( cCabec  + "/infoPagto/pagtoResidente/pagtoBPJ[" + cValToChar(nCU7) + "]" )
				cCU7Path := cCabec  + "/infoPagto/pagtoResidente/pagtoBPJ[" + cValToChar(nCU7) + "]"
				If nOpc == 4 .Or. nCU7 > 1
					// Informa que a linha está válida para que seja incluída uma nova linha
					oModel:GetModel( "MODEL_CU7" ):LVALID := .T.
					
					// Inclui uma linha a cada volta do laço
					oModel:GetModel( "MODEL_CU7" ):AddLine()
				EndIf
				
				oModel:LoadValue( "MODEL_CU7", "CU7_DTPGTO", FTafGetVal( cCU7Path + "/dtPagto", "D", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CU7", "CU7_VLRPGT", FTafGetVal( cCU7Path + "/vlrRendTributavel", "N", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CU7", "CU7_VLRIRR", FTafGetVal( cCU7Path + "/vlrIRRF", "N", .F., @aIncons, .F. ) )
				nCU7 ++
			
			EndDo
			
			//³INICIO CU8 - <pagtoNaoResidente> ³
			nCU8 := 1
			cCU8Path := cCabec  + "/infoPagto/pagtoNaoResidente[" + cValToChar(nCU8) + "]"
			
			//Deleta as linhas existentes se for alteracao
			If nOpc == 4 .And. oDados:XPathHasNode( cCU8Path )
				For nCU8 := 1 to oModel:GetModel( 'MODEL_CU8' ):Length()
					oModel:GetModel( 'MODEL_CU8' ):GoLine(nCU8)
					oModel:GetModel( 'MODEL_CU8' ):DeleteLine()
				Next nCU8
			EndIf
			
			//Alimenta o modelo CU8
			While oDados:XPathHasNode( cCabec  + "/infoPagto/pagtoNaoResidente[" + cValToChar(nCU8) + "]" )
				cCU8Path := cCabec  + "/infoPagto/pagtoNaoResidente[" + cValToChar(nCU8) + "]"
				If nOpc == 4 .Or. nCU8 > 1
					// Informa que a linha está válida para que seja incluída uma nova linha
					oModel:GetModel( "MODEL_CU8" ):LVALID := .T.
					
					// Inclui uma linha a cada volta do laço
					oModel:GetModel( "MODEL_CU8" ):AddLine()
				EndIf
				
				oModel:LoadValue( "MODEL_CU8", "CU8_DTPGTO", FTafGetVal( cCU8Path + "/dtPagto", "D", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CU8", "CU8_IDTPRE", FTafGetVal( FGetIdInt( "tpRendimento","",cCU8Path + "/tpRendimento"),"C",.T., @aIncons, .F.) )
				oModel:LoadValue( "MODEL_CU8", "CU8_IDFTRI", FTafGetVal( FGetIdInt( "formaTributacao","",cCU8Path + "/formaTributacao"), "C", .T., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CU8", "CU8_VLRPGT", FTafGetVal( cCU8Path + "/vlrPago", "N", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CU8", "CU8_VLRIRR", FTafGetVal( cCU8Path + "/vlrIRRF", "N", .F., @aIncons, .F. ) )
				nCU8 ++
				
			EndDo
			
			//³INICIO CU9 - <depPlano>          ³
			nCU9 := 1
			cCU9Path := cCabec  + "/infoPlanoSaudeColetivo/depPlano[" + cValToChar(nCU9) + "]"
			
			//Deleta as linhas existentes se for alteracao
			If nOpc == 4 .And. oDados:XPathHasNode( cCU9Path )
				For nCU9 := 1 to oModel:GetModel( 'MODEL_CU9' ):Length()
					oModel:GetModel( 'MODEL_CU9' ):GoLine(nCU9)
					oModel:GetModel( 'MODEL_CU9' ):DeleteLine()
				Next nCU9
			EndIf
			
			//Alimenta o modelo CU9
			While oDados:XPathHasNode( cCabec  + "/infoPlanoSaudeColetivo/depPlano[" + cValToChar(nCU9) + "]" ) 
				cCU9Path := cCabec  + "/infoPlanoSaudeColetivo/depPlano[" + cValToChar(nCU9) + "]"
				If nOpc == 4 .Or. nCU9> 1
					// Informa que a linha está válida para que seja incluída uma nova linha
					oModel:GetModel( "MODEL_CU9" ):LVALID := .T.
					
					// Inclui uma linha a cada volta do laço
					oModel:GetModel( "MODEL_CU9" ):AddLine()
				EndIf       
				oModel:LoadValue( "MODEL_CU9", "CU9_CPFDEP", FTafGetVal( cCU9Path + "/cpfDep", "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CU9", "CU9_DTNASC", FTafGetVal( cCU9Path + "/dtNasctoDep", "D", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CU9", "CU9_NOMDEP", FTafGetVal( cCU9Path + "/nomeDep", "C", .F., @aIncons, .F. ) )
				oModel:LoadValue( "MODEL_CU9", "CU9_TPDEP",  FGetIdInt("relDependencia","",cCU9Path + "/relDependencia"), "C", .T., @aIncons, .F. ) 
				oModel:LoadValue( "MODEL_CU9", "CU9_VLRPGT", FTafGetVal( cCU9Path + "/vlrPagoDep", "N", .F., @aIncons, .F. ) ) 
			  	oModel:LoadValue( "MODEL_CU9", "CU9_IDDEP",  Strzero(nCU9,6))
				nCU9 ++
			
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
	
	//³Zerando os arrays e os Objetos utilizados no processamento³
	aSize( aRules, 0 )
	aRules := Nil
	
	aSize( aChave, 0 )
	aChave := Nil
	
	oModel := Nil

EndIf

Return { lRet, aIncons }


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF285Xml

Funcao de geracao do XML para atender o registro S-1300.
Quando a rotina for chamada o registro deve estar posicionado.

@Param:
cAlias  - Alias da Tabela
nRecno  - Recno do Registro corrente
nOpc    - Operacao a ser realizada
lJob    - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-1300

@author Denis R. de Oliveira
@since 23/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------

Function TAF285Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    := ""
Local cReg    := "PagtosDiversos"
Local cLayout := "1300"
Local cIndApu  := ""
Local cPerApu  := ""  
Local cCodep  :=""

Default lJob  := .F.

cIndApu := CRW->CRW_INDAPU
cPerApu := CRW->CRW_PERAPU

cXml +=	"<ideBeneficiario>"
cXml +=    	xTafTag("codRendimento",Posicione("CUF",1, xFilial("CUF")+CRW->CRW_IDREND,"CUF_CODIGO"))
cXml +=		xTafTag("tpInscBeneficiario",CRW->CRW_TPINSC)
cXml +=		xTafTag("nrInscBeneficiario",CRW->CRW_NRINSC)
cXml +=   		"<dadosNaoResidente>"
cXml +=   			"<dadosPessoais>"
cXml +=      	  		xTafTag("nomeBeneficiario",CRW->CRW_NOMEBE)
cXml +=	   			"</dadosPessoais>"
cXml +=   	  		"<dadosEndereco>"
cXml +=      	  		xTafTag("paisResidencia",Posicione("C08",3,xFilial("C08")+CRW->CRW_IDPAIS,"C08_PAISSX"))
cXml +=      	 		xTafTag("descLogradouro", CRW->CRW_LOGRAD)
cXml +=      	  		xTafTag("nrLogradouro",CRW->CRW_NUMERO)
cXml +=      	  		xTafTag("complemento",CRW->CRW_COMPLE)
cXml +=      	 		xTafTag("bairro",CRW->CRW_BAIRRO)
cXml +=      			xTafTag("nomeCidade",SubStr(AllTrim(CRW->CRW_DCODMU),1,30))
cXml +=      			xTafTag("codPostal",CRW->CRW_CEP)
cXml +=	 			"</dadosEndereco>"
cXml +=   	 		"<dadosFiscais>"
cXml +=      	  		xTafTag("indNIF",CRW->CRW_TPNIF)
cXml +=      	   		xTafTag("nifBeneficiario",CRW->CRW_NIF)
cXml +=      			xTafTag("relFontePagadora",Posicione("CUB",1, xFilial("CUB")+CRW->CRW_RELFON,"CUB_CODIGO"))
cXml +=	  		"</dadosFiscais>"
cXml +=   		"</dadosNaoResidente>"
cXml +=   		"<dadosMolestiaGrave>"
cXml +=      	  	xTafTag("dtLaudo",CRW->CRW_DTLAUD)
cXml +=   		"</dadosMolestiaGrave>"
cXml += 	"</ideBeneficiario>"
cXml +=	"<infoPagto>"
cXml +=  		"<pagtoResidente>"

DBSelectArea("CRX")
DBSetOrder(1)
If CRX->(MsSeek(xFilial("CRX")+CRW->(CRW_ID + CRW_VERSAO) ) )
	While CRX->(!Eof()) .and. CRX->(CRX_FILIAL + CRX_ID + CRX_VERSAO) == xFilial("CRW") + CRW->(CRW_ID + CRW_VERSAO )
		cXml +=   			"<pagtoBPF>"
		cXml +=      	  		xTafTag("dtPagto",CRX->CRX_DATA)
		cXml +=      	  		xTafTag("indSuspExigibilidade",xFunTrcSN(CRX->CRX_EXISUS,1))
		cXml +=      	  		xTafTag("indDecTerceiro",xFunTrcSN(CRX->CRX_DECTER,1))
		cXml +=      	  		xTafTag("vlrRendTributavel",CRX->CRX_VLRRTR,PesqPict("CRX","CRX_VLRRTR"))
		cXml +=      	  		xTafTag("vlrIRRF",CRX->CRX_VLRIRR,PesqPict("CRX","CRX_VLRIRR"))
		If CRY->(MsSeek(xFilial("CRY")+CRX->(CRX_ID + CRX_VERSAO + CRX_CODIGO)))
			While CRY->(!Eof()) .and. CRY->(CRY_FILIAL + CRY_ID + CRY_VERSAO + CRY_CODIGO) == xFilial("CRX") + CRX->(CRX_ID + CRX_VERSAO + CRX_CODIGO)
				cXml +=   	  	  		"<detDeducao>"
				cXml +=      	  	  		xTafTag("indTpDeducao",CRY->CRY_TPDEDU)
				cXml +=      	 	  		xTafTag("vlrDeducao",CRY->CRY_VLRDED,PesqPict("CRY","CRY_VLRDED"))
				cXml +=	 	   			"</detDeducao>"
				CRY->(DBSkip())
			EndDo
		EndIf
		If CU2->(MsSeek(xFilial("CU2")+CRX->(CRX_ID +  CRX_VERSAO + CRX_CODIGO) ) )
			While CU2->(!Eof()) .and. CU2->(CU2_FILIAL + CU2_ID + CU2_VERSAO + CU2_CODIGO) == xFilial("CRX") + CRX->(CRX_ID + CRX_VERSAO + CRX_CODIGO)
				cXml +=   	 	   		"<rendIsento>"
				cXml +=      	   			xTafTag("tpIsencao",POSICIONE("CMY",1,xFilial("CMY")+CU2->CU2_TPISEN,"CMY_CODIGO"))
				cXml +=      	   			xTafTag("vlrIsento",CU2->CU2_VLRISE,PesqPict("CU2","CU2_VLRISE"))
				cXml +=   	 	 	   		"<detOutros>"
				cXml +=      			   		xTafTag("descRendimento",CU2->CU2_REFER)
				cXml +=	  	  	  			"</detOutros>"
				cXml +=	  	  			"</rendIsento>"
				CU2->(DBSkip())
			EndDo
		EndIf
		If CRZ->(MsSeek(xFilial("CRZ")+CRX->(CRX_ID + CRX_VERSAO + CRX_CODIGO) ) )
			While CRZ->(!Eof()) .and. CRZ->(CRZ_FILIAL + CRZ_ID + CRZ_VERSAO + CRZ_CODIGO) == xFilial("CRX") + CRX->(CRX_ID + CRX_VERSAO + CRX_CODIGO)
				cXml +=   	  	 		"<detCompetencia>"
				cXml +=      	  			xTafTag("indPerReferencia",CRZ->CRZ_PERREF)
				cXml +=      	 			xTafTag("perRefPagto",CRZ->CRZ_REFER)
				cXml +=      	 			xTafTag("vlrRendTributavel",CRZ->CRZ_RENTRI,PesqPict("CRZ","CRZ_RENTRI"))
				cXml +=	 	 			"</detCompetencia>"
				CRZ->(DBSkip())
			EndDo
		EndIf
		cXml +=   	  	 		"<compJudicial>"
		cXml +=      	  			xTafTag("vlrCompAnoCalendario",CRX->CRX_VLRCAC,PesqPict("CRX","CRX_VLRCAC"))
		cXml +=      	 			xTafTag("vlrcompAnosAnteriores",CRX->CRX_VLRCCA,PesqPict("CRX","CRX_VLRCCA"))
		cXml +=	 	 			"</compJudicial>"
		cXml +=   	   			"<depJudicial>"
		cXml +=      	  	 		xTafTag("vlrDepJudicial",CRX->CRX_VLRDJU)
		cXml +=	 				"</depJudicial>"
		If CU3->(MsSeek(xFilial("CU3")+CRX->(CRX_ID + CRX_VERSAO + CRX_CODIGO) ) )
			While CU3->(!Eof()) .and. CU3->(CU3_FILIAL + CU3_ID + CU3_VERSAO + CU3_CODIGO) ==  xFilial("CRX") + CRX->(CRX_ID + CRX_VERSAO + CRX_CODIGO)
				cXml +=   	 			"<infoRRA>"
				cXml +=      	  			xTafTag("tpProcRRA",Posicione( "C93", 1, xFilial("C93") + CU3->CU3_IDPROC, "C93_TPPROC" ) )
				cXml +=      	   			xTafTag("nrProcRRA",Posicione( "C93", 1, xFilial("C93") + CU3->CU3_IDPROC, "C93_NRPROC" ) )		
				cXml +=      	  			xTafTag("natRRA",CU3->CU3_NATRRA)
				cXml +=      	   	   		xTafTag("qtdMesesRRA",CU3->CU3_QTDMES)
				cXml +=   	 	 			"<despProcJudicial>"
				cXml +=      		   			xTafTag("vlrDespCustas",CU3->CU3_VLRCUS,PesqPict("CU3","CU3_VLRCUS"))
				cXml +=      		   			xTafTag("vlrDespAdvogados",CU3->CU3_VLRADV,PesqPict("CU3","CU3_VLRADV"))
				If CU4->(MsSeek(xFilial("CU4")+CU3->(CU3_ID + CU3_VERSAO + CU3_CODIGO + CU3_IDPROC) ) )
					While CU4->(!Eof()) .and. CU4->(CU4_FILIAL + CU4_ID + CU4_VERSAO + CU4_CODIGO + CU4_IDPROC) == xFilial("CU3")+CU3->(CU3_ID + CU3_VERSAO + CU3_CODIGO + CU3_IDPROC)
						cXml +=   	 	 		 		"<ideAdvogado>"
						cXml +=      		   	  			xTafTag("tpInscAdvogado",Posicione("CMW",1, xFilial("CMW")+CU4->CU4_IDADV ,"CMW_TPINSC"))
						cXml +=      		   	   			xTafTag("nrInscAdvogado",Posicione("CMW",1, xFilial("CMW")+CU4->CU4_IDADV ,"CMW_NRINSC"))
						cXml +=      		   	   			xTafTag("vlrAdvogado",CU4->CU4_VLRADV,PesqPict("CU4","CU4_VLRADV"))
						cXml +=	  	  	 	   			"</ideAdvogado>"
						CU4->(DBSkip())
					EndDo
				EndIf
				cXml +=	  	  	 			"</despProcJudicial>"
				cXml +=	  	  			"</infoRRA>"
				CU3->(DBSkip())
			EndDo
		EndIf
		If CU5->(MsSeek(xFilial("CU5")+CRX->(CRX_ID + CRX_VERSAO + CRX_CODIGO) ) )
			While CU5->(!Eof()) .and. CU5->(CU5_FILIAL + CU5_ID + CU5_VERSAO + CU5_CODIGO) == xFilial("CRX")+CRX->(CRX_ID + CRX_VERSAO + CRX_CODIGO)
				cXml +=   	 	  		"<infoProcJudicial>"
				cXml +=      	   			xTafTag("nrProcJud", Posicione( "C93", 1, xFilial("C93") + CU5->CU5_IDPROC, "C93_NRPROC" ) )
				cXml +=      	   			xTafTag("indOrigemRecursos",CU5->CU5_ORIREC)
				cXml +=   	 	 	 			"<despProcJudicial>"
				cXml +=      		  	 		xTafTag("vlrDespCustas",CU5->CU5_VLRCUS,PesqPict("CU5","CU5_VLRCUS"))
				cXml +=      		   			xTafTag("vlrDespAdvogados",CU5->CU5_VLRADV,PesqPict("CU5","CU5_VLRADV"))
				If CU6->(MsSeek(xFilial("CU6") + CU5->(CU5_ID + CU5_VERSAO + CU5_CODIGO + CU5_IDPROC) ) )
					While CU6->(!Eof()) .and. CU6->(CU6_FILIAL + CU6_ID + CU6_VERSAO + CU6_CODIGO + CU6_IDPROC) == xFilial("CU5") + CU5->(CU5_ID + CU5_VERSAO + CU5_CODIGO + CU5_IDPROC)
						cXml +=   	 	 				"<ideAdvogado>"
						cXml +=      		   	  			xTafTag("tpInscAdvogado",Posicione("CMW",1, xFilial("CMW")+CU6->CU6_IDADV ,"CMW_TPINSC"))
						cXml +=      		   	   			xTafTag("nrInscAdvogado",Posicione("CMW",1, xFilial("CMW")+CU6->CU6_IDADV ,"CMW_NRINSC"))
						cXml +=      		   	   			xTafTag("vlrAdvogado",CU6->CU6_VLRADV,PesqPict("CU6","CU6_VLRADV"))
						cXml +=	   	 	 			"</ideAdvogado>"
						CU6->(DBSkip())
					EndDo
				EndIf               
				cXml +=	  	  			"</despProcJudicial>"
				cXml +=   	 	 	 		"<origemRecursos>"
	   			cXml +=      		   			xTafTag("cnpjOrigemRecursos",CU5->CU5_CNPJOR)
				cXml +=	  	  	 			"</origemRecursos>"
				cXml +=	  	  		"</infoProcJudicial>"
				CU5->(DBSkip())
			EndDo
		EndIf
		
		cXml +=	   		"</pagtoBPF>"
		CRX->(DBSkip())
	EndDo
EndIf
If CU7->(MsSeek(xFilial("CU7") + CRW->(CRW_ID + CRW_VERSAO) ) )
	While CU7->(!Eof()) .and. CU7->(CU7_FILIAL + CU7_ID + CU7_VERSAO) == xFilial("CRW") + CRW->(CRW_ID + CRW_VERSAO)
		cXml +=   	   		"<pagtoBPJ>"
		cXml +=      	  		xTafTag("dtPagto",CU7->CU7_DTPGTO)
		cXml +=      	  		xTafTag("vlrRendTributavel",CU7->CU7_VLRPGT,PesqPict("CU7","CU7_VLRPGT"))
		cXml +=      	  		xTafTag("vlrIRRF",CU7->CU7_VLRIRR,PesqPict("CU7","CU7_VLRIRR"))
		cXml +=   	   		"</pagtoBPJ>"
		CU7->(DBSkip())
	EndDo
EndIf 
cXml +=	"	</pagtoResidente>"
If CU8->(MsSeek(xFilial("CU8") + CRW->(CRW_ID + CRW_VERSAO) ) )
	While CU8->(!Eof()) .and. CU8->(CU8_FILIAL + CU8_ID + CU8_VERSAO) == xFilial("CRW") + CRW->(CRW_ID + CRW_VERSAO)
		cXml +=   		"<pagtoNaoResidente>"
		cXml +=      	  		xTafTag("dtPagto",CU8->CU8_DTPGTO)
		cXml +=      	  		xTafTag("tpRendimento",Posicione("CUC",1,xFilial("CUC")+CU8->CU8_IDTPRE,"CUC_CODIGO"))
		cXml +=      	  		xTafTag("formaTributacao",Posicione("CUD",1,xFilial("CUD")+CU8->CU8_IDFTRI,"CUD_CODIGO"))
		cXml +=      	  		xTafTag("vlrPago",CU8->CU8_VLRPGT,PesqPict("CU8","CU8_VLRPGT"))
		cXml +=      	  		xTafTag("vlrIRRF",CU8->CU8_VLRIRR,PesqPict("CU8","CU8_VLRIRR"))
		cXml +=   		"</pagtoNaoResidente>"
		CU8->(DBSkip())
	EndDo
EndIf
cXml +=	"</infoPagto>"
cXml +=   	"<infoPlanoSaudeColetivo>"
cXml +=    	xTafTag("cnpjOperadora",CRW->CRW_CNPJPS)
cXml +=      	xTafTag("vlrPagoTitular",CRW->CRW_VLRTIT,PesqPict("CRW","CRW_VLRTIT"))
If CU9->(MsSeek(xFilial("CU9") + CRW->(CRW_ID + CRW_VERSAO) ) )
	While CU9->(!Eof()) .and. CU9->(CU9_FILIAL + CU9_ID + CU9_VERSAO) == xFilial("CRW") + CRW->(CRW_ID + CRW_VERSAO)
	   	cCodep:= Posicione("CMI",1, xFilial("CMI")+CU9->CU9_TPDEP,"CMI_CODIGO")
		cXml +=   		"<depPlano>"
		cXml +=      	  		xTafTag("cpfDep",CU9->CU9_CPFDEP)
		cXml +=      	  		xTafTag("dtNasctoDep",CU9->CU9_DTNASC)
		cXml +=      	  		xTafTag("nomeDep",CU9->CU9_NOMDEP)
		cXml +=      	  		xTafTag("relDependencia",cCodep) 
		cXml +=      	  		xTafTag("vlrPagoDep",CU9->CU9_VLRPGT,PesqPict("CU9","CU9_VLRPGT"))
		cXml +=   		"</depPlano>"  
		cCodep:=""
		CU9->(DBSkip())
	EndDo
EndIf
cXml +=   	"</infoPlanoSaudeColetivo>"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CRW",cLayout,cReg,{cIndApu,cPerApu})
                                                            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf 


Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF285Vld

Validacao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author Denis R. de Oliveira
@since 24/01/2014
@version 1.0

/*/
//------------------------------------------------------------------
Function TAF285Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro  := {}
Local cStatus   := ""
Local lValida   := .F.
Local cCodRend  := "" //Codigo do rendimento
Local aDadosUtil:= {}
Local cPeriodo  := "" //Período de apuração no formato a ser comparado com datas.
Local cCodTpIsen:= "" //Código do tipo de inseção
Local nRendTrib := 0  //Soma do valor de renda tributável referente ao detalhamento da competencia do pagamento.
Local cPeriodo  := Right(CRW->CRW_PERAPU,4)+Left(CRW->CRW_PERAPU,2)// Periodo de apuração
Local nVlAdvC3 := 0
Local nVlAdvC4 := 0
Local nVlAdvC5 := 0
Local nVlAdvC6 := 0

Default lJob   := .F.
Default nRecno := (cAlias)->(Recno())

lValida := ( CRW->CRW_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"CRW_ID", "000305", "CRW", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else
	//REGRA_EXISTE_INFO_EMPREGADOR
	//REGRA_PAGTO_VALIDA_PERIODO_APURACAO
	//REGRA_PAGTO_IND_RETIFICACAO  - não desenvolvido pois não temos ainda o número do recibo
	
	//************************************************************************************************************** ?
	// Validação de campos obrigatórios 																							 //
	//****************************************************************************************************************
	
	//Valida o indApuracao
	If Empty(CRW->CRW_INDAPU)
		aAdd(aLogErro,{"CRW_INDAPU","000010","CRW",nRecno}) //Campo Inconsistente ou Vazio
	Elseif !CRW->CRW_INDAPU $("1|2")
		aAdd(aLogErro,{"CRW_INDAPU","000006","CRW",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
	EndIf
	
	
	//Valida o perApuracao
	If Empty(CRW->CRW_PERAPU)
		AADD(aLogErro,{"CRW_PERAPU","000010","CRW", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If CRW->CRW_INDAPU == "1"
			If Left(CRW->CRW_PERAPU,2) < "01" .Or. Left(CRW->CRW_PERAPU,2) > "12" .Or. Len(AllTrim(CRW->CRW_PERAPU)) <> 6 //Formato MMAAAA
				AADD(aLogErro,{"CRW_PERAPU","000318","CRW", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		ElseIf CRW->CRW_INDAPU == "2"
			If Len(AllTrim(CRW->CRW_PERAPU)) <> 4 //Formato AAAA
				AADD(aLogErro,{"CRW_PERAPU","000318","CRW", nRecno }) //STR0318 - "Informar o mˆs/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
			EndIf
		EndIf
		
	EndIf
	
	//Valida o Código do Rendimento
	cCodRend:= Posicione("CUF",1,xFilial("CUF")+CRW->CRW_IDREND,"CUF_CODIGO")
	If Empty(CRW->CRW_IDREND)
		aAdd(aLogErro,{"CRW_IDREND","000010","CRW",nRecno}) //Campo Inconsistente ou Vazio
	Else
		
		//************************************************************************************************************* ?
		//Se o {codRendimento} for igual a [0561], o trabalhador identificado pelo cpf informado em                    //
		//nrInscBeneficiario deve existir no RET.                                                                      //
		//************************************************************************************************************* ?
		If cCodRend=="0561" .And. (CRW->CRW_TPINSC = '2')
			AADD(aDadosUtil,{AllTrim(CRW->CRW_NRINSC)})
			xVldRegra("C9V","REGRA_PAGTO_TRABALHADOR_EXISTENTE_RET",aLogErro, aDadosUtil, "CRW")
		Endif
		//********************************************************************************************************************************************* //
		//Campo pode estar vazio apenas se o tipo de rendimento é relativo a residente ou domiciliado no exterior (Grupo= 4)   //
		//********************************************************************************************************************************************* //
		cGrupoRend:= Posicione("CUE",1,xFilial("CUE") + CRW->CRW_IDREND,"CUE_CODIGO")
		If cGrupoRend<>"04" .And. Empty(CRW->CRW_NRINSC)
			aAdd(aLogErro,{"CRW_NRINSC","000010","CRW",nRecno}) //Campo Inconsistente ou Vazio
		Endif
		
	Endif
	
	//Valida o Tipo de Beneficiário:
	If Empty(CRW->CRW_TPINSC)
		aAdd(aLogErro,{"CRW_NRINS","000010","CRW",nRecno}) //Campo Inconsistente ou Vazio
	Elseif !CRW->CRW_TPINSC $("1|2")
		aAdd(aLogErro,{"CRW_TPINSC","000006","CRW",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
	EndIf
	
	//Valida o País
	If !Empty(CRW->CRW_IDPAIS)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := CRW->CRW_IDPAIS
		xValRegTab("C08",cChave,3,,@aLogErro, , { "CRW", "CRW_IDPAIS", nRecno })
	EndIf
	
	//Valida a NIF
	If Alltrim(CRW->CRW_TPNIF) == "1"
		If Empty(CRW->CRW_NIF)
			aAdd(aLogErro,{"CRW_NIF","000010","CRW",nRecno}) //Campo Inconsistente ou Vazio
		EndIf
	EndIf
	
	//Valida a Relação fonte pagadora
	If !Empty(CRW->CRW_RELFON)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := CRW->CRW_RELFON
		xValRegTab("CUB",cChave,1,,@aLogErro, , { "CRW", "CRW_RELFON", nRecno })
	EndIf
	
	//Valida a data atribuída pelo laudo da moléstia grave
	/*If !Empty(CRW->CRW_DTLAUD)
		If !Left(dtos(CRW->CRW_DTLAUD),6) <= cPeriodo
			aAdd(aLogErro,{"CRW_DTLAUD","000384","CRW",nRecno}) //A data do laudo deve ser anterior ou igual ao período de apuração ao qual se refere o arquivo.
		EndIf
	EndIf*/
	
	
	//************************************************************************************************************** ?
	// Posiciono na tabela referente a grid dos Pagto de Benf. Pessoa Física (CRX)					    //
	// Verifico se os campos obrigatórios estão preenchidos e faço as validações do e-social    //
	//************************************************************************************************************* ?
	("CRX")->(DbSetOrder(1))
	If (("CRX")->( MsSeek(xFilial("CRX") + CRW->CRW_ID + CRW->CRW_VERSAO)))
		While !(CRX->(EOF())) .And. (CRX->CRX_FILIAL + CRX->CRX_ID + CRX->CRX_VERSAO == xFilial("CRW") + CRW->(CRW_ID+CRW->CRW_VERSAO))
			
			//*******************************************************************************************************************//
			//Validação dos campos da Grid. (Pagto Ben. PessoaFísica)                                                            //
			//*******************************************************************************************************************//
			If Empty(CRX->CRX_DATA)
				aAdd(aLogErro,{"CRX_DATA","000009","CRW",nRecno}) //Campo Inconsistente ou Vazio
			ElseIf !Left(dtos(CRX->CRX_DATA ),6) == cPeriodo
				aAdd(aLogErro,{"CRX_DATA","000387","CRW",nRecno}) //A data de pagamento deve estar compreendida no período de apuração ao qual se refere o arquivo.
			Endif
			
			If !Empty(cCodRend)
				if CRX->CRX_EXISUS=='1' .And. !cCodRend $ ("0561|0588|3208|3223|3533|3540|3556|3579|3277|5204|5936|9385|1895|5928")
					aAdd(aLogErro,{"CRX_EXISUS","000388","CRW",nRecno}) //Campo pode ser igual a [Sim] apenas se 'Cod.Rend.' = [0561, 0588, 3208, 3223, 3533, 3540, 3556, 3579, 3277, 5204, 5936, 9385, 1895, 5928]
				Endif
				
				If CRX->CRX_DECTER=='1' .And. !cCodRend $ ("0561|0588|3533|3540|5565|5936|1895")
					aAdd(aLogErro,{"CRX_DECTER","000389","CRW",nRecno}) //Campo pode ser igual a [Sim] apenas se 'Cod.Rend.' = [0561,0588,3533,3540,5565,5936,1895]
				Endif
				
				If !Empty(CRX->CRX_VLRCAC) .And. !cCodRend $ ("0561,0588,3208,3277,5204,5936,9385")
					aAdd(aLogErro,{"CRX_VLRCAC","000399","CRW",nRecno})  //"O campo 'Vlr Ano Cal..' devera ser preenchido apenas se o 'Cod.Rend.' for igual a 0561,0588,3208,3277,5204,5936,9385]"
				Endif
				
				If !Empty(CRX->CRX_VLRCCA) .And. !cCodRend $ ("0561,0588,3208,3277,5204,5936,9385")
					aAdd(aLogErro,{"CRX_VLRCCA","000400","CRW",nRecno})  //"Vlr Ano Ant.' devera ser preenchido apenas se o 'Cod.Rend.' for igual a 0561,0588,3208,3277,5204,5936,9385]"
				Endif
				
			Endif
			
			//********************************************************************************************************************?
			// Valida o Detalhamento das Deduções - CRY                                                                          //
			//*********************************************************************************************************************
			
			If CRY->( MsSeek( xFilial("CRY") + CRY->( CRY_ID + CRY_VERSAO ) ) )
				
				While CRY->( !Eof() ) .and. CRY->( CRY_FILIAL + CRY_ID + CRY_VERSAO ) == xFilial("CRW") + CRW->( CRW_ID + CRW_VERSAO )
										
					//Valida o Indicativo do Tipo de Dedução
					If Empty(CRY->CRY_TPDEDU)
						aAdd(aLogErro,{"CRY_TPDEDU","000010","CRW",nRecno}) //Campo Inconsistente ou Vazio
					Elseif !CRY->CRY_TPDEDU $("1|2|3|4")
						aAdd(aLogErro,{"CRY_TPDEDU","000006","CRW",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
					EndIf
					
					CRY->( DBSkip() )
					
				EndDo
				
			EndIf
			
			//************************************************************************************************************** ?
			// Posiciono na tabela referente a grid Detalhamento Competencia (CRZ).							    //
			// Verifico se os campos obrigatórios estão preenchidos e faço as validações do e-social    //
			//************************************************************************************************************* ?
			CRZ->(dbSetOrder(1))
			If CRZ->( MsSeek(xFilial("CRZ") + CRX->(CRX_ID + CRX_VERSAO + CRX_CODIGO)))
			
				While  !CRZ->(Eof()) .And. CRX->(CRX_FILIAL + CRX_ID + CRX_VERSAO + CRX_CODIGO) == xFilial("CRZ") + CRZ->(CRZ_ID + CRZ_VERSAO + CRZ_CODIGO)
					If (CRZ->CRZ_PERREF=="1" .AND. CRX->CRX_DECTER=="S") .Or. (CRZ->CRZ_PERREF=="2" .AND. CRX->CRX_DECTER=="N")
						aAdd(aLogErro,{"CRZ_PERREF","000390","CRW",nRecno})  //"Deve ser igual a [S] se 'Ind. Dec Ter' = [N]. Deve ser igual a [N] se  'Ind. Dec Ter' = [S]."
					Endif
					
					If !(CRZ->CRZ_PERREF=='1' .And. Len(alltrim(CRZ->CRZ_REFER))==6 .Or. CRZ->CRZ_PERREF=='2' .And. Len(alltrim(CRZ->CRZ_REFER))==4)
						aAdd(aLogErro,{"CRZ_PERREF","000391","CRW",nRecno}) //"Formato período incorreto. Deve estar no formato MMAAAA se 'Per. Ref.' = [1], ou no formato AAAA se 'Per. Ref.' = [2] "
					Endif
				
					nRendTrib+=CRZ->CRZ_RENTRI //Soma o valor tributavél do registro de detalhamento do pgto.
				
					CRZ->(dbSkip())
					
				Enddo
				//*********************************************************************************************************************?
				// Valida se a soma dos Valores tributáveis nos registros de "Detalhamento de Pagto  é igual  ao                      //
				//	valor tributável do registro superior (Pgto Benf. Pessoa Fisica) 			  									  //
				//*********************************************************************************************************************?
				If !Round(nRendTrib,4)==Round(CRX->CRX_VLRRTR,4)
					aAdd(aLogErro,{"CRX_VLRRTR","000392","CRW",nRecno}) //"Soma dos  'Vlr Rend.' dos itens de detalhamento de competencia divergem do valor informado no campo 'Vlr Rend Tri' referente ao Pgto do Benf."
				EndIf
			EndIf
			
			CU2->(dbSetorder(1))
			If CU2->(MsSeek(xFilial("CU2")+CRX->CRX_ID + CRX->CRX_VERSAO + CRX->CRX_CODIGO))  //CU2_FILIAL+CU2_ID+CU2_VERSAO+CU2_CODIGO+CU2_TPISEN
				While !CU2->(Eof()) .And. xFilial("CRX")+CRX->(CRX_ID+CRX_VERSAO+CRX_CODIGO) == CU2->(CU2_FILIAL+CU2_ID+CU2_VERSAO+CU2_CODIGO)
				
					cCodTpIsen:= Posicione("CMY",1,xFilial ("CMY") + CU2->CU2_TPISEN,"CMY_CODIGO")
				
					If cCodTpIsen="8" .And. !cCodRend $ ("0561,1889,5936,1895,5928,5936")
						aAdd(aLogErro,{"CU2_TPISEN","000393","CRW",nRecno}) //O 'Id. Tp Isen.' somente pode ser utilizado se 'Cod.Rend.' for igual a [0561,1889,5936,1895,5928,5936]
					ElseIf cCodTpIsen="11" .And. !cCodRend $ ("3540|3556|3579")
						aAdd(aLogErro,{"CU2_TPISEN","000394","CRW",nRecno}) //O 'Id. Tp Isen.'  somente pode ser utilizado se 'Cod.Rend.' for igual a [3540, 3556, 3579]
					ElseIf cCodTpIsen="6" .And. !cCodRend $ ("0473|0561")
						aAdd(aLogErro,{"CU2_TPISEN","000395","CRW",nRecno}) //O 'Id. Tp Isen.' escolhido somente pode ser utilizado se 'Cod.Rend.' for igual a [0473, 0561]
					ElseIf cCodTpIsen="5" .And. !cCodRend $ ("0561|0588|3533")
						aAdd(aLogErro,{"CU2_TPISEN","000396","CRW",nRecno}) //O 'Id. Tp Isen.' escolhido somente pode ser utilizado se 'Cod.Rend.' for igual a [0561, 0588, 3533]
					/* somente pode ser utilizado por empresa hablitada ao gozo de benefícios fiscais referentes à realização da Copa Conf. 2013 e Copa Mundo 2014.
					ElseIf cCodTpIsen="9" .And. !cCodRend $ ("0561|0588|3533")
					aAdd(aLogErro,{"CRX_EXISUS","000010","CRX",nRecno}) //Campo Inconsistente ou Vazio */
					ElseIf  cCodRend $("0561|0588") .And.  !cCodTpIsen $ ("01|02|03|04|07|10")
						aAdd(aLogErro,{"CU2_TPISEN","000398","CRW",nRecno}) //O 'Id. Tp Isen.' somente pode ser utilizado se 'Cod.Rend.' for igual a [0561, 0588]
					Endif
				
				
					CU2->(dbSkip())
				
				EndDo
			EndIf
			
			//*********************************************************************************************************************?
			// Informações Complementares - Rendimentos Recebidos Acumuladamente - CU3                                            //
			//*********************************************************************************************************************?
			CU3->(dbSetorder(1))
			If CU3->(MsSeek(xFilial("CU3")+CRX->(CRX_ID + CRX->CRX_VERSAO + CRX->CRX_CODIGO)))
				While !CU3->(Eof()) .And. xFilial("CRX")+CRX->(CRX_ID+CRX_VERSAO+CRX_CODIGO) == CU3->(CU3_FILIAL+CU3_ID+CU3_VERSAO+CU3_CODIGO)				
					
					nVlAdvC3:= CU3->CU3_VLRADV
					
					//*********************************************************************************************************************?
					// Identificação do Advogado - CU4                                            //
					//*********************************************************************************************************************?
					CU4-> (dbSetorder(1))
					If CU4->(MsSeek(xFilial("CU4")+CU3->(CU3_ID+CU3_VERSAO+CU3_CODIGO+CU3_IDPROC)))
						While !CU4->(Eof()) .And. xFilial("CU3")+CU3->(CU3_ID+CU3_VERSAO+CU3_CODIGO+CU3_IDPROC) == CU4->(CU4_FILIAL+CU4_ID+CU4_VERSAO+CU4_CODIGO+CU4_IDPROC)
							
							//Valida o Valor da despesa com o advogado
							If !(CU4->CU4_VLRADV > 0) .Or. Empty(CU4->CU4_VLRADV)
								AADD(aLogErro,{"CU4_VLRADV","000520","CU4", nRecno }) //STR0520 - "O valor informado no campo deve ser maior que “0” (zero)."
							EndIF
							
							nVlAdvC4 += CU4->CU4_VLRADV
							
							CU4->(dbSkip())
							
						EndDo
					EndIf
					If !(nVlAdvC3 == nVlAdvC4)
						
						AADD(aLogErro,{"CU3_VLRADV","000420","CRW", nRecno }) //STR0420 - "O valor informado no campo deve corresponder a soma do {vlrAdvogado} informado nos registros vinculados"
						
					EndIf
					
					CU3->(dbSkip())
					
				EndDo
			EndIf
			
			//*********************************************************************************************************************?
			// Informações Complementares - Demais rendimentos decorrentes de Decisão Judicial - CU5                              //
			//*********************************************************************************************************************?
			CU5->(dbSetorder(1))
			If CU5->(MsSeek(xFilial("CU5")+CRX->(CRX_ID + CRX->CRX_VERSAO + CRX->CRX_CODIGO)))
				While !CU5->(Eof()) .And. xFilial("CRX")+CRX->(CRX_ID+CRX_VERSAO+CRX_CODIGO) == CU5->(CU5_FILIAL+CU5_ID+CU5_VERSAO+CU5_CODIGO)
									
					nVlAdvC5:= CU5->CU5_VLRADV
					
					//*********************************************************************************************************************?
					// Identificação do Advogado - CU6                                                                                    //
					//*********************************************************************************************************************?
					CU6-> (dbSetorder(1))
					If CU6->(MsSeek(xFilial("CU6")+CU5->(CU5_ID+CU5_VERSAO+CU5_CODIGO+CU5_IDPROC)))
						While !CU6->(Eof()) .And. xFilial("CU5")+CU5->(CU5_ID+CU5_VERSAO+CU5_CODIGO+CU5_IDPROC) == CU6->(CU6_FILIAL+CU6_ID+CU6_VERSAO+CU6_CODIGO+CU6_IDPROC)
							
							//Valida o Valor da despesa com o advogado
							If !(CU6->CU6_VLRADV > 0) .Or. Empty(CU6->CU6_VLRADV)
								AADD(aLogErro,{"CU6_VLRADV","000520","CU6", nRecno }) //STR0520 - "O valor informado no campo deve ser maior que “0” (zero)."
							EndIF
							
							nVlAdvC6 += CU6->CU6_VLRADV
							
							CU6->(dbSkip())
							
						EndDo
					EndIf
					If !(nVlAdvC5 == nVlAdvC6)					
						AADD(aLogErro,{"CU5_VLRADV","000420","CRW", nRecno }) //STR0420 - "O valor informado no campo deve corresponder a soma do {vlrAdvogado} informado nos registros vinculados"
					EndIf
					
					CU5->(dbSkip())
					
				EndDo			
			EndIf
			CRX->(DBSkip())
			
		EndDo
		
	EndIf
	
	//********************************************************************************************************************?
	// Valida o Pagamento à Beneficiário Pessoa Jurídica - Domiciliado no Brasil - CU7                                              //
	//*********************************************************************************************************************
	CU7->(DbSetOrder(1))
	If CU7->( MsSeek( xFilial("CU7") + CU7->( CU7_ID + CU7_VERSAO ) ) )
		
		While CU7->( !Eof() ) .and. CU7->( CU7_FILIAL + CU7_ID + CU7_VERSAO ) == xFilial("CRW") + CRW->( CRW_ID + CRW_VERSAO )
			
			//Valida a Data do Pagamento
			If !Empty(CU7->CU7_DTPGTO)
				If CRW->CRW_INDAPU == "1"
					If ! Left(DtoS(CU7->CU7_DTPGTO),6) == cPeriodo
						aAdd(aLogErro,{"CU7_DTPGTO","000387","CRW",nRecno}) //A data de pagamento deve ser anterior ou igual ao período de apuração ao qual se refere o arquivo.
					EndIf
				ElseIf CRW->CRW_INDAPU == "2"
					If ! Left(DtoS(CU7->CU7_DTPGTO),4) == cPeriodo
						aAdd(aLogErro,{"CU7_DTPGTO","000387","CRW",nRecno}) //A data de pagamento deve ser anterior ou igual ao período de apuração ao qual se refere o arquivo.
					EndIf
				EndIf
				
			EndIf
			CU7->( DBSkip() )
			
		EndDo
		
	EndIf
	
	//********************************************************************************************************************?
	// Valida o Pagamento a não residente ou domiciliado no exterior - CU8                                               //
	//*********************************************************************************************************************
	CU8->(DbSetOrder(1))
	If CU8->( MsSeek( xFilial("CU8") + CU8->( CU8_ID + CU8_VERSAO ) ) )
		
		While CU8->( !Eof() ) .and. CU8->( CU8_FILIAL + CU8_ID + CU8_VERSAO ) == xFilial("CRW") + CRW->( CRW_ID + CRW_VERSAO )
			
			//Valida a Data do Pagamento
			If !Empty(CU8->CU8_DTPGTO)
				If CRW->CRW_INDAPU == "1"
					If ! Left(DtoS(CU8->CU8_DTPGTO),6) == cPeriodo
						aAdd(aLogErro,{"CU8_DTPGTO","000387","CRW",nRecno}) //A data de pagamento deve ser anterior ou igual ao período de apuração ao qual se refere o arquivo.
					EndIf
				ElseIf CRW->CRW_INDAPU == "2"
					If ! Left(DtoS(CU8->CU8_DTPGTO),4) == cPeriodo
						aAdd(aLogErro,{"CU8_DTPGTO","000387","CRW",nRecno}) //A data de pagamento deve ser anterior ou igual ao período de apuração ao qual se refere o arquivo.
					EndIf
				EndIf
				
			EndIf
			
			//Valida o Tipo de Rendimento
			If !Empty(CU8->CU8_IDTPRE)
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := CU8->CU8_IDTPRE
				xValRegTab("CUC",cChave,1,,@aLogErro, , { "CRW", "CU8_IDTPRE", nRecno })
			EndIf
			
			//Valida a Forma de tributação
			If !Empty(CU8->CU8_IDFTRI)
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := CU8->CU8_IDFTRI
				xValRegTab("CUD",cChave,1,,@aLogErro, , { "CRW", "CU8_IDFTRI", nRecno })
			EndIf
			CU8->( DBSkip() )
			
		EndDo
		
	EndIf
	
	
	//********************************************************************************************************************?
	// Valida a Operadora e o Dependente do plano privado de assistência Saúde - CU9                                     //
	// É obrigatório informar um número de CPF válido caso o dependente seja  maior de dezoito anos.					 //
	//*********************************************************************************************************************
	
	If !Empty(CRW->CRW_CNPJPS)
		
		If Len(AllTrim(CRW->CRW_CNPJPS)) <> 14 
			aAdd(aLogErro,{"CRW_CNPJPS", "000005", "CRW", nRecno}) //STR0005 - Campo CPF Vazio ou Inválido
			
		EndIf
		
	EndIf
	
	If CU9->( MsSeek( xFilial("CU9") + CU9->( CU9_ID + CU9_VERSAO ) ) )
		
		While CU9->( !Eof() ) .and. CU9->( CU9_FILIAL + CU9_ID + CU9_VERSAO ) == xFilial("CRW") + CRW->( CRW_ID + CRW_VERSAO )
			
			nIdade := xFunAge( CU9->CU9_DTNASC )
			
			If nIdade >= 18
				
				If Empty(CU9->CU9_CPFDEP) .Or. Len(AllTrim(CU9->CU9_CPFDEP)) <> 11 
					aAdd(aLogErro,{"CU9_CPFDEP", "000005", "CRW", nRecno})	//STR0005 - Campo CPF Vazio ou Inválido
					
				EndIf
				
			EndIf
			
			CU9->( DBSkip() )
		EndDo
		
	EndIf
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	
	If RecLock("CRW",.F.)
		CRW->CRW_STATUS := cStatus
		CRW->(MsUnlock())
	EndIf
	
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)

