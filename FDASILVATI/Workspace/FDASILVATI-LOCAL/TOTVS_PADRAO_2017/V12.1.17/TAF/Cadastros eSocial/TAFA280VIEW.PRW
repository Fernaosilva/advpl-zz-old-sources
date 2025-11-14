 #INCLUDE "PROTHEUS.CH"
 #INCLUDE "FWMVCDEF.CH"
 #INCLUDE "TAFA280VIEW.CH"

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

Local oModel    as object
Local oView     as object
Local oStruC9Va as object
Local oStruC9Vb as object
Local oStruCUUa as object
Local oStruCUUb as object
Local oStruCMK  as object
Local oStruT3I  as object
Local oStruT3J  as object
Local oStruC9J  as object
Local oStruT3H  as object
Local oStruT15  as object
Local oStruT16  as object
Local cCmpTrab1 as char
Local cCmpTrab2 as char
Local cCmpFil   as char
Local cCmpTSV1  as char
Local cCmpTSV2  as char
Local cCmpTSV3  as char
Local cCmpT15	  as char
Local cCmpT16	  as char
Local cCmpT3H	  as char
Local cCmpC9J	  as char
Local nI        as numeric
Local aCmpGrp   as array
Local lPainel   as logical
Local lBtnOk	  as logical

oModel    	:= FWLoadModel( "TAFA280" )
oView     	:= FWFormView():New()
oStruC9Va 	:= Nil
oStruC9Vb 	:= Nil
oStruCUUa 	:= Nil
oStruCUUb 	:= Nil
oStruCMK  	:= FWFormStruct( 2, "CMK" )
oStruT3I  	:= FWFormStruct( 2, "T3I" )
oStruT3J  	:= FWFormStruct( 2, "T3J" )
oStruC9J  	:= Nil
oStruT3H  	:= Nil
oStruT15  	:= Nil
oStruT16  	:= NIl
cCmpTrab1 	:= ""
cCmpTrab2 	:= ""
cCmpFil   	:= ""
cCmpTSV1  	:= ""
cCmpTSV2  	:= ""
cCmpTSV3  	:= ""
cCmpT15	:= ""
cCmpT16	:= ""
cCmpT3H	:= ""
cCmpC9J	:= ""
nI        	:= 0
aCmpGrp   	:= {}
lPainel   	:= .T.

oView:SetModel( oModel )
oView:SetContinuousForm(.T.)

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador
-------------------------------------------------------------------------------------*/

cCmpTrab1 := "C9V_CPF|"

cCmpFil   := cCmpTrab1
oStruC9Va := FwFormStruct( 2, "C9V", { |x| AllTrim( x ) + "|" $ cCmpFil } )

// Campos do folder do número do ultimo protocolo
cCmpFil := 'C9V_PROTUL|
oStruC9Vb := FwFormStruct( 2, 'C9V', {|x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
					Estrutura da View das Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
cCmpTSV1 := "CUU_DTERAV|CUU_MOTDES|CUU_DMOTDE|"
cCmpTSV2 := "CUU_DTQUA|"
cCmpTSV3 := "CUU_INDMVI|"


cCmpFil := cCmpTSV1 + cCmpTSV2
oStruCUUa := FwFormStruct( 2, "CUU", { |x| AllTrim( x ) + "|" $ cCmpFil } )

cCmpFil := cCmpTSV3
oStruCUUb := FwFormStruct( 2, "CUU", { |x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
					Estrutura da View Operadoras de Saude
-------------------------------------------------------------------------------------*/
cCmpT15  := "T15_CNPJOP|T15_REGANS|T15_VLPGTI|"
oStruT15 := FwFormStruct( 2, "T15", { |x| AllTrim( x ) + "|" $ cCmpT15 } )


/*-----------------------------------------------------------------------------------
					Estrutura da View Dependentes
-------------------------------------------------------------------------------------*/
cCmpT16  := "T16_SEQUEN|T16_TPDEP|T16_DTPDE|T16_CPFDEP|T16_NOMDEP|T16_DTNDEP|T16_VPGDEP|"
oStruT16 := FwFormStruct( 2, "T16", { |x| AllTrim( x ) + "|" $ cCmpT16 } )
oStruT16:SetProperty( "T16_SEQUEN"	, MVC_VIEW_ORDEM, "01" )

/*-----------------------------------------------------------------------------------
					Estrutura da View Processo Judiciario
-------------------------------------------------------------------------------------*/
cCmpT3H  := " T3H_TPTRIB|T3H_IDPROC|T3H_NRPROC|T3H_CODSUS|"
oStruT3H := FwFormStruct( 2, "T3H", { |x| AllTrim( x ) + "|" $ cCmpT3H } )

/*-----------------------------------------------------------------------------------
					Estrutura da View Remuneração Outra Empresa
-------------------------------------------------------------------------------------*/
cCmpC9J := "C9J_TPINSC|C9J_NRINSC|C9J_CODCAT|C9J_DCODCA|C9J_VLREMU|"
oStruC9J := FwFormStruct( 2, "C9J", { |x| AllTrim( x ) + "|" $ cCmpC9J } )

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
oStruC9Va:AddGroup( "GRP_TRABALHADOR_01", STR0002 , "", 1 ) //  "IdentIficação do Tralhador"

aCmpGrp := StrToKarr( cCmpTrab1, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruC9Va:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TRABALHADOR_01" )
Next nI

/*-----------------------------------------------------------------------------------
				Grupo de campos do Informacoes Trabalhador Sem Vinculo
-------------------------------------------------------------------------------------*/
oStruCUUa:AddGroup( "GRP_TSV_01", STR0001, "", 1 ) // "Informações de Término"
oStruCUUa:AddGroup( "GRP_TSV_02", STR0003, "", 1 ) //"Quarentena"
oStruCUUb:AddGroup( "GRP_TSV_03", STR0004, "", 1 ) //Informações de Multiplus Vínculos 


aCmpGrp := StrToKArr( cCmpTSV1, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUa:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_01" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV2, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUa:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_02" )
Next nI

aCmpGrp := StrToKArr( cCmpTSV3, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCUUb:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_TSV_03" )
Next nI

/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/

oView:AddField( "VIEW_C9Va", oStruC9Va, "MODEL_C9V")
//oView:EnableTitleView("VIEW_C9Va","Identificação do Tralhador") //"Identificação do Tralhador"

oView:AddField( "VIEW_CUUa", oStruCUUa,"MODEL_CUU")

oView:AddField( "VIEW_CUUb", oStruCUUb,"MODEL_CUU")

oView:AddGrid ( 'VIEW_T3I' , oStruT3I,  'MODEL_T3I')
oView:EnableTitleView("VIEW_T3I", STR0005) //Identificação dos demonstrativos dos pagamentos 

oView:AddGrid ( 'VIEW_C9J' , oStruC9J,  'MODEL_C9J')
oView:EnableTitleView("VIEW_C9J", STR0006) //"Remuneração de Outra Empresa"

oView:AddGrid ( 'VIEW_T3H' , oStruT3H,  'MODEL_T3H')
oView:EnableTitleView("VIEW_T3H", STR0007) //"Informações de processos judiciais do trabalhador" 

oView:AddGrid ( 'VIEW_T3J' , oStruT3J,  'MODEL_T3J')
oView:EnableTitleView("VIEW_T3J", STR0008) //"Identificação do Estabelecimento/Lotação" 

oView:AddGrid ( 'VIEW_CMK' , oStruCMK,  'MODEL_CMK')

oView:AddGrid ( 'VIEW_T15' , oStruT15,  'MODEL_T15')
oView:EnableTitleView("VIEW_T15", STR0009) //"Operadoras de Planos de Saúde"

oView:AddGrid ( 'VIEW_T16' , oStruT16,  'MODEL_T16')
oView:EnableTitleView("VIEW_T16", STR0010) //"Dependente do Plano Privado de Saúde" 
oView:AddIncrementField( 'VIEW_T16', 'T16_SEQUEN' ) 

oView:AddField("VIEW_C9Vb", oStruC9Vb, 'MODEL_C9V')


/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/

oView:CreateHorizontalBox( "PAINEL_SUPERIOR", 100 )

oView:CreateFolder( 'FOLDER_GERAL', 'PAINEL_SUPERIOR' )

oView:AddSheet( 'FOLDER_GERAL', 'ABA01', STR0011 ) //"Identificação do TSV"
oView:AddSheet( 'FOLDER_GERAL', 'ABA02', STR0012 ) //"Verbas Rescisórias" 
oView:AddSheet( 'FOLDER_GERAL', 'ABA03', STR0013 ) //"Protocolo de Transmissão" 

//Aba 1	
oView:CreateHorizontalBox( 'PAINEL_INFOIMV', 100,,, 'FOLDER_GERAL', 'ABA01' ) //"Informações do Término"/"Informações de Multiplus Vínculos"

oView:CreateFolder( 'FOLDER_INFOIMV', 'PAINEL_INFOIMV' )
	
oView:AddSheet( "FOLDER_INFOIMV", "ABA01", STR0014 ) //"Informações do Trabalhador/Término"
oView:CreateHorizontalBox( "C9Va",020,,, "FOLDER_INFOIMV" , "ABA01" )
oView:CreateHorizontalBox( "CUUa",080,,, "FOLDER_INFOIMV" , "ABA01" )

oView:AddSheet( "FOLDER_INFOIMV", "ABA02", STR0015 ) //Informações de Multiplus Vínculos
oView:CreateHorizontalBox( "CUUb",015,,, "FOLDER_INFOIMV" , "ABA02" ) //Indicador de Multiplus Vínculos
oView:CreateHorizontalBox( "C9J" ,085,,, "FOLDER_INFOIMV" , "ABA02" ) //"Remuneração de Outra Empresa"

//Aba 2
oView:CreateHorizontalBox( 'PAINEL_VR', 100,,, 'FOLDER_GERAL', 'ABA02' ) //"Informações do Término"/"Informações de Multiplus Vínculos"

oView:CreateFolder( 'FOLDER_VR', 'PAINEL_VR' )

oView:AddSheet( 'FOLDER_VR', 'ABA01', STR0016 )//"Informações de processos judiciais do trabalhador" 
oView:CreateHorizontalBox( "T3H", 100,,, "FOLDER_VR" , "ABA01" )

oView:AddSheet( 'FOLDER_VR', 'ABA02', STR0012 )//"Verbas Rescisórias" 
oView:CreateHorizontalBox( "T3I", 030,,, "FOLDER_VR" , "ABA02" ) 
oView:CreateHorizontalBox( "T3J", 030,,, "FOLDER_VR" , "ABA02" )
oView:CreateHorizontalBox("PAINEL_RUBOPE",040,,,"FOLDER_VR","ABA02") //Rubricas/Operadoras de Saude

oView:CreateFolder( 'FOLDER_RUBOPE', 'PAINEL_RUBOPE' )
oView:AddSheet( 'FOLDER_RUBOPE', 'ABA01', STR0017 ) //"Informações Relativas às Verbas Rescisórias do Trabalhador"
oView:CreateHorizontalBox( 'CMK', 100,,, 'FOLDER_RUBOPE'  , 'ABA01' )

oView:AddSheet( 'FOLDER_RUBOPE', 'ABA02', STR0018 ) //"Informações de Plano Privado Coletivo Empresarial de Assistência à Saúde" 
oView:CreateHorizontalBox( 'T15', 050,,, 'FOLDER_RUBOPE'  , 'ABA02' )
oView:CreateHorizontalBox( 'T16', 050,,, 'FOLDER_RUBOPE'  , 'ABA02' )

//Aba 3
oView:CreateHorizontalBox( "C9Vb",100, , , "FOLDER_GERAL", "ABA03" )

/*-----------------------------------------------------------------------------------
						Amarracao para exibicao das informacoes
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_C9Va","C9Va")
oView:SetOwnerView( "VIEW_CUUa","CUUa")
oView:SetOwnerView( "VIEW_CUUb","CUUb")
oView:SetOwnerView( "VIEW_C9J","C9J")
oView:SetOwnerView( "VIEW_T3I","T3I")
oView:SetOwnerView( "VIEW_T3H","T3H")
oView:SetOwnerView( "VIEW_T3J","T3J")
oView:SetOwnerView( "VIEW_CMK","CMK")
oView:SetOwnerView( "VIEW_T15","T15")
oView:SetOwnerView( "VIEW_T16","T16")
oView:SetOwnerView( "VIEW_C9Vb","C9Vb")
 
 lPainel := Iif( Type( "lPainel" ) == "U", .F., lPainel )

 If !lPainel
     aButtons := {}
     aAdd( aButtons, { 1 , .T. , { |o| nOpca := 1, lBtnOk := .T., o:oWnd:End() } } )
     aAdd( aButtons, { 2 , .T. , { | o | nOpca := 2 , lBtnOk := .F., o:oWnd:End() } } )
     PergTAF( "TAFA280", STR0019, { STR0020 }, aButtons, { || FVldFunc( @lExistAlt, lBtnOk ) } ) //"Inclusão de Término de Trabalhadores" #"Confirmar"

     If !lExistAlt
         // Cancela a ativação da view.
         oView:SetViewCanActivate( { || .F. } )
     EndIf
 Else
     lExistAlt := .T.
 EndIf
 
 
///Tratamento para que alguns campos de controle interno não sejam exibidos na tela
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruC9Va,"C9V")
	
	oStruT3H:RemoveField('T3H_IDSUSP')
	oStruT3I:RemoveField('T3I_ID')
	oStruT3I:RemoveField('T3I_VERSAO')
	oStruT3J:RemoveField('T3J_ID')
	oStruT3J:RemoveField('T3J_VERSAO')
	oStruT3J:RemoveField('T3J_IDRPGT')
	oStruCMK:RemoveField('CMK_LOTTRB')
	oStruCMK:RemoveField('CMK_IDRPGT')
Endif
 
 
Return( oView )
