#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TAFA266.CH"

//----------------------------------------------------------------------
/*/{Protheus.doc} TAFA266
Cadastro MVC de Desligamento - S-2299

@author Felipe C. Seolin
@since 16/09/2013
@version 1.0

/*/
//---------------------------------------------------------------------
Function TAFA266()

Local oBrw as object

oBrw := FwMBrowse():New()

// Função que indica se o ambiente é válido para o eSocial 2.3
If TafAtualizado()

	oBrw:SetDescription(STR0001) //"Desligamento"
	oBrw:SetAlias("CMD")
	oBrw:SetMenuDef("TAFA266")

	If FindFunction('TAFSetFilter')
		oBrw:SetFilterDefault(TAFBrwSetFilter("CMD","TAFA266","S-2299"))
	Else
		oBrw:SetFilterDefault( "CMD_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos (1 = Ativo, 2 = Inativo)
	EndIf

	TafLegend(2,"CMD",@oBrw)
	oBrw:Activate()

EndIf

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

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAF266Xml" , "1" } ) 
Aadd( aFuncao, { "" , "TAF266Vld" , "2" } )

//Chamo a Browse do Histórico
If FindFunction( "xNewHisAlt" ) 
	Aadd( aFuncao, { "" , "xNewHisAlt( 'CMD', 'TAFA266' )" , "3" } )
Else
	Aadd( aFuncao, { "" , "xFunHisAlt( 'CMD', 'TAFA266' )" , "3" } )
EndIf

Aadd( aFuncao, { "" , "TAFXmlLote( 'CMD', 'S-2299' , 'evtDeslig' , 'TAF266Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'CMD' )" , "10" } )
 
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.TAFA266' OPERATION 2 ACCESS 0 //"Visualizar"
	
	// Menu dos extemporâneos
	If FindFunction( "xNewHisAlt" ) .AND. FindFunction( "xTafExtmp" ) .And. xTafExtmp()
		aRotina	:= xMnuExtmp( "TAFA266", "CMD" )
	Endif
	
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
Local oStruT06	as object
Local oStruT3G 	as object
Local oStruT05	as object
Local oStruT15	as object
Local oStruT16	as object
Local oStruT5I	as object
Local oStruT5J	as object
Local oStruT5Q	as object
Local oStruT5S	as object
Local oStruT88	as object
Local oStruC9J	as object
Local oStruT3H	as object
Local oStruV1M	as object
Local oStruV1N	as object
Local oModel   	as object 

oStruCMD	:=	FWFormStruct( 1, "CMD" )
oStruT06	:=	FWFormStruct( 1, "T06" )
oStruT3G	:=	FWFormStruct( 1, "T3G" )
oStruT05	:=	FWFormStruct( 1, "T05" )
oStruT15	:=	FWFormStruct( 1, "T15" )
oStruT16	:=	FWFormStruct( 1, "T16" )
oStruT5I	:=	FWFormStruct( 1, "T5I" )
oStruT5J	:=	FWFormStruct( 1, "T5J" )
oStruT5Q	:=	FWFormStruct( 1, "T5Q" )
oStruT5S	:=	FWFormStruct( 1, "T5S" )
oStruT88	:=	FWFormStruct( 1, "T88" )
oStruC9J	:=	FWFormStruct( 1, "C9J" )
oStruT3H	:=	FWFormStruct( 1, "T3H" )
If TafLayESoc("02_04_02")
	oStruV1M	:=	FWFormStruct( 1, "V1M" )
	oStruV1N	:=	FWFormStruct( 1, "V1N" )
EndIf
oModel		:=	MPFormModel():New( "TAFA266",, { |oModel| ValidModel( oModel ) }, { |oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCMD:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

//*****************************************************************
//////////////////////////////Trabalhador/Desligamento
oModel:AddFields( "MODEL_CMD", /*cOwner*/, oStruCMD, { |oModelCMD, cAction, cIDField, xValue| ValidCMD( oModelCMD, cAction, cIDField, xValue ) } )
//*****************************************************************

//*****************************************************************
/////////////////////////Verbas Rescisão Contratual
/////////////////Demonstrativos de Valores
oModel:AddGrid("MODEL_T06", "MODEL_CMD", oStruT06 )
oModel:GetModel( "MODEL_T06" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T06" ):SetUniqueLine( { "T06_IDEDMD" } )
oModel:GetModel( "MODEL_T06" ):SetMaxLine(50) 
//*****************************************************************

//*****************************************************************
////////////Periódo Apuração

////////Estabelecimento/Lotação
oModel:AddGrid("MODEL_T3G", "MODEL_T06", oStruT3G)
oModel:GetModel( "MODEL_T3G" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T3G" ):SetUniqueLine( { "T3G_ESTABE", "T3G_LOTTRB" } )
oModel:GetModel( "MODEL_T3G" ):SetMaxLine(24) 

//////Detalhamento Verbas Rescisórias
oModel:AddGrid("MODEL_T05", "MODEL_T3G", oStruT05)
oModel:GetModel( "MODEL_T05" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T05" ):SetUniqueLine( { "T05_CODRUB" } )
oModel:GetModel( "MODEL_T05" ):SetMaxLine(200) 

//////Informações de Plano de Saude 

///Detalhamento das Operadoras
oModel:AddGrid("MODEL_T15", "MODEL_T3G", oStruT15)
oModel:GetModel( "MODEL_T15" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T15" ):SetUniqueLine( { "T15_CNPJOP", "T15_REGANS" } )
oModel:GetModel( "MODEL_T15" ):SetMaxLine(99) 

//Informações do Dependente
oModel:AddGrid("MODEL_T16", "MODEL_T15", oStruT16)
oModel:GetModel( "MODEL_T16" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T16" ):SetUniqueLine( { "T16_DTNDEP", "T16_NOMDEP", "T16_TPDEP" } )
oModel:GetModel( "MODEL_T16" ):SetMaxLine(99) 
 //*****************************************************************
 
 //*****************************************************************
////////////"Períodos Anteriores"

////////Identificação ADC
oModel:AddGrid("MODEL_T5I", "MODEL_T06", oStruT5I)
oModel:GetModel( "MODEL_T5I" ):SetOptional( .T. )
if TafLayESoc("02_04_02")
	oModel:GetModel( "MODEL_T5I" ):SetUniqueLine( { "T5I_DTACCO","T5I_TPACCO","T5I_COMPAC","T5I_DTEFAC" } )
else
	oModel:GetModel( "MODEL_T5I" ):SetUniqueLine( { "T5I_DTACCO","T5I_TPACCO" } )
endif
oModel:GetModel("MODEL_T5I"):SetMaxLine(8) 

//////Identificação do Período
oModel:AddGrid("MODEL_T5J", "MODEL_T5I", oStruT5J)
oModel:GetModel( "MODEL_T5J" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T5J" ):SetUniqueLine( { "T5J_PERREF" } )
oModel:GetModel( "MODEL_T5J" ):SetMaxLine(180) 

////Estabelecimento/Lotação
oModel:AddGrid("MODEL_T5Q", "MODEL_T5J", oStruT5Q)
oModel:GetModel( "MODEL_T5Q" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T5Q" ):SetUniqueLine( { "T5Q_ESTABE","T5Q_LOTTRB" } )
oModel:GetModel( "MODEL_T5Q" ):SetMaxLine(24) 

//////Detalhamento Verbas Rescisórias
oModel:AddGrid("MODEL_T5S", "MODEL_T5Q", oStruT5S)
oModel:GetModel( "MODEL_T5S" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T5S" ):SetUniqueLine( { "T5S_CODRUB" } )
oModel:GetModel( "MODEL_T5S" ):SetMaxLine(200) 
//*****************************************************************

//*****************************************************************
////////////Informações da convocação para trabalho intermitente
oModel:AddGrid( "MODEL_T88", "MODEL_T06", oStruT88, { |oModelT88, nLine, cAction, cIDField, xValue, xCurrentValue| ValidT88( oModelT88, nLine, cAction, cIDField, xValue, xCurrentValue ) } )
oModel:GetModel( "MODEL_T88" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T88" ):SetUniqueLine( { "T88_CODCON" } )
oModel:GetModel( "MODEL_T88" ):SetMaxLine( 99 )
//*****************************************************************

//*****************************************************************
/////////////////Informação Multiplos Vinculos

///////////Remuneração Outras Empresas 
oModel:AddGrid("MODEL_C9J", "MODEL_CMD", oStruC9J)
oModel:GetModel( "MODEL_C9J" ):SetOptional( .T. )
oModel:GetModel( "MODEL_C9J" ):SetUniqueLine( { "C9J_TPINSC" , "C9J_NRINSC"} )

oModel:GetModel("MODEL_C9J"):SetMaxLine(10) 
//*****************************************************************

//*****************************************************************
/////////////////Informações Processos Judiciais do Trabalhador
oModel:AddGrid("MODEL_T3H", "MODEL_CMD", oStruT3H)
oModel:GetModel( "MODEL_T3H" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T3H" ):SetUniqueLine( { "T3H_TPTRIB" , "T3H_IDPROC" } )
oModel:GetModel( "MODEL_T3H" ):SetMaxLine(99) 
//*****************************************************************

If TafLayESoc("02_04_02")
	//*****************************************************************
	/////////////////Observações sobre o desligamento
	oModel:AddGrid("MODEL_V1M", "MODEL_CMD", oStruV1M)
	oModel:GetModel( "MODEL_V1M" ):SetOptional( .T. )
	oModel:GetModel( "MODEL_V1M" ):SetUniqueLine( { "V1M_CODOBS" } )
	oModel:GetModel( "MODEL_V1M" ):SetMaxLine(99) 
	//*****************************************************************
	
	//*****************************************************************
	/////////////////nformações sobre operação de crédito consignado com garantia de FGTS
	oModel:AddGrid("MODEL_V1N", "MODEL_CMD", oStruV1N)
	oModel:GetModel( "MODEL_V1N" ):SetOptional( .T. )
	oModel:GetModel( "MODEL_V1N" ):SetUniqueLine( { "V1N_INSCSG" , "V1N_NRCONT" } )
	oModel:GetModel( "MODEL_V1N" ):SetMaxLine(9) 
	//*****************************************************************
EndIf

oModel:SetRelation("MODEL_T06",{ {"T06_FILIAL","xFilial('T06')"}, {"T06_ID","CMD_ID"}, {"T06_VERSAO","CMD_VERSAO"} },T06->(IndexKey(1)) )

oModel:SetRelation("MODEL_T3G",{ {"T3G_FILIAL","xFilial('T3G')"}, {"T3G_ID","CMD_ID"}, {"T3G_VERSAO","CMD_VERSAO"}, {"T3G_RECPAG","T06_IDEDMD"} },T3G->(IndexKey(1)) )
oModel:SetRelation("MODEL_T05",{ {"T05_FILIAL","xFilial('T05')"}, {"T05_ID","CMD_ID"}, {"T05_VERSAO","CMD_VERSAO"}, {"T05_RECPAG","T06_IDEDMD"}, {"T05_ESTABE","T3G_ESTABE"},{"T05_LOTTRB","T3G_LOTTRB"} },T05->(IndexKey(1)) )
oModel:SetRelation("MODEL_T15",{ {"T15_FILIAL","xFilial('T15')"}, {"T15_ID","CMD_ID"}, {"T15_VERSAO","CMD_VERSAO"}, {"T15_RECIBO","T06_IDEDMD"}, {"T15_ESTABE","T3G_ESTABE"},{"T15_LOTACA","T3G_LOTTRB"}}, T15->(IndexKey(1)))
oModel:SetRelation("MODEL_T16",{ {"T16_FILIAL","xFilial('T16')"}, {"T16_ID","CMD_ID"}, {"T16_VERSAO","CMD_VERSAO"}, {"T16_RECIBO","T06_IDEDMD"}, {"T16_ESTABE","T3G_ESTABE"}, {"T16_LOTACA","T3G_LOTTRB"}, {'T16_CNPJOP','T15_CNPJOP'}, {'T16_REGANS','T15_REGANS'} }, T16->(IndexKey(1)))

oModel:SetRelation("MODEL_T5I",{ {"T5I_FILIAL","xFilial('T5I')"}, {"T5I_ID","CMD_ID"}, {"T5I_VERSAO","CMD_VERSAO"}, {"T5I_IDEDMD","T06_IDEDMD"} },T5I->(IndexKey(1)) )
oModel:SetRelation("MODEL_T5J",{ {"T5J_FILIAL","xFilial('T5J')"}, {"T5J_ID","CMD_ID"}, {"T5J_VERSAO","CMD_VERSAO"}, {"T5J_IDEDMD","T06_IDEDMD"}, {"T5J_DTACCO","T5I_DTACCO"}, {"T5J_TPACCO","T5I_TPACCO"} },T5J->(IndexKey(1)) )
oModel:SetRelation("MODEL_T5Q",{ {"T5Q_FILIAL","xFilial('T5Q')"}, {"T5Q_ID","CMD_ID"}, {"T5Q_VERSAO","CMD_VERSAO"}, {"T5Q_IDEDMD","T06_IDEDMD"}, {"T5Q_DTACCO","T5I_DTACCO"}, {"T5Q_TPACCO","T5I_TPACCO"}, {"T5Q_PERREF","T5J_PERREF"} },T5Q->(IndexKey(1)) )
oModel:SetRelation("MODEL_T5S",{ {"T5S_FILIAL","xFilial('T5S')"}, {"T5S_ID","CMD_ID"}, {"T5S_VERSAO","CMD_VERSAO"}, {"T5S_IDEDMD","T06_IDEDMD"}, {"T5S_DTACCO","T5I_DTACCO"}, {"T5S_TPACCO","T5I_TPACCO"}, {"T5S_PERREF","T5J_PERREF"}, {"T5S_ESTABE","T5Q_ESTABE"},{"T5S_LOTTRB","T5Q_LOTTRB"} },T5S->(IndexKey(1)) )

oModel:SetRelation("MODEL_T88",{ {"T88_FILIAL","xFilial('T88')"}, {"T88_ID","CMD_ID"}, {"T88_VERSAO","CMD_VERSAO"}, {"T88_IDEDMD","T06_IDEDMD"} }, T88->( IndexKey( 1 ) ) )

oModel:SetRelation("MODEL_T3H",{ {"T3H_FILIAL","xFilial('T3H')"}, {"T3H_ID","CMD_ID"}, {"T3H_VERSAO","CMD_VERSAO"} },T3H->(IndexKey(1)) )
oModel:SetRelation("MODEL_C9J",{ {"C9J_FILIAL","xFilial('C9J')"}, {"C9J_ID","CMD_ID"}, {"C9J_VERSAO","CMD_VERSAO"} },C9J->(IndexKey(1)) )
If TafLayESoc("02_04_02")
	oModel:SetRelation("MODEL_V1M",{ {"V1M_FILIAL","xFilial('V1M')"}, {"V1M_ID","CMD_ID"}, {"V1M_VERSAO","CMD_VERSAO"} },V1M->(IndexKey(1)) )
	oModel:SetRelation("MODEL_V1N",{ {"V1N_FILIAL","xFilial('V1N')"}, {"V1N_ID","CMD_ID"}, {"V1N_VERSAO","CMD_VERSAO"} },V1N->(IndexKey(1)) )
EndIf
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

Local oModel     	as object
Local oStruCMD   	as object
Local oStruCMDd  	as object
Local oStruCMDp  	as object
Local oStruCMDv  	as object
Local oStruT06   	as object
Local oStruT3G   	as object
Local oStruT05   	as object
Local oStruT15   	as object
Local oStruT16   	as object
Local oStruT5I 		as object
Local oStruT5J 		as object
Local oStruT5Q   	as object
Local oStruT5S   	as object
Local oStruT88   	as object
Local oStruC9J   	as object
Local oStruT3H   	as object
Local oStruV1M   	as object
Local oStruV1N   	as object
Local oView      	as object

Local cCmpFil    	as char
Local cCmpFilp   	as char
Local cCmpFild		as char
Local cCmpFils   	as char
Local cCmpFilv   	as char
Local cCmpFilq   	as char
Local cCmpFilt 		as char
Local cCmpFilc 		as char

Local aCmpGrp    	as array
Local nI  		  	as numeric

oModel    	:= FWLoadModel("TAFA266")
oStruCMD  	:= Nil
oStruCMDd 	:= Nil
oStruCMDp 	:= Nil
oStruCMDv 	:= Nil
oStruT06  	:= FWFormStruct(2,"T06")
oStruT3G  	:= FWFormStruct(2,"T3G")
oStruT05 	:= FWFormStruct(2,"T05")
oStruT15  	:= FWFormStruct(2,"T15")
oStruT16  	:= FWFormStruct(2,"T16")
oStruT5I	:= FwFormStruct(2,"T5I")
oStruT5J 	:= FwFormStruct(2,"T5J")
oStruT5Q	:= FWFormStruct(2,"T5Q")
oStruT5S  	:= FWFormStruct(2,"T5S")
oStruT88	:= FwFormStruct(2,"T88")
oStruC9J 	:= FWFormStruct(2,"C9J")
oStruT3H 	:= FWFormStruct(2,"T3H")
If TafLayESoc("02_04_02")
	oStruV1M 	:= FWFormStruct(2,"V1M")
	oStruV1N 	:= FWFormStruct(2,"V1N")
EndIf
oView    	:= FWFormView():New()

cCmpFil  	:= ""
cCmpFilp  	:= ""
cCmpFild	:= ""
cCmpFils 	:= ""
cCmpFilv  	:= ""
cCmpFilq  	:= ""
cCmpFilt 	:= ""
cCmpFilc 	:= ""

aCmpGrp   	:= {}
nI  		:= 0

oView:SetModel(oModel)
oView:SetContinuousForm(.T.)

/*-----------------------------------------------------------------------------------
							Estrutura da View 
-------------------------------------------------------------------------------------*/

oStruT16:SetProperty( "T16_SEQUEN"	, MVC_VIEW_ORDEM, "05" )
oStruT16:SetProperty( "T16_CPFDEP"	, MVC_VIEW_ORDEM, "06" )
oStruT16:SetProperty( "T16_DTNDEP"	, MVC_VIEW_ORDEM, "07" )
oStruT16:SetProperty( "T16_NOMDEP"	, MVC_VIEW_ORDEM, "08" )
oStruT16:SetProperty( "T16_VPGDEP"	, MVC_VIEW_ORDEM, "10" )
oStruT16:SetProperty( "T16_TPDEP"	, MVC_VIEW_ORDEM, "19" )
oStruT16:SetProperty( "T16_DTPDE"	, MVC_VIEW_ORDEM, "20" )

//----------------------------Desligamento
//Informações de Identificação do Trabalhador e do Vínculo
cCmpFil  := "CMD_ID|CMD_VERSAO|CMD_FUNC|CMD_DFUNC|"

//Informações Relativas ao Desligamento do Vínculo
If TafLayESoc("02_04_02")
	cCmpFild := "CMD_MOTDES|CMD_DMOTDE|CMD_DTDESL|CMD_INDPAG|CMD_TERAPI|CMD_PENALI|CMD_PERALI|CMD_VLPALI|CMD_NRATES|CMD_NRPROC|CMD_INDCUM|CMD_QTDDIA|CMD_PROCCS|CMD_DPROCC|"
Else
	cCmpFild := "CMD_MOTDES|CMD_DMOTDE|CMD_DTDESL|CMD_INDPAG|CMD_TERAPI|CMD_PENALI|CMD_PERALI|CMD_VLPALI|CMD_NRATES|CMD_NRPROC|CMD_INDCUM|CMD_OBSERV|"
EndIf
//Sucessão do Vínculo Trabalhista
cCmpFils := "CMD_CNPJSU|"

//Informações sobre a 'Quarentena' Remunerada de Trabalhador Desligado
cCmpFilq := "CMD_DTQUA|"

//Informações sobre a Transferência de Titularidade
cCmpFilt := "CMD_CPFSUB|CMD_DTNSTI|"

//Informações sobre operação de crédito consignado com garantia de FGTS
If !TafLayESoc("02_04_02")
	cCmpFilc := "CMD_INDCSG|CMD_INSCSG|CMD_NRCONT|"
EndIf

cCmpFil := cCmpFil + cCmpFild + cCmpFils + cCmpFilq + cCmpFilt + cCmpFilc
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
oStruCMD:AddGroup("GRP_DESLIG_05", STR0043, "", 1 ) //"Transferência de Titularidade"
oStruCMD:AddGroup("GRP_DESLIG_06", STR0044, "", 1 ) //"Crédito Consignado com Garantia de FGTS"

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

aCmpGrp := StrToKArr( cCmpFilt, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCMD:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_DESLIG_05" )
Next nI

aCmpGrp := StrToKArr( cCmpFilc, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCMD:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_DESLIG_06" )
Next nI

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruCMDp,"CMD")
EndIf

/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/

//##########################Fields##########################
oView:AddField( 'VIEW_CMD' , oStruCMD,  'MODEL_CMD' )
oView:AddField( 'VIEW_CMDp', oStruCMDp, 'MODEL_CMD' )

If FindFunction("TafNmFolder")
	oView:EnableTitleView( 'VIEW_CMDp', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"  
EndIf 

oView:AddField('VIEW_CMDv', oStruCMDv, 'MODEL_CMD' )

//##########################Grids##########################
oView:AddGrid( 'VIEW_T06' , oStruT06, 'MODEL_T06' )

oView:AddGrid( 'VIEW_T3G' , oStruT3G, 'MODEL_T3G' )

oView:AddGrid( 'VIEW_T05' , oStruT05, 'MODEL_T05' )

oView:AddGrid( 'VIEW_T15' , oStruT15, 'MODEL_T15' )
oView:EnableTitleView("VIEW_T15", STR0040) //"Detalhamento das Operadoras" 

oView:AddGrid( 'VIEW_T16' , oStruT16, 'MODEL_T16' )
oView:AddIncrementField( 'VIEW_T16', 'T16_SEQUEN' ) 
oView:EnableTitleView("VIEW_T16", STR0033) //'Dependente do plano privado de saúde'  

oView:AddGrid( 'VIEW_T5I' , oStruT5I, 'MODEL_T5I' )
oView:EnableTitleView("VIEW_T5I", STR0041) //"Identificação ADC"  

oView:AddGrid( 'VIEW_T5J' , oStruT5J, 'MODEL_T5J' )
oView:EnableTitleView("VIEW_T5J", STR0042) //"Identificação do Período" 

oView:AddGrid( 'VIEW_T5Q' , oStruT5Q, 'MODEL_T5Q' )
oView:EnableTitleView("VIEW_T5Q", STR0026) //"Estabelecimento/Lotação"  

oView:AddGrid( 'VIEW_T5S' , oStruT5S, 'MODEL_T5S' )
oView:EnableTitleView("VIEW_T5S", STR0027) //Detalhamento Verbas Rescisórias

oView:AddGrid( "VIEW_T88" , oStruT88, "MODEL_T88" )

oView:AddGrid( 'VIEW_C9J' , oStruC9J, 'MODEL_C9J' )
oView:EnableTitleView("VIEW_C9J", STR0031) //"Remuneração Outras Empresas" 

oView:AddGrid( 'VIEW_T3H' , oStruT3H, 'MODEL_T3H' )
If TafLayESoc("02_04_02")
	oView:AddGrid( 'VIEW_V1M' , oStruV1M, 'MODEL_V1M' )
	oView:AddIncrementField( "VIEW_V1M", "V1M_CODOBS" )
	oView:EnableTitleView("VIEW_V1M", STR0049 ) //"Observações sobre o Desligamento" 
	
	oView:AddGrid( 'VIEW_V1N' , oStruV1N, 'MODEL_V1N' )
	oView:EnableTitleView("VIEW_V1N", STR0050 ) //"Informações sobre operação de crédito consignado com garantia de FGTS" 
EndIf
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

If TafLayESoc("02_04_02")
	oView:CreateHorizontalBox( 'CMD',56,,, 'FOLDER_VERBRESC', 'ABA01' ) 
	oView:CreateHorizontalBox( 'V1M',22,,, 'FOLDER_VERBRESC', 'ABA01' ) 
	oView:CreateHorizontalBox( 'V1N',22,,, 'FOLDER_VERBRESC', 'ABA01' ) 
Else
	oView:CreateHorizontalBox( 'CMD',100,,, 'FOLDER_VERBRESC', 'ABA01' ) 
EndIf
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
////////////Período Apuração
oView:AddSheet("FOLDER_PERIODOS","ABA01",STR0036) //"Período Apuração"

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
oView:AddSheet("FOLDER_PERIODOS","ABA02",STR0037) //"Periodo Apuração"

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
////////////Informações da convocação para trabalho intermitente
oView:AddSheet( "FOLDER_PERIODOS", "ABA03", STR0045 ) //"Informações da convocação para trabalho intermitente"

oView:CreateHorizontalBox( "T88", 100,,, "FOLDER_PERIODOS", "ABA03" )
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
If FindFunction("TafNmFolder")
	oView:AddSheet( 'FOLDER_PRINCIPAL', "ABA02", TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet( 'FOLDER_PRINCIPAL', 'ABA02', STR0022 ) //"Protocolo
EndIf 

oView:CreateHorizontalBox( 'CMDp', 100,,, 'FOLDER_PRINCIPAL', 'ABA02' )
//*****************************************************************

///////////////////////////////////////////////////////////////////////////

oView:SetOwnerView("VIEW_CMD" 	,"CMD"  )
oView:SetOwnerView("VIEW_CMDp"	,"CMDp" )
oView:SetOwnerView("VIEW_CMDv"	,"CMDv" )
oView:SetOwnerView("VIEW_T06" 	,"T06"  )
oView:SetOwnerView("VIEW_T3G" 	,"T3G"  )
oView:SetOwnerView("VIEW_T05" 	,"T05"  )
oView:SetOwnerView("VIEW_T15" 	,"T15"	 )
oView:SetOwnerView("VIEW_T16" 	,"T16"	 )
oView:SetOwnerView("VIEW_T5I" 	,"T5I"  )
oView:SetOwnerView("VIEW_T5J" 	,"T5J"  )
oView:SetOwnerView("VIEW_T5Q"	,"T5Q"  )
oView:SetOwnerView("VIEW_T5S"	,"T5S"  )
oView:SetOwnerView("VIEW_T88"	,"T88"  )
oView:SetOwnerView("VIEW_C9J" 	,"C9J"  )
oView:SetOwnerView("VIEW_T3H" 	,"T3H"  )
If TafLayESoc("02_04_02")
	oView:SetOwnerView("VIEW_V1M" 	,"V1M"  )
	oView:SetOwnerView("VIEW_V1N" 	,"V1N"  )
EndIf

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCMD,"CMD")

	oStruT3H:RemoveField('T3H_IDSUSP')
	oStruC9J:RemoveField('C9J_NOMEVE')
	oStruT3H:RemoveField('T3H_NOMEVE')
	oStruT15:RemoveField('T15_NOMEVE')
	oStruT16:RemoveField('T16_NOMEVE')
	If TafLayESoc("02_04_02")
		oStruV1M:RemoveField('V1M_NOMEVE')
		oStruV1N:RemoveField('V1N_NOMEVE')
	EndIf
	oStruT88:RemoveField('T88_IDCODC')
EndIf

Return( oView )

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

Local oModelCMD	as object
Local oModelT06	as object
Local oModelT3G	as object
Local oModelT05	as object
Local oModelT15	as object
Local oModelT16	as object
Local oModelT5I	as object
Local oModelT5J	as object
Local oModelT5Q	as object
Local oModelT5S	as object
Local oModelT88	as object
Local oModelC9J	as object
Local oModelT3H	as object
Local oModelV1M	as object
Local oModelV1N	as object

Local cVerAnt		as character
Local cProtocolo	as character
Local cVersao		as character
Local cChvRegAnt	as character
Local cEvento		as character

Local nOperation	as numeric
Local nI			as numeric
Local nJ			as numeric
Local nK			as numeric
Local nL			as numeric
Local nlI  		as numeric
Local nlY  		as numeric
Local nT06			as numeric
Local nT06Add 	as numeric
Local nT3G			as numeric 
Local nT3GAdd 	as numeric
Local nT05 		as numeric 
Local nT05Add 	as numeric
Local nT15 		as numeric
Local nT15Add 	as numeric
Local nT16 		as numeric
Local nT16Add 	as numeric
Local nT5I 		as numeric
Local nT5IAdd 	as numeric
Local nT5J 		as numeric
Local nT5JAdd 	as numeric
Local nT5Q 		as numeric
Local nT5QAdd 	as numeric
Local nT5S 		as numeric
Local nT5SAdd 	as numeric
Local nT88 		as numeric
Local nT88Add 	as numeric
Local nC9J 		as numeric
Local nC9JAdd 	as numeric
Local nT3H 		as numeric
Local nT3HAdd 	as numeric
Local nV1M 		as numeric
Local nV1MAdd 	as numeric
Local nV1N 		as numeric
Local nV1NAdd 	as numeric

Local aGrava		as array
Local aGravaT06	as array
Local aGravaT3G	as array
Local aGravaT05	as array
Local aGravaT15	as array
Local aGravaT16	as array
Local aGravaT5I	as array
Local aGravaT5J	as array
Local aGravaT5Q	as array
Local aGravaT5S	as array
Local aGravaT88	as array
Local aGravaC9J	as array
Local aGravaT3H	as array
Local aGravaV1M	as array
Local aGravaV1N	as array

Local lRetorno	as logical

oModelCMD	:=	Nil
oModelT06	:=	Nil
oModelT3G	:=	Nil
oModelT05	:=	Nil
oModelT15	:=	Nil
oModelT16	:=	Nil
oModelT5I	:=	Nil
oModelT5J	:=	Nil
oModelT5Q	:=	Nil
oModelT5S	:=	Nil
oModelT88	:=	Nil
oModelC9J	:=	Nil
oModelT3H	:=	Nil
oModelV1M	:=	Nil
oModelV1N	:=	Nil

cVerAnt	:=	""
cProtocolo	:=	""
cVersao	:=	""
cChvRegAnt	:=	""
cEvento	:=	""

nOperation	:=	oModel:GetOperation()
nI			:=	0
nJ			:=	0
nK			:=	0
nL			:=	0
nlI  		:= 	0 
nlY  		:= 	0 
nT06		:= 	0 
nT06Add 	:= 	0 
nT3G		:= 	0  
nT3GAdd 	:= 	0 
nT05 		:= 	0  
nT05Add 	:= 	0 
nT15 		:= 	0 
nT15Add 	:= 	0 
nT16 		:= 	0 
nT16Add 	:= 	0 
nT5I 		:= 	0 
nT5IAdd 	:= 	0 
nT5J 		:= 	0 
nT5JAdd 	:= 	0 
nT5Q 		:= 	0 
nT5QAdd 	:= 	0 
nT5S 		:= 	0 
nT5SAdd 	:= 	0 
nT88 		:= 	0
nT88Add	:=	0
nC9J 		:= 	0
nC9JAdd 	:= 	0 
nT3H 		:= 	0 
nT3HAdd 	:= 	0
nV1M 		:= 	0 
nV1MAdd 	:= 	0
nV1N 		:= 	0 
nV1NAdd 	:= 	0
 
aGrava		:=	{}
aGravaT06	:=	{}
aGravaT3G	:=	{}
aGravaT05	:=	{}
aGravaT15	:=	{}
aGravaT16	:=	{}
aGravaT5I	:=	{}
aGravaT5J	:=	{}
aGravaT5Q	:=	{}
aGravaT5S	:=	{}
aGravaT88	:=	{}
aGravaC9J	:=	{}
aGravaT3H	:=	{}
aGravaV1M	:=	{}
aGravaV1N	:=	{}

lRetorno	:=	.T.

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT

		oModel:LoadValue( "MODEL_CMD", "CMD_VERSAO", xFunGetVer() )

		oModelT06 := oModel:GetModel( "MODEL_T06" )

		For nI := 1 to oModelT06:Length()
			oModelT06:GoLine( nI )

			If !oModelT06:IsEmpty() .and. !oModelT06:IsDeleted()
				oModelT3G := oModel:GetModel( "MODEL_T3G" )

				For nJ := 1 to oModelT3G:Length()
					oModelT3G:GoLine( nJ )

					If !oModelT3G:IsEmpty() .and. !oModelT3G:IsDeleted()
						oModelT15 := oModel:GetModel( "MODEL_T15" )

						For nK := 1 to oModelT15:Length()
							oModelT15:GoLine( nK )

							If !oModelT15:IsEmpty() .and. !oModelT15:IsDeleted()
								oModelT15:LoadValue( "T15_NOMEVE", "S2299" )
							EndIf

							oModelT16 := oModel:GetModel( "MODEL_T16" )

							For nL := 1 to oModelT16:Length()
								oModelT16:GoLine( nL )

								If !oModelT16:IsEmpty() .and. !oModelT16:IsDeleted()
									oModelT16:LoadValue( "T16_NOMEVE", "S2299" )
								EndIf
							Next nL
						Next nK
					EndIf
				Next nJ
			EndIf
		Next nI

		oModelC9J := oModel:GetModel( "MODEL_C9J" )
		For nI := 1 to oModelC9J:Length()
			oModelC9J:GoLine( nI )
			If !oModelC9J:IsEmpty() .and. !oModelC9J:IsDeleted()
				oModelC9J:LoadValue( "C9J_NOMEVE", "S2299" )
			EndIf
		Next nI

		oModelT3H := oModel:GetModel( "MODEL_T3H" )
		For nI := 1 to oModelT3H:Length()
			oModelT3H:GoLine( nI )
			If !oModelT3H:IsEmpty() .and. !oModelT3H:IsDeleted()
				oModelT3H:LoadValue( "T3H_NOMEVE", "S2299" )
			EndIf
		Next nI
		
		If TafLayESoc("02_04_02")
			oModelV1M := oModel:GetModel( "MODEL_V1M" )
			For nI := 1 to oModelV1M:Length()
				oModelV1M:GoLine( nI )
				If !oModelV1M:IsEmpty() .and. !oModelV1M:IsDeleted()
					oModelV1M:LoadValue( "V1M_NOMEVE", "S2299" )
				EndIf
			Next nI
	
			oModelV1N := oModel:GetModel( "MODEL_V1N" )
			For nI := 1 to oModelV1N:Length()
				oModelV1N:GoLine( nI )
				If !oModelV1N:IsEmpty() .and. !oModelV1N:IsDeleted()
					oModelV1N:LoadValue( "V1N_NOMEVE", "S2299" )
				EndIf
			Next nI
		EndIf
		
		FWFormCommit( oModel )

	ElseIf nOperation == MODEL_OPERATION_UPDATE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CMD->( DbSetOrder( 3 ) )
		If lGoExtemp .OR. CMD->( MsSeek( xFilial( 'CMD' ) + M->CMD_ID + '1' ) )

			If Empty( CMD->CMD_STATUS )
				oModelT06 := oModel:GetModel( "MODEL_T06" )

				For nI := 1 to oModelT06:Length()
					oModelT06:GoLine( nI )

					If !oModelT06:IsEmpty() .and. !oModelT06:IsDeleted()
						oModelT3G := oModel:GetModel( "MODEL_T3G" )

						For nJ := 1 to oModelT3G:Length()
							oModelT3G:GoLine( nJ )

							If !oModelT3G:IsEmpty() .and. !oModelT3G:IsDeleted()
								oModelT15 := oModel:GetModel( "MODEL_T15" )

								For nK := 1 to oModelT15:Length()
									oModelT15:GoLine( nK )

									If !oModelT15:IsEmpty() .and. !oModelT15:IsDeleted()
										oModelT15:LoadValue( "T15_NOMEVE", "S2299" )
									EndIf

									oModelT16 := oModel:GetModel( "MODEL_T16" )

									For nL := 1 to oModelT16:Length()
										oModelT16:GoLine( nL )

										If !oModelT16:IsEmpty() .and. !oModelT16:IsDeleted()
											oModelT16:LoadValue( "T16_NOMEVE", "S2299" )
										EndIf
									Next nL
								Next nK
							EndIf
						Next nJ
					EndIf
				Next nI

				oModelC9J := oModel:GetModel( "MODEL_C9J" )
				For nI := 1 to oModelC9J:Length()
					oModelC9J:GoLine( nI )
					If !oModelC9J:IsEmpty() .and. !oModelC9J:IsDeleted()
						oModelC9J:LoadValue( "C9J_NOMEVE", "S2299" )
					EndIf
				Next nI

				oModelT3H := oModel:GetModel( "MODEL_T3H" )
				For nI := 1 to oModelT3H:Length()
					oModelT3H:GoLine( nI )
					If !oModelT3H:IsEmpty() .and. !oModelT3H:IsDeleted()
						oModelT3H:LoadValue( "T3H_NOMEVE", "S2299" )
					EndIf
				Next nI
				
				If TafLayESoc("02_04_02")
					oModelV1M := oModel:GetModel( "MODEL_V1M" )
					For nI := 1 to oModelV1M:Length()
						oModelV1M:GoLine( nI )
						If !oModelV1M:IsEmpty() .and. !oModelV1M:IsDeleted()
							oModelV1M:LoadValue( "V1M_NOMEVE", "S2299" )
						EndIf
					Next nI
			
					oModelV1N := oModel:GetModel( "MODEL_V1N" )
					For nI := 1 to oModelV1N:Length()
						oModelV1N:GoLine( nI )
						If !oModelV1N:IsEmpty() .and. !oModelV1N:IsDeleted()
							oModelV1N:LoadValue( "V1N_NOMEVE", "S2299" )
						EndIf
					Next nI
				EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf CMD->CMD_STATUS == "4"

				oModelCMD  := oModel:GetModel( "MODEL_CMD" )
				oModelT06  := oModel:GetModel( "MODEL_T06" )
				oModelT3G  := oModel:GetModel( "MODEL_T3G" )
				oModelT05  := oModel:GetModel( "MODEL_T05" )
				oModelT15  := oModel:GetModel( "MODEL_T15" )
				oModelT16  := oModel:GetModel( "MODEL_T16" )
				oModelT5I  := oModel:GetModel( "MODEL_T5I" )
				oModelT5J  := oModel:GetModel( "MODEL_T5J" )
				oModelT5Q  := oModel:GetModel( "MODEL_T5Q" )
				oModelT5S  := oModel:GetModel( "MODEL_T5S" )
				oModelT88  := oModel:GetModel( "MODEL_T88" )
				oModelC9J  := oModel:GetModel( "MODEL_C9J" )
				oModelT3H  := oModel:GetModel( "MODEL_T3H" )
				oModelV1M  := oModel:GetModel( "MODEL_V1M" )
				oModelV1N  := oModel:GetModel( "MODEL_V1N" )
					
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt   	:= oModelCMD:GetValue( "CMD_VERSAO" )
				cProtocolo	:= oModelCMD:GetValue( "CMD_PROTUL" )
				cEvento	:= oModelCMD:GetValue( "CMD_EVENTO" )
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To 1
					For nlY := 1 To Len( oModelCMD:aDataModel[ nlI ] )
						Aadd( aGrava, { oModelCMD:aDataModel[ nlI, nlY, 1 ], oModelCMD:aDataModel[ nlI, nlY, 2 ] } )
					Next
				Next
				
				//T06
				If T06->(MsSeek(xFilial("T06")+CMD->(CMD_ID + CMD_VERSAO) ) )
					For nT06 := 1 To oModel:GetModel( 'MODEL_T06' ):Length()
						oModel:GetModel( 'MODEL_T06' ):GoLine(nT06)
						
						If !oModel:GetModel( 'MODEL_T06' ):IsDeleted()
							aAdd (aGravaT06 ,{oModelT06:GetValue('T06_IDEDMD')})
							
							
							//T3G		  		
							For nT3G := 1 to oModel:GetModel( "MODEL_T3G" ):Length()
								oModel:GetModel( "MODEL_T3G" ):GoLine(nT3G)
								If !oModel:GetModel( 'MODEL_T3G' ):IsEmpty()
									If !oModel:GetModel( "MODEL_T3G" ):IsDeleted()
										aAdd (aGravaT3G ,{oModelT06:GetValue('T06_IDEDMD'),;
											oModelT3G:GetValue('T3G_ESTABE'),;
											oModelT3G:GetValue('T3G_LOTTRB'),;
											oModelT3G:GetValue('T3G_GRAUEX'),;
											oModelT3G:GetValue('T3G_INDCSU')})
														  
														  
										//T05		  		
										For nT05 := 1 to oModel:GetModel( "MODEL_T05" ):Length()
											oModel:GetModel( "MODEL_T05" ):GoLine(nT05)
											If !oModel:GetModel( 'MODEL_T05' ):IsEmpty()
												If !oModel:GetModel( "MODEL_T05" ):IsDeleted()
													aAdd (aGravaT05 ,{oModelT06:GetValue('T06_IDEDMD'),;
														oModelT3G:GetValue('T3G_ESTABE'),;
														oModelT3G:GetValue('T3G_LOTTRB'),;
														oModelT05:GetValue('T05_CODRUB'),;
														oModelT05:GetValue('T05_QTDRUB'),;
														oModelT05:GetValue('T05_FATRUB'),;
														oModelT05:GetValue('T05_VLRUNI'),;
														oModelT05:GetValue('T05_VLRRUB')})
										  
												EndIf
											EndIf
										Next nT05
																												
										//T15		  		
										For nT15 := 1 to oModel:GetModel( "MODEL_T15" ):Length()
											oModel:GetModel( "MODEL_T15" ):GoLine(nT15)
											If !oModel:GetModel( 'MODEL_T15' ):IsEmpty()
												If !oModel:GetModel( "MODEL_T15" ):IsDeleted()
													aAdd (aGravaT15 ,{oModelT06:GetValue('T06_IDEDMD'),;
														oModelT3G:GetValue('T3G_ESTABE'),;
														oModelT3G:GetValue('T3G_LOTTRB'),;
														oModelT15:GetValue('T15_CNPJOP'),;
														oModelT15:GetValue('T15_REGANS'),;
														oModelT15:GetValue('T15_VLPGTI')})
													
													
													//T16
													For nT16 := 1 to oModel:GetModel( "MODEL_T16" ):Length()
														oModel:GetModel( "MODEL_T16" ):GoLine(nT16)
														If !oModel:GetModel( 'MODEL_T16' ):IsEmpty()
															If !oModel:GetModel( "MODEL_T16" ):IsDeleted()
																aAdd (aGravaT16 ,{oModelT06:GetValue('T06_IDEDMD'),;
																	oModelT3G:GetValue('T3G_ESTABE'),;
																	oModelT3G:GetValue('T3G_LOTTRB'),;
																	oModelT15:GetValue('T15_CNPJOP'),;
																	oModelT15:GetValue('T15_REGANS'),;
																	oModelT16:GetValue('T16_SEQUEN'),;
																	oModelT16:GetValue('T16_CPFDEP'),;
																	oModelT16:GetValue('T16_DTNDEP'),;
																	oModelT16:GetValue('T16_NOMDEP'),;
																	oModelT16:GetValue('T16_VPGDEP'),;
																	oModelT16:GetValue('T16_TPDEP')})
															EndIf
														EndIf
													Next nT16
												EndIf
											EndIf
										Next nT15
									EndIf
								EndIf
							Next nT3G
							

							//T5I
							For nT5I := 1 To oModel:GetModel( 'MODEL_T5I' ):Length()
								oModel:GetModel( 'MODEL_T5I' ):GoLine(nT5I)
								If !oModel:GetModel( 'MODEL_T5I' ):IsDeleted()
									aAdd (aGravaT5I ,{oModelT06:GetValue('T06_IDEDMD')	,;
										oModelT5I:GetValue('T5I_DTACCO')	,;
										oModelT5I:GetValue('T5I_TPACCO') 	,;
										oModelT5I:GetValue('T5I_DTEFAC')  ,;
										oModelT5I:GetValue('T5I_DSC')		,;
										oModelT5I:GetValue('T5I_COMPAC')  })
													  
									//T5J		  		
									For nT5J := 1 to oModel:GetModel( "MODEL_T5J" ):Length()
										oModel:GetModel( "MODEL_T5J" ):GoLine(nT5J)
										If !oModel:GetModel( 'MODEL_T5J' ):IsEmpty()
											If !oModel:GetModel( "MODEL_T5J" ):IsDeleted()
												aAdd (aGravaT5J ,{oModelT06:GetValue('T06_IDEDMD')	,;
													oModelT5I:GetValue('T5I_DTACCO')	,;
													oModelT5I:GetValue('T5I_TPACCO') 	,;
													oModelT5J:GetValue('T5J_PERREF')  })
												
												//T5Q		  		
												For nT5Q := 1 to oModel:GetModel( "MODEL_T5Q" ):Length()
													oModel:GetModel( "MODEL_T5Q" ):GoLine(nT5Q)
													If !oModel:GetModel( 'MODEL_T5Q' ):IsEmpty()
														If !oModel:GetModel( 'MODEL_T5Q' ):IsDeleted()
															aAdd (aGravaT5Q ,{oModelT06:GetValue('T06_IDEDMD')	,;
																oModelT5I:GetValue('T5I_DTACCO')	,;
																oModelT5I:GetValue('T5I_TPACCO') 	,;
																oModelT5J:GetValue('T5J_PERREF')	,;
																oModelT5Q:GetValue('T5Q_ESTABE')	,;
																oModelT5Q:GetValue('T5Q_LOTTRB')	,;
																oModelT5Q:GetValue('T5Q_GRAUEX')	,;
																oModelT5Q:GetValue('T5Q_INDCSU')	})
												  
															//T5S			  		
															For nT5S := 1 to oModel:GetModel( "MODEL_T5S" ):Length()
																oModel:GetModel( "MODEL_T5S" ):GoLine(nT5S)
																If !oModel:GetModel( 'MODEL_T5S' ):IsEmpty()
																	If !oModel:GetModel( "MODEL_T5S" ):IsDeleted()
																		aAdd (aGravaT5S ,{oModelT06:GetValue('T06_IDEDMD')	,;
																			oModelT5I:GetValue('T5I_DTACCO')	,;
																			oModelT5I:GetValue('T5I_TPACCO') 	,;
																			oModelT5J:GetValue('T5J_PERREF')	,;
																			oModelT5Q:GetValue('T5Q_ESTABE')	,;
																			oModelT5Q:GetValue('T5Q_LOTTRB')	,;
																			oModelT5S:GetValue('T5S_CODRUB')  ,;
																			oModelT5S:GetValue('T5S_QTDRUB')	,;
																			oModelT5S:GetValue('T5S_FATRUB')	,;
																			oModelT5S:GetValue('T5S_VLRUNI')	,;
																			oModelT5S:GetValue('T5S_VLRRUB')	})
															
																		
																	EndIf
																EndIf
															Next nT5S
														EndIf
													EndIf
												Next nT5Q
											EndIf
										EndIf
									Next nT5J
								EndIf
							Next nT5I

							//T88
							For nT88 := 1 to oModel:GetModel( "MODEL_T88" ):Length()
								oModel:GetModel( "MODEL_T88" ):GoLine( nT88 )
								If !oModel:GetModel( "MODEL_T88" ):IsEmpty() .and. !oModel:GetModel( "MODEL_T88" ):IsDeleted()
									aAdd( aGravaT88, {	oModelT06:GetValue( "T06_IDEDMD" ),;
										oModelT88:GetValue( "T88_IDCODC" ) } )
								EndIf
							Next nT88

						EndIf
					Next nT06
				EndIf
				
				//C9J				
				For nC9J := 1 To oModel:GetModel( 'MODEL_C9J' ):Length()
					oModel:GetModel( 'MODEL_C9J' ):GoLine(nC9J)
					
					If !oModel:GetModel( 'MODEL_C9J' ):IsDeleted()
						aAdd (aGravaC9J,{	oModelC9J:GetValue('C9J_TPINSC')	,;
							oModelC9J:GetValue('C9J_NRINSC')	,;
							oModelC9J:GetValue('C9J_VLREMU')	,;
							oModelC9J:GetValue('C9J_CODCAT')	})
					EndIf
				Next nC9J
				
				For nT3H := 1 To oModel:GetModel( 'MODEL_T3H' ):Length()
					oModel:GetModel( 'MODEL_T3H' ):GoLine(nT3H)
					
					If !oModel:GetModel( 'MODEL_T3H' ):IsDeleted()
						aAdd (aGravaT3H ,{	oModelT3H:GetValue('T3H_TPTRIB') ,;
							oModelT3H:GetValue('T3H_IDPROC') ,;
							oModelT3H:GetValue('T3H_CODSUS') ,;
							oModelT3H:GetValue('T3H_IDSUSP') })
					EndIf
				Next nT3H
				
				If TafLayESoc("02_04_02")
					For nV1M := 1 To oModel:GetModel( 'MODEL_V1M' ):Length()
						oModel:GetModel( 'MODEL_V1M' ):GoLine(nV1M)
						
						If !oModel:GetModel( 'MODEL_V1M' ):IsDeleted()
							aAdd (aGravaV1M ,{	oModelV1M:GetValue('V1M_CODOBS') ,;
													oModelV1M:GetValue('V1M_OBSERV') })
						EndIf
					Next nV1M
					
					For nV1N := 1 To oModel:GetModel( 'MODEL_V1N' ):Length()
						oModel:GetModel( 'MODEL_V1N' ):GoLine(nV1N)
						
						If !oModel:GetModel( 'MODEL_V1N' ):IsDeleted()
							aAdd (aGravaV1N ,{	oModelV1N:GetValue('V1N_INSCSG') ,;
								oModelV1N:GetValue('V1N_NRCONT') })
						EndIf
					Next nV1N
				EndIf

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
				For nlI := 1 To Len( aGrava )
					oModel:LoadValue( 'MODEL_CMD', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
				Next

				// T06
				For nT06 := 1 to Len( aGravaT06 )
								
					oModel:GetModel( 'MODEL_T06' ):LVALID	:= .T.
					
					If nT06 > 1
						oModel:GetModel( "MODEL_T06" ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_T06", "T06_IDEDMD", aGravaT06[nT06][1] )

					//T3G
					nT3GAdd := 1
					For nT3G := 1 to Len( aGravaT3G )
						If  aGravaT3G[nT3G][1] == aGravaT06[nT06][1]
							oModel:GetModel( 'MODEL_T3G' ):LVALID := .T.
							
							If nT3GAdd > 1
								oModel:GetModel( "MODEL_T3G" ):AddLine()
							EndIf
							
							oModel:LoadValue( "MODEL_T3G", "T3G_ESTABE", aGravaT3G[nT3G][2] )
							oModel:LoadValue( "MODEL_T3G", "T3G_LOTTRB", aGravaT3G[nT3G][3] )
							oModel:LoadValue( "MODEL_T3G", "T3G_GRAUEX", aGravaT3G[nT3G][4] )
							oModel:LoadValue( "MODEL_T3G", "T3G_INDCSU", aGravaT3G[nT3G][5] )
							

							//T05
							nT05Add := 1
							For nT05 := 1 to Len( aGravaT05 )
								If  aGravaT05[nT05][1] == aGravaT3G[nT3G][1] .AND.;
										aGravaT05[nT05][2] == aGravaT3G[nT3G][2] .AND.;
										aGravaT05[nT05][3] == aGravaT3G[nT3G][3]
																		
									oModel:GetModel( 'MODEL_T05' ):LVALID := .T.
									
									If nT05Add > 1
										oModel:GetModel( "MODEL_T05" ):AddLine()
									EndIf
									
									oModel:LoadValue( "MODEL_T05", "T05_CODRUB", aGravaT05[nT05][4] )
									oModel:LoadValue( "MODEL_T05", "T05_QTDRUB", aGravaT05[nT05][5] )
									oModel:LoadValue( "MODEL_T05", "T05_FATRUB", aGravaT05[nT05][6] )
									oModel:LoadValue( "MODEL_T05", "T05_VLRUNI", aGravaT05[nT05][7] )
									oModel:LoadValue( "MODEL_T05", "T05_VLRRUB", aGravaT05[nT05][8] )
									
									nT05Add++
								EndIf
							Next nT05
							

							//T15 
							nT15Add := 1
							For nT15 := 1 to Len( aGravaT15 )
								If  aGravaT15[nT15][1] == aGravaT3G[nT3G][1] .AND.;
										aGravaT15[nT15][2] == aGravaT3G[nT3G][2] .AND.;
										aGravaT15[nT15][3] == aGravaT3G[nT3G][3]
									
									oModel:GetModel( 'MODEL_T15' ):LVALID := .T.
									
									If nT15Add > 1
										oModel:GetModel( "MODEL_T15" ):AddLine()
									EndIf
									
									oModel:LoadValue( "MODEL_T15", "T15_CNPJOP",	aGravaT15[nT15][4] )
									oModel:LoadValue( "MODEL_T15", "T15_REGANS",	aGravaT15[nT15][5] )
									oModel:LoadValue( "MODEL_T15", "T15_VLPGTI",	aGravaT15[nT15][6] )
									oModel:LoadValue( "MODEL_T15", "T15_NOMEVE" ,	"S2299" )
									
									//T16
									nT16Add := 1
									For nT16 := 1 to Len( aGravaT16 )
										If  aGravaT16[nT16][1] == aGravaT15[nT15][1] .AND.;
												aGravaT16[nT16][2] == aGravaT15[nT15][2] .AND.;
												aGravaT16[nT16][3] == aGravaT15[nT15][3] .AND.;
												aGravaT16[nT16][4] == aGravaT15[nT15][4] .AND.;
												aGravaT16[nT16][5] == aGravaT15[nT15][5]
											
											oModel:GetModel( 'MODEL_T16' ):LVALID := .T.
											
											If nT16Add > 1
												oModel:GetModel( "MODEL_T16" ):AddLine()
											EndIf

											oModel:LoadValue( "MODEL_T16", "T16_SEQUEN",	aGravaT16[nT16][6] )
											oModel:LoadValue( "MODEL_T16", "T16_CPFDEP",	aGravaT16[nT16][7] )
											oModel:LoadValue( "MODEL_T16", "T16_DTNDEP",	aGravaT16[nT16][8] )
											oModel:LoadValue( "MODEL_T16", "T16_NOMDEP",	aGravaT16[nT16][9] )
											oModel:LoadValue( "MODEL_T16", "T16_VPGDEP",	aGravaT16[nT16][10] )
											oModel:LoadValue( "MODEL_T16", "T16_TPDEP" ,	aGravaT16[nT16][11] )
											oModel:LoadValue( "MODEL_T16", "T16_NOMEVE" ,	"S2299" )
											
											nT16Add++
										EndIf
									Next nT16
									
									nT15Add++
								EndIf
							Next nT15
									
							nT3GAdd++
						EndIf
					Next nT3G
					
					//T5I
					nT5IAdd := 1
					For nT5I := 1 to Len( aGravaT5I )
						If  aGravaT5I[nT5I][1] == aGravaT06[nT06][1]
							oModel:GetModel( 'MODEL_T5I' ):LVALID	:= .T.
							
							If nT5IAdd > 1
								oModel:GetModel( "MODEL_T5I" ):AddLine()
							EndIf
							
							oModel:LoadValue( "MODEL_T5I", "T5I_DTACCO",	aGravaT5I[nT5I][2] )
							oModel:LoadValue( "MODEL_T5I", "T5I_TPACCO",	aGravaT5I[nT5I][3] )
							oModel:LoadValue( "MODEL_T5I", "T5I_DTEFAC",	aGravaT5I[nT5I][4] )
							oModel:LoadValue( "MODEL_T5I", "T5I_DSC"   ,	aGravaT5I[nT5I][5] )
							oModel:LoadValue( "MODEL_T5I", "T5I_COMPAC",	aGravaT5I[nT5I][6] )
							
							//T5J
							nT5JAdd := 1
							For nT5J := 1 to Len( aGravaT5J )
								If  aGravaT5J[nT5J][1] == aGravaT5I[nT5I][1] .AND.;
										aGravaT5J[nT5J][2] == aGravaT5I[nT5I][2] .AND.;
										aGravaT5J[nT5J][3] == aGravaT5I[nT5I][3]
									
									oModel:GetModel( 'MODEL_T5J' ):LVALID := .T.
									
									If nT5JAdd > 1
										oModel:GetModel( "MODEL_T5J" ):AddLine()
									EndIf
									
									oModel:LoadValue( "MODEL_T5J", "T5J_PERREF", aGravaT5J[nT5J][4] )
							
									//T5Q
									nT5QAdd := 1
									For nT5Q := 1 to Len( aGravaT5Q )
										If  aGravaT5Q[nT5Q][1] == aGravaT5J[nT5J][1] .AND.;
												aGravaT5Q[nT5Q][2] == aGravaT5J[nT5J][2] .AND.;
												aGravaT5Q[nT5Q][3] == aGravaT5J[nT5J][3] .AND.;
												aGravaT5Q[nT5Q][4] == aGravaT5J[nT5J][4]
									
											oModel:GetModel( 'MODEL_T5Q' ):LVALID := .T.
											
											If nT5QAdd > 1
												oModel:GetModel( "MODEL_T5Q" ):AddLine()
											EndIf
											
											oModel:LoadValue( "MODEL_T5Q", "T5Q_ESTABE",	aGravaT5Q[nT5Q][5] )
											oModel:LoadValue( "MODEL_T5Q", "T5Q_LOTTRB",	aGravaT5Q[nT5Q][6] )
											oModel:LoadValue( "MODEL_T5Q", "T5Q_GRAUEX",	aGravaT5Q[nT5Q][7] )
											oModel:LoadValue( "MODEL_T5Q", "T5Q_INDCSU",	aGravaT5Q[nT5Q][8] )
											

											//T5S
											nT5SAdd := 1
											For nT5S := 1 to Len( aGravaT5S )
												If  aGravaT5S[nT5S][1] == aGravaT5Q[nT5Q][1] .AND.;
														aGravaT5S[nT5S][2] == aGravaT5Q[nT5Q][2] .AND.;
														aGravaT5S[nT5S][3] == aGravaT5Q[nT5Q][3] .AND.;
														aGravaT5S[nT5S][4] == aGravaT5Q[nT5Q][4] .AND.;
														aGravaT5S[nT5S][5] == aGravaT5Q[nT5Q][5] .AND.;
														aGravaT5S[nT5S][6] == aGravaT5Q[nT5Q][6]
											
													oModel:GetModel( 'MODEL_T5S' ):LVALID := .T.
													
													If nT5SAdd > 1
														oModel:GetModel( "MODEL_T5S" ):AddLine()
													EndIf
													
													oModel:LoadValue( "MODEL_T5S", "T5S_CODRUB",	aGravaT5S[nT5S][7] )
													oModel:LoadValue( "MODEL_T5S", "T5S_QTDRUB",	aGravaT5S[nT5S][8] )
													oModel:LoadValue( "MODEL_T5S", "T5S_FATRUB",    aGravaT5S[nT5S][9] )
													oModel:LoadValue( "MODEL_T5S", "T5S_VLRUNI",    aGravaT5S[nT5S][10] )
													oModel:LoadValue( "MODEL_T5S", "T5S_VLRRUB",    aGravaT5S[nT5S][11] )
																								
													nT5SAdd++
												EndIf
											Next nT5S
										EndIf
									Next nT5Q
									
									nT5JAdd++
								EndIf
							Next nT5J
							
							nT5IAdd++
						EndIf
					Next nT5I

					//T88
					nT88Add := 1
					For nT88 := 1 to Len( aGravaT88 )
						If aGravaT88[nT88][1] == aGravaT06[nT06][1]
							oModel:GetModel( "MODEL_T88" ):lValid := .T.

							If nT88Add > 1
								oModel:GetModel( "MODEL_T88" ):AddLine()
							EndIf

							oModel:LoadValue( "MODEL_T88", "T88_IDCODC", aGravaT88[nT88][2] )

							nT88Add ++
						EndIf
					Next nT88

				Next nT06

				For nlI := 1 To Len( aGravaC9J )
					If nlI > 1
						oModel:GetModel( 'MODEL_C9J' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_C9J", "C9J_TPINSC" ,	aGravaC9J[nlI][1] )
					oModel:LoadValue( "MODEL_C9J", "C9J_NRINSC" ,	aGravaC9J[nlI][2] )
					oModel:LoadValue( "MODEL_C9J", "C9J_VLREMU" ,	aGravaC9J[nlI][3] )
					oModel:LoadValue( "MODEL_C9J", "C9J_CODCAT" ,	aGravaC9J[nlI][4] )
					oModel:LoadValue( "MODEL_C9J", "C9J_NOMEVE" ,	"S2299" )
				Next

				For nlI := 1 To Len( aGravaT3H )
					If nlI > 1
						oModel:GetModel( 'MODEL_T3H' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_T3H", "T3H_TPTRIB" ,	aGravaT3H[nlI][1] )
					oModel:LoadValue( "MODEL_T3H", "T3H_IDPROC" ,	aGravaT3H[nlI][2] )
					oModel:LoadValue( "MODEL_T3H", "T3H_CODSUS" ,	aGravaT3H[nlI][3] )
					oModel:LoadValue( "MODEL_T3H", "T3H_IDSUSP" ,	aGravaT3H[nlI][4] )
					oModel:LoadValue( "MODEL_T3H", "T3H_NOMEVE" ,	"S2299" )
				Next
				
				If TafLayESoc("02_04_02")
					For nlI := 1 To Len( aGravaV1M )
						If nlI > 1
							oModel:GetModel( 'MODEL_V1M' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_V1M", "V1M_CODOBS" ,	aGravaV1M[nlI][1] )
						oModel:LoadValue( "MODEL_V1M", "V1M_OBSERV" ,	aGravaV1M[nlI][2] )
						oModel:LoadValue( "MODEL_V1M", "V1M_NOMEVE" ,	"S2299" )
					Next
					
					For nlI := 1 To Len( aGravaV1N )
						If nlI > 1
							oModel:GetModel( 'MODEL_V1N' ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_V1N", "V1N_INSCSG" ,	aGravaV1N[nlI][1] )
						oModel:LoadValue( "MODEL_V1N", "V1N_NRCONT" ,	aGravaV1N[nlI][2] )
						oModel:LoadValue( "MODEL_V1N", "V1N_NOMEVE" ,	"S2299" )
					Next
				EndIf
		        	  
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
				// Tratamento para limpar o ID unico do xml
				cAliasPai := "CMD"
				If TAFColumnPos( cAliasPai+"_XMLID" )
					oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
				EndIf

				If nOperation == MODEL_OPERATION_DELETE
					oModel:LoadValue( "MODEL_CMD", "CMD_EVENTO", "E" )
				Else
					If cEvento == "E"
						oModel:LoadValue( "MODEL_CMD", "CMD_EVENTO", "I" )
					Else
						oModel:LoadValue( "MODEL_CMD", "CMD_EVENTO", "A" )
					EndIf
				Endif

			ElseIf CMD->CMD_STATUS == "2"
				TAFMsgVldOp( oModel, "2" )//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno := .F.
			Elseif CMD->CMD_STATUS == "6"
				TAFMsgVldOp( oModel, "6" )//"Registro não pode ser alterado. Aguardando processo de transmissão do evento de Exclusão S-3000"
				lRetorno := .F.
			ElseIf CMD->CMD_STATUS == "7"
				TAFMsgVldOp( oModel, "7" )//"Registro não pode ser alterado, pois o evento de exclusão já se encontra na base do RET"
				lRetorno := .F.
			Endif

			If lRetorno
			
				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_CMD', 'CMD' )
				Endif
				
				FwFormCommit( oModel )
				TAFAltStat( "CMD", " " )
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

//---------------------------------------------------------------------
/*/{Protheus.doc} ValidModel
Validação dos dados, executado no momento da confirmação do modelo.

@Param	oModel	- Modelo de dados

@Return	lRet	- Indica se todas as condições foram respeitadas

@Author		Felipe C. Seolin
@Since		08/11/2017
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function ValidModel( oModel )

Local oModelT06	as object
Local oModelT88	as object
Local cTrabal		as char
Local cLogErro	as char
Local nOperation	as numeric
Local nI			as numeric
Local nJ			as numeric
Local nLineT06	as numeric
Local nLineT88	as numeric
Local lRet			as logical

oModelT06	:=	oModel:GetModel( "MODEL_T06" )
oModelT88	:=	oModel:GetModel( "MODEL_T88" )
cTrabal	:=	oModel:GetModel( "MODEL_CMD" ):GetValue( "CMD_FUNC" )
cLogErro	:=	""
nOperation	:=	oModel:GetOperation()
nI			:=	0
nJ			:=	0
nLineT06	:=	oModelT06:GetLine()
nLineT88	:=	oModelT88:GetLine()
lRet		:=	.T.

If nOperation == MODEL_OPERATION_INSERT .or. nOperation == MODEL_OPERATION_UPDATE

	DBSelectArea( "T87" )
	T87->( DBSetOrder( 2 ) )

	For nI := 1 to oModelT06:Length()
		oModelT06:GoLine( nI )

		If lRet .and. !oModelT06:IsEmpty() .and. !oModelT06:IsDeleted()
			oModelT88 := oModel:GetModel( "MODEL_T88" )

			For nJ := 1 to oModelT88:Length()
				oModelT88:GoLine( nJ )

				If lRet .and. !oModelT88:IsEmpty() .and. !oModelT88:IsDeleted()
					If T87->( MsSeek( xFilial( "T87" ) + cTrabal + oModelT88:GetValue( "T88_CODCON", nJ ) + "1" ) )
						If T87->T87_ID <> oModelT88:GetValue( "T88_IDCODC", nJ )
							lRet := .F.
							cLogErro += STR0046 + CRLF //"Operação não permitida para garantir a consistência das Informações da Convocação para Trabalho Intermitente com o Trabalhador selecionado."
							Exit
						EndIf
					Else
						lRet := .F.
						cLogErro += STR0046 + CRLF //"Operação não permitida para garantir a consistência das Informações da Convocação para Trabalho Intermitente com o Trabalhador selecionado."
						Exit
					EndIf
				EndIf
			Next nJ
		EndIf
	Next nI

	oModelT06:GoLine( nLineT06 )
	oModelT88:GoLine( nLineT88 )

EndIf

If !Empty( cLogErro )
	Help( ,, "HELP",, cLogErro, 1, 0 )
EndIf

Return( lRet )

//---------------------------------------------------------------------
/*/{Protheus.doc} ValidCMD
Validação das informações do formulário referente
a tabela CMD, indicado pelo Desligamento.

@Param		oModelCMD	- Objeto de modelo da tabela CMD
			cAction		- Ação origem da causa da validação
			cIDField	- Campo posicionado referente ao objeto oModelCMD
			xValue		- Valor a ser inserido na ação

@Return		lRet		- Informa se a ação foi validada

@Author		Felipe C. Seolin
@Since		08/11/2017
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function ValidCMD( oModelCMD, cAction, cIDField, xValue )

Local oModelT06	as object
Local oModelT88	as object
Local nI			as numeric
Local nJ			as numeric
Local nLineT06	as numeric
Local nLineT88	as numeric
Local lPerg    	as logical
Local lOk     	as logical
Local lRet     	as logical

oModelT06	:=	oModelCMD:GetModel( "MODEL_T06" ):GetModel( "MODEL_T06" )
oModelT88	:=	oModelT06:GetModel( "MODEL_T88" ):GetModel( "MODEL_T88" )
nI			:=	0
nJ			:=	0
nLineT06	:=	oModelT06:GetLine()
nLineT88	:=	oModelT88:GetLine()
lPerg     	:=	.F.
lOk     	:=	.F.
lRet     	:=	.T.

If cAction == "SETVALUE"

	If cIDField $ "CMD_FUNC" .and. oModelCMD:GetValue( "CMD_FUNC" ) <> xValue
		For nI := 1 to oModelT06:Length()
			oModelT06:GoLine( nI )

			If !oModelT06:IsEmpty() .and. !oModelT06:IsDeleted()
				oModelT88 := oModelT06:GetModel( "MODEL_T88" ):GetModel( "MODEL_T88" )

				For nJ := 1 to oModelT88:Length()
					oModelT88:GoLine( nJ )

					If !oModelT88:IsEmpty() .and. !oModelT88:IsDeleted()
						If !lPerg
							lOk := MsgYesNo( STR0047, STR0048 ) //##"Ao alterar o Trabalhador, será necessário informar novamente as Informações da(s) convocação(ões) de trabalho intermitente. Deseja apagar os itens já digitados?" ##"Alteração de Trabalhador"
							lPerg := .T.
						EndIf

						If lOk
							oModelT88:DeleteLine()
						EndIf
					EndIf
				Next nJ
			EndIf

		Next nI
	EndIf

EndIf

oModelT06:GoLine( nLineT06 )
oModelT88:GoLine( nLineT88 )

Return( lRet )

//---------------------------------------------------------------------
/*/{Protheus.doc} ValidT88

Validação das informações da grid referente a tabela T88,
indicado pelas informações da convocação para trabalho intermitente.

@Param		oModelT88		- Objeto de modelo da tabela T88
			nLine			- Linha posicionada referente ao objeto oModelT88
			cAction			- Ação origem da causa da validação
			cIDField		- Campo posicionado referente ao objeto oModelT88
			xValue			- Valor a ser inserido na ação
			xCurrentValue	- Valor contido no atualmente no campo

@Return		lRet			- Informa se a ação foi validada

@Author		Felipe C. Seolin
@Since		08/11/2017
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function ValidT88( oModelT88, nLine, cAction, cIDField, xValue, xCurrentValue )

Local oModelT06	as object
Local oModelCMD	as object
Local cLogErro	as char
Local lRet		as logical

oModelT06	:=	oModelT88:GetOwner()
oModelCMD	:=	oModelT06:GetOwner()
cLogErro	:=	""
lRet		:=	.T.

If cAction == "UNDELETE"
	DBSelectArea( "T87" )
	T87->( DBSetOrder( 2 ) )
	If T87->( MsSeek( xFilial( "T87" ) + oModelCMD:GetValue( "CMD_FUNC" ) + oModelT88:GetValue( "T88_CODCON", nLine ) + "1" ) )
		If T87->T87_ID <> oModelT88:GetValue( "T88_IDCODC", nLine )
			lRet := .F.
			cLogErro += STR0046 + CRLF //"Operação não permitida para garantir a consistência das Informações da Convocação para Trabalho Intermitente com o Trabalhador selecionado."
		EndIf
	Else
		lRet := .F.
		cLogErro += STR0046 + CRLF //"Operação não permitida para garantir a consistência das Informações da Convocação para Trabalho Intermitente com o Trabalhador selecionado."
	EndIf
EndIf

If !Empty( cLogErro )
	Help( ,, "HELP",, cLogErro, 1, 0 )
EndIf

Return( lRet )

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
Static Function TAF266Rul( cInconMsg, nSeqErrGrv, cCodEvent, cOwner )

Local aRull 		as array

Local cCabec 		as char
Local cIdFunc 		as char
Local cIdMotDes 	as char
Local cIdLotTrb 	as char
Local cTagRecibo 	as char

Default cInconMsg		:= ""
Default nSeqErrGrv		:= 0
Default cCodEvent		:= ""
Default cOwner			:= ""

aRull 		:= {}

cCabec 	:= "/eSocial/evtDeslig/"
cIdFunc 	:= ""
cIdMotDes 	:= ""
cIdLotTrb 	:= ""
cTagRecibo	:= cCabec + "ideEvento/nrRecibo"


cIdMotDes	:= FGetIdInt( "mtvDeslig" , "", cCabec + "infoDeslig/mtvDeslig",,,,@cInconMsg, @nSeqErrGrv )
cIdFunc 	:= FGetIdInt( "cpfTrab"	, "matricula", cCabec +"/ideVinculo/cpfTrab", cCabec + "/ideVinculo/matricula",,,@cInconMsg, @nSeqErrGrv)
cDtDeslig 	:= Alltrim( oDados:XPathGetNodeValue( cCabec + "/infoDeslig/dtDeslig" ) )	
cDtDeslig 	:= Strtran(cDtDeslig,"-","")
cDtDeslig 	:= StoD(cDtDeslig)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aRull, {"CMD_FUNC"  , cIdFunc  	, "C", .T.} )
aAdd( aRull, {"CMD_MOTDES", cIdMotDes	, "C", .T.} )
aAdd( aRull, {"CMD_DTDESL", cDtDeslig	, "D", .T.} )

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "infoDeslig/indPagtoAPI"))
	aAdd( aRull, {"CMD_INDPAG", xFunTrcSN( TAFExisTag( cCabec + "infoDeslig/indPagtoAPI" ) ,2) , "C", .T.} )
EndIf

If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + "infoDeslig/dtProjFimAPI"))
	aAdd( aRull, {"CMD_TERAPI", cCabec + "infoDeslig/dtProjFimAPI", "D", .F.} )
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "infoDeslig/pensAlim"  ))
	aAdd( aRull, {"CMD_PENALI", cCabec + "infoDeslig/pensAlim", "C", .F.} )
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "infoDeslig/percAliment"  ))
	aAdd( aRull, {"CMD_PERALI", cCabec + "infoDeslig/percAliment", "N", .F.} )
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "infoDeslig/vrAlim"  ))
	aAdd( aRull, {"CMD_VLPALI", cCabec + "infoDeslig/vrAlim", "N", .F.} )
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "infoDeslig/nrCertObito"  ))
	aAdd( aRull, {"CMD_NRATES", cCabec + "infoDeslig/nrCertObito", "C", .F.} )
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "infoDeslig/nrProcTrab" ))
	aAdd( aRull, {"CMD_NRPROC", cCabec + "infoDeslig/nrProcTrab", "C", .F.} )
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "infoDeslig/indCumprParc" ))
	aAdd( aRull, {"CMD_INDCUM", cCabec + "infoDeslig/indCumprParc", "C", .F.} )
EndIf

If TafLayESoc("02_04_02")
	If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "infoDeslig/qtdDiasInterm" ))
		aAdd( aRull, {"CMD_QTDDIA", cCabec + "infoDeslig/qtdDiasInterm", "C", .F.} )
	EndIf
Else
	If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "infoDeslig/observacao" ))
		aAdd( aRull, {"CMD_OBSERV", cCabec + "infoDeslig/observacao", "M", .F.} )
	EndIf
EndIf

If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + "infoDeslig/sucessaoVinc/cnpjSucessora"	))
	aAdd( aRull, {"CMD_CNPJSU", cCabec + "infoDeslig/sucessaoVinc/cnpjSucessora", "C", .F.} )
EndIf

If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + "infoDeslig/quarentena/dtFimQuar" ))
	aAdd( aRull, {"CMD_DTQUA" , cCabec + "infoDeslig/quarentena/dtFimQuar", "D", .F.} )
EndIf

If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + "infoDeslig/transfTit/cpfSubstituto" ))
	aAdd( aRull, { "CMD_CPFSUB", cCabec + "infoDeslig/transfTit/cpfSubstituto", "C", .F. } )
EndIf

If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + "infoDeslig/transfTit/dtNascto" ))
	aAdd( aRull, { "CMD_DTNSTI", cCabec + "infoDeslig/transfTit/dtNascto", "D", .F. } )
EndIf

If !TafLayESoc("02_04_02")
	If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + "infoDeslig/consigFGTS/idConsig" ))
		aAdd( aRull, { "CMD_INDCSG", xFunTrcSN( TAFExisTag( cCabec + "infoDeslig/consigFGTS/idConsig" ), 2), "C", .T.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + "infoDeslig/consigFGTS/insConsig" ))
		aAdd( aRull, { "CMD_INSCSG", cCabec + "infoDeslig/consigFGTS/insConsig", "C", .F. } )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + "infoDeslig/consigFGTS/nrContr" ))
		aAdd( aRull, { "CMD_NRCONT", cCabec + "infoDeslig/consigFGTS/nrContr", "C", .F. } )
	EndIf
EndIf

If TafLayESoc("02_04_02")
	If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + "infoDeslig/verbasResc/procCS/nrProcJud" ))	
		aAdd( aRull, { "CMD_PROCCS", FGetIdInt( "nrProcJ", , cCabec + "infoDeslig/verbasResc/procCS/nrProcJud",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } )
	EndIf
EndIf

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
Function TAF266Grv( cLayout, nOpc, cFilEv, oXML, cOwner )

Local cCmpsNoUpd 	as char
Local cCabec     	as char
Local cT06Path   	as char
Local cT3GPath   	as char
Local cT05Path   	as char
Local cT15Path   	as char
Local cT16Path   	as char
Local cT88Path   	as char
Local cC9JPath   	as char
Local cT3HPath   	as char
Local cV1MPath   	as char
Local cV1NPath   	as char
Local cIdFunc    	as char
Local cDtDeslig  	as char
Local cTagRecibo 	as char
Local cInconMsg  	as char
Local cChave		as char
Local cIdProc		as char
Local cCodEvent  	as char

Local nI         	as numeric
Local nJ         	as numeric
Local nT05       	as numeric
Local n3			as numeric
Local nT06       	as numeric
Local nT3G       	as numeric
Local nT15		 	as numeric
Local nT16		 	as numeric
Local nT88			as numeric
Local nC9J			as numeric
Local nT3H       	as numeric
Local nV1M       	as numeric
Local nV1N       	as numeric
Local nSeqErrGrv 	as numeric

Local lRet       	as logical

Local aIncons    	as array
Local aRules     	as array
Local aChave     	as array
Local aCmpsCM7  	as array
Local aCmpsC9W  	as array

Local oModel     	as object

Private lVldModel 	as logical
Private oDados    	as object

Default cLayout 	:= ""
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil
Default cOwner		:= ""

cCmpsNoUpd	  	:= "|CMD_FILIAL|CMD_ID|CMD_VERSAO|CMD_VERANT|CMD_PROTUL|CMD_PROTPN|CMD_EVENTO|CMD_STATUS|CMD_ATIVO|"
cCabec      	:= "/eSocial/evtDeslig/"
cT06Path    	:= ""
cT3GPath    	:= ""
cT05Path    	:= ""
cT15Path    	:= ""
cT16Path    	:= ""
cT88Path    	:= ""
cC9JPath    	:= ""
cT3HPath    	:= ""
cV1MPath    	:= ""
cV1NPath    	:= ""
cIdFunc     	:= ""
cDtDeslig   	:= ""
cChave      	:= ""
cTagRecibo  	:= cCabec + "ideEvento/nrRecibo"
cInconMsg   	:= ""
cIdProc	 		:= ""
cCodEvent  		:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

nI         	:= 0
nJ         	:= 0
nT05       	:= 0
n3			:= 0
nT06       	:= 0
nT3G       	:= 0
nT15		:= 0
nT16		:= 0
nT88       	:= 0
nC9J		:= 0
nT3H       	:= 0
nV1M       	:= 0
nV1N       	:= 0
nSeqErrGrv 	:= 0

lRet        	:= .F.

aIncons  		:= {}
aRules    		:= {}
aChave    		:= {}
aCmpsCM7  		:= {}
aCmpsC9W  		:= {}

oModel    		:= Nil

lVldModel 		:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
oDados 			:= oXML
	
//Utiliza a tag recibo como chave
If oDados:XPathHasNode( cTagRecibo )
	cIdFunc := FGetIdInt( "cpfTrab/Recibo", "matricula/Recibo", cCabec + "ideEvento/nrRecibo", cCabec + "ideEvento/nrRecibo" )
	cDtDeslig := Alltrim( oDados:XPathGetNodeValue( cTagRecibo ) )
	cDtDeslig := substr(cDtDeslig,42,8)
	cDtDeslig := Strtran(cDtDeslig,"-","")
EndIf
	
If Empty(cIdFunc) .or. EMPTY(cDtDeslig)
	cIdFunc := FGetIdInt( "cpfTrab"	, "matricula", cCabec +"/ideVinculo/cpfTrab", cCabec + "/ideVinculo/matricula")
	cDtDeslig := Alltrim( oDados:XPathGetNodeValue( cCabec + "/infoDeslig/dtDeslig" ) )
	cDtDeslig := Strtran(cDtDeslig,"-","")
EndIf
	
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
		aRules := TAF266Rul(@cInconMsg, @nSeqErrGrv, cCodEvent, cOwner )
	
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

			If nOpc == 4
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

				If nOpc == 4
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
					EndIf
					if oDados:XPathHasNode(cT3GPath + "/infoAgNocivo/grauExp")
						oModel:LoadValue( "MODEL_T3G", "T3G_GRAUEX", FGetIdInt( "grauExp", "", cT3GPath + "/infoAgNocivo/grauExp",,,,@cInconMsg, @nSeqErrGrv))
					Endif
					if oDados:XPathHasNode(cT3GPath + "/infoSimples/indSimples")
						oModel:LoadValue( "MODEL_T3G", "T3G_INDCSU", FTafGetVal( cT3GPath + "/infoSimples/indSimples", "C", .F., @aIncons, .F. ) )
					EndIf
			
					nT05 := 1
					cT05Path := cT3GPath + "/detVerbas[" + AllTrim(Str(nT05)) + "]"

					If nOpc == 4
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
								
					If nOpc == 4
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
										
						If nOpc == 4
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
									
							If oDados:xPathHasNode( cT16Path + "/tpDep" )
								oModel:LoadValue( "MODEL_T16", "T16_TPDEP", FGetIdInt( "tpDep", "", cT16Path + "/tpDep",,,, @cInconMsg, @nSeqErrGrv ) )
							EndIf
							if oDados:XPathHasNode(cT16Path + "/cpfDep")
								oModel:LoadValue( "MODEL_T16", "T16_CPFDEP", FTafGetVal( cT16Path 	+ "/cpfDep" 	, "C", .F., @aIncons, .F. ) )
							EndIf
							if oDados:XPathHasNode(cT16Path + "/dtNascto")
								oModel:LoadValue( "MODEL_T16", "T16_DTNDEP", FTafGetVal( cT16Path 	+ "/dtNascto" , "D", .F., @aIncons, .F. ) )
							EndIf
							if oDados:XPathHasNode(cT16Path + "/nmDep")
								oModel:LoadValue( "MODEL_T16", "T16_NOMDEP", FTafGetVal( cT16Path 	+ "/nmDep" 	, "C", .F., @aIncons, .F. ) )
							EndIf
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
					cT3GPath := cT06Path + "/infoPerApur/ideEstabLot[" + AllTrim(Str(nT3G)) + "]"
				EndDo
						
				nT5I := 1
				cT5IPath := cT06Path + "/infoPerAnt/ideADC[" + AllTrim(Str(nT5I)) + "]"
						

				If nOpc == 4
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
					if oDados:XPathHasNode( cT5IPath + "/compAcConv")
						oModel:LoadValue( "MODEL_T5I", "T5I_COMPAC"	, StrTran(FTafGetVal( cT5IPath + "/compAcConv", "C", .F., @aIncons, .F. ), "-", "" ))
					EndIf
					if oDados:XPathHasNode(cT5IPath + "/dtEfAcConv")
						oModel:LoadValue( "MODEL_T5I", "T5I_DTEFAC", FTafGetVal( cT5IPath + "/dtEfAcConv", "D", .F., @aIncons, .F. ))
					EndIf
					if oDados:XPathHasNode(cT5IPath + "/dsc")
						oModel:LoadValue( "MODEL_T5I", "T5I_DSC", FTafGetVal( cT5IPath + "/dsc", "C", .F., @aIncons, .F. ))
					EndIf
			 				
					nT5J := 1
					cT5JPath := cT5IPath + "/idePeriodo[" + AllTrim(Str(nT5J)) + "]"

					If nOpc == 4
						For nJ := 1 to oModel:GetModel( "MODEL_T5J" ):Length()
							oModel:GetModel( "MODEL_T5J" ):GoLine(nJ)
							oModel:GetModel( "MODEL_T5J" ):DeleteLine()
						Next nJ

					EndIf
			 				
					nT5J := 1
					While oDados:XPathHasNode(cT5JPath)
			 				
						If nOpc == 4 .Or. nT5J > 1
							oModel:GetModel( "MODEL_T5J" ):lValid:= .T.
							oModel:GetModel( "MODEL_T5J" ):AddLine()
						EndIf

			 					
						if oDados:XPathHasNode(cT5JPath + "/perRef")
							oModel:LoadValue( "MODEL_T5J", "T5J_PERREF", Strtran(FTafGetVal( cT5JPath + "/perRef" , "C", .F., @aIncons, .F. ),"-",""))
						EndIf
			 					
						nT5Q := 1
						cT5QPath := cT5JPath + "/ideEstabLot[" + AllTrim(Str(nT5Q)) + "]"

						If nOpc == 4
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
							EndIf
							if oDados:XPathHasNode(cT5QPath + "/infoAgNocivo/grauExp")
								oModel:LoadValue( "MODEL_T5Q", "T5Q_GRAUEX", FGetIdInt( "grauExp", "", cT5QPath + "/infoAgNocivo/grauExp",,,,@cInconMsg, @nSeqErrGrv))
							Endif
							if oDados:XPathHasNode(cT5QPath + "/infoSimples/indSimples")
								oModel:LoadValue( "MODEL_T5Q", "T5Q_INDCSU", FTafGetVal( cT5QPath + "/infoSimples/indSimples", "C", .F., @aIncons, .F. ) )
							EndIf

							nT5S := 1
							cT5SPath := cT5QPath + "/detVerbas[" + AllTrim(Str(nT5S)) + "]"

							If nOpc == 4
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
							cT5QPath := cT5JPath + "/ideEstabLot[" + AllTrim(Str(nT5Q)) + "]"
						EndDo
				 				
						nT5J++
						cT5JPath := cT5IPath + "/idePeriodo[" + AllTrim(Str(nT5J)) + "]"
					EndDo
		 					
					nT5I++
					cT5IPath := cT06Path + "/infoPerAnt/ideADC[" + AllTrim(Str(nT5I)) + "]"
				EndDo

				nT88 := 1
				cT88Path := cT06Path + "/infoTrabInterm[" + AllTrim( Str( nT88 ) ) + "]"

				If nOpc == 4
					For nJ := 1 to oModel:GetModel( "MODEL_T88" ):Length()
						oModel:GetModel( "MODEL_T88" ):GoLine( nJ )
						oModel:GetModel( "MODEL_T88" ):DeleteLine()
					Next nJ
				EndIf

				While oDados:xPathHasNode( cT88Path )
					If nOpc == 4 .or. nT88 > 1
						oModel:GetModel( "MODEL_T88" ):lValid := .T.
						oModel:GetModel( "MODEL_T88" ):AddLine()
					EndIf

					If oDados:xPathHasNode( cT88Path + "/codConv" )
						oModel:LoadValue( "MODEL_T88", "T88_IDCODC", FGetIdInt( "codConv", "", cIdFunc, FTafGetVal( cT88Path + "/codConv", "C", .F., @aIncons, .F. ),.F.,, @cInconMsg, @nSeqErrGrv ) )
					EndIf

					nT88 ++
					cT88Path := cT06Path + "/infoTrabInterm[" + AllTrim( Str( nT88 ) ) + "]"
				EndDo

				nT06++
				cT06Path := cCabec + "infoDeslig/verbasResc/dmDev[" + AllTrim(Str(nT06)) + "]"
			EndDo
					
			nT3H := 1
			cT3HPath := cCabec + "infoDeslig/verbasResc/procJudTrab[" + AllTrim(Str(nT3H)) + "]"
	
			If nOpc == 4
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
					
			If nOpc == 4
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
						
			If TafLayESoc("02_04_02")
				nV1M := 1
				cV1MPath := cCabec + "infoDeslig/observacoes[" + AllTrim(Str(nV1M)) + "]"
				
				If nOpc == 4
					For nJ := 1 to oModel:GetModel( "MODEL_V1M" ):Length()
						oModel:GetModel( "MODEL_V1M" ):GoLine(nJ)
						oModel:GetModel( "MODEL_V1M" ):DeleteLine()
					Next nJ
				EndIf
				
				//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Descrição da Atividade )
				nV1M := 1
				While oDados:XPathHasNode(cV1MPath)
							
					oModel:GetModel( "MODEL_V1M" ):lValid:= .T.
							
					If nOpc == 4 .or. nV1M > 1
						oModel:GetModel( "MODEL_V1M" ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_V1M", "V1M_CODOBS", STRZERO(nV1M,6)  )
										
					If oDados:XPathHasNode(cV1MPath + "/observacao")
						oModel:LoadValue( "MODEL_V1M", "V1M_OBSERV", FTafGetVal( cV1MPath + "/observacao"	, "C", .F., @aIncons, .F. ) )
					EndIf
									
					oModel:LoadValue( "MODEL_V1M", "V1M_NOMEVE", "S2299" )
							
					nV1M++
					cV1MPath := cCabec + "infoDeslig/observacoes[" + AllTrim(Str(nV1M)) + "]"
				EndDo
				
				nV1N := 1
				cV1NPath := cCabec + "infoDeslig/consigFGTS[" + AllTrim(Str(nV1N)) + "]"
		
				If nOpc == 4
					For nJ := 1 to oModel:GetModel( "MODEL_V1N" ):Length()
						oModel:GetModel( "MODEL_V1N" ):GoLine(nJ)
						oModel:GetModel( "MODEL_V1N" ):DeleteLine()
					Next nJ
				EndIf
				
				nV1N := 1
				While oDados:XPathHasNode(cV1NPath)
							
					oModel:GetModel( "MODEL_V1N" ):lValid:= .T.
							
					If nOpc == 4 .or. nV1N > 1
						oModel:GetModel( "MODEL_V1N" ):AddLine()
					EndIf
										
					If oDados:XPathHasNode(cV1NPath + "/insConsig")
						oModel:LoadValue( "MODEL_V1N", "V1N_INSCSG", FTafGetVal( cV1NPath + "/insConsig"	, "C", .F., @aIncons, .F. ) )
					EndIf
					
					If oDados:XPathHasNode(cV1NPath + "/nrContr")
						oModel:LoadValue( "MODEL_V1N", "V1N_NRCONT", FTafGetVal( cV1NPath + "/nrContr"	, "C", .F., @aIncons, .F. ) )
					EndIf
									
					oModel:LoadValue( "MODEL_V1N", "V1N_NOMEVE", "S2299" )
							
					nV1N++
					cV1NPath := cCabec + "infoDeslig/consigFGTS[" + AllTrim(Str(nV1N)) + "]"
				EndDo
			EndIf
		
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 )
aRules := Nil

aSize( aChave, 0 )
aChave := Nil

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

Local cXml      		as char
Local cLayout   		as char
Local cReg    		as char
Local cXmlDetVerb		as char
Local cXmlDPlan		as char
Local cXmlSaude		as char
Local cXmlIdePer		as char
Local cXmlIdeABC		as char
Local cXmlNocivo		as char
Local cXmlISimp		as char
Local cXmlIdeEst		as char
Local cXmlPerApur		as char
Local cXmlPerAnt		as char
Local cXmlProcJud		as char
Local cXmlInfMV		as char
Local cXmlEstLot		as char
Local cXmlDev			as char
Local cXmlInterm		as char
Local cPerRef			as char
Local cXmlProccs		as char

Local aAreaT3Gap    	as array 
Local aAreaT3Gan    	as array 
Local aAreaT05		as array

Default cAlias	:= ""
Default nRecno	:= 1
Default nOpc		:= 1
Default lJob		:= .F.

cXml        		:= ""
cLayout     		:= "2299"
cReg    	  		:= "Deslig"
cXmlIdeEst			:= ""
cXmlDetVerb		:= ""
cXmlDPlan			:= ""
cXmlSaude			:= ""
cXmlIdeABC			:= ""
cXmlNocivo			:= ""
cXmlISimp			:= ""
cXmlPerApur		:= ""
cXmlPerAnt			:= ""
cXmlProcJud		:= ""
cXmlInfMV			:= ""
cXmlIdePer			:= ""
cXmlEstLot			:= ""
cXmlDev			:= ""
cXmlInterm			:= ""
cPerRef			:= ""
cXmlProccs			:= ""

aAreaT3Gap    	:= {} 
aAreaT3Gan    	:= {} 
aAreaT05			:= {}

dBSelectArea("C9V")
C9V->(dBSetOrder(2))

dBSelectArea("T06")
T06->(dBSetOrder(1))

dBSelectArea("T3G")
T3G->(dBSetOrder(1)) //T3G_FILIAL+T3G_ID+T3G_VERSAO+T3G_RECPAG+T3G_PERREF

dBSelectArea("T05")
T05->(dBSetOrder(1)) //T05_FILIAL+T05_ID+T05_VERSAO+T05_RECPAG+T05_TPINSC+T05_NRINSC+T05_LOTTRB+T05_TPPER  	

DBSelectArea("T15")
T15->(DBSetOrder(1)) //T15_FILIAL+T15_ID+T15_VERSAO+T15_RECIBO+T15_ESTABE+T15_LOTACA+T15_CNPJOP+T15_REGANS

DBSelectArea("T16")
T16->(DBSetOrder(1)) //T16_FILIAL+T16_ID+T16_VERSAO+T16_RECIBO+T16_ESTABE+T16_LOTACA+T16_CNPJOP+T16_REGANS+T16_SEQUEN

dBSelectArea("T5I")
T5I->(dBSetOrder(1)) //T5I_FILIAL+T5I_ID+T5I_VERSAO+T5I_IDEDMD+DTOS(T5I_DTACCO)+T5I_TPACCO                                                                                             

dBSelectArea("T5J")
T5J->(dBSetOrder(1)) //T5J_FILIAL+T5J_ID+T5J_VERSAO+T5J_IDEDMD+DTOS(T5J_DTACCO)+T5J_TPACCO+T5J_PERREF                                                                                             
													
dBSelectArea("T5Q")
T5Q->(dBSetOrder(1)) //T3G_FILIAL+T3G_ID+T3G_VERSAO+T5Q_IDEDMD+DTOS(T3G_DTACCO)+T3G_TPACCO+T3G_PERREF+T3G_TPPER                                                                                                                                                         

dBSelectArea("T5S")
T5S->(dBSetOrder(1)) //T05_FILIAL+T05_ID+T05_VERSAO+T5S_IDEDMD+DTOS(T05_DTACCO)+T05_TPACCO+T05_PERREF+T05_TPINSC+T05_NRINSC+T05_LOTTRB+T05_TPPER    												        			                                                                                                                 	

DBSelectArea("T88")
T88->(DBSetOrder(1)) //T88_FILIAL+T88_ID+T88_VERSAO+T88_IDEDMD+T88_IDCODC

dBSelectArea("V1M")
V1M->(dBSetOrder(1)) //V1M_FILIAL+V1M_ID+V1M_VERSAO+V1M_CODOBS   												        			                                                                                                                 	

DBSelectArea("V1N")
V1N->(DBSetOrder(1)) //V1N_FILIAL+V1N_ID+V1N_VERSAO+V1N_INSCSG+V1N_NRCONT 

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
cXml +=		xTafTag("percAliment",CMD->CMD_PERALI,PesqPict("CMD","CMD_PERALI"),.T.)
cXml +=		xTafTag("vrAlim",CMD->CMD_VLPALI,PesqPict("CMD","CMD_VLPALI"),.T.)
cXml +=		xTafTag("nrCertObito",CMD->CMD_NRATES,,.T.)
cXml +=		xTafTag("nrProcTrab",CMD->CMD_NRPROC,,.T.)
cXml +=		xTafTag("indCumprParc",CMD->CMD_INDCUM)
If TafLayESoc("02_04_02")
	cXml +=	xTafTag("qtdDiasInterm",CMD->CMD_QTDDIA,,.T.)
	
	//V1M - *Start
	If V1M->( MsSeek( xFilial( "V1M" ) + CMD->( CMD_ID + CMD_VERSAO ) ) )
		While V1M->( !Eof() ) .and. V1M->( V1M_FILIAL + V1M_ID + V1M_VERSAO ) == xFilial( "V1M" ) + CMD->( CMD_ID + CMD_VERSAO ) .AND. !Empty(V1M->V1M_OBSERV)
			cXml +=	"<observacoes>"
			cXml +=		xTafTag("observacao", V1M->V1M_OBSERV)
			cXml +=	"</observacoes>"
			V1M->( DBSkip() )
		EndDo
	EndIf
	
Else
	cXml +=	xTafTag("observacao",xTafMemo(SubStr(AllTrim(CMD->CMD_OBSERV),1,255)),,.T.)
EndIf

If !Empty(CMD->CMD_CNPJSU)
	cXml +=		"<sucessaoVinc>"
	cXml +=			xTafTag("cnpjSucessora",CMD->CMD_CNPJSU)
	cXml +=		"</sucessaoVinc>"
EndIf

xTAFTagGroup( "transfTit", {{ "cpfSubstituto", CMD->CMD_CPFSUB,, .F. },;
								{ "dtNascto", CMD->CMD_DTNSTI,, .F. } };
			, @cXml )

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
						cXmlDetVerb +=		xTafTag("ideTabRubr",Posicione("C8R",5,xFilial("C8R") + ALLTRIM(T05->T05_CODRUB) + "1","C8R_IDTBRU"),PesqPict("C8R","C8R_IDTBRU"))
						cXmlDetVerb +=		xTafTag("qtdRubr",T05->T05_QTDRUB,PesqPict("T05","T05_QTDRUB"),.T.,.T.)
						cXmlDetVerb +=		xTafTag("fatorRubr",T05->T05_FATRUB,PesqPict("T05","T05_FATRUB"),.T.,.T.)
						cXmlDetVerb +=		xTafTag("vrUnit",T05->T05_VLRUNI,PesqPict("T05","T05_VLRUNI"),.T.,.T.)
						cXmlDetVerb +=		xTafTag("vrRubr",T05->T05_VLRRUB,PesqPict("T05","T05_VLRRUB"))
						cXmlDetVerb +=	"</detVerbas>"	
						
						T05->(DBSkip())
					EndDo
				EndIf
				//-- T05 - *End

				//T15 - * Start - T15_FILIAL, T15_ID, T15_VERSAO, T15_RECIBO, T15_ESTABE, T15_LOTACA, T15_CNPJOP, T15_REGANS
				If T15->( MsSeek( xFilial( "T15" ) + T3G->( T3G_ID + T3G_VERSAO + T3G_RECPAG + T3G_ESTABE + T3G_LOTTRB ) ) )
					While T15->( !Eof() ) .and. T15->( T15_FILIAL + T15_ID + T15_VERSAO + T15_RECIBO + T15_ESTABE + T15_LOTACA ) == xFilial( "T15" ) + T3G->( T3G_ID + T3G_VERSAO + T3G_RECPAG + T3G_ESTABE + T3G_LOTTRB )
						cXmlDPlan +=	"<detOper>"
						cXmlDPlan +=		xTafTag( "cnpjOper"	, T15->T15_CNPJOP, PesqPict( "T15", "T15_CNPJOP" ) )
						cXmlDPlan +=		xTafTag( "regANS"	, T15->T15_REGANS, PesqPict( "T15", "T15_REGANS" ) )
						cXmlDPlan +=		xTafTag( "vrPgTit"	, T15->T15_VLPGTI, PesqPict( "T15", "T15_VLPGTI" ),, .T.,.T. ) //ALTERADO PARA GERAR A TAG COM VALOR ZERADO

						//T16 - * Start - T16_FILIAL, T16_ID, T16_VERSAO, T16_RECIBO, T16_ESTABE, T16_LOTACA, T16_CNPJOP, T16_REGANS, T16_SEQUEN
						If T16->( MsSeek( xFilial( "T16" ) + T15->( T15_ID + T15_VERSAO + T15_RECIBO + T15_ESTABE + T15_LOTACA + T15_CNPJOP + T15_REGANS ) ) )
							While T16->( !Eof() ) .and. T16->( T16_FILIAL + T16_ID + T16_VERSAO + T16_RECIBO + T16_ESTABE + T16_LOTACA + T16_CNPJOP + T16_REGANS ) == xFilial( "T16" ) + T15->( T15_ID + T15_VERSAO + T15_RECIBO + T15_ESTABE + T15_LOTACA + T15_CNPJOP + T15_REGANS )
								cXmlDPlan +=	"<detPlano>"
								cXmlDPlan +=		xTafTag( "tpDep"	, Posicione( "CMI", 1, xFilial( "CMI" ) + T16->T16_TPDEP, "CMI_CODIGO" ) )
								cXmlDPlan +=		xTafTag( "cpfDep"	, T16->T16_CPFDEP,, .T. )
								cXmlDPlan +=		xTafTag( "nmDep"	, T16->T16_NOMDEP )
								cXmlDPlan +=		xTafTag( "dtNascto"	, T16->T16_DTNDEP )
								cXmlDPlan +=		xTafTag( "vlrPgDep"	, T16->T16_VPGDEP, PesqPict( "T16", "T16_VPGDEP" ),, .T. )
								cXmlDPlan +=	"</detPlano>"
								T16->( DBSkip() )
							EndDo
						EndIf
						//T16 - * End

						cXmlDPlan +=	"</detOper>"
						T15->( DBSkip() )
					EndDo
				EndIf
				//T15 - * End

				xTafTagGroup("infoAgNocivo"	,{{"grauExp",Posicione("C88",1,xFilial("C88") + T3G->T3G_GRAUEX,"C88_CODIGO"),,.F.}};
												, @cXmlNocivo)	
	
				xTafTagGroup("infoSimples"	,{{"indSimples",T3G->T3G_INDCSU,,.F.}};
												, @cXmlISimp)	
	
				If !Empty(cXmlDPlan)
					cXmlSaude += "<infoSaudeColet>"
					cXmlSaude += 	cXmlDPlan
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
			cXmlDev += 	cXmlIdeEst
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
											, {"compAcConv",substr(T5I->T5I_COMPAC, 1, 4) + '-' + substr(T5I->T5I_COMPAC, 5, 2),,.F.}; 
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
			cXmlDev += 	cXmlIdeABC
			cXmlDev += "</infoPerAnt>"
		EndIf				
		
		cXmlIdeABC :=	""		

		//T88 - *Start
		If T88->( MsSeek( xFilial( "T88" ) + CMD->( CMD_ID + CMD_VERSAO ) + T06->T06_IDEDMD ) )
			While T88->( !Eof() ) .and. T88->( T88_FILIAL + T88_ID + T88_VERSAO + T88_IDEDMD  ) == xFilial( "T88" ) + CMD->( CMD_ID + CMD_VERSAO ) + T06->T06_IDEDMD
				cXmlInterm +=	"<infoTrabInterm>"
				cXmlInterm +=		xTafTag( "codConv", Posicione( "T87", 4, xFilial( "T87" ) + AllTrim( T88->T88_IDCODC ) + "1", "T87_CONVOC" ), PesqPict( "T87", "T87_CONVOC" ) )
				cXmlInterm +=	"</infoTrabInterm>"
				T88->( DBSkip() )
			EndDo
		EndIf
		//-- T88 -* End
		
		If !Empty( cXmlInterm )
			cXmlDev += cXmlInterm
		EndIf

		cXmlInterm := ""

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

If TafLayESoc("02_04_02")
	xTafTagGroup("procCS"	,{{"nrProcJud",Posicione("C1G",8,xFilial("C1G")+CMD->CMD_PROCCS+"1","C1G_NUMPRO"),,.T.}};
								, @cXmlProccs)
EndIf

If !Empty(cXmlDev)
	cXml += "<verbasResc>"
	cXml += 	cXmlDev + cXmlProcJud + cXmlInfMV + cXmlProccs
	cXml += "</verbasResc>"
EndIf

cXmlDev 		:= ""
cXmlProcJud	:= ""
cXmlInfMV		:= ""

xTafTagGroup("quarentena",	{{"dtFimQuar",CMD->CMD_DTQUA,,.F.}}; 
								,@cXml )

If TafLayESoc("02_04_02")
	//V1N - *Start
	If V1N->( MsSeek( xFilial( "V1N" ) + CMD->( CMD_ID + CMD_VERSAO ) ) )
		While V1N->( !Eof() ) .and. V1N->( V1N_FILIAL + V1N_ID + V1N_VERSAO ) == xFilial( "V1N" ) + CMD->( CMD_ID + CMD_VERSAO ) .AND. ( !Empty(V1N->V1N_INSCSG) .OR. !Empty(V1N->V1N_NRCONT) )		
			cXml +=	"<consigFGTS>"
			cXml +=		xTafTag("insConsig",	V1N->V1N_INSCSG)
			cXml +=		xTafTag("nrContr"  ,	V1N->V1N_NRCONT)
			cXml +=	"</consigFGTS>"
			V1N->( DBSkip() )
		EndDo
	EndIf
	
Else
	xTAFTagGroup( "consigFGTS", {{"idConsig", xFunTrcSN(CMD->CMD_INDCSG,1),,.F. },;
									{"insConsig", CMD->CMD_INSCSG,, .T. },;
									{"nrContr", CMD->CMD_NRCONT,, .T. } };
									,@cXml )
EndIf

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
T88->(DBCloseArea())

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
@altered by Wagner Soares - 09/05/18 - Ajuste na validação do motivo de desligamento para funcionarios afastados.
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
Local cTpInsEst 	as char
Local cChaveRub		as char
Local nCount    	as numeric
Local aAreaCMD  	as array
Local cIncCP		as character
Local nSomaVen31	as numeric
Local nSomaVen32	as numeric
Local nSomaVen34	as numeric
Local nSomaVen35	as numeric
Local nSomaDes31	as numeric
Local nSomaDes32	as numeric
Local nSomaDes34	as numeric
Local nSomaDes35	as numeric
Local lInc31		as logical
Local lInc32		as logical
Local lInc34		as logical
Local lInc35		as logical
Local nSmVen		as numeric
Local nSmDes		as numeric
Local cT05CodNat	as char
Local cCodCat		as char
Local aCPF			as array
Local lCPFDuplic	as logical
Local lInterm		as logical
Local cIdIndMat 	as char
Local cIndMatProcss as char

Default lJob   := .F.

aLogErro 		:= {}
aCampos  		:= {}
cChave   		:= ""
cStatus  		:= ""
cMotDes 		:= ""
lValida  		:= .F.
cPerAfas 		:= ""
cQry    		:= ""
nCount   		:= 0
aAreaCMD		:= CMD->( GetArea() )
cTpInsEst		:= ""
cIncCP			:=	""
nSomaVen31		:=	0
nSomaVen32		:=	0
nSomaVen34		:=	0
nSomaVen35		:=	0
nSomaDes31		:=	0
nSomaDes32		:=	0
nSomaDes34		:=	0
nSomaDes35		:=	0
lInc31			:= .F.
lInc32			:= .F.
lInc34			:= .F.
lInc35			:= .F.
nSmVen			:=	0
nSmDes			:=	0
cT05CodNat		:=	""
cCodCat			:=	""
aCPF			:=	{}
lCPFDuplic		:=	.F.
lInterm			:=	.F.
cIdIndMat 		:= ""
cIndMatProcss 	:= ""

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
	
	//Regras do campo mtvDeslig - Motivo do Desligamento
	//obtem o codigo de motivo de desligamento do registro
	cMotDes := Posicione( 'C8O' , 1 , xFilial( 'C8O' ) + CMD->CMD_MOTDES , 'C8O->C8O_CODIGO' )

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
			If ( CMD->CMD_DTDESL > Date() + 10   )
				aAdd( aLogErro , { "CMD_DTDESL" , "000367" , "CMD" , nRecno } ) //"A data do desligamento não pode ser superior à data atual (data do envio do evento) acrescida de 10 dias corridos."
			EndIf
		EndIf
		
		//Posiciona no cadastro do trabalhador e consiste todas as regras relacionadas ao vinculo
		C9V->( dbSetOrder( 2 ) )
		if C9V->( msSeek( xFilial( 'C9V' ) + cChave ) )                            

			dbSelectArea( "CUP" )
			CUP->( dbSetOrder( 1 ) )	
			if CUP->( msSeek( xFilial( 'CUP' ) + C9V->C9V_ID ) )

				DBSelectArea( "C87" )
				C87->( DBSetOrder( 1 ) )
				If C87->( MsSeek( xFilial( "C87" ) + Alltrim( CUP->CUP_CODCAT ) ) )
					cCodCat := C87->C87_CODIGO
				EndIf

				if CMD->CMD_DTDESL < CUP->CUP_DTADMI
					aAdd( aLogErro , { "CMD_DTDESL" , "000730" , "CMD" , nRecno } ) //"Deve ser uma data posterior ou igual a data de admissão do trabalhador." 
				endif
				
				//REGRA_DESLIG_EXISTE_EVENTO_POSTERIOR
				if CUP->CUP_DTADMI > CMD->CMD_DTDESL 
					aAdd( aLogErro , { "CMD_DTDESL" , "000339" , "CMD" ,  nRecno } )  //Foi encontrado eventos com data superior a data de desligamento
				endif

				if empty( CMD->CMD_MOTDES )
					aAdd( aLogErro , { "CMD_MOTDES" , "000010" , "CMD" , nRecno } ) //Campo Inconsistente ou Vazio
				else
					if cMotDes $ ( "18|19|20|21|22|23|24|25" )
						If !( cCodCat $ ( '301|302|303|304|305|306|307|308|309' ) )
							aAdd( aLogErro , { "CMD_MOTDES" , "000729" , "CMD" , nRecno } ) //"Os códigos [18,19,20,21,22,23,24,25] só podem ser utilizados para desligamento de trabalhador pertencente à categoria de agente público (301 a 309)."  
						endif
					
					//REGRA_DESLIG_VALIDA_DT_DESLIGAMENTO - item b)
					elseif cMotDes $ ( '06' ) .and. ( CUP->CUP_TPCONT <> '2' .or. CMD->CMD_DTDESL <> CUP->CUP_DTTERM )
						aAdd( aLogErro , { "CMD_MOTDES" , "000957" , "CMD" , nRecno } ) //"O Tipo de Contrato indicado no evento de admissão/cadastro inicial do respectivo vínculo deve ser igual a [2] (prazo determinado), e a data de desligamento deve ser igual a Data de Término do Contrato"
					
					//REGRA_DESLIG_VALIDA_DT_DESLIGAMENTO - item c)
					elseif cMotDes $ ( '03|04' ) .and. ( CUP->CUP_TPCONT <> '2' .or. CMD->CMD_DTDESL > CUP->CUP_DTTERM )
						aAdd( aLogErro , { "CMD_MOTDES" , "000958" , "CMD" , nRecno } ) //"O Tipo de Contrato indicado no evento de admissão/cadastro inicial do respectivo vínculo deve ser igual a [2] (prazo determinado), e a data de desligamento deve anterior a Data de Término do Contrato"

					ElseIf cMotDes == "34"
						If cCodCat <> "104"
							aAdd( aLogErro, { "CMD_MOTDES", "001040", "CMD", nRecno } ) //"O código [34] só pode ser utilizado para desligamento de trabalhador pertencente à categoria de doméstico (104)."
						EndIf

						If Empty( CMD->CMD_CPFSUB )
							aAdd( aLogErro, { "CMD_CPFSUB", "001035", "CMD", nRecno } ) //"Campo obrigatório em caso de Código de Motivo de Desligamento [34]."
						EndIf

						If Empty( CMD->CMD_DTNSTI )
							aAdd( aLogErro, { "CMD_DTNSTI", "001035", "CMD", nRecno } ) //"Campo obrigatório em caso de Código de Motivo de Desligamento [34]."
						EndIf

					EndIf
				
					//REGRA_DESLIG_TRABALHADOR_AFASTADO
					CM6->( DbSetOrder( 9 ) )
					If CM6->( MsSeek( xFilial("CM6") + CMD->CMD_FUNC + "1" ) ) 

						If CM6->CM6_STATUS == '4' .and. EMPTY(CM6->CM6_DTFAFA) 
							
							If !(cMotDes $ ( "10|11|12|13|14|26|34" ))
								aAdd( aLogErro, { "CMD_MOTDES", "001090", "CMD", nRecno } ) //"Somente é permitido o envio de evento de desligamento para trabalhador afastado temporariamente se o motivo de desligamento for igual a (10, 11, 12, 13, 14, 26, 34)."
							EndIf

						ElseIf CM6->CM6_STATUS <> '4' 
							aAdd( aLogErro, { "CMD_FUNC", "001091", "CMD", nRecno } ) //"Existe um evento de afastamento temporário atrelado ao trabalhado a ser desligado, porém ainda não transmitido, verifique se o evento de afastamento temporário deve ser transmitido, antes do envio do desligamento."
						EndIf

						While CM6->(!EOF()) .AND. CM6->CM6_FILIAL==CMD->CMD_FILIAL .AND. CM6->CM6_FUNC==CMD->CMD_FUNC
						
							If CM6->CM6_STATUS <> '4' 
								aAdd( aLogErro, { "CMD_FUNC", "001091", "CMD", nRecno } ) //"Existe um evento de afastamento temporário atrelado ao trabalhado a ser desligado, porém ainda não transmitido, verifique se o evento de afastamento temporário deve ser transmitido, antes do envio do desligamento."
							EndIf

							If CM6->CM6_STATUS == '4' .and. EMPTY(CM6->CM6_DTFAFA)
								If !(cMotDes $ ( "10|11|12|13|14|26|34" ))
									aAdd( aLogErro, { "CMD_MOTDES", "001090", "CMD", nRecno } ) //"Somente é permitido o envio de evento de desligamento para trabalhador afastado temporariamente se o motivo de desligamento for igual a (10, 11, 12, 13, 14, 26, 34)."
								EndIf
								Exit
							EndIF
							CM6->(DBSkip())
						End

					Endif															

				EndIf

				//Regra dtFimQuar
				if ( !empty( CMD->CMD_DTQUA ) .and. ( empty( CUP->CUP_DTTERM ) .OR. CMD->CMD_DTQUA <= CUP->CUP_DTTERM ) )
					aAdd( aLogErro , { "CMD_DTQUA" , "000009" , "CMD" , nRecno } ) //Data Inconsistente ou Vazia
				endif
			endif

			//cpfSubstituto
			If !Empty( CMD->CMD_CPFSUB ) .and. ( CMD->CMD_CPFSUB == C9V->C9V_CPF .or. CMD->CMD_CPFSUB == SM0->M0_CGC )
				aAdd( aLogErro, { "CMD_CPFSUB", "001034", "CMD", nRecno } ) //"Deve ser um CPF válido e diferente do CPF do declarante e do empregado."
			EndIf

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

	//indCumprParc
	If Empty( CMD->CMD_INDCUM )
		aAdd( aLogErro, { "CMD_INDCUM", "000010", "CMD", nRecno } ) //"Campo Inconsistente ou Vazio"
	ElseIf !( CMD->CMD_INDCUM $ ( "0|1|2|3|4" ) )
		aAdd( aLogErro, { "CMD_INDCUM", "000006", "CMD", nRecno } ) //"Conteúdo do campo não condiz com as opções possíveis."
	EndIf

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
	
	If TafLayESoc("02_04_02")
		//nrCertObito
		If !Empty(CMD->CMD_NRATES) 	
			If !Substr(CMD->CMD_NRATES,15,1) $ '4|7'
				aAdd( aLogErro , { "CMD_NRATES" , "001135" , "CMD" , nRecno } ) //Campo Inconsistente ou Vazio
			EndIf
		EndIf
		
		//nrProcJud
		If !Empty(CMD->CMD_PROCCS)
		
			 cIdIndMat := Posicione("C1G",8,xFilial("C1G")+CMD->CMD_PROCCS+"1","C1G_INDMAT")
			 cIndMatProcss := Posicione("LE7",3,xFilial("LE7")+cIdIndMat,"LE7_CODIGO")
			 
			 If Alltrim(cIndMatProcss) <> '7'
			 	aAdd( aLogErro, { "CMD_PROCCS", "001136", "CMD", nRecno } ) //"Deve ser um número de processo judicial válido e existente na Tabela de Processos (S-1070), com {indMatProc} = [7]."
			 EndIf
		EndIf
		
	EndIf
	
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

	If !TafLayESoc("02_04_02")
		//idConsig
		If Empty( CMD->CMD_INDCSG )
			aAdd( aLogErro, { "CMD_INDCSG", "000010", "CMD", nRecno } ) //"Campo Inconsistente ou Vazio"
		ElseIf !( CMD->CMD_INDCSG $ "1|2|" )
			aAdd( aLogErro, { "CMD_INDCSG", "000006", "CMD", nRecno } ) //"Conteúdo do campo não condiz com as opções possíveis."
		EndIf
	
		If CMD->CMD_INDCSG == "1"
			//insConsig
			If Empty( CMD->CMD_INSCSG )
				aAdd( aLogErro, { "CMD_INSCSG", "000010", "CMD", nRecno } ) //"Campo Inconsistente ou Vazio"
			EndIf
	
			//nrContr
			If Empty( CMD->CMD_NRCONT )
				aAdd( aLogErro, { "CMD_NRCONT", "000010", "CMD", nRecno } ) //"Campo Inconsistente ou Vazio"
			ElseIf !isNumeric(CMD->CMD_NRCONT)
				aAdd( aLogErro, { "CMD_NRCONT", "001075", "CMD", nRecno } ) // Apenas números são aceitos {1234567890}
			EndIf
		EndIf
		
		

	EndIf

	DBSelectArea( "T3G" )
	T3G->( DBSetOrder( 1 ) )
	DBSelectArea( "T05" )
	T05->( DBSetOrder( 1 ) )
	DBSelectArea( "T15" )
	T15->( DBSetOrder( 1 ) )
	DBSelectArea( "T16" )
	T16->( DBSetOrder( 1 ) )
	DBSelectArea( "T5I" )
	T5I->( DBSetOrder( 1 ) )
	DBSelectArea( "T5J" )
	T5J->( DBSetOrder( 1 ) )
	DBSelectArea( "T5Q" )
	T5Q->( DBSetOrder( 1 ) )
	DBSelectArea( "T5S" )
	T5S->( DBSetOrder( 1 ) )

	DBSelectArea( "T88" )
	T88->( DBSetOrder( 1 ) )

	DBSelectArea( "C88" )
	C88->( DBSetOrder( 1 ) )
	DBSelectArea( "C92" )
	C92->( DBSetOrder( 2 ) )
	DBSelectArea( "C8R" )
	C8R->( DBSetOrder( 5 ) )
	DBSelectArea( "C8T" )
	C8T->( DBSetOrder( 1 ) )
	DBSelectArea( "C87" )
	C87->( DBSetOrder( 1 ) )
	DBSelectArea( "T87" )
	T87->( DBSetOrder( 4 ) )

	If T06->( MsSeek( xFilial( "T06" ) + CMD->( CMD_ID + CMD_VERSAO ) ) )
		While T06->( !Eof() ) .and. T06->( T06_FILIAL + T06_ID + T06_VERSAO ) == xFilial( "T06" ) + CMD->( CMD_ID + CMD_VERSAO )

			//Alterações para atender o laouyt do E-Social 2.4.01. Evento S-2299. 
			If !Empty(T06->T06_IDEDMD) 
				If cMotDes $ ( "10|11|12|25|28|29|30|34" )
					aAdd( aLogErro, { "T06_IDEDMD", "001094", "CMD", nRecno } ) //STR1094 - "Este campo não deve ser preenchido quando o motivo de desligamento for igual a (10|11|12|25|28|29|30|34)."    
				Else
					If CMD->CMD_DTDESL < TAFGetIniNPeriod()
						if TafLayESoc("02_04_02")
							aAdd( aLogErro, { "T06_IDEDMD", "001115", "CMD", nRecno } ) //STR1125 - "Este campo só é obrigatório quando a ({dtDeslig} for anterior ao início de obrigatoriedade dos eventos periódicos para o empregador."
						else
							if getNewPar( 'MV_TAFAMBE' , '' ) == '1'
								aAdd( aLogErro, { "T06_IDEDMD", "001093", "CMD", nRecno } ) //STR1093 - "Este campo só é obrigatório quando a ({dtDeslig} for anterior ao início de obrigatoriedade dos eventos periódicos para o empregador e {tpAmb} = [1])."
							endif
						endif
					EndIf
				EndIf
			EndIf

			If T3G->( MsSeek( xFilial( "T3G" ) + T06->( T06_ID + T06_VERSAO + T06_IDEDMD ) ) )
				While T3G->( !Eof() ) .and. T3G->( T3G_FILIAL + T3G_ID + T3G_VERSAO + T3G_RECPAG ) == xFilial( "T3G" ) + T06->( T06_ID + T06_VERSAO + T06_IDEDMD )

					If Empty( T3G->T3G_LOTTRB )
						aAdd( aLogErro, { "T3G_LOTTRB", "000010", "CMD", nRecno } ) //"Campo Inconsistente ou Vazio"
					EndIf

					If Empty( T3G->T3G_ESTABE )
						aAdd( aLogErro, { "T3G_ESTABE", "000010", "CMD", nRecno } ) //"Campo Inconsistente ou Vazio"
					Else
						cClassTrib := Posicione( "C1E", 3, xFilial( "T3G" ) + cFilAnt, "C1E_CLAFIS" )
						cClassTrib := Posicione( "C8D", 1, xFilial( "C8E" ) + cClassTrib, "C8D_CODIGO" )

						If Len( SM0->M0_CGC ) == 11 //Se CPF na inscrição quer dizer que é um empregador doméstico
							aAdd( aLogErro, { "T3G_ESTABE", "000887", "T3G", nRecno } ) //"Para empregador doméstico o tipo de inscrição deve ser 2 (grupo "ideEstabLot")"
						Else
							cTpInsEst := Posicione( "C92", 5, xFilial( "C92" ) + T3G->T3G_ESTABE + "1", "C92_TPINSC" )

							If cClassTrib == "21"
								If !( cTpInsEst $ "3|4" )
									aAdd( aLogErro, { "T3G_ESTABE", "000884", "CMD", nRecno } ) //"Se "ClassTrib" é igual 21 (evento S-1000) o tipo de inscrição deve ser 3 ou 4 (grupo "ideEstabLot")
								EndIf
							ElseIf cClassTrib == "22"
								If !( cTpInsEst == "3" )
									aAdd( aLogErro, { "T3G_ESTABE", "000885", "CMD", nRecno } ) //Se "ClassTrib" é igual 22 (evento S-1000) o tipo de inscrição deve ser igual a 3 (grupo "ideEstabLot")
								EndIf
							Else
								If !( cTpInsEst $ "1|4" )
									aAdd( aLogErro, { "T3G_ESTABE", "000886", "CMD", nRecno } ) //Se "ClassTrib" é diferente de 21 ou 22 (evento S-1000) o tipo de inscrição deve ser igual a 1 ou 4 (grupo "ideEstabLot")
								EndIf
							EndIf
						EndIf
					EndIf

					If !Empty( T3G->T3G_GRAUEX )
						C88->( MsSeek( xFilial( "C88" ) + T3G->T3G_GRAUEX ) )
						If !( C88->C88_CODIGO $ "1|2|3|4|" )
							aAdd( aLogErro, { "T3G_GRAUEX", "001043", "CMD", nRecno } ) //"Grau de exposição a agentes nocivos deve ser preenchido com os valores [1], [2], [3] ou [4]."
						EndIf
					EndIf

					If T05->( MsSeek( xFilial( "T05" ) + T3G->( T3G_ID + T3G_VERSAO + T3G_RECPAG + T3G_ESTABE + T3G_LOTTRB ) ) )
						lInc31 := .F.
						lInc32 := .F.
						lInc34 := .F.
						lInc35 := .F.
						nSomaDes31 := 0
						nSomaVen31 := 0
						nSomaDes32 := 0
						nSomaVen32 := 0
						nSomaDes34 := 0
						nSomaVen34 := 0
						nSomaDes35 := 0
						nSomaVen35 := 0
						nSmVen := 0
						nSmDes := 0

						While T05->( !Eof() ) .and. T05->( T05_FILIAL + T05_ID + T05_VERSAO + T05_RECPAG + T05_ESTABE + T05_LOTTRB ) == xFilial( "T05" ) + T3G->( T3G_ID + T3G_VERSAO + T3G_RECPAG + T3G_ESTABE + T3G_LOTTRB )

							cChaveRub := T05->T05_CODRUB
							If C8R->( MsSeek( xFilial( "C8R" ) + cChaveRub + "1" ) )
								If C9V->( MsSeek( xFilial( "C9V" ) + cChave ) ) .and. CUP->( MsSeek( xFilial( "CUP" ) + cChave ) )
									If C8T->( MsSeek( xFilial( "C8T" ) + C8R->C8R_CINTPS ) ) .and. ( C8T->C8T_CODIGO $ ( "23|24|61" ) )
										If C87->( MsSeek( xFilial( "C87" ) + AllTrim( CUP->CUP_CODCAT ) ) )
											If !( CUP->CUP_TPREGP == "2" )
												aAdd( aLogErro, { "T05_CODRUB", "000731", "CMD", nRecno } ) //"O {codIncCP} da tabela de rubricas só pode indicar [23, 24, 61] se o trabalhador tiver como {tpRegPrev} do vínculo seja igual [2]."
											EndIf
										EndIf
									EndIf
								EndIf

								cIncIRRF := Posicione( "C8U", 1, xFilial( "C8U" ) + C8R->C8R_CINTIR, "C8U_CODIGO" )
								If cIncIRRF $ "31,32,33,34,35,51,52,53,54,55,56,57,58,81,82,83"
									aAdd( aLogErro, { "T05_CODRUB", "001057", "CMD", nRecno } ) //"Não pode ser utilizada rubrica cujo {codIncIRRF} em S-1010 seja igual a [31, 32, 33, 34, 35, 51, 52, 53, 54, 55, 81, 82, 83]."
								EndIf

								cIncCP := Posicione( "C8T", 1, xFilial( "C8T" ) + C8R->C8R_CINTPS, "C8T_CODIGO" )
								If cIncCP == "31"
									lInc31 := .T.
									If C8R->C8R_INDTRB $ "2|4"
										nSomaDes31 += T05->T05_VLRRUB
									ElseIf C8R->C8R_INDTRB $ "1|3"
										nSomaVen31 += T05->T05_VLRRUB
									EndIf
								ElseIf cIncCP == "32"
									lInc32 := .T.
									If C8R->C8R_INDTRB $ "2|4"
										nSomaDes32 += T05->T05_VLRRUB
									ElseIf C8R->C8R_INDTRB $ "1|3"
										nSomaVen32 += T05->T05_VLRRUB
									EndIf
								ElseIf cIncCP == "34"
									lInc34 := .T.
									If C8R->C8R_INDTRB $ "2|4"
										nSomaDes34 += T05->T05_VLRRUB
									ElseIf C8R->C8R_INDTRB $ "1|3"
										nSomaVen34 += T05->T05_VLRRUB
									EndIf
								ElseIf cIncCP == "35"
									lInc35 := .T.
									If C8R->C8R_INDTRB $ "2|4"
										nSomaDes35 += T05->T05_VLRRUB
									ElseIf C8R->C8R_INDTRB $ "1|3"
										nSomaVen35 += T05->T05_VLRRUB
									EndIf
								EndIf

								//--------------------------------
								//VALIDAÇÃO ID TAB. RUBRICA - T05
								//--------------------------------
								If Empty( C8R->C8R_IDTBRU )
									aAdd( aLogErro, { "T05_CODRUB", "000999", "CMD", nRecno } ) //"O campo {ideTabRubr} deve  ser preenchido para a rubrica informada."
								EndIf

								If C8R->C8R_INDTRB $ "1"
									nSmVen += T05->T05_VLRRUB
								ElseIf C8R->C8R_INDTRB $ "2"
									nSmDes += T05->T05_VLRRUB
								EndIf
							Else
								aAdd( aLogErro, { "T05_CODRUB", "000889", "CMD", nRecno } ) //"O código da rúbrica deve existir na tabela S-1010"
							EndIf
							T05->( DBSkip() )
						EndDo

						//Para as rubricas cujo {codIncCP} = [31, 32, 34, 35], o somatório do valor das rubricas cujo ({tpRubr} = [2,4]) deverá ser maior
						//ou igual ao somatório do valor das rubricas cujo ({tpRubr} = [1,3]), considerando cada um dos códigos {codIncCP} individualmente.
						If	( lInc31 .and. nSomaDes31 < nSomaVen31 ) .or.;
							( lInc32 .and. nSomaDes32 < nSomaVen32 ) .or.;
							( lInc34 .and. nSomaDes34 < nSomaVen34 ) .or.;
							( lInc35 .and. nSomaDes35 < nSomaVen35 )
							aAdd( aLogErro, { "T05_VLRRUB", "000971", "T05", nRecno } ) //"Para as rubricas cujo {codIncCP} = [31, 32, 34, 35], o somatório do valor das rubricas cujo ({tpRubr} = [2,4]) deverá ser maior ou igual ao somatório do valor das rubricas cujo ({tpRubr} = [1,3]), considerando cada um dos códigos {codIncCP} individualmente."
						EndIf

						//O somatório dos Vencimentos deve ser maior ou igual ao somatório dos Descontos.
						If !( nSmVen >= nSmDes )
							aAdd( aLogErro, { "T05_VLRRUB", "000972", "T05", nRecno } ) //"O somatório dos Vencimentos deve ser maior ou igual ao somatório dos Descontos."
						EndIf
					EndIf

					If T15->( MsSeek( xFilial( "T15" ) + T3G->( T3G_ID + T3G_VERSAO + T3G_RECPAG + T3G_ESTABE + T3G_LOTTRB ) ) )
						While T15->( !Eof() ) .and. T15->( T15_FILIAL + T15_ID + T15_VERSAO + T15_RECIBO + T15_ESTABE + T15_LOTACA ) == xFilial( "T15" ) + T3G->( T3G_ID + T3G_VERSAO + T3G_RECPAG + T3G_ESTABE + T3G_LOTTRB )

							If T16->( MsSeek( xFilial( "T16" ) + T15->( T15_ID + T15_VERSAO + T15_RECIBO + T15_ESTABE + T15_LOTACA + T15_CNPJOP + T15_REGANS ) ) )
								While T16->( !Eof() ) .and. T16->( T16_FILIAL + T16_ID + T16_VERSAO + T16_RECIBO + T16_ESTABE + T16_LOTACA + T16_CNPJOP + T16_REGANS ) == xFilial( "T16" ) + T15->( T15_ID + T15_VERSAO + T15_RECIBO + T15_ESTABE + T15_LOTACA + T15_CNPJOP + T15_REGANS )

									If !Empty( T16->T16_CPFDEP )
										If !CGC( T16->T16_CPFDEP,, .F. )
											aAdd( aLogErro, { "T16_CPFDEP", "000646", "CMD", nRecno } ) //"O CPF é inválido."
										EndIf

										If !lCPFDuplic .and. aScan( aCPF, { |x| x = T16->T16_CPFDEP } ) > 0
											lCPFDuplic := .T.
											aAdd( aLogErro, { "T16_CPFDEP", "000645", "CMD", nRecno } ) //"Não pode haver mais de um dependente com o mesmo número do CPF."
										EndIf
										aAdd( aCPF, T16->T16_CPFDEP )
									Else
										If xFunAge( T16->T16_DTNDEP, dDataBase ) >= 12			
											aAdd( aLogErro, { "T16_CPFDEP", "000942", "CMD", nRecno } ) //"O preenchimento do CPF é obrigatório se o dependente possuir doze anos ou mais."
										EndIf
									EndIf

									If Len( SM0->M0_CGC ) <= 11
										If SM0->M0_CGC == T16->T16_CPFDEP
											aAdd( aLogErro, { "T16_CPFDEP", "001023", "CMD", nRecno } ) //"Em arquivo de empregador Pessoa Física, deve ser diferente do CPF informado em {ideEmpregador}."
										EndIf
									EndIf

									T16->( DBSkip() )
								EndDo
							EndIf

							T15->( DBSkip() )
						EndDo
					EndIf

					T3G->( DBSkip() )
				EndDo
			EndIf

			If T5I->( MsSeek( xFilial( "T5I" ) + T06->( T06_ID + T06_VERSAO + T06_IDEDMD ) ) )
				While T5I->( !Eof() ) .and. T5I->( T5I_FILIAL + T5I_ID + T5I_VERSAO + T5I_IDEDMD ) == xFilial( "T5I" ) + T06->( T06_ID + T06_VERSAO + T06_IDEDMD )
					//dtAcConv
					//Deve ser uma data compreendida no mês em que ocorreu o desligamento conforme informado no campo {dtDeslig} ou em mês anterior.
					If Empty( T5I->T5I_DTACCO )
						aAdd( aLogErro, { "T5I_DTACCO", "000010", "CMD", nRecno } ) //"Campo Inconsistente ou Vazio."
					ElseIf T5I->T5I_DTACCO > LastDay( CMD->CMD_DTDESL, 2 )
						aAdd( aLogErro, { "T5I_DTACCO", "001025", "CMD", nRecno } ) //"Deve ser uma data compreendida no mês em que ocorreu o desligamento conforme informado no campo 'Data Desligamento' ou em mês anterior."
					EndIf

					//tpAcConv
					//Valores Válidos: A, B, C, D, E
					If Empty( T5I->T5I_TPACCO )
						aAdd( aLogErro, { "T5I_TPACCO", "000010", "CMD", nRecno } ) //"Conteúdo do campo não condiz com as opções possíveis."
					ElseIf !( T5I->T5I_TPACCO $ "1|2|3|4|5" )
						aAdd( aLogErro, { "T5I_TPACCO", "000006", "CMD", nRecno } ) //"Deve ser uma data compreendida no mês em que ocorreu o desligamento conforme informado no campo 'Data Desligamento' ou em mês anterior."
					EndIf

					//compAcConv
					//Deve ser maior ou igual ao mês/ano informado em {dtDeslig}.
					If !Empty( T5I->T5I_COMPAC ) .and. T5I->T5I_COMPAC < AllTrim( Str( Year( CMD->CMD_DTDESL ) ) ) + AllTrim( Str( Month( CMD->CMD_DTDESL ) ) )
						aAdd( aLogErro, { "T5I_COMPAC", "001041", "CMD", nRecno } ) //"Deve ser maior ou igual ao mês/ano informado em 'Data Desligamento'."
					EndIf

					//Preenchimento obrigatório se {tpAcConv} = [A, B, C, D].
					If Empty( T5I->T5I_COMPAC ) .and. T5I->T5I_TPACCO $ "1|2|3|4"
						aAdd( aLogErro, { "T5I_COMPAC", "000010", "CMD", nRecno } ) //"Campo Inconsistente ou Vazio."
					EndIf

					If T5J->( MsSeek( xFilial( "T5J" ) + T5I->( T5I_ID + T5I_VERSAO + T5I_IDEDMD + DToS( T5I_DTACCO ) + T5I_TPACCO ) ) )
						While T5J->( !Eof() ) .and. T5J->( T5J_FILIAL + T5J_ID + T5J_VERSAO + T5J_IDEDMD + DToS( T5J_DTACCO ) + T5J_TPACCO ) == xFilial( "T5J" ) + T5I->( T5I_ID + T5I_VERSAO + T5I_IDEDMD + DToS( T5I_DTACCO ) + T5I_TPACCO )

							If T5Q->( MsSeek( xFilial( "T5Q" ) + T5J->( T5J_ID + T5J_VERSAO + T5J_IDEDMD + DToS( T5J_DTACCO ) + T5J_TPACCO + T5J_PERREF ) ) )
								While T5Q->( !Eof() ) .and. T5Q->( T5Q_FILIAL + T5Q_ID + T5Q_VERSAO + T5Q_IDEDMD + DToS( T5Q_DTACCO ) + T5Q_TPACCO + T5Q_PERREF ) == xFilial( "T5Q" ) + T5J->( T5J_ID + T5J_VERSAO + T5J_IDEDMD + DToS( T5J_DTACCO ) + T5J_TPACCO + T5J_PERREF )

									If !Empty( T5Q->T5Q_GRAUEX )
										C88->( MsSeek( xFilial( "C88" ) + T5Q->T5Q_GRAUEX ) )
										If !( C88->C88_CODIGO $ "1|2|3|4|" )
											aAdd( aLogErro, { "T5Q_GRAUEX", "001043", "CMD", nRecno } ) //"Grau de exposição a agentes nocivos deve ser preenchido com os valores [1], [2], [3] ou [4]."
										EndIf
									EndIf

									If T5S->( MsSeek( xFilial( "T5S" ) + T5Q->( T5Q_ID + T5Q_VERSAO + T5Q_IDEDMD + DToS( T5Q_DTACCO ) + T5Q_TPACCO + T5Q_PERREF + T5Q_ESTABE + T5Q_LOTTRB ) ) )
										While T5S->( !Eof() ) .and. T5S->( T5S_FILIAL + T5S_ID + T5S_VERSAO + T5S_IDEDMD + DToS( T5S_DTACCO ) + T5S_TPACCO + T5S_PERREF + T5S_ESTABE + T5S_LOTTRB ) == xFilial( "T5S" ) + T5Q->( T5Q_ID + T5Q_VERSAO + T5Q_IDEDMD + DToS( T5Q_DTACCO ) + T5Q_TPACCO + T5Q_PERREF + T5Q_ESTABE + T5Q_LOTTRB )

											If TAFTabVig( "C8R", T5S->T5S_CODRUB, T5S->T5S_PERREF, .T. )
												C9V->( DBSetOrder( 2 ) )
												If C9V->( MsSeek( xFilial( "C9V" ) + cChave ) ) .and. CUP->( MsSeek( xFilial( "CUP" ) + CMD->CMD_FUNC ) )
													If C8T->( MsSeek( xFilial( "C8T" ) + C8R->C8R_CINTPS ) ) .and. ( C8T->C8T_CODIGO $ ( "23|24|61" ) )
														If !( CUP->CUP_TPREGP == "2" )
															aAdd( aLogErro, { "T5S_CODRUB", "000731", "CMD", nRecno } ) //"O {codIncCP} da tabela de rubricas só pode indicar [23, 24, 61] se o trabalhador tiver como {tpRegPrev} do vínculo seja igual [2]."
														EndIf
													EndIf
												EndIf

												cIncIRRF := Posicione( "C8U", 1, xFilial( "C8U" ) + C8R->C8R_CINTIR, "C8U_CODIGO" )
												If cIncIRRF $ "31,32,33,34,35,51,52,53,54,55,56,57,58,81,82,83"
													aAdd( aLogErro, { "T5S_CODRUB", "001057", "CMD", nRecno } ) //"Não pode ser utilizada rubrica cujo {codIncIRRF} em S-1010 seja igual a [31, 32, 33, 34, 35, 51, 52, 53, 54, 55, 81, 82, 83]."
												EndIf
											Else
												aAdd( aLogErro, { "T5S_CODRUB", "000889", "CMD", nRecno } ) //"O código da rúbrica deve existir na tabela S-1010"
											EndIf

											T5S->( DBSkip() )
										EndDo
									EndIf

									T5Q->( DBSkip() )
								EndDo
							EndIf

							T5J->( DBSkip() )
						EndDo
					EndIf

					T5I->( DBSkip() )
				EndDo
			EndIf

			If T88->( MsSeek( xFilial( "T88" ) + T06->( T06_ID + T06_VERSAO + T06_IDEDMD ) ) )
				lInterm := .T.
				While T88->( !Eof() ) .and. T88->( T88_FILIAL + T88_ID + T88_VERSAO + T88_IDEDMD ) == xFilial( "T88" ) + T06->( T06_ID + T06_VERSAO + T06_IDEDMD )
					//codConv
					//O valor informado deve existir no evento "Convocação para Trabalho Intermitente - S-2260".
					If Empty( T88->T88_IDCODC )
						aAdd( aLogErro, { "T88_IDCODC", "000010", "CMD", nRecno } ) //"Campo Inconsistente ou Vazio."
					Else
						If !( T87->( MsSeek( xFilial( "T87" ) + T88->T88_IDCODC + "1" ) ) )
							aAdd( aLogErro, { "T88_IDCODC", "001036", "CMD", nRecno } ) //"O valor informado deve existir no evento 'Convocação para Trabalho Intermitente - S-2260'."
						EndIf
					EndIf
					T88->( DBSkip() )
				EndDo
			EndIf

			T06->( DBSkip() )
		EndDo
	EndIf

	//infoTrabInterm - OC (se categoria do trabalhador = [111]);N (nos demais casos).
	If cCodCat == "111" .and. !lInterm
		aAdd( aLogErro, { "T88_IDCODC", "001037", "CMD", nRecno } ) //"Deve ser indicado as Informações da(s) convocação(ões) de trabalho intermitente em caso de categoria do trabalhador '111'."
	EndIf

	DBSelectArea( "T3H" )
	T3H->( DBSetOrder( 1 ) )

	DBSelectArea( "C1G" )
	C1G->( DBSetOrder( 8 ) )

	DBSelectArea( "LE7" )
	LE7->( DBSetOrder( 3 ) )

	If T3H->( msSeek( xFilial( "T3H" ) + CMD->( CMD_ID + CMD_VERSAO ) ) )	
		while T3H->( !eof() ) .and. T3H->(T3H_FILIAL + T3H_ID + T3H_VERSAO) == xFilial("CMD") + CMD->(CMD_ID + CMD_VERSAO)

			If Empty(T3H->T3H_IDSUSP)
				if TafLayESoc("02_04_02")
					if T3H->T3H_TPTRIB $ "1/2"
						aAdd(aLogErro,{"T3H_IDSUSP","000010","CMD",nRecno}) //Campo Inconsistente ou Vazio
					endif
				else
					aAdd(aLogErro,{"T3H_IDSUSP","000010","CMD",nRecno}) //Campo Inconsistente ou Vazio
				endif
			Else
				xValRegTab( "T5L", T3H->T3H_IDSUSP, 1,, @aLogErro,, { "CMD", "T3H_CODSUS", nRecno } )
			EndIf

			If Empty(T3H->T3H_IDPROC)
				aAdd(aLogErro,{"T3H_IDPROC","000010","CMD",nRecno}) //Campo Inconsistente ou Vazio
			Else
				//Informar um número de processo judicial cadastrado através do evento S-1070, cujo {indMatProc} seja igual a:
				//[1] se {tpTrib} = [1, 2];
				//[7] se {tpTrib} = [3];
				//[8] se {tpTrib} = [4].
				If C1G->( MsSeek( xFilial( "C1G" ) + T3H->T3H_IDPROC + "1" ) )
					LE7->( MsSeek( xFilial( "LE7" ) + C1G->C1G_INDMAT ) )

					If T3H->T3H_TPTRIB $ "1|2" .and. LE7->LE7_CODIGO <> "1"
						aAdd( aLogErro, { "T3H_IDPROC", "001042", "CMD", nRecno } ) //"Informar um número de processo cadastrado através do evento S-1070, cujo indicativo da matéria do processo seja igual a: [1] se #1 = [1,2]; [7] se #1 = [3]; [8] se #1 = [4]."
					ElseIf T3H->T3H_TPTRIB == "3" .and. LE7->LE7_CODIGO <> "7"
						aAdd( aLogErro, { "T3H_IDPROC", "001042", "CMD", nRecno } ) //"Informar um número de processo cadastrado através do evento S-1070, cujo indicativo da matéria do processo seja igual a: [1] se #1 = [1,2]; [7] se #1 = [3]; [8] se #1 = [4]."
					ElseIf T3H->T3H_TPTRIB == "4" .and. LE7->LE7_CODIGO <> "8"
						aAdd( aLogErro, { "T3H_IDPROC", "001042", "CMD", nRecno } ) //"Informar um número de processo cadastrado através do evento S-1070, cujo indicativo da matéria do processo seja igual a: [1] se #1 = [1,2]; [7] se #1 = [3]; [8] se #1 = [4]."
					EndIf

				//Validação: O processo deve existir na tabela de processos.
				Else
					aAdd( aLogErro, { "T3H_IDPROC", "000817", "CMD", nRecno } ) //"O Processo Judicial deve existir na Tabela de Processos (S-1070)."
				EndIf
			EndIf

			If Empty(T3H->T3H_TPTRIB)
				aAdd(aLogErro,{"T3H_TPTRIB","000010","CMD",nRecno}) //Campo Inconsistente ou Vazio
			EndIf
			
			T3H->(DBSkip())
		EndDo
	EndIf
	
	if TafLayESoc("02_04_02")
	
		dBSelectArea("C9J")
		C9J->(dBSetOrder(1))
		If C9J->(MsSeek(xFilial("C9J") + CMD->(CMD_ID + CMD_VERSAO)))
			While C9J->(!Eof()) .And. C9J->(C9J_FILIAL + C9J_ID + C9J_VERSAO) == xFilial("CMD") + CMD->(CMD_ID + CMD_VERSAO)
									
					If C9J->C9J_VLREMU <= 0
						aAdd(aLogErro,{"C9J_VLREMU","000520", "CMD", nRecno }) //STR0520 - "O valor informado no campo deve ser maior que 0 (zero)."
					EndIf
		
				C9J->(DBSkip())
			EndDo
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := iif( len( aLogErro ) > 0 , "1" , "0" )
	
	Begin Transaction 
		if RecLock( "CMD" , .F. )
			CMD->CMD_STATUS := cStatus
			CMD->( msUnlock() )
		endif
	End Transaction 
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
Funcao que gera a exclusão do evento (S-3000)

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@Author Vitor Henrique Ferreira
@Since 30/06/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc )

Local oModelCMD	as object
Local oModelT06	as object
Local oModelT3G	as object
Local oModelT05	as object
Local oModelT15	as object
Local oModelT16	as object
Local oModelT5I	as object
Local oModelT5J	as object
Local oModelT5Q	as object
Local oModelT5S	as object
Local oModelT88	as object
Local oModelC9J	as object
Local oModelT3H	as object

Local cVerAnt		as character
Local cProtocolo	as character
Local cVersao		as character
Local cChvRegAnt	as character
Local cEvento		as character

Local nOperation	as numeric
Local nI			as numeric
Local nJ			as numeric
Local nK			as numeric
Local nL			as numeric
Local nlI  		as numeric
Local nlY  		as numeric
Local nT06			as numeric
Local nT06Add 	as numeric
Local nT3G			as numeric 
Local nT3GAdd 	as numeric
Local nT05 		as numeric 
Local nT05Add 	as numeric
Local nT15 		as numeric
Local nT15Add 	as numeric
Local nT16 		as numeric
Local nT16Add 	as numeric
Local nT5I 		as numeric
Local nT5IAdd 	as numeric
Local nT5J 		as numeric
Local nT5JAdd 	as numeric
Local nT5Q 		as numeric
Local nT5QAdd 	as numeric
Local nT5S 		as numeric
Local nT5SAdd 	as numeric
Local nT88 		as numeric
Local nT88Add 	as numeric
Local nC9J 		as numeric
Local nC9JAdd 	as numeric
Local nT3H 		as numeric
Local nT3HAdd 	as numeric

Local aGrava		as array
Local aGravaT06	as array
Local aGravaT3G	as array
Local aGravaT05	as array
Local aGravaT15	as array
Local aGravaT16	as array
Local aGravaT5I	as array
Local aGravaT5J	as array
Local aGravaT5Q	as array
Local aGravaT5S	as array
Local aGravaT88	as array
Local aGravaC9J	as array
Local aGravaT3H	as array

oModelCMD	:=	Nil
oModelT06	:=	Nil
oModelT3G	:=	Nil
oModelT05	:=	Nil
oModelT15	:=	Nil
oModelT16	:=	Nil
oModelT5I	:=	Nil
oModelT5J	:=	Nil
oModelT5Q	:=	Nil
oModelT5S	:=	Nil
oModelT88	:=	Nil
oModelC9J	:=	Nil
oModelT3H	:=	Nil

cVerAnt	:=	""
cProtocolo	:=	""
cVersao	:=	""
cChvRegAnt	:=	""
cEvento	:=	""

nOperation	:=	oModel:GetOperation()
nI			:=	0
nJ			:=	0
nK			:=	0
nL			:=	0
nlI  		:= 	0 
nlY  		:= 	0 
nT06		:= 	0 
nT06Add 	:= 	0 
nT3G		:= 	0  
nT3GAdd 	:= 	0 
nT05 		:= 	0  
nT05Add 	:= 	0 
nT15 		:= 	0 
nT15Add 	:= 	0 
nT16 		:= 	0 
nT16Add 	:= 	0 
nT5I 		:= 	0 
nT5IAdd 	:= 	0 
nT5J 		:= 	0 
nT5JAdd 	:= 	0 
nT5Q 		:= 	0 
nT5QAdd 	:= 	0 
nT5S 		:= 	0 
nT5SAdd 	:= 	0
nT88 		:= 	0
nT88Add 	:= 	0
nC9J 		:= 	0 
nC9JAdd 	:= 	0 
nT3H 		:= 	0 
nT3HAdd 	:= 	0 

aGrava		:=	{}
aGravaT06	:=	{}
aGravaT3G	:=	{}
aGravaT05	:=	{}
aGravaT15	:=	{}
aGravaT16	:=	{}
aGravaT5I	:=	{}
aGravaT5J	:=	{}
aGravaT5Q	:=	{}
aGravaT5S	:=	{}
aGravaT88	:=	{}
aGravaC9J	:=	{}
aGravaT3H	:=	{}

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction	
	
	//Posiciona o item
	dbSelectArea("CMD")
	("CMD")->( DBGoTo( nRecno ) )
	
	//Carrego a Estrutura dos Models a serem gravados	
	oModelCMD  := oModel:GetModel( "MODEL_CMD" 	)
	oModelT06  := oModel:GetModel( "MODEL_T06" 	)
	oModelT3G  := oModel:GetModel( "MODEL_T3G" 	)
	oModelT05  := oModel:GetModel( "MODEL_T05" 	)
	oModelT15  := oModel:GetModel( "MODEL_T15" 	)
	oModelT16  := oModel:GetModel( "MODEL_T16"	)
	oModelT5I  := oModel:GetModel( "MODEL_T5I"	)
	oModelT5J  := oModel:GetModel( "MODEL_T5J"	)
	oModelT5Q  := oModel:GetModel( "MODEL_T5Q" 	)			
	oModelT5S  := oModel:GetModel( "MODEL_T5S" 	)		
	oModelT88  := oModel:GetModel( "MODEL_T88"	)			
	oModelC9J  := oModel:GetModel( "MODEL_C9J"	)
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

	For nlI := 1 To 1
		For nlY := 1 To Len( oModelCMD:aDataModel[ nlI ] )			
			Aadd( aGrava, { oModelCMD:aDataModel[ nlI, nlY, 1 ], oModelCMD:aDataModel[ nlI, nlY, 2 ] } )									
		Next
	Next 
	
	//T06
	If T06->(MsSeek(xFilial("T06")+CMD->(CMD_ID + CMD_VERSAO) ) )
		For nT06 := 1 To oModel:GetModel( 'MODEL_T06' ):Length() 
			oModel:GetModel( 'MODEL_T06' ):GoLine(nT06)
			
			If !oModel:GetModel( 'MODEL_T06' ):IsDeleted()								
				aAdd (aGravaT06 ,{oModelT06:GetValue('T06_IDEDMD')})
				
				
				//T3G		  		
				For nT3G := 1 to oModel:GetModel( "MODEL_T3G" ):Length()
					oModel:GetModel( "MODEL_T3G" ):GoLine(nT3G)
					If !oModel:GetModel( 'MODEL_T3G' ):IsEmpty()	
						If !oModel:GetModel( "MODEL_T3G" ):IsDeleted()
							aAdd (aGravaT3G ,{oModelT06:GetValue('T06_IDEDMD'),;
											  oModelT3G:GetValue('T3G_ESTABE'),;
							 				  oModelT3G:GetValue('T3G_LOTTRB'),;
											  oModelT3G:GetValue('T3G_GRAUEX'),;
							 				  oModelT3G:GetValue('T3G_INDCSU')})
											  
											  
							//T05		  		
							For nT05 := 1 to oModel:GetModel( "MODEL_T05" ):Length()
								oModel:GetModel( "MODEL_T05" ):GoLine(nT05)
								If !oModel:GetModel( 'MODEL_T05' ):IsEmpty()	
									If !oModel:GetModel( "MODEL_T05" ):IsDeleted()
										aAdd (aGravaT05 ,{oModelT06:GetValue('T06_IDEDMD'),;
														  oModelT3G:GetValue('T3G_ESTABE'),;
														  oModelT3G:GetValue('T3G_LOTTRB'),;
														  oModelT05:GetValue('T05_CODRUB'),;  
														  oModelT05:GetValue('T05_QTDRUB'),; 
														  oModelT05:GetValue('T05_FATRUB'),;
														  oModelT05:GetValue('T05_VLRUNI'),;
														  oModelT05:GetValue('T05_VLRRUB')})  
							  
									EndIf
								EndIf
							Next nT05
																									
							//T15		  		
							For nT15 := 1 to oModel:GetModel( "MODEL_T15" ):Length()
								oModel:GetModel( "MODEL_T15" ):GoLine(nT15)
								If !oModel:GetModel( 'MODEL_T15' ):IsEmpty()	
									If !oModel:GetModel( "MODEL_T15" ):IsDeleted()
										aAdd (aGravaT15 ,{oModelT06:GetValue('T06_IDEDMD'),;
														  oModelT3G:GetValue('T3G_ESTABE'),;
														  oModelT3G:GetValue('T3G_LOTTRB'),;
														  oModelT15:GetValue('T15_CNPJOP'),;  
														  oModelT15:GetValue('T15_REGANS'),; 
														  oModelT15:GetValue('T15_VLPGTI')})  
										
										
										//T16
										For nT16 := 1 to oModel:GetModel( "MODEL_T16" ):Length()
											oModel:GetModel( "MODEL_T16" ):GoLine(nT16)
											If !oModel:GetModel( 'MODEL_T16' ):IsEmpty()	
												If !oModel:GetModel( "MODEL_T16" ):IsDeleted()
													aAdd (aGravaT16 ,{oModelT06:GetValue('T06_IDEDMD'),;
																	  oModelT3G:GetValue('T3G_ESTABE'),;
																	  oModelT3G:GetValue('T3G_LOTTRB'),;
																	  oModelT15:GetValue('T15_CNPJOP'),;  
																	  oModelT15:GetValue('T15_REGANS'),;
																	  oModelT16:GetValue('T16_SEQUEN'),;
																	  oModelT16:GetValue('T16_CPFDEP'),;
																	  oModelT16:GetValue('T16_DTNDEP'),;
																	  oModelT16:GetValue('T16_NOMDEP'),;
																	  oModelT16:GetValue('T16_VPGDEP'),;
																	  oModelT16:GetValue('T16_TPDEP')}) 
												EndIf
											EndIf
										Next nT16																						
									EndIf
								EndIf
							Next nT15	
						EndIf
					EndIf	
				Next nT3G
				
				//T5I
				For nT5I := 1 To oModel:GetModel( 'MODEL_T5I' ):Length() 
					oModel:GetModel( 'MODEL_T5I' ):GoLine(nT5I)									
					If !oModel:GetModel( 'MODEL_T5I' ):IsDeleted()								
						aAdd (aGravaT5I ,{oModelT06:GetValue('T06_IDEDMD')	,;
										  oModelT5I:GetValue('T5I_DTACCO')	,;
										  oModelT5I:GetValue('T5I_TPACCO') 	,;
										  oModelT5I:GetValue('T5I_DTEFAC')  ,;
										  oModelT5I:GetValue('T5I_DSC')		,;
										  oModelT5I:GetValue('T5I_COMPAC')  })
										  
						//T5J		  		
						For nT5J := 1 to oModel:GetModel( "MODEL_T5J" ):Length()
							oModel:GetModel( "MODEL_T5J" ):GoLine(nT5J)
							If !oModel:GetModel( 'MODEL_T5J' ):IsEmpty()	
								If !oModel:GetModel( "MODEL_T5J" ):IsDeleted()
									aAdd (aGravaT5J ,{oModelT06:GetValue('T06_IDEDMD')	,;
													  oModelT5I:GetValue('T5I_DTACCO')	,;
													  oModelT5I:GetValue('T5I_TPACCO') 	,;
													  oModelT5J:GetValue('T5J_PERREF')  })
									
									//T5Q		  		
									For nT5Q := 1 to oModel:GetModel( "MODEL_T5Q" ):Length()
										oModel:GetModel( "MODEL_T5Q" ):GoLine(nT5Q)
										If !oModel:GetModel( 'MODEL_T5Q' ):IsEmpty()	
											If !oModel:GetModel( 'MODEL_T5Q' ):IsDeleted()								
												aAdd (aGravaT5Q ,{oModelT06:GetValue('T06_IDEDMD')	,;
																  oModelT5I:GetValue('T5I_DTACCO')	,;
																  oModelT5I:GetValue('T5I_TPACCO') 	,;
																  oModelT5J:GetValue('T5J_PERREF')	,;
																  oModelT5Q:GetValue('T5Q_ESTABE')	,;
																  oModelT5Q:GetValue('T5Q_LOTTRB')	,; 
																  oModelT5Q:GetValue('T5Q_GRAUEX')	,;
																  oModelT5Q:GetValue('T5Q_INDCSU')	})
									  
												//T5S			  		
												For nT5S := 1 to oModel:GetModel( "MODEL_T5S" ):Length()
													oModel:GetModel( "MODEL_T5S" ):GoLine(nT5S)
													If !oModel:GetModel( 'MODEL_T5S' ):IsEmpty()	
														If !oModel:GetModel( "MODEL_T5S" ):IsDeleted()
															aAdd (aGravaT5S ,{oModelT06:GetValue('T06_IDEDMD')	,;
																			  oModelT5I:GetValue('T5I_DTACCO')	,;
																			  oModelT5I:GetValue('T5I_TPACCO') 	,;
																			  oModelT5J:GetValue('T5J_PERREF')	,;
																			  oModelT5Q:GetValue('T5Q_ESTABE')	,;
																			  oModelT5Q:GetValue('T5Q_LOTTRB')	,;  
																			  oModelT5S:GetValue('T5S_CODRUB')  ,;
																			  oModelT5S:GetValue('T5S_QTDRUB')	,;
																			  oModelT5S:GetValue('T5S_FATRUB')	,;
																			  oModelT5S:GetValue('T5S_VLRUNI')	,;
																			  oModelT5S:GetValue('T5S_VLRRUB')	}) 
												
															
														EndIf
													EndIf
												Next nT5S	
											EndIf
										EndIf
									Next nT5Q														
								EndIf
							EndIf
						Next nT5J									
					EndIf
				Next nT5I

				//T88
				For nT88 := 1 to oModel:GetModel( "MODEL_T88" ):Length()
					oModel:GetModel( "MODEL_T88" ):GoLine( nT88 )
					If !oModel:GetModel( "MODEL_T88" ):IsEmpty() .and. !oModel:GetModel( "MODEL_T88" ):IsDeleted()
						aAdd( aGravaT88, {	oModelT06:GetValue( "T06_IDEDMD" ),;
											oModelT88:GetValue( "T88_IDCODC" ) } )
					EndIf
				Next nT88

			EndIf
		Next nT06
	EndIf			
	
	//C9J				
	For nC9J := 1 To oModel:GetModel( 'MODEL_C9J' ):Length() 
		oModel:GetModel( 'MODEL_C9J' ):GoLine(nC9J)
		
		If !oModel:GetModel( 'MODEL_C9J' ):IsDeleted()								
			aAdd (aGravaC9J,{	oModelC9J:GetValue('C9J_TPINSC')	,;
							 	oModelC9J:GetValue('C9J_NRINSC')	,;
							  	oModelC9J:GetValue('C9J_VLREMU')	,;
								oModelC9J:GetValue('C9J_CODCAT')	})
		EndIf					
	Next nC9J
	
	For nT3H := 1 To oModel:GetModel( 'MODEL_T3H' ):Length() 
		oModel:GetModel( 'MODEL_T3H' ):GoLine(nT3H)
		
		If !oModel:GetModel( 'MODEL_T3H' ):IsDeleted()								
			aAdd (aGravaT3H ,{	    oModelT3H:GetValue('T3H_TPTRIB') ,;
							  		oModelT3H:GetValue('T3H_IDPROC') ,;
							  		oModelT3H:GetValue('T3H_CODSUS') ,;
							  		oModelT3H:GetValue('T3H_IDSUSP') })    
		EndIf					
	Next nT3H	
	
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
	For nlI := 1 To Len( aGrava )	
		oModel:LoadValue( 'MODEL_CMD', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
	Next        
 
	
	// T06
	For nT06 := 1 to Len( aGravaT06 )
					
		oModel:GetModel( 'MODEL_T06' ):LVALID	:= .T.
		
		If nT06 > 1
			oModel:GetModel( "MODEL_T06" ):AddLine()
		EndIf
		
		oModel:LoadValue( "MODEL_T06", "T06_IDEDMD", aGravaT06[nT06][1] )
		

		//T3G
		nT3GAdd := 1	
		For nT3G := 1 to Len( aGravaT3G )		
			If  aGravaT3G[nT3G][1] == aGravaT06[nT06][1]
				oModel:GetModel( 'MODEL_T3G' ):LVALID := .T.
				
				If nT3GAdd > 1
					oModel:GetModel( "MODEL_T3G" ):AddLine()
				EndIf
				
				oModel:LoadValue( "MODEL_T3G", "T3G_ESTABE", aGravaT3G[nT3G][2] )
				oModel:LoadValue( "MODEL_T3G", "T3G_LOTTRB", aGravaT3G[nT3G][3] )
				oModel:LoadValue( "MODEL_T3G", "T3G_GRAUEX", aGravaT3G[nT3G][4] )
				oModel:LoadValue( "MODEL_T3G", "T3G_INDCSU", aGravaT3G[nT3G][5] )
				

				//T05
				nT05Add := 1	
				For nT05 := 1 to Len( aGravaT05 )		
					If  aGravaT05[nT05][1] == aGravaT3G[nT3G][1] .AND.;
						aGravaT05[nT05][2] == aGravaT3G[nT3G][2] .AND.;
						aGravaT05[nT05][3] == aGravaT3G[nT3G][3]  
															
						oModel:GetModel( 'MODEL_T05' ):LVALID := .T.
						
						If nT05Add > 1
							oModel:GetModel( "MODEL_T05" ):AddLine()
						EndIf
						
						oModel:LoadValue( "MODEL_T05", "T05_CODRUB", aGravaT05[nT05][4] )  
						oModel:LoadValue( "MODEL_T05", "T05_QTDRUB", aGravaT05[nT05][5] ) 
						oModel:LoadValue( "MODEL_T05", "T05_FATRUB", aGravaT05[nT05][6] )
						oModel:LoadValue( "MODEL_T05", "T05_VLRUNI", aGravaT05[nT05][7] )
						oModel:LoadValue( "MODEL_T05", "T05_VLRRUB", aGravaT05[nT05][8] )
						
						nT05Add++	
					EndIf			
				Next nT05
				

				//T15 
				nT15Add := 1	
				For nT15 := 1 to Len( aGravaT15 )		
					If  aGravaT15[nT15][1] == aGravaT3G[nT3G][1] .AND.;
						aGravaT15[nT15][2] == aGravaT3G[nT3G][2] .AND.;
						aGravaT15[nT15][3] == aGravaT3G[nT3G][3]
						
						oModel:GetModel( 'MODEL_T15' ):LVALID := .T.
						
						If nT15Add > 1
							oModel:GetModel( "MODEL_T15" ):AddLine()
						EndIf
						
						oModel:LoadValue( "MODEL_T15", "T15_CNPJOP",	aGravaT15[nT15][4] )
						oModel:LoadValue( "MODEL_T15", "T15_REGANS",	aGravaT15[nT15][5] )
						oModel:LoadValue( "MODEL_T15", "T15_VLPGTI",	aGravaT15[nT15][6] )
						oModel:LoadValue( "MODEL_T15", "T15_NOMEVE",	"S2299" )
						
						//T16
						nT16Add := 1	
						For nT16 := 1 to Len( aGravaT16 )		
							If  aGravaT16[nT16][1] == aGravaT15[nT15][1] .AND.;
								aGravaT16[nT16][2] == aGravaT15[nT15][2] .AND.;
								aGravaT16[nT16][3] == aGravaT15[nT15][3] .AND.;
								aGravaT16[nT16][4] == aGravaT15[nT15][4] .AND.;
								aGravaT16[nT16][5] == aGravaT15[nT15][5] 
								
								oModel:GetModel( 'MODEL_T16' ):LVALID := .T.
								
								If nT16Add > 1
									oModel:GetModel( "MODEL_T16" ):AddLine()
								EndIf

								oModel:LoadValue( "MODEL_T16", "T16_SEQUEN",	aGravaT16[nT16][6] )
								oModel:LoadValue( "MODEL_T16", "T16_CPFDEP",	aGravaT16[nT16][7] )								
								oModel:LoadValue( "MODEL_T16", "T16_DTNDEP",	aGravaT16[nT16][8] )
								oModel:LoadValue( "MODEL_T16", "T16_NOMDEP",	aGravaT16[nT16][9] )
								oModel:LoadValue( "MODEL_T16", "T16_VPGDEP",	aGravaT16[nT16][10] )
								oModel:LoadValue( "MODEL_T16", "T16_TPDEP" ,	aGravaT16[nT16][11] )
								oModel:LoadValue( "MODEL_T16", "T16_NOMEVE",	"S2299" )
								
								nT16Add++		
							EndIf			
						Next nT16	
						
						nT15Add++		
					EndIf			
				Next nT15
						
				nT3GAdd++		
			EndIf			
		Next nT3G
		
		//T5I
		nT5IAdd := 1
		For nT5I := 1 to Len( aGravaT5I )
			If  aGravaT5I[nT5I][1] == aGravaT06[nT06][1]			
				oModel:GetModel( 'MODEL_T5I' ):LVALID	:= .T.
				
				If nT5IAdd > 1
					oModel:GetModel( "MODEL_T5I" ):AddLine()
				EndIf
				
				oModel:LoadValue( "MODEL_T5I", "T5I_DTACCO",	aGravaT5I[nT5I][2] )
				oModel:LoadValue( "MODEL_T5I", "T5I_TPACCO",	aGravaT5I[nT5I][3] )
				oModel:LoadValue( "MODEL_T5I", "T5I_DTEFAC",	aGravaT5I[nT5I][4] )
				oModel:LoadValue( "MODEL_T5I", "T5I_DSC"   ,	aGravaT5I[nT5I][5] )
				oModel:LoadValue( "MODEL_T5I", "T5I_COMPAC",	aGravaT5I[nT5I][6] )
				
				//T5J
				nT5JAdd := 1	
				For nT5J := 1 to Len( aGravaT5J )		
					If  aGravaT5J[nT5J][1] == aGravaT5I[nT5I][1] .AND.;
						aGravaT5J[nT5J][2] == aGravaT5I[nT5I][2] .AND.;
						aGravaT5J[nT5J][3] == aGravaT5I[nT5I][3]
						
						oModel:GetModel( 'MODEL_T5J' ):LVALID := .T.
						
						If nT5JAdd > 1
							oModel:GetModel( "MODEL_T5J" ):AddLine()
						EndIf
						
						oModel:LoadValue( "MODEL_T5J", "T5J_PERREF", aGravaT5J[nT5J][4] )
				
						//T5Q
						nT5QAdd := 1	
						For nT5Q := 1 to Len( aGravaT5Q )		
							If  aGravaT5Q[nT5Q][1] == aGravaT5J[nT5J][1] .AND.;
								aGravaT5Q[nT5Q][2] == aGravaT5J[nT5J][2] .AND.;
								aGravaT5Q[nT5Q][3] == aGravaT5J[nT5J][3] .AND.;	
								aGravaT5Q[nT5Q][4] == aGravaT5J[nT5J][4] 
						
								oModel:GetModel( 'MODEL_T5Q' ):LVALID := .T.
								
								If nT5QAdd > 1
									oModel:GetModel( "MODEL_T5Q" ):AddLine()
								EndIf
								
								oModel:LoadValue( "MODEL_T5Q", "T5Q_ESTABE",	aGravaT5Q[nT5Q][5] )
								oModel:LoadValue( "MODEL_T5Q", "T5Q_LOTTRB",	aGravaT5Q[nT5Q][6] )
								oModel:LoadValue( "MODEL_T5Q", "T5Q_GRAUEX",	aGravaT5Q[nT5Q][7] )
								oModel:LoadValue( "MODEL_T5Q", "T5Q_INDCSU",	aGravaT5Q[nT5Q][8] )
								

								//T5S
								nT5SAdd := 1	
								For nT5S := 1 to Len( aGravaT5S )		
									If  aGravaT5S[nT5S][1] == aGravaT5Q[nT5Q][1] .AND.;
										aGravaT5S[nT5S][2] == aGravaT5Q[nT5Q][2] .AND.;
										aGravaT5S[nT5S][3] == aGravaT5Q[nT5Q][3] .AND.;	
										aGravaT5S[nT5S][4] == aGravaT5Q[nT5Q][4] .AND.;	
										aGravaT5S[nT5S][5] == aGravaT5Q[nT5Q][5] .AND.;	
										aGravaT5S[nT5S][6] == aGravaT5Q[nT5Q][6] 	
								
										oModel:GetModel( 'MODEL_T5S' ):LVALID := .T.
										
										If nT5SAdd > 1
											oModel:GetModel( "MODEL_T5S" ):AddLine()
										EndIf
										
										oModel:LoadValue( "MODEL_T5S", "T5S_CODRUB",	aGravaT5S[nT5S][7] )
										oModel:LoadValue( "MODEL_T5S", "T5S_QTDRUB",	aGravaT5S[nT5S][8] )	
										oModel:LoadValue( "MODEL_T5S", "T5S_FATRUB",    aGravaT5S[nT5S][9] )
										oModel:LoadValue( "MODEL_T5S", "T5S_VLRUNI",    aGravaT5S[nT5S][10] )
										oModel:LoadValue( "MODEL_T5S", "T5S_VLRRUB",    aGravaT5S[nT5S][11] )
																					
										nT5SAdd++		
									EndIf			
								Next nT5S
							EndIf			
						Next nT5Q
						
						nT5JAdd++
					EndIf			
				Next nT5J
				
				nT5IAdd++
			EndIf
		Next nT5I

		//T88
		nT88Add := 1
		For nT88 := 1 to Len( aGravaT88 )
			If aGravaT88[nT88][1] == aGravaT06[nT06][1]
				oModel:GetModel( "MODEL_T88" ):lValid := .T.

				If nT88Add > 1
					oModel:GetModel( "MODEL_T88" ):AddLine()
				EndIf

				oModel:LoadValue( "MODEL_T88", "T88_IDCODC", aGravaT88[nT88][2] )

				nT88Add ++
			EndIf
		Next nT88

	Next nT06
	
	For nlI := 1 To Len( aGravaC9J )
		If nlI > 1
			oModel:GetModel( 'MODEL_C9J' ):AddLine()
		EndIf
		oModel:LoadValue( "MODEL_C9J", "C9J_TPINSC" ,	aGravaC9J[nlI][1] )
		oModel:LoadValue( "MODEL_C9J", "C9J_NRINSC" ,	aGravaC9J[nlI][2] )
		oModel:LoadValue( "MODEL_C9J", "C9J_VLREMU" ,	aGravaC9J[nlI][3] )
		oModel:LoadValue( "MODEL_C9J", "C9J_CODCAT" ,	aGravaC9J[nlI][4] )
		oModel:LoadValue( "MODEL_C9J", "C9J_NOMEVE" ,	"S2299" )
	Next

	For nlI := 1 To Len( aGravaT3H )
		If nlI > 1
			oModel:GetModel( 'MODEL_T3H' ):AddLine()
		EndIf
		oModel:LoadValue( "MODEL_T3H", "T3H_TPTRIB" ,	aGravaT3H[nlI][1] )
		oModel:LoadValue( "MODEL_T3H", "T3H_IDPROC" ,	aGravaT3H[nlI][2] )
		oModel:LoadValue( "MODEL_T3H", "T3H_CODSUS" ,	aGravaT3H[nlI][3] )
		oModel:LoadValue( "MODEL_T3H", "T3H_IDSUSP" ,	aGravaT3H[nlI][4] )
		oModel:LoadValue( "MODEL_T3H", "T3H_NOMEVE" ,	"S2299" )
	Next
	  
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
	
	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_CMD", "CMD_EVENTO", "E" )
	oModel:LoadValue( "MODEL_CMD", "CMD_ATIVO" , "1" )
		
	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_CMD', 'CMD' )	
	EndIf
	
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
