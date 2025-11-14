#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
//#INCLUDE "TAFA277VIEW.CH"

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

Local oModel   := FWLoadModel( "TAFA277" )
Local oView    := FWFormView():New()
Local oStruC9V := Nil
Local oStruCUU := Nil
Local cCmpFil  := ""
Local cCmpTSV1 := ""
Local cCmpTSV2 := ""
Local cCmpTSV3 := ""
Local nI       := 0
Local aCmpGrp  := {}
Local lBtnOk   := .F.

oView:SetModel( oModel )

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
cCmpFil := "C9V_CPF|C9V_DTALT|"
oStruC9V := FwFormStruct( 2, "C9V", { |x| AllTrim( x ) + "|" $ cCmpFil } )

oStruC9V:AddGroup( "GRP_DTALT", "Informações de Alteração", "", 1 ) //"Informações de Alteração"

aCmpGrp := StrToKarr( cCmpFil, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC9V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_DTALT" )
Next nI

/*-----------------------------------------------------------------------------------
					Grupo de campos das Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
cCmpTSV1 := "CUU_CATCI|CUU_DCATCI|CUU_CARCI|CUU_DCARCI|CUU_FUNCI|CUU_DFUNCI|CUU_CBOCI|CUU_DCBOCI|CUU_VLSLCI|CUU_UNSLCI|CUU_DSVRCI|"
cCmpTSV2 := "CUU_CARSP|CUU_DCARSP|CUU_FUNSP|CUU_DFUNSP|CUU_CBOSP|CUU_DCBOSP|CUU_VLSLSP|CUU_UNSLSP|CUU_DSVRSP|"
cCmpTSV3 := "CUU_NATEES|CUU_NIVEES|CUU_AREAES|CUU_NRAPES|CUU_VLBLES|CUU_DTTEES|CUU_CNPEES|CUU_NOMEES|CUU_LOGEES|CUU_NLGEES|CUU_BAREES|CUU_CEPES|CUU_UFES|CUU_DUFES|CUU_MUNES|CUU_DMUNES|CUU_CNPAES|CUU_NOMAES|CUU_LOGAES|CUU_NLGAES|CUU_BARAES|CUU_CEPAES|CUU_UFAES|CUU_DUFAES|CUU_MUNAES|CUU_DMUNAE|CUU_CPFCES|CUU_NOMCES|"

cCmpFil := cCmpTSV1 + cCmpTSV2 + cCmpTSV3
oStruCUU := FwFormStruct( 2, "CUU", { |x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
				Grupo de campos do Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
oStruCUU:AddGroup( "GRP_TSV_01", "Contribuinte Individual", "", 1 ) //"Contribuinte Individual"
oStruCUU:AddGroup( "GRP_TSV_02", "Servidor Público", "", 1 ) //"Servidor Público"
oStruCUU:AddGroup( "GRP_TSV_03", "Estagiário", "", 1 ) //"Estagiário"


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

oView:AddSheet( "FOLDER_PRINCIPAL", "ABA01", "Sem Vínculo - Informações do Contrato" ) //"Sem Vínculo - Informações do Contrato"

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
	PergTAF( "TAFA277", "Inclusão da Alteração de Trabalhadores", { "Confirmar" }, aButtons, { || FVldFunc( @lExistAlt, lBtnOk ) } ) //"Inclusão da Alteração de Trabalhadores" #"Confirmar"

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