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

cMensagem := "Essa rotina está inativa a partir de uma chamada de menu" + Chr(13) + Chr(10) // #"Dicionário Incompatível"
cMensagem += "Por favor atualize o menu do TAF e utilize a nova rotina do Cadastro do Trabalhador"

Aviso( "Rotina indisponível", cMensagem, { "Encerrar" }, 3 ) // #"Encerrar"

Return ( Nil )

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funçao generica MVC com as opcoes de menu

@Return aRotina - Array com as opções do Menu

@author Felipe C. Seolin / Rodrigo Aguilar
@since 09/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAF256XMLVLD(1)"	, "1" } )
Aadd( aFuncao, { "" , "TAF256XMLVLD(2)"	, "2" } )
Aadd( aFuncao, { "" , "xCarrHisAlt" 	, "3" } )
Aadd( aFuncao, { "" , "ExcXmlLote" 		, "5" } )

//Indica se o menu tera todas as opções de cadastro ou apenas a visualização
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0002 Action 'xCarrVisul' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA256" , , aFuncao ) 
EndIf
Return ( Nil )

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

Local oStruC9V 	as object
Local oStruT2E	as object
Local oStruCUP	as object
Local oStruCRQ	as object
Local oStruT3L	as object
Local oModel   	as object

oStruC9V := FwFormStruct( 1, "C9V" )
oStruT2E := FwFormStruct( 1, "T2E" )
oStruCUP := FwFormStruct( 1, "CUP" )
oStruCRQ := FwFormStruct( 1, "CRQ" )
oStruT3L := FwFormStruct( 1, "T3L" )
oModel   := MpFormModel():New( "TAFA256",,,{ |oModel| SaveModel( oModel ) } )

//Indica se o Model devera ser validado quando realizada operações
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC9V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT2E:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCUP:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCRQ:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
	oStruT3L:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
EndIf

//C9V - Informações genéricas do funcionário
oModel:AddFields( "MODEL_C9V", /*cOwner*/, oStruC9V )
oStruC9V:SetProperty( 'C9V_NIS'   , MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_NOME'  , MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_SEXO'  , MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_RCCOR' , MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_GRINST', MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_DTNASC', MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_CODPAI', MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_PAINAC', MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_PAIS'  , MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_APOSEN', MODEL_FIELD_OBRIGAT , .F.  )

//CUP - Cadastro Inicial do Vínculo
oModel:AddFields( "MODEL_CUP", "MODEL_C9V", oStruCUP )

//T2E - Cadastro de Dependentes
oModel:AddGrid ( "MODEL_T2E", "MODEL_C9V", oStruT2E )
oModel:GetModel( "MODEL_T2E" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T2E" ):SetUniqueLine( { "T2E_TPDEP","T2E_NOMDEP","T2E_DTNASC"} )

//CRQ - Informações do horário contratual 
oModel:AddGrid ( "MODEL_CRQ", "MODEL_CUP", oStruCRQ )
oModel:GetModel( "MODEL_CRQ" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CRQ" ):SetUniqueLine( { "CRQ_CODDIA","CRQ_CODHOR" } )

//T3L - Identificação do trabalhador substituído
oModel:AddGrid ( "MODEL_T3L", "MODEL_CUP", oStruT3L )
oModel:GetModel( "MODEL_T3L" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T3L" ):SetUniqueLine( { "T3L_CPF","T3L_MATRIC","T3L_NOMEVE"  } )

/*-----------------------------------------------------------------------------------
Abaixo realiza-se a amarração das tabelas, no caso deste cadastro a tabela 
CUP NÃO é filha da tabela C9V, porém por questões de normalização as informações
foram desmembradas em duas tabelas, o mesmo ocorre para as tabelas T3L e CRQ, que
pelo Layout são filhas da CUP mas no TAF ficam como filhas da tabela C9V.
-------------------------------------------------------------------------------------*/
oModel:SetRelation( "MODEL_T2E",{ { "T2E_FILIAL", "xFilial('T2E')" }, { "T2E_ID", "C9V_ID" }, { "T2E_VERSAO", "C9V_VERSAO" }, { "T2E_NOMEVE", "C9V_NOMEVE" } },T2E->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_CUP",{ { "CUP_FILIAL", "xFilial('CUP')" }, { "CUP_ID", "C9V_ID" }, { "CUP_VERSAO", "C9V_VERSAO" }, { "CUP_NOMEVE", "C9V_NOMEVE" } },CUP->( IndexKey( 4 ) ) )
oModel:SetRelation( "MODEL_CRQ",{ { "CRQ_FILIAL", "xFilial('CRQ')" }, { "CRQ_ID", "C9V_ID" }, { "CRQ_VERSAO", "C9V_VERSAO" }, { "CRQ_NOMEVE", "C9V_NOMEVE" } },CRQ->( IndexKey( 3 ) ) )
oModel:SetRelation( "MODEL_T3L",{ { "T3L_FILIAL", "xFilial('T3L')" }, { "T3L_ID", "C9V_ID" }, { "T3L_VERSAO", "C9V_VERSAO" }, { "T3L_NOMEVE", "C9V_NOMEVE"  } },T3L->( IndexKey( 3 ) ) )

//Define a chave única de gravação das informações
oModel:GetModel("MODEL_C9V"):SetPrimaryKey({ "C9V_CPF", "C9V_MATRIC","C9V_NOMEVE" })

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

Local cCmpFil   as char

Local cGrpVinc  as char
Local cGrpVinc1 as char
Local cGrpVinc2 as char
Local cGrpVinc3 as char
Local cGrpVinc4 as char
Local cGrpVinc5 as char

Local cGrpCelet  as char
Local cGrpCelet1 as char
Local cGrpCelet2 as char
Local cGrpCelet3 as char
Local cGrpCelet4 as char

Local cGrpContr  as char
Local cGrpContr1 as char
Local cGrpContr2 as char
Local cGrpContr3 as char
Local cGrpContr4 as char
Local cGrpContr5 as char
Local cGrpContr6 as char
Local cGrpContr7 as char
Local cGrpContr8 as char

Local cGrpTra1   as char
Local cGrpTra2   as char
Local cGrpTra3   as char
Local cGrpTra4   as char
Local cGrpTra5   as char
Local cGrpTra6   as char
Local cGrpTra7   as char
Local cGrpTra8   as char
Local cGrpTra9   as char 
Local cGrpTra10  as char

Local nI        as numeric

Local aCmpGrp   as array

Local oModel    as object
Local oView     as object

Local oStruT2E  as object
Local oStruCUP  as object
Local oStruCRQ  as object
Local oStruT3L  as object

Local oStruC9Va as object
Local oStruC9Vb as object
Local oStruC9Vc as object
Local oStruC9Vd as object
Local oStruC9Ve as object
Local oStruC9Vf as object
Local oStruCUPa as object
Local oStruCUPb as object
Local oStruCUPc as object
Local oStruCUPd as object
Local lCmpEdit  as logical

nI			:= 0
aCmpGrp		:= {}
lCmpEdit	:= .F.
cCmpFil		:= ""
cGrpVinc	:= ""
cGrpVinc1	:= ""
cGrpVinc2	:= ""
cGrpVinc3	:= ""
cGrpVinc4	:= ""
cGrpVinc5	:= ""

cGrpCelet	:= ""
cGrpCelet1	:= ""
cGrpCelet2	:= ""
cGrpCelet3	:= ""
cGrpCelet4	:= ""

cGrpContr	:= ""
cGrpContr1	:= ""
cGrpContr2	:= ""
cGrpContr3	:= ""
cGrpContr4	:= ""
cGrpContr5	:= ""
cGrpContr6	:= ""
cGrpContr7	:= ""
cGrpContr8	:= ""
cGrpTra1	:= ""
cGrpTra2	:= ""
cGrpTra3	:= ""
cGrpTra4	:= ""
cGrpTra5	:= ""
cGrpTra6	:= ""
cGrpTra7	:= ""
cGrpTra8	:= ""
cGrpTra9	:= "" 
cGrpTra10	:= ""

oModel		:= nil
oView		:= nil
oStruT2E	:= nil
oStruCUP	:= nil
oStruCRQ	:= nil
oStruT3L	:= nil
oStruC9Va	:= nil
oStruC9Vb	:= nil
oStruC9Vc	:= nil
oStruC9Vd	:= nil
oStruC9Ve	:= nil
oStruC9Vf	:= nil
oStruCUPa	:= nil
oStruCUPb	:= nil
oStruCUPc	:= nil
oStruCUPd	:= nil

oModel    := FWLoadModel( "TAFA256" )
oView     := FWFormView():New()

oStruT2E  := FWFormStruct( 2, "T2E" )
oStruCUP  := FWFormStruct( 2, "CUP" )
oStruCRQ  := FWFormStruct( 2, "CRQ" )
oStruT3L  := FWFormStruct( 2, "T3L" )

//Seto o Model que sera utilizado no processamento
oView:SetModel( oModel )

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador
-------------------------------------------------------------------------------------*/
cGrpTra1  := "C9V_ID|C9V_VERSAO|C9V_VERANT|C9V_PROTPN|C9V_EVENTO|C9V_ATIVO|C9V_CPF|C9V_NIS|C9V_NOME|C9V_NOMSOC|C9V_SEXO|C9V_RCCOR|C9V_ESTCIV|C9V_GRINST|C9V_DGRINS|"
cGrpTra2  := "C9V_DTNASC|C9V_CODPAI|C9V_DCODPA|C9V_CODUF|C9V_DCODUF|C9V_CODMUN|C9V_DCODMU|C9V_PAINAC|C9V_DPAINA|C9V_NOMMAE|C9V_NOMPAI|"
cGrpTra3  := "C9V_NRCTPS|C9V_SERCTP|C9V_UFCTPS|C9V_DUFCTP|"
cGrpTra4  := "C9V_NRRIC|C9V_OREMRI|C9V_DTEXRI|"
cGrpTra5  := "C9V_NRRG|C9V_OREMRG|C9V_DTEMRG|"
cGrpTra6  := "C9V_NRRNE|C9V_OREMRN|C9V_DTEMRN|"
cGrpTra7  := "C9V_NUMOC|C9V_OREMOC|C9V_DTEXOC|C9V_DTVLOC|"
cGrpTra8  := "C9V_NRCNH|C9V_DTEXCN|C9V_UFCNH|C9V_DUFCN|C9V_DTVLCN|C9V_DTPCNH|C9V_CATCNH|"
cGrpTra9  := "C9V_PAIS|C9V_DPAIS|C9V_UF|C9V_DUF|C9V_MUN|C9V_DMUN|C9V_NOMCID|C9V_TPLOGR|C9V_DTPLOG|C9V_LOGRAD|C9V_NRLOG|C9V_COMLOG|C9V_BAIRRO|C9V_CEP|"
cGrpTra10 := "C9V_APOSEN|"

cCmpFil   := cGrpTra1 + cGrpTra2 + cGrpTra3 + cGrpTra4 + cGrpTra5 + cGrpTra6 + cGrpTra7 + cGrpTra8 + cGrpTra9 + cGrpTra10
oStruC9Va := FwFormStruct( 2, "C9V",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes do Trabalhador

cCmpFil   := "C9V_DTCHEG|C9V_CCTRAE|C9V_DCONTE|C9V_CASBRA|C9V_FILBRA|"
oStruC9Vb := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes de Trabalhador Estrangeiro

cCmpFil   := "C9V_DEFINT|C9V_DEFFIS|C9V_DEFMOT|C9V_DEFVIS|C9V_DEFAUD|C9V_REABIL|C9V_INFCOT|C9V_DEFMEN|C9V_OBSDEF|"
oStruC9Vc := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes de Deficiencias

cCmpFil   := "C9V_DDDFPR|C9V_FONPRC|C9V_DDDFAL|C9V_FONALT|C9V_EMAILP|C9V_EMAILA|"
oStruC9Vd := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informações de Contato

cCmpFil   := "C9V_PROTUL|"
oStruC9Ve := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Protocolo de Transmissão

/*-----------------------------------------------------------------------------------
							Estrutura da View do Vínculo
-------------------------------------------------------------------------------------*/
cGrpVinc  := "C9V_MATRIC|"
oStruC9Vf := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cGrpVinc } ) //Campo Matrícula do Trabalhador

cGrpVinc2 := "CUP_TPREGT|CUP_TPREGP|"
cGrpVinc3 := "CUP_CNPJEA|CUP_MATANT|CUP_DTINVI|CUP_OBSVIN|"
cGrpVinc4 := "CUP_DTINIA|CUP_MOTVAF|CUP_DMOTVA|
cGrpVinc5 := "CUP_DTDESL|

cGrpVinc1 += cGrpVinc2 + cGrpVinc3 + cGrpVinc4 + cGrpVinc5
oStruCUPa := FwFormStruct( 2, "CUP",{|x| AllTrim( x ) + "|" $ cGrpVinc1 } ) //Campos do folder Informações de Vínculo

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador Celetista
-------------------------------------------------------------------------------------*/
cGrpCelet1 := "CUP_DTADMI|CUP_TPADMI|CUP_INDADM|CUP_TPREGJ|CUP_NATATV|CUP_DATAB|CUP_CNPJCP|"
cGrpCelet2 := "CUP_FGTSOP|CUP_DTFGTS|"
cGrpCelet3 := "CUP_MOTCON|CUP_TPINST|CUP_NRINST|CUP_JUSHIP|CUP_TPINCL|CUP_TPINTT|CUP_NRINTT|"
cGrpCelet4 := "CUP_TPINAP|CUP_NRINAP|"

cGrpCelet += cGrpCelet1 + cGrpCelet2 + cGrpCelet3 + cGrpCelet4
oStruCUPb := FwFormStruct( 2, "CUP",{|x| AllTrim( x ) + "|" $ cGrpCelet } ) //Campos do folder Trabalhador Celetista

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador Estatutário
-------------------------------------------------------------------------------------*/
cCmpFil   := "CUP_INDPRO|CUP_TIPPRO|CUP_DTNOME|CUP_DTPOSS|CUP_DTEXER|CUP_TPLASM|CUP_NPROJE|CUP_DNPRJE|"
oStruCUPc := FwFormStruct( 2, "CUP",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Trabalhador Estatutário

/*-----------------------------------------------------------------------------------
							Estrutura da View do Contrato de Trabalho
-------------------------------------------------------------------------------------*/
cGrpContr1 := "CUP_CODCGO|CUP_DCODCG|CUP_CODFUN|CUP_DCODFU|CUP_CODCAT|CUP_DCODCA|CUP_CODCAR|CUP_DESCAR|CUP_DTINGC|"
cGrpContr2 := "CUP_VLSLFX|CUP_UNSLFX|CUP_DESSVR|"
cGrpContr3 := "CUP_TPCONT|CUP_DTTERM|"
cGrpContr4 := "CUP_TPINSC|CUP_NRINSC|CUP_DESLOT|"
cGrpContr5 := "CUP_TPLOGD|CUP_DSCTPL|CUP_DELOGD|CUP_NRLOGD|CUP_COMLGD|CUP_BAIRTD|CUP_CEPLTD|CUP_CMUNTD|CUP_DSCMTD|CUP_UFTRBD|CUP_DUFTRD|"
cGrpContr6 := "CUP_QTDHJS|CUP_TPJORN|CUP_DTPJOR|CUP_TMPARC|"
cGrpContr7 := "CUP_CNPJSD|"
cGrpContr8 := "CUP_ALVJUD|CUP_DALVJU|"

cGrpContr += cGrpContr1 + cGrpContr2 + cGrpContr3 + cGrpContr4 + cGrpContr5 + cGrpContr6 + cGrpContr7 + cGrpContr8
oStruCUPd := FwFormStruct( 2, "CUP",{|x| AllTrim( x ) + "|" $ cGrpContr } ) //Campos do folder Contrato de Trabalho

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
oStruC9Va:AddGroup( "GRP_TRABALHADOR_01", STR0006, "", 1 ) //Dados do Trabalhador
oStruC9Va:AddGroup( "GRP_TRABALHADOR_02", STR0007, "", 1 ) //Informações de Nascimento
oStruC9Va:AddGroup( "GRP_TRABALHADOR_03", STR0008, "", 1 ) //Informações da Carteira de Trabalho
oStruC9Va:AddGroup( "GRP_TRABALHADOR_04", STR0051, "", 1 ) //Informações do Registro de Identificação Civil
oStruC9Va:AddGroup( "GRP_TRABALHADOR_05", STR0052, "", 1 ) //Informações do Registro Geral (RG)
oStruC9Va:AddGroup( "GRP_TRABALHADOR_06", STR0053, "", 1 ) //Informações do Registro Nacional de Estrangeiro
oStruC9Va:AddGroup( "GRP_TRABALHADOR_07", STR0054, "", 1 ) //Informações do número de registro em Órgão de Classe (OC)
oStruC9Va:AddGroup( "GRP_TRABALHADOR_08", STR0055, "", 1 ) //Informações da Carteira Nacional de Habilitação (CNH)
oStruC9Va:AddGroup( "GRP_TRABALHADOR_09", STR0009, "", 1 ) //Endereço
oStruC9Va:AddGroup( "GRP_TRABALHADOR_10", STR0038, "", 1 ) //Informações sobre Aposentadoria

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

aCmpGrp := StrToKArr(cGrpTra7,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_07")
Next nI

aCmpGrp := StrToKArr(cGrpTra8,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_08")
Next nI

aCmpGrp := StrToKArr(cGrpTra9,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_09")
Next nI

aCmpGrp := StrToKArr(cGrpTra10,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Va:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_10")
Next nI


/*-----------------------------------------------------------------------------------
							Grupo de campos do Vínculo
-------------------------------------------------------------------------------------*/
oStruC9Vf:AddGroup("GRP_VINCULO_01",STR0029,"",1)//Dados do Vínculo 
oStruCUPa:AddGroup("GRP_VINCULO_01",""     ,"",1)//Dados do Vínculo 
oStruCUPa:AddGroup("GRP_VINCULO_02",STR0030,"",1)//Informações da Sucessão de vínculo trabalhista 
oStruCUPa:AddGroup("GRP_VINCULO_03",STR0041,"",1)//Informações do Afastamento do Trabalhador
oStruCUPa:AddGroup("GRP_VINCULO_04",STR0042,"",1)//Informações do Desligamento do Trabalhador

aCmpGrp := StrToKArr(cGrpVinc,"|")
For nI := 1 to Len(aCmpGrp)
	oStruC9Vf:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_01")
Next nI

aCmpGrp := StrToKArr(cGrpVinc2,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_01")
Next nI

aCmpGrp := StrToKArr(cGrpVinc3,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_02")
Next nI

aCmpGrp := StrToKArr(cGrpVinc4,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_03")
Next nI

aCmpGrp := StrToKArr(cGrpVinc5,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_04")
Next nI

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador Celetista
-------------------------------------------------------------------------------------*/
oStruCUPb:AddGroup("GRP_CELETISTA_01",STR0050,"",1) //Informações de Trabalhador Celetista
oStruCUPb:AddGroup("GRP_CELETISTA_02",STR0040,"",1) //Informações do FGTS
oStruCUPb:AddGroup("GRP_CELETISTA_03",STR0037,"",1) //Dados sobre Trabalho Temporário
oStruCUPb:AddGroup("GRP_CELETISTA_04",STR0064,"",1) //"Identificação do Contratante de Aprendiz"

aCmpGrp := StrToKArr(cGrpCelet1,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPb:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CELETISTA_01")
Next nI

aCmpGrp := StrToKArr(cGrpCelet2,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPb:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CELETISTA_02")
Next nI

aCmpGrp := StrToKArr(cGrpCelet3,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPb:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CELETISTA_03")
Next nI

aCmpGrp := StrToKArr(cGrpCelet4,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPb:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CELETISTA_04")
Next nI
/*-----------------------------------------------------------------------------------
							Grupo de campos do Contrato do Trabalhador
-------------------------------------------------------------------------------------*/
oStruCUPd:AddGroup("GRP_CONTRATO_01",STR0033,"",1) //Informações do Contrato de Trabalho
oStruCUPd:AddGroup("GRP_CONTRATO_02",STR0035,"",1) //Informações de Remuneração
oStruCUPd:AddGroup("GRP_CONTRATO_03",STR0034,"",1) //Duração do Contrato de Trabalho
oStruCUPd:AddGroup("GRP_CONTRATO_04",STR0036,"",1) //Informações do local de Trabalho
oStruCUPd:AddGroup("GRP_CONTRATO_05",STR0039,"",1) //Local Trabalhador Doméstico
oStruCUPd:AddGroup("GRP_CONTRATO_06",STR0046,"",1) //Informações do Horário Contratual
oStruCUPd:AddGroup("GRP_CONTRATO_07",STR0047,"",1) //Filiação Sindical do Trabalhador
oStruCUPd:AddGroup("GRP_CONTRATO_08",STR0048,"",1) //Informações do Alvará Judicial

aCmpGrp := StrToKArr(cGrpContr1,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPd:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CONTRATO_01")
Next nI

aCmpGrp := StrToKArr(cGrpContr2,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPd:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CONTRATO_02")
Next nI

aCmpGrp := StrToKArr(cGrpContr3,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPd:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CONTRATO_03")
Next nI

aCmpGrp := StrToKArr(cGrpContr4,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPd:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CONTRATO_04")
Next nI

aCmpGrp := StrToKArr(cGrpContr5,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPd:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CONTRATO_05")
Next nI

aCmpGrp := StrToKArr(cGrpContr6,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPd:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CONTRATO_06")
Next nI

aCmpGrp := StrToKArr(cGrpContr7,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPd:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CONTRATO_07")
Next nI

aCmpGrp := StrToKArr(cGrpContr8,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPd:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CONTRATO_08")
Next nI

/*====================================================================================
                            Validação dos Campos editáveis:
Em caso de retificação eu permito editar, apenas os campos que NÃO estão nos eventos 
de alteração (S2205 ou S2206)
======================================================================================*/
if Type( "INCLUI" ) <> "U"
	lCmpEdit := IIF(INCLUI .OR. (ALTERA .AND. C9V->C9V_STATUS <> '4'),.T.,.F.)
endif

oStruC9Va:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
oStruC9Vb:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
oStruC9Vc:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
oStruC9Vd:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
oStruC9Ve:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
oStruC9Vf:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
oStruCUPa:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
oStruCUPb:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
oStruCUPc:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
oStruCUPd:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)

oStruT2E:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
oStruCUP:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
oStruCRQ:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
oStruT3L:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)

//Tratamento feito para que durante a retificação do evento, seja possível editar apenas os campos que não existirem nos eventos de alteração.
oStruC9Va:SetProperty( "C9V_DTNASC", MVC_VIEW_CANCHANGE , .T. )
oStruC9Va:SetProperty( "C9V_CODMUN", MVC_VIEW_CANCHANGE , .T. )
oStruC9Va:SetProperty( "C9V_CODUF" , MVC_VIEW_CANCHANGE , .T. )
oStruC9Va:SetProperty( "C9V_CODPAI", MVC_VIEW_CANCHANGE , .T. )
oStruC9Va:SetProperty( "C9V_PAINAC", MVC_VIEW_CANCHANGE , .T. )
oStruC9Va:SetProperty( "C9V_NOMMAE", MVC_VIEW_CANCHANGE , .T. )
oStruC9Va:SetProperty( "C9V_NOMPAI", MVC_VIEW_CANCHANGE , .T. )
//oStruC9V:SetProperty( "C9V_PRIEMP", MVC_VIEW_CANCHANGE , .T. ) 

oStruCUPb:SetProperty( "CUP_DTADMI", MVC_VIEW_CANCHANGE , .T. ) 
oStruCUPb:SetProperty( "CUP_INDADM", MVC_VIEW_CANCHANGE , .T. ) 
oStruCUPb:SetProperty( "CUP_TPADMI", MVC_VIEW_CANCHANGE , .T. ) 
oStruCUPb:SetProperty( "CUP_FGTSOP", MVC_VIEW_CANCHANGE , .T. ) 
oStruCUPb:SetProperty( "CUP_DTFGTS", MVC_VIEW_CANCHANGE , .T. )
oStruCUPb:SetProperty( "CUP_MOTCON", MVC_VIEW_CANCHANGE , .T. )
oStruCUPb:SetProperty( "CUP_JUSHIP", MVC_VIEW_CANCHANGE , .T. )
oStruCUPb:SetProperty( "CUP_TPINCL", MVC_VIEW_CANCHANGE , .T. )
oStruCUPc:SetProperty( "CUP_TPLASM", MVC_VIEW_CANCHANGE , .T. )
oStruCUPc:SetProperty( "CUP_NPROJE", MVC_VIEW_CANCHANGE , .T. )

/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_C9Va", oStruC9Va, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vb", oStruC9Vb, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vc", oStruC9Vc, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vd", oStruC9Vd, "MODEL_C9V" )
oView:AddField( "VIEW_C9Ve", oStruC9Ve, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vf", oStruC9Vf, "MODEL_C9V" )
oView:AddField( "VIEW_CUPa", oStruCUPa, "MODEL_CUP" )
oView:AddField( "VIEW_CUPb", oStruCUPb, "MODEL_CUP" )
oView:AddField( "VIEW_CUPc", oStruCUPc, "MODEL_CUP" )
oView:AddField( "VIEW_CUPd", oStruCUPd, "MODEL_CUP" )

oView:AddGrid( "VIEW_T2E", oStruT2E, "MODEL_T2E" )
oView:AddIncrementField( "VIEW_T2E", "T2E_IDDEP" )

oView:AddGrid( "VIEW_CRQ", oStruCRQ, "MODEL_CRQ" )
oView:EnableTitleView("VIEW_CRQ",STR0049) //"Informações Diárias do Horário Contratual."

oView:AddGrid( "VIEW_T3L", oStruT3L, "MODEL_T3L" )
oView:EnableTitleView("VIEW_T3L",STR0045) //"Identificação do Trabalhador Substituído."

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox("PAINEL_PRINCIPAL",100)
oView:CreateFolder("FOLDER_PRINCIPAL","PAINEL_PRINCIPAL")

//////////////////////////////////////////////////////////////////////////////////

oView:AddSheet("FOLDER_PRINCIPAL","ABA01",STR0012) //Trabalhador

oView:AddSheet("FOLDER_PRINCIPAL","ABA02",STR0017) //Vínculo 	
	
oView:AddSheet("FOLDER_PRINCIPAL","ABA03",STR0043) //"Protocolo de Transmissão" 
oView:CreateHorizontalBox("C9Ve",100,,,"FOLDER_PRINCIPAL","ABA03")

//////////////////////////////////////////////////////////////////////////////////

oView:CreateHorizontalBox("PAINEL_TRABALHADOR",100,,,"FOLDER_PRINCIPAL","ABA01")
oView:CreateFolder("TRABALHADOR","PAINEL_TRABALHADOR")

oView:AddSheet("TRABALHADOR","ABA01",STR0013) //Informações do Trabalhador
oView:CreateHorizontalBox("C9Va",100,,,"TRABALHADOR","ABA01")

oView:AddSheet("TRABALHADOR","ABA02",STR0014) //Informações de Trabalhador Estrangeiro
oView:CreateHorizontalBox("C9Vb",100,,,"TRABALHADOR","ABA02")

oView:AddSheet("TRABALHADOR","ABA03",STR0015) //Informações Deficiência
oView:CreateHorizontalBox("C9Vc",100,,,"TRABALHADOR","ABA03")

oView:AddSheet("TRABALHADOR","ABA04",STR0016) //Dependentes
oView:CreateHorizontalBox("T2E" ,100,,,"TRABALHADOR","ABA04")

oView:AddSheet("TRABALHADOR","ABA05",STR0010) //Informações de Contato
oView:CreateHorizontalBox("C9Vd",100,,,"TRABALHADOR","ABA05")

//////////////////////////////////////////////////////////////////////////////////
	
oView:CreateHorizontalBox("PAINEL_VINCULO",100,,,"FOLDER_PRINCIPAL","ABA02")
oView:CreateFolder("VINCULO","PAINEL_VINCULO")
	
oView:AddSheet("VINCULO","ABA01",STR0018)//Informações do Vínculo 
oView:CreateHorizontalBox("C9Vf",15,,,"VINCULO","ABA01")
oView:CreateHorizontalBox("CUPa",85,,,"VINCULO","ABA01")

oView:AddSheet("VINCULO","ABA02",STR0056)//Trabalhador Celetista 		
oView:CreateHorizontalBox("CUPb",70,,,"VINCULO","ABA02")
oView:CreateHorizontalBox("T3L" ,30,,,"VINCULO","ABA02")

//////////////////////////////////////////////////////////////////////////////////

oView:AddSheet("VINCULO","ABA03",STR0057)//Trabalhador Estatutário
oView:CreateHorizontalBox("CUPc",35,,,"VINCULO","ABA03")

//////////////////////////////////////////////////////////////////////////////////

oView:AddSheet("VINCULO","ABA04",STR0058)//Contrato de Trabalho		
oView:CreateHorizontalBox("CUPd",75,,,"VINCULO","ABA04")
oView:CreateHorizontalBox("CRQ" ,25,,,"VINCULO","ABA04")

/*-----------------------------------------------------------------------------------
							Amarração para exibição das informações
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_C9Va", "C9Va" )
oView:SetOwnerView( "VIEW_C9Vb", "C9Vb" )
oView:SetOwnerView( "VIEW_C9Vc", "C9Vc" )
oView:SetOwnerView( "VIEW_C9Vd", "C9Vd" )
oView:SetOwnerView( "VIEW_C9Ve", "C9Ve" )
oView:SetOwnerView( "VIEW_C9Vf", "C9Vf" )
oView:SetOwnerView( "VIEW_CUPa", "CUPa" )
oView:SetOwnerView( "VIEW_CUPb", "CUPb" )
oView:SetOwnerView( "VIEW_CUPc", "CUPc" )
oView:SetOwnerView( "VIEW_CUPd", "CUPd" )
oView:SetOwnerView( "VIEW_T2E", "T2E" )
oView:SetOwnerView( "VIEW_CRQ", "CRQ" )
oView:SetOwnerView( "VIEW_T3L", "T3L" )

//Tratamento para que alguns campos de controle interno não sejam exibidos na tela
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

oStruT3L:RemoveField("T3L_NOMEVE")
oStruCRQ:RemoveField("CRQ_NOMEVE")
oStruT2E:RemoveField("T2E_NOMEVE")
If !lMenuDif
	xFunRmFStr(@oStruC9Va,"C9V")
	xFunRmFStr(@oStruT3L,"T3L")
	xFunRmFStr(@oStruCRQ,"CRQ")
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

Local cChvRegAnt as char
Local aGrava     as array
Local aGravaCUP  as array
Local aGravaT2E  as array
Local aGravaCRQ  as array
Local aGravaT3L  as array

Local oModelC9V  as object
Local oModelT2E  as object
Local oModelCUP  as object
Local oModelCRQ  as object
Local oModelT3L  as object

Local lRetorno	as logical

Local nOperation as numeric 

cChvRegAnt := ""
aGrava     := {}
aGravaCUP  := {}
aGravaT2E  := {}
aGravaCRQ  := {}
aGravaT3L  := {}

oModelC9V  := oModel:GetModel( "MODEL_C9V" )
oModelT2E  := oModel:GetModel( "MODEL_T2E" )
oModelCUP  := oModel:GetModel( "MODEL_CUP" )
oModelCRQ  := oModel:GetModel( "MODEL_CRQ" )
oModelT3L  := oModel:GetModel( "MODEL_T3L" )
lRetorno   := .T.
nOperation := oModel:GetOperation()
 
Begin Transaction

	//Inclusao Manual do Evento
	If nOperation == MODEL_OPERATION_INSERT	
		dbSelectArea("C9V")
		dbSetOrder(11)
		If !msSeek(xFilial("C9V") + oModelC9V:GetValue("C9V_MATRIC"))
			
			oModel:LoadValue( "MODEL_C9V", "C9V_VERSAO", xFunGetVer() )
			oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2100" )
			FwFormCommit( oModel )
			
			//=======================================================================================================================
			//Desativo o objeto e carrego novemnte o modelo com as informações para que seja possivel inserir uma nova linha para o ||
			//registro ORIGI (Consolidado das informações do trabalhador)											                      ||
			//Obs. Esse registro irá conter as informações consolidadas dos dados do trabalhador e será atualizado automáticamente  ||
			//pelo JOB de transmissão dos eventos, após o retorno de aceite do fisco.														 || 
			//=======================================================================================================================	
			/*TAF256Carr( oModel, oModelC9V, oModelCUP, oModelT2E, oModelCRQ, oModelT3L, @aGrava, @aGravaCUP, @aGravaT2E, @aGravaCRQ, @aGravaT3L )
			TAF256Comm( oModel, oModelC9V, oModelCUP, oModelT2E, oModelCRQ, oModelT3L, aGrava, aGravaCUP, aGravaT2E, aGravaCRQ, aGravaT3L, .T. )
			oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "ORIGI" )
			oModel:LoadValue( "MODEL_C9V", "C9V_DESEVE", "1" )
			FwFormCommit( oModel )*/ //Retirado, pois de acordo com a nova regra do cadastro do trabalhador, não será mais gerado o registro ORIGI
		Else
			oModel:SetErrorMessage(, , , , ,STR0063, , , )//"Número de Matricula Inválido! Não é Possível inserir a mesma matrícula para mais de um trabalhador."
			lRetorno:= .F.
		Endif
	//Alteração Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE 
		
		If cStaEvC9V == "4" 
		
			//Armazeno as informações correntes do cadastro( Depois da alteração do Usuário )
			TAF256Carr( oModel, oModelC9V, oModelCUP, oModelT2E, oModelCRQ, oModelT3L, @aGrava, @aGravaCUP, @aGravaT2E, @aGravaCRQ, @aGravaT3L )	
			
			/*---------------------------------------------------------- 
			Seto o campo como Inativo e gravo a versao do novo registro
			no registro anterior                                       
			-----------------------------------------------------------*/                        
			FAltRegAnt( "C9V", "2" )
				
			//Carrego o modelo com as informações gravadas nos ARRAYs alimentados na função TAF278CARR 
			TAF256Comm( oModel, oModelC9V, oModelCUP, oModelT2E, oModelCRQ, oModelT3L, aGrava, aGravaCUP, aGravaT2E, aGravaCRQ, aGravaT3L )
			oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2100" )	
			FwFormCommit( oModel )
			TAFAltStat( 'C9V', " " )
				
		ElseIf	cStaEvC9V == "2"                                                                 
			TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
			lRetorno:= .F.
		ElseIf cStaEvC9V == "6"                                                                                                                                                                                                                                                                                                                               
			TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
			lRetorno:= .F.
		Elseif cStaEvC9V == "7"
			TAFMsgVldOp(oModel,"7") //"Registro não pode ser alterado, pois o evento já se encontra na base do RET"  
			lRetorno:= .F.
		Else
			//Altero o Status do registro do Evento S2100 e confirmo a alteração.
			TAFAltStat( 'C9V', " " )
			FwFormCommit( oModel )
		Endif	
	//Exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_DELETE	  
		cChvRegAnt := C9V->(C9V_ID + C9V_VERANT) + "S2100"              
		If !Empty( cChvRegAnt ) 
			TAFAltStat( 'C9V', " " )
			FwFormCommit( oModel )				
			If nOperation == MODEL_OPERATION_DELETE
				If C9V->C9V_EVENTO == "A" .Or. C9V->C9V_EVENTO == "E"
					TAFRastro( 'C9V', 1, cChvRegAnt, .T. )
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
/*/{Protheus.doc} TAF256Carr
Função que armazena nos arrays as informações correntes do cadastro

@Param 

oModelC9V	- Model da tabela C9V
oModelT3L	- Model da tabela T3L
oModelT2E	- Model da tabela T2E
oModelCUP	- Model da tabela CUP
oModelCRQ	- Model da tabela CRQ
aGrava		- Array que armazena as informações da tabela C9V
aGravaT3L	- Array que armazena as informações da tabela T3L
aGravaT2E	- Array que armazena as informações da tabela T2E
aGravaCUP	- Array que armazena as informações da tabela CUP
aGravaCRQ	- Array que armazena as informações da tabela CRQ

@Return .T.

@Author Paulo Sérgio V.B. Santana
@Since 29/03/2016
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF256Carr( oModel, oModelC9V, oModelCUP, oModelT2E, oModelCRQ, oModelT3L, aGrava, aGravaCUP, aGravaT2E, aGravaCRQ, aGravaT3L )
		
Local nI as numeric

nI := 0

//******************
//Dados do Trabalhor
//******************                         
For nI := 1 to Len( oModelC9V:aDataModel[ 1 ] )
	Aadd( aGrava, { oModelC9V:aDataModel[ 1, nI, 1 ], oModelC9V:aDataModel[ 1, nI, 2 ] } )
Next nI
//------------------
				
//*******
//Vinculo
//*******
For nI := 1 to Len( oModelCUP:aDataModel[ 1 ] )
	Aadd( aGravaCUP, { oModelCUP:aDataModel[ 1, nI, 1 ], oModelCUP:aDataModel[ 1, nI, 2 ] } )
Next nI
//-------
				
//*******************************
//Dependente
//*******************************															
For nI := 1 to oModel:GetModel( "MODEL_T2E" ):Length()
	oModel:GetModel( "MODEL_T2E" ):GoLine(nI)
		If !oModel:GetModel( 'MODEL_T2E' ):IsEmpty()
			If !oModel:GetModel( "MODEL_T2E" ):IsDeleted()
				aAdd(aGravaT2E,{oModelT2E:GetValue("T2E_IDDEP"),;
	                oModelT2E:GetValue("T2E_TPDEP") ,;
	                oModelT2E:GetValue("T2E_NOMDEP"),;
	                oModelT2E:GetValue("T2E_DTNASC"),;
	                oModelT2E:GetValue("T2E_CPFDEP"),;
	                oModelT2E:GetValue("T2E_DEPIRF"),;
	                oModelT2E:GetValue("T2E_DEPSFA"),;
	                oModelT2E:GetValue("T2E_DPPLPS"),;
	                oModelT2E:GetValue("T2E_INCTRB")})
			EndIf
		EndIf
Next nI
//-----------
				
//*****************
//Horario Contratual
//*****************
For nI := 1 to oModel:GetModel( "MODEL_CRQ" ):Length()
	oModel:GetModel( "MODEL_CRQ" ):GoLine(nI)
	If !oModel:GetModel( "MODEL_CRQ" ):IsDeleted()
		aAdd(aGravaCRQ,{oModelCRQ:GetValue("CRQ_CODDIA"),;
            oModelCRQ:GetValue("CRQ_CODHOR")})
	EndIf
Next nI					
//-----------------
				
//***********************
//Trabalhador Substituido
//***********************
For nI := 1 to oModel:GetModel( "MODEL_T3L" ):Length()
	oModel:GetModel( "MODEL_T3L" ):GoLine(nI)
	If !oModel:GetModel( "MODEL_T3L" ):IsDeleted()
		aAdd(aGravaT3L,{oModelT3L:GetValue("T3L_CPF"),;
       oModelT3L:GetValue("T3L_MATRIC")})
	EndIf
Next nI					
//----------------------				
                        
Return ( Nil )


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF256Comm
Função que realiza a gravação das informações

@Param 

oModel    - Model que esta sendo editado
oModelC9V - Model da tabela C9V
oModelT3T - Model da tabela T3T
aGrava    - Array que armazena as informações da tabela C9V
aGravaT3T - Array que armazena as informações da tabela T3T
lFisrOpe  - Indica se a operação que esta sendo realizada se refere a uma inclusão, neste caso os campos
			 de controle de rastro não devem ser gravados 

@Return .T.

@Author Paulo Sérgio V.B. Santana
@Since 29/01/2016
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF256Comm( oModel, oModelC9V, oModelCUP, oModelT2E, oModelCRQ, oModelT3L, aGrava, aGravaCUP, aGravaT2E, aGravaCRQ, aGravaT3L )

Local cVersao    	as char
Local cVerAnt    	as char
Local cProtocolo 	as char
Local cEvento    	as char

Local nI 		 	as numeric	

cVersao		:= ""
cVerAnt		:= ""
cProtocolo		:= ""
cEvento		:= ""	
nI 			:= 0

nI 				:= 0

/*----------------------------------------------------------
Apos deixar o registro corrente como inativo eu seto a 
operação de inclusão para o novo registro
-----------------------------------------------------------*/
oModel:DeActivate()
oModel:SetOperation( 3 )
oModel:Activate()
	
/*----------------------------------------------------------
Neste momento eu realizo a gravação de um novo registro idêntico
ao original, apenas com as alterações nos campos modificados
pelo usuário no cadastro
-----------------------------------------------------------*/			

//******************
//Dados do Trabalhor
//******************         		
For nI := 1 to Len( aGrava )
	oModel:LoadValue( "MODEL_C9V", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
Next nI

//*******
//Vinculo
//*******
For nI := 1 to Len( aGravaCUP )
	oModel:LoadValue( "MODEL_CUP", aGravaCUP[ nI, 1 ], aGravaCUP[ nI, 2 ] )
Next nI
						
//***********
//Dependentes
//***********
For nI := 1 to Len( aGravaT2E )
	If nI > 1
		oModel:GetModel( "MODEL_T2E" ):AddLine()
	EndIf
	oModel:LoadValue( "MODEL_T2E", "T2E_IDDEP" , aGravaT2E[nI][1] )
	oModel:LoadValue( "MODEL_T2E", "T2E_TPDEP" , aGravaT2E[nI][2] )
	oModel:LoadValue( "MODEL_T2E", "T2E_NOMDEP", aGravaT2E[nI][3] )
	oModel:LoadValue( "MODEL_T2E", "T2E_DTNASC", aGravaT2E[nI][4] )
	oModel:LoadValue( "MODEL_T2E", "T2E_CPFDEP", aGravaT2E[nI][5] )
	oModel:LoadValue( "MODEL_T2E", "T2E_DEPIRF", aGravaT2E[nI][6] )
	oModel:LoadValue( "MODEL_T2E", "T2E_DEPSFA", aGravaT2E[nI][7] )
	oModel:LoadValue( "MODEL_T2E", "T2E_DPPLPS", aGravaT2E[nI][8] )
	oModel:LoadValue( "MODEL_T2E", "T2E_INCTRB", aGravaT2E[nI][9] )
Next nI
		            
//*****************
//Horario Contratual
//***************** 
For nI := 1 to Len( aGravaCRQ )
	If nI > 1
		oModel:GetModel( "MODEL_CRQ" ):AddLine()
	EndIf
	oModel:LoadValue( "MODEL_CRQ", "CRQ_CODDIA" , aGravaCRQ[nI][1] )
	oModel:LoadValue( "MODEL_CRQ", "CRQ_CODHOR" , aGravaCRQ[nI][2] )
Next nI				
//-----------------		   
		            
//***********************
//Trabalhador Substituido
//***********************
For nI := 1 to Len( aGravaT3L )
	If nI > 1
		oModel:GetModel( "MODEL_T3L" ):AddLine()
	EndIf
	oModel:LoadValue( "MODEL_T3L", "T3L_CPF" , aGravaT3L[nI][1] )
	oModel:LoadValue( "MODEL_T3L", "T3L_MATRIC" , aGravaT3L[nI][2] )
Next nI					
//----------------------

cVersao	   := xFunGetVer()
cVerAnt    := C9V->C9V_VERSAO
cProtocolo := C9V->C9V_PROTUL
cEvento    := C9V->C9V_EVENTO

oModel:LoadValue( "MODEL_C9V", "C9V_VERSAO", cVersao )
oModel:LoadValue( "MODEL_C9V", "C9V_VERANT", cVerAnt )
oModel:LoadValue( "MODEL_C9V", "C9V_PROTPN", cProtocolo )
oModel:LoadValue( "MODEL_C9V", "C9V_PROTUL", "" )
oModel:LoadValue( "MODEL_C9V", "C9V_STATUS", "" ) 
	
If cEvento == "E"
	oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "I" )
Else
	oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "A" )
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FRulVinc

Regras para gravacao das informacoes de vinculo do cadastro dos registros
S-2100 e S-2200 do eSocial

@Param
cCabecVinc - Cabecalho de busca das informacoes no Xml
cLayout - Numero do evento do eSocial

@Return
@aRull - Regra para integração do vínculo

@author Felipe C. Seolin / Rodrigo Aguilar
@since 24/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function FRulVinc( cCabecVinc, cLayout, cAlias, cInconMsg, nSeqErrGrv,  lTransmit, oModel  )

Local aRull  		:= {}

Default cAlias 		:= "CUP"
Default cInconMsg	:= ""
Default nSeqErrGrv	:= 0

//*******
//eSocial/.../
//*******
/*======================================================================= 
Retirado 08/03/2016 - Paulo Santana
Após alteração no cadastro do trabalhador informação da matricula passa 
a ser gravada na C9V, alterando o campo CUP_MATRIC para não usado.
Essa alteração foi feita para corrigir um erro na chave unica dos evento
do trabalhador que passa a ser CPF + MATRIC  
=========================================================================
If cLayout == "2100" .or. cLayout == "2200" 
	aAdd( aRull, { "c_MATRIC", cCabecVinc + "/matricula", "C", .F.} )
Else 
	aAdd( aRull, { cAlias + "_MATRIC", "/eSocial/evtAltContratual/ideVinculo/matricula", "C", .F.} )
EndIf
*/
If cLayout == "2100" .or. cLayout == "2200" 
	if oDados:XPathHasNode(cCabecVinc + "/tpRegTrab")
		aAdd( aRull, { cAlias + "_TPREGT", cCabecVinc + "/tpRegTrab", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPREGT", &(cAlias + "->" + cAlias + "_TPREGT") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/tpRegPrev")
		aAdd( aRull, { cAlias + "_TPREGP", cCabecVinc + "/tpRegPrev", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPREGP", &(cAlias + "->" + cAlias + "_TPREGP") )	
	Endif
Else
	if oDados:XPathHasNode(cCabecVinc + "/vinculo/tpRegTrab")
		aAdd( aRull, { cAlias + "_TPREGT", cCabecVinc + "/vinculo/tpRegTrab", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPREGT", &(cAlias + "->" + cAlias + "_TPREGP") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/vinculo/tpRegPrev")
		aAdd( aRull, { cAlias + "_TPREGP", cCabecVinc + "/vinculo/tpRegPrev", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPREGP", &(cAlias + "->" + cAlias + "_TPREGP") )	
	Endif
EndIf

If cLayout == "2200"
	if oDados:XPathHasNode(cCabecVinc + "/nrRecInfPrelim")
		aAdd( aRull, { cAlias + "_RECEVT", cCabecVinc + "/nrRecInfPrelim", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_RECEVT", &(cAlias + "->" + cAlias + "_RECEVT") )	
	Endif
EndIf
//-------------

//*************
//eSocial/.../infoRegimeTrab/infoCeletista
//*************
If cLayout == "2100" .or. cLayout == "2200" 
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/dtAdm")
		aAdd( aRull, { cAlias + "_DTADMI", cCabecVinc + "/infoRegimeTrab/infoCeletista/dtAdm", "D", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTADMI", &(cAlias + "->" + cAlias + "_DTADMI") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/tpAdmissao")
		aAdd( aRull, { cAlias + "_TPADMI", cCabecVinc + "/infoRegimeTrab/infoCeletista/tpAdmissao", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPADMI", &(cAlias + "->" + cAlias + "_TPADMI") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/indAdmissao")
		aAdd( aRull, { cAlias + "_INDADM", cCabecVinc + "/infoRegimeTrab/infoCeletista/indAdmissao", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_INDADM", &(cAlias + "->" + cAlias + "_INDADM") )	
	Endif
EndIf

if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/tpRegJor")
	aAdd( aRull, { cAlias + "_TPREGJ", cCabecVinc + "/infoRegimeTrab/infoCeletista/tpRegJor", "C", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPREGJ", &(cAlias + "->" + cAlias + "_TPREGJ") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/natAtividade")
	aAdd( aRull, { cAlias + "_NATATV", cCabecVinc + "/infoRegimeTrab/infoCeletista/natAtividade", "C", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NATATV", &(cAlias + "->" + cAlias + "_NATATV") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/dtBase")
	aAdd( aRull, { cAlias + "_DATAB" , cCabecVinc + "/infoRegimeTrab/infoCeletista/dtBase", "C", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DATAB", &(cAlias + "->" + cAlias + "_DATAB") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/cnpjSindCategProf")
	aAdd( aRull, { cAlias + "_CNPJCP", cCabecVinc + "/infoRegimeTrab/infoCeletista/cnpjSindCategProf", "C", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CNPJCP", &(cAlias + "->" + cAlias + "_CNPJCP") )	
Endif
//------------

//*************
//eSocial/.../infoRegimeTrab/infoCeletista/FGTS
//*************
If cLayout == "2100" .or. cLayout == "2200"
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/FGTS/opcFGTS")
		aAdd( aRull, { cAlias + "_FGTSOP", cCabecVinc + "/infoRegimeTrab/infoCeletista/FGTS/opcFGTS", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_FGTSOP", &(cAlias + "->" + cAlias + "_FGTSOP") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/FGTS/dtOpcFGTS")
		aAdd( aRull, { cAlias + "_DTFGTS", cCabecVinc + "/infoRegimeTrab/infoCeletista/FGTS/dtOpcFGTS", "D", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTFGTS", &(cAlias + "->" + cAlias + "_DTFGTS") )	
	Endif
EndIf
//------------

If cLayout == "2100" .or. cLayout == "2200"
	//*************
	//eSocial/.../infoRegimeTrab/infoCeletista/trabTemporario
	//************
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/hipLeg")
		aAdd( aRull, { cAlias + "_MOTCON", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/hipLeg", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_MOTCON", &(cAlias + "->" + cAlias + "_MOTCON") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/justContr")
		aAdd( aRull, { cAlias + "_JUSHIP", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/justContr", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_JUSHIP", &(cAlias + "->" + cAlias + "_JUSHIP") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/tpInclContr")
		aAdd( aRull, { cAlias + "_TPINCL", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/tpInclContr", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPINCL", &(cAlias + "->" + cAlias + "_TPINCL") )	
	Endif
	//-------------

	//*************
	//eSocial/.../infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ
	//*************
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ/tpInsc")
		aAdd( aRull, { cAlias + "_TPINST", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ/tpInsc", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPINST", &(cAlias + "->" + cAlias + "_TPINST") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ/nrInsc")
		aAdd( aRull, { cAlias + "_NRINST", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ/nrInsc", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NRINST", &(cAlias + "->" + cAlias + "_NRINST") )	
	Endif
	//------------
	
	//*************
	//eSocial/.../infoRegimeTrab/infoCeletista/trabTemporario/ideEstabVinc
	//*************
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideEstabVinc/tpInsc")
		aAdd( aRull, { cAlias + "_TPINST", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideEstabVinc/tpInsc", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPINST", &(cAlias + "->" + cAlias + "_TPINTT") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideEstabVinc/nrInsc")
		aAdd( aRull, { cAlias + "_NRINST", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideEstabVinc/nrInsc", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NRINST", &(cAlias + "->" + cAlias + "_NRINTT") )	
	Endif
	//------------

	//*************
	//eSocial/.../infoRegimeTrab/infoCeletista/aprend
	//*************
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/aprend/tpInsc")
		aAdd( aRull, { cAlias + "_TPINAP", cCabecVinc + "/infoRegimeTrab/infoCeletista/aprend/tpInsc", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPINAP", &(cAlias + "->" + cAlias + "_TPINAP") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/aprend/nrInsc")
		aAdd( aRull, { cAlias + "_NRINAP", cCabecVinc + "/infoRegimeTrab/infoCeletista/aprend/nrInsc", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NRINAP", &(cAlias + "->" + cAlias + "_NRINAP") )	
	Endif
	If cLayout == "2206"
		if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemp/justProrr")
			aAdd( aRull, { cAlias + "_TPINAP", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemp/justProrr", "C", .F. } )
		ElseIf lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPINAP", &(cAlias + "->" + cAlias + "_TPINAP") )	
		Endif
	EndIf
	//------------

	//*************
	//eSocial/.../infoRegimeTrab/infoEstatutario
	//*************
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoEstatutario/indProvim")
		aAdd( aRull, { cAlias + "_INDPRO", cCabecVinc + "/infoRegimeTrab/infoEstatutario/indProvim", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_INDPRO", &(cAlias + "->" + cAlias + "_INDPRO") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoEstatutario/tpProv")
		aAdd( aRull, { cAlias + "_TIPPRO", cCabecVinc + "/infoRegimeTrab/infoEstatutario/tpProv", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TIPPRO", &(cAlias + "->" + cAlias + "_TIPPRO") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoEstatutario/dtNomeacao")
		aAdd( aRull, { cAlias + "_DTNOME", cCabecVinc + "/infoRegimeTrab/infoEstatutario/dtNomeacao", "D", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTNOME", &(cAlias + "->" + cAlias + "_DTNOME") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoEstatutario/dtPosse")
		aAdd( aRull, { cAlias + "_DTPOSS", cCabecVinc + "/infoRegimeTrab/infoEstatutario/dtPosse", "D", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTPOSS", &(cAlias + "->" + cAlias + "_DTPOSS") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoEstatutario/dtExercicio")
		aAdd( aRull, { cAlias + "_DTEXER", cCabecVinc + "/infoRegimeTrab/infoEstatutario/dtExercicio", "D", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTEXER", &(cAlias + "->" + cAlias + "_DTEXER") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoEstatutario/infoDecJud/nrProcJud")
		aAdd( aRull, { cAlias + "_NPROJE", cCabecVinc + "/infoRegimeTrab/infoEstatutario/infoDecJud/nrProcJud", "D", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NPROJE", &(cAlias + "->" + cAlias + "_NPROJE") )	
	Endif
	//-------------		
EndIf
if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoEstatutario/tpPlanRP")
	aAdd( aRull, { cAlias + "_TPLASM", cCabecVinc + "/infoRegimeTrab/infoEstatutario/tpPlanRP", "C", .F. } )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPLASM", &(cAlias + "->" + cAlias + "_TPLASM") )	
Endif
//*************
//eSocial/.../infoContrato
//*************

if oDados:XPathHasNode(cCabecVinc + "/infoContrato/codCargo" )
	aAdd( aRull, { cAlias + "_CODCGO", FGetIdInt( "codCargo" , "", cCabecVinc + "/infoContrato/codCargo",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CODCGO", &(cAlias + "->" + cAlias + "_CODCGO") )	
Endif

if oDados:XPathHasNode(cCabecVinc + "/infoContrato/codFuncao")
	aAdd( aRull, { cAlias + "_CODFUN", FGetIdInt( "codFuncao", "", cCabecVinc + "/infoContrato/codFuncao",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CODFUN", &(cAlias + "->" + cAlias + "_CODFUN") )	
Endif

if oDados:XPathHasNode(cCabecVinc + "/infoContrato/codCateg")
	aAdd( aRull, { cAlias + "_CODCAT", FGetIdInt( "codCateg" , "", cCabecVinc + "/infoContrato/codCateg",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CODCAT", &(cAlias + "->" + cAlias + "_CODCAT") )	
Endif

if oDados:XPathHasNode(cCabecVinc + "/infoContrato/codCarreira")
	aAdd( aRull, { cAlias + "_CODCAR", FGetIdInt( "codCarreira" , "", cCabecVinc + "/infoContrato/codCarreira",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CODCAR", &(cAlias + "->" + cAlias + "_CODCAR") )	
Endif

if oDados:XPathHasNode(cCabecVinc + "/infoContrato/dtIngrCarr")
	aAdd( aRull, { cAlias + "_DTINGC", cCabecVinc + "/infoContrato/dtIngrCarr", "D", .F. } )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTINGC", &(cAlias + "->" + cAlias + "_DTINGC") )	
Endif

//------------

//*************
//eSocial/.../infoContrato/remuneracao
//*************
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/remuneracao/vrSalFx")
	aAdd( aRull, { cAlias + "_VLSLFX", cCabecVinc + "/infoContrato/remuneracao/vrSalFx", "N", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_VLSLFX", &(cAlias + "->" + cAlias + "_VLSLFX") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/remuneracao/undSalFixo")
	aAdd( aRull, { cAlias + "_UNSLFX", cCabecVinc + "/infoContrato/remuneracao/undSalFixo", "C", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_UNSLFX", &(cAlias + "->" + cAlias + "_UNSLFX") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/remuneracao/dscSalVar")
	aAdd( aRull, { cAlias + "_DESSVR", cCabecVinc + "/infoContrato/remuneracao/dscSalVar", "C", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DESSVR", &(cAlias + "->" + cAlias + "_DESSVR") )	
Endif
//-------------

//*************
//eSocial/.../infoContrato/duracao
//*************
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/duracao/tpContr")
	aAdd( aRull, { cAlias + "_TPCONT", cCabecVinc + "/infoContrato/duracao/tpContr", "C", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPCONT", &(cAlias + "->" + cAlias + "_TPCONT") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/duracao/dtTerm")
	aAdd( aRull, { cAlias + "_DTTERM", cCabecVinc + "/infoContrato/duracao/dtTerm" , "D", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTTERM", &(cAlias + "->" + cAlias + "_DTTERM") )	
Endif
//-------------

//*************
//eSocial/.../infoContrato/localTrabalho/localTrabGeral
//*************	
if oDados:XPathHasNode( cCabecVinc + "/infoContrato/localTrabalho/localTrabGeral/tpInsc")
	aAdd( aRull, { cAlias + "_TPINSC", cCabecVinc + "/infoContrato/localTrabalho/localTrabGeral/tpInsc", "C", .F. } )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPINSC", &(cAlias + "->" + cAlias + "_TPINSC") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/localTrabalho/localTrabGeral/nrInsc")
	aAdd( aRull, { cAlias + "_NRINSC", cCabecVinc + "/infoContrato/localTrabalho/localTrabGeral/nrInsc", "C", .F. } )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NRINSC", &(cAlias + "->" + cAlias + "_NRINSC") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/localTrabalho/localTrabGeral/descComp")
	aAdd( aRull, { cAlias + "_DESLOT", cCabecVinc + "/infoContrato/localTrabalho/localTrabGeral/descComp", "C", .F. } )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DESLOT", &(cAlias + "->" + cAlias + "_DESLOT") )	
Endif
//-------------

//*************
//eSocial/.../infoContrato/localTrabalho/localTrabDom
//*************

if oDados:XPathHasNode(cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/tpLograd")
	aAdd( aRull, { cAlias + "_TPLOGD", FGetIdInt( "tpLograd", "", cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/tpLograd",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPLOGD", &(cAlias + "->" + cAlias + "_TPLOGD") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/dscLograd")
	aAdd( aRull, { cAlias + "_DELOGD", cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/dscLograd", "C", .F. } )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DELOGD", &(cAlias + "->" + cAlias + "_DELOGD") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/nrLograd")
	aAdd( aRull, { cAlias + "_NRLOGD", cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/nrLograd",  "C", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NRLOGD", &(cAlias + "->" + cAlias + "_NRLOGD") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/complemento")
	aAdd( aRull, { cAlias + "_COMLGD", cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/complemento", "C", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_COMLGD", &(cAlias + "->" + cAlias + "_COMLGD") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/bairro")
	aAdd( aRull, { cAlias + "_BAIRTD", cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/bairro", "C", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_COMLGD", &(cAlias + "->" + cAlias + "_COMLGD") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/cep")
	aAdd( aRull, { cAlias + "_CEPLTD", cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/cep", "C", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CEPLTD", &(cAlias + "->" + cAlias + "_CEPLTD") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/uf") .And. oDados:XPathHasNode(cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/codMunic")
	aAdd( aRull, { cAlias + "_CMUNTD", FGetIdInt( "uf", "codMunic",;
	                                        cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/uf",;
                                        cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/codMunic",,,@cInconMsg, @nSeqErrGrv ), "C", .T.} )                                   
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CMUNTD", &(cAlias + "->" + cAlias + "_CMUNTD") )	
Endif

if oDados:XPathHasNode(cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/uf")
	aAdd( aRull, { cAlias + "_UFTRBD", FGetIdInt( "uf", "", cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/uf",,,,@cInconMsg, @nSeqErrGrv ), "C", .T.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_UFTRBD", &(cAlias + "->" + cAlias + "_UFTRBD") )	
Endif
//-------------	

//*************
//eSocial/.../infoContrato/horContratual
//*************
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/horContratual/qtdHrsSem")
	aAdd( aRull, { cAlias + "_QTDHJS", cCabecVinc + "/infoContrato/horContratual/qtdHrsSem","N", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_QTDHJS", &(cAlias + "->" + cAlias + "_QTDHJS") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/horContratual/tpJornada")
	aAdd( aRull, { cAlias + "_TPJORN", cCabecVinc + "/infoContrato/horContratual/tpJornada", "C", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPJORN", &(cAlias + "->" + cAlias + "_TPJORN") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/horContratual/dscTpJorn")
	aAdd( aRull, { cAlias + "_DTPJOR", cCabecVinc + "/infoContrato/horContratual/dscTpJorn", "C", .F. } )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTPJOR", &(cAlias + "->" + cAlias + "_DTPJOR") )	
Endif
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/horContratual/tmpParc")
	aAdd( aRull, { cAlias + "_TMPARC", xFunTrcSN( TAFExisTag( cCabecVinc + "/infoContrato/horContratual/tmpParc" ) ,2), "C", .T.} )
	
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TMPARC", &(cAlias + "->" + cAlias + "_TMPARC") )	
Endif
//-------------

//*************
//eSocial/.../infoContrato/filiacaoSindical
//*************
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/filiacaoSindical/cnpjSindTrab")	
	aAdd( aRull, { cAlias + "_CNPJSD", cCabecVinc + "/infoContrato/filiacaoSindical/cnpjSindTrab","C", .F.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CNPJSD", &(cAlias + "->" + cAlias + "_CNPJSD") )	
Endif
//-------------

//*************
//eSocial/.../infoContrato/alvaraJudicial
//*************
if oDados:XPathHasNode(cCabecVinc + "/infoContrato/alvaraJudicial/nrProcJud")	
	aAdd( aRull, { cAlias + "_ALVJUD", FGetIdInt( "", "nrProcJud",, cCabecVinc + "/infoContrato/alvaraJudicial/nrProcJud",,,@cInconMsg, @nSeqErrGrv),"C", .T.} )
ElseIf lTransmit
	oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_ALVJUD", &(cAlias + "->" + cAlias + "_ALVJUD") )	
Endif
//--------------
If cLayout == "2206"
	if oDados:XPathHasNode(cCabecVinc + "/infoContrato/servPubl/mtvAlter")	
		aAdd( aRull, { cAlias + "_MTVALT", cCabecVinc + "/infoContrato/servPubl/mtvAlter","C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_MTVALT", &(cAlias + "->" + cAlias + "_MTVALT") )	
	Endif
EndIf

If cLayout == "2100" .or. cLayout == "2200"
	//*************
	//eSocial/.../sucessaoVinc
	//*************
	if oDados:XPathHasNode(cCabecVinc + "/sucessaoVinc/cnpjEmpregAnt")	
		aAdd( aRull, { cAlias + "_CNPJEA", cCabecVinc + "/sucessaoVinc/cnpjEmpregAnt", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CNPJEA", &(cAlias + "->" + cAlias + "_CNPJEA") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/sucessaoVinc/matricAnt")
		aAdd( aRull, { cAlias + "_MATANT", cCabecVinc + "/sucessaoVinc/matricAnt", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_MATANT", &(cAlias + "->" + cAlias + "_MATANT") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/sucessaoVinc/dtIniVinculo")
		aAdd( aRull, { cAlias + "_DTINVI", cCabecVinc + "/sucessaoVinc/dtIniVinculo", "D", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTINVI", &(cAlias + "->" + cAlias + "_DTINVI") )	
	Endif
	if oDados:XPathHasNode(cCabecVinc + "/sucessaoVinc/observacao")	
		aAdd( aRull, { cAlias + "_OBSVIN", cCabecVinc + "/sucessaoVinc/observacao", "M", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_OBSVIN", &(cAlias + "->" + cAlias + "_OBSVIN") )	
	Endif
	//-------------
EndIf

If cLayout == "2100" .or. cLayout == "2200"
	//*************
	//eSocial/evtCadInicial/afastamento
	//*************
	if oDados:XPathHasNode(cCabecVinc + "/afastamento/dtIniAfast")
		aAdd( aRull, { cAlias + "_DTINIA", cCabecVinc + "/afastamento/dtIniAfast", "D", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTINIA", &(cAlias + "->" + cAlias + "_DTINIA") )	
	Endif
	
	if oDados:XPathHasNode(cCabecVinc + "/afastamento/codMotAfast")	
		aAdd( aRull, { cAlias + "_MOTVAF", FGetIdInt( "codMotAfast", "", cCabecVinc + "/afastamento/codMotAfast",,,,@cInconMsg, @nSeqErrGrv),"C", .T.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_MOTVAF", &(cAlias + "->" + cAlias + "_MOTVAF") )	
	Endif
	//-------------
	
	//*************
	//eSocial/evtCadInicial/desligamento
	//*************
	if oDados:XPathHasNode(cCabecVinc + "/desligamento/dtDeslig")
		aAdd( aRull, { cAlias + "_DTDESL", cCabecVinc + "/desligamento/dtDeslig", "D", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTDESL", &(cAlias + "->" + cAlias + "_DTDESL") )	
	Endif
	//-------------

EndIf

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} FRulCad

Regras para gravacao das informacoes de trabalhador do cadastro dos registros 
S-2100, S-2200, S-2205, S-2206, S-2300 e S-2306 do eSocial

@Param
aRull  - Regras para a gravacao das informacoes
cCabecTrab - Cabecalho de busca das informacoes no Xml
cLayout - Numero do evento do eSocial

@Return
aRull - Array com as regras do cadastro para integração

@author Felipe C. Seolin / Rodrigo Aguilar
@since 26/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function FRulCad( cCabecTrab, cLayout, cAlias, cCabecVinc, cInconMsg, nSeqErrGrv, lTransmit, oModel , aChave)

Local cDDDPrincip 	:= ""
Local cDDDAlter   	:= ""
Local cTelPrincip 	:= ""
Local cTelAlter	 	:= ""
Local aTelPrincip  	:= {}
Local aTelAlter    	:= {}
Local aRull      	 	:= {}
Local aAreaC9V	 	:= ""


Default cAlias 	 	:= "C9V"
Default cInconMsg  	:= ""
Default nSeqErrGrv 	:= 0
Default aChave 	  	:= {}

//########################################
//Inicio das TAGs - Trabalhador
//########################################
//***********
///eSocial/.../
//***********
If cLayout <> "2205"
	
	if oDados:XPathHasNode(cCabecTrab + "/cpfTrab")
		aAdd( aRull, { cAlias + "_CPF", cCabecTrab + "/cpfTrab", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CPF", &(cAlias + "->" + cAlias + "_CPF") )	
	Endif
	
	if oDados:XPathHasNode(cCabecTrab + "/nisTrab")
		aAdd( aRull, { cAlias + "_NIS", cCabecTrab + "/nisTrab", "C", .F. } )	
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NIS", &(cAlias + "->" + cAlias + "_NIS") )		
	EndIf
	
	If cLayout == "2100" .or. cLayout == "2200" .or. cLayout == "2206"  
		if oDados:XPathHasNode(cCabecTrab + "/matricula") .or. oDados:XPathHasNode(cCabecVinc + "/matricula")
			aAdd( aRull, { cAlias + "_MATRIC", Iif(cLayout == "2206",cCabecTrab,cCabecVinc) + "/matricula", "C", .F. } )
		ElseIf lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_MATRIC", &(cAlias + "->" + cAlias + "_MATRIC") )		
		EndIf
		
		If cLayout == "2206"
			if oDados:XPathHasNode(cCabecVinc + "/dtAlteracao")
				aAdd( aRull, { cAlias + "_DTALT", + cCabecVinc + "/dtAlteracao", "D", .F.} )
			ElseIf lTransmit
				oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTALT", &(cAlias + "->" + cAlias + "_DTALT") )	
			EndIf
			if oDados:XPathHasNode(cCabecVinc + "/dtEf")
				aAdd( aRull, { cAlias + "_DTEF", + cCabecVinc + "/dtEf", "D", .F.} )
			ElseIf lTransmit
				oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTEF", &(cAlias + "->" + cAlias + "_DTEF") )	
			EndIf
			if oDados:XPathHasNode(cCabecVinc + "/dscAlt")
				aAdd( aRull, { cAlias + "_DESALT", + cCabecVinc + "/dscAlt", "C", .F.} )
			ElseIf lTransmit
				oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DESALT", &(cAlias + "->" + cAlias + "_DESALT") )	
			EndIf
		Endif
	EndIf
	
	if cLayout == "2306"
		if oDados:XPathHasNode("/eSocial/evtTSVAltContr/infoTSVAlteracao/dtAlteracao")
			aAdd( aRull, { cAlias + "_DTALT", "/eSocial/evtTSVAltContr/infoTSVAlteracao/dtAlteracao", "D", .F.} )
		ElseIf lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTALT", &(cAlias + "->" + cAlias + "_DTALT") )	
		EndIf
	EndIf
	
Else

	if oDados:XPathHasNode("/eSocial/evtAltCadastral/ideTrabalhador/cpfTrab")
		aAdd( aRull, { cAlias + "_CPF", "/eSocial/evtAltCadastral/ideTrabalhador/cpfTrab", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CPF", &(cAlias + "->" + cAlias + "_CPF") )	
	EndIf

	if oDados:XPathHasNode("/eSocial/evtAltCadastral/alteracao/dadosTrabalhador/nisTrab")
		//aAdd( aRull, { cAlias + "_MATRIC", "/eSocial/evtAltCadastral/ideTrabalhador/matricula", "C", .F. } )
		aAdd( aRull, { cAlias + "_NIS", "/eSocial/evtAltCadastral/alteracao/dadosTrabalhador/nisTrab", "C", .F. } )	
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NIS", &(cAlias + "->" + cAlias + "_NIS") )		
	EndIf
	
	if oDados:XPathHasNode("/eSocial/evtAltCadastral/alteracao/dtAlteracao")
		aAdd( aRull, { cAlias + "_DTALT", "/eSocial/evtAltCadastral/alteracao/dtAlteracao", "D", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTALT", &(cAlias + "->" + cAlias + "_DTALT") )	
	EndIf

EndIf

//------------------------------------------------------------------------------
// A tag nmTrab não existe nos eventos S-2206 e S2306
// Portanto para gravar o campo _NOME no momento da integração
// nas tabelas T1V e T0F pego o campo NOME do evento original (S-2200 ou S2300)
//------------------------------------------------------------------------------
If cLayout == "2206" .or. cLayout == "2306"

	aAreaC9V:= ( "C9V" )->( GetArea() )
	dbSelectArea("C9V")
	
	If aChave[ 1, 1 ] == '2306'
		C9V->( DbSetOrder( 4 ) )
		If ('C9V')->( MsSeek( aChave[1,2] + aChave[1,3] + aChave[1,4] ))
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NOME", C9V->C9V_NOME )
		EndIf
	Else
		C9V->( DbSetOrder( 10 ) )		
		If (C9V->( MsSeek( aChave[ 1, 2 ] + aChave[ 1, 3 ] + aChave[ 1, 4 ] + aChave[ 1, 5 ] )) .or.;
		 	C9V->( MsSeek( aChave[ 1, 2 ] + aChave[ 1, 3 ] + aChave[ 1, 4 ] + aChave[ 1, 6 ] )))
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NOME", C9V->C9V_NOME )
		EndIf
	EndIf
	
	RestArea( aAreaC9V )
	
EndIF

If cLayout == "2100" .or. cLayout == "2200" .or. cLayout == "2205" .or. cLayout == "2300" .or. cLayout == "2306"
	If cLayout <> "2306" .and. cLayout <> "2206"
		if oDados:XPathHasNode(cCabecTrab + "/nmTrab")
			aAdd( aRull, { cAlias + "_NOME",   cCabecTrab + "/nmTrab", "C", .F. } )
		ElseIf lTransmit	
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NOME", &(cAlias + "->" + cAlias + "_NOME") )			
		EndIf

		if oDados:XPathHasNode(cCabecTrab + "/nmSoc")
			aAdd( aRull, { cAlias + "_NOMSOC",   cCabecTrab + "/nmSoc", "C", .F. } )
		ElseIf lTransmit	
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NOMSOC", &(cAlias + "->" + cAlias + "_NOMSOC") )			
		EndIf
	Endif
	
	if oDados:XPathHasNode(cCabecTrab + "/sexo")
		aAdd( aRull, { cAlias + "_SEXO",   cCabecTrab + "/sexo", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_SEXO", &(cAlias + "->" + cAlias + "_SEXO") )			
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/racaCor")
		aAdd( aRull, { cAlias + "_RCCOR",  cCabecTrab + "/racaCor", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_RCCOR", &(cAlias + "->" + cAlias + "_RCCOR") )
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/estCiv")
		aAdd( aRull, { cAlias + "_ESTCIV", cCabecTrab + "/estCiv", "C", .F. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_ESTCIV", &(cAlias + "->" + cAlias + "_ESTCIV") )
	EndiF
	
	if oDados:XPathHasNode(cCabecTrab + "/grauInstr")
		aAdd( aRull, { cAlias + "_GRINST", FGetIdInt( "grauInstr", "", cCabecTrab + "/grauInstr",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_GRINST", &(cAlias + "->" + cAlias + "_GRINST")	)
	EndIf
EndIf

If cLayout == "2200"
	if oDados:XPathHasNode(cCabecTrab + "/indPriEmpr")
		aAdd( aRull, { cAlias + "_PRIEMP", xFunTrcSN( TAFExisTag( cCabecTrab + "/indPriEmpr", ) ,2),"C", .T.} )	
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_PRIEMP", &(cAlias + "->" + cAlias + "_PRIEMP") )	
	EndIf
EndIf
//-----------

If cLayout == "2100" .or. cLayout == "2200" .or. cLayout == "2300"
	//************
	//eSocial/.../nascimento
	//************
	if oDados:XPathHasNode(cCabecTrab + "/nascimento/dtNascto")
		aAdd( aRull, { cAlias + "_DTNASC", cCabecTrab + "/nascimento/dtNascto", "D", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTNASC", &(cAlias + "->" + cAlias + "_DTNASC") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/nascimento/uf") .And. oDados:XPathHasNode(cCabecTrab + "/nascimento/codMunic")
		aAdd( aRull, { cAlias + "_CODMUN", FGetIdInt( "uf", "codMunic",;
                                       cCabecTrab + "/nascimento/uf",;
                                       cCabecTrab + "/nascimento/codMunic",,,@cInconMsg, @nSeqErrGrv ), "C", .T.} )
    ElseIf lTransmit
  		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CODMUN", &(cAlias + "->" + cAlias + "_CODMUN") )	
	EndIf
    	
	if oDados:XPathHasNode(cCabecTrab + "/nascimento/uf")
		aAdd( aRull, { cAlias + "_CODUF" , FGetIdInt( "uf", "", cCabecTrab + "/nascimento/uf",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CODUF", &(cAlias + "->" + cAlias + "_CODUF") )		
	EndiF
	
	if oDados:XPathHasNode(cCabecTrab + "/nascimento/paisNascto")
		aAdd( aRull, { cAlias + "_CODPAI", FGetIdInt( "paisNascto", "", cCabecTrab + "/nascimento/paisNascto",,,,@cInconMsg, @nSeqErrGrv ), "C",  .T.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CODPAI", &(cAlias + "->" + cAlias + "_CODPAI") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/nascimento/paisNac")
		aAdd( aRull, { cAlias + "_PAINAC", FGetIdInt( "paisNac", "", cCabecTrab + "/nascimento/paisNac",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_PAINAC", &(cAlias + "->" + cAlias + "_PAINAC") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/nascimento/nmMae")
		aAdd( aRull, { cAlias + "_NOMMAE", cCabecTrab + "/nascimento/nmMae", "C", .F.} )
	ElseIf	lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NOMMAE", &(cAlias + "->" + cAlias + "_NOMMAE") )	
	EndIf	
	
	if oDados:XPathHasNode(cCabecTrab + "/nascimento/nmPai")
		aAdd( aRull, { cAlias + "_NOMPAI", cCabecTrab + "/nascimento/nmPai", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NOMPAI", &(cAlias + "->" + cAlias + "_NOMPAI") )	
	EndIf
	
	//------------
EndIf

If cLayout == "2100" .or. cLayout == "2200" .or. cLayout == "2205" .or. cLayout == "2300"
	//************
	//eSocial/.../documentos
	//************
	if oDados:XPathHasNode(cCabecTrab + "/documentos/CTPS/nrCtps")
		aAdd( aRull, { cAlias + "_NRCTPS", cCabecTrab + "/documentos/CTPS/nrCtps", "C", .F.} )
	ElseIf	lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NRCTPS", &(cAlias + "->" + cAlias + "_NRCTPS") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/CTPS/serieCtps")
		aAdd( aRull, { cAlias + "_SERCTP", cCabecTrab + "/documentos/CTPS/serieCtps", "C", .F.} )	
	ElseIf	lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_SERCTP", &(cAlias + "->" + cAlias + "_SERCTP") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/CTPS/ufCtps")
		aAdd( aRull, { cAlias + "_UFCTPS", FGetIdInt( "ufCtps", "", cCabecTrab + "/documentos/CTPS/ufCtps",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} )
	ElseIf	lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_UFCTPS", &(cAlias + "->" + cAlias + "_UFCTPS") )	
	EndIf	

	if oDados:XPathHasNode(cCabecTrab + "/documentos/RIC/nrRic")
		aAdd( aRull, { cAlias + "_NRRIC",  cCabecTrab + "/documentos/RIC/nrRic", "C", .F.} )
	ElseIf	lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NRRIC", &(cAlias + "->" + cAlias + "_NRRIC") )	
	EndIf	

	if oDados:XPathHasNode(cCabecTrab + "/documentos/RIC/orgaoEmissor")
		aAdd( aRull, { cAlias + "_OREMRI", cCabecTrab + "/documentos/RIC/orgaoEmissor", "C", .F.} )
	ElseIf	lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_OREMRI", &(cAlias + "->" + cAlias + "_OREMRI") )	
	EndIf	
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/RIC/dtExped")
		aAdd( aRull, { cAlias + "_DTEXRI", cCabecTrab + "/documentos/RIC/dtExped", "D", .F.} )
	ElseIf	lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTEXRI", &(cAlias + "->" + cAlias + "_DTEXRI") )	
	EndIf	
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/RG/nrRg")
		aAdd( aRull, { cAlias + "_NRRG",   cCabecTrab + "/documentos/RG/nrRg", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NRRG", &(cAlias + "->" + cAlias + "_NRRG") )	
	EndIf		

	if oDados:XPathHasNode(cCabecTrab + "/documentos/RG/orgaoEmissor")
		aAdd( aRull, { cAlias + "_OREMRG", cCabecTrab + "/documentos/RG/orgaoEmissor", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_OREMRG", &(cAlias + "->" + cAlias + "_OREMRG") )	
	EndIf	
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/RG/dtExped")
		aAdd( aRull, { cAlias + "_DTEMRG", cCabecTrab + "/documentos/RG/dtExped", "D", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTEMRG", &(cAlias + "->" + cAlias + "_DTEMRG") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/RNE/nrRne")
		aAdd( aRull, { cAlias + "_NRRNE",  cCabecTrab + "/documentos/RNE/nrRne", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NRRNE", &(cAlias + "->" + cAlias + "_NRRNE") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/RNE/orgaoEmissor")
		aAdd( aRull, { cAlias + "_OREMRN", cCabecTrab + "/documentos/RNE/orgaoEmissor", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_OREMRN", &(cAlias + "->" + cAlias + "_OREMRN") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/RNE/dtExped")
		aAdd( aRull, { cAlias + "_DTEMRN", cCabecTrab + "/documentos/RNE/dtExped", "D", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTEMRN", &(cAlias + "->" + cAlias + "_DTEMRN") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/OC/nrOc")
		aAdd( aRull, { cAlias + "_NUMOC",  cCabecTrab + "/documentos/OC/nrOc", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NUMOC", &(cAlias + "->" + cAlias + "_NUMOC") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/OC/orgaoEmissor")
		aAdd( aRull, { cAlias + "_OREMOC", cCabecTrab + "/documentos/OC/orgaoEmissor", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_OREMOC", &(cAlias + "->" + cAlias + "_OREMOC") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/OC/dtExped")
		aAdd( aRull, { cAlias + "_DTEXOC", cCabecTrab + "/documentos/OC/dtExped", "D", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTEXOC", &(cAlias + "->" + cAlias + "_DTEXOC") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/OC/dtValid")
		aAdd( aRull, { cAlias + "_DTVLOC", cCabecTrab + "/documentos/OC/dtValid", "D", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTVLOC", &(cAlias + "->" + cAlias + "_DTVLOC") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/CNH/nrRegCnh")
		aAdd( aRull, { cAlias + "_NRCNH",  cCabecTrab + "/documentos/CNH/nrRegCnh", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NRCNH", &(cAlias + "->" + cAlias + "_NRCNH") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/CNH/dtExped")
		aAdd( aRull, { cAlias + "_DTEXCN", cCabecTrab + "/documentos/CNH/dtExped", "D", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTEXCN", &(cAlias + "->" + cAlias + "_DTEXCN") )	
	EndIf
	
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/CNH/ufCnh")
		aAdd( aRull, { cAlias + "_UFCNH",  FGetIdInt( "ufCnh", "", cCabecTrab + "/documentos/CNH/ufCnh",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_UFCNH", &(cAlias + "->" + cAlias + "_UFCNH") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/CNH/dtValid")
		aAdd( aRull, { cAlias + "_DTVLCN", cCabecTrab + "/documentos/CNH/dtValid", "D", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTVLCN", &(cAlias + "->" + cAlias + "_DTVLCN") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/CNH/dtPriHab")
		aAdd( aRull, { cAlias + "_DTPCNH", cCabecTrab + "/documentos/CNH/dtPriHab", "D", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTPCNH", &(cAlias + "->" + cAlias + "_DTPCNH") )	
	EndIf
	
	if oDados:XPathHasNode(cCabecTrab + "/documentos/CNH/categoriaCnh")
		aAdd( aRull, { cAlias + "_CATCNH", xFunTrCNH( TAFExisTag(cCabecTrab + "/documentos/CNH/categoriaCnh"), 2) , "C", .T.} ) 
	Elseif lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CATCNH", &(cAlias + "->" + cAlias + "_CATCNH") )	
	EndIf
	//-------------------------
	
	//************
	//eSocial/.../endereco
	//************
	If !Empty( FTafGetVal( cCabecTrab + "/endereco/exterior/nmCid", , , {}, , ,  ) )
		
		if oDados:XPathHasNode(cCabecTrab + "/endereco/exterior/paisResid")
			aAdd( aRull, { cAlias + "_PAIS"  , FGetIdInt( "paisResid", "", cCabecTrab + "/endereco/exterior/paisResid",,,,@cInconMsg, @nSeqErrGrv),"C", .T.} )
		Elseif lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_PAIS", &(cAlias + "->" + cAlias + "_PAIS") )	
		EndIf
			
		if oDados:XPathHasNode(cCabecTrab + "/endereco/exterior/dscLograd")
			aAdd( aRull, { cAlias + "_LOGRAD", cCabecTrab + "/endereco/exterior/dscLograd", "C", .F.} )
		Elseif lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_LOGRAD", &(cAlias + "->" + cAlias + "_LOGRAD") )	
		EndIf
		
		if oDados:XPathHasNode(cCabecTrab + "/endereco/exterior/nrLograd")
			aAdd( aRull, { cAlias + "_NRLOG" , cCabecTrab + "/endereco/exterior/nrLograd", "C", .F.} )
		Elseif lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NRLOG", &(cAlias + "->" + cAlias + "_NRLOG") )	
		EndIf
		
		if oDados:XPathHasNode(cCabecTrab + "/endereco/exterior/complemento")
			aAdd( aRull, { cAlias + "_COMLOG", cCabecTrab + "/endereco/exterior/complemento", "C", .F.} )
		Elseif lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_COMLOG", &(cAlias + "->" + cAlias + "_COMLOG") )	
		EndIf
		
		if oDados:XPathHasNode(cCabecTrab + "/endereco/exterior/bairro")
			aAdd( aRull, { cAlias + "_BAIRRO", cCabecTrab + "/endereco/exterior/bairro", "C", .F.} )
		Elseif lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_BAIRRO", &(cAlias + "->" + cAlias + "_BAIRRO") )	
		EndIf
		
		if oDados:XPathHasNode(cCabecTrab + "/endereco/exterior/nmCid")
			aAdd( aRull, { cAlias + "_NOMCID", cCabecTrab + "/endereco/exterior/nmCid", "C", .F.} )
		Elseif lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_BAIRRO", &(cAlias + "->" + cAlias + "_BAIRRO") )	
		EndIf
		
		if oDados:XPathHasNode(cCabecTrab + "/endereco/exterior/codPostal")
			aAdd( aRull, { cAlias + "_CEP"   , cCabecTrab + "/endereco/exterior/codPostal", "C", .F.} )
		Elseif lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CEP", &(cAlias + "->" + cAlias + "_CEP") )	
		EndIf
		
	Else
		aAdd( aRull, { cAlias + "_PAIS"  , FGetIdInt( "paisResid", "", "105", , .F. ,,@cInconMsg, @nSeqErrGrv),"C", .T.} )
		
		if oDados:XPathHasNode(cCabecTrab + "/endereco/brasil/tpLograd" )
			aAdd( aRull, { cAlias + "_TPLOGR", FGetIdInt( "tpLograd", "", cCabecTrab + "/endereco/brasil/tpLograd",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } )
		Elseif lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_TPLOGR", &(cAlias + "->" + cAlias + "_TPLOGR") )	
		EndIf
		
		if oDados:XPathHasNode(cCabecTrab + "/endereco/brasil/dscLograd")	
			aAdd( aRull, { cAlias + "_LOGRAD", cCabecTrab + "/endereco/brasil/dscLograd", "C", .F. } )
		Elseif lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_LOGRAD", &(cAlias + "->" + cAlias + "_LOGRAD") )	
		EndIf
		
		if oDados:XPathHasNode(cCabecTrab + "/endereco/brasil/nrLograd")
			aAdd( aRull, { cAlias + "_NRLOG" , cCabecTrab + "/endereco/brasil/nrLograd", "C", .F.} )
		Elseif lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NRLOG", &(cAlias + "->" + cAlias + "_NRLOG") )	
		EndIf
		
		if oDados:XPathHasNode(cCabecTrab + "/endereco/brasil/complemento")
			aAdd( aRull, { cAlias + "_COMLOG", cCabecTrab + "/endereco/brasil/complemento", "C", .F.} )	
		Elseif lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_COMLOG", &(cAlias + "->" + cAlias + "_COMLOG") )	
		EndIf
		
		if oDados:XPathHasNode(cCabecTrab + "/endereco/brasil/bairro")
			aAdd( aRull, { cAlias + "_BAIRRO", cCabecTrab + "/endereco/brasil/bairro", "C", .F.} )
		Elseif lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_BAIRRO", &(cAlias + "->" + cAlias + "_BAIRRO") )	
		EndIf
		
		if oDados:XPathHasNode(cCabecTrab + "/endereco/brasil/cep")
			aAdd( aRull, { cAlias + "_CEP"   , cCabecTrab + "/endereco/brasil/cep", "C", .F.} )
		Elseif lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CEP", &(cAlias + "->" + cAlias + "_CEP") )	
		EndIf
		
		if oDados:XPathHasNode(cCabecTrab + "/endereco/brasil/uf") .or. oDados:XPathHasNode(cCabecTrab + "/endereco/brasil/codMunic")
 			aAdd( aRull, { cAlias + "_MUN"   , FGetIdInt( "uf", "codMunic",;
	                                        	cCabecTrab + "/endereco/brasil/uf",;
	                                        cCabecTrab + "/endereco/brasil/codMunic",,,@cInconMsg, @nSeqErrGrv ),"C", .T.} )	                                        
		ElseIf lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_MUN", &(cAlias + "->" + cAlias + "_MUN") )	
		EndIf
	    
	    if oDados:XPathHasNode(cCabecTrab + "/endereco/brasil/uf")                                      
			aAdd( aRull, { cAlias + "_UF", FGetIdInt( "uf", "", cCabecTrab + "/endereco/brasil/uf",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} )
	   	ElseIf lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_UF", &(cAlias + "->" + cAlias + "_UF") )	
		EndIf
	    
	EndIf
	//-----------

	//**************
	//eSocial/.../trabEstrangeiro
	//**************
	if oDados:XPathHasNode(cCabecTrab + "/trabEstrangeiro/dtChegada")
		aAdd( aRull, { cAlias + "_DTCHEG", cCabecTrab + "/trabEstrangeiro/dtChegada", "D", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DTCHEG", &(cAlias + "->" + cAlias + "_DTCHEG") )	
	EndIf
	if oDados:XPathHasNode(cCabecTrab + "/trabEstrangeiro/casadoBr")
		aAdd( aRull, { cAlias + "_CASBRA", xFunTrcSN( TAFExisTag( cCabecTrab + "/trabEstrangeiro/casadoBr" ) ,2),"C", .T.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CASBRA", &(cAlias + "->" + cAlias + "_CASBRA") )	
	EndIf
	if oDados:XPathHasNode(cCabecTrab + "/trabEstrangeiro/filhosBr")
		aAdd( aRull, { cAlias + "_FILBRA", xFunTrcSN( TAFExisTag( cCabecTrab + "/trabEstrangeiro/filhosBr" ) ,2),"C", .T.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_FILBRA", &(cAlias + "->" + cAlias + "_FILBRA") )	
	EndIf
	if oDados:XPathHasNode( cCabecTrab + "/trabEstrangeiro/classTrabEstrang")
		aAdd( aRull, { cAlias + "_CCTRAE", FGetIdInt( "classTrabEstrang", "", cCabecTrab + "/trabEstrangeiro/classTrabEstrang",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_CCTRAE", &(cAlias + "->" + cAlias + "_CCTRAE") )
	EndIF
	//--------------

	//**************
	//eSocial/.../infoDeficiencia
	//**************
	if oDados:XPathHasNode(cCabecTrab + "/infoDeficiencia/defFisica")
		aAdd( aRull, { cAlias + "_DEFFIS", xFunTrcSN( TAFExisTag( cCabecTrab + "/infoDeficiencia/defFisica" ) ,2),"C", .T.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DEFFIS", &(cAlias + "->" + cAlias + "_DEFFIS") )
	EndIF
	if oDados:XPathHasNode(cCabecTrab + "/infoDeficiencia/defVisual")
		aAdd( aRull, { cAlias + "_DEFVIS", xFunTrcSN( TAFExisTag( cCabecTrab + "/infoDeficiencia/defVisual" ) ,2),"C", .T.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DEFVIS", &(cAlias + "->" + cAlias + "_DEFVIS") )
	EndIF
	if oDados:XPathHasNode(cCabecTrab + "/infoDeficiencia/defAuditiva")
		aAdd( aRull, { cAlias + "_DEFAUD", xFunTrcSN( TAFExisTag( cCabecTrab + "/infoDeficiencia/defAuditiva" ) ,2),"C", .T.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DEFAUD", &(cAlias + "->" + cAlias + "_DEFAUD") )
	EndIF
	if oDados:XPathHasNode(cCabecTrab + "/infoDeficiencia/defMental")
		aAdd( aRull, { cAlias + "_DEFMEN", xFunTrcSN( TAFExisTag( cCabecTrab + "/infoDeficiencia/defMental" ) ,2),"C", .T.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DEFMEN", &(cAlias + "->" + cAlias + "_DEFMEN") )
	EndIF
	if oDados:XPathHasNode(cCabecTrab + "/infoDeficiencia/defIntelectual")
		aAdd( aRull, { cAlias + "_DEFINT", xFunTrcSN( TAFExisTag( cCabecTrab + "/infoDeficiencia/defIntelectual" ) ,2),"C", .T.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DEFINT", &(cAlias + "->" + cAlias + "_DEFINT") )
	EndIF
	if oDados:XPathHasNode(cCabecTrab + "/infoDeficiencia/reabReadap")
		aAdd( aRull, { cAlias + "_REABIL", xFunTrcSN( TAFExisTag( cCabecTrab + "/infoDeficiencia/reabReadap" ) ,2),"C", .T.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_REABIL", &(cAlias + "->" + cAlias + "_REABIL") )
	EndIF
	if oDados:XPathHasNode(cCabecTrab + "/infoDeficiencia/infoCota")
		aAdd( aRull, { cAlias + "_INFCOT", xFunTrcSN( TAFExisTag( cCabecTrab + "/infoDeficiencia/infoCota" ) ,2),"C", .T.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_INFCOT", &(cAlias + "->" + cAlias + "_INFCOT") )
	EndIF
	if oDados:XPathHasNode(cCabecTrab + "/infoDeficiencia/observacao")
		aAdd( aRull, { cAlias + "_OBSDEF", cCabecTrab + "/infoDeficiencia/observacao" ,"M", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_OBSDEF", &(cAlias + "->" + cAlias + "_OBSDEF") )
	EndIF
	//--------------

	//*****************
	//eSocial/.../aposentadoria
	//*****************
	If cLayout == "2100" .or. cLayout == "2200" .or. cLayout == "2205"
		if oDados:XPathHasNode(cCabecTrab + "/aposentadoria/trabAposent")
			aAdd( aRull, { cAlias + "_APOSEN", xFunTrcSN( TAFExisTag( cCabecTrab + "/aposentadoria/trabAposent" ) ,2), "C", .T.} )
		ElseIf lTransmit
			oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_APOSEN", &(cAlias + "->" + cAlias + "_APOSEN") )
		EndIF
	EndIf
	//----------------------

	//****************
	//eSocial/.../contato
	//****************
	if oDados:XPathHasNode(cCabecTrab + "/contato/fonePrinc")
		aTelPrincip := xTafSplit( cCabecTrab + "/contato/fonePrinc", {3,13} )
		cDDDPrincip := aTelPrincip[1]
		cTelPrincip := aTelPrincip[2]
		
		If Substr(cDDDPrincip,1,1) <> "0"
		 	cDDDPrincip := "0" + Substr(cDDDPrincip,1,2)
		 	cTelPrincip := xTafSplit( cCabecTrab + "/contato/fonePrinc", {2,13} )[2]
		EndIf
		
		aAdd( aRull, { cAlias + "_DDDFPR", cDDDPrincip , "C", .T.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DDDFPR", &(cAlias + "->" + cAlias + "_DDDFPR") )
	EndIF
	if oDados:XPathHasNode(cCabecTrab + "/contato/fonePrinc")
			aAdd( aRull, { cAlias + "_FONPRC", cTelPrincip, "C", .T.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_FONPRC", &(cAlias + "->" + cAlias + "_FONPRC") )
	EndIF
	if oDados:XPathHasNode(cCabecTrab + "/contato/foneAlternat")
		aTelAlter := xTafSplit( cCabecTrab + "/contato/foneAlternat", {3,13} )
		cDDDAlter := aTelAlter[1]
		cTelAlter := aTelAlter[2]
		
		If Substr(cDDDAlter,1,1) <> "0" 
			cDDDAlter := "0" + Substr(cDDDAlter,1,2)
			cTelAlter := xTafSplit( cCabecTrab + "/contato/foneAlternat", {2,13} )[2]
		EndIf
		
		aAdd( aRull, { cAlias + "_DDDFAL", cDDDAlter, "C", .T.} ) 
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_DDDFAL", &(cAlias + "->" + cAlias + "_DDDFAL") )
	EndIF
	if oDados:XPathHasNode(cCabecTrab + "/contato/foneAlternat")
		aAdd( aRull, { cAlias + "_FONALT", cTelAlter, "C", .T.} ) 
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_FONALT", &(cAlias + "->" + cAlias + "_FONALT") )
	EndIF
	if oDados:XPathHasNode(cCabecTrab + "/contato/emailPrinc")
		aAdd( aRull, { cAlias + "_EMAILP", cCabecTrab + "/contato/emailPrinc", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_EMAILP", &(cAlias + "->" + cAlias + "_EMAILP") )
	EndIF
	if oDados:XPathHasNode(cCabecTrab + "/contato/emailAlternat")
		aAdd( aRull, { cAlias + "_EMAILA", cCabecTrab + "/contato/emailAlternat", "C", .F.} )
	ElseIf lTransmit
		oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_EMAILA", &(cAlias + "->" + cAlias + "_EMAILA") )
	EndIF
	//---------------
EndIf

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

Local cCmpsNoUpd  := "|C9V_FILIAL|C9V_ID|C9V_VERSAO|C9V_NOMEVE|C9V_VERANT|C9V_PROTUL|C9V_PROTPN|C9V_EVENTO|C9V_STATUS|C9V_ATIVO|"

Local nI          := 0
Local nJ          := 0

Local lRet        := .F.
Local lTransmit	  := .F.

Local aIncons     := {}
Local aRulesCad   := {}
Local aRulesVinc  := {}
Local aChave      := {}

Local oModel      := Nil
Local nIndChv     := 10
Local nSeqErrGrv  := 0

Local cCabecTrab  := "/eSocial/evtCadInicial/trabalhador"
Local cCabecVinc  := "/eSocial/evtCadInicial/vinculo"

Local cT2EPath    := ""
Local cCRQPath    := ""
Local cT3LPath    := ""

Local cMatTrab    := ""
Local cCPF        := ""
Local cEnter	  := Chr(13) + Chr(10)
Local cMensagem   := ""
Local cInconMsg   := ""
Local cFilTaf     := ""
Local cChvTrab    := C9V->C9V_ID + '1'
Local lAltPend    := .F. //Indica se existe uma alteração pendente.

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.

Private oDados    := {}

Default cLayout   := "2100"
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil

If !TafVldAmb("2") 
	
	cMensagem := STR0062 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)
	
Else
	
	cFilTaf		:= FTafGetFil( cFilEv , @aIncons , "C9V" )
	oDados := oXML
	If oDados:XPathHasNode( cCabecVinc + "/matricula"  )
		cMatTrab := oDados:XPathGetNodeValue( cCabecVinc + "/matricula" )
	EndIf
	
	If oDados:XPathHasNode( cCabecTrab + "/cpfTrab"  )
		cCPF	  := oDados:XPathGetNodeValue( cCabecTrab + "/cpfTrab" )
	EndIf
	
	aAdd( aChave, {"C", "C9V_CPF", cCPF, .T. } )
	aAdd( aChave, {"C", "C9V_MATRIC", cMatTrab, .T. } )
	aAdd( aChave, {"C", "C9V_NOMEVE", "S2100", .T. } )
	
	cChave	:= Padr( aChave[ 1, 3 ], Tamsx3( aChave[ 1, 2 ])[1] ) + Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1] ) + Padr( aChave[ 3, 3 ], Tamsx3( aChave[ 3, 2 ])[1] )
	
	//Verifica se o evento ja existe na base
	dbSelectArea("C9V")
	("C9V")->( DbSetOrder( nIndChv ) )
	If ("C9V")->( MsSeek(cFilTaf + cChave + '1' ) )
		nOpc := 4
		lTransmit 	:= IIF(C9V->C9V_STATUS == '4',.T.,.F.)
		
		//=======================================================================================================+
		// Posiciona no último evento de alteração (2205) ativo para este trabalhador.                          ||
		// Retorna .F. se não encontrar um registro de alteração ativo para este trabalhador e .T. SE encontrar ||
		//=======================================================================================================+
		IF RetUltAtivo('T1U',cChvTrab,2)
			If T1U->T1U_STATUS <> '4'
				Aadd( aIncons, "ERRO19")
				lAltPend := .T.
			Endif	
		EndIf
		
		if !lAltPend
			//=======================================================================================================+
			// Posiciona no último evento de alteração (2206) ativo para este trabalhador.                          ||
			// Retorna .F. se não encontrar um registro de alteração ativo para este trabalhador e .T. SE encontrar ||
			//=======================================================================================================+
			IF RetUltAtivo('T1V',cChvTrab,2)
				If T1V->T1V_STATUS <> '4'
					Aadd( aIncons, "ERRO19")
					lAltPend := .T.
				Endif	
			EndIf
		Endif	 
	EndIf
	
	Begin Transaction
		
		IF !lAltPend //Continua o processo de integração apenas se não houver nenhum evento de alteração pendente.
			//Funcao para validar se a operacao desejada pode ser realizada
			If FTafVldOpe( "C9V", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA256", cCmpsNoUpd )      
				
				//Caso se trate de uma inclusao/retificação gravo o tipo do evento na tabela C9V
				oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2100" )							
	
				//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
				aRulesCad := FRulCad( cCabecTrab, cLayout, ,cCabecVinc, @cInconMsg, @nSeqErrGrv, lTransmit, oModel )
		
				//Carrego array com os campos De/Para de gravacao das informacoes ( Vínculo )
				aRulesVinc := FRulVinc( cCabecVinc, cLayout, ,@cInconMsg, @nSeqErrGrv, lTransmit, oModel)	
												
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
					//***********
					//Dependentes
					//***********
					cT2EPath := cCabecTrab + "/dependente[1]" 
					
					If nOpc == 4 .and. oDados:XPathHasNode( cT2EPath )
						For nJ := 1 to oModel:GetModel( "MODEL_T2E" ):Length()
							oModel:GetModel( "MODEL_T2E" ):GoLine(nJ)
							oModel:GetModel( "MODEL_T2E" ):DeleteLine()
						Next nJ
					EndIf
	
					//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Dependentes )
					nJ := 1
					While oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ)+ "]" )
						If nOpc == 4 .or. nJ > 1
							oModel:GetModel( "MODEL_T2E" ):lValid:= .T.
							oModel:GetModel( "MODEL_T2E" ):AddLine()
						EndIf
	
						oModel:LoadValue( "MODEL_T2E", "T2E_IDDEP" , StrZero(nJ,6) )
	 					
	 					if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/tpDep")
		 					oModel:LoadValue( "MODEL_T2E", "T2E_TPDEP" , FGetIdInt( "tpDep", "", cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/tpDep",,,,@cInconMsg, @nSeqErrGrv))
	 					ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T2E", "T2E_TPDEP" , T2E->T2E_TPDEP ) 					
	 					EndIf
		 				if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/nmDep")
		 					oModel:LoadValue( "MODEL_T2E", "T2E_NOMDEP", FTafGetVal( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/nmDep", "C", .F., @aIncons, .F. ) )
		 				ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T2E", "T2E_NOMDEP" , T2E->T2E_NOMDEP ) 					
	 					EndIf
		 				if oDados:XPathHasNode( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/dtNascto")
		 					oModel:LoadValue( "MODEL_T2E", "T2E_DTNASC", FTafGetVal( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/dtNascto", "D", .F., @aIncons, .F. ) )
		 				ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T2E", "T2E_DTNASC" , T2E->T2E_DTNASC ) 					
	 					EndIf
		 				if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/cpfDep")
		 					oModel:LoadValue( "MODEL_T2E", "T2E_CPFDEP", FTafGetVal( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/cpfDep", "C", .F., @aIncons, .F. ) )
		 				ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T2E", "T2E_CPFDEP" , T2E->T2E_CPFDEP ) 					
	 					EndIf
		 				if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depIRRF")
		 					oModel:LoadValue( "MODEL_T2E", "T2E_DEPIRF", FTafGetVal( xFunTrcSN( TAFExisTag( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depIRRF" ) ,2) , "C", .T., @aIncons, .F. ) )
		 				ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T2E", "T2E_DEPIRF" , T2E->T2E_DEPIRF ) 					
	 					EndIf
		 				if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depSF")
		 					oModel:LoadValue( "MODEL_T2E", "T2E_DEPSFA", FTafGetVal( xFunTrcSN( TAFExisTag( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depSF"   ) ,2) , "C", .T., @aIncons, .F. ) )
		 				ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T2E", "T2E_DEPSFA" , T2E->T2E_DEPSFA ) 					
	 					EndIf
						if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depPlan")
		 					oModel:LoadValue( "MODEL_T2E", "T2E_DPPLPS", FTafGetVal( xFunTrcSN( TAFExisTag( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depPlan"  ) ,2) , "C", .T., @aIncons, .F. ) )
		 				ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T2E", "T2E_DPPLPS" , T2E->T2E_DPPLPS ) 					
	 					EndIf
						if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/incTrab")
		 					oModel:LoadValue( "MODEL_T2E", "T2E_INCTRB", FTafGetVal( xFunTrcSN( TAFExisTag( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/incTrab"  ) ,2) , "C", .T., @aIncons, .F. ) )
		 				ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T2E", "T2E_INCTRB" , T2E->T2E_INCTRB ) 					
	 					EndIf
						nJ ++
					EndDo
					//----------
					
					//***********
					//Hora Contratual
					//***********		
					//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Cadastro de Hora Contratual )
					
					cCRQPath := cCabecVinc + "/infoContrato/horContratual/horario[1]" 
	
					If nOpc == 4 .and. oDados:XPathHasNode( cCRQPath )
						For nJ := 1 to oModel:GetModel( "MODEL_CRQ" ):Length()
							oModel:GetModel( "MODEL_CRQ" ):GoLine(nJ)
							oModel:GetModel( "MODEL_CRQ" ):DeleteLine()
						Next nJ
					EndIf							
	
					//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Hora Contratual )
					nJ := 1
					While oDados:XPathHasNode( cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nJ)+ "]" )
						If nOpc == 4 .or. nJ > 1
							oModel:GetModel( "MODEL_CRQ" ):lValid:= .T.
							oModel:GetModel( "MODEL_CRQ" ):AddLine()
						EndIf
						
						if oDados:XPathHasNode( cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/dia" )
		 					oModel:LoadValue( "MODEL_CRQ", "CRQ_CODDIA", FTafGetVal( cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/dia", "C", .F., @aIncons, .F. ) )
						ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_CRQ", "CRQ_CODDIA" , CRQ->CRQ_CODDIA ) 					
	 					EndIf
						
						if oDados:XPathHasNode( cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/codHorContrat" )
							oModel:LoadValue( "MODEL_CRQ", "CRQ_CODHOR" , FGetIdInt( "codHorContrat", "", cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/codHorContrat",,,,@cInconMsg, @nSeqErrGrv)) 					
						ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_CRQ", "CRQ_CODHOR" , CRQ->CRQ_CODHOR ) 					
	 					EndIf
						nJ ++
					EndDo		
					//---------
									
					//***********
					//Trabalhador Substituido
					//***********	
					cT3LPath := cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTrabSubstituido[1]" 
	
					If nOpc == 4 .and. oDados:XPathHasNode( cT3LPath )
						For nJ := 1 to oModel:GetModel( "MODEL_T3L" ):Length()
							oModel:GetModel( "MODEL_T3L" ):GoLine(nJ)
							oModel:GetModel( "MODEL_T3L" ):DeleteLine()
						Next nJ
					EndIf							
	
					//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Trabalhador Substituido )
					nJ := 1
					While oDados:XPathHasNode( cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTrabSubstituido[" + cValToChar(nJ)+ "]" )
						If nOpc == 4 .or. nJ > 1
							oModel:GetModel( "MODEL_T3L" ):lValid:= .T.
							oModel:GetModel( "MODEL_T3L" ):AddLine()
						EndIf
					
	 					if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTrabSubstituido[" + cValToChar(nJ) + "]/cpfTrabSubst")
	 						oModel:LoadValue( "MODEL_T3L", "T3L_CPF", FTafGetVal( cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTrabSubstituido[" + cValToChar(nJ) + "]/cpfTrabSubst",  "C", .F., @aIncons, .F. ) )
						ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T3L", "T3L_CPF" , T3L->T3L_CPF ) 					
	 					EndIf
						if oDados:XPathHasNode(cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTrabSubstituido[" + cValToChar(nJ) + "]/matricTrabSubst")
							oModel:LoadValue( "MODEL_T3L", "T3L_MATRIC", FTafGetVal( cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTrabSubstituido[" + cValToChar(nJ) + "]/matricTrabSubst", "C", .F., @aIncons, .F. ) ) 					
						ElseIf lTransmit
	 						oModel:LoadValue( "MODEL_T3L", "T3L_MATRIC" , T3L->T3L_MATRIC ) 					
	 					EndIf
						nJ ++
					EndDo		
					
					//-----------
					
				EndIf
	
				///ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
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
				
				fwFormCancel( oModel )
				FreeObj( oModel )

			EndIf
		Endif
	End Transaction
	
	//Zerando os arrays e os Objetos utilizados no processamento
	
	aSize( aRulesCad, 0 )
	aRules := Nil
	
	aSize( aRulesVinc, 0 )
	aRules := Nil
	
	aSize( aChave, 0 )
	aChave := Nil
	
	oModel := Nil

Endif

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

Local cXml			:= ""
Local cReg			:= "CadInicial"
Local cLayout		:= "2100"
Default lJob		:= .F.


cXml += FGetCad( cLayout, "C9V")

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

Funcao para estrutura dos dados de cadastro do Xml 2100, 2200 e 2205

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
Function FGetCad( cLayout, cAlias, cAliasDep )

Local cXml		:= ""
Local cTagTrab	:= ""
Local cCmpCEP	:= ""
Local cPais		:= ""
Local lExistDep	:= .F.
Local cAuxUf	:= ""
Local cXmlDocs	:= ""
Local cDDDPrincip   := ""
Local cDDDAlter  	:= ""

Default cAliasDep	:= "T2E"

If cLayout == "2205"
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

DBSelectArea( cAliasDep )
(cAliasDep)->( DBSetOrder( 1 ))

DBSelectArea( "CMI" )
CMI->( DBSetOrder( 1 ))


If cLayout == "2205"
	cXml += "<ideTrabalhador>"	
	cXml +=	 xTafTag( "cpfTrab", (cAlias)->&( cAlias + "_CPF" ) )
	cXml += "</ideTrabalhador>"	
	cXml += "<alteracao>"
	cXml += 	xTafTag("dtAlteracao",(cAlias)->&( cAlias + "_DTALT" ) )
EndIf

cXml +=	"<" + cTagTrab + ">"
If cLayout == "2100" .OR. cLayout == "2200" .OR. cLayout == "2300" .OR. cLayout == "2306"
	cXml +=	 xTafTag( "cpfTrab", (cAlias)->&( cAlias + "_CPF" ) )
EndIf
If cLayout == "2205" .OR. cLayout == "2300" .OR. cLayout == "2306"  
	cXml +=	 xTafTag("nisTrab",(cAlias)->&( cAlias + "_NIS" ),,.T. )
Else
	cXml +=	 xTafTag("nisTrab",(cAlias)->&( cAlias + "_NIS" ))
EndIf
If cLayout <> "2206" .And. cLayout <> "2306"  
	cXml +=	 xTafTag("nmTrab"	,FwCutOff((cAlias)->&( cAlias + "_NOME" ), .T.) )
	cXml +=	 xTafTag("sexo"	  	,(cAlias)->&( cAlias + "_SEXO" ) )
	cXml +=	 xTafTag("racaCor"	,(cAlias)->&( cAlias + "_RCCOR" ) )
	cXml +=	 xTafTag("estCiv"	,(cAlias)->&( cAlias + "_ESTCIV" ),,.T. )
	cXml +=	 xTafTag("grauInstr",Posicione("CMH",1,xFilial("CMH") + (cAlias)->&( cAlias + "_GRINST" ),"CMH_CODIGO"))
	If cLayout <> "2200"
		cXml +=	 xTafTag("nmSoc"	,FwCutOff((cAlias)->&( cAlias + "_NOMSOC" ), .T.),,.T. )
	Else
		cXml +=	 xTafTag("indPriEmpr",xFunTrcSN((cAlias)->&( cAlias + "_PRIEMP" ),1) )
		cXml +=	 xTafTag("nmSoc"	,FwCutOff((cAlias)->&( cAlias + "_NOMSOC" ), .T.),,.T. )
	Endif
Endif


If cLayout == "2100" .or. cLayout == "2200" .or. cLayout == "2300" 
	cXml +=	 "<nascimento>"
	cXml +=	 	xTafTag("dtNascto",(cAlias)->&( cAlias + "_DTNASC" ))
	If C09->(MsSeek(xFilial("C09") + (cAlias)->&( cAlias + "_CODUF" )))
		If C07->(MsSeek(xFilial("C07") + (cAlias)->&( cAlias + "_CODMUN" )))
			cXml +=	xTafTag("codMunic",C09->C09_CODIGO+C07->C07_CODIGO,,.T.)
		EndIf
		cXml +=	xTafTag("uf",C09->C09_UF,,.T.)
	EndIf
	
	cXml +=		xTafTag("paisNascto",Posicione("C08",3,xFilial("C08") + (cAlias)->&( cAlias + "_CODPAI" ),"C08_PAISSX"))
	cXml +=		xTafTag("paisNac"	,Posicione("C08",3,xFilial("C08") + (cAlias)->&( cAlias + "_PAINAC" ),"C08_PAISSX"))
	cXml +=		xTafTag("nmMae"		,FwCutOff((cAlias)->&( cAlias + "_NOMMAE" ), .T.),,.T. )
	cXml +=		xTafTag("nmPai"		,FwCutOff((cAlias)->&( cAlias + "_NOMPAI" ), .T.),,.T. )
	cXml +=	"</nascimento>"
EndIf
If C09->(MsSeek(xFilial("C09") + (cAlias)->&( cAlias + "_UFCTPS" ) ) )
	cAuxUf := C09->C09_UF
Else
	cAuxUf := (cAlias)->&( cAlias + "_UFCTPS" )
EndIf

xTafTagGroup("CTPS"		,{{"nrCtps"			,(cAlias)->&( cAlias + "_NRCTPS" )  ,,.F.};
						, {"serieCtps"		,(cAlias)->&( cAlias + "_SERCTP" )	,,.F.};
						, {"ufCtps"			,AllTrim(cAuxUf)					,,.F.}};
						, @cXmlDocs)

xTafTagGroup("RIC"		,{{"nrRic"			,(cAlias)->&( cAlias + "_NRRIC" ) 	,,.F.};
						, {"orgaoEmissor"	,(cAlias)->&( cAlias + "_OREMRI" )	,,.F.};
						, {"dtExped"		,(cAlias)->&( cAlias + "_DTEXRI" )	,,.T.}};
						, @cXmlDocs)

xTafTagGroup("RG"		,{{"nrRg"			,(cAlias)->&( cAlias + "_NRRG" ) 	,,.F.};
						, {"orgaoEmissor"	,(cAlias)->&( cAlias + "_OREMRG" )	,,.F.};
						, {"dtExped"		,(cAlias)->&( cAlias + "_DTEMRG" )	,,.T.}};
						, @cXmlDocs)

xTafTagGroup("RNE"	,{{"nrRne"				,(cAlias)->&( cAlias + "_NRRNE" ) 	,,.F.};
						, {"orgaoEmissor"	,(cAlias)->&( cAlias + "_OREMRN" )	,,.F.};
						, {"dtExped"		,(cAlias)->&( cAlias + "_DTEMRN" )	,,.T.}};
						, @cXmlDocs)

xTafTagGroup("OC"		,{{"nrOc"			,(cAlias)->&( cAlias + "_NUMOC" ) 	,,.F.};
						, {"orgaoEmissor"	,(cAlias)->&( cAlias + "_OREMOC" )	,,.F.};
						, {"dtExped"		,(cAlias)->&( cAlias + "_DTEXOC" )	,,.T.};
						, {"dtValid"		,(cAlias)->&( cAlias + "_DTVLOC" )	,,.T.}};
						, @cXmlDocs)
						
cAuxUf := Posicione("C09",3,xFilial("C09")+(cAlias)->&( cAlias + "_UFCNH" ),"C09_UF")

xTafTagGroup("CNH"		,{{"nrRegCnh"		,(cAlias)->&( cAlias + "_NRCNH" ) 						,,.F.};
						, {"dtExped"		,(cAlias)->&( cAlias + "_DTEXCN" )						,,.T.};
						, {"ufCnh"			, AllTrim(cAuxUf)										,,.F.};
						, {"dtValid"		,(cAlias)->&( cAlias + "_DTVLCN" )						,,.F.};
						, {"dtPriHab"		,(cAlias)->&( cAlias + "_DTPCNH" )						,,.T.};
						, {"categoriaCnh"	,xFunTrCNH( (cAlias)->&( cAlias + "_CATCNH" ), 1)		,,.F.}};
						, @cXmlDocs)

If !Empty(cXmlDocs)
	cXml += "<documentos>"
	cXml += cXmlDocs
	cXml += "</documentos>"
EndIf
cXml +=		"<endereco>"

cPais := Posicione("C08",3,xFilial("C08") + (cAlias)->&( cAlias + "_PAIS" ), "C08_PAISSX")

If !Empty(cPais)
	cCmpCEP := StrTran( (cAlias)->&( cAlias + "_CEP" ), "-", "" )
		
	If cPais == "105"
		cXml +=	"<brasil>"
		If C06->(MsSeek(xFilial("C06") + (cAlias)->&( cAlias + "_TPLOGR" ) ) )
			cXml +=		xTafTag("tpLograd"		,C06->C06_CESOCI)
		EndIf
		cXml +=			xTafTag("dscLograd"		,FwCutOff((cAlias)->&( cAlias + "_LOGRAD" ), .T.) )
		cXml +=			xTafTag("nrLograd"		,(cAlias)->&( cAlias + "_NRLOG" ) )
		cXml +=			xTafTag("complemento"	,FwCutOff((cAlias)->&( cAlias + "_COMLOG" ), .T.),,.T. )
		cXml +=			xTafTag("bairro"		,FwCutOff((cAlias)->&( cAlias + "_BAIRRO" ), .T.),,.T. )	
		cXml +=			xTafTag("cep"			,cCmpCEP)
		If C07->(MsSeek(xFilial("C07") + (cAlias)->&( cAlias + "_MUN" ) ) )
			If C09->(MsSeek(xFilial("C09") + C07->C07_UF))
				cXml +=	xTafTag("codMunic"		,C09->C09_CODIGO+C07->C07_CODIGO)
				cXml +=	xTafTag("uf"			,C09->C09_UF)
			EndIf
		EndIf
		cXml +=	"</brasil>"
	Else
		cXml +=	"<exterior>"
		cXml +=			xTafTag("paisResid"		,Posicione("C08",3,xFilial("C08") + (cAlias)->&( cAlias + "_PAIS" ),"C08_PAISSX"))
		cXml +=			xTafTag("dscLograd"		,FwCutOff((cAlias)->&( cAlias + "_LOGRAD" ), .T.) )
		cXml +=			xTafTag("nrLograd"		,(cAlias)->&( cAlias + "_NRLOG" ) )
		cXml +=			xTafTag("complemento"	,FwCutOff((cAlias)->&( cAlias + "_COMLOG" ), .T.),,.T. )
		cXml +=			xTafTag("bairro"		,FwCutOff((cAlias)->&( cAlias + "_BAIRRO" ), .T.),,.T. )
		cXml +=			xTafTag("nmCid"			,FwCutOff((cAlias)->&( cAlias + "_NOMCID" ), .T.) )
		cXml +=			xTafTag("codPostal" 	,cCmpCEP,,.T. )
		cXml += 	"</exterior>"
	EndIf
EndIf
cXml +=		"</endereco>"
xTafTagGroup("trabEstrangeiro"	,{{"dtChegada"				,(cAlias)->&( cAlias + "_DTCHEG" ) 															,,.F.};
									, {"classTrabEstrang"	,Posicione("T13",1,xFilial("T13")+(cAlias)->&( cAlias + "_CCTRAE" ),"T13_CODIGO")			,,.F.};
									, {"casadoBr"			,xFunTrcSN((cAlias)->&( cAlias + "_CASBRA" ),1)												,,.F.};
									, {"filhosBr"			,xFunTrcSN((cAlias)->&( cAlias + "_FILBRA" ),1)												,,.F.}};
									, @cXml)
									
xTafTagGroup("infoDeficiencia"	,{{"defFisica"				,xFunTrcSN((cAlias)->&( cAlias + "_DEFFIS" ),1) 							,,.F.};
									, {"defVisual"			,xFunTrcSN((cAlias)->&( cAlias + "_DEFVIS" ),1)								,,.F.};
									, {"defAuditiva"		,xFunTrcSN((cAlias)->&( cAlias + "_DEFAUD" ),1)								,,.F.};
									, {"defMental"			,xFunTrcSN((cAlias)->&( cAlias + "_DEFMEN" ),1)								,,.F.};
									, {"defIntelectual"		,xFunTrcSN((cAlias)->&( cAlias + "_DEFINT" ),1)								,,.F.};
									, {"reabReadap"			,xFunTrcSN((cAlias)->&( cAlias + "_REABIL" ),1)								,,.F.};
									, {"infoCota"			,xFunTrcSN((cAlias)->&( cAlias + "_INFCOT" ),1)								,,.T.};
									, {"observacao"			,FwCutOff(SubStr(AllTrim( (cAlias)->&( cAlias + "_OBSDEF" ) ),1,255), .T.)	,,.T.}};
									, @cXml)

If (cAliasDep)->(MsSeek(xFilial(cAliasDep) + (cAlias)->( &( cAlias + "_ID") + &( cAlias + "_VERSAO" ) ) ) )

	While (cAliasDep)->(!Eof()) .and. (cAliasDep)->(&(cAliasDep + "_FILIAL") + &(cAliasDep + "_ID") + &(cAliasDep + "_VERSAO")) == xFilial(cAliasDep) + (cAlias)->( &( cAlias + "_ID" ) + &( cAlias + "_VERSAO" ) )
		cXml +=	"<dependente>"
	
		If CMI->(MsSeek(xFilial("CMI") + (cAliasDep)->&(cAliasDep + "_TPDEP")))
			cXml +=	xTafTag("tpDep",CMI->CMI_CODIGO)
		EndIf
	
		cXml +=		xTafTag("nmDep"		,FwCutOff((cAliasDep)->&(cAliasDep + "_NOMDEP"), .T.))
		cXml +=		xTafTag("dtNascto"	,(cAliasDep)->&(cAliasDep + "_DTNASC"))
		cXml +=		xTafTag("cpfDep"	,(cAliasDep)->&(cAliasDep + "_CPFDEP"),,.T.)
		cXml +=		xTafTag("depIRRF"	,xFunTrcSN((cAliasDep)->&(cAliasDep + "_DEPIRF"),1))
		cXml +=		xTafTag("depSF"		,xFunTrcSN((cAliasDep)->&(cAliasDep + "_DEPSFA"),1))
		cXml +=		xTafTag("depPlan"	,xFunTrcSN((cAliasDep)->&(cAliasDep + "_DPPLPS"),1))
		cXml +=		xTafTag("incTrab"	,xFunTrcSN((cAliasDep)->&(cAliasDep + "_INCTRB"),1))
	
		cXml +=	"</dependente>"
		(cAliasDep)->(DBSkip())
	EndDo

EndIf

If cLayout $ "2100|2200|2205|"
	If !Empty((cAlias)->&( cAlias + "_APOSEN" ))
		cXml +=		"<aposentadoria>"
		cXml +=			xTafTag("trabAposent",xFunTrcSN((cAlias)->&( cAlias + "_APOSEN" ), 1) )
		cXml +=		"</aposentadoria>"
	EndIf
EndIf

If !Empty((cAlias)->&( cAlias + "_DDDFPR" ))
	cDDDPrincip := (cAlias)->&( cAlias + "_DDDFPR" )
	cDDDPrincip := IIF( Substr(cDDDPrincip,1,1) <> "0", "0" + Substr(cDDDPrincip,1,2), cDDDPrincip)
EndIf

If !Empty((cAlias)->&( cAlias + "_DDDFAL" ))
	cDDDAlter := (cAlias)->&( cAlias + "_DDDFAL" )
	cDDDAlter := IIF( Substr(cDDDAlter,1,1) <> "0", "0" + Substr(cDDDAlter,1,2), cDDDAlter)
EndIf

xTafTagGroup("contato"		,{{"fonePrinc"			,AllTrim(cDDDPrincip) + (cAlias)->&( cAlias + "_FONPRC" )								,,.T.};
							, {"foneAlternat"		,AllTrim(cDDDAlter)   + (cAlias)->&( cAlias + "_FONALT" )								,,.T.};
							, {"emailPrinc"			,FwCutOff((cAlias)->&( cAlias + "_EMAILP" ), .T.)										,,.T.};
							, {"emailAlternat"		,FwCutOff((cAlias)->&( cAlias + "_EMAILA" ), .T.)										,,.T.}};
							, @cXml)

cXml +=	"</" + cTagTrab + ">"

If cLayout == "2205"
	cXml += "</alteracao>"
EndIf

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} FGetVinc

Funçao para estrutura dos dados de vinculo do Xml 2100, 2200 e 2206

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
Function FGetVinc( cLayout, cAlias, cAliasHora )

Local cXml			:= ""
Local cMatric		:= ""
Local cChaveHora 	:= ""
Local cChaveHrCo 	:= ""
Local cXmlCelet		:= ""
Local cXmlFGTS		:= ""
Local cXmlTrabT		:= ""
Local cXmlTomSrv	:= ""
Local cXmlEstbV		:= ""
Local cXmlTrabS		:= ""
Local cXmlApren		:= ""
Local cXmlProcJ		:= ""
Local cXmlRemun  	:= ""
Local cXmlDuracao 	:= ""
Local cCodMun		:= ""
Local cCodUF		:= ""
Local cXmlLocTG 	:= ""
Local cXmlLocTD 	:= ""
Local cXmlLocTrab	:= ""
Local cXmlHrCont 	:= "" 
Local cXmlHorar		:= ""
Local cXmlFSind		:= ""
Local cXmlAlvJud 	:= ""
Local cXmlFSind		:= ""
Local cXmlSrvPub	:= ""


Default cAliasHora	:= "CRQ"

DBSelectArea("CUP")
CUP->(DBSetOrder(1))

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

DBSelectArea( cAliasHora )
(cAliasHora)->( DBSetOrder( 1 ))

DBSelectArea( "T3L" )
T3L->( DBSetOrder( 1 ))

DBSelectArea( "C07" )
C07->( DBSetOrder( 3 ))

CUP->(MsSeek(xFilial("CUP")+C9V->C9V_ID+C9V->C9V_VERSAO)) 

If cLayout == "2206"
	
//********************
//ideVinculo
//********************
	cXml += "<ideVinculo>"
	cXml +=		xTafTag("cpfTrab"		,(cAlias)->&( cAlias + "_CPF" ))
	cXml +=		xTafTag("nisTrab"		,(cAlias)->&( cAlias + "_NIS" ))
	cXml +=		xTafTag("matricula" 	,(cAlias)->&( cAlias + "_MATRIC" ) )
	cXml += "</ideVinculo>"
//--------------------

	cXml += "<altContratual>"

	cXml +=		xTafTag("dtAlteracao"	,(cAlias)->&( cAlias + "_DTALT" ) )
	cXml +=		xTafTag("dtEf"       	,(cAlias)->&( cAlias + "_DTEF" ),,.T.)
	cXml +=		xTafTag("dscAlt"     	,FwCutOff((cAlias)->&( cAlias + "_DESALT" ), .T.),,.T. )

//********************
//vinculo
//********************
	cXml +=	"<vinculo>"
	cXml +=		xTafTag("tpRegTrab",(cAlias)->&( cAlias + "_TPREGT" ) )
	cXml +=		xTafTag("tpRegPrev",(cAlias)->&( cAlias + "_TPREGP" ) )
	cXml +=	"</vinculo>"
//--------------------	
	
Else

	cXml +=	"<vinculo>"
	cXml +=		xTafTag("matricula",IIF(cAlias == "CUP", C9V->C9V_MATRIC,(cAlias)->&( cAlias + "_MATRIC" ) ) )
	cXml +=		xTafTag("tpRegTrab",(cAlias)->&( cAlias + "_TPREGT" ) )
	cXml +=		xTafTag("tpRegPrev",(cAlias)->&( cAlias + "_TPREGP" ) )
	If cLayout == "2200"
		cXml +=		xTafTag("nrRecInfPrelim",(cAlias)->&( cAlias + "_RECEVT" ),,.T. )	
	EndIf
	
EndIf

/*+------------------------------------------------------------+
  | Data:09.05.2017	     	                 				 		|
  | Responsável: Evandro dos Santos Oliveira             		|
  | Descrição da Alteração: Inserido tratamento para geração  	|
  | de grupos e tags não obrigatórias; Os Grupos filhos foram	|
  | criados antes de seus pais para possibilitar a verificação	|
  | de existência dos mesmos e para permitir a inclusão na 		|
  | função xTafTagGroup responsavel por montar o grupo, seus	|
  | filhos e gerenciar a impressão ou não dos grupos/tags.		|
  +------------------------------------------------------------+*/ 
cXml +=		"<infoRegimeTrab>"

If cLayout == "2100" .Or. cLayout == "2200" 

	//Monta a tag infoCeletista (de baixo para cima) respeitando a obrigatoriedade dos grupos	
	T3L->(dbSetOrder(3))	
	If T3L->( MsSeek( xFilial( "T3L" ) + ('C9V')->( &( "C9V_ID") + &( "C9V_VERSAO" )+ &( "C9V_NOMEVE" ) ) ) )
		While T3L->(!Eof()) .And. T3L->( T3L_FILIAL + T3L_ID + T3L_VERSAO) == xFilial( "T3L" ) + ("C9V")->( &( "C9V_ID" ) + &( "C9V_VERSAO" ) )
			If !Empty(T3L->T3L_CPF)
				cXmlTrabS +=	"<ideTrabSubstituido>"
				cXmlTrabS +=		xTafTag("cpfTrabSubst",T3L->T3L_CPF)
				cXmlTrabS +=	"</ideTrabSubstituido>"
			EndIf
			T3L->(DBSkip())
		EndDo
	EndIf	

	xTafTagGroup("ideEstabVinc"			,{{"tpInsc"				,(cAlias)->&( cAlias + "_TPINTT"),,.F.};
										, {"nrInsc"				,(cAlias)->&( cAlias + "_NRINTT"),,.F.}};
										, @cXmlEstbV)	

	xTafTagGroup("aprend"				,{{"tpInsc"				,CUP->CUP_TPINAP,,.F.};
										, {"nrInsc"				,CUP->CUP_NRINAP,,.F.}};
										, @cXmlApren)	
										
	xTafTagGroup("ideTomadorServ"		,{{"tpInsc"				,(cAlias)->&( cAlias + "_TPINST"),,.F.};
										, {"nrInsc"				,(cAlias)->&( cAlias + "_NRINST"),,.F.}};
										, @cXmlTomSrv,{{"ideEstabVinc",cXmlEstbV,0}})								
	
	xTafTagGroup("trabTemporario"		,{{"hipLeg"				,(cAlias)->&( cAlias + "_MOTCON"),,.F.};
										, {"justContr"			,(cAlias)->&( cAlias + "_JUSHIP"),,.F.};
										, {"tpInclContr"		,(cAlias)->&( cAlias + "_TPINCL"),,.F.}};
										, @cXmlTrabT,{{"ideTomadorServ",cXmlTomSrv,1}, {"ideTrabSubstituido",cXmlTrabS,0}})													
										
	xTafTagGroup("FGTS"					,{{"opcFGTS"			,(cAlias)->&( cAlias + "_FGTSOP"),,.F.};
										, {"dtOpcFGTS"			,(cAlias)->&( cAlias + "_DTFGTS"),,.T.}};
										, @cXmlFGTS)
															
	xTafTagGroup("infoCeletista"		,{{"dtAdm"				,(cAlias)->&(cAlias + "_DTADMI"),,.F.};
										, {"tpAdmissao"			,(cAlias)->&(cAlias + "_TPADMI"),,.F.};
										, {"indAdmissao"		,(cAlias)->&(cAlias + "_INDADM"),,.F.};
										, {"tpRegJor"			,(cAlias)->&(cAlias + "_TPREGJ"),,.F.};
										, {"natAtividade"		,(cAlias)->&(cAlias + "_NATATV"),,.F.}; 
										, {"dtBase"				,(cAlias)->&(cAlias + "_DATAB" ),,.T.};
										, {"cnpjSindCategProf"	,(cAlias)->&(cAlias + "_CNPJCP"),,.F.}};
										, @cXmlCelet,{	{"FGTS",cXmlFGTS,1},{"trabTemporario",cXmlTrabT,0}})														
Else

	If !Empty((cAlias)->&(cAlias + "_JUSTPR"))
		cXmlTrabT :=	"<trabTemp>"
		cXmlTrabT +=		xTafTag("justProrr",(cAlias)->&( cAlias + "_JUSTPR" ) )
		cXmlTrabT +=	"</trabTemp>"
	EndIf

	xTafTagGroup("infoCeletista"		,{{"tpRegJor"			,(cAlias)->&(cAlias + "_TPREGJ"),,.F.};
										, {"natAtividade"		,(cAlias)->&(cAlias + "_NATATV"),,.F.}; 
										, {"dtBase"				,(cAlias)->&(cAlias + "_DATAB" ),,.T.};
										, {"cnpjSindCategProf"	,(cAlias)->&(cAlias + "_CNPJCP"),,.F.}};
										, @cXmlCelet,{{"trabTemporario",cXmlTrabT,0}})	
					
EndIf

cXml += cXmlCelet	

If cLayout == "2100" .OR. cLayout == "2200"
	If !Empty((cAlias)->&( cAlias + "_NPROJE" ))
		cXmlProcJ := "<infoDecJud>"
		cXmlProcJ += 	xTafTag("nrProcJud",(cAlias)->&( cAlias + "_NPROJE" ) ) 
		cXmlProcJ += "</infoDecJud>"
	EndIf
	
	xTafTagGroup("infoEstatutario"		,{{"indProvim"			,(cAlias)->&( cAlias + "_INDPRO"),,.F.};
										, {"tpProv"				,(cAlias)->&( cAlias + "_TIPPRO"),,.F.};
										, {"dtNomeacao"			,(cAlias)->&( cAlias + "_DTNOME"),,.F.};
										, {"dtPosse"			,(cAlias)->&( cAlias + "_DTPOSS"),,.F.};
										, {"dtExercicio"		,(cAlias)->&( cAlias + "_DTEXER"),,.F.};
										, {"tpPlanRP"			,(cAlias)->&( cAlias + "_TPLASM"),,.T.}};
										, @cXml,{{"infoDecJud"	,cXmlProcJ,0}})		
Else
	If !Empty((cAlias)->&( cAlias + "_TPLASM" ))
		cXml += "<infoEstatutario>"
		cXml += 	xTafTag("tpPlanRP",(cAlias)->&( cAlias + "_TPLASM" ) ) 
		cXml += "</infoEstatutario>"
	EndIf
EndIf
cXml += "</infoRegimeTrab>"

//Inicio <infoContrato>
If C07->( MsSeek(xFilial("C07") + (cAlias)->&(cAlias + "_CMUNTD")))
	cCodUF	 := C09->C09_UF
	If C09->(MsSeek(xFilial("C09") + C07->C07_UF))
		cCodMun := C09->C09_CODIGO + C07->C07_CODIGO
	EndIf
Else
	If 	Empty((cAlias)->&( cAlias + "_CMUNTD" ))
		cCodMun := (cAlias)->&(cAlias + "_CMUNTD")
	EndIf
	If 	Empty((cAlias)->&( cAlias + "_UFTRBD" ))
		cCodUF := (cAlias)->&(cAlias + "_UFTRBD")
	EndIf
EndIf	

xTafTagGroup("remuneracao"			,{{"vrSalFx"		,(cAlias)->&( cAlias + "_VLSLFX"),PesqPict( cAlias, cAlias + "_VLSLFX" ),.F.};
									, {"undSalFixo"		,(cAlias)->&( cAlias + "_UNSLFX"),,.F.};
									, {"dscSalVar"		,(cAlias)->&( cAlias + "_DESSVR"),,.T.}};
									, @cXmlRemun)	
									
xTafTagGroup("duracao"				,{{"tpContr"		,(cAlias)->&( cAlias + "_TPCONT" ),,.F.};
									, {"dtTerm"			,(cAlias)->&( cAlias + "_DTTERM" ),,.T.}};
									, @cXmlDuracao)	
									
xTafTagGroup("localTrabGeral"		,{{"tpInsc"			,(cAlias)->&( cAlias + "_TPINSC"),,.F.};
									, {"nrInsc"			,(cAlias)->&( cAlias + "_NRINSC"),,.F.};
									, {"descComp"		,FwCutOff((cAlias)->&( cAlias + "_DESLOT"), .T.)    ,,.T.}};
									, @cXmlLocTG)	
																	
xTafTagGroup("localTrabDom"			,{{"tpLograd"		,Posicione("C06",3,xFilial("C06")+(cAlias)->&( cAlias + "_TPLOGD" ),"C06_CESOCI"),,.F.};
									, {"dscLograd"		,FwCutOff((cAlias)->&( cAlias + "_DELOGD" ), .T.)	,,.F.};
									, {"nrLograd"		,(cAlias)->&( cAlias + "_NRLOGD" )	,,.F.};
									, {"complemento"	,FwCutOff((cAlias)->&( cAlias + "_COMLGD" ), .T.)	,,.T.};
									, {"bairro"			,FwCutOff((cAlias)->&( cAlias + "_BAIRTD" ), .T.)	,,.T.};
									, {"cep"			,(cAlias)->&( cAlias + "_CEPLTD" )	,,.F.};
									, {"codMunic"		,cCodMun							,,.F.};
									, {"uf"				,cCodUF								,,.F.}};
									, @cXmlLocTD)	
					
If !Empty(cXmlLocTG+cXmlLocTD)
	cXmlLocTrab := "<localTrabalho>"
	cXmlLocTrab += cXmlLocTG
	cXmlLocTrab += cXmlLocTD
	cXmlLocTrab += "</localTrabalho>"
EndIf

( cAliasHora )->(dbSetOrder(1))
If (cAliasHora)->( MsSeek( xFilial( cAliasHora ) + (cAlias)->&( cAlias + "_ID") + (cAlias)->&(cAlias + "_VERSAO")  ) )
	While (cAliasHora)->(!Eof()) .And. (cAliasHora)->( &( cAliasHora + "_FILIAL" ) + &( cAliasHora + "_ID" ) + &( cAliasHora + "_VERSAO" ) ) == xFilial( "C9V" ) + (cAlias)->&( cAlias + "_ID") + (cAlias)->&(cAlias + "_VERSAO") 
		cXmlHorar +=	"<horario>"
		cXmlHorar +=	xTafTag("dia",(cAliasHora)->&( cAliasHora + "_CODDIA" ))
		If C90->( MsSeek( xFilial( "C90" ) + (cAliasHora)->&( cAliasHora + "_CODHOR" ) + '1'))
			cXmlHorar +=	xTafTag("codHorContrat",C90->C90_CODIGO)
		EndIf
		cXmlHorar +=		"</horario>"
		(cAliasHora)->(DBSkip())
	EndDo
EndIf

xTafTagGroup("horContratual"		,{{"qtdHrsSem"	,(cAlias)->&( cAlias + "_QTDHJS" )				  ,,.F.};
									, {"tpJornada"	,(cAlias)->&( cAlias + "_TPJORN" )				  ,,.F.};
									, {"dscTpJorn"	,FwCutOff((cAlias)->&( cAlias + "_DTPJOR" ), .T.) ,,.T.};
									, {"tmpParc"	,xFunTrcSN((cAlias)->&( cAlias + "_TMPARC" ), 1)  ,,.F.}}; 
									, @cXmlHrCont,{{"horContratual",cXmlHorar,1}})	

If !Empty((cAlias)->&( cAlias + "_CNPJSD" ))
	cXmlFSind +=	"<filiacaoSindical>"
	cXmlFSind +=		xTafTag("cnpjSindTrab",(cAlias)->&( cAlias + "_CNPJSD" ))
	cXmlFSind +=	"</filiacaoSindical>"
Endif	

If !Empty((cAlias)->&( cAlias + "_ALVJUD" ))
	cXmlAlvJud +=			"<alvaraJudicial>"
	cXmlAlvJud +=				xTafTag("nrProcJud",Posicione("C1G",8,xFilial("C1G") + (cAlias)->&( cAlias + "_ALVJUD" ),"C1G_NUMPRO"))
	cXmlAlvJud +=			"</alvaraJudicial>"
Endif
				
If cLayout == "2206"
	If !Empty((cAlias)->&(cAlias + "_MTVALT"))
		cXmlSrvPub := "<servPubl>"
		cXmlSrvPub += 	xTafTag("mtvAlter",(cAlias)->&(cAlias + "_MTVALT"))
		cXmlSrvPub += "</servPubl>"
	EndIf
EndIf

xTafTagGroup("infoContrato"		,{{"codCargo"			,Posicione("C8V",1,xFilial("C8V") + (cAlias)->&( cAlias + "_CODCGO" ),"C8V_CODIGO")	,,.T.};
								, {"codFuncao"			,Posicione("C8X",1,xFilial("C8X") + (cAlias)->&( cAlias + "_CODFUN" ),"C8X_CODIGO")	,,.T.};
								, {"codCateg"			,Posicione("C87",1,xFilial("C87") + (cAlias)->&( cAlias + "_CODCAT" ),"C87_CODIGO")	,,.F.};
								, {"codCarreira"		,Posicione("T5K",1,xFilial("T5K") + (cAlias)->&( cAlias + "_CODCAR" ),"T5K_CODIGO")	,,.T.};
								, {"dtIngrCarr"			,(cAlias)->&(cAlias + "_DTINGC")														  	,,.T.}};
								, @cXml,{{"remuneracao"	,cXmlRemun,1},{"duracao"	,cXmlDuracao,1},{"localTrabalho",cXmlLocTrab,1},{"horContratual",cXmlHrCont,0},{"filiacaoSindical",cXmlFSind,0},{"alvaraJudicial",cXmlAlvJud,0},{"servPubl",cXmlSrvPub,0}})	
//fim <infoContrato>

If cLayout == "2100" .or. cLayout == "2200"
	If !Empty((cAlias)->&( cAlias + "_CNPJEA" )) .or. !Empty((cAlias)->&( cAlias + "_MATANT" )) .or. ;
	   !Empty((cAlias)->&( cAlias + "_DTINVI" )) .or. !Empty((cAlias)->&( cAlias + "_OBSVIN" ))
	   
		cXml +=			"<sucessaoVinc>"
		cXml +=				xTafTag("cnpjEmpregAnt" ,(cAlias)->&( cAlias + "_CNPJEA" ))
		cXml +=				xTafTag("matricAnt"		,(cAlias)->&( cAlias + "_MATANT" ))
		cXml +=				xTafTag("dtIniVinculo"	,(cAlias)->&( cAlias + "_DTINVI" ))
		cXml +=				xTafTag("observacao"	,FwCutOff(SubStr( AllTrim( (cAlias)->&( cAlias + "_OBSVIN" ) ), 1, 255 ), .T.),,.T. )
		cXml +=			"</sucessaoVinc>"
	Endif
Endif



If cLayout == "2100" .or. cLayout == "2200"

	
	xTafTagGroup("afastamento"		,{{"dtIniAfast"	,(cAlias)->&( cAlias + "_DTINIA")																,,.F.};
									, {"codMotAfast"	,Posicione("C8N",1,xFilial("C8N") + ( cAlias )->&( cAlias + "_MOTVAF" ),"C8N_CODIGO")	,,.F.}};
									, @cXml)	
EndIf

If cLayout == "2100"
	If !Empty((cAlias)->&( cAlias + "_DTDESL" ))
		cXml +=	"<desligamento>"
		cXml +=		xTafTag("dtDeslig",(cAlias)->&( cAlias + "_DTDESL" ))
		cXml +=	"</desligamento>"
	Endif
EndIf

If cLayout == "2206"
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
Local cLayout	 := "2100"



Default lJob := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := (cAlias)->( Recno() )

//Posiciono no vinculo referente ao trabalhador
CUP->(DBSetOrder(1))
CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO + C9V_NOMEVE) ) )

If !lValida
	aAdd( aLogErro, { cAlias+"_ID", "000305", "C9V", nRecno } ) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else
	//Validação das Regras de Cabeçalho
	FVldCab( @aLogErro, cLayout )
	
	//Posiciono no vinculo referente ao trabalhador
	CUP->(DBSetOrder(1))
	CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )
	
	IF !Empty(CUP->CUP_DTADMI)
		aDadosUtil := { "CUP_DTADMI",,"CUP" }
		xVldRegra( "C9V", "REGRA_ADMISSAO_ANTERIOR_INICIO_ESOCIAL", @aLogErro, { aDadosUtil }, "C9V" )
	Endif
	
	//Validação do Trabalhador
	FVldTrab( @aLogErro, nRecno, cLayout )
	
	//Validação do Vinculo do Trabalhador
	FVldVinTrb( aLogErro, nRecno, cLayout )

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
Function FVldCab( aLogErro, cLayout )

Local aDadosUtil := {}
Local nCodCatTrb := 0
Local cAlias	   := IIF( cLayout == "2205","T1U",IIF(cLayout == "2206","T1V",IIF(cLayout == "2306", "T0F","C9V")))

//###############################################################################
//Regras do Trabalhador 
//###############################################################################

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//REGRA_EXISTE_INFO_EMPREGADOR
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
aDadosUtil := {}
If cAlias == "C9V"
	//Posiciono no vinculo referente ao trabalhador
	CUP->(DBSetOrder(4))
	CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO + C9V_NOMEVE) ) )
	aAdd(aDadosUtil, Iif(!Empty(CUP->CUP_DTADMI),{CUP->CUP_DTADMI, , (cAlias)->&(cAlias+"_FILIAL")}, {CUP->CUP_DTNOME, , (cAlias)->&(cAlias+"_FILIAL")})) 
Else
	aAdd(aDadosUtil, {(cAlias)->&(cAlias+"_DTALT"),(cAlias)->&(cAlias+"_DTALT"), (cAlias)->&(cAlias+"_FILIAL")}) 
Endif
If cLayout != "2100"
	xVldRegra( "C1E", "REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, cAlias )
EndIf
//-------------------------------------------------------------------------------
/*Retirada pois o novo cadastro do trabalhador não permite alteração do vínculo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//REGRA_RETIFICA_MESMO_VINCULO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
If cLayout == "2100" .OR. cLayout == "2200" .OR. cLayout == "2206"
	aDadosUtil := {}
	aAdd(aDadosUtil, { (cAlias)->&(cAlias+"_EVENTO"),cLayout, (cAlias)->&(cAlias+"_ID"), (cAlias)->&(cAlias+"_VERANT") })
	xVldRegra( cAlias, "REGRA_RETIFICA_MESMO_VINCULO", @aLogErro, aDadosUtil, cAlias )
Endif*/
//-------------------------------------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//"REGRA_COMPATIB_CATEG_EVENTO"
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cLayout == "2100" .OR. cLayout == "2200" .OR. cLayout == "2300"
	//C87_FILIAL+C87_ID+DTOS(C87_VALIDA)   
	If !Empty(CUP->CUP_CODCAT)
		nCodCatTrb := POSICIONE("C87",1, xFilial("C87")+CUP->CUP_CODCAT ,"C87_CODIGO")
		aDadosUtil := {}
		aAdd(aDadosUtil,  { C9V->C9V_NOMEVE, nCodCatTrb })
		xVldRegra( "C9V", "REGRA_COMPATIB_CATEG_EVENTO", @aLogErro, aDadosUtil, "C9V" )
	EndIf
EndIf		
//------------------------------------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A regra "REGRA_EXCLUSAO_EVENTO_ADMISSAO" sera desenvolvida no evento S-3000.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//xVldRegra( "", "REGRA_EXCLUSAO_EVENTO_ADMISSAO", @aLogErro, {} )
//Posiciono no vinculo referente ao trabalhador
//-------------------------------------------------------------------------------
/*Regra Excluída, pois de acordo com a chave do novo cadastro do trabalhador não
será possível existir um mesmo número de matrícula para mesma empresa.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGRA_ADMISSAO_VALIDA_MATRICULA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cLayout == "2100" .OR. cLayout == "2200"
	aDadosUtil := {}
	aAdd(aDadosUtil, { "C9V_MATRIC", C9V->C9V_ID, C9V->C9V_VERSAO, "C9V" })
	xVldRegra( "C9V", "REGRA_ADMISSAO_VALIDA_MATRICULA" , @aLogErro, aDadosUtil, "C9V" )
EndIf*/
//-------------------------------------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGRA_EVETRAB_VALIDA_OPCAO_FGTS     ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
If cLayout == "2100" .OR. cLayout == "2200" .OR. cLayout == "2300"
	//Posiciono no vinculo referente ao trabalhador
	CUP->(DBSetOrder(1))
	CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO + C9V_NOMEVE) ) )
	If !Empty(CUP->CUP_DTADMI) .OR. !Empty(CUP->CUP_TPADMI) .OR. !Empty(CUP->CUP_INDADM) .OR. !Empty(CUP->CUP_TPREGJ) .OR. ;
	   !Empty(CUP->CUP_NATATV) .OR. !Empty(CUP->CUP_DATAB) .OR. !Empty(CUP->CUP_CNPJCP)
			aDadosUtil := {}
			aAdd(aDadosUtil,  { "CUP_DTFGTS", "CUP_CODCAT", "CUP_DTADMI", "CUP" })
			xVldRegra( "C9V", "REGRA_EVETRAB_VALIDA_OPCAO_FGTS", @aLogErro, aDadosUtil, "C9V" )
	EndIf
EndIf	
//-------------------------------------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//REGRA_ADMISSAO_VALIDA_DURACAO_CONTRATO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
If cLayout == "2100" .OR. cLayout == "2200" .OR. cLayout == "2206"
	aDadosUtil := {}
	If cLayout <> "2206"
		CUP->(DBSetOrder(1))
		CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO + C9V_NOMEVE) ) )
		aAdd(aDadosUtil,  { CUP->CUP_DTTERM - CUP->CUP_DTADMI, Posicione("C87",1,xFilial("C87")+CUP->CUP_CODCAT,"C87_CODIGO"), CUP->CUP_ID, CUP->CUP_VERSAO})
	Else
		//========================================================================
		//Quando for alteração contratual eu tenho que posicionar no evento ativo
		//do cadastro do trabalhador, para ter o id + versão para posicionar na
		//CUP, pois na T1V não existe informação da DTADMI do trabalhador.
		//======================================================================== 
		C9V->(DBSetOrder(2))
		C9V->( MsSeek( xFilial("C9V") + T1V->T1V_ID + '1' ) )
	
		CUP->(DBSetOrder(1))
		CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO + C9V_NOMEVE) ) )
		aAdd(aDadosUtil,  { T1V->T1V_DTTERM - CUP->CUP_DTADMI, Posicione("C87",1,xFilial("C87")+T1V->T1V_CODCAT,"C87_CODIGO"), T1V->T1V_ID, T1V->T1V_VERSAO})
	Endif
	xVldRegra( cAlias, "REGRA_ADMISSAO_VALIDA_DURACAO_CONTRATO", @aLogErro, aDadosUtil, cAlias )
EndIf
//-------------------------------------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//REGRA_EXISTE_CAT_OBITO_ANTERIOR - Retirado no layout 2.2 OFICIAL do eSocial
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
/*If cLayout == "2200" .OR. cLayout == "2205" .OR. cLayout == "2206" 
	aDadosUtil := {}
	aAdd(aDadosUtil,  { (cAlias)->&(cAlias+"_CPF") })
	xVldRegra( cAlias, "REGRA_EXISTE_CAT_OBITO_ANTERIOR", @aLogErro, aDadosUtil, cAlias)
EndIf*/
//-------------------------------------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//REGRA_BLOQUEIA_USO_CPF_EMPREGADOR
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
If cLayout == "2100" .OR. cLayout == "2200" 
	aDadosUtil := {}
	aAdd(aDadosUtil,  { C9V->C9V_CPF })
	xVldRegra( "C9V", "REGRA_BLOQUEIA_USO_CPF_EMPREGADOR", @aLogErro, aDadosUtil, "C9V" )
EndIf
//-------------------------------------------------------------------------------


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//REGRA_ADMISSAO_VALIDA_DT_ADM
//A data de admissão do trabalhador, informada no campo {dtAdm} não pode ser superior a 30 (trinta) dias a partir da data atual.
//Para a categoria [103] (aprendiz), deve ser maior ou igual a [20/12/2000].
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
If cLayout == "2200"
 
	aDadosUtil := {}
	aAdd( aDadosUtil,  { C9V->C9V_ID , C9V->C9V_VERSAO, C9V->C9V_NOMEVE, "C9V" } )
	xVldRegra( "C9V", "REGRA_ADMISSAO_VALIDA_DT_ADM", @aLogErro, aDadosUtil, "C9V" )
	
EndIf
//-------------------------------------------------------------------------------


//**********************************************
//REGRAS LAYOUT 2.0 DO ESOCIAL - FORAM RETIRADAS
//**********************************************
/*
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


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGRA_ADMISSAO_TRABALHADOR_CEDIDO      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CUP->(DBSetOrder(1))
CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )
aDadosUtil := { "CUP_TPADMI", C9V->C9V_FILIAL, "CUP" }
xVldRegra( "C9V", "REGRA_ADMISSAO_TRABALHADOR_CEDIDO", @aLogErro, { aDadosUtil }, "C9V" )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A regra "REGRA_VALIDA_TRABALHADOR_BASE_CPF" nao foi desenvolvida pois nao sabemos           ³
//³se a origem de um trabalhador com vinculo por sucessao sera do mesmo grupo e estara na mesma³
//³base de dados, ou se a sucessao se origina de outra empresa onde nao temos acesso aos dados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//xVldRegra( "", "REGRA_ADMISSAO_TRABALHADOR_SUCESSAO", @aLogErro, {} )
//REGRA RETIRADA A PARTIR DO LAYOTU 2.0 DO ESOCIAL


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A regra "REGRA_ADMISSAO_LOTACAO_COMPAT_CLASSTRIB" nao foi desenvolvida pois nao ha vinculo entre³
//³as tabelas de classificacao tributaria e tipos de lotacao para verificar a compatibilidade.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//xVldRegra( "", "REGRA_ADMISSAO_LOTACAO_COMPAT_CLASSTRIB" , @aLogErro, {} )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Regra "REGRA_ADMISSAO_RETIFICA_DTADMISSAO" exige uma melhor analise de como deve ser desenvolvida.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//xVldRegra( "", "REGRA_ADMISSAO_RETIFICA_DTADMISSAO", @aLogErro, {} )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A regra "REGRA_ADMISSAO_VALIDA_DTADMISSAO" exige uma melhor analise de como deve ser desenvolvida.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Posiciono no vinculo referente ao trabalhador
CUP->(DBSetOrder(1))
CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )
aDadosUtil := { "CUP_DTADMI", "CUP_CODCAT", "CUP" }
xVldRegra( "C9V", "REGRA_ADMISSAO_VALIDA_DTADMISSAO", @aLogErro, { aDadosUtil }, "C9V" )
*/
//--------------------------------------------


Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} FVldTrab

Validacao generica dos campos para os eventos de trabalhador (2100, 2200, 2205, 2300 e 2306)

@Param:
aLogErro - Array contendo as inconsistencias do registro
nRecno   - Numero do registro posicionado
cLayout

@Return:

@author Felipe C. Seolin
@since 28/01/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function FVldTrab( aLogErro, nRecno, cLayout )
Local cAliasDep 	:= IIF( cLayout == "2205","T3T",IIF( cLayout == "2200","C9Y","T2E" ) ) 
Local _cAlias	  	:= IIF( cLayout == "2205","T1U",IIF(cLayout == "2206","T1V",IIF(cLayout == "2306", "T0F","C9V")))

Local lExistDep := .F.
//***********************************
//Validação do Trabalhador - C9V/T2E (Início)
//***********************************

//**********************************
//eSocial/.../
//**********************************
//cpfTrab
If Empty((_cAlias)->&(_cAlias+"_CPF"))
	aAdd( aLogErro, { _cAlias+"_CPF", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
Else	
	If !CGC((_cAlias)->&(_cAlias+"_CPF"),,.F.)
		aAdd(aLogErro,{_cAlias+'_CPF','000646',_cAlias,nRecno}) //STR0646 - CPF 
	EndIf
EndIf
//nisTrab
If cLayout == "2100" .or. cLayout == "2200" .or. cLayout == "2206" 
	If Empty((_cAlias)->&(_cAlias+"_NIS"))
		aAdd( aLogErro, { _cAlias + "_NIS", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
EndIF

If cLayout <> "2205" .And. cLayout <> "2300"
	If Empty((_cAlias)->&(_cAlias+"_MATRIC")) 
		aAdd(aLogErro,{_cAlias +"_MATRIC","000010",_calias,nRecno}) //"Campo Inconsistente ou Vazio"  
	Else
		If SubStr((_cAlias)->&(_cAlias+"_MATRIC"),1,7) == "ESOCIAL"
			aAdd(aLogErro,{_cAlias +"_MATRIC","000648",_cAlias,nRecno}) //"A Matricula informada não pode iniciar com 'eSocial'"
		EndIf
	EndIf
EndIf

IF cLayout == "2206" .or. cLayout == "2306"
	//*******************************************************************
	//eSocial/.../dtAlteracao                              
	//*******************************************************************
	//dtAlteracao
	If Empty((_cAlias)->&(_cAlias+"_DTALT"))
		aAdd( aLogErro, { _cAlias + "_DTALT", "000010",_cAlias, nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
Endif

//------------------------------------------------

If cLayout == "2100" .or. cLayout == "2200" .or. cLayout == "2205" .or. cLayout == "2300" 
	//nmTrab
	If Empty((_cAlias)->&(_cAlias+"_NOME"))
		aAdd( aLogErro, { _cAlias + "_NOME", "000010",_cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xVldRegra( _cAlias, "REGRA_GERAL_VALIDA_NOME", @aLogErro, { (_cAlias)->&(_cAlias+"_NOME") }, _cAlias )      
	EndIf
	
	//sexo 
	If Empty((_cAlias)->&(_cAlias+"_SEXO"))
		aAdd( aLogErro, { _cAlias + "_SEXO", "000010",_cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If !((_cAlias)->&(_cAlias+"_SEXO") $ ("M|F|"))
			aAdd( aLogErro, { _cAlias + "_SEXO", "000006",_cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		EndIf
	EndIf
	//racaCor 	
	If Empty((_cAlias)->&(_cAlias + "_RCCOR"))
		aAdd( aLogErro, { _cAlias + "_RCCOR", "000010",_cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else	
		If !((_cAlias)->&(_cAlias + "_RCCOR") $ ("1|2|3|4|5|6|"))
			aAdd( aLogErro, { _cAlias+"_RCCOR", "000006",_cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		EndIf
	EndIf
	//estCiv
	If !Empty((_cAlias)->&(_cAlias + "_ESTCIV")) .and. !((_cAlias)->&(_cAlias + "_ESTCIV") $ ("1|2|3|4|5|"))
		aAdd( aLogErro, { _cAlias+"_ESTCIV", "000006",_cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
	EndIf
	//grauInstr
	If Empty((_cAlias)->&(_cAlias + "_GRINST"))
		aAdd( aLogErro, { (_cAlias)->&(_cAlias + "_GRINST"), "000010",_cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xValRegTab( "CMH", (_cAlias)->&(_cAlias + "_GRINST"), 1, , @aLogErro, /*Data validacao periodo*/, { _cAlias, _cAlias + "_GRINST", nRecno } )
	EndIf
EndIf

If cLayout == "2200"
	//indPriEmpr
	If Empty(C9V->C9V_PRIEMP)
		aAdd( aLogErro, { "C9V_PRIEMP", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If !(C9V->C9V_PRIEMP $ ("1|2|"))
			aAdd( aLogErro, { "C9V_PRIEMP", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		EndIf
	EndIf	
EndIf
//--------------------------------------------

If cLayout == "2100" .or. cLayout == "2200" .or. cLayout == "2300" 

	//********************************************
	//eSocial/.../nascimento
	//********************************************
	//dtNascto
	If Empty(C9V->C9V_DTNASC)
		aAdd( aLogErro, { "C9V_DTNASC", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	//codMunic
	If cLayout == "2100" .or. cLayout == "2200" 
		If !Empty(C9V->C9V_CODMUN)
			xValRegTab( "C07", C9V->C9V_CODMUN, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_CODMUN", nRecno } )
		ElseIf Empty(C9V->C9V_CODMUN)
			cCodPais := POSICIONE("C08",3, xFilial("C08")+C9V->C9V_CODPAI ,"C08_CODIGO")
			If cCodPais == "01058"  
				aAdd( aLogErro, { "C9V_CODMUN", "000627", "C9V", nRecno } ) //O preenchimento do campo é obrigatório se o país do nascimento for igual a Brasil.
			EndIf
		EndIf
	Elseif cLayout == "2300" 
		If !Empty(C9V->C9V_CODMUN)
			xValRegTab( "C07", C9V->C9V_CODMUN, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_CODMUN", nRecno } )
		Endif
	EndIf
	//uf
	If !Empty(C9V->C9V_CODUF)
		xValRegTab( "C09", C9V->C9V_CODUF, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_CODUF", nRecno } )
	EndIf
	//paisNascto
	If Empty(C9V->C9V_CODPAI)
		aAdd( aLogErro, { "C9V_CODPAI", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xValRegTab( "C08", C9V->C9V_CODPAI, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_CODPAI", nRecno } )
	EndIf
	//paisNac
	If Empty(C9V->C9V_PAINAC)
		aAdd( aLogErro, { "C9V_PAINAC", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xValRegTab( "C08", C9V->C9V_PAINAC, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_PAINAC", nRecno } )
	Endif
	//nmMae -> Sem validação
	//nmPai -> Sem validação
	//----------------------------------
EndIf

If cLayout == "2100" .or. cLayout == "2200" .or. cLayout == "2205" .or. cLayout == "2300" 
	//********************************************
	//eSocial/.../documentos
	//********************************************
	//eSocial/.../documentos/CTPS
	If !Empty((_cAlias)->&(_cAlias + "_NRCTPS")) .OR. !Empty((_cAlias)->&(_cAlias + "_SERCTP")) .OR. !Empty((_cAlias)->&(_cAlias + "_UFCTPS"))
		//nrCtps
		If Empty((_cAlias)->&(_cAlias + "_NRCTPS"))
			aAdd( aLogErro, { _cAlias+"_NRCTPS", "000010",_cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//serieCtps
		If Empty((_cAlias)->&(_cAlias + "_SERCTP"))
			aAdd( aLogErro, { _cAlias + "_SERCTP", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//ufCtps
		If Empty((_cAlias)->&(_cAlias + "_UFCTPS"))
			aAdd( aLogErro, { _cAlias+"_UFCTPS", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			xValRegTab( "C09", (_cAlias)->&(_cAlias + "_UFCTPS"), 3, , @aLogErro, /*Data validacao periodo*/, { _cAlias, _cAlias+"_UFCTPS", nRecno } )
		EndIf
	EndIf

	//eSocial/.../documentos/RIC
	If !Empty((_cAlias)->&(_cAlias + "_NRRIC")) .OR. !Empty((_cAlias)->&(_cAlias + "_OREMRI")) .OR. !Empty((_cAlias)->&(_cAlias + "_DTEXRI")) 
		//nrRic
		If Empty((_cAlias)->&(_cAlias + "_NRRIC"))
			aAdd( aLogErro, { _cAlias+"_NRRIC", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//orgaoEmissor
		If Empty((_cAlias)->&(_cAlias + "_OREMRI"))
			aAdd( aLogErro, { _cAlias + "_OREMRI", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//dtExped -> Sem Validação
	EndIf

	//eSocial/.../documentos/RG
	If !Empty((_cAlias)->&(_cAlias + "_NRRG")) .OR. !Empty((_cAlias)->&(_cAlias + "_OREMRG")) .OR. !Empty((_cAlias)->&(_cAlias + "_DTEMRG"))  
		//nrRg
		If Empty((_cAlias)->&(_cAlias + "_NRRG"))
			aAdd( aLogErro, { _cAlias +"_NRRG", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//orgaoEmissor
		If Empty((_cAlias)->&(_cAlias + "_OREMRG"))
			aAdd( aLogErro, { _cAlias +"_OREMRG", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//dtExped -> Sem Validação
	EndIf

	//eSocial/.../documentos/RNE
	If !Empty((_cAlias)->&(_cAlias + "_NRRNE")) .OR. !Empty((_cAlias)->&(_cAlias + "_OREMRN")) .OR. !Empty((_cAlias)->&(_cAlias + "_DTEMRN"))
		If Empty((_cAlias)->&(_cAlias + "_NRRNE"))
			aAdd( aLogErro, { _cAlias +"_NRRNE", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//orgaoEmissor
		If Empty((_cAlias)->&(_cAlias + "_OREMRN"))
			aAdd( aLogErro, { _cAlias +"_OREMRN", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//dtExped -> Sem Validação
	EndIf

	//eSocial/.../documentos/OC
	If !Empty((_cAlias)->&(_cAlias + "_NUMOC")) .OR. !Empty((_cAlias)->&(_cAlias + "_OREMOC")) .OR. !Empty((_cAlias)->&(_cAlias + "_DTEXOC")) .OR. !Empty((_cAlias)->&(_cAlias + "_DTVLOC"))
		//nrOc
		If Empty((_cAlias)->&(_cAlias + "_NUMOC"))
			aAdd( aLogErro, { _cAlias +"_NUMOC", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//orgaoEmissor
		If Empty((_cAlias)->&(_cAlias + "_OREMOC"))
			aAdd( aLogErro, { _cAlias +"_OREMOC", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//dtExped -> Sem Validação
		//dtValid
		If !Empty((_cAlias)->&(_cAlias + "_DTEXOC"))
			If (_cAlias)->&(_cAlias + "_DTVLOC") <= (_cAlias)->&(_cAlias + "_DTEXOC")
				aAdd( aLogErro, { _cAlias +"_DTVLOC", "000628", _cAlias, nRecno } ) //A data deve ser posterior a data de expedição.
			EndIf
		EndIf
	EndIf

	//eSocial/.../documentos/CNH
	If !Empty((_cAlias)->&(_cAlias + "_NRCNH")) .OR. !Empty((_cAlias)->&(_cAlias + "_DTEXCN")) .OR. !Empty((_cAlias)->&(_cAlias + "_UFCNH")) .OR. !Empty((_cAlias)->&(_cAlias + "_DTVLCN")) .OR. !Empty((_cAlias)->&(_cAlias + "_DTPCNH")) .OR. !Empty((_cAlias)->&(_cAlias + "_CATCNH")) 
		//nrRegCnh
		If Empty((_cAlias)->&(_cAlias + "_NRCNH"))
			aAdd( aLogErro, { _cAlias +"_NRCNH", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//dtExped
		If Empty((_cAlias)->&(_cAlias + "_DTEXCN"))
			aAdd( aLogErro, { _cAlias +"_DTEXCN", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//ufCnh
		If Empty((_cAlias)->&(_cAlias + "_UFCNH"))
			aAdd( aLogErro, { _cAlias +"_UFCNH", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			xValRegTab( "C09", (_cAlias)->&(_cAlias + "_UFCNH"), 3, , @aLogErro, /*Data validacao periodo*/, { _cAlias, _cAlias +"_UFCNH", nRecno } )
		EndIf
		//dtValid
		If Empty((_cAlias)->&(_cAlias + "_DTVLCN"))
			aAdd( aLogErro, { _cAlias +"_DTVLCN", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !Empty((_cAlias)->&(_cAlias + "_DTEXCN"))
				If (_cAlias)->&(_cAlias + "_DTVLCN") <= (_cAlias)->&(_cAlias + "_DTEXCN")
					aAdd( aLogErro, { _cAlias +"_DTVLCN", "000628", _cAlias, nRecno } ) //A data deve ser posterior a data de expedição.
				EndIf
			EndIf
		EndIf
		//categoriaCnh
		If Empty((_cAlias)->&(_cAlias + "_CATCNH"))
			aAdd( aLogErro, { _cAlias +"_CATCNH", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else 
			If !(UPPER(Alltrim((_cAlias)->&(_cAlias + "_CATCNH"))) $ ("1|2|3|4|5|6|7|8|9"))
				aAdd( aLogErro, { _cAlias +"_CATCNH", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf
		EndIf
	EndIf
	//--------------------------------------------

	//********************************************
	//eSocial/.../endereco
	//********************************************
	cPaisResiden := POSICIONE("C08",3, xFilial("C08")+(_cAlias)->&(_cAlias + "_PAIS") ,"C08_CODIGO")
	If cPaisResiden == "01058" 
		//eSocial/.../endereco/brasil
		If !Empty((_cAlias)->&(_cAlias + "_PAIS")) .OR. !Empty((_cAlias)->&(_cAlias + "_TPLOGR")) .OR. !Empty((_cAlias)->&(_cAlias + "_LOGRAD")) .OR. !Empty((_cAlias)->&(_cAlias + "_NRLOG")) .OR. !Empty((_cAlias)->&(_cAlias + "_COMLOG")) .OR. !Empty((_cAlias)->&(_cAlias + "_BAIRRO")) .OR. !Empty((_cAlias)->&(_cAlias + "_CEP")) .OR. !Empty((_cAlias)->&(_cAlias + "_MUN")) .OR. !Empty((_cAlias)->&(_cAlias + "_UF"))   
			//tpLograd
			If Empty((_cAlias)->&(_cAlias + "_TPLOGR"))
				aAdd( aLogErro, { _cAlias +"_TPLOGR", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				xValRegTab( "C06", (_cAlias)->&(_cAlias + "_TPLOGR"), 3, , @aLogErro, /*Data validacao periodo*/, { _cAlias, _cAlias +"_TPLOGR", nRecno } )
			EndIf
			//dscLograd
			If Empty((_cAlias)->&(_cAlias + "_LOGRAD"))
				aAdd( aLogErro, { _cAlias +"_LOGRAD", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
			//nrLograd
			If Empty((_cAlias)->&(_cAlias + "_NRLOG"))
				aAdd( aLogErro, { _cAlias +"_NRLOG", "000632", _cAlias, nRecno } ) //Se não houver número a ser informado, preencher com "S/N"
			EndIf
			//complemento -> Sem validação
			//bairro -> Sem validação
			//cep
			If Empty((_cAlias)->&(_cAlias + "_CEP"))
				aAdd( aLogErro, { _cAlias +"_CEP", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
			//uf
			If Empty((_cAlias)->&(_cAlias + "_UF"))
				aAdd( aLogErro, { _cAlias +"_UF", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				xValRegTab( "C09", (_cAlias)->&(_cAlias + "_UF"), 3, , @aLogErro, /*Data validacao periodo*/, { _cAlias, _cAlias +"_UF", nRecno } )
			EndIf
			//codMunic
			If Empty((_cAlias)->&(_cAlias + "_MUN"))
				aAdd( aLogErro, { _cAlias +"_MUN", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				xValRegTab( "C07", (_cAlias)->&(_cAlias + "_MUN"), 3, , @aLogErro, /*Data validacao periodo*/, { _cAlias, _cAlias +"_MUN", nRecno } )
			EndIf
		EndIf
	Else
		//eSocial/.../endereco/exterior
		If !Empty((_cAlias)->&(_cAlias + "_PAIS")) .OR. !Empty((_cAlias)->&(_cAlias + "_LOGRAD")) .OR. !Empty((_cAlias)->&(_cAlias + "_NRLOG")) .OR. !Empty((_cAlias)->&(_cAlias + "_COMLOG")) .OR. !Empty((_cAlias)->&(_cAlias + "_BAIRRO")) .OR. !Empty((_cAlias)->&(_cAlias + "_NOMCID")) .OR. !Empty((_cAlias)->&(_cAlias + "_CEP"))  
			//paisResid
			If Empty(C9V->C9V_PAIS)
				aAdd( aLogErro, { _cAlias +"_PAIS", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				xValRegTab( "C08", (_cAlias)->&(_cAlias + "_PAIS"), 3, , @aLogErro, /*Data validacao periodo*/, { _cAlias, _cAlias +"_PAIS", nRecno } )
			EndIf
			//dscLograd
			If Empty((_cAlias)->&(_cAlias + "_LOGRAD"))
				aAdd( aLogErro, { _cAlias +"_LOGRAD", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
			//nrLograd
			If Empty((_cAlias)->&(_cAlias + "_NRLOG"))
				aAdd( aLogErro, { _cAlias +"_NRLOG", "000632", _cAlias, nRecno } ) //Se não houver número a ser informado, preencher com "S/N"
			EndIf
			//complemento -> Sem validação
			//bairro -> Sem validação
			//nmCid
			If Empty((_cAlias)->&(_cAlias + "_NOMCID"))
				aAdd( aLogErro, { _cAlias +"_NOMCID", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
			//codPostal  -> Sem validação
		EndIf
	EndIf
	//--------------------------------------------
	
	//********************************************
	//eSocial/.../trabEstrangeiro
	//********************************************
	If !Empty((_cAlias)->&(_cAlias + "_DTCHEG")) .OR. !Empty((_cAlias)->&(_cAlias + "_CCTRAE")) .OR. !Empty((_cAlias)->&(_cAlias + "_CASBRA")) .OR. !Empty((_cAlias)->&(_cAlias + "_FILBRA"))
		//dtChegada
		If Empty((_cAlias)->&(_cAlias + "_DTCHEG"))
			aAdd( aLogErro, { _cAlias +"_DTCHEG", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//classTrabEstrang
		If Empty((_cAlias)->&(_cAlias + "_CCTRAE"))
			aAdd( aLogErro, { _cAlias +"_CCTRAE", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			xValRegTab( "T13", alltrim((_cAlias)->&(_cAlias + "_CCTRAE")), 1, , @aLogErro, /*Data validacao periodo*/, { _cAlias, _cAlias +"_CCTRAE", nRecno } )
		EndIf
		//casadoBr
		If Empty((_cAlias)->&(_cAlias + "_CASBRA"))
			aAdd( aLogErro, { _cAlias +"_CASBRA", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !((_cAlias)->&(_cAlias + "_CASBRA") $ ("1|2|"))
				aAdd( aLogErro, { _cAlias +"_CASBRA", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf
		EndIf
		//filhosBr
		If Empty((_cAlias)->&(_cAlias + "_FILBRA"))
			aAdd( aLogErro, { _cAlias +"_FILBRA", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !((_cAlias)->&(_cAlias + "_FILBRA") $ ("1|2|"))
				aAdd( aLogErro, { _cAlias +"_FILBRA", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf
		EndIf
	EndIf
	//--------------------------------------------
	
	//********************************************
	//eSocial/.../infoDeficiencia
	//********************************************
	If !Empty((_cAlias)->&(_cAlias + "_DEFFIS")) .OR. !Empty((_cAlias)->&(_cAlias + "_DEFVIS")) .OR. !Empty((_cAlias)->&(_cAlias + "_DEFAUD")) .OR.;
	 !Empty((_cAlias)->&(_cAlias + "_DEFMEN")) .OR. !Empty((_cAlias)->&(_cAlias + "_DEFINT")) .OR. !Empty((_cAlias)->&(_cAlias + "_REABIL")) .OR. ;
	 !Empty((_cAlias)->&(_cAlias + "_INFCOT"))
		//defFisica
		If Empty((_cAlias)->&(_cAlias + "_DEFFIS"))
			aAdd( aLogErro, { _cAlias +"_DEFFIS", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !((_cAlias)->&(_cAlias + "_DEFFIS") $ ("1|2|"))
				aAdd( aLogErro, { _cAlias +"_DEFFIS", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf
		EndIf
		//defVisual
		If Empty((_cAlias)->&(_cAlias + "_DEFVIS"))
			aAdd( aLogErro, { _cAlias +"_DEFVIS", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !((_cAlias)->&(_cAlias + "_DEFVIS") $ ("1|2|"))
				aAdd( aLogErro, { _cAlias +"_DEFVIS", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf
		EndIf
		//defAuditiva
		If Empty((_cAlias)->&(_cAlias + "_DEFAUD"))
			aAdd( aLogErro, { _cAlias +"_DEFAUD", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !((_cAlias)->&(_cAlias + "_DEFAUD") $ ("1|2|"))
				aAdd( aLogErro, { _cAlias +"_DEFAUD", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf
		EndIf
		//defMental
		If Empty((_cAlias)->&(_cAlias + "_DEFMEN"))
			aAdd( aLogErro, { _cAlias +"_DEFMEN", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !((_cAlias)->&(_cAlias + "_DEFMEN") $ ("1|2|"))
				aAdd( aLogErro, { _cAlias +"_DEFMEN", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf
		EndIf
		//defIntelectual
		If Empty((_cAlias)->&(_cAlias + "_DEFINT"))
			aAdd( aLogErro, { _cAlias +"_DEFINT", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !((_cAlias)->&(_cAlias + "_DEFINT") $ ("1|2|"))
				aAdd( aLogErro, { _cAlias +"_DEFINT", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf
		EndIf
		//reabReadap
		If Empty((_cAlias)->&(_cAlias + "_REABIL"))
			aAdd( aLogErro, { _cAlias +"_REABIL", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !((_cAlias)->&(_cAlias + "_REABIL") $ ("1|2|"))
				aAdd( aLogErro, { _cAlias +"_REABIL", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf
		EndIf
		If cLayout <> "2300" 
		
			//infoCota
			If Empty((_cAlias)->&(_cAlias + "_INFCOT"))
				aAdd( aLogErro, { _cAlias +"_INFCOT", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If !((_cAlias)->&(_cAlias + "_INFCOT") $ ("1|2|"))
					aAdd( aLogErro, { _cAlias +"_INFCOT", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				EndIf
			EndIf
			
		EndIf
		//observacao -> Sem validação
	EndIf
	//--------------------------------------------
	
	//********************************************
	//eSocial/.../dependente
	//********************************************

	aDependentes    := Array(2)
	aAllDependentes := {}
	(cAliasDep)->( DbSetOrder( 1 ) )
	IF (cAliasDep)->( MsSeek( xFilial(cAliasDep)+(_cAlias)->&(_cAlias + "_ID")+(_cAlias)->&(_cAlias + "_VERSAO")) ) 
		//Laço para geração dos registros filhos
		While (cAliasDep)->(!Eof()) .And. xFilial(_cAlias)+(_cAlias)->&(_cAlias+"_ID")+(_cAlias)->&(_cAlias+"_VERSAO") == ;
			xFilial(cAliasDep)+(cAliasDep)->&(cAliasDep + "_ID")+(cAliasDep)->&(cAliasDep + "_VERSAO")

			//tpDep
			If Empty((cAliasDep)->&(cAliasDep+"_TPDEP")) 
				aAdd(aLogErro,{cAliasDep+"_TPDEP","000010",_cAlias,nRecno}) //"Campo Inconsistente ou Vazio"          
			Else
				xValRegTab( "CMI", (cAliasDep)->&(cAliasDep+"_TPDEP"), 1, , @aLogErro, /*Data validacao periodo*/, { cAliasDep, cAliasDep+"_TPDEP", nRecno } )		
			EndIf
			
			//nmDep
			If  Empty((cAliasDep)->&(cAliasDep+"_NOMDEP")) 
				aAdd(aLogErro,{cAliasDep+"_NOMDEP","000010",_cAlias,nRecno}) //"Campo Inconsistente ou Vazio"    
			Else
				xVldRegra( _cAlias, "REGRA_GERAL_VALIDA_NOME", @aLogErro, { (cAliasDep)->&(cAliasDep+"_NOMDEP") }, _cAlias )      
			EndIf
			//dtNascto
			If Empty((cAliasDep)->&(cAliasDep+"_DTNASC")) 
				aAdd(aLogErro,{cAliasDep+"_DTNASC","000010",_cAlias,nRecno}) //"Campo Inconsistente ou Vazio"  
			Else		
				If (cAliasDep)->&(cAliasDep+"_DTNASC") <= Ctod("01/01/1900") .OR. (cAliasDep)->&(cAliasDep+"_DTNASC") >= dDataBase
					aAdd(aLogErro,{cAliasDep+"_DTNASC","000643",_cAlias,nRecno}) //"A data informada deve ser maior que 01/01/1900 e anterior à data atual"  
				EndIf		        
			EndIf
			//cpfDep
			If !Empty((cAliasDep)->&(cAliasDep+"_CPFDEP")) 
				If !CGC((cAliasDep)->&(cAliasDep+"_CPFDEP"),,.F.)
					aAdd(aLogErro,{cAliasDep+"_CPFDEP","000646",_cAlias,nRecno}) //"O CPF é inválido."
				ElseIf (cAliasDep)->&(cAliasDep+"_CPFDEP") == (_cAlias)->&(_cAlias + "_CPF")
					aAdd(aLogErro,{cAliasDep+"_CPFDEP","000752",_cAlias,nRecno}) //"O CPF do dependente deve ser diferente do CPF do declarante."
				EndIf
			Else
				If xFunAge((cAliasDep)->&(cAliasDep+"_DTNASC"), dDataBase) > 12 
					aAdd(aLogErro,{cAliasDep+"_CPFDEP","000942",_cAlias,nRecno}) //"O preenchimento do CPF é obrigatório se o dependente for maior de doze anos" 
				EndIf
			EndIf
			//depIRRF
			If Empty((cAliasDep)->&(cAliasDep+"_DEPIRF")) 
				aAdd(aLogErro,{cAliasDep+"_DEPIRF","000010",_cAlias,nRecno}) //"Campo Inconsistente ou Vazio"          
			Else
				If !((cAliasDep)->&(cAliasDep+"_DEPIRF") $ ("1|2|"))
					aAdd( aLogErro, { cAliasDep+"_DEPIRF", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				EndIf
			EndIf
			//depSF
			If Empty((cAliasDep)->&(cAliasDep+"_DEPSFA")) 
				aAdd(aLogErro,{cAliasDep+"_DEPSFA","000010",_cAlias,nRecno}) //"Campo Inconsistente ou Vazio"          
			Else
				If !((cAliasDep)->&(cAliasDep+"_DEPSFA") $ ("1|2|"))
					aAdd( aLogErro, { cAliasDep+"_DEPSFA", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				EndIf
			EndIf
			//depPlan
			If Empty((cAliasDep)->&(cAliasDep+"_DPPLPS")) 
				aAdd(aLogErro,{cAliasDep+"_DPPLPS","000010",_cAlias,nRecno}) //"Campo Inconsistente ou Vazio"          
			Else
				If !((cAliasDep)->&(cAliasDep+"_DPPLPS") $ ("1|2|"))
					aAdd( aLogErro, { cAliasDep+"_DPPLPS", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				EndIf
			EndIf
			//incTrab
			If Empty((cAliasDep)->&(cAliasDep+"_INCTRB")) 
				aAdd(aLogErro,{cAliasDep+"_INCTRB","000010",_cAlias,nRecno}) //"Campo Inconsistente ou Vazio"          
			Else
				If !((cAliasDep)->&(cAliasDep+"_INCTRB") $ ("1|2|"))
					aAdd( aLogErro, { cAliasDep+"_INCTRB", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				EndIf
			EndIf
				
			aDependentes[1] := (cAliasDep)->&(cAliasDep+"_NOMDEP")
			aDependentes[2] := (cAliasDep)->&(cAliasDep+"_CPFDEP")
				
			AAdd(aAllDependentes, aDependentes)
		
			(cAliasDep)->( dbSkip() )
		EndDo
	Endif
	//Verifica se existe mais de um CPF dos dependentes cadastrados verificação
	If Len(aAllDependentes) > 1
		//Validação para verificar se existe dependentes com CPFs iguais
		(cAliasDep)->( DbSetOrder( 1 ) )
		(cAliasDep)->( DbSeek ( xFilial(cAliasDep)+(_cAlias)->&(_cAlias + "_ID")+(_cAlias)->&(_cAlias + "_VERSAO")+(_cAlias)->&(_cAlias + "_NOMEVE")) )
		nCnt := 1
		
		While (cAliasDep)->(!Eof()) .And. (xFilial(cAliasDep)+(cAliasDep)->&(cAliasDep+"_ID")+(cAliasDep)->&(cAliasDep+"_VERSAO")+(cAliasDep)->&(cAliasDep+"_NOMEVE") == xFilial(_cAlias)+(_cAlias)->&(_cAlias + "_ID")+(_cAlias)->&(_cAlias + "_VERSAO")+(_cAlias)->&(_cAlias + "_NOMEVE"))	 
			If !Empty((cAliasDep)->&(cAliasDep+"_CPFDEP"))
				While nCnt < Len(aAllDependentes)  
					If (cAliasDep)->&(cAliasDep+"_CPFDEP") == aAllDependentes[nCnt][2] .AND. (cAliasDep)->&(cAliasDep+"_NOMDEP") <> aAllDependentes[nCnt][1]
						aAdd(aLogErro,{cAliasDep+"_CPFDEP","000645",_cAlias,nRecno}) //"Não pode haver mais de um dependente com o mesmo número do CPF"
					EndIf			 
					nCnt++
				EndDo
			 EndIf	 
			 nCnt := 1
			 (cAliasDep)->( dbSkip() )
		EndDo
	EndIf
	//--------------------------------------------
	
	If cLayout == "2100" .or. cLayout == "2200" .or. cLayout == "2205"
		//********************************************
		//eSocial/.../aposentadoria
		//********************************************
		//trabAposent
		/* Retirada obrigatoriedade do campo a partir do layout 2.2
		If Empty((_cAlias)->&(_cAlias + "_APOSEN")) 
			aAdd(aLogErro,{_cAlias +"_APOSEN","000010",_cAlias,nRecno}) //"Campo Inconsistente ou Vazio"  
		Else*/
		If !((_cAlias)->&(_cAlias + "_APOSEN") $ (" |1|2|"))
			aAdd( aLogErro, { _cAlias +"_APOSEN", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		EndIf        
		//EndIf
		//--------------------------------------------
	EndIf
	
	//********************************************
	//eSocial/.../contato
	//********************************************
	//fonePrinc
	If !Empty((_cAlias)->&(_cAlias + "_DDDFPR")) .OR. !Empty((_cAlias)->&(_cAlias + "_FONPRC"))
		If !XVldFone((_cAlias)->&(_cAlias + "_DDDFPR"), (_cAlias)->&(_cAlias + "_FONPRC"))
			aAdd(aLogErro,{_cAlias +"_FONPRC","000723",_cAlias,nRecno}) //STR0723 - "O número de telefone com DDD deve conter apenas números e com o mínimo de dez dígitos."
		EndIf
	EndIf
	//foneAlternat
	If !Empty((_cAlias)->&(_cAlias + "_DDDFAL")) .OR. !Empty((_cAlias)->&(_cAlias + "_FONALT"))
		If !XVldFone((_cAlias)->&(_cAlias + "_DDDFAL"), (_cAlias)->&(_cAlias + "_FONALT" ))
			aAdd(aLogErro,{_cAlias +"_FONALT","000723",_cAlias,nRecno}) //STR0723 - "O número de telefone com DDD deve conter apenas números e com o mínimo de dez dígitos."
		EndIf
	EndIf
	//emailPrinc
	If !Empty((_cAlias)->&(_cAlias + "_EMAILP"))
		If !xVldMail((_cAlias)->&(_cAlias + "_EMAILP"))
			aAdd(aLogErro,{_cAlias +"_EMAILP","000647",_cAlias,nRecno}) //STR0647 - "O email é inválido."
		EndIf
	EndIf
	//emailAlternat
	If !Empty((_cAlias)->&(_cAlias + "_EMAILA"))
		If !xVldMail((_cAlias)->&(_cAlias + "_EMAILA"))
			aAdd(aLogErro,{_cAlias + "_EMAILA","000647",_cAlias,nRecno}) //STR0647 - "O email é inválido."
		EndIf
	EndIf
	//--------------------------------------------
EndIf


Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} FVldTrbVin (Validação do Vinculo do Trabalhador)

Validacao generica dos campos para os eventos do vindulo do trabalhador (2100, 2200 e 2206)
Tabelas: CUP/T3L/CRQ


@Param:
aLogErro - Array contendo as inconsistencias do registro
nRecno   - Numero do registro posicionado

@Return:

@author Daniel Schimidt
@since 02/12/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Function FVldVinTrb( aLogErro, nRecno, cLayout )

Local nIdade     	:= 0
Local cCodNatJu  	:= ""
Local cTrbMatric 	:= ""
Local cTrbCPF		:= ""
Local dDataNasc  	:= C9V->C9V_DTNASC
Local aAreaC9V   	:= {}
Local aAreaCUP		:= {}
Local aAreaT3L		:= {}
Local cInfAdm		:= ""
Local cDtASO		:= ""
Local cNrCRM		:= ""
Local cUfCRM		:= ""
Local _cAlias		:= IIf(cLayout == "2206", "T1V","CUP")
Local cAliasHora	:= IIf(cLayout == "2206", "T3U","CRQ")
Local _cAliasCad	:= IIF(cLayout == "2205","T1U",IIF(cLayout == "2206","T1V",IIF(cLayout == "2306", "T0F","C9V")))
Local lExistHora	:= .F.

//***********************************
//Validação do Vinculo - CUP/T3L/CRQ (Início)
//***********************************

//********************************************
//eSocial/.../
//********************************************
//matricula
If cLayout $ ("2100|2200")
	If Empty(C9V->C9V_MATRIC) 
		aAdd(aLogErro,{"C9V_MATRIC","000010","C9V",nRecno}) //"Campo Inconsistente ou Vazio"  
	Else
		If SubStr(C9V->C9V_MATRIC,1,7) == "ESOCIAL"
			aAdd(aLogErro,{"C9V_MATRIC","000648","C9V",nRecno}) //"A Matricula informada não pode iniciar com 'eSocial'"
		EndIf
	EndIf
ElseIf cLayout <> "2300"	
	If Empty((_cAlias)->&(_cAlias+"_MATRIC")) 
		aAdd(aLogErro,{_cAlias +"_MATRIC","000010",_cAliasCad,nRecno}) //"Campo Inconsistente ou Vazio"  
	Else
		If SubStr((_cAlias)->&(_cAlias+"_MATRIC"),1,7) == "ESOCIAL"
			aAdd(aLogErro,{_cAlias +"_MATRIC","000648",_cAliasCad,nRecno}) //"A Matricula informada não pode iniciar com 'eSocial'"
		EndIf
	EndIf	
Endif
//tpRegTrab
If Empty((_cAlias)->&(_cAlias+"_TPREGT"))
	aAdd( aLogErro, { _cAlias +"_TPREGT", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
Else
	If !((_cAlias)->&(_cAlias+"_TPREGT") $ ("1|2|"))
		aAdd( aLogErro, { _cAlias +"_TPREGT", "000006", _cAliasCad, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
	EndIf
EndIf
//tpRegPrev
If Empty((_cAlias)->&(_cAlias+"_TPREGP"))
	aAdd( aLogErro, { _cAlias +"_TPREGP", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
Else
	If !((_cAlias)->&(_cAlias+"_TPREGP") $ ("1|2|3|"))
		aAdd( aLogErro, { _cAlias +"_TPREGP", "000006", _cAliasCad, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
	EndIf
EndIf

//tpPlanRP
If ((_cAlias)->&(_cAlias+"_TPREGP") $ ("2"))
	If Empty((_cAlias)->&(_cAlias+"_TPLASM"))
		aAdd( aLogErro, { _cAlias +"_TPLASM", "000015", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
Else
	If !Empty((_cAlias)->&(_cAlias+"_TPLASM"))
		aAdd( aLogErro, { _cAlias +"_TPLASM", "000015", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
EndIf

//------------------------------------------------
If cLayout == "2200"
	//nrRecInfPrelim 
	dbSelectArea("T3A")
	If !Empty(CUP->CUP_RECEVT)
		T3A->( DbSetOrder( 4 ) )
	    If T3A->(MsSeek(xFilial('T3A')+CUP->CUP_RECEVT+'1'))
	    	cInfAdm :=	C9V->C9V_CPF+DTOS(CUP->C9V_DTNASC)+DTOS(CUP->CUP_DTADMI) 
	    	If !(T3A->T3A_CPF+DTOS(T3A->T3A_DTNASC)+DTOS(T3A->T3A_DTADMI)) == cInfAdm
				aAdd( aLogErro, { "CUP_RECEVT", "000750", "C9V", nRecno } ) //STR0750 - "As informações de CPF, Data de Nascimento e Data de Admissão informadas no evento de admissão preliminar (S-2190), devem ser iguais às informações prestadas neste evento (S-2200) - Admissão de Trabalhador."  
			EndIf
		EndIf		
	Else
		T3A->( DbSetOrder( 2 ) )
	    If T3A->(MsSeek(xFilial('T3A')+C9V->C9V_CPF+DTOS(CUP->CUP_DTADMI)+'1'))
			aAdd( aLogErro, { "CUP_RECEVT", "000751", "C9V", nRecno } ) //STR0751 - "Foi encontrado um registro de evento de admissão preliminar (S-2190) para o mesmo CPF, favor informar o número do recibo do evento S-2190(Admissão de Trabalhador - Registro Preliminar) correspondente ao evento de admissão."  
		EndIf			
	EndIf
EndIf

//********************************************
//eSocial/.../infoRegimeTrab/infoCeletista	 
//********************************************
If !Empty((_cAlias)->&(_cAlias+"_DTADMI")) .OR. !Empty((_cAlias)->&(_cAlias+"_TPADMI")) .OR. !Empty((_cAlias)->&(_cAlias+"_INDADM")) .OR. !Empty((_cAlias)->&(_cAlias+"_TPREGJ")) .OR. ;
   !Empty((_cAlias)->&(_cAlias+"_NATATV")) .OR. !Empty((_cAlias)->&(_cAlias+"_DATAB")) .OR. !Empty((_cAlias)->&(_cAlias+"_CNPJCP"))
   
	If cLayout == "2100"	.or. cLayout == "2200"
		//dtAdm
		If Empty(CUP->CUP_DTADMI)
			aAdd( aLogErro, { "CUP_DTADMI", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If CUP->CUP_DTADMI <= C9V->C9V_DTNASC
				aAdd( aLogErro, { "CUP_DTADMI", "000402", "C9V", nRecno } ) // STR0402 - "A data de admissão deve ser posterior à data de nascimento do trabalhador."
			EndIf
		EndIf
		//tpAdmissao
		If Empty(CUP->CUP_TPADMI)
			aAdd( aLogErro, { "CUP_TPADMI", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(CUP->CUP_TPADMI $ ("1|2|3|4|"))
				aAdd( aLogErro, { "CUP_TPADMI", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			ElseIf CUP->CUP_TPADMI $("2|3|4") .AND. (Empty(CUP->CUP_CNPJEA) .OR. Empty(CUP->CUP_DTINVI)) 
				aAdd( aLogErro, { "CUP_TPADMI", "000649", "C9V", nRecno } ) //Se Tp. Admissão for igual a (2,3,4) é obrigatório o preenchimento do registro de Sucessão de Vínculo Trabalhista.
			EndIf
		EndIf		
		//indAdmissao	
		If Empty(CUP->CUP_INDADM)
			aAdd( aLogErro, { "CUP_INDADM", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(CUP->CUP_INDADM $ ("1|2|3|"))
				aAdd( aLogErro, { "CUP_INDADM", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf
		EndIf
		
		//aprend
		If !(Empty(CUP->CUP_CODCAT)) .And. (GetADVFVal("C87", "C87_CODIGO", xFilial("C87") + CUP->CUP_CODCAT, 1, "") == "103")
			If (GetADVFVal("C1E", "C1E_ENTEDU", xFilial("C1E") + FwCodFil(), 3, "" ) == "1")
				If Empty(CUP->CUP_TPINAP)
					aAdd( aLogErro, { "CUP_TPINAP", "000010", "CUP", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
				EndIf
				If Empty(CUP->CUP_NRINAP)
					aAdd( aLogErro, { "CUP_NRINAP", "000010", "CUP", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
				EndIf
			EndIf
		EndIf 
		
	EndIf
	//------------------------------------------------
	//tpRegJor
	If Empty((_cAlias)->&(_cAlias+"_TPREGJ"))
		aAdd( aLogErro, { _cAlias +"_TPREGJ", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If !((_cAlias)->&(_cAlias+"_TPREGJ") $ ("1|2|3|"))
			aAdd( aLogErro, { _cAlias +"_TPREGJ", "000006", _cAliasCad, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		EndIf
	EndIf
	//natAtividade
	If Empty((_cAlias)->&(_cAlias+"_NATATV"))
		aAdd( aLogErro, { _cAlias +"_NATATV", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If !((_cAlias)->&(_cAlias+"_NATATV") $ ("1|2|"))
			aAdd( aLogErro, { _cAlias +"_NATATV", "000006", _cAliasCad, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		EndIf
	EndIf
	//dtBase
	If !Empty((_cAlias)->&(_cAlias+"_DATAB")) .and. ( Val( (_cAlias)->&(_cAlias+"_DATAB") ) < 1 .or. Val( (_cAlias)->&(_cAlias+"_DATAB" ) ) > 12 )
		aAdd( aLogErro, { _cAlias +"_DATAB", "000442", _cAliasCad, nRecno } ) //O valor informado não corresponde a um mês válido.
	EndIf
	//cnpjSindCategProf
	If Empty((_cAlias)->&(_cAlias+"_CNPJCP"))
		aAdd( aLogErro, { _cAlias +"_CNPJCP", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If!CGC((_cAlias)->&(_cAlias+"_CNPJCP"),,.F.)
			aAdd(aLogErro,{"CUP_CNPJCP","000651",_cAliasCad,nRecno}) //"O CNPJ é inválido."
		EndIf	
	EndIf
	If cLayout == "2100"	.or. cLayout == "2200"
		//********************************************
		//eSocial/.../infoRegimeTrab/infoCeletista/FGTS	 
		//********************************************
		//opcFGTS
		If Empty(CUP->CUP_FGTSOP)
			aAdd( aLogErro, { "CUP_FGTSOP", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(CUP->CUP_FGTSOP $ ("1|2|"))
				aAdd( aLogErro, { "CUP_FGTSOP", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			Else
				If CUP->CUP_DTADMI >= CToD("04/10/1988")
					If CUP->CUP_FGTSOP <> "1"
						aAdd( aLogErro, { "CUP_FGTSOP", "000_cAlias +", "C9V", nRecno } ) //"Para trabalhador admitido a partir de 04/10/1988, o campo deve ser preenchido com (1-Optante)."
					EndIf
				EndIf
			EndIf
		EndIf	
		//dtOpcFGTS
		If CUP->CUP_FGTSOP == "1" .and. Empty(CUP->CUP_DTFGTS)
			aAdd( aLogErro, { "CUP_DTFGTS", "000705", "C9V", nRecno } )//"Preenchimento obrigatório em caso de trabalhador optante pelo FGTS."
		ElseIf !(CUP->CUP_DTFGTS >= CUP->CUP_DTADMI)
			aAdd( aLogErro, { "CUP_DTFGTS", "000706", "C9V", nRecno } )//"Deve ser uma data igual ou posterior à data  de admissão."
		ElseIf CUP->CUP_DTADMI > CToD("04/10/1988") .and. CUP->CUP_DTFGTS <> CUP->CUP_DTADMI
			aAdd( aLogErro, { "CUP_DTFGTS", "000707", "C9V", nRecno } )//Se a data de admissão for posterior a 04/10/1988, a data de opção deverá ser igual à data de admissão, exceto para empregado doméstico.
		Elseif CUP->CUP_DTADMI < CToD("05/10/1988")
			aAdd( aLogErro, { "CUP_DTFGTS", "000708", "C9V", nRecno } )//Se a data de admissão for anterior a 05/10/1988, a data de opção fica limitada a 05/10/1988.
		EndIf
		//--------------------------------------------
	
		//********************************************
		//eSocial/.../infoRegimeTrab/infoCeletista/trabTemporario
		//********************************************
		//mtvContrat
		If !Empty(CUP->CUP_TPINST) .OR. !Empty(CUP->CUP_NRINST)  
			If Empty(CUP->CUP_MOTCON)
				aAdd( aLogErro, { "CUP_MOTCON", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If !(CUP->CUP_MOTCON $ ("1|2|"))
					aAdd( aLogErro, { "CUP_MOTCON", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				EndIf
			EndIf
		EndIf
		//--------------------------------------------
	
		//********************************************
		//eSocial/.../infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ
		//********************************************
		/*
		If !Empty(CUP->CUP_MOTCON)
			If Empty(CUP->CUP_TPINST)
				aAdd( aLogErro, { "CUP_TPINST", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If !(CUP->CUP_TPINST $ ("1|2|"))
					aAdd( aLogErro, { "CUP_TPINST", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				EndIf	
			EndIf
			If Empty(CUP->CUP_NRINST)
				aAdd( aLogErro, { "CUP_NRINST", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If !XVldTNrIns( CUP->CUP_TPINST, CUP->CUP_NRINST, .T. )
					aAdd( aLogErro, { "CUP_NRINST", "000739", "C9V", nRecno } ) //STR0739 - "Se o 'Tipo de inscrição' for igual a '1-CNPJ', deve ser um número de CNPJ válido, caso o 'Tipo de inscrição' for igual a '2-CPF', deve ser um CPF válido."                                                                                                                                                                                                                                                                                                                                                         
				EndIf
			EndIf	
		EndIf
		*/
		If !Empty(CUP->CUP_TPINST)
			If !(CUP->CUP_TPINST $ ("1|2|"))
				aAdd( aLogErro, { "CUP_TPINST", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf	
		EndIf

		If !Empty(CUP->CUP_NRINST)
			If !XVldTNrIns( CUP->CUP_TPINST, CUP->CUP_NRINST, .T. )
				aAdd( aLogErro, { "CUP_NRINST", "000739", "C9V", nRecno } ) //STR0739 - "Se o 'Tipo de inscrição' for igual a '1-CNPJ', deve ser um número de CNPJ válido, caso o 'Tipo de inscrição' for igual a '2-CPF', deve ser um CPF válido."                                                                                                                                                                                                                                                                                                                                                         
			EndIf
		EndIf	

		//--------------------------------------------
		
		//********************************************
		//eSocial/.../infoRegimeTrab/infoCeletista/trabTemporario/ideTrabSubstituido
		//********************************************
		dbSelectArea("T3L")
		T3L->(dbSetOrder(3))
		If T3L->( MsSeek( xFilial( "T3L" ) + ("C9V")->( &( "C9V_ID") + &( "C9V_VERSAO" ) ) + "S"+cLayout ) )
			cTrbMatric := T3L->T3L_MATRIC
			cTrbCPF    := T3L->T3L_CPF
			//Laço para geração dos registros filhos
			While T3L->(!Eof()) .And. T3L->( T3L_FILIAL + T3L_ID + T3L_VERSAO + T3L_NOMEVE ) == xFilial( "T3L" ) + ("C9V")->( &( "C9V_ID" ) + &( "C9V_VERSAO" ) + &( "C9V_NOMEVE" ) )
				//Verificação do CPF do substituto
				If Empty(T3L->T3L_CPF)
					aAdd(aLogErro,{"T3L_CPF","000010","C9V",nRecno}) //STR0010 - Campo Inconsistente ou Vazio
				ElseIf !CGC(T3L->T3L_CPF,,.F.)
					aAdd(aLogErro,{"T3L_CPF","000646","C9V",nRecno}) //"O CPF é inválido."
				Else		
					aAreaC9V := C9V->(getArea())
					C9V->( DbSetOrder( 3 ) )
					If C9V->( MsSeek ( xFilial("C9V")+T3L->T3L_CPF+'1')) .AND. (C9V->C9V_STATUS == '2' .OR. C9V->C9V_STATUS == '4')
						//Verificação da matricula do substituto
						If Empty(T3L->T3L_MATRIC)
							aAdd( aLogErro, {"T3L_MATRIC", "000010", "C9V", nRecno }) //STR0010 - Campo Inconsistente ou Vazio
						Else
							aAreaT3L := T3L->(getArea())
							T3L->( DbSetOrder( 2 ) )
							If !(T3L->(MsSeek(xFilial("T3L") + cTrbCPF + cTrbMatric)))
								aAdd( aLogErro, { "T3L_MATRIC", "000659", "C9V", nRecno } ) //A matrícula informada deve se referir a um trabalhador registrado no RET, cujo CPF seja o informado no campo {cpfTrabSubst}.
							EndIf
							RestArea(aAreaT3L)
						Endif
					Else
						aAdd( aLogErro, {"T3L_CPF","000660", "C9V", nRecno }) //Deve ser um CPF existente no cadastramento inicial do vínculo do trabalhador, que já foi enviado ao RET ou teve seu conteúdo validado.
					Endif
					RestArea(aAreaC9V)
				EndIf				
				
				T3L->( dbSkip() )				
			EndDo			
		EndIf
		//--------------------------------------------

	EndIf
	//--------------------------------------------

EndIf
//--------------------------------------------

If cLayout == "2100"	.or. cLayout == "2200"	
	//********************************************
	//eSocial/.../infoRegimeTrab/infoEstatutario
	//********************************************
	If !Empty(CUP->CUP_INDPRO) .OR. !Empty(CUP->CUP_TIPPRO) .OR. !Empty(CUP->CUP_DTNOME) .OR. !Empty(CUP->CUP_DTPOSS) .OR. !Empty(CUP->CUP_DTEXER)  
		//indProvim
		If Empty(CUP->CUP_INDPRO)
			aAdd( aLogErro, { "CUP_INDPRO", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(CUP->CUP_INDPRO $ ("1|2|3|"))
				aAdd( aLogErro, { "CUP_INDPRO", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf	
		EndIf
		//tpProv
		dbSelectArea("C1E")
		C1E->(dbSetorder(3))
		
		//Busca a Natureza Juridica
		If C1E->( MsSeek(xFilial("C1E") + FwCodFil()) )
			dbSelectArea("C8P")
			C8P->(dbSetOrder(1))
			If C8P->( MsSeek(xFilial("C8P") + C1E->C1E_NATJUR) )
				cCodNatJu:= C8P->C8P_CODIGO
			Endif
		Endif
		
		If Empty(CUP->CUP_TIPPRO)
			aAdd( aLogErro, { "CUP_TIPPRO", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
		Else
			If !(CUP->CUP_TIPPRO $ ("1|2|3|4|5|9|"))
				aAdd( aLogErro, { "CUP_TIPPRO", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			ElseIf CUP->CUP_TIPPRO $ ("|3|4|5") 
				If !cCodNatJu $ ("1015|1040|1074|1163") 
					aAdd( aLogErro, { "CUP_TIPPRO", "000615", "C9V", nRecno } ) //STR0615 - "Tipos de Provimentos 3,4 e 5 são permitidos apenas para natureza juridica do declarante (Evento S-1000 - {natJurid}) igual a [101-5, 104-0, 107-4, 116-3]"     
				Endif
			EndIf
		EndIf
		//dtNomeacao
		If Empty(CUP->CUP_DTNOME)
			aAdd( aLogErro, { "CUP_DTNOME", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If dDataNasc > CUP->CUP_DTNOME   
				aAdd( aLogErro, { "CUP_DTNOME", "000616", "C9V", nRecno } ) //STR0616 - "Data de Nomeação deve ser posterior a data de nascimento do trabalhador"       
			Endif
		EndIf
		//dtPosse
		If Empty(CUP->CUP_DTPOSS)
			aAdd( aLogErro, { "CUP_DTPOSS", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
		If CUP->CUP_DTPOSS < CUP->CUP_DTNOME
				aAdd( aLogErro, { "CUP_DTNOME", "000617", "C9V", nRecno } ) //STR0617 - "Data da Posse do servidor deve ser igual ou posterior a Data de Nomeação do servidor"
			Endif
		EndIf
		//dtExercicio
		If Empty(CUP->CUP_DTEXER)
			aAdd( aLogErro, { "CUP_DTEXER", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
		Else
		If CUP->CUP_DTEXER < CUP->CUP_DTPOSS 
				aAdd( aLogErro, { "CUP_DTEXER", "000618", "C9V", nRecno } ) //STR0618 - "Data Entr. Exercício deve ser igual ou superior a Data da Posse"
			Endif
		EndIf
	EndIf
	//--------------------------------------------
EndIf

//********************************************
////eSocial/.../infoContrato
//********************************************
//codCargo
If !Empty((_cAlias)->&(_cAlias+"_TIPPRO"))
	If (_cAlias)->&(_cAlias+"_TIPPRO") <> "2" .And. Empty((_cAlias)->&(_cAlias+"_CODCGO"))   
		aAdd( aLogErro, { _cAlias +"_CODCGO", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
	Else
		xValRegTab( "C8V", (_cAlias)->&(_cAlias+"_CODCGO"), 1, , @aLogErro, /*Data validacao periodo*/, { _cAliasCad, _cAlias +"_CODCGO", nRecno } )
	EndIf
Endif
//codFuncao
If (_cAlias)->&(_cAlias+"_TIPPRO") == "2".And. Empty((_cAlias)->&(_cAlias+"_CODFUN"))
	aAdd( aLogErro, { _cAlias +"_CODFUN", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
Else
	xValRegTab( "C8X", (_cAlias)->&(_cAlias+"_CODFUN"), 1, , @aLogErro, /*Data validacao periodo*/, { _cAliasCad, _cAlias +"_CODFUN", nRecno } )
Endif
//codCateg	
If Empty((_cAlias)->&(_cAlias+"_CODCAT"))
	aAdd( aLogErro, { _cAlias +"_CODCAT", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
Else
	xValRegTab( "C87", (_cAlias)->&(_cAlias+"_CODCAT"), 1, , @aLogErro, /*Data validacao periodo*/, { _cAliasCad, _cAlias +"_CODCAT", nRecno } )
Endif

//codCarreira	
If !Empty((_cAlias)->&(_cAlias+"_CODCAR"))
	xValRegTab( "T5K", (_cAlias)->&(_cAlias+"_CODCAR"), 1, , @aLogErro, /*Data validacao periodo*/, { _cAliasCad, _cAlias +"_CODCAR", nRecno } )
	//dtIngrCarr	
	If Empty((_cAlias)->&(_cAlias+"_DTINGC"))
		aAdd( aLogErro, { _cAlias +"_DTINGC", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Endif
Endif

//--------------------------------------------

//********************************************
//eSocial/.../infoContrato/remuneracao
//********************************************	
//vrSalFx
If (_cAlias)->&(_cAlias+"_UNSLFX") <> '7'
	If Empty((_cAlias)->&(_cAlias+"_VLSLFX")) 
		aAdd( aLogErro, { _cAlias +"_VLSLFX", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
	Endif	
Else
	//vrSalFx
	If (_cAlias)->&(_cAlias+"_VLSLFX") <> 0 
		aAdd( aLogErro, { _cAlias +"_VLSLFX", "000655", _cAliasCad, nRecno } ) //Se Und Sal Fixo for igual a (7), o campo deve ser preenchido com 0.	
	EndIf
	//dscSalVar
	If Empty((_cAlias)->&(_cAlias+"_DESSVR"))
		aAdd( aLogErro, { _cAlias +"_DESSVR", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
	Endif	
Endif
//undSalFixo	
If Empty((_cAlias)->&(_cAlias+"_UNSLFX"))
	aAdd( aLogErro, { _cAlias +"_UNSLFX", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
Else
	If !((_cAlias)->&(_cAlias+"_UNSLFX") $ ("1|2|3|4|5|6|7|"))
		aAdd( aLogErro, { _cAlias +"_UNSLFX", "000006", _cAliasCad, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
	EndIf	
EndIf
//--------------------------------------------

//********************************************
//eSocial/.../infoContrato/duracao	 
//********************************************			
//tpContr
If Empty((_cAlias)->&(_cAlias+"_TPCONT"))
	aAdd( aLogErro, { _cAlias +"_TPCONT", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
Else
	If !((_cAlias)->&(_cAlias+"_TPCONT") $ ("1|2|"))
		aAdd( aLogErro, { _cAlias +"_TPCONT", "000006", _cAliasCad, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
	EndIf
EndIf
//dtTerm	
If (_cAlias)->&(_cAlias+"_TPCONT") == '2' 
	If Empty((_cAlias)->&(_cAlias+"_DTTERM"))
		aAdd( aLogErro, { _cAlias +"_DTTERM", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If (_cAlias)->&(_cAlias+"_DTTERM") <= (_cAlias)->&(_cAlias+"_DTADMI")
			aAdd( aLogErro, { _cAlias +"_DTTERM", "000619", _cAliasCad, nRecno } ) //STR0619 - "Para Tipo de Contrato igual a 2 deve existir uma Data Termino posterior a Data de Admissão" 		
		EndIf
	EndIf	
Endif
//--------------------------------------------

//********************************************
//eSocial/.../infoContrato/localTrabalho 
//********************************************	
If !Empty((_cAlias)->&(_cAlias+"_TPLOGD")) .OR. !Empty((_cAlias)->&(_cAlias+"_DELOGD")) .OR. !Empty((_cAlias)->&(_cAlias+"_NRLOGD")) .OR. !Empty((_cAlias)->&(_cAlias+"_COMLGD")) .OR. ;
	!Empty((_cAlias)->&(_cAlias+"_BAIRTD")) .OR. !Empty((_cAlias)->&(_cAlias+"_CEPLTD")) .OR. !Empty((_cAlias)->&(_cAlias+"_CMUNTD")) .OR. !Empty((_cAlias)->&(_cAlias+"_UFTRBD")) 
	If !Empty((_cAlias)->&(_cAlias+"_TPINSC")) .OR. !Empty((_cAlias)->&(_cAlias+"_NRINSC")) .OR. !Empty((_cAlias)->&(_cAlias+"_DESLOT")) 
		aAdd( aLogErro, { _cAlias +"_TPINSC", "000620", _cAliasCad, nRecno } ) //STR0620 - "Para trabalhador com informações do Local de Trabalho Domestico, não deve ser preenchido os campos referentes ao Local de Trabalho (Tp. Inscrição, Nr. Inscrição,Desc. Compl.) " 		
	Else
		//********************************************
		//eSocial/.../infoContrato/localTrabalho/localTrabDom
		//********************************************		 
		//tpLograd
		If Empty((_cAlias)->&(_cAlias+"_TPLOGD"))
			aAdd( aLogErro, { _cAlias +"_TPLOGD", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			xValRegTab( "C06", (_cAlias)->&(_cAlias+"_TPLOGD"), 3, , @aLogErro, /*Data validacao periodo*/, { _cAliasCad, _cAlias +"_TPLOGD", nRecno } )
		EndIf
		//dscLograd
		If Empty((_cAlias)->&(_cAlias+"_DELOGD"))
			aAdd( aLogErro, { _cAlias +"_DELOGD", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//nrLograd
		If Empty((_cAlias)->&(_cAlias+"_NRLOGD"))
			aAdd( aLogErro, { _cAlias +"_NRLOGD", "000632", _cAliasCad, nRecno } ) //Se não houver número a ser informado, preencher com "S/N"
		EndIf
		//complemento - Sem validação
		//bairro - Sem validação
		//cep
		If Empty((_cAlias)->&(_cAlias+"_CEPLTD"))
			aAdd( aLogErro, { _cAlias +"_CEPLTD", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//codMunic
		If Empty((_cAlias)->&(_cAlias+"_CMUNTD"))
			aAdd( aLogErro, { _cAlias +"_CMUNTD", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			xValRegTab( "C07", (_cAlias)->&(_cAlias+"_CMUNTD"), 3, , @aLogErro, /*Data validacao periodo*/, { _cAliasCad, _cAlias +"_CMUNTD", nRecno } )
		EndIf
		//uf
		If Empty((_cAlias)->&(_cAlias+"_UFTRBD"))
			aAdd( aLogErro, { _cAlias +"_UFTRBD", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			xValRegTab( "C09", (_cAlias)->&(_cAlias+"_UFTRBD"), 3, , @aLogErro, /*Data validacao periodo*/, { _cAliasCad, _cAlias +"_UFTRBD", nRecno } )
		EndIf
	EndIf	

Else
	//********************************************
	//eSocial/.../infoContrato/localTrabalho/localTrabGeral	 
	//********************************************	
	If !(GetADVFVal("C87", "C87_CODIGO", xFilial("C87") + CUP->CUP_CODCAT, 1, "") $ "104|106")
		If !Empty((_cAlias)->&(_cAlias+"_TPINSC")) .OR. !Empty((_cAlias)->&(_cAlias+"_NRINSC")) .OR. !Empty((_cAlias)->&(_cAlias+"_DESSVR")) 
			//tpInsc
			If Empty((_cAlias)->&(_cAlias+"_TPINSC"))
				aAdd( aLogErro, { _cAlias +"_TPINSC", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If !(_cAlias)->&(_cAlias+"_TPINSC") $ ("1|3|4") 
		 			aAdd( aLogErro, { _cAlias +"_TPINSC", "000006", _cAliasCad, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				Endif
			EndIf
			//nrInsc
			If Empty((_cAlias)->&(_cAlias+"_NRINSC"))
				aAdd( aLogErro, { _cAlias +"_NRINSC", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				DBSelectArea( "C92" )
				C92->( DBSetOrder( 6 ))	 		
		 		if DbSeek( xFilial("C92") + (_cAlias)->&(_cAlias+"_TPINSC") + (_cAlias)->&(_cAlias+"_NRINSC") + "1")
					if !(C92->C92_STATUS == "0" .or. C92->C92_STATUS == "2" .or. C92->C92_STATUS == "4") 
						AADD(aLogErro,{"C92_NRINSC","000701","T04",nRecno }) //"Número de inscrição não válido. Faça a validação do registro S-1005(Tabela de Estabelecimentos e Obras)."
					endif 
				Else
		   			AADD(aLogErro,{_cAlias +"_NRINSC","000704",_cAlias,nRecno })	//"O número de inscrição não consta na tabela S-1005(Tabela de Estabelecimentos e Obras)."
		 		EndIf	
			EndIf	
			//descComp -> Sem validação		
		Endif
	EndIf	
EndIf
//--------------------------------------------

//********************************************
//eSocial/.../infoContrato/horContratual	 
//********************************************		
If !Empty((_cAlias)->&(_cAlias+"_QTDHJS")) .OR. !Empty((_cAlias)->&(_cAlias+"_TPJORN")) .OR. !Empty((_cAlias)->&(_cAlias+"_DTPJOR"))
	//qtdHrsSem
	//If Empty((_cAlias)->&(_cAlias+"_QTDHJS"))
		//aAdd( aLogErro, { _cAlias +"_QTDHJS", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	//EndIf
	
	IF !Empty((_cAlias)->&(_cAlias+"_TPJORN")) 
		If !(_cAlias)->&(_cAlias+"_TPJORN") $ ('1|2|9')
			aAdd( aLogErro, { _cAlias +"_TPJORN", "000006", _cAliasCad, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		Endif
	Endif
	
	//dscTpJorn
	If (_cAlias)->&(_cAlias+"_TPJORN") == '9'
		If Empty((_cAlias)->&(_cAlias+"_DTPJOR"))
			aAdd( aLogErro, { _cAlias +"_TPJORN", "000657", _cAliasCad, nRecno } ) //STR0657 - "Se o 'Tipo de jornada' for igual a '2', o campo 'Descrição do tipo de jornada' deve ser preenchido obrigatoriamente."
		EndIf
	EndIf	
	//********************************************
	//eSocial/.../infoContrato/horContratual/horario	 
	//********************************************
	If cAliasHora == "T3U"
		(cAliasHora)->(dbSetorder(1))
	Else
		(cAliasHora)->(dbSetorder(3))
	Endif
	If (cAliasHora)->( MsSeek( xFilial( cAliasHora ) + (_cAliasCad)->( &( _cAliasCad+"_ID") + &( _cAliasCad+"_VERSAO" ) ) ) )
		//Laço para geração dos registros filhos
		While (cAliasHora)->(!Eof()) .And. (cAliasHora)->( &(cAliasHora+"_FILIAL") + &(cAliasHora+"_ID") + &(cAliasHora+"_VERSAO")) == xFilial( cAliasHora ) + (_cAliasCad)->( &( _cAliasCad+"_ID") + &( _cAliasCad+"_VERSAO" ) )
			If cLayout == "2206" //Para a tabela do Layout s2205 não existe o campo _NOMEVE, Pois a mesma não é compartilhada
				lExistHora := .T.
			ElseIf (cAliasHora)->&(cAliasHora+"_NOMEVE") <> "ORIGI"
				lExistHora := .T.
			Endif
			IF lExistHora
				//dia
				If Empty((cAliasHora)->&(cAliasHora+"_CODDIA"))
					aAdd( aLogErro, { cAliasHora+"_CODDIA", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
				Else
					If !(cAliasHora)->&(cAliasHora+"_CODDIA") $ ('1|2|3|4|5|6|7|8|')
						aAdd( aLogErro, { cAliasHora+"_CODDIA", "000006", _cAliasCad, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
					Endif
				EndIf
				//codHorContrat
				If Empty((cAliasHora)->&(cAliasHora+"_CODHOR"))
					aAdd( aLogErro, { cAliasHora+"_CODHOR", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
				Else
					xValRegTab( "C90", (cAliasHora)->&(cAliasHora+"_CODHOR"), 3, , @aLogErro, /*Data validacao periodo*/, { _cAliasCad, cAliasHora+"_CODHOR", nRecno } )
				EndIf
			Endif
		
			(cAliasHora)->( dbSkip() )
		EndDo
	
	EndIf

EndIf
//--------------------------------------------

//********************************************
//eSocial/.../infoContrato/filiacaoSindical
//********************************************
//cnpjSindTrab
If !Empty((_cAlias)->&(_cAlias+"_CNPJSD"))
	If!CGC((_cAlias)->&(_cAlias+"_CNPJSD"),,.F.)
		aAdd(aLogErro,{_cAlias +"_CNPJSD", "000651", _cAliasCad,nRecno}) //"O CNPJ é inválido."
	EndIf	
EndIf
//--------------------------------------------

//********************************************
////eSocial/.../infoContrato/alvaraJudicial
//********************************************
//nrProcJud
If Empty((_cAlias)->&(_cAlias+"_ALVJUD"))
	nIdade := xFunAge( C9V->C9V_DTNASC )
	If nIdade < 14
		aAdd( aLogErro, { _cAlias +"_ALVJUD", "000758", _cAliasCad, nRecno } ) //STR0758 - "Na admissão de menores de 14 anos, o preechimentos do campo 'Id Proc Jud'(Dados do Alvará Judicial) é obrigatório."
	ElseIf ( nIdade >= 14 .and. nIdade < 16 ) .and. C87->C87_CODIGO <> "103"
		aAdd( aLogErro, { _cAlias +"_ALVJUD", "000759", _cAliasCad, nRecno } ) //STR0759 - "Na admissão de menores com a idade entre 14 e 16 anos, com 'Id. Categoria'(Categoria) diferente de 'Aprendiz', o preechimentos do campo 'Id Proc Jud'(Dados do Alvará Judicial) é obrigatório."
	EndIf
Else
	xValRegTab( "C1G", (_cAlias)->&(_cAlias+"_ALVJUD"), 8, , @aLogErro, /*Data validacao periodo*/, { _cAliasCad, _cAlias +"_ALVJUD", nRecno } )
EndIf
//--------------------------------------------

If cLayout == "2100" .or. cLayout == "2200"
	//********************************************
	//eSocial/.../sucessaoVinc
	//********************************************		
	If !Empty(CUP->CUP_CNPJEA) .OR. !Empty(CUP->CUP_MATANT) .OR. !Empty(CUP->CUP_DTINVI) .OR. !Empty(CUP->CUP_OBSVIN) 
		//cnpjEmpregAnt
		If Empty(CUP->CUP_CNPJEA)
			aAdd( aLogErro, { "CUP_CNPJEA", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If!CGC(CUP->CUP_CNPJEA,,.F.)
				aAdd(aLogErro,{"CUP_CNPJEA'", "000651", "C9V",nRecno}) //"O CNPJ é inválido."
			ElseIf Substr(CUP->CUP_CNPJEA,1,8) == Substr(SM0->M0_CGC,1,8)
				aAdd(aLogErro,{"CUP_CNPJEA'", "000745", "C9V",nRecno}) //STR0745 - "Deve ser informado um CNPJ com raiz diferente do CNPJ do declarante."   
			EndIf		
		EndIf
		//matricAnt
		If Empty(CUP->CUP_MATANT)
			aAdd( aLogErro, { "CUP_MATANT", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//dtIniVinculo
		If Empty(CUP->CUP_DTINVI)
			aAdd( aLogErro, { "CUP_DTINVI", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If CUP->CUP_DTINVI >= CUP->CUP_DTADMI
				aAdd( aLogErro, { "CUP_DTINVI", "000403", "C9V", nRecno } ) //STR0403 - "A data de início do vínculo trabalhista deve ser anterior à data de admissão do trabalhador."
			EndIf	
		EndIf
		//observacao -> Sem validação
	EndIf
	//------------------------------------------------
EndIf

If cLayout == "2100" 

	//********************************************
	//eSocial/evtCadInicial/vinculo/afastamento
	//********************************************		
	If !Empty(CUP->CUP_DTINIA) .OR. !Empty(CUP->CUP_MOTVAF)
		If !Empty(CUP->CUP_DTINIA)
			If !(CUP->CUP_DTINIA >= CUP->CUP_DTADMI)
				aAdd( aLogErro, { "CUP_DTINIA", "000656", "C9V", nRecno } ) //Deve ser uma data posterior a data de admissão 
			EndIf
		EndIf
	EndIf
	//********************************************
	//eSocial/evtCadInicial/vinculo/desligamento
	//********************************************
	If !Empty(CUP->CUP_DTDESL)
		If !(CUP->CUP_DTDESL >= CUP->CUP_DTADMI)
			aAdd( aLogErro, { "CUP_DTDESL", "000656", "C9V", nRecno } ) //Deve ser uma data posterior a data de admissão 
		EndIf
	EndIf	

EndIf
//------------------------------------------------

If cLayout == "2200"
	//********************************************
	//eSocial/evtAdmissao/vinculo/infoASO
	//********************************************
	/*Grupo Retirado a partir do Layout 2.2 do eSocial
	If !Empty(CUP->CUP_CODASO)
		//Busca as informações da ASO
		DBSelectArea( "C8B" )
		C8B->(dbSetorder(3))
		If C8B->(MsSeek(xFilial("C8B")+CUP->CUP_CODASO + "1" ))
			cDtASO := Alltrim(C8B->C8B_DTASO)
			If CM7->(MsSeek(xFilial("CM7")+C8B->C8B_CODMED))
				cNrCRM := Alltrim(CM7->CM7_NRIOC)
				If C09->(MsSeek(xFilial("C09")+CM7->CM7_NRIUF))
					cUfCRM := C09->C09_UF
				EndIf
			EndIf
		EndIf					
		//dtAsoAdm
		If Empty(cDtASO)
			aAdd( aLogErro, { "C8B_DTASO", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If dDataNasc > cDtASO   
				aAdd( aLogErro, { "C8B_DTASO", "000746", "C9V", nRecno } ) //STR0746 - "A data do Atestado de Saúde Ocupacional - ASO Admissional, deve ser posterior a data de nascimento do trabalhador"       
			Endif
		EndIf
		//nrCRM
		If Empty(cNrCRM)
			aAdd( aLogErro, { "CM7_NRIOC", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf	
		//ufCRM
		If Empty(cUfCRM)
			aAdd( aLogErro, { "C09_UF", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else*/
		//	xValRegTab( "C09", CM7->CM7_NRIUF, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "CM7_NRIUF", nRecno } )
		//EndIf	
	//EndIf

EndIf
//------------------------------------------------

Return()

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
Local cProtocolo := ""
Local cVersao    := ""
Local cEvento	 := ""

Local nI         := 0

Local aGrava     := {}
Local aGravaCUP  := {}
Local aGravaT2E  := {}
Local aGravaCRQ  := {}
Local aGravaT3L  := {}

Local oModelC9V  := Nil
Local oModelT2E  := Nil
Local oModelCUP  := Nil
Local oModelCRQ  := Nil
Local oModelT3L  := Nil

Begin Transaction

	//Posiciona o item
	("C9V")->( DBGoTo( nRecno ) )
					
	//Carrego a Estrutura dos Models a serem gravados
	oModelC9V := oModel:GetModel( "MODEL_C9V" )
	oModelCUP := oModel:GetModel( "MODEL_CUP" )
	oModelT2E := oModel:GetModel( "MODEL_T2E" )
	oModelCRQ := oModel:GetModel( "MODEL_CRQ" )							
	oModelT3L := oModel:GetModel( "MODEL_T3L" )							
	
	
	//Guardo as informações do registro corrente para rastro do registro
	cVerAnt     := oModelC9V:GetValue( "C9V_VERSAO" )
	cProtocolo  := oModelC9V:GetValue( "C9V_PROTUL" )
	cEvento	    := oModelC9V:GetValue( "C9V_EVENTO" )
	
	//Armazeno as informações correntes do cadastro( Depois da alteração do Usuário )
	
	//******************
	//Dados do Trabalhador
	//******************                         
	For nI := 1 to Len( oModelC9V:aDataModel[ 1 ] )
		Aadd( aGrava, { oModelC9V:aDataModel[ 1, nI, 1 ], oModelC9V:aDataModel[ 1, nI, 2 ] } )
	Next nI
	//------------------
	
	//*******
	//Vinculo
	//*******
	For nI := 1 to Len( oModelCUP:aDataModel[ 1 ] )
		Aadd( aGravaCUP, { oModelCUP:aDataModel[ 1, nI, 1 ], oModelCUP:aDataModel[ 1, nI, 2 ] } )
	Next nI
	//-------
	
	//***********
	//Dependentes
	//***********															
	For nI := 1 to oModel:GetModel( "MODEL_T2E" ):Length()
		oModel:GetModel( "MODEL_T2E" ):GoLine(nI)
		If !oModel:GetModel( 'MODEL_T2E' ):IsEmpty()
			If !oModel:GetModel( "MODEL_T2E" ):IsDeleted()
				aAdd(aGravaT2E,{oModelT2E:GetValue("T2E_IDDEP"),;
	                			oModelT2E:GetValue("T2E_TPDEP") ,;
	                			oModelT2E:GetValue("T2E_NOMDEP"),;
	                			oModelT2E:GetValue("T2E_DTNASC"),;
	                			oModelT2E:GetValue("T2E_CPFDEP"),;
	                			oModelT2E:GetValue("T2E_DEPIRF"),;
	               			oModelT2E:GetValue("T2E_DEPSFA"),;
	                			oModelT2E:GetValue("T2E_DPPLPS"),;
	                			oModelT2E:GetValue("T2E_INCTRB")})
			EndIf
		EndIf
	Next nI
	//-----------
	
	//*****************
	//Horario Contratual
	//*****************
	For nI := 1 to oModel:GetModel( "MODEL_CRQ" ):Length()
		oModel:GetModel( "MODEL_CRQ" ):GoLine(nI)
		If !oModel:GetModel( "MODEL_CRQ" ):IsDeleted()
			aAdd(aGravaCRQ,{oModelCRQ:GetValue("CRQ_CODDIA"),;
			                oModelCRQ:GetValue("CRQ_CODHOR")})
		EndIf
	Next nI					
	//-----------------
	
	//***********************
	//Trabalhador Substituido
	//***********************
	For nI := 1 to oModel:GetModel( "MODEL_T3L" ):Length()
		oModel:GetModel( "MODEL_T3L" ):GoLine(nI)
		If !oModel:GetModel( "MODEL_T3L" ):IsDeleted()
			aAdd(aGravaT3L,{oModelT3L:GetValue("T3L_CPF"),;
			                oModelT3L:GetValue("T3L_MATRIC")})
		EndIf
	Next nI					
	//----------------------
	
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
	operação de inclusão para o novo registro
	-----------------------------------------------------------*/
	oModel:DeActivate()
	oModel:SetOperation( 3 )
	oModel:Activate()
	
	/*----------------------------------------------------------
	Neste momento eu realizo a gravação de um novo registro idêntico
	ao original, apenas com as alterações nos campos modificados
	pelo usuário no cadastro
	-----------------------------------------------------------*/			
	//******************
	//Dados do Trabalhor
	//******************         		
	For nI := 1 to Len( aGrava )
		oModel:LoadValue( "MODEL_C9V", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
	Next nI
	
	//*******
	//Vinculo
	//*******
	For nI := 1 to Len( aGravaCUP )
		oModel:LoadValue( "MODEL_CUP", aGravaCUP[ nI, 1 ], aGravaCUP[ nI, 2 ] )
	Next nI
			
	//***********
	//Dependentes
	//***********				
	For nI := 1 to Len( aGravaT2E )
		If nI > 1
			oModel:GetModel( "MODEL_T2E" ):AddLine()
		EndIf
		oModel:LoadValue( "MODEL_T2E", "T2E_IDDEP" , aGravaT2E[nI][1] )
		oModel:LoadValue( "MODEL_T2E", "T2E_TPDEP" , aGravaT2E[nI][2] )
		oModel:LoadValue( "MODEL_T2E", "T2E_NOMDEP", aGravaT2E[nI][3] )
		oModel:LoadValue( "MODEL_T2E", "T2E_DTNASC", aGravaT2E[nI][4] )
		oModel:LoadValue( "MODEL_T2E", "T2E_CPFDEP", aGravaT2E[nI][5] )
		oModel:LoadValue( "MODEL_T2E", "T2E_DEPIRF", aGravaT2E[nI][6] )
		oModel:LoadValue( "MODEL_T2E", "T2E_DEPSFA", aGravaT2E[nI][7] )
		oModel:LoadValue( "MODEL_T2E", "T2E_DPPLPS", aGravaT2E[nI][8] )
		oModel:LoadValue( "MODEL_T2E", "T2E_INCTRB", aGravaT2E[nI][9] )
	Next nI
	
	//*****************
	//Horario Contratual
	//***************** 
	For nI := 1 to Len( aGravaCRQ )
		If nI > 1
			oModel:GetModel( "MODEL_CRQ" ):AddLine()
		EndIf
		oModel:LoadValue( "MODEL_CRQ", "CRQ_CODDIA" , aGravaCRQ[nI][1] )
		oModel:LoadValue( "MODEL_CRQ", "CRQ_CODHOR" , aGravaCRQ[nI][2] )
	Next nI		   
	
	//***********************
	//Trabalhador Substituido
	//*********************** 
	For nI := 1 to Len( aGravaT3L )
		If nI > 1
			oModel:GetModel( "MODEL_T3L" ):AddLine()
		EndIf
		oModel:LoadValue( "MODEL_T3L", "T3L_CPF" , aGravaT3L[nI][1] )
		oModel:LoadValue( "MODEL_T3L", "T3L_MATRIC" , aGravaT3L[nI][2] )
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
	
	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "E" )
	oModel:LoadValue( "MODEL_C9V", "C9V_ATIVO", "1" )
		
	FwFormCommit( oModel )
	TAFAltStat( 'C9V',"6" )

End Transaction

Return ( .T. )
