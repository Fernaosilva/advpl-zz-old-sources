#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA278.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA278

Cadastro MVC de Admissao

@author Felipe C. Seolin / Rodrigo Aguilar
@since 25/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA278()

Local oBrw := FwMBrowse():New()

oBrw:SetDescription( STR0001 ) //"Admissão do Trabalhador"
oBrw:SetAlias( "C9V" )
oBrw:SetMenuDef( "TAFA278" )
oBrw:SetFilterDefault( "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2200'" )
oBrw:AddLegend( "C9V_EVENTO == 'I' ", "GREEN" , STR0002) //"Registro Incluído"
oBrw:AddLegend( "C9V_EVENTO == 'A' ", "YELLOW", STR0003) //"Registro Alterado"
oBrw:AddLegend( "C9V_EVENTO == 'E' ", "RED"   , STR0004) //"Registro Excluído"

oBrw:Activate()

Return ( Nil )

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Felipe C. Seolin / Rodrigo Aguilar
@since 25/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "" , "TAF278XML" , "1" }, { "" , "TAF278Vld" , "2" }, { "" , "xFunHisAlt( 'C9V' , 'TAFA278' )", "3" } }

Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.TAFA278' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA278" , , aFuncao ) 
EndIf

Return( aRotina )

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
Local oStruCMG := FwFormStruct( 1, "CMG" )
Local oStruCRQ := FwFormStruct( 1, "CRQ" )
Local oModel   := MpFormModel():New( "TAFA278",,{|oModel| ValidModel(oModel)},{ |oModel| SaveModel( oModel ) } )

//Indica se o Model devera ser validado quando realizada operações
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC9V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruC9Y:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCUP:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCMG:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCRQ:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })	
EndIf

//C9V - Informações genéricas do funcionário
oModel:AddFields( "MODEL_C9V", /*cOwner*/, oStruC9V )

//CUP - Cadastro Inicial do Vínculo
oModel:AddFields( "MODEL_CUP", "MODEL_C9V", oStruCUP )

//C9Y - Cadastro de Dependentes
oModel:AddGrid( "MODEL_C9Y", "MODEL_C9V", oStruC9Y )
oModel:GetModel( "MODEL_C9Y" ):SetOptional( .T. )
oModel:GetModel( "MODEL_C9Y" ):SetUniqueLine( { "C9Y_IDDEP" } )

//CMG - Descrição da Atividade Desempenhada
oModel:AddGrid( "MODEL_CMG", "MODEL_CUP", oStruCMG )
oModel:GetModel( "MODEL_CMG" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CMG" ):SetUniqueLine( { "CMG_CODSEQ" } )

//CRQ - Informações do horário contratual 
oModel:AddGrid( "MODEL_CRQ", "MODEL_CUP", oStruCRQ )
oModel:GetModel( "MODEL_CRQ" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CRQ" ):SetUniqueLine( { "CRQ_CODDIA" } )

/*-----------------------------------------------------------------------------------
Abaixo realiza-se a amarração das tabelas, no caso deste cadastro a tabela 
CUP NÃO é filha da tabela C9V, porém por questões de normalização as informações
foram desmembradas em duas tabelas, o mesmo ocorre para as tabelas CMG e CRQ, que
pelo Layout são filhas da CUP mas no TAF ficam como filhas da tabela C9V.
-------------------------------------------------------------------------------------*/
oModel:SetRelation( "MODEL_C9Y",{ { "C9Y_FILIAL", "xFilial('C9Y')" }, { "C9Y_ID", "C9V_ID" }, { "C9Y_VERSAO", "C9V_VERSAO" }, { "C9Y_NOMEVE", "C9V_NOMEVE" } },C9Y->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_CUP",{ { "CUP_FILIAL", "xFilial('CUP')" }, { "CUP_ID", "C9V_ID" }, { "CUP_VERSAO", "C9V_VERSAO" } },CUP->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_CMG",{ { "CMG_FILIAL", "xFilial('CMG')" }, { "CMG_ID", "C9V_ID" }, { "CMG_VERSAO", "C9V_VERSAO" } },CMG->( IndexKey( 1 ) ) )
oModel:SetRelation( "MODEL_CRQ",{ { "CRQ_FILIAL", "xFilial('CRQ')" }, { "CRQ_ID", "C9V_ID" }, { "CRQ_VERSAO", "C9V_VERSAO" } },CRQ->( IndexKey( 1 ) ) )

//Define a chave única de gravação das informações
oModel:GetModel("MODEL_C9V"):SetPrimaryKey( { "C9V_CPF" },  )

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

Local cCmpFil  := ""

Local nI        := 0

Local aCmpGrp   := {}

Local oModel    := FWLoadModel( "TAFA278" )
Local oView     := FWFormView():New()

Local oStruC9Y  := FWFormStruct( 2, "C9Y" )
Local oStruCUP  := FWFormStruct( 2, "CUP" )
Local oStruCMG  := FWFormStruct( 2, "CMG" )
Local oStruCRQ  := FWFormStruct( 2, "CRQ" )

Local oStruC9Va, oStruC9Vb, oStruC9Vc := Nil
Local oStruCUPa, oStruCUPb := Nil

//Seto o Model que sera utilizado no processamento
oView:SetModel( oModel )

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador
-------------------------------------------------------------------------------------*/
cGrpTra1  := "C9V_ID|C9V_VERSAO|C9V_VERANT|C9V_PROTUL|C9V_PROTPN|C9V_EVENTO|C9V_ATIVO|C9V_CPF|C9V_NOME|C9V_SEXO|C9V_RCCOR|C9V_ESTCIV|C9V_GRINST|C9V_DGRINS|"
cGrpTra2  := "C9V_DTNASC|C9V_CODPAI|C9V_DCODPA|C9V_CODUF|C9V_DCODUF|C9V_CODMUN|C9V_DCODMU|C9V_PAINAC|C9V_DPAINA|C9V_NOMMAE|C9V_NOMPAI|"
cGrpTra3  := "C9V_NIS|C9V_NRCTPS|C9V_SERCTP|C9V_UFCTPS|C9V_DUFCTP|C9V_NRRIC|C9V_OREMRI|C9V_DTEXRI|C9V_NRRG|C9V_OREMRG|C9V_DTEMRG|C9V_NRRNE|C9V_OREMRN|C9V_DTEMRN|C9V_NUMOC|C9V_OREMOC|C9V_DTEXOC|C9V_DTVLOC|C9V_NRCNH|C9V_OREMCN|C9V_DTEXCN|C9V_DTVLCN|"
cGrpTra4  := "C9V_PAIS|C9V_DPAIS|C9V_UF|C9V_DUF|C9V_MUN|C9V_DMUN|C9V_NOMCID|C9V_TPLOGR|C9V_DTPLOG|C9V_LOGRAD|C9V_NRLOG|C9V_COMLOG|C9V_BAIRRO|C9V_CEP|"
cGrpTra5  := "C9V_APOSEN|"
cGrpTra6  := "C9V_DDDFPR|C9V_FONPRC|C9V_DDDFAL|C9V_FONALT|C9V_EMAILP|C9V_EMAILA|"
cGrpTra7  := "C9V_PROTUL|"

cCmpFil   := cGrpTra1 + cGrpTra2 + cGrpTra3 + cGrpTra4 + cGrpTra5 + cGrpTra6 
oStruC9Va := FwFormStruct( 2, "C9V",{ |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes do Trabalhador

cCmpFil   := "C9V_DTCHEG|C9V_DTNATU|C9V_CASBRA|C9V_FILBRA|"
oStruC9Vb := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes de Trabalhador Estrangeiro

cCmpFil   := "C9V_DEFINT|C9V_DEFFIS|C9V_DEFMOT|C9V_DEFVIS|C9V_DEFAUD|C9V_REABIL|C9V_DEFMEN|C9V_OBSDEF|"
oStruC9Vc := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes de Deficiencias

/*-----------------------------------------------------------------------------------
							Estrutura da View do Vínculo
-------------------------------------------------------------------------------------*/
cGrpVinc1 := "CUP_MATRIC|CUP_DTADMI|CUP_TPADMI|CUP_INDADM|CUP_INDPRE|CUP_FGTSOP|CUP_DTFGTS|"
cGrpVinc6 := "CUP_CNPJEA|CUP_MATANT|CUP_DTINVI|CUP_OBSVIN|"
cGrpVinc7 := "CUP_CNPJCD|CUP_MATRCD|CUP_DTADCD|CUP_INFOCD|"
cGrpVinc8 := "CUP_CODASO|CUP_DCODAS|"

cGrpVinc1 += cGrpVinc6 + cGrpVinc7 + cGrpVinc8
oStruCUPa := FwFormStruct( 2, "CUP",{|x| AllTrim( x ) + "|" $ cGrpVinc1 } )

cGrpVinc2 := "CUP_TPREGT|CUP_TPREGP|CUP_TPREGJ|CUP_NATATV|CUP_CODCAT|CUP_DCODCA|CUP_CODFUN|CUP_DCODFU|CUP_CODCGO|CUP_DCODCG|CUP_CODCBO|CUP_DCODCB|CUP_DATAB|CUP_CNPJSD|CUP_ALVJUD|CUP_DALVJU|"
cGrpVinc3 := "CUP_VLSLFX|CUP_UNSLFX|CUP_DESSVR|"
cGrpVinc4 := "CUP_MOTCON|CUP_CPFTRS|CUP_MATSUB|"
cGrpVinc5 := "CUP_TPINSC|CUP_NRINSC|CUP_CODLOT|CUP_DCODLO|CUP_DESLOT|"
cGrpVinc9 := "CUP_TPCONT|CUP_DTTERM|CUP_QTDHJS|"

cGrpVinc2 += cGrpVinc3 + cGrpVinc4 + cGrpVinc5 + cGrpVinc9
oStruCUPb := FwFormStruct( 2, "CUP",{|x| AllTrim( x ) + "|" $ cGrpVinc2 } )

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
oStruC9Va:AddGroup( "GRP_TRABALHADOR_01", STR0006, "", 1 ) //Dados do Trabalhador
oStruC9Va:AddGroup( "GRP_TRABALHADOR_02", STR0007, "", 1 ) //Informações de Nascimento
oStruC9Va:AddGroup( "GRP_TRABALHADOR_03", STR0008, "", 1 ) //Documentos
oStruC9Va:AddGroup( "GRP_TRABALHADOR_04", STR0009, "", 1 ) //Endereço
oStruC9Va:AddGroup( "GRP_TRABALHADOR_05", STR0038, "", 1 ) //Informações sobre Aposentadoria
oStruC9Va:AddGroup( "GRP_TRABALHADOR_06", STR0010, "", 1 ) //Informações do Contato
oStruC9Va:AddGroup( "GRP_TRABALHADOR_07", STR0011, "", 1 ) //Informações de Transmissão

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

/*-----------------------------------------------------------------------------------
							Grupo de campos do Vínculo
-------------------------------------------------------------------------------------*/
oStruCUPa:AddGroup("GRP_VINCULO_01",STR0029,"",1)//Dados do Vínculo 
oStruCUPa:AddGroup("GRP_VINCULO_06",STR0030,"",1)//Informações da Sucessão de vínculo trabalhista 
oStruCUPa:AddGroup("GRP_VINCULO_07",STR0031,"",1)//Informações da Cessão de trabalhador 
oStruCUPa:AddGroup("GRP_VINCULO_08",STR0032,"",1)//Informações do Atestado de Saúde Ocupacional 

aCmpGrp := StrToKArr(cGrpVinc1,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_01")
Next nI

aCmpGrp := StrToKArr(cGrpVinc6,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_06")
Next nI

aCmpGrp := StrToKArr(cGrpVinc7,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_07")
Next nI

aCmpGrp := StrToKArr(cGrpVinc8,"|")
For nI := 1 to Len(aCmpGrp)
	oStruCUPa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_VINCULO_08")
Next nI

oStruCUPb:AddGroup("GRP_VINCULO_02",STR0033,"",1) //Dados do Contrato
oStruCUPb:AddGroup("GRP_VINCULO_09",STR0034,"",1) //Duração do Contrato
oStruCUPb:AddGroup("GRP_VINCULO_03",STR0035,"",1) //Informações de Remuneração
oStruCUPb:AddGroup("GRP_VINCULO_05",STR0036,"",1) //Informações do Local de Trabalho
oStruCUPb:AddGroup("GRP_VINCULO_04",STR0037,"",1) //Informações de Trabalho Temporário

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

/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_C9Va", oStruC9Va, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vb", oStruC9Vb, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vc", oStruC9Vc, "MODEL_C9V" )
oView:AddField( "VIEW_CUPa", oStruCUPa, "MODEL_CUP" )
oView:AddField( "VIEW_CUPb", oStruCUPb, "MODEL_CUP" )

oView:AddGrid( "VIEW_C9Y", oStruC9Y, "MODEL_C9Y" )
oView:AddIncrementField( "VIEW_C9Y", "C9Y_IDDEP" )

oView:AddGrid( "VIEW_CMG", oStruCMG, "MODEL_CMG" )
oView:AddIncrementField( "VIEW_CMG", "CMG_CODSEQ" )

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
	
oView:AddSheet("FOLDER_PRINCIPAL","ABA02",STR0017) //Vínculo 	

	oView:CreateHorizontalBox("PAINEL_VINCULO",100,,,"FOLDER_PRINCIPAL","ABA02")
	oView:CreateFolder("VINCULO","PAINEL_VINCULO")
	
	oView:AddSheet("VINCULO","ABA01",STR0018)//Informações do Vínculo 
	oView:CreateHorizontalBox("CUPa",100,,,"VINCULO","ABA01")

oView:AddSheet("VINCULO","ABA02",STR0019)//Informações do Contrato 		
	oView:CreateHorizontalBox("CUPb",80,,,"VINCULO","ABA02")

	oView:CreateHorizontalBox("TESTE",20,,,"VINCULO","ABA02")	
	oView:CreateFolder("FOLDER_PRINCIPAL_VINCULO","TESTE" )

	oView:AddSheet( "FOLDER_PRINCIPAL_VINCULO", 'ABA01', STR0020 ) //Descrição da Atividade Desempenhada
	oView:CreateHorizontalBox( 'CMG', 100,,, "FOLDER_PRINCIPAL_VINCULO", 'ABA01' ) 

	oView:AddSheet( "FOLDER_PRINCIPAL_VINCULO", 'ABA02', STR0021 ) //Informações do Horário Contratual
	oView:CreateHorizontalBox( 'CRQ', 100,,, "FOLDER_PRINCIPAL_VINCULO", 'ABA02' )

/*-----------------------------------------------------------------------------------
							Amarração para exibição das informações
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_C9Va", "C9Va" )
oView:SetOwnerView( "VIEW_C9Vb", "C9Vb" )
oView:SetOwnerView( "VIEW_C9Vc", "C9Vc" )
oView:SetOwnerView( "VIEW_CUPa", "CUPa" )
oView:SetOwnerView( "VIEW_CUPb", "CUPb" )
oView:SetOwnerView( "VIEW_C9Y", "C9Y" )
oView:SetOwnerView( "VIEW_CMG", "CMG" )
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

@Param oModel -> Modelo de dados

@Return .T.

@Author Felipe C. Seolin / Rodrigo Aguilar
@Since 25/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt    := ""
Local cProtocolo := ""
Local cVersao    := ""
Local cChvRegAnt := ""
Local cEvento	   := ""

Local nOperation := oModel:GetOperation()
Local nI         := 0

Local aGrava     := {}
Local aGravaCUP  := {}
Local aGravaC9Y  := {}
Local aGravaCRQ  := {}
Local aGravaCMG  := {}

Local oModelC9V  := Nil
Local oModelC9Y  := Nil
Local oModelCUP  := Nil
Local oModelCMG  := Nil
Local oModelCRQ  := Nil

Local lRetorno	:= .T.

Begin Transaction

	//Inclusao Manual do Evento
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( "MODEL_C9V", "C9V_VERSAO", xFunGetVer() )
		oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2200" )
		FwFormCommit( oModel )

	//Alteração ou exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE

		//Posicionando no registro para que nao ocorra erros duranteo processo de validação
	    C9V->( DbSetOrder( 2 ) )
	    If C9V->( MsSeek( xFilial( 'C9V' ) + C9V->C9V_ID + '1' ) )

			//Verifica se o evento ja foi trasmitido ao RET
		    If C9V->C9V_STATUS $ ( "2|3|4" )
				
				//Tratamento para operação de exclusão
				If nOperation == MODEL_OPERATION_DELETE	
					lRetorno := .F.	
		        
		        //Operação de Inclusão ou Alteração
		        Else
							
					//Carrego a Estrutura dos Models a serem gravados
					oModelC9V := oModel:GetModel( "MODEL_C9V" )
					oModelCUP := oModel:GetModel( "MODEL_CUP" )
					oModelC9Y := oModel:GetModel( "MODEL_C9Y" )
					oModelCMG := oModel:GetModel( "MODEL_CMG" )
					oModelCRQ := oModel:GetModel( "MODEL_CRQ" )							
	
					//Guardo as informações do registro corrente para rastro do registro
					cVerAnt     := oModelC9V:GetValue( "C9V_VERSAO" )
					cProtocolo := oModelC9V:GetValue( "C9V_PROTUL" )
					cEvento	 := oModelC9V:GetValue( "C9V_EVENTO" )
	
					//Armazeno as informações correntes do cadastro( Depois da alteração do Usuário )                         
					For nI := 1 to Len( oModelC9V:aDataModel[ 1 ] )
						Aadd( aGrava, { oModelC9V:aDataModel[ 1, nI, 1 ], oModelC9V:aDataModel[ 1, nI, 2 ] } )
					Next nI

					For nI := 1 to Len( oModelCUP:aDataModel[ 1 ] )
						Aadd( aGravaCUP, { oModelCUP:aDataModel[ 1, nI, 1 ], oModelCUP:aDataModel[ 1, nI, 2 ] } )
					Next nI
																									
					For nI := 1 to oModel:GetModel( "MODEL_C9Y" ):Length()
						oModel:GetModel( "MODEL_C9Y" ):GoLine(nI)
	
						If !oModel:GetModel( "MODEL_C9Y" ):IsDeleted()
							aAdd(aGravaC9Y,{oModelC9Y:GetValue("C9Y_IDDEP"),;
							                oModelC9Y:GetValue("C9Y_TPDEP"),;
							                oModelC9Y:GetValue("C9Y_NOMDEP"),;
							                oModelC9Y:GetValue("C9Y_DTNASC"),;
							                oModelC9Y:GetValue("C9Y_CPFDEP"),;
							                oModelC9Y:GetValue("C9Y_DEPIRF"),;
							                oModelC9Y:GetValue("C9Y_DEPSFA")})
						EndIf
					Next nI

					For nI := 1 to oModel:GetModel( "MODEL_CMG" ):Length()
						oModel:GetModel( "MODEL_CMG" ):GoLine(nI)
	
						If !oModel:GetModel( "MODEL_CMG" ):IsDeleted()
							aAdd(aGravaCMG,{oModelCMG:GetValue("CMG_CODSEQ"),;
							                	oModelCMG:GetValue("CMG_DESATV")})
						EndIf
					Next nI
					
					For nI := 1 to oModel:GetModel( "MODEL_CRQ" ):Length()
						oModel:GetModel( "MODEL_CRQ" ):GoLine(nI)
	
						If !oModel:GetModel( "MODEL_CRQ" ):IsDeleted()
							aAdd(aGravaCRQ,{oModelCRQ:GetValue("CRQ_CODDIA"),;
							                	oModelCRQ:GetValue("CRQ_CODHOR")})
						EndIf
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
					For nI := 1 to Len( aGrava )
						oModel:LoadValue( "MODEL_C9V", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
					Next nI

					For nI := 1 to Len( aGravaCUP )
						oModel:LoadValue( "MODEL_CUP", aGravaCUP[ nI, 1 ], aGravaCUP[ nI, 2 ] )
					Next nI
							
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
		            Next nI

					For nI := 1 to Len( aGravaCMG )
						If nI > 1
							oModel:GetModel( "MODEL_CMG" ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_CMG", "CMG_CODSEQ" , aGravaCMG[nI][1] )
						oModel:LoadValue( "MODEL_CMG", "CMG_DESATV" , aGravaCMG[nI][2] )
		            Next nI
		            
					For nI := 1 to Len( aGravaCRQ )
						If nI > 1
							oModel:GetModel( "MODEL_CRQ" ):AddLine()
						EndIf
						oModel:LoadValue( "MODEL_CRQ", "CRQ_CODDIA" , aGravaCRQ[nI][1] )
						oModel:LoadValue( "MODEL_CRQ", "CRQ_CODHOR" , aGravaCRQ[nI][2] )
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
					If cEvento == "E"
						oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "I" )
					Else
						oModel:LoadValue( "MODEL_C9V", "C9V_EVENTO", "A" )
					EndIf	
					
					//Realizo as alterações feitas no cadastro				
					FwFormCommit( oModel )
	
				EndIf
	
			Else
				
				/*---------------------------------------------------------
				Armazeno as informações do registro corrente 
				//para realizar alteração no rastro
				-----------------------------------------------------------*/
				cChvRegAnt := C9V->(C9V_ID + C9V_VERANT)
				
				/*---------------------------------------------------------
				Caso o evento atual do registro seja uma exclusão e a operação
				a ser realizada também seja uma exclusão é exibida uma mensagem para 
				que o usuário indique se deseja excluir esse registro ou mantê-lo 
				para posterior trasmissão ao RET
				-----------------------------------------------------------*/
				If C9V->C9V_EVENTO == "E"
	                If nOperation == MODEL_OPERATION_DELETE
						If Aviso( STR0004, STR0026, { STR0027, STR0028 }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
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
					
					//Realizo as alterações feitas no cadastro
					FwFormCommit( oModel )
					
					/*--------------------------------------------------------------------
					Caso o usuario esteja excluindo um registro que se trata de uma alteração
					ou exclusão eu seto o registro anterior novamente como ativo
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
/*/{Protheus.doc} TAF278Rul

Regras para gravacao das informacoes do registro S-2200 do E-Social

@Param
cCabec - Inicio Do Xml

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin / Rodrigo Aguilar
@since 25/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF278Rul( cCabec )

Local aRull  := {}

aAdd( aRull, { "CUP_MATRIC", cCabec + "/vinculo/matricula", "C", .F.} )
aAdd( aRull, { "CUP_DTADMI", cCabec + "/vinculo/dtAdmissao", "D", .F.} )
aAdd( aRull, { "CUP_TPADMI", cCabec + "/vinculo/tpAdmissao", "C", .F.} )
aAdd( aRull, { "CUP_INDADM", cCabec + "/vinculo/indAdmissao", "C", .F.} )
aAdd( aRull, { "CUP_INDPRE", xFunTrcSN( TAFExisTag( cCabec + "/vinculo/indPrimeiroEmprego" ) ,2),"C", .T.} )

aAdd( aRull, { "CUP_TPREGT", cCabec + "/vinculo/infoContrato/tpRegimeTrab", "C", .F.} )
aAdd( aRull, { "CUP_TPREGP", cCabec + "/vinculo/infoContrato/tpRegimePrev", "C", .F.} )
aAdd( aRull, { "CUP_TPREGJ", cCabec + "/vinculo/infoContrato/tpRegimeJor", "C", .F.} )
aAdd( aRull, { "CUP_NATATV", cCabec + "/vinculo/infoContrato/natAtividade", "C", .F.} )
aAdd( aRull, { "CUP_CODCAT", FGetIdInt( "codCateg" , "", cCabec + "/vinculo/infoContrato/codCateg"  ), "C", .T.} )
aAdd( aRull, { "CUP_CODFUN", FGetIdInt( "codFuncao", "", cCabec + "/vinculo/infoContrato/codFuncao" ), "C", .T.} )
aAdd( aRull, { "CUP_CODCGO", FGetIdInt( "codCargo" , "", cCabec + "/vinculo/infoContrato/codCargo"  ), "C", .T.} )
aAdd( aRull, { "CUP_CODCBO", FGetIdInt( "codCBO" , "", cCabec + "/vinculo/infoContrato/codCBO"  ), "C", .T.} )
aAdd( aRull, { "CUP_DATAB ", cCabec + "/vinculo/infoContrato/dataBase", "C", .F.} )

aAdd( aRull, { "CUP_VLSLFX", cCabec + "/vinculo/infoContrato/remuneracao/vlrSalFixo", "N", .F.} )
aAdd( aRull, { "CUP_UNSLFX", cCabec + "/vinculo/infoContrato/remuneracao/unidSalFixo", "C", .F.} )
aAdd( aRull, { "CUP_DESSVR", cCabec + "/vinculo/infoContrato/remuneracao/descSalVariavel", "C", .F.} )

aAdd( aRull, { "CUP_TPCONT", cCabec + "/vinculo/infoContrato/duracao/tpContrato", "C", .F.} )
aAdd( aRull, { "CUP_DTTERM", cCabec + "/vinculo/infoContrato/duracao/dtTermino" , "D", .F.} )

aAdd( aRull, { "CUP_MOTCON", cCabec + "/vinculo/infoContrato/trabTemporario/motivoContratacao", "C", .F. } )
aAdd( aRull, { "CUP_CPFTRS", cCabec + "/vinculo/infoContrato/trabTemporario/ideTrabSubstituido/cpfTrabSubstituido", "C", .F. } )
aAdd( aRull, { "CUP_MATSUB", cCabec + "/vinculo/infoContrato/trabTemporario/ideTrabSubstituido/matricTrabSubstituido", "C", .F. } )

aAdd( aRull, { "CUP_TPINSC", cCabec + "/vinculo/infoContrato/localTrabalho/tpInscricao", "C", .F. } )
aAdd( aRull, { "CUP_NRINSC", cCabec + "/vinculo/infoContrato/localTrabalho/nrInscricao", "C", .F. } )
aAdd( aRull, { "CUP_CODLOT", FGetIdInt( "codLotacao", "", cCabec + "/vinculo/infoContrato/localTrabalho/codLotacao" ), "C", .T. } )
aAdd( aRull, { "CUP_DESLOT", cCabec + "/vinculo/infoContrato/localTrabalho/descComplementar", "C", .F. } )

aAdd( aRull, { "CUP_QTDHJS", cCabec + "/vinculo/infoContrato/horContratual/qtdHoras","N", .F.} )

aAdd( aRull, { "CUP_CNPJSD", cCabec + "/vinculo/infoContrato/filiacaoSindical/cnpjSindTrabalhador","C", .F.} )

aAdd( aRull, { "CUP_ALVJUD", FGetIdInt( "", "nrProcJud", "J", cCabec + "/vinculo/infoContrato/alvaraJudicial/nrProcJud" ),"C", .T.} )

aAdd( aRull, { "CUP_FGTSOP", xFunTrcSN( TAFExisTag( cCabec + "/vinculo/FGTS/optanteFGTS" ) ,2), "C", .T. } )
aAdd( aRull, { "CUP_DTFGTS", cCabec + "/vinculo/FGTS/dtOpcaoFGTS", "D", .F. } )

aAdd( aRull, { "CUP_CNPJEA", cCabec + "/vinculo/sucessaoVinc/cnpjEmpregadorAnterior", "C", .F. } )
aAdd( aRull, { "CUP_MATANT", cCabec + "/vinculo/sucessaoVinc/matriculaAnterior", "C", .F. } )
aAdd( aRull, { "CUP_DTINVI", cCabec + "/vinculo/sucessaoVinc/dtInicioVinculo", "D", .F. } )
aAdd( aRull, { "CUP_OBSVIN", cCabec + "/vinculo/sucessaoVinc/observacao", "M", .F. } )

aAdd( aRull, { "CUP_CNPJCD", cCabec + "/vinculo/cessaoTrab/cnpjCedente", "C", .F. } )
aAdd( aRull, { "CUP_MATRCD", cCabec + "/vinculo/cessaoTrab/matriculaCedente", "C", .F. } )
aAdd( aRull, { "CUP_DTADCD", cCabec + "/vinculo/cessaoTrab/dtAdmissaoCedente", "D", .F. } )
aAdd( aRull, { "CUP_INFOCD", cCabec + "/vinculo/cessaoTrab/infoOnus", "C", .F. } )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF278Grv    

Funcao de gravacao para atender o registro S-2200

@Param:
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP para onde as informacoes deverao ser importadas
oXML -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )

@Return
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao

@author Felipe C. Seolin / Rodrigo Aguilar
@since 25/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF278Grv( cLayout, nOpc, cFilEv, oXML )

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

Local cCabec      := "/eSocial/evtAdmissao"
Local cC9YPath    := ""
Local cCMGPath    := ""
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
aAdd( aChave, {"C", "C9V_CPF"   ,cCabec + "/trabalhador/cpfTrab"  , .F. } )
aAdd( aChave, {"C", "C9V_NOMEVE" ,"S2200"  , .T. } )

Begin Transaction
	
	//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
	aRulesCad := FRulCad( cCabec )
	
	//Carrego array com os campos De/Para de gravacao das informacoes ( Vínculo )
	aRulesVinc := TAF278Rul( cCabec )	

	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( "C9V", 4, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA278", cCmpsNoUpd , , , , cMatTrab  )

						
			//Caso se trate de uma inclusão gravo o evento na tabela C9V 
			If nOpc == 3
				oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2200" )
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
				
				//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Cadastro de Descrição da Atividade )
				cCMGPath := cCabec + "vinculo/infoContrato/infoAtivDesemp/descAtividade[1]" 

				If nOpc == 4 .and. oDados:XPathHasNode( cCMGPath )
					For nJ := 1 to oModel:GetModel( "MODEL_CMG" ):Length()
						oModel:GetModel( "MODEL_CMG" ):GoLine(nJ)
						oModel:GetModel( "MODEL_CMG" ):DeleteLine()
					Next nJ
				EndIf
				
				//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Descrição da Atividade )
				nJ := 1
				While oDados:XPathHasNode( cCabec + "vinculo/infoContrato/infoAtivDesemp/descAtividade[" + cValToChar(nJ)+ "]" )
					If nOpc == 4 .or. nJ > 1
						oModel:GetModel( "MODEL_CMG" ):lValid:= .T.
						oModel:GetModel( "MODEL_CMG" ):AddLine()
					EndIf

					oModel:LoadValue( "MODEL_CMG", "CMG_CODSEQ" , StrZero(nJ,6) )
 					oModel:LoadValue( "MODEL_CMG", "CMG_DESATV", FTafGetVal( cCabec + "vinculo/infoContrato/infoAtivDesemp/descAtividade[" + cValToChar(nJ)+ "]/descAtivDesemp", "C", .F., @aIncons, .F. ) )

					nJ ++
				EndDo	
				
				//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Cadastro de Hora Contratual )
				cCRQPath := cCabec + "vinculo/infoContrato/horContratual/horario[1]" 

				If nOpc == 4 .and. oDados:XPathHasNode( cCRQPath )
					For nJ := 1 to oModel:GetModel( "MODEL_CRQ" ):Length()
						oModel:GetModel( "MODEL_CRQ" ):GoLine(nJ)
						oModel:GetModel( "MODEL_CRQ" ):DeleteLine()
					Next nJ
				EndIf							

				//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Hora Contratual )
				nJ := 1
				While oDados:XPathHasNode( cCabec + "vinculo/infoContrato/horContratual/horario[" + cValToChar(nJ)+ "]" )
					If nOpc == 4 .or. nJ > 1
						oModel:GetModel( "MODEL_CRQ" ):lValid:= .T.
						oModel:GetModel( "MODEL_CRQ" ):AddLine()
					EndIf
				
 					oModel:LoadValue( "MODEL_CRQ", "CRQ_CODDIA", FTafGetVal( cCabec + "vinculo/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/dia", "C", .F., @aIncons, .F. ) )
					oModel:LoadValue( "MODEL_CRQ", "CRQ_CODHOR" , FTafGetVal( FGetIdInt( "codHorContratual", "", cCabec + "vinculo/infoContrato/horContratual/horario[" + cValToChar(nJ) + "]/codHorContratual"), "C", .T., @aIncons, .F. ) ) 					

					nJ ++
				EndDo		
				
			EndIf

			//Efetiva a operacao desejada
			FWFormCommit( oModel )
			lRet := .T.

			oModel:DeActivate()
			
			oModel := FWLoadModel( "TAFA278" )
			oModel:SetOperation( 4 )
			oModel:Activate()	
			
			//Busco a Data da Aso e o CPF do Funcionario para realizar a Integração
			dDtAso  := FTafGetVal( cCabec + "/vinculo/ASO/dtAso", "D", , {}, , ,  )
			cCpf    := FTafGetVal( cCabec + "/trabalhador/cpfTrab", , , {}, , ,  )
	 
	 		//Verifica se as informações obrigatórias foram informadas
			If !Empty( cCpf ) .And. !Empty( dDtAso )
				
				//Busco pelo Trabalhador Admitido ( S-2200 ) no cadastro através do CPF
				C9V->( DbSetOrder( 4 ) )
				If C9V->( MsSeek( xFilial( "C9V" ) + Padr( cCpf, TamSx3( "C9V_CPF" )[1] ) + "S2200" + "1"  ) )
					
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

Local cXml    := ""
Local cReg    := "Admissao"
Local cLayout := "2200"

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
/*/{Protheus.doc} TAF278Vld

Validacao dos dados do registro posicionado, verificando inconsistencias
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

Default lJob := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C9V->( Recno() )

//Posiciono no vinculo referente ao trabalhador
CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )

If !lValida
	aAdd( aLogErro, { "C9V", "000305", "C9V", nRecno } ) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	FVldCab( @aLogErro )

	//A regra "REGRA_EXIBE_ALERTA_EVENTO_FORA_DO_PRAZO" foi desabilitada pois se trata apenas da emissao de avisos.
	//aDadosUtil := { "ADMISSAO", "CUP_DTADMI" }
	//xVldRegra( "CUP", "REGRA_EXIBE_ALERTA_EVENTO_FORA_DO_PRAZO", @aLogErro, { aDadosUtil } )

	aDadosUtil := { "CUP_DTADMI", "CUP" }
	xVldRegra( "C9V", "REGRA_ADMISSAO_POSTERIOR_INICIO_ESOCIAL", @aLogErro, { aDadosUtil }, "C9V" )

	FVldTrab( @aLogErro, nRecno )

	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif( Len( aLogErro ) > 0, "1", "0" )

	If RecLock( "C9V", .F. )
		C9V->C9V_STATUS := cStatus
		C9V->( MsUnlock() )
	EndIf

EndIf

//Nao apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr( aLogErro )
EndIf

Return( aLogErro )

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