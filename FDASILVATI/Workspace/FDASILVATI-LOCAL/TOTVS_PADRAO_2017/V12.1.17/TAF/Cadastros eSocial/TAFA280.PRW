#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA280.CH"

//----------------------------------------------------------------------
/*/{Protheus.doc} TAFA280
Cadastro MVC de Trabalhadores Sem Vinculo de Emprego - Termino (S-2399)

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0

/*/
//---------------------------------------------------------------------
Function TAFA280()

Local aSeek as array 
Local lFind as logical

Private oBrw as object 

aSeek  := {}
lFind	:= .F.

oBrw	:=	FwMBrowse():New()

oBrw:SetDescription( STR0001  ) //"Trabalhadores Sem Vínculo de Emprego - Término"
oBrw:SetMenuDef( "TAFA280" )

If TAFAtualizado(.T., "TAFA280")

	oBrw:SetAlias( "T92" )

	If FindFunction('TAFSetFilter')
		oBrw:SetFilterDefault(TAFBrwSetFilter("T92","TAFA280","S-2399"))
	Else
		oBrw:SetFilterDefault( "T92_ATIVO == '1'" )
	EndIf
	
	Aadd(aSeek,{"Filial",{||T92->T92_FILIAL},"C","@!",1,6,0,.F.,, } )
	oBrw:SetFields(aSeek)
	aSeek := {}
	
	Aadd(aSeek,{"Filial", {{"","C",6,0, "T92_FILIAL" ,"@!"}}, 1, .T. } )
	Aadd(aSeek,{"ID",     {{"","C",6,0, "T92_ID"     ,"@!"}}, 2, .T. } )
	Aadd(aSeek,{"Id Trab",{{"","C",6,0, "T92_TRABAL" ,"@!"}}, 3, .T. } )
	oBrw:SetSeek(.T.,aSeek)
	aSeek := {}
	
	TafLegend(2,"T92",@oBrw)
	
	DBSelectArea("C9V")
	C9V->( DBSetOrder( 6 ) )
	If MsSeek( xFilial( "C9V" ) + "S2300" + "1" )
		While C9V->(!Eof()) .And. lFind == .F.
			
			If C9V->C9V_STATUS = '4'
				lFind := .T.
			EndIf
			
			C9V->(DBSkip())
		EndDo
		
		If lFind
			oBrw:Activate()
		Else
			MsgAlert( STR0044 ) //"Não existem trabalhadores com status '4' transmitido."
		EndIf
		
	Else
		MsgAlert( STR0022 ) //"Não existem trabalhadores cadastrados, operação de alteração não pode ser realizada."
	EndIf

EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao 	:= {}
aRotina 	:= {}

Aadd( aFuncao, { "" , "TAF280XML" , "1" } )
Aadd( aFuncao, { "" , "TAF280Vld" , "2" } )

//Chamo a Browse do Histórico
If FindFunction( "xFunNewHis" ) 
	Aadd( aFuncao, { "" , "xNewHisAlt( 'T92', 'TAFA280' )" , "3" } )
Else
	Aadd( aFuncao, { "" , "xFunHisAlt( 'T92', 'TAFA280' )" , "3" } )
EndIf

Aadd( aFuncao, { "" , "TAFXmlLote( 'T92', 'S-2399' , 'evtTSVTermino' , 'TAF280Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'T92' )" , "10" } )

lMenuDIf := Iif( Type( "lMenuDIf" ) == "U", .F., lMenuDIf )

If lMenuDIf
	ADD OPTION aRotina Title "Visualizar" Action "VIEWDEF.TAFA280" OPERATION 2 ACCESS 0 //"Visualizar"
	
	// Menu dos extemporâneos
	If FindFunction( "xFunNewHis" ) .AND. FindFunction( "xTafExtmp" ) .And. xTafExtmp()
		aRotina	:= xMnuExtmp( "TAFA280", "T92" )
	EndIf
Else
	aRotina	:=	xFunMnuTAF( "TAFA280", , aFuncao)
EndIf

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruT92 as object
Local oStruC9J as object
Local oStruCMK as object
Local oStruT3I as object
Local oStruT3J as object
Local oStruT3H as object
Local oStruT15 as object
Local oStruT16 as object

Local oModel   as object

oStruT92 := FwFormStruct( 1, "T92" )
oStruC9J := FwFormStruct( 1, "C9J" )
oStruCMK := FwFormStruct( 1, "CMK" )
oStruT3I := FwFormStruct( 1, "T3I" )
oStruT3J := FwFormStruct( 1, "T3J" )
oStruT3H := FwFormStruct( 1, "T3H" )
oStruT15 := FwFormStruct( 1, "T15" )
oStruT16 := FwFormStruct( 1, "T16" )

oModel   := MpFormModel():New( "TAFA280", ,, { |oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT92:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruC9J:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruCMK:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT3I:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT3J:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT3H:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT15:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT16:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields( "MODEL_T92", /*cOwner*/, oStruT92 )

oModel:AddGrid("MODEL_T3I", "MODEL_T92", oStruT3I)
oModel:GetModel( "MODEL_T3I" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T3I" ):SetUniqueLine( { "T3I_IDEDMD" } )
oModel:GetModel('MODEL_T3I'):SetMaxLine(50) 

oModel:AddGrid("MODEL_C9J", "MODEL_T92", oStruC9J)
oModel:GetModel( "MODEL_C9J" ):SetOptional( .T. )
oModel:GetModel( "MODEL_C9J" ):SetUniqueLine( { "C9J_TPINSC", "C9J_NRINSC" } )
oModel:GetModel('MODEL_C9J'):SetMaxLine(10) 

oModel:AddGrid("MODEL_T3H", "MODEL_T92", oStruT3H)
oModel:GetModel( "MODEL_T3H" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T3H" ):SetUniqueLine( { "T3H_TPTRIB", "T3H_IDPROC" } )
oModel:GetModel('MODEL_T3H'):SetMaxLine(99) 

oModel:AddGrid("MODEL_T3J", "MODEL_T3I", oStruT3J)
oModel:GetModel( "MODEL_T3J" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T3J" ):SetUniqueLine( { "T3J_ESTABE", "T3J_LOTTRB" } )
oModel:GetModel('MODEL_T3J'):SetMaxLine(10) 
		
oModel:AddGrid("MODEL_CMK", "MODEL_T3J", oStruCMK)
oModel:GetModel( "MODEL_CMK" ):SetOptional( .T. )
oModel:GetModel( "MODEL_CMK" ):SetUniqueLine( { "CMK_CODRUB" } )
oModel:GetModel('MODEL_CMK'):SetMaxLine(200) 

oModel:AddGrid("MODEL_T15", "MODEL_T3J", oStruT15)
oModel:GetModel( "MODEL_T15" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T15" ):SetUniqueLine( { "T15_CNPJOP", "T15_REGANS" } )
oModel:GetModel('MODEL_T15'):SetMaxLine(99) 

oModel:AddGrid("MODEL_T16", "MODEL_T15", oStruT16)
oModel:GetModel( "MODEL_T16" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T16"):SetUniqueLine( { "T16_TPDEP", "T16_NOMDEP", "T16_DTNDEP" } )
oModel:GetModel('MODEL_T16'):SetMaxLine(99) 

oModel:SetRelation("MODEL_C9J",{ {"C9J_FILIAL","xFilial('C9J')"}, {"C9J_ID","T92_ID"}, {"C9J_VERSAO","T92_VERSAO"}},C9J->(IndexKey(1)))
oModel:SetRelation("MODEL_T3H",{ {"T3H_FILIAL","xFilial('T3H')"}, {"T3H_ID","T92_ID"}, {"T3H_VERSAO","T92_VERSAO"}},T3H->(IndexKey(1)))
oModel:SetRelation("MODEL_T3I",{ {"T3I_FILIAL","xFilial('T3I')"}, {"T3I_ID","T92_ID"}, {"T3I_VERSAO","T92_VERSAO"}},T3I->(IndexKey(1)))
oModel:SetRelation("MODEL_T3J",{ {"T3J_FILIAL","xFilial('T3J')"}, {"T3J_ID","T92_ID"}, {"T3J_VERSAO","T92_VERSAO"}, {"T3J_IDEDMD","T3I_IDEDMD"} },T3J->(IndexKey(1)))
oModel:SetRelation("MODEL_CMK",{ {"CMK_FILIAL","xFilial('CMK')"}, {"CMK_ID","T92_ID"}, {"CMK_VERSAO","T92_VERSAO"}, {"CMK_IDEDMD","T3I_IDEDMD"}, {"CMK_ESTABE","T3J_ESTABE"}, {"CMK_LOTTRB","T3J_LOTTRB"}},CMK->(IndexKey(1)))
oModel:SetRelation("MODEL_T15",{ {"T15_FILIAL","xFilial('T15')"}, {"T15_ID","T92_ID"}, {"T15_VERSAO","T92_VERSAO"}, {"T15_RECIBO","T3I_IDEDMD"}, {"T15_ESTABE","T3J_ESTABE"}, {"T15_LOTACA","T3J_LOTTRB"}},T15->(IndexKey(1)))
oModel:SetRelation("MODEL_T16",{ {"T16_FILIAL","xFilial('T16')"}, {"T16_ID","T92_ID"}, {"T16_VERSAO","T92_VERSAO"}, {"T16_RECIBO","T3I_IDEDMD"}, {"T16_ESTABE","T3J_ESTABE"}, {"T16_LOTACA","T3J_LOTTRB"}, {"T16_CNPJOP","T15_CNPJOP"}, {"T16_REGANS","T15_REGANS"}},T16->(IndexKey(1)))

oModel:GetModel( "MODEL_T92" ):SetPrimaryKey( { "T92_TRABAL" } )

Return( oModel )

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local oModel    	as object
Local oView     	as object

Local oStruT92a 	as object
Local oStruT92b 	as object
Local oStruT92c 	as object
Local oStruCMK  	as object
Local oStruT3I  	as object
Local oStruT3J  	as object
Local oStruC9J  	as object
Local oStruT3H  	as object
Local oStruT15  	as object
Local oStruT16  	as object

Local cCmpTrab1 	as char
Local cCmpFil   	as char
Local cCmpT15		as char
Local cCmpT16		as char
Local cCmpT3H		as char
Local cCmpC9J		as char

Local nI        	as numeric 

oModel    := FWLoadModel( "TAFA280" )
oView     := FWFormView():New()

oStruT92a := Nil
oStruT92b := Nil
oStruT92c := Nil
oStruCMK  := FWFormStruct( 2, "CMK" )
oStruT3I  := FWFormStruct( 2, "T3I" )
oStruT3J  := FWFormStruct( 2, "T3J" )
oStruC9J  := Nil
oStruT3H  := Nil
oStruT15  := Nil
oStruT16  := NIl

cCmpTrab1 := ""
cCmpFil   := ""
cCmpT15   := ""
cCmpT16   := ""
cCmpT3H   := ""
cCmpC9J   := ""

nI        := 0

oView:SetModel( oModel )
oView:SetContinuousForm(.T.)

/*-----------------------------------------------------------------------------------
							Estrutura da View do Trabalhador
-------------------------------------------------------------------------------------*/
cCmpTrab1 := "T92_ID|T92_TRABAL|T92_DTRABA|T92_DTERAV|T92_MOTDES|T92_DMOTDE|T92_DTQUA|T92_VERANT|"

cCmpFil   := cCmpTrab1
oStruT92a := FwFormStruct( 2, "T92", { |x| AllTrim( x ) + "|" $ cCmpFil } )

// Campos do folder do número do ultimo protocolo
cCmpFil := 'T92_PROTUL|
oStruT92b := FwFormStruct( 2, 'T92', {|x| AllTrim( x ) + "|" $ cCmpFil } )

cCmpFil   := "T92_INDMVI|"
oStruT92c := FwFormStruct( 2, "T92", { |x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
					Estrutura da View Operadoras de Saude
-------------------------------------------------------------------------------------*/
cCmpT15  	:= "T15_CNPJOP|T15_REGANS|T15_VLPGTI|"
oStruT15	:= FwFormStruct( 2, "T15", { |x| AllTrim( x ) + "|" $ cCmpT15 } )

/*-----------------------------------------------------------------------------------
					Estrutura da View Dependentes
-------------------------------------------------------------------------------------*/
cCmpT16  	:= "T16_SEQUEN|T16_TPDEP|T16_DTPDE|T16_CPFDEP|T16_NOMDEP|T16_DTNDEP|T16_VPGDEP|"
oStruT16	:= FwFormStruct( 2, "T16", { |x| AllTrim( x ) + "|" $ cCmpT16 } )
oStruT16:SetProperty( "T16_SEQUEN"	, MVC_VIEW_ORDEM, "01" )
oStruT16:SetProperty( "T16_TPDEP"	, MVC_VIEW_ORDEM, "02" )
oStruT16:SetProperty( "T16_DTPDE"	, MVC_VIEW_ORDEM, "03" )
oStruT16:SetProperty( "T16_NOMDEP"	, MVC_VIEW_ORDEM, "04" )
oStruT16:SetProperty( "T16_DTNDEP"	, MVC_VIEW_ORDEM, "05" )

/*-----------------------------------------------------------------------------------
					Estrutura da View Processo Judiciario
-------------------------------------------------------------------------------------*/
cCmpT3H  	:= " T3H_TPTRIB|T3H_IDPROC|T3H_NRPROC|T3H_CODSUS|"
oStruT3H	:= FwFormStruct( 2, "T3H", { |x| AllTrim( x ) + "|" $ cCmpT3H } )

/*-----------------------------------------------------------------------------------
					Estrutura da View Remuneração Outra Empresa
-------------------------------------------------------------------------------------*/
cCmpC9J 	:= "C9J_TPINSC|C9J_NRINSC|C9J_CODCAT|C9J_DCODCA|C9J_VLREMU|"
oStruC9J	:= FwFormStruct( 2, "C9J", { |x| AllTrim( x ) + "|" $ cCmpC9J } )

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruT92b,"T92")
EndIf

/*-----------------------------------------------------------------------------------
							Grupo de campos do Trabalhador
-------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_T92a", oStruT92a, "MODEL_T92")
oView:EnableTitleView("VIEW_T92a",STR0028) //"Identificação do Trabalhador"

oView:AddGrid ( 'VIEW_T3I' , oStruT3I,  'MODEL_T3I')
oView:EnableTitleView("VIEW_T3I",STR0031) //IdentIficação dos demonstrativos dos pagamentos 

oView:AddGrid ( 'VIEW_C9J' , oStruC9J,  'MODEL_C9J')
oView:EnableTitleView("VIEW_C9J",STR0032) //"Remuneração de Outra Empresa"

oView:AddGrid ( 'VIEW_T3H' , oStruT3H,  'MODEL_T3H')
oView:EnableTitleView("VIEW_T3H",STR0033) //"Informações de processos judiciais do trabalhador" 

oView:AddGrid ( 'VIEW_T3J' , oStruT3J,  'MODEL_T3J')
oView:EnableTitleView("VIEW_T3J",STR0034) //"IdentIficação do Estabelecimento/Lotação" 

oView:AddGrid ( 'VIEW_CMK' , oStruCMK,  'MODEL_CMK')

oView:AddGrid ( 'VIEW_T15' , oStruT15,  'MODEL_T15')
oView:EnableTitleView("VIEW_T15",STR0035) //"Operadoras de Planos de Saúde"

oView:AddGrid ( 'VIEW_T16' , oStruT16,  'MODEL_T16')
oView:EnableTitleView("VIEW_T16",STR0036) //"Dependente do Plano Privado de Saúde" 
oView:AddIncrementField( 'VIEW_T16', 'T16_SEQUEN' ) 

oView:AddField("VIEW_T92b", oStruT92b, 'MODEL_T92')
If FindFunction("TafNmFolder")
	oView:EnableTitleView( 'VIEW_T92b', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"  
EndIf 

oView:AddField("VIEW_T92c", oStruT92c, 'MODEL_T92')

/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox( "PAINEL_SUPERIOR", 100 )

oView:CreateFolder( 'FOLDER_GERAL', 'PAINEL_SUPERIOR' )

oView:AddSheet( 'FOLDER_GERAL', 'ABA01', STR0037 ) //"Identificação do TSV"
oView:AddSheet( 'FOLDER_GERAL', 'ABA02', STR0038 ) //"Verbas Rescisórias" 

If FindFunction("TafNmFolder")
	oView:AddSheet( 'FOLDER_GERAL', "ABA03", TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet( 'FOLDER_GERAL', 'ABA03', STR0039 ) //"Protocolo de Transmissão"
EndIf 

//Aba 1	
oView:CreateHorizontalBox( 'PAINEL_INFOIMV', 100,,, 'FOLDER_GERAL', 'ABA01' ) //"Informações do Término"/"Informações de Multiplus Vínculos"

oView:CreateFolder( 'FOLDER_INFOIMV', 'PAINEL_INFOIMV' )
	
oView:AddSheet( "FOLDER_INFOIMV", "ABA01", STR0040 ) //"Informações do Trabalhador/Término"
oView:CreateHorizontalBox( "T92a",100,,, "FOLDER_INFOIMV" , "ABA01" )

oView:AddSheet( "FOLDER_INFOIMV", "ABA02", STR0030 ) //Informações de Multiplus Vínculos
oView:CreateHorizontalBox( "T92c",015,,, "FOLDER_INFOIMV" , "ABA02" ) //Indicador de Multiplus Vínculos
oView:CreateHorizontalBox( "C9J" ,085,,, "FOLDER_INFOIMV" , "ABA02" ) //"Remuneração de Outra Empresa"

//Aba 2
oView:CreateHorizontalBox( 'PAINEL_VR', 100,,, 'FOLDER_GERAL', 'ABA02' ) //"Informações do Término"/"Informações de Multiplus Vínculos"

oView:CreateFolder( 'FOLDER_VR', 'PAINEL_VR' )

oView:AddSheet( 'FOLDER_VR', 'ABA01', STR0041 )//"Informações de processos judiciais do trabalhador" 
oView:CreateHorizontalBox( "T3H", 100,,, "FOLDER_VR" , "ABA01" )

oView:AddSheet( 'FOLDER_VR', 'ABA02', STR0038 )//"Verbas Rescisórias do Trabalhador" 
oView:CreateHorizontalBox( "T3I", 030,,, "FOLDER_VR" , "ABA02" ) 
oView:CreateHorizontalBox( "T3J", 030,,, "FOLDER_VR" , "ABA02" )
oView:CreateHorizontalBox("PAINEL_RUBOPE",040,,,"FOLDER_VR","ABA02") //Rubricas/Operadoras de Saude

oView:CreateFolder( 'FOLDER_RUBOPE', 'PAINEL_RUBOPE' )
oView:AddSheet( 'FOLDER_RUBOPE', 'ABA01', STR0042 ) //"Informações Relativas às Verbas Rescisórias do Trabalhador"
oView:CreateHorizontalBox( 'CMK', 100,,, 'FOLDER_RUBOPE'  , 'ABA01' )

oView:AddSheet( 'FOLDER_RUBOPE', 'ABA02', STR0043 ) //"Informações de Plano Privado Coletivo Empresarial de Assistência à Saúde" 
oView:CreateHorizontalBox( 'T15', 050,,, 'FOLDER_RUBOPE'  , 'ABA02' )
oView:CreateHorizontalBox( 'T16', 050,,, 'FOLDER_RUBOPE'  , 'ABA02' )

//Aba 3
oView:CreateHorizontalBox( "T92b",100, , , "FOLDER_GERAL", "ABA03" )

/*-----------------------------------------------------------------------------------
						Amarracao para exibicao das informacoes
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_T92a"	, "T92a")
oView:SetOwnerView( "VIEW_C9J"	, "C9J")
oView:SetOwnerView( "VIEW_T3I"	, "T3I")
oView:SetOwnerView( "VIEW_T3H"	, "T3H")
oView:SetOwnerView( "VIEW_T3J"	, "T3J")
oView:SetOwnerView( "VIEW_CMK"	, "CMK")
oView:SetOwnerView( "VIEW_T15"	, "T15")
oView:SetOwnerView( "VIEW_T16"	, "T16")
oView:SetOwnerView( "VIEW_T92b"	, "T92b")
oView:SetOwnerView( "VIEW_T92c"	, "T92c")
 
///Tratamento para que alguns campos de controle interno não sejam exibidos na tela
lMenuDIf := Iif( Type( "lMenuDIf" ) == "U", .F., lMenuDIf )

If !lMenuDIf
	xFunRmFStr(@oStruT92a,"T92")
	
	oStruT3H:RemoveField('T3H_IDSUSP')
	oStruT3I:RemoveField('T3I_ID')
	oStruT3I:RemoveField('T3I_VERSAO')
	oStruT3J:RemoveField('T3J_ID')
	oStruT3J:RemoveField('T3J_VERSAO')
	oStruT3J:RemoveField('T3J_IDEDMD')
	oStruCMK:RemoveField('CMK_LOTTRB')
	oStruCMK:RemoveField('CMK_IDEDMD')
EndIf
 
Return( oView )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVersao	 	as char
Local cChvRegAnt	as char
Local cStatAlt	as char

Local nOperation	as numeric

Local aGrava		as array
Local aGravaT3H	as array
Local aGravaC9J	as array
Local aGravaT3I	as array
Local aGravaT3J	as array
Local aGravaCMK  	as array
Local aGravaT15  	as array
Local aGravaT16	as array

Local oModelT92  	as object 
Local oModelC9J 	as object 
Local oModelT3H	as object 
Local oModelT3I	as object 
Local oModelT3J	as object 
Local oModelCMK	as object 
Local oModelT15	as object 
Local oModelT16	as object
 
Local lInclui 	as logical
Local lRetorno 	as logical

Default oModel	:= Nil

cVersao	:= ""
cChvRegAnt	:= ""
cStatAlt	:= ""

nOperation	:= oModel:GetOperation()

aGrava		:= {}
aGravaT3H	:= {}
aGravaC9J	:= {}
aGravaT3I	:= {}
aGravaT3J	:= {}
aGravaCMK	:= {}
aGravaT15 	:= {}
aGravaT16 	:= {}

oModelT92 	:= oModel:GetModel( "MODEL_T92" )
oModelC9J 	:= oModel:GetModel( "MODEL_C9J" )
oModelT3H 	:= oModel:GetModel( "MODEL_T3H" )
oModelT3I 	:= oModel:GetModel( "MODEL_T3I" )
oModelT3J 	:= oModel:GetModel( "MODEL_T3J" )
oModelCMK	:= oModel:GetModel( "MODEL_CMK" )
oModelT15	:= oModel:GetModel( "MODEL_T15" )
oModelT16	:= oModel:GetModel( "MODEL_T16" )

lInclui 	:= ( nOperation == MODEL_OPERATION_INSERT )
lRetorno	:= .T.

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction
	
	If 	lInclui

		cVersao := xFunGetVer()
		oModel:LoadValue( "MODEL_T92", "T92_VERSAO", cVersao )
		oModel:LoadValue( "MODEL_T92", "T92_STATUS", "" )
		
		FwFormCommit( oModel )
	
	//Alteracao ou exclusao manual do evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE

		//Posicionando no registro para que nao ocorra erros durante o processo de validacao
		T92->( DBSetOrder( 2 ) )
		If lGoExtemp .OR. T92->( MsSeek( xFilial( "T92" ) + M->T92_ID + "1" ) )

			//VerIfica se o evento ja foi trasmitido ao RET
			If T92->T92_STATUS $ ( "4" )
				cStatAlt := "4"
				
				//Funcao para carregar os valores correntes do cadastro
	 			TAF280Carr( oModel, oModelT92,oModelC9J, oModelT3H, oModelT3I, oModelT3J, oModelCMK, oModelT15, oModelT16, aGrava, aGravaC9J, aGravaT3H, aGravaT3I, aGravaT3J, aGravaCMK, aGravaT15, aGravaT16 )	 	
				
				//Seto o registro corrente como Inativo
				FAltRegAnt( "T92", "2" )
				
				//Esta funcao desativa o model corrente e inicia a operacao de inclusao das operacoes realizadas
				TAF280Comm( oModel, oModelT92,oModelC9J, oModelT3H, oModelT3I, oModelT3J, oModelCMK, oModelT15, oModelT16, aGrava, aGravaC9J, aGravaT3H, aGravaT3I, aGravaT3J, aGravaCMK, aGravaT15, aGravaT16, .T., cStatAlt )
					
			ElseIf T92->T92_STATUS == ( "2" )
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno := .F.
			ElseIf T92->T92_STATUS == ( "6" )
				TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
				lRetorno := .F.
			EndIf
			
			If lRetorno
				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_T92', 'T92' )	
				EndIf
				
				FwFormCommit( oModel )
				TAFAltStat( "T92", " " )
			EndIf			
		EndIf 
	
	ElseIf nOperation == MODEL_OPERATION_DELETE 
		
		If T92->T92_STATUS == "4" .AND. T92_EVENTO == "E"
			TAFMsgVldOp(oModel,"4")//"Registro não pode ser excluído, pois o evento de exclusão já se encontra base do RET"  
			lRetorno := .F.
		
		ElseIf T92->T92_STATUS == "7" .AND. T92_EVENTO == "E" 
     		TAFMsgVldOp(oModel,"4")//"Registro não pode ser excluído, pois o evento de exclusão já se encontra base do RET"
			lRetorno := .F.
		Else

			cChvRegAnt := T92->(T92_ID + T92_VERANT)              
			If !Empty( cChvRegAnt ) 
				TAFAltStat( 'T92', " " )
				FwFormCommit( oModel )				
				If nOperation == MODEL_OPERATION_DELETE
					If T92->T92_EVENTO == "A" .Or. T92->T92_EVENTO == "E"
						TAFRastro( 'T92', 1, cChvRegAnt, .T. )
					EndIf
				EndIf
			Else
				oModel:DeActivate()
				oModel:SetOperation( 5 ) 	
				oModel:Activate()
				FwFormCommit( oModel )
			EndIf
			
		EndIf
		
	EndIf

End Transaction

Return ( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF280Carr
Funcao que armazena nos arrays as informacoes correntes do cadastro

@Param

oModelT92 - Model da tabela T92
oModelT92 - Model da tabela T92
oModelCMK - Model da tabela CMK
aGrava    - Array que armazena as informacoes da tabela T92
aGravaT92 - Array que armazena as informacoes da tabela T92
aGravaCMK - Array que armazena as informacoes da tabela CMK

@Return .T.

@Author Felipe C. Seolin
@Since 04/02/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF280Carr( oModel, oModelT92, oModelC9J, oModelT3H, oModelT3I, oModelT3J, oModelCMK, oModelT15, oModelT16, aGrava, aGravaC9J, aGravaT3H, aGravaT3I, aGravaT3J, aGravaCMK, aGravaT15, aGravaT16 )

Local nI    as numeric
Local nT3I  as numeric
Local nT3H  as numeric
Local nT3J  as numeric
Local nC9J  as numeric
Local nCMK  as numeric
Local nT15  as numeric
Local nT16  as numeric
	
Default oModel	:= Nil
Default oModelT92	:= Nil
Default oModelC9J	:= Nil
Default oModelT3H	:= Nil
Default oModelT3I	:= Nil
Default oModelT3J	:= Nil
Default oModelCMK	:= Nil
Default oModelT15	:= Nil
Default oModelT16	:= Nil

Default aGrava	:= {}
Default aGravaC9J	:= {}
Default aGravaT3H	:= {}
Default aGravaT3I	:= {}
Default aGravaT3J	:= {}
Default aGravaCMK	:= {}
Default aGravaT15	:= {}
Default aGravaT16	:= {}

nI    	:= 0
nT3I  	:= 0
nT3H  	:= 0
nT3J  	:= 0
nC9J  	:= 0
nCMK  	:= 0
nT15  	:= 0
nT16	:= 0

For nI := 1 to Len( oModelT92:aDataModel[1] )
	aAdd( aGrava, { oModelT92:aDataModel[1,nI,1], oModelT92:aDataModel[1,nI,2] } )
Next nI					

For nT3I := 1 to oModel:GetModel( "MODEL_T3I" ):Length()
	oModel:GetModel( "MODEL_T3I" ):GoLine(nT3I)
	If !oModel:GetModel( "MODEL_T3I" ):IsDeleted()		
		aAdd(aGravaT3I,{oModelT3I:GetValue("T3I_IDEDMD")})
		For nT3J := 1 to oModel:GetModel( "MODEL_T3J" ):Length()
			oModel:GetModel( "MODEL_T3J" ):GoLine(nT3J)
			If !oModel:GetModel( "MODEL_T3J" ):IsEmpty()	
				If !oModel:GetModel( "MODEL_T3J" ):IsDeleted()
					
						aAdd (aGravaT3J ,{oModelT3I:GetValue("T3I_IDEDMD"),;
											oModelT3J:GetValue('T3J_ESTABE'),;											
				  							oModelT3J:GetValue("T3J_LOTTRB"),;
											oModelT3J:GetValue('T3J_GRAUEX'),;
											oModelT3J:GetValue('T3J_INDCSU')}) 
																	
					For nCMK := 1 to oModel:GetModel( "MODEL_CMK" ):Length()
							oModel:GetModel( "MODEL_CMK" ):GoLine(nCMK)
						If !oModel:GetModel( "MODEL_CMK" ):IsEmpty()	
							If !oModel:GetModel( "MODEL_CMK" ):IsDeleted()
								
									aAdd (aGravaCMK ,{oModelT3I:GetValue("T3I_IDEDMD"),;
				  										oModelT3J:GetValue("T3J_ESTABE"),;
				  										oModelT3J:GetValue('T3J_LOTTRB'),;
														oModelCMK:GetValue('CMK_CODRUB'),;
														oModelCMK:GetValue('CMK_QTDRUB'),;
														oModelCMK:GetValue('CMK_VLRUNI'),;					
														oModelCMK:GetValue('CMK_VLRRUB'),;
														oModelCMK:GetValue('CMK_FATORR')}) 
							EndIf
						EndIf
					Next //nCMK		
						
					For nT15 := 1 to oModel:GetModel( "MODEL_T15" ):Length()
							oModel:GetModel( "MODEL_T15" ):GoLine(nT15)
						If !oModel:GetModel( "MODEL_T15" ):IsEmpty()	
							If !oModel:GetModel( "MODEL_T15" ):IsDeleted()
								
									aAdd (aGravaT15 ,{oModelT3I:GetValue("T3I_IDEDMD"),;
				  										oModelT3J:GetValue("T3J_ESTABE"),;
				  										oModelT3J:GetValue('T3J_LOTTRB'),; 
														oModelT15:GetValue('T15_CNPJOP'),;
														oModelT15:GetValue('T15_REGANS'),;
														oModelT15:GetValue('T15_VLPGTI')}) 
														
								For nT16 := 1 to oModel:GetModel( "MODEL_T16" ):Length()
										oModel:GetModel( "MODEL_T16" ):GoLine(nT16)
									If !oModel:GetModel( "MODEL_T16" ):IsEmpty()	
										If !oModel:GetModel( "MODEL_T16" ):IsDeleted()
												aAdd (aGravaT16 ,{oModelT3I:GetValue("T3I_IDEDMD"),;
				  													oModelT3J:GetValue("T3J_ESTABE"),;
				  													oModelT3J:GetValue('T3J_LOTTRB'),;
																	oModelT15:GetValue('T15_CNPJOP'),;	
																	oModelT16:GetValue('T16_SEQUEN'),;	
																	oModelT16:GetValue('T16_TPDEP' ),;															
																	oModelT16:GetValue('T16_CPFDEP'),;
																	oModelT16:GetValue('T16_NOMDEP'),;
																	oModelT16:GetValue('T16_DTNDEP'),;
																	oModelT16:GetValue('T16_VPGDEP')}) 
										EndIf
									EndIf
								Next //nT16
																			
							EndIf
						EndIf
					Next //nT15		
							
				EndIf
			EndIf
		Next //nT3J					               
	
	EndIf
Next //nT3I			

For nT3H := 1 to oModel:GetModel( "MODEL_T3H" ):Length()
					  oModel:GetModel( "MODEL_T3H" ):GoLine(nT3H)
	If !oModel:GetModel( "MODEL_T3H" ):IsEmpty()	
		If !oModel:GetModel( "MODEL_T3H" ):IsDeleted()
			aAdd (aGravaT3H ,{oModelT3H:GetValue("T3H_TPTRIB"),;
								   	oModelT3H:GetValue('T3H_IDPROC'),; 
								   	oModelT3H:GetValue('T3H_IDSUSP'),;
								   	"S2399"})
		EndIf
	EndIf
Next//nT3H		

For nC9J := 1 to oModel:GetModel( "MODEL_C9J" ):Length()
				   oModel:GetModel( "MODEL_C9J" ):GoLine(nC9J)
	If !oModel:GetModel( "MODEL_C9J" ):IsEmpty()	
		If !oModel:GetModel( "MODEL_C9J" ):IsDeleted()
				aAdd (aGravaC9J ,{oModelC9J:GetValue("C9J_TPINSC"),;
									oModelC9J:GetValue("C9J_NRINSC"),;
									oModelC9J:GetValue("C9J_CODCAT"),;
									oModelC9J:GetValue("C9J_VLREMU")})
		EndIf
	EndIf
Next//nC9J	

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF280Comm
Funcao que realiza a gravacao das informacoes

@Param

oModel    - Model que esta sendo editado
oModelT92 - Model da tabela T92
oModelCMK - Model da tabela CMK
aGrava    - Array que armazena as informações da tabela T92
aGravaCMK - Array que armazena as informações da tabela CMK
lFirsOpe  - Indica se a operacao que esta sendo realizada se refere a uma inclusao, neste caso os campos
			de controle de rastro nao devem ser gravados

@Return .T.

@Author Felipe C. Seolin
@Since 04/02/2014
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF280Comm( oModel, oModelT92, oModelC9J, oModelT3H, oModelT3I, oModelT3J, oModelCMK, oModelT15, oModelT16, aGrava, aGravaC9J, aGravaT3H, aGravaT3I, aGravaT3J, aGravaCMK, aGravaT15, aGravaT16, lFirsOpe, cStatAlt )

Local cVersao    	as char
Local cVerAnt    	as char
Local cProtocolo 	as char
Local cEvento    	as char

Local nI        	as numeric
Local nT3I      	as numeric
Local nT3H      	as numeric
Local nT3J      	as numeric
Local nC9J      	as numeric
Local nCMK      	as numeric
Local nT15      	as numeric
Local nT16      	as numeric

Local nT3JAdd		as numeric
Local nCMKAdd		as numeric
Local nT15Add		as numeric
Local nT16Add		as numeric
Local nIJAdd	 	as numeric
Local nIKAdd	  	as numeric

Default oModel	:= Nil
Default oModelT92	:= Nil
Default oModelC9J	:= Nil
Default oModelT3H	:= Nil
Default oModelT3I	:= Nil
Default oModelT3J	:= Nil
Default oModelCMK	:= Nil
Default oModelT15	:= Nil
Default oModelT16	:= Nil

Default aGrava	:= {}
Default aGravaC9J	:= {}
Default aGravaT3H	:= {}
Default aGravaT3I	:= {}
Default aGravaT3J	:= {}
Default aGravaCMK	:= {}
Default aGravaT15	:= {}
Default aGravaT16	:= {}

Default lFirsOpe	:= .T.
Default cStatAlt	:= ""

cVersao   	:= ""
cVerAnt   	:= oModelT92:GetValue( "T92_VERSAO" )
cProtocolo	:= oModelT92:GetValue( "T92_PROTUL" )
cEvento   	:= oModelT92:GetValue( "T92_EVENTO" )

nI        	:= 0
nT3I      	:= 0
nT3H      	:= 0
nT3J      	:= 0
nC9J      	:= 0
nCMK      	:= 0
nT15      	:= 0
nT16      	:= 0

nT3JAdd	:= 0
nCMKAdd	:= 0
nT15Add	:= 0
nT16Add	:= 0
nIJAdd	 	:= 0
nIKAdd	  	:= 0

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

oModel:DeActivate()
oModel:SetOperation( 3 )
oModel:Activate()

For nI := 1 to Len( aGrava )
	oModel:LoadValue( "MODEL_T92", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
Next nI
	
For nT3I := 1 to Len( aGravaT3I )
	
	If nT3I > 1
		oModel:GetModel( "MODEL_T3I" ):AddLine()
	EndIf
	
	oModel:LoadValue( "MODEL_T3I", "T3I_IDEDMD", aGravaT3I[nT3I][1] )
	
	nT3JAdd := 1
	For nT3J := 1 to Len( aGravaT3J )
	
		If aGravaT3J[nT3J][1] == aGravaT3I[nT3I][1]
			If nT3JAdd > 1
				oModel:GetModel( "MODEL_T3J" ):AddLine()
			EndIf
	
			oModel:LoadValue( "MODEL_T3J", "T3J_ESTABE", aGravaT3J[nT3J][2] )
			oModel:LoadValue( "MODEL_T3J", "T3J_LOTTRB", aGravaT3J[nT3J][3] )
			oModel:LoadValue( "MODEL_T3J", "T3J_GRAUEX", aGravaT3J[nT3J][4] )
			oModel:LoadValue( "MODEL_T3J", "T3J_INDCSU", aGravaT3J[nT3J][5] )
			
			nCMKAdd := 1
			For nCMK := 1 to Len( aGravaCMK )
				If aGravaCMK[nCMK][3] == aGravaT3J[nT3J][3] .and. aGravaCMK[nCMK][2] == aGravaT3J[nT3J][2] .and. aGravaCMK[nCMK][1] == aGravaT3I[nT3I][1]
					
					If nCMKAdd > 1
						oModel:GetModel( "MODEL_CMK" ):AddLine()
					EndIf
	
					oModel:LoadValue( "MODEL_CMK", "CMK_CODRUB", aGravaCMK[nCMK][4] )
					oModel:LoadValue( "MODEL_CMK", "CMK_QTDRUB", aGravaCMK[nCMK][5] )
					oModel:LoadValue( "MODEL_CMK", "CMK_VLRUNI", aGravaCMK[nCMK][6] )
					oModel:LoadValue( "MODEL_CMK", "CMK_VLRRUB", aGravaCMK[nCMK][7] )
					oModel:LoadValue( "MODEL_CMK", "CMK_FATORR", aGravaCMK[nCMK][8] )
				
					nCMKAdd++
				EndIf
			Next //nCMK
		   
			nT15Add := 1
			For nT15 := 1 to Len( aGravaT15 )
				If aGravaT15[nT15][3] == aGravaT3J[nT3J][3] .and. aGravaT15[nT15][2] == aGravaT3J[nT3J][2] .and. aGravaT15[nT15][1] == aGravaT3I[nT3I][1]
					
					If nT15Add > 1
						oModel:GetModel( "MODEL_T15" ):AddLine()
					EndIf
	
					oModel:LoadValue( "MODEL_T15", "T15_CNPJOP", aGravaT15[nT15][4] )
					oModel:LoadValue( "MODEL_T15", "T15_REGANS", aGravaT15[nT15][5] )
					oModel:LoadValue( "MODEL_T15", "T15_VLPGTI", aGravaT15[nT15][6] )
					oModel:LoadValue( "MODEL_T15", "T15_NOMEVE", "S2399")
					
					nT16Add := 1
					For nT16 := 1 to Len( aGravaT16 )
						If aGravaT16[nT16][4] == aGravaT15[nT15][4] .and. aGravaT16[nT16][3] == aGravaT3J[nT3J][3] .and. aGravaT16[nT16][2] == aGravaT3J[nT3J][2] .and. aGravaT16[nT16][1] == aGravaT3I[nT3I][1]
					
							If nT16Add > 1
								oModel:GetModel( "MODEL_T16" ):AddLine()
							EndIf
							oModel:LoadValue( "MODEL_T16", "T16_SEQUEN", aGravaT16[nT16][5] )
							oModel:LoadValue( "MODEL_T16", "T16_TPDEP" , aGravaT16[nT16][6] )
							oModel:LoadValue( "MODEL_T16", "T16_CPFDEP", aGravaT16[nT16][7] )
							oModel:LoadValue( "MODEL_T16", "T16_NOMDEP", aGravaT16[nT16][8] )
							oModel:LoadValue( "MODEL_T16", "T16_DTNDEP", aGravaT16[nT16][9] )
							oModel:LoadValue( "MODEL_T16", "T16_VPGDEP", aGravaT16[nT16][10] )
							oModel:LoadValue( "MODEL_T16", "T16_NOMEVE", "S2399" )
				
							nT16Add++
						EndIf
					Next //nT16
		   
				nT15Add++
				EndIf
			Next //nT15
		  	   	
		nT3JAdd++
		EndIf
	Next //nT3J
	  
Next //nT3I		

For nT3H := 1 to Len( aGravaT3H )

	oModel:GetModel( "MODEL_T3H" ):LVALID := .T.	
	
	If nT3H > 1
		oModel:GetModel( "MODEL_T3H" ):AddLine()
	EndIf
	
	oModel:LoadValue( "MODEL_T3H", "T3H_TPTRIB", aGravaT3H[nT3H][1] )
	oModel:LoadValue( "MODEL_T3H", "T3H_IDPROC", aGravaT3H[nT3H][2] )
	oModel:LoadValue( "MODEL_T3H", "T3H_IDSUSP", aGravaT3H[nT3H][3] )
	oModel:LoadValue( "MODEL_T3H", "T3H_NOMEVE", "S2399" )
	
Next 

For nC9J := 1 to Len( aGravaC9J )
	
	oModel:GetModel( "MODEL_C9J" ):LVALID := .T.	
	
	If nC9J > 1
		oModel:GetModel( "MODEL_C9J" ):AddLine()
	EndIf
	
	oModel:LoadValue( "MODEL_C9J", "C9J_TPINSC", aGravaC9J[nC9J][1] )
	oModel:LoadValue( "MODEL_C9J", "C9J_NRINSC", aGravaC9J[nC9J][2] )
	oModel:LoadValue( "MODEL_C9J", "C9J_CODCAT", aGravaC9J[nC9J][3] )
	oModel:LoadValue( "MODEL_C9J", "C9J_VLREMU", aGravaC9J[nC9J][4] )
	oModel:LoadValue( "MODEL_C9J", "C9J_NOMEVE", "S2399" )
	
Next          
         
cVersao := xFunGetVer()
oModel:LoadValue( "MODEL_T92", "T92_VERSAO", cVersao )
oModel:LoadValue( "MODEL_T92", "T92_STATUS", "" )

If lFirsOpe
	oModel:LoadValue( "MODEL_T92", "T92_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_T92", "T92_PROTPN", cProtocolo )
	oModel:LoadValue( "MODEL_T92", "T92_PROTUL", "" )
	oModel:LoadValue( "MODEL_T92", "T92_STATUS", "" )
	// Tratamento para limpar o ID unico do xml
	cAliasPai := "T92"
	If TAFColumnPos( cAliasPai+"_XMLID" )
		oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
	EndIf

	If cEvento == "E" .Or. cStatAlt <> "4"
		oModel:LoadValue( "MODEL_T92", "T92_EVENTO", "I" )
	Else
		oModel:LoadValue( "MODEL_T92", "T92_EVENTO", "A" )
	EndIf
	
Else
	DBSelectArea("T92")
	T92->(DBSetOrder(2))
	T92->(MsSeek( xFilial( "T92" ) + FWFLDGET('T92_ID') + "1" ))	
	oModel:LoadValue( "MODEL_T92", "T92_ID"    , T92->T92_ID )
	oModel:LoadValue( "MODEL_T92", "T92_VERSAO", T92->T92_VERSAO)
	oModel:LoadValue( "MODEL_T92", "T92_PROTUL", "" )
	oModel:LoadValue( "MODEL_T92", "T92_EVENTO", "I" )
EndIf

If lFirsOpe .And. cStatAlt <> "4"	
	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, "MODEL_T92", "T92" )	
	EndIf
	FwFormCommit( oModel )
EndIf

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF280Xml
Funcao de geracao do XML para atender os registros S-2399.
Quando a rotina for chamada o registro deve estar posicionado.

@Param:
cAlias  - Alias da Tabela
nRecno  - Recno do Registro corrente
nOpc    - Operacao a ser realizada
lJob    - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2399

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF280Xml( cAlias, nRecno, nOpc, lJob )

Local cXml    		as char
Local cReg    		as char
Local cLayout 		as char
Local cCatci  		as char
Local cXmlDPlan		as char
Local cXmlProcJud		as char
Local cXmlInfMV		as char
Local cXmlDev			as char
Local cCodSusp		as char

Local nI	   			as numeric

Default cAlias		:= ""
Default nRecno		:= 1
Default nOpc			:= 1
Default lJob			:= .F.

cXml    		:= ""
cReg    		:= "TSVTermino"
cLayout 		:= "2399"
cCatci  		:= ""
cXmlDPlan		:= ""
cXmlProcJud	:= ""
cXmlInfMV		:= ""
cXmlDev		:= ""
cCodSusp		:= ""

nI	  			:= 0

DBSelectArea("C9V")
C9V->(DBSetOrder(2))

DBSelectArea("T3H")
T3H->(DBSetOrder(1))

DBSelectArea("T3I")
T3I->(DBSetOrder(1))

DBSelectArea("C9J")
C9J->(DBSetOrder(1))

DBSelectArea("T3J")
T3J->(DBSetOrder(1))

DBSelectArea("CMK")
CMK->(DBSetOrder(1))

DBSelectArea("T15")
T15->(DBSetOrder(1))

DBSelectArea("T16")
T16->(DBSetOrder(1))

DBSelectArea("T92")
T92->( DBSetOrder( 1 ) )

cXml +=	"<ideTrabSemVinculo>"

C9V->( MSSeek( xFilial("C9V") + T92->T92_TRABAL + "1" ) )
cXml +=		xTafTag("cpfTrab" ,	C9V->C9V_CPF )
cXml +=		xTafTag("nisTrab" ,	C9V->C9V_NIS,,.T. )

cCatci := C9V->C9V_CATCI

cXml += 		xTafTag("codCateg", Posicione("C87",1,xFilial("C87") + cCatci,"C87_CODIGO"))
cXml +=	"</ideTrabSemVinculo>"

cXml += 	"<infoTSVTermino>"
cXml += 		xTafTag( "dtTerm"	   		, T92->T92_DTERAV )
cXml +=		xTafTag( "mtvDesligTSV"	, Posicione("CML",1,xFilial("CML") + T92->T92_MOTDES,"CML_CODIGO"),.T.,.T.)
	
If T3I->( MSSeek( xFilial("T3I") + T92->(T92_ID + T92_VERSAO )))
	
	While T3I->(!Eof()) .and. T3I->(T3I_FILIAL + T3I_ID + T3I_VERSAO) == xFilial("T3I") + T92->(T92_ID + T92_VERSAO )				
		
		cXmlDev +=	 "<dmDev>"
		cXmlDev +=		xTafTag( "ideDmDev", T3I->T3I_IDEDMD, PesqPict("T3I","T3I_IDEDMD") )
		
		If T3J->( MSSeek( xFilial("T3J") + T3I->(T3I_ID + T3I_VERSAO + T3I_IDEDMD) )) 
			 While T3J->(!Eof()) .and. T3J->(T3J_FILIAL + T3J_ID + T3J_VERSAO + T3J_IDEDMD) == xFilial("T3J") + T3I->(T3I_ID + T3I_VERSAO+T3I_IDEDMD)

				cXmlDev += "<ideEstabLot>"
				cXmlDev += 	xTafTag( "tpInsc", POSICIONE("C92",1, xFilial("C92")+T3J->T3J_ESTABE,"C92_TPINSC") )
				cXmlDev += 	xTafTag( "nrInsc", POSICIONE("C92",1, xFilial("C92")+T3J->T3J_ESTABE,"C92_NRINSC") )
				cXmlDev += 	xTafTag( "codLotacao", Posicione("C99",4, xFilial("C99") + T3J->T3J_LOTTRB + '1',"C99_CODIGO") )

				If CMK->( MSSeek( xFilial("CMK") + T3J->(T3J_ID + T3J_VERSAO + T3J_IDEDMD + T3J_ESTABE + T3J_LOTTRB) ) )	                                                                                                                                                                                 
					While CMK->(!Eof()) .and. CMK->(CMK_FILIAL + CMK_ID + CMK_VERSAO + CMK_IDEDMD + CMK_ESTABE + CMK_LOTTRB) == xFilial("CMK") + T3J->(T3J_ID + T3J_VERSAO + T3J_IDEDMD + T3J_ESTABE + T3J_LOTTRB) 
						
						cXmlDev += "<detVerbas>"
						cXmlDev += 	xTafTag( "codRubr"   , Posicione("C8R",5,xFilial("C8R") + Alltrim(CMK->CMK_CODRUB) + "1","C8R_CODRUB"), PesqPict("C8R","C8R_CODRUB") )
						cXmlDev +=		xTafTag( "ideTabRubr", C8R->C8R_IDTBRU )	
						cXmlDev +=		xTafTag( "qtdRubr"	, CMK->CMK_QTDRUB , PesqPict( "CMK", "CMK_QTDRUB" ),.T.,.T. )
						cXmlDev +=		xTafTag( "fatorRubr"	, CMK->CMK_FATORR,,.T. )
						cXmlDev +=		xTafTag( "vrUnit" 	, CMK->CMK_VLRUNI , PesqPict( "CMK", "CMK_VLRUNI" ),.T.,.T. )
						cXmlDev +=		xTafTag( "vrRubr" 	, CMK->CMK_VLRRUB , PesqPict( "CMK", "CMK_VLRRUB" ) )
						cXmlDev += "</detVerbas>"
	
						CMK->(DBSkip())
					EndDo
				EndIf
								
				If T15->( MSSeek( xFilial("T15") + T3J->(T3J_ID + T3J_VERSAO + T3J_IDEDMD + T3J_ESTABE + T3J_LOTTRB) ) )
					While T15->(!Eof()) .and. T15->( T15_FILIAL + T15_ID + T15_VERSAO + T15_RECIBO + T15_ESTABE + T15_LOTACA)  == xFilial("T15") + T3J->(T3J_ID + T3J_VERSAO + T3J_IDEDMD +  T3J_ESTABE  + T3J_LOTTRB) 
						
						cXmlDPlan += "<detOper>"
						cXmlDPlan +=		xTafTag( "cnpjOper"	, T15->T15_CNPJOP )
						cXmlDPlan +=		xTafTag( "regANS"		, T15->T15_REGANS )
						cXmlDPlan +=		xTafTag( "vrPgTit"	, T15->T15_VLPGTI , PesqPict( "T15", "T15_VLPGTI" ) ,,.T.,.T.) //ALTERADO PARA GERAR A TAG COM VALOR ZERADO
						
						If T16->(MSSeek( xFilial("T15") + T15->(T15_ID + T15_VERSAO + T15_RECIBO + T15_ESTABE + T15_LOTACA + T15_CNPJOP) ))
							While T16->(!Eof()) .and. T16->( T16_FILIAL + T16_ID + T16_VERSAO + T16_RECIBO + T16_ESTABE + T16_LOTACA + T16_CNPJOP) == xFilial("T15") + T15->(T15_ID + T15_VERSAO + T15_RECIBO + T15_ESTABE + T15_LOTACA + T15_CNPJOP)
				
								cXmlDPlan += "<detPlano>"
								cXmlDPlan +=		xTafTag( "tpDep"   , Posicione( "CMI", 1, xFilial( "CMI" ) + T16->T16_TPDEP, "CMI_CODIGO" ) )
								cXmlDPlan +=		xTafTag( "cpfDep"  , T16->T16_CPFDEP,,.T. )
								cXmlDPlan +=		xTafTag( "nmDep"   , T16->T16_NOMDEP )
								cXmlDPlan +=		xTafTag( "dtNascto", T16->T16_DTNDEP )
								cXmlDPlan +=		xTafTag( "vlrPgDep", T16->T16_VPGDEP, PesqPict( "T16", "T16_VPGDEP" ) )
								cXmlDPlan += "</detPlano>"	
								
								T16->(DBSkip())
							EndDo
						EndIf							

						cXmlDPlan += "</detOper>"			
						
						T15->(DBSkip())
					EndDo
				EndIf	
				
				If !Empty(cXmlDPlan)
					cXmlDev += "<infoSaudeColet>"
					cXmlDev += 	cXmlDPlan
					cXmlDev += "</infoSaudeColet>"			
				EndIf								

				xTafTagGroup("infoAgNocivo"	,{{"grauExp",Posicione("C88",1,xFilial("C88") + T3J->T3J_GRAUEX,"C88_CODIGO"),,.F.}};
												, @cXmlDev)	
				
				xTafTagGroup("infoSimples"	,{{"indSimples",T3J->T3J_INDCSU,,.F.}};
												, @cXmlDev)		

				cXmlDev += "</ideEstabLot>"
				
				//Limpa a variavel
				cXmlDPlan := ""	
				
				T3J->(DBSkip())
			EndDo
		EndIf			
		
		cXmlDev += "</dmDev>"				
		
		T3I->(DBSkip())
	EndDo
EndIf
			
If T3H->( MSSeek( xFilial("T3H") + T92->(T92_ID + T92_VERSAO )))	
	While T3H->(!Eof()) .and. T3H->(T3H_FILIAL + T3H_ID + T3H_VERSAO) == xFilial("T3H") +  T92->(T92_ID + T92_VERSAO )											
		
		cXmlProcJud += "<procJudTrab>"			
		cXmlProcJud +=	xTafTag( "tpTrib", T3H->T3H_TPTRIB)	
		cXmlProcJud +=	xTafTag( "nrProcJud",Posicione("C1G",8,xFilial("C1G")+T3H->T3H_IDPROC+'1',"C1G_NUMPRO"))	

		cCodSusp := Posicione("T5L",1,xFilial("T5L")+T3H->T3H_IDSUSP,"T5L_CODSUS")
		
		If !Empty(cCodSusp) 
   			cXmlProcJud += xTafTag("codSusp", Alltrim(cCodSusp)) 
		EndIf

		cXmlProcJud += "</procJudTrab>"	

		T3H->(DBSkip())	
	EndDo
EndIf
			
If !Empty(T92->T92_INDMVI)
	
	cXmlInfMV += "<infoMV>"
	cXmlInfMV +=		xTafTag( "indMV", T92->T92_INDMVI)	
	
	If C9J->( MSSeek( xFilial("C9J") + T92->(T92_ID + T92_VERSAO )))	
		While C9J->(!Eof()) .and. C9J->(C9J_FILIAL + C9J_ID + C9J_VERSAO) == xFilial("C9J") + T92->(T92_ID + T92_VERSAO )		
		
			cXmlInfMV += "<remunOutrEmpr>"
			cXmlInfMV +=		xTafTag( "tpInsc", C9J->C9J_TPINSC)	
			cXmlInfMV +=		xTafTag( "nrInsc", C9J->C9J_NRINSC)
			cXmlInfMV +=		xTafTag( "codCateg",Posicione("C87",1,xFilial("C87") + C9J->C9J_CODCAT,"C87_CODIGO"))
			cXmlInfMV +=		xTafTag( "vlrRemunOE", C9J->C9J_VLREMU , PesqPict( "C9J", "C9J_VLREMU" ))
			cXmlInfMV +=	"</remunOutrEmpr>"
			
			C9J->(DBSkip())	
		EndDo
	EndIf
	
	cXmlInfMV += "</infoMV>"	
EndIf

If !Empty(cXmlDev)
	cXml += "<verbasResc>"
	cXml +=	cXmlDev + cXmlProcJud + cXmlInfMV
	cXml += "</verbasResc>"
EndIf

xTafTagGroup("quarentena"	, { {"dtFimQuar",T92->T92_DTQUA,,.F.}};
								, @cXml)

cXml += 	"</infoTSVTermino>"

//Estrutura do cabecalho
cXml := xTafCabXml( cXml, "T92", cLayout, cReg )

//Executa gravacao do registro
If !lJob
	xTafGerXml( cXml, cLayout )
EndIf

Return( cXml )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF280Grv    
Funcao de gravacao para atender o registro S-2399

@Param:
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP para onde as informacoes deverao ser importadas
oDados -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )

@Return
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF280Grv( cLayout, nOpc, cFilEv, oXML, cOwner )

Local cCmpsNoUpd 	as char
Local cCabec		as char
Local cT3IPath		as char
Local cT3JPath		as char
Local cC9JPath		as char
Local cT3HPath 		as char
Local cCMKPath		as char
Local cT15Path 		as char
Local cT16Path 		as char
Local cInconMsg  	as char
Local cIdProc		as char
Local cCodSusp		as char
Local cCPF			as char
Local cTrabal		as char
Local cCodEvent 	as char
Local cCodCat		as char

Local nI         	as numeric
Local n3		  	as numeric
Local nSeqErrGrv 	as numeric
Local nCMK       	as numeric
Local nT3I       	as numeric
Local nT3J       	as numeric
Local nC9J			as numeric
Local nT3H			as numeric
Local nT15			as numeric
Local nT16			as numeric
Local nIndChv	   	as numeric

Local lTransmit		as logical
Local lRet  		as logical

Local aIncons    	as array
Local aRules		as array
Local aChave		as array				

Local oModel		as object

Private lVldModel 	as logical
Private oDados    	as object

Default cLayout   := ""
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil
Default cOwner    := ""
				   
cCmpsNoUpd		:= "|T92_FILIAL|T92_ID|T92_VERSAO|T92_VERANT|T92_PROTUL|T92_PROTPN|T92_EVENTO|T92_STATUS|T92_ATIVO|"
cCabec			:= "/eSocial/evtTSVTermino/" 
cT3IPath  		:= ""
cT3JPath  		:= ""
cC9JPath  		:= ""
cT3HPath 		:= ""
cCMKPath		:= ""
cT15Path 		:= ""
cT16Path 		:= ""
cInconMsg 		:= ""
cIdProc			:= ""
cCodSusp		:= ""
cCPF			:= ""
cTrabal			:= ""
cCodCat			:= ""
cCodIdCat		:= ""
cCodEvent 		:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

nI        		:= 0
n3		  		:= 0
nSeqErrGrv		:= 0
nCMK      		:= 0
nT3I      		:= 0
nT3J      		:= 0
nC9J			:= 0
nT3H			:= 0
nT15			:= 0
nT16			:= 0
nIndChv			:= 3

lTransmit		:= .F.
lRet  			:= .F.

aIncons   		:= {}
aRules			:= {}
aChave			:= {}					

oModel    		:= Nil

lVldModel 		:= .T. 
oDados 		:= oXML
	
//Recebo o CPF informado no XML
cCPF	:= oDados:XPathGetNodeValue( "/eSocial/evtTSVTermino/ideTrabSemVinculo/cpfTrab" )
cCodCat:= oDados:XPathGetNodeValue( "/eSocial/evtTSVTermino/ideTrabSemVinculo/codCateg" )

//Convertendo o código da categoria em ID
If !Empty( cCodCat )
	cCodCat := Posicione("C87",2,xFilial("C87") + cCodCat,"C87_ID")
EndIf

//VerIfica se existe esse trabalhador
C9V->( DbSetOrder( 19 ) )
If !C9V->( MsSeek( FTafGetFil( cFilEv , @aIncons , "C9V" ) + cCPF + cCodCat + "S2300" + "1" ))
	
	Aadd( aIncons, "000027")	//"Para a integração do evento de término S-2399 (Trabalhador Sem Vínculo - Término), é necessário que exista o evento S-2300 (Trabalhador 
								//Sem Vínculo - Início) correspondente ao evento de término do trabalhador sem vínculo."
Else
	If C9V->C9V_STATUS == "3"
		Aadd( aIncons, "000028") //"O evento S-2399 (Trabalhador Sem Vínculo - Término), possui o evento pai S-2300 (Trabalhador Sem Vínculo - Início) rejeitado pelo Governo."
	
	ElseIf C9V->C9V_STATUS <> '4'
		Aadd( aIncons, "000029") //"O evento S-2399 (Trabalhador Sem Vínculo - Término), possui o evento pai S-2300 (Trabalhador Sem Vínculo - Início) não se encontra válido ou transmitido com sucesso ao RET."
	Else
		cTrabal:= C9V->C9V_ID
		Aadd( aChave, { "C", "T92_TRABAL", cTrabal , .T.}  )
	EndIf
	
EndIf

//Verifica se o evento ja existe na base
T92->( DbSetOrder( nIndChv ) )
If T92->( MsSeek( xFilial("T92") + cTrabal + '1' ) )
	If !T92->T92_STATUS $ ( "2|4|6" )
		nOpc := 4
	EndIf
EndIf

Begin Transaction

	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( "T92", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA280", cCmpsNoUpd )
	
		//Carrego array com os campos De/Para de gravacao das informacoes ( Sem Vinculo - T92 )
		aRules := TAF280Rul( cCabec, @cInconMsg, @nSeqErrGrv, cCodEvent, cOwner )

		//Quando se tratar de uma exclusao direta apenas preciso realizar
		//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
		If nOpc <> 5

			oModel:LoadValue( "MODEL_T92", "T92_FILIAL", T92->T92_FILIAL )
			
			//Rodo o aRules para gravar as informacoes
			For nI := 1 to Len( aRules )
				oModel:LoadValue( "MODEL_T92", aRules[nI,1], aRules[nI,2] )
			Next nI

			//Quando se trata de uma alteracao, deleto todas as linhas do Grid ( Cadastro de Descrição da Atividade )
			nT3I 	  := 1
			cT3IPath := cCabec + "infoTSVTermino/verbasResc/dmDev[" + AllTrim(Str(nT3I)) + "]"
			
			If nOpc == 4
				For n3 := 1 to oModel:GetModel( "MODEL_T3I" ):Length()
					oModel:GetModel( "MODEL_T3I" ):GoLine(n3)
					oModel:GetModel( "MODEL_T3I" ):DeleteLine()
				Next n3
			EndIf
				
			nT3I := 1
			While oDados:XPathHasNode(cT3IPath)
				
				oModel:GetModel( "MODEL_T3I" ):lValid:= .T.
			
				If nOpc == 4 .Or. nT3I > 1
					oModel:GetModel( "MODEL_T3I" ):AddLine()
				EndIf
				
				If oDados:XPathHasNode(cT3IPath + "/ideDmDev")
					oModel:LoadValue( "MODEL_T3I", "T3I_IDEDMD", FTafGetVal( cT3IPath + "/ideDmDev", "C", .F., @aIncons, .F. ) )
 				EndIf
				
				nT3J := 1
				cT3JPath := cT3IPath + "/ideEstabLot[" + AllTrim(Str(nT3J)) + "]"
				
				If nOpc == 4
					For n3 := 1 to oModel:GetModel( "MODEL_T3J" ):Length()
						oModel:GetModel( "MODEL_T3J" ):GoLine(n3)
						oModel:GetModel( "MODEL_T3J" ):DeleteLine()
					Next n3
				EndIf

				nT3J := 1					
				While oDados:XPathHasNode(cT3JPath)
					
					oModel:GetModel( "MODEL_T3J" ):lValid:= .T.
					
					If nOpc == 4 .Or. nT3J > 1
						oModel:GetModel( "MODEL_T3J" ):AddLine()
					EndIf
					
					If oDados:XPathHasNode(	cT3JPath + "/tpInsc" , cT3JPath + "/nrInsc" )
						oModel:LoadValue( "MODEL_T3J", "T3J_ESTABE", FGetIdInt( "tpInsc", "nrInsc", cT3JPath + "/tpInsc" , cT3JPath + "/nrInsc",,,@cInconMsg, @nSeqErrGrv) ) 
					EndIf
					
					If oDados:XPathHasNode(cT3JPath + "/codLotacao")				
						oModel:LoadValue( "MODEL_T3J", "T3J_LOTTRB", FGetIdInt( "codLotacao", "", cT3JPath + "/codLotacao",,,,@cInconMsg, @nSeqErrGrv ))
 					EndIf

					If oDados:XPathHasNode(cT3JPath + "/infoAgNocivo/grauExp")
	 					oModel:LoadValue( "MODEL_T3J", "T3J_GRAUEX", FGetIdInt( "grauExp", "", cT3JPath + "/infoAgNocivo/grauExp",,,,@cInconMsg, @nSeqErrGrv))
 					EndIf
						 		
					If oDados:XPathHasNode( cT3JPath + "/infoSimples/indSimples")
	 					oModel:LoadValue( "MODEL_T3J", "T3J_INDCSU", FTafGetVal( cT3JPath + "/infoSimples/indSimples", "C", .F., @aIncons, .F. ) )
 					EndIf
						 		
					nCMK := 1
					cCMKPath := cT3JPath + "/detVerbas[" + AllTrim(Str(nCMK)) + "]"
		
					If nOpc == 4
						For n3 := 1 to oModel:GetModel( "MODEL_CMK" ):Length()
							oModel:GetModel( "MODEL_CMK" ):GoLine( n3 )
							oModel:GetModel( "MODEL_CMK" ):DeleteLine()
						Next n3
					EndIf
		
					//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Descrição da Atividade )
					nCMK := 1
					While oDados:XPathHasNode(cCMKPath)
						
						oModel:GetModel( "MODEL_CMK" ):lValid:= .T.
						
						If nOpc == 4 .or. nCMK > 1
							oModel:GetModel( "MODEL_CMK" ):AddLine()
						EndIf
						
						If oDados:XPathHasNode(cCMKPath + "/codRubr")
							oModel:LoadValue("MODEL_CMK","CMK_CODRUB",FGetIdInt( "codRubr",,FTafGetVal(cCMKPath + "/codRubr", "C", .F., @aIncons,.F.),,.F.,,@cInconMsg, @nSeqErrGrv) )	                              
 						EndIf

						If oDados:XPathHasNode(cCMKPath + "/qtdRubr")
							oModel:LoadValue( "MODEL_CMK", "CMK_QTDRUB", FTafGetVal( cCMKPath + "/qtdRubr"		, "N", .F., @aIncons, .F. ) )
 						EndIf
						
						If oDados:XPathHasNode(cCMKPath + "/vrUnit")
							oModel:LoadValue( "MODEL_CMK", "CMK_VLRUNI", FTafGetVal( cCMKPath + "/vrUnit"		, "N", .F., @aIncons, .F. ) )
 						EndIf
						
						If oDados:XPathHasNode(cCMKPath + "/vrRubr")							
							oModel:LoadValue( "MODEL_CMK", "CMK_VLRRUB", FTafGetVal( cCMKPath + "/vrRubr"		, "N", .F., @aIncons, .F. ) )
 						EndIf
						
						If oDados:XPathHasNode(cCMKPath + "/fatorRubr")							
							oModel:LoadValue( "MODEL_CMK", "CMK_FATORR", FTafGetVal( cCMKPath + "/fatorRubr"		, "N", .F., @aIncons, .F. ) )
 						EndIf
						
						nCMK++
						cCMKPath := cT3JPath + "/detVerbas[" + AllTrim(Str(nCMK)) + "]"
					EndDo
					
					nT15 := 1
					cT15Path := cT3JPath + "/infoSaudeColet/detOper[" + AllTrim(Str(nT15)) + "]"
					
					If nOpc == 4
						For nI := 1 to oModel:GetModel( "MODEL_T15" ):Length()
							oModel:GetModel( "MODEL_T15" ):GoLine( nT15 )
							oModel:GetModel( "MODEL_T15" ):DeleteLine()
						Next nI
					EndIf
					
					nT15 := 1
					While oDados:XPathHasNode(cT15Path)
						
						oModel:GetModel( "MODEL_T15" ):lValid:= .T.
						
						If nOpc == 4 .or. nT15 > 1
							oModel:GetModel( "MODEL_T15" ):AddLine()
						EndIf
							
						If oDados:XPathHasNode(cT15Path + "/cnpjOper"	)
							oModel:LoadValue( "MODEL_T15", "T15_CNPJOP", FTafGetVal( cT15Path + "/cnpjOper"	, "C", .F., @aIncons, .F. ) )
 						EndIf
						
						If oDados:XPathHasNode(cT15Path + "/regANS"	)
							oModel:LoadValue( "MODEL_T15", "T15_REGANS", FTafGetVal( cT15Path + "/regANS"		, "C", .F., @aIncons, .F. ) )
 						EndIf
						
						If oDados:XPathHasNode(cT15Path + "/vrPgTit"	)
							oModel:LoadValue( "MODEL_T15", "T15_VLPGTI", FTafGetVal( cT15Path + "/vrPgTit"		, "N", .F., @aIncons, .F. ) )
 						EndIf
 						
						oModel:LoadValue( "MODEL_T15", "T15_NOMEVE", "S2399" )

						nT16 := 1
						cT16Path := cT15Path + "/detPlano[" + AllTrim(Str(nT16)) + "]"
		
						If nOpc == 4
							For n3 := 1 to oModel:GetModel( "MODEL_T16" ):Length()
								oModel:GetModel( "MODEL_T16" ):GoLine( nT16 )
								oModel:GetModel( "MODEL_T16" ):DeleteLine()
							Next n3
						EndIf
							
						//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Descrição da Atividade )
						nT16 := 1
						While oDados:XPathHasNode(cT16Path)
						
							oModel:GetModel( "MODEL_T16" ):lValid:= .T.
						
							If nOpc == 4 .or. nT16 > 1
								oModel:GetModel( "MODEL_T16" ):AddLine()
							EndIf
							
							oModel:LoadValue( "MODEL_T16", "T16_SEQUEN", STRZERO(nT16,3) )	
				
							If oDados:XPathHasNode(cT16Path + "/tpDep")
								oModel:LoadValue( "MODEL_T16", "T16_TPDEP", FGetIdInt( "tpDep", "", cT16Path + "/tpDep",,,, @cInconMsg, @nSeqErrGrv ) )
 							EndIf
							
							If oDados:XPathHasNode(cT16Path + "/cpfDep")
								oModel:LoadValue( "MODEL_T16", "T16_CPFDEP", FTafGetVal( cT16Path + "/cpfDep"	, "C", .F., @aIncons, .F. ) )
 							EndIf
 							
 							If oDados:XPathHasNode(cT16Path + "/nmDep")
								oModel:LoadValue( "MODEL_T16", "T16_NOMDEP", FTafGetVal( cT16Path + "/nmDep"	, "C", .F., @aIncons, .F. ) )
 							EndIf
 							
 							If oDados:XPathHasNode(cT16Path + "/dtNascto")
								oModel:LoadValue( "MODEL_T16", "T16_DTNDEP", FTafGetVal( cT16Path + "/dtNascto"	, "D", .F., @aIncons, .F. ) )
 							EndIf
						
							If oDados:XPathHasNode(cT16Path + "/vlrPgDep")
								oModel:LoadValue( "MODEL_T16", "T16_VPGDEP", FTafGetVal( cT16Path + "/vlrPgDep"		, "N", .F., @aIncons, .F. ) )
 							EndIf
 							
							oModel:LoadValue( "MODEL_T16", "T16_NOMEVE", "S2399" )
							
							nT16++
							cT16Path := cT15Path + "/detPlano[" + AllTrim(Str(nT16)) + "]"
						EndDo
													
						nT15++
						cT15Path := cT3JPath + "/infoSaudeColet/detOper[" + AllTrim(Str(nT15)) + "]"
					EndDo
					
					nT3J++
					cT3JPath := cT3IPath + "/ideEstabLot[" + AllTrim(Str(nT3J)) + "]"
				EndDo
			
				nT3I++
				cT3IPath := cCabec + "infoTSVTermino/verbasResc/dmDev[" + AllTrim(Str(nT3I)) + "]"
			EndDo	

			nT3H := 1
			cT3HPath := cCabec + "infoTSVTermino/verbasResc/procJudTrab[" + AllTrim(Str(nT3H)) + "]"
			
			If nOpc == 4
				For n3 := 1 to oModel:GetModel( "MODEL_T3H" ):Length()
					oModel:GetModel( "MODEL_T3H" ):GoLine( n3 )
					oModel:GetModel( "MODEL_T3H" ):DeleteLine()
				Next n3
			EndIf
							
			//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Descrição da Atividade )
			nT3H := 1
			While oDados:XPathHasNode(cT3HPath)
			
				oModel:GetModel( "MODEL_T3H" ):lValid:= .T.					
				
				If nOpc == 4 .or. nT3H > 1
					oModel:GetModel( "MODEL_T3H" ):AddLine()
				EndIf
		
				If oDados:XPathHasNode(cT3HPath + "/tpTrib")
					oModel:LoadValue( "MODEL_T3H", "T3H_TPTRIB", FTafGetVal( cT3HPath + "/tpTrib", "C", .F., @aIncons, .F. ) )
 				EndIf
					
 				If oDados:XPathHasNode(cT3HPath + "/nrProcJud")
					cIdProc := FGetIdInt( "nrProcJ", , cT3HPath + "/nrProcJud",,,,@cInconMsg, @nSeqErrGrv)
					oModel:LoadValue("MODEL_T3H", "T3H_IDPROC", cIdProc )	
				EndIf
					
				If !Empty(cIdProc)
					If oDados:XPathHasNode(cT3HPath + "/codSusp" )
						oModel:LoadValue("MODEL_T3H", "T3H_IDSUSP", FGetIdInt( "codSusp","",FTafGetVal( cT3HPath + "/", "C", .F., @aIncons, .F. ),cIdProc,.F.,,@cInconMsg, @nSeqErrGrv) )							
					EndIf
					cCodSusp := Posicione("T5L",1,xFilial("T5L")+oModel:GetValue("MODEL_T3H", "T3H_IDSUSP") ,"T5L_CODSUS")
					oModel:LoadValue( "MODEL_T3H", "T3H_CODSUS", cCodSusp )
				EndIf
 									
				oModel:LoadValue( "MODEL_T3H", "T3H_NOMEVE", "S2399" )
							
				nT3H++
				cT3HPath := cCabec + "infoTSVTermino/verbasResc/procJudTrab[" + AllTrim(Str(nT3H)) + "]"
			EndDo
			
			nC9J := 1
			cC9JPath := cCabec + "infoTSVTermino/verbasResc/infoMV/remunOutrEmpr[" + AllTrim(Str(nC9J)) + "]"
			
			If nOpc == 4
				For n3 := 1 to oModel:GetModel( "MODEL_C9J" ):Length()
					oModel:GetModel( "MODEL_C9J" ):GoLine( n3 )
					oModel:GetModel( "MODEL_C9J" ):DeleteLine()
				Next n3
			EndIf
								
			//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Descrição da Atividade )
			nC9J := 1
			While oDados:XPathHasNode(cC9JPath)
				
				oModel:GetModel( "MODEL_C9J" ):lValid:= .T.
				
				If nOpc == 4 .or. nC9J > 1
					oModel:GetModel( "MODEL_C9J" ):AddLine()
				EndIf
							
				If oDados:XPathHasNode(cC9JPath + "/tpInsc")
					oModel:LoadValue( "MODEL_C9J", "C9J_TPINSC", FTafGetVal( cC9JPath + "/tpInsc"	, "C", .F., @aIncons, .F. ) )
 				EndIf
						
				If oDados:XPathHasNode(cC9JPath + "/nrInsc")
					oModel:LoadValue( "MODEL_C9J", "C9J_NRINSC", FTafGetVal( cC9JPath + "/nrInsc"  ,"C", .F., @aIncons, .F. ) )
 				EndIf

				If oDados:XPathHasNode(cC9JPath + "/codCateg")
					oModel:LoadValue( "MODEL_C9J", "C9J_CODCAT", FGetIdInt( "codCateg", "", cC9JPath + "/codCateg",,,,@cInconMsg, @nSeqErrGrv ) )
 				EndIf
							
				If oDados:XPathHasNode(cC9JPath + "/vlrRemunOE")
					oModel:LoadValue( "MODEL_C9J", "C9J_VLREMU", FTafGetVal( cC9JPath + "/vlrRemunOE","N", .F., @aIncons, .F. ) )
 				EndIf
						
				oModel:LoadValue( "MODEL_C9J", "C9J_NOMEVE", "S2399" )
				
				nC9J++
				cC9JPath := cCabec + "infoTSVTermino/verbasResc/infoMV/remunOutrEmpr[" + AllTrim(Str(nC9J)) + "]"
			EndDo

		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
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
		
		oModel:DeActivate()
		If FindFunction('TafClearModel')
			TafClearModel(oModel)
		EndIf
	EndIf

End Transaction

//Zerando os arrays e os Objetos utilizados no processamento
aSize( aRules, 0 )
aRules := Nil

aSize( aChave, 0 )
aChave := Nil
	
Return{ lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF280Rul
Regras para gravacao das informacoes do registro S-2399 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin
@since 28/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF280Rul( cCabec, cInconMsg, nSeqErrGrv, cCodEvent, cOwner )

Local aRull	as array

Default cCabec		:= "/eSocial/evtTSVTermino/"  
Default cInconMsg		:= ""
Default nSeqErrGrv 	:= 0
Default cCodEvent		:= ""
Default cOwner		:= ""

aRull	:= {}

If TafXNode( oDados , cCodEvent, cOwner,( cCabec + "ideTrabSemVinculo/cpfTrab" )) 
	Aadd( aRull, { "T92_TRABAL", FGetIdInt( "cpfTrab",,cCabec + "ideTrabSemVinculo/cpfTrab",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } ) 					
EndIf

If TafXNode( oDados , cCodEvent, cOwner,(cCabec + "infoTSVTermino/dtTerm"))
	aAdd( aRull, { "T92_DTERAV", FTafGetVal( cCabec + "infoTSVTermino/dtTerm", "D", .F. )} )
EndIf

If TafXNode( oDados , cCodEvent, cOwner,(cCabec + "infoTSVTermino/mtvDesligTSV"))
	aAdd( aRull, {"T92_MOTDES", FGetIdInt( "mtvDesligTSV","", cCabec + "infoTSVTermino/mtvDesligTSV",,,,@cInconMsg, @nSeqErrGrv )})
EndIf

If TafXNode( oDados , cCodEvent, cOwner,( cCabec + "infoTSVTermino/verbasResc/infoMV/indMV" ))
	aAdd( aRull, { "T92_INDMVI" , FTafGetVal( cCabec + "infoTSVTermino/verbasResc/infoMV/indMV" , "C", .F. )} )
EndIf

If TafXNode( oDados , cCodEvent, cOwner,(cCabec + "infoTSVTermino/quarentena/dtFimQuar"))
	aAdd( aRull, { "T92_DTQUA" , FTafGetVal( cCabec + "infoTSVTermino/quarentena/dtFimQuar"	, "D", .F.)} )
EndIf

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF280Vld
Validacao dos dados do registro posicionado, verIficando inconsistencias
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
Function TAF280Vld( cAlias, nRecno, nOpc, lJob )

Local aLogErro	as array
Local aAreaC9V	as array
Local aAreaCUU	as array
Local aDadosUtil	as array

Local cStatus		as char
Local cCateg		as char
Local cCodCat		as char
Local cIndMat		as char
Local cIncIRRF	as char
Local cIncCP		as char
Local cChave		as char

Local nSomaVen31	as numeric
Local nSomaVen32	as numeric
Local nSomaVen34	as numeric
Local nSomaVen35	as numeric
Local nSomaDes31	as numeric
Local nSomaDes32	as numeric
Local nSomaDes34	as numeric
Local nSomaDes35	as numeric
Local nSmVen		as numeric
Local nSmDes		as numeric

Local dC8RDtIni	as date
Local dC8RDtFim	as date
Local dDataTerm	as date

Local lInc31		as logical
Local lInc32		as logical
Local lInc34		as logical
Local lInc35		as logical
Local lValida		as logical

Default cAlias	:= ""
Default nRecno	:= 1
Default nOpc		:= 1
Default lJob		:= .F.

aLogErro	:= {}
aAreaC9V	:= {}
aAreaCUU	:= {}
aDadosUtil	:= {}

cStatus	:= ""
cCateg		:= ""
cCodCat	:= ""
cIndMat	:= ""
cIncIRRF	:= ""			
cIncCP		:= ""
cChave		:= ""

nSomaVen31	:= 0
nSomaVen32	:= 0
nSomaVen34	:= 0
nSomaVen35	:= 0
nSomaDes31	:= 0
nSomaDes32	:= 0
nSomaDes34	:= 0
nSomaDes35	:= 0
nSmVen		:=	0
nSmDes		:=	0

dC8RDtIni	:= Date()
dC8RDtFim	:= Date()
dDataTerm	:= Date()

lInc31		:= .F.
lInc32		:= .F.
lInc34		:= .F.
lInc35		:= .F.
lValida	:= .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T92->( Recno() )

lValida := ( T92->T92_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"T92_ID", "000305", "T92", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else
	aAreaC9V := C9V->(GetArea())
	//Posiciono na C9V ativa
	C9V->(DBSetOrder(16)) // C9V_FILIAL, C9V_ID, C9V_NOMEVE, C9V_ATIVO, R_E_C_N_O_, D_E_L_E_T_
	If C9V->(DBSeek(xFilial("C9V") +  T92->T92_TRABAL + "S2300" + "1"))
		If !Empty(T92->T92_DTERAV)
		
			aDadosUtil  := {}
			AADD(aDadosUtil, {C9V->C9V_ID, T92->T92_DTERAV, "T92_DTERAV"})
			xVldRegra("C9V","REGRA_EXISTE_EVENTO_TSV_INICIO",@aLogErro, aDadosUtil, "T92")
			
			
			aDadosUtil  := {}
			aAdd(aDadosUtil,{T92->T92_DTERAV,,T92->T92_FILIAL}) 
			xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro,aDadosUtil, "T92")
					
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tag obrigatoria para a geracao do XML³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(C9V->C9V_CPF)
			aAdd(aLogErro,{"C9V_CPF","000010","C9V",nRecno}) //"Campo Inconsistente ou Vazio"
		ElseIf !CGC(C9V->C9V_CPF,,.F.)
			aAdd(aLogErro,{"C9V_CPF","000891","C9V", nRecno }) //"O CPF é inválido."
		Else
		
			aAreaCUU := CUU->(getArea())
			CUU->( DbSetOrder( 1 ) ) //CUU_FILIAL, CUU_ID, CUU_VERSAO, CUU_NOMEVE, R_E_C_N_O_, D_E_L_E_T_
			If CUU->(MsSeek(xFilial("CUU") + C9V->(C9V_ID + C9V_VERSAO + C9V_NOMEVE) ))
				aCampos := {}
				aAdd(aCampos,{"C9V_CPF"   ,1}) //Valida CPF
				cChave := Alltrim(C9V->C9V_CPF) + "1"
							
				//Recebo a categoria do trabalhador
				cCatci	:= C9V->C9V_CATCI
				cCateg	:= Posicione("C87",1,xFilial("C87") + cCatci ,"C87_CODIGO")
				//nisTrab
				If !(cCateg $ "901|903|904|") .AND. Empty(C9V->C9V_NIS)
					aAdd( aLogErro, {"C9V_NIS","001068","C9V", nRecno }) //STR1068 - "O preenchimento do campo 'NIS' é obrigatório, exceto se o código de categoria do trabalhador for igual a [901, 903, 904]." 
				EndIf
	
				//codCateg
				If Empty(cCateg)
					aAdd(aLogErro,{"C9V_CATCI","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
				Else
					dbSelectArea('C87') 
					dbSetOrder(2)
					If C87->(MsSeek(xFilial("C87") + cCateg))
						IF !(cCateg == '901')
							aAdd(aCampos,{"C9V_NIS"   ,3}) //Valida campo vazio
						EndIf
						IF cCateg $ ("721")
							If Empty(T92->T92_MOTDES)
								aAdd(aLogErro,{"T92_MOTDES","000010","T92",nRecno}) //Campo Inconsistente ou Vazio
							Else 
								If !(Posicione("CML",1,xFilial("CML") + T92->T92_MOTDES,"CML_CODIGO") $ ("01|02|03|04|05|06|99"))
									aAdd(aLogErro,{"T92_MOTDES", "000006","T92", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
								EndIf
							EndIf
						Else
							If !Empty(T92->T92_MOTDES)
								aAdd(aLogErro,{"T92_MOTDES","000762","T92",nRecno}) //"O motivo de desligamento não deve ser preenchido quando o código da categoria for dIferente de 721."
							EndIf
						EndIf
					Else
						aAdd(aLogErro,{"C9V_CATCI","000010","C9V",nRecno}) //Campo Inconsistente ou Vazio
					EndIf 
				EndIf
				
				// REGRA_DESLIG_VALIDA_DT_DESLIGAMENTO
				If !Empty(T92->T92_DTERAV)
				
					If (T92->T92_DTERAV > Date())
						aAdd(aLogErro,{"T92_DTERAV","000367","T92",nRecno}) //A data do desligamento não pode ser posterior à data atual
					EndIf
					
					IF T92->T92_DTERAV < CUU->CUU_DTINAV .OR. T92->T92_DTERAV < CUU->CUU_DTINCI
						aAdd(aLogErro,{"T92_DTERAV","000730","T92",nRecno}) //"Deve ser uma data posterior a data de admissão do trabalhador e não pode ser superior à data atual." 
					EndIf
						
					If !Empty(T92->T92_DTQUA)
						If T92->T92_DTQUA <= T92->T92_DTERAV
							aAdd(aLogErro,{"T92_DTQUA","000626","T92",nRecno}) //"Deve ser uma data posterior a data de término do contrato." 
						EndIf
					EndIf
				EndIf
				
				//**********************************
				//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/dmDev
				//**********************************
				DBSelectArea("T3I")
				T3I->(DBSetOrder(1))
				If T3I->(MSSeek(xFilial("T3I")+T92->(T92_ID+T92_VERSAO)))
	
					While T3I->(!Eof()) .and. T3I->(T3I_FILIAL+T3I_ID+T3I_VERSAO) == xFilial("T3I") + T92->(T92_ID+T92_VERSAO)
									
						//ideDmDev
						If Empty(T3I->T3I_IDEDMD)
							aAdd(aLogErro,{"T3I_IDEDMD","000010","T92",nRecno}) //Campo Inconsistente ou Vazio
						EndIf
									
						//**********************************
						//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/dmDev/ideEstabLot#
						//**********************************
						DBSelectArea("T3J")
						T3J->(DBSetOrder(1))
									
						If T3J->(MSSeek(xFilial("T3J")+T3I->(T3I_ID+T3I_VERSAO+T3I_IDEDMD)))
							While T3J->(!Eof()) .and. T3J->(T3J_FILIAL+T3J_ID+T3J_VERSAO+T3J_IDEDMD) == xFilial("T3J") + T3I->(T3I_ID+T3I_VERSAO+T3I_IDEDMD)
								
								//tpInsc-nrInsc			
								If Empty(T3J->T3J_ESTABE)
									aAdd(aLogErro,{"T3J_ESTABE","000010","T92",nRecno}) //Campo Inconsistente ou Vazio
								Else
									DBSelectArea("C92")
									C92->(DBSetOrder(5))
									If !(C92->(MSSeek(xFilial("C92")+T3J->T3J_ESTABE+"1")))
										aAdd(aLogErro,{"T3J_ESTABE","000704","T92",nRecno}) //"O número de inscrição não consta na tabela S-1005(Tabela de Estabelecimentos e Obras)."
									Else
										If C92->C92_STATUS $ (" |1|")
											aAdd(aLogErro,{"T3J_ESTABE","000724","T92",nRecno}) //"Número de inscrição não válido. Faça a validação do registro S-1005 (Tabela de Estabelecimentos e Obras)."
										EndIf
									EndIf
									C92->(DbCloseArea())
								EndIf
								
								//codLotacao
								If Empty(T3J->T3J_LOTTRB)
									aAdd(aLogErro,{"T3J_LOTTRB","000010","T92",nRecno}) //Campo Inconsistente ou Vazio
								Else
									DBSelectArea("C99")
									C99->(DBSetOrder(4))
									If !(C99->(MSSeek(xFilial("C99")+T3J->T3J_LOTTRB+"1")))
										aAdd(aLogErro,{"T3J_LOTTRB","000670","T92",nRecno}) // "O código de Lotação deve ser um código existente em S-1020 - Tabela deLotações Tributárias."
									Else
										If C99->C99_STATUS $ (" |1|") 
											aAdd(aLogErro,{"T3J_LOTTRB","000701","T92",nRecno}) //"Número de inscrição não válido. Faça a validação do registro S-1020 (Tabela de Lotações Tributárias)."
										EndIf
									EndIf
								EndIf
											
								//**********************************
								//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/dmDev/ideEstabLot/detVerbas#
								//**********************************			
								DBSelectArea("CMK")
								CMK->(DBSetOrder(1))
								If CMK->(MSSeek(xFilial("CMK")+T3J->(T3J_ID+T3J_VERSAO+T3J_IDEDMD+T3J_ESTABE+T3J_LOTTRB)))
	
									lInc31 	:= .F.
									lInc32 	:= .F.
									lInc34 	:= .F.
									lInc35	 	:= .F.
									nSomaDes31	:= 0
									nSomaVen31	:= 0
									nSomaDes32	:= 0
									nSomaVen32	:= 0
									nSomaDes34	:= 0
									nSomaVen34	:= 0
									nSomaDes35	:= 0
									nSomaVen35	:= 0
									nSmVen 	:= 0
									nSmDes 	:= 0
	
									While CMK->(!Eof()) .and. CMK->(CMK_FILIAL+CMK_ID+CMK_VERSAO+CMK_IDEDMD+CMK_ESTABE+CMK_LOTTRB) == xFilial("T3J") + T3J->(+T3J_ID+T3J_VERSAO+T3J_IDEDMD+T3J_ESTABE+T3J_LOTTRB)	
										//codRubr
										If Empty(CMK->CMK_CODRUB)
											aAdd(aLogErro,{"CMK_CODRUB","000010","T92",nRecno}) //Campo Inconsistente ou Vazio
										Else
											DBSelectArea("C8R")
											C8R->(DBSetOrder(5))//C8R_FILIAL+C8R_ID+C8R_ATIVO
											If C8R->(MSSeek(xFilial("C8R")+CMK->CMK_CODRUB+"1"))
												If !(C8R->C8R_STATUS $ ("0|4|"))
													aAdd(aLogErro,{"CMK_CODRUB","000882","T92",nRecno})//"O código não é válido. Faça a validação no evento S-1010 - Tabela de Rubricas."
												EndIf
												
												dDataTerm	:= T92->T92_DTERAV
												dC8RDtIni	:= CTOD("01/"+ Substr(C8R->C8R_DTINI,1,2)+ "/" + Substr(C8R->C8R_DTINI,3))
												dC8RDtFim 	:= CTOD("01/"+ Substr(C8R->C8R_DTFIN,1,2)+ "/" + Substr(C8R->C8R_DTFIN,3))
												
												If ( dDataTerm < dC8RDtIni ) .OR. ( !Empty(dC8RDtFim) .And. ( dDataTerm > dC8RDtFim ) ) 
													aAdd(aLogErro,{"CMK_CODRUB","001029","T92",nRecno})//"A Rubrica deve possuir um período vigente no mês da data do término, informada no campo {dtTerm}."
												EndIf
													
												cCodCat 	:= Posicione( "C87", 1, xFilial( "C87" ) + C9V->C9V_CATCI, "C87_CODIGO" )
													
												//codIncCP
												If C8T->( MsSeek( xFilial( "C8T" ) + C8R->C8R_CINTPS ) )
												 	cIncCP := C8T->C8T_CODIGO
													//a)Não pode ser utilizada rubrica: cujo {codIncCP} em S-1010 seja igual a [23, 24, 61];
													If ( C8T->C8T_CODIGO $ ( "23|24|61" ) )
														aAdd( aLogErro, { "CMK_CODRUB", "001082", "T92", nRecno } ) //"Não pode ser utilizada rubrica, cujo {codIncCP} em S-1010 seja igual a [23|24|61]."
													EndIf
														
													//c)Não pode ser utilizada rubrica: cujo {codIncCp} em S-1010 seja igual a [25, 26, 51] se {codCateg} pertencer a um dos grupos 'contribuinte individual' ou 'bolsistas' da Tabela 01
													If C8T->C8T_CODIGO $ ( "25|26|51" ) .and. cCodCat $ "701|711|712|721|722|723|731|734|738|741|751|761|771|781|901|902|903|904|905|"
														aAdd( aLogErro, { "CMK_CODRUB", "001061", "T92", nRecno } ) //"Não pode ser utilizada rubrica, cujo {codIncCP} em S-1010 seja igual a [25|26|51] se {codCateg} pertencer a um dos grupos 'contribuinte individual' ou 'bolsistas' da Tabela 01 (Categoria de Trabalhadores)."
													EndIf
													
												EndIf
												
												//b) Não pode ser utilizada rubrica: cujo {codIncIRRF} em S-1010 seja igual a [31, 32, 33, 34, 35, 51, 52, 53, 54, 55, 81, 82, 83];
												cIncIRRF := Posicione( "C8U" , 1 , xFilial( "C8U" ) + C8R->C8R_CINTIR , "C8U_CODIGO" )
						
												If cIncIRRF $ "31,32,33,34,35,51,52,53,54,55,81,82,83"
													aAdd( aLogErro , { "CMK_CODRUB" , "001057" , "T92" , nRecno } ) //"Não pode ser utilizada rubrica cujo {codIncIRRF} em S-1010 seja igual a [31, 32, 33, 34, 35, 51, 52, 53, 54, 55, 81, 82, 83]."
												EndIf
																	
	
												If cIncCP == "31"
													lInc31 := .T.
													If C8R->C8R_INDTRB $ "2|4"
														nSomaDes31 += CMK->CMK_VLRRUB
													ElseIf C8R->C8R_INDTRB $ "1|3"
														nSomaVen31 += CMK->CMK_VLRRUB
													EndIf
												ElseIf cIncCP == "32"
													lInc32 := .T.
													If C8R->C8R_INDTRB $ "2|4"
														nSomaDes32 += CMK->CMK_VLRRUB
													ElseIf C8R->C8R_INDTRB $ "1|3"
														nSomaVen32 += CMK->CMK_VLRRUB
													EndIf
												ElseIf cIncCP == "34"
													lInc34 := .T.
													If C8R->C8R_INDTRB $ "2|4"
														nSomaDes34 += CMK->CMK_VLRRUB
													ElseIf C8R->C8R_INDTRB $ "1|3"
														nSomaVen34 += CMK->CMK_VLRRUB
													EndIf
												ElseIf cIncCP == "35"
													lInc35 := .T.
													If C8R->C8R_INDTRB $ "2|4"
														nSomaDes35 += CMK->CMK_VLRRUB
													ElseIf C8R->C8R_INDTRB $ "1|3"
														nSomaVen35 += CMK->CMK_VLRRUB
													EndIf
												EndIf
												
												//ideTabRubr
												If Empty(C8R->C8R_IDTBRU)
													aAdd( aLogErro, { "CMK_CODRUB", "000999", "T92", nRecno } ) //"O campo {ideTabRubr} deve ser preenchido para a rubrica informada."
												EndIf
												
												If C8R->C8R_INDTRB $ "1"
													nSmVen += CMK->CMK_VLRRUB
												ElseIf C8R->C8R_INDTRB $ "2"
													nSmDes += CMK->CMK_VLRRUB
												EndIf
												
											Else
												aAdd(aLogErro,{"CMK_CODRUB","000889","T92",nRecno}) //"O código informado deve existir na tabela S-1010 - Tabela de Rubricas."
											EndIf									
											C8R->(DbCloseArea())
																					
											//vrRubr
											If CMK->CMK_VLRRUB == 0
												aAdd(aLogErro,{"CMK_VLRRUB","000520","T92",nRecno})  //"O valor informado no campo deve ser maior que 0 (zero)"
											EndIf
										EndIf
													
										CMK->(DBSkip())
									EndDo
									
									//Para as rubricas cujo {codIncCP} = [31, 32, 34, 35], o somatório do valor das rubricas cujo ({tpRubr} = [2,4]) deverá ser maior
									//ou igual ao somatório do valor das rubricas cujo ({tpRubr} = [1,3]), considerando cada um dos códigos {codIncCP} individualmente.
									If	( lInc31 .and. nSomaDes31 < nSomaVen31 ) .or.;
										( lInc32 .and. nSomaDes32 < nSomaVen32 ) .or.;
										( lInc34 .and. nSomaDes34 < nSomaVen34 ) .or.;
										( lInc35 .and. nSomaDes35 < nSomaVen35 )
										aAdd( aLogErro, { "CMK_VLRRUB", "000971", "T92", nRecno } ) //"Para as rubricas cujo {codIncCP} = [31, 32, 34, 35], o somatório do valor das rubricas cujo ({tpRubr} = [2,4]) deverá ser maior ou igual ao somatório do valor das rubricas cujo ({tpRubr} = [1,3]), considerando cada um dos códigos {codIncCP} individualmente."
									EndIf
									
									//O somatório dos Vencimentos deve ser maior ou igual ao somatório dos Descontos.
									If !(nSmVen >= nSmDes )
										aAdd( aLogErro , { "CMK_VLRRUB" , "000972" , "T92" , nRecno } ) //O somatório dos Vencimentos deve ser maior ou igual ao somatório dos Descontos.
									EndIf
								Else
									aAdd( aLogErro , { "CMK_CODRUB" , "001115" , "T92" , nRecno } )  //STR1115 - "As informações relativas às Verbas Rescisórias do trabalhador {detVerbas} é obrigatório se houver a identificação do Estabelecimento/Lotação {ideEstabLot} informado."
								EndIf
								CMK->(DbCloseArea())
								//--------------------//--------------	
							
								//**********************************
								//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/dmDev/ideEstabLot/infoSaudeColet/detOper#
								//**********************************	
								DBSelectArea("T15")
								T15->(DBSetOrder(1))
								If T15->(MSSeek(xFilial("CMK")+T3J->(T3J_ID+T3J_VERSAO+T3J_IDEDMD+T3J_ESTABE+T3J_LOTTRB)))
									While T15->(!Eof()) .and. T15->(T15_FILIAL+T15_ID+T15_VERSAO+T15_RECIBO+T15_ESTABE+T15_LOTACA) == xFilial("T15") + T3J->(+T3J_ID+T3J_VERSAO+T3J_IDEDMD+T3J_ESTABE+T3J_LOTTRB)
										
										//cnpjOper
										If Empty(T15->T15_CNPJOP)
											aAdd(aLogErro,{"T15_CNPJOP","000010","T92",nRecno}) //Campo Inconsistente ou Vazio
										Else
											If !CGC(T15->T15_CNPJOP,,.F.)
												aAdd(aLogErro,{"T15_CNPJOP","000651","T92",nRecno})	//"O CNPJ é inválido."
											Else
												//regANS
												If Empty(T15->T15_REGANS)
													aAdd(aLogErro,{"T15_REGANS","000010","T92",nRecno}) //Campo Inconsistente ou Vazio
												EndIf
												//vrPgTit
												If T15->T15_VLPGTI == 0
													aAdd(aLogErro,{"T15_VLPGTI","000010","T92",nRecno}) //Campo Inconsistente ou Vazio
												EndIf
											EndIf
										EndIf
										
										//**********************************
										//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/dmDev/ideEstabLot/infoSaudeColet/detOper/detPlano#
										//**********************************	
										DBSelectArea("T16")
										T16->(DBSetOrder(1))
										If T16->(MSSeek(xFilial("CMK")+T15->(T15_ID+T15_VERSAO+T15_RECIBO+T15_ESTABE+T15_LOTACA+T15_CNPJOP)))
											While T16->(!Eof()) .and. T16->(T16_FILIAL+T16_ID+T16_VERSAO+T16_RECIBO+T16_ESTABE+T16_LOTACA+T16_CNPJOP) == xFilial("T15") + T15->(T15_ID+T15_VERSAO+T15_RECIBO+T15_ESTABE+T15_LOTACA+T15_CNPJOP)


												If xFunAge(T16->T16_DTNDEP, dDataBase) >= 12
																				
													//tpDep
													If Empty(T16->T16_TPDEP)
														aAdd( aLogErro, {"T16_TPDEP", "000010", "T16", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
													Else
														xValRegTab( "CMI", T16->T16_TPDEP, 1, , @aLogErro,, { "T92", "T16_TPDEP", nRecno } )
													EndIf
															
													//cpfDep
													If Empty(T16->T16_CPFDEP)
														aAdd(aLogErro,{"T16_CPFDEP","000939","T92", nRecno }) //"O preenchimento é obrigatório se for maior de doze anos."
													EndIf		
												EndIf
												
												If !Empty(T16->T16_CPFDEP)
													If !CGC(T16->T16_CPFDEP,,.F.)
														aAdd(aLogErro,{"T16_CPFDEP","000891","T92", nRecno }) //"O CPF é inválido."
													Else
														If SM0->M0_CGC == T16->T16_CPFDEP
															aAdd( aLogErro, { "T16_CPFDEP", "001023", "T92", nRecno } ) //STR1023 - "Em arquivo de empregador Pessoa Física, deve ser dIferente do CPF informado em {ideEmpregador}."
														EndIf
														If 	xVldCPFDep("T16", T16->T16_CPFDEP, "2399" )
															Aadd( aLogErro, { "T16_CPFDEP", "000968", "T92", nRecno } ) // STR0968 - Não pode haver mais de um dependente com o mesmo número do CPF.
														EndIf
													EndIf
												EndIf																							
														
												//nmDep
												If Empty(T16->T16_NOMDEP)
													aAdd(aLogErro,{"T16_NOMDEP","000010","T92",nRecno}) //"Campo Inconsistente ou Vazio"
												Else
													if !TafLayESoc("02_04_02")
														xVldRegra( "C9V", "REGRA_GERAL_VALIDA_NOME", @aLogErro, { T16->T16_NOMDEP, "T16_NOMDEP", "T16" }, "T92" )
													endif
												EndIf
														
												//dtNascto
												If Empty(T16->T16_DTNDEP)
													aAdd(aLogErro,{"T16_DTNDEP","000010","T92",nRecno}) //"Campo Inconsistente ou Vazio"
												EndIf
														
												//vlrPgDep
												If Empty(T16->T16_VPGDEP)
													aAdd(aLogErro,{"T16_VPGDEP","000010","T92",nRecno}) //"Campo Inconsistente ou Vazio"
												EndIf
														
												T16->(DBSkip())
											EndDo
										EndIf
										T16->(DbCloseArea())
										//--------------------//--------------			
											
										T15->(DBSkip())
									EndDo
								EndIf
								T15->(DbCloseArea())
								//--------------------//--------------
									
								//**********************************
								//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/dmDev/ideEstabLot/infoAgNocivo#
								//**********************************						
								//grauExp
								If !Empty(T3J->T3J_GRAUEX)
									xValRegTab( "C88", T3J->T3J_GRAUEX, 1, , @aLogErro, /*Data validacao periodo*/, { "T92", "T3J_GRAUEX", nRecno } )
								EndIf
								//--------------------//--------------	
										
								//**********************************
								//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/dmDev/ideEstabLot/infoSimples#
								//**********************************
								//indSimples
								If !Empty(T3J->T3J_INDCSU)
									If !(T3J->T3J_INDCSU $ ("1|2|3|"))
										aAdd(aLogErro,{"T3J_INDCSU", "000006","T92", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
									EndIf
								EndIf
										
								T3J->(DBSkip())
							EndDo
						Else
							aAdd(aLogErro,{"T3J_ESTABE", "001114","T92", nRecno } ) //STR1114 - "A Identificação do Estabelecimento/Lotação {ideEstabLot} é obrigatório se houver demonstrativo de valores {dmDev} informado."
						EndIf
						T3J->(DbCloseArea())
						//--------------------//--------------	
							
						T3I->(DBSkip())
					EndDo
				EndIf
				T3I->(DbCloseArea())
				//--------------------//--------------
														
				//**********************************
				//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/procJudTrab#
				//**********************************
				DBSelectArea("T3H")
				T3H->(DBSetOrder(1))
				If T3H->( MSSeek( xFilial("T3H") + T92->(T92_ID + T92_VERSAO )))	
					While T3H->(!Eof()) .and. T3H->(T3H_FILIAL + T3H_ID + T3H_VERSAO) == xFilial("T3H") +  T92->(T92_ID + T92_VERSAO )
						
						//tpTrib
						If Empty(T3H->T3H_TPTRIB)
							aAdd(aLogErro,{"T3H_TPTRIB","000010","T92",nRecno}) //Campo Inconsistente ou Vazio
						Else
							If !(T3H->T3H_TPTRIB $ ("1|2|3|4|"))
								aAdd(aLogErro,{"T3H_TPTRIB", "000006","T92", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
							EndIf
						EndIf	
						
						//nrProcJud
						If Empty(T3H->T3H_IDPROC)
						 	aAdd(aLogErro,{"T3H_IDPROC","000010","T92",nRecno}) //Campo Inconsistente ou Vazio
						Else
							C1G->( DBSetOrder(8) )	
							If C1G->( MsSeek( xFilial("C1G") + T3H->T3H_IDPROC + '1' ) )
								//processo judicia cujo {indMatProc} seja igual a: - [1] se {tpTrib} = [1, 2]; - [7] se {tpTrib} = [3]; - [8] se {tpTrib} = [4].
								cIndMat := AllTrim( TAFGetValue("LE7", 3, xFilial("LE7")+C1G->C1G_INDMAT, "LE7_CODIGO") )
								If T3H->T3H_TPTRIB $ ("1|2") .and. !(cIndMat == "1") 
									AADD(aLogErro,{"T3H_IDPROC","000980","T3H", nRecno }) //000980 - "Informar um número de processo cadastrado através do evento S-1070, cujo Indicativo da matéria do processo seja igual a 1."		
								ElseIf T3H->T3H_TPTRIB $ ("3") .and. !(cIndMat == "7")
									AADD(aLogErro,{"T3H_IDPROC","001038","T3H", nRecno }) //"Informar um número de processo cadastrado através do evento S-1070, cujo indicativo da matéria do processo seja igual a 7."	
								ElseIf T3H->T3H_TPTRIB $ ("4") .and. !(cIndMat == "8")
									AADD(aLogErro,{"T3H_IDPROC","001039","T3H", nRecno }) //"Informar um número de processo cadastrado através do evento S-1070, cujo indicativo da matéria do processo seja igual a 8."
								Else
									xValRegTab( "C1G", T3H->T3H_IDPROC+"1", 8, , @aLogErro, , { "T92", "T3H_IDPROC", nRecno } )
								EndIf
							EndIf
						EndIf
						
						//codSusp
						If Empty(T3H->T3H_IDSUSP)
							if TafLayESoc("02_04_02")
								if T3H->T3H_TPTRIB $ "12"
									aAdd(aLogErro,{"T3H_CODSUS","001028","C1G",nRecno}) //"O preenchimento do Código do Indicativo da Suspensão, atribuído pelo empregador em S-1070, é obrigatório."
								endif
							else
								aAdd(aLogErro,{"T3H_CODSUS","001028","C1G",nRecno}) //"O preenchimento do Código do Indicativo da Suspensão, atribuído pelo empregador em S-1070, é obrigatório."
							endif
						Else
							//Chave de busca na tabela FILHO ou Consulta padrao
							xValRegTab("T5L",T3H->T3H_IDSUSP,1,,@aLogErro,,{ "T92","T3H_CODSUS", nRecno })
						EndIf

						T3H->(DBSkip())	
					EndDo
				
				EndIf
				T3H->(DbCloseArea())
				//--------------------//--------------							
				//**********************************
				//#eSocial/evtTSVTermino/infoTSVTermino/verbasResc/infoMV#
				//**********************************
				DBSelectArea("C9J")
				C9J->(DBSetOrder(1))
				If C9J->( MSSeek( xFilial("C9J") + T92->(T92_ID + T92_VERSAO )))	
					While C9J->(!Eof()) .and. C9J->(C9J_FILIAL + C9J_ID + C9J_VERSAO) == xFilial("C9J") + T92->(T92_ID + T92_VERSAO )					
						//tpInsc
						If Empty(C9J->C9J_TPINSC)
							aAdd(aLogErro,{"C9J_TPINSC","000010","T92",nRecno}) //Campo Inconsistente ou Vazio
						ElseIf !(C9J->C9J_TPINSC $ ("1|2|"))
							aAdd(aLogErro,{"C9J_TPINSC", "000006","T92", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
						Else
							//nrInsc
							If Empty(C9J->C9J_NRINSC)
								aAdd(aLogErro,{"C9J_NRINSC","000010","T92",nRecno}) //Campo Inconsistente ou Vazio
							ElseIf !XVldTNrIns( C9J->C9J_TPINSC, C9J->C9J_NRINSC, .T. )
								aAdd( aLogErro, { "C9J_NRINSC", "000739", "T92", nRecno } ) //STR0739 - "Se o 'Tipo de inscrição' for igual a '1-CNPJ', deve ser um número de CNPJ válido, caso o 'Tipo de inscrição' for igual a '2-CPF', deve ser um CPF válido."                                                                                                                                                                                                                                                                                                                                                         
							EndIf
						EndIf
						
						//vlrRemunOE
						If C9J->C9J_VLREMU <= 0 
							aAdd(aLogErro,{"C9J_VLREMU","000520","T92",nRecno}) //STR0520 - "O valor informado no campo deve ser maior que 0 (zero)."
						EndIf
						
						C9J->(DBSkip())	
					EndDo
				Else
					aAdd(aLogErro,{"C9J_TPINSC","001116","T92",nRecno}) //
				EndIf
				C9J->(DbCloseArea())
				//----------------//----------------
				
			EndIf
			RestArea(aAreaCUU)
		
		EndIf
	Else
		aAdd(aLogErro,{"T92_TRABAL","000010","T92",nRecno}) //Campo Inconsistente ou Vazio
	EndIf
	RestArea(aAreaC9V)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	
	T92->(dbGoto(nRecno))
	
	If RecLock("T92",.F.)
		T92->T92_STATUS := cStatus
		T92->(MsUnlock())
	EndIf
	
EndIf

//Nao apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)
//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@Author Vitor Henrique Ferreira
@Since 30/06/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc )

Local cVerAnt	 	as char
Local cProtocolo 	as char
Local cVersao	 	as char
Local cChvRegAnt 	as char
Local cEvento	   	as char
Local cId			as char

Local nOperation 	as numeric
Local nI         	as numeric
Local nIJAdd	 	as numeric
Local nIKAdd	 	as numeric

Local aGrava		as array
Local aGravaT3H	as array
Local aGravaC9J	as array
Local aGravaT3I	as array
Local aGravaT3J	as array
Local aGravaCMK  	as array
Local aGravaT15  	as array
Local aGravaT16 	as array

Local oModelT92  	as object
Local oModelC9J 	as object
Local oModelT3H	as object
Local oModelT3I	as object
Local oModelT3J	as object
Local oModelCMK	as object
Local oModelT15	as object
Local oModelT16	as object

Local lInclui 	as logical		

Default oModel	:= Nil
Default nRecno	:= 1
Default lRotExc	:= .F.	

cVerAnt	:= ""
cProtocolo	:= ""
cVersao	:= ""
cChvRegAnt	:= ""
cEvento	:= ""
cId			:= ""

nOperation	:= oModel:GetOperation()
nI        	:= 0
nIJAdd	 	:= 0
nIKAdd	 	:= 0

aGrava		:= {}
aGravaT3H	:= {}
aGravaC9J	:= {}
aGravaT3I	:= {}
aGravaT3J	:= {}
aGravaCMK 	:= {}
aGravaT15 	:= {}
aGravaT16 	:= {}

oModelT92 	:= oModel:GetModel( "MODEL_T92" )
oModelC9J 	:= oModel:GetModel( "MODEL_C9J" )
oModelT3H 	:= oModel:GetModel( "MODEL_T3H" )
oModelT3I 	:= oModel:GetModel( "MODEL_T3I" )
oModelT3J 	:= oModel:GetModel( "MODEL_T3J" )
oModelCMK	:= oModel:GetModel( "MODEL_CMK" )
oModelT15	:= oModel:GetModel( "MODEL_T15" )
oModelT16	:= oModel:GetModel( "MODEL_T16" )

lInclui := ( nOperation == MODEL_OPERATION_INSERT )	

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )				

	//Posiciona o item
	T92->( DBGoTo( nRecno ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt    := oModelT92:GetValue( "T92_VERSAO" )
	cProtocolo := oModelT92:GetValue( "T92_PROTUL" )
	cEvento    := oModelT92:GetValue( "T92_EVENTO" )
	cId        := oModelT92:GetValue( "T92_ID" )
	
	//Funcao para carregar os valores correntes do cadastro
	TAF280Carr( oModel, oModelT92, oModelC9J, oModelT3H, oModelT3I, oModelT3J, oModelCMK, oModelT15, oModelT16, aGrava, aGravaC9J, aGravaT3H, aGravaT3I, aGravaT3J, aGravaCMK, aGravaT15, aGravaT16 )	 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seto o campo como Inativo e gravo a versao do novo registro³
	//³no registro anterior                                       ³
	//|                                                           |
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FAltRegAnt( "T92", "2" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu preciso setar a operacao do model³
	//³como Inclusao                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oModel:DeActivate()
	oModel:SetOperation( 3 )
	oModel:Activate()
			
	//Esta funcao desativa o model corrente e inicia a operacao de inclusao das operacoes realizadas
	TAF280Comm( oModel, oModelT92, oModelC9J, oModelT3H, oModelT3I, oModelT3J, oModelCMK, oModelT15, oModelT16, aGrava, aGravaC9J, aGravaT3H, aGravaT3I, aGravaT3J, aGravaCMK, aGravaT15, aGravaT16, lInclui )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao que sera gravada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVersao := xFunGetVer()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oModel:LoadValue( "MODEL_T92", "T92_VERSAO", cVersao    )
	oModel:LoadValue( "MODEL_T92", "T92_VERANT", cVerAnt    )
	oModel:LoadValue( "MODEL_T92", "T92_PROTPN", cProtocolo )
	oModel:LoadValue( "MODEL_T92", "T92_PROTUL", ""         )
	oModel:LoadValue( "MODEL_T92", "T92_ID"	 , cId        )
	oModel:LoadValue( "MODEL_T92", "T92_EVENTO", "E" )
	oModel:LoadValue( "MODEL_T92", "T92_ATIVO" , "1" )
		
	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_T92', 'T92' )	
	EndIf	
		
	FwFormCommit( oModel )
	TAFAltStat( 'T92',"6" )

Return ( .T. )
