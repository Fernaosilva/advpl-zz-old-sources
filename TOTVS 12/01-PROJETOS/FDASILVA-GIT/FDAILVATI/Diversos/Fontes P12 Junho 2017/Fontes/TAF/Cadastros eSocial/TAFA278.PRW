#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA278.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA278

Cadastro MVC de Cadastramento Admissão do Trabalhador - 2200

@author Felipe C. Seolin / Rodrigo Aguilar
@since 25/10/2013
@version 1.0 
/*/
//---------------------------------------------------------------------
Function TAFA278() 

cMensagem := "Essa rotina está inativa a partir de uma chamada de menu" + Chr(13) + Chr(10) // #"Dicionário Incompatível"
cMensagem += "Por favor atualize o menu do TAF e utilize a nova rotina do Cadastro do Trabalhador"

Aviso( "Rotina indisponível", cMensagem, { "Encerrar" }, 3 ) // #"Encerrar"

Return ( Nil )

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funçao generica MVC com as opcoes de menu

@Return aRotina - Array com as opções do Menu

@author Felipe C. Seolin / Rodrigo Aguilar
@since 25/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF278XMLVLD(1)"	, "1" } )
Aadd( aFuncao, { "" , "TAF278XMLVLD(2)"	, "2" } )
Aadd( aFuncao, { "" , "xCarrHisAlt" 	, "3" } )
Aadd( aFuncao, { "" , "ExcXmlLote" 		, "5" } )

//Indica se o menu tera todas as opções de cadastro ou apenas a visualização
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0002 Action 'xCarrVisul' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA278" , , aFuncao ) 
EndIf

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Felipe C. Seolin / Rodrigo Aguilar
@since 25/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruC9V := FwFormStruct( 1, "C9V" )
Local oStruC9Y := FwFormStruct( 1, "C9Y" )
Local oStruCUP := FwFormStruct( 1, "CUP" )
Local oStruCRQ := FwFormStruct( 1, "CRQ" )
Local oStruT3L := FwFormStruct( 1, "T3L" )
Local oModel   := MpFormModel():New( "TAFA278",,,{ |oModel| SaveModel( oModel ) } )
Local nOpc	   := 0 

Private lFirstOpe  := .T. 

//Indica se o Model devera ser validado quando realizada operações
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC9V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruC9Y:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCUP:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCRQ:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
	oStruT3L:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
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
oModel:GetModel( "MODEL_CRQ" ):SetUniqueLine( { "CRQ_CODDIA","CRQ_CODHOR" } )

//T3L - Identificação do trabalhador substituído
oModel:AddGrid ( "MODEL_T3L", "MODEL_CUP", oStruT3L )
oModel:GetModel( "MODEL_T3L" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T3L" ):SetUniqueLine( { "T3L_CPF","T3L_MATRIC" } )

oStruC9V:SetProperty( 'C9V_NIS',   MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_NOME',  MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_SEXO',  MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_RCCOR', MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_GRINST',MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_PRIEMP',MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_DTNASC',MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_CODPAI',MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_PAINAC',MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_PAIS',  MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_APOSEN',MODEL_FIELD_OBRIGAT , .F.  )

/*-----------------------------------------------------------------------------------
Abaixo realiza-se a amarração das tabelas, no caso deste cadastro a tabela 
CUP NÃO é filha da tabela C9V, porém por questões de normalização as informações
foram desmembradas em duas tabelas, o mesmo ocorre para as tabelas T3L e CRQ, que
pelo Layout são filhas da CUP mas no TAF ficam como filhas da tabela C9V.
-------------------------------------------------------------------------------------*/
oModel:SetRelation( "MODEL_C9Y",{ { "C9Y_FILIAL", "xFilial('C9Y')" }, { "C9Y_ID", "C9V_ID" }, { "C9Y_VERSAO", "C9V_VERSAO" }, { "C9Y_NOMEVE", "C9V_NOMEVE" } },C9Y->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_CUP",{ { "CUP_FILIAL", "xFilial('CUP')" }, { "CUP_ID", "C9V_ID" }, { "CUP_VERSAO", "C9V_VERSAO" }, { "CUP_NOMEVE", "C9V_NOMEVE" } },CUP->( IndexKey( 4 ) ) )
oModel:SetRelation( "MODEL_CRQ",{ { "CRQ_FILIAL", "xFilial('CRQ')" }, { "CRQ_ID", "C9V_ID" }, { "CRQ_VERSAO", "C9V_VERSAO" }, { "CRQ_NOMEVE", "C9V_NOMEVE" } },CRQ->( IndexKey( 3 ) ) )
oModel:SetRelation( "MODEL_T3L",{ { "T3L_FILIAL", "xFilial('T3L')" }, { "T3L_ID", "C9V_ID" }, { "T3L_VERSAO", "C9V_VERSAO" }, { "T3L_NOMEVE", "C9V_NOMEVE" } },T3L->( IndexKey( 3 ) ) )

//Define a chave única de gravação das informações
oModel:GetModel("MODEL_C9V"):SetPrimaryKey({ "C9V_CPF", "C9V_MATRIC", "C9V_NOMEVE" })

Return( oModel )

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Felipe C. Seolin / Rodrigo Aguilar
@since 25/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local cCmpFil   := ""
Local cGrpVinc  := ""
Local cGrpVinc1 := ""
Local cGrpCelet := ""
Local cGrpContr := ""

Local nI        := 0

Local aCmpGrp   := {}

Local oModel    := FWLoadModel( "TAFA278" )
Local oView     := FWFormView():New()

Local oStruC9Y  := FWFormStruct( 2, "C9Y" )
Local oStruCUP  := FWFormStruct( 2, "CUP" )
Local oStruCRQ  := FWFormStruct( 2, "CRQ" )
Local oStruT3L  := FWFormStruct( 2, "T3L" )

Local oStruC9Va, oStruC9Vb, oStruC9Vc, oStruC9Vd, oStruC9Ve, oStruC9Vf := Nil
Local oStruCUPa, oStruCUPb, oStruCUPc, oStruCUPd := Nil

Local lCmpEdit  := .F.

//Seto o Model que sera utilizado no processamento
oView:SetModel( oModel )

oStruCUP:RemoveField("CUP_NOMEVE")
oStruCRQ:RemoveField("CRQ_NOMEVE")
oStruT3L:RemoveField("T3L_NOMEVE")
oStruC9Y:RemoveField("C9Y_NOMEVE")

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador
-------------------------------------------------------------------------------------*/
cGrpTra1  := "C9V_ID|C9V_VERSAO|C9V_VERANT|C9V_PROTPN|C9V_EVENTO|C9V_ATIVO|C9V_CPF|C9V_NIS|C9V_NOME|C9V_NOMSOC|C9V_SEXO|C9V_RCCOR|C9V_ESTCIV|C9V_GRINST|C9V_DGRINS|C9V_PRIEMP|"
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

cGrpVinc2 := "CUP_TPREGT|CUP_TPREGP|CUP_RECEVT|"
cGrpVinc3 := "CUP_CNPJEA|CUP_MATANT|CUP_DTINVI|CUP_OBSVIN|"
//cGrpVinc4 := "CUP_CODASO|CUP_DCODAS|" Retirado a partir do layout 2.2 do eSocial

cGrpVinc1 += cGrpVinc2 + cGrpVinc3 //+ cGrpVinc4 
oStruCUPa := FwFormStruct( 2, "CUP",{|x| AllTrim( x ) + "|" $ cGrpVinc1 } ) //Campos do folder Informações de Vínculo

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador Celetista
-------------------------------------------------------------------------------------*/
cGrpCelet1 := "CUP_DTADMI|CUP_TPADMI|CUP_INDADM|CUP_TPREGJ|CUP_NATATV|CUP_DATAB|CUP_CNPJCP|"
cGrpCelet2 := "CUP_FGTSOP|CUP_DTFGTS|"
cGrpCelet3 := "CUP_MOTCON|CUP_TPINST|CUP_NRINST|CUP_JUSHIP|CUP_TPINCL|"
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

oStruC9Y:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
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
oStruC9Va:SetProperty( "C9V_PRIEMP", MVC_VIEW_CANCHANGE , .T. ) 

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
							Grupo de campos do Vínculo
-------------------------------------------------------------------------------------*/
oStruC9Vf:AddGroup("GRP_VINCULO_01",STR0029,"",1)//Dados do Vínculo 
oStruCUPa:AddGroup("GRP_VINCULO_01",""     ,"",1)//Dados do Vínculo 
oStruCUPa:AddGroup("GRP_VINCULO_02",STR0030,"",1)//Informações da Sucessão de vínculo trabalhista 
oStruCUPa:AddGroup("GRP_VINCULO_03",STR0031,"",1)//Informações sobre o ASO Admissional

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
/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador Celetista
-------------------------------------------------------------------------------------*/
oStruCUPb:AddGroup("GRP_CELETISTA_01",STR0050,"",1) //Informações de Trabalhador Celetista
oStruCUPb:AddGroup("GRP_CELETISTA_02",STR0040,"",1) //Informações do FGTS
oStruCUPb:AddGroup("GRP_CELETISTA_03",STR0041,"",1) //Dados sobre Trabalho Temporário
oStruCUPb:AddGroup("GRP_CELETISTA_04",STR0059,"",1) //"Identificação do Contratante de Aprendiz"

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
oStruCUPd:AddGroup("GRP_CONTRATO_03",STR0036,"",1) //Duração do Contrato de Trabalho
oStruCUPd:AddGroup("GRP_CONTRATO_04",STR0037,"",1) //Informações do local de Trabalho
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

oView:AddGrid( "VIEW_C9Y", oStruC9Y, "MODEL_C9Y" )
oView:AddIncrementField( "VIEW_C9Y", "C9Y_IDDEP" )

oView:AddGrid( "VIEW_CRQ", oStruCRQ, "MODEL_CRQ" )
oView:EnableTitleView("VIEW_CRQ",STR0049) //"Informações Diárias do Horário Contratual."

oView:AddGrid( "VIEW_T3L", oStruT3L, "MODEL_T3L" )
oView:EnableTitleView("VIEW_T3L",STR0043) //"Identificação do Trabalhador Substituído."

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox("PAINEL_PRINCIPAL",100)
oView:CreateFolder("FOLDER_PRINCIPAL","PAINEL_PRINCIPAL")

//////////////////////////////////////////////////////////////////////////////////

oView:AddSheet("FOLDER_PRINCIPAL","ABA01",STR0012) //Trabalhador

oView:AddSheet("FOLDER_PRINCIPAL","ABA02",STR0017) //Vínculo 	
	
oView:AddSheet("FOLDER_PRINCIPAL","ABA03",STR0042)//"Protocolo de Transmissão" 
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
oView:CreateHorizontalBox("C9Y" ,100,,,"TRABALHADOR","ABA04")

oView:AddSheet("TRABALHADOR","ABA05",STR0010) //Informações de Contato
oView:CreateHorizontalBox("C9Vd",100,,,"TRABALHADOR","ABA05")

//////////////////////////////////////////////////////////////////////////////////
	
oView:CreateHorizontalBox("PAINEL_VINCULO",100,,,"FOLDER_PRINCIPAL","ABA02")
oView:CreateFolder("VINCULO","PAINEL_VINCULO")
	
oView:AddSheet("VINCULO","ABA01",STR0018)//Informações do Vínculo 
oView:CreateHorizontalBox("C9Vf",15,,,"VINCULO","ABA01")
oView:CreateHorizontalBox("CUPa",85,,,"VINCULO","ABA01")
oView:AddSheet("VINCULO","ABA02",STR0019)//Trabalhador Celetista 			
oView:CreateHorizontalBox("CUPb",70,,,"VINCULO","ABA02")
oView:CreateHorizontalBox("T3L" ,30,,,"VINCULO","ABA02")

//////////////////////////////////////////////////////////////////////////////////

oView:AddSheet("VINCULO","ABA03",STR0045)//Trabalhador Estatutário
oView:CreateHorizontalBox("CUPc",35,,,"VINCULO","ABA03")

//////////////////////////////////////////////////////////////////////////////////

oView:AddSheet("VINCULO","ABA04",STR0044)//Contrato de Trabalho	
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
oView:SetOwnerView( "VIEW_C9Y", "C9Y" )
oView:SetOwnerView( "VIEW_CRQ", "CRQ" )
oView:SetOwnerView( "VIEW_T3L", "T3L" )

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

@Param oModel -> Modelo de dados

@Return .T.

@Author Felipe C. Seolin / Rodrigo Aguilar
@Since 25/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cChvRegAnt := ""
Local cID		   := ""

Local nOperation := oModel:GetOperation()

Local aGrava     := {}
Local aGravaCUP  := {}
Local aGravaC9Y  := {}
Local aGravaCRQ  := {}
Local aGravaT3L  := {}

//Carrego a Estrutura dos Models a serem gravados
Local oModelC9V := oModel:GetModel( "MODEL_C9V" )
Local oModelCUP := oModel:GetModel( "MODEL_CUP" )
Local oModelC9Y := oModel:GetModel( "MODEL_C9Y" )
Local oModelCRQ := oModel:GetModel( "MODEL_CRQ" )							
Local oModelT3L := oModel:GetModel( "MODEL_T3L" )	

Local lRetorno	:= .T.

Begin Transaction

	//Inclusao Manual do Evento
	If nOperation == MODEL_OPERATION_INSERT	
		dbSelectArea("C9V")
		dbSetOrder(11)
		If !msSeek(xFilial("C9V") + oModelC9V:GetValue("C9V_MATRIC"))
			oModel:LoadValue( "MODEL_C9V", "C9V_VERSAO", xFunGetVer() )
			oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2200" )
			FwFormCommit( oModel )
			
			//=======================================================================================================================
			//Desativo o objeto e carrego novemnte o modelo com as informações para que seja possivel inserir uma nova linha para o ||
			//registro ORIGI (Consolidado das informações do trabalhador)											                      ||
			//Obs. Esse registro irá conter as informações consolidadas dos dados do trabalhador e será atualizado automáticamente  ||
			//pelo JOB de transmissão dos eventos, após o retorno de aceite do fisco.														 || 
			//=======================================================================================================================	
			//Retirada regra de inclusão do Registro ORIGI (Paulo Santana 26/01/2017)
			/*TAF278Carr( oModel, oModelC9V, oModelCUP, oModelC9Y, oModelCRQ, oModelT3L, @aGrava, @aGravaCUP, @aGravaC9Y, @aGravaCRQ, @aGravaT3L )
			TAF278Comm( oModel, oModelC9V, oModelCUP, oModelC9Y, oModelCRQ, oModelT3L, aGrava, aGravaCUP, aGravaC9Y, aGravaCRQ, aGravaT3L, .T. )
			oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "ORIGI" )
			oModel:LoadValue( "MODEL_C9V", "C9V_DESEVE", "2" )
			FwFormCommit( oModel )*/
		Else
			oModel:SetErrorMessage(, , , , ,STR0058, , , )//"Número de Matricula Inválido! Não é Possível inserir a mesma matrícula para mais de um trabalhador."
			lRetorno:= .F.
		Endif
		
	//Alteração Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE 
		
		If cStaEvC9V == "4" 
		
			//Armazeno as informações correntes do cadastro( Depois da alteração do Usuário )
			TAF278Carr( oModel, oModelC9V, oModelCUP, oModelC9Y, oModelCRQ, oModelT3L, @aGrava, @aGravaCUP, @aGravaC9Y, @aGravaCRQ, @aGravaT3L )
				
			/*---------------------------------------------------------- 
			Seto o campo como Inativo e gravo a versao do novo registro
			no registro anterior                                       
			-----------------------------------------------------------*/                        
			FAltRegAnt( "C9V", "2" )
				
			//Carrego o modelo com as informações gravadas nos ARRAYs alimentados na função TAF278CARR 
			TAF278Comm( oModel, oModelC9V, oModelCUP, oModelC9Y, oModelCRQ, oModelT3L, aGrava, aGravaCUP, aGravaC9Y, aGravaCRQ, aGravaT3L )
			oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2200" )	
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
			//Altero o Status do registro do Evento S2200 e confirmo a alteração.
			TAFAltStat( 'C9V', " " )
			FwFormCommit( oModel )
			cId := C9V->C9V_ID				
			
			//Quando se tratar de um evento sem versão anterior devo alterar também o registro ORIGI
			//Retirado o tratamento para o registro ORIGI, pois o mesmo não será mais gerado. (Paulo Santana - 26/01/2017)
			/*If Empty( C9V->C9V_VERANT )
				//Quando o evento ainda não tiver sido transmi
				If C9V->( msSeek( xFilial( "C9V" ) + cId + "ORIGI" + "1" ) )
					nOper := MODEL_OPERATION_UPDATE
					TAF278Carr( oModel, oModelC9V, oModelCUP, oModelC9Y, oModelCRQ, oModelT3L, @aGrava, @aGravaCUP, @aGravaC9Y, @aGravaCRQ, @aGravaT3L )
					TAF278Comm( oModel, oModelC9V, oModelCUP, oModelC9Y, oModelCRQ, oModelT3L, aGrava, aGravaCUP, aGravaC9Y, aGravaCRQ, aGravaT3L, .T., ,nOper )
					oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "ORIGI" )
					oModel:LoadValue( "MODEL_C9V", "C9V_DESEVE", "2" )
					FwFormCommit( oModel )
					TAFAltStat( 'C9V', " " )  
				EndIf
			Endif*/	
		Endif	
		
	//Exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_DELETE	  
		cChvRegAnt := C9V->(C9V_ID + C9V_VERANT) + "S2200"              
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
/*/{Protheus.doc} TAF278Grv    

Funcao de gravacao para atender o registro S-2200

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
Function TAF278Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd := "|C9V_FILIAL|C9V_ID|C9V_VERSAO|C9V_NOMEVE|C9V_VERANT|C9V_PROTUL|C9V_PROTPN|C9V_EVENTO|C9V_STATUS|C9V_ATIVO|"

Local nI          := 0
Local nJ          := 0
Local nIndChv     := 10
Local nSeqErrGrv  := 0

Local lRet        := .F.
Local lTransmit	:= .F.

Local aIncons     := {}
Local aRulesCad   := {}
Local aRulesVinc  := {}
Local aChave      := {}
//Local aCmpsCM7    := {}
//Local aCmpsC9W    := {}

Local oModel      := Nil

Local cCabecTrab  := "/eSocial/evtAdmissao/trabalhador"
Local cCabecVinc  := "/eSocial/evtAdmissao/vinculo"

Local cC9YPath    := ""
Local cCRQPath    := ""
Local cT3LPath    := ""

Local cMatTrab    := ""
Local cCPF        := ""
Local cEnter      := Chr(13) + Chr(10)
Local cMensagem   := ""
Local cVerAnt     := "1"
Local cInconMsg   := ""
Local cFilC9V     := ""
Local aAreaC9V	 := {}
Local lAltPend    := .F.
Local cChvTrab    := C9V->C9V_ID + '1'
	
Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados    := {}
Private oDadosOrig:= {}

Default cLayout   := "2200"
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil


If !TafVldAmb("2")
	cMensagem := STR0056 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)
	
Else
	
	oDados := oXML
	cFilC9V     := FTafGetFil( cFilEv , @aIncons , "C9V" )
	
	If oDados:XPathHasNode( cCabecVinc + "/matricula"  )
		cMatTrab := oDados:XPathGetNodeValue( cCabecVinc + "/matricula" )
	EndIf
	
	If oDados:XPathHasNode( cCabecTrab + "/cpfTrab"  )
		cCPF	  := oDados:XPathGetNodeValue( cCabecTrab + "/cpfTrab" )
	EndIf
	
	//Chave do Registro
	aAdd( aChave, {"C", "C9V_CPF", cCPF, .T. } )
	aAdd( aChave, {"C", "C9V_MATRIC", cMatTrab, .T. } )
	aAdd( aChave, {"C", "C9V_NOMEVE", "S2200", .T. } )
	
	cChave	:= Padr( aChave[ 1, 3 ], Tamsx3( aChave[ 1, 2 ])[1] ) + Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1] ) + Padr( aChave[ 3, 3 ], Tamsx3( aChave[ 3, 2 ])[1] )
	
	//Verifica se o evento ja existe na base
	("C9V")->( DbSetOrder( nIndChv ) )
	If ("C9V")->( MsSeek( cFilC9V + cChave + '1' ) )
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
			aAreaC9V := C9V->(getArea())
			IF RetUltAtivo('C9V',cChvTrab,2)
				RestArea(aAreaC9V)
				If C9V->C9V_STATUS <> '4'
					Aadd( aIncons, "ERRO19")
					lAltPend := .T.
				Endif	
			EndIf
		Endif	
		
	EndIf
	
	Begin Transaction
		
		IF !lAltPend //Continua o processo de integração apenas se não houver nenhum evento de alteração pendente
			//Funcao para validar se a operacao desejada pode ser realizada
			If FTafVldOpe( "C9V", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA278", cCmpsNoUpd )      
				
				//Caso se trate de uma inclusao/retificação gravo o tipo do evento na tabela C9V
				oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2200" )
			
				//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
				aRulesCad := FRulCad( cCabecTrab, cLayout, "C9V", cCabecVinc, @cInconMsg, @nSeqErrGrv, lTransmit, oModel )
		
				//Carrego array com os campos De/Para de gravacao das informacoes ( Vínculo )
				aRulesVinc := FRulVinc( cCabecVinc, cLayout, "CUP", @cInconMsg, @nSeqErrGrv, lTransmit, oModel )	
																			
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
					cC9YPath := cCabecTrab + "/dependente[1]" 
					
					If nOpc == 4 .and. oDados:XPathHasNode( cC9YPath )
						For nJ := 1 to oModel:GetModel( "MODEL_C9Y" ):Length()
							oModel:GetModel( "MODEL_C9Y" ):GoLine(nJ)
							oModel:GetModel( "MODEL_C9Y" ):DeleteLine()
						Next nJ
					EndIf
	
					//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Dependentes )
					nJ := 1
					While oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ)+ "]" )
						If nOpc == 4 .or. nJ > 1
							oModel:GetModel( "MODEL_C9Y" ):lValid:= .T.
							oModel:GetModel( "MODEL_C9Y" ):AddLine()
						EndIf
	
						oModel:LoadValue( "MODEL_C9Y", "C9Y_IDDEP" , StrZero(nJ,6) )
	 					
	 					if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/tpDep")
		 					oModel:LoadValue( "MODEL_C9Y", "C9Y_TPDEP" , FGetIdInt( "tpDep", "", cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/tpDep",,,,@cInconMsg, @nSeqErrGrv))
	 					ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_C9Y", "C9Y_TPDEP" , C9Y->C9Y_TPDEP ) 					
	 					EndIf
		 				if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/nmDep")
		 					oModel:LoadValue( "MODEL_C9Y", "C9Y_NOMDEP", FTafGetVal( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/nmDep", "C", .F., @aIncons, .F. ) )
	 					ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_C9Y", "C9Y_NOMDEP" , C9Y->C9Y_NOMDEP ) 					
	 					EndIf
		 				if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/dtNascto")
		 					oModel:LoadValue( "MODEL_C9Y", "C9Y_DTNASC", FTafGetVal( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/dtNascto", "D", .F., @aIncons, .F. ) )
	 					ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_C9Y", "C9Y_DTNASC" , C9Y->C9Y_DTNASC ) 					
	 					EndIf
		 				if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/cpfDep")
		 					oModel:LoadValue( "MODEL_C9Y", "C9Y_CPFDEP", FTafGetVal( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/cpfDep", "C", .F., @aIncons, .F. ) )
	 					ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_C9Y", "C9Y_CPFDEP" , C9Y->C9Y_CPFDEP ) 					
	 					EndIf
		 				if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depIRRF")
		 					oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPIRF", FTafGetVal( xFunTrcSN( TAFExisTag( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depIRRF" ) ,2) , "C", .T., @aIncons, .F. ) )
	 					ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPIRF" , C9Y->C9Y_DEPIRF ) 					
	 					EndIf
		 				if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depSF")
		 					oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPSFA", FTafGetVal( xFunTrcSN( TAFExisTag( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depSF"   ) ,2) , "C", .T., @aIncons, .F. ) )
	 					ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPSFA" , C9Y->C9Y_DEPSFA ) 					
	 					EndIf
						if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depPlan")
		 					oModel:LoadValue( "MODEL_C9Y", "C9Y_DPPLPS", FTafGetVal( xFunTrcSN( TAFExisTag( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depPlan"  ) ,2) , "C", .T., @aIncons, .F. ) )
	 					ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_C9Y", "C9Y_DPPLPS" , C9Y->C9Y_DPPLPS ) 					
	 					EndIf
						if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/incTrab")
		 					oModel:LoadValue( "MODEL_C9Y", "C9Y_INCTRB", FTafGetVal( xFunTrcSN( TAFExisTag( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/incTrab"  ) ,2) , "C", .T., @aIncons, .F. ) )
	 					ElseIf lTransmit
	 							oModel:LoadValue( "MODEL_C9Y", "C9Y_INCTRB" , C9Y->C9Y_INCTRB ) 					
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
					
	 					if oDados:XPathHasNode(cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/dia")
	 						oModel:LoadValue( "MODEL_CRQ", "CRQ_CODDIA" , FTafGetVal( cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/dia", "C", .F., @aIncons, .F. ) )
	 					ElseIf lTransmit
	 						oModel:LoadValue( "MODEL_CRQ", "CRQ_CODDIA" , CRQ->CRQ_CODDIA ) 					
	 					EndIf
						if oDados:XPathHasNode(cCabecVinc + "/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/codHorContrat")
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
				
				//Busco a Data da Aso e o CPF do Funcionario para realizar a Integração
				//dDtAso  := FTafGetVal( cCabecVinc + "/infoASO/dtAsoAdm", "D", , {}, , ,  )
				//cCpf  := FTafGetVal( cCabecTrab + "/cpfTrab", , , {}, , ,  )
		 
				/* Retirado a partir do Layout 2.2
		 		//Verifica se as informações obrigatórias foram informadas
				If !Empty( cCpf ) .And. !Empty( dDtAso )
					oModel:DeActivate()
					oModel:= FWLoadModel( "TAFA278" )
					oModel:SetOperation( 4 )
					oModel:Activate()	
				
					//Busco pelo Trabalhador Admitido ( S-2200 ) no cadastro através do CPF
					("C9V")->( DbSetOrder( nIndChv ) ) // FILIAL + CPF + MATRIC + EVENTO + ATIVO
					If ("C9V")->( MsSeek( xFilial("C9V") + cChave + '1' ) )	
						//Armazeno as informações do cadastro de Médico para possível inclusão caso não exista
						aCmpsCM7 := {}		
						Aadd( aCmpsCM7, { "CM7_NRIOC", FTafGetVal( cCabecVinc + "/infoASO/nrCRM", "C", .F., aIncons, .F.) } )
						Aadd( aCmpsCM7, { "CM7_NRIUF", FGetIdInt( "uf", "", cCabecVinc + "/infoASO/ufCRM" ) } )
														
						//Busco o Id do médico com as informações enviadas													
						cId := FGetIdInt( "nrCRM", "", "/infoASO/nrCRM", , .F., aCmpsCM7 )
						
						//Gravo o ID da ASO										 							 
						oModel:LoadValue( "MODEL_CUP", "CUP_CODASO", FGetIdInt( "dtAsoAdm", "", C9V->C9V_ID, DToS( dDtAso ) , .F.,  aCmpsC9W ) )
				
					EndIf
					//Efetiva a operacao desejada
					FWFormCommit( oModel )
				EndIf
				*/
				
				/*Retirado tratamento para o registro ORIGI, pois o mesmo não será mais utilizado
				If (nOpc == 3 .OR. nOpc == 4) .And. nX == 1
					nOperation := MODEL_OPERATION_INSERT
					//Caso seja uma INCLUSÃO eu desativo o modelo e seto novamente a operação de inclusão para incluir o registro ORIGI
					If nOpc == 3 
						oModelC9V:= oModel:GetModel( "MODEL_C9V" )
						cVersao  := oModelC9V:GetValue( "C9V_VERSAO" )
						cId      := oModelC9V:GetValue( "C9V_ID" )
						oModel:DeActivate()
						oModel:= FWLoadModel( "TAFA278" )
						oModel:SetOperation( nOperation )
						oModel:Activate()
					Elseif nOpc == 4 .And. Empty(cVerAnt)
						If	("C9V")->( MsSeek( cFilC9V + Strtran(cChave,"S2200","ORIGI") + '1' ) )
							//Caso seja uma operação de alteração e NENHUM evento ainda foi transmitido
							If Empty(C9V->C9V_STATUS)
								nOperation := MODEL_OPERATION_UPDATE	
								oModel:DeActivate()
								oModel:= FWLoadModel( "TAFA278" )
								oModel:SetOperation( nOperation )
								oModel:Activate()
							Else
								nX+=2
							Endif
						Endif
					Endif
					nX ++
				Else
					nX+= 2 //Caso não seja inclusão ou uma alteração direta eu seto a variável nX para 3 para sair do laço sem incluir o registro ORIGINAL
				Endif*/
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
/*/{Protheus.doc} TAF278Xml

Funcao de geracao do XML para atender os registros S-2200.
Quando a rotina for chamada o registro deve estar posicionado.

@Param:
cAlias  - Alias da Tabela
nRecno  - Recno do Registro corrente
nOpc    - Operacao a ser realizada
lJob    - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2200

@author Felipe C. Seolin / Rodrigo Aguilar
@since 25/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF278Xml( cAlias, nRecno, nOpc, lJob )

Local cXml    		:= ""
Local cReg    		:= "Admissao"
Local cLayout		:= "2200"
Local cAliasDep		:= "C9Y"
Local cAliasHora	:= "CRQ"

Default lJob  		:= .F.

cXml += FGetCad( cLayout, "C9V", cAliasDep  )
dbSelectArea("CUP")
dbSetOrder(1)
IF msSeek(xFilial("CUP") + C9V->(C9V_ID +C9V_VERSAO))
	cXml += FGetVinc( cLayout, "CUP", cAliasHora )
Endif

//Estrutura do cabecalho
cXml := xTafCabXml( cXml, "C9V", cLayout, cReg )

//Executa gravacao do registro
If !lJob
	xTafGerXml( cXml, cLayout )
EndIf

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF278Vld

Validaçao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author Felipe C. Seolin / Rodrigo Aguilar
@since 01/11/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF278Vld( cAlias, nRecno, nOpc, lJob )

Local aLogErro   := {}
Local aDadosUtil := {}
Local cStatus    := ""
Local lValida    := C9V->C9V_STATUS $ ( " |1" )
Local cLayout    := "2200"

Default lJob := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C9V->( Recno() )

//Posiciono no vinculo referente ao trabalhador
CUP->(DBSetOrder(1))
CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )

If !lValida
	aAdd( aLogErro, { "C9V_ID", "000305", "C9V", nRecno } ) //Registros que já foram transmitidos ao Fisco, não podem ser validados.
Else

	//Validação das Regras de Cabeçalho
	FVldCab( @aLogErro, cLayout )
	
	//Posiciono no vinculo referente ao trabalhador
	CUP->(DBSetOrder(1))
	CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )
	
	IF !Empty(CUP->CUP_DTADMI)
		aDadosUtil := { "CUP_DTADMI", "CUP_DTEXER" , "CUP" }
		xVldRegra( "C9V", "REGRA_ADMISSAO_POSTERIOR_INICIO_ESOCIAL", @aLogErro, { aDadosUtil }, "C9V" )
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
/*/{Protheus.doc} GerarEvtExc
Funcao que 

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@Author Vitor Henrique Ferreira
@Since 04/12/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc  )

Local aGrava     := {}
Local aGravaCUP  := {}
Local aGravaC9Y  := {}
Local aGravaCRQ  := {}
Local aGravaT3L  := {}

//Carrego a Estrutura dos Models a serem gravados
Local oModelC9V := oModel:GetModel( "MODEL_C9V" )
Local oModelCUP := oModel:GetModel( "MODEL_CUP" )
Local oModelC9Y := oModel:GetModel( "MODEL_C9Y" )
Local oModelCRQ := oModel:GetModel( "MODEL_CRQ" )							
Local oModelT3L := oModel:GetModel( "MODEL_T3L" )

Begin Transaction

	//Posiciona o item
	("C9V")->( DBGoTo( nRecno ) )
					
	//Armazeno as informações correntes do cadastro( Depois da alteração do Usuário )
	TAF278Carr( oModel, oModelC9V, oModelCUP, oModelC9Y, oModelCRQ, oModelT3L, @aGrava, @aGravaCUP, @aGravaC9Y, @aGravaCRQ, @aGravaT3L )
	
	/*---------------------------------------------------------- 
	Seto o campo como Inativo e gravo a versao do novo registro
	no registro anterior                                       
	          
	ATENCAO -> A alteracao destes campos deve sempre estar     
	abaixo do Loop do For, pois devem substituir as informacoes
	que foram armazenadas no Loop acima 
	-----------------------------------------------------------*/
	FAltRegAnt( "C9V", "2" )
	
	//Carrego o modelo com as informações gravadas nos ARRAYs alimentados na função TAF278CARR 
	TAF278Comm( oModel, oModelC9V, oModelCUP, oModelC9Y, oModelCRQ, oModelT3L, aGrava, aGravaCUP, aGravaC9Y, aGravaCRQ, aGravaT3L, .T. )
	
	FwFormCommit( oModel )
	TAFAltStat( 'C9V',"6" )

End Transaction

Return ( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF278Carr
Função que armazena nos arrays as informações correntes do cadastro

@Param 

oModelC9V - Model da tabela C9V
oModelT3T - Model da tabela T3T
aGrava    - Array que armazena as informações da tabela C9V
aGravaT3T - Array que armazena as informações da tabela T3T

@Return .T.

@Author Rodrigo Aguilar
@Since 29/01/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF278Carr( oModel, oModelC9V, oModelCUP, oModelC9Y, oModelCRQ, oModelT3L, aGrava, aGravaCUP, aGravaC9Y, aGravaCRQ, aGravaT3L )
 
Local nI := 0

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
				
//***********
//Dependentes
//***********															
For nI := 1 to oModel:GetModel( "MODEL_C9Y" ):Length()
	oModel:GetModel( "MODEL_C9Y" ):GoLine(nI)
		If !oModel:GetModel( 'MODEL_C9Y' ):IsEmpty()
			If !oModel:GetModel( "MODEL_C9Y" ):IsDeleted()
				aAdd(aGravaC9Y,{oModelC9Y:GetValue("C9Y_IDDEP"),;
	                oModelC9Y:GetValue("C9Y_TPDEP"),;
	                oModelC9Y:GetValue("C9Y_NOMDEP"),;
	                oModelC9Y:GetValue("C9Y_DTNASC"),;
	                oModelC9Y:GetValue("C9Y_CPFDEP"),;
	                oModelC9Y:GetValue("C9Y_DEPIRF"),;
	                oModelC9Y:GetValue("C9Y_DEPSFA"),;
	                oModelC9Y:GetValue("C9Y_DPPLPS"),;
	                oModelC9Y:GetValue("C9Y_INCTRB")})
	                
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
/*/{Protheus.doc} TAF278Comm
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

@Author Rodrigo Aguilar
@Since 29/01/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF278Comm( oModel, oModelC9V, oModelCUP, oModelC9Y, oModelCRQ, oModelT3L, aGrava, aGravaCUP, aGravaC9Y, aGravaCRQ, aGravaT3L, lExclu )
Local cVersao    := ""
Local cVerAnt    := ""
Local cProtocolo := ""
Local cEvento    := ""
Local nI 		 := 0	

Default lExclu   := .F.

/*----------------------------------------------------------
Apos deixar o registro corrente como inativo eu seto a 
operação para o novo registro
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
For nI := 1 to Len( aGravaC9Y )
	If nI > 1
		oModel:GetModel( "MODEL_C9Y" ):AddLine()
	EndIf
	oModel:LoadValue( "MODEL_C9Y", "C9Y_IDDEP" , aGravaC9Y[nI][1] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_TPDEP" , aGravaC9Y[nI][2] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_NOMDEP", aGravaC9Y[nI][3] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_DTNASC", aGravaC9Y[nI][4] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_CPFDEP", aGravaC9Y[nI][5] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPIRF", aGravaC9Y[nI][6] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_DEPSFA", aGravaC9Y[nI][7] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_DPPLPS", aGravaC9Y[nI][8] )
	oModel:LoadValue( "MODEL_C9Y", "C9Y_INCTRB", aGravaC9Y[nI][9] )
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

cVersao := xFunGetVer()

cVerAnt    := C9V->C9V_VERSAO
cProtocolo := C9V->C9V_PROTUL
cEvento    := C9V->C9V_EVENTO

oModel:LoadValue( "MODEL_C9V", "C9V_VERSAO", cVersao )
oModel:LoadValue( "MODEL_C9V", "C9V_VERANT", cVerAnt )
oModel:LoadValue( "MODEL_C9V", "C9V_PROTPN", cProtocolo )
oModel:LoadValue( "MODEL_C9V", "C9V_PROTUL", "" )
oModel:LoadValue( "MODEL_C9V", "C9V_STATUS", "" )

IF lExclu
	oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "E" )
	oModel:LoadValue( "MODEL_C9V", "C9V_ATIVO", "1" )
Else
	If cEvento == "I"
		oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "A" )
	EndIf
Endif

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} VldCPFDep()                                                                                                              
Funçaõ de validação do CPF dos dependentes 

@author DANIEL MANIGLIA AMANCIO DA SILVA
@since 15/05/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function VldCPFDep()




Return 
