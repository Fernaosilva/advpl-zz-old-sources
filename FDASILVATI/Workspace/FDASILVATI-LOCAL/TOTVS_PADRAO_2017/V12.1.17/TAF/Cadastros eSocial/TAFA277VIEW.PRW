#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA277VIEW.CH"

//---------------------------------------------------------------------

/*/{Protheus.doc} ViewDef

View Auxiliar criado para a inclusao de alteracao contratual ( TAFA277 )

@return oView - Objeto da View MVC

@author Felipe C. Seolin
@since 03/02/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local oModel   as object
Local oView    as object
Local oStruC9V as object
Local oStruCUU as object
Local cCmpFil  as char
Local cCmpTSV1 as char
Local cCmpTSV2 as char
Local cCmpTSV3 as char
Local cCmpTSV4 as char
Local cCmpTSV5 as char
Local cCmpTSV6 as char
Local cCmpTSV7 as char
Local nI       as numeric
Local aCmpGrp  as array
Local lBtnOk   as logical

oModel   := FWLoadModel( "TAFA277" )
oView    := FWFormView():New()
oStruC9V := Nil
oStruCUU := Nil
cCmpFil  := ""
cCmpTSV1 := ""
cCmpTSV2 := ""
cCmpTSV3 := ""
cCmpTSV4 := ""
cCmpTSV5 := ""
cCmpTSV6 := ""
cCmpTSV7 := ""
nI       := 0
aCmpGrp  := {}
lBtnOk   := .F.

oView:SetModel( oModel )

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
cCmpFil := "C9V_CPF|C9V_NIS|C9V_DTALT|"
oStruC9V := FwFormStruct( 2, "C9V", { |x| AllTrim( x ) + "|" $ cCmpFil } )

oStruC9V:AddGroup( "GRP_DTALT", STR0001, "", 1 ) //"Identificação"

aCmpGrp := StrToKarr( cCmpFil, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC9V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_DTALT" )
Next nI

/*-----------------------------------------------------------------------------------
					Grupo de campos das Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
//cCmpTSV1 := "CUU_CATAV|CUU_DCATAV|CUU_NATATV|"
cCmpTSV1 := "CUU_NATATV|"
cCmpTSV2 := "CUU_CARCI|CUU_DCARCI|CUU_FUNCI|CUU_DFUNCI|"
cCmpTSV3 := "CUU_VLSLCI|CUU_UNSLCI|CUU_DSVRCI|"
cCmpTSV4 := "CUU_NATEES|CUU_NIVEES|CUU_AREAES|CUU_NRAPES|CUU_VLBLES|CUU_DTTEES|"
cCmpTSV5 := "CUU_CNPEES|CUU_NOMEES|CUU_LOGEES|CUU_NLGEES|CUU_BAREES|CUU_CEPES|CUU_MUNES|CUU_DMUNES|CUU_UFES|CUU_DUFES|"
cCmpTSV6 := "CUU_CNPAES|CUU_NOMAES|CUU_LOGAES|CUU_NLGAES|CUU_BARAES|CUU_CEPAES|CUU_MUNAES|CUU_DMUNAE|CUU_UFAES|CUU_DUFAES|"
cCmpTSV7 := "CUU_CPFCES|CUU_NOMCES|"


cCmpFil := cCmpTSV1 + cCmpTSV2 + cCmpTSV3 + cCmpTSV4 + cCmpTSV5 + cCmpTSV6 + cCmpTSV7
oStruCUU := FwFormStruct( 2, "CUU", { |x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
				Grupo de campos do Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
oStruCUU:AddGroup( "GRP_TSV_01", STR0002, "", 1 ) //"Informações de Alteração"	
oStruCUU:AddGroup( "GRP_TSV_02", STR0003, "", 1 ) //"Cargo e Função do trabalhador"
oStruCUU:AddGroup( "GRP_TSV_03", STR0004, "", 1 ) //"Remuneração"
oStruCUU:AddGroup( "GRP_TSV_04", STR0005, "", 1 ) //"Dados do Estagiário"
oStruCUU:AddGroup( "GRP_TSV_05", STR0006, "", 1 ) //"Instituição de Ensino"
oStruCUU:AddGroup( "GRP_TSV_06", STR0007, "", 1 ) //"Agente de Integração"
oStruCUU:AddGroup( "GRP_TSV_07", STR0008, "", 1 ) //"Supervisor do Estágio"

aCmpGrp := StrToKArr( cCmpTSV1, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUU:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_01" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV2, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUU:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_02" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV3, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUU:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_03" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV4, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUU:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_04" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV5, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUU:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_05" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV6, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUU:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_06" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV7, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUU:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_07" )
Next nI

/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_C9V", oStruC9V, "MODEL_C9V" )
oView:AddField( "VIEW_CUU", oStruCUU, "MODEL_CUU" )

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox( "PAINEL_PRINCIPAL", 100 )
oView:CreateFolder( "FOLDER_PRINCIPAL", "PAINEL_PRINCIPAL" )

oView:AddSheet( "FOLDER_PRINCIPAL", "ABA01", STR0009 ) //"Sem Vínculo - Informações do Contrato"

oView:CreateHorizontalBox( "C9V", 10, , , "FOLDER_PRINCIPAL" , "ABA01" )
oView:CreateHorizontalBox( "CUU", 90, , , "FOLDER_PRINCIPAL" , "ABA01" )

/*-----------------------------------------------------------------------------------
						Amarracao para exibicao das informacoes
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_C9V", "C9V" )
oView:SetOwnerView( "VIEW_CUU", "CUU" )

lPainel := Iif( Type( "lPainel" ) == "U", .F., lPainel )

If !lPainel
	aButtons := {}
	aAdd( aButtons, { 1 , .T. , { |o| nOpca := 1, lBtnOk := .T., o:oWnd:End() } } )
	aAdd( aButtons, { 2 , .T. , { | o | nOpca := 2 , lBtnOk := .F., o:oWnd:End() } } )
	PergTAF( "TAFA277", STR0011, { STR0010 }, aButtons, { || FVldFunc( @lExistAlt, lBtnOk ) } ) //"Inclusão da Alteração de Trabalhadores" #"Confirmar"

	If !lExistAlt
		// Cancela a ativação da view.
		oView:SetViewCanActivate( { || .F. } )
	EndIf
Else
	lExistAlt := .T.
EndIf

oStruT0F:RemoveField("T0F_VERANT")
oStruT0F:RemoveField("T0F_PROTPN")
///Tratamento para que alguns campos de controle interno não sejam exibidos na tela
//lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

Return( oView )
