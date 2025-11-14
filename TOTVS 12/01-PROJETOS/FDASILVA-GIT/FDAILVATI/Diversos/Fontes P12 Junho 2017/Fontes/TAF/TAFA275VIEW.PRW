#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA275VIEW.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@Return oView - Objeto da View MVC

@author Felipe C. Seolin / Rodrigo Aguilar
@since 23/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local cCmpFil   := ""

Local nI        := 0
Local lSelFunc  := .F.
Local lBtnOk    := .F.
Local aCmpGrp   := {}

Local oModel    := FWLoadModel( "TAFA275" )
Local oView     := FWFormView():New()

Local oStruC9V  := FwFormStruct( 1, "C9V" )
Local oStruC9Y  := FWFormStruct( 2, "C9Y" )

Local oStruC9Va, oStruC9Vb, oStruC9Vc := Nil

//Seto o Model que sera utilizado no processamento
oView:SetModel( oModel )

oView:SetCloseOnOk( { || .T. } )

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador
-------------------------------------------------------------------------------------*/
cGrpTra1  := "C9V_VERSAO|C9V_VERANT|C9V_PROTUL|C9V_PROTPN|C9V_EVENTO|C9V_ATIVO|C9V_DTALT|C9V_CPF|C9V_NOME|C9V_SEXO|C9V_RCCOR|C9V_ESTCIV|C9V_GRINST|C9V_DGRINS|"
cGrpTra2  := "C9V_DTNASC|C9V_CODPAI|C9V_DCODPA|C9V_CODUF|C9V_DCODUF|C9V_CODMUN|C9V_DCODMU|C9V_PAINAC|C9V_DPAINA|C9V_NOMMAE|C9V_NOMPAI|"
cGrpTra3  := "C9V_NIS|C9V_NRCTPS|C9V_SERCTP|C9V_UFCTPS|C9V_DUFCTP|C9V_NRRIC|C9V_OREMRI|C9V_DTEXRI|C9V_NRRG|C9V_OREMRG|C9V_DTEMRG|C9V_NRRNE|C9V_OREMRN|C9V_DTEMRN|C9V_NUMOC|C9V_OREMOC|C9V_DTEXOC|C9V_DTVLOC|C9V_NRCNH|C9V_DTEXCN|C9V_DTVLCN|"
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
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
oStruC9Va:AddGroup( "GRP_TRABALHADOR_01", STR0001, "", 1 ) //Dados do Trabalhador
oStruC9Va:AddGroup( "GRP_TRABALHADOR_02", STR0002, "", 1 ) //Informações de Nascimento
oStruC9Va:AddGroup( "GRP_TRABALHADOR_03", STR0003, "", 1 ) //Documentos
oStruC9Va:AddGroup( "GRP_TRABALHADOR_04", STR0004, "", 1 ) //Endereço
oStruC9Va:AddGroup( "GRP_TRABALHADOR_05", STR0014, "", 1 ) //Informações sobre Aposentadoria
oStruC9Va:AddGroup( "GRP_TRABALHADOR_06", STR0005, "", 1 ) //Informações do Contato
oStruC9Va:AddGroup( "GRP_TRABALHADOR_07", STR0006, "", 1 ) //Informações de Transmissão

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
							Esrutura da View
-------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_C9Va", oStruC9Va, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vb", oStruC9Vb, "MODEL_C9V" )
oView:AddField( "VIEW_C9Vc", oStruC9Vc, "MODEL_C9V" )

oView:AddGrid( "VIEW_C9Y", oStruC9Y, "MODEL_C9Y" )
oView:AddIncrementField( "VIEW_C9Y", "C9Y_IDDEP" )

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox("PAINEL_PRINCIPAL",100)
oView:CreateFolder("FOLDER_PRINCIPAL","PAINEL_PRINCIPAL")

oView:AddSheet("FOLDER_PRINCIPAL","ABA01",STR0007) //Trabalhador

	oView:CreateHorizontalBox("PAINEL_TRABALHADOR",100,,,"FOLDER_PRINCIPAL","ABA01")
	oView:CreateFolder("TRABALHADOR","PAINEL_TRABALHADOR")

	oView:AddSheet("TRABALHADOR","ABA01",STR0008) //Informações do Trabalhador
	oView:CreateHorizontalBox("C9Va",100,,,"TRABALHADOR","ABA01")

	oView:AddSheet("TRABALHADOR","ABA02",STR0009) //Informações de Trabalhador Estrangeiro
	oView:CreateHorizontalBox("C9Vb",100,,,"TRABALHADOR","ABA02")

	oView:AddSheet("TRABALHADOR","ABA03",STR0010) //Informações Deficiência
	oView:CreateHorizontalBox("C9Vc",100,,,"TRABALHADOR","ABA03")

	oView:AddSheet("TRABALHADOR","ABA05",STR0011 ) //Dependentes
	oView:CreateHorizontalBox("C9Y",100,,,"TRABALHADOR","ABA05")
	
/*-----------------------------------------------------------------------------------
							Amarração para exibição das informações
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_C9Va", "C9Va" )
oView:SetOwnerView( "VIEW_C9Vb", "C9Vb" )
oView:SetOwnerView( "VIEW_C9Vc", "C9Vc" )
oView:SetOwnerView( "VIEW_C9Y", "C9Y" )

lPainel := Iif( Type( "lPainel" ) == "U", .F., lPainel )

If !lPainel
	aButtons := {}
	aAdd( aButtons , { 1 , .T. , { | o | nOpca := 1 , lBtnOk := .T., o:oWnd:End() } } )
	aAdd( aButtons , { 2 , .T. , { | o | nOpca := 2 , lBtnOk := .F., o:oWnd:End() } } )
	PergTAF( 'TAFA275' , STR0012, { STR0013 }, aButtons, {|| FVldFunc( @lExistAlt, lBtnOk ) } ) //"Inclusão da Alteração de Funcionários"#"Informe o CPF do trabalhador a ser alterado:"

	If !lExistAlt
	// Cancela a ativação da view.
		oView:SetViewCanActivate( { || .F. } )
	EndIf
Else
	lExistAlt := .T.
EndIf

//Tratamento para que alguns campos de controle interno não sejam exibidos na tela
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr( @oStruC9Va, "C9V" )
EndIf

Return( oView )