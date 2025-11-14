#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA256.CH"

//-------------------------------------------------------------------- 
/*/{Protheus.doc} TAFA256
Cadastro MVC de Cadastramento Inicial do Vinculo - 2100

@author Felipe C. Seolin / Rodrigo Aguilar
@since 09/09/2013
@version 1.0

/*/
//---------------------------------------------------------------------
Function TAFA256()

Local oBrw := FwMBrowse():New()

oBrw:SetDescription( STR0001 ) //"Cadastramento Inicial do Vínculo"
oBrw:SetAlias( "C9V" )
oBrw:SetMenuDef( "TAFA256" )
oBrw:SetFilterDefault( "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2100'" )
oBrw:AddLegend( "C9V_EVENTO == 'I' ", "GREEN" , STR0002 ) //"Registro Incluído"
oBrw:AddLegend( "C9V_EVENTO == 'A' ", "YELLOW", STR0003 ) //"Registro Alterado"
oBrw:AddLegend( "C9V_EVENTO == 'E' ", "RED"   , STR0004 ) //"Registro Excluído"

oBrw:Activate()

Return ( Nil )

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@Return aRotina - Array com as opções do Menu

@author Felipe C. Seolin / Rodrigo Aguilar
@since 09/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "" , "TAF256XML" , "1" }, { "" , "TAF256Vld" , "2" }, { "" , "xFunHisAlt( 'C9V' , 'TAFA256' )", "3" } }
Local aRotina := {}

//Indica se o menu tera todas as opções de cadastro ou apenas a visualização
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.TAFA256' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA256" , , aFuncao ) 
EndIf

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Felipe C. Seolin / Rodrigo Aguilar
@since 09/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruC9V := FwFormStruct( 1, "C9V" )
Local oStruC9Y := FwFormStruct( 1, "C9Y" )
Local oStruCUP := FwFormStruct( 1, "CUP" )
Local oStruCRQ := FwFormStruct( 1, "CRQ" )
Local oModel   := MpFormModel():New( "TAFA256",,{|oModel| ValidModel(oModel)},{ |oModel| SaveModel( oModel ) } )

//Indica se o Model devera ser validado quando realizada operações
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC9V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruC9Y:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCUP:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCRQ:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
EndIf

//C9V - Informações genéricas do funcionário
oModel:AddFields( "MODEL_C9V", /*cOwner*/, oStruC9V )

//CUP - Cadastro Inicial do Vínculo
oModel:AddFields( "MODEL_CUP", "MODEL_C9V", oStruCUP )

//C9Y - Cadastro de Dependentes
oModel:AddGrid( "MODEL_C9Y", "MODEL_C9V", oStruC9Y )
oModel:GetModel( "MODEL_C9Y" ):SetOptional( .T. )
oModel:GetModel( "MODEL_C9Y" ):SetUniqueLine( { "C9Y_TPDEP","C9Y_NOMDEP","C9Y_DTNASC"} )

//CRQ - Informações do horário contratual 
oModel:AddGrid ( "MODEL_CRQ", "MODEL_CUP", oStruCRQ )
oModel:GetModel( "MODEL_CRQ" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CRQ" ):SetUniqueLine( { "CRQ_CODDIA" , "CRQ_CODHOR" } )

/*-----------------------------------------------------------------------------------
Abaixo realiza-se a amarração das tabelas, no caso deste cadastro a tabela 
CUP NÃO é filha da tabela C9V, porém por questões de normalização as informações
foram desmembradas em duas tabelas, o mesmo ocorre para a tabela CRQ, que
pelo Layout são filhas da CUP mas no TAF ficam como filhas da tabela C9V.
-------------------------------------------------------------------------------------*/
oModel:SetRelation( "MODEL_C9Y",{ { "C9Y_FILIAL", "xFilial('C9Y')" }, { "C9Y_ID", "C9V_ID" }, { "C9Y_VERSAO", "C9V_VERSAO" }, { "C9Y_NOMEVE", "C9V_NOMEVE" } },C9Y->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_CUP",{ { "CUP_FILIAL", "xFilial('CUP')" }, { "CUP_ID", "C9V_ID" }, { "CUP_VERSAO", "C9V_VERSAO" } },CUP->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_CRQ",{ { "CRQ_FILIAL", "xFilial('CRQ')" }, { "CRQ_ID", "C9V_ID" }, { "CRQ_VERSAO", "C9V_VERSAO" } },CRQ->( IndexKey( 1 ) ) )

//Define a chave única de gravação das informações
oModel:GetModel("MODEL_C9V"):SetPrimaryKey( { "C9V_CPF" },  )

Return( oModel ) 

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Felipe C. Seolin / Rodrigo Aguilar
@since 09/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local cCmpFil  := ""

Local nI        := 0

Local aCmpGrp   := {}

Local oModel    := FWLoadModel( "TAFA256" )
Local oView     := FWFormView():New()

Local oStruC9Y  := FWFormStruct( 2, "C9Y" )
Local oStruCUP  := FWFormStruct( 2, "CUP" )
Local oStruCRQ  := FWFormStruct( 2, "CRQ" )

Local oStruC9Va, oStruC9Vb, oStruC9Vc, oStruC9Ve:= Nil
Local oStruCUPa, oStruCUPb, oStruCUPc := Nil

//Seto o Model que sera utilizado no processamento
oView:SetModel( oModel )

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador
-------------------------------------------------------------------------------------*/
cGrpTra1  := "C9V_ID|C9V_VERSAO|C9V_VERANT|C9V_EVENTO|C9V_ATIVO|C9V_CPF|C9V_NOME|C9V_SEXO|C9V_RCCOR|C9V_ESTCIV|C9V_GRINST|C9V_DGRINS|"
cGrpTra2  := "C9V_DTNASC|C9V_CODPAI|C9V_DCODPA|C9V_CODUF|C9V_DCODUF|C9V_CODMUN|C9V_DCODMU|C9V_PAINAC|C9V_DPAINA|C9V_NOMMAE|C9V_NOMPAI|"
cGrpTra3  := "C9V_NIS|C9V_NRCTPS|C9V_SERCTP|C9V_UFCTPS|C9V_DUFCTP|C9V_NRRIC|C9V_OREMRI|C9V_DTEXRI|C9V_NRRG|C9V_OREMRG|C9V_DTEMRG|C9V_NRRNE|C9V_OREMRN|"
cGrpTra3  += "C9V_DTEMRN|C9V_NUMOC|C9V_OREMOC|C9V_DTEXOC|C9V_DTVLOC|C9V_NRCNH|C9V_DTEXCN|C9V_DTVLCN|C9V_UFCNH|C9V_DUFCN|C9V_DTPCNH|C9V_CATCNH|"
cGrpTra4  := "C9V_PAIS|C9V_DPAIS|C9V_UF|C9V_DUF|C9V_MUN|C9V_DMUN|C9V_NOMCID|C9V_TPLOGR|C9V_DTPLOG|C9V_LOGRAD|C9V_NRLOG|C9V_COMLOG|C9V_BAIRRO|C9V_CEP|"
cGrpTra5  := "C9V_APOSEN|"
cGrpTra6  := "C9V_DDDFPR|C9V_FONPRC|C9V_DDDFAL|C9V_FONALT|C9V_EMAILP|C9V_EMAILA|"
//cGrpTra7  := "C9V_TPLOGD|C9V_DSCTPL|C9V_DELOGD|C9V_NRLOGD|C9V_COMLGD|C9V_BAIRTD|C9V_CEPLTD|C9V_CMUNTD|C9V_DSCMTD|C9V_UFTRBD|C9V_DUFTRD|"
cGrpTra8  := "C9V_PROTUL|"

cCmpFil   := cGrpTra1 + cGrpTra2 + cGrpTra3 + cGrpTra4 + cGrpTra5 + cGrpTra6
oStruC9Va := FwFormStruct( 2, "C9V",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes do Trabalhador

cCmpFil   := "C9V_DTCHEG|C9V_CASBRA|C9V_FILBRA|C9V_CCTRAE|C9V_DCONTE|"
oStruC9Vb := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes de Trabalhador Estrangeiro

cCmpFil   := "C9V_DEFINT|C9V_DEFFIS|C9V_DEFMOT|C9V_DEFVIS|C9V_DEFAUD|C9V_REABIL|C9V_DEFMEN|C9V_OBSDEF|"
oStruC9Vc := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes de Deficiencias

cCmpFil   := cGrpTra8
oStruC9Ve := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes do Estatutário

/*-----------------------------------------------------------------------------------
							Estrutura da View do Vínculo
-------------------------------------------------------------------------------------*/
cGrpVinc1 := "CUP_TPREGJ|CUP_DTADMI|CUP_TPADMI|CUP_INDADM|CUP_NATATV|CUP_DATAB|CUP_CNPJSD|CUP_FGTSOP|CUP_DTFGTS|"
cGrpVinc6 := "CUP_CNPJEA|CUP_MATANT|CUP_DTINVI|CUP_OBSVIN|"
//cGrpVinc8 := "CUP_CODASO|CUP_DCODAS|"
cGrpVinc10:= "CUP_DTINIA|
cGrpVinc11:= "CUP_DTDESL|

cGrpVinc1 += cGrpVinc6 + cGrpVinc10 + cGrpVinc11
oStruCUPa := FwFormStruct( 2, "CUP",{|x| AllTrim( x ) + "|" $ cGrpVinc1 } )

cGrpVinc2 := "CUP_MATRIC|CUP_TPREGT|CUP_TPREGP|CUP_CODCAT|CUP_DCODCA|CUP_CODFUN|CUP_DCODFU|CUP_CODCGO|CUP_DCODCG|CUP_CODCBO|CUP_DCODCB|CUP_ALVJUD|CUP_DALVJU|CUP_QTDHJS|CUP_TPJORN|CUP_DTPJOR|"
cGrpVinc3 := "CUP_VLSLFX|CUP_UNSLFX|CUP_DESSVR|"
cGrpVinc4 := "CUP_TPINST|CUP_NRINST|CUP_MOTCON|CUP_CPFTRS|CUP_MATSUB|"
cGrpVinc5 := "CUP_TPINSC|CUP_NRINSC|CUP_DESLOT|"
cGrpVinc12:= "CUP_TPCONT|CUP_DTTERM|"
cGrpVinc9 := "CUP_TPLOGD|CUP_DSCTPL|CUP_DELOGD|CUP_NRLOGD|CUP_COMLGD|CUP_BAIRTD|CUP_CEPLTD|CUP_CMUNTD|CUP_DSCMTD|CUP_UFTRBD|CUP_DUFTRD|"

cGrpVinc2 += cGrpVinc3 + cGrpVinc4 + cGrpVinc5 + cGrpVinc9 + cGrpVinc12
oStruCUPb := FwFormStruct( 2, "CUP",{|x| AllTrim( x ) + "|" $ cGrpVinc2 } )


cCmpFil   := "CUP_INDPRO|CUP_TIPPRO|CUP_DTNOME|CUP_DTPOSS|CUP_DTEXER|"
oStruCUPc := FwFormStruct( 2, "CUP",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes do Estatutário

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
oStruC9Va:AddGroup( "GRP_TRABALHADOR_01", STR0006, "", 1 ) //Dados do Trabalhador
oStruC9Va:AddGroup( "GRP_TRABALHADOR_02", STR0007, "", 1 ) //Informações de Nascimento
oStruC9Va:AddGroup( "GRP_TRABALHADOR_03", STR0008, "", 1 ) //Documentos
oStruC9Va:AddGroup( "GRP_TRABALHADOR_04", STR0009, "", 1 ) //Endereço
oStruC9Va:AddGroup( "GRP_TRABALHADOR_05", STR0038, "", 1 ) //Informações sobre Aposentadoria
oStruC9Va:AddGroup( "GRP_TRABALHADOR_06", STR0010, "", 1 ) //Informações do Contato
oStruC9Va:AddGroup( "GRP_TRABALHADOR_08", STR0011, "", 1 ) //Informações de Transmissão

aCmpGrp := StrToKArr(cGrpTra1,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_01")
Next nI

aCmpGrp := StrToKArr(cGrpTra2,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_02")
Next nI

aCmpGrp := StrToKArr(cGrpTra3,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_03")
Next nI

aCmpGrp := StrToKArr(cGrpTra4,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_04")
Next nI

aCmpGrp := StrToKArr(cGrpTra5,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_05")
Next nI

aCmpGrp := StrToKArr(cGrpTra6,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_06")
Next nI


/*-----------------------------------------------------------------------------------
							Grupo de campos do Vínculo
-------------------------------------------------------------------------------------*/
oStruCUPa:AddGroup("GRP_VINCULO_01",STR0029,"",1)//"Dados do Vínculo" 
oStruCUPa:AddGroup("GRP_VINCULO_06",STR0030,"",1)//"Informações da Sucessão de vínculo trabalhista" 
oStruCUPa:AddGroup("GRP_VINCULO_07",STR0031,"",1)//"Informações da Cessão de trabalhador" 
//oStruCUPa:AddGroup("GRP_VINCULO_08",STR0032,"",1)//"Informações do Atestado de Saúde Ocupacional" 
oStruCUPa:AddGroup("GRP_VINCULO_10",STR0041,"",1)//"Afastamento" 
oStruCUPa:AddGroup("GRP_VINCULO_11",STR0042,"",1)//"Desligamento" 

aCmpGrp := StrToKArr(cGrpVinc1,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_01")
Next nI

aCmpGrp := StrToKArr(cGrpVinc6,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_06")
Next nI

/*
aCmpGrp := StrToKArr(cGrpVinc8,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_08")
Next nI
*/
aCmpGrp := StrToKArr(cGrpVinc10,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_10")
Next nI

aCmpGrp := StrToKArr(cGrpVinc11,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_11")
Next nI

oStruCUPb:AddGroup("GRP_VINCULO_02",STR0033,"",1) //Dados do Contrato
oStruCUPb:AddGroup("GRP_VINCULO_12",STR0034,"",1) //Duração do Contrato
oStruCUPb:AddGroup("GRP_VINCULO_03",STR0035,"",1) //Informações de Remuneração
oStruCUPb:AddGroup("GRP_VINCULO_05",STR0036,"",1) //Informações do Local de Trabalho
oStruCUPb:AddGroup("GRP_VINCULO_04",STR0037,"",1) //Informações de Trabalho Temporário
oStruCUPb:AddGroup("GRP_VINCULO_09",STR0044,"",1) //Local Trabalhador Doméstico

aCmpGrp := StrToKArr(cGrpVinc2,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPb:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_02")
Next nI

aCmpGrp := StrToKArr(cGrpVinc3,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPb:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_03")
Next nI

aCmpGrp := StrToKArr(cGrpVinc4,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPb:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_04")
Next nI

aCmpGrp := StrToKArr(cGrpVinc5,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPb:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_05")
Next nI

aCmpGrp := StrToKArr(cGrpVinc9,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPb:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_09")
Next nI

aCmpGrp := StrToKArr(cGrpVinc12,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPb:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_12")
Next nI

/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_C9Va", oStruC9Va, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vb", oStruC9Vb, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vc", oStruC9Vc, "MODEL_C9V" )
oView:AddField( "VIEW_C9Ve", oStruC9Ve, "MODEL_C9V" )
oView:AddField( "VIEW_CUPa", oStruCUPa, "MODEL_CUP" )
oView:AddField( "VIEW_CUPb", oStruCUPb, "MODEL_CUP" )
oView:AddField( "VIEW_CUPc", oStruCUPc, "MODEL_CUP" )

oView:AddGrid( "VIEW_C9Y", oStruC9Y, "MODEL_C9Y" )
oView:AddIncrementField( "VIEW_C9Y", "C9Y_IDDEP" )

oView:AddGrid( "VIEW_CRQ", oStruCRQ, "MODEL_CRQ" )

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox("PAINEL_PRINCIPAL",100)
oView:CreateFolder("FOLDER_PRINCIPAL","PAINEL_PRINCIPAL")

oView:AddSheet("FOLDER_PRINCIPAL","ABA01",STR0012) //Trabalhador

	oView:CreateHorizontalBox("PAINEL_TRABALHADOR",100,,,"FOLDER_PRINCIPAL","ABA01")
	oView:CreateFolder("TRABALHADOR","PAINEL_TRABALHADOR")

	oView:AddSheet("TRABALHADOR","ABA01",STR0013) //Informações do Trabalhador
	oView:CreateHorizontalBox("C9Va",100,,,"TRABALHADOR","ABA01")

	oView:AddSheet("TRABALHADOR","ABA02",STR0014) //Informações de Trabalhador Estrangeiro
	oView:CreateHorizontalBox("C9Vb",100,,,"TRABALHADOR","ABA02")

	oView:AddSheet("TRABALHADOR","ABA03",STR0015) //Informações Deficiência
	oView:CreateHorizontalBox("C9Vc",100,,,"TRABALHADOR","ABA03")

	oView:AddSheet("TRABALHADOR","ABA05",STR0016) //Dependentes
	oView:CreateHorizontalBox("C9Y",100,,,"TRABALHADOR","ABA05")
			
oView:AddSheet("FOLDER_PRINCIPAL","ABA02",STR0017)//Vínculo 	

	oView:CreateHorizontalBox("PAINEL_VINCULO",100,,,"FOLDER_PRINCIPAL","ABA02")
	oView:CreateFolder("VINCULO","PAINEL_VINCULO")
	
	oView:AddSheet("VINCULO","ABA01",STR0018) //Informações do Vínculo 
	oView:CreateHorizontalBox("CUPa",100,,,"VINCULO","ABA01")
	
oView:AddSheet("VINCULO","ABA02",STR0019) //Informações do Contrato 		
	oView:CreateHorizontalBox("CUPb",80,,,"VINCULO","ABA02")

	oView:CreateHorizontalBox("COMPLEMENTO",20,,,"VINCULO","ABA02")	
	oView:CreateFolder("FOLDER_PRINCIPAL_VINCULO","COMPLEMENTO" )

	oView:AddSheet( "FOLDER_PRINCIPAL_VINCULO", 'ABA02', STR0021 ) //Informações do Horário Contratual
	oView:CreateHorizontalBox( 'CRQ', 100,,, "FOLDER_PRINCIPAL_VINCULO", 'ABA02' )
	
oView:AddSheet("VINCULO","ABA03",STR0039) //"Informações do Estatutário"		
	oView:CreateHorizontalBox("CUPc",100,,,"VINCULO","ABA03")

oView:AddSheet("FOLDER_PRINCIPAL","ABA04",STR0043)//"Protocolo de Transmissão" 
	oView:CreateHorizontalBox("C9Ve",100,,,"FOLDER_PRINCIPAL","ABA04")

/*-----------------------------------------------------------------------------------
							Amarração para exibição das informações
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_C9Va", "C9Va" )
oView:SetOwnerView( "VIEW_C9Vb", "C9Vb" )
oView:SetOwnerView( "VIEW_C9Vc", "C9Vc" )
oView:SetOwnerView( "VIEW_C9Ve", "C9Ve" )
oView:SetOwnerView( "VIEW_CUPa", "CUPa" )
oView:SetOwnerView( "VIEW_CUPb", "CUPb" )
oView:SetOwnerView( "VIEW_CUPc", "CUPc" )
oView:SetOwnerView( "VIEW_C9Y", "C9Y" )
oView:SetOwnerView( "VIEW_CRQ", "CRQ" )

//Tratamento para que alguns campos de controle interno não sejam exibidos na tela
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruC9Va,"C9V")
EndIf

Return( oView )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Vitor Henrique Ferreira
@Since 30/06/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )
	
	Local aModels := {}
	Begin Transaction 
	
	//1 FIELDS, 2 GRID
	aAdd( aModels,{'MODEL_C9V',1})
	aAdd( aModels,{'MODEL_C9Y',2})
	aAdd( aModels,{'MODEL_CUP',1})
	aAdd( aModels,{'MODEL_CRQ',2})
	
	IntESocial( oModel, aModels, 2)
	End Transaction
	
	
	
Return (.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF256Rul

Regras para gravacao das informacoes do registro S-2100 do E-Social

@Param
cCabec - Cabecalho de busca das informacoes no Xml

@Return
aRull - Regra para integração do vínculo

@author Felipe C. Seolin / Rodrigo Aguilar
@since 24/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF256Rul( cCabec )

Local aRull  := {}

aAdd( aRull, { "CUP_MATRIC", cCabec + "/vinculo/matricula", "C", .F.} )
aAdd( aRull, { "CUP_DTADMI", cCabec + "/vinculo/dtAdmissao", "D", .F.} )
aAdd( aRull, { "CUP_TPADMI", cCabec + "/vinculo/tpAdmissao", "C", .F.} )
aAdd( aRull, { "CUP_INDADM", cCabec + "/vinculo/indAdmissao", "C", .F.} )

aAdd( aRull, { "CUP_TPREGT", cCabec + "/vinculo/contrato/tpRegimeTrab", "C", .F.} )
aAdd( aRull, { "CUP_TPREGP", cCabec + "/vinculo/contrato/tpRegimePrev", "C", .F.} )
aAdd( aRull, { "CUP_TPREGJ", cCabec + "/vinculo/contrato/tpRegimeJor", "C", .F.} )
aAdd( aRull, { "CUP_NATATV", cCabec + "/vinculo/contrato/natAtividade", "C", .F.} )
aAdd( aRull, { "CUP_CODCAT", FGetIdInt( "codCateg" , "", cCabec + "/vinculo/contrato/codCateg"  ), "C", .T.} )
aAdd( aRull, { "CUP_CODFUN", FGetIdInt( "codFuncao", "", cCabec + "/vinculo/contrato/codFuncao" ), "C", .T.} )
aAdd( aRull, { "CUP_CODCGO", FGetIdInt( "codCargo" , "", cCabec + "/vinculo/contrato/codCargo"  ), "C", .T.} )
aAdd( aRull, { "CUP_CODCBO", FGetIdInt( "codCBO" , "", cCabec + "/vinculo/contrato/codCBO"  ), "C", .T.} )
aAdd( aRull, { "CUP_DATAB ", cCabec + "/vinculo/contrato/dataBase", "C", .F.} )

aAdd( aRull, { "CUP_VLSLFX", cCabec + "/vinculo/contrato/remuneracao/vlrSalFixo", "N", .F.} )
aAdd( aRull, { "CUP_UNSLFX", cCabec + "/vinculo/contrato/remuneracao/unidSalFixo", "C", .F.} )
aAdd( aRull, { "CUP_DESSVR", cCabec + "/vinculo/contrato/remuneracao/descSalVariavel", "C", .F.} )

aAdd( aRull, { "CUP_TPCONT", cCabec + "/vinculo/contrato/duracao/tpContrato", "C", .F.} )
aAdd( aRull, { "CUP_DTTERM", cCabec + "/vinculo/contrato/duracao/dtTermino" , "D", .F.} )

aAdd( aRull, { "CUP_MOTCON", cCabec + "/vinculo/contrato/trabTemporario/motivoContratacao", "C", .F. } )
aAdd( aRull, { "CUP_CPFTRS", cCabec + "/vinculo/contrato/trabTemporario/ideTrabSubstituido/cpfTrabSubstituido", "C", .F. } )
aAdd( aRull, { "CUP_MATSUB", cCabec + "/vinculo/contrato/trabTemporario/ideTrabSubstituido/matricTrabSubstituido", "C", .F. } )

aAdd( aRull, { "CUP_TPINSC", cCabec + "/vinculo/contrato/localTrabalho/tpInsc", "C", .F. } )
aAdd( aRull, { "CUP_NRINSC", cCabec + "/vinculo/contrato/localTrabalho/nrInsc", "C", .F. } )
aAdd( aRull, { "CUP_DESLOT", cCabec + "/vinculo/contrato/localTrabalho/descComplementar", "C", .F. } )

aAdd( aRull, { "CUP_QTDHJS", cCabec + "/vinculo/contrato/horContratual/qtdHoras","N", .F.} )

aAdd( aRull, { "CUP_CNPJSD", cCabec + "/vinculo/contrato/filiacaoSindical/cnpjSindTrabalhador","C", .F.} )

aAdd( aRull, { "CUP_ALVJUD", FGetIdInt( "", "nrProcJud", "J", cCabec + "/vinculo/contrato/alvaraJudicial/nrProcJud" ),"C", .T.} )

aAdd( aRull, { "CUP_FGTSOP", TAFExisTag( cCabec + "/vinculo/FGTS/optanteFGTS" ), "C", .T. } )
aAdd( aRull, { "CUP_DTFGTS", cCabec + "/vinculo/FGTS/dtOpcaoFGTS", "D", .F. } )

aAdd( aRull, { "CUP_CNPJEA", cCabec + "/vinculo/sucessaoVinc/cnpjEmpregadorAnterior", "C", .F. } )
aAdd( aRull, { "CUP_MATANT", cCabec + "/vinculo/sucessaoVinc/matriculaAnterior", "C", .F. } )
aAdd( aRull, { "CUP_DTINVI", cCabec + "/vinculo/sucessaoVinc/dtInicioVinculo", "D", .F. } )
aAdd( aRull, { "CUP_OBSVIN", cCabec + "/vinculo/sucessaoVinc/observacao", "M", .F. } )


Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} FRulCad

Regras para gravacao das informacoes de cadastro dos registros S-2100 
e S-2600 do eSocial

@Param
aRull  - Regras para a gravacao das informacoes
cCabec - Cabecalho de busca das informacoes no Xml

@Return
aRull - Array com as regras do cadastro para integração

@author Felipe C. Seolin / Rodrigo Aguilar
@since 26/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function FRulCad( cCabec )

Local aRull := {}

aAdd( aRull, { "C9V_CPF", cCabec + "/trabalhador/cpfTrab", "C", .F. } )
aAdd( aRull, { "C9V_NIS", cCabec + "/trabalhador/nisTrab", "C", .F. } )
aAdd( aRull, { "C9V_NOME", cCabec + "/trabalhador/nmTrab", "C", .F. } )
aAdd( aRull, { "C9V_SEXO", cCabec + "/trabalhador/sexo", "C", .F.} )
aAdd( aRull, { "C9V_RCCOR", cCabec + "/trabalhador/racaCor", "C", .F. } )
aAdd( aRull, { "C9V_ESTCIV", cCabec + "/trabalhador/estCiv", "C", .F. } )
aAdd( aRull, { "C9V_GRINST", FGetIdInt( "grauInstr", "", cCabec + "/trabalhador/grauInstr" ), "C", .T. } )

aAdd( aRull, { "C9V_DTNASC", cCabec + "/trabalhador/nascimento/dtNascto", "D", .F.} )
aAdd( aRull, { "C9V_CODMUN", FGetIdInt( "uf", "codMunic",;
                                        cCabec + "/trabalhador/nascimento/uf",;
                                        cCabec + "/trabalhador/nascimento/codMunic" ), "C", .T.} )
                                        
aAdd( aRull, { "C9V_CODUF" , FGetIdInt( "uf", "", cCabec + "/trabalhador/nascimento/uf" ), "C", .T. } )
aAdd( aRull, { "C9V_CODPAI", FGetIdInt( "paisNascto", "", cCabec + "/trabalhador/nascimento/paisNascto" ), "C",  .T.} )
aAdd( aRull, { "C9V_PAINAC", FGetIdInt( "paisNac", "", cCabec + "/trabalhador/nascimento/paisNac" ), "C", .T. } )
aAdd( aRull, { "C9V_NOMMAE", cCabec + "/trabalhador/nascimento/nmMae", "C", .F.} )
aAdd( aRull, { "C9V_NOMPAI", cCabec + "/trabalhador/nascimento/nmPai", "C", .F.} )

aAdd( aRull, { "C9V_NRCTPS", cCabec + "/trabalhador/documentos/CTPS/nrCtps", "C", .F.} )
aAdd( aRull, { "C9V_SERCTP", cCabec + "/trabalhador/documentos/CTPS/serieCtps", "C", .F.} )
aAdd( aRull, { "C9V_UFCTPS", FGetIdInt( "ufCtps", "", cCabec + "/trabalhador/documentos/CTPS/ufCtps" ), "C", .T.} )
aAdd( aRull, { "C9V_NRRIC", cCabec + "/trabalhador/documentos/RIC/nrRic", "C", .F.} )
aAdd( aRull, { "C9V_OREMRI", cCabec + "/trabalhador/documentos/RIC/orgaoEmissor", "C", .F.} )
aAdd( aRull, { "C9V_DTEXRI", cCabec + "/trabalhador/documentos/RIC/dtExped", "D", .F.} )
aAdd( aRull, { "C9V_NRRG", cCabec + "/trabalhador/documentos/RG/nrRg", "C", .F.} )
aAdd( aRull, {  "C9V_OREMRG", cCabec + "/trabalhador/documentos/RG/orgaoEmissor", "C", .F.} )
aAdd( aRull, { "C9V_DTEMRG", cCabec + "/trabalhador/documentos/RG/dtExped", "D", .F.} )
aAdd( aRull, { "C9V_NRRNE", cCabec + "/trabalhador/documentos/RNE/nrRne", "C", .F.} )
aAdd( aRull, { "C9V_OREMRN", cCabec + "/trabalhador/documentos/RNE/orgaoEmissor", "C", .F.} )
aAdd( aRull, { "C9V_DTEMRN", cCabec + "/trabalhador/documentos/RNE/dtExped", "D", .F.} )
aAdd( aRull, { "C9V_NUMOC", cCabec + "/trabalhador/documentos/OC/nrOc", "C", .F.} )
aAdd( aRull, { "C9V_OREMOC", cCabec + "/trabalhador/documentos/OC/orgaoEmissor", "C", .F.} )
aAdd( aRull, { "C9V_DTEXOC", cCabec + "/trabalhador/documentos/OC/dtExped", "D", .F.} )
aAdd( aRull, { "C9V_DTVLOC", cCabec + "/trabalhador/documentos/OC/dtValid", "D", .F.} )
aAdd( aRull, { "C9V_NRCNH", cCabec + "/trabalhador/documentos/CNH/nrCnh", "C", .F.} )
aAdd( aRull, { "C9V_DTEXCN", cCabec + "/trabalhador/documentos/CNH/dtExped", "D", .F.} )
aAdd( aRull, { "C9V_DTVLCN", cCabec + "/trabalhador/documentos/CNH/dtValid", "D", .F.} )

If !Empty( FTafGetVal( cCabec + "/trabalhador/endereco/exterior/nmCid", , , {}, , ,  ) )
	aAdd( aRull, { "C9V_PAIS"  , FGetIdInt( "paisResid", "", cCabec + "/trabalhador/endereco/exterior/paisResid" ),"C", .T.} )
	aAdd( aRull, { "C9V_LOGRAD", cCabec + "/trabalhador/endereco/exterior/descLograd", "C", .F.} )
	aAdd( aRull, { "C9V_NRLOG" , cCabec + "/trabalhador/endereco/exterior/nrLograd", "C", .F.} )
	aAdd( aRull, { "C9V_COMLOG", cCabec + "/trabalhador/endereco/exterior/complemento", "C", .F.} )
	aAdd( aRull, { "C9V_BAIRRO", cCabec + "/trabalhador/endereco/exterior/bairro", "C", .F.} )
	aAdd( aRull, { "C9V_NOMCID", cCabec + "/trabalhador/endereco/exterior/nmCid", "C", .F.} )
	aAdd( aRull, { "C9V_CEP"   , cCabec + "/trabalhador/endereco/exterior/codPostal", "C", .F.} )
Else
	aAdd( aRull, { "C9V_PAIS"  , FGetIdInt( "paisResid", "", "105", , .F. ),"C", .T.} )
	aAdd( aRull, { "C9V_TPLOGR", FGetIdInt( "tpLograd", "", cCabec + "/trabalhador/endereco/brasil/tpLograd" ), "C", .T. } )
	aAdd( aRull, { "C9V_LOGRAD", cCabec + "/trabalhador/endereco/brasil/dscLograd", "C", .F. } )
	aAdd( aRull, { "C9V_NRLOG", cCabec + "/trabalhador/endereco/brasil/nrLograd", "C", .F.} )
	aAdd( aRull, { "C9V_COMLOG", cCabec + "/trabalhador/endereco/brasil/complemento", "C", .F.} )
	aAdd( aRull, { "C9V_BAIRRO", cCabec + "/trabalhador/endereco/brasil/bairro", "C", .F.} )
	aAdd( aRull, { "C9V_CEP", cCabec + "/trabalhador/endereco/brasil/cep", "C", .F.} )
	aAdd( aRull, { "C9V_MUN", FGetIdInt( "uf", "codMunic",;
	                                        cCabec + "/trabalhador/endereco/brasil/uf",;
	                                        cCabec + "/trabalhador/endereco/brasil/codMunic" ),"C", .T.} )
	                                        
	aAdd( aRull, { "C9V_UF", FGetIdInt( "uf", "", cCabec + "/trabalhador/endereco/brasil/uf" ), "C", .T.} )
EndIf

aAdd( aRull, { "C9V_DTCHEG", cCabec + "/trabalhador/trabEstrangeiro/dtChegada", "D", .F.} )
aAdd( aRull, { "C9V_CASBRA", xFunTrcSN( TAFExisTag( cCabec + "/trabalhador/trabEstrangeiro/casadoBr" ) ,2),"C", .T.} )
aAdd( aRull, { "C9V_FILBRA", xFunTrcSN( TAFExisTag( cCabec + "/trabalhador/trabEstrangeiro/filhosBr" ) ,2),"C", .T.} )

aAdd( aRull, { "C9V_DEFFIS", xFunTrcSN( TAFExisTag( cCabec + "/trabalhador/infoDeficiencia/defFisica" ) ,2),"C", .T.} )
aAdd( aRull, { "C9V_DEFVIS", xFunTrcSN( TAFExisTag( cCabec + "/trabalhador/infoDeficiencia/defVisual" ) ,2),"C", .T.} )
aAdd( aRull, { "C9V_DEFAUD", xFunTrcSN( TAFExisTag( cCabec + "/trabalhador/infoDeficiencia/defAuditiva" ) ,2),"C", .T.} )
aAdd( aRull, { "C9V_DEFMEN", xFunTrcSN( TAFExisTag( cCabec + "/trabalhador/infoDeficiencia/defMental" ) ,2),"C", .T.} )
aAdd( aRull, { "C9V_DEFINT", xFunTrcSN( TAFExisTag( cCabec + "/trabalhador/infoDeficiencia/defIntelectual" ) ,2),"C", .T.} )
aAdd( aRull, { "C9V_REABIL", xFunTrcSN( TAFExisTag( cCabec + "/trabalhador/infoDeficiencia/reabReadap" ) ,2),"C", .T.} )
aAdd( aRull, { "C9V_OBSDEF", cCabec + "/trabalhador/infoDeficiencia/observacao" ,"M", .F.} )

aAdd( aRull, { "C9V_APOSEN", xFunTrcSN( TAFExisTag( cCabec + "/trabalhador/aposentadoria/trabAposent" ) ,2), "C", .T.} )

aAdd( aRull, { "C9V_DDDFPR", xTafSplit( cCabec + "/trabalhador/contato/fonePrinc", {3,12} )[1], "C", .T.} )
aAdd( aRull, { "C9V_FONPRC", xTafSplit( cCabec + "/trabalhador/contato/fonePrinc", {3,12} )[2], "C", .T.} )
aAdd( aRull, { "C9V_DDDFAL", xTafSplit( cCabec + "/trabalhador/contato/foneAlternat", {3,12} )[1], "C", .T.} ) 
aAdd( aRull, { "C9V_FONALT", xTafSplit( cCabec + "/trabalhador/contato/foneAlternat", {3,12} )[2], "C", .T.} ) 
aAdd( aRull, { "C9V_EMAILP", cCabec + "/trabalhador/contato/emailPrinc", "C", .F.} )
aAdd( aRull, { "C9V_EMAILA", cCabec + "/trabalhador/contato/emailAlternat", "C", .F.} )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF256Grv    

Funcao de gravacao para atender o registro S-2100

@Param:
cLayout -  Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
            alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
            tratamentos de acordo com o layout que esta sendo enviado.
            
nOpc    -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )

cFilEv  -  Filial do ERP para onde as informacoes deverao ser importadas

oXML    -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )

@Return
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as
		  informacoes foram gravadas no banco de dados
		  
aIncons - Array com as inconsistencias encontradas durante a importacao

@author Felipe C. Seolin / Rodrigo Aguilar
@since 24/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF256Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd := "|C9V_FILIAL|C9V_ID|C9V_VERSAO|C9V_NOMEVE|C9V_VERANT|C9V_PROTUL|C9V_PROTPN|C9V_EVENTO|C9V_STATUS|C9V_ATIVO|"

Local nI          := 0
Local nJ          := 0

Local lRet        := .F.

Local aIncons     := {}
Local aRulesCad   := {}
Local aRulesVinc  := {}
Local aChave      := {}
Local aCmpsCM7    := {}
Local aCmpsC9W    := {}

Local oModel      := Nil

Local cCabec      := "/eSocial/evtCadInicial/"
Local cC9YPath    := ""
Local cCRQPath    := ""

Local cMatTrab	:= ""

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados    := {}

Default cLayout   := ""
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil

oDados := oXML
If oDados:XPathHasNode( cCabec + "vinculo/matricula"  )
	cMatTrab := oDados:XPathGetNodeValue( cCabec + "vinculo/matricula" )
EndIf

//Chave do Registro
aAdd( aChave, {"C", "C9V_CPF"   ,cCabec + "trabalhador/cpfTrab"  , .F. } )
aAdd( aChave, {"C", "C9V_NOMEVE" ,"S2100"  , .T. } )

Begin Transaction
	
	//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
	aRulesCad := FRulCad( cCabec )
	
	//Carrego array com os campos De/Para de gravacao das informacoes ( Vínculo )
	aRulesVinc := TAF256Rul( cCabec )	

	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( "C9V", 4, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA256", cCmpsNoUpd , , , , cMatTrab )      
						
			//Caso se trate de uma inclusão gravo o evento na tabela C9V 
			If nOpc == 3
				oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2100" )
			EndIf
									

			//Quando se tratar de uma Exclusao direta apenas preciso realizar
			//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
			If nOpc <> 5
			
				oModel:LoadValue( "MODEL_C9V", "C9V_FILIAL", C9V->C9V_FILIAL )
				//Rodo o aRulesCad para gravar as informacoes
				For nI := 1 to Len( aRulesCad )
				 	oModel:LoadValue( "MODEL_C9V", aRulesCad[ nI, 01 ], FTafGetVal( aRulesCad[ nI, 02 ], aRulesCad[nI, 03], aRulesCad[nI, 04], @aIncons, .F. ) )
				Next nI
										
				//Rodo o aRulesVinc para gravar as informacoes
				For nI := 1 to Len( aRulesVinc ) 
				 	oModel:LoadValue( "MODEL_CUP", aRulesVinc[ nI, 01 ], FTafGetVal( aRulesVinc[ nI, 02 ], aRulesVinc[nI, 03], aRulesVinc[nI, 04], @aIncons, .F. ) )
				Next nI				
				
				//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Cadastro de Dependentes )
				cC9YPath := cCabec + "trabalhador/dependente[1]" 
				
				If nOpc == 4 .and. oDados:XPathHasNode( cC9YPath )
					For nJ := 1 to oModel:GetModel( "MODEL_C9Y" ):Length()
						oModel:GetModel( "MODEL_C9Y" ):GoLine(nJ)
						oModel:GetModel( "MODEL_C9Y" ):DeleteLine()
					Next nJ
				EndIf

				//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Dependentes )
				nJ := 1
				While oDados:XPathHasNode(cCabec + "trabalhador/dependente[" + cValToChar(nJ)+ "]" )
					If nOpc == 4 .or. nJ > 1
						oModel:GetModel( "MODEL_C9Y" ):lValid:= .T.
						oModel:GetModel( "MODEL_C9Y" ):AddLine()
					EndIf

					oModel:LoadValue( "MODEL_C9Y", "C9Y_IDDEP" , StrZero(nJ,6) )
 					oModel:LoadValue( "MODEL_C9Y", "C9Y_TPDEP" , FTafGetVal( FGetIdInt( "tpDep", "", cCabec + "trabalhador/dependente[" + cValToChar(nJ) + "]/tpDep"), "C", .T., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_C9Y", "C9Y_NOMDEP", FTafGetVal( cCabec + "trabalhador/dependente[" + cValToChar(nJ) + "]/nomeDep", "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_C9Y", "C9Y_DTNASC", FTafGetVal( cCabec + "trabalhador/dependente[" + cValToChar(nJ) + "]/dtNascto", "D", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_C9Y", "C9Y_CPFDEP", FTafGetVal( cCabec + "trabalhador/dependente[" + cValToChar(nJ) + "]/cpfDep", "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPIRF", FTafGetVal( xFunTrcSN( TAFExisTag( cCabec + "trabalhador/dependente[" + cValToChar(nJ) + "]/depIRRF" ) ,2) , "C", .T., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPSFA", FTafGetVal( xFunTrcSN( TAFExisTag( cCabec + "trabalhador/dependente[" + cValToChar(nJ) + "]/depSF"   ) ,2) , "C", .T., @aIncons, .F. ) )

					nJ ++
				EndDo
							
				//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Cadastro de Hora Contratual )
				cCRQPath := cCabec + "vinculo/contrato/horContratual/horario[1]" 

				If nOpc == 4 .and. oDados:XPathHasNode( cCRQPath )
					For nJ := 1 to oModel:GetModel( "MODEL_CRQ" ):Length()
						oModel:GetModel( "MODEL_CRQ" ):GoLine(nJ)
						oModel:GetModel( "MODEL_CRQ" ):DeleteLine()
					Next nJ
				EndIf							

				//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Hora Contratual )
				nJ := 1
				While oDados:XPathHasNode( cCabec + "vinculo/contrato/horContratual/horario[" + cValToChar(nJ)+ "]" )
					If nOpc == 4 .or. nJ > 1
						oModel:GetModel( "MODEL_CRQ" ):lValid:= .T.
						oModel:GetModel( "MODEL_CRQ" ):AddLine()
					EndIf
				
 					oModel:LoadValue( "MODEL_CRQ", "CRQ_CODDIA", FTafGetVal( cCabec + "vinculo/contrato/horContratual/horario[" + cValToChar(nJ) + "]/dia", "C", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_CRQ", "CRQ_CODHOR" , FTafGetVal( FGetIdInt( "codHorContrat", "", cCabec + "vinculo/contrato/horContratual/horario[" + cValToChar(nJ) + "]/codHorContrat"), "C", .T., @aIncons, .F. ) ) 					

					nJ ++
				EndDo		
				
			EndIf

			//Efetiva a operacao desejada
			FWFormCommit( oModel )
			lRet := .T.

			oModel:DeActivate()
			
			oModel := FWLoadModel( "TAFA256" )
			oModel:SetOperation( 4 )
			oModel:Activate()	
			
			//Busco a Data da Aso e o CPF do Funcionario para realizar a Integração
			dDtAso  := FTafGetVal( cCabec + "/vinculo/ASO/dtAso", "D", , {}, , ,  )
			cCpf    := FTafGetVal( cCabec + "/trabalhador/cpfTrab", , , {}, , ,  )
	 
	 		//Verifica se as informações obrigatórias foram informadas
			If !Empty( cCpf ) .And. !Empty( dDtAso )
				
				//Busco pelo Trabalhador com Vinculo ( S-2100 ) no cadastro através do CPF
				C9V->( DbSetOrder( 4 ) )
				If C9V->( MsSeek( xFilial( "C9V" ) + Padr( cCpf, TamSx3( "C9V_CPF" )[1] ) + "S2100" + "1"  ) )
					
					//Armazeno as informações do cadastro de Médico para possível inclusão caso não exista
					aCmpsCM7 := {}
					Aadd( aCmpsCM7, { "CM7_NOME",  FTafGetVal( cCabec + "vinculo/ASO/medico/nomeMedico", "C", .F., aIncons, .F.) } )
					Aadd( aCmpsCM7, { "CM7_TEL",   FTafGetVal( cCabec + "vinculo/ASO/medico/foneContato", "C", .F., aIncons, .F.) } )				
					Aadd( aCmpsCM7, { "CM7_NRIOC", FTafGetVal( cCabec + "vinculo/ASO/medico/crm/nrCRM", "C", .F., aIncons, .F.) } )
					Aadd( aCmpsCM7, { "CM7_NRIUF", FGetIdInt( "uf", "", cCabec + "vinculo/ASO/medico/crm/ufCRM" ) } )
													
					//Busco o Id do médico com as informações enviadas													
					cId := FGetIdInt( "nrOC", "", "INTEGRACAO", , .F., aCmpsCM7 )
					
					//Armazeno as informações do cadastro de ASO e Exames
					aCmpsC9W := {}
					Aadd( aCmpsC9W, { "C9W_DTEXAM", FTafGetVal( cCabec + "vinculo/ASO/exame/dtExame", "D", .F., aIncons, .F.) } )
					Aadd( aCmpsC9W, { "C9W_DESEXM", FTafGetVal( cCabec + "vinculo/ASO/exame/descExame", "C", .F., aIncons, .F.) } )
					Aadd( aCmpsC9W, { "C8B_CODMED", cId } )

					//Gravo o ID da ASO										 							 
					oModel:LoadValue( "MODEL_CUP", "CUP_CODASO", FGetIdInt( "dtAso", "", C9V->C9V_ID, DToS( dDtAso ) , .F.,  aCmpsC9W ) )
				EndIf
			EndIf
			
			//Efetiva a operacao desejada
			FWFormCommit( oModel )
		
	EndIf
End Transaction

//Zerando os arrays e os Objetos utilizados no processamento

aSize( aRulesCad, 0 )
aRules := Nil

aSize( aRulesVinc, 0 )
aRules := Nil

aSize( aChave, 0 )
aChave := Nil

oModel := Nil

Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF256Xml

Funcao de geracao do XML para atender os registros S-2100.
Quando a rotina for chamada o registro deve estar posicionado.

@Param:
cAlias  - Alias da Tabela
nRecno  - Recno do Registro corrente
nOpc    - Operacao a ser realizada
lJob    - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2100

@author Felipe C. Seolin / Rodrigo Aguilar
@since 30/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF256Xml( cAlias, nRecno, nOpc, lJob )

Local cXml    := ""
Local cReg    := "CadInicial"
Local cLayout := "2100"

Default lJob  := .F.

cXml += FGetCad( cLayout, "C9V" )

cXml += FGetVinc( cLayout, "CUP" )

//Estrutura do cabecalho
cXml := xTafCabXml( cXml, "C9V", cLayout, cReg )

//Executa gravacao do registro
If !lJob
	xTafGerXml( cXml, cLayout )
EndIf

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} FGetCad

Funcao para estrutura dos dados de cadastro do Xml 2100, 2200 e 2220

@Param:
cLayout - Layout para montagem da estrutura
cAlias  - Alias da Tabela

@Return:
cXml - Estrutura dos dados de cadastro do Xml

@author Felipe C. Seolin / Rodrigo Aguilar
@since 03/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function FGetCad( cLayout, cAlias )

Local cXml     := ""
Local cTagTrab := ""

If cLayout == "2220"
	cTagTrab := "dadosTrabalhador"
Else
	cTagTrab := "trabalhador"
EndIf

DBSelectArea( "C09" )
C09->( DBSetOrder( 3 ))

DBSelectArea( "C06" )
C06->( DBSetOrder( 3 ))

DBSelectArea( "C07" )
C07->(DBSetOrder( 3 ))

DBSelectArea( "C9Y" )
C9Y->( DBSetOrder( 1 ))

DBSelectArea( "CMI" )
CMI->( DBSetOrder( 1 ))


If cLayout == "2220"
	cXml += "<ideTrabalhador>"	
	cXml +=	 xTafTag( "cpfTrab", (cAlias)->&( cAlias + "_CPF" ) )
	cXml += "</ideTrabalhador>"	
	cXml += "<alteracao>"
	cXml += 	xTafTag("dtAlteracao",(cAlias)->&( cAlias + "_DTALT" ) )
EndIf

//Inicio a Construção da Tag XML
cXml +=	"<" + cTagTrab + ">"
If cLayout <> "2220"
	cXml +=	 xTafTag( "cpfTrab", (cAlias)->&( cAlias + "_CPF" ) )
EndIf
cXml +=	 xTafTag("nisTrab",(cAlias)->&( cAlias + "_NIS" ) )
cXml +=	 xTafTag("nmTrab",(cAlias)->&( cAlias + "_NOME" ) )
cXml +=	 xTafTag("sexo",(cAlias)->&( cAlias + "_SEXO" ) )
cXml +=	 xTafTag("racaCor",(cAlias)->&( cAlias + "_RCCOR" ) )
cXml +=	 xTafTag("estCiv",(cAlias)->&( cAlias + "_ESTCIV" ),,.T. )
cXml +=	 xTafTag("grauInstr",Posicione("CMH",1,xFilial("CMH") + (cAlias)->&( cAlias + "_GRINST" ),"CMH_CODIGO"))
cXml +=	 "<nascimento>"
cXml +=	 xTafTag("dtNascto",(cAlias)->&( cAlias + "_DTNASC" ) )

If C07->( MsSeek(xFilial("C07") + (cAlias)->&( cAlias + "_CODMUN" ) ) )
	If C09->(MsSeek(xFilial("C09") + C07->C07_UF))
		cXml +=	xTafTag("codMunic",C09->C09_CODIGO+C07->C07_CODIGO,,.T.)
		cXml +=	xTafTag("uf",C09->C09_UF,,.T.)
	EndIf
EndIf

cXml +=			xTafTag("paisNascto",Posicione("C08",3,xFilial("C08") + (cAlias)->&( cAlias + "_CODPAI" ),"C08_PAISSX"))
cXml +=			xTafTag("paisNac",Posicione("C08",3,xFilial("C08") + (cAlias)->&( cAlias + "_PAINAC" ),"C08_PAISSX"))
cXml +=			xTafTag("nmMae",(cAlias)->&( cAlias + "_NOMMAE" ),,.T. )
cXml +=			xTafTag("nmPai",(cAlias)->&( cAlias + "_NOMPAI" ),,.T. )
cXml +=		"</nascimento>"

If !Empty( (cAlias)->&( cAlias + "_NRCTPS" ) ) .Or. !Empty( (cAlias)->&( cAlias + "_NRRIC" ) ) .Or. !Empty( (cAlias)->&( cAlias + "_NRRIC" ) ) .or. ;
	!Empty( (cAlias)->&( cAlias + "_NRRG" ) ) .Or. !Empty((cAlias)->&( cAlias + "_NRRNE" )) .or. !Empty((cAlias)->&( cAlias + "_NUMOC" )) .or. ;
	!Empty( (cAlias)->&( cAlias + "_NRCNH" ))
	
	cXml +=		"<documentos>"
	
	If !Empty( (cAlias)->&( cAlias + "_NRCTPS" ) )
		cXml +=			"<CTPS>"
		cXml +=				xTafTag("nrCtps",(cAlias)->&( cAlias + "_NRCTPS" ) )
		cXml +=				xTafTag("serieCtps",(cAlias)->&( cAlias + "_SERCTP" ) )

		If C09->(MsSeek(xFilial("C09") + (cAlias)->&( cAlias + "_UFCTPS" ) ) )
			cXml +=			xTafTag("ufCtps",C09->C09_UF)
		EndIf
		cXml +=			"</CTPS>"
	Endif
	
	If !Empty( (cAlias)->&( cAlias + "_NRRIC" ) )
		cXml +=			"<RIC>"
		cXml +=				xTafTag("nrRic",(cAlias)->&( cAlias + "_NRRIC" ) )
		cXml +=				xTafTag("orgaoEmissor",(cAlias)->&( cAlias + "_OREMRI" ) )
		cXml +=				xTafTag("dtExped",(cAlias)->&( cAlias + "_DTEXRI" ) )
		cXml +=			"</RIC>"
	Endif
	
	If !Empty( (cAlias)->&( cAlias + "_NRRG" ) )
		cXml +=			"<RG>"
		cXml +=				xTafTag("nrRg",(cAlias)->&( cAlias + "_NRRG" ) )
		cXml +=				xTafTag("orgaoEmissor",(cAlias)->&( cAlias + "_OREMRG" ) )
		cXml +=				xTafTag("dtExped",(cAlias)->&( cAlias + "_DTEMRG" ) )
		cXml +=			"</RG>"
	Endif
	
	If !Empty( (cAlias)->&( cAlias + "_NRRNE" ) )
		cXml +=			"<RNE>"
		cXml +=				xTafTag("nrRne",(cAlias)->&( cAlias + "_NRRNE" ) )
		cXml +=				xTafTag("orgaoEmissor",(cAlias)->&( cAlias + "_OREMRN" ) )
		cXml +=				xTafTag("dtExped",(cAlias)->&( cAlias + "_DTEMRN" ) )
		cXml +=			"</RNE>"
	Endif
	
	If !Empty( (cAlias)->&( cAlias + "_NUMOC" ) )
		cXml +=			"<OC>"
		cXml +=				xTafTag("nrOc",(cAlias)->&( cAlias + "_NUMOC" ) )
		cXml +=				xTafTag("orgaoEmissor",(cAlias)->&( cAlias + "_OREMOC" ) )
		cXml +=				xTafTag("dtExped",(cAlias)->&( cAlias + "_DTEXOC" ) )
		cXml +=				xTafTag("dtValid",(cAlias)->&( cAlias + "_DTVLOC" ),,.T. )
		cXml +=			"</OC>"
	Endif
	
	If !Empty( (cAlias)->&( cAlias + "_NRCNH" ) )
		cXml +=			"<CNH>"
		cXml +=				xTafTag("nrRegCnh",(cAlias)->&( cAlias + "_NRCNH" ) )
		cXml +=				xTafTag("dtExped",(cAlias)->&( cAlias + "_DTEXCN" ) )
		cXml +=				xTafTag("ufCnh",Posicione("C09",3,xFilial("C09")+(cAlias)->&( cAlias + "_UFCNH" ),"C09_UF") )
		cXml +=				xTafTag("dtValid",(cAlias)->&( cAlias + "_DTVLCN" ) )
		If !Empty((cAlias)->&( cAlias + "_DTPCNH" ))
			cXml +=			xTafTag("dtPriHab",(cAlias)->&( cAlias + "_DTPCNH" ),,.T. )
		Endif
		If !Empty((cAlias)->&( cAlias + "_CATCNH" ))
			cXml +=			xTafTag("categoriaCnh",(cAlias)->&( cAlias + "_CATCNH" ) )
		Endif
		cXml +=			"</CNH>"
	Endif
	cXml +=		"</documentos>"

Endif
cXml +=		"<endereco>"

//Se _NOMCID estiver preenchido, reside no exterior
If Empty( (cAlias)->&( cAlias + "_NOMCID" ) )

	cXml +=		"<brasil>"

	If C06->(MsSeek(xFilial("C06") + (cAlias)->&( cAlias + "_TPLOGR" ) ) )
		cXml +=		xTafTag("tpLograd",C06->C06_CESOCI)
	EndIf

	cXml +=			xTafTag("dscLograd",(cAlias)->&( cAlias + "_LOGRAD" ) )
	cXml +=			xTafTag("nrLograd",(cAlias)->&( cAlias + "_NRLOG" ) )
	cXml +=			xTafTag("complemento",(cAlias)->&( cAlias + "_COMLOG" ),,.T. )
	cXml +=			xTafTag("bairro",(cAlias)->&( cAlias + "_BAIRRO" ),,.T. )
	cXml +=			xTafTag("cep",(cAlias)->&( cAlias + "_CEP" ) )

	If C07->(MsSeek(xFilial("C07") + (cAlias)->&( cAlias + "_MUN" ) ) )
		If C09->(MsSeek(xFilial("C09") + C07->C07_UF))
			cXml +=	xTafTag("codMunic",C09->C09_CODIGO+C07->C07_CODIGO)
			cXml +=	xTafTag("uf",C09->C09_UF)
		EndIf
	EndIf

	cXml +=		"</brasil>"

Else
	cXml +=		"<exterior>"
	cXml +=			xTafTag("paisResid",Posicione("C08",3,xFilial("C08") + (cAlias)->&( cAlias + "_PAIS" ),"C08_PAISSX"))

	If C06->(MsSeek(xFilial("C06") + (cAlias)->&( cAlias + "_TPLOGR" ) ) )
		cXml +=		xTafTag("descLograd",C06->C06_DESCRI)
	EndIf

	cXml +=			xTafTag("nrLograd",(cAlias)->&( cAlias + "_NRLOG" ) )
	cXml +=			xTafTag("complemento",(cAlias)->&( cAlias + "_COMLOG" ),,.T. )
	cXml +=			xTafTag("bairro",(cAlias)->&( cAlias + "_BAIRRO" ),,.T. )
	cXml +=			xTafTag("nmCid",(cAlias)->&( cAlias + "_NOMCID" ) )
	cXml +=			xTafTag("codPostal",(cAlias)->&( cAlias + "_CEP" ),,.T. )
	cXml += 	"</exterior>"

EndIf

cXml +=		"</endereco>"
If !Empty((cAlias)->&( cAlias + "_DTCHEG" ))
	cXml +=		"<trabEstrangeiro>"
	cXml +=			xTafTag("dtChegada",(cAlias)->&( cAlias + "_DTCHEG" ) )
	cXml +=			xTafTag("classTrabEstrang",Posicione("T13",1,xFilial("T13")+(cAlias)->&( cAlias + "_CCTRAE" ),"T13_CODIGO") )
	cXml +=			xTafTag("casadoBr",xFunTrcSN((cAlias)->&( cAlias + "_CASBRA" ),1) )
	cXml +=			xTafTag("filhosBr",xFunTrcSN((cAlias)->&( cAlias + "_FILBRA" ),1) )
	cXml +=		"</trabEstrangeiro>"
Endif

If !Empty((cAlias)->&( cAlias + "_DEFFIS" ))
	cXml +=		"<infoDeficiencia>"
	cXml +=			xTafTag("defFisica",xFunTrcSN( (cAlias)->&( cAlias + "_DEFFIS" ),1 ) )
	cXml +=			xTafTag("defVisual",xFunTrcSN((cAlias)->&( cAlias + "_DEFVIS" ),1) )
	cXml +=			xTafTag("defAuditiva",xFunTrcSN((cAlias)->&( cAlias + "_DEFAUD" ),1) )
	cXml +=			xTafTag("defMental",xFunTrcSN((cAlias)->&( cAlias + "_DEFMEN" ),1) )
	cXml +=			xTafTag("defIntelectual",xFunTrcSN((cAlias)->&( cAlias + "_DEFINT" ),1) )
	cXml +=			xTafTag("reabReadap",xFunTrcSN((cAlias)->&( cAlias + "_REABIL" ),1) )
	cXml +=			xTafTag("observacao",SubStr(AllTrim( (cAlias)->&( cAlias + "_OBSDEF" ) ),1,255),,.T.)
	cXml +=		"</infoDeficiencia>"
Endif

If C9Y->(MsSeek(xFilial("C9Y") + (cAlias)->( &( cAlias + "_ID") + &( cAlias + "_VERSAO" ) ) ) )

	While C9Y->(!Eof()) .and. C9Y->(C9Y_FILIAL + C9Y_ID + C9Y_VERSAO) == xFilial("C9Y") + (cAlias)->( &( cAlias + "_ID" ) + &( cAlias + "_VERSAO" ) )
		cXml +=	"<dependente>"

		If CMI->(MsSeek(xFilial("CMI") + C9Y->C9Y_TPDEP))
			cXml +=	xTafTag("tpDep",CMI->CMI_CODIGO)
		EndIf

		cXml +=	xTafTag("nmDep",C9Y->C9Y_NOMDEP)
		cXml +=	xTafTag("dtNascto",C9Y->C9Y_DTNASC)
		If !Empty(C9Y->C9Y_CPFDEP)
			cXml +=	xTafTag("cpfDep",C9Y->C9Y_CPFDEP,,.T.)
		Endif
		cXml +=	xTafTag("depIRRF",xFunTrcSN(C9Y->C9Y_DEPIRF,1))
		cXml +=	xTafTag("depSF",xFunTrcSN(C9Y->C9Y_DEPSFA,1))
		If !Empty(C9Y->C9Y_DEPFPR)
			cXml +=	xTafTag("depRPPS",xFunTrcSN(C9Y->C9Y_DEPFPR,1),,.T.)
		Endif
		cXml +=	"</dependente>"

		C9Y->(DBSkip())
	EndDo

EndIf
If cLayout $ "2100|2200|2220|"
	cXml +=		"<aposentadoria>"
	cXml +=			xTafTag("trabAposent",xFunTrcSN((cAlias)->&( cAlias + "_APOSEN" ), 1) )
	cXml +=		"</aposentadoria>"
EndIf

If !Empty((cAlias)->&( cAlias + "_DDDFPR" )+ (cAlias)->&( cAlias + "_FONPRC" )) .OR. !Empty((cAlias)->&( cAlias + "_DDDFPR" )+ (cAlias)->&( cAlias + "_FONALT" )) .OR. ;
	!Empty((cAlias)->&( cAlias + "_EMAILP" )) .OR. !Empty( (cAlias)->&( cAlias + "_EMAILA" ) )
	cXml +=		"<contato>"
	cXml +=			xTafTag("fonePrinc",(cAlias)->&( cAlias + "_DDDFPR" ) + (cAlias)->&( cAlias + "_FONPRC" ),,.T. )
	cXml +=			xTafTag("foneAlternat",(cAlias)->&( cAlias + "_DDDFAL" ) + (cAlias)->&( cAlias + "_FONALT" ),,.T. )
	cXml +=			xTafTag("emailPrinc",(cAlias)->&( cAlias + "_EMAILP" ),,.T. )
	cXml +=			xTafTag("emailAlternat",(cAlias)->&( cAlias + "_EMAILA" ),,.T. )
	cXml +=		"</contato>"
Endif

cXml +=	"</" + cTagTrab + ">"

If cLayout == "2220"
	cXml += "</alteracao>"
EndIf

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} FGetVinc

Funcao para estrutura dos dados de vinculo do Xml 2100, 2200 e 2240

@Param:
cLayout - Layout para montagem da estrutura
cAlias  - Alias da Tabela

@Return:
cXml - Estrutura dos dados de vinculo do Xml

@author Felipe C. Seolin / Rodrigo Aguilar
@since 03/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function FGetVinc( cLayout, cAlias )

Local cXml      := ""

DBSelectArea( "C09" )
C09->( DBSetOrder( 3 ))

DBSelectArea( "C90" )
C90->(DBSetOrder( 3 ))

DBSelectArea("C8B")
C8B->(DBSetOrder(3))

DBSelectArea("CM7")
CM7->(DBSetOrder(1))

DBSelectArea("C9W")
C9W->(DBSetOrder(1))

DBSelectArea( "CRQ" )
CRQ->( DBSetOrder( 1 ))

If cLayout == "2240"

	DBSelectArea("C9V")
	C9V->(DBSetOrder(3))

	cXml += "<ideVinculo>"
	cXml +=		xTafTag("cpfTrab",C9V->C9V_CPF)
	cXml +=		xTafTag("nisTrab",C9V->C9V_NIS)
	cXml +=		xTafTag("matricula", (cAlias)->&( cAlias + "_MATRIC" ) )
	cXml += "</ideVinculo>"
	cXml += "<altContratual>"
	cXml +=		xTafTag("dtAlteracao", C9V->C9V_DTALT )
Else

	cXml +=	"<vinculo>"
	cXml +=		xTafTag("matricula",(cAlias)->&( cAlias + "_MATRIC" ) )
	cXml +=		xTafTag("tpRegTrab",(cAlias)->&( cAlias + "_TPREGT" ) )
	cXml +=		xTafTag("tpRegPrev",(cAlias)->&( cAlias + "_TPREGP" ) )
	
EndIf

cXml +=		"<infoRegimeTrab>"

If !Empty((cAlias)->&( cAlias + "_DTADMI" )) .AND. !Empty((cAlias)->&( cAlias + "_FGTSOP" )) .AND. !Empty((cAlias)->&( cAlias + "_MOTCON" )) .AND. !Empty((cAlias)->&( cAlias + "_CPFTRS" )) 

	cXml +=			"<infoCeletista>"
	cXml +=				xTafTag("dtAdm",(cAlias)->&( cAlias + "_DTADMI" ) )
	cXml +=				xTafTag("tpAdmissao",(cAlias)->&( cAlias + "_TPADMI" ) )
	cXml +=				xTafTag("indAdmissao",(cAlias)->&( cAlias + "_INDADM" ) )
	cXml +=				xTafTag("tpRegJor",(cAlias)->&( cAlias + "_TPREGJ" ) )
	cXml +=				xTafTag("natAtividade",(cAlias)->&( cAlias + "_NATATV" ) )
	cXml +=				xTafTag("dtBase",(cAlias)->&( cAlias + "_DATAB " ),,.T. )
	cXml +=				xTafTag("cnpjSindCategProf",(cAlias)->&( cAlias + "_CNPJSD" ) )
	
	cXml +=				"<FGTS>"
	cXml +=					xTafTag("opcFGTS",(cAlias)->&( cAlias + "_FGTSOP" ) )
	cXml +=					xTafTag("dtOpcFGTS",(cAlias)->&( cAlias + "_DTFGTS" ),,.T. )
	cXml +=				"</FGTS>"
	
	cXml +=				"<trabTemporario>"
	cXml +=					xTafTag("mtvContrat",(cAlias)->&( cAlias + "_MOTCON" ) )
	cXml +=					"<ideTomadorServ>"
	cXml +=						xTafTag("tpInsc",(cAlias)->&( cAlias + "_TPINST" ) )
	cXml +=						xTafTag("nrInsc",(cAlias)->&( cAlias + "_NRINST" ) )
	cXml +=					"</ideTomadorServ>"	
	cXml +=					"<ideTrabSubstituido>"
	cXml +=						xTafTag("cpfTrabSubst",(cAlias)->&( cAlias + "_CPFTRS" ) )
	cXml +=						xTafTag("matricTrabSubst",(cAlias)->&( cAlias + "_MATSUB" ) )
	cXml +=					"</ideTrabSubstituido>"
	cXml +=				"</trabTemporario>"
	
	cXml +=			"</infoCeletista>"

Endif	

If !Empty((cAlias)->&( cAlias + "_INDPRO" )) 
	cXml +=			"<infoEstatutario>"
	cXml +=				xTafTag("indProvim",(cAlias)->&( cAlias + "_INDPRO" ) )
	cXml +=				xTafTag("tpProv",(cAlias)->&( cAlias + "_TIPPRO" ) )
	cXml +=				xTafTag("dtNomeacao",(cAlias)->&( cAlias + "_DTNOME" ) )
	cXml +=				xTafTag("dtPosse",(cAlias)->&( cAlias + "_DTPOSS" ) )
	cXml +=				xTafTag("dtExercicio",(cAlias)->&( cAlias + "_DTEXER" ),,.T. )
	cXml +=			"</infoEstatutario>"
Endif

cXml +=		"</infoRegimeTrab>"

cXml +=		"<infoContrato>"
cXml +=			xTafTag("codCargo",Posicione("C8V",1,xFilial("C8V") + (cAlias)->&( cAlias + "_CODCGO" ),"C8V_CODIGO"),,.T.)
cXml +=			xTafTag("codFuncao",Posicione("C8X",1,xFilial("C8X") + (cAlias)->&( cAlias + "_CODFUN" ),"C8X_CODIGO"),,.T.)
cXml +=			xTafTag("codCateg",Posicione("C87",1,xFilial("C87") + (cAlias)->&( cAlias + "_CODCAT" ),"C87_CODIGO"))
cXml +=			"<remuneracao>"
cXml +=				xTafTag( "vrSalFx",(cAlias)->&( cAlias + "_VLSLFX" ),PesqPict( cAlias, cAlias + "_VLSLFX" ) )
cXml +=				xTafTag("undSalFixo",(cAlias)->&( cAlias + "_UNSLFX" ) )
cXml +=				xTafTag("dscSalVar",(cAlias)->&( cAlias + "_DESSVR" ),,.T. )
cXml +=			"</remuneracao>"
cXml +=			"<duracao>"
cXml +=				xTafTag("tpContr",(cAlias)->&( cAlias + "_TPCONT" ) )
cXml +=				xTafTag("dtTerm",(cAlias)->&( cAlias + "_DTTERM" ),,.T. )
cXml +=			"</duracao>"
cXml +=			"<localTrabalho>"

If	!Empty((cAlias)->&( cAlias + "_TPINSC" ))
	cXml +=				"<localTrabGeral>"
	cXml +=					xTafTag("tpInsc",(cAlias)->&( cAlias + "_TPINSC" ) )
	cXml +=					xTafTag("nrInsc",(cAlias)->&( cAlias + "_NRINSC" ) )
	cXml +=					xTafTag("descComp",(cAlias)->&( cAlias + "_DESLOT" ) )
	cXml +=				"</localTrabGeral>"
Endif

If !Empty((cAlias)->&( cAlias + "_TPLOGD" ))
	cXml +=				"<localTrabDom>"
	cXml +=					xTafTag("tpLograd",Posicione("C06",3,xFilial("C06")+(cAlias)->&( cAlias + "_TPLOGD" ),"C06_CESOCI") )
	cXml +=					xTafTag("dscLograd",(cAlias)->&( cAlias + "_DELOGD" ) )
	cXml +=					xTafTag("nrLograd",(cAlias)->&( cAlias + "_NRLOGD" ) )
	cXml +=					xTafTag("complemento",(cAlias)->&( cAlias + "_COMLGD" ),,.T. )
	cXml +=					xTafTag("bairro",(cAlias)->&( cAlias + "_BAIRTD" ),,.T. )
	cXml +=					xTafTag("cep",(cAlias)->&( cAlias + "_CEPLTD" ) )
							If C07->( MsSeek(xFilial("C07") + (cAlias)->&( cAlias + "_CMUNTD" ) ) )
								If C09->(MsSeek(xFilial("C09") + C07->C07_UF))
									cXml +=	xTafTag("codMunic",C09->C09_CODIGO+C07->C07_CODIGO)
									cXml +=	xTafTag("uf",C09->C09_UF)
								EndIf
							EndIf					
	cXml +=				"</localTrabDom>"
Endif
cXml +=			"</localTrabalho>"

IF !Empty((cAlias)->&( cAlias + "_QTDHJS" ))
	cXml +=			"<horContratual>"
	cXml +=				xTafTag("qtdHrsSem",(cAlias)->&( cAlias + "_QTDHJS" ) )
	cXml +=				xTafTag("tpJornada",(cAlias)->&( cAlias + "_TPJORN" ) )
	cXml +=				xTafTag("dscTpJorn",(cAlias)->&( cAlias + "_DTPJOR" ) )

	If CRQ->( MsSeek( xFilial( "CRQ" ) + ('C9V')->( &( "C9V_ID") + &( "C9V_VERSAO" ) ) ) )
		While CRQ->(!Eof()) .And. CRQ->( CRQ_FILIAL + CRQ_ID + CRQ_VERSAO) == xFilial( "CRQ" ) + ("C9V")->( &( "C9V_ID" ) + &( "C9V_VERSAO" ) )
			cXml +=	"<horario>"

			cXml +=	xTafTag("dia",CRQ->CRQ_CODDIA)
			If C90->( MsSeek( xFilial( "C90" ) + CRQ->CRQ_CODHOR + '1'))
				cXml +=	xTafTag("codHorContrat",C90->C90_CODIGO)
			EndIf
			cXml +=			"</horario>"
		
			CRQ->(DBSkip())
		EndDo
	EndIf

cXml +=			"</horContratual>"

Endif

If !Empty((cAlias)->&( cAlias + "_CNPJSD" ))
	cXml +=			"<filiacaoSindical>"
	cXml +=				xTafTag("cnpjSindTrab",(cAlias)->&( cAlias + "_CNPJSD" ))
	cXml +=			"</filiacaoSindical>"
Endif

If !Empty((cAlias)->&( cAlias + "_ALVJUD" ))
	cXml +=			"<alvaraJudicial>"
	cXml +=				xTafTag("nrProcJud",Posicione("C93",1,xFilial("C93") + (cAlias)->&( cAlias + "_ALVJUD" ),"C93_NRPROC"))
	cXml +=			"</alvaraJudicial>"
Endif

cXml +=		"</infoContrato>"

If !Empty((cAlias)->&( cAlias + "_CNPJEA" ))
	cXml +=			"<sucessaoVinc>"
	cXml +=				xTafTag("cnpjEmpregAnt",(cAlias)->&( cAlias + "_CNPJEA" ))
	cXml +=				xTafTag("matricAnt",(cAlias)->&( cAlias + "_MATANT" ))
	cXml +=				xTafTag("dtIniVinculo",(cAlias)->&( cAlias + "_DTINVI" ))
	cXml +=				xTafTag("observacao",SubStr( AllTrim( (cAlias)->&( cAlias + "_OBSVIN" ) ), 1, 255 ),,.T. )
	cXml +=			"</sucessaoVinc>"
Endif

If cLayout <> "2100"

	If C8B->(MsSeek(xFilial("C8B") + (cAlias)->&( cAlias + "_CODASO" ) + "1"  ) )
		cXml +=	"<ASO>"
		cXml +=		xTafTag("dtAso",C8B->C8B_DTASO)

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

		If C9W->(MsSeek(xFilial("C9W") + C8B->(C8B_ID + C8B_VERSAO)))
			While C9W->(!Eof()) .and. C9W->(C9W_FILIAL + C9W_ID + C9W_VERSAO) == xFilial("C9W") + C8B->(C8B_ID + C8B_VERSAO)
				cXml += "<exame>"
				cXml +=		xTafTag("dtExame",C9W->C9W_DTEXAM)
				cXml +=		xTafTag("descExame",C9W->C9W_DESEXM)
				cXml +=	"</exame>"

				C9W->(DBSkip())
			EndDo
		EndIf

		cXml +=	"</ASO>"
	EndIf
EndIf

If !Empty((cAlias)->&( cAlias + "_DTINIA" ))
	cXml +=			"<afastamento>"
	cXml +=				xTafTag("dtIniAfast",(cAlias)->&( cAlias + "_DTINIA" ))
	cXml +=			"</afastamento>"
Endif

If !Empty((cAlias)->&( cAlias + "_DTDESL" ))
	cXml +=			"<desligamento>"
	cXml +=				xTafTag("dtDeslig",(cAlias)->&( cAlias + "_DTDESL" ))
	cXml +=			"</desligamento>"
Endif

If cLayout == "2240"
	cXml += "</altContratual>"
Else
	cXml +=	"</vinculo>"
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF256Vld

Validacao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author Felipe C. Seolin
@since 29/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF256Vld( cAlias, nRecno, nOpc, lJob )

Local aLogErro   := {}
Local aDadosUtil := {}
Local cStatus    := ""
Local lValida    := C9V->C9V_STATUS $ ( " |1" )

Default lJob := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C9V->( Recno() )

//Posiciono no vinculo referente ao trabalhador
CUP->(DBSetOrder(1))
CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )

If !lValida
	aAdd( aLogErro, { "C9V", "000305", "C9V", nRecno } ) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	FVldCab( @aLogErro )
	//Posiciono no vinculo referente ao trabalhador
	CUP->(DBSetOrder(1))
	CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )
	
	IF !Empty(CUP->CUP_DTADMI)
		aDadosUtil := { "CUP_DTADMI", "CUP" }
		xVldRegra( "C9V", "REGRA_ADMISSAO_ANTERIOR_INICIO_ESOCIAL", @aLogErro, { aDadosUtil }, "C9V" )
	Endif
	
	FVldTrab( @aLogErro, nRecno )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := Iif( Len( aLogErro ) > 0, "1", "0" )

	If RecLock( "C9V", .F. )
		C9V->C9V_STATUS := cStatus
		C9V->( MsUnlock() )
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr( aLogErro )
EndIf

Return( aLogErro )

//-------------------------------------------------------------------
/*/{Protheus.doc} FVldCab

Validacao generica dos cabecalhos para os eventos de trabalhador

@Param:
aLogErro - Array contendo as inconsistencias do registro

@Return:

@author Felipe C. Seolin
@since 28/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function FVldCab( aLogErro )

Local aDadosUtil := {}

aDadosUtil := { CUP->CUP_DTADMI, CUP->CUP_DTADMI, C9V->C9V_FILIAL }
xVldRegra( "C1E", "REGRA_EXISTE_INFO_EMPREGADOR", @aLogErro, { aDadosUtil }, "C9V" )
//Posiciono no vinculo referente ao trabalhador
CUP->(DBSetOrder(1))
CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )
aDadosUtil := { C9V->C9V_EVENTO, , C9V->C9V_ID, C9V->C9V_VERANT }
xVldRegra( "C9V", "REGRA_RETIFICA_MESMO_VINCULO", @aLogErro, { aDadosUtil }, "C9V" )

//aDadosUtil := {  }
//xVldRegra( "C9V", "REGRA_GERAL_VALIDA_DADOS_TABCONTRIB", @aLogErro, { aDadosUtil } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A regra "REGRA_ADMISSAO_POSTERIOR_INICIO_ATIVIDADES" nao foi desenvolvida pois³
//³nao ha como saber a data de abertura da empresa ou a data do primeiro vinculo.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//xVldRegra( "", "REGRA_ADMISSAO_POSTERIOR_INICIO_ATIVIDADES", @aLogErro, {} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A regra "REGRA_VALIDA_TRABALHADOR_BASE_CPF" nao foi desenvolvida pois nao³
//³ha como validar as informacoes do trabalhador na base de dados do CPF.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//xVldRegra( "", "REGRA_VALIDA_TRABALHADOR_BASE_CPF", @aLogErro, {} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³As validacoes da regra "REGRA_VALIDA_TRABALHADOR_BASE_CNIS"         ³
//³deverao ser feitas pela propria empresa, atraves dos portais abaixo:³
//³http://www1.dataprev.gov.br/cadint/sp2cgi.exe?sp2application=CADINT ³
//³http://www1.dataprev.gov.br/conweb/sp2cgi.exe?sp2application=conweb ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//xVldRegra( "", "REGRA_VALIDA_TRABALHADOR_BASE_CNIS", @aLogErro, {} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O que e a planilha de especificacao?³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//xVldRegra( "", "REGRA_COMPATIBILIDADE_CATEGORIA_CLASSTRIB", @aLogErro, {} )
//Posiciono no vinculo referente ao trabalhador
CUP->(DBSetOrder(1))
CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )
aDadosUtil := { "CUP_DTFGTS", "CUP_CODCAT", "CUP_DTADMI", "CUP" }
xVldRegra( "C9V", "REGRA_EVETRAB_VALIDA_OPCAO_FGTS", @aLogErro, { aDadosUtil }, "C9V" )

/* VALIDAÇÃO RETIRADA A PARTIR DO LAYOTU 2.0 DO ESOCIAL
//Posiciono no vinculo referente ao trabalhador
CUP->(DBSetOrder(1))
CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )
aDadosUtil := { "CUP_TPADMI", C9V->C9V_FILIAL, "CUP" }
xVldRegra( "C9V", "REGRA_ADMISSAO_TRABALHADOR_CEDIDO", @aLogErro, { aDadosUtil }, "C9V" )
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A regra "REGRA_VALIDA_TRABALHADOR_BASE_CPF" nao foi desenvolvida pois nao sabemos           ³
//³se a origem de um trabalhador com vinculo por sucessao sera do mesmo grupo e estara na mesma³
//³base de dados, ou se a sucessao se origina de outra empresa onde nao temos acesso aos dados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//xVldRegra( "", "REGRA_ADMISSAO_TRABALHADOR_SUCESSAO", @aLogErro, {} )
//REGRA RETIRADA A PARTIR DO LAYOTU 2.0 DO ESOCIAL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A regra "REGRA_EXCLUSAO_EVENTO_ADMISSAO" sera desenvolvida no evento S-2900.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//xVldRegra( "", "REGRA_EXCLUSAO_EVENTO_ADMISSAO", @aLogErro, {} )
//Posiciono no vinculo referente ao trabalhador
CUP->(DBSetOrder(1))
CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )
aDadosUtil := { "CUP_MATRIC", CUP->CUP_ID, CUP->CUP_VERSAO, "CUP" }
xVldRegra( "C9V", "REGRA_ADMISSAO_VALIDA_MATRICULA" , @aLogErro, { aDadosUtil }, "C9V" )


/*REGRA RETIRADA A PARTIR DO LAYOTU 2.0 DO ESOCIAL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A regra "REGRA_ADMISSAO_LOTACAO_COMPAT_CLASSTRIB" nao foi desenvolvida pois nao ha vinculo entre³
//³as tabelas de classificacao tributaria e tipos de lotacao para verificar a compatibilidade.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//xVldRegra( "", "REGRA_ADMISSAO_LOTACAO_COMPAT_CLASSTRIB" , @aLogErro, {} )
*/

/* REGRA RETIRADA NO LAYOUT 2.0 DO ESOCIAL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A regra "REGRA_ADMISSAO_RETIFICA_DTADMISSAO" exige uma melhor analise de como deve ser desenvolvida.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//xVldRegra( "", "REGRA_ADMISSAO_RETIFICA_DTADMISSAO", @aLogErro, {} )
*/

/* REGRA RETIRADA NO LAYOUT 2.0 SO ESOCIAL
//Posiciono no vinculo referente ao trabalhador
CUP->(DBSetOrder(1))
CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )
aDadosUtil := { "CUP_DTADMI", "CUP_CODCAT", "CUP" }
xVldRegra( "C9V", "REGRA_ADMISSAO_VALIDA_DTADMISSAO", @aLogErro, { aDadosUtil }, "C9V" )
*/

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} FVldTrab

Validacao generica dos campos para os eventos de trabalhador

@Param:
aLogErro - Array contendo as inconsistencias do registro
nRecno   - Numero do registro posicionado

@Return:

@author Felipe C. Seolin
@since 28/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function FVldTrab( aLogErro, nRecno )

Local nIdade := 0
Local cCatTrab:= ""
Local nDifData:= 0
Local cCodNatJu := ""
Local cTrbMatSub := ""
Local dDataNasc := C9V->C9V_DTNASC
Local aAreaC9V := {}
Local aAreaCUP := {}


xValRegTab( "CMH", C9V->C9V_GRINST, 1, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_GRINST", nRecno } )

xValRegTab( "C08", C9V->C9V_CODPAI, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_CODPAI", nRecno } )

If !Empty(C9V->C9V_CODUF)
	xValRegTab( "C09", C9V->C9V_CODUF, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_CODUF", nRecno } )
EndIf

If !Empty(C9V->C9V_CODMUN)
	xValRegTab( "C07", C9V->C9V_CODMUN, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_CODMUN", nRecno } )
EndIf

If !Empty(C9V->C9V_PAINAC)
	xValRegTab( "C08", C9V->C9V_PAINAC, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_PAINAC", nRecno } )
Endif

If !Empty(C9V->C9V_UFCTPS)
	xValRegTab( "C09", C9V->C9V_UFCTPS, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_UFCTPS", nRecno } )
EndIf

If !Empty(C9V->C9V_CCTRAE)
	xValRegTab( "T13", C9V->C9V_CCTRAE, 1, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_CCTRAE", nRecno } )
EndIf

If !Empty(C9V->C9V_TPLOGR)
	xValRegTab( "C06", C9V->C9V_TPLOGR, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_TPLOGR", nRecno } )
EndIf

If !Empty(C9V->C9V_MUN)
	xValRegTab( "C07", C9V->C9V_MUN, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_MUN", nRecno })
EndIf

If !Empty(C9V->C9V_UF)
	xValRegTab( "C09", C9V->C9V_UF, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_UF", nRecno } )
EndIf

If !Empty(C9V->C9V_PAIS)
	xValRegTab( "C08", C9V->C9V_PAIS, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_PAIS", nRecno } )
EndIf


	///   Se um dos campos de uma sessão não obrigatória for preenchido é necessario que todos /// 
	///   os outros campos obrigatórios sejam preenchidos ///
	
//Sessão CTPS
If !Empty(C9V->C9V_NRCTPS) .OR. !Empty(C9V->C9V_SERCTP) .OR. !Empty(C9V->C9V_UFCTPS)
	If Empty(C9V->C9V_NRCTPS)
		aAdd( aLogErro, { "C9V_NRCTPS", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_SERCTP)
		aAdd( aLogErro, { "C9V_SERCTP", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_UFCTPS)
		aAdd( aLogErro, { "C9V_UFCTPS", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
EndIf

//Sessão RIC
If !Empty(C9V->C9V_NRRIC) .OR. !Empty(C9V->C9V_OREMRI) .OR. !Empty(C9V->C9V_DTEXRI)
	If Empty(C9V->C9V_NRRIC)
		aAdd( aLogErro, { "C9V_NRRIC", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_OREMRI)
		aAdd( aLogErro, { "C9V_OREMRI", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_DTEXRI)
		aAdd( aLogErro, { "C9V_DTEXRI", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
EndIf

//Sessão RG
If !Empty(C9V->C9V_NRRG) .OR. !Empty(C9V->C9V_OREMRG) .OR. !Empty(C9V->C9V_DTEMRG)
	If Empty(C9V->C9V_NRRG)
		aAdd( aLogErro, { "C9V_NRRG", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_OREMRG)
		aAdd( aLogErro, { "C9V_OREMRG", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_DTEMRG)
		aAdd( aLogErro, { "C9V_DTEMRG", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
EndIf

//Sessão RNE
If !Empty(C9V->C9V_NRRNE) .OR. !Empty(C9V->C9V_OREMRN) .OR. !Empty(C9V->C9V_DTEMRN)
	If Empty(C9V->C9V_NRRNE)
		aAdd( aLogErro, { "C9V_NRRNE", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_OREMRG)
		aAdd( aLogErro, { "C9V_OREMRN", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_DTEMRN)
		aAdd( aLogErro, { "C9V_DTEMRN", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
EndIf

//Sessão OC
If !Empty(C9V->C9V_NUMOC) .OR. !Empty(C9V->C9V_OREMOC) .OR. !Empty(C9V->C9V_DTEXOC) 
	If Empty(C9V->C9V_NUMOC)
		aAdd( aLogErro, { "C9V_NUMOC", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_OREMOC)
		aAdd( aLogErro, { "C9V_OREMOC", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_DTEXOC)
		aAdd( aLogErro, { "C9V_DTEXOC", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
EndIf

//Sessão CNH
If !Empty(C9V->C9V_NRCNH) .OR. !Empty(C9V->C9V_DTEXCN) .OR. !Empty(C9V->C9V_UFCNH) .OR. !Empty(C9V->C9V_DTVLCN) .OR. !Empty(C9V->C9V_CATCNH) 
	If Empty(C9V->C9V_NRCNH)
		aAdd( aLogErro, { "C9V_NRCNH", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_DTEXCN)
		aAdd( aLogErro, { "C9V_DTEXCN", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_UFCNH)
		aAdd( aLogErro, { "C9V_UFCNH", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_DTVLCN)
		aAdd( aLogErro, { "C9V_DTVLCN", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_CATCNH)
		aAdd( aLogErro, { "C9V_CATCNH", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
EndIf

cPaisResiden := POSICIONE("C08",3, xFilial("C08")+C9V->C9V_PAIS ,"C08_CODIGO")


If cPaisResiden == "01058" 
	//Sessão brasil
	If !Empty(C9V->C9V_PAIS) .OR. !Empty(C9V->C9V_TPLOGR) .OR. !Empty(C9V->C9V_LOGRAD) .OR. !Empty(C9V->C9V_NRLOG) .OR. !Empty(C9V->C9V_CEP) .OR. !Empty(C9V->C9V_UF) .OR. !Empty(C9V->C9V_MUN) 
		If Empty(C9V->C9V_TPLOGR)
			aAdd( aLogErro, { "C9V_TPLOGR", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
		EndIf
		If Empty(C9V->C9V_LOGRAD)
			aAdd( aLogErro, { "C9V_LOGRAD", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
		EndIf
		If Empty(C9V->C9V_NRLOG)
			aAdd( aLogErro, { "CUP_NRLOGD", "000632", "C9V", nRecno } ) //Se não houver número a ser informado, preencher com "S/N"
		EndIf
		If Empty(C9V->C9V_CEP)
			aAdd( aLogErro, { "C9V_CEP", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
		EndIf
		If Empty(C9V->C9V_UF)
			aAdd( aLogErro, { "C9V_UF", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
		EndIf
		If Empty(C9V->C9V_MUN)
			aAdd( aLogErro, { "C9V_MUN", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
		EndIf
	EndIf
Else
	//Sessão exterior
	If !Empty(C9V->C9V_PAIS) .OR. !Empty(C9V->C9V_PAIS) .OR. !Empty(C9V->C9V_NOMCID) .OR. !Empty(C9V->C9V_NRLOG) .OR. !Empty(C9V->C9V_LOGRAD)
		If Empty(C9V->C9V_PAIS)
			aAdd( aLogErro, { "C9V_PAIS", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
		EndIf
		If Empty(C9V->C9V_NOMCID)
			aAdd( aLogErro, { "C9V_NOMCID", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
		EndIf
		If Empty(C9V->C9V_LOGRAD)
			aAdd( aLogErro, { "C9V_LOGRAD", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
		EndIf
		If Empty(C9V->C9V_NRLOG)
			aAdd( aLogErro, { "CUP_NRLOGD", "000632", "C9V", nRecno } ) //Se não houver número a ser informado, preencher com "S/N"
		EndIf
	EndIf
EndIf

//Sessão trabEstrangeiro
If !Empty(C9V->C9V_DTCHEG) .OR. !Empty(C9V->C9V_CCTRAE) .OR. !Empty(C9V->C9V_FILBRA) .OR. !Empty(C9V->C9V_CASBRA)
	If Empty(C9V->C9V_DTCHEG)
		aAdd( aLogErro, { "C9V_DTCHEG", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_CCTRAE)
		aAdd( aLogErro, { "C9V_CCTRAE", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_FILBRA)
		aAdd( aLogErro, { "C9V_FILBRA", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_CASBRA)
		aAdd( aLogErro, { "C9V_CASBRA", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
EndIf

//Sessão infoDeficiencia
If !Empty(C9V->C9V_DEFFIS) .OR. !Empty(C9V->C9V_DEFVIS) .OR. !Empty(C9V->C9V_DEFAUD) .OR. !Empty(C9V->C9V_DEFMEN) .OR. !Empty(C9V->C9V_DEFINT) .OR. !Empty(C9V->C9V_REABIL)
	If Empty(C9V->C9V_DEFFIS)
		aAdd( aLogErro, { "C9V_DEFFIS", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_DEFVIS)
		aAdd( aLogErro, { "C9V_DEFVIS", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_DEFAUD)
		aAdd( aLogErro, { "C9V_DEFAUD", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_DEFMEN)
		aAdd( aLogErro, { "C9V_DEFMEN", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_DEFINT)
		aAdd( aLogErro, { "C9V_DEFINT", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(C9V->C9V_REABIL)
		aAdd( aLogErro, { "C9V_REABIL", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
EndIf

//Sessão dependente
aDependentes    := Array(2)
aAllDependentes := {}
("C9Y")->( DbSetOrder( 1 ) )
("C9Y")->( DbSeek ( xFilial("C9Y")+C9V->C9V_ID+C9V->C9V_VERSAO+C9V->C9V_NOMEVE) )

	//Laço para geração dos registros filhos
	While C9Y->(!Eof()) .And. (xFilial("C9Y")+C9Y->C9Y_ID+C9Y->C9Y_VERSAO+C9Y->C9Y_NOMEVE == xFilial("C9V")+C9V->C9V_ID+C9V->C9V_VERSAO+C9V->C9V_NOMEVE)
		
			If Empty(C9Y->C9Y_TPDEP) 
				aAdd(aLogErro,{"C9Y_TPDEP","000010","C9V",nRecno}) //"Campo Inconsistente ou Vazio"          
			EndIf
			
			If  Empty(C9Y->C9Y_NOMDEP) 
				aAdd(aLogErro,{"C9Y_NOMDEP","000010","C9V",nRecno}) //"Campo Inconsistente ou Vazio"    
			Else
				xVldRegra( "C9V", "REGRA_GERAL_VALIDA_NOME", @aLogErro, { C9Y->C9Y_NOMDEP }, "C9V" )      
			EndIf
			
			If  Empty(C9Y->C9Y_DTNASC) 
				aAdd(aLogErro,{"C9Y_DTNASC","000010","C9V",nRecno}) //"Campo Inconsistente ou Vazio"  
			Else
				
				If C9Y->C9Y_DTNASC <= Ctod("01/01/1900") .OR. C9Y->C9Y_DTNASC >= dDataBase
					aAdd(aLogErro,{"C9Y_DTNASC","000643","C9V",nRecno}) //"A data informada deve ser maior que 01/01/1900 e anterior à data atual"  
				EndIf
				        
			EndIf
			
			If  Empty(C9Y->C9Y_DEPIRF) 
				aAdd(aLogErro,{"C9Y_DEPIRF","000010","C9V",nRecno}) //"Campo Inconsistente ou Vazio"          
			EndIf
			
			If  Empty(C9Y->C9Y_DEPSFA) 
				aAdd(aLogErro,{"C9Y_DEPSFA","000010","C9V",nRecno}) //"Campo Inconsistente ou Vazio"          
			EndIf
			
			If !Empty(C9Y->C9Y_CPFDEP) 
				If!CGC(C9Y->C9Y_CPFDEP,,.F.)
					aAdd(aLogErro,{"C9Y_CPFDEP","000646","C9V",nRecno}) //"O CPF é inválido."
				EndIf
			
			EndIf
			
			If xFunAge(C9Y->C9Y_DTNASC, dDataBase) >= 18 .AND. Empty(C9Y->C9Y_CPFDEP)
				aAdd(aLogErro,{"C9Y_CPFDEP","000644","C9V",nRecno}) //"O preenchimento do CPF é obrigatório se o dependente for maior de dezoito anos" 
			EndIf
			
			aDependentes[1] := C9Y->C9Y_NOMDEP
			aDependentes[2] := C9Y->C9Y_CPFDEP
			
			AAdd(aAllDependentes, aDependentes)
			
		C9Y->( dbSkip() )
	EndDo

//Verifica se existe mais de um CPF dos dependentes cadastrados verificação
If Len(aAllDependentes) > 1

	//Validação para verificar se existe dependentes com CPFS iguais
	("C9Y")->( DbSetOrder( 1 ) )
	("C9Y")->( DbSeek ( xFilial("C9Y")+C9V->C9V_ID+C9V->C9V_VERSAO+C9V->C9V_NOMEVE) )
	nCnt := 1
	
		While C9Y->(!Eof()) .And. (xFilial("C9Y")+C9Y->C9Y_ID+C9Y->C9Y_VERSAO+C9Y->C9Y_NOMEVE == xFilial("C9V")+C9V->C9V_ID+C9V->C9V_VERSAO+C9V->C9V_NOMEVE)
			 
			 If !Empty(C9Y->C9Y_CPFDEP)
				 While nCnt < Len(aAllDependentes)  
					 If C9Y->C9Y_CPFDEP == aAllDependentes[nCnt][2] .AND. C9Y->C9Y_NOMDEP <> aAllDependentes[nCnt][1]
					 	aAdd(aLogErro,{"C9Y_CPFDEP","000645","C9V",nRecno}) //"Não pode haver mais de um dependente com o mesmo número do CPF"
					 EndIf
				 
				 	nCnt++
				 EndDo
			 EndIf
			 
			 nCnt := 1
			 C9Y->( dbSkip() )
		EndDo
EndIf

//Sessão Contato
If !Empty(C9V->C9V_EMAILP)
	If !xVldMail(C9V->C9V_EMAILP)
		aAdd(aLogErro,{"C9V_EMAILP","000647","C9V",nRecno}) //"O email é inválido."
	EndIf
EndIf
If !Empty(C9V->C9V_EMAILA)
	If !xVldMail(C9V->C9V_EMAILA)
		aAdd(aLogErro,{"C9V_EMAILA","000647","C9V",nRecno}) //"O email é inválido."
	EndIf
EndIf

//Sessão Vinculo
If SubStr(CUP->CUP_MATRIC,1,7) == "ESOCIAL"
	aAdd(aLogErro,{"CUP_MATRIC","000648","C9V",nRecno}) //"A Matricula informada não pode iniciar com 'eSocial'"
EndIf

//Sessão infoCeletista
If !Empty(CUP->CUP_DTADMI) .OR. !Empty(CUP->CUP_TPADMI) .OR. !Empty(CUP->CUP_INDADM) .OR. !Empty(CUP->CUP_TPREGJ) .OR. !Empty(CUP->CUP_NATATV) .OR. !Empty(CUP->CUP_CNPJSD)
	If Empty(CUP->CUP_DTADMI)
		aAdd( aLogErro, { "CUP_DTADMI", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	Else
		If CUP->CUP_TPADMI $("2|3|4") .AND. (Empty(CUP->CUP_CNPJEA) .OR. Empty(CUP->CUP_MATANT) .OR. Empty(CUP->CUP_DTINVI)) 
			aAdd( aLogErro, { "CUP_TPADMI", "000649", "C9V", nRecno } ) //Se Tp. Admissão for igual a (2,3,4) é obrigatório o preenchimento do registro de Sucessão de Vínculo Trabalhista.
		EndIf
	
	EndIf
	If Empty(CUP->CUP_INDADM)
		aAdd( aLogErro, { "CUP_INDADM", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(CUP->CUP_TPREGJ)
		aAdd( aLogErro, { "CUP_TPREGJ", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(CUP->CUP_NATATV)
		aAdd( aLogErro, { "CUP_NATATV", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(CUP->CUP_CNPJSD)
		aAdd( aLogErro, { "CUP_CNPJSD", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	Else
		If!CGC(CUP->CUP_CNPJSD,,.F.)
			aAdd(aLogErro,{"CUP_CNPJSD","000651","C9V",nRecno}) //"O CNPJ é inválido."
		EndIf
		
	EndIf

EndIf


//Sessao ideTomadorServ
If !Empty(CUP->CUP_TPINST) .OR. !Empty(CUP->CUP_NRINST)  
	If Empty(CUP->CUP_TPINST)
		aAdd( aLogErro, { "CUP_TPINST", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(CUP->CUP_NRINST)
		aAdd( aLogErro, { "CUP_NRINST", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
EndIf

//Sessão ideTrabSubstituido
cTrbMatSub := CUP->CUP_MATSUB
If !Empty(CUP->CUP_CPFTRS) .OR. !Empty(CUP->CUP_MATSUB) 
	
	//Verificação do CPF do substituto
	If Empty(CUP->CUP_CPFTRS)
		aAdd( aLogErro, { "CUP_CPFTRS", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	ElseIf !CGC(CUP->CUP_CPFTRS,,.F.)
			aAdd(aLogErro,{"CUP->CUP_CPFTRS","000646","C9V",nRecno}) //"O CPF é inválido."
	Else		
		aAreaC9V := C9V->(getArea())
		C9V->( DbSetOrder( 3 ) )
		if C9V->( MsSeek ( xFilial("C9V")+CUP->CUP_CPFTRS+'1')) .AND. (C9V->C9V_STATUS == '2' .OR. C9V->C9V_STATUS == '4')
			//Verificação da MATRICULA do substituto
			if Empty(CUP->CUP_MATSUB)
				aAdd( aLogErro, {"CUP_MATSUB", "000010", "C9V", nRecno }) //Campo Inconsistente ou Vazio
			else
				aAreaCUP := CUP->(getArea())
				CUP->( DbSetOrder( 3 ) )
				if !(CUP->(MsSeek(xFilial("CUP")+cTrbMatSub)))
					aAdd( aLogErro, { "CUP_MATSUB", "000659", "C9V", nRecno } ) //A matrícula informada deve se referir a um trabalhador registrado no RET, cujo CPF seja o informado no campo {cpfTrabSubst}.
				EndIf
				RestArea(aAreaCUP)
			Endif
		else
			aAdd( aLogErro, {"CUP_CPFTRS","000660", "C9V", nRecno }) //Deve ser um CPF existente no cadastramento inicial do vínculo do trabalhador, que já foi enviado ao RET ou teve seu conteúdo validado.
		endif
		RestArea(aAreaC9V)
	EndIf
	
EndIf



If !Empty(CUP->CUP_MOTCON) 
	If CUP->CUP_MOTCON == "1" .AND. Empty(CUP->CUP_CPFTRS)
		aAdd( aLogErro, { "CUP_CPFTRS", "000654", "C9V", nRecno } ) //O preenchimento do campo é obrigatório se o Mtv Contr for igual a (1).
	EndIf
	If CUP->CUP_MOTCON == "1" .AND. Empty(CUP->CUP_MATSUB)
		aAdd( aLogErro, { "CUP_MATSUB", "000654", "C9V", nRecno } ) //O preenchimento do campo é obrigatório se o Mtv Contr for igual a (1).
	EndIf
EndIf


// Sessão infoEstatutario
If !Empty(CUP->CUP_INDPRO) .OR. !Empty(CUP->CUP_TIPPRO) .OR. !Empty(CUP->CUP_DTNOME) .OR. !Empty(CUP->CUP_DTPOSS) 
	If Empty(CUP->CUP_INDPRO)
		aAdd( aLogErro, { "CUP_INDPRO", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(CUP->CUP_TIPPRO)
		aAdd( aLogErro, { "CUP_TIPPRO", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio	
	EndIf
	If Empty(CUP->CUP_DTNOME)
		aAdd( aLogErro, { "CUP_DTNOME", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(CUP->CUP_DTPOSS)
		aAdd( aLogErro, { "CUP_DTPOSS", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
EndIf

//Sessão localTrabGeral
If !Empty(CUP->CUP_TPINSC) .OR. !Empty(CUP->CUP_NRINSC)  
	If Empty(CUP->CUP_TPINSC)
		aAdd( aLogErro, { "CUP_TPINSC", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(CUP->CUP_NRINSC)
		aAdd( aLogErro, { "CUP_NRINSC", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
EndIf

//Sessão localTrabDom
If !Empty(CUP->CUP_TPLOGD) .OR. !Empty(CUP->CUP_DELOGD) .OR. !Empty(CUP->CUP_NRLOGD) .OR. !Empty(CUP->CUP_CEPLTD) .OR. !Empty(CUP->CUP_CMUNTD) .OR. !Empty(CUP->CUP_UFTRBD) 
	If Empty(CUP->CUP_TPLOGD)
		aAdd( aLogErro, { "CUP_TPLOGD", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(CUP->CUP_DELOGD)
		aAdd( aLogErro, { "CUP_DELOGD", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(CUP->CUP_NRLOGD)
		aAdd( aLogErro, { "CUP_NRLOGD", "000632", "C9V", nRecno } ) //Se não houver número a ser informado, preencher com "S/N"
	EndIf
	If Empty(CUP->CUP_CEPLTD)
		aAdd( aLogErro, { "CUP_CEPLTD", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(CUP->CUP_CMUNTD)
		aAdd( aLogErro, { "CUP_CMUNTD", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(CUP->CUP_UFTRBD)
		aAdd( aLogErro, { "CUP_UFTRBD", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
EndIf

//Sessão horContratual
If !Empty(CUP->CUP_QTDHJS) .OR. !Empty(CUP->CUP_TPJORN)  
	If Empty(CUP->CUP_QTDHJS)
		aAdd( aLogErro, { "CUP_QTDHJS", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(CUP->CUP_TPJORN)
		aAdd( aLogErro, { "CUP_TPJORN", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	Else
		If CUP->CUP_TPJORN == '2' .AND. Empty(CUP->CUP_DTPJOR)
			aAdd( aLogErro, { "CUP_TPJORN", "000657", "C9V", nRecno } ) //Este campo deve ser preenchido se tpJornada = 2.
		End
	EndIf
EndIf

//Sessão sucessaoVinc
If !Empty(CUP->CUP_CNPJEA) .OR. !Empty(CUP->CUP_MATANT) .OR. !Empty(CUP->CUP_DTINVI) 
	If Empty(CUP->CUP_CNPJEA)
		aAdd( aLogErro, { "CUP_CNPJEA", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(CUP->CUP_MATANT)
		aAdd( aLogErro, { "CUP_MATANT", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	If Empty(CUP->CUP_DTINVI)
		aAdd( aLogErro, { "CUP_DTINVI", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
EndIf

//Sessão afastamento
If !Empty(CUP->CUP_DTINIA)

	If CUP->CUP_DTINIA >= CUP->CUP_DTADMI
		aAdd( aLogErro, { "CUP_DTINIA", "000656", "C9V", nRecno } ) //Deve ser uma data posterior a data de admissão 
	EndIf
EndIf

//Sessão desligamento
If !Empty(CUP->CUP_DTDESL)
	If CUP->CUP_DTDESL >= CUP->CUP_DTADMI
		aAdd( aLogErro, { "CUP_DTDESL", "000656", "C9V", nRecno } ) //Deve ser uma data posterior a data de admissão 
	EndIf
EndIf

cCodPais := POSICIONE("C08",3, xFilial("C08")+C9V->C9V_CODPAI ,"C08_CODIGO")

If cCodPais == "01058" .AND. Empty(C9V->C9V_CODMUN)
	aAdd( aLogErro, { "C9V_CODMUN", "000627", "C9V", nRecno } ) //O preenchimento do campo é obrigatório se o país do nascimento for igual a Brasil.
EndIf

If !Empty(C9V->C9V_DTEXCN)
	If C9V->C9V_DTVLCN <= C9V->C9V_DTEXCN
		aAdd( aLogErro, { "C9V_DTVLCN", "000628", "C9V", nRecno } ) //A data deve ser posterior a data de expedição.
	EndIf
EndIf

If !Empty(C9V->C9V_DTEXOC)
	If C9V->C9V_DTVLOC <= C9V->C9V_DTEXOC
		aAdd( aLogErro, { "C9V_DTVLOC", "000628", "C9V", nRecno } ) //A data deve ser posterior a data de expedição.
	EndIf
EndIf


If !Empty(C9V->C9V_ESTCIV) .and. !(C9V->C9V_ESTCIV $ ("1|2|3|4|5|"))
	aAdd( aLogErro, { "C9V_ESTCIV", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
EndIf

If !Empty(C9V->C9V_RCCOR) .and. !(C9V->C9V_RCCOR $ ("1|2|3|4|5|6|"))
	aAdd( aLogErro, { "C9V_RCCOR", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
EndIf

If !Empty(C9V->C9V_CATCNH) .And. !(UPPER(Alltrim(C9V->C9V_CATCNH)) $ ("A|B|C|D|E|AB|AC|AD|AE"))
	aAdd( aLogErro, { "C9V_CATCNH", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
EndIf

If !Empty(C9V->C9V_EMAILP)
	If !xVldMail( C9V->C9V_EMAILP )
		aAdd( aLogErro, { "C9V_EMAILP", "000595", "C9V", nRecno } ) //STR0595 - Formato de e-mail inválido
	Endif
Endif

If !Empty(C9V->C9V_EMAILA)
	If !xVldMail( C9V->C9V_EMAILA )
		aAdd( aLogErro, { "C9V_EMAILA", "000595", "C9V", nRecno } ) //STR0595 - Formato de e-mail inválido
	Endif
Endif

//Posiciono na tabela de dependente
C9Y->(DBSetOrder(1))
If C9Y->( MsSeek( xFilial("C9Y") + C9Y->(C9Y_ID + C9Y_VERSAO) ) )
	While !C9Y->(Eof()) .AND. C9Y->(C9Y_ID + C9Y_VERSAO) == C9V->(C9V_ID + C9V_VERSAO)
		IF !Empty(C9Y->C9Y_CPFDEP)
			If!CGC(C9Y->C9Y_CPFDEP,,.F.)
				aAdd( aLogErro, { "C9Y_CPFDEP", "000005", "C9V", nRecno } ) //STR0005 - CPF ou CNPJ inconsistente
			Endif
		Endif	
		C9Y->(dbSkip())
	Enddo
Endif

//Posiciono no vinculo referente ao trabalhador
CUP->(DBSetOrder(1))
If CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )
	
	If CUP->CUP_DTADMI <= C9V->C9V_DTNASC
		aAdd( aLogErro, { "CUP_DTADMI", "000402", "C9V", nRecno } ) // STR0402 - "A data de admissão deve ser posterior à data de nascimento do trabalhador."
	EndIf


	cCatTrab:= Posicione("C87",1,xFilial("C87")+CUP->CUP_CODCAT,"C87_CODIGO")
	nDifData:= CUP->CUP_DTTERM - CUP->CUP_DTADMI

	//REGRA_ADMISSAO_VALIDA_DURACAO_CONTRATO
	IF CUP->CUP_TPCONT == '2' .AND. Alltrim(cCatTrab) == '102' 
		if nDifData > 60 
			aAdd( aLogErro, { "CUP_CODCAT", "000601", "C9V", nRecno } ) //"O Tipo Contrato for igual a '2' e a Categ. Trabalhador igual a '102' a Data Term. do contrato não deve ser superior a 60 dias em relação a Data. Admissão"
		Endif
	Endif		
		 

	If xValRegTab( "C87", CUP->CUP_CODCAT, 1, , @aLogErro, /*Data validacao periodo*/, { "C9V", "CUP_CODCAT", nRecno } )
		If C87->C87_CODIGO == "103"
			nIdade := xFunAge( C9V->C9V_DTNASC )
			If nIdade < 14
				aAdd( aLogErro, { "CUP_CODCAT", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
			ElseIf nIdade > 24
				If Empty( CUP->( CUP_DEFFIS + CUP_DEFVIS + CUP_DEFAUD + CUP_DEFMEN + CUP_DEFINT + CUP_REABIL ) )
					aAdd( aLogErro, { "CUP_CODCAT", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
				EndIf
			EndIf
		EndIf
	EndIf

	xValRegTab( "C8Z", CUP->CUP_CODCBO, 1, , @aLogErro, /*Data validacao periodo*/, { "C9V", "CUP_CODCBO", nRecno } )

	If !Empty(CUP->CUP_DATAB) .and. ( Val( CUP->CUP_DATAB ) < 1 .or. Val( CUP->CUP_DATAB ) > 12 )
		aAdd( aLogErro, { "CUP_DATAB", "000442", "C9V", nRecno } ) //O valor informado não corresponde a um mês válido.
	EndIf

	If !Empty( CUP->CUP_DTTERM ) .and. CUP->CUP_DTTERM <= CUP->CUP_DTADMI
		aAdd( aLogErro, { "CUP_DTTERM", "000441", "C9V", nRecno } ) //A data Término do contrato não pode ser inferior a data de admissão.
	EndIf

	If CUP->CUP_TPREGJ == "1" .and. Empty(CUP->CUP_QTDHJS)
		aAdd( aLogErro, { "CUP_QTDHJS", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
	
	If CUP->CUP_TPREGJ == "1" .and. Empty(CUP->CUP_TPJORN)
		aAdd( aLogErro, { "CUP_TPJORN", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf

	If !Empty(CUP->CUP_TPREGP)
		If !CUP->CUP_TPREGP $ ('1|2|3|')
			aAdd( aLogErro, { "CUP_TPREGP", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		Endif
	Else
		aAdd( aLogErro, { "CUP_TPREGP", "000010", "C9V", nRecno } ) //str0010 - Campo Inconsistente ou Vazio
	EndIf

	If !Empty(CUP->CUP_TPREGT)
		If !CUP->CUP_TPREGP $ ('1|2|')
			aAdd( aLogErro, { "CUP_TPREGT", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		Endif
	Else 
		aAdd( aLogErro, { "CUP_TPREGT", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf

	If Empty(CUP->CUP_ALVJUD)
		nIdade := xFunAge( C9V->C9V_DTNASC )

		If nIdade < 14
			aAdd( aLogErro, { "CUP_ALVJUD", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
		ElseIf ( nIdade >= 14 .and. nIdade < 16 ) .and. C87->C87_CODIGO <> "103"
			aAdd( aLogErro, { "CUP_ALVJUD", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
		EndIf
	Else
		xValRegTab( "C93", CUP->CUP_ALVJUD, 1, , @aLogErro, /*Data validacao periodo*/, { "C9V", "CUP_ALVJUD", nRecno } )
	EndIf

	If CUP->CUP_DTADMI >= CToD("04/10/1988")
		If CUP->CUP_FGTSOP <> "1"
			aAdd( aLogErro, { "CUP_FGTSOP", "000652", "C9V", nRecno } ) //"Para trabalhador admitido a partir de 04/10/1988, o campo deve ser preenchido com (1-Optante)."
		EndIf
	EndIf

	If CUP->CUP_FGTSOP == "1" .and. Empty(CUP->CUP_DTFGTS)
		aAdd( aLogErro, { "CUP_DTFGTS", "000010", "C9V", nRecno } ) //str0010 - Campo Inconsistente ou Vazio
	ElseIf CUP->CUP_DTFGTS < CUP->CUP_DTADMI
		aAdd( aLogErro, { "CUP_DTFGTS", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	ElseIf CUP->CUP_DTADMI > CToD("04/10/1988") .and. CUP->CUP_DTFGTS <> CUP->CUP_DTADMI
		aAdd( aLogErro, { "CUP_DTFGTS", "000010", "C9V", nRecno } ) //Campo Inconsistente ou Vazio
	EndIf


	If CUP->CUP_DTINVI >= CUP->CUP_DTADMI
		aAdd( aLogErro, { "CUP_DTINVI", "000403", "C9V", nRecno } ) //STR0403 - "A data de início do vínculo trabalhista deve ser anterior à data de admissão do trabalhador."
	EndIf
	
	If !Empty(CUP->CUP_INDPRO)
		If !CUP->CUP_INDPRO $ ("1|2|3") 
			aAdd( aLogErro, { "CUP_INDPRO", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		Endif
	EndIf
	
	dbSelectArea("C1E")
	C1E->(dbSetorder(3))
	If C1E->( MsSeek(xFilial("C1E") + FwCodFil()) )
		dbSelectArea("C8P")
		C8P->(dbSetOrder(1))
		If C8P->( MsSeek(xFilial("C8P") + C1E->C1E_NATJUR) )
			cCodNatJu:= C8P->C8P_CODIGO
		Endif
	Endif
	If !Empty(CUP->CUP_TIPPRO)
		If CUP->CUP_TIPPRO $ ("|3|4|5") 
			If !cCodNatJu $ ("1015|1040|1074|1163") 
				aAdd( aLogErro, { "CUP_TIPPRO", "000615", "C9V", nRecno } ) //STR0615 - "Tipos de Provimentos 3,4 e 5 são permitidos apenas para natureza juridica do declarante (Evento S-1000 - {natJurid}) igual a [101-5, 104-0, 107-4, 116-3]"     
			Endif
		ElseIF !CUP->CUP_TIPPRO $ ("1|2|3|4|5") 
			aAdd( aLogErro, { "CUP_TIPPRO", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		Endif
		
		If CUP->CUP_TIPPRO <> "2" .And. Empty(CUP->CUP_CODCGO)   
			aAdd( aLogErro, { "CUP_CODCGO", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
		Endif
		
		If CUP->CUP_TIPPRO == "2".And. Empty(CUP->CUP_CODFUN)
			aAdd( aLogErro, { "CUP_CODFUN", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Endif
		
	EndIf
	
	If Empty(CUP->CUP_CODCAT)
		aAdd( aLogErro, { "CUP_CODCAT", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xValRegTab( "C87", CUP->CUP_CODCAT, 1, , @aLogErro, /*Data validacao periodo*/, { "C9V", "CUP_CODCAT", nRecno } )
	Endif
	
	If CUP->CUP_UNSLFX <> '7'
		If Empty(CUP->CUP_VLSLFX) 
			aAdd( aLogErro, { "CUP_VLSLFX", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
		Endif
		
	Else
		If !Empty(CUP->CUP_VLSLFX) 
			If CUP->CUP_VLSLFX <> 0 
				aAdd( aLogErro, { "CUP_VLSLFX", "000655", "C9V", nRecno } ) //Se Und Sal Fixo for igual a (7), o campo deve ser preenchido com 0.	
			EndIf
		Endif
		If Empty(CUP->CUP_DESSVR)
			aAdd( aLogErro, { "CUP_DESSVR", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
		Endif	
	Endif
	
	If Empty(CUP->CUP_UNSLFX)
		aAdd( aLogErro, { "CUP_UNSLFX", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
	Endif	
		
	If !Empty(CUP->CUP_DTNOME)
		If  dDataNasc > CUP->CUP_DTNOME   
			aAdd( aLogErro, { "CUP_DTNOME", "000616", "C9V", nRecno } ) //STR0616 - "Data de Nomeação deve ser posterior a data de nascimento do trabalhador"       
		Endif
	Endif

	If !Empty(CUP->CUP_DTPOSS) .And. !Empty(CUP->CUP_DTNOME)
		If  CUP->CUP_DTNOME >= CUP->CUP_DTPOSS
			aAdd( aLogErro, { "CUP_DTNOME", "000617", "C9V", nRecno } ) //STR0617 - "Data da Posse do servidor deve ser igual ou posterior a Data de Nomeação do servidor"
		Endif
	Endif
	
	If Empty(CUP->CUP_DTEXER) .and. CUP->CUP_INDPRO $ ("1|2")
		aAdd( aLogErro, { "CUP_DTEXER","000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
	Endif
	If !Empty(CUP->CUP_DTEXER)
		If  CUP->CUP_DTPOSS >= CUP->CUP_DTEXER
			aAdd( aLogErro, { "CUP_DTEXER", "000618", "C9V", nRecno } ) //STR0618 - "Data Entr. Exercício deve ser igual ou superior a Data da Posse"
		Endif
	EndIf
	
	
	If Empty(CUP->CUP_TPCONT)
		aAdd( aLogErro, { "CUP_TPCONT", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Elseif CUP->CUP_TPCONT == '2' .And. CUP->CUP_DTTERM <= CUP->CUP_DTADMI
		aAdd( aLogErro, { "CUP_DTTERM", "000619", "C9V", nRecno } ) //STR0619 - "Para Tipo de Contrato igual a 2 deve existir uma Data Termino posterior a Data de Admissão" 		
	Endif
	
	If !Empty(CUP->CUP_TPLOGD) .OR. !Empty(CUP->CUP_DELOGD) .OR. !Empty(CUP->CUP_NRLOGD) .OR. !Empty(CUP->CUP_COMLGD) .OR. !Empty(CUP->CUP_BAIRTD) .OR. ;
		!Empty(CUP->CUP_CEPLTD) .OR. !Empty(CUP->CUP_CMUNTD) .OR. !Empty(CUP->CUP_UFTRBD) 
		If !Empty(CUP->CUP_TPINSC) .Or. !Empty(CUP->CUP_NRINSC) .OR. !Empty(CUP->CUP_DESLOT) 
			aAdd( aLogErro, { "CUP_TPINSC", "000620", "C9V", nRecno } ) //STR0620 - "Para trabalhador com informações do Local de Trabalho Domestico, não deve ser preenchido os campos refente ao Local de Trabalho (Tp. Inscrição, Nr. Inscrição,Desc. Compl.) " 		
		Endif		
	Else
		If !Empty(CUP->CUP_TPINSC) .And. !Empty(CUP->CUP_NRINSC)
			If !CUP->CUP_TPINSC $ ("1|2|3|4") 
	 			aAdd( aLogErro, { "CUP_TPINSC", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			Endif
		
			If !xValidInsc(CUP->CUP_TPINSC,CUP->CUP_NRINSC)
	 			aAdd( aLogErro, { "CUP_NRINSC", "000621", "C9V", nRecno } ) //STR0621 - Se o Tipo de Inscrição for um 1-CNPJ ou 4-CNO, deve constar na tabela S-1005. Se for um 3-CAEPF, deve constar na tabela S-1020 - Lotações Tributárias.
			Endif
		Endif
			
	Endif	
	

Endif

Return()
//-------------------------------------------------------------------
/*/{Protheus.doc} ValidModel
Funcao de validação do modelo, chamada no final, no momento da gravacao do modelo

@return oView - Objeto da View MVC

@author Leandro Prado
@since 10/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ValidModel( oModel )
Local lRet := .T.
Local lFindCUP := .F.

Local cCpf := oModel:GetValue("MODEL_C9V", "C9V_CPF" )
Local cID := oModel:GetValue("MODEL_C9V", "C9V_ID" )
Local cNomEve := oModel:GetValue("MODEL_C9V", "C9V_NOMEVE" )
Local cMatricula := oModel:GetValue("MODEL_CUP", "CUP_MATRIC" )

Local nOperation := oModel:GetOperation()

Local aArea := Nil

If nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE 
	
	lRet := ExistCpo( "C9V" , Upper(cCpf + '1') , 3 )
	
	If lRet
		aArea := C9V->(GetArea())
		("C9V")->( DbSetOrder( 3 ) )
		("C9V")->( MsSeek( xFilial( 'C9V' ) + cCpf + '1' ) ) 
		("CUP")->(DBSetOrder(1))	
		While ( (("C9V")->(!Eof())) .And. (("C9V")->C9V_CPF == SubStr(cCpf,1,11)) .And. (!(lFindCUP)))
			If cID <> ("C9V")->C9V_ID
				lFindCUP := (("CUP")->( MsSeek( xFilial( "CUP" ) + ("C9V")->C9V_ID + ("C9V")->C9V_VERSAO + cMatricula ) ))
			EndIf
			If !lFindCUP 
				("C9V")->(DBSkip())
			EndIf
		EndDo 
		RestArea(aArea)
		If lFindCUP
			lRet := .F.
			Help( ,,".TAFA256VINC.",,, 5, 0 )
		EndIf
	Else
		lRet := .T. //Se não existe registo o modelo é válido;
	EndIf
EndIf
Return lRet
