#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA256.CH"

//-------------------------------------------------------------------- 
/*/{Protheus.doc} TAFA256
Cadastro MVC de Admissão do trabalhador - 2200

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
lMenuDIf := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDIf )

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
Local oStruT80	as object
Local oStruT90	as object
Local oModel   	as object

oStruC9V := FwFormStruct( 1, "C9V" )
oStruT2E := FwFormStruct( 1, "T2E" )
oStruCUP := FwFormStruct( 1, "CUP" )
oStruCRQ := FwFormStruct( 1, "CRQ" )
oStruT3L := FwFormStruct( 1, "T3L" )
oStruT80 := FwFormStruct( 1, "T80" )
oStruT90 := FwFormStruct( 1, "T90" )
oModel   := MpFormModel():New( "TAFA256",,,{ |oModel| SaveModel( oModel ) } )

//Indica se o Model devera ser validado quando realizada operações
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC9V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT2E:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCUP:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCRQ:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
	oStruT3L:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
	oStruT80:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
	oStruT90:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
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
oModel:GetModel( "MODEL_T3L" ):SetUniqueLine( { "T3L_CPF","T3L_NOMEVE"  } )

//T80 - Filiação Sindical do Trabalhador
oModel:AddGrid ( "MODEL_T80", "MODEL_CUP", oStruT80 )
oModel:GetModel( "MODEL_T80" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T80" ):SetUniqueLine( { "T80_CNPJSD" } )
oModel:GetModel( "MODEL_T80" ):SetMaxLine(2)

//T90 - Observações do contrato de trabalho
oModel:AddGrid ( "MODEL_T90", "MODEL_CUP", oStruT90 )
oModel:GetModel( "MODEL_T90" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T90" ):SetUniqueLine( { "T90_CODOBS" } )
oModel:GetModel( "MODEL_T90" ):SetMaxLine(99)

/*-----------------------------------------------------------------------------------
Abaixo realiza-se a amarração das tabelas, no caso deste cadastro a tabela 
CUP NÃO é filha da tabela C9V, porém por questões de normalização as informações
foram desmembradas em duas tabelas, o mesmo ocorre para as tabelas T3L e CRQ, que
pelo Layout são filhas da CUP mas no TAF ficam como filhas da tabela C9V.
-------------------------------------------------------------------------------------*/
oModel:SetRelation( "MODEL_T2E",{ { "T2E_FILIAL", "xFilial('T2E')" }, { "T2E_ID", "C9V_ID" }, { "T2E_VERSAO", "C9V_VERSAO" }, { "T2E_NOMEVE", "C9V_NOMEVE" } },T2E->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_CUP",{ { "CUP_FILIAL", "xFilial('CUP')" }, { "CUP_ID", "C9V_ID" }, { "CUP_VERSAO", "C9V_VERSAO" }, { "CUP_NOMEVE", "C9V_NOMEVE" } },CUP->( IndexKey( 4 ) ) )
oModel:SetRelation( "MODEL_CRQ",{ { "CRQ_FILIAL", "xFilial('CRQ')" }, { "CRQ_ID", "C9V_ID" }, { "CRQ_VERSAO", "C9V_VERSAO" }, { "CRQ_NOMEVE", "C9V_NOMEVE" } },CRQ->( IndexKey( 3 ) ) )
oModel:SetRelation( "MODEL_T3L",{ { "T3L_FILIAL", "xFilial('T3L')" }, { "T3L_ID", "C9V_ID" }, { "T3L_VERSAO", "C9V_VERSAO" }, { "T3L_NOMEVE", "C9V_NOMEVE" } },T3L->( IndexKey( 3 ) ) )
oModel:SetRelation( "MODEL_T80",{ { "T80_FILIAL", "xFilial('T80')" }, { "T80_ID", "C9V_ID" }, { "T80_VERSAO", "C9V_VERSAO" }, { "T80_NOMEVE", "C9V_NOMEVE" } },T80->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_T90",{ { "T90_FILIAL", "xFilial('T90')" }, { "T90_ID", "C9V_ID" }, { "T90_VERSAO", "C9V_VERSAO" }, { "T90_NOMEVE", "C9V_NOMEVE" } },T90->( IndexKey( 1 ) ) )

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

Local cCmpFil		as char

Local cGrpVinc  	as char
Local cGrpVinc1 	as char
Local cGrpVinc2 	as char
Local cGrpVinc3 	as char
Local cGrpVinc4 	as char
Local cGrpVinc5 	as char
Local cGrpVinc6 	as char

Local cGrpCelet  	as char
Local cGrpCelet1 	as char
Local cGrpCelet2 	as char
Local cGrpCelet3 	as char
Local cGrpCelet4 	as char
Local cGrpCelet5 	as char
Local cGrpCelet6 	as char

Local cGrpContr  	as char
Local cGrpContr1 	as char
Local cGrpContr2 	as char
Local cGrpContr3 	as char
Local cGrpContr4 	as char
Local cGrpContr5 	as char
Local cGrpContr6 	as char
Local cGrpContr7 	as char

Local cGrpTra1   	as char
Local cGrpTra2   	as char
Local cGrpTra3   	as char
Local cGrpTra4   	as char
Local cGrpTra5   	as char
Local cGrpTra6   	as char
Local cGrpTra7   	as char
Local cGrpTra8   	as char
Local cGrpTra9   	as char 
Local cGrpTra10  	as char

Local nI        	as numeric

Local aCmpGrp   	as array

Local oModel    	as object
Local oView     	as object

Local oStruT2E  	as object
Local oStruCUP  	as object
Local oStruCRQ  	as object
Local oStruT3L  	as object
Local oStruT80  	as object
Local oStruT90  	as object

Local oStruC9Va 	as object
Local oStruC9Vb 	as object
Local oStruC9Vc 	as object
Local oStruC9Vd 	as object
Local oStruC9Ve 	as object
Local oStruC9Vf 	as object
Local oStruCUPa 	as object
Local oStruCUPb 	as object
Local oStruCUPc 	as object
Local oStruCUPd 	as object
Local lCmpEdit  	as logical

nI			:= 0
aCmpGrp	:= {}
lCmpEdit	:= .F.
cCmpFil	:= ""
cGrpVinc	:= ""
cGrpVinc1	:= ""
cGrpVinc2	:= ""
cGrpVinc3	:= ""
cGrpVinc4	:= ""
cGrpVinc5	:= ""
cGrpVinc6	:= ""

cGrpCelet	:= ""
cGrpCelet1	:= ""
cGrpCelet2	:= ""
cGrpCelet3	:= ""
cGrpCelet4	:= ""
cGrpCelet5	:= ""
cGrpCelet6	:= ""

cGrpContr	:= ""
cGrpContr1	:= ""
cGrpContr2	:= ""
cGrpContr3	:= ""
cGrpContr4	:= ""
cGrpContr5	:= ""
cGrpContr6	:= ""
cGrpContr7	:= ""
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

oModel		:= Nil
oView		:= Nil
oStruT2E	:= Nil
oStruCUP	:= Nil
oStruCRQ	:= Nil
oStruT3L	:= Nil
oStruT80	:= Nil
oStruT90	:= Nil
oStruC9Va	:= Nil
oStruC9Vb	:= Nil
oStruC9Vc	:= Nil
oStruC9Vd	:= Nil
oStruC9Ve	:= Nil
oStruC9Vf	:= Nil
oStruCUPa	:= Nil
oStruCUPb	:= Nil
oStruCUPc	:= Nil
oStruCUPd	:= Nil

oModel    := FWLoadModel( "TAFA256" )
oView     := FWFormView():New()

oStruT2E  := FWFormStruct( 2, "T2E" )
oStruCUP  := FWFormStruct( 2, "CUP" )
oStruCRQ  := FWFormStruct( 2, "CRQ" )
oStruT3L  := FWFormStruct( 2, "T3L" )
oStruT80  := FWFormStruct( 2, "T80" )
oStruT90  := FWFormStruct( 2, "T90" )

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
cGrpVinc	:= "C9V_MATRIC|"
oStruC9Vf	:= FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cGrpVinc } ) //Campo Matrícula do Trabalhador

cGrpVinc2	:= "CUP_TPREGT|CUP_TPREGP|"
cGrpVinc3	:= "CUP_CNPJEA|CUP_MATANT|CUP_DTINVI|CUP_OBSVIN|"
cGrpVinc4	:= "CUP_DTINIA|CUP_MOTVAF|CUP_DMOTVA|"
cGrpVinc5	:= "CUP_DTDESL|"
cGrpVinc6	:= "CUP_CPFSUB|CUP_MATRAN|CUP_DTTRAN|"

cGrpVinc1	+= cGrpVinc2 + cGrpVinc3 + cGrpVinc4 + cGrpVinc5 + cGrpVinc6
oStruCUPa	:= FwFormStruct( 2, "CUP",{|x| AllTrim( x ) + "|" $ cGrpVinc1 } ) //Campos do folder Informações de Vínculo

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador Celetista
-------------------------------------------------------------------------------------*/
cGrpCelet1 := "CUP_DTADMI|CUP_TPADMI|CUP_INDADM|CUP_TPREGJ|CUP_NATATV|CUP_DATAB|CUP_CNPJCP|"
cGrpCelet2 := "CUP_FGTSOP|CUP_DTFGTS|"
cGrpCelet3 := "CUP_MOTCON|CUP_JUSHIP|CUP_TPINCL|"
cGrpCelet4 := "CUP_TPINST|CUP_NRINST|"
cGrpCelet5 := "CUP_TPINTT|CUP_NRINTT|"
cGrpCelet6 := "CUP_TPINAP|CUP_NRINAP|"

cGrpCelet += cGrpCelet1 + cGrpCelet2 + cGrpCelet3 + cGrpCelet4 + cGrpCelet5 + cGrpCelet6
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
cGrpContr3 := "CUP_TPCONT|CUP_DTTERM|CUP_CLAUAS|"
cGrpContr4 := "CUP_TPINSC|CUP_NRINSC|CUP_DESLOT|"
cGrpContr5 := "CUP_TPLOGD|CUP_DSCTPL|CUP_DELOGD|CUP_NRLOGD|CUP_COMLGD|CUP_BAIRTD|CUP_CEPLTD|CUP_CMUNTD|CUP_DSCMTD|CUP_UFTRBD|CUP_DUFTRD|"
cGrpContr6 := "CUP_QTDHJS|CUP_TPJORN|CUP_DTPJOR|CUP_TMPARC|"
cGrpContr7 := "CUP_ALVJUD|CUP_DALVJU|"

cGrpContr += cGrpContr1 + cGrpContr2 + cGrpContr3 + cGrpContr4 + cGrpContr5 + cGrpContr6 + cGrpContr7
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
oStruCUPa:AddGroup("GRP_VINCULO_03",STR0031,"",1)//Informações sobre o ASO Admissional
oStruCUPa:AddGroup("GRP_VINCULO_04",STR0060,"",1)//Informações do Afastamento do Trabalhador
oStruCUPa:AddGroup("GRP_VINCULO_05",STR0061,"",1)//Informações do Desligamento do Trabalhador
oStruCUPa:AddGroup("GRP_VINCULO_06",STR0068,"",1)//Informações do Empregado Doméstico Transferido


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
/*
aCmpGrp := StrToKArr(cGrpVinc4,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_03")
Next nI
*/
aCmpGrp := StrToKArr(cGrpVinc4,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_04")
Next nI

aCmpGrp := StrToKArr(cGrpVinc5,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_05")
Next nI

aCmpGrp := StrToKArr(cGrpVinc6,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_06")
Next nI


/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador Celetista
-------------------------------------------------------------------------------------*/
oStruCUPb:AddGroup("GRP_CELETISTA_01",STR0050,"",1) //Informações de Trabalhador Celetista
oStruCUPb:AddGroup("GRP_CELETISTA_02",STR0040,"",1) //Informações do FGTS
oStruCUPb:AddGroup("GRP_CELETISTA_03",STR0037,"",1) //Dados sobre Trabalho Temporário
oStruCUPb:AddGroup("GRP_CELETISTA_04",STR0066,"",1) //Identificação do Tomador de Serviço
oStruCUPb:AddGroup("GRP_CELETISTA_05",STR0067,"",1) //Identificação do Estabelecimento Vinculado
oStruCUPb:AddGroup("GRP_CELETISTA_06",STR0064,"",1) //Identificação do Contratante de Aprendiz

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

aCmpGrp := StrToKArr(cGrpCelet5,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPb:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CELETISTA_05")
Next nI

aCmpGrp := StrToKArr(cGrpCelet6,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPb:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CELETISTA_06")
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
oStruCUPd:AddGroup("GRP_CONTRATO_07",STR0048,"",1) //Informações do Alvará Judicial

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

/*====================================================================================
                            Validação dos Campos editáveis:
Em caso de retificação eu permito editar, apenas os campos que NÃO estão nos eventos 
de alteração (S2205 ou S2206)
======================================================================================*/
If Type( "INCLUI" ) <> "U"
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
oStruT80:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
oStruT90:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)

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

oView:AddGrid( "VIEW_T80", oStruT80, "MODEL_T80" )
oView:EnableTitleView("VIEW_T80",STR0065) //"Filiação Sindical do Trabalhador"

oView:AddGrid( "VIEW_T90", oStruT90, "MODEL_T90" )
oView:EnableTitleView("VIEW_T90",STR0069) //"Observações do Contrato de Trabalho"
oView:AddIncrementField( "VIEW_T90", "T90_CODOBS" )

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
oView:CreateHorizontalBox("CUPd" ,75,,,"VINCULO","ABA04")
oView:CreateHorizontalBox("GRIDS",25,,,"VINCULO","ABA04")

oView:CreateFolder( "FOLDER_PRINCIPAL_VINCULO" , "GRIDS" )

oView:AddSheet( "FOLDER_PRINCIPAL_VINCULO", 'ABA01', STR0049 ) //"Informações Diárias do Horário Contratual"
oView:CreateHorizontalBox( 'CRQ', 100,,, "FOLDER_PRINCIPAL_VINCULO", 'ABA01' )

oView:AddSheet( "FOLDER_PRINCIPAL_VINCULO", 'ABA02', STR0065 ) //"Filiação Sindical do Trabalhador"
oView:CreateHorizontalBox( 'T80', 100,,, "FOLDER_PRINCIPAL_VINCULO", 'ABA02' )

oView:AddSheet( "FOLDER_PRINCIPAL_VINCULO", 'ABA03', STR0069 ) //"Observações do Contrato de Trabalho"
oView:CreateHorizontalBox( 'T90', 100,,, "FOLDER_PRINCIPAL_VINCULO", 'ABA03' )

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
oView:SetOwnerView( "VIEW_T2E" , "T2E"  )
oView:SetOwnerView( "VIEW_CRQ" , "CRQ"  )
oView:SetOwnerView( "VIEW_T3L" , "T3L"  )
oView:SetOwnerView( "VIEW_T80" , "T80"  )
oView:SetOwnerView( "VIEW_T90" , "T90"  )

//Tratamento para que alguns campos de controle interno não sejam exibidos no browse
lMenuDIf := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDIf )

oStruT3L:RemoveField("T3L_NOMEVE")
oStruCRQ:RemoveField("CRQ_NOMEVE")
oStruT2E:RemoveField("T2E_NOMEVE")
oStruT80:RemoveField("T80_NOMEVE")
oStruT90:RemoveField("T90_NOMEVE")

If !lMenuDif
	xFunRmFStr(@oStruC9Va,"C9V")
	xFunRmFStr(@oStruT3L ,"T3L")
	xFunRmFStr(@oStruCRQ ,"CRQ")
	xFunRmFStr(@oStruT80 ,"T80")
	xFunRmFStr(@oStruT90 ,"T90")
EndIf

Return( oView )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF256Carr
Função que armazena nos arrays as informações correntes do cadastro

@Param 

oModelC9V	- Model da tabela C9V
oModelT3L	- Model da tabela T3L
oModelT2E	- Model da tabela T2E
oModelCUP	- Model da tabela CUP
oModelCRQ	- Model da tabela CRQ
oModelT80	- Model da tabela T80
oModelT90	- Model da tabela T90
aGrava		- Array que armazena as informações da tabela C9V
aGravaT3L	- Array que armazena as informações da tabela T3L
aGravaT2E	- Array que armazena as informações da tabela T2E
aGravaCUP	- Array que armazena as informações da tabela CUP
aGravaCRQ	- Array que armazena as informações da tabela CRQ
aGravaT80	- Array que armazena as informações da tabela T80
aGravaT90	- Array que armazena as informações da tabela T90

@Return .T.

@Author Paulo Sérgio V.B. Santana
@Since 29/03/2016
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF256Carr( oModel, oModelC9V, oModelCUP, oModelT2E, oModelCRQ, oModelT3L, oModelT80, oModelT90, aGrava, aGravaCUP, aGravaT2E, aGravaCRQ, aGravaT3L, aGravaT80, aGravaT90 )
	
Local nI as numeric
	
Default oModel	:= Nil
Default oModelC9V	:= Nil
Default oModelCUP	:= Nil
Default oModelT2E	:= Nil
Default oModelCRQ	:= Nil
Default oModelT3L	:= Nil
Default oModelT80	:= Nil
Default oModelT90	:= Nil

Default aGrava	:= {}
Default aGravaCUP	:= {}
Default aGravaT2E	:= {}
Default aGravaCRQ	:= {}
Default aGravaT3L	:= {}
Default aGravaT80	:= {}
Default aGravaT90	:= {}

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
		aAdd(aGravaT3L,{oModelT3L:GetValue("T3L_CPF")})
	EndIf
Next nI					
//----------------------		

//*********************************
//Filiação Sindical do Trabalhador
//*********************************
For nI := 1 to oModel:GetModel( "MODEL_T80" ):Length()
	oModel:GetModel( "MODEL_T80" ):GoLine(nI)
	If !oModel:GetModel( "MODEL_T80" ):IsDeleted()
		aAdd(aGravaT80,{oModelT80:GetValue("T80_CNPJSD")})
	EndIf
Next nI					
//----------------------				

//************************************
//Observações do contrato de trabalho
//************************************
For nI := 1 to oModel:GetModel( "MODEL_T90" ):Length()
	oModel:GetModel( "MODEL_T90" ):GoLine(nI)
	If !oModel:GetModel( "MODEL_T90" ):IsDeleted()
		aAdd(aGravaT90,{oModelT90:GetValue("T90_CODOBS"),;
						oModelT90:GetValue("T90_OBSERV")})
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
Static Function TAF256Comm( oModel, oModelC9V, oModelCUP, oModelT2E, oModelCRQ, oModelT3L, oModelT80, oModelT90, aGrava, aGravaCUP, aGravaT2E, aGravaCRQ, aGravaT3L, aGravaT80, aGravaT90 )

Local cVersao    	as char
Local cVerAnt    	as char
Local cProtocolo 	as char
Local cEvento    	as char

Local nI 		 	as numeric	

Default oModel	:= Nil
Default oModelC9V	:= Nil
Default oModelCUP	:= Nil
Default oModelT2E	:= Nil
Default oModelCRQ	:= Nil
Default oModelT3L	:= Nil
Default oModelT80	:= Nil
Default oModelT90	:= Nil

Default aGrava	:= {}
Default aGravaCUP	:= {}
Default aGravaT2E	:= {}
Default aGravaCRQ	:= {}
Default aGravaT3L	:= {}
Default aGravaT80	:= {}
Default aGravaT90	:= {}

cVersao	:= ""
cVerAnt	:= ""
cProtocolo	:= ""
cEvento	:= ""	

nI 			:= 0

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
	oModel:LoadValue( "MODEL_T2E", "T2E_INCTRB", aGravaT2E[nI][8] )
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
	oModel:LoadValue( "MODEL_T3L", "T3L_CPF" 	  , aGravaT3L[nI][1] )
Next nI					
//----------------------

//********************************
//Filiação Sindical do Trabalhador
//********************************
For nI := 1 to Len( aGravaT80 )
	If nI > 1
		oModel:GetModel( "MODEL_T80" ):AddLine()
	EndIf
	oModel:LoadValue( "MODEL_T80", "T80_CNPJSD" , aGravaT80[nI][1] )
Next nI					
//----------------------

//***********************************
//Observações do contrato de trabalho
//***********************************
For nI := 1 to Len( aGravaT90 )
	If nI > 1
		oModel:GetModel( "MODEL_T90" ):AddLine()
	EndIf
	oModel:LoadValue( "MODEL_T90", "T90_CODOBS" , aGravaT90[nI][1] )
	oModel:LoadValue( "MODEL_T90", "T90_OBSERV" , aGravaT90[nI][2] )
Next nI					
//----------------------


cVersao	:= xFunGetVer()
cVerAnt   	:= C9V->C9V_VERSAO
cProtocolo	:= C9V->C9V_PROTUL
cEvento   	:= C9V->C9V_EVENTO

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
S-2200 do eSocial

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
Function FRulVinc( cCabecVinc, cLayout, cAlias, cInconMsg, nSeqErrGrv, lTransmit, oModel, cCodEvent, cOwner )

Local aRull	:= {}         

Default cCabecVinc	:= ""
Default cLayout		:= ""
Default cAlias		:= "CUP"
Default cInconMsg	:= ""
Default nSeqErrGrv	:= 0
Default lTransmit	:= .F.
Default oModel		:= Nil
Default cCodEvent	:= ""
Default cOwner 		:= ""

//*******
//eSocial/.../
//*******
If cLayout == "2200" 
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/tpRegTrab"))
		aAdd( aRull, { cAlias + "_TPREGT", cCabecVinc + "/tpRegTrab", "C", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/tpRegPrev"))
		aAdd( aRull, { cAlias + "_TPREGP", cCabecVinc + "/tpRegPrev", "C", .F.} )
	EndIf
	
Else
	
	If cLayout <> "2206" 
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/vinculo/tpRegTrab"))
			aAdd( aRull, { cAlias + "_TPREGT", cCabecVinc + "/vinculo/tpRegTrab", "C", .F.} )
		EndIf
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/vinculo/tpRegPrev"))
		aAdd( aRull, { cAlias + "_TPREGP", cCabecVinc + "/vinculo/tpRegPrev", "C", .F.} )
	EndIf
	
	If cLayout == "2200" .Or. cLayout == "2300"
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/cadIni"))
			aAdd( aRull, { "C9V_CADINI", cCabecVinc + "/cadIni", "C", .F.} )
		EndIf
	Endif
	
EndIf

//-------------

//*************
//eSocial/.../infoRegimeTrab/infoCeletista
//*************
If cLayout == "2200" 
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/dtAdm"))
		aAdd( aRull, { cAlias + "_DTADMI", cCabecVinc + "/infoRegimeTrab/infoCeletista/dtAdm", "D", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/tpAdmissao"))
		aAdd( aRull, { cAlias + "_TPADMI", cCabecVinc + "/infoRegimeTrab/infoCeletista/tpAdmissao", "C", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/indAdmissao"))
		aAdd( aRull, { cAlias + "_INDADM", cCabecVinc + "/infoRegimeTrab/infoCeletista/indAdmissao", "C", .F.} )
	EndIf

EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/tpRegJor"))
	aAdd( aRull, { cAlias + "_TPREGJ", cCabecVinc + "/infoRegimeTrab/infoCeletista/tpRegJor", "C", .F.} )
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/natAtividade"))
	aAdd( aRull, { cAlias + "_NATATV", cCabecVinc + "/infoRegimeTrab/infoCeletista/natAtividade", "C", .F.} )
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/dtBase"))
	aAdd( aRull, { cAlias + "_DATAB" , cCabecVinc + "/infoRegimeTrab/infoCeletista/dtBase", "C", .F.} )
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/cnpjSindCategProf"))
	aAdd( aRull, { cAlias + "_CNPJCP", cCabecVinc + "/infoRegimeTrab/infoCeletista/cnpjSindCategProf", "C", .F.} )
EndIf
//------------

//*************
//eSocial/.../infoRegimeTrab/infoCeletista/FGTS
//*************
If cLayout == "2200"
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/FGTS/opcFGTS"))
		aAdd( aRull, { cAlias + "_FGTSOP", cCabecVinc + "/infoRegimeTrab/infoCeletista/FGTS/opcFGTS", "C", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/FGTS/dtOpcFGTS"))
		aAdd( aRull, { cAlias + "_DTFGTS", cCabecVinc + "/infoRegimeTrab/infoCeletista/FGTS/dtOpcFGTS", "D", .F.} )
	EndIf

EndIf
//------------

If cLayout == "2200"
	//*************
	//eSocial/.../infoRegimeTrab/infoCeletista/trabTemporario
	//************
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/hipLeg"))
		aAdd( aRull, { cAlias + "_MOTCON", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/hipLeg", "C", .F. } )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/justContr"))
		aAdd( aRull, { cAlias + "_JUSHIP", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/justContr", "C", .F. } )
	EndIf

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/tpInclContr"))
		aAdd( aRull, { cAlias + "_TPINCL", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/tpInclContr", "C", .F. } )
	EndIf
	//-------------

	//*************
	//eSocial/.../infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ
	//*************
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ/tpInsc"))
		aAdd( aRull, { cAlias + "_TPINST", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ/tpInsc", "C", .F. } )
	Endif
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ/nrInsc"))
		aAdd( aRull, { cAlias + "_NRINST", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ/nrInsc", "C", .F. } )
	Endif
	//------------
	
	//*************
	//eSocial/.../infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ/ideEstabVinc
	//*************
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ/ideEstabVinc/tpInsc"))
		aAdd( aRull, { cAlias + "_TPINTT", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ/ideEstabVinc/tpInsc", "C", .F. } )
	Endif 


	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ/ideEstabVinc/nrInsc"))
		aAdd( aRull, { cAlias + "_NRINTT", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ/ideEstabVinc/nrInsc", "C", .F. } )
	Endif
	//------------

	//*************
	//eSocial/.../infoRegimeTrab/infoCeletista/aprend
	//*************
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/aprend/tpInsc"))
		aAdd( aRull, { cAlias + "_TPINAP", cCabecVinc + "/infoRegimeTrab/infoCeletista/aprend/tpInsc", "C", .F. } )
	Endif
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/aprend/nrInsc"))
		aAdd( aRull, { cAlias + "_NRINAP", cCabecVinc + "/infoRegimeTrab/infoCeletista/aprend/nrInsc", "C", .F. } )
	Endif
	//------------

	//*************
	//eSocial/.../infoRegimeTrab/infoEstatutario
	//*************
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoEstatutario/indProvim"))
		aAdd( aRull, { cAlias + "_INDPRO", cCabecVinc + "/infoRegimeTrab/infoEstatutario/indProvim", "C", .F. } )
	Endif

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoEstatutario/tpProv"))
		aAdd( aRull, { cAlias + "_TIPPRO", cCabecVinc + "/infoRegimeTrab/infoEstatutario/tpProv", "C", .F. } )
	Endif

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoEstatutario/dtNomeacao"))
		aAdd( aRull, { cAlias + "_DTNOME", cCabecVinc + "/infoRegimeTrab/infoEstatutario/dtNomeacao", "D", .F. } )
	Endif

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoEstatutario/dtPosse"))
		aAdd( aRull, { cAlias + "_DTPOSS", cCabecVinc + "/infoRegimeTrab/infoEstatutario/dtPosse", "D", .F. } )
	Endif 
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoEstatutario/dtExercicio"))
		aAdd( aRull, { cAlias + "_DTEXER", cCabecVinc + "/infoRegimeTrab/infoEstatutario/dtExercicio", "D", .F. } )
	Endif
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoEstatutario/infoDecJud/nrProcJud"))
		aAdd( aRull, { cAlias + "_NPROJE", cCabecVinc + "/infoRegimeTrab/infoEstatutario/infoDecJud/nrProcJud", "C", .F. } )
	Endif
	//-------------		
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoEstatutario/tpPlanRP"))
	aAdd( aRull, { cAlias + "_TPLASM", cCabecVinc + "/infoRegimeTrab/infoEstatutario/tpPlanRP", "C", .F. } )
Endif

If cLayout == "2206"
	//***********************
	//eSocial/.../infoRegimeTrab/infoCeletista/trabTemp
	//*******************8***
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemp/justProrr"))
		aAdd( aRull, { cAlias + "_JUSTPR", cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemp/justProrr", "C", .F. } )
	Endif
	
EndIf

//*************
//eSocial/.../infoContrato
//*************
If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/codCargo" ))
	aAdd( aRull, { cAlias + "_CODCGO", FGetIdInt( "codCargo" , "", cCabecVinc + "/infoContrato/codCargo",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} )
Endif

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/codFuncao"))
	aAdd( aRull, { cAlias + "_CODFUN", FGetIdInt( "codFuncao", "", cCabecVinc + "/infoContrato/codFuncao",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} )
Endif

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/codCateg"))
	aAdd( aRull, { cAlias + "_CODCAT", FGetIdInt( "codCateg" , "", cCabecVinc + "/infoContrato/codCateg",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} )
Endif

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/codCarreira"))
	aAdd( aRull, { cAlias + "_CODCAR", FGetIdInt( "codCarreira" , "", cCabecVinc + "/infoContrato/codCarreira",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} )
Endif

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/dtIngrCarr"))
	aAdd( aRull, { cAlias + "_DTINGC", cCabecVinc + "/infoContrato/dtIngrCarr", "D", .F. } )
Endif

//------------

//*************
//eSocial/.../infoContrato/remuneracao
//*************
If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/remuneracao/vrSalFx"))
	aAdd( aRull, { cAlias + "_VLSLFX", cCabecVinc + "/infoContrato/remuneracao/vrSalFx", "N", .F.} )
Endif                                                                                                   

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/remuneracao/undSalFixo"))
	aAdd( aRull, { cAlias + "_UNSLFX", cCabecVinc + "/infoContrato/remuneracao/undSalFixo", "C", .F.} )
Endif

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/remuneracao/dscSalVar"))
	aAdd( aRull, { cAlias + "_DESSVR", cCabecVinc + "/infoContrato/remuneracao/dscSalVar", "C", .F.} )
Endif
//-------------

//*************
//eSocial/.../infoContrato/duracao
//*************
If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/duracao/tpContr"))
	aAdd( aRull, { cAlias + "_TPCONT", cCabecVinc + "/infoContrato/duracao/tpContr", "C", .F.} )
Endif   

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/duracao/dtTerm"))
	aAdd( aRull, { cAlias + "_DTTERM", cCabecVinc + "/infoContrato/duracao/dtTerm" , "D", .F.} )
Endif

If cLayout == "2200"
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/duracao/clauAssec"))
		aAdd( aRull, { cAlias + "_CLAUAS", xFunTrcSN( TAFExisTag( cCabecVinc + "/infoContrato/duracao/clauAssec", ) ,2),"C", .T.} )
	Endif
Endif

//-------------

//*************
//eSocial/.../infoContrato/localTrabalho/localTrabGeral
//*************	
If TafXNode( oDados , cCodEvent, cOwner, ( cCabecVinc + "/infoContrato/localTrabalho/localTrabGeral/tpInsc"))
	aAdd( aRull, { cAlias + "_TPINSC", cCabecVinc + "/infoContrato/localTrabalho/localTrabGeral/tpInsc", "C", .F. } )
Endif

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/localTrabalho/localTrabGeral/nrInsc"))
	aAdd( aRull, { cAlias + "_NRINSC", cCabecVinc + "/infoContrato/localTrabalho/localTrabGeral/nrInsc", "C", .F. } )
Endif

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/localTrabalho/localTrabGeral/descComp"))
	aAdd( aRull, { cAlias + "_DESLOT", cCabecVinc + "/infoContrato/localTrabalho/localTrabGeral/descComp", "C", .F. } )
Endif
//-------------

//*************
//eSocial/.../infoContrato/localTrabalho/localTrabDom
//*************

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/tpLograd"))
	aAdd( aRull, { cAlias + "_TPLOGD", FGetIdInt( "tpLograd", "", cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/tpLograd",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } )
Endif

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/dscLograd"))
	aAdd( aRull, { cAlias + "_DELOGD", cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/dscLograd", "C", .F. } )
Endif

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/nrLograd"))
	aAdd( aRull, { cAlias + "_NRLOGD", cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/nrLograd",  "C", .F.} )
Endif

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/complemento"))
	aAdd( aRull, { cAlias + "_COMLGD", cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/complemento", "C", .F.} )
Endif

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/bairro"))
	aAdd( aRull, { cAlias + "_BAIRTD", cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/bairro", "C", .F.} )
Endif

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/cep"))
	aAdd( aRull, { cAlias + "_CEPLTD", cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/cep", "C", .F.} )
Endif 

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/uf")) .And. TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/codMunic"))
	aAdd( aRull, { cAlias + "_CMUNTD", FGetIdInt( "uf", "codMunic",;
	                                        cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/uf",;
                                        cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/codMunic",,,@cInconMsg, @nSeqErrGrv ), "C", .T.} )                                   
Endif

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/uf"))
	aAdd( aRull, { cAlias + "_UFTRBD", FGetIdInt( "uf", "", cCabecVinc + "/infoContrato/localTrabalho/localTrabDom/uf",,,,@cInconMsg, @nSeqErrGrv ), "C", .T.} )
Endif
//-------------	

//*************
//eSocial/.../infoContrato/horContratual
//*************
If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/horContratual/qtdHrsSem"))
	aAdd( aRull, { cAlias + "_QTDHJS", cCabecVinc + "/infoContrato/horContratual/qtdHrsSem","N", .F.} )
Endif

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/horContratual/tpJornada"))
	aAdd( aRull, { cAlias + "_TPJORN", cCabecVinc + "/infoContrato/horContratual/tpJornada", "C", .F.} )
Endif                                                                                                       

If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/horContratual/dscTpJorn"))
	aAdd( aRull, { cAlias + "_DTPJOR", cCabecVinc + "/infoContrato/horContratual/dscTpJorn", "C", .F. } )
Endif  

If TafXNode( oDados , cCodEvent, cOwner, ( cCabecVinc + "/infoContrato/horContratual/tmpParc" ))
	aAdd( aRull, { cAlias + "_TMPARC", cCabecVinc + "/infoContrato/horContratual/tmpParc", "C", .F. } )
EndIf
//-------------

//*************
//eSocial/.../infoContrato/alvaraJudicial
//*************
If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/alvaraJudicial/nrProcJud"))	
	aAdd( aRull, { cAlias + "_ALVJUD", FGetIdInt( "", "nrProcJud",, cCabecVinc + "/infoContrato/alvaraJudicial/nrProcJud",,,@cInconMsg, @nSeqErrGrv),"C", .T.} )
Endif
//--------------
If cLayout == "2206"
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoContrato/servPubl/mtvAlter"))	
		aAdd( aRull, { cAlias + "_MTVALT", cCabecVinc + "/infoContrato/servPubl/mtvAlter","C", .F.} )
	Endif
EndIf

If cLayout == "2200"
	//*************
	//eSocial/.../sucessaoVinc
	//*************
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/sucessaoVinc/cnpjEmpregAnt"))	
		aAdd( aRull, { cAlias + "_CNPJEA", cCabecVinc + "/sucessaoVinc/cnpjEmpregAnt", "C", .F. } )
	Endif
   
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/sucessaoVinc/matricAnt"))
		aAdd( aRull, { cAlias + "_MATANT", cCabecVinc + "/sucessaoVinc/matricAnt", "C", .F. } )
	Endif
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/sucessaoVinc/dtTransf"))
		aAdd( aRull, { cAlias + "_DTINVI", cCabecVinc + "/sucessaoVinc/dtTransf", "D", .F. } )
	Endif
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/sucessaoVinc/observacao"))	
		aAdd( aRull, { cAlias + "_OBSVIN", cCabecVinc + "/sucessaoVinc/observacao", "M", .F. } )
	Endif
	//-------------
EndIf

If cLayout == "2200"
	//*************
	//eSocial/evtCadInicial/afastamento
	//*************
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/afastamento/dtIniAfast"))
		aAdd( aRull, { cAlias + "_DTINIA", cCabecVinc + "/afastamento/dtIniAfast", "D", .F. } )
	Endif
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/afastamento/codMotAfast"))	
		aAdd( aRull, { cAlias + "_MOTVAF", FGetIdInt( "codMotAfast", "", cCabecVinc + "/afastamento/codMotAfast",,,,@cInconMsg, @nSeqErrGrv),"C", .T.} )
	Endif
	//-------------
	
	//*************
	//eSocial/evtCadInicial/desligamento
	//*************
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/desligamento/dtDeslig"))
		aAdd( aRull, { cAlias + "_DTDESL", cCabecVinc + "/desligamento/dtDeslig", "D", .F. } )
	Endif
	//-------------

	//*************
	//eSocial/evtCadInicial/transfDom
	//*************
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/transfDom/cpfSubstituido"))
		aAdd( aRull, { cAlias + "_CPFSUB", cCabecVinc + "/transfDom/cpfSubstituido", "C", .F. } )
	Endif

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/transfDom/matricAnt"))
		aAdd( aRull, { cAlias + "_MATRAN", cCabecVinc + "/transfDom/matricAnt", "C", .F. } )
	Endif

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/transfDom/dtTransf"))
		aAdd( aRull, { cAlias + "_DTTRAN", cCabecVinc + "/transfDom/dtTransf", "D", .F. } )
	Endif
	//-------------

EndIf

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} FRulCad
Regras para gravacao das informacoes de trabalhador do cadastro dos registros 
S-2200, S-2205, S-2206, S-2300 e S-2306 do eSocial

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
Function FRulCad( cCabecTrab, cLayout, cAlias, cCabecVinc, cInconMsg, nSeqErrGrv, lTransmit, oModel, aChave, aIncons, cCodEvent, cOwner, aChaveOri)

Local cDDDPrincip 	:= ""
Local cDDDAlter   	:= ""
Local cTelPrincip 	:= ""
Local cTelAlter	 	:= ""
Local cTelFull	 	:= ""
Local aTelefone  	:= {}
Local aTelAlter    	:= {}
Local aRull      	:= {}
Local aAreaC9V	 	:= ""

Default cCabecTrab	:= ""
Default cLayout		:= ""
Default cAlias		:= "C9V
Default cCabecVinc	:= ""
Default cInconMsg		:= ""
Default nSeqErrGrv	:= 0
Default lTransmit		:= .F.	
Default oModel		:= Nil			
Default aChave		:= {}
Default aIncons		:= {}
Default cCodEvent		:= ""
Default cOwner		:= ""
Default aChaveOri   := {}

//########################################
//Inicio das TAGs - Trabalhador
//########################################
//***********
///eSocial/.../
//***********
If cLayout <> "2205"
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/cpfTrab"))
		aAdd( aRull, { cAlias + "_CPF", cCabecTrab + "/cpfTrab", "C", .F. } )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nisTrab"))
		aAdd( aRull, { cAlias + "_NIS", cCabecTrab + "/nisTrab", "C", .F. } )	
	EndIf
	
	If cLayout == "2200" .or. cLayout == "2206"  
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/matricula")) .or. TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/matricula"))
			aAdd( aRull, { cAlias + "_MATRIC", Iif(cLayout == "2206",cCabecTrab,cCabecVinc) + "/matricula", "C", .F. } )
		EndIf
		
		If cLayout == "2200"	
			If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/cadIni")) 
				aAdd( aRull, { cAlias + "_CADINI", xFunTrcSN( TAFExisTag( cCabecVinc + "/cadIni" ) ,2), "C", .T.} )
			EndIf
		EndIf
			
		If cLayout == "2206"
			If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/dtAlteracao"))
				aAdd( aRull, { cAlias + "_DTALT", + cCabecVinc + "/dtAlteracao", "D", .F.} )
			EndIf 
			
			If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/dtEf"))
				aAdd( aRull, { cAlias + "_DTEF", + cCabecVinc + "/dtEf", "D", .F.} )
			EndIf 
			
			If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/dscAlt"))
				aAdd( aRull, { cAlias + "_DESALT", + cCabecVinc + "/dscAlt", "C", .F.} )
			EndIf
		Endif
	EndIf
	
	If cLayout == "2306"
		If TafXNode( oDados , cCodEvent, cOwner, ("/eSocial/evtTSVAltContr/infoTSVAlteracao/dtAlteracao"))
			aAdd( aRull, { cAlias + "_DTALT", "/eSocial/evtTSVAltContr/infoTSVAlteracao/dtAlteracao", "D", .F.} )
		EndIf
	EndIf

	If cLayout == "2300"
		If !TAFColumnPos( "C9V_CATCI" )
			If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/codCateg"))
				aAdd( aRull, { cAlias + "_CATAV" , FGetIdInt( "codCateg" , "", cCabecVinc + "/codCateg",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } )
			Endif
		
		Else
			If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/codCateg"))
				aAdd( aRull, { cAlias + "_CATCI" , FGetIdInt( "codCateg" , "", cCabecVinc + "/codCateg",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } )
			EndIf
		EndIf

		if TafXNode( oDados , cCodEvent, cOwner, ("/eSocial/evtTSVInicio/infoTSVInicio/dtInicio" ))
			aAdd( aRull, { cAlias + "_DTINIV", cCabecVinc + "/dtInicio", "D", .F. } )
		Endif

		
		If TAFColumnPos( "C9V_CADINI" )
			if TafXNode( oDados , cCodEvent, cOwner, ("/eSocial/evtTSVInicio/infoTSVInicio/cadIni" ))				
				aAdd( aRull, { cAlias + "_CADINI", xFunTrcSN( TAFExisTag( cCabecVinc + "/cadIni" ) ,2), "C", .T.} )
			EndIf
		EndIf
	EndIf
	
Else

	If TafXNode( oDados , cCodEvent, cOwner, ("/eSocial/evtAltCadastral/ideTrabalhador/cpfTrab"))
		aAdd( aRull, { cAlias + "_CPF", "/eSocial/evtAltCadastral/ideTrabalhador/cpfTrab", "C", .F. } )
	EndIf

	If TafXNode( oDados , cCodEvent, cOwner, ("/eSocial/evtAltCadastral/alteracao/dadosTrabalhador/nisTrab"))
		aAdd( aRull, { cAlias + "_NIS", "/eSocial/evtAltCadastral/alteracao/dadosTrabalhador/nisTrab", "C", .F. } )	
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, ("/eSocial/evtAltCadastral/alteracao/dtAlteracao"))
		aAdd( aRull, { cAlias + "_DTALT", "/eSocial/evtAltCadastral/alteracao/dtAlteracao", "D", .F.} )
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
            ElseIf (Len(ACHAVEORI) > 0)
                  If C9V->( MsSeek( ACHAVEORI[1][2] + ACHAVEORI[1][3] + ACHAVEORI[1][4] + ACHAVEORI[1][6] ))              
                        oModel:LoadValue( "MODEL_" + cAlias, cAlias + "_NOME", C9V->C9V_NOME )
                  EndIf
            EndIf 
      EndIf  

	  RestArea( aAreaC9V )

EndIf

If cLayout == "2200" .or. cLayout == "2205" .or. cLayout == "2300"
	If cLayout <> "2306" .and. cLayout <> "2206"
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nmTrab"))
			aAdd( aRull, { cAlias + "_NOME",   cCabecTrab + "/nmTrab", "C", .F. } )
		EndIf

		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nmSoc"))
			aAdd( aRull, { cAlias + "_NOMSOC",   cCabecTrab + "/nmSoc", "C", .F. } )
		EndIf
	Endif
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/sexo"))
		aAdd( aRull, { cAlias + "_SEXO",   cCabecTrab + "/sexo", "C", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/racaCor"))
		aAdd( aRull, { cAlias + "_RCCOR",  cCabecTrab + "/racaCor", "C", .F. } )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/estCiv"))
		aAdd( aRull, { cAlias + "_ESTCIV", cCabecTrab + "/estCiv", "C", .F. } )
	EndiF
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/grauInstr"))
		aAdd( aRull, { cAlias + "_GRINST", FGetIdInt( "grauInstr", "", cCabecTrab + "/grauInstr",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } )
	EndIf
EndIf

If cLayout == "2200"
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/indPriEmpr"))
		aAdd( aRull, { cAlias + "_PRIEMP", xFunTrcSN( TAFExisTag( cCabecTrab + "/indPriEmpr", ) ,2),"C", .T.} )	
	EndIf
EndIf
//-----------

If cLayout == "2200" .or. cLayout == "2300"
	//************
	//eSocial/.../nascimento
	//************
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/dtNascto"))
		aAdd( aRull, { cAlias + "_DTNASC", cCabecTrab + "/nascimento/dtNascto", "D" , .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/uf")) .And. TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/codMunic"))
		aAdd( aRull, { cAlias + "_CODMUN", FGetIdInt( "uf", "codMunic",;
                                       cCabecTrab + "/nascimento/uf",;
                                       cCabecTrab + "/nascimento/codMunic",,,@cInconMsg, @nSeqErrGrv ), "C", .T.} )
	EndIf
    	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/uf"))
		aAdd( aRull, { cAlias + "_CODUF" , FGetIdInt( "uf", "", cCabecTrab + "/nascimento/uf",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } )
	EndiF
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/paisNascto"))
		aAdd( aRull, { cAlias + "_CODPAI", FGetIdInt( "paisNascto", "", cCabecTrab + "/nascimento/paisNascto",,,,@cInconMsg, @nSeqErrGrv ), "C",  .T.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/paisNac"))
		aAdd( aRull, { cAlias + "_PAINAC", FGetIdInt( "paisNac", "", cCabecTrab + "/nascimento/paisNac",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/nmMae"))
		aAdd( aRull, { cAlias + "_NOMMAE", cCabecTrab + "/nascimento/nmMae", "C", .F.} )
	EndIf	
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/nmPai"))
		aAdd( aRull, { cAlias + "_NOMPAI", cCabecTrab + "/nascimento/nmPai", "C", .F.} )
	EndIf
	
	//------------
EndIf

If cLayout == "2205" .and. TafLayESoc("02_04_02")
	//************
	//eSocial/.../nascimento
	//************
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/dtNascto"))
		aAdd( aRull, { cAlias + "_DTNASC", cCabecTrab + "/nascimento/dtNascto", "D" , .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/uf")) .And. TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/codMunic"))
		aAdd( aRull, { cAlias + "_CODMUN", FGetIdInt( "uf", "codMunic",;
                                       cCabecTrab + "/nascimento/uf",;
                                       cCabecTrab + "/nascimento/codMunic",,,@cInconMsg, @nSeqErrGrv ), "C", .T.} )
	EndIf
    	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/uf"))
		aAdd( aRull, { cAlias + "_CODUF" , FGetIdInt( "uf", "", cCabecTrab + "/nascimento/uf",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } )
	EndiF
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/paisNascto"))
		aAdd( aRull, { cAlias + "_CODPAI", FGetIdInt( "paisNascto", "", cCabecTrab + "/nascimento/paisNascto",,,,@cInconMsg, @nSeqErrGrv ), "C",  .T.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/paisNac"))
		aAdd( aRull, { cAlias + "_PAINAC", FGetIdInt( "paisNac", "", cCabecTrab + "/nascimento/paisNac",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/nmMae"))
		aAdd( aRull, { cAlias + "_NOMMAE", cCabecTrab + "/nascimento/nmMae", "C", .F.} )
	EndIf	
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/nascimento/nmPai"))
		aAdd( aRull, { cAlias + "_NOMPAI", cCabecTrab + "/nascimento/nmPai", "C", .F.} )
	EndIf
	
	//------------
EndIf

If cLayout == "2200" .or. cLayout == "2205" .or. cLayout == "2300"
	//************
	//eSocial/.../documentos
	//************
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/CTPS/nrCtps"))
		aAdd( aRull, { cAlias + "_NRCTPS", cCabecTrab + "/documentos/CTPS/nrCtps", "C", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/CTPS/serieCtps"))
		aAdd( aRull, { cAlias + "_SERCTP", cCabecTrab + "/documentos/CTPS/serieCtps", "C", .F.} )	
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/CTPS/ufCtps"))
		aAdd( aRull, { cAlias + "_UFCTPS", FGetIdInt( "ufCtps", "", cCabecTrab + "/documentos/CTPS/ufCtps",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} )
	EndIf	

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/RIC/nrRic"))
		aAdd( aRull, { cAlias + "_NRRIC",  cCabecTrab + "/documentos/RIC/nrRic", "C", .F.} )
	EndIf	

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/RIC/orgaoEmissor"))
		aAdd( aRull, { cAlias + "_OREMRI", cCabecTrab + "/documentos/RIC/orgaoEmissor", "C", .F.} )
	EndIf	
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/RIC/dtExped"))
		aAdd( aRull, { cAlias + "_DTEXRI", cCabecTrab + "/documentos/RIC/dtExped", "D", .F.} )
	EndIf	
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/RG/nrRg"))
		aAdd( aRull, { cAlias + "_NRRG",   cCabecTrab + "/documentos/RG/nrRg", "C", .F.} )
	EndIf		

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/RG/orgaoEmissor"))
		aAdd( aRull, { cAlias + "_OREMRG", cCabecTrab + "/documentos/RG/orgaoEmissor", "C", .F.} )
	EndIf	
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/RG/dtExped"))
		aAdd( aRull, { cAlias + "_DTEMRG", cCabecTrab + "/documentos/RG/dtExped", "D", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/RNE/nrRne"))
		aAdd( aRull, { cAlias + "_NRRNE",  cCabecTrab + "/documentos/RNE/nrRne", "C", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/RNE/orgaoEmissor"))
		aAdd( aRull, { cAlias + "_OREMRN", cCabecTrab + "/documentos/RNE/orgaoEmissor", "C", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/RNE/dtExped"))
		aAdd( aRull, { cAlias + "_DTEMRN", cCabecTrab + "/documentos/RNE/dtExped", "D", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/OC/nrOc"))
		aAdd( aRull, { cAlias + "_NUMOC",  cCabecTrab + "/documentos/OC/nrOc", "C", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/OC/orgaoEmissor"))
		aAdd( aRull, { cAlias + "_OREMOC", cCabecTrab + "/documentos/OC/orgaoEmissor", "C", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/OC/dtExped"))
		aAdd( aRull, { cAlias + "_DTEXOC", cCabecTrab + "/documentos/OC/dtExped", "D", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/OC/dtValid"))
		aAdd( aRull, { cAlias + "_DTVLOC", cCabecTrab + "/documentos/OC/dtValid", "D", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/CNH/nrRegCnh"))
		aAdd( aRull, { cAlias + "_NRCNH",  cCabecTrab + "/documentos/CNH/nrRegCnh", "C", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/CNH/dtExped"))
		aAdd( aRull, { cAlias + "_DTEXCN", cCabecTrab + "/documentos/CNH/dtExped", "D", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/CNH/ufCnh"))
		aAdd( aRull, { cAlias + "_UFCNH",  FGetIdInt( "ufCnh", "", cCabecTrab + "/documentos/CNH/ufCnh",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/CNH/dtValid"))
		aAdd( aRull, { cAlias + "_DTVLCN", cCabecTrab + "/documentos/CNH/dtValid", "D", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/CNH/dtPriHab"))
		aAdd( aRull, { cAlias + "_DTPCNH", cCabecTrab + "/documentos/CNH/dtPriHab", "D", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/documentos/CNH/categoriaCnh"))
		aAdd( aRull, { cAlias + "_CATCNH", xFunTrCNH( TAFExisTag(cCabecTrab + "/documentos/CNH/categoriaCnh"), 2) , "C", .T.} ) 
	EndIf
	//-------------------------
	
	//************
	//eSocial/.../endereco
	//************
	If !Empty( FTafGetVal( cCabecTrab + "/endereco/exterior/nmCid", , , {}, , ,  ) )
		
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/exterior/paisResid"))
			aAdd( aRull, { cAlias + "_PAIS"  , FGetIdInt( "paisResid", "", cCabecTrab + "/endereco/exterior/paisResid",,,,@cInconMsg, @nSeqErrGrv),"C", .T.} )
		EndIf
			
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/exterior/dscLograd"))
			aAdd( aRull, { cAlias + "_LOGRAD", cCabecTrab + "/endereco/exterior/dscLograd", "C", .F.} )
		EndIf
		
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/exterior/nrLograd"))
			aAdd( aRull, { cAlias + "_NRLOG" , cCabecTrab + "/endereco/exterior/nrLograd", "C", .F.} )
		EndIf
		
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/exterior/complemento"))
			aAdd( aRull, { cAlias + "_COMLOG", cCabecTrab + "/endereco/exterior/complemento", "C", .F.} )
		EndIf
		
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/exterior/bairro"))
			aAdd( aRull, { cAlias + "_BAIRRO", cCabecTrab + "/endereco/exterior/bairro", "C", .F.} )
		EndIf
		
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/exterior/nmCid"))
			aAdd( aRull, { cAlias + "_NOMCID", cCabecTrab + "/endereco/exterior/nmCid", "C", .F.} )
		EndIf
		
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/exterior/codPostal"))
			aAdd( aRull, { cAlias + "_CEP"   , cCabecTrab + "/endereco/exterior/codPostal", "C", .F.} )
		EndIf
		
	Else
		
		aAdd( aRull, { cAlias + "_PAIS"  , FGetIdInt( "paisResid", "", "105", , .F. ,,@cInconMsg, @nSeqErrGrv),"C", .T.} )  
		
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/brasil/tpLograd" ))
			aAdd( aRull, { cAlias + "_TPLOGR", FGetIdInt( "tpLograd", "", cCabecTrab + "/endereco/brasil/tpLograd",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } )
		EndIf
		
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/brasil/dscLograd"))	
			aAdd( aRull, { cAlias + "_LOGRAD", cCabecTrab + "/endereco/brasil/dscLograd", "C", .F. } )
		EndIf
		
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/brasil/nrLograd"))
			aAdd( aRull, { cAlias + "_NRLOG" , cCabecTrab + "/endereco/brasil/nrLograd", "C", .F.} )
		EndIf
		
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/brasil/complemento"))
			aAdd( aRull, { cAlias + "_COMLOG", cCabecTrab + "/endereco/brasil/complemento", "C", .F.} )	
		EndIf
		
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/brasil/bairro"))
			aAdd( aRull, { cAlias + "_BAIRRO", cCabecTrab + "/endereco/brasil/bairro", "C", .F.} )
		EndIf
		
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/brasil/cep"))
			aAdd( aRull, { cAlias + "_CEP"   , cCabecTrab + "/endereco/brasil/cep", "C", .F.} )
		EndIf
		
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/brasil/uf")) .or. TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/brasil/codMunic"))
 			aAdd( aRull, { cAlias + "_MUN"   , FGetIdInt( "uf", "codMunic",;
	                                        	cCabecTrab + "/endereco/brasil/uf",;
	                                        cCabecTrab + "/endereco/brasil/codMunic",,,@cInconMsg, @nSeqErrGrv ),"C", .T.} )	                                        
		EndIf
	    
	    If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/endereco/brasil/uf"))                                      
			aAdd( aRull, { cAlias + "_UF", FGetIdInt( "uf", "", cCabecTrab + "/endereco/brasil/uf",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} )
		EndIf
	    
	EndIf
	//-----------

	//**************
	//eSocial/.../trabEstrangeiro
	//**************
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/trabEstrangeiro/dtChegada"))
		aAdd( aRull, { cAlias + "_DTCHEG", cCabecTrab + "/trabEstrangeiro/dtChegada", "D", .F.} )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/trabEstrangeiro/casadoBr"))
		aAdd( aRull, { cAlias + "_CASBRA", xFunTrcSN( TAFExisTag( cCabecTrab + "/trabEstrangeiro/casadoBr" ) ,2),"C", .T.} )
	EndIf

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/trabEstrangeiro/filhosBr"))
		aAdd( aRull, { cAlias + "_FILBRA", xFunTrcSN( TAFExisTag( cCabecTrab + "/trabEstrangeiro/filhosBr" ) ,2),"C", .T.} )
	EndIf

	If TafXNode( oDados , cCodEvent, cOwner, ( cCabecTrab + "/trabEstrangeiro/classTrabEstrang"))
		aAdd( aRull, { cAlias + "_CCTRAE", FGetIdInt( "classTrabEstrang", "", cCabecTrab + "/trabEstrangeiro/classTrabEstrang",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } )
	EndIF
	//--------------

	//**************
	//eSocial/.../infoDeficiencia
	//**************
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/infoDeficiencia/defFisica"))
		aAdd( aRull, { cAlias + "_DEFFIS", xFunTrcSN( TAFExisTag( cCabecTrab + "/infoDeficiencia/defFisica" ) ,2),"C", .T.} )
	EndIF
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/infoDeficiencia/defVisual"))
		aAdd( aRull, { cAlias + "_DEFVIS", xFunTrcSN( TAFExisTag( cCabecTrab + "/infoDeficiencia/defVisual" ) ,2),"C", .T.} )
	EndIF

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/infoDeficiencia/defAuditiva"))
		aAdd( aRull, { cAlias + "_DEFAUD", xFunTrcSN( TAFExisTag( cCabecTrab + "/infoDeficiencia/defAuditiva" ) ,2),"C", .T.} )
	EndIF

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/infoDeficiencia/defMental"))
		aAdd( aRull, { cAlias + "_DEFMEN", xFunTrcSN( TAFExisTag( cCabecTrab + "/infoDeficiencia/defMental" ) ,2),"C", .T.} )
	EndIF
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/infoDeficiencia/defIntelectual"))
		aAdd( aRull, { cAlias + "_DEFINT", xFunTrcSN( TAFExisTag( cCabecTrab + "/infoDeficiencia/defIntelectual" ) ,2),"C", .T.} )
	EndIF

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/infoDeficiencia/reabReadap"))
		aAdd( aRull, { cAlias + "_REABIL", xFunTrcSN( TAFExisTag( cCabecTrab + "/infoDeficiencia/reabReadap" ) ,2),"C", .T.} )
	EndIF

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/infoDeficiencia/infoCota"))
		aAdd( aRull, { cAlias + "_INFCOT", xFunTrcSN( TAFExisTag( cCabecTrab + "/infoDeficiencia/infoCota" ) ,2),"C", .T.} )
	EndIF

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/infoDeficiencia/observacao"))
		aAdd( aRull, { cAlias + "_OBSDEF", cCabecTrab + "/infoDeficiencia/observacao" ,"M", .F.} )
	EndIF
	//--------------

	//*****************
	//eSocial/.../aposentadoria
	//*****************
	If cLayout == "2200" .or. cLayout == "2205"
		If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/aposentadoria/trabAposent"))
			aAdd( aRull, { cAlias + "_APOSEN", xFunTrcSN( TAFExisTag( cCabecTrab + "/aposentadoria/trabAposent" ) ,2), "C", .T.} )
		EndIF
	EndIf
	//----------------------

	//****************
	//eSocial/.../contato
	//****************
	if TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/contato/fonePrinc"))

		cTelFull  := FTafGetVal( cCabecTrab + "/contato/fonePrinc", "C", .F., @aIncons, .F. )
		cTelFull := AllTrim(cTelFull)

		//A String deve ter + de 9 caracteres para ser possivel a verificação do DDD
		//Se menor que 9 assumo que não foi enviado DDD.
		If Len(cTelFull) > 9
			aTelefone := TafNormTelES(cTelFull)

			cDDDPrincip := aTelefone[1]
			cTelPrincip := aTelefone[2]
		Else
			cDDDPrincip := ""
			cTelPrincip := cTelFull
		EndIf
		
		aAdd(aRull, { cAlias + "_DDDFPR", cDDDPrincip , "C", .T.})
		aAdd(aRull, { cAlias + "_FONPRC", cTelPrincip , "C", .T.})

	EndIF

	if TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/contato/foneAlternat"))

		cTelFull := FTafGetVal( cCabecTrab + "/contato/foneAlternat", "C", .F., @aIncons, .F. )
		cTelFull := AllTrim(cTelFull)

		If Len(cTelFull) > 9
			aTelAlter := TafNormTelES(cTelFull)
			cDDDAlter := aTelAlter[1]
			cTelAlter := aTelAlter[2]
		Else
			cDDDAlter := ""
			cTelAlter := cTelFull
		EndIf
		
		aAdd( aRull, { cAlias + "_DDDFAL", cDDDAlter, "C", .T.} ) 
		aAdd( aRull, { cAlias + "_FONALT", cTelAlter, "C", .T.} ) 
	
	EndIF

	if TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/contato/emailPrinc"))
		aAdd( aRull, { cAlias + "_EMAILP", cCabecTrab + "/contato/emailPrinc", "C", .F.} )
	EndIF

	If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/contato/emailAlternat"))
		aAdd( aRull, { cAlias + "_EMAILA", cCabecTrab + "/contato/emailAlternat", "C", .F.} )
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
Function TAF256Grv( cLayout, nOpc, cFilEv, oXML, cOwner )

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
Local cCodEvent   := Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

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
	
	cFilTaf	:= FTafGetFil( cFilEv , @aIncons , "C9V" )
	oDados 	:= oXML
	If TafXNode( oDados , cCodEvent, cOwner, ( cCabecVinc + "/matricula"  ))
		cMatTrab := oDados:XPathGetNodeValue( cCabecVinc + "/matricula" )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, ( cCabecTrab + "/cpfTrab"  ))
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
				aRulesCad := FRulCad( cCabecTrab, cLayout, 		 , cCabecVinc, @cInconMsg, @nSeqErrGrv, lTransmit, oModel,		,aIncons, cCodEvent, cOwner)

							 			
				//Carrego array com os campos De/Para de gravacao das informacoes ( Vínculo )
				aRulesVinc := FRulVinc( cCabecVinc, cLayout, 		,@cInconMsg, @nSeqErrGrv, lTransmit, oModel, cCodEvent, cOwner )	
															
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
					
					If nOpc == 4 .and. TafXNode( oDados , cCodEvent, cOwner, ( cT2EPath ))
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
	 					
	 					If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/dependente/tpDep"))
		 					oModel:LoadValue( "MODEL_T2E", "T2E_TPDEP" , FGetIdInt( "tpDep", "", cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/tpDep",,,,@cInconMsg, @nSeqErrGrv))
	 					ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T2E", "T2E_TPDEP" , T2E->T2E_TPDEP ) 					
	 					EndIf
		 				If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/dependente/nmDep"))
		 					oModel:LoadValue( "MODEL_T2E", "T2E_NOMDEP", FTafGetVal( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/nmDep", "C", .F., @aIncons, .F. ) )
		 				ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T2E", "T2E_NOMDEP" , T2E->T2E_NOMDEP ) 					
	 					EndIf
		 				If TafXNode( oDados , cCodEvent, cOwner, ( cCabecTrab + "/dependente/dtNascto"))
		 					oModel:LoadValue( "MODEL_T2E", "T2E_DTNASC", FTafGetVal( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/dtNascto", "D", .F., @aIncons, .F. ) )
		 				ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T2E", "T2E_DTNASC" , T2E->T2E_DTNASC ) 					
	 					EndIf
		 				If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/dependente/cpfDep"))
		 					oModel:LoadValue( "MODEL_T2E", "T2E_CPFDEP", FTafGetVal( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/cpfDep", "C", .F., @aIncons, .F. ) )
		 				ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T2E", "T2E_CPFDEP" , T2E->T2E_CPFDEP ) 					
	 					EndIf
		 				If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/dependente/depIRRF"))
		 					oModel:LoadValue( "MODEL_T2E", "T2E_DEPIRF", FTafGetVal( xFunTrcSN( TAFExisTag( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depIRRF" ) ,2) , "C", .T., @aIncons, .F. ) )
		 				ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T2E", "T2E_DEPIRF" , T2E->T2E_DEPIRF ) 					
	 					EndIf
		 				If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/dependente/depSF"))
		 					oModel:LoadValue( "MODEL_T2E", "T2E_DEPSFA", FTafGetVal( xFunTrcSN( TAFExisTag( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depSF"   ) ,2) , "C", .T., @aIncons, .F. ) )
		 				ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T2E", "T2E_DEPSFA" , T2E->T2E_DEPSFA ) 					
	 					EndIf
						If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/dependente/depPlan"))
		 					oModel:LoadValue( "MODEL_T2E", "T2E_DPPLPS", FTafGetVal( xFunTrcSN( TAFExisTag( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depPlan"  ) ,2) , "C", .T., @aIncons, .F. ) )
		 				ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T2E", "T2E_DPPLPS" , T2E->T2E_DPPLPS ) 					
	 					EndIf
						If TafXNode( oDados , cCodEvent, cOwner, (cCabecTrab + "/dependente/incTrab"))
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
					cCRQXPat := cCabecVinc + "/infoContrato/horContratual/horario"
					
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
						
						If TafXNode( oDados , cCodEvent, cOwner, ( cCabecVinc + "/infoContrato/horContratual/horario/dia" ))
		 					oModel:LoadValue( "MODEL_CRQ", "CRQ_CODDIA", FTafGetVal( cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/dia", "C", .F., @aIncons, .F. ) )
						ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_CRQ", "CRQ_CODDIA" , CRQ->CRQ_CODDIA ) 					
	 					EndIf
						
						If TafXNode( oDados , cCodEvent, cOwner, ( cCabecVinc + "/infoContrato/horContratual/horario/codHorContrat" ))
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
					
	 					if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTrabSubstituido/cpfTrabSubst"))
	 						oModel:LoadValue( "MODEL_T3L", "T3L_CPF", FTafGetVal( cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTrabSubstituido[" + cValToChar(nJ) + "]/cpfTrabSubst",  "C", .F., @aIncons, .F. ) )
						ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_T3L", "T3L_CPF" , T3L->T3L_CPF ) 					
	 					EndIf
						if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoRegimeTrab/infoCeletista/trabTemporario/ideTrabSubstituido/matricTrabSubst"))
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
Funcao para estrutura dos dados de cadastro do Xml 2200 e 2205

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

Local cXml			:= ""
Local cTagTrab	:= ""
Local cCmpCEP		:= ""
Local cPais		:= ""
Local lExistDep	:= .F.
Local cAuxUf		:= ""
Local cXmlDocs	:= ""
Local cDDDPrincip	:= ""
Local cDDDAlter  	:= ""

Default cLayout	:= ""
Default cAlias	:= ""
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
If cLayout == "2200" .OR. cLayout == "2300" .OR. cLayout == "2306"
	cXml +=	 xTafTag( "cpfTrab", (cAlias)->&( cAlias + "_CPF" ) )
EndIf

If cLayout == "2205" .OR. cLayout == "2300" .OR. cLayout == "2306"  
	cXml +=	 xTafTag("nisTrab",(cAlias)->&( cAlias + "_NIS" ),,.T. )
Else
	cXml +=	 xTafTag("nisTrab",(cAlias)->&( cAlias + "_NIS" ))
EndIf

If cLayout <> "2206" .And. cLayout <> "2306"  
	cXml +=	 xTafTag("nmTrab", FwCutOff((cAlias)->&( cAlias + "_NOME" ), .T.) )
	cXml +=	 xTafTag("sexo",				(cAlias)->&( cAlias + "_SEXO" ) )
	cXml +=	 xTafTag("racaCor",         (cAlias)->&( cAlias + "_RCCOR" ) )
	cXml +=	 xTafTag("estCiv",          (cAlias)->&( cAlias + "_ESTCIV" ),,.T. )
	cXml +=	 xTafTag("grauInstr"	,Posicione("CMH",1,xFilial("CMH") + (cAlias)->&( cAlias + "_GRINST" ),"CMH_CODIGO"))
	If cLayout <> "2200"
		cXml +=	 xTafTag("nmSoc"	,FwCutOff((cAlias)->&( cAlias + "_NOMSOC" ), .T.),,.T. )
	Else
		cXml +=	 xTafTag("indPriEmpr",xFunTrcSN((cAlias)->&( cAlias + "_PRIEMP" ),1) ,,.T. )
		cXml +=	 xTafTag("nmSoc"	,FwCutOff((cAlias)->&( cAlias + "_NOMSOC" ), .T.),,.T. )
	Endif
Endif

If cLayout == "2200" .or. cLayout == "2300" 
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

If cLayout == "2205" .and. TafLayESoc("02_04_02")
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

xTafTagGroup("CTPS"	,{{"nrCtps"		,(cAlias)->&( cAlias + "_NRCTPS" ) ,,.F.};
						, {"serieCtps"	,(cAlias)->&( cAlias + "_SERCTP" )	,,.F.};
						, {"ufCtps"		,AllTrim(cAuxUf)						,,.F.}};
						, @cXmlDocs)

xTafTagGroup("RIC"	,{{"nrRic"			,(cAlias)->&( cAlias + "_NRRIC"  )	,,.F.};
						, {"orgaoEmissor"	,(cAlias)->&( cAlias + "_OREMRI" )	,,.F.};
						, {"dtExped"		,(cAlias)->&( cAlias + "_DTEXRI" )	,,.T.}};
						, @cXmlDocs)

xTafTagGroup("RG"		,{{"nrRg"			,(cAlias)->&( cAlias + "_NRRG"   )	,,.F.};
						, {"orgaoEmissor"	,(cAlias)->&( cAlias + "_OREMRG" )	,,.F.};
						, {"dtExped"		,(cAlias)->&( cAlias + "_DTEMRG" )	,,.T.}};
						, @cXmlDocs)

xTafTagGroup("RNE"	,{{"nrRne"			,(cAlias)->&( cAlias + "_NRRNE"  )	,,.F.};
						, {"orgaoEmissor"	,(cAlias)->&( cAlias + "_OREMRN" )	,,.F.};
						, {"dtExped"		,(cAlias)->&( cAlias + "_DTEMRN" )	,,.T.}};
						, @cXmlDocs)

xTafTagGroup("OC"		,{{"nrOc"			,(cAlias)->&( cAlias + "_NUMOC"  )	,,.F.};
						, {"orgaoEmissor"	,(cAlias)->&( cAlias + "_OREMOC" )	,,.F.};
						, {"dtExped"		,(cAlias)->&( cAlias + "_DTEXOC" )	,,.T.};
						, {"dtValid"		,(cAlias)->&( cAlias + "_DTVLOC" )	,,.T.}};
						, @cXmlDocs)
						
cAuxUf := Posicione("C09",3,xFilial("C09")+(cAlias)->&( cAlias + "_UFCNH" ),"C09_UF")

xTafTagGroup("CNH"	,{{"nrRegCnh"		,(cAlias)->&( cAlias + "_NRCNH"  )	,,.F.};
						, {"dtExped"		,(cAlias)->&( cAlias + "_DTEXCN" )	,,.T.};
						, {"ufCnh"			, AllTrim(cAuxUf)						,,.F.};
						, {"dtValid"		,(cAlias)->&( cAlias + "_DTVLCN" )	,,.F.};
						, {"dtPriHab"		,(cAlias)->&( cAlias + "_DTPCNH" )	,,.T.};
						, {"categoriaCnh"	,xFunTrCNH( (cAlias)->&( cAlias + "_CATCNH" ), 1) ,,.F.}};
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
		cXml +=		xTafTag("incTrab"	,xFunTrcSN((cAliasDep)->&(cAliasDep + "_INCTRB"),1))
	
		cXml +=	"</dependente>"
		(cAliasDep)->(DBSkip())
	EndDo

EndIf

If cLayout $ "2200|2205|"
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
Funçao para estrutura dos dados de vinculo do Xml 2200 e 2206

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
Function FGetVinc( cLayout, cAlias, cAliasHora , cAliasSind, cAliasObs )

Local cXml			:= ""
Local cXmlCelet	:= ""
Local cXmlFGTS	:= ""
Local cXmlTrabT	:= ""
Local cXmlTomSrv	:= ""
Local cXmlEstbV	:= ""
Local cXmlTrabS	:= ""
Local cXmlApren	:= ""
Local cXmlProcJ	:= ""
Local cXmlRemun  	:= ""
Local cXmlDuracao	:= ""
Local cCodMun		:= ""
Local cCodUF		:= ""
Local cXmlLocTG 	:= ""
Local cXmlLocTD 	:= ""
Local cXmlLocTrab	:= ""
Local cXmlHrCont 	:= "" 
Local cXmlHorar	:= ""
Local cXmlFSind	:= ""
Local cXmlAlvJud 	:= ""
Local cXmlSrvPub	:= ""

Default cLayout		:= ""
Default cAlias		:= ""
Default cAliasHora	:= "CRQ"
Default cAliasSind	:= Iif(cLayout == "S2200","T80","T79")
Default cAliasObs	:= Iif(cLayout == "S2200","T90","T91")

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
	cXml +=		xTafTag("tpRegPrev",(cAlias)->&( cAlias + "_TPREGP" ) )
	cXml +=	"</vinculo>"
//--------------------	
	
Else

	cXml +=	"<vinculo>"
	cXml +=		xTafTag("matricula",IIF(cAlias == "CUP", C9V->C9V_MATRIC,(cAlias)->&( cAlias + "_MATRIC" ) ) )
	cXml +=		xTafTag("tpRegTrab",(cAlias)->&( cAlias + "_TPREGT" ) )
	cXml +=		xTafTag("tpRegPrev",(cAlias)->&( cAlias + "_TPREGP" ) )
	
	If cLayout == "2200"
	
		//Verifico se existe uma admissão preliminar para trabalhador que estiver sendo integrado
		T3A->( DbSetOrder( 2 ) )
		If T3A->(MsSeek(xFilial('T3A') + C9V->C9V_CPF + DTOS(CUP->CUP_DTADMI) + '1'))
			If !Empty(T3A->T3A_PROTUL)
				cXml +=		xTafTag("nrRecInfPrelim", T3A->T3A_PROTUL, , .T. )
			EndIf
		EndIf
					
		cXml += 	xTafTag("cadIni",xFunTrcSN(C9V->C9V_CADINI, 1),,.T. ) 	
		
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

If cLayout == "2200" 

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

	xTafTagGroup("ideEstabVinc"		,{{"tpInsc"				,(cAlias)->&( cAlias + "_TPINTT"),,.F.};
										, {"nrInsc"				,(cAlias)->&( cAlias + "_NRINTT"),,.F.}};
										, @cXmlEstbV)	

	xTafTagGroup("aprend"			,{{"tpInsc"				,(cAlias)->&( cAlias + "_TPINAP"),,.F.};
										, {"nrInsc"				,(cAlias)->&( cAlias + "_NRINAP"),,.F.}};
										, @cXmlApren)	
										
	xTafTagGroup("ideTomadorServ"	,{{"tpInsc"				,(cAlias)->&( cAlias + "_TPINST"),,.F.};
										, {"nrInsc"				,(cAlias)->&( cAlias + "_NRINST"),,.F.}};
										, @cXmlTomSrv,{{"ideEstabVinc",cXmlEstbV,0}})								
	
	xTafTagGroup("trabTemporario"	,{{"hipLeg"				,(cAlias)->&( cAlias + "_MOTCON"),,.F.};
										, {"justContr"			,(cAlias)->&( cAlias + "_JUSHIP"),,.F.};
										, {"tpInclContr"			,(cAlias)->&( cAlias + "_TPINCL"),,.F.}};
										, @cXmlTrabT,{{"ideTomadorServ",cXmlTomSrv,1}, {"ideTrabSubstituido",cXmlTrabS,0} })													
										
	xTafTagGroup("FGTS"				,{{"opcFGTS"				,(cAlias)->&( cAlias + "_FGTSOP"),,.F.};
										, {"dtOpcFGTS"			,(cAlias)->&( cAlias + "_DTFGTS"),,.T.}};
										, @cXmlFGTS)
															
	xTafTagGroup("infoCeletista"	,{{"dtAdm"					,(cAlias)->&( cAlias + "_DTADMI"),,.F.};
										, {"tpAdmissao"			,(cAlias)->&( cAlias + "_TPADMI"),,.F.};
										, {"indAdmissao"			,(cAlias)->&( cAlias + "_INDADM"),,.F.};
										, {"tpRegJor"				,(cAlias)->&( cAlias + "_TPREGJ"),,.F.};
										, {"natAtividade"			,(cAlias)->&( cAlias + "_NATATV"),,.F.}; 
										, {"dtBase"				,(cAlias)->&( cAlias + "_DATAB" ),,.T.};
										, {"cnpjSindCategProf"	,(cAlias)->&( cAlias + "_CNPJCP"),,.F.}};
										, @cXmlCelet,{	{"FGTS",cXmlFGTS,1},{"trabTemporario",cXmlTrabT,0},{"aprend",cXmlApren,0} })														
ElseIf cLayout == "2206" 
	
	xTafTagGroup("aprend"			,{{"tpInsc"				,(cAlias)->&( cAlias + "_TPINAP"),,.F.};
										, {"nrInsc"				,(cAlias)->&( cAlias + "_NRINAP"),,.F.}};
										, @cXmlApren)	
		
	xTafTagGroup("trabTemp"			,{{"justProrr"			,(cAlias)->&( cAlias + "_JUSTPR"),,.F.}};
										, @cXmlTrabT)				
	

	xTafTagGroup("infoCeletista"	,{{"tpRegJor"				,(cAlias)->&( cAlias + "_TPREGJ"),,.F.};
										, {"natAtividade"			,(cAlias)->&( cAlias + "_NATATV"),,.F.}; 
										, {"dtBase"				,(cAlias)->&( cAlias + "_DATAB" ),,.T.};
										, {"cnpjSindCategProf"	,(cAlias)->&( cAlias + "_CNPJCP"),,.F.}};
										, @cXmlCelet,{{"trabTemp",cXmlTrabT,0},{"aprend",cXmlApren,0} })	
					
Else

	If !Empty((cAlias)->&(cAlias + "_JUSTPR"))
		cXmlTrabT :=	"<trabTemp>"
		cXmlTrabT +=		xTafTag("justProrr",(cAlias)->&( cAlias + "_JUSTPR" ) )
		cXmlTrabT +=	"</trabTemp>"
	EndIf

	xTafTagGroup("infoCeletista"	,{{"tpRegJor"				,(cAlias)->&(cAlias + "_TPREGJ"),,.F.};
										, {"natAtividade"			,(cAlias)->&(cAlias + "_NATATV"),,.F.}; 
										, {"dtBase"				,(cAlias)->&(cAlias + "_DATAB" ),,.T.};
										, {"cnpjSindCategProf"	,(cAlias)->&(cAlias + "_CNPJCP"),,.F.}};
										, @cXmlCelet,{{"trabTemporario",cXmlTrabT,0}})	
									
EndIf

cXml += cXmlCelet	

If cLayout == "2200"
	If !Empty((cAlias)->&( cAlias + "_NPROJE" ))
		cXmlProcJ := "<infoDecJud>"
		cXmlProcJ += 	xTafTag("nrProcJud",Posicione("C1G",8,xFilial("C1G") + (cAlias)->&( cAlias + "_NPROJE" ),"C1G_NUMPRO"))
		cXmlProcJ += "</infoDecJud>"
	EndIf
	
	xTafTagGroup("infoEstatutario"	,{{"indProvim"			,(cAlias)->&( cAlias + "_INDPRO"),,.F.};
										, {"tpProv"				,(cAlias)->&( cAlias + "_TIPPRO"),,.F.};
										, {"dtNomeacao"			,(cAlias)->&( cAlias + "_DTNOME"),,.F.};
										, {"dtPosse"				,(cAlias)->&( cAlias + "_DTPOSS"),,.F.};
										, {"dtExercicio"			,(cAlias)->&( cAlias + "_DTEXER"),,.F.};
										, {"tpPlanRP"				,(cAlias)->&( cAlias + "_TPLASM"),,.T.}};
										, @cXml,{{"infoDecJud"	,cXmlProcJ,0} })		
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
	If C09->(MsSeek(xFilial("C09") + C07->C07_UF))
		cCodUF	 := C09->C09_UF
		cCodMun := C09->C09_CODIGO + C07->C07_CODIGO
	Else
		cCodMun := C07->C07_CODIGO
	EndIf
Else
	If 	Empty((cAlias)->&( cAlias + "_CMUNTD" ))
		cCodMun := (cAlias)->&(cAlias + "_CMUNTD")
	EndIf
	If 	Empty((cAlias)->&( cAlias + "_UFTRBD" ))
		cCodUF := Posicione("C09",3,xFilial("C09")+(cAlias)->&( cAlias + "_UFTRBD" ),"C09_UF")
	EndIf
EndIf	

xTafTagGroup("remuneracao"			,{{"vrSalFx"		,(cAlias)->&( cAlias + "_VLSLFX"),PesqPict( cAlias, cAlias + "_VLSLFX" ),.F.,,.T.};
									, {"undSalFixo"	,(cAlias)->&( cAlias + "_UNSLFX"),,.F.};
									, {"dscSalVar"	,(cAlias)->&( cAlias + "_DESSVR"),,.T.}};
									, @cXmlRemun)	
		
If cLayout == "2200"
	xTafTagGroup("duracao"		,{{"tpContr"		,(cAlias)->&( cAlias + "_TPCONT" ),,.F.};
									, {"dtTerm"		,(cAlias)->&( cAlias + "_DTTERM" ),,.T.};
									, {"clauAssec"	,xFunTrcSN((cAlias)->&( cAlias + "_CLAUAS" ), 1),,.T.}};								
									, @cXmlDuracao)
									
ElseIf cLayout == "2206"
	xTafTagGroup("duracao"		,{{"tpContr"		,(cAlias)->&( cAlias + "_TPCONT" ),,.F.};
									, {"dtTerm"		,(cAlias)->&( cAlias + "_DTTERM" ),,.T.}};							
									, @cXmlDuracao)

EndIf	
									
xTafTagGroup("localTrabGeral"	,{{"tpInsc"		,(cAlias)->&( cAlias + "_TPINSC"),,.F.};
									, {"nrInsc"		,(cAlias)->&( cAlias + "_NRINSC"),,.F.};
									, {"descComp"		,FwCutOff((cAlias)->&( cAlias + "_DESLOT"), .T.),,.T.}};
									, @cXmlLocTG)	
																	
xTafTagGroup("localTrabDom"		,{{"tpLograd"		,Posicione("C06",3,xFilial("C06")+(cAlias)->&( cAlias + "_TPLOGD" ),"C06_CESOCI"),,.F.};
									, {"dscLograd"	,FwCutOff((cAlias)->&( cAlias + "_DELOGD" ), .T.)	,,.F.};
									, {"nrLograd"		,(cAlias)->&( cAlias + "_NRLOGD" )	,,.F.};
									, {"complemento"	,FwCutOff((cAlias)->&( cAlias + "_COMLGD" ), .T.)	,,.T.};
									, {"bairro"		,FwCutOff((cAlias)->&( cAlias + "_BAIRTD" ), .T.)	,,.T.};
									, {"cep"			,(cAlias)->&( cAlias + "_CEPLTD" )	,,.F.};
									, {"codMunic"		,cCodMun							,,.F.};
									, {"uf"			,cCodUF								,,.F.}};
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

xTafTagGroup( "horContratual"	, {	{ "qtdHrsSem",( cAlias )->&( cAlias + "_QTDHJS" ),, .F. };
								,	{ "tpJornada",( cAlias )->&( cAlias + "_TPJORN" ),, .F. };
								,	{ "dscTpJorn", FWCutOff( ( cAlias )->&( cAlias + "_DTPJOR" ), .T. ),, .T. };
								,	{ "tmpParc", ( cAlias )->&( cAlias + "_TMPARC" ),, .F. } };
								, @cXmlHrCont, { { "horContratual", cXmlHorar, 1 } } )

( cAliasSind )->(dbSetOrder(1))
If (cAliasSind)->( MsSeek( xFilial( cAliasSind ) + (cAlias)->&( cAlias + "_ID") + (cAlias)->&(cAlias + "_VERSAO")  ) )
	While (cAliasSind)->(!Eof()) .And. (cAliasSind)->( &( cAliasSind + "_FILIAL" ) + &( cAliasSind + "_ID" ) + &( cAliasSind + "_VERSAO" ) ) == xFilial( "C9V" ) + (cAlias)->&( cAlias + "_ID") + (cAlias)->&(cAlias + "_VERSAO") 
		If !Empty((cAliasSind)->&( cAliasSind + "_CNPJSD" ))
			cXmlFSind +=	"<filiacaoSindical>"
			cXmlFSind +=		xTafTag("cnpjSindTrab",(cAliasSind)->&( cAliasSind + "_CNPJSD" ))
			cXmlFSind +=	"</filiacaoSindical>"
		Endif	
		(cAliasSind)->(DBSkip())
	EndDo
EndIf

( cAliasObs )->(dbSetOrder(1))
If (cAliasObs)->( MsSeek( xFilial( cAliasObs ) + (cAlias)->&( cAlias + "_ID") + (cAlias)->&(cAlias + "_VERSAO")  ) )
	While (cAliasObs)->(!Eof()) .And. (cAliasObs)->( &( cAliasObs + "_FILIAL" ) + &( cAliasObs + "_ID" ) + &( cAliasObs + "_VERSAO" ) ) == xFilial( "C9V" ) + (cAlias)->&( cAlias + "_ID") + (cAlias)->&(cAlias + "_VERSAO") 	
		If !Empty((cAliasObs)->&( cAliasObs + "_OBSERV" ))
			cXmlFSind +=	"<observacoes>"
			cXmlFSind +=		xTafTag("observacao",(cAliasObs)->&( cAliasObs + "_OBSERV" ))
			cXmlFSind +=	"</observacoes>"
		Endif	
		(cAliasObs)->(DBSkip())
	EndDo
	
EndIf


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

xTafTagGroup("infoContrato"	,{{"codCargo"				,Posicione("C8V",1,xFilial("C8V") + (cAlias)->&( cAlias + "_CODCGO" ),"C8V_CODIGO")	,,.T.};
								, {"codFuncao"			,Posicione("C8X",1,xFilial("C8X") + (cAlias)->&( cAlias + "_CODFUN" ),"C8X_CODIGO")	,,.T.};
								, {"codCateg"				,Posicione("C87",1,xFilial("C87") + (cAlias)->&( cAlias + "_CODCAT" ),"C87_CODIGO")	,,.F.};
								, {"codCarreira"			,Posicione("T5K",1,xFilial("T5K") + (cAlias)->&( cAlias + "_CODCAR" ),"T5K_CODIGO")	,,.T.};
								, {"dtIngrCarr"			,(cAlias)->&(cAlias + "_DTINGC")														  	,,.T.}};
								, @cXml,{{"remuneracao"	,cXmlRemun,1},{"duracao"	,cXmlDuracao,1},{"localTrabalho",cXmlLocTrab,1},{"horContratual",cXmlHrCont,0},{"filiacaoSindical",cXmlFSind,0},{"alvaraJudicial",cXmlAlvJud,0},{"servPubl",cXmlSrvPub,0}})	
//fim <infoContrato>

If cLayout == "2200"
	If !Empty((cAlias)->&( cAlias + "_CNPJEA" )) .or. !Empty((cAlias)->&( cAlias + "_MATANT" )) .or. ;
	   !Empty((cAlias)->&( cAlias + "_DTINVI" )) .or. !Empty((cAlias)->&( cAlias + "_OBSVIN" ))
	   
		cXml +=			"<sucessaoVinc>"
		cXml +=				xTafTag("cnpjEmpregAnt"	,(cAlias)->&( cAlias + "_CNPJEA" ))
		cXml +=				xTafTag("matricAnt"		,(cAlias)->&( cAlias + "_MATANT" ),,.T.)
		cXml +=				xTafTag("dtTransf"		,(cAlias)->&( cAlias + "_DTINVI" ))
		cXml +=				xTafTag("observacao"		,FwCutOff(SubStr( AllTrim( (cAlias)->&( cAlias + "_OBSVIN" ) ), 1, 255 ), .T.),,.T. )
		cXml +=			"</sucessaoVinc>"
	Endif
Endif

If cLayout == "2200"
	
	xTafTagGroup("afastamento"	,{{"dtIniAfast"	,(cAlias)->&( cAlias + "_DTINIA")																,,.F.};
									, {"codMotAfast",Posicione("C8N",1,xFilial("C8N") + ( cAlias )->&( cAlias + "_MOTVAF" ),"C8N_CODIGO")		,,.F.}};
									, @cXml)	

	xTafTagGroup("desligamento"	,{{"dtDeslig"	,(cAlias)->&( cAlias + "_DTDESL")															,,.F.}};								
									, @cXml)	

	xTafTagGroup("transfDom"	,{{"cpfSubstituido"	,(cAlias)->&( cAlias + "_CPFSUB")															,,.F.};
									, {"matricAnt",(cAlias)->&( cAlias + "_MATRAN")																,,.F.};
									, {"dtTransf",(cAlias)->&( cAlias + "_DTTRAN")																,,.F.}};
									, @cXml)	

EndIf

If cLayout == "2206"
	cXml += "</altContratual>"
Else
	cXml +=	"</vinculo>"
EndIf

Return(cXml)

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
If C9V->C9V_CADINI == '2'

	aDadosUtil := {}
	If cAlias == "C9V"
		//Posiciono no vinculo referente ao trabalhador
		CUP->(DBSetOrder(4))
		CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO + C9V_NOMEVE) ) )
		aAdd(aDadosUtil, Iif(!Empty(CUP->CUP_DTADMI),{CUP->CUP_DTADMI, , (cAlias)->&(cAlias+"_FILIAL")}, {CUP->CUP_DTNOME, , (cAlias)->&(cAlias+"_FILIAL")})) 
	Else
		aAdd(aDadosUtil, {(cAlias)->&(cAlias+"_DTALT"),(cAlias)->&(cAlias+"_DTALT"), (cAlias)->&(cAlias+"_FILIAL")}) 
	Endif
	
	xVldRegra( "C1E", "REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, cAlias )

EndIf

//-------------------------------------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//"REGRA_COMPATIB_CATEG_EVENTO"
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cLayout == "2200" .OR. cLayout == "2300"
	//C87_FILIAL+C87_ID+DTOS(C87_VALIDA)   
	If !Empty(CUP->CUP_CODCAT)
		nCodCatTrb := POSICIONE("C87",1, xFilial("C87")+CUP->CUP_CODCAT ,"C87_CODIGO")
		aDadosUtil := {}
		aAdd(aDadosUtil,  { C9V->C9V_NOMEVE, nCodCatTrb })
		xVldRegra( "C9V", "REGRA_COMPATIB_CATEG_EVENTO", @aLogErro, aDadosUtil, "C9V" )
	EndIf
EndIf		
//------------------------------------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³REGRA_EVETRAB_VALIDA_OPCAO_FGTS     ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
If cLayout == "2200" .OR. cLayout == "2300"
	//Posiciono no vinculo referente ao trabalhador
	CUP->(DBSetOrder(4))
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
	If cLayout == "2200" .OR. cLayout == "2206"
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
If cLayout == "2200" 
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
Validacao generica dos campos para os eventos de trabalhador (2200, 2205, 2300 e 2306)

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

Local cAliasDep 	:= IIF( cLayout == "2205","T3T",IIF( cLayout == "2200","C9Y",IIF(cLayout == "2300", "T2F","T2E")))
Local _cAlias	  	:= IIF( cLayout == "2205","T1U",IIF( cLayout == "2206","T1V",IIF(cLayout == "2306", "T0F","C9V")))
Local lExistDep 	:= .F.

//***********************************
//Validação do Trabalhador - C9V/T2E (Início)
//***********************************

//**********************************
//eSocial/.../trabalhador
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
If cLayout == "2200" .or. cLayout == "2206" 
	If Empty((_cAlias)->&(_cAlias+"_NIS"))
		aAdd( aLogErro, { _cAlias + "_NIS", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
EndIF

//*******************************************************************
//eSocial/.../dtAlteracao                              
//*******************************************************************
If cLayout == "2206" .or. cLayout == "2306"
	//dtAlteracao
	If Empty((_cAlias)->&(_cAlias+"_DTALT"))
		aAdd( aLogErro, { _cAlias + "_DTALT", "000010",_cAlias, nRecno } ) //Campo Inconsistente ou Vazio
	EndIf
Endif
//------------------------------------------------

If cLayout == "2200" .or. cLayout == "2205" .or. cLayout == "2300" 
	//nmTrab
	If Empty((_cAlias)->&(_cAlias+"_NOME"))
		aAdd( aLogErro, { _cAlias + "_NOME", "000010",_cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If  !TafLayESoc("02_04_02")
			xVldRegra( _cAlias, "REGRA_GERAL_VALIDA_NOME", @aLogErro, { (_cAlias)->&(_cAlias+"_NOME"), _cAlias + "_NOME", _cAlias }, _cAlias )
		Endif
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
	If !Empty(C9V->C9V_PRIEMP)
		If !(C9V->C9V_PRIEMP $ ("1|2|"))
			aAdd( aLogErro, { "C9V_PRIEMP", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		EndIf
	EndIf	
EndIf
//--------------------------------------------

If cLayout == "2200" .or. cLayout == "2300" 

	//********************************************
	//eSocial/.../nascimento
	//********************************************
	//dtNascto
	If Empty(C9V->C9V_DTNASC)
		aAdd( aLogErro, { "C9V_DTNASC", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	//codMunic
	If cLayout == "2200" 
		If !Empty(C9V->C9V_CODMUN)
			xValRegTab( "C07", C9V->C9V_CODMUN, 3, , @aLogErro, /*Data validacao periodo*/, { "C9V", "C9V_CODMUN", nRecno } )
		ElseIf Empty(C9V->C9V_CODMUN)
			cCodPais := POSICIONE("C08",3, xFilial("C08")+C9V->C9V_CODPAI ,"C08_CODIGO")
			If cCodPais == "01058"  
				aAdd( aLogErro, { "C9V_CODMUN", "000627", "C9V", nRecno } ) //O preenchimento do campo é obrigatório se o país do nascimento for igual a Brasil.
			EndIf
		EndIf
	ElseIf cLayout == "2300" 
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

If cLayout == "2205" .and. TafLayESoc("02_04_02") 

	//********************************************
	//eSocial/.../nascimento
	//********************************************
	//dtNascto
	If Empty(T1U->T1U_DTNASC)
		aAdd( aLogErro, { "T1U_DTNASC", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	//codMunic
	If !Empty(T1U->T1U_CODMUN)
		xValRegTab( "C07", T1U->T1U_CODMUN, 3, , @aLogErro, /*Data validacao periodo*/, { "T1U", "T1U_CODMUN", nRecno } )
	ElseIf Empty(T1U->T1U_CODMUN)
		cCodPais := POSICIONE("C08",3, xFilial("C08")+T1U->T1U_CODPAI ,"C08_CODIGO")
		If cCodPais == "01058"  
			aAdd( aLogErro, { "T1U_CODMUN", "000627", "T1U", nRecno } ) //O preenchimento do campo é obrigatório se o país do nascimento for igual a Brasil.
		EndIf
	EndIf

	//uf
	If !Empty(T1U->T1U_CODUF)
		xValRegTab( "C09", C9V->C9V_CODUF, 3, , @aLogErro, /*Data validacao periodo*/, { "T1U", "T1U_CODUF", nRecno } )
	EndIf
	//paisNascto
	If Empty(T1U->T1U_CODPAI)
		aAdd( aLogErro, { "T1U_CODPAI", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xValRegTab( "C08", T1U->T1U_CODPAI, 3, , @aLogErro, /*Data validacao periodo*/, { "T1U", "T1U_CODPAI", nRecno } )
	EndIf
	//paisNac
	If Empty(T1U->T1U_PAINAC)
		aAdd( aLogErro, { "T1U_PAINAC", "000010", "T1U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xValRegTab( "C08", T1U->T1U_PAINAC, 3, , @aLogErro, /*Data validacao periodo*/, { "T1U", "T1U_PAINAC", nRecno } )
	Endif
	//nmMae -> Sem validação
	//nmPai -> Sem validação
	//----------------------------------

EndIf

If cLayout == "2200" .or. cLayout == "2205" .or. cLayout == "2300" 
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
		If  TafLayESoc("02_04_02")
			If (_cAlias)->&(_cAlias + "_CCTRAE") <> "6"
				If Empty((_cAlias)->&(_cAlias + "_DTCHEG"))
					aAdd( aLogErro, { _cAlias +"_DTCHEG", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
				EndIf
			EndIf	
		Else
			If Empty((_cAlias)->&(_cAlias + "_DTCHEG"))
				aAdd( aLogErro, { _cAlias +"_DTCHEG", "000010", _cAlias, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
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
	
	If (cAliasDep)->( MsSeek( xFilial(cAliasDep)+(_cAlias)->&(_cAlias + "_ID")+(_cAlias)->&(_cAlias + "_VERSAO")) ) 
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
				If  !TafLayESoc("02_04_02")
					xVldRegra( _cAlias, "REGRA_GERAL_VALIDA_NOME", @aLogErro, { (cAliasDep)->&(cAliasDep+"_NOMDEP"), cAliasDep + "_NOMDEP", _cAlias }, _cAlias )
				Endif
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
				//a)
				If xFunAge((cAliasDep)->&(cAliasDep+"_DTNASC"), dDataBase) >=  12 .AND. (cAliasDep)->&(cAliasDep+"_DEPIRF") == "1"
					If TafLayESoc("02_04_02")
						aAdd(aLogErro,{cAliasDep+"_CPFDEP", "000801", _cAlias, nRecno } ) //"O preenchimento é obrigatório para maior ou igual a 12"
					else
						aAdd(aLogErro,{cAliasDep+"_CPFDEP","000942",_cAlias,nRecno}) //"O preenchimento do CPF é obrigatório se o dependente possuir doze anos ou mais."  
					endif
				EndIf
				//b)
				If Len( SM0->M0_CGC ) <= 11
					If SM0->M0_CGC == (cAliasDep)->&(cAliasDep+"_CPFDEP")
						aAdd( aLogErro, { cAliasDep+"_CPFDEP", "001023", "CMD", nRecno } ) //STR1023 - "Em arquivo de empregador Pessoa Física, deve ser diferente do CPF informado em {ideEmpregador}."
					EndIf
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
			
			//incTrab
			If Empty((cAliasDep)->&(cAliasDep+"_INCTRB")) 
				aAdd(aLogErro,{cAliasDep+"_INCTRB","000010",_cAlias,nRecno}) //"Campo Inconsistente ou Vazio"          
			Else
				If !((cAliasDep)->&(cAliasDep+"_INCTRB") $ ("1|2|"))
					aAdd( aLogErro, { cAliasDep+"_INCTRB", "000006", _cAlias, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				EndIf
			EndIf
							
			AAdd(aAllDependentes, {(cAliasDep)->&(cAliasDep+"_NOMDEP"),(cAliasDep)->&(cAliasDep+"_CPFDEP")})
			
			(cAliasDep)->( dbSkip() )
		EndDo
	Endif
	
	//Verifica se existe mais de um CPF dos dependentes cadastrados verificação
	If Len(aAllDependentes) > 1
		//Validação para verificar se existe dependentes com CPFs iguais
		(cAliasDep)->( DbSetOrder( 1 ) )
		(cAliasDep)->( DbSeek ( xFilial(cAliasDep)+(_cAlias)->&(_cAlias + "_ID")+(_cAlias)->&(_cAlias + "_VERSAO")) )
		nCnt := 1
		
		While (cAliasDep)->(!Eof()) .And. (xFilial(cAliasDep)+(cAliasDep)->&(cAliasDep+"_ID")+(cAliasDep)->&(cAliasDep+"_VERSAO") == xFilial(_cAlias)+(_cAlias)->&(_cAlias + "_ID")+(_cAlias)->&(_cAlias + "_VERSAO"))	 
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
	
	If cLayout == "2200" .or. cLayout == "2205"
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

Validacao generica dos campos para os eventos do vindulo do trabalhador (2200 e 2206)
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
Local dDataNasc  	:= C9V->C9V_DTNASC
Local aAreaC9V   	:= {}
Local cInfAdm		:= ""
Local _cAlias		:= IIf(cLayout == "2206", "T1V","CUP")
Local cAliasHora	:= IIf(cLayout == "2206", "T3U","CRQ")
Local cAliasSind	:= IIf(cLayout == "2206", "T79","T80")
Local cAliasObs		:= IIf(cLayout == "2206", "T91","T90")

Local _cAliasCad	:= IIF(cLayout == "2205","T1U",IIF(cLayout == "2206","T1V",IIF(cLayout == "2306", "T0F","C9V")))
Local lExistHora	:= .F.
Local cCodCat		:= Posicione("C87",1,xFilial("C87")+(_cAlias)->&(_cAlias+"_CODCAT"),"C87_CODIGO")

Local lErrCpfSubst	:= .F.

Default aLogErro	:= {}
Default nRecno	:= 1
Default cLayout	:= ""

//***********************************
//Validação do Vinculo - CUP/T3L/CRQ (Início)
//***********************************

//********************************************
//eSocial/.../
//********************************************
//matricula
If cLayout $ ("2200")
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
If cLayout <> "2206"
	If Empty((_cAlias)->&(_cAlias+"_TPREGT"))
		aAdd( aLogErro, { _cAlias +"_TPREGT", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If cCodCat == '104' .and. (_cAlias)->&(_cAlias+"_TPREGT") <> '1'
			aAdd( aLogErro, { _cAlias +"_TPREGT", "000983", _cAliasCad, nRecno } ) //STR0983 - Se {codCateg} = [104], deve ser preenchido com [1].
		EndIf
		If !((_cAlias)->&(_cAlias+"_TPREGT") $ ("1|2|"))
			aAdd( aLogErro, { _cAlias +"_TPREGT", "000006", _cAliasCad, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		EndIf
	EndIf
EndIf

//tpRegPrev
If Empty((_cAlias)->&(_cAlias+"_TPREGP"))
	aAdd( aLogErro, { _cAlias +"_TPREGP", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
Else
	If cCodCat == '104' .and. (_cAlias)->&(_cAlias+"_TPREGP") <> '1'
		aAdd( aLogErro, { _cAlias +"_TPREGP", "000983", _cAliasCad, nRecno } ) //STR0983 - Se {codCateg} = [104], deve ser preenchido com [1].
	EndIf

	If !((_cAlias)->&(_cAlias+"_TPREGP") $ ("1|2|3|"))
		aAdd( aLogErro, { _cAlias +"_TPREGP", "000006", _cAliasCad, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
	EndIf
EndIf

//tpPlanRP
If cLayout <> "2206"
	If ((_cAlias)->&(_cAlias+"_TPREGT") $ ("2"))
		If Empty((_cAlias)->&(_cAlias+"_TPLASM"))
			aAdd( aLogErro, { _cAlias +"_TPLASM", "001012", _cAliasCad, nRecno } ) //STR1012 - Se o tipo de registro do trabalhador {tpRegTrab} for igual a '2', o preenchimento do campo é obrigatório.
		EndIf
	EndIf
EndIf

If !Empty((_cAlias)->&(_cAlias+"_TPLASM")) .AND. !((_cAlias)->&(_cAlias+"_TPLASM") $ ("1|2|"))
	aAdd( aLogErro, { _cAlias +"_TPLASM", "000006", "T1V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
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
				aAdd( aLogErro, { "C9V_CPF", "000750", "C9V", nRecno } ) //STR0750 - "As informações de CPF, Data de Nascimento e Data de Admissão informadas no evento de admissão preliminar (S-2190), devem ser iguais às informações prestadas neste evento (S-2200) - Admissão de Trabalhador."  
			EndIf
		EndIf				
	EndIf
EndIf

//********************************************
//eSocial/.../infoRegimeTrab/infoCeletista	 
//********************************************
If !Empty((_cAlias)->&(_cAlias+"_DTADMI")) .OR. !Empty((_cAlias)->&(_cAlias+"_TPADMI")) .OR. !Empty((_cAlias)->&(_cAlias+"_INDADM")) .OR. !Empty((_cAlias)->&(_cAlias+"_TPREGJ")) .OR. ;
   !Empty((_cAlias)->&(_cAlias+"_NATATV")) .OR. !Empty((_cAlias)->&(_cAlias+"_DATAB")) .OR. !Empty((_cAlias)->&(_cAlias+"_CNPJCP"))
   
	If cLayout == "2200"
		//dtAdm
		If Empty(CUP->CUP_DTADMI)
			aAdd( aLogErro, { "CUP_DTADMI", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If CUP->CUP_DTADMI <= C9V->C9V_DTNASC
				aAdd( aLogErro, { "CUP_DTADMI", "000402", "C9V", nRecno } ) // STR0402 - "A data de admissão deve ser posterior à data de nascimento do trabalhador."
			EndIf
			
			If C9V->C9V_CADINI == '1'
				If CUP->CUP_DTADMI >= TAFGetIniNPeriod()
					aAdd( aLogErro, { "CUP_DTADMI", "000984", "C9V", nRecno } ) // STR0984 - "Se {cadIni} = [S], deve ser anterior à data de início da obrigatoriedade dos eventos não periódicos para o empregador no eSocial."
				EndIf
			EndIf
			If C9V->C9V_CADINI == '2' .And. CUP->CUP_TPADMI == '1' 
				If CUP->CUP_DTADMI < TAFGetIniNPeriod()
					aAdd( aLogErro, { "CUP_DTADMI", "001050", "C9V", nRecno } ) // STR1050 - "Se {cadIni} = [N] e {tpAdmissao} = [1], deve ser igual ou posterior à data de início da obrigatoriedade dos eventos não periódicos para o empregador no eSocial."
				EndIf	
			EndIf
		EndIf
			
		//tpAdmissao
		If Empty(CUP->CUP_TPADMI)
			aAdd( aLogErro, { "CUP_TPADMI", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(CUP->CUP_TPADMI $ ("1|2|3|4|5"))
				aAdd( aLogErro, { "CUP_TPADMI", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
						
			ElseIf CUP->CUP_TPADMI $("2|3|4") .AND. (Empty(CUP->CUP_CNPJEA)) 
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
		
	EndIf
	//------------------------------------------------
	//tpRegJor
	If Empty((_cAlias)->&(_cAlias+"_TPREGJ"))
		aAdd( aLogErro, { _cAlias +"_TPREGJ", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If !((_cAlias)->&(_cAlias+"_TPREGJ") $ ("1|2|3|4|"))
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
	
	If cLayout == "2200"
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
						aAdd( aLogErro, { "CUP_FGTSOP", "000428", "C9V", nRecno } ) //"Para trabalhador admitido a partir de 04/10/1988, o campo deve ser preenchido com (1-Optante)."
					EndIf
				EndIf
			EndIf
		EndIf	
		//dtOpcFGTS
		If CUP->CUP_FGTSOP == "1" .AND. Empty(CUP->CUP_DTFGTS)
			aAdd( aLogErro, { "CUP_DTFGTS", "000705", "C9V", nRecno } )//"Preenchimento obrigatório em caso de trabalhador optante pelo FGTS."
		EndIf

		//--------------------------------------------
	
		//*****************************************************
		//eSocial/.../infoRegimeTrab/infoCeletista/trabTemporario
		//*****************************************************
		If CUP->CUP_MOTCON == "1" .OR. !Empty(CUP->CUP_MOTCON) .OR. !Empty(CUP->CUP_JUSHIP) .OR. !Empty(CUP->CUP_TPINCL)
			
			//hipLeg
			If Empty(CUP->CUP_MOTCON)
				aAdd( aLogErro, { "CUP_MOTCON", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If !(CUP->CUP_MOTCON $ ("1|2|"))
					aAdd( aLogErro, { "CUP_MOTCON", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				EndIf
			EndIf
	
			//justContr
			If Empty(CUP->CUP_JUSHIP)
				aAdd( aLogErro, { "CUP_JUSHIP", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
			
			//tpInclContr
			If Empty(CUP->CUP_TPINCL)
				aAdd( aLogErro, { "CUP_TPINCL", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If !(CUP->CUP_TPINCL $ ("1|2|3|"))
					aAdd( aLogErro, { "CUP_TPINCL", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				EndIf
			EndIf
			
			//*****************************************************
			//eSocial/.../infoRegimeTrab/infoCeletista/trabTemporario/ideTomadorServ
			//*****************************************************
			//tpInsc
			If Empty(CUP->CUP_TPINST)
				aAdd( aLogErro, { "CUP_TPINST", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If !(CUP->CUP_TPINST $ ("1|2|"))
					aAdd( aLogErro, { "CUP_TPINST", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				EndIf	
			EndIf
			//nrInsc
			If Empty(CUP->CUP_NRINST)
				aAdd( aLogErro, { "CUP_NRINST", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If !XVldTNrIns( CUP->CUP_TPINST, CUP->CUP_NRINST, .T. )
					aAdd( aLogErro, { "CUP_NRINST", "000739", "C9V", nRecno } ) //STR0739 - "Se o 'Tipo de inscrição' for igual a '1-CNPJ', deve ser um número de CNPJ válido, caso o 'Tipo de inscrição' for igual a '2-CPF', deve ser um CPF válido."                                                                                                                                                                                                                                                                                                                                                         
				EndIf
			EndIf	
			
			//*****************************************************
			//eSocial/.../infoRegimeTrab/infoCeletista/trabTemporario/ideEstabVinc
			//*****************************************************
			If !Empty(CUP->CUP_TPINTT) .OR. !Empty(CUP->CUP_NRINTT)
				//tpInsc
				If Empty(CUP->CUP_TPINTT)
					aAdd( aLogErro, { "CUP_TPINTT", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
				Else
					If !(CUP->CUP_TPINTT $ ("1|2|"))
						aAdd( aLogErro, { "CUP_TPINTT", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
					EndIf	
				EndIf
				//nrInsc
				If Empty(CUP->CUP_NRINTT)
					aAdd( aLogErro, { "CUP_NRINTT", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
				Else
					If !XVldTNrIns( CUP->CUP_TPINTT, CUP->CUP_NRINTT, .T. )
						aAdd( aLogErro, { "CUP_NRINTT", "000739", "C9V", nRecno } ) //STR0739 - "Se o 'Tipo de inscrição' for igual a '1-CNPJ', deve ser um número de CNPJ válido, caso o 'Tipo de inscrição' for igual a '2-CPF', deve ser um CPF válido."                                                                                                                                                                                                                                                                                                                                                         
					EndIf
				EndIf	
			EndIf
			
			//***************************************************
			//eSocial/.../infoRegimeTrab/infoCeletista/trabTemporario/ideTrabSubstituido
			//***************************************************
			dbSelectArea("T3L")
			T3L->(dbSetOrder(3))
			If T3L->( MsSeek( xFilial( "T3L" ) + ("C9V")->( &( "C9V_ID") + &( "C9V_VERSAO" ) ) + "S" + cLayout ) )		
				//Laço para geração dos registros filhos
				While T3L->(!Eof()) .And. T3L->( T3L_FILIAL + T3L_ID + T3L_VERSAO + T3L_NOMEVE ) == xFilial( "T3L" ) + ("C9V")->( &( "C9V_ID" ) + &( "C9V_VERSAO" ) + &( "C9V_NOMEVE" ) )
					//Verificação do CPF do substituto
					If Empty(T3L->T3L_CPF)
						aAdd(aLogErro,{"T3L_CPF","000010","C9V",nRecno}) //STR0010 - Campo Inconsistente ou Vazio
					Else
						If !CGC(T3L->T3L_CPF,,.F.)
							aAdd(aLogErro,{"T3L_CPF","000646","C9V",nRecno}) //"O CPF é inválido."
						EndIf
					EndIf						
					T3L->( dbSkip() )						
				EndDo			
			EndIf
		
		EndIf
		//--------------------------------------------
	EndIf
	//--------------------------------------------
	//*********************************************
	//eSocial/.../infoRegimeTrab/infoCeletista/trabTemp
	//*********************************************
	If cLayout == "2206"
		//justProrr
		If Empty(CUP->CUP_JUSTPR)
			aAdd( aLogErro, { "CUP_JUSTPR", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
	EndIf
	
	//*********************************************
	//eSocial/.../infoRegimeTrab/infoCeletista/aprend
	//*********************************************
	If (GetADVFVal("C1E", "C1E_ENTEDU", xFilial("C1E") + FwCodFil(), 3, "" ) == "1") .OR. ( !Empty(T1V->T1V_TPINAP) .OR. !Empty(T1V->T1V_NRINAP) ) 
		//tpInsc
		If Empty(CUP->CUP_TPINAP)
			aAdd( aLogErro, { "CUP_TPINAP", "000010", "CUP", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(CUP->CUP_TPINAP $ ("1|2|"))
				aAdd( aLogErro, { "CUP_TPINAP", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf	
		EndIf
		//nrInsc
		If Empty(CUP->CUP_NRINAP)
			aAdd( aLogErro, { "CUP_NRINAP", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !XVldTNrIns( CUP->CUP_TPINAP, CUP->CUP_NRINAP, .T. )
				aAdd( aLogErro, { "CUP_NRINAP", "000739", "C9V", nRecno } ) //STR0739 - "Se o 'Tipo de inscrição' for igual a '1-CNPJ', deve ser um número de CNPJ válido, caso o 'Tipo de inscrição' for igual a '2-CPF', deve ser um CPF válido."                                                                                                                                                                                                                                                                                                                                                         
			EndIf
		EndIf	

	EndIf 
		
EndIf
//--------------------------------------------

If cLayout == "2200"	
	//********************************************
	//eSocial/.../infoRegimeTrab/infoEstatutario
	//********************************************
 	If !Empty(CUP->CUP_INDPRO) .OR. !Empty(CUP->CUP_TIPPRO) .OR. !Empty(CUP->CUP_DTNOME) .OR. !Empty(CUP->CUP_DTPOSS) .OR. !Empty(CUP->CUP_DTEXER)  
		//indProvim
		If Empty(CUP->CUP_INDPRO)
			aAdd( aLogErro, { "CUP_INDPRO", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(CUP->CUP_INDPRO $ ("1|2"))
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
			If !(ALLTRIM(CUP->CUP_TIPPRO) $ ("1|2|3|4|5|6|99|"))
				aAdd( aLogErro, { "CUP_TIPPRO", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			ElseIf ALLTRIM(CUP->CUP_TIPPRO) $ ("3|4|5|6|") 
				If !cCodNatJu $ ("1015|1023|1031|1040|1058|1066|1074|1082|1104|1112|1120|1139|1147|1155|1163|1171|1180|1198|1201|1210|1228|1236|1244|1252|1260|1279|") 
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
			
			If C9V->C9V_CADINI == '1'
				If CUP->CUP_DTEXER >= TAFGetIniNPeriod()
					aAdd( aLogErro, { "CUP_DTEXER", "000984", "C9V", nRecno } ) // STR0984 - "Se {cadIni} = [S], deve ser anterior à data de início da obrigatoriedade dos eventos não periódicos para o empregador no eSocial."
				EndIf	
			ElseIf C9V->C9V_CADINI == '2'
				If CUP->CUP_DTEXER < TAFGetIniNPeriod()
					aAdd( aLogErro, { "CUP_DTEXER", "001103", "C9V", nRecno } ) // STR1103 - "Se {cadIni} = [N], deve ser igual ou posterior à data de início da obrigatoriedade dos eventos não periódicos para o empregador no eSocial."
				EndIf
			EndIf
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
Endif

//undSalFixo
If (_cAlias)->&(_cAlias+"_UNSLFX") $ "6|7"
	//dscSalVar
	If Empty((_cAlias)->&(_cAlias+"_DESSVR"))
		aAdd( aLogErro, { _cAlias +"_DESSVR", "001051", _cAliasCad, nRecno } ) //STR1051 - Preenchimento obrigatório se {undSalFixo} for igual a [6, 7].	
	EndIf	
EndIf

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
	If  !TafLayESoc("02_04_02")
		If Empty((_cAlias)->&(_cAlias+"_DTTERM"))
			aAdd( aLogErro, { _cAlias +"_DTTERM", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
	Else
		If CUP->CUP_TPADMI $("2|3|4")
			If Empty(CUP->CUP_DTINVI)
				aAdd( aLogErro, { "CUP->CUP_DTINVI", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
		Else	
			If Empty((_cAlias)->&(_cAlias+"_DTTERM"))
				aAdd( aLogErro, { _cAlias +"_DTTERM", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
		Endif	
	EndIf
EndIf

If !Empty((_cAlias)->&(_cAlias+"_DTTERM")) 
	If (_cAlias)->&(_cAlias+"_DTTERM") < (_cAlias)->&(_cAlias+"_DTADMI")
		aAdd( aLogErro, { _cAlias +"_DTTERM", "000619", _cAliasCad, nRecno } ) //STR0619 - "Deve ser igual ou posterior à data de admissão." 		
	EndIf
Endif


//clauAssec
If (_cAlias)->&(_cAlias+"_TPCONT") == '1' 
	If !Empty((_cAlias)->&(_cAlias+"_CLAUAS"))
		aAdd( aLogErro, { _cAlias +"_CLAUAS", "000986", _cAliasCad, nRecno } ) //STR0986 - O preenchimento é obrigatório se {tpContr} = [2]. Não preencher se {tpContr} = [1].
	EndIf
Else
	If (_cAlias)->&(_cAlias+"_TPCONT") == '2'
		If Empty((_cAlias)->&(_cAlias+"_CLAUAS"))
			aAdd( aLogErro, { _cAlias +"_CLAUAS", "000986", _cAliasCad, nRecno } ) //STR0986 - O preenchimento é obrigatório se {tpContr} = [2]. Não preencher se {tpContr} = [1].
		EndIf
	EndIf
EndIf

//--------------------------------------------

//Se categoria do trabalhador for diferente de [104, 106], é
//obrigatório o preenchimentos dos campos do localTrabGeral
If cLayout == "2200"	
	If !Empty((_cAlias)->&(_cAlias+"_CODCAT"))
		If !(cCodCat $ '104|106')		
			If Empty((_cAlias)->&(_cAlias+"_TPINSC"))
				aAdd( aLogErro, { _cAlias +"_TPINSC", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
			If Empty((_cAlias)->&(_cAlias+"_NRINSC"))
				aAdd( aLogErro, { _cAlias +"_NRINSC", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
		EndIf
	EndIf
EndIf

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
	If !Empty((_cAlias)->&(_cAlias+"_TPINSC")) .OR. !Empty((_cAlias)->&(_cAlias+"_NRINSC")) 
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
	 		If DbSeek( xFilial("C92") + (_cAlias)->&(_cAlias+"_TPINSC") + (_cAlias)->&(_cAlias+"_NRINSC") + "1")
				If C92->C92_STATUS $ (" |1|") 
					AADD(aLogErro,{"C92_NRINSC","000701","T04",nRecno }) //"Número de inscrição não válido. Faça a validação do registro S-1005(Tabela de Estabelecimentos e Obras)."
				EndIf 
			Else
	   			AADD(aLogErro,{_cAlias +"_NRINSC","000704",_cAlias,nRecno })	//"O número de inscrição não consta na tabela S-1005(Tabela de Estabelecimentos e Obras)."
	 		EndIf	
		EndIf	
		//descComp -> Sem validação		
	Endif	
EndIf
//--------------------------------------------

If ((_cAlias)->&(_cAlias+"_TPREGJ")) == '1'

	//********************************************
	//eSocial/.../infoContrato/horContratual	 
	//********************************************		
	//qtdHrsSem
	If cCodCat <> '111'
		If Empty((_cAlias)->&(_cAlias+"_QTDHJS"))
			aAdd( aLogErro, { _cAlias +"_QTDHJS", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !((_cAlias)->&(_cAlias+"_QTDHJS")) > 0
				aAdd( aLogErro, { _cAlias +"_QTDHJS", "000520", _cAliasCad, nRecno } ) //STR0520 - "O valor informado no campo deve ser maior que 0 (zero)"	
			EndIf
		EndIf
	Else
		If !Empty((_cAlias)->&(_cAlias+"_QTDHJS"))
			aAdd( aLogErro, { _cAlias +"_QTDHJS", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf	
	EndIf


	//tpJornada
	If Empty((_cAlias)->&(_cAlias+"_TPJORN"))
		aAdd( aLogErro, { _cAlias +"_TPJORN", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If !(_cAlias)->&(_cAlias+"_TPJORN") $ ('1|2|3|9')
			aAdd( aLogErro, { _cAlias +"_TPJORN", "000006", _cAliasCad, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		Endif
	Endif
	
	//dscTpJorn
	If (_cAlias)->&(_cAlias+"_TPJORN") == '9'
		If Empty((_cAlias)->&(_cAlias+"_DTPJOR"))
			aAdd( aLogErro, { _cAlias +"_TPJORN", "000657", _cAliasCad, nRecno } ) //STR0657 - "Se o 'Tipo de jornada' for igual a '9', o campo 'Descrição do tipo de jornada' deve ser preenchido obrigatoriamente."
		EndIf		
	EndIf	
	
	//tmpParc
	If Empty((_cAlias)->&(_cAlias+"_TMPARC"))
		aAdd( aLogErro, { _cAlias +"_TMPARC", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf	

	If ((_cAlias)->&(_cAlias+"_TMPARC") == '1' .AND. !(cCodCat == '104'))
		aAdd( aLogErro, { _cAlias +"_TMPARC", "001053", _cAliasCad, nRecno } ) //STR1053 - Validação: (tmpParc) O código [1] só é válido se {codCateg} = [104].
	EndIf	

	If ((_cAlias)->&(_cAlias+"_TMPARC") $ ('2|3')) .AND. (cCodCat == '104')
		aAdd( aLogErro, { _cAlias +"_TMPARC", "000010", _cAliasCad, nRecno } ) //STR1054 - Validação: (tmpParc) Os códigos [2, 3] não são válidos se {codCateg} = [104].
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
			ElseIf (_cAlias)->&(_cAlias+"_TPJORN") <> '9'
				lExistHora := .T.
			Endif
			
			If lExistHora  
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
	
	ElseIf (_cAlias)->&(_cAlias+"_TPJORN") <> '9'
		aAdd( aLogErro, { cAliasHora+"_CODDIA", "000991", _cAliasCad, nRecno } ) //STR0991 - "Se o {tpJornada} for diferente de '9', o preenchimento da Grid 'Horario' é obrigatório."
	EndIf

EndIf

//Caso o campo _TMPARC estiver vazio, e o campo _TPJORN estiver preenchido, apresento a inconsistencia, pois os 2 devem ser preenchidos simultaneamente
//ou deixados em branco se o tipo da jornada do empregado for diferente de 1 - Submetido a horario de trabalho
If Empty((_cAlias)->&(_cAlias+"_TMPARC")) .And. !Empty((_cAlias)->&(_cAlias+"_TPJORN")) 
	aAdd( aLogErro, { _cAlias +"_TMPARC", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
EndIf	

If !Empty((_cAlias)->&(_cAlias+"_TMPARC")) .And. Empty((_cAlias)->&(_cAlias+"_TPJORN")) 
	aAdd( aLogErro, { _cAlias +"_TPJORN", "000010", _cAliasCad, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
EndIf	

//--------------------------------------------

//********************************************
//eSocial/.../infoContrato/filiacaoSindical
//********************************************
//cnpjSindTrab
(cAliasSind)->( DbSetOrder( 1 ) )
If (cAliasSind)->( MsSeek( xFilial( cAliasSind ) + C9V->(C9V_ID + C9V_VERSAO) + "S2200" + (cAliasSind)->( &( cAliasSind + "_CNPJSD")) ) )  
	While (cAliasSind)->(!Eof()) .And. (cAliasSind)->( &( cAliasSind + "_ID" ) + &( cAliasSind + "_VERSAO" ) ) == C9V->C9V_ID+C9V->C9V_VERSAO
		If !Empty( (cAliasSind)->( &( cAliasSind + "_CNPJSD")) )
			If!CGC( (cAliasSind)->( &( cAliasSind + "_CNPJSD")),,.F.)
				aAdd(aLogErro,{ cAliasSind + "_CNPJSD", "000651", "C9V",nRecno}) //"STR0651 - O CNPJ é inválido.
			EndIf	
		EndIf
		(cAliasSind)->( dbSkip() )
	EndDo
EndIf
//--------------------------------------------


//********************************************
//eSocial/.../infoContrato/observacoes
//********************************************
//observacao
//(cAliasObs)->( &( cAliasObs + "_OBSERV"))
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
	xValRegTab( "C1G", (_cAlias)->&(_cAlias+ "_ALVJUD"), 8, , @aLogErro, /*Data validacao periodo*/, { _cAliasCad, _cAlias +"_ALVJUD", nRecno } )
EndIf
//--------------------------------------------

If cLayout == "2200"
	//********************************************
	//eSocial/.../sucessaoVinc
	//********************************************		
	If (CUP->CUP_TPADMI $ "2|3|4") .OR. !Empty(CUP->CUP_CNPJEA) .OR. !Empty(CUP->CUP_MATANT) .OR. !Empty(CUP->CUP_DTINVI) .OR. !Empty(FwCutOff(CUP->CUP_OBSVIN)) 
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
		If Empty(CUP->CUP_MATANT) .AND. C9V->C9V_CADINI == '2'
			aAdd( aLogErro, { "CUP_MATANT", "001031", "C9V", nRecno } ) //STR1031 - "Se o cadastramento inicial de vínculo {cadIni} for igual a '2' = Não, o preenchimento do campo 'Matr. Ant.' é obrigatório."
		EndIf
		
		//dtTransf
		If Empty(CUP->CUP_DTINVI) 
			aAdd( aLogErro, { "CUP_DTINVI", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			
			If CUP->CUP_DTINVI <= CUP->CUP_DTADMI
				aAdd( aLogErro, { "CUP_DTINVI", "000403", "C9V", nRecno } ) //STR0403 - "{dtTransf} A data de tranferência deve ser posterior à data de admissão do trabalhador"
			EndIf	
			
			If (C9V->C9V_CADINI == '1') .AND. (CUP->CUP_DTINVI >= TAFGetIniNPeriod())   
				aAdd( aLogErro, { "CUP_DTINVI", "001055", "C9V", nRecno } ) //STR1055- "Se {cadIni} = [S], deve ser anterior à data de início da obrigatoriedade dos eventos não periódicos para o empregador."
			ElseIf (C9V->C9V_CADINI == '2') .AND. (CUP->CUP_DTINVI < TAFGetIniNPeriod())
				aAdd( aLogErro, { "CUP_DTINVI", "001056", "C9V", nRecno } ) //STR1056 - "Se {cadIni} = [N], deve ser igual ou posterior à data de início da obrigatoriedade dos eventos não periódicos para o empregador."
			EndIf
		
		EndIf
		
		//observacao -> Sem validação
	EndIf

	//********************************************
	//eSocial/.../afastamento
	//********************************************		
	//dtIniAfast
	If !Empty(CUP->CUP_DTINIA)
		If (C9V->C9V_CADINI == '1')
			If CUP->CUP_DTINIA >= TAFGetIniNPeriod()
				aAdd( aLogErro, { "CUP_DTINIA", "001052", "C9V", nRecno } ) // STR1052 - "Se {cadIni} = [S], deve ser anterior à data de início da obrigatoriedade dos eventos não periódicos para o empregador."
			EndIf
		ElseIf (C9V->C9V_CADINI == '2')
			If (CUP->CUP_TPADMI == '1') .Or. (CUP->CUP_DTINIA >= Iif (Empty(CUP->CUP_DTINVI),CUP->CUP_DTTRAN,CUP->CUP_DTINVI))
		  		aAdd( aLogErro, { "CUP_DTINIA", "001104", "C9V", nRecno } ) // STR1104 - "Se {cadIni} = [N], deve ser anterior à data da transferência do empregado ({sucessaoVinc\dtTransf} ou {transfDom\dtTransf}). Não informar se {tpAdmissao} = [1]."
			EndIf
		EndIf
		If CUP->CUP_DTINIA < CUP->CUP_DTADMI
			aAdd( aLogErro, { "CUP_DTINIA", "000987", "C9V", nRecno } ) // STR0987 - "Deve ser igual ou posterior à data de admissão/exercício do trabalhador."
		EndIf	 
		
		If  TafLayESoc("02_04_02")
			If !Empty(CUP->CUP_DTDESL) .AND. !Empty(CUP->CUP_DTINIA)  
				aAdd( aLogErro, { "CUP_DTINIA", "001130", "C9V", nRecno } ) // STR1130 - "Caso haja registro de afastamento, não deve haver registro de desligamento preenchido"
			EndIf
		EndIf
	
	EndIf
	
	//********************************************
	//eSocial/.../desligamento
	//********************************************		
	If !TafLayESoc("02_04_02")

		If !Empty(CUP->CUP_DTDESL)
			//dtDeslig
			If CUP->CUP_DTDESL < CUP->CUP_DTADMI .OR. CUP->CUP_DTDESL >= TAFGetIniNPeriod()
				aAdd( aLogErro, { "CUP_DTDESL", "000990", "C9V", nRecno } ) // STR0990 - "Deve ser uma data igual ou posterior à data de admissão e anterior ao início da obrigatoriedade dos eventos não periódicos para o empregador no eSocial."
			EndIf	
		EndIf	
	
	Else
		If !Empty(CUP->CUP_DTDESL)
			If (C9V->C9V_CADINI == '1')
				If CUP->CUP_DTDESL >= TAFGetIniNPeriod()
					aAdd( aLogErro, { "CUP_DTDESL", "001052", "C9V", nRecno } ) // STR1052 - "Se {cadIni} = [S], deve ser anterior à data de início da obrigatoriedade dos eventos não periódicos para o empregador."
				EndIf
			ElseIf (C9V->C9V_CADINI == '2')
				If (CUP->CUP_TPADMI == '1') .Or. (CUP->CUP_DTDESL >= Iif (Empty(CUP->CUP_DTINVI),CUP->CUP_DTTRAN,CUP->CUP_DTINVI))
		  			aAdd( aLogErro, { "CUP->CUP_DTDESL", "001104", "C9V", nRecno } ) // STR1104 - "Se {cadIni} = [N], deve ser anterior à data da transferência do empregado ({sucessaoVinc\dtTransf} ou {transfDom\dtTransf}). Não informar se {tpAdmissao} = [1]."
				EndIf
			EndIf
			If CUP->CUP_DTDESL < CUP->CUP_DTADMI
				aAdd( aLogErro, { "CUP->CUP_DTDESL", "000987", "C9V", nRecno } ) // STR0987 - "Deve ser igual ou posterior à data de admissão/exercício do trabalhador."
			EndIf	 
		
			If !Empty(CUP->CUP_DTDESL) .AND. !Empty(CUP->CUP_DTINIA)  
				aAdd( aLogErro, { "CUP->CUP_DTDESL", "001131", "C9V", nRecno } ) // STR1131 - "Caso haja registro de desligamento, não deve haver registro de afastamento preenchido"
			EndIf
		
		EndIf
	EndIf
	//********************************************
	//eSocial/.../transfDom
	//********************************************		
	//cpfSubstituido
	If !Empty(CUP->CUP_CPFSUB) 
		If !CGC(CUP->CUP_CPFSUB,,.F.)
			aAdd(aLogErro,{"CUP_CPFSUB","000646", "C9V", nRecno}) // STR0646 - "O CPF é inválido."
		Else
			lErrCpfSubst := .F.			
			aAreaC9V:= C9V->( GetArea() )
			C9V->( DbSetOrder( 3 ) ) //C9V_FILIAL+C9V_CPF+C9V_ATIVO
			If C9V->( MsSeek( xFilial("C9V")+CUP->CUP_CPFSUB ) )
				CMD->( DbSetOrder( 5 ) ) //CMD_FILIAL+CMD_FUNC+CMD_ATIVO
				If CMD->( MsSeek( xFilial("CMD")+C9V->C9V_ID ) )
					//dtTransf
					if CUP->CUP_DTTRAN <> (CMD->CMD_DTDESL + 1)
						aAdd(aLogErro,{"CUP_DTTRAN","001064", "C9V", nRecno}) // STR1064 - "Deve ser o dia imediatamente seguinte à data de desligamento no CPF substituído."
					endif
				Else
					lErrCpfSubst := .T.
				EndIf
			Else
				lErrCpfSubst := .T.
			EndIf
			If lErrCpfSubst
				aAdd(aLogErro,{"CUP_CPFSUB","001063", "C9V", nRecno}) // STR1063 - "O CPF informado deve ter registro de desligamento do mesmo {cpfTrab}, com campo {cpfSubstituto} preenchido com o CPF do declarante."
			EndIf
			RestArea( aAreaC9V )
		EndIf
		//matricAnt
		//CUP_MATRAN
	EndIf
	//------------------------------------------------
EndIf

Return()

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
Static Function GerarEvtExc( oModel, nRecno, lRotExc  )

Local cProtocolo 	:= ""
Local cVersao    	:= ""
Local cEvento		:= ""

Local nI         	:= 0

Local aGrava     	:= {}
Local aGravaCUP  	:= {}
Local aGravaT2E  	:= {}
Local aGravaCRQ  	:= {}
Local aGravaT3L  	:= {}
Local aGravaT80  	:= {}
Local aGravaT90  	:= {}

Local oModelC9V  	:= Nil
Local oModelT2E  	:= Nil
Local oModelCUP  	:= Nil
Local oModelCRQ  	:= Nil
Local oModelT3L  	:= Nil
Local oModelT80  	:= Nil
Local oModelT90  	:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	//Posiciona o item
	("C9V")->( DBGoTo( nRecno ) )
					
	//Carrego a Estrutura dos Models a serem gravados
	oModelC9V := oModel:GetModel( "MODEL_C9V" )
	oModelCUP := oModel:GetModel( "MODEL_CUP" )
	oModelT2E := oModel:GetModel( "MODEL_T2E" )
	oModelCRQ := oModel:GetModel( "MODEL_CRQ" )
	oModelT3L := oModel:GetModel( "MODEL_T3L" )
	oModelT80 := oModel:GetModel( "MODEL_T80" )
	oModelT90 := oModel:GetModel( "MODEL_T90" )
		
	//Guardo as informações do registro corrente para rastro do registro
	cVerAnt  	:= oModelC9V:GetValue( "C9V_VERSAO" )
	cProtocolo	:= oModelC9V:GetValue( "C9V_PROTUL" )
	cEvento	:= oModelC9V:GetValue( "C9V_EVENTO" )
	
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
			aAdd(aGravaT3L,{oModelT3L:GetValue("T3L_CPF")})
		EndIf
	Next nI					
	//----------------------
	
	//******************************
	//InfoContrato/filiacaoSindical
	//******************************
	For nI := 1 to oModel:GetModel( "MODEL_T80" ):Length()
		oModel:GetModel( "MODEL_T80" ):GoLine(nI)
		If !oModel:GetModel( "MODEL_T80" ):IsDeleted()
			aAdd(aGravaT80,{oModelT80:GetValue("T80_CNPJSD")})
		EndIf
	Next nI		

	//************************************
	//Observações do contrato de trabalho
	//************************************
	For nI := 1 to oModel:GetModel( "MODEL_T90" ):Length()
		oModel:GetModel( "MODEL_T90" ):GoLine(nI)
		If !oModel:GetModel( "MODEL_T90" ):IsDeleted()
			aAdd(aGravaT90,{oModelT90:GetValue("T90_CODOBS"),;
							oModelT90:GetValue("T90_OBSERV")})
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
		oModel:LoadValue( "MODEL_T2E", "T2E_INCTRB", aGravaT2E[nI][8] )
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
	
	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, "MODEL_C9V", "C9V" )
	EndIf
		
	FwFormCommit( oModel )
	TAFAltStat( 'C9V',"6" )

End Transaction

Return ( .T. )
