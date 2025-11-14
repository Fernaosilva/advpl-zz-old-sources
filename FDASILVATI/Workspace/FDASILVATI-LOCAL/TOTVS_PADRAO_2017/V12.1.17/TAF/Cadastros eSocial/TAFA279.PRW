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

cMensagem := "Essa rotina está inativa a partir de uma chamada de menu" + Chr(13) + Chr(10) // #"Dicionário Incompatível"
cMensagem += "Por favor atualize o menu do TAF e utilize a nova rotina do Cadastro do Trabalhador"

Aviso( "Rotina indisponível", cMensagem, { "Encerrar" }, 3 ) // #"Encerrar"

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

Return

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

Local bValid 	as codeblock
Local cValid 	as character
Local oStruC9V := FwFormStruct( 1, "C9V" )
Local oStruT2F := FwFormStruct( 1, "T2F" )
Local oStruCUU := FwFormStruct( 1, "CUU" )
Local oModel   := MpFormModel():New( "TAFA279",,,{ |oModel| SaveModel( oModel ) } )

//Indica se o Model devera ser validado quando realizada operações
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC9V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT2F:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCUU:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

//Alteração da validação dos campos da chave quando se tratar do S2300
cValid := 'xFunVldPJF(,1,.F.) .And. XFUNVld(17)' 
bValid := FWBuildFeature( STRUCT_FEATURE_VALID, cValid )
oStruC9V:SetProperty( 'C9V_CPF', MODEL_FIELD_VALID, bValid)

cValid := 'xFunVldCmp("C87",,,,2,.F.) .And. XFUNVld(17)'
bValid := FWBuildFeature( STRUCT_FEATURE_VALID, cValid )
oStruC9V:SetProperty( 'C9V_CATCI', MODEL_FIELD_VALID, bValid)

cValid := 'XFUNVld(17)'
bValid := FWBuildFeature( STRUCT_FEATURE_VALID, cValid )
oStruC9V:SetProperty( 'C9V_DTINIV', MODEL_FIELD_VALID, bValid)

//C9V - Informacoes genericas do trabalhador
oModel:AddFields( "MODEL_C9V", /*cOwner*/, oStruC9V )
oStruC9V:SetProperty( 'C9V_NIS'		, MODEL_FIELD_OBRIGAT , .F.  )
oStruC9V:SetProperty( 'C9V_NOME'	, MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_SEXO'	, MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_RCCOR'	, MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_GRINST'	, MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_DTNASC'	, MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_CODPAI'	, MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_PAINAC'	, MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_PAIS'	, MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_MATRIC'	, MODEL_FIELD_OBRIGAT , .F.  )
oStruC9V:SetProperty( 'C9V_APOSEN'	, MODEL_FIELD_OBRIGAT , .F.  )
oStruC9V:SetProperty( 'C9V_CATCI'	, MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_DTINIV'	, MODEL_FIELD_OBRIGAT , .T.  )
oStruC9V:SetProperty( 'C9V_CADINI'	, MODEL_FIELD_OBRIGAT , .T.  )
oStruCUU:SetProperty( 'CUU_DTINAV'	, MODEL_FIELD_OBRIGAT , .F.  )
oStruCUU:SetProperty( 'CUU_DTERAV'	, MODEL_FIELD_OBRIGAT , .F.  ) 

//CUU - Informacoes Trabalhador Sem Vinculo
oModel:AddFields( "MODEL_CUU", "MODEL_C9V", oStruCUU )

//T2F - Cadastro de Dependentes
oModel:AddGrid( "MODEL_T2F", "MODEL_C9V", oStruT2F )
oModel:GetModel( "MODEL_T2F" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T2F" ):SetUniqueLine( { "T2F_IDDEP" } )

//=====================================================================
//Abaixo realiza-se a amarracao das tabelas, no caso deste cadastro		||
//a tabela CUU nao eh filha da tabela C9V, porem por questoes de	  	||
//normalizacao as informacoes foram desmembradas em duas tabelas.		||
//====================================================================*/

oModel:SetRelation( "MODEL_T2F", { { "T2F_FILIAL", "xFilial('T2F')" }, { "T2F_ID", "C9V_ID" }, { "T2F_VERSAO", "C9V_VERSAO" }, { "T2F_NOMEVE", "C9V_NOMEVE" } },T2F->( IndexKey( 2 ) ) )
oModel:SetRelation( "MODEL_CUU", { { "CUU_FILIAL", "xFilial('CUU')" }, { "CUU_ID", "C9V_ID" }, { "CUU_VERSAO", "C9V_VERSAO" }, { "CUU_NOMEVE", "C9V_NOMEVE" } },CUU->( IndexKey( 1 ) ) )

//Define a chave única de gravação das informações
oModel:GetModel( "MODEL_C9V" ):SetPrimaryKey( { "C9V_CPF", "C9V_NOMEVE" } )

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
Local oStruC9Vd := Nil
Local oStruC9Ve := Nil

Local oStruT2F  := FWFormStruct( 2, "T2F" )
Local oStruCUUa := Nil
Local oStruCUUb := Nil
Local oStruCUUc := Nil
Local lCmpEdit  := .F.

Local cCmpFil    := ""

Local cGrpTra1   := ""
Local cGrpTra2   := ""
Local cGrpTra3   := ""
Local cGrpTra4   := ""
Local cGrpTra5   := ""
Local cGrpTra6   := ""
Local cGrpTra7   := ""
Local cGrpTra8   := ""
Local cGrpTra9   := ""
Local cGrpTra10	 := ""

Local cCmpTSV1   := ""
Local cCmpTSV2   := ""
Local cCmpTSV3   := ""
Local cCmpTSV4   := ""
Local cCmpTSV5   := ""
Local cCmpTSV6   := ""
Local cCmpTSV7   := ""
Local cCmpTSV8   := ""
Local cCmpTSV9   := ""
Local cCmpTSV10  := ""
Local cCmpTSV11  := ""
Local cCmpTSV12  := ""

Local nI        := 0

Local aCmpGrp   := {}

oView:SetModel( oModel )

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador
-------------------------------------------------------------------------------------*/

cGrpTra1  := "C9V_ID|C9V_VERSAO|C9V_VERANT|C9V_PROTPN|C9V_EVENTO|C9V_ATIVO|C9V_CPF|C9V_NIS|C9V_NOME|C9V_SEXO|C9V_RCCOR|C9V_ESTCIV|C9V_GRINST|C9V_DGRINS|C9V_NOMSOC|"
cGrpTra2  := "C9V_DTNASC|C9V_CODMUN|C9V_DCODMU|C9V_CODUF|C9V_DCODUF|C9V_CODPAI|C9V_DCODPA|C9V_PAINAC|C9V_DPAINA|C9V_NOMMAE|C9V_NOMPAI|"
cGrpTra3  := "C9V_NRCTPS|C9V_SERCTP|C9V_UFCTPS|C9V_DUFCTP|"
cGrpTra4  := "C9V_NRRIC|C9V_OREMRI|C9V_DTEXRI|"
cGrpTra5  := "C9V_NRRG|C9V_OREMRG|C9V_DTEMRG|"
cGrpTra6  := "C9V_NRRNE|C9V_OREMRN|C9V_DTEMRN|"
cGrpTra7  := "C9V_NUMOC|C9V_OREMOC|C9V_DTEXOC|C9V_DTVLOC|"
cGrpTra8  := "C9V_NRCNH|C9V_DTEXCN|C9V_UFCNH|C9V_DUFCN|C9V_DTVLCN|C9V_DTPCNH|C9V_CATCNH|"
cGrpTra9  := "C9V_PAIS|C9V_DPAIS|C9V_UF|C9V_DUF|C9V_MUN|C9V_DMUN|C9V_NOMCID|C9V_TPLOGR|C9V_DTPLOG|C9V_LOGRAD|C9V_NRLOG|C9V_COMLOG|C9V_BAIRRO|C9V_CEP|C9V_CATCI|C9V_DCATCI|C9V_DTINIV|"
cGrpTra10 := "C9V_CATCI|C9V_DCATCI|C9V_DTINIV|C9V_CADINI|"

cCmpFil   := cGrpTra1 + cGrpTra2 + cGrpTra3 + cGrpTra4 + cGrpTra5 + cGrpTra6 + cGrpTra7 + cGrpTra8 + cGrpTra9 + cGrpTra10 
oStruC9Va := FwFormStruct( 2, "C9V",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes do Trabalhador

cCmpFil   := "C9V_DTCHEG|C9V_CCTRAE|C9V_DCONTE|C9V_CASBRA|C9V_FILBRA|"
oStruC9Vb := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes de Trabalhador Estrangeiro

cCmpFil   := "C9V_DEFINT|C9V_DEFFIS|C9V_DEFMOT|C9V_DEFVIS|C9V_DEFAUD|C9V_REABIL|C9V_DEFMEN|C9V_OBSDEF|"
oStruC9Vc := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes de Deficiencias

cCmpFil   := "C9V_DDDFPR|C9V_FONPRC|C9V_DDDFAL|C9V_FONALT|C9V_EMAILP|C9V_EMAILA|"
oStruC9Vd := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informações de Contato

cCmpFil   := "C9V_PROTUL|"
oStruC9Ve := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Protocolo de Transmissão


/*-----------------------------------------------------------------------------------
					Grupo de campos das Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
If !TAFColumnPos( "C9V_CATCI" )
	cCmpTSV1 := "CUU_DTINCI||CUU_CATAV|CUU_DCATAV|CUU_NATATV|"	
Else
	cCmpTSV1 := "CUU_NATATV|"	
EndIf 
cCmpTSV2 := "CUU_CARCI|CUU_DCARCI|CUU_FUNCI|CUU_DFUNCI|"
cCmpTSV3 := "CUU_VLSLCI|CUU_UNSLCI|CUU_DSVRCI|"
cCmpTSV4 := "CUU_OPFGCI|CUU_DTFGCI|"
cCmpTSV5 := "CUU_CATDS|CUU_DCATDS|CUU_CNPJDS|CUU_DTADDS|CUU_MATODS|"
cCmpTSV6 := "CUU_CATSP|CUU_DCATSP|CUU_CNPJTC|CUU_MATRCE|CUU_DTADTC|CUU_TPREGT|CUU_TPREGP|CUU_ONUSCE|" 

cCmpTSV7 := "CUU_NATEES|CUU_NIVEES|CUU_AREAES|CUU_NRAPES|CUU_VLBLES|CUU_DTTEES|"
cCmpTSV8 := "CUU_CNPEES|CUU_NOMEES|CUU_LOGEES|CUU_NLGEES|CUU_BAREES|CUU_CEPES|CUU_UFES|CUU_DUFES|CUU_MUNES|CUU_DMUNES|"
cCmpTSV9 := "CUU_CNPAES|CUU_NOMAES|CUU_LOGAES|CUU_NLGAES|CUU_BARAES|CUU_CEPAES|CUU_UFAES|CUU_DUFAES|CUU_MUNAES|CUU_DMUNAE|"
cCmpTSV10:= "CUU_CPFCES|CUU_NOMCES|"

cCmpTSV11:= "CUU_DTINIA|CUU_MOTVAF|CUU_DMOTVA|"
cCmpTSV12:= "CUU_DTTERM|"

cCmpFil   := cCmpTSV1 + cCmpTSV11 + cCmpTSV12
oStruCUUa := FwFormStruct( 2, "CUU", { |x| AllTrim( x ) + "|" $ cCmpFil } ) // Informacoes Trabalhador Sem Vinculo

cCmpFil   := cCmpTSV2 + cCmpTSV3 + cCmpTSV4 + cCmpTSV5 + cCmpTSV6 
oStruCUUb := FwFormStruct( 2, "CUU", { |x| AllTrim( x ) + "|" $ cCmpFil } ) // Informações Complementares

cCmpFil   := cCmpTSV7 + cCmpTSV8 + cCmpTSV9 + cCmpTSV10
oStruCUUc := FwFormStruct( 2, "CUU", { |x| AllTrim( x ) + "|" $ cCmpFil } ) // Informações do Estagiario

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
oStruC9Va:AddGroup( "GRP_TRABALHADOR_01", STR0006, "", 1 ) //Dados do Trabalhador
oStruC9Va:AddGroup( "GRP_TRABALHADOR_02", STR0007, "", 1 ) //Informações de Nascimento
oStruC9Va:AddGroup( "GRP_TRABALHADOR_03", STR0008, "", 1 ) //Informações da Carteira de Trabalho
oStruC9Va:AddGroup( "GRP_TRABALHADOR_04", STR0037, "", 1 ) //Informações do Registro de Identificação Civil
oStruC9Va:AddGroup( "GRP_TRABALHADOR_05", STR0038, "", 1 ) //Informações do Registro Geral (RG)
oStruC9Va:AddGroup( "GRP_TRABALHADOR_06", STR0039, "", 1 ) //Informações do Registro Nacional de Estrangeiro
oStruC9Va:AddGroup( "GRP_TRABALHADOR_07", STR0040, "", 1 ) //Informações do número de registro em Órgão de Classe (OC)
oStruC9Va:AddGroup( "GRP_TRABALHADOR_08", STR0041, "", 1 ) //Informações da Carteira Nacional de Habilitação (CNH)
oStruC9Va:AddGroup( "GRP_TRABALHADOR_09", STR0009, "", 1 ) //Endereço
oStruC9Va:AddGroup( "GRP_TRABALHADOR_10", STR0012, "", 1 ) //Trabalhador Sem Vínculo - Início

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

//Campos GRP_TRABALHADOR_10 - Trabalhador Sem Vínculo - Início
oStruC9Va:SetProperty( 'C9V_CADINI' , MVC_VIEW_ORDEM, '01')
oStruC9Va:SetProperty( 'C9V_CATCI' 	, MVC_VIEW_ORDEM, '02')
oStruC9Va:SetProperty( 'C9V_DCATCI'	, MVC_VIEW_ORDEM, '03')
oStruC9Va:SetProperty( 'C9V_DTINIV'	, MVC_VIEW_ORDEM, '04')

/*====================================================================================
                            Validação dos Campos editáveis:
Em caso de retificação eu permito editar, apenas os campos que NÃO estão nos eventos 
de alteração (S2205 ou S2206)
======================================================================================*/
if Type( "INCLUI" ) <> "U"
	lCmpEdit := IIF(INCLUI .OR. (ALTERA .AND. C9V->C9V_STATUS <> '4'),.T.,.F.)
endif

//oStruCUUa:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
//oStruCUUb:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)
//oStruCUUc:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)

oStruCUUa:SetProperty( "CUU_DMOTVA" , MVC_VIEW_CANCHANGE, .F.)

oStruCUUb:SetProperty( "CUU_DCARCI" , MVC_VIEW_CANCHANGE, .F.)
oStruCUUb:SetProperty( "CUU_DFUNCI" , MVC_VIEW_CANCHANGE, .F.)
oStruCUUb:SetProperty( "CUU_DCATDS" , MVC_VIEW_CANCHANGE, .F.)
oStruCUUb:SetProperty( "CUU_DCATSP" , MVC_VIEW_CANCHANGE, .F.)

oStruCUUc:SetProperty( "CUU_DUFES" 	, MVC_VIEW_CANCHANGE, .F.)
oStruCUUc:SetProperty( "CUU_DMUNES" , MVC_VIEW_CANCHANGE, .F.)
oStruCUUc:SetProperty( "CUU_DUFAES" , MVC_VIEW_CANCHANGE, .F.)
oStruCUUc:SetProperty( "CUU_DMUNAE" , MVC_VIEW_CANCHANGE, .F.)

oStruT2F:SetProperty("*", MVC_VIEW_CANCHANGE, lCmpEdit)

//Tratamento feito para que durante a retificação do evento, seja possível editar apenas os campos que não existirem nos eventos de alteração.
oStruCUUb:SetProperty( "CUU_OPFGCI", MVC_VIEW_CANCHANGE , .T. ) 
oStruCUUb:SetProperty( "CUU_DTFGCI", MVC_VIEW_CANCHANGE , .T. )
oStruCUUb:SetProperty( "CUU_CATDS" , MVC_VIEW_CANCHANGE , .T. ) 
oStruCUUb:SetProperty( "CUU_CNPJTC", MVC_VIEW_CANCHANGE , .T. )
oStruCUUb:SetProperty( "CUU_MATRCE", MVC_VIEW_CANCHANGE , .T. )
oStruCUUb:SetProperty( "CUU_DTADTC", MVC_VIEW_CANCHANGE , .T. )
oStruCUUb:SetProperty( "CUU_ONUSCE", MVC_VIEW_CANCHANGE , .T. ) 

/*-----------------------------------------------------------------------------------
				Grupo de campos do Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/

oStruCUUa:AddGroup( "GRP_TSV_01", STR0012, "", 1 ) //"Trabalhador Sem Vínculo - Início"
oStruCUUa:AddGroup( "GRP_TSV_11", STR0047, "", 1 ) //"Afastamento"
oStruCUUa:AddGroup( "GRP_TSV_12", STR0048, "", 1 ) //"Término"
oStruCUUb:AddGroup( "GRP_TSV_02", STR0013, "", 1 ) //"Cargo e Função do trabalhador"
oStruCUUb:AddGroup( "GRP_TSV_03", STR0014, "", 1 ) //"Remuneracao"
oStruCUUb:AddGroup( "GRP_TSV_04", STR0015, "", 1 ) //"FGTS"
oStruCUUb:AddGroup( "GRP_TSV_05", STR0016, "", 1 ) //"Empresa de Origem do Dirigente Sindical"
oStruCUUb:AddGroup( "GRP_TSV_06", STR0031, "", 1 ) //"Informações Relativas ao Trabalhador Cedido"
oStruCUUc:AddGroup( "GRP_TSV_07", STR0032, "", 1 ) //"Informação do Estagiário"
oStruCUUc:AddGroup( "GRP_TSV_08", STR0033, "", 1 ) //"Instituição de Ensino"
oStruCUUc:AddGroup( "GRP_TSV_09", STR0034, "", 1 ) //"Agente de Integração"
oStruCUUc:AddGroup( "GRP_TSV_10", STR0035, "", 1 ) //"Supervisor do Estágio"

aCmpGrp := StrToKArr( cCmpTSV1, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUa:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_01" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV2, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUb:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_02" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV3, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUb:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_03" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV4, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUb:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_04" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV5, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUb:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_05" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV6, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUb:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_06" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV7, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUc:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_07" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV8, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUc:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_08" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV9, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUc:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_09" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV10, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUc:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_10" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV11, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUa:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_11" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV12, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUa:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_12" )
Next nI

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruC9Ve,"C9V")
EndIf

/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_C9Va", oStruC9Va, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vb", oStruC9Vb, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vc", oStruC9Vc, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vd", oStruC9Vd, "MODEL_C9V" )
oView:AddField( "VIEW_C9Ve", oStruC9Ve, "MODEL_C9V" )

If FindFunction("TafNmFolder")
	oView:EnableTitleView( 'VIEW_C9Ve', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"  
EndIf 

oView:AddField( "VIEW_CUUa", oStruCUUa, "MODEL_CUU" )
oView:AddField( "VIEW_CUUb", oStruCUUb, "MODEL_CUU" )
oView:AddField( "VIEW_CUUc", oStruCUUc, "MODEL_CUU" )

oView:AddGrid( "VIEW_T2F", oStruT2F, "MODEL_T2F" )
oView:AddIncrementField( "VIEW_T2F", "T2F_IDDEP" )

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox("PAINEL_PRINCIPAL",100)
oView:CreateFolder("FOLDER_PRINCIPAL","PAINEL_PRINCIPAL")

//////////////////////////////////////////////////////////////////////////////////

oView:AddSheet("FOLDER_PRINCIPAL","ABA01",STR0017) //Trabalhador

oView:AddSheet( "FOLDER_PRINCIPAL", "ABA02", STR0022 )//"Sem Vínculo"
	
If FindFunction("TafNmFolder")
	oView:AddSheet( 'FOLDER_PRINCIPAL',"ABA03", TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet("FOLDER_PRINCIPAL","ABA03",STR0043)//"Protocolo de Transmissão" 
EndIf 

oView:CreateHorizontalBox("C9Ve",100,,,"FOLDER_PRINCIPAL","ABA03")

//////////////////////////////////////////////////////////////////////////////////

oView:CreateHorizontalBox("PAINEL_TRABALHADOR",100,,,"FOLDER_PRINCIPAL","ABA01")
oView:CreateFolder("TRABALHADOR","PAINEL_TRABALHADOR")

oView:AddSheet("TRABALHADOR","ABA01",STR0018) //Informações do Trabalhador
oView:CreateHorizontalBox("C9Va",100,,,"TRABALHADOR","ABA01")

oView:AddSheet("TRABALHADOR","ABA02",STR0019) //Trabalhador Estrangeiro
oView:CreateHorizontalBox("C9Vb",100,,,"TRABALHADOR","ABA02")

oView:AddSheet("TRABALHADOR","ABA03",STR0020) //Deficiência
oView:CreateHorizontalBox("C9Vc",100,,,"TRABALHADOR","ABA03")

oView:AddSheet("TRABALHADOR","ABA04",STR0021) //Dependentes
oView:CreateHorizontalBox("T2F" ,100,,,"TRABALHADOR","ABA04")

oView:AddSheet("TRABALHADOR","ABA05",STR0010) //Contato
oView:CreateHorizontalBox("C9Vd",100,,,"TRABALHADOR","ABA05")

//////////////////////////////////////////////////////////////////////////////////
	
oView:CreateHorizontalBox( "PAINEL_VINCULO", 100, , , "FOLDER_PRINCIPAL", "ABA02" )
oView:CreateFolder( "VINCULO", "PAINEL_VINCULO" )
	
oView:AddSheet( "VINCULO", "ABA01", STR0023 ) //"Informações do Trabalhador Sem Vínculo"
oView:CreateHorizontalBox( "CUUa", 100, , , "VINCULO", "ABA01" )

oView:AddSheet( "VINCULO", "ABA02", STR0036 ) //"Informações Complementares"
oView:CreateHorizontalBox( "CUUb", 100, , , "VINCULO", "ABA02" )

//////////////////////////////////////////////////////////////////////////////////

oView:AddSheet( "VINCULO", "ABA03", STR0032 ) //"Informação do Estagiário"
oView:CreateHorizontalBox( "CUUc", 100, , , "VINCULO", "ABA03" )

/*-----------------------------------------------------------------------------------
						Amarracao para exibicao das informacoes
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_C9Va", "C9Va" )
oView:SetOwnerView( "VIEW_C9Vb", "C9Vb" )
oView:SetOwnerView( "VIEW_C9Vc", "C9Vc" )
oView:SetOwnerView( "VIEW_C9Vd", "C9Vd" )
oView:SetOwnerView( "VIEW_C9Ve", "C9Ve" )

oView:SetOwnerView( "VIEW_CUUa", "CUUa" )
oView:SetOwnerView( "VIEW_CUUb", "CUUb" )
oView:SetOwnerView( "VIEW_CUUc", "CUUc" )
oView:SetOwnerView( "VIEW_T2F", "T2F" )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr( @oStruC9Va, "C9V" )
	xFunRmFStr( @oStruT2F, "T2F" )
EndIf
oStruT2F:RemoveField("T2F_NOMEVE")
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

Local cChvRegAnt := ""
Local cID		   := ""

Local nOperation := oModel:GetOperation()

Local aGrava     := {}
Local aGravaT2F  := {}
Local aGravaCUU  := {}

//Carrego a Estrutura dos Models a serem gravados
Local oModelC9V := oModel:GetModel( "MODEL_C9V" )
Local oModelT2F := oModel:GetModel( "MODEL_T2F" )
Local oModelCUU := oModel:GetModel( "MODEL_CUU" )

Local lRetorno  := .T.
//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	//Inclusao Manual do Evento
	If nOperation == MODEL_OPERATION_INSERT
	
		oModel:LoadValue( "MODEL_C9V", "C9V_VERSAO", xFunGetVer() )
		oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2300" )
				
		//Gravo alteração para o Extemporâneo
		If lGoExtemp
			TafGrvExt( oModel, "MODEL_C9V", "C9V" )	
		EndIf
		
		FwFormCommit( oModel )
		
	//Alteracao Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE 
		
		//Verifica se o evento ja foi trasmitido ao RET
		If cStaEvC9V == "4" 
					
			//Armazeno as informações correntes do cadastro( Depois da alteração do Usuário )
			TAF279Carr( oModel, oModelC9V, oModelT2F, oModelCUU, @aGrava, @aGravaT2F, @aGravaCUU )
				
			//Carrego o modelo com as informações gravadas nos ARRAYs alimentados na função TAF279CARR 
			TAF279Comm( oModel, oModelC9V, oModelT2F, oModelCUU, aGrava, aGravaT2F, aGravaCUU, .F. )
			oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2300" )
					
			/*---------------------------------------------------------- 
			Seto o campo como Inativo e gravo a versao do novo registro
			no registro anterior                                       
			-----------------------------------------------------------*/                        
			FAltRegAnt( "C9V", "2" )
			
			//Gravo alteração para o Extemporâneo
			If lGoExtemp
				TafGrvExt( oModel, "MODEL_C9V", "C9V" )	
			EndIf
	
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
			//Gravo alteração para o Extemporâneo
			If lGoExtemp
				TafGrvExt( oModel, "MODEL_C9V", "C9V" )	
			EndIf
			
			FwFormCommit( oModel )
			TAFAltStat( 'C9V', " " ) 
			cId := C9V->C9V_ID
		EndIf
		
	//Exclusão Manual do Evento		
	ElseIf nOperation == MODEL_OPERATION_DELETE
		cChvRegAnt := C9V->(C9V_ID + C9V_VERANT)+ "S2300"              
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
/*/{Protheus.doc} FRulTSVin
Regras para gravacao das informacoes do registro S-2300 do E-Social

@Param
cCabec - Cabecalho de busca das informacoes no Xml

@Return
aRull - Regras para integracao de informacoes do trabalhador sem vinculo

@author Felipe C. Seolin
@since 25/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function FRulTSVin( cCabecVinc, cLayout, cAlias, cInconMsg, nSeqErrGrv, lTransmit, oModel, cCodEvent, cOwner )

Local aRull  := {}
Local cCpf   := ""

Default cCabecVinc	:= ""
Default cLayout		:= ""
Default cAlias		:= "CUU"
Default cInconMsg		:= ""
Default nSeqErrGrv	:= 0
Default lTransmit		:= .F.
Default oModel		:= Nil 
Default cCodEvent		:= ""
Default cOwner		:= ""

//*******
//eSocial/evtTSVInicio/infoTSVInicio
//*******
If cLayout == "2306"

	if TafXNode( oDados , cCodEvent, cOwner, ("/eSocial/evtTSVAltContr/ideTrabSemVinculo/cpfTrab"))
		cCpf:= oDados:XPathGetNodeValue( "/eSocial/evtTSVAltContr/ideTrabSemVinculo/cpfTrab" )
		aAdd( aRull, { cAlias + "_NOME" , Posicione("C9V",3, xFilial("C9V") + cCpf + "1" ,"C9V_NOME"), "C", .T. } )
	Endif
	
	if TafXNode( oDados , cCodEvent, cOwner, ("/eSocial/evtTSVAltContr/ideTrabSemVinculo/codCateg"))
		aAdd( aRull, { cAlias + "_CATAV" , FGetIdInt( "codCateg" , "", "/eSocial/evtTSVAltContr/ideTrabSemVinculo/codCateg",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } )
	Endif
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/natAtividade" ))
	aAdd( aRull, { cAlias + "_NATATV", cCabecVinc + "/natAtividade"                   , "C", .F. } )
EndIf

If TAFColumnPos( "CUU_MOTVAF" ) .And. TAFColumnPos( "CUU_DTINIA" ) .And. TAFColumnPos( "CUU_DTTERM" ) .And. cLayout == "2300"

	if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/afastamento/dtIniAfast"))
		aAdd( aRull, { cAlias + "_DTINIA", cCabecVinc + "/afastamento/dtIniAfast", "D", .F. } )
	EndIf

	if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/afastamento/codMotAfast" ))			
		aAdd( aRull, { cAlias + "_MOTVAF", FGetIdInt( "codMotAfast", "", cCabecVinc + "/afastamento/codMotAfast",,,,@cInconMsg, @nSeqErrGrv  ) , "C", .T. } )
	EndIf

	if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/termino/dtTerm"))
		aAdd( aRull, { cAlias + "_DTTERM", cCabecVinc + "/termino/dtTerm", "D", .F. } )	
	EndIf
EndIf
//----------------------------------

//*******
//eSocial/evtTSVInicio/infoComplementares/cargoFuncao
//*******
if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/cargoFuncao/codCargo"))
	aAdd( aRull, { cAlias + "_CARCI" , FGetIdInt( "codCargo"  , "", cCabecVinc + "/infoComplementares/cargoFuncao/codCargo",,,,@cInconMsg, @nSeqErrGrv  ), "C", .T. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, ( cCabecVinc + "/infoComplementares/cargoFuncao/codFuncao"))
	aAdd( aRull, { cAlias + "_FUNCI" , FGetIdInt( "codFuncao" , "", cCabecVinc + "/infoComplementares/cargoFuncao/codFuncao",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } )
EndIf
//-----------------------------------

//*******
//eSocial/evtTSVInicio/infoComplementares/remuneracao
//*******
if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/remuneracao/vrSalFx" ))
	aAdd( aRull, { cAlias + "_VLSLCI", cCabecVinc + "/infoComplementares/remuneracao/vrSalFx"                  , "N", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/remuneracao/undSalFixo" ))
	aAdd( aRull, { cAlias + "_UNSLCI", cCabecVinc + "/infoComplementares/remuneracao/undSalFixo"                 , "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, ( cCabecVinc + "/infoComplementares/remuneracao/dscSalVar"  ))
	aAdd( aRull, { cAlias + "_DSVRCI", cCabecVinc + "/infoComplementares/remuneracao/dscSalVar"             , "C", .F. } )
EndIf
//-----------------------------------

if cLayout == "2300"
	//*******
	//eSocial/evtTSVInicio/infoComplementares/fgts
	//*******
	if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/fgts/opcFGTS" ))
		aAdd( aRull, { cAlias + "_OPFGCI", cCabecVinc + "/infoComplementares/fgts/opcFGTS"                        , "C", .F. } )
	EndIf
	
	if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/fgts/dtOpcFGTS" ))
		aAdd( aRull, { cAlias + "_DTFGCI", cCabecVinc + "/infoComplementares/fgts/dtOpcFGTS"                        , "D", .F. } )
	EndIf
	//-----------------------------------	
EndIf

if cLayout == "2300"
	//*******
	//eSocial/evtTSVInicio/infoComplementares/infoDirigenteSindical
	//*******
	if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoDirigenteSindical/categOrig"))
		aAdd( aRull, { cAlias + "_CATDS" , FGetIdInt( "categOrig"    , "", cCabecVinc + "/infoComplementares/infoDirigenteSindical/categOrig",,,,@cInconMsg, @nSeqErrGrv  ), "C", .T. } )
	EndIf
	
	if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoDirigenteSindical/cnpjOrigem"))
		aAdd( aRull, { cAlias + "_CNPJDS", cCabecVinc + "/infoComplementares/infoDirigenteSindical/cnpjOrigem"                                   							 , "C", .F. } )
	EndIf
	
	if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoDirigenteSindical/dtAdmOrig" ))	
		aAdd( aRull, { cAlias + "_DTADDS", cCabecVinc + "/infoComplementares/infoDirigenteSindical/dtAdmOrig"                             							     , "D", .F. } )
	EndIf
	
	if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoDirigenteSindical/matricOrig"  ))
		aAdd( aRull, { cAlias + "_MATODS", cCabecVinc + "/infoComplementares/infoDirigenteSindical/matricOrig"                              								 , "C", .F. } )
	EndIf
	//-----------------------------------	
	
	
	//*******
	//eSocial/evtTSVInicio/infoComplementares/infoTrabCedido
	//*******	
	if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoTrabCedido/categOrig"))
		aAdd( aRull, { cAlias + "_CATSP", FGetIdInt( "categOrig" , "", cCabecVinc + "/infoComplementares/infoTrabCedido/categOrig",,,,@cInconMsg, @nSeqErrGrv  ), "C", .T. } )
	EndIf
	
	if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoTrabCedido/cnpjCednt"))
		aAdd( aRull, { cAlias + "_CNPJTC", cCabecVinc + "/infoComplementares/infoTrabCedido/cnpjCednt"                                   						  , "C", .F. } )
	EndIf	
	
	if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoTrabCedido/matricCed" ))
		aAdd( aRull, { cAlias + "_MATRCE", cCabecVinc + "/infoComplementares/infoTrabCedido/matricCed"                                 						  , "C", .F. } )
	EndIf
	
	if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoTrabCedido/dtAdmCed" ))
		aAdd( aRull, { cAlias + "_DTADTC", cCabecVinc + "/infoComplementares/infoTrabCedido/dtAdmCed"                             						      , "D", .F. } )
	EndIf
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoTrabCedido/tpRegTrab"))
		aAdd( aRull, { cAlias + "_TPREGT", cCabecVinc + "/infoComplementares/infoTrabCedido/tpRegTrab", "C", .F.} )
	Endif
	
	If TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoTrabCedido/tpRegPrev"))
		aAdd( aRull, { cAlias + "_TPREGP", cCabecVinc + "/infoComplementares/infoTrabCedido/tpRegPrev", "C", .F.} )	
	Endif
	
	if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoTrabCedido/infOnus" ))
		aAdd( aRull, { cAlias + "_ONUSCE", cCabecVinc + "/infoComplementares/infoTrabCedido/infOnus"                        									  , "C", .F. } )
	EndIf
	//-----------------------------------	
EndIf

//-----------------------------------	

//*******
//eSocial/evtTSVInicio/infoComplementares/infoEstagiario
//*******
if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/natEstagio"))
	aAdd( aRull, { cAlias + "_NATEES", cCabecVinc + "/infoComplementares/infoEstagiario/natEstagio"                              , "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/nivEstagio"))
	aAdd( aRull, { cAlias + "_NIVEES", cCabecVinc + "/infoComplementares/infoEstagiario/nivEstagio"                              , "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/areaAtuacao" ))
	aAdd( aRull, { cAlias + "_AREAES", cCabecVinc + "/infoComplementares/infoEstagiario/areaAtuacao"                             , "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/nrApol"  ))
	aAdd( aRull, { cAlias + "_NRAPES", cCabecVinc + "/infoComplementares/infoEstagiario/nrApol"                                  , "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, ( cCabecVinc + "/infoComplementares/infoEstagiario/vlrBolsa" ))
	aAdd( aRull, { cAlias + "_VLBLES", cCabecVinc + "/infoComplementares/infoEstagiario/vlrBolsa"                                , "N", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, ( cCabecVinc + "/infoComplementares/infoEstagiario/dtPrevTerm"))
	aAdd( aRull, { cAlias + "_DTTEES", cCabecVinc + "/infoComplementares/infoEstagiario/dtPrevTerm"                       	   , "D", .F. } )
EndIf
//-----------------------------------	


//*******
//eSocial/evtTSVInicio/infoComplementares/infoEstagiario/instEnsino
//*******
if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/cnpjInstEnsino"))
	aAdd( aRull, { cAlias + "_CNPEES", cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/cnpjInstEnsino"               , "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/nmRazao"))
	aAdd( aRull, { cAlias + "_NOMEES", cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/nmRazao"                    , "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/dscLograd"))
	aAdd( aRull, { cAlias + "_LOGEES", cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/dscLograd"               , "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/nrLograd" ))
	aAdd( aRull, { cAlias + "_NLGEES", cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/nrLograd"                 , "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/bairro"))
	aAdd( aRull, { cAlias + "_BAREES", cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/bairro"                       , "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/cep"  ))
	aAdd( aRull, { cAlias + "_CEPES" , cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/cep"                          , "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/uf")) .And. TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/codMunic"))
	aAdd( aRull, { cAlias + "_MUNES" , FGetIdInt( "uf", "codMunic",;
	                                        cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/uf",;
	                                        cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/codMunic",,,@cInconMsg, @nSeqErrGrv      ), "C", .T. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/uf"))
	aAdd( aRull, { cAlias + "_UFES"  , FGetIdInt( "uf", "", cCabecVinc + "/infoComplementares/infoEstagiario/instEnsino/uf",,,,@cInconMsg, @nSeqErrGrv     ), "C", .T. } )
EndIf
//-----------------------------------	

//*******
//eSocial/evtTSVInicio/infoComplementares/infoEstagiario/ageIntegracao
//*******
if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/cnpjAgntInteg"))
	aAdd( aRull, { cAlias + "_CNPAES", cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/cnpjAgntInteg"      		, "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/nmRazao"   ))
	aAdd( aRull, { cAlias + "_NOMAES", cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/nmRazao"                	, "C", .F. } )	
EndIf

if TafXNode( oDados , cCodEvent, cOwner, ( cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/dscLograd"   ))
	aAdd( aRull, { cAlias + "_LOGAES", cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/dscLograd"           	 	, "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/nrLograd"  ))
	aAdd( aRull, { cAlias + "_NLGAES", cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/nrLograd"              		, "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/bairro"))
	aAdd( aRull, { cAlias + "_BARAES", cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/bairro"                    , "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/cep"   ))
	aAdd( aRull, { cAlias + "_CEPAES", cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/cep"                       , "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/uf")) .And. TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/codMunic"))
	aAdd( aRull, { cAlias + "_MUNAES", FGetIdInt( "uf", "codMunic",;
	                                        cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/uf",;
	                                        cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/codMunic",,,@cInconMsg, @nSeqErrGrv   ), "C", .T. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/uf"))
	aAdd( aRull, { cAlias + "_UFAES" , FGetIdInt( "uf", "", cCabecVinc + "/infoComplementares/infoEstagiario/ageIntegracao/uf",,,,@cInconMsg, @nSeqErrGrv  ), "C", .T. } )
EndIf
//-----------------------------------	

//*******
//eSocial/evtTSVInicio/infoComplementares/infoEstagiario/supervisorEstagio
//*******
if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/supervisorEstagio/cpfSupervisor"))	
	aAdd( aRull, { cAlias + "_CPFCES", cCabecVinc + "/infoComplementares/infoEstagiario/supervisorEstagio/cpfSupervisor"         , "C", .F. } )
EndIf

if TafXNode( oDados , cCodEvent, cOwner, (cCabecVinc + "/infoComplementares/infoEstagiario/supervisorEstagio/nmSuperv"))
	aAdd( aRull, { cAlias + "_NOMCES", cCabecVinc + "/infoComplementares/infoEstagiario/supervisorEstagio/nmSuperv"        , "C", .F. } )
EndIf
//-----------------------------------

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF279Grv    
Funcao de gravacao para atender o registro S-2300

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
Function TAF279Grv( cLayout, nOpc, cFilEv, oXML, cOwner, cFilTran )

Local cCmpsNoUpd 	:= "|C9V_FILIAL|C9V_ID|C9V_VERSAO|C9V_NOMEVE|C9V_VERANT|C9V_PROTUL|C9V_PROTPN|C9V_EVENTO|C9V_STATUS|C9V_ATIVO|"
Local cCabecTrab 	:= "/eSocial/evtTSVInicio/trabalhador"
Local cCabecVinc 	:= "/eSocial/evtTSVInicio/infoTSVInicio"
Local cCpf       	:= ""
Local cMensagem		:= ""
Local cEnter	  	:= Chr(13) + Chr(10)  
Local cInconMsg  	:= ""
Local cFilC9V		:= ""
Local cChvTrab		:= C9V->C9V_ID + '1'
Local cT2FPath   	:= ""
Local cChave     	:= ""
Local cCodEvent 	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")
Local cCateg		:= ""
Local cChaveOri		:= ""
Local cFilOri		:= ""
Local cProtUl		:= ""
Local cStatus		:= ""

Local nI         	:= 0
Local nJ         	:= 0
Local nSeqErrGrv 	:= 0
Local nIndChv    	:= 17

Local lRet       	:= .F.
Local lTransmit		:= .F.
Local lAltPend		:= .F.
Local lTransf		:= .F.

Local aIncons    	:= {}
Local aRulesCad  	:= {}
Local aRulesTSV  	:= {}
Local aChave     	:= {}
Local aAreaC9V		:= {}

Local oModel     	:= Nil

Local dDtIniV		:= CtoD("  /  /  ")

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados   	:= {}

Default cLayout  	:= "2300"
Default cLayout  	:= ""
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil
Default cOwner		:= ""
Default cFilTran	:= ""

If !TafVldAmb("2") 
	cMensagem := STR0045 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else

	cFilC9V := FTafGetFil( cFilEv , @aIncons , "C9V" )
	oDados := oXML

	If !Empty(cFilTran) .And. TAFColumnPos( "C9V_IDTRAN" )
		cFilOri := FTafGetFil( cFilTran , @aIncons , "C9V" )

		//Indica se é um funcionario vindo de uma transferencia.
		If !Empty(cFilOri)
			lTransf := .T.
		Else	
			Aadd( aIncons, "Não foi encontrada no TAF uma filial de transferência correspondente a filial original enviada no registro.") 
			lAltPend := .T.		
		EndIf

	EndIf

	If oDados:XPathHasNode( cCabecTrab + "/cpfTrab"  )
		cCPF	  := oDados:XPathGetNodeValue( cCabecTrab + "/cpfTrab" )
	EndIf

	If oDados:XPathHasNode( cCabecVinc + "/codCateg"  ) 
		cCateg	  := FGetIdInt( "codCateg" , "", cCabecVinc + "/codCateg",,,,@cInconMsg, @nSeqErrGrv) 
	EndIf

	If oDados:XPathHasNode( cCabecVinc + "/dtInicio"  )
		dDtIniV	  := CTOD(Substr(oDados:XPathGetNodeValue( cCabecVinc + "/dtInicio" ),9,2) + "/" + Substr(oDados:XPathGetNodeValue( cCabecVinc + "/dtInicio" ),6,2) + "/" + Substr(oDados:XPathGetNodeValue( cCabecVinc + "/dtInicio" ),3,2))
	EndIf

	aAdd( aChave, {"C", "C9V_CPF", cCPF, .T. } )
	aAdd( aChave, {"C", "C9V_CATCI", cCateg, .T. } )
	aAdd( aChave, {"D", "C9V_DTINIV", dDtIniV, .T. } ) 
	
	cChave	:= Padr( aChave[ 1, 3 ], Tamsx3( aChave[ 1, 2 ])[1] ) + Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1] ) + Padr( DTOS(aChave[ 3, 3 ]), Tamsx3( aChave[ 3, 2 ])[1] )
	
	//Verifica se o evento ja existe na base
	("C9V")->( DbSetOrder( nIndChv ) )
	If ("C9V")->( MsSeek( cFilC9V + cChave + '1' ) )
		nOpc 	 := 4
		lTransmit := IIF(C9V->C9V_STATUS == '4',.T.,.F.) 
		//=======================================================================================================+
		// Posiciona no último evento de alteração (2306) ativo para este trabalhador.                          ||
		// Retorna .F. se não encontrar um registro de alteração ativo para este trabalhador e .T. SE encontrar ||
		//=======================================================================================================+
		IF RetUltAtivo('T0F',cChvTrab,2)
			If T1U->T1U_STATUS <> '4'
				Aadd( aIncons, "ERRO19")
				lAltPend := .T.
			Endif	
		EndIf
	EndIf

	//Posiciona no evento original
	If lTransf
		
		aAreaC9V := C9V->(GetArea())

		("C9V")->( DbSetOrder( nIndChv ) )
		If ("C9V")->( MsSeek( cFilOri + cChave + '1' ) )
			cChaveOri := cChave + '1'
			cProtUl	  := C9V->C9V_PROTUL
			cStatus	  := C9V->C9V_STATUS
		Else
			//Caso o evento original não exista, não permito a integração da transferencia
			Aadd( aIncons, "O evento original correspondente a este Trabalhador não existe. Não será possível a integração do evento de transferência.") 
			lAltPend := .T.		
		EndIf
		RestArea(aAreaC9V)
	EndIf

	Begin Transaction
		
		if !lAltPend
			
			//Funcao para validar se a operacao desejada pode ser realizada
			If FTafVldOpe( "C9V", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA279", cCmpsNoUpd )
				
				//Caso se trate de uma inclusao/retificação gravo o tipo do evento na tabela C9V
				oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2300" )
				
				//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
				aRulesCad := FRulCad( cCabecTrab, cLayout, ,cCabecVinc, @cInconMsg, @nSeqErrGrv, lTransmit, oModel,,, cCodEvent, cOwner )
	
				//Carrego array com os campos De/Para de gravacao das informacoes ( Trabalhador Sem Vinculo )
				aRulesTSV := FRulTSVin( cCabecVinc, cLayout,, @cInconMsg, @nSeqErrGrv, lTransmit, oModel, cCodEvent, cOwner ) ///eSocial/evtTSVInicio/infoTSVInicio
				
				//Quando se tratar de uma Exclusao direta apenas preciso realizar
				//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
				If nOpc <> 5
	
					oModel:LoadValue( "MODEL_C9V", "C9V_FILIAL", C9V->C9V_FILIAL )

					//Carrego as informações do trabalhador original no evento de transferencia
					If lTransf
						oModel:LoadValue( "MODEL_C9V", "C9V_IDTRAN", cFilOri + cChaveOri)
						oModel:LoadValue( "MODEL_C9V", "C9V_PROTUL", cProtUl)
						oModel:LoadValue( "MODEL_C9V", "C9V_STATUS", cStatus)
					Endif
	
					//Rodo o aRulesCad para gravar as informacoes
					For nI := 1 to Len( aRulesCad )
					 	oModel:LoadValue( "MODEL_C9V", aRulesCad[nI,1], FTafGetVal( aRulesCad[nI,2], aRulesCad[nI,3], aRulesCad[nI,4], @aIncons, .F. ) )
					Next nI
	
					//Rodo o aRulesTSV para gravar as informacoes
					For nI := 1 to Len( aRulesTSV )
					 	oModel:LoadValue( "MODEL_CUU", aRulesTSV[nI,1], FTafGetVal( aRulesTSV[nI,2], aRulesTSV[nI,3], aRulesTSV[nI,4], @aIncons, .F. ) )
					Next nI
	
					//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Cadastro de Dependentes )
					cT2FPath  := cCabecTrab + "/dependente[1]"

					If nOpc == 4
						For nJ := 1 to oModel:GetModel( "MODEL_T2F" ):Length()
							oModel:GetModel( "MODEL_T2F" ):GoLine( nJ )
							oModel:GetModel( "MODEL_T2F" ):DeleteLine()
						Next nJ
					EndIf
	
					//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Dependentes )
					nJ := 1
					While oDados:XPathHasNode( cCabecTrab + "/dependente[" + cValToChar(nJ)+ "]" )
	
						If nOpc == 4 .or. nJ > 1
							oModel:GetModel( "MODEL_T2F" ):lValid:= .T.
							oModel:GetModel( "MODEL_T2F" ):AddLine()
						EndIf
	
						oModel:LoadValue( "MODEL_T2F", "T2F_IDDEP" , StrZero(nJ,6) )
						if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/tpDep")
							oModel:LoadValue( "MODEL_T2F", "T2F_TPDEP" , FGetIdInt( "tpDep", "", cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/tpDep",,,,@cInconMsg, @nSeqErrGrv))     
	 					EndIf
						if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/nmDep")
							oModel:LoadValue( "MODEL_T2F", "T2F_NOMDEP", FTafGetVal( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/nmDep"                              , "C", .F., @aIncons, .F. ) )
	 					EndIf
						if oDados:XPathHasNode( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/dtNascto")
							oModel:LoadValue( "MODEL_T2F", "T2F_DTNASC", FTafGetVal( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/dtNascto"                             , "D", .F., @aIncons, .F. ) )
	 					EndIf
						if oDados:XPathHasNode( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/cpfDep" )
							oModel:LoadValue( "MODEL_T2F", "T2F_CPFDEP", FTafGetVal( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/cpfDep"                               , "C", .F., @aIncons, .F. ) )
	 					EndIf
						if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depIRRF")
							oModel:LoadValue( "MODEL_T2F", "T2F_DEPIRF", FTafGetVal( xFunTrcSN( TAFExisTag( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depIRRF" ) ,2), "C", .T., @aIncons, .F. ) )
	 					EndIf
						if oDados:XPathHasNode( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depSF")
							oModel:LoadValue( "MODEL_T2F", "T2F_DEPSFA", FTafGetVal( xFunTrcSN( TAFExisTag( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/depSF"   ) ,2), "C", .T., @aIncons, .F. ) )
	 					EndIf
						if oDados:XPathHasNode(cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/incTrab")
		 					oModel:LoadValue( "MODEL_T2F", "T2F_INCTRB", FTafGetVal( xFunTrcSN( TAFExisTag( cCabecTrab + "/dependente[" + cValToChar(nJ) + "]/incTrab"  ) ,2) , "C", .T., @aIncons, .F. ) )
	 					EndIf
						
						nJ++
					EndDo
	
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
					DisarmTransaction()
				EndIf				

				//Inativa o evento original e copia os dados do Trabalhador na filial destino
				If lRet .And. lTransf
					xTafTransf( cFilOri + cChaveOri, nIndChv, cFilC9V + cChave )					
				EndIf

				oModel:DeActivate()	
				If FindFunction('TafClearModel')
					TafClearModel(oModel)
				EndIf
			EndIf
		Endif
	
	End Transaction
	
	//Zerando os arrays e os Objetos utilizados no processamento
	aSize( aRulesCad, 0 )
	aRulesCad := Nil
	
	aSize( aRulesTSV, 0 )
	aRulesTSV := Nil
	
	aSize( aChave, 0 )
	aChave := Nil

Endif

Return{ lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF279Xml
Funcao de geracao do XML para atender os registros S-2300.
Quando a rotina for chamada o registro deve estar posicionado.

@Param:
cAlias  - Alias da Tabela
nRecno  - Recno do Registro corrente
nOpc    - Operacao a ser realizada
lJob    - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2300

@author Felipe C. Seolin
@since 25/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF279Xml( cAlias, nRecno, nOpc, lJob )

Local cXml    	:= ""
Local cReg    	:= "TSVInicio"
Local cLayout		:= "2300"
Local cAliasDep	:= "T2F"

Default lJob  := .F.

cXml += FGetCad( cLayout, cAlias, cAliasDep )

//Garanto que esta posicionado corretamente
CUU->(DBSetOrder(1))
CUU->( MsSeek( xFilial("CUU") + C9V->( C9V_ID + C9V_VERSAO ) ) )

cXml += FGetSVinc( cLayout, "CUU"  )

//Estrutura do cabecalho
cXml := xTafCabXml( cXml, cAlias, cLayout, cReg )

//Executa gravacao do registro
If !lJob
	xTafGerXml( cXml, cLayout )
EndIf

Return( cXml )
    
//-------------------------------------------------------------------
/*/{Protheus.doc} FGetSVinc

Funcao para estrutura dos dados de vinculo do Xml 2300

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

DBSelectArea("C8N")
C8N->( DBSetOrder( 1 ) )

if cLayout == "2300"
	cXml += "<infoTSVInicio>"
EndIf

//##################
//Inicio do XML - Trab. Sem Vinculo
//##################

if cLayout == "2300"
	If TAFColumnPos( "C9V_CADINI" )		
		cXml += xTafTag("cadIni",xFunTrcSN(C9V->C9V_CADINI, 1),,.T. )		 
	EndIf
	If !TAFColumnPos( "C9V_CATCI" )
		If C87->( MsSeek( xFilial("C87") + ( cAlias )->&( cAlias + "_CATAV" ) ) )
			cXml +=	xTafTag( "codCateg", C87->C87_CODIGO )
		Else
			cXml +=	xTafTag( "codCateg", "" )
		EndIf
	Else
		If C87->( MsSeek( xFilial("C87") + C9V->C9V_CATCI ) )
			cXml +=	xTafTag( "codCateg", C87->C87_CODIGO )
		Else
			cXml +=	xTafTag( "codCateg", "" )
		EndIf
	EndIf
	
	If !TAFColumnPos( "C9V_DTINIV" )
		cXml +=	xTafTag( "dtInicio", ( cAlias )->&( cAlias + "_DTINCI" ) )
	Else
		cXml +=	xTafTag( "dtInicio", C9V->C9V_DTINIV )
	EndIf
EndIf

cXml +=	 xTafTag( "natAtividade", ( cAlias )->&( cAlias + "_NATATV" ),,.T.)

//-----------------------------------

If	!Empty(( cAlias )->&( cAlias + "_CARCI" ))  .or. !Empty(( cAlias )->&( cAlias + "_VLSLCI" )) .or.; 
	!Empty(( cAlias )->&( cAlias + "_DSVRCI" )) .or. !Empty(( cAlias )->&( cAlias + "_NATEES" )) .or.;
	!Empty(( cAlias )->&( cAlias + "_NIVEES" )) .or. !Empty(( cAlias )->&( cAlias + "_UNSLCI" )) .or.;
	!Empty(( cAlias )->&( cAlias + "_AREAES" )) .or. !Empty(( cAlias )->&( cAlias + "_NRAPES" )) .or.;
	!Empty(( cAlias )->&( cAlias + "_VLBLES" )) .or. !Empty(( cAlias )->&( cAlias + "_DTTEES" )) .or.;
	!Empty(( cAlias )->&( cAlias + "_CNPEES" )) .or. !Empty(( cAlias )->&( cAlias + "_NOMEES" )) .or.;
	!Empty(( cAlias )->&( cAlias + "_LOGEES" )) .or. !Empty(( cAlias )->&( cAlias + "_NLGEES" )) .or.;
	!Empty(( cAlias )->&( cAlias + "_BAREES" )) .or. !Empty(( cAlias )->&( cAlias + "_CEPES"  )) .or.;
	!Empty(( cAlias )->&( cAlias + "_MUNES"  )) .or. !Empty(( cAlias )->&( cAlias + "_UFES"   )) .or.;
	!Empty(( cAlias )->&( cAlias + "_CNPAES" )) .or. !Empty(( cAlias )->&( cAlias + "_NOMAES" )) .or.;
	!Empty(( cAlias )->&( cAlias + "_LOGAES" )) .or. !Empty(( cAlias )->&( cAlias + "_NLGAES" )) .or.;
	!Empty(( cAlias )->&( cAlias + "_BARAES" )) .or. !Empty(( cAlias )->&( cAlias + "_CEPAES" )) .or.;
	!Empty(( cAlias )->&( cAlias + "_MUNAES" )) .or. !Empty(( cAlias )->&( cAlias + "_UFAES"  )) .or.; 
	!Empty(( cAlias )->&( cAlias + "_CPFCES" )) .or. !Empty(( cAlias )->&( cAlias + "_NOMCES" )) .or.;
	;
	!Empty(( cAlias )->&( cAlias + "_CATSP"  )) .or. !Empty(( cAlias )->&( cAlias + "_CNPJTC" )) .or.;	// dados do trabalhador cedido
	!Empty(( cAlias )->&( cAlias + "_MATRCE" )) .or. !Empty(( cAlias )->&( cAlias + "_DTADTC" )) .or.;
	!Empty(( cAlias )->&( cAlias + "_ONUSCE" ))
	
	
	cXml += 	"<infoComplementares>"
	
	//************************************
	//cargoFuncao
	//************************************
	if !Empty(( cAlias )->&( cAlias + "_CARCI" )) .or. !Empty(( cAlias )->&( cAlias + "_FUNCI" )) 
		cXml += 		"<cargoFuncao>"
		If C8V->( MsSeek( xFilial("C8V") + ( cAlias )->&( cAlias + "_CARCI" ) ) )
			cXml +=		xTafTag( "codCargo", C8V->C8V_CODIGO,,.F. )
		Else
			cXml +=		xTafTag( "codCargo", "",,.F. )
		EndIf
		If C8X->( MsSeek( xFilial("C8X") + ( cAlias )->&( cAlias + "_FUNCI" ) ) )
			cXml +=		xTafTag( "codFuncao", C8X->C8X_CODIGO,,.T. )
		Else
			cXml +=		xTafTag( "codFuncao", "" ,,.T. )
		EndIf
		cXml += 		"</cargoFuncao>"
	EndIf
	//--------------------------------------
	
	
	//************************************
	//remuneracao
	//************************************
	If !Empty(( cAlias )->&( cAlias + "_VLSLCI" )) .or. !Empty(( cAlias )->&( cAlias + "_UNSLCI" )) .or.;
	   !Empty(( cAlias )->&( cAlias + "_DSVRCI" )) 
		cXml +=		"<remuneracao>"
		cXml +=			xTafTag( "vrSalFx", 	  ( cAlias )->&( cAlias + "_VLSLCI" ),"@R 9999999999999.99",,.F. )
		cXml +=			xTafTag( "undSalFixo", ( cAlias )->&( cAlias + "_UNSLCI" ) ,,.F.)
		cXml +=			xTafTag( "dscSalVar",  ( cAlias )->&( cAlias + "_DSVRCI" ),,.T.)
		cXml +=		"</remuneracao>"
	EndIf
	//------------------------------------
	
	if cLayout == "2300"
		//************************************
		//fgts
		//************************************
		If !Empty(( cAlias )->&( cAlias + "_OPFGCI" )) .or. !Empty(( cAlias )->&( cAlias + "_DTFGCI" )) 
			cXml +=		"<fgts>"
			cXml +=			xTafTag( "opcFGTS"  , ( cAlias )->&( cAlias + "_OPFGCI" ) )
			cXml +=			xTafTag( "dtOpcFGTS", ( cAlias )->&( cAlias + "_DTFGCI" ),,.T.)
			cXml +=		"</fgts>"
		EndIf
		//------------------------------------
	
		//************************************
		//infoDirigenteSindical
		//************************************
		If !Empty(( cAlias )->&( cAlias + "_CATDS"  )) .or. !Empty(( cAlias )->&( cAlias + "_CNPJDS" )) .or.;
		   !Empty(( cAlias )->&( cAlias + "_DTADDS" )) .or. !Empty(( cAlias )->&( cAlias + "_MATODS" ))
			cXml += 			"<infoDirigenteSindical>"
			If C87->( MsSeek( xFilial("C87") + ( cAlias )->&( cAlias + "_CATDS" ) ) )
					cXml +=		xTafTag( "categOrig", C87->C87_CODIGO )
			Else
					cXml +=		xTafTag( "categOrig", "" )
			EndIf
			cXml +=				xTafTag( "cnpjOrigem", ( cAlias )->&( cAlias + "_CNPJDS" ),,.T.)
			cXml +=				xTafTag( "dtAdmOrig",  ( cAlias )->&( cAlias + "_DTADDS" ),,.T.)
			cXml +=				xTafTag( "matricOrig", ( cAlias )->&( cAlias + "_MATODS" ),,.T.)
			cXml +=			"</infoDirigenteSindical>"
		EndIf
		//-------------------------------------

		//************************************
		//infoTrabCedido
		//************************************
		If !Empty(( cAlias )->&( cAlias + "_CATSP"  )) .or. !Empty(( cAlias )->&( cAlias + "_CNPJTC" )) .or.;
		   !Empty(( cAlias )->&( cAlias + "_MATRCE" )) .or. !Empty(( cAlias )->&( cAlias + "_DTADTC" )) .or.;
		   !Empty(( cAlias )->&( cAlias + "_ONUSCE" ))
			cXml +=			"<infoTrabCedido>"
			If C87->( MsSeek( xFilial("C87") + ( cAlias )->&( cAlias + "_CATSP" ) ) )
				cXml +=				xTafTag( "categOrig", C87->C87_CODIGO )
			Else
				cXml +=				xTafTag( "categOrig", "" )
			EndIf
			cXml +=				xTafTag( "cnpjCednt", ( cAlias )->&( cAlias + "_CNPJTC" ) )
			cXml +=				xTafTag( "matricCed", ( cAlias )->&( cAlias + "_MATRCE" ) )
			cXml +=				xTafTag( "dtAdmCed",  ( cAlias )->&( cAlias + "_DTADTC" ) )
			cXml +=				xTafTag( "tpRegTrab", ( cAlias )->&( cAlias + "_TPREGT" ) )
			cXml +=				xTafTag( "tpRegPrev", ( cAlias )->&( cAlias + "_TPREGP" ) )
			cXml +=				xTafTag( "infOnus",   ( cAlias )->&( cAlias + "_ONUSCE" ) )
			cXml +=			"</infoTrabCedido>"
		EndIf
		//-------------------------------------
	EndIf
	
	//************************************
	//infoEstagiario
	//************************************
	If	!Empty(( cAlias )->&( cAlias + "_NATEES" )) .or. !Empty(( cAlias )->&( cAlias + "_NIVEES" )) .or.;
		!Empty(( cAlias )->&( cAlias + "_AREAES" )) .or. !Empty(( cAlias )->&( cAlias + "_NRAPES" )) .or.;
		!Empty(( cAlias )->&( cAlias + "_NATEES" )) .or. !Empty(( cAlias )->&( cAlias + "_NIVEES" )) .or.;
		!Empty(( cAlias )->&( cAlias + "_VLBLES" )) .or. !Empty(( cAlias )->&( cAlias + "_DTTEES" )) .or.;
		!Empty(( cAlias )->&( cAlias + "_CNPEES" )) .or. !Empty(( cAlias )->&( cAlias + "_NOMEES" )) .or.;
		!Empty(( cAlias )->&( cAlias + "_LOGEES" )) .or. !Empty(( cAlias )->&( cAlias + "_NLGEES" )) .or.;
		!Empty(( cAlias )->&( cAlias + "_BAREES" )) .or. !Empty(( cAlias )->&( cAlias + "_CEPES"  )) .or.;
		!Empty(( cAlias )->&( cAlias + "_MUNES"  )) .or. !Empty(( cAlias )->&( cAlias + "_UFES"   )) .or.;
		!Empty(( cAlias )->&( cAlias + "_CNPAES" )) .or. !Empty(( cAlias )->&( cAlias + "_NOMAES" )) .or.;
		!Empty(( cAlias )->&( cAlias + "_LOGAES" )) .or. !Empty(( cAlias )->&( cAlias + "_NLGAES" )) .or.;
		!Empty(( cAlias )->&( cAlias + "_BARAES" )) .or. !Empty(( cAlias )->&( cAlias + "_CEPAES" )) .or.;
		!Empty(( cAlias )->&( cAlias + "_MUNAES" )) .or. !Empty(( cAlias )->&( cAlias + "_UFAES"  )) .or.; 
		!Empty(( cAlias )->&( cAlias + "_CPFCES" )) .or. !Empty(( cAlias )->&( cAlias + "_NOMCES" )) 
		
		cXml += 				"<infoEstagiario>"
		cXml +=					xTafTag( "natEstagio", 	( cAlias )->&( cAlias + "_NATEES" ),,.F. )
		cXml +=					xTafTag( "nivEstagio", 	( cAlias )->&( cAlias + "_NIVEES" ),,.F. )
		cXml +=					xTafTag( "areaAtuacao",	( cAlias )->&( cAlias + "_AREAES" ),,.T. )
		cXml +=					xTafTag( "nrApol", 		( cAlias )->&( cAlias + "_NRAPES" ),,.T. )

		if ( cAlias )->&( cAlias + "_VLBLES" ) > 0
			cXml +=					xTafTag( "vlrBolsa", 	( cAlias )->&( cAlias + "_VLBLES" ), PesqPict( cAlias, cAlias + "_VLBLES" ),,.T.,.T.) //ALTERADO PARA GERAR A TAG COM VALOR ZERADO
		endif

		cXml +=					xTafTag( "dtPrevTerm", 	( cAlias )->&( cAlias + "_DTTEES" ),,.F. )
		
		
		//************************************
		//instEnsino
		//************************************
			cXml +=					"<instEnsino>"
			cXml +=						xTafTag( "cnpjInstEnsino",     ( cAlias )->&( cAlias + "_CNPEES" ),,.T.)
			cXml +=						xTafTag( "nmRazao",   FwCutOff(( cAlias )->&( cAlias + "_NOMEES" ), .T.),,.F.)
			cXml +=						xTafTag( "dscLograd", FwCutOff(( cAlias )->&( cAlias + "_LOGEES" ), .T.),,.T.)
			cXml +=						xTafTag( "nrLograd",           ( cAlias )->&( cAlias + "_NLGEES" ),,.T.)
			cXml +=						xTafTag( "bairro",    FwCutOff(( cAlias )->&( cAlias + "_BAREES" ), .T.),,.T.)
			cXml +=						xTafTag( "cep",                ( cAlias )->&( cAlias + "_CEPES"  ),,.T.)
			If C09->(MsSeek(xFilial("C09") + (cAlias)->&( cAlias + "_UFES" )))
				If C07->(MsSeek(xFilial("C07") + (cAlias)->&( cAlias + "_MUNES" )))
					cXml +=	xTafTag("codMunic",C09->C09_CODIGO+C07->C07_CODIGO,,.T.)
				EndIf
				cXml +=	xTafTag("uf",C09->C09_UF,,.T.)
			EndIf
			cXml +=					"</instEnsino>"
		//-------------------------------------
		
		//************************************
		//ageIntegracao
		//************************************
		If	!Empty(( cAlias )->&( cAlias + "_CNPAES" )) .or. !Empty(( cAlias )->&( cAlias + "_NOMAES" )) .or.;
			!Empty(( cAlias )->&( cAlias + "_LOGAES" )) .or. !Empty(( cAlias )->&( cAlias + "_NLGAES" )) .or.;
			!Empty(( cAlias )->&( cAlias + "_BARAES" )) .or. !Empty(( cAlias )->&( cAlias + "_CEPAES" )) .or.;
			!Empty(( cAlias )->&( cAlias + "_MUNAES" )) .or. !Empty(( cAlias )->&( cAlias + "_UFAES"  )) 
			cXml +=			"<ageIntegracao>"
			cXml +=				xTafTag( "cnpjAgntInteg", 	   ( cAlias )->&( cAlias + "_CNPAES" ),,.F.)
			cXml +=				xTafTag( "nmRazao",	 FwCutOff(( cAlias )->&( cAlias + "_NOMAES" ), .T.) ,,.F.)
			cXml +=				xTafTag( "dscLograd", FwCutOff(( cAlias )->&( cAlias + "_LOGAES" ), .T.) ,,.F.)
			cXml +=				xTafTag( "nrLograd",           ( cAlias )->&( cAlias + "_NLGAES" ),,.F.)
			cXml +=				xTafTag( "bairro", 	 FwCutOff(( cAlias )->&( cAlias + "_BARAES" ), .T.),,.T. )
			cXml +=				xTafTag( "cep",                ( cAlias )->&( cAlias + "_CEPAES" ),,.F.)
			If C09->(MsSeek(xFilial("C09") + (cAlias)->&( cAlias + "_UFAES" )))
				If C07->(MsSeek(xFilial("C07") + (cAlias)->&( cAlias + "_MUNAES" )))
					cXml +=	xTafTag("codMunic",C09->C09_CODIGO+C07->C07_CODIGO,,.T.)
				EndIf
				cXml +=	xTafTag("uf",C09->C09_UF)
			EndIf
			cXml +=			"</ageIntegracao>"
		EndIf
		//-----------------------------------
		
		//************************************
		//ageIntegracao
		//************************************
		If !Empty(( cAlias )->&( cAlias + "_CPFCES" )) .or. !Empty(( cAlias )->&( cAlias + "_NOMCES" ))  
			cXml +=			"<supervisorEstagio>"
			cXml +=				xTafTag( "cpfSupervisor",     ( cAlias )->&( cAlias + "_CPFCES" ),,.F.)
			cXml +=				xTafTag( "nmSuperv", FwCutOff(( cAlias )->&( cAlias + "_NOMCES" ), .T.),.F.)
			cXml +=			"</supervisorEstagio>"
		EndIf
		//------------------------------------
		
		cXml += 		"</infoEstagiario>"
	EndIf
//------------------------------------
	cXml += 	"</infoComplementares>"
EndIf

if cLayout == "2300" .And. C9V->C9V_CADINI == "1"
	//************************************
	//afastamento
	//************************************
	If TAFColumnPos( "CUU_MOTVAF" ) .And. TAFColumnPos( "CUU_DTINIA" )
		If !Empty(( cAlias )->&( cAlias + "_DTINIA" )) .And. !Empty(( cAlias )->&( cAlias + "_MOTVAF" )) 
	
			cXml +=			"<afastamento>"
	
			cXml +=				xTafTag( "dtIniAfast", ( cAlias )->&( cAlias + "_DTINIA" ),,.F.)
	
			If C8N->(MsSeek(xFilial("C8N") + (cAlias)->&( cAlias + "_MOTVAF" )))
				cXml +=	xTafTag("codMotAfast",C8N->C8N_CODIGO,,.F.)
			EndIf
	
			cXml +=			"</afastamento>"
		EndIf
	EndIf
	
	//************************************
	//termino
	//************************************
	If TAFColumnPos( "CUU_DTTERM" )
		If !Empty(( cAlias )->&( cAlias + "_DTTERM" ))
			cXml +=			"<termino>"
			cXml +=				xTafTag( "dtTerm", ( cAlias )->&( cAlias + "_DTTERM" ),,.F.)
			cXml +=			"</termino>"
		EndIf
	EndIf
endif

if cLayout == "2300"
	cXml += "</infoTSVInicio>"
Elseif cLayout == "2306"
	cXml += "</infoTSVAlteracao>"
EndIf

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
Local lValida := ( C9V->C9V_STATUS $ ( " |1" ) )
Local cLayout	 := "2300"

Default lJob   := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C9V->( Recno() )


If !lValida
	aAdd(aLogErro,{"C9V", "000305", "C9V", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	//#####################
	//Regras - Cabeçalho
	//#####################
	FVldCabTSV( @aLogErro, nRecno, cLayout )
	
	//#####################
	//Validação dos Campos
	//#####################
		
	//Validação do Trabalhador
	FVldTrab( @aLogErro, nRecno, cLayout )
	

	//Validação do Trabalhador Sem Vinculo
	FVldTrabTSV( @aLogErro, nRecno, cLayout )
	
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

//-------------------------------------------------------------------
/*/{Protheus.doc} FVldCabTSV 

Validacao generica dos cabecalhos para os eventos de trabalhador sem vínculo 

@Param:
aLogErro - Array contendo as inconsistencias do registro

@Return:

@author Daniel Schimidt
@since 01/12/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Function FVldCabTSV( aLogErro, nRecno, cLayout )

Local aDadosUtil	:= {}
Local nCodCatTrb	:= 0
Local cCGC       	:= AllTrim(SM0->M0_CGC)
Local cTpInscrEmp	:= Iif(Len(cCgc) == 14,"1","2")    

//#####################
//Regras
//#####################

//*********************************
//Regras do Trabalhador Sem Vinculo  
//*********************************
aDadosUtil := {}
If cLayout <> "2306"
	//Posiciono no vinculo referente ao trabalhador
	CUU->(DBSetOrder(1))
	CUU->( MsSeek( xFilial("CUU") + C9V->( C9V_ID + C9V_VERSAO ) ) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//REGRA_EXISTE_INFO_EMPREGADOR
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	If !TAFColumnPos( "C9V_DTINIV" )
		aAdd(aDadosUtil, {CUU->CUU_DTINCI, CUU->CUU_DTINCI, C9V->C9V_FILIAL}) 
	Else
		aAdd(aDadosUtil, {C9V->C9V_DTINIV, C9V->C9V_DTINIV, C9V->C9V_FILIAL}) 
	EndIf
Else
	aAdd(aDadosUtil, {T0F->T0F_DTALT, T0F->_DTALT, T0F->T0F_FILIAL}) 
Endif

If C9V->C9V_CADINI == '2'
	xVldRegra( "C1E", "REGRA_EXISTE_INFO_EMPREGADOR", @aLogErro, aDadosUtil, "C9V" )
EndIf

if cLayout == "2300"	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//REGRA_TSV_RETIFICA_EVENTO_INICIO
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	If C9V->C9V_EVENTO == "R"
		aDadosUtil := {}
		If !TAFColumnPos( "C9V_CATCI" )
			AADD(aDadosUtil, {CUU->CUU_ID, C9V->C9V_VERANT, C9V->C9V_CPF, CUU->CUU_CATAV})
		Else
			AADD(aDadosUtil, {CUU->CUU_ID, C9V->C9V_VERANT, C9V->C9V_CPF, C9V->C9V_CATCI})
		EndIf
		xVldRegra("CUU","REGRA_TSV_RETIFICA_EVENTO_INICIO",@aLogErro, aDadosUtil, "CUU" )
	EndIf

	If !Empty(CUU->CUU_DTFGCI)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//REGRA_EVETRAB_VALIDA_OPCAO_FGTS
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//Posiciono no vinculo referente ao trabalhador
		CUU->(DBSetOrder(1))
		CUU->( MsSeek( xFilial("CUU") + C9V->(C9V_ID + C9V_VERSAO) ) )

		aDadosUtil := {}
		If !TAFColumnPos( "C9V_CATCI" )
			aAdd(aDadosUtil,  { "CUU_DTFGCI", "CUU_CATAV", "CUU_DTINCI", "CUU" }) 
		Else
			aAdd(aDadosUtil,  { "CUU_DTFGCI", "C9V_CATCI", "C9V_DTINIV", "C9V" })
		EndIf
		xVldRegra( "C9V", "REGRA_EVETRAB_VALIDA_OPCAO_FGTS", @aLogErro, aDadosUtil, "C9V" )
	EndIf
                  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//"REGRA_COMPATIB_CATEG_EVENTO"
	//Para aceitação do evento devem ser observadas as seguintes regras de compatibilidade entre a categoria de trabalhador e o 
	//evento utilizado: 
	//Os eventos S-2100 e S-2200 só são aceitos para as categorias de trabalhadores igual a [101, 102, 103, 104, 105, 106, 301,
	// 302, 303, 306, 309].
	//O evento S-2300 é permitido apenas para as categorias de trabalhadores [201, 202, 305, 308, 401, 410, 701, 711, 712, 721, 
	//722, 723, 731, 734, 738, 741, 751, 761, 771, 781, 901, 902, 903].
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//C87_FILIAL+C87_ID+DTOS(C87_VALIDA)   
	If !TAFColumnPos( "C9V_CATCI" )
		nCodCatTrb := POSICIONE("C87",1, xFilial("C87")+CUU->CUU_CATAV ,"C87_CODIGO")
	Else
		nCodCatTrb := POSICIONE("C87",1, xFilial("C87")+C9V->C9V_CATCI ,"C87_CODIGO")
	EndIf
	aDadosUtil := {}
	aAdd(aDadosUtil,  { C9V->C9V_NOMEVE, nCodCatTrb })
	xVldRegra( "C9V", "REGRA_COMPATIB_CATEG_EVENTO", @aLogErro, aDadosUtil, "C9V" )
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//REGRA_TSV_COMPATIBILIDADE_CLASSTRIB_CATEGORIA
	//Verificar se a categoria de trabalhador é compatível com a classificação
	//tributária do contribuinte (informada no evento de informações do empregador):
	//1) As categorias de "Avulso" somente podem ser utilizadas se a classificação
	//tributária for igual a [09] ou [10];
	//2) As categorias de "Cooperado" somente podem ser utilizadas se o indCoop
	//definido no evento de informações cadastrais do empregador for diferente de
	//"zero";
	//3) A categoria "Dirigente Sindical" somente pode ser utilizado se a classificação
	//tributária for igual a [10] ou [14];
	//4) A categoria "Diretor não empregado" e "Servidor Público indicado..."
	//somente podem ser utilizados se {tpInsc} do empregador for igual a [1] (PJ).
	//5) A categoria "Estagiário" não pode ser utilizado pela classificação tributária
	//[22] (Seg. Especial);
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	cIdCateg := C9V->C9V_CATCI
	If !Empty(C9V->C9V_CATCI)
		C1E->( DBSetOrder( 3 ) )
		If C1E->( MsSeek( xFilial( 'C1E' ) + C9V->C9V_FILIAL + "1" ))
			If Posicione("C87",1,xFilial("C87") + cIdCateg,"C87_CODIGO") $ "201|202"
				If !(Posicione("C8D",1,xFilial("C8D") + C1E->C1E_CLAFIS, "C8D_CODIGO") $ "09|10")
					aAdd( aLogErro, { "C9V_CATCI", "000774", "C9V", nRecno } ) //As categorias de "Avulso" (201 e 202) somente podem ser utilizadas se a classificação tributária do empregador for igual a [09] ou [10];
				EndIf
			ElseIf Posicione("C87",1,xFilial("C87") + cIdCateg,"C87_CODIGO") $ "731|734|738"
				If C1E->C1E_INCOOP == "0"
					aAdd( aLogErro, { "C9V_CATCI", "000775", "C9V", nRecno } ) //As categorias de "Cooperado" (731, 734 e 738) somente podem ser utilizadas se o "Indicativo de Cooperativa" definido no evento de informações cadastrais do empregador for diferente de "zero".
				EndIf
			ElseIf Posicione("C87",1,xFilial("C87") + cIdCateg,"C87_CODIGO") $ "401"
				If !(Posicione("C8D",1,xFilial("C8D") + C1E->C1E_CLAFIS,"C8D_CODIGO")$ "10|14")
					aAdd( aLogErro, { "C9V_CATCI", "000776", "C9V", nRecno } ) //A categoria "Dirigente Sindical" (401) somente pode ser utilizado se a classificação tributária for igual a [10] ou [14].
				EndIf
			ElseIf Posicione("C87",1,xFilial("C87") + cIdCateg,"C87_CODIGO") $ "721|722|771|305"
				If !(cTpInscrEmp == "1")
					aAdd( aLogErro, { "C9V_CATCI", "000777", "C9V", nRecno } ) //A categoria "Diretor não empregado" (721, 722 e 771) e "Servidor Público indicado..." (305) somente podem ser utilizados se {tpInsc} do empregador for igual a [1] (PJ)
				EndIf	
			ElseIf Posicione("C87",1,xFilial("C87") + cIdCateg,"C87_CODIGO") $ "901"
				If Posicione("C8D",1,xFilial("C8D") + C1E->C1E_CLAFIS,"C8D_CODIGO")$ "22"
					aAdd( aLogErro, { "C9V_CATCI", "000778", "C9V", nRecno } ) //A categoria "Estagiário" (901) não pode ser utilizado pela classificação tributária [22] (Seg. Especial)
				EndIf
			EndIf
		EndIf
	EndIf
	
EndIf

If cLayout == "2306"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//REGRA_EXISTE_EVENTO_TSV_INICIO
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	aDadosUtil := {}
	AADD(aDadosUtil, {T0F->T0F_ID, T0F->T0F_DTALT, "T0F_DTALT"})
	xVldRegra("T0F","REGRA_EXISTE_EVENTO_TSV_INICIO",@aLogErro, aDadosUtil, "T0F" )
EndIf

Return()


//-------------------------------------------------------------------
/*/{Protheus.doc} FVldTrabTSV
Validacao generica dos campos para os eventos de trabalhador sem vinculo

@Param:
aLogErro 	- Array contendo as inconsistencias do registro
nRecno   	- Numero do registro posicionado
cLayout 	

@Return:

@author Daniel Schimidt
@since 01/12/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Function FVldTrabTSV( aLogErro, nRecno, cLayout )

Local _cAlias			as character
Local cAliasPai		as character
Local cCodCateg		as character
Local cCodCatTrb		as character 

_cAlias	:= IIF(cLayout=="2300","CUU","T0F")
cAliasPai	:= IIF(cLayout=="2300","C9V","T0F")	
cCodCateg	:= Posicione( "C87", 1, xFilial("C87") + C9V->C9V_CATCI, "C87_CODIGO" )

Default aLogErro	:= {}
Default nRecno	:= 1
Default cLayout	:= ""

If cLayout == "2300"
	cCodCatTrb := Posicione("C87",1,xFilial("C87") + CUU->CUU_CATDS,"C87_CODIGO")
EndIf

//***********************************
//Validação do Vinculo - CUU (Início)
//***********************************
IF cLayout <> "2306"
	
	//************************************************
	////eSocial/.../infoTSVInicio/dtInicio
	//************************************************
	If !TAFColumnPos( "C9V_CATCI" )
		//Posiciono no vinculo referente ao trabalhador
		CUU->(DBSetOrder(1))
		CUU->( MsSeek( xFilial("CUU") + C9V->(C9V_ID + C9V_VERSAO) ) )
		//dtInicio
		If Empty(CUU->CUU_DTINCI)
			aAdd( aLogErro, { "CUU_DTINCI", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If C9V->C9V_DTNASC >= CUU->CUU_DTINCI
				aAdd( aLogErro, { _cAlias+"_DTINCI", "000767", "C9V", nRecno } ) // STR0767 - "A data de início deve ser posterior à data de nascimento do trabalhador."
			EndIf	
		EndIf
	Else
		If Empty(C9V->C9V_DTINIV)
			aAdd( aLogErro, { "C9V_DTINIV", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If C9V->C9V_DTNASC >= C9V->C9V_DTINIV
				aAdd( aLogErro, { "C9V_DTINIV", "000767", "C9V", nRecno } ) // STR0767 - "A data de início deve ser posterior à data de nascimento do trabalhador."
			EndIf

			If C9V->C9V_CADINI == '1'
				If C9V->C9V_DTINIV >= TAFGetIniNPeriod()
					aAdd( aLogErro, { "C9V_DTINIV", "000984", "C9V", nRecno } ) // STR0984 - "Se {cadIni} = [S], deve ser anterior à data de início da obrigatoriedade dos eventos não periódicos para o empregador no eSocial"
				EndIf	
			ElseIf C9V->C9V_CADINI == '2'
				If C9V->C9V_DTINIV < TAFGetIniNPeriod()
					aAdd( aLogErro, { "C9V_DTINIV", "001103", "C9V", nRecno } ) // STR1103 - "Se {cadIni} = [N], deve ser igual ou posterior à data de início da obrigatoriedade dos eventos não periódicos para o empregador no eSocial."
				EndIf	
			EndIf
		EndIf
	EndIf

	If TAFColumnPos( "CUU_DTINIA" ) .And. TAFColumnPos( "CUU_MOTVAF" ) .And. TAFColumnPos( "CUU_DTTERM" ) .And. cLayout == "2300"
		If !Empty(CUU->CUU_DTINIA) .and. CUU->CUU_DTINIA < C9V->C9V_DTINIV
			aAdd( aLogErro, { "CUU_DTINIA", "001110", "CUU", nRecno } )	// STR1110 - "A Data de início do afastamento deve ser igual ou posterior à data de início do TSVE."
		EndIf
		If !Empty(CUU->CUU_DTINIA) .and. CUU->CUU_DTINIA >= TAFGetIniNPeriod() 
			aAdd( aLogErro, { "CUU_DTINIA", "000984", "CUU", nRecno } )	// STR0984 - "Se {cadIni} = [S], deve ser anterior à data de início da obrigatoriedade dos eventos não periódicos para o empregador no eSocial"
		EndIf

		if TafLayESoc("02_04_02")
			if !Empty(CUU->CUU_DTTERM)
				if !Empty(CUU->CUU_DTINIA)
					aAdd( aLogErro, { "CUU_DTINIA", "001127", "CUU", nRecno } )	// STR1127 - "Caso haja registro de término, não deve haver regsitro de afastamento preenchido"
				endif
				
				if !Empty(CUU->CUU_MOTVAF)
					aAdd( aLogErro, { "CUU_MOTVAF", "001127", "CUU", nRecno } )	// STR1127 - "Caso haja registro de término, não deve haver regsitro de afastamento preenchido"
				endif
			endif
			if !Empty(CUU->CUU_DTINIA) .Or. !Empty(CUU->CUU_MOTVAF)
				if !Empty(CUU->CUU_DTTERM)
					aAdd( aLogErro, { "CUU_DTTERM", "001128", "CUU", nRecno } )	// STR1128 - "Caso haja registro de afastamento, não deve haver regsitro de término preenchido"
				endif
			endif
		endif

		If !Empty(CUU->CUU_DTTERM) .and. CUU->CUU_DTTERM < C9V->C9V_DTINIV 
			aAdd( aLogErro, { "CUU_DTTERM", "001111", "CUU", nRecno } )	// STR1111 - "A Data do término deve ser igual ou posterior à data de início do TSVE."
		EndIf
		If !Empty(CUU->CUU_DTTERM) .and. CUU->CUU_DTTERM >= TAFGetIniNPeriod() 
			aAdd( aLogErro, { "CUU_DTTERM", "000984", "CUU", nRecno } )	// STR0984 - "Se {cadIni} = [S], deve ser anterior à data de início da obrigatoriedade dos eventos não periódicos para o empregador no eSocial"
		EndIf

		C8N->(DBSetOrder(1))
		If !Empty(CUU->CUU_MOTVAF) .and. !C8N->( MsSeek( xFilial("C8N") + CUU->CUU_MOTVAF ))
			aAdd( aLogErro, { "CUU_MOTVAF", "001112", "CUU", nRecno } )	// STR1112 - "Deve ser um código existente na tabela de motivo de afastamento temporário."
		EndIf
		
		If !C9V->C9V_CADINI $ "1|2"
			aAdd( aLogErro, { "C9V_CADINI", "001113", "C9V", nRecno } ) // STR1113 - "Opções válidas no {cadIni} = [S] ou [N]."
		EndIf
	EndIf

	//************************************************
	////eSocial/.../infoComplementares/cargoFuncao
	//************************************************
	If cCodCateg $ "201|202|203|305|721|722|731|732|733|738|771|"+iif(TafLayESoc("02_04_02"),"901|903|904|905|","") .OR. !Empty(CUU->CUU_CARCI) .OR. !Empty(CUU->CUU_FUNCI)
		//codCargo
		If Empty(CUU->CUU_CARCI)
			aAdd( aLogErro, { "CUU_CARCI", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
		Else 
			xValRegTab( "C8V", CUU->CUU_CARCI, 1, , @aLogErro, /*Data validacao periodo*/, { "C9V", "CUU_CARCI", nRecno } )
		EndIf
	//codFuncao
		If !Empty(CUU->CUU_FUNCI)
			xValRegTab( "C8X", CUU->CUU_FUNCI, 1, , @aLogErro, /*Data validacao periodo*/, { "C9V", "CUU_FUNCI", nRecno } )
		Endif
	EndIF
	//-------------------------------------------
Endif	
	
//************************************************
//eSocial/.../
//************************************************
//codCateg
If !TAFColumnPos( "C9V_CATCI" )
	If Empty( ( _cAlias )->( &( _cAlias + "_CATAV" ) ) )
		aAdd( aLogErro, { _cAlias+"_CATAV", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xValRegTab( "C87", ( _cAlias )->( &( _cAlias + "_CATAV" ) ) , 1 , , @aLogErro, /*Data validacao periodo*/, { cAliasPai, _cAlias+"_CATAV", nRecno } )
	Endif
Else
	If Empty(C9V->C9V_CATCI)
		aAdd( aLogErro, { "C9V_CATCI", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xValRegTab( "C87", C9V->C9V_CATCI  , 1 , , @aLogErro, /*Data validacao periodo*/, { cAliasPai, _cAlias+"_CATAV", nRecno } )
	Endif
EndIf
//natAtividade - Verificar
If !Empty( ( _cAlias )->( &( _cAlias + "_NATATV" ) ) )
	If !( ( _cAlias )->( &( _cAlias + "_NATATV" ) ) $ ( "1|2|" ) )
		aAdd( aLogErro, { _cAlias+"_NATATV", "000006", cAliasPai, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
	Else
		If !TAFColumnPos( "C9V_CATCI" )
			If Posicione("C87",1,xFilial("C87") + ( _cAlias )->( &( _cAlias + "_CATAV" ) ), "C87_CODIGO" ) $ "305|721|722|771|901"
				aAdd( aLogErro, { _cAlias+"_NATATV", "000764", cAliasPai, nRecno } ) //"Não deve ser preenchido a Natureza da Atividade para as categorias Diretor não empregado (721, 722 e 771), servidor público indicado a conselho (305), membro de conselho tutelar e estagiário (901)."
			EndIf
		Else
			If Posicione("C87",1,xFilial("C87") + C9V->C9V_CATCI , "C87_CODIGO" ) $ "305|721|722|771|901"
				aAdd( aLogErro, { _cAlias+"_NATATV", "000764", cAliasPai, nRecno } ) //"Não deve ser preenchido a Natureza da Atividade para as categorias Diretor não empregado (721, 722 e 771), servidor público indicado a conselho (305), membro de conselho tutelar e estagiário (901)."
			EndIf
		EndIf
	EndIf
Else
	If !TAFColumnPos( "C9V_CATCI" )
		If Posicione("C87",1,xFilial("C87") + ( _cAlias )->( &( _cAlias + "_CATAV" ) ),"C87_CODIGO") $ "201|202|401|731|734|738"
			aAdd( aLogErro, { _cAlias+"_NATATV", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
	Else
		If Posicione("C87",1,xFilial("C87") + C9V->C9V_CATCI ,"C87_CODIGO") $ "201|202|401|731|734|738"
			aAdd( aLogErro, { _cAlias+"_NATATV", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
	EndIf
EndIf
//--------------------------------------------

//************************************************
//eSocial/.../infoComplementares/remuneracao
//************************************************	
If cCodCateg $ "305|721|722|771|" .OR. !Empty((_cAlias )->(&( _cAlias+"_VLSLCI" ))) .OR. !Empty((_cAlias )->(&(_cAlias + "_UNSLCI"))) .OR. !Empty((_cAlias)->(&(_cAlias + "_DSVRCI" )))
	
	//vrSalFx
	If Empty(( _cAlias )->( &( _cAlias+"_VLSLCI" ) ) )
		aAdd( aLogErro, { _cAlias+"_VLSLCI", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
	Else
		If ( _cAlias )->( &( _cAlias + "_UNSLCI" ) ) == '7'
			If ( _cAlias )->( &( _cAlias+"_VLSLCI" ) ) <> 0 
				aAdd( aLogErro, { _cAlias+"_VLSLCI", "000655", cAliasPai, nRecno } ) //Se Und Sal Fixo for igual a (7), o campo deve ser preenchido com 0.	
			EndIf	
		EndIf
	EndIf

//undSalFixo	
	If Empty( ( _cAlias )->( &( _cAlias + "_UNSLCI" ) ) )
		aAdd( aLogErro, { _cAlias+"_UNSLCI", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
	Else
	If !( ( _cAlias )->( &( _cAlias + "_UNSLCI" ) ) $ ("1|2|3|4|5|6|7|") )
		aAdd( aLogErro, { _cAlias+"_UNSLCI", "000006", cAliasPai, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
	EndIf	
	EndIf	

	//dscSalVar
	If ( _cAlias )->( &( _cAlias + "_UNSLCI" ) ) $ "6|7" .And. Empty( ( _cAlias )->( &( _cAlias + "_DSVRCI" ) ) )
		aAdd( aLogErro, { _cAlias+"_DSVRCI", "001051", cAliasPai, nRecno } ) //STR1051 -Preenchimento obrigatório se {undSalFixo} for igual a [6, 7].	
	
	EndIf	

EndIf	

//--------------------------------------------

If cLayout == "2300"
	//************************************************
	//eSocial/.../infoComplementares/FGTS	 
	//************************************************
	
	If !Empty(CUU->CUU_OPFGCI) .OR. !Empty(CUU->CUU_DTFGCI)
		//opcFGTS
		If Empty(CUU->CUU_OPFGCI)
			aAdd( aLogErro, { "CUU_OPFGCI", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(CUU->CUU_OPFGCI $ ("1|2|"))
				aAdd( aLogErro, { "CUU_OPFGCI", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			Else
				
				If !TAFColumnPos( "C9V_DTINIV" )
					If CUU->CUU_DTINCI >= CToD("04/10/1988")
						If CUU->CUU_OPFGCI <> "1"
							aAdd( aLogErro, { "CUU_OPFGCI", "000652", "C9V", nRecno } ) //"Para trabalhador admitido a partir de 04/10/1988, o campo deve ser preenchido com (1-Optante)."
						EndIf
					EndIf
				Else
					If C9V->C9V_DTINIV >= CToD("04/10/1988")
						If CUU->CUU_OPFGCI <> "1"
							aAdd( aLogErro, { "CUU_OPFGCI", "000652", "C9V", nRecno } ) //"Para trabalhador admitido a partir de 04/10/1988, o campo deve ser preenchido com (1-Optante)."
						EndIf
					EndIf
				EndIf
			
			EndIf
		EndIf	
			
		//dtOpcFGTS
		If !TAFColumnPos( "C9V_DTINIV" )
			If CUU->CUU_OPFGCI == "1" .and. Empty(CUU->CUU_DTFGCI)
				aAdd( aLogErro, { "CUU_DTFGCI", "000705", "C9V", nRecno } )//"Preenchimento obrigatório em caso de trabalhador optante pelo FGTS."
			EndIf
			
			If !(CUU->CUU_DTFGCI >= CUU->CUU_DTINCI)
				aAdd( aLogErro, { "CUU_DTFGCI", "000706", "C9V", nRecno } )//"Deve ser uma data igual ou posterior à data  de admissão."
			//a)
			//ElseIf CUU->CUU_DTINCI > CToD("04/10/1988") .and. CUU->CUU_DTFGCI <> CUU->CUU_DTINCI .AND. cCodCateg <> '104'
			//	aAdd( aLogErro, { "CUU_DTFGCI", "000707", "C9V", nRecno } )//Se a data de admissão for posterior a 04/10/1988, a data de opção deverá ser igual à data de admissão, exceto para empregado doméstico.
			//b)
			//Elseif ( CUU->CUU_DTINCI >= CToD("01/01/1967") .And. CUU->CUU_DTINCI <= CToD("04/10/1988") ) .And. ( CUU->CUU_DTFGCI < CToD("01/01/1967") .OR. CUU->CUU_DTFGCI > CToD("04/10/1988") )
			//	aAdd( aLogErro, { "CUU_DTFGCI", "000708", "C9V", nRecno } )//Se a data de admissão for entre 01/01/1967 e 04/10/1988, a data de opção deverá ser igual ou maior que 01/01/1967 e menor ou igual a 04/10/1988.
			//EndIf
			//If CUU->CUU_DTINCI < CToD("01/01/1967") .And. CUU->CUU_DTFGCI < CToD("01/01/1967")
			//	aAdd( aLogErro, { "CUU_DTFGCI", "001026", "C9V", nRecno } )//Se a data de admissão for anterior a 01/01/1967, a data de opção deve ser maior ou igual a 01/01/1967.
			EndIf
		Else
			If CUU->CUU_OPFGCI == "1" .and. Empty(CUU->CUU_DTFGCI)
				aAdd( aLogErro, { "CUU_DTFGCI", "000705", "C9V", nRecno } )//"Preenchimento obrigatório em caso de trabalhador optante pelo FGTS."
			EndIf
			
			If !(CUU->CUU_DTFGCI >= C9V->C9V_DTINIV)
				aAdd( aLogErro, { "CUU_DTFGCI", "000706", "C9V", nRecno } )//"Deve ser uma data igual ou posterior à data  de admissão."
			//a)
			//ElseIf C9V->C9V_DTINIV > CToD("04/10/1988") .and. CUU->CUU_DTFGCI <> C9V->C9V_DTINIV .AND. cCodCateg <> '104'
			//	aAdd( aLogErro, { "CUU_DTFGCI", "000707", "C9V", nRecno } )//Se a data de admissão for posterior a 04/10/1988, a data de opção deverá ser igual à data de admissão, exceto para empregado doméstico.
			//b)
			//Elseif ( C9V->C9V_DTINIV >= CToD("01/01/1967") .And. C9V->C9V_DTINIV <= CToD("04/10/1988") ) .And. ( CUU->CUU_DTFGCI < CToD("01/01/1967") .OR. CUU->CUU_DTFGCI > CToD("04/10/1988") )
			//	aAdd( aLogErro, { "CUU_DTFGCI", "000708", "C9V", nRecno } )//Se a data de admissão for entre 01/01/1967 e 04/10/1988, a data de opção deverá ser igual ou maior que 01/01/1967 e menor ou igual a 04/10/1988.
			//EndIf
			//If C9V->C9V_DTINIV < CToD("01/01/1967") .And. CUU->CUU_DTFGCI < CToD("01/01/1967")
			//	aAdd( aLogErro, { "CUU_DTFGCI", "001026", "C9V", nRecno } )//Se a data de admissão for anterior a 01/01/1967, a data de opção deve ser maior ou igual a 01/01/1967.
			EndIf
	
		EndIf
	EndIf
	//--------------------------------------------

	//************************************************
	//eSocial/.../infoComplementares/infoDirigenteSindical	 
	//************************************************
	If cCodCateg == "401" .OR. !Empty(CUU->CUU_CATDS) .or. !Empty(CUU->CUU_CNPJDS) .or. !Empty(CUU->CUU_DTADDS) .or. !Empty(CUU->CUU_MATODS)
		//categOrig
		If Empty(CUU->CUU_CATDS)
			aAdd( aLogErro, { "CUU_CATDS", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !Empty(CUU->CUU_CATDS)
				xValRegTab( "C87", CUU->CUU_CATDS, 1, , @aLogErro, /*Data validacao periodo*/, { "C9V", "CUU_CATDS", nRecno } )
			EndIf
			If Posicione("C87",1,xFilial("C87") + CUU->CUU_CATDS,"C87_CODIGO") == "401"
				aAdd(aLogErro,{"CUU_CATDS", "000768", "C9V",nRecno}) //"Deve ser uma categoria diferente de "Dirigente Sindical"
			EndIF
			If cCodCatTrb $ "101|102|103|104|105|106|111|202|203|201|"
				//cnpjOrigem
				If Empty(CUU->CUU_CNPJDS)
					aAdd( aLogErro, { "CUU_CNPJDS", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
				EndIf
				//dtAdmOrig
				If Empty(CUU->CUU_DTADDS) 
					aAdd( aLogErro, { "CUU_DTADDS", "001071", "C9V", nRecno } ) //STR1071 - O preenchimento é obrigatório se a categoria de origem do trabalhador corresponder a 'empregado' ou 'avulso'
				EndIf
				//matricOrig
				If cCodCatTrb $ "101|102|103|104|105|106|" .And. Empty(CUU->CUU_MATODS)
					aAdd( aLogErro, { "CUU_MATODS", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
				EndIf
			EndIf
		Endif
		//cnpjOrigem
		If !Empty(CUU->CUU_CNPJDS)
			If!CGC(CUU->CUU_CNPJDS,,.F.)
				aAdd(aLogErro,{"CUU_CNPJDS", "000651", "C9V",nRecno}) //"O CNPJ é inválido."
			EndIf
		EndIf
	EndIf
	//--------------------------------------------
	
	//************************************************
	//eSocial/.../infoComplementares/infoTrabCedido	 
	//************************************************
	If	cCodCateg == "410" 	   .or.; 
		!Empty(CUU->CUU_CATSP)  .or.;
		!Empty(CUU->CUU_CNPJTC) .or.;
		!Empty(CUU->CUU_MATRCE) .or.;
		!Empty(CUU->CUU_DTADTC) .or.;
		!Empty(CUU->CUU_ONUSCE) .or.;
		!Empty(CUU->CUU_TPREGT) .or.;
		!Empty(CUU->CUU_TPREGP) 
		
		//categOrig
		If Empty(CUU->CUU_CATSP)
			aAdd( aLogErro, { "CUU_CATSP", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !Empty(CUU->CUU_CATSP)
				xValRegTab( "C87", CUU->CUU_CATSP, 1, , @aLogErro, /*Data validacao periodo*/, { "C9V", "CUU_CATSP", nRecno } )
			EndIf
			If !( Posicione("C87",1,xFilial("C87") + CUU->CUU_CATDS,"C87_CODIGO") $ "101|301|302|306" )
				aAdd(aLogErro,{"CUU_CATDS", "000769", "C9V",nRecno}) //"Os códigos válidas para preencher a Categoria de Origem do Trabalhador Cedido são: 101, 301, 302 e 306.
			EndIF
		Endif
		//cnpjCednt
		If Empty(CUU->CUU_CNPJTC)
			aAdd( aLogErro, { "CUU_CNPJTC", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If!CGC(CUU->CUU_CNPJTC,,.F.)
				aAdd(aLogErro,{"CUU_CNPJTC", "000651", "C9V",nRecno}) //"O CNPJ é inválido."
			ElseIf Substr(CUU->CUU_CNPJTC,1,8) == Substr(SM0->M0_CGC,1,8)
				aAdd(aLogErro,{"CUU_CNPJTC'", "000745", "C9V",nRecno}) //STR0745 - "Deve ser informado um CNPJ com raiz diferente do CNPJ do declarante."   
			EndIf		
		EndIf
		//matricCed
		If Empty(CUU->CUU_MATRCE)
			aAdd( aLogErro, { "CUU_MATRCE", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
		//dtAdmCed
		If Empty(CUU->CUU_DTADTC)
			aAdd( aLogErro, { "CUU_DTADTC", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !TAFColumnPos( "C9V_DTINIV" )	
				If CUU->CUU_DTADTC >= CUU->CUU_DTINCI
					aAdd( aLogErro, { "CUU_DTADTC", "000770", "C9V", nRecno } ) //"Deve ser uma data anterior a data de início informada no evento."
				EndIf
			Else
				If CUU->CUU_DTADTC >= C9V->C9V_DTINIV
					aAdd( aLogErro, { "CUU_DTADTC", "000770", "C9V", nRecno } ) //"Deve ser uma data anterior a data de início informada no evento."
				EndIf
			EndIf		
		EndIf
		//tpRegTrab
		If Empty(CUU->CUU_TPREGT)
			aAdd( aLogErro, { "CUU_TPREGT", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(CUU->CUU_TPREGT $ ("1|2|"))
				aAdd( aLogErro, { "CUU_TPREGT", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf	
		EndIf
		//tpRegPrev
		If Empty(CUU->CUU_TPREGP)
			aAdd( aLogErro, { "CUU_TPREGP", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(CUU->CUU_TPREGP $ ("1|2|3|"))
				aAdd( aLogErro, { "CUU_TPREGP", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf	
		EndIf
		//infOnus
		If Empty(CUU->CUU_ONUSCE)
			aAdd( aLogErro, { "CUU_ONUSCE", "000010", "C9V", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !(CUU->CUU_ONUSCE $ ("1|2|3|"))
				aAdd( aLogErro, { "CUU_ONUSCE", "000006", "C9V", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
			EndIf	
		EndIf
	EndIf
	//nisTrab
	If !(cCodCateg $ "901|903|904") .And. Empty(C9V->C9V_NIS)
		aAdd( aLogErro, { "C9V_NIS", "001049", _cAlias, nRecno } ) //001049 - O preenchimento é obrigatório, exceto se o código de categoria do trabalhador for igual a [901, 903, 904]
	EndIf
	//dscSalVar
	If (( _cAlias )->( &( _cAlias + "_UNSLCI" ) ) $ "6|7") .And. Empty( ( _cAlias )->( &( _cAlias + "_DSVRCI" ) ) )	
		aAdd( aLogErro, { _cAlias+"_DSVRCI", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio	
	Endif
	//--------------------------------------------
EndIf

//************************************************
//eSocial/.../infoComplementares/infoEstagiario	 
//************************************************
If	cCodCateg == "901" .or.; 
	!Empty( ( _cAlias )->( &( _cAlias + "_NATEES" ) ) ) .or.;
	!Empty( ( _cAlias )->( &( _cAlias + "_NIVEES" ) ) ) .or.;
	!Empty( ( _cAlias )->( &( _cAlias + "_AREAES" ) ) ) .or.;
	!Empty( ( _cAlias )->( &( _cAlias + "_NRAPES" ) ) ) .or.;
	!Empty( ( _cAlias )->( &( _cAlias + "_VLBLES" ) ) ) .or.;
	!Empty( ( _cAlias )->( &( _cAlias + "_DTTEES" ) ) )
	
	//natEstagio
	If Empty(( _cAlias )->( &( _cAlias + "_NATEES") ) )
		aAdd( aLogErro, { _cAlias+"_NATEES", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If !(( _cAlias )->( &( _cAlias + "_NATEES") ) $ ("O|N|"))
			aAdd( aLogErro, { _cAlias+"_NATEES", "000006", cAliasPai, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		EndIf	
	EndIf
	//nivEstagio
	If Empty(( _cAlias )->( &( _cAlias + "_NIVEES")) )
		aAdd( aLogErro, { _cAlias+"_NIVEES", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If !(( _cAlias )->( &( _cAlias + "_NIVEES") ) $ ("1|2|3|4|8|9|"))
			aAdd( aLogErro, { _cAlias+"_NIVEES", "000006", cAliasPai, nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		EndIf	
	EndIf
	//areaAtuacao -> Sem validação
	//nrApol -> Sem validação
	//vlrBolsa -> Sem validação
	//dtPrevTerm
	If Empty(( _cAlias )->( &( _cAlias + "_DTTEES")) )
		aAdd( aLogErro, { _cAlias+"_DTTEES", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If !TAFColumnPos( "C9V_DTINIV" )
			If ( _cAlias )->( &( _cAlias + "_DTTEES") ) <= ( _cAlias )->( &( _cAlias + "_DTINCI") )
				aAdd( aLogErro, { _cAlias+"_DTTEES", "000771", cAliasPai, nRecno } ) //"Deve ser uma data posterior a data de início do estágio."
			EndIf
		Else
			If ( _cAlias )->( &( _cAlias + "_DTTEES") ) <= ( C9V->C9V_DTINIV )
				aAdd( aLogErro, { _cAlias+"_DTTEES", "000771", cAliasPai, nRecno } ) //"Deve ser uma data posterior a data de início do estágio."
			EndIf
		EndIf
	EndIf
EndIf
//--------------------------------------------

//************************************************
//eSocial/.../infoComplementares/instEnsino	 
//************************************************
If	!Empty(( _cAlias )->( &( _cAlias + "_CNPEES")) ) .or.;
	!Empty(( _cAlias )->( &( _cAlias + "_NOMEES")) ) .or.;
	!Empty(( _cAlias )->( &( _cAlias + "_LOGEES")) ) .or.;
	!Empty(( _cAlias )->( &( _cAlias + "_NLGEES")) ) .or.;
	!Empty(( _cAlias )->( &( _cAlias + "_BAREES")) ) .or.;
	!Empty(( _cAlias )->( &( _cAlias + "_UFES"  )) ) .or.;
	!Empty(( _cAlias )->( &( _cAlias + "_MUNES" )) )
	
	//cnpjInstEnsino
	If Empty(( _cAlias )->( &( _cAlias + "_CNPEES")) )
		aAdd( aLogErro, { _cAlias+"_CNPEES", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If!CGC(( _cAlias )->( &( _cAlias + "_CNPEES" ) ) , , .F. )
			aAdd(aLogErro,{_cAlias+"_CNPEES", "000651", cAliasPai,nRecno}) //"O CNPJ é inválido."
		EndIf
	EndIf	
	//nmRazao
	If Empty(( _cAlias )->( &( _cAlias + "_NOMEES")) )
		aAdd( aLogErro, { _cAlias+"_NOMEES", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	//dscLograd -> Sem validação
	//nrLograd -> Sem validação
	//bairro -> Sem validação
	//cep -> Sem validação
	//codMunic
	If Empty(( _cAlias )->( &( _cAlias + "_MUNES")) )
		aAdd( aLogErro, { _cAlias+"_MUNES", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xValRegTab( "C07", ( _cAlias )->( &( _cAlias + "_MUNES") ), 3, , @aLogErro, /*Data validacao periodo*/, { cAliasPai, _cAlias+"_MUNES", nRecno } )
	EndIf
	//uf
	If Empty(( _cAlias )->( &( _cAlias + "_UFES")) )
		aAdd( aLogErro, { _cAlias+"_UFES", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xValRegTab( "C09", ( _cAlias )->( &( _cAlias + "_UFES") ), 3, , @aLogErro, /*Data validacao periodo*/, { cAliasPai, _cAlias+"_UFES", nRecno } )
	EndIf
EndIf
//--------------------------------------------


//***********************************************
//eSocial/.../infoComplementares/ageIntegracao	 
//***********************************************
If !Empty(( _cAlias )->( &( _cAlias + "_CNPAES")) ) .or.;
	!Empty(( _cAlias )->( &( _cAlias + "_NOMAES")) ) .or.;
	!Empty(( _cAlias )->( &( _cAlias + "_LOGAES")) ) .or.;
	!Empty(( _cAlias )->( &( _cAlias + "_NLGAES")) ) .or.;
	!Empty(( _cAlias )->( &( _cAlias + "_BARAES")) ) .or.;
	!Empty(( _cAlias )->( &( _cAlias + "_CEPAES")) ) .or.;
	!Empty(( _cAlias )->( &( _cAlias + "_UFAES" )) ) .or.;
	!Empty(( _cAlias )->( &( _cAlias + "_MUNAES")) )
	
	//cnpjAgntInteg
	If Empty(( _cAlias )->( &( _cAlias + "_CNPAES")) )
		aAdd( aLogErro, { _cAlias+"_CNPAES", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If!CGC(( _cAlias )->( &( _cAlias + "_CNPAES" ) ) , , .F. )
			aAdd(aLogErro,{_cAlias+"_CNPAES", "000651", cAliasPai,nRecno}) //"O CNPJ é inválido."
		EndIf
	EndIf	
	//nmRazao
	If Empty(( _cAlias )->( &( _cAlias + "_NOMAES")) )
		aAdd( aLogErro, { _cAlias+"_NOMAES", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf	
	//dscLograd
	If Empty(( _cAlias )->( &( _cAlias + "_LOGAES")) )
		aAdd( aLogErro, { _cAlias+"_LOGAES", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf	
	//nrLograd
	If Empty(( _cAlias )->( &( _cAlias + "_NLGAES")) )
		aAdd( aLogErro, { _cAlias+"_NLGAES", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf	
	//bairro -> Sem validação
	//cep 
	If Empty(( _cAlias )->( &( _cAlias + "_CEPAES")) )
		aAdd( aLogErro, { _cAlias+"_CEPAES", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf	
	//codMunic
	If !Empty(( _cAlias )->( &( _cAlias + "_MUNES")) )
		xValRegTab( "C07", ( _cAlias )->&( _cAlias + "_MUNES" ) , 3, , @aLogErro, , { cAliasPai, _cAlias+"_MUNES", nRecno } )
	EndIf
	//uf
	If Empty(( _cAlias )->( &( _cAlias + "_UFES")) )
		aAdd( aLogErro, { _cAlias+"_UFES", "000010", cAliasPai, nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xValRegTab( "C09", ( _cAlias )->( &( _cAlias + "_UFES") ), 3, , @aLogErro, /*Data validacao periodo*/, { cAliasPai, _cAlias+"_UFES", nRecno } )
	EndIf
EndIf	
//--------------------------------------------

//**************************************************
//eSocial/.../infoComplementares/supervisorEstagio	 
//**************************************************
//cpfSupervisor
If !Empty(( _cAlias )->( &( _cAlias + "_CPFCES")) ) 
	If!CGC(( _cAlias )->( &( _cAlias + "_CPFCES" ) ) , , .F. )
		aAdd(aLogErro,{_cAlias+"_CPFCES","000646",cAliasPai,nRecno}) //"O CPF é inválido."
	EndIf
EndIf	
//nmSuperv -> Sem validação
//------------------------------------------------

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF279Carr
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
Static Function TAF279Carr( oModel, oModelC9V, oModelT2F, oModelCUU, aGrava, aGravaT2F, aGravaCUU )
Local nI := 0

//=========================++
// Dados do Trabalhador	   ||
//=========================++
For nI := 1 to Len( oModelC9V:aDataModel[1] )
	aAdd( aGrava, { oModelC9V:aDataModel[1,nI,1], oModelC9V:aDataModel[1,nI,2] } )
Next nI

//=========================++
// Dependentes			   ||
//=========================++	
For nI := 1 to oModel:GetModel( "MODEL_T2F" ):Length()
	oModel:GetModel( "MODEL_T2F" ):GoLine( nI )
	
	If !oModel:GetModel( 'MODEL_T2F' ):IsEmpty()
		If !oModel:GetModel( "MODEL_T2F" ):IsDeleted()
			aAdd(aGravaT2F,{oModelT2F:GetValue( "T2F_IDDEP" ),;
                oModelT2F:GetValue( "T2F_TPDEP" ),;
                oModelT2F:GetValue( "T2F_NOMDEP" ),;
                oModelT2F:GetValue( "T2F_DTNASC" ),;
                oModelT2F:GetValue( "T2F_CPFDEP" ),;
                oModelT2F:GetValue( "T2F_DEPIRF" ),;
                oModelT2F:GetValue( "T2F_DEPSFA" )})
		EndIf
	EndIf
Next nI

//=========================++
// Trabalhador Sem Vínculo ||
//=========================++
For nI := 1 to Len( oModelCUU:aDataModel[1] )
	aAdd( aGravaCUU, { oModelCUU:aDataModel[1,nI,1], oModelCUU:aDataModel[1,nI,2] } )
Next nI

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF279Comm
Função que realiza a gravação das informações

@Param 

oModel    - Model que esta sendo editado
oModelC9V - Model da tabela C9V
oModelT2F - Model da tabela T2F
aGrava    - Array que armazena as informações da tabela C9V
aGravaT2F - Array que armazena as informações da tabela T2F
lInclusao - Indica se a operação que esta sendo realizada se refere a uma inclusão, neste caso os campos
			 de controle de rastro não devem ser gravados 

@Return .T.

@Author Rodrigo Aguilar
@Since 29/01/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF279Comm( oModel, oModelC9V, oModelT2F, oModelCUU, aGrava, aGravaT2F, aGravaCUU, lExclu )

Local cVersao		:= ""
Local cVerAnt		:= ""
Local cProtocolo	:= ""
Local cEvento		:= ""	

Local nI			:= 0

Default lExclu	:= .F.

oModel:DeActivate()
oModel:SetOperation( 3 )
oModel:Activate()
	
/*----------------------------------------------------------
Neste momento eu realizo a gravação de um novo registro idêntico
ao original, apenas com as alterações nos campos modificados
pelo usuário no cadastro
-----------------------------------------------------------*/			
For nI := 1 to Len( aGrava )
	oModel:LoadValue( "MODEL_C9V", aGrava[nI,1], aGrava[nI,2] )
Next nI

//***********
//Dependentes
//***********				
For nI := 1 to Len( aGravaT2F )
	If nI > 1
		oModel:GetModel( "MODEL_T2F" ):AddLine()
	EndIf
	oModel:LoadValue( "MODEL_T2F", "T2F_IDDEP" , aGravaT2F[nI,1] )
	oModel:LoadValue( "MODEL_T2F", "T2F_TPDEP" , aGravaT2F[nI,2] )
	oModel:LoadValue( "MODEL_T2F", "T2F_NOMDEP", aGravaT2F[nI,3] )
	oModel:LoadValue( "MODEL_T2F", "T2F_DTNASC", aGravaT2F[nI,4] )
	oModel:LoadValue( "MODEL_T2F", "T2F_CPFDEP", aGravaT2F[nI,5] )
	oModel:LoadValue( "MODEL_T2F", "T2F_DEPIRF", aGravaT2F[nI,6] )
	oModel:LoadValue( "MODEL_T2F", "T2F_DEPSFA", aGravaT2F[nI,7] )
Next nI

For nI := 1 to Len( aGravaCUU )
	oModel:LoadValue( "MODEL_CUU", aGravaCUU[nI,1], aGravaCUU[nI,2] )
Next nI

//Busco a nova versao do registro
cVersao := xFunGetVer()


IF lExclu
	oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "E" )
	oModel:LoadValue( "MODEL_C9V", "C9V_ATIVO", "1" )
Else
	cVerAnt    := C9V->C9V_VERSAO
	cProtocolo := C9V->C9V_PROTUL
	cEvento    := C9V->C9V_EVENTO
	oModel:LoadValue( "MODEL_C9V", "C9V_VERSAO", cVersao )
	oModel:LoadValue( "MODEL_C9V", "C9V_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_C9V", "C9V_PROTPN", cProtocolo )
	oModel:LoadValue( "MODEL_C9V", "C9V_PROTUL", "" )
	oModel:LoadValue( "MODEL_C9V", "C9V_STATUS", "" )
	// Tratamento para limpar o ID unico do xml
	cAliasPai := "C9V"
	If TAFColumnPos( cAliasPai+"_XMLID" )
		oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
	EndIf


	If cEvento == "I"
		oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "A" )
	EndIf
Endif

Return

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

Local cVerAnt    := ""
Local cProtocolo := ""
Local cVersao    := ""
Local cEvento	   := ""
Local cIdTrab    := ""

Local nI         := 0

Local aGrava     := {}
Local aGravaT2F  := {}
Local aGravaCUU  := {}

Local oModelC9V  := Nil
Local oModelT2F  := Nil
Local oModelCUU  := Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	//Posiciona o item
	("C9V")->( DBGoTo( nRecno ) )
	cIdTrab   := C9V->C9V_ID
					
	//Carrego a Estrutura dos Models a serem gravados
	oModelC9V := oModel:GetModel( "MODEL_C9V" )
	oModelT2F := oModel:GetModel( "MODEL_T2F" )
	oModelCUU := oModel:GetModel( "MODEL_CUU" )

	//Guardo as informacoes do registro corrente para rastro do registro
	cVerAnt    := oModelC9V:GetValue( "C9V_VERSAO" )
	cProtocolo := oModelC9V:GetValue( "C9V_PROTUL" )
	cEvento    := oModelC9V:GetValue( "C9V_EVENTO" )

	//Armazeno as informacoes correntes do cadastro( Depois da alteracao do Usuario )
	For nI := 1 to Len( oModelC9V:aDataModel[1] )
		aAdd( aGrava, { oModelC9V:aDataModel[1,nI,1], oModelC9V:aDataModel[1,nI,2] } )
	Next nI
	
	For nI := 1 to oModel:GetModel( "MODEL_T2F" ):Length()
		oModel:GetModel( "MODEL_T2F" ):GoLine( nI )
	
		If !oModel:GetModel( 'MODEL_T2F' ):IsEmpty()
			If !oModel:GetModel( "MODEL_T2F" ):IsDeleted()
				aAdd(aGravaT2F,{oModelT2F:GetValue( "T2F_IDDEP" ),;
				                oModelT2F:GetValue( "T2F_TPDEP" ),;
				                oModelT2F:GetValue( "T2F_NOMDEP" ),;
				                oModelT2F:GetValue( "T2F_DTNASC" ),;
				                oModelT2F:GetValue( "T2F_CPFDEP" ),;
				                oModelT2F:GetValue( "T2F_DEPIRF" ),;
				                oModelT2F:GetValue( "T2F_DEPSFA" )})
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
		
	For nI := 1 to Len( aGravaT2F )
		If nI > 1
			oModel:GetModel( "MODEL_T2F" ):AddLine()
		EndIf
		oModel:LoadValue( "MODEL_T2F", "T2F_IDDEP" , aGravaT2F[nI,1] )
		oModel:LoadValue( "MODEL_T2F", "T2F_TPDEP" , aGravaT2F[nI,2] )
		oModel:LoadValue( "MODEL_T2F", "T2F_NOMDEP", aGravaT2F[nI,3] )
		oModel:LoadValue( "MODEL_T2F", "T2F_DTNASC", aGravaT2F[nI,4] )
		oModel:LoadValue( "MODEL_T2F", "T2F_CPFDEP", aGravaT2F[nI,5] )
		oModel:LoadValue( "MODEL_T2F", "T2F_DEPIRF", aGravaT2F[nI,6] )
		oModel:LoadValue( "MODEL_T2F", "T2F_DEPSFA", aGravaT2F[nI,7] )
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
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "E" )
	oModel:LoadValue( "MODEL_C9V", "C9V_ATIVO", "1" )
	
	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_C9V', 'C9V' )	
	EndIf
	
	FwFormCommit( oModel )
	TAFAltStat( 'C9V',"6" )
	
End Transaction

Return ( .T. )

//---------------------------------------------------------------------
/*/{Protheus.doc} xTafTransf
Funcao que inativa o trabalhador original e grava o ID entre eles

@author fabio.santana
@since 23/04/2018
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function xTafTransf( cChaveOri, nIndPos, cChaveAtu )

Local aAreaC9V := C9V->(GetArea())

Default cChaveOri  := ""
Default cChaveAtu  := ""
Default nIndPos	   := 1

("C9V")->( DbSetOrder( nIndPos ) )
If ("C9V")->( MsSeek( cChaveOri) )
	RecLock("C9V",.F.)
	C9V->C9V_IDTRAN := cChaveAtu + '1'
	C9V->C9V_ATIVO := '2'
	MsUnlock()
EndIf

RestArea(aAreaC9V)

Return Nil
