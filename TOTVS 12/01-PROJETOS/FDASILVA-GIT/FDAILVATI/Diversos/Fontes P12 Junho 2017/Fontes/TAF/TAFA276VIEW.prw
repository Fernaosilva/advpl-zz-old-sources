#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA276VIEW.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View Auxiliar criado para a inclusão de alteração contratual ( TAFA275 )

@return oView - Objeto da View MVC

@author Rodrigo Aguilar
@since 29/01/2014
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local cGrpVinc1 := ""
Local cGrpVinc2 := ""
Local cGrpVinc3 := ""
Local cGrpVinc4 := ""
Local cGrpVinc5 := ""
Local cCmpFil   := ""
Local cGrpC9V   := ""

Local nI        := 0

Local lBtnOk   := .F.	

Local aCmpGrp   := {}

Local oModel    := FWLoadModel( "TAFA276" )
Local oView     := FWFormView():New()

Local oStruCMG  := FWFormStruct( 2, "CMG" )
Local oStruCRQ  := FWFormStruct( 2, "CRQ" )

Local oStruCUP, oStruC9V := Nil

oView:SetModel( oModel )

cGrpC9V := "C9V_DTALT|C9V_CPF|"
oStruC9V := FwFormStruct( 2, "C9V",{|x| AllTrim( x ) + "|" $ cGrpC9V } )

oStruC9V:AddGroup( "GRP_DTALT", STR0001, "", 1 ) //"Informações de Alteração"

aCmpGrp := StrToKarr( cGrpC9V, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC9V:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_DTALT" )
Next nI

cGrpVinc1 := "CUP_MATRIC|CUP_TPREGT|CUP_TPREGP|CUP_TPREGJ|CUP_NATATV|CUP_CODCAT|CUP_DCODCA|CUP_CODFUN|CUP_DCODFU|CUP_CODCGO|CUP_DCODCG|CUP_CODCBO|CUP_DCODCB|CUP_DATAB|CUP_CNPJSD|CUP_ALVJUD|CUP_DALVJU|"
cGrpVinc2 := "CUP_VLSLFX|CUP_UNSLFX|CUP_DESSVR|"
cGrpVinc3 := "CUP_MOTCON|CUP_CPFTRS|CUP_MATSUB|"
cGrpVinc4 := "CUP_TPINSC|CUP_NRINSC|CUP_CODLOT|CUP_DCODLO|CUP_DESLOT|"
cGrpVinc5 := "CUP_TPCONT|CUP_DTTERM|CUP_QTDHJS|"

cGrpVinc1 += cGrpVinc2 + cGrpVinc3 + cGrpVinc4 + cGrpVinc5
oStruCUP := FwFormStruct( 2, "CUP",{|x| AllTrim( x ) + "|" $ cGrpVinc1 } )

oStruCUP:AddGroup( "GRP_VINCULO_01", STR0002, "", 1 ) //"Dados do Contrato" 
oStruCUP:AddGroup( "GRP_VINCULO_02", STR0003, "", 1 ) //"Duração do Contrato" 
oStruCUP:AddGroup( "GRP_VINCULO_03", STR0004, "", 1 ) //"Informações de Remuneração"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        
oStruCUP:AddGroup( "GRP_VINCULO_04", STR0005, "", 1 ) //"Informações de Trabalho Temporário"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
oStruCUP:AddGroup( "GRP_VINCULO_05", STR0006, "", 1 ) //"Informações do Local de Trabalho"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  

aCmpGrp := StrToKarr( cGrpVinc1, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUP:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_01" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc2, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUP:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_03" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc3, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUP:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_04" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc4, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUP:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_05" )
Next nI

aCmpGrp := StrToKarr( cGrpVinc5, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUP:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_VINCULO_02" )
Next nI

oView:AddField( "VIEW_CUP", oStruCUP, "MODEL_CUP" )
oView:AddField( "VIEW_C9V", oStruC9V, "MODEL_C9V" )
oView:AddGrid( "VIEW_CMG", oStruCMG, "MODEL_CMG" )
oView:AddGrid( "VIEW_CRQ", oStruCRQ, "MODEL_CRQ" )

oView:AddIncrementField( "VIEW_CMG", "CMG_CODSEQ" )

oView:CreateHorizontalBox( "PAINEL_PRINCIPAL", 100 )
oView:CreateFolder( "FOLDER_PRINCIPAL", "PAINEL_PRINCIPAL" )
	
oView:AddSheet( "FOLDER_PRINCIPAL", "ABA01", STR0007 ) //"Vínculo - Informações do Contrato " 	

oView:CreateHorizontalBox( "C9V", 10, , , "FOLDER_PRINCIPAL" , "ABA01" )	 		
oView:CreateHorizontalBox( "CUP", 70, , , "FOLDER_PRINCIPAL" , "ABA01" )

oView:CreateHorizontalBox( "GRIDS", 20, , , "FOLDER_PRINCIPAL", "ABA01" )	
oView:CreateFolder( "FOLDER_PRINCIPAL_VINCULO" , "GRIDS" )

oView:AddSheet( "FOLDER_PRINCIPAL_VINCULO", 'ABA01', STR0008 ) //"Descrição da Atividade Desempenhada" 
oView:CreateHorizontalBox( 'CMG', 100,,, "FOLDER_PRINCIPAL_VINCULO", 'ABA01' ) 

oView:AddSheet( "FOLDER_PRINCIPAL_VINCULO", 'ABA02', STR0009 ) //"Informações do Horário Contratual"
oView:CreateHorizontalBox( 'CRQ', 100,,, "FOLDER_PRINCIPAL_VINCULO", 'ABA02' )

oView:SetOwnerView( "VIEW_CUP", "CUP" )
oView:SetOwnerView( "VIEW_C9V", "C9V" )
oView:SetOwnerView( "VIEW_CMG", "CMG" )
oView:SetOwnerView( "VIEW_CRQ", "CRQ" )

lPainel := Iif( Type( "lPainel" ) == "U", .F., lPainel )

If !lPainel
	aButtons := {}
	aAdd( aButtons , { 1 , .T. , { | o | nOpca := 1 , lBtnOk := .T., o:oWnd:End() } } )
	aAdd( aButtons , { 2 , .T. , { | o | nOpca := 2 , lBtnOk := .F., o:oWnd:End() } } )
	PergTAF( 'TAFA276' ,  STR0012, { STR0013 }, aButtons, {|| FVldFunc( @lExistAlt, lBtnOk ) } ) //"Inclusão da Alteração de Funcionários"#"Informe o CPF do trabalhador a ser alterado:"

	If !lExistAlt
	// Cancela a ativação da view.
		oView:SetViewCanActivate( { || .F. } )
	EndIf
Else
	lExistAlt := .T.
EndIf

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

Return( oView )