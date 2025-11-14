#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
//#INCLUDE "TAFA280VIEW.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

View Auxiliar criado para a inclusao de alteracao contratual ( TAFA280 )

@return oView - Objeto da View MVC

@author Felipe C. Seolin
@since 04/02/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( "TAFA280" )
Local oView    := FWFormView():New()
Local oStruC9V := Nil
Local oStruCUU := Nil
Local oStruCMK := FWFormStruct( 2, "CMK" )
Local cCmpFil  := ""
Local cCmpTSV1 := ""
Local cCmpTSV2 := ""
Local cCmpTSV3 := ""
Local cCmpTSV4 := ""
Local cCmpTSV5 := ""
Local nI       := 0
Local aCmpGrp  := {}
Local lBtnOk   := .F.

oView:SetModel( oModel )

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador
-------------------------------------------------------------------------------------*/
cCmpFil := "C9V_CPF|"
oStruC9V := FwFormStruct( 2, "C9V", { |x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
					Grupo de campos das Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
cCmpTSV1 := "CUU_DTERAV|"
cCmpTSV2 := "CUU_DTERCI|CUU_CATCI|CUU_DCATCI|CUU_TPDDCI|CUU_DTPDDC|CUU_BCCPCI|CUU_BCIRCI|CUU_BCFGCI|CUU_BCMACI|CUU_VDCPCI|CUU_VPRVCI|CUU_VDESCI|CUU_VLIQCI|"
cCmpTSV3 := "CUU_DTTESP|"
cCmpTSV4 := "CUU_DTTEDS|"
cCmpTSV5 := "CUU_DTERES|"

cCmpFil := cCmpTSV1 + cCmpTSV2 + cCmpTSV3 + cCmpTSV4 + cCmpTSV5
oStruCUU := FwFormStruct( 2, "CUU", { |x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
oStruC9V:AddGroup( "GRP_TRABALHADOR", "Informações de Término", "", 1 ) //"Informações de Término"

cCmpFil := "C9V_CPF|"
aCmpGrp := StrToKarr( cCmpFil, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC9V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TRABALHADOR" )
Next nI

/*-----------------------------------------------------------------------------------
				Grupo de campos do Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
oStruCUU:AddGroup( "GRP_TSV_01", "Trabalhador Avulso", "", 1 ) //"Trabalhador Avulso"
oStruCUU:AddGroup( "GRP_TSV_02", "Contribuinte Individual", "", 1 ) //"Contribuinte Individual"
oStruCUU:AddGroup( "GRP_TSV_03", "Servidor Público", "", 1 ) //"Servidor Público"
oStruCUU:AddGroup( "GRP_TSV_04", "Dirigente Sindical", "", 1 ) //"Dirigente Sindical"
oStruCUU:AddGroup( "GRP_TSV_05", "Estagiário", "", 1 ) //"Estagiário"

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

/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_C9V", oStruC9V, "MODEL_C9V" )
oView:AddField( "VIEW_CUU", oStruCUU, "MODEL_CUU" )
oView:AddGrid( "VIEW_CMK", oStruCMK, "MODEL_CMK" )

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox( "PAINEL_PRINCIPAL", 100 )
oView:CreateFolder( "FOLDER_PRINCIPAL", "PAINEL_PRINCIPAL" )

oView:AddSheet( "FOLDER_PRINCIPAL", "ABA01", "Sem Vínculo - Informações do Contrato" ) //"Sem Vínculo - Informações do Contrato"

oView:CreateHorizontalBox( "C9V", 10, , , "FOLDER_PRINCIPAL" , "ABA01" )
oView:CreateHorizontalBox( "CUU", 65, , , "FOLDER_PRINCIPAL" , "ABA01" )
oView:CreateHorizontalBox( "CMK", 25, , , "FOLDER_PRINCIPAL" , "ABA01" )

/*-----------------------------------------------------------------------------------
						Amarracao para exibicao das informacoes
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_C9V", "C9V" )
oView:SetOwnerView( "VIEW_CUU", "CUU" )
oView:SetOwnerView( "VIEW_CMK", "CMK" )

lPainel := Iif( Type( "lPainel" ) == "U", .F., lPainel )

If !lPainel
	aButtons := {}
	aAdd( aButtons, { 1 , .T. , { |o| nOpca := 1, lBtnOk := .T., o:oWnd:End() } } )
	aAdd( aButtons, { 2 , .T. , { | o | nOpca := 2 , lBtnOk := .F., o:oWnd:End() } } )
	PergTAF( "TAFA280", "Inclusão de Término de Trabalhadores", { "Confirmar" }, aButtons, { || FVldFunc( @lExistAlt, lBtnOk ) } ) //"Inclusão de Término de Trabalhadores" #"Confirmar"

	If !lExistAlt
		// Cancela a ativação da view.
		oView:SetViewCanActivate( { || .F. } )
	EndIf
Else
	lExistAlt := .T.
EndIf

///Tratamento para que alguns campos de controle interno não sejam exibidos na tela
//lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

Return( oView )