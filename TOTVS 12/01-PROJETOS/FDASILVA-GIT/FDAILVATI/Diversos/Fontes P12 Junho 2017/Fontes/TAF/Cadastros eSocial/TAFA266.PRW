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

Local oBrw as object

oBrw := FwMBrowse():New()

oBrw:SetDescription(STR0001) //"Desligamento"
oBrw:SetAlias("CMD")
oBrw:SetMenuDef("TAFA266")
oBrw:SetFilterDefault( "CMD_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos (1 = Ativo, 2 = Inativo)

TafLegend(2,"CMD",@oBrw)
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

Local aFuncao as array
Local aRotina as array

aFuncao := { { "" , "TAF266Xml" , "1" }, { "" , "TAF266Vld" , "2" }, { "" , "xFunHisAlt( 'CMD' , 'TAFA266' )", "3" },{ "" , "TAFXmlLote( 'CMD', 'S-2299' , 'evtDeslig' , 'TAF266Xml' )" , "5" } }
aRotina := {}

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

Local oStruCMD	as object
Local oStruT05	as object
Local oStruT06	as object
Local oStruT3G 	as object
Local oStruT3H	as object
Local oStruT15	as object
Local oStruT16	as object
Local oStruC9J	as object
Local oStruT5I	as object
Local oStruT5J	as object
Local oStruT5Q	as object
Local oStruT5S	as object
Local oModel   	as object

oStruCMD   := FwFormStruct(1,"CMD")
oStruT05   := FwFormStruct(1,"T05")
oStruT06   := FwFormStruct(1,"T06")
oStruT3G   := FwFormStruct(1,"T3G")
oStruT3H   := FwFormStruct(1,"T3H")
oStruT15   := FwFormStruct(1,"T15")
oStruT16   := FwFormStruct(1,"T16")
oStruC9J   := FwFormStruct(1,"C9J")
oStruT5I   := FwFormStruct(1,"T5I")
oStruT5J   := FwFormStruct(1,"T5J")
oStruT5Q   := FwFormStruct(1,"T5Q")
oStruT5S   := FwFormStruct(1,"T5S")

oModel   := MpFormModel():New("TAFA266",,,{|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCMD:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf


//*****************************************************************
//////////////////////////////Trabalhador/Desligamento
oModel:AddFields("MODEL_CMD",/*cOwner*/,oStruCMD)
//*****************************************************************

//*****************************************************************
/////////////////////////Verbas Rescisão Contratual
/////////////////Demonstrativos de Valores
oModel:AddGrid("MODEL_T06", "MODEL_CMD", oStruT06)
oModel:GetModel( "MODEL_T06" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T06" ):SetUniqueLine( { "T06_IDEDMD" } )
oModel:GetModel("MODEL_T06"):SetMaxLine(50) 
//*****************************************************************

//*****************************************************************
////////////Periódo Apuração
////////Estabelecimento/Lotação
oModel:AddGrid("MODEL_T3G", "MODEL_T06", oStruT3G)
oModel:GetModel("MODEL_T3G"):SetOptional( .T. )
oModel:GetModel("MODEL_T3G"):SetUniqueLine( { "T3G_ESTABE", "T3G_LOTTRB" } )
oModel:GetModel("MODEL_T3G"):SetMaxLine(24) 
//////Detalhamento Verbas Rescisórias
oModel:AddGrid("MODEL_T05", "MODEL_T3G", oStruT05)
oModel:GetModel("MODEL_T05"):SetOptional( .T. )
oModel:GetModel("MODEL_T05"):SetUniqueLine( { "T05_CODRUB" } )
oModel:GetModel("MODEL_T05"):SetMaxLine(200) 
//////Informações de Plano de Saude 
///Detalhamento das Operadoras
oModel:AddGrid("MODEL_T15", "MODEL_T3G", oStruT15)
oModel:GetModel("MODEL_T15" ):SetOptional( .T. )
oModel:GetModel("MODEL_T15" ):SetUniqueLine( { "T15_CNPJOP" } )
oModel:GetModel("MODEL_T15"):SetMaxLine(99) 
//Informações do Dependente
oModel:AddGrid("MODEL_T16", "MODEL_T15", oStruT16)
oModel:GetModel( "MODEL_T16"):SetOptional( .T. )
oModel:GetModel( "MODEL_T16"):SetUniqueLine( { "T16_SEQUEN", "T16_CPFDEP" } )
oModel:GetModel("MODEL_T16"):SetMaxLine(99) 
 //*****************************************************************
 
 //*****************************************************************
////////////"Períodos Anteriores"
////////Identificação ADC
oModel:AddGrid("MODEL_T5I", "MODEL_T06", oStruT5I)
oModel:GetModel("MODEL_T5I"):SetOptional( .T. )
oModel:GetModel("MODEL_T5I"):SetUniqueLine( { "T5I_DTACCO","T5I_TPACCO" } )
oModel:GetModel("MODEL_T5I"):SetMaxLine(8) 
//////Identificação do Período
oModel:AddGrid("MODEL_T5J", "MODEL_T5I", oStruT5J)
oModel:GetModel("MODEL_T5J"):SetOptional( .T. )
oModel:GetModel("MODEL_T5J"):SetUniqueLine( { "T5J_PERREF" } )
oModel:GetModel("MODEL_T5J"):SetMaxLine(180) 
////Estabelecimento/Lotação
oModel:AddGrid("MODEL_T5Q", "MODEL_T5J", oStruT5Q)
oModel:GetModel("MODEL_T5Q"):SetOptional( .T. )
oModel:GetModel("MODEL_T5Q"):SetUniqueLine( { "T5Q_ESTABE","T5Q_LOTTRB" } )
oModel:GetModel("MODEL_T5Q"):SetMaxLine(24) 
//////Detalhamento Verbas Rescisórias
oModel:AddGrid("MODEL_T5S", "MODEL_T5Q", oStruT5S)
oModel:GetModel("MODEL_T5S"):SetOptional( .T. )
oModel:GetModel("MODEL_T5S"):SetUniqueLine( { "T5S_CODRUB" } )
oModel:GetModel("MODEL_T5S"):SetMaxLine(200) 
//*****************************************************************

//*****************************************************************
/////////////////Informação Multiploas Vinculos

///////////Remuneração Outras Empresas 
oModel:AddGrid("MODEL_C9J", "MODEL_CMD", oStruC9J)
oModel:GetModel( "MODEL_C9J" ):SetOptional( .T. )
oModel:GetModel( "MODEL_C9J" ):SetUniqueLine( { "C9J_TPINSC","C9J_NRINSC"} )

oModel:GetModel("MODEL_C9J"):SetMaxLine(10) 
//*****************************************************************

//*****************************************************************
/////////////////Informações Processos Judiciais do Trabalhador
oModel:AddGrid("MODEL_T3H", "MODEL_CMD", oStruT3H)
oModel:GetModel("MODEL_T3H" ):SetOptional( .T. )
oModel:GetModel("MODEL_T3H" ):SetUniqueLine( { "T3H_TPTRIB" , "T3H_IDPROC" } )
oModel:GetModel("MODEL_T3H"):SetMaxLine(99) 
//*****************************************************************

oModel:SetRelation("MODEL_T06"	,{ {"T06_FILIAL","xFilial('T06')"}, {"T06_ID","CMD_ID"}, {"T06_VERSAO","CMD_VERSAO"} },T06->(IndexKey(1)) )

oModel:SetRelation("MODEL_T3G",{ {"T3G_FILIAL","xFilial('T3G')"}, {"T3G_ID","CMD_ID"}, {"T3G_VERSAO","CMD_VERSAO"}, {"T3G_RECPAG","T06_IDEDMD"} },T3G->(IndexKey(1)) )
oModel:SetRelation("MODEL_T05",{ {"T05_FILIAL","xFilial('T05')"}, {"T05_ID","CMD_ID"}, {"T05_VERSAO","CMD_VERSAO"}, {"T05_RECPAG","T06_IDEDMD"}, {"T05_ESTABE","T3G_ESTABE"},{"T05_LOTTRB","T3G_LOTTRB"} },T05->(IndexKey(1)) )
oModel:SetRelation("MODEL_T15",{ {"T15_FILIAL","xFilial('T15')"}, {"T15_ID","CMD_ID"}, {"T15_VERSAO","CMD_VERSAO"}, {"T15_RECIBO","T06_IDEDMD"}, {"T15_ESTABE","T3G_ESTABE"},{"T15_LOTACA","T3G_LOTTRB"} },T15->(IndexKey(1)) )

oModel:SetRelation("MODEL_T16",{ {"T16_FILIAL","xFilial('T16')"}, {"T16_ID","CMD_ID"}, {"T16_VERSAO","CMD_VERSAO"}, {"T16_RECIBO","T06_IDEDMD"}, {"T16_ESTABE","T3G_ESTABE"}, {"T16_LOTACA","T3G_LOTTRB"},{"T16_CNPJOP","T15_CNPJOP"} },T16->(IndexKey(1)) )
oModel:SetRelation("MODEL_T5I",{ {"T5I_FILIAL","xFilial('T5I')"}, {"T5I_ID","CMD_ID"}, {"T5I_VERSAO","CMD_VERSAO"}, {"T5I_IDEDMD","T06_IDEDMD"} },T5I->(IndexKey(1)) )
oModel:SetRelation("MODEL_T5J",{ {"T5J_FILIAL","xFilial('T5J')"}, {"T5J_ID","CMD_ID"}, {"T5J_VERSAO","CMD_VERSAO"}, {"T5J_IDEDMD","T06_IDEDMD"}, {"T5J_DTACCO","T5I_DTACCO"}, {"T5J_TPACCO","T5I_TPACCO"} },T5J->(IndexKey(1)) )

oModel:SetRelation("MODEL_T5Q",{ {"T5Q_FILIAL","xFilial('T5Q')"}, {"T5Q_ID","CMD_ID"}, {"T5Q_VERSAO","CMD_VERSAO"}, {"T5Q_IDEDMD","T06_IDEDMD"}, {"T5Q_DTACCO","T5I_DTACCO"}, {"T5Q_TPACCO","T5I_TPACCO"}, {"T5Q_PERREF","T5J_PERREF"} },T5Q->(IndexKey(1)) )
oModel:SetRelation("MODEL_T5S",{ {"T5S_FILIAL","xFilial('T5S')"}, {"T5S_ID","CMD_ID"}, {"T5S_VERSAO","CMD_VERSAO"}, {"T5S_IDEDMD","T06_IDEDMD"}, {"T5S_DTACCO","T5I_DTACCO"}, {"T5S_TPACCO","T5I_TPACCO"}, {"T5S_PERREF","T5J_PERREF"}, {"T5S_ESTABE","T5Q_ESTABE"},{"T5S_LOTTRB","T5Q_LOTTRB"} },T5S->(IndexKey(1)) )

oModel:SetRelation("MODEL_T3H",{ {"T3H_FILIAL","xFilial('T3H')"}, {"T3H_ID","CMD_ID"}, {"T3H_VERSAO","CMD_VERSAO"} },T3H->(IndexKey(1)) )

oModel:SetRelation("MODEL_C9J",{ {"C9J_FILIAL","xFilial('C9J')"}, {"C9J_ID","CMD_ID"}, {"C9J_VERSAO","CMD_VERSAO"} },C9J->(IndexKey(1)) )

oModel:GetModel("MODEL_CMD" ):SetPrimaryKey({"CMD_FUNC","CMD_MOTDES","CMD_DTDESL","CMD_INDPAG"})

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

Local oModel      as object
Local oStruCMD    as object
Local oStruCMDd   as object
Local oStruCMDp   as object
Local oStruCMDv   as object
Local oStruT05    as object
Local oStruT5S    as object
Local oStruT06    as object
Local oStruT3G    as object
Local oStruT5Q    as object
Local oStruT3H    as object
Local oStruT15    as object
Local oStruT16    as object
Local oStruC9J    as object
Local oStruT5I 	  as object
Local oStruT5J 	  as object
Local oView       as object
Local cCmpFil     as char
Local cCmpFilp    as char
Local cCmpFild	  as char
Local cCmpFils    as char
Local cCmpFilv    as char
Local cCmpFilq    as char
Local cCmpFilm 	  as char
Local aCmpGrp     as array
Local nI  		  as numeric

oModel      := FWLoadModel("TAFA266")
oStruCMD    := Nil
oStruCMDd   := Nil
oStruCMDp   := Nil
oStruCMDv   := Nil
oStruT05    := FWFormStruct(2,"T05")
oStruT5S    := FWFormStruct(2,"T5S")
oStruT06    := FWFormStruct(2,"T06")
oStruT3G    := FWFormStruct(2,"T3G")
oStruT5Q    := FWFormStruct(2,"T5Q")
oStruT3H    := FWFormStruct(2,"T3H")
oStruT15    := FWFormStruct(2,"T15")
oStruT16    := FWFormStruct(2,"T16")
oStruC9J    := FWFormStruct(2,"C9J")
oStruT5I	  := FwFormStruct(2,"T5I")
oStruT5J 	  := FwFormStruct(2,"T5J")
oView       := FWFormView():New()
cCmpFil     := ""
cCmpFilp    := ""
cCmpFild	  := ""
cCmpFils    := ""
cCmpFilv    := ""
cCmpFilq    := ""
cCmpFilm 	  := ""
aCmpGrp     := {}
nI  		  := 0

oView:SetModel(oModel)
oView:SetContinuousForm(.T.)

/*-----------------------------------------------------------------------------------
							Estrutura da View 
-------------------------------------------------------------------------------------*/

//----------------------------Desligamento
//Informações de Identificação do Trabalhador e do Vínculo
cCmpFil  := "CMD_ID|CMD_VERSAO|CMD_FUNC|CMD_DFUNC|"

//Informações Relativas ao Desligamento do Vínculo
cCmpFild := "CMD_MOTDES|CMD_DMOTDE|CMD_DTDESL|CMD_INDPAG|CMD_TERAPI|CMD_PENALI|CMD_PERALI|CMD_VLPALI|CMD_NRATES|CMD_NRPROC|CMD_INDCUM|CMD_OBSERV|"

//Sucessão do Vínculo Trabalhista
cCmpFils := "CMD_CNPJSU|"

//Informações sobre a 'Quarentena' Remunerada de Trabalhador Desligado
cCmpFilq := "CMD_DTQUA|"

cCmpFil := cCmpFil + cCmpFild + cCmpFils + cCmpFilq 
oStruCMD  := FwFormStruct(2,"CMD",{|x| AllTrim(x) + "|" $ cCmpFil } ) 	//Campos do folder Desligamento
//------------------------------

//----------------------------Verbas Rescisão Contratual
//Informações Vínculos
cCmpFilv := "CMD_INDMV|" 
oStruCMDv := FwFormStruct(2,"CMD",{|x| AllTrim(x) + "|" $ cCmpFilv } )  // Campos do folder Informação de Vínculos
//----------------------------

//----------------------------

//----------------------------Protocolo
cCmpFilp :=  "CMD_PROTUL|"
oStruCMDp := FWFormStruct(2,"CMD",{|x| AllTrim(x) + "|" $ cCmpFilp  } ) //Campo Protocolo - eSocial
//----------------------------

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/

oStruCMD:AddGroup("GRP_DESLIG_01", STR0023, "", 1 ) //"Informacoes Trabalhador"
oStruCMD:AddGroup("GRP_DESLIG_02", STR0007, "", 1 ) //"Informacoes Desligamento"
oStruCMD:AddGroup("GRP_DESLIG_03", STR0020, "", 1 ) //"Informações de Quarentena"
oStruCMD:AddGroup("GRP_DESLIG_04", STR0034, "", 1 ) //"Sucessão do Vínculo Trabalhista"


aCmpGrp := StrToKArr(cCmpFil,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCMD:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_DESLIG_01")
Next nI

aCmpGrp := StrToKArr(cCmpFild,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCMD:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_DESLIG_02")
Next nI

aCmpGrp := StrToKArr(cCmpFilq,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCMD:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_DESLIG_03")
Next nI

aCmpGrp := StrToKArr(cCmpFils,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCMD:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_DESLIG_04")
Next nI

/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/

//##########################Fields##########################
oView:AddField( 'VIEW_CMD' ,  oStruCMD,  'MODEL_CMD' )
oView:AddField( 'VIEW_CMDp',  oStruCMDp, 'MODEL_CMD' )
oView:AddField( 'VIEW_CMDv',  oStruCMDv, 'MODEL_CMD' )

//##########################Grids##########################
oView:AddGrid ( 'VIEW_T06' , oStruT06, 'MODEL_T06'  )
oView:AddGrid ( 'VIEW_C9J' , oStruC9J , 'MODEL_C9J' )
oView:EnableTitleView("VIEW_C9J", STR0031) //"Remuneração Outras Empresas" 
oView:AddGrid ( 'VIEW_T3H' , oStruT3H, 'MODEL_T3H'  )
oView:AddGrid ( 'VIEW_T3G' , oStruT3G, 'MODEL_T3G'  )
oView:AddGrid ( 'VIEW_T5Q' , oStruT5Q, 'MODEL_T5Q'  )
oView:EnableTitleView("VIEW_T5Q", STR0026) //"Estabelecimento/Lotação"  
oView:AddGrid ( 'VIEW_T05' , oStruT05, 'MODEL_T05'  )
oView:AddGrid ( 'VIEW_T15' , oStruT15, 'MODEL_T15'  )
oView:EnableTitleView("VIEW_T15", STR0040) //"Detalhamento das Operadoras" 
oView:AddGrid ( 'VIEW_T16' , oStruT16, 'MODEL_T16'  )
oView:AddIncrementField( 'VIEW_T16', 'T16_SEQUEN' ) 
oView:EnableTitleView("VIEW_T16", STR0033) //'Dependente do plano privado de saúde'  
oView:AddGrid ( 'VIEW_T5J' , oStruT5J, 'MODEL_T5J'  )
oView:EnableTitleView("VIEW_T5J", STR0042) //"Identificação do Período" 
oView:AddGrid ( 'VIEW_T5I' , oStruT5I, 'MODEL_T5I'  )
oView:EnableTitleView("VIEW_T5I", STR0041) //"Identificação ADC"  
oView:AddGrid ( 'VIEW_T5S' , oStruT5S, 'MODEL_T5S'  )
oView:EnableTitleView("VIEW_T5S", STR0027) //Detalhamento Verbas Rescisórias

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/

oView:CreateHorizontalBox( 'PAINEL_PRINCIPAL', 100 )          
oView:CreateFolder( 'FOLDER_PRINCIPAL', 'PAINEL_PRINCIPAL' )

//##########################Desligamento##########################

oView:AddSheet( 'FOLDER_PRINCIPAL', 'ABA01', STR0001 ) //"Desligamento"
oView:CreateHorizontalBox("PAINEL_VERBRESC",100,,,"FOLDER_PRINCIPAL","ABA01")
oView:CreateFolder("FOLDER_VERBRESC","PAINEL_VERBRESC")
//*****************************************************************
//////////////////////////////Trabalhador/Desligamento
oView:AddSheet("FOLDER_VERBRESC","ABA01","Informações") 
oView:CreateHorizontalBox( 'CMD',100,,, 'FOLDER_VERBRESC', 'ABA01' ) 
//*****************************************************************

/////////////////////////Verbas Rescisão Contratual
oView:AddSheet("FOLDER_VERBRESC","ABA02",STR0009) //"Verbas Rescisórias"    

oView:CreateHorizontalBox("GRIDS_VERBRESC",100,,,"FOLDER_VERBRESC","ABA02")
oView:CreateFolder("FOLDER_GRIDS","GRIDS_VERBRESC")

/////////////////Demonstrativos de Valores
oView:AddSheet("FOLDER_GRIDS","ABA01",STR0035) //Demonstrativos de Valores
oView:CreateHorizontalBox( 'T06', 15,,, 'FOLDER_GRIDS', 'ABA01' ) 

oView:CreateHorizontalBox( 'PAINEL_PERIODOS' , 85,,, 'FOLDER_GRIDS', 'ABA01' ) 
oView:CreateFolder("FOLDER_PERIODOS","PAINEL_PERIODOS")

//*****************************************************************
////////////Periódo Apuração
oView:AddSheet("FOLDER_PERIODOS","ABA01",STR0036) //"Periódo Apuração"

////////Estabelecimento/Lotação
oView:CreateHorizontalBox( 'PAINEL_ESTLOT', 100,,, 'FOLDER_PERIODOS', 'ABA01' ) 
oView:CreateFolder("FOLDER_ESTLOT","PAINEL_ESTLOT")
oView:AddSheet("FOLDER_ESTLOT","ABA01",STR0026) //"Estabelecimento/Lotação"
oView:CreateHorizontalBox( 'T3G', 35,,, 'FOLDER_ESTLOT', 'ABA01' ) 

oView:CreateHorizontalBox( 'GRIDS_ESTLOT', 65,,, 'FOLDER_ESTLOT', 'ABA01' ) 
oView:CreateFolder("FOLDER_GRIDS_ESTLOT","GRIDS_ESTLOT")

//////Detalhamento Verbas Rescisórias
oView:AddSheet("FOLDER_GRIDS_ESTLOT","ABA01",STR0027) //Detalhamento Verbas Rescisórias
oView:CreateHorizontalBox( 'T05', 100,,, 'FOLDER_GRIDS_ESTLOT', 'ABA01' ) 

//////Informações de Plano de Saude 
///Detalhamento das Operadoras
oView:AddSheet("FOLDER_GRIDS_ESTLOT","ABA02",STR0032) //Plano de Saude
oView:CreateHorizontalBox( 'T15', 50,,, 'FOLDER_GRIDS_ESTLOT', 'ABA02' ) 

//Informações do Dependente
oView:CreateHorizontalBox( 'T16', 50,,, 'FOLDER_GRIDS_ESTLOT', 'ABA02' ) 
 //*****************************************************************
 
 //*****************************************************************
////////////"Períodos Anteriores"
oView:AddSheet("FOLDER_PERIODOS","ABA02",STR0037) //"Periódo Apuração"

////////Identificação ADC
oView:CreateHorizontalBox( 'PAINEL_IDENTADC', 100,,, 'FOLDER_PERIODOS', 'ABA02' ) 
oView:CreateFolder("FOLDER_IDENTADC","PAINEL_IDENTADC")
oView:AddSheet("FOLDER_IDENTADC", "ABA01", STR0041) //"Identificação ADC"

oView:CreateHorizontalBox( 'T5I', 25,,, 'FOLDER_IDENTADC', 'ABA01' ) 

//////Identificação do Período
oView:CreateHorizontalBox( 'T5J', 25,,, 'FOLDER_IDENTADC', 'ABA01' ) 

////Estabelecimento/Lotação
oView:CreateHorizontalBox( 'T5Q', 25,,, 'FOLDER_IDENTADC', 'ABA01' ) 

//////Detalhamento Verbas Rescisórias
oView:CreateHorizontalBox( 'T5S', 25,,, 'FOLDER_IDENTADC', 'ABA01' ) 
//*****************************************************************

//*****************************************************************
/////////////////Informação Multiploas Vinculos
oView:AddSheet("FOLDER_GRIDS","ABA02",STR0030) //"Informação Multiploas Vinculos"
oView:CreateHorizontalBox( 'CMDv', 12,,, 'FOLDER_GRIDS', 'ABA02' ) 
oView:CreateHorizontalBox( 'C9J' , 88,,, 'FOLDER_GRIDS', 'ABA02' ) 
//*****************************************************************

//*****************************************************************
/////////////////Informações Processos Judiciais do Trabalhador
oView:AddSheet("FOLDER_GRIDS","ABA03",STR0025) //"Informações Processos Judiciais do Trabalhador"
oView:CreateHorizontalBox( 'T3H' , 100,,, 'FOLDER_GRIDS', 'ABA03' ) 
//*****************************************************************

//##########################Protocolo##########################
oView:AddSheet( 'FOLDER_PRINCIPAL', 'ABA02', STR0022 ) //"Protocolo
oView:CreateHorizontalBox( 'CMDp', 100,,, 'FOLDER_PRINCIPAL', 'ABA02' )
//*****************************************************************

///////////////////////////////////////////////////////////////////////////

oView:SetOwnerView("VIEW_CMD" 	,"CMD"  )
oView:SetOwnerView("VIEW_CMDp"	,"CMDp" )
oView:SetOwnerView("VIEW_CMDv"	,"CMDv" )
oView:SetOwnerView("VIEW_T06" 	,"T06"  )
oView:SetOwnerView("VIEW_C9J" 	,"C9J"  )
oView:SetOwnerView("VIEW_T3H" 	,"T3H"  )
oView:SetOwnerView("VIEW_T3G" 	,"T3G"  )
oView:SetOwnerView("VIEW_T05" 	,"T05"  )
oView:SetOwnerView("VIEW_T15" 	,"T15"	)
oView:SetOwnerView("VIEW_T16" 	,"T16"	)
oView:SetOwnerView("VIEW_T5I" 	,"T5I"  )
oView:SetOwnerView("VIEW_T5J" 	,"T5J"  )
oView:SetOwnerView("VIEW_T5Q"	,"T5Q"  )
oView:SetOwnerView("VIEW_T5S"	,"T5S"  )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCMD,"CMD")

	oStruT3H:RemoveField('T3H_IDSUSP')
	oStruC9J:RemoveField('C9J_NOMEVE')
	oStruT3H:RemoveField('T3H_NOMEVE')
	oStruT15:RemoveField('T15_NOMEVE')
	oStruT16:RemoveField('T16_NOMEVE')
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

Local cVerAnt    as char
Local cProtocolo as char
Local cVersao    as char
Local cChvRegAnt as char
Local cEvento	 as char

Local nOperation as numeric
Local nI         as numeric
Local nI6        as numeric
Local nIg        as numeric
Local nI5        as numeric
Local nIgAdd	 as numeric
Local nI5Add	 as numeric

Local aGravaCMD  as array
Local aGravaT05  as array
Local aGravaT5S  as array
Local aGravaT06  as array
Local aGravaT3G  as array
Local aGravaT5Q  as array
Local aGravaT15  as array
Local aGravaT16  as array
Local aGravaT3H  as array

Local oModelCMD  as object
Local oModelT05  as object
Local oModelT5S  as object
Local oModelT06  as object
Local oModelT3G  as object
Local oModelT5Q  as object
Local oModelT15  as object
Local oModelT16  as object
Local oModelT3H  as object

Local oStruCMD   as object
Local oStruT05   as object
Local oStruT5S   as object
Local oStruT06   as object
Local oStruT3G   as object
Local oStruT5Q   as object
Local oStruT3H   as object
Local oStruT15	 as object
Local oStruT16   as object
Local oStruC9J   as object
Local oStruT5I   as object
Local oStruT5J   as object

Local lRetorno	 as logical

cVerAnt    := ""
cProtocolo := ""
cVersao    := ""
cChvRegAnt := ""
cEvento	 := ""

nOperation := oModel:GetOperation()
nI         := 0
nI6        := 0
nIg        := 0
nI5        := 0
nIgAdd	 := 0
nI5Add	 := 0

aGravaCMD  := {}
aGravaT05  := {}
aGravaT5S  := {}
aGravaT06  := {}
aGravaT3G  := {}
aGravaT5Q  := {}
aGravaT15  := {}
aGravaT16  := {}
aGravaT3H  := {}

oModelCMD  := Nil
oModelT05  := Nil
oModelT5S  := Nil
oModelT06  := Nil
oModelT3G  := Nil
oModelT5Q  := Nil
oModelT15  := Nil
oModelT16  := Nil
oModelT3H  := Nil

oStruCMD   := FwFormStruct(1,"CMD")
oStruT05   := FwFormStruct(1,"T05")
oStruT5S   := FwFormStruct(1,"T5S")
oStruT06   := FwFormStruct(1,"T06")
oStruT3G   := FwFormStruct(1,"T3G")
oStruT5Q   := FwFormStruct(1,"T5Q")
oStruT3H   := FwFormStruct(1,"T3H")
oStruT15	 := FwFormStruct(1,"T15")
oStruT16   := FwFormStruct(1,"T16")
oStruC9J   := FwFormStruct(1,"C9J")
oStruT5I   := FwFormStruct(1,"T5I")
oStruT5J   := FwFormStruct(1,"T5J")

lRetorno	:= .T.

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
		
		oModelCMD := oModel:GetModel( "MODEL_CMD" )
		
		oModel:LoadValue( "MODEL_CMD", "CMD_VERSAO", xFunGetVer() )
		//oModel:LoadValue( "MODEL_T06", "T06_VERSAO", oModelCMD:getValue("CMD_VERSAO") )
		//oModel:LoadValue( "MODEL_T3G", "T3G_VERSAO", oModelCMD:getValue("CMD_VERSAO") )
		//oModel:LoadValue( "MODEL_T05", "T05_VERSAO", oModelCMD:getValue("CMD_VERSAO") )
		//oModel:LoadValue( "MODEL_T15", "T15_VERSAO", oModelCMD:getValue("CMD_VERSAO") )
		//oModel:LoadValue( "MODEL_T16", "T16_VERSAO", oModelCMD:getValue("CMD_VERSAO") )
		
		oModel:LoadValue( "MODEL_T15", "T15_NOMEVE","S2299")
		oModel:LoadValue( "MODEL_T16", "T16_NOMEVE","S2299")
		oModel:LoadValue( "MODEL_C9J", "C9J_NOMEVE","S2299")
		oModel:LoadValue( "MODEL_T3H", "T3H_NOMEVE","S2299")
		
		FwFormCommit( oModel )

	ElseIf nOperation == MODEL_OPERATION_UPDATE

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
		    If CMD->CMD_STATUS $ ( "4" )
	
					oModelCMD  := oModel:GetModel( "MODEL_CMD" 	)
					oModelT06  := oModel:GetModel( "MODEL_T06" 	)
					oModelT3G  := oModel:GetModel( "MODEL_T3G" 	)
					oModelT5Q  := oModel:GetModel( "MODEL_T5Q" 	)
					oModelT05  := oModel:GetModel( "MODEL_T05" 	)
					oModelT5S  := oModel:GetModel( "MODEL_T5S" 	)
					oModelT15  := oModel:GetModel( "MODEL_T15" 	)
					oModelT16  := oModel:GetModel( "MODEL_T16"	)
					oModelT3H  := oModel:GetModel( "MODEL_T3H"	)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt   	:= oModelCMD:GetValue( "CMD_VERSAO" )
					cProtocolo	:= oModelCMD:GetValue( "CMD_PROTUL" )
					cEvento		:= oModelCMD:GetValue( "CMD_EVENTO" )
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aGravaCMD 	:= TafCacheModel(.T.,oModel,"MODEL_CMD","CMD")
					aGravaT06	:= TafCacheModel(.F.,oModel,"MODEL_T06","T06")
					aGravaT3G	:= TafCacheModel(.F.,oModel,"MODEL_T3G","T3G")
					aGravaT5Q	:= TafCacheModel(.F.,oModel,"MODEL_T5Q","T5Q")
					aGravaT05	:= TafCacheModel(.F.,oModel,"MODEL_T05","T05")
					aGravaT5S	:= TafCacheModel(.F.,oModel,"MODEL_T5S","T5S")
					aGravaT15	:= TafCacheModel(.F.,oModel,"MODEL_T15","T15")
					aGravaT16	:= TafCacheModel(.F.,oModel,"MODEL_T16","T16")
					aGravaT3H	:= TafCacheModel(.F.,oModel,"MODEL_T3H","T3H")
					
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
					TafSetModel(.T.,oModel,"MODEL_CMD",.F.,aGravaCMD)
					TafSetModel(.F.,oModel,"MODEL_T06",.T.,aGravaT06)
					TafSetModel(.F.,oModel,"MODEL_T3G",.T.,aGravaT3G)
					TafSetModel(.F.,oModel,"MODEL_T5Q",.T.,aGravaT5Q)
					TafSetModel(.F.,oModel,"MODEL_T05",.T.,aGravaT05)
					TafSetModel(.F.,oModel,"MODEL_T5S",.T.,aGravaT5S)
		         	TafSetModel(.F.,oModel,"MODEL_T15",.T.,aGravaT15)
		        	TafSetModel(.F.,oModel,"MODEL_T16",.T.,aGravaT16)   
		        	TafSetModel(.F.,oModel,"MODEL_T3H",.T.,aGravaT3H)
		        	  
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
					
					oModel:LoadValue( "MODEL_T15", "T15_NOMEVE","S2299")
					oModel:LoadValue( "MODEL_T16", "T16_NOMEVE","S2299")
					oModel:LoadValue( "MODEL_C9J", "C9J_NOMEVE","S2299")
					oModel:LoadValue( "MODEL_T3H", "T3H_NOMEVE","S2299")
		
					If nOperation == MODEL_OPERATION_DELETE
						oModel:LoadValue( "MODEL_CMD", "CMD_EVENTO", "E" )
					Else
						If cEvento == "E"
							oModel:LoadValue( "MODEL_CMD", "CMD_EVENTO", "I" )
						Else
							oModel:LoadValue( "MODEL_CMD", "CMD_EVENTO", "A" )
						EndIf
					Endif
	
			ElseIf CMD->CMD_STATUS == ( "2" )
				TAFMsgVldOp( oModel, "2" )//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno := .F.
			Elseif CMD->CMD_STATUS == ( "6" )
				TAFMsgVldOp( oModel, "6" )//"Registro não pode ser alterado. Aguardando processo de transmissão do evento de Exclusão S-3000"
				lRetorno := .F.
			ElseIf CMD->CMD_STATUS == "7"
				TAFMsgVldOp( oModel, "7" )//"Registro não pode ser alterado, pois o evento de exclusão já se encontra na base do RET"
				lRetorno := .F.
			Endif
			
			If lRetorno
				FwFormCommit( oModel )
			Endif			
		EndIf 
	ElseIf nOperation == MODEL_OPERATION_DELETE 
	
		cChvRegAnt := CMD->(CMD_ID + CMD_VERANT)              
			If !Empty( cChvRegAnt ) 
				TAFAltStat( 'CMD', " " )
				FwFormCommit( oModel )				
				If nOperation == MODEL_OPERATION_DELETE
					If CMD->CMD_EVENTO == "A" .Or. CMD->CMD_EVENTO == "E"
						TAFRastro( 'CMD', 1, cChvRegAnt, .T. )
					EndIf
				EndIf
			Else
				oModel:DeActivate()
				oModel:SetOperation( 5 ) 	
				oModel:Activate()
				FwFormCommit( oModel )
			EndIf	
	EndIf    

End Transaction

Return ( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF266Rul

Regras para gravacao das informacoes do registro S-2299 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin
@since 29/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF266Rul(cInconMsg, nSeqErrGrv)

Local aRull as array
Local cCabec as char
Local cIdFunc as char
Local cIdMotDes as char
Local cIdLotTrb as char
Local cTagRecibo  as char

aRull := {}
cCabec := "/eSocial/evtDeslig/"
cIdFunc := ""
cIdMotDes := ""
cIdLotTrb := ""
cTagRecibo  := cCabec + "ideEvento/nrRecibo"

cIdMotDes := FGetIdInt( "mtvDeslig" , "", cCabec + "infoDeslig/mtvDeslig",,,,@cInconMsg, @nSeqErrGrv )

//Utiliza a tag recibo como chave

//Utiliza a tag recibo como chave
If oDados:XPathHasNode( cTagRecibo  )
	cIdFunc := FGetIdInt( "cpfTrab/Recibo", "matricula/Recibo", cCabec + "ideEvento/nrRecibo", cCabec + "ideEvento/nrRecibo",,,@cInconMsg, @nSeqErrGrv )
	cDtDeslig := Alltrim( oDados:XPathGetNodeValue( cTagRecibo ) )
	cDtDeslig := substr(cDtDeslig,42,8)
	cDtDeslig := Strtran(cDtDeslig,"-","")
EndIF
If EMPTY(cIdFunc) .or. EMPTY(cDtDeslig)
	cIdFunc := FGetIdInt( "cpfTrab"	, "matricula", cCabec +"/ideVinculo/cpfTrab", cCabec + "/ideVinculo/matricula",,,@cInconMsg, @nSeqErrGrv)
	cDtDeslig := Alltrim( oDados:XPathGetNodeValue( cCabec + "/infoDeslig/dtDeslig" ) )	
	cDtDeslig := Strtran(cDtDeslig,"-","")
	cDtDeslig := StoD(cDtDeslig)
Endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aRull, {"CMD_FUNC"  , cIdFunc                                                        , "C", .T.} )
	aAdd( aRull, {"CMD_MOTDES", cIdMotDes                                                      , "C", .T.} )
	aAdd( aRull, {"CMD_DTDESL", cDtDeslig													  			, "D", .T.} )
if oDados:XPathHasNode(cCabec + "infoDeslig/indPagtoAPI")
	aAdd( aRull, {"CMD_INDPAG", xFunTrcSN( TAFExisTag( cCabec + "infoDeslig/indPagtoAPI" ) ,2) , "C", .T.} )
EndIf
if oDados:XPathHasNode( cCabec + "infoDeslig/dtProjFimAPI")
	aAdd( aRull, {"CMD_TERAPI", cCabec + "infoDeslig/dtProjFimAPI"                             , "D", .F.} )
EndIF
if oDados:XPathHasNode(cCabec + "infoDeslig/pensAlim"  )
	aAdd( aRull, {"CMD_PENALI", cCabec + "infoDeslig/pensAlim"                              	, "C", .F.} )
EndIf
if oDados:XPathHasNode(cCabec + "infoDeslig/percAliment"  )
	aAdd( aRull, {"CMD_PERALI", cCabec + "infoDeslig/percAliment"                              , "N", .F.} )
EndIf
if oDados:XPathHasNode(cCabec + "infoDeslig/vrAlim"  )
	aAdd( aRull, {"CMD_VLPALI", cCabec + "infoDeslig/vrAlim"                              		, "N", .F.} )
EndIf
if oDados:XPathHasNode(cCabec + "infoDeslig/nrCertObito"  )
	aAdd( aRull, {"CMD_NRATES", cCabec + "infoDeslig/nrCertObito"                              , "C", .F.} )
Endif
if oDados:XPathHasNode(cCabec + "infoDeslig/nrProcTrab" )
	aAdd( aRull, {"CMD_NRPROC", cCabec + "infoDeslig/nrProcTrab"                               , "C", .F.} )
EndIf
if oDados:XPathHasNode(cCabec + "infoDeslig/indCumprParc" )
	aAdd( aRull, {"CMD_INDCUM", cCabec + "infoDeslig/indCumprParc"                               , "C", .F.} )
EndIf
if oDados:XPathHasNode(cCabec + "infoDeslig/observacao"  )
	aAdd( aRull, {"CMD_OBSERV", cCabec + "infoDeslig/observacao"                               , "M", .F.} )
EndIf
if oDados:XPathHasNode( cCabec + "infoDeslig/sucessaoVinc/cnpjSucessora"	)
	aAdd( aRull, {"CMD_CNPJSU", cCabec + "infoDeslig/sucessaoVinc/cnpjSucessora"			   		, "C", .F.} )
EndIF
if oDados:XPathHasNode( cCabec + "infoDeslig/quarentena/dtFimQuar" )
	aAdd( aRull, {"CMD_DTQUA" , cCabec + "infoDeslig/quarentena/dtFimQuar"                     , "D", .F.} )
Endif


Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF266Grv    

Funcao de gravacao para atender o registro S-2299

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

Local cCmpsNoUpd 	as char

Local nI         	as numeric
Local nJ         	as numeric
Local nT05       	as numeric
Local n3			as numeric
Local nT06       	as numeric
Local nT3G       	as numeric
Local nT3H       	as numeric
Local nT15		 	as numeric
Local nT16		 	as numeric
Local nC9J			as numeric
Local nSeqErrGrv 	as numeric

Local lRet        	as logical

Local aIncons     	as array
Local aRules      	as array
Local aChave      	as array
Local aCmpsCM7    	as array
Local aCmpsC9W    	as array

Local oModel      	as object

Local cCabec      	as char
Local cT05Path    	as char
Local cT06Path    	as char
Local cT3GPath    	as char
Local cT3HPath    	as char
Local cT15Path    	as char
Local cT16Path    	as char
Local cC9JPath    	as char
Local cIdFunc     	as char
Local cDtDeslig   	as char
Local cTagRecibo  	as char
Local cMensagem	  	as char
Local cEnter	  		as char
Local cInconMsg   	as char
Local cChave			as char
Local cIdProc			as char

Private lVldModel 	as logical
Private oDados    	as object

cCmpsNoUpd := "|CMD_FILIAL|CMD_ID|CMD_VERSAO|CMD_VERANT|CMD_PROTUL|CMD_PROTPN|CMD_EVENTO|CMD_STATUS|CMD_ATIVO|"

nI         	:= 0
nJ         	:= 0
nT05       	:= 0
n3				:= 0
nT06       	:= 0
nT3G       	:= 0
nT3H       	:= 0
nT15			:= 0
nT16			:= 0
nC9J			:= 0
nSeqErrGrv 	:= 0

lRet        	:= .F.

aIncons     := {}
aRules      := {}
aChave      := {}
aCmpsCM7    := {}
aCmpsC9W    := {}

oModel      := Nil

cCabec      := "/eSocial/evtDeslig/"
cT05Path    := ""
cT06Path    := ""
cT3GPath    := ""
cT3HPath    := ""
cT15Path    := ""
cT16Path    := ""
cC9JPath    := ""
cIdFunc     := ""
cDtDeslig   := ""
cChave      := ""
cTagRecibo  := cCabec + "ideEvento/nrRecibo"
cMensagem	  := ""
cEnter	  := Chr(13) + Chr(10)  
cInconMsg   := ""
cIdProc	 := ""

lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
oDados    := {}

Default cLayout   := ""
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil

	oDados := oXML
	
	//Utiliza a tag recibo como chave
	If oDados:XPathHasNode( cTagRecibo  )
		cIdFunc := FGetIdInt( "cpfTrab/Recibo", "matricula/Recibo", cCabec + "ideEvento/nrRecibo", cCabec + "ideEvento/nrRecibo" )
		cDtDeslig := Alltrim( oDados:XPathGetNodeValue( cTagRecibo ) )
		cDtDeslig := substr(cDtDeslig,42,8)
		cDtDeslig := Strtran(cDtDeslig,"-","")
	EndIF
	If EMPTY(cIdFunc) .or. EMPTY(cDtDeslig)
		cIdFunc := FGetIdInt( "cpfTrab"	, "matricula", cCabec +"/ideVinculo/cpfTrab", cCabec + "/ideVinculo/matricula")
		cDtDeslig := Alltrim( oDados:XPathGetNodeValue( cCabec + "/infoDeslig/dtDeslig" ) )
		cDtDeslig := Strtran(cDtDeslig,"-","")	
	Endif		
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chave do registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aChave, {"C", "CMD_FUNC"  ,cIdFunc                        , .T. } )
	aAdd( aChave, {"C", "CMD_DTDESL",cDtDeslig                      , .T. } )
	
	
	//Verifica se o evento ja existe na base
	("CMD")->( DbSetOrder( 2 ) )
	If ("CMD")->( MsSeek( xFilial("CMD") + cIdFunc + cDtDeslig+ '1' ) )
		nOpc := 4
	EndIf
	
	Begin Transaction
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para validar se a operacao desejada pode ser realizada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTafVldOpe( "CMD", 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA266", cCmpsNoUpd )
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrego array com os campos De/Para de gravacao das informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRules := TAF266Rul(@cInconMsg, @nSeqErrGrv)
	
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
					nT06 := 1
					cT06Path := cCabec + "infoDeslig/verbasResc/dmDev[" + AllTrim(Str(nT06)) + "]"
	
					If nOpc == 4 .and. oDados:XPathHasNode( cT06Path )
						For nJ := 1 to oModel:GetModel( "MODEL_T06" ):Length()
							oModel:GetModel( "MODEL_T06" ):GoLine(nJ)
							oModel:GetModel( "MODEL_T06" ):DeleteLine()
						Next nJ
					EndIf
					
					nT06 := 1
					While oDados:XPathHasNode(cT06Path)
	
						If nOpc == 4 .Or. nT06 > 1
							oModel:GetModel( "MODEL_T06" ):lValid:= .T.
							oModel:GetModel( "MODEL_T06" ):AddLine()
						EndIf
						
						if oDados:XPathHasNode(cT06Path + "/ideDmDev")
	 						oModel:LoadValue( "MODEL_T06", "T06_IDEDMD", FTafGetVal( cT06Path + "/ideDmDev", "C", .F., @aIncons, .F. ) )
	 					EndIF	
	 					nT3G := 1
						cT3GPath := cT06Path + "/infoPerApur/ideEstabLot[" + AllTrim(Str(nT3G)) + "]"
						
						If nOpc == 4 .and. oDados:XPathHasNode( cT3GPath )
							For nJ := 1 to oModel:GetModel( "MODEL_T3G" ):Length()
								oModel:GetModel( "MODEL_T3G" ):GoLine(nJ)
								oModel:GetModel( "MODEL_T3G" ):DeleteLine()
							Next nJ
						EndIf
	
	 					nT3G := 1					
						While oDados:XPathHasNode(cT3GPath)
							

							If nOpc == 4 .Or. nT3G > 1				
								oModel:GetModel( "MODEL_T3G" ):lValid:= .T.				
								oModel:GetModel( "MODEL_T3G" ):AddLine()
							EndIf		
							
							if oDados:XPathHasNode(cT3GPath + "/codLotacao")		
								oModel:LoadValue( "MODEL_T3G", "T3G_LOTTRB", FGetIdInt( "codLotacao", "", cT3GPath + "/codLotacao",,,,@cInconMsg, @nSeqErrGrv))
		 					EndIf
		 					if oDados:XPathHasNode(	cT3GPath + "/tpInsc" , cT3GPath + "/nrInsc" )
		 						oModel:LoadValue( "MODEL_T3G", "T3G_ESTABE", FGetIdInt( "tpInsc", "nrInsc", cT3GPath + "/tpInsc" , cT3GPath + "/nrInsc",,,@cInconMsg, @nSeqErrGrv) ) 
		 					ElseIf lTransmit
		 						oModel:LoadValue( "MODEL_T3G", "T3G_ESTABE", T3G->T3G_ESTABE ) 					
		 					EndIf
		 					if oDados:XPathHasNode(cT3GPath + "/infoAgNocivo/grauExp")
		 						oModel:LoadValue( "MODEL_T3G", "T3G_GRAUEX", FGetIdInt( "grauExp", "", cT3GPath + "/infoAgNocivo/grauExp",,,,@cInconMsg, @nSeqErrGrv))
		 					Endif
		 					if oDados:XPathHasNode(cT3GPath + "/infoSimples/indSimples")
		 						oModel:LoadValue( "MODEL_T3G", "T3G_INDCSU", FTafGetVal( cT3GPath + "/infoSimples/indSimples", "C", .F., @aIncons, .F. ) )
		 					EndIf
			
							nT05 := 1
							cT05Path := cT3GPath + "/detVerbas[" + AllTrim(Str(nT05)) + "]"
				
							If nOpc == 4 .and. oDados:XPathHasNode( cT05Path )
								For nJ := 1 to oModel:GetModel( "MODEL_T05" ):Length()
									oModel:GetModel( "MODEL_T05" ):GoLine(nJ)
									oModel:GetModel( "MODEL_T05" ):DeleteLine()
								Next nJ
							EndIf
								
							nT05 := 1
							While oDados:XPathHasNode(cT05Path)
				
								If nOpc == 4 .Or. nT05 > 1
									oModel:GetModel( "MODEL_T05" ):lValid:= .T.
									oModel:GetModel( "MODEL_T05" ):AddLine()
								EndIf
				
				 				if oDados:XPathHasNode(cT05Path + "/codRubr")
					 				oModel:LoadValue( "MODEL_T05", "T05_CODRUB", FGetIdInt( "codRubr", "", cT05Path + "/codRubr",,,,@cInconMsg, @nSeqErrGrv)) 
					 			EndIf
					 			if oDados:XPathHasNode(cT05Path + "/qtdRubr" )
					 				oModel:LoadValue( "MODEL_T05", "T05_QTDRUB", FTafGetVal( cT05Path + "/qtdRubr"                              , "N", .F., @aIncons, .F. ) )
					 			EndIf
					 			if oDados:XPathHasNode(cT05Path + "/fatorRubr" )
					 				oModel:LoadValue( "MODEL_T05", "T05_FATRUB", FTafGetVal( cT05Path + "/fatorRubr"                            , "N", .F., @aIncons, .F. ) )
					 			EndIf
					 			if oDados:XPathHasNode(cT05Path + "/vrUnit")
					 				oModel:LoadValue( "MODEL_T05", "T05_VLRUNI", FTafGetVal( cT05Path + "/vrUnit"                              	, "N", .F., @aIncons, .F. ) )
					 			EndIf
					 			if oDados:XPathHasNode(cT05Path + "/vrRubr"  )
					 				oModel:LoadValue( "MODEL_T05", "T05_VLRRUB", FTafGetVal( cT05Path + "/vrRubr"                               , "N", .F., @aIncons, .F. ) )
								EndIf
								nT05++
								cT05Path := cT3GPath + "/detVerbas[" + AllTrim(Str(nT05)) + "]"
							EndDo	
						
						
							nT15 := 1
							cT15Path := cT3GPath + "/infoSaudeColet/detOper[" + AllTrim(Str(nT15)) + "]"
								
							If nOpc == 4 .and. oDados:XPathHasNode( cT15Path )
								For nJ := 1 to oModel:GetModel( "MODEL_T15" ):Length()
									oModel:GetModel( "MODEL_T15" ):GoLine(nJ)
									oModel:GetModel( "MODEL_T15" ):DeleteLine()
								Next nJ
							EndIf
								
							nT15 := 1
							While oDados:XPathHasNode(cT15Path)
			
								If nOpc == 4 .Or. nT15 > 1
									oModel:GetModel( "MODEL_T15" ):lValid:= .T.
									oModel:GetModel( "MODEL_T15" ):AddLine()
								EndIf
									
								if oDados:XPathHasNode(cT15Path + "/cnpjOper")
									oModel:LoadValue( "MODEL_T15", "T15_CNPJOP", FTafGetVal( cT15Path + "/cnpjOper"  	, "C", .F., @aIncons, .F. ) )
								EndIf
										
								if oDados:XPathHasNode(cT15Path + "/regANS")
									oModel:LoadValue( "MODEL_T15", "T15_REGANS", FTafGetVal( cT15Path + "/regANS"  		, "C", .F., @aIncons, .F. ) )
								EndIf
										
								if oDados:XPathHasNode(cT15Path + "/vrPgTit")
									oModel:LoadValue( "MODEL_T15", "T15_VLPGTI", FTafGetVal( cT15Path + "/vrPgTit"  	, "N", .F., @aIncons, .F. ) )
								EndIf
								
								oModel:LoadValue( "MODEL_T15", "T15_NOMEVE","S2299")
										
								nT16 := 1
								cT16Path := cT15Path + "/detPlano[" + AllTrim(Str(nT16)) + "]"
										
								If nOpc == 4 .and. oDados:XPathHasNode( cT16Path )
									For nJ := 1 to oModel:GetModel( "MODEL_T16" ):Length()
										oModel:GetModel( "MODEL_T16" ):GoLine(nJ)
										oModel:GetModel( "MODEL_T16" ):DeleteLine()
									Next nJ
								EndIf
										
								nT16 := 1
								While oDados:XPathHasNode(cT16Path)
							
									If nOpc == 4 .Or. nT16 > 1
										oModel:GetModel( "MODEL_T16" ):lValid:= .T.
										oModel:GetModel( "MODEL_T16" ):AddLine()
									EndIf
										
									oModel:LoadValue( "MODEL_T16", "T16_SEQUEN", STRZERO(nT16,3) )
									
									if oDados:XPathHasNode(cT16Path + "/cpfDep")	
										oModel:LoadValue( "MODEL_T16", "T16_CPFDEP", FTafGetVal( cT16Path 	+ "/cpfDep" 	, "C", .F., @aIncons, .F. ) )
									EndIf
									if oDados:XPathHasNode(cT16Path + "/dtNascto")	
										oModel:LoadValue( "MODEL_T16", "T16_DTNDEP", FTafGetVal( cT16Path 	+ "/dtNascto" , "D", .F., @aIncons, .F. ) )
									EndIF
									if oDados:XPathHasNode(cT16Path + "/nmDep")
										oModel:LoadValue( "MODEL_T16", "T16_NOMDEP", FTafGetVal( cT16Path 	+ "/nmDep" 	, "C", .F., @aIncons, .F. ) )
									EndIF
									if oDados:XPathHasNode(cT16Path + "/vlrPgDep")	
										oModel:LoadValue( "MODEL_T16", "T16_VPGDEP", FTafGetVal( cT16Path 	+ "/vlrPgDep"	, "N", .F., @aIncons, .F. ) )
									EndIf
									oModel:LoadValue( "MODEL_T16", "T16_NOMEVE","S2299")
											
									nT16++
									cT16Path := cT15Path + "/detPlano[" + AllTrim(Str(nT16)) + "]"
								EndDo
									
								nT15++
								cT15Path := cT3GPath + "/infoSaudeColet/detOper[" + AllTrim(Str(nT15)) + "]"
							EndDo
									
							nT3G++
							cT3GPath := cT06Path + "/ideEstabLot[" + AllTrim(Str(nT3G)) + "]"
						EndDo
						
						nT5I := 1
						cT5IPath := cT06Path + "/infoPerAnt/ideADC[" + AllTrim(Str(nT5I)) + "]"
						
						If nOpc == 4 .and. oDados:XPathHasNode( cT5IPath )
							For nJ := 1 to oModel:GetModel( "MODEL_T5I" ):Length()
								oModel:GetModel( "MODEL_T5I" ):GoLine(nJ)
								oModel:GetModel( "MODEL_T5I" ):DeleteLine()
							Next nJ
						EndIf
						
						nT5I := 1				
						While oDados:XPathHasNode(cT5IPath)							
							
							If nOpc == 4 .Or. nT5I > 1		
								oModel:GetModel( "MODEL_T5I" ):lValid:= .T.						
								oModel:GetModel( "MODEL_T5I" ):AddLine()
							EndIf	
						
							if oDados:XPathHasNode(cT5IPath + "/dtAcConv")		
								oModel:LoadValue( "MODEL_T5I", "T5I_DTACCO", FTafGetVal( cT5IPath + "/dtAcConv", "D", .F., @aIncons, .F. ))
			 				EndIf
			 				if oDados:XPathHasNode(cT5IPath + "/tpAcConv")
			 					oModel:LoadValue( "MODEL_T5I", "T5I_TPACCO", changeAcConv(FTafGetVal( cT5IPath + "/tpAcConv", "C", .F., @aIncons, .F. ),2)) 
			 				EndIf
			 				if oDados:XPathHasNode(cT5IPath + "/dtEfAcConv")		
								oModel:LoadValue( "MODEL_T5I", "T5I_DTEFAC", FTafGetVal( cT5IPath + "/dtEfAcConv", "D", .F., @aIncons, .F. ))
			 				EndIf
							if oDados:XPathHasNode(cT5IPath + "/dsc")
			 					oModel:LoadValue( "MODEL_T5I", "T5I_DSC", FTafGetVal( cT5IPath + "/dsc", "C", .F., @aIncons, .F. )) 
			 				EndIf
			 				
		 				
			 				nT5J := 1
			 				cT5JPath := cT5IPath + "/idePeriodo[" + AllTrim(Str(nT5J)) + "]"						
							If nOpc == 4 .and. oDados:XPathHasNode( cT5JPath )
								For nJ := 1 to oModel:GetModel( "MODEL_T5J" ):Length()
									oModel:GetModel( "MODEL_T5J" ):GoLine(nJ)
									oModel:GetModel( "MODEL_T5J" ):DeleteLine()
								Next nJ

							EndIf
			 				
			 				nT5J := 1				
			 				While oDados:XPathHasNode(cT5JPath)	
			 				
			 					If nOpc == 4 .Or. nT5I > 1		
			 						oModel:GetModel( "MODEL_T5J" ):lValid:= .T.						
			 						oModel:GetModel( "MODEL_T5J" ):AddLine()
			 					EndIf	
			 					
			 					
			 					if oDados:XPathHasNode(cT5JPath + "/perRef")
			 						oModel:LoadValue( "MODEL_T5J", "T5J_PERREF", Strtran(FTafGetVal( cT5JPath + "/perRef" , "C", .F., @aIncons, .F. ),"-",""))		
			 					EndIf
			 					
			 					nT5Q := 1
			 					cT5QPath := cT5JPath + "/ideEstabLot[" + AllTrim(Str(nT5Q)) + "]"						
			 					If nOpc == 4 .and. oDados:XPathHasNode( cT5QPath )
			 						For nJ := 1 to oModel:GetModel( "MODEL_T5Q" ):Length()
			 							oModel:GetModel( "MODEL_T5Q" ):GoLine(nJ)
			 							oModel:GetModel( "MODEL_T5Q" ):DeleteLine()
			 						Next nJ
			 					EndIf
			 				
			 					nT5Q := 1				
			 					While oDados:XPathHasNode(cT5QPath)							
							
				 					If nOpc == 4 .Or. nT5Q > 1		
				 						oModel:GetModel( "MODEL_T5Q" ):lValid:= .T.						
				 						oModel:GetModel( "MODEL_T5Q" ):AddLine()
				 					EndIf	
									
								if oDados:XPathHasNode(cT5QPath + "/codLotacao")		
									oModel:LoadValue( "MODEL_T5Q", "T5Q_LOTTRB", FGetIdInt( "codLotacao", "", cT5QPath + "/codLotacao",,,,@cInconMsg, @nSeqErrGrv))
			 					EndIf
			 					if oDados:XPathHasNode(	cT5QPath + "/tpInsc" , cT5QPath + "/nrInsc" )
			 						oModel:LoadValue( "MODEL_T5Q", "T5Q_ESTABE", FGetIdInt( "tpInsc", "nrInsc", cT5QPath + "/tpInsc" , cT5QPath + "/nrInsc",,,@cInconMsg, @nSeqErrGrv) ) 
			 					ElseIf lTransmit
			 						oModel:LoadValue( "MODEL_T5Q", "T5Q_ESTABE", T5Q->T5Q_ESTABE ) 					
			 					EndIf
			 					if oDados:XPathHasNode(cT5QPath + "/infoAgNocivo/grauExp")
			 						oModel:LoadValue( "MODEL_T5Q", "T5Q_GRAUEX", FGetIdInt( "grauExp", "", cT5QPath + "/infoAgNocivo/grauExp",,,,@cInconMsg, @nSeqErrGrv))
			 					Endif
			 					if oDados:XPathHasNode(cT5QPath + "/infoSimples/indSimples")
			 						oModel:LoadValue( "MODEL_T5Q", "T5Q_INDCSU", FTafGetVal( cT5QPath + "/infoSimples/indSimples", "C", .F., @aIncons, .F. ) )
			 					EndIf


				 					nT5S := 1
									cT5SPath := cT5QPath + "/detVerbas[" + AllTrim(Str(nT5S)) + "]"

									If nOpc == 4 .and. oDados:XPathHasNode( cT5SPath )
										For nJ := 1 to oModel:GetModel( "MODEL_T5S" ):Length()
											oModel:GetModel( "MODEL_T5S" ):GoLine(nJ)
											oModel:GetModel( "MODEL_T5S" ):DeleteLine()
										Next nJ
									EndIf
								
									nT5S := 1									
									While oDados:XPathHasNode(cT5SPath)

										If nOpc == 4 .Or. nT5S > 1
											oModel:GetModel( "MODEL_T5S" ):lValid:= .T.
											oModel:GetModel( "MODEL_T5S" ):AddLine()
										EndIf

					 					if oDados:XPathHasNode(cT5SPath + "/codRubr")
						 					oModel:LoadValue( "MODEL_T5S", "T5S_CODRUB", FGetIdInt( "codRubr", "", cT5SPath + "/codRubr",,,,@cInconMsg, @nSeqErrGrv)) 
						 				EndIf
						 				if oDados:XPathHasNode(cT5SPath + "/qtdRubr" )
						 					oModel:LoadValue( "MODEL_T5S", "T5S_QTDRUB", FTafGetVal( cT5SPath + "/qtdRubr"                              , "N", .F., @aIncons, .F. ) )
						 				EndIf
						 				if oDados:XPathHasNode(cT5SPath + "/fatorRubr" )
						 					oModel:LoadValue( "MODEL_T5S", "T5S_FATRUB", FTafGetVal( cT5SPath + "/fatorRubr"                            , "N", .F., @aIncons, .F. ) )
						 				EndIf
						 				if oDados:XPathHasNode(cT5SPath + "/vrUnit")
						 					oModel:LoadValue( "MODEL_T5S", "T5S_VLRUNI", FTafGetVal( cT5SPath + "/vrUnit"                              	, "N", .F., @aIncons, .F. ) )
						 				EndIf
						 				if oDados:XPathHasNode(cT5SPath + "/vrRubr"  )
						 					oModel:LoadValue( "MODEL_T5S", "T5S_VLRRUB", FTafGetVal( cT5SPath + "/vrRubr"                               , "N", .F., @aIncons, .F. ) )
										EndIf
										
										nT5S++
										cT5SPath := cT5QPath + "/detVerbas[" + AllTrim(Str(nT5S)) + "]"
									EndDo	
			 						
			 						nT5Q++
			 						cT5QPath := cT5JPath + "/idePeriodo/ideEstabLot[" + AllTrim(Str(nT5Q)) + "]"			
				 				EndDo
				 				
				 				nT5J++
				 				cT5JPath := cT5IPath + "/idePeriodo[" + AllTrim(Str(nT5J)) + "]"
		 					EndDo
		 					
		 					nT5I++
							cT5IPath := cT06Path + "/infoPerAnt/ideADC[" + AllTrim(Str(nT5I)) + "]"
						EndDo
						
						nT06++
						cT06Path := cCabec + "infoDeslig/verbasResc/dmDev[" + AllTrim(Str(nT06)) + "]"
					EndDo
					
					nT3H := 1
					cT3HPath := cCabec + "infoDeslig/verbasResc/procJudTrab[" + AllTrim(Str(nT3H)) + "]"
	
					If nOpc == 4 .and. oDados:XPathHasNode( cT3HPath )
						For nJ := 1 to oModel:GetModel( "MODEL_T3H" ):Length()
							oModel:GetModel( "MODEL_T3H" ):GoLine(nJ)
							oModel:GetModel( "MODEL_T3H" ):DeleteLine()
						Next nJ
					EndIf
	
					nT3H := 1
					While oDados:XPathHasNode(cT3HPath)
	
						If nOpc == 4 .Or. nT3H > 1
							oModel:GetModel( "MODEL_T3H" ):lValid:= .T.
							oModel:GetModel( "MODEL_T3H" ):AddLine()
						EndIf
						if oDados:XPathHasNode(cT3HPath + "/tpTrib")
	 						oModel:LoadValue( "MODEL_T3H", "T3H_TPTRIB", FTafGetVal( cT3HPath + "/tpTrib"	 , "C", .F., @aIncons, .F. ) )
	 					EndIf
	 					
						If oDados:XPathHasNode(cT3HPath + "/nrProcJud")
							cIdProc := FGetIdInt( "nrProcJ", , cT3HPath + "/nrProcJud",,,,@cInconMsg, @nSeqErrGrv)
							oModel:LoadValue("MODEL_T3H", "T3H_IDPROC", cIdProc )												
						EndIf
						
						If !Empty(cIdProc)
							If oDados:XPathHasNode(cT3HPath + "/codSusp" )
								oModel:LoadValue("MODEL_T3H", "T3H_IDSUSP", FGetIdInt( "codSusp","",FTafGetVal( cT3HPath + "/codSusp", "C", .F., @aIncons, .F. ),cIdProc,.F.,,@cInconMsg, @nSeqErrGrv) )							
							EndIf
						EndIf
	 						 					
	 					oModel:LoadValue( "MODEL_T3H", "T3H_NOMEVE","S2299")
	 					
						nT3H++
						cT3HPath := cCabec + "infoDeslig/verbasResc/procJudTrab[" + AllTrim(Str(nT3H)) + "]"
					EndDo
					
					oModel:LoadValue("MODEL_CMD", "CMD_INDMV", FTafGetVal(cCabec + "infoDeslig/verbasResc/infoMV/indMV" , "C", .F., @aIncons, .F. ))
					
					nC9J := 1
					cC9JPath := cCabec + "infoDeslig/verbasResc/infoMV/remunOutrEmpr[" + AllTrim(Str(nC9J)) + "]"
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
		 				EndIf
								
						if oDados:XPathHasNode(cC9JPath + "/nrInsc")
							oModel:LoadValue( "MODEL_C9J", "C9J_NRINSC", FTafGetVal( cC9JPath + "/nrInsc"  ,"C", .F., @aIncons, .F. ) )			
		 				EndIf
	
						if oDados:XPathHasNode(cC9JPath + "/codCateg")
							oModel:LoadValue( "MODEL_C9J", "C9J_CODCAT",  FGetIdInt( "codCateg", "", cC9JPath + "/codCateg",,,,@cInconMsg, @nSeqErrGrv ) )					
		 				EndIf
									
						if oDados:XPathHasNode(cC9JPath + "/vlrRemunOE")
							oModel:LoadValue( "MODEL_C9J", "C9J_VLREMU", FTafGetVal( cC9JPath + "/vlrRemunOE","N", .F., @aIncons, .F. ) )		
		 				EndIf
								
						oModel:LoadValue( "MODEL_C9J", "C9J_NOMEVE", "S2299" )
						
						nC9J++
						cC9JPath := cCabec + "infoDeslig/verbasResc/infoMV/remunOutrEmpr[" + AllTrim(Str(nC9J)) + "]"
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

Funcao de geracao do XML para atender o registro S-2299
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2299

@author Felipe C. Seolin
@since 18/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF266Xml(cAlias,nRecno,nOpc,lJob)

Local cXml        	as char
Local cLayout     	as char
Local cReg    	  	as char
Local aAreaT3Gap    as array 
Local aAreaT3Gan    as array 
Local aAreaT05		as array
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
Local cPerRef			as char

cXml        	:= ""
cLayout     	:= "2299"
cReg    	  	:= "Deslig"
aAreaT3Gap    := "" 
aAreaT3Gan    := "" 
aAreaT05		:= ""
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
cPerRef		:= ""
Default lJob  := .F.

dBSelectArea("C9V")
C9V->(dBSetOrder(2))

dBSelectArea("T06")
T06->(dBSetOrder(1))

dBSelectArea("T3G")
T3G->(dBSetOrder(1)) //T3G_FILIAL+T3G_ID+T3G_VERSAO+T3G_RECPAG+T3G_PERREF

dBSelectArea("T05")
T05->( dBSetOrder( 1 ) )//T05_FILIAL+T05_ID+T05_VERSAO+T05_RECPAG+T05_TPINSC+T05_NRINSC+T05_LOTTRB+T05_TPPER  	

dBSelectArea("T15")
T15->( dBSetOrder( 1 ) ) //T15_FILIAL+T15_ID+T15_VERSAO+T15_RECIBO+T15_TPINSC+T15_NRINSC+T15_LOTACA+T15_CNPJOP                                                                             

dBSelectArea("T16")
T16->(dBSetOrder(1)) //T16_FILIAL+T16_ID+T16_VERSAO+T16_RECIBO+T16_TPINSC+T16_NRINSC+T16_LOTACA+T16_CNPJOP+T16_CPFDEP   				

dBSelectArea("T5I")
T5I->(dBSetOrder(1)) //T5I_FILIAL+T5I_ID+T5I_VERSAO+T5I_IDEDMD+DTOS(T5I_DTACCO)+T5I_TPACCO                                                                                             

dBSelectArea("T5J")
T5J->(dBSetOrder(1)) //T5J_FILIAL+T5J_ID+T5J_VERSAO+T5J_IDEDMD+DTOS(T5J_DTACCO)+T5J_TPACCO+T5J_PERREF                                                                                             
													
dBSelectArea("T5Q")
T5Q->(dBSetOrder(1)) //T3G_FILIAL+T3G_ID+T3G_VERSAO+T5Q_IDEDMD+DTOS(T3G_DTACCO)+T3G_TPACCO+T3G_PERREF+T3G_TPPER                                                                                                                                                         

dBSelectArea("T5S")
T5S->(dBSetOrder(1)) //T05_FILIAL+T05_ID+T05_VERSAO+T5S_IDEDMD+DTOS(T05_DTACCO)+T05_TPACCO+T05_PERREF+T05_TPINSC+T05_NRINSC+T05_LOTTRB+T05_TPPER    												        			                                                                                                                 	

																				

cXml +=	"<ideVinculo>"

If C9V->( MSSeek( xFilial("C9V") + ALLTRIM(CMD->CMD_FUNC) + "1" ) )
	cXml +=	xTafTag("cpfTrab",C9V->C9V_CPF)
	cXml +=	xTafTag("nisTrab",C9V->C9V_NIS)
	cXml +=	xTafTag("matricula",C9V->C9V_MATRIC)
EndIf

cXml +=	"</ideVinculo>"
cXml +=	"<infoDeslig>"
cXml +=		xTafTag("mtvDeslig",Posicione("C8O",1,xFilial("C8O") + CMD->CMD_MOTDES,"C8O_CODIGO"))
cXml +=		xTafTag("dtDeslig",CMD->CMD_DTDESL)
cXml +=		xTafTag("indPagtoAPI",xFunTrcSN(CMD->CMD_INDPAG))
cXml +=		xTafTag("dtProjFimAPI",CMD->CMD_TERAPI,,.T.)
cXml +=		xTafTag("pensAlim",CMD->CMD_PENALI)
cXml +=		xTafTag("percAliment",CMD->CMD_PERALI,,.T.)
cXml +=		xTafTag("vrAlim",CMD->CMD_VLPALI,,.T.)
cXml +=		xTafTag("nrCertObito",CMD->CMD_NRATES,,.T.)
cXml +=		xTafTag("nrProcTrab",CMD->CMD_NRPROC,,.T.)
cXml +=		xTafTag("indCumprParc",CMD->CMD_INDCUM)
cXml +=		xTafTag("observacao",xTafMemo(SubStr(AllTrim(CMD->CMD_OBSERV),1,255)),,.T.)
If !Empty(CMD->CMD_CNPJSU)
	cXml +=		"<sucessaoVinc>"
	cXml +=			xTafTag("cnpjSucessora",CMD->CMD_CNPJSU)
	cXml +=		"</sucessaoVinc>"
EndIf

//T06 - * Start
If T06->(MsSeek(xFilial("T06") + CMD->(CMD_ID + CMD_VERSAO)))
	While T06->(!Eof()) .and. T06->(T06_FILIAL + T06_ID + T06_VERSAO) == xFilial("T06") + CMD->(CMD_ID + CMD_VERSAO)
		cXmlDev +=		"<dmDev>" 
		cXmlDev +=			xTafTag("ideDmDev",T06->T06_IDEDMD,PesqPict("T06","T06_IDEDMD"))
	
		//T3G - *Start
		If T3G->(MsSeek(xFilial("T3G") + CMD->(CMD_ID + CMD_VERSAO) + T06->T06_IDEDMD ) )
		 	While T3G->(!Eof()) .and. T3G->(T3G_FILIAL+T3G_ID+T3G_VERSAO+T3G_RECPAG  ) == xFilial("T3G") + CMD->(CMD_ID + CMD_VERSAO) + T06->T06_IDEDMD 
					
				//T05 - *Start							                                                                             		
				IF T05->(MsSeek(xFilial("T05") + CMD->(CMD_ID + CMD_VERSAO) + T06->T06_IDEDMD + T3G->T3G_ESTABE + T3G->T3G_LOTTRB ))
					While T05->(!Eof()) .and. T05->(T05_FILIAL + T05_ID + T05_VERSAO + T05_RECPAG + T05_ESTABE + T05_LOTTRB ) == xFilial("T05") + T3G->(T3G_ID + T3G_VERSAO + T3G_RECPAG + T3G_ESTABE + T3G_LOTTRB )
						
						cXmlDetVerb +=	"<detVerbas>" 
						cXmlDetVerb +=		xTafTag("codRubr",Posicione("C8R",5,xFilial("C8R") + ALLTRIM(T05->T05_CODRUB) + "1","C8R_CODRUB"),PesqPict("C8R","C8R_CODRUB"))				
						cXmlDetVerb +=		xTafTag("ideTabRubr",Posicione("C8R",5,xFilial("C8R") + ALLTRIM(T05->T05_CODRUB) + "1","C8R_IDTBRU"),PesqPict("C8R","C8R_IDTBRU"),.T.,.T.)
						cXmlDetVerb +=		xTafTag("qtdRubr",T05->T05_QTDRUB,PesqPict("T05","T05_QTDRUB"),.T.,.T.)
						cXmlDetVerb +=		xTafTag("fatorRubr",T05->T05_FATRUB,PesqPict("T05","T05_FATRUB"),.T.,.T.)
						cXmlDetVerb +=		xTafTag("vrUnit",T05->T05_VLRUNI,PesqPict("T05","T05_VLRUNI"),.T.,.T.)
						cXmlDetVerb +=		xTafTag("vrRubr",T05->T05_VLRRUB,PesqPict("T05","T05_VLRRUB"))
						cXmlDetVerb +=	"</detVerbas>"	
						
						T05->(DBSkip())
					EndDo
				EndIf
				//-- T05 - *End
							
				//T15 - * Start T15_FILIAL, T15_ID, T15_VERSAO, T15_RECIBO, T15_ESTABE, T15_LOTACA, T15_CNPJOP
				If T15->(MsSeek(xFilial("T15") + CMD->CMD_ID + CMD->CMD_VERSAO  + T3G->T3G_RECPAG + T3G->T3G_ESTABE + T3G->T3G_LOTTRB))	
					While T15->(!Eof() .And. T15->(T15_FILIAL + T15_ID + T15_VERSAO + T15_RECIBO + T15_ESTABE + T15_LOTACA) == xFilial("T15") + T3G->(T3G_ID + T3G_VERSAO + T3G_RECPAG + T3G_ESTABE + T3G_LOTTRB )   )
						
						cXmlDPlan +=	"<detOper>"
						cXmlDPlan +=		xTafTag("cnpjOper",T15->T15_CNPJOP,PesqPict("T15","T15_CNPJOP"))
						cXmlDPlan +=		xTafTag("regANS"  ,T15->T15_REGANS,PesqPict("T15","T15_REGANS"))
						cXmlDPlan +=		xTafTag("vrPgTit" ,T15->T15_VLPGTI,PesqPict("T15","T15_VLPGTI"),,.T.)
									
						//T16 - * Start
						If T16->(MsSeek(xFilial("T16")+CMD->CMD_ID + CMD->CMD_VERSAO+T15->T15_RECIBO+T15->T15_ESTABE + T15->T15_LOTACA + T15->T15_CNPJOP))
							While T16->(!Eof()) .And. T16->(xFilial("T16")+T16_ID+T16_VERSAO+T16_RECIBO+T16_ESTABE+T16_LOTACA+T16_CNPJOP) == xFilial("T15")+T15->T15_ID+T15->T15_VERSAO+T15->T15_RECIBO + T15->T15_ESTABE + T15->T15_LOTACA + T15->T15_CNPJOP
								
								cXmlDPlan	+=	"<detPlano>"
								cXmlDPlan	+=		xTafTag("cpfDep"	,T16->T16_CPFDEP,,.T.)	
								cXmlDPlan	+=		xTafTag("nmDep"		,T16->T16_NOMDEP)	
								cXmlDPlan	+=		xTafTag("dtNascto"	,T16->T16_DTNDEP)	
								cXmlDPlan	+=		xTafTag("vlrPgDep"	,T16->T16_VPGDEP,PesqPict("T16","T16_VPGDEP"),,.T.)	
								cXmlDPlan	+= 	"</detPlano>"
								
								T16->(dbSkip())
							EndDo
						EndIf
						//-- T16 - End
						
						cXmlDPlan	+=	"</detOper>"							
					
						T15->(dbSkip())
					EndDo
				EndIf
				//-- T15 - *End
				
	
				xTafTagGroup("infoAgNocivo"	,{{"grauExp",Posicione("C88",1,xFilial("C88") + T3G->T3G_GRAUEX,"C88_CODIGO"),,.F.}};
												, @cXmlNocivo)	
	
				xTafTagGroup("infoSimples"	,{{"indSimples",T3G->T3G_INDCSU,,.F.}};
												, @cXmlISimp)	
	
				If !Empty(cXmlDPlan)
					cXmlSaude += "<infoSaudeColet>"
					cXmlSaude += cXmlDPlan
					cXmlSaude += "</infoSaudeColet>"
				EndIf				
	
				xTafTagGroup("ideEstabLot"	,{{"tpInsc"		,POSICIONE("C92",1, xFilial("C92")+T3G->T3G_ESTABE,"C92_TPINSC"),,.F.};
												, {"nrInsc"		,POSICIONE("C92",1, xFilial("C92")+T3G->T3G_ESTABE,"C92_NRINSC"),,.F.};
												, {"codLotacao"	,Posicione("C99",4, xFilial("C99") + T3G->T3G_LOTTRB + '1',"C99_CODIGO"),,.F.}};
												,@cXmlIdeEst,{{"detVerbas",cXmlDetVerb,1},{"infoSaudeColet",cXmlSaude,0},{"infoAgNocivo",cXmlNocivo,0},{"infoSimples",cXmlISimp,0}} )						
				
				cXmlDPlan		:= ""
				cXmlDetVerb	:= ""
				cXmlSaude		:= ""
				cXmlNocivo		:= ""
				cXmlISimp		:= ""
						
				T3G->(DBSkip())
			EndDo
		EndIf
		//-- T3G -* End
		
		If !Empty(cXmlIdeEst)
			cXmlDev += "<infoPerApur>"
			cXmlDev += cXmlIdeEst
			cXmlDev += "</infoPerApur>"
		EndIf	
		
		cXmlIdeEst		:= ""
		
		//T5I - *Start
		If T5I->(MsSeek(xFilial("T5I") + CMD->(CMD_ID + CMD_VERSAO) + T06->T06_IDEDMD))
			While T5I->(!Eof()) .and. T5I->(T5I_FILIAL + T5I_ID + T5I_VERSAO + T5I_IDEDMD) == xFilial("T3G") + CMD->(CMD_ID + CMD_VERSAO) + T06->T06_IDEDMD
							
				//T5J - * Start
				If T5J->(MsSeek(xFilial("T5J") + CMD->(CMD_ID + CMD_VERSAO) + T06->T06_IDEDMD + DTOS(T5I->T5I_DTACCO) + T5I->T5I_TPACCO))
					While T5J->(!Eof()) .and. T5J->( T5J_FILIAL + T5J_ID + T5J_VERSAO + T5J_IDEDMD + DTOS(T5J_DTACCO) + T5J_TPACCO ) == xFilial("T5J") + CMD->(CMD_ID + CMD_VERSAO) + T06->T06_IDEDMD + DTOS(T5I->T5I_DTACCO) + T5I->T5I_TPACCO
									
						//T5Q - *Start
						If T5Q->(MsSeek(xFilial("T5Q") + CMD->(CMD_ID+CMD_VERSAO) + T06->T06_IDEDMD + DTOS(T5I->T5I_DTACCO) + T5I->T5I_TPACCO + T5J->T5J_PERREF ))										
							While T5Q->(!Eof()) .and. T5Q->(T5Q_FILIAL+T5Q_ID+T5Q_VERSAO+T5Q_IDEDMD+DTOS(T5Q_DTACCO)+T5Q_TPACCO+T5Q_PERREF) == xFilial("T5Q") + CMD->(CMD_ID+CMD_VERSAO) + T06->T06_IDEDMD + DTOS(T5I->T5I_DTACCO) + T5I->T5I_TPACCO + T5J->T5J_PERREF
											
								//T5S - *Start
								IF T5S->(MsSeek(xFilial("T5S") + CMD->(CMD_ID + CMD_VERSAO) + T06->T06_IDEDMD +  DTOS(T5I->T5I_DTACCO) + T5I->T5I_TPACCO + T5J->T5J_PERREF + T5Q->T5Q_ESTABE + T5Q->T5Q_LOTTRB))
									While T5S->(!Eof()) .and. T5S->(T5S_FILIAL+T5S_ID+T5S_VERSAO+T5S_IDEDMD+DTOS(T5S_DTACCO)+T5S_TPACCO+T5S_PERREF+T5S_ESTABE+T5S_LOTTRB) == xFilial("T5S") + CMD->(CMD_ID + CMD_VERSAO) + T06->T06_IDEDMD +  DTOS(T5I->T5I_DTACCO) + T5I->T5I_TPACCO + T5J->T5J_PERREF + T5Q->T5Q_ESTABE + T5Q->T5Q_LOTTRB
										
										cXmlDetVerb +=	"<detVerbas>" 
										cXmlDetVerb += 		xTafTag("codRubr",Posicione("C8R",5,xFilial("C8R") + ALLTRIM(T5S->T5S_CODRUB) + "1","C8R_CODRUB"),PesqPict("C8R","C8R_CODRUB"))
										cXmlDetVerb += 		xTafTag("ideTabRubr",Posicione("C8R",5,xFilial("C8R") + ALLTRIM(T5S->T5S_CODRUB) + "1","C8R_IDTBRU"),PesqPict("C8R","C8R_IDTBRU"),.T.,.T.)
										cXmlDetVerb += 		xTafTag("qtdRubr",T5S->T5S_QTDRUB,PesqPict("T5S","T5S_QTDRUB"),.T.,.T.)
										cXmlDetVerb +=		xTafTag("fatorRubr",T5S->T5S_FATRUB,PesqPict("T5S","T5S_FATRUB"),.T.,.T.)
										cXmlDetVerb += 		xTafTag("vrUnit",T5S->T5S_VLRUNI,PesqPict("T5S","T5S_VLRUNI"),.T.,.T.)
										cXmlDetVerb += 		xTafTag("vrRubr",T5S->T5S_VLRRUB,PesqPict("T5S","T5S_VLRRUB"))									
										cXmlDetVerb +=	"</detVerbas>" 
										
										T5S->(DBSkip())
									EndDo
								EndIf
								//-- T5S - *End

								xTafTagGroup("infoAgNocivo"	,{{"grauExp",Posicione("C88",1,xFilial("C88") + T5Q->T5Q_GRAUEX,"C88_CODIGO"),,.F.}};
																, @cXmlNocivo)	

								xTafTagGroup("infoSimples"	,{{"indSimples",T5Q->T5Q_INDCSU,,.F.}};
																, @cXmlISimp)	

								xTafTagGroup("ideEstabLot"	,{{"tpInsc",POSICIONE("C92",1, xFilial("C92")+T5Q->T5Q_ESTABE,"C92_TPINSC"),,.F.};
																, {"nrInsc",POSICIONE("C92",1, xFilial("C92")+T5Q->T5Q_ESTABE,"C92_NRINSC"),,.F.};
																, {"codLotacao",Posicione("C99",4,xFilial("C99") + T5Q->T5Q_LOTTRB + '1',"C99_CODIGO"),,.F.}}; 								 
								 								,@cXmlEstLot,{{"detVerbas",cXmlDetVerb,1},{"infoAgNocivo",cXmlNocivo,0},{"infoSimples",cXmlISimp,0}} )	
								cXmlDetVerb	:= ""								
								cXmlNocivo		:= ""
								cXmlISimp		:= ""							

								T5Q->(DBSkip())
							EndDo
						EndIf
						//-- T5Q - *End	
						
						cPerRef := Substr(T5J->T5J_PERREF, 1, 4) + '-' +  Substr(T5J->T5J_PERREF, 5, 2) 
						xTafTagGroup("idePeriodo"	,{{"perRef",cPerRef,,.F.}};  
 														,@cXmlIdePer,{{"ideEstabLot",cXmlEstLot,1}} )										
						
						cXmlEstLot := ""
						
						T5J->(DBSkip())
					EndDo					
				EndIf
				//-- T5J - *End
			
				xTafTagGroup("ideADC"	,{{"dtAcConv",T5I->T5I_DTACCO,,.F.};
											, {"tpAcConv",changeAcConv(T5I->T5I_TPACCO,1),,.F.};
											, {"dtEfAcConv",T5I->T5I_DTEFAC,,.T.};
											, {"dsc",T5I->T5I_DSC,,.F.}}; 
 											,@cXmlIdeABC,{{"detVerbas",cXmlIdePer,1}} )				
				
				cXmlIdePer := ""
							 	
				T5I->(DBSkip())
			EndDo
		EndIf
		//-- T5I - *End
							
		If !Empty(cXmlIdeABC)
			cXmlDev += "<infoPerAnt>"
			cXmlDev += cXmlIdeABC
			cXmlDev += "</infoPerAnt>"
		EndIf				
		
		cXmlIdeABC :=	""		
				
		cXmlDev += "</dmDev>"
		

		T06->(DBSkip())
	EndDo
EndIf
//-- T06 - *End
			
If T3H->(MsSeek(xFilial("T3H") + CMD->(CMD_ID + CMD_VERSAO)))
	While T3H->(!Eof()) .and. T3H->(T3H_FILIAL + T3H_ID + T3H_VERSAO) == xFilial("T3H") + CMD->(CMD_ID + CMD_VERSAO)

		cXmlProcJud +=	"<procJudTrab>"
		cXmlProcJud +=		xTafTag("tpTrib",T3H->T3H_TPTRIB)
		cXmlProcJud +=		xTafTag("nrProcJud",Posicione("C1G",8,xFilial("C1G")+T3H->T3H_IDPROC+"1","C1G_NUMPRO"))
	
		cCodSusp    := Posicione("T5L",1,xFilial("T5L")+T3H->T3H_IDSUSP,"T5L_CODSUS")
       If !Empty(cCodSusp) 
       	cXmlProcJud += xTafTag("codSusp", Alltrim(cCodSusp)) 
       EndIf
		cXmlProcJud +=	"</procJudTrab>"
	
		T3H->(DBSkip())					
	EndDo
EndIF
			
If !Empty(CMD->CMD_INDMV)
	cXmlInfMV +=	"<infoMV>"
	cXmlInfMV +=		xTafTag("indMV",CMD->CMD_INDMV)
		
	dBSelectArea("C9J")
	C9J->(dBSetOrder(1))
	If C9J->(MsSeek(xFilial("C9J") + CMD->(CMD_ID + CMD_VERSAO)))
		While C9J->(!Eof()) .And. C9J->(C9J_FILIAL + C9J_ID + C9J_VERSAO) == xFilial("CMD") + CMD->(CMD_ID + CMD_VERSAO)
		
			cXmlInfMV	+=	"<remunOutrEmpr>"	
			cXmlInfMV	+=		xTafTag("tpInsc"		,C9J->C9J_TPINSC,PesqPict("C9J","C9J_TPINSC"))
			cXmlInfMV	+=		xTafTag("nrInsc"		,C9J->C9J_NRINSC,PesqPict("C9J","C9J_NRINSC"))
			cXmlInfMV	+= 		xTafTag("codCateg"		,Posicione("C87",1,xFilial("C87") + C9J->C9J_CODCAT,"C87_CODIGO"))
			cXmlInfMV	+=		xTafTag("vlrRemunOE"	,C9J->C9J_VLREMU,PesqPict("C9J","C9J_VLREMU"),,.T.)
			cXmlInfMV	+=	"</remunOutrEmpr>"	
			
			C9J->(DBSkip())
		EndDo
	EndIf
	
	cXmlInfMV +=	"</infoMV>"
EndIf

If !Empty(cXmlDev)
	cXml += "<verbasResc>"
	cXml += cXmlDev + cXmlProcJud + cXmlInfMV
	cXml += "</verbasResc>"
EndIf

cXmlDev 		:= ""
cXmlProcJud	:= ""
cXmlInfMV		:= ""

xTafTagGroup("quarentena",{{"dtFimQuar",CMD->CMD_DTQUA,,.F.}}; 
							,@cXml)


cXml +=	"</infoDeslig>"

C9V->(DbCloseArea())
T06->(DbCloseArea())
T3G->(DbCloseArea())
T05->(DbCloseArea())
T15->(DbCloseArea())
T16->(DbCloseArea())
T5I->(DbCloseArea())
T5J->(DbCloseArea())
T5Q->(DbCloseArea())
T5S->(DbCloseArea())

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

@author Luccas Curcio
@since 23/05/2017
@version 1.0

@obs 23/05/2017 -> Refactory da função

/*/
//-------------------------------------------------------------------
Function TAF266Vld( cAlias , nRecno , nOpc , lJob )

Local aLogErro 		as array
Local aCampos  		as array
Local cChave   		as char
Local cStatus  		as char
Local cMotDes 		as char
Local lValida  		as logical
Local cPerAfas 		as char
Local cQry    		as char
Local cTpInsEst 		as char
Local cChaveRub		as char
Local nCount    		as numeric
Local aAreaCMD  		as array
Local cIncCP			as char
Local nSmDesDed		as numeric
Local nSmVenInf		as numeric 
Local nSmVen			as numeric
Local nSmDes			as numeric

Default lJob   := .F.

aLogErro 	:= {}
aCampos  	:= {}
cChave   	:= ""
cStatus  	:= ""
cMotDes 	:= ""
lValida  	:= .F.
cPerAfas 	:= ""
cQry    	:= ""
nCount   	:= 0
aAreaCMD	:= CMD->( GetArea() )
cTpInsEst	:= ""
cIncCP		:= ""
nSmDesDed	:= 0
nSmVenInf	:= 0 
nSmVen		:= 0
nSmDes		:= 0

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CMD->( Recno() )

lValida := ( CMD->CMD_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"CMD", "000305", "CMD", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	//REGRA_DESLIG_EXCLUSAO_EVENTO
	// --> Envolve ação do usuario
	
	//REGRA_DESLIG_VERIFICA_FOPAG_POSTERIOR
	// --> Envolve ação do usuário - cancelar ou retificar folhas de pagamento futuras
	
	//REGRA_DESLIG_EXCLUI_DESLIGAMENTO_REINTEG
	// --> desenvolvido no TAFA269 - S-3000
	
	//REGRA_EXISTE_INFO_EMPREGADOR
	// --> regra de predecessão
	
	//REGRA_DESLIG_TRABALHADOR_AFASTADO
	// --> a regra não condiz com os códigos informados na tabela de motivos de desligamento
	
	If Empty(CMD->CMD_FUNC)
		aAdd(aLogErro,{"CMD_FUNC","000010","CMD",nRecno}) //Campo Inconsistente ou Vazio
	Else
		
		aCampos := {}
		aAdd(aCampos,{"C9V_CPF"   ,1}) //Valida CPF
		aAdd(aCampos,{"C9V_NIS"   ,3}) //Valida campo vazio
		aAdd(aCampos,{"C9V_MATRIC",3}) //Valida campo vazio

		cChave := Alltrim( CMD->CMD_FUNC ) + "1"

		xValRegTab( "C9V" , cChave , 2 , aCampos , @aLogErro , /*CMD->CMD_DTDESL*/ , { "CMD" , "CMD_FUNC" , nRecno } )
		
		//REGRA_DESLIG_VALIDA_DT_DESLIGAMENTO - item a)
		If !Empty( CMD->CMD_DTDESL )
			If ( CMD->CMD_DTDESL > Date() + 10 )
				aAdd( aLogErro , { "CMD_DTDESL" , "000367" , "CMD" , nRecno } ) //A data do desligamento não pode ser posterior à data atual
			EndIf
		EndIf
		
		//Posiciona no cadastro do trabalhador e consiste todas as regras relacionadas ao vinculo
		dbSelectArea( 'C9V' )
		C9V->( dbSetOrder( 2 ) )
		if C9V->( msSeek( xFilial( 'C9V' ) + cChave ) )                            
			
			dbSelectArea( "CUP" )
			CUP->( dbSetOrder( 1 ) )	
			if CUP->( msSeek( xFilial( 'CUP' ) + cChave ) )
				if CMD->CMD_DTDESL < CUP->CUP_DTADMI
					aAdd( aLogErro , { "CMD_DTDESL" , "000730" , "CMD" , nRecno } ) //"Deve ser uma data posterior a data de admissão do trabalhador e não pode ser superior à data atual." 
				endif
				
				//REGRA_DESLIG_EXISTE_EVENTO_POSTERIOR
				if CUP->CUP_DTADMI > CMD->CMD_DTDESL 
					aAdd( aLogErro , { "CMD_DTDESL" , "000339" , "CMD" ,  nRecno } )  //Foi encontrado eventos com data superior a data de desligamento
				endif
				
				//Regras do campo mtvDeslig - Motivo do Desligamento
				//obtem o codigo de motivo de desligamento do registro
				cMotDes := Posicione( 'C8O' , 1 , xFilial( 'C8O' ) + CMD->CMD_MOTDES , 'C8O->C8O_CODIGO' )
				
				if empty( CMD->CMD_MOTDES )
					aAdd( aLogErro , { "CMD_MOTDES" , "000010" , "CMD" , nRecno } ) //Campo Inconsistente ou Vazio
				else
					if cMotDes $ ( "18|19|20|21|22|23|24|25" )
						dbSelectArea( "C87" )
						C87->( dbSetOrder( 1 ) )
						if C87->( msSeek( xFilial( "C87" ) + Alltrim( CUP->CUP_CODCAT ) ) )
							if !( C87->C87_CODIGO $ ( '301|309' ) )
								aAdd( aLogErro , { "CMD_MOTDES" , "000729" , "CMD" , nRecno } ) //"Os códigos [18,19,20,21,22,23,24,25] só podem ser utilizados para desligamento de trabalhador pertencente à categoria de agente público (301 a 309)."  
							endif
						endif
					
					//REGRA_DESLIG_VALIDA_DT_DESLIGAMENTO - item b)
					elseif cMotDes $ ( '06' ) .and. ( CUP->CUP_TPCONT <> '2' .or. CMD->CMD_DTDESL <> CUP->CUP_DTTERM )
						aAdd( aLogErro , { "CMD_MOTDES" , "000957" , "CMD" , nRecno } ) //"O Tipo de Contrato indicado no evento de admissão/cadastro inicial do respectivo vínculo deve ser igual a [2] (prazo determinado), e a data de desligamento deve ser igual a Data de Término do Contrato"
					
					//REGRA_DESLIG_VALIDA_DT_DESLIGAMENTO - item c)
					elseif cMotDes $ ( '03|04' ) .and. ( CUP->CUP_TPCONT <> '2' .or. CMD->CMD_DTDESL > CUP->CUP_DTTERM )
						aAdd( aLogErro , { "CMD_MOTDES" , "000958" , "CMD" , nRecno } ) //"O Tipo de Contrato indicado no evento de admissão/cadastro inicial do respectivo vínculo deve ser igual a [2] (prazo determinado), e a data de desligamento deve anterior a Data de Término do Contrato"
						
					endif
				endif
				
				//Regra dtFimQuar
				if ( !empty( CMD->CMD_DTQUA ) .and. ( empty( CUP->CUP_DTTERM ) .OR. CMD->CMD_DTQUA <= CUP->CUP_DTTERM ) )
					aAdd( aLogErro , { "CMD_DTQUA" , "000009" , "CMD" , nRecno } ) //Data Inconsistente ou Vazia
				endif
			endif
		endif   
		
		//REGRA_DESLIG_EXISTE_EVENTO_POSTERIOR [ S-2205 - Alteracao de dados cadastrais do trabalhador ]
		dbSelectArea( 'T1U' )
		T1U->( dbSetOrder( 2 ) )
		if T1U->( msSeek( xFilial( 'T1U' ) + cChave ) ) .and. T1U->T1U_DTALT > CMD->CMD_DTDESL
			aAdd( aLogErro , { "T1U_DTALT" , "000339" , "CMD" , nRecno } )  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
		endif
		
		//REGRA_DESLIG_EXISTE_EVENTO_POSTERIOR [ S-2206 - Alteracao de Contrato de Trabalho ]
		dbSelectArea( 'T1V' )
		T1V->( dbSetOrder( 2 ) )
		if T1V->( msSeek( xFilial( 'T1V' ) + cChave ) ) .and. T1V->T1V_DTALT > CMD->CMD_DTDESL   
			aAdd( aLogErro , { "T1V_DTALT" , "000339" , "CMD" , nRecno } )  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
		endif
		
		//REGRA_DESLIG_EXISTE_EVENTO_POSTERIOR [ S-2210 - Comunicacao de Acidente de Trabalho ]
		dbSelectArea( 'CM0' ) 
		CM0->( dbSetOrder( 5 ) )
		if CM0->( msSeek( xFilial( 'CM0' ) + cChave ) ) .and. CM0->CM0_DTACID > CMD->CMD_DTDESL
			aAdd( aLogErro , { "CM0_DTACID" , "000339" , "CMD" , nRecno } )  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
		endif			            
		
		//REGRA_DESLIG_EXISTE_EVENTO_POSTERIOR [ S-2230 - Afastamento Temporario ]
		dbSelectArea( 'CM6' ) 
		CM6->( dbSetOrder( 3 ) )  
		if CM6->( msSeek( xFilial( 'CM6' ) + cChave ) ) .and. CM6->CM6_DTAFAS > CMD->CMD_DTDESL
			aAdd( aLogErro , { "CM6_DTAFAS" , "000339" , "CMD" , nRecno } )  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
		endif			
		
		//REGRA_DESLIG_EXISTE_EVENTO_POSTERIOR [ S-2240 - Condições Ambientais do Trabalho - Fatores de Risco ]
		dbSelectArea( 'CM9' ) 
		CM9->( dbSetOrder( 3 ) )  
		if CM9->( msSeek( xFilial( 'CM9' ) + cChave ) ) .and. CM9->CM9_DTINI > CMD->CMD_DTDESL
			aAdd( aLogErro , { "CM9_DTINI" , "000339" , "CMD" , nRecno } )  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
		endif			
		
		//REGRA_DESLIG_EXISTE_EVENTO_POSTERIOR [ S-2250 - Aviso Previo ] 
		dbSelectArea( 'CM8' ) 
		CM8->( dbSetOrder( 4 ) )  
		if CM8->( msSeek( xFilial( 'CM8' ) + cChave ) ) .and. CM8->CM8_DTAVIS > CMD->CMD_DTDESL 
			aAdd( aLogErro , { "CM8_DTAVIS" , "000339" , "CMD" , nRecno } )  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
		endif
		
		//REGRA_DESLIG_EXISTE_EVENTO_POSTERIOR [ S-1200 - Remuneração ]
		cPerAfas := str( month( CMD->CMD_DTDESL ) ) + str( year( CMD->CMD_DTDESL ) ) 
		dbSelectArea( 'C91' ) 
		C91->( dbSetOrder( 3 ) )  
		if C91->( msSeek( xFilial( 'C91' ) + cChave ) ) .and. C91->C91_PERAPU > cPerAfas
			aAdd( aLogErro , { "C91_PERAPU" , "000339" , "CMD" , nRecno } )  //O envio do desligamento do trabalhador necessita que a data dos demais eventos seja inferior a data do desligamento
		endif
	
	EndIf
	
	xVldRegra( "CMD" , "REGRA_EXISTE_VINCULO" , @aLogErro , { { alltrim( CMD->CMD_FUNC ) } } , "CMD" )

	xVldRegra("CMD","REGRA_VINCULO_ATIVO_NA_DTEVENTO",@aLogErro,{{ALLTRIM(CMD->CMD_FUNC),CMD->CMD_DTDESL}}, "CMD")

	aCampos := {}
	aAdd(aCampos,{CMD->CMD_EVENTO,ALLTRIM(CMD->CMD_FUNC),CMD->CMD_ID,CMD->CMD_VERANT})
	xVldRegra("CMD","REGRA_RETIFICA_MESMO_VINCULO",@aLogErro,aCampos, "CMD" )

	xVldRegra("CMD","REGRA_EXIBE_ALERTA_EVENTO_FORA_DO_PRAZO",@aLogErro,{ { "DESLIGAMENTO" , "CMD_DTDESL" } }, "CMD")

	//Regra dtProjFimAPI
	If CMD->CMD_INDPAG == "S"
		If Empty( CMD->CMD_TERAPI )
			aAdd( aLogErro , { "CMD_TERAPI" , "000009" , "CMD" , nRecno } ) //Data Inconsistente ou Vazia
		ElseIf CMD->CMD_TERAPI > CMD->CMD_DTDESL
			aAdd( aLogErro , { "CMD_TERAPI" , "000009" , "CMD" , nRecno } ) //Data Inconsistente ou Vazia
		EndIf
	EndIf
	
	//Regra percAliment
	if CMD->CMD_PENALI $ ( '1|3' ) .and. empty( CMD->CMD_PERALI )
		aAdd( aLogErro , { "CMD_PERALI" , "000010" , "CMD" , nRecno } ) //Campo Inconsistente ou Vazio
	endif
	
	//Regra vrAlim
	if CMD->CMD_PENALI $ ( '2|3' ) .and. empty( CMD->CMD_VLPALI )
		aAdd( aLogErro , { "CMD_VLPALI" , "000010" , "CMD" , nRecno } ) //Campo Inconsistente ou Vazio
	endif
	
	//Regra nrCertObito
	if cMotDes $ "09|10" .and. empty( CMD->CMD_NRATES )
		aAdd( aLogErro , { "CMD_NRATES" , "000010" , "CMD" , nRecno } ) //Campo Inconsistente ou Vazio
	endif
	
	//Regra cnpjSucessora
	if !empty( CMD->CMD_CNPJSU )
		if !cgc( CMD->CMD_CNPJSU , , .F. )
			aAdd( aLogErro , { "CMD_CNPJSU" , "000005" , "CMD" , nRecno } ) //CPF/CNPJ Inconsistente
		endif
		
		if C92->( msSeek( xFilial( "C92" ) + '1' + CMD->CMD_CNPJSU ) ) 
			aAdd( aLogErro , { "CMD_CNPJSU" , "000005" , "CMD" , nRecno } ) //CPF/CNPJ Inconsistente
		endif
		
		if AllTrim( SM0->M0_CGC ) == CMD->CMD_CNPJSU
			aAdd( aLogErro , { "CMD_CNPJSU" , "000005" , "CMD" , nRecno } ) //CPF/CNPJ Inconsistente
		endif
	endif
	
	//Regra indMV 
	if !( CMD->CMD_INDMV $ " 123" )
		aAdd( aLogErro , { "CMD_INDMV" , "000006" , "CMD" , nRecno } ) //"Conteúdo do campo não condiz com as opções possíveis."
	endif
	
	//Regra indPagtoAPI
	if Empty( CMD->CMD_INDPAG )
		aAdd( aLogErro , { "CMD_INDPAG" , "000010" , "CMD" , nRecno } ) //Campo Inconsistente ou Vazio
	else
		if !( xFunTrcSN( CMD->CMD_INDPAG ) $ "S|N" )
			aAdd( aLogErro , { "CMD_INDPAG" , "000010" , "CMD" , nRecno } ) //Campo Inconsistente ou Vazio
		endif
	endif
	
	//Regras ideEstabLot
	dbSelectArea('C92') 
	C92->( dbSetOrder( 2 ) )
	dbSelectArea( 'T3G' )
	T3G->( dbSetOrder( 1 ) )

	If T3G->( msSeek( xFilial( "T3G" ) + CMD->( CMD_ID + CMD_VERSAO ) ) )
		
		while T3G->( !eof() ) .and. T3G->(T3G_FILIAL + T3G_ID + T3G_VERSAO) == xFilial("CMD") + CMD->(CMD_ID + CMD_VERSAO)
			
			if empty(T3G->T3G_LOTTRB)
				aAdd(aLogErro,{"T3G_LOTTRB","000010","CMD",nRecno}) //Campo Inconsistente ou Vazio
			endif
			
			if empty(T3G->T3G_ESTABE)
				aAdd(aLogErro,{"T3G_ESTABE","000010","CMD",nRecno}) //Campo Inconsistente ou Vazio
			else
			
				cClassTrib := Posicione("C1E",3,xFilial("T3G")+cFilAnt,"C1E_CLAFIS")
				cClassTrib := Posicione("C8D",1,xFilial("C8E")+cClassTrib,"C8D_CODIGO")
				
				if (Len(SM0->M0_CGC) == 11) //Se CPF na inscrição quer dizer que é um empregador doméstico 
					aAdd(aLogErro,{"T3G_ESTABE","000887","T3G",nRecno}) //Para empregador doméstico o tipo de inscrição deve ser 2 (grupo "ideEstabLot")
				else
					cTpInsEst := Posicione( "C92" , 5 , xFilial( "C92" ) + T3G->T3G_ESTABE + "1" , "C92_TPINSC" )				
					
					if cClassTrib  == "21"
						if (!cTpInsEst $ "3|4")
							aAdd(aLogErro,{"T3G_ESTABE","000884","CMD",nRecno}) //Se "ClassTrib" é igual 21 (evento S-1000) o tipo de inscrição deve ser 3 ou 4 (grupo "ideEstabLot")
						endif
					elseIf cClassTrib  == "22"
						if (!cTpInsEst == "3")
							aAdd(aLogErro,{"T3G_ESTABE","000885","CMD",nRecno}) //Se "ClassTrib" é igual 22 (evento S-1000) o tipo de inscrição deve ser igual a 3 (grupo "ideEstabLot")
						endif
					else 
						if (!cTpInsEst $ "1|4")
							aAdd(aLogErro,{"T3G_ESTABE","000886","CMD",nRecno}) //Se "ClassTrib" é diferente de 21 ou 22 (evento S-1000) o tipo de inscrição deve ser igual a 1 ou 4 (grupo "ideEstabLot")
						endif
					endif
				endif
			endif
			
			dbSelectArea( 'T15' )
			T15->( dbSetOrder( 1 ) )
			If T15->(MsSeek(xFilial("T15") + CMD->CMD_ID + CMD->CMD_VERSAO  + T3G->T3G_RECPAG + T3G->T3G_ESTABE + T3G->T3G_LOTTRB))	
				While T15->(!Eof() .And. T15->(T15_FILIAL + T15_ID + T15_VERSAO + T15_RECIBO + T15_ESTABE + T15_LOTACA) == xFilial("T15") + T3G->(T3G_ID + T3G_VERSAO + T3G_RECPAG + T3G_ESTABE + T3G_LOTTRB )   )
				
				dbSelectArea( 'T16' )
				T16->( dbSetOrder( 1 ) )
				If T16->(MsSeek(xFilial("T16")+CMD->CMD_ID + CMD->CMD_VERSAO+T15->T15_RECIBO+T15->T15_ESTABE + T15->T15_LOTACA + T15->T15_CNPJOP))
					While T16->(!Eof()) .And. T16->(xFilial("T16")+T16_ID+T16_VERSAO+T16_RECIBO+T16_ESTABE+T16_LOTACA+T16_CNPJOP) == xFilial("T15")+T15->T15_ID+T15->T15_VERSAO+T15->T15_RECIBO + T15->T15_ESTABE + T15->T15_LOTACA + T15->T15_CNPJOP
						
						If xFunAge(T16->T16_DTNDEP, dDataBase) > 12 
							If	Empty(T16->T16_CPFDEP)
								aAdd(aLogErro,{"T16_CPFDEP","000010","CMD",nRecno}) //Campo Inconsistente ou Vazio
							Else
								If !CGC(T16->T16_CPFDEP,,.F.)
									aAdd(aLogErro,{"T16_CPFDEP","000646","CMD",nRecno}) //"O CPF é inválido."
								Else 
									If 	xVldCPFDep("T16", T16->T16_CPFDEP, "2299" )
										Aadd( aLogErro, { "T16_CPFDEP", "000968", "CMD", nRecno } ) // STR0968 - Não pode haver mais de um dependente com o mesmo número do CPF.
									EndIf
								EndIf
							EndIf
						EndIf
					T16->( dbSkip() )
					EndDo
				EndIf
	
				T15->( dbSkip() )
				EndDo
			EndIf	
		
		T3G->( dbSkip() )
		enddo	
	endif
	
	//Regras de detVerbas
	dbSelectArea("CUP")
	CUP->( dbSetOrder( 1 ) )
	dbSelectArea( "T05" )
	T05->( dbSetOrder( 1 ) )

	if T05->( msSeek( xFilial("T05") + CMD->(CMD_ID + CMD_VERSAO) ) )
		nSmDesDed := 0
		nSmVenInf := 0
		nSmVen	  := 0
		nSmDes	  := 0
		while T05->(!Eof()) .and. T05->(T05_FILIAL + T05_ID + T05_VERSAO) == xFilial("CMD") + CMD->(CMD_ID + CMD_VERSAO)
			cChaveRub := T05->T05_CODRUB
			dbSelectArea('C8R') 
			C8R->( dbSetOrder( 5 ) )  		

			if C8R->( msSeek( T05->T05_FILIAL + cChaveRub + "1" ) )
				dbSelectArea('C8T') 
				C8T->( dbSetOrder( 1 ) )	
								
				if C8T->( msSeek( xFilial( "C8T" ) + C8R->C8R_CINTPS ) ) .and. ( C8T->C8T_CODIGO $ ( "23|24|61" ) )
						
					if C9V->( msSeek( xFilial( 'C9V' ) + cChave ) ) .and. CUP->( msSeek( xFilial( 'CUP' ) + cChave ) )
						dbSelectArea("C87")
						C87->( dbSetOrder( 1 ) )	
					
						if C87->( msSeek( xFilial( "C87" ) + Alltrim( CUP->CUP_CODCAT ) ) )
							if !(CUP->CUP_TPREGP == "2")
								aAdd( aLogErro , { "T05_CODRUB" , "000731" , "CMD" , nRecno } ) //"O {codIncCP} da tabela de rubricas só pode indicar [23, 24, 61] se o trabalhador tiver como {tpRegPrev} do vínculo seja igual [2]."  
							endif
						endif
					endif
				endif
				
				cIncIRRF := Posicione( "C8U" , 1 , xFilial( "C8U" ) + C8R->C8R_CINTIR , "C8U_CODIGO" )
					
				if cIncIRRF $ "31,32,33,34,35,51,52,53,54,55,56,57,58,81,82,83"
					aAdd( aLogErro , { "T05_CODRUB" , "000888" , "CMD" , nRecno } ) //"Não podem ser utilizadas rubricas cujo 'codIncIRRF' em S-1010 seja igual a 31,32,33,34,35,51,52,53,54,55,56,57,58,81,82 ou 83.
				endif
			
				cIncCP := Posicione( "C8T" , 1 , xFilial( "C8T" ) + C8R->C8R_CINTPS , "C8T_CODIGO" )
				
				if cIncIRRF $ "31,32,34,35"
					If C8R->C8R_INDTRB $ "2|4"
						nSmDesDed += T05->T05_VLRRUB
					ElseIf C8R->C8R_INDTRB $ "1|3"
						nSmVenInf += T05->T05_VLRRUB
					EndIf
				endif
				
				If C8R->C8R_INDTRB $ "1"
					nSmVen += T05->T05_VLRRUB
				ElseIf C8R->C8R_INDTRB $ "2"
					nSmDes += T05->T05_VLRRUB
				EndIf
								
			else
				aAdd(aLogErro,{"T05_CODRUB","000889","CMD",nRecno}) //O código da rúbrica deve existir na tabela S-1010
			endif
			T05->(DBSkip())
		enddo
	
		//Para as rubricas cujo {codIncCP} = [31, 32, 34, 35], o somatório do valor das rubricas cujo ({tpRubr} = [2,4]) 
		//deverá ser maior ou igual ao somatório do valor das rubricas cujo ({tpRubr} = [1,3]), considerando cada um dos 
		//códigos {codIncCP} individualmente. 
		
		If !(nSmDesDed >= nSmVenInf)
			aAdd( aLogErro , { "T05_VLRRUB" , "000971" , "T05" , nRecno } ) //Para as rubricas cujo {codIncCP} = [31, 32, 34, 35], o somatório do valor das rubricas cujo ({tpRubr} = [2,4]) deverá ser maior ou igual ao somatório do valor das rubricas cujo ({tpRubr} = [1,3]), considerando cada um dos códigos {codIncCP} individualmente.
		EndIf
		
		//O somatório dos Vencimentos deve ser maior ou igual ao somatório dos Descontos.
		If !(nSmVen >= nSmDes )
			aAdd( aLogErro , { "T05_VLRRUB" , "000972" , "T05" , nRecno } ) //O somatório dos Vencimentos deve ser maior ou igual ao somatório dos Descontos.
		EndIf
			
	
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := iif( len( aLogErro ) > 0 , "1" , "0" )

	if RecLock( "CMD" , .F. )
		CMD->CMD_STATUS := cStatus
		CMD->( msUnlock() )
	endif

endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !lJob
	xValLogEr( aLogErro )
endif

return( aLogErro )

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que 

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

Local cVerAnt    	:= ""
Local cProtocolo 	:= ""
Local cVersao    	:= ""
Local cEvento	 	:= ""

Local nI     		:= 0
Local nI6   		:= 0
Local nIg    		:= 0
Local nI5    		:= 0
Local nIgAdd		:= 0
Local nI5Add		:= 0

Local aGravaCMD  	:= {}
Local aGravaT05  	:= {}
Local aGravaT06  	:= {}
Local aGravaT3G  	:= {}
Local aGravaT15  	:= {}
Local aGravaT16  	:= {}
Local aGravaT3H  	:= {}
Local aGravaT5Q  	:= {}
Local aGravaT5S  	:= {}

Local oModelCMD  	:= Nil
Local oModelCMDd 	:= Nil
Local oModelT05  	:= Nil
Local oModelT06  	:= Nil
Local oModelT3G  	:= Nil
Local oModelT3H  	:= Nil
Local oModelT15  	:= Nil
Local oModelT16  	:= Nil
Local oModelT5Q  	:= Nil
Local oModelT5S  	:= Nil

cVerAnt    	:= ""
cProtocolo 	:= ""
cVersao    	:= ""
cEvento	 	:= ""

nI     	:= 0
nI6   	:= 0
nIg    	:= 0
nI5    	:= 0
nIgAdd	:= 0
nI5Add	:= 0

aGravaCMD  := {}
aGravaT05  := {}
aGravaT06  := {}
aGravaT3G  := {}
aGravaT15  := {}
aGravaT16  := {}
aGravaT3H  := {}
aGravaT5Q  := {}
aGravaT5S  := {}

oModelCMD  := Nil
oModelCMDd := Nil
oModelT05  := Nil
oModelT06  := Nil
oModelT3G  := Nil
oModelT3H  := Nil
oModelT15  := Nil
oModelT16  := Nil
oModelT5Q  := Nil
oModelT5S  := Nil

Begin Transaction	
	
	//Posiciona o item
	dbSelectArea("CMD")
	("CMD")->( DBGoTo( nRecno ) )
	
	//Carrego a Estrutura dos Models a serem gravados	
	oModelCMD := oModel:GetModel( "MODEL_CMD" )
	oModelT05 := oModel:GetModel( "MODEL_T05" )
	oModelT06 := oModel:GetModel( "MODEL_T06" )
	oModelT3G := oModel:GetModel( "MODEL_T3G" )
	oModelT3G := oModel:GetModel( "MODEL_T15" )
	oModelT3G := oModel:GetModel( "MODEL_T16" )
	oModelT3H := oModel:GetModel( "MODEL_T3H" )
	oModelT5Q := oModel:GetModel( "MODEL_T5Q" )
	oModelT5S := oModel:GetModel( "MODEL_T5S" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt   	:= oModelCMD:GetValue( "CMD_VERSAO" )
	cProtocolo	:= oModelCMD:GetValue( "CMD_PROTUL" )
	cEvento		:= oModelCMD:GetValue( "CMD_EVENTO" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu gravo as informacoes que foram carregadas       ³
	//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
	//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
	//³nao devem ser consideradas neste momento                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aGravaCMD 	:= TafCacheModel(.T.,oModel,"MODEL_CMD","CMD")
	aGravaT06	:= TafCacheModel(.F.,oModel,"MODEL_T06","T06")
	aGravaT3G	:= TafCacheModel(.F.,oModel,"MODEL_T3G","T3G")
	aGravaT05	:= TafCacheModel(.F.,oModel,"MODEL_T05","T05")
	aGravaT15	:= TafCacheModel(.F.,oModel,"MODEL_T15","T15")
	aGravaT16	:= TafCacheModel(.F.,oModel,"MODEL_T16","T16")
	aGravaT3H	:= TafCacheModel(.F.,oModel,"MODEL_T3H","T3H")
	aGravaT5Q	:= TafCacheModel(.F.,oModel,"MODEL_T5Q","T5Q")
	aGravaT5S	:= TafCacheModel(.F.,oModel,"MODEL_T5S","T5S")	
	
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
	TafSetModel(.T.,oModel,"MODEL_CMD",.F.,aGravaCMD)
	TafSetModel(.F.,oModel,"MODEL_T06",.T.,aGravaT06)
	TafSetModel(.F.,oModel,"MODEL_T3G",.T.,aGravaT3G)
	TafSetModel(.F.,oModel,"MODEL_T05",.T.,aGravaT05)
 	TafSetModel(.F.,oModel,"MODEL_T15",.T.,aGravaT15)
	TafSetModel(.F.,oModel,"MODEL_T16",.T.,aGravaT16)
	TafSetModel(.F.,oModel,"MODEL_T3H",.T.,aGravaT3H)
	TafSetModel(.F.,oModel,"MODEL_T5Q",.T.,aGravaT5Q)
	TafSetModel(.F.,oModel,"MODEL_T5S",.T.,aGravaT5S)
	  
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
	
	oModel:LoadValue( "MODEL_T15", "T15_NOMEVE","S2299")
	oModel:LoadValue( "MODEL_T16", "T16_NOMEVE","S2299")
	oModel:LoadValue( "MODEL_C9J", "C9J_NOMEVE","S2299")
	oModel:LoadValue( "MODEL_T3H", "T3H_NOMEVE","S2299")
	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_CMD", "CMD_EVENTO", "E" )
	oModel:LoadValue( "MODEL_CMD", "CMD_ATIVO" , "1" )
		
	
	FwFormCommit( oModel )
	TAFAltStat( 'CMD',"6" )
	

End Transaction

Return ( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} changeAcCOnv
Realiza de/para do valor da tag tpAcConv

@Param  cVlrOri  -> Valor do campo
@Param  nTpTrc   -> Tipo de Troca

@Return .T.

@Author Evandro dos Santos Oliveira
@Since 16/06/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function changeAcConv(cVlrOri,nTpTrc)

	Local cRet := ""
	
	Default cVlrOri 	:= ""
	Default nTpTrc 	:= 1
	
	If !Empty( cVlrOri )
		Do Case
			Case nTpTrc == 1
			
				if cVlrOri == "1"
					cRet := "A"
				ElseIf cVlrOri == "2"
					cRet := "B"
				ElseIf cVlrOri == "3"
					cRet := "C"
				ElseIf cVlrOri == "4"
					cRet := "D"
				ElseIf cVlrOri == "5"
					cRet := "E"
				EndIf
			Case nTpTrc == 2
			
				if cVlrOri == "A"
					cRet := "1"
				ElseIf cVlrOri == "B"
					cRet := "2"
				ElseIf cVlrOri == "C"
					cRet := "3"
				ElseIf cVlrOri == "D"
					cRet := "4"
				ElseIf cVlrOri == "E"
					cRet := "5"
				EndIf
		EndCase
	EndIf
	
Return(cRet)
