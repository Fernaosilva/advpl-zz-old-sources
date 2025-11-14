#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA407.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA407
Cadastro MVC de Pagamentos de Rendimentos do Trabalho - S-1210
 
@author Vitor Siqueira 
@since 11/05/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAFA407()

Local oBrw	:= FWmBrowse():New()

If TafAtualizado()
	
	If TAFColumnPos( "LE2_SEQUEN" )
		oBrw:SetDescription( STR0001 )	//"Pagamentos de Rendimentos do Trabalho"
		oBrw:SetAlias( 'T3P')
		oBrw:SetMenuDef( 'TAFA407' )
		oBrw:SetCacheView( .F. )
		
		If FindFunction('TAFSetFilter')
			oBrw:SetFilterDefault(TAFBrwSetFilter("T3P","TAFA407","S-1210"))
		Else
			oBrw:SetFilterDefault( "T3P_ATIVO == '1'" )
		EndIf

		oBrw:SetOnlyFields( { 'T3P_FILIAL','T3P_BENEFI','T3P_INDAPU','T3P_PERAPU' } ) 
		TafLegend(2,"T3P",@oBrw)
		oBrw:Activate()
	Else
		MsgInfo("Ambiente desatualizado (LE2_SEQUEN).")
	EndIf

EndIf 

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Vitor Siqueira 
@since 29/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF407Xml" , "1" } )
Aadd( aFuncao, { "" , "TAF407Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'T3P' )" , "10" } )

//Chamo a Browse do Histórico
If FindFunction( "xNewHisAlt" ) 
	Aadd( aFuncao, { "" , "xNewHisAlt( 'T3P', 'TAFA407' )" , "3" } )
Else
	Aadd( aFuncao, { "" , "xFunHisAlt( 'T3P', 'TAFA407' )" , "3" } )
EndIf

Aadd( aFuncao, { "" , "TAFXmlLote( 'T3P', 'S-1210' , 'evtPgtos' , 'TAF407Xml' )" , "5" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0002 Action "VIEWDEF.TAFA407" OPERATION 2 ACCESS 0 //"Visualizar"
	
	// Menu dos extemporâneos
	If FindFunction( "xNewHisAlt" ) .AND. FindFunction( "xTafExtmp" ) .And. xTafExtmp()
		aRotina	:= xMnuExtmp( "TAFA407", "T3P" )
	EndIf
Else
	aRotina	:=	xFunMnuTAF( "TAFA407" , , aFuncao)
EndIf

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Vitor Siqueira 
@since 29/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruT3P	:= 	FWFormStruct( 1, 'T3P' )
Local oStruT3Q 	:= 	FWFormStruct( 1, 'T3Q' )
Local oStruT3R 	:= 	FWFormStruct( 1, 'T3R' )
Local oStruLE2 	:= 	FWFormStruct( 1, 'LE2' )
Local oStruLE3 	:= 	FWFormStruct( 1, 'LE3' )
Local oStruLE4 	:= 	FWFormStruct( 1, 'LE4' )
Local oStruT5V  := 	FWFormStruct( 1, 'T5V' )
Local oStruT5U  := 	FWFormStruct( 1, 'T5U' )
Local oStruT5Y	:= 	FWFormStruct( 1, 'T5Y' )
Local oStruT5Z	:= 	FWFormStruct( 1, 'T5Z' )
Local oStruT5X  := 	FWFormStruct( 1, 'T5X' )
Local oStruT6P	:= 	FWFormStruct( 1, 'T6P' )
Local oStruT6Q 	:= 	FWFormStruct( 1, 'T6Q' )
Local oStruT6R 	:= 	FWFormStruct( 1, 'T6R' )
LocaL oModel 	:=  MPFormModel():New( 'TAFA407' , , , {|oModel| SaveModel( oModel ) } )  
Local nOperacao	:= oModel:GetOperation()

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

//*********************************************************
//Aba - Identificação do beneficiário de pagamento
//*********************************************************
oModel:AddFields("MODEL_T3P",/*cOwner*/,oStruT3P)
oModel:GetModel("MODEL_T3P"):SetPrimaryKey({"T3P_FILIAL","T3P_ID","T3P_VERSAO"})

oModel:AddGrid("MODEL_T3Q", "MODEL_T3P", oStruT3Q)
oModel:GetModel("MODEL_T3Q"):SetOptional( .T. )
oModel:GetModel("MODEL_T3Q"):SetUniqueLine( { "T3Q_DTPGTO","T3Q_TPPGTO"} )
oModel:GetModel('MODEL_T3Q'):SetMaxLine(60) 

//*********************************************************
//Aba - Detalhamento de Eventos 1200, 1202, 2299 e 2399
//*********************************************************
oModel:AddGrid( "MODEL_T3R", "MODEL_T3Q", oStruT3R)
oModel:GetModel("MODEL_T3R"):SetOptional( .T. )
oModel:GetModel("MODEL_T3R"):SetUniqueLine({ "T3R_PERREF","T3R_IDEDMD", "T3R_INDPGT"  })                                    
oModel:GetModel('MODEL_T3R'):SetMaxLine(200) 

//*********************************************************
//Aba - Retenções de Pagamento Total
//*********************************************************
oModel:AddGrid( "MODEL_LE2", "MODEL_T3R", oStruLE2)
oModel:GetModel("MODEL_LE2"):SetOptional( .T. )
oModel:GetModel("MODEL_LE2"):SetUniqueLine( { "LE2_IDRUBR", "LE2_SEQUEN"} )                                    
oModel:GetModel('MODEL_LE2'):SetMaxLine(99) 

oModel:AddGrid(	"MODEL_LE3", "MODEL_LE2", oStruLE3)
oModel:GetModel("MODEL_LE3"):SetOptional( .T. )
oModel:GetModel("MODEL_LE3"):SetUniqueLine( {"LE3_CPFBEN"} )
oModel:GetModel('MODEL_LE3'):SetMaxLine(99) 

//*********************************************************
//Aba - Informação de Pagamento Parcial
//*********************************************************
oModel:AddGrid( "MODEL_LE4", "MODEL_T3R", oStruLE4)
oModel:GetModel("MODEL_LE4"):SetOptional( .T. )
oModel:GetModel("MODEL_LE4"):SetUniqueLine( { "LE4_IDRUBR"} )                                    
oModel:GetModel('MODEL_LE4'):SetMaxLine(99) 

//*********************************************************
//Aba - Benefiários Previdenciários
//*********************************************************
oModel:AddGrid( "MODEL_T6P", "MODEL_T3Q", oStruT6P)
oModel:GetModel("MODEL_T6P"):SetOptional( .T. )
oModel:GetModel("MODEL_T6P"):SetUniqueLine({ "T6P_PERREF","T6P_IDEDMD","T6P_INDPGT"})
oModel:GetModel('MODEL_T6P'):SetMaxLine(200) 

//*********************************************************
//Aba - Retenções de Pagamento Total
//*********************************************************
oModel:AddGrid(	"MODEL_T6Q", "MODEL_T6P", oStruT6Q)
oModel:GetModel("MODEL_T6Q"):SetOptional( .T. )
oModel:GetModel("MODEL_T6Q"):SetUniqueLine( { "T6Q_IDRUBR" } )
oModel:GetModel('MODEL_T6Q'):SetMaxLine(99) 

//*********************************************************
//Aba - Informação de Pagamento Parcial
//*********************************************************
oModel:AddGrid(	"MODEL_T6R", "MODEL_T6P", oStruT6R)
oModel:GetModel("MODEL_T6R"):SetOptional( .T. )
oModel:GetModel("MODEL_T6R"):SetUniqueLine( { "T6R_IDRUBR"} )                                    
oModel:GetModel('MODEL_T6R'):SetMaxLine(99) 

//*********************************************************
//Aba - Pagamentos Efetuados Relativos a Férias
//*********************************************************
oModel:AddGrid( "MODEL_T5U", "MODEL_T3Q", oStruT5U)
oModel:GetModel("MODEL_T5U"):SetOptional( .T. )
oModel:GetModel("MODEL_T5U"):SetUniqueLine({"T5U_IDCATE", "T5U_DTINIG", "T5U_QTDIAS"})                                    
oModel:GetModel('MODEL_T5U'):SetMaxLine(5) 

oModel:AddGrid(	"MODEL_T5Y", "MODEL_T5U", oStruT5Y)
oModel:GetModel("MODEL_T5Y"):SetOptional( .T. )
oModel:GetModel("MODEL_T5Y"):SetUniqueLine( {"T5Y_IDRUBR"} )                                    
oModel:GetModel('MODEL_T5Y'):SetMaxLine(99) 

oModel:AddGrid( "MODEL_T5Z", "MODEL_T5Y", oStruT5Z)
oModel:GetModel("MODEL_T5Z"):SetOptional( .T. )
oModel:GetModel("MODEL_T5Z"):SetUniqueLine( { "T5Z_CPFBEN"} )                                    
oModel:GetModel('MODEL_T5Z'):SetMaxLine(99) 

//*********************************************************
//Aba - Pagamentos Relativos a Competências Anteriores
//*********************************************************
oModel:AddGrid(	"MODEL_T5V", "MODEL_T3Q", oStruT5V)
oModel:GetModel("MODEL_T5V"):SetOptional( .T. )
oModel:GetModel("MODEL_T5V"):SetUniqueLine({"T5V_IDCATE"})                                    
oModel:GetModel('MODEL_T5V'):SetMaxLine(99) 

oModel:AddGrid(	"MODEL_T5X", "MODEL_T5V", oStruT5X)
oModel:GetModel("MODEL_T5X"):SetOptional( .T. )
oModel:GetModel("MODEL_T5X"):SetUniqueLine( {"T5X_IDTPIR","T5X_VLRBCI"} )                                    
oModel:GetModel('MODEL_T5X'):SetMaxLine(99) 

oModel:SetRelation("MODEL_T3Q" ,{ {"T3Q_FILIAL","xFilial('T3Q')"}, {"T3Q_ID","T3P_ID"}, {"T3Q_VERSAO","T3P_VERSAO"} },T3Q->(IndexKey(1)) )

oModel:SetRelation("MODEL_T3R",{ {"T3R_FILIAL","xFilial('T3R')"}, {"T3R_ID","T3P_ID"}, {"T3R_VERSAO","T3P_VERSAO"}, {"T3R_DTPGTO","T3Q_DTPGTO"}, {"T3R_TPPGTO","T3Q_TPPGTO"}},T3R->(IndexKey(1)) )
oModel:SetRelation("MODEL_LE2",{ {"LE2_FILIAL","xFilial('LE2')"}, {"LE2_ID","T3P_ID"}, {"LE2_VERSAO","T3P_VERSAO"}, {"LE2_DTPGTO","T3Q_DTPGTO"}, {"LE2_TPPGTO","T3Q_TPPGTO"}, {"LE2_PERREF","T3R_PERREF"}, {"LE2_IDEDMD","T3R_IDEDMD"},{"LE2_INDPGT","T3R_INDPGT"}},LE2->(IndexKey(1)) )
oModel:SetRelation("MODEL_LE3",{ {"LE3_FILIAL","xFilial('LE3')"}, {"LE3_ID","T3P_ID"}, {"LE3_VERSAO","T3P_VERSAO"}, {"LE3_DTPGTO","T3Q_DTPGTO"}, {"LE3_TPPGTO","T3Q_TPPGTO"}, {"LE3_PERREF","T3R_PERREF"}, {"LE3_IDEDMD","T3R_IDEDMD"},{"LE3_INDPGT","T3R_INDPGT"}, {"LE3_IDRUBR","LE2_IDRUBR"}, {"LE3_SEQUEN","LE2_SEQUEN"}},LE3->(IndexKey(1)) )
oModel:SetRelation("MODEL_LE4",{ {"LE4_FILIAL","xFilial('LE4')"}, {"LE4_ID","T3P_ID"}, {"LE4_VERSAO","T3P_VERSAO"}, {"LE4_DTPGTO","T3Q_DTPGTO"}, {"LE4_TPPGTO","T3Q_TPPGTO"}, {"LE4_PERREF","T3R_PERREF"}, {"LE4_IDEDMD","T3R_IDEDMD"},{"LE4_INDPGT","T3R_INDPGT"}},LE4->(IndexKey(1)) )

oModel:SetRelation("MODEL_T6P",{ {"T6P_FILIAL","xFilial('T6P')"}, {"T6P_ID","T3P_ID"}, {"T6P_VERSAO","T3P_VERSAO"}, {"T6P_DTPGTO","T3Q_DTPGTO"}, {"T6P_TPPGTO","T3Q_TPPGTO"}},T6P->(IndexKey(1)) )
oModel:SetRelation("MODEL_T6Q",{ {"T6Q_FILIAL","xFilial('T6Q')"}, {"T6Q_ID","T3P_ID"}, {"T6Q_VERSAO","T3P_VERSAO"}, {"T6Q_DTPGTO","T3Q_DTPGTO"}, {"T6Q_TPPGTO","T3Q_TPPGTO"}, {"T6Q_PERREF","T6P_PERREF"}, {"T6Q_IDEDMD","T6P_IDEDMD"},{"T6Q_INDPGT","T6P_INDPGT"}},T6Q->(IndexKey(1)) )
oModel:SetRelation("MODEL_T6R",{ {"T6R_FILIAL","xFilial('T6R')"}, {"T6R_ID","T3P_ID"}, {"T6R_VERSAO","T3P_VERSAO"}, {"T6R_DTPGTO","T3Q_DTPGTO"}, {"T6R_TPPGTO","T3Q_TPPGTO"}, {"T6R_PERREF","T6P_PERREF"}, {"T6R_IDEDMD","T6P_IDEDMD"},{"T6R_INDPGT","T6P_INDPGT"}},T6R->(IndexKey(1)) )

oModel:SetRelation("MODEL_T5U", { {"T5U_FILIAL","xFilial('T5U')"}, {"T5U_ID","T3P_ID"}, {"T5U_VERSAO","T3P_VERSAO"}, {"T5U_DTPGTO","T3Q_DTPGTO"}, {"T5U_TPPGTO","T3Q_TPPGTO"}},T5U->(IndexKey(1)) )
If TAFColumnPos( "T5Y_QTDIAS" )
	oModel:SetRelation("MODEL_T5Y", { {"T5Y_FILIAL","xFilial('T5Y')"}, {"T5Y_ID","T3P_ID"}, {"T5Y_VERSAO","T3P_VERSAO"}, {"T5Y_DTPGTO","T3Q_DTPGTO"}, {"T5Y_TPPGTO","T3Q_TPPGTO"}, {"T5Y_IDCATE","T5U_IDCATE"}, {"T5Y_DTINIG","T5U_DTINIG"},{"T5Y_QTDIAS","T5U_QTDIAS"}},T5Y->(IndexKey(1)) )
	oModel:SetRelation("MODEL_T5Z" ,{ {"T5Z_FILIAL","xFilial('T5Z')"}, {"T5Z_ID","T3P_ID"}, {"T5Z_VERSAO","T3P_VERSAO"}, {"T5Z_DTPGTO","T3Q_DTPGTO"}, {"T5Z_TPPGTO","T3Q_TPPGTO"}, {"T5Z_IDCATE","T5U_IDCATE"}, {"T5Z_DTINIG","T5U_DTINIG"},{"T5Z_IDRUBR","T5Y_IDRUBR"},{"T5Z_QTDIAS","T5U_QTDIAS"}},T5Z->(IndexKey(1)) )
Else
	oModel:SetRelation("MODEL_T5Y", { {"T5Y_FILIAL","xFilial('T5Y')"}, {"T5Y_ID","T3P_ID"}, {"T5Y_VERSAO","T3P_VERSAO"}, {"T5Y_DTPGTO","T3Q_DTPGTO"}, {"T5Y_TPPGTO","T3Q_TPPGTO"}, {"T5Y_IDCATE","T5U_IDCATE"}, {"T5Y_DTINIG","T5U_DTINIG"}},T5Y->(IndexKey(1)) )
	oModel:SetRelation("MODEL_T5Z" ,{ {"T5Z_FILIAL","xFilial('T5Z')"}, {"T5Z_ID","T3P_ID"}, {"T5Z_VERSAO","T3P_VERSAO"}, {"T5Z_DTPGTO","T3Q_DTPGTO"}, {"T5Z_TPPGTO","T3Q_TPPGTO"}, {"T5Z_IDCATE","T5U_IDCATE"}, {"T5Z_DTINIG","T5U_DTINIG"},{"T5Z_IDRUBR","T5Y_IDRUBR"}},T5Z->(IndexKey(1)) )
EndIf


oModel:SetRelation("MODEL_T5V", { {"T5V_FILIAL","xFilial('T5V')"}, {"T5V_ID","T3P_ID"}, {"T5V_VERSAO","T3P_VERSAO"}, {"T5V_DTPGTO","T3Q_DTPGTO"}, {"T5V_TPPGTO","T3Q_TPPGTO"}},T5V->(IndexKey(1)) )
oModel:SetRelation("MODEL_T5X", { {"T5X_FILIAL","xFilial('T5X')"}, {"T5X_ID","T3P_ID"}, {"T5X_VERSAO","T3P_VERSAO"}, {"T5X_DTPGTO","T3Q_DTPGTO"}, {"T5X_TPPGTO","T3Q_TPPGTO"}, {"T5X_IDCATE","T5V_IDCATE"}},T5X->(IndexKey(1)) )

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Vitor Siqueira 
@since 29/12/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel 		:= 	FWLoadModel( 'TAFA407' )
Local oView 		:= 	FWFormView():New()

Local oStruT3Pa		:= 	Nil	
Local oStruT3Pb		:= 	Nil
Local oStruT3Pc 	:= 	Nil
Local oStruT3Q 		:= 	FWFormStruct( 2, 'T3Q' )
Local oStruT6P		:=  Nil
Local oStruT3R 		:= 	FWFormStruct( 2, 'T3R' )
Local oStruLE2 		:= 	FWFormStruct( 2, 'LE2' )
Local oStruLE3 		:= 	FWFormStruct( 2, 'LE3' )
Local oStruLE4  	:=  FWFormStruct( 2, 'LE4' )
Local oStruT5U 		:= 	FWFormStruct( 2, 'T5U' )
Local oStruT5Y 		:= 	FWFormStruct( 2, 'T5Y' )
Local oStruT5Z 		:= 	FWFormStruct( 2, 'T5Z' )
Local oStruT5V 		:= 	FWFormStruct( 2, 'T5V' )
Local oStruT5X 		:= 	FWFormStruct( 2, 'T5X' )
Local oStruT6P 		:= 	FWFormStruct( 2, 'T6P' )
Local oStruT6Q 		:= 	FWFormStruct( 2, 'T6Q' )
Local oStruT6R 		:= 	FWFormStruct( 2, 'T6R' )

Local nI        	:= 0

Local aCmpGrp   	:= {}
Local aButtons		:= {}

Local cTpPgto		:= ""
Local cTexto		:= ""
Local cTitulo		:= ""
Local cGrpBen1		:= ""
Local cGrpBen2		:= ""
Local cGrpBen3 		:= ""

oView:SetModel( oModel ) 
oView:SetContinuousForm(.T.)

/*-----------------------------------------------------------------------------------
Estrutura da View de Apuração
-------------------------------------------------------------------------------------*/
cGrpBen1 	:= "T3P_ID|T3P_INDAPU|T3P_PERAPU|"
cCmpFil   	:= cGrpBen1
oStruT3Pa	:= FwFormStruct( 2, "T3P",{ |x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
Identificaçao do Beneficiario de Pagamento
-------------------------------------------------------------------------------------*/
cGrpBen2  := "T3P_BENEFI|T3P_NOME|"
cCmpFil   := cGrpBen2
oStruT3Pb := FwFormStruct( 2, "T3P",{ |x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
Informações de dependentes do beneficiário do pagamento
-------------------------------------------------------------------------------------*/
cGrpBen4  := "T3P_VLDEDB|"
cCmpFil   := cGrpBen4
oStruT3Pd := FwFormStruct( 2, "T3P",{ |x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
Protocolo de Transmissao
-------------------------------------------------------------------------------------*/ 
cGrpBen3 := "T3P_PROTUL|"
cCmpFil   := cGrpBen3
oStruT3Pc	:= FwFormStruct( 2, "T3P",{ |x| AllTrim( x ) + "|" $ cCmpFil } )

/*-----------------------------------------------------------------------------------
Grupo de campos do Beneficiário
-------------------------------------------------------------------------------------*/
//Informações do Beneficiario
oStruT3Pa:AddGroup( "GRP_BENEFICARIO_01", STR0003, "", 1 ) //Informações de Apuração 
oStruT3Pb:AddGroup( "GRP_BENEFICARIO_02", STR0011, "", 1 ) //Beneficiário
oStruT3Pd:AddGroup( "GRP_BENEFICARIO_03", STR0022, "", 1 ) //Dependentes do Beneficiário do Pagamento

aCmpGrp := StrToKArr(cGrpBen1,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT3Pa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_BENEFICARIO_01")
Next nI

aCmpGrp := StrToKArr(cGrpBen2,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT3Pb:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_BENEFICARIO_02")
Next nI

aCmpGrp := StrToKArr(cGrpBen4,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT3Pd:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_BENEFICARIO_03")
Next nI

oStruLE2:SetProperty("LE2_SEQUEN",MVC_VIEW_CANCHANGE,.F.)

/*-----------------------------------------------------------------------------------
							Esrutura da View
-------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_T3Pa", oStruT3Pa, "MODEL_T3P" )
oView:AddField( "VIEW_T3Pb", oStruT3Pb, "MODEL_T3P" )
oView:AddField( "VIEW_T3Pd", oStruT3Pd, "MODEL_T3P" )
oView:AddField( "VIEW_T3Pc", oStruT3Pc, "MODEL_T3P" )

If FindFunction('TafNmFolder')
	oView:EnableTitleView('VIEW_T3Pc',TafNmFolder("recibo",1)) // "Recibo da última Transmissão"  
EndIf

oView:AddGrid( "VIEW_T3Q", oStruT3Q, "MODEL_T3Q" )
oView:EnableTitleView("VIEW_T3Q",STR0008) //"Informações dos Pagamentos Efetuados"

//Detalhamento dos pagamentos efetuados, relativos a folha de pagamento e rescisões contratuais, apurados em S-1200, S-1202, S-2299 e S-2399.
oView:AddGrid( "VIEW_T3R", oStruT3R, "MODEL_T3R" )
oView:EnableTitleView("VIEW_T3R",STR0024) //Detalhamento dos Pgtos	
oView:AddGrid( "VIEW_LE2", oStruLE2, "MODEL_LE2" )
oView:EnableTitleView("VIEW_LE2",STR0026) //"Rubricas de Pgto"
oView:AddGrid( "VIEW_LE3", oStruLE3, "MODEL_LE3" )
oView:EnableTitleView("VIEW_LE3",STR0017) //Pensão Alimentícia
oView:AddGrid( "VIEW_LE4", oStruLE4, "MODEL_LE4" )
oView:EnableTitleView("VIEW_LE4",STR0026) //"Rubricas de Pgto"

//Detalhamento de Pagamentos Relativos a Benefícios Previdenciários
oView:AddGrid( "VIEW_T6P", oStruT6P, "MODEL_T6P" )
oView:EnableTitleView("VIEW_T6P",STR0024) //"Detalhamento dos Pgtos"	
oView:AddGrid( "VIEW_T6Q", oStruT6Q, "MODEL_T6Q" )
oView:EnableTitleView("VIEW_T6Q",STR0016) //Rubricas de Pgto
oView:AddGrid( "VIEW_T6R", oStruT6R, "MODEL_T6R" )
oView:EnableTitleView("VIEW_T6R",STR0018) //Rubricas de Pgto

//Detalhamento dos pagamentos efetuados relativos a férias
oView:AddGrid( "VIEW_T5U", oStruT5U, "MODEL_T5U" )
oView:EnableTitleView("VIEW_T5U",STR0024) //Detalhamento dos Pgtos
oView:AddGrid( "VIEW_T5Y", oStruT5Y, "MODEL_T5Y" )
oView:EnableTitleView("VIEW_T5Y",STR0031) //Rubricas do Recibo Antecipado de Férias
oView:AddGrid( "VIEW_T5Z", oStruT5Z, "MODEL_T5Z" )
oView:EnableTitleView("VIEW_T5Z",STR0017) //Pensão Alimentícia

//Pagamento relativo a competências anteriores
oView:AddGrid( "VIEW_T5V", oStruT5V, "MODEL_T5V" )
oView:EnableTitleView("VIEW_T5V",STR0032) //Referências

oView:AddGrid( "VIEW_T5X", oStruT5X, "MODEL_T5X" )
oView:AddIncrementField( 'VIEW_T5X', 'T5X_SEQUEN' )
oView:EnableTitleView("VIEW_T5X",STR0024) //Detalhamento dos Pgtos

//------------------------------------
// Ordem dos campos na tela para T5X
//-----------------------------------
oStruT5X:SetProperty( "T5X_SEQUEN"	, MVC_VIEW_ORDEM	, "08"	)
oStruT5X:SetProperty( "T5X_IDTPIR"	, MVC_VIEW_ORDEM	, "09"	)
oStruT5X:SetProperty( "T5X_DTPIRR"	, MVC_VIEW_ORDEM	, "10"	)
oStruT5X:SetProperty( "T5X_VLRBCI"	, MVC_VIEW_ORDEM	, "11"	)

If FindFunction('TafAjustRecibo')
	TafAjustRecibo(oStruT3Pc,"T3P")
EndIf
/*-----------------------------------------------------------------------------------
							Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox( 'PAINEL_SUPERIOR', 100 )
oView:CreateFolder( 'FOLDER_SUPERIOR', 'PAINEL_SUPERIOR' )

//Abas
oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA01', STR0004 )   //"Informações de Beneficiários"
If FindFunction('TafNmFolder')
	oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', STR0007 )   //"Protocolo de Transmissão" 
EndIf

//////////////////////////////////////////////////////////////////////////////////

oView:CreateHorizontalBox( 'T3Pa',  009,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T3Pb',  009,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T3Pd',  009,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T3Q', 	015,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox("PAINEL_INFOPGTO",058,,,"FOLDER_SUPERIOR","ABA01")
oView:CreateFolder( 'FOLDER_INFOPGTO', 'PAINEL_INFOPGTO' )

///////////////////////////////////////////////////////////////////////////////////
oView:AddSheet( "FOLDER_INFOPGTO", "ABA01", STR0023 ) //Detalhamento dos eventos S-1200, S-1202, S-2299 e S-2399
oView:CreateHorizontalBox( 'T3R', 025,,, 'FOLDER_INFOPGTO', 'ABA01' )

oView:CreateHorizontalBox("PAINEL_DETHALFOLHA",075,,,"FOLDER_INFOPGTO","ABA01")
oView:CreateFolder( 'FOLDER_DETHALFOLHA', 'PAINEL_DETHALFOLHA' )
oView:AddSheet( "FOLDER_DETHALFOLHA", "ABA01", STR0025 ) //"Retenções do Pgto Total"
oView:CreateHorizontalBox( 'LE2', 	050,,, 'FOLDER_DETHALFOLHA', 'ABA01' )
oView:AddIncrementField( 'VIEW_LE2', 'LE2_SEQUEN' ) 
oView:CreateHorizontalBox( 'LE3', 	050,,, 'FOLDER_DETHALFOLHA', 'ABA01' )
oView:AddSheet( "FOLDER_DETHALFOLHA", "ABA02", STR0027 ) //Informação de Pgto Parc.
oView:CreateHorizontalBox( 'LE4', 	100,,, 'FOLDER_DETHALFOLHA', 'ABA02' )

///////////////////////////////////////////////////////////////////////////////////
oView:AddSheet( "FOLDER_INFOPGTO", "ABA02", STR0028 ) //Benefícios Previdenciários
oView:CreateHorizontalBox( 'T6P', 	050,,, 'FOLDER_INFOPGTO', 'ABA02' )
oView:CreateHorizontalBox("PAINEL_BENEFICI",050,,,"FOLDER_INFOPGTO","ABA02")
oView:CreateFolder( 'FOLDER_BENEFICI', 'PAINEL_BENEFICI' )
oView:AddSheet( "FOLDER_BENEFICI", "ABA01", STR0025 ) //Retenções do Pgto Total
oView:CreateHorizontalBox( 'T6Q', 	100,,, 'FOLDER_BENEFICI', 'ABA01' )
oView:AddSheet( "FOLDER_BENEFICI", "ABA02", STR0027 ) //Informação de Pgto Parc.
oView:CreateHorizontalBox( 'T6R', 	100,,, 'FOLDER_BENEFICI', 'ABA02' )

///////////////////////////////////////////////////////////////////////////////////
oView:AddSheet( "FOLDER_INFOPGTO", "ABA03", STR0029 ) //Pgtos Efetuados Relativos a Férias
oView:CreateHorizontalBox( 'T5U', 	035,,, 'FOLDER_INFOPGTO', 'ABA03' )
oView:CreateHorizontalBox( 'T5Y', 	035,,, 'FOLDER_INFOPGTO', 'ABA03' )
oView:CreateHorizontalBox( 'T5Z', 	030,,, 'FOLDER_INFOPGTO', 'ABA03' )

///////////////////////////////////////////////////////////////////////////////////
oView:AddSheet( "FOLDER_INFOPGTO", "ABA04", STR0030 ) //Pgto Relativo a Competências Anteriores
oView:CreateHorizontalBox( 'T5V', 	050,,, 'FOLDER_INFOPGTO', 'ABA04' )
oView:CreateHorizontalBox( 'T5X', 	050,,, 'FOLDER_INFOPGTO', 'ABA04' )

//////////////////////////////////////////////////////////////////////////////////
oView:CreateHorizontalBox( 'T3Pc',  100,,,'FOLDER_SUPERIOR', 'ABA02' )

oStruT3Pa:RemoveField('T3P_ID') 
If TAFColumnPos( "T5Y_QTDIAS" )
	oStruT5Y:RemoveField('T5Y_QTDIAS')
EndIf
If TAFColumnPos( "T5Z_QTDIAS" )
	oStruT5Z:RemoveField('T5Z_QTDIAS')
EndIf
/*-----------------------------------------------------------------------------------
							Amarração para exibição das informações
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_T3Pa"  , "T3Pa" )
oView:SetOwnerView( "VIEW_T3Pb"  , "T3Pb" )
oView:SetOwnerView( "VIEW_T3Pc"  , "T3Pc" )
oView:SetOwnerView( "VIEW_T3Pd"  , "T3Pd" )
oView:SetOwnerView( "VIEW_T3Q"   , "T3Q"  )
oView:SetOwnerView( "VIEW_T3R"   , "T3R"  )
oView:SetOwnerView( "VIEW_LE2"   , "LE2"  )
oView:SetOwnerView( "VIEW_LE3"   , "LE3"  )
oView:SetOwnerView( "VIEW_LE4"   , "LE4"  )

oView:SetOwnerView( "VIEW_T6P"   , "T6P"  )
oView:SetOwnerView( "VIEW_T6Q"   , "T6Q"  )
oView:SetOwnerView( "VIEW_T6R"   , "T6R"  )
oView:SetOwnerView( "VIEW_T5U"   , "T5U"  )
oView:SetOwnerView( "VIEW_T5Y"   , "T5Y"  )
oView:SetOwnerView( "VIEW_T5Z"   , "T5Z"  )
oView:SetOwnerView( "VIEW_T5V"   , "T5V"  )
oView:SetOwnerView( "VIEW_T5X"   , "T5X"  )

//Tratamento para que alguns campos de controle interno não sejam exibidos na tela
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruT3Pa,"T3P")
	
EndIf

Return( oView )


//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Vitor Siqueira 
@since 29/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt    	:= ""  
Local cProtocolo	:= ""
Local cVersao    	:= ""    
Local cEvento	 	:= "" 
Local cChvRegAnt	:= ""

Local nOperation	:= oModel:GetOperation()

Local aGrava		:= {}
Local aGravaT3Q	:= {}
Local aGravaT3R	:= {}
Local aGravaLE2	:= {}
Local aGravaLE3	:= {}
Local aGravaLE4	:= {}
Local aGravaT6P	:= {}
Local aGravaT6Q	:= {}
Local aGravaT6R	:= {}
Local aGravaT5U	:= {}
Local aGravaT5Y	:= {}
Local aGravaT5Z	:= {}
Local aGravaT5V	:= {}
Local aGravaT5X	:= {}

Local oModelT3P 	:= Nil
Local oModelT3Q 	:= Nil
Local oModelT3R 	:= Nil
Local oModelLE2	:= Nil
Local oModelLE3 	:= Nil	
Local oModelLE4 	:= Nil
Local oModelT6P 	:= Nil
Local oModelT6Q	:= Nil
Local oModelT5U 	:= Nil
Local oModelT5Y 	:= Nil
Local oModelT5Z	:= Nil
Local oModelT5V 	:= Nil
Local oModelT5X	:= Nil

Local nI			:= 0
Local nT3Q			:= 0
Local nT3R			:= 0
Local nLE2			:= 0
Local nLE3			:= 0
Local nLE4			:= 0
Local nT6P			:= 0
Local nT6Q			:= 0
Local nT6R			:= 0
Local nT5U			:= 0
Local nT5Y			:= 0
Local nT5Z			:= 0
Local nT5V			:= 0
Local nT5X			:= 0

Local nT3RAdd		:= 0
Local nLE2Add		:= 0
Local nLE3Add		:= 0
Local nLE4Add		:= 0
Local nT6PAdd		:= 0
Local nT6QAdd		:= 0
Local nT6RAdd		:= 0
Local nT5UAdd		:= 0
Local nT5XAdd		:= 0
Local nT5YAdd		:= 0
Local nT5ZAdd		:= 0
Local nT5VAdd		:= 0

Local lRetorno	:= .T.

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	//Inclusao Manual do Evento
	If nOperation == MODEL_OPERATION_INSERT
	
		oModel:LoadValue( "MODEL_T3P", "T3P_VERSAO", xFunGetVer() )
		FwFormCommit( oModel )
		  
	//Alteração Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_UPDATE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Posicionando no registro para que nao ocorra erros durante o processo de validação	
	    T3P->( DbSetOrder( 4 ) ) //T3P_FILIAL+T3P_ID+T3P_ATIVO 
	    If lGoExtemp .OR. T3P->( MsSeek( xFilial( 'T3P' ) + T3P->T3P_ID + '1' ) )		
		   
		    If T3P->T3P_STATUS $ ( "4" )	
		        		
				oModelT3P  := oModel:GetModel( "MODEL_T3P" )
				oModelT3Q  := oModel:GetModel( "MODEL_T3Q" )
				oModelT3R  := oModel:GetModel( "MODEL_T3R" )
				oModelLE2  := oModel:GetModel( "MODEL_LE2" )
				oModelLE3  := oModel:GetModel( "MODEL_LE3" )
				oModelLE4  := oModel:GetModel( "MODEL_LE4" )
				oModelT6P  := oModel:GetModel( "MODEL_T6P" )
				oModelT6Q  := oModel:GetModel( "MODEL_T6Q" )
				oModelT6R  := oModel:GetModel( "MODEL_T6R" )		
				oModelT5U  := oModel:GetModel( "MODEL_T5U" )
				oModelT5Y  := oModel:GetModel( "MODEL_T5Y" )
				oModelT5Z  := oModel:GetModel( "MODEL_T5Z" )	
				oModelT5V  := oModel:GetModel( "MODEL_T5V" )	
				oModelT5X  := oModel:GetModel( "MODEL_T5X" )	

				//Guardo as informações do registro corrente para rastro do registro
				cVerAnt     := oModelT3P:GetValue( "T3P_VERSAO" )
				cProtocolo 	:= oModelT3P:GetValue( "T3P_PROTUL" )
				cEvento	 	:= oModelT3P:GetValue( "T3P_EVENTO" )
	
				
				/*---------------------------------------------
					T3P - Pgto Rendimentos do Trabalho  
				-----------------------------------------------*/	  
				For nI := 1 to Len( oModelT3P:aDataModel[ 1 ] )
					Aadd( aGrava, { oModelT3P:aDataModel[ 1, nI, 1 ], oModelT3P:aDataModel[ 1, nI, 2 ] } )
				Next nI
				
				DBSelectArea("T3Q")
				DBSetOrder(1)
				If T3Q->(MsSeek(xFilial("T3Q")+T3P->(T3P_ID + T3P_VERSAO) ) )
					/*---------------------------------------------
					T3Q - Informações dos Pagamentos Efetuados
					----------------------------------------------*/	
					For nT3Q := 1 To oModel:GetModel( "MODEL_T3Q" ):Length() 
						oModel:GetModel( "MODEL_T3Q" ):GoLine(nT3Q)						
						If !oModel:GetModel( "MODEL_T3Q" ):IsDeleted()								
							aAdd(aGravaT3Q,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
							                oModelT3Q:GetValue("T3Q_TPPGTO"),;
							                oModelT3Q:GetValue("T3Q_INDRES"),;
							                oModelT3Q:GetValue("T3Q_IDPAIS"),;
							                oModelT3Q:GetValue("T3Q_INDNIF"),;
											oModelT3Q:GetValue("T3Q_NIFBEN"),;
											oModelT3Q:GetValue("T3Q_DLOUGR"),;
							                oModelT3Q:GetValue("T3Q_NUMLOG"),;
							                oModelT3Q:GetValue("T3Q_COMPLE"),;
											oModelT3Q:GetValue("T3Q_BAIRRO"),;
											oModelT3Q:GetValue("T3Q_CIDADE"),;
											oModelT3Q:GetValue("T3Q_CEP")})
							              					  
							/*---------------------------------------------
								T3R - Detalh. Pgto Folha e Rescisão 
							----------------------------------------------*/              					  		  		
							For nT3R := 1 to oModel:GetModel( "MODEL_T3R" ):Length()
								oModel:GetModel( "MODEL_T3R" ):GoLine(nT3R)
								If !oModel:GetModel( "MODEL_T3R" ):IsEmpty()	
									If !oModel:GetModel( "MODEL_T3R" ):IsDeleted()
										aAdd (aGravaT3R ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
														  oModelT3Q:GetValue("T3Q_TPPGTO"),;
														  oModelT3R:GetValue('T3R_PERREF'),; 
														  oModelT3R:GetValue('T3R_IDEDMD'),;
														  oModelT3R:GetValue('T3R_INDPGT'),;
														  oModelT3R:GetValue('T3R_VLRLIQ')})
															  															  
										/*------------------------------------------
										  LE2 - Retenções Pagamento do Vlr Tot
										--------------------------------------------*/	
									   For nLE2 := 1 to oModel:GetModel( "MODEL_LE2" ):Length()
														  oModel:GetModel( "MODEL_LE2" ):GoLine(nLE2)
											If !oModel:GetModel( "MODEL_LE2" ):IsEmpty()	
												If !oModel:GetModel( "MODEL_LE2" ):IsDeleted()
													aAdd (aGravaLE2 ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
																	  oModelT3Q:GetValue("T3Q_TPPGTO"),;
																	  oModelT3R:GetValue('T3R_PERREF'),; 
																	  oModelT3R:GetValue('T3R_IDEDMD'),;
																	  oModelT3R:GetValue('T3R_INDPGT'),;
																	  oModelLE2:GetValue('LE2_IDRUBR'),;
															          oModelLE2:GetValue('LE2_QTDRUB'),;
															          oModelLE2:GetValue('LE2_FATRUB'),;
															          oModelLE2:GetValue('LE2_VLRRUB'),;
															          oModelLE2:GetValue('LE2_VLRUNI')})
										
											/*------------------------------------------
													    LE3 - Pensão Alimentícia            
											--------------------------------------------*/
													For nLE3 := 1 to oModel:GetModel( "MODEL_LE3" ):Length()
													  oModel:GetModel( "MODEL_LE3" ):GoLine(nLE3)
														If !oModel:GetModel( "MODEL_LE3" ):IsEmpty()	
															If !oModel:GetModel( "MODEL_LE3" ):IsDeleted()
																aAdd (aGravaLE3 ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
																	   				oModelT3Q:GetValue("T3Q_TPPGTO"),;
																	   				oModelT3R:GetValue('T3R_PERREF'),; 
																	   				oModelT3R:GetValue('T3R_IDEDMD'),;
																	  				oModelT3R:GetValue('T3R_INDPGT'),;
																					oModelLE2:GetValue('LE2_IDRUBR'),; 
																					oModelLE3:GetValue('LE3_CPFBEN'),;
															 		 				oModelLE3:GetValue('LE3_DTNSBE'),;
															 						oModelLE3:GetValue('LE3_NMBEN'),;
															 		 				oModelLE3:GetValue('LE3_VLRPEN'),;
															 		 				oModelLE2:GetValue('LE2_SEQUEN')})												
															EndIF
														EndIF
													Next//LE3
											/**********************************************/
											
												EndIf
											EndIF
										Next//LE2		
									   /**********************************************/
									   
										/*------------------------------------------
											LE4 - Inf Comp Relac ao Pgto Efetuad
										--------------------------------------------*/
										 For nLE4 := 1 to oModel:GetModel( "MODEL_LE4" ):Length()
														  oModel:GetModel( "MODEL_LE4" ):GoLine(nLE4)
											If !oModel:GetModel( "MODEL_LE4" ):IsEmpty()	
												If !oModel:GetModel( "MODEL_LE4" ):IsDeleted()
													aAdd (aGravaLE4 ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
																	   	oModelT3Q:GetValue("T3Q_TPPGTO"),;
																	   	oModelT3R:GetValue('T3R_PERREF'),; 
																	   	oModelT3R:GetValue('T3R_IDEDMD'),;
																	  	oModelT3R:GetValue('T3R_INDPGT'),; 
																		oModelLE4:GetValue('LE4_IDRUBR'),;
															  			oModelLE4:GetValue('LE4_QTDRUB'),;
															  			oModelLE4:GetValue('LE4_FATRUB'),;
															  			oModelLE4:GetValue('LE4_VLRRUB'),;
															  			oModelLE4:GetValue('LE4_VLRUNI')})
												EndIf
											EndIF
										Next//LE4		
										/**********************************************/	
										
									EndIf
								EndIF
							Next//nT3R
							/**********************************************/
							
							
							/*------------------------------------------
							   T6P - Detalh. Pgto Folha e Rescisão 
							--------------------------------------------*/			  		
							For nT6P := 1 to oModel:GetModel( "MODEL_T6P" ):Length()
								oModel:GetModel( "MODEL_T6P" ):GoLine(nT6P)
								If !oModel:GetModel( "MODEL_T6P" ):IsEmpty()	
									If !oModel:GetModel( "MODEL_T6P" ):IsDeleted()
										aAdd (aGravaT6P ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
														  oModelT3Q:GetValue("T3Q_TPPGTO"),;
														  oModelT6P:GetValue('T6P_PERREF'),; 
														  oModelT6P:GetValue('T6P_IDEDMD'),;
														  oModelT6P:GetValue('T6P_INDPGT'),;
														  oModelT6P:GetValue('T6P_VLRLIQ')})
			
										/*------------------------------------------
											T6Q - Retenções Pagamento do Vlr Tot
										--------------------------------------------*/	
									    For nT6Q := 1 to oModel:GetModel( "MODEL_T6Q" ):Length()
														  oModel:GetModel( "MODEL_T6Q" ):GoLine(nT6Q)
											If !oModel:GetModel( "MODEL_T6Q" ):IsEmpty()	
												If !oModel:GetModel( "MODEL_T6Q" ):IsDeleted()
													aAdd (aGravaT6Q ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
																	  oModelT3Q:GetValue("T3Q_TPPGTO"),;
																	  oModelT6P:GetValue('T6P_PERREF'),; 
																	  oModelT6P:GetValue('T6P_IDEDMD'),;
																	  oModelT6P:GetValue('T6P_INDPGT'),;
																	  oModelT6Q:GetValue('T6Q_IDRUBR'),;
															          oModelT6Q:GetValue('T6Q_QTDRUB'),;
															          oModelT6Q:GetValue('T6Q_FATRUB'),;
															          oModelT6Q:GetValue('T6Q_VLRRUB'),;
															          oModelT6Q:GetValue('T6Q_VLRUNI')})
										
												EndIf
											EndIF
										 Next//T6Q		
									   /**********************************************/
									   
										/*------------------------------------------
										 	T6R - Inf Comp Relac ao Pgto Efetuad 
										--------------------------------------------*/
										 For nT6R := 1 to oModel:GetModel( "MODEL_T6R" ):Length()
														  oModel:GetModel( "MODEL_T6R" ):GoLine(nT6R)
											If !oModel:GetModel( "MODEL_T6R" ):IsEmpty()	
												If !oModel:GetModel( "MODEL_T6R" ):IsDeleted()
													aAdd (aGravaT6R ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
																	  oModelT3Q:GetValue("T3Q_TPPGTO"),;
																	  oModelT6P:GetValue('T6P_PERREF'),; 
																	  oModelT6P:GetValue('T6P_IDEDMD'),;
																	  oModelT6P:GetValue('T6P_INDPGT'),; 
																	  oModelT6R:GetValue('T6R_IDRUBR'),;
															  		  oModelT6R:GetValue('T6R_QTDRUB'),;
															  		  oModelT6R:GetValue('T6R_FATRUB'),;
															  		  oModelT6R:GetValue('T6R_VLRRUB'),;
															  		  oModelT6R:GetValue('T6R_VLRUNI')})
												EndIf
											EndIF
										Next//T6R		
										/**********************************************/	
										
									EndIf
								EndIF
							Next//nT6P
							/**********************************************/
							
							
							/*------------------------------------------
							   T5U - Detalhamento Rub Recibo Férias
							--------------------------------------------*/			  		
							For nT5U := 1 to oModel:GetModel( "MODEL_T5U" ):Length()
								oModel:GetModel( "MODEL_T5U" ):GoLine(nT5U)
								If !oModel:GetModel( "MODEL_T5U" ):IsEmpty()	
									If !oModel:GetModel( "MODEL_T5U" ):IsDeleted()
										aAdd (aGravaT5U ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
														  oModelT3Q:GetValue("T3Q_TPPGTO"),;
														  oModelT5U:GetValue('T5U_IDCATE'),; 
														  oModelT5U:GetValue('T5U_DTINIG'),;
														  oModelT5U:GetValue('T5U_QTDIAS'),;
														  oModelT5U:GetValue('T5U_VLRLIQ')})
															  															  
										/*------------------------------------------
									   		T5Y - Det Rub Rebibo Ant de Ferias  
										--------------------------------------------*/	
									   For nT5Y := 1 to oModel:GetModel( "MODEL_T5Y" ):Length()
														  oModel:GetModel( "MODEL_T5Y" ):GoLine(nT5Y)
											If !oModel:GetModel( "MODEL_T5Y" ):IsEmpty()	
												If !oModel:GetModel( "MODEL_T5Y" ):IsDeleted()
													If TAFColumnPos( "T5Y_QTDIAS" )
														aAdd (aGravaT5Y ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
																		  oModelT3Q:GetValue("T3Q_TPPGTO"),;
																		  oModelT5U:GetValue('T5U_IDCATE'),; 
																		  oModelT5U:GetValue('T5U_DTINIG'),;
																		  oModelT5Y:GetValue('T5Y_IDRUBR'),;
																          oModelT5Y:GetValue('T5Y_QTDRUB'),;
																          oModelT5Y:GetValue('T5Y_FATRUB'),;
																          oModelT5Y:GetValue('T5Y_VLRRUB'),;
																          oModelT5Y:GetValue('T5Y_VLRUNI'),;
																		  oModelT5Y:GetValue('T5Y_QTDIAS')})										
												    Else
												    	aAdd (aGravaT5Y ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
																		  oModelT3Q:GetValue("T3Q_TPPGTO"),;
																		  oModelT5U:GetValue('T5U_IDCATE'),; 
																		  oModelT5U:GetValue('T5U_DTINIG'),;
																		  oModelT5Y:GetValue('T5Y_IDRUBR'),;
																          oModelT5Y:GetValue('T5Y_QTDRUB'),;
																          oModelT5Y:GetValue('T5Y_FATRUB'),;
																          oModelT5Y:GetValue('T5Y_VLRRUB'),;
																          oModelT5Y:GetValue('T5Y_VLRUNI')})
												    EndIf
											/*------------------------------------------
														T5Z - Beneficiários de Pensão Alimen
											--------------------------------------------*/
													For nT5Z := 1 to oModel:GetModel( "MODEL_T5Z" ):Length()
													  oModel:GetModel( "MODEL_T5Z" ):GoLine(nT5Z)
														If !oModel:GetModel( "MODEL_T5Z" ):IsEmpty()	
															If !oModel:GetModel( "MODEL_T5Z" ):IsDeleted()
																If TAFColumnPos( "T5Z_QTDIAS" )
																	aAdd (aGravaT5Z ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
																		   				oModelT3Q:GetValue("T3Q_TPPGTO"),;
																		   				oModelT5U:GetValue('T5U_IDCATE'),; 
																		   				oModelT5U:GetValue('T5U_DTINIG'),;
																						oModelT5Y:GetValue('T5Y_IDRUBR'),; 
																						oModelT5Z:GetValue('T5Z_CPFBEN'),;
																 		 				oModelT5Z:GetValue('T5Z_DTNSBE'),;
																 						oModelT5Z:GetValue('T5Z_NMBEN'),;
																						oModelT5Z:GetValue('T5Z_VLRPEN'),;
																 		 				oModelT5Z:GetValue('T5Z_QTDIAS')})
																Else
																	aAdd (aGravaT5Z ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
																	   				oModelT3Q:GetValue("T3Q_TPPGTO"),;
																	   				oModelT5U:GetValue('T5U_IDCATE'),; 
																	   				oModelT5U:GetValue('T5U_DTINIG'),;
																					oModelT5Y:GetValue('T5Y_IDRUBR'),; 
																					oModelT5Z:GetValue('T5Z_CPFBEN'),;
															 		 				oModelT5Z:GetValue('T5Z_DTNSBE'),;
															 						oModelT5Z:GetValue('T5Z_NMBEN'),;
																					oModelT5Z:GetValue('T5Z_VLRPEN')})	
																Endif												
															EndIF
														EndIF
													Next//T5Z
											/**********************************************/
												EndIf
											EndIF
										Next//T5Y		
									   /**********************************************/
									EndIf
								EndIF
							Next//T5U
							/**********************************************/
							
							/*------------------------------------------
							   T5V - Pgto Relat Compet Anteriores    
							--------------------------------------------*/			  		
							For nT5V := 1 to oModel:GetModel( "MODEL_T5V" ):Length()
								oModel:GetModel( "MODEL_T5V" ):GoLine(nT5V)
								If !oModel:GetModel( "MODEL_T5V" ):IsEmpty()	
									If !oModel:GetModel( "MODEL_T5V" ):IsDeleted()
										aAdd (aGravaT5V ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
														  oModelT3Q:GetValue("T3Q_TPPGTO"),;
														  oModelT5V:GetValue('T5V_IDCATE')})
															  															  
										/*------------------------------------------
											T5X - Detalhamento do pagamento     
										--------------------------------------------*/	
									   For nT5X := 1 to oModel:GetModel( "MODEL_T5X" ):Length()
														  oModel:GetModel( "MODEL_T5X" ):GoLine(nT5X)
											If !oModel:GetModel( "MODEL_T5X" ):IsEmpty()	
												If !oModel:GetModel( "MODEL_T5X" ):IsDeleted()
													aAdd (aGravaT5X ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
																	  oModelT3Q:GetValue("T3Q_TPPGTO"),;
																	  oModelT5V:GetValue('T5V_IDCATE'),; 
																	  oModelT5X:GetValue('T5X_SEQUEN'),;
																	  oModelT5X:GetValue('T5X_IDTPIR'),;
															          oModelT5X:GetValue('T5X_VLRBCI')})
										
												EndIf
											EndIF
										Next//T5X		
									   /**********************************************/
									EndIf
								EndIF
							Next//nT5V
							/**********************************************/
						EndIf
					Next //nT3Q
					/**********************************************/
				EndIf		
					
				/*---------------------------------------------------------- 
				Seto o campo como Inativo e gravo a versao do novo registro
				no registro anterior                                       
				          
				ATENCAO -> A alteracao destes campos deve sempre estar     
				abaixo do Loop do For, pois devem substituir as informacoes
				que foram armazenadas no Loop acima 
				-----------------------------------------------------------*/                        
				FAltRegAnt( "T3P", "2" )
			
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
				
				/*------------------------------------------
					T3P - Pgto Rendimentos do Trabalho
				--------------------------------------------*/	                		
				For nI := 1 to Len( aGrava )
					oModel:LoadValue( "MODEL_T3P", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
				Next nI      
			  
				/*------------------------------------------
				T3Q - Informações dos Pagamentos Efetuados
				--------------------------------------------*/
				For nT3Q := 1 to Len( aGravaT3Q )
				
					oModel:GetModel( 'MODEL_T3Q' ):LVALID	:= .T.
					
					If nT3Q > 1
						oModel:GetModel( "MODEL_T3Q" ):AddLine()
					EndIf
					
					oModel:LoadValue( "MODEL_T3Q", "T3Q_DTPGTO",  aGravaT3Q[nT3Q][1] )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_TPPGTO",  aGravaT3Q[nT3Q][2] )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_INDRES",  aGravaT3Q[nT3Q][3] )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_IDPAIS",  aGravaT3Q[nT3Q][4] )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_INDNIF",  aGravaT3Q[nT3Q][5] )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_NIFBEN",  aGravaT3Q[nT3Q][6] )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_DLOUGR",  aGravaT3Q[nT3Q][7] )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_NUMLOG",  aGravaT3Q[nT3Q][8] )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_COMPLE",  aGravaT3Q[nT3Q][9] )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_BAIRRO",  aGravaT3Q[nT3Q][10] )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_CIDADE",  aGravaT3Q[nT3Q][11] )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_CEP"   ,  aGravaT3Q[nT3Q][12] )	
					
					/*------------------------------------------
						T3R - Detalh. Pgto Folha e Rescisão 
					--------------------------------------------*/			  		
					nT3RAdd := 1	
					For nT3R := 1 to Len( aGravaT3R )		
						If  DTOS(aGravaT3R[nT3R][1])+aGravaT3R[nT3R][2] == DTOS(aGravaT3Q[nT3Q][1])+aGravaT3Q[nT3Q][2]
							oModel:GetModel( "MODEL_T3R" ):LVALID := .T.
							
							If nT3RAdd > 1
								oModel:GetModel( "MODEL_T3R" ):AddLine()
							EndIf
							
							oModel:LoadValue( "MODEL_T3R", "T3R_PERREF", aGravaT3R[nT3R][3] )
							oModel:LoadValue( "MODEL_T3R", "T3R_IDEDMD", aGravaT3R[nT3R][4] )
							oModel:LoadValue( "MODEL_T3R", "T3R_INDPGT", aGravaT3R[nT3R][5] )
							oModel:LoadValue( "MODEL_T3R", "T3R_VLRLIQ", aGravaT3R[nT3R][6] )
							
							/*------------------------------------------
								LE2 - Retenções Pagamento do Vlr Tot
							--------------------------------------------*/			
							nLE2Add := 1	
							For nLE2 := 1 to Len( aGravaLE2 )	
								If  DTOS(aGravaLE2[nLE2][1])+aGravaLE2[nLE2][2]+aGravaLE2[nLE2][3]+aGravaLE2[nLE2][4]+aGravaLE2[nLE2][5] == DTOS(aGravaT3R[nT3R][1])+aGravaT3R[nT3R][2]+aGravaT3R[nT3R][3]+aGravaT3R[nT3R][4]+aGravaT3R[nT3R][5]
									oModel:GetModel( "MODEL_LE2" ):LVALID := .T.
									
									If nLE2Add > 1
										oModel:GetModel( "MODEL_LE2" ):AddLine()
									EndIf
									
									oModel:LoadValue( "MODEL_LE2" , "LE2_IDRUBR", aGravaLE2[nLE2][6] )
									oModel:LoadValue( "MODEL_LE2" , "LE2_QTDRUB", aGravaLE2[nLE2][7] )
									oModel:LoadValue( "MODEL_LE2" , "LE2_FATRUB", aGravaLE2[nLE2][8] )
									oModel:LoadValue( "MODEL_LE2" , "LE2_VLRRUB", aGravaLE2[nLE2][9] )
									oModel:LoadValue( "MODEL_LE2" , "LE2_VLRUNI", aGravaLE2[nLE2][10] )
									
									/*------------------------------------------
										LE3 - Pensão Alimentícia
									--------------------------------------------*/
									nLE3Add := 1	
									For nLE3 := 1 to Len( aGravaLE3 )									
										If  DTOS(aGravaLE3[nLE3][1])+aGravaLE3[nLE3][2]+aGravaLE3[nLE3][3]+aGravaLE3[nLE3][4]+aGravaLE3[nLE3][5]+aGravaLE3[nLE3][6]+aGravaLE3[nLE3][11] == DTOS(aGravaLE2[nLE2][1])+aGravaLE2[nLE2][2]+aGravaLE2[nLE2][3]+aGravaLE2[nLE2][4]+aGravaLE2[nLE2][5]+aGravaLE2[nLE2][6]+aGravaLE2[nLE2][11]
											oModel:GetModel( "MODEL_LE3" ):LVALID := .T.										
			
											If nLE3Add > 1
												oModel:GetModel( "MODEL_LE3" ):AddLine()
											EndIf											
										
											oModel:LoadValue( "MODEL_LE3" , "LE3_CPFBEN", aGravaLE3[nLE3][7] )
											oModel:LoadValue( "MODEL_LE3" , "LE3_DTNSBE", aGravaLE3[nLE3][8] )
											oModel:LoadValue( "MODEL_LE3" , "LE3_NMBEN",  aGravaLE3[nLE3][9] )
											oModel:LoadValue( "MODEL_LE3" , "LE3_VLRPEN", aGravaLE3[nLE3][10] )
											nLE3Add++
										EndIf
									Next//nLE3
									/**********************************************/
														
									nLE2Add++
								EndIf
							Next//LE2
							/**********************************************/
							
							/*------------------------------------------
								LE4 - Inf Comp Relac ao Pgto Efetuad 
							--------------------------------------------*/	
							nLE4Add := 1	
							For nLE4 := 1 to Len( aGravaLE4 )									
								If  DTOS(aGravaLE4[nLE4][1])+aGravaLE4[nLE4][2]+aGravaLE4[nLE4][3]+aGravaLE4[nLE4][4]+aGravaLE4[nLE4][5] == DTOS(aGravaT3R[nT3R][1])+aGravaT3R[nT3R][2]+aGravaT3R[nT3R][3]+aGravaT3R[nT3R][4]+aGravaT3R[nT3R][5]
									oModel:GetModel( "MODEL_LE4" ):LVALID := .T.										
			
									If nLE4Add > 1
										oModel:GetModel( "MODEL_LE4" ):AddLine()
									EndIf
												
									oModel:LoadValue( "MODEL_LE4" , "LE4_IDRUBR", aGravaLE4[nLE4][6] )
									oModel:LoadValue( "MODEL_LE4" , "LE4_QTDRUB", aGravaLE4[nLE4][7] )
									oModel:LoadValue( "MODEL_LE4" , "LE4_FATRUB", aGravaLE4[nLE4][8] )
									oModel:LoadValue( "MODEL_LE4" , "LE4_VLRUNI", aGravaLE4[nLE4][9] )
									oModel:LoadValue( "MODEL_LE4" , "LE4_VLRRUB", aGravaLE4[nLE4][10] )
											
									nLE4Add++										
								EndIf
							Next//nLE4	
							/**********************************************/			
							nT3RAdd++
						EndIf
					Next //nT3R			
					/**********************************************/
			   	
			   	
			   		/*------------------------------------------
						T6P - Detalh. Pgto Folha e Rescisão 
					--------------------------------------------*/			  		
					nT6PAdd := 1	
					For nT6P := 1 to Len( aGravaT6P )		
						If  DTOS(aGravaT6P[nT6P][1])+aGravaT6P[nT6P][2] == DTOS(aGravaT3Q[nT3Q][1])+aGravaT3Q[nT3Q][2]
							oModel:GetModel( "MODEL_T6P" ):LVALID := .T.
							
							If nT6PAdd > 1
								oModel:GetModel( "MODEL_T6P" ):AddLine()
							EndIf
							
							oModel:LoadValue( "MODEL_T6P", "T6P_PERREF", aGravaT6P[nT6P][3] )
							oModel:LoadValue( "MODEL_T6P", "T6P_IDEDMD", aGravaT6P[nT6P][4] )
							oModel:LoadValue( "MODEL_T6P", "T6P_INDPGT", aGravaT6P[nT6P][5] )
							oModel:LoadValue( "MODEL_T6P", "T6P_VLRLIQ", aGravaT6P[nT6P][6] )
							
							
							/*------------------------------------------
								T6Q - Retenções Pagamento do Vlr Tot
							--------------------------------------------*/							
							nT6QAdd := 1	
							For nT6Q := 1 to Len( aGravaT6Q )	
								If  DTOS(aGravaT6Q[nT6Q][1])+aGravaT6Q[nT6Q][2]+aGravaT6Q[nT6Q][3]+aGravaT6Q[nT6Q][4]+aGravaT6Q[nT6Q][5] == DTOS(aGravaT6P[nT6P][1])+aGravaT6P[nT6P][2]+aGravaT6P[nT6P][3]+aGravaT6P[nT6P][4]+aGravaT6P[nT6P][5]
									oModel:GetModel( "MODEL_T6Q" ):LVALID := .T.
									
									If nT6QAdd > 1
										oModel:GetModel( "MODEL_T6Q" ):AddLine()
									EndIf
									
									oModel:LoadValue( "MODEL_T6Q" , "T6Q_IDRUBR", aGravaT6Q[nT6Q][6]  )
									oModel:LoadValue( "MODEL_T6Q" , "T6Q_QTDRUB", aGravaT6Q[nT6Q][7]  )
									oModel:LoadValue( "MODEL_T6Q" , "T6Q_FATRUB", aGravaT6Q[nT6Q][8]  )
									oModel:LoadValue( "MODEL_T6Q" , "T6Q_VLRRUB", aGravaT6Q[nT6Q][9]  )
									oModel:LoadValue( "MODEL_T6Q" , "T6Q_VLRUNI", aGravaT6Q[nT6Q][10] )
			
									nT6QAdd++
								EndIf
							Next//T6Q
							/**********************************************/
							
							/*------------------------------------------
								T6R - Inf Comp Relac ao Pgto Efetuad 
							--------------------------------------------*/	
							nT6RAdd := 1	
							For nT6R := 1 to Len( aGravaT6R )									
								If  DTOS(aGravaT6R[nT6R][1])+aGravaT6R[nT6R][2]+aGravaT6R[nT6R][3]+aGravaT6R[nT6R][4]+aGravaT6R[nT6R][5] == DTOS(aGravaT6P[nT6P][1])+aGravaT6P[nT6P][2]+aGravaT6P[nT6P][3]+aGravaT6P[nT6P][4]+aGravaT6P[nT6P][5]
									oModel:GetModel( "MODEL_T6R" ):LVALID := .T.										
			
									If nT6RAdd > 1
										oModel:GetModel( "MODEL_T6R" ):AddLine()
									EndIf
												
									oModel:LoadValue( "MODEL_T6R" , "T6R_IDRUBR", aGravaT6R[nT6R][6] )
									oModel:LoadValue( "MODEL_T6R" , "T6R_QTDRUB", aGravaT6R[nT6R][7] )
									oModel:LoadValue( "MODEL_T6R" , "T6R_FATRUB", aGravaT6R[nT6R][8] )
									oModel:LoadValue( "MODEL_T6R" , "T6R_VLRUNI", aGravaT6R[nT6R][9] )
									oModel:LoadValue( "MODEL_T6R" , "T6R_VLRRUB", aGravaT6R[nT6R][10] )
											
									nT6RAdd++										
								EndIf
							Next//nT6R	
							/**********************************************/			
							nT6PAdd++
						EndIf
					Next //nT6P			
					/**********************************************/ 	
			   	
			   	
			   		/*------------------------------------------
						T5U - Detalhamento Rub Recibo Férias
					--------------------------------------------*/			  		
					nT5UAdd := 1		
					For nT5U := 1 to Len( aGravaT5U )		
						If  DTOS(aGravaT5U[nT5U][1])+aGravaT5U[nT5U][2] == DTOS(aGravaT3Q[nT3Q][1])+aGravaT3Q[nT3Q][2]
							oModel:GetModel( "MODEL_T5U" ):LVALID := .T.
							
							If nT5UAdd > 1
								oModel:GetModel( "MODEL_T5U" ):AddLine()
							EndIf
							
							oModel:LoadValue( "MODEL_T5U", "T5U_IDCATE", aGravaT5U[nT5U][3] )
							oModel:LoadValue( "MODEL_T5U", "T5U_DTINIG", aGravaT5U[nT5U][4] )
							oModel:LoadValue( "MODEL_T5U", "T5U_QTDIAS", aGravaT5U[nT5U][5] )
							oModel:LoadValue( "MODEL_T5U", "T5U_VLRLIQ", aGravaT5U[nT5U][6] )
							
							/*------------------------------------------
								T5Y - Det Rub Rebibo Ant de Ferias
							--------------------------------------------*/							
							nT5YAdd := 1	
							For nT5Y := 1 to Len( aGravaT5Y )	
								If  DTOS(aGravaT5Y[nT5Y][1])+aGravaT5Y[nT5Y][2]+aGravaT5Y[nT5Y][3]+DTOS(aGravaT5Y[nT5Y][4])+STR(aGravaT5Y[nT5Y][10])== DTOS(aGravaT5U[nT5U][1])+aGravaT5U[nT5U][2]+aGravaT5U[nT5U][3]+DTOS(aGravaT5U[nT5U][4])+STR(aGravaT5U[nT5U][5])
									oModel:GetModel( "MODEL_T5Y" ):LVALID := .T.
									
									If nT5YAdd > 1
										oModel:GetModel( "MODEL_T5Y" ):AddLine()
									EndIf
									
									oModel:LoadValue( "MODEL_T5Y" , "T5Y_IDRUBR", aGravaT5Y[nT5Y][5] )
									oModel:LoadValue( "MODEL_T5Y" , "T5Y_QTDRUB", aGravaT5Y[nT5Y][6] )
									oModel:LoadValue( "MODEL_T5Y" , "T5Y_FATRUB", aGravaT5Y[nT5Y][7] )
									oModel:LoadValue( "MODEL_T5Y" , "T5Y_VLRRUB", aGravaT5Y[nT5Y][8] )
									oModel:LoadValue( "MODEL_T5Y" , "T5Y_VLRUNI", aGravaT5Y[nT5Y][9] )
									
									/*------------------------------------------
										T5Z - Beneficiários de Pensão Alimen
									--------------------------------------------*/
									nT5ZAdd := 1	
									For nT5Z := 1 to Len( aGravaT5Z )									
										If  DTOS(aGravaT5Z[nT5Z][1])+aGravaT5Z[nT5Z][2]+aGravaT5Z[nT5Z][3]+DTOS(aGravaT5Z[nT5Z][4])+aGravaT5Z[nT5Z][5]+STR(aGravaT5Z[nT5Z][10]) == DTOS(aGravaT5Y[nT5Y][1])+aGravaT5Y[nT5Y][2]+aGravaT5Y[nT5Y][3]+DTOS(aGravaT5Y[nT5Y][4])+aGravaT5Y[nT5Y][5]+STR(aGravaT5Y[nT5Y][10])
											oModel:GetModel( "MODEL_T5Z" ):LVALID := .T.										
			
											If nT5ZAdd > 1
												oModel:GetModel( "MODEL_T5Z" ):AddLine()
											EndIf											
										
											oModel:LoadValue( "MODEL_T5Z" , "T5Z_CPFBEN", aGravaT5Z[nT5Z][6] )
											oModel:LoadValue( "MODEL_T5Z" , "T5Z_DTNSBE", aGravaT5Z[nT5Z][7] )
											oModel:LoadValue( "MODEL_T5Z" , "T5Z_NMBEN",  aGravaT5Z[nT5Z][8] )
											oModel:LoadValue( "MODEL_T5Z" , "T5Z_VLRPEN", aGravaT5Z[nT5Z][9] )
											nT5ZAdd++
										EndIf
									Next//T5Z
									/**********************************************/
														
									nT5YAdd++
								EndIf
							Next//T5Y
							/**********************************************/
								
							nT5UAdd++
						EndIf
					Next //T5U			
					/**********************************************/
			   	
			   	
					/*------------------------------------------
						T5V - Pgto Relat Compet Anteriores 
					--------------------------------------------*/			  		
					nT5VAdd := 1	
					For nT5V := 1 to Len( aGravaT5V )		
						If  DTOS(aGravaT5V[nT5V][1])+aGravaT5V[nT5V][2] == DTOS(aGravaT3Q[nT3Q][1])+aGravaT3Q[nT3Q][2]
							oModel:GetModel( "MODEL_T5V" ):LVALID := .T.
							
							If nT5VAdd > 1
								oModel:GetModel( "MODEL_T5V" ):AddLine()
							EndIf
							
							oModel:LoadValue( "MODEL_T5V", "T5V_IDCATE", aGravaT5V[nT5V][3] )
							
							/*------------------------------------------
								T5X - Detalhamento do pagamento
							--------------------------------------------*/	
							nT5XAdd := 1	
							For nT5X := 1 to Len( aGravaT5X )									
								If  DTOS(aGravaT5X[nT5X][1])+aGravaT5X[nT5X][2]+aGravaT5X[nT5X][3]+aGravaT5X[nT5X][4] == DTOS(aGravaT5V[nT5V][1])+aGravaT5V[nT5V][2]+aGravaT5V[nT5V][3]+aGravaT5V[nT5V][4]
									oModel:GetModel( "MODEL_T5X" ):LVALID := .T.										
			
									If nT5XAdd > 1
										oModel:GetModel( "MODEL_T5X" ):AddLine()
									EndIf
									
									oModel:LoadValue( "MODEL_T5X" , "T5X_SEQUEN", aGravaT5X[nT5X][4] )		
									oModel:LoadValue( "MODEL_T5X" , "T5X_IDTPIR", aGravaT5X[nT5X][5] )
									oModel:LoadValue( "MODEL_T5X" , "T5X_VLRBCI", aGravaT5X[nT5X][6] )
			
									nT5XAdd++										
								EndIf
							Next//T5X	
							/**********************************************/			
							nT5VAdd++
						EndIf
					Next //nT5V			
					/**********************************************/
			
			   Next //nT3Q
			   /**********************************************/		       
				//Busco a nova versao do registro
				cVersao := xFunGetVer()
				
				/*---------------------------------------------------------
				ATENCAO -> A alteracao destes campos deve sempre estar     
				abaixo do Loop do For, pois devem substituir as informacoes
				que foram armazenadas no Loop acima                        
				-----------------------------------------------------------*/
				oModel:LoadValue( "MODEL_T3P", "T3P_VERSAO", cVersao )
				oModel:LoadValue( "MODEL_T3P", "T3P_VERANT", cVerAnt )
				oModel:LoadValue( "MODEL_T3P", "T3P_PROTPN", cProtocolo )
				oModel:LoadValue( "MODEL_T3P", "T3P_PROTUL", "" )
				oModel:LoadValue( "MODEL_T3P", "T3P_EVENTO", "A" )
				
				// Tratamento para limpar o ID unico do xml
				cAliasPai := "T3P"
				If TAFColumnPos( cAliasPai+"_XMLID" )
					oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
				EndIf
				
				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_T3P', 'T3P' )	
				Endif 	
				
				FwFormCommit( oModel )
				TAFAltStat( 'T3P', " " )  
			ElseIf	T3P->T3P_STATUS == "2"                                                                 
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno:= .F.
			ElseIf T3P->T3P_STATUS == "6"                                                                                                                                                                                                                                                                                                                               
				TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
				lRetorno:= .F.
			Elseif T3P->T3P_STATUS == "7"
				TAFMsgVldOp(oModel,"7") //"Registro não pode ser alterado, pois o evento já se encontra na base do RET"  
				lRetorno:= .F.
			Else				
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_T3P', 'T3P' )	
				Endif	
			
				FwFormCommit( oModel )
				TAFAltStat( 'T3P', " " )  
			EndIf
		EndIf
		
	//Exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_DELETE	  

		cChvRegAnt := T3P->(T3P_ID + T3P_VERANT)  	  

		If !Empty( cChvRegAnt ) 
			TAFAltStat( 'T3P', " " )
			FwFormCommit( oModel )				
			If nOperation == MODEL_OPERATION_DELETE
				If T3P->T3P_EVENTO == "A" .Or. T3P->T3P_EVENTO == "E"
					TAFRastro( 'T3P', 1, cChvRegAnt, .T. )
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
       
Return (lRetorno)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF407Grv    
Funcao de gravacao para atender o registro S-1210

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

@author Vitor Siqueira 
@since 29/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF407Grv( cLayout, nOpc, cFilEv, oXML, cOwner )

Local cCmpsNoUpd	:= "|T3P_FILIAL|T3P_ID|T3P_VERSAO|T3P_VERANT|T3P_PROTUL|T3P_PROTPN|T3P_EVENTO|T3P_STATUS|T3P_ATIVO|"

Local nI        	:= 0
Local nJ        	:= 0
Local nSeqErrGrv 	:= 0
Local nT3R 		:= 0
Local nLE2 		:= 0
Local nLE3 		:= 0
Local nLE4 		:= 0
Local nT6P 		:= 0
Local nT6Q 		:= 0
Local nT6R 		:= 0
Local nT5U 		:= 0
Local nT5X 		:= 0
Local nT5Y 		:= 0
Local nT5Z 		:= 0
Local nT5V 		:= 0
Local nLE2_SEQUEN	:=	TamSX3( "LE2_SEQUEN" )[1]
Local nT5X_SEQUEN	:=	TamSX3( "T5X_SEQUEN" )[1]

Local lRet      	:= .F.

Local aIncons   	:= {}
Local aRulesCad 	:= {}
Local aChave    	:= {}

Local oModel    	:= Nil

Local cCabec  	:= "/eSocial/evtPgtos/ideBenef"
Local cT3QPath	:= ""
Local cT3RPath	:= ""
Local cPeriodo  	:= ""
Local cChave	  	:= ""
Local cTpPgto	  	:= ""
Local cInconMsg  	:= ""
Local cCodEvent  	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados   	:= {}

Default cLayout 	:= "1210"
Default nOpc    	:= 1
Default cFilEv  	:= ""
Default oXML    	:= Nil
Default cOwner	:= ""

oDados := oXML
	
//Chave do Registro
cPeriodo	:= FTafGetVal( "/eSocial/evtPgtos/ideEvento/perApur", "C", .F., @aIncons, .F. )
 
Aadd( aChave, {"C", "T3P_INDAPU", FTafGetVal( "/eSocial/evtPgtos/ideEvento/indApuracao", "C", .F., @aIncons, .F. )  , .T.} )
cChave := Padr( aChave[ 1, 3 ], Tamsx3( aChave[ 1, 2 ])[1])
	
		
If At("-", cPeriodo) > 0
	Aadd( aChave, {"C", "T3P_PERAPU", StrTran(cPeriodo, "-", "" ),.T.} )
	cChave += Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1])
Else
	Aadd( aChave, {"C", "T3P_PERAPU", cPeriodo  , .T.} )
	cChave += Padr( aChave[ 2, 3 ], Tamsx3( aChave[ 2, 2 ])[1])
EndIf
	
	
aAdd( aChave, {"C", "T3P_BENEFI", FGetIdInt( "cpfBenef", "", "/eSocial/evtPgtos/ideBenef/cpfBenef",,,,@cInconMsg, @nSeqErrGrv), .T. } )
cChave += Padr( aChave[ 3, 3 ], Tamsx3(aChave[ 3, 2 ])[1])	
	
	
//Verifica se o evento ja existe na base
("T3P")->( DbSetOrder( 2 ) )
If ("T3P")->( MsSeek( xFilial("T3P") + cChave + '1' ) )
	If !T3P->T3P_STATUS $ ( "2|6" )
		nOpc := 4
	EndIf
EndIf
	
Begin Transaction
		
	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( "T3P", 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA407", cCmpsNoUpd , , , ,  )
		
		//Carrego array com os campos De/Para de gravacao das informacoes ( Cadastrais )
		aRulesCad := TAF407Rul( cCabec, cInconMsg, nSeqErrGrv, cCodEvent, cOwner )
				
		//Quando se tratar de uma Exclusao direta apenas preciso realizar
		//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
		If nOpc <> 5
			
			oModel:LoadValue( "MODEL_T3P", "T3P_FILIAL", T3P->T3P_FILIAL )
			
			//Rodo o aRulesCad para gravar as informacoes	
			For nI := 1 to Len( aRulesCad )
				oModel:LoadValue( "MODEL_T3P", aRulesCad[ nI, 01 ], FTafGetVal( aRulesCad[ nI, 02 ], aRulesCad[nI, 03], aRulesCad[nI, 04], @aIncons, .F. ) )
			Next nI
				
			nT3Q := 1
			cT3QPath := cCabec + "/infoPgto[" + CVALTOCHAR(nT3Q) + "]"
				
			//Quando se trata de uma alteracao, deleto todas as linhas do Grid
			If nOpc == 4
				For nJ := 1 to oModel:GetModel( 'MODEL_T3Q' ):Length()
					oModel:GetModel( 'MODEL_T3Q' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_T3Q' ):DeleteLine()
				Next nJ
			EndIf
				
			//Rodo o XML parseado para gravar as novas informacoes no GRID
			nT3Q := 1
			While oDados:XPathHasNode(cT3QPath)
								
				oModel:GetModel( 'MODEL_T3Q'):lValid:= .T.				
				If nOpc == 4 .Or. nT3Q > 1
					oModel:GetModel( 'MODEL_T3Q' ):AddLine()
				EndIf
						
				If oDados:XPathHasNode( cT3QPath + "/dtPgto"  )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_DTPGTO", FTafGetVal( cT3QPath + "/dtPgto","D", .F., @aIncons, .F. ) )
				EndIf
					
				If oDados:XPathHasNode( cT3QPath + "/indResBr"  )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_INDRES", xFunTrcSN(FTafGetVal( cT3QPath + "/indResBr","C", .F., @aIncons, .F. ), 2) )
				EndIf
					
				If oDados:XPathHasNode( cT3QPath + "/tpPgto"  )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_TPPGTO", FTafGetVal( cT3QPath + "/tpPgto","C", .F., @aIncons, .F. ) )
				EndIf
					
				If oDados:XPathHasNode( cT3QPath + "/idePgtoExt/idePais/codPais"  )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_IDPAIS", FGetIdInt( "codPais", "", cT3QPath + "/idePgtoExt/idePais/codPais",,,,@cInconMsg, @nSeqErrGrv ))
				EndIf
					
				If oDados:XPathHasNode( cT3QPath + "/idePgtoExt/idePais/indNIF"  )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_INDNIF", FTafGetVal( cT3QPath + "/idePgtoExt/idePais/indNIF","C", .F., @aIncons, .F. ) )
				EndIf
					
				If oDados:XPathHasNode( cT3QPath + "/idePgtoExt/idePais/nifBenef"  )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_NIFBEN", FTafGetVal( cT3QPath + "/idePgtoExt/idePais/nifBenef","C", .F., @aIncons, .F. ) )
				EndIf
					
				If oDados:XPathHasNode( cT3QPath + "/idePgtoExt/endExt/dscLograd"  )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_DLOUGR", FTafGetVal( cT3QPath + "/idePgtoExt/endExt/dscLograd", "C", .F., @aIncons, .F. ) )
				EndIf
					
				If oDados:XPathHasNode( cT3QPath + "/idePgtoExt/endExt/nrLograd"  )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_NUMLOG", FTafGetVal( cT3QPath + "/idePgtoExt/endExt/nrLograd","C", .F., @aIncons, .F. ) )
				EndIf
					
				If oDados:XPathHasNode( cT3QPath + "/idePgtoExt/endExt/complem"  )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_COMPLE", FTafGetVal( cT3QPath + "/idePgtoExt/endExt/complem","C", .F., @aIncons, .F. ) )
				EndIf
					
				If oDados:XPathHasNode( cT3QPath + "/idePgtoExt/endExt/bairro"  )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_BAIRRO", FTafGetVal( cT3QPath + "/idePgtoExt/endExt/bairro","C", .F., @aIncons, .F. ) )
				EndIf
					
				If oDados:XPathHasNode( cT3QPath + "/idePgtoExt/endExt/nmCid"  )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_CIDADE", FTafGetVal( cT3QPath + "/idePgtoExt/endExt/nmCid", "C", .F., @aIncons, .F. ) )
				EndIf
					
				If oDados:XPathHasNode( cT3QPath + "/idePgtoExt/endExt/codPostal"  )
					oModel:LoadValue( "MODEL_T3Q", "T3Q_CEP"   , FTafGetVal( cT3QPath + "/idePgtoExt/endExt/codPostal", "C", .F., @aIncons, .F. ) )
				EndIf
	           	
				nT3R := 1
				If oDados:XPathHasNode( cT3QPath +"/detPgtoFl[" + cValToChar(nT3R) + "]" )
					
					cT3RPath := cT3QPath + "/detPgtoFl[" + cValToChar(nT3R) + "]"
						
					//Quando se trata de uma alteracao, deleto todas as linhas do Grid		
					If nOpc == 4
						For nJ := 1 to oModel:GetModel( "MODEL_T3R"  ):Length()
							oModel:GetModel( "MODEL_T3R"  ):GoLine(nJ)
							oModel:GetModel( "MODEL_T3R"  ):DeleteLine()
						Next nJ
					EndIf
				
					//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Dependentes )
					nT3R := 1
					While oDados:XPathHasNode(cT3RPath )
						
						oModel:GetModel( "MODEL_T3R" ):lValid:= .T.
						If nOpc == 4 .Or. nT3R > 1
							oModel:GetModel( "MODEL_T3R"  ):AddLine()
						EndIf
	
						If oDados:XPathHasNode( cT3RPath + "/perRef"  )
							oModel:LoadValue( "MODEL_T3R" ,"T3R_PERREF", StrTran(FTafGetVal( cT3RPath + "/perRef","C",.F.,@aIncons,.F. ),"-",""))
						EndIf
					 				
						If oDados:XPathHasNode( cT3RPath + "/ideDmDev"  )
							oModel:LoadValue( "MODEL_T3R" , "T3R_IDEDMD", FTafGetVal( cT3RPath + "/ideDmDev",    "C", .F., @aIncons, .F. ) )
						EndIf
	
						If oDados:XPathHasNode( cT3RPath + "/indPgtoTt"  )
							oModel:LoadValue( "MODEL_T3R" , "T3R_INDPGT", FTafGetVal( cT3RPath + "/indPgtoTt",    "C", .F., @aIncons, .F. ) )
						EndIf
					 		
						If oDados:XPathHasNode( cT3RPath + "/vrLiq"  )
							oModel:LoadValue( "MODEL_T3R", "T3R_VLRLIQ", FTafGetVal( cT3RPath + "/vrLiq"   ,    "N", .F., @aIncons, .F. ) )
						EndIf
				 			
						nLE2 := 1
						cLE2Path := cT3RPath + "/retPgtoTot[" + cValToChar(nLE2) + "]"
							
						//Quando se trata de uma alteracao, deleto todas as linhas do Grid	
						If nOpc == 4
							For nJ := 1 to oModel:GetModel( "MODEL_LE2"  ):Length()
								oModel:GetModel( "MODEL_LE2"  ):GoLine(nJ)
								oModel:GetModel( "MODEL_LE2"  ):DeleteLine()
							Next nJ
						EndIf
				 			
						nLE2 := 1
						While oDados:XPathHasNode(cLE2Path)
				 			
							oModel:GetModel( "MODEL_LE2" ):lValid:= .T.
							If nOpc == 4 .Or. nLE2 > 1
								oModel:GetModel( "MODEL_LE2" ):AddLine()
							EndIf
							
							oModel:LoadValue( "MODEL_LE2", "LE2_SEQUEN", StrZero( nLE2, nLE2_SEQUEN ) )
		
							If oDados:XPathHasNode( cLE2Path + "/codRubr"  )
								oModel:LoadValue( "MODEL_LE2", "LE2_IDRUBR", FGetIdInt( "codRubr", "", cLE2Path + "/codRubr",,,,@cInconMsg, @nSeqErrGrv))
							EndIf
								
							If oDados:XPathHasNode( cLE2Path + "/qtdRubr"  )
								oModel:LoadValue( "MODEL_LE2", "LE2_QTDRUB", FTafGetVal( cLE2Path + "/qtdRubr",    "N", .F., @aIncons, .F. ) )
							EndIf
											
							If oDados:XPathHasNode( cLE2Path + "/fatorRubr"  )
								oModel:LoadValue( "MODEL_LE2", "LE2_FATRUB", FTafGetVal( cLE2Path + "/fatorRubr",   "N", .F., @aIncons, .F. ) )
							EndIf
				 				
							If oDados:XPathHasNode( cLE2Path + "/vrUnit"  )
								oModel:LoadValue( "MODEL_LE2", "LE2_VLRUNI", FTafGetVal( cLE2Path + "/vrUnit",    "N", .F., @aIncons, .F. ) )
							EndIf
																	
							If oDados:XPathHasNode( cLE2Path + "/vrRubr"  )
								oModel:LoadValue( "MODEL_LE2", "LE2_VLRRUB", FTafGetVal( cLE2Path + "/vrRubr",    "N", .F., @aIncons, .F. ) )
							EndIf
								
							nLE3 := 1
							cLE3Path := cLE2Path + "/penAlim[" + cValToChar(nLE3) + "]"
							
							//Quando se trata de uma alteracao, deleto todas as linhas do Grid	
							If nOpc == 4
								For nJ := 1 to oModel:GetModel( "MODEL_LE3" ):Length()
									oModel:GetModel( "MODEL_LE3" ):GoLine(nJ)
									oModel:GetModel( "MODEL_LE3" ):DeleteLine()
								Next nJ
							EndIf

							nLE3 := 1
							While oDados:XPathHasNode(cLE3Path)
					 			
								oModel:GetModel( "MODEL_LE3" ):lValid:= .T.
								If nOpc == 4 .or. nLE3 > 1
									oModel:GetModel( "MODEL_LE3" ):AddLine()
								EndIf
					 				
								If oDados:XPathHasNode( cLE3Path + "/cpfBenef"  )
									oModel:LoadValue( "MODEL_LE3", "LE3_CPFBEN", FTafGetVal( cLE3Path + "/cpfBenef",   "C", .F., @aIncons, .F. ) )
								EndIf
					 				
								If oDados:XPathHasNode( cLE3Path + "/dtNasctoBenef"  )
									oModel:LoadValue( "MODEL_LE3", "LE3_DTNSBE", FTafGetVal( cLE3Path + "/dtNasctoBenef",   "D", .F., @aIncons, .F. ) )
								EndIf
					 				
								If oDados:XPathHasNode( cLE3Path + "/nmBenefic"  )
									oModel:LoadValue( "MODEL_LE3", "LE3_NMBEN", FTafGetVal( cLE3Path + "/nmBenefic",   "C", .F., @aIncons, .F. ) )
								EndIf
					 				
								If oDados:XPathHasNode( cLE3Path + "/vlrPensao"  )
									oModel:LoadValue( "MODEL_LE3", "LE3_VLRPEN", FTafGetVal( cLE3Path + "/vlrPensao",   "N", .F., @aIncons, .F. ) )
								EndIf
					 				
								nLE3++
								cLE3Path := cLE2Path + "/penAlim[" + cValToChar(nLE3) + "]"
							EndDo
					 					 				
							nLE2++
							cLE2Path := cT3RPath + "/retPgtoTot[" + cValToChar(nLE2) + "]"
						EndDo
				 			
						nLE4 := 1
						cLE4Path := cT3RPath + "/infoPgtoParc[" + cValToChar(nLE4) + "]"
						
						//Quando se trata de uma alteracao, deleto todas as linhas do Grid
						If nOpc == 4
							For nJ := 1 to oModel:GetModel( "MODEL_LE4" ):Length()
								oModel:GetModel( "MODEL_LE4" ):GoLine(nJ)
								oModel:GetModel( "MODEL_LE4" ):DeleteLine()
							Next nJ
						EndIf

						nLE4 := 1
						While oDados:XPathHasNode(cLE4Path)
				 			
							oModel:GetModel( "MODEL_LE4" ):lValid:= .T.
							If nOpc == 4 .Or. nLE4 > 1
								oModel:GetModel( "MODEL_LE4" ):AddLine()
							EndIf

							If oDados:XPathHasNode( cLE4Path + "/codRubr"  )
								oModel:LoadValue( "MODEL_LE4", "LE4_IDRUBR", FGetIdInt( "codRubr", "", cLE4Path + "/codRubr",,,,@cInconMsg, @nSeqErrGrv))
							EndIf
								
							If oDados:XPathHasNode( cLE4Path + "/qtdRubr"  )
								oModel:LoadValue( "MODEL_LE4", "LE4_QTDRUB", FTafGetVal( cLE4Path + "/qtdRubr",    "N", .F., @aIncons, .F. ) )
							EndIf
											
							If oDados:XPathHasNode( cLE4Path + "/fatorRubr"  )
								oModel:LoadValue( "MODEL_LE4", "LE4_FATRUB", FTafGetVal( cLE4Path + "/fatorRubr",   "N", .F., @aIncons, .F. ) )
							EndIf
				 				
							If oDados:XPathHasNode( cLE4Path + "/vrUnit"  )
								oModel:LoadValue( "MODEL_LE4", "LE4_VLRUNI", FTafGetVal( cLE4Path + "/vrUnit",    "N", .F., @aIncons, .F. ) )
							EndIf
						
											
							If oDados:XPathHasNode( cLE4Path + "/vrRubr"  )
								oModel:LoadValue( "MODEL_LE4", "LE4_VLRRUB", FTafGetVal( cLE4Path + "/vrRubr",    "N", .F., @aIncons, .F. ) )
							EndIf
				 			
							nLE4++
							cLE4Path := cT3RPath + "/infoPgtoParc[" + cValToChar(nLE4) + "]"
						EndDo
				 		
						nT3R++
						cT3RPath := cT3QPath + "/detPgtoFl[" + cValToChar(nT3R) + "]"
					EndDo
						
				EndIf
					
				If oDados:XPathHasNode( cT3QPath + "/detPgtoBenPr"  )
					
					nT6P := 1
					cT6PPath := cT3QPath + "/detPgtoBenPr[" + cValToChar(nT6P) + "]"
						
					//Quando se trata de uma alteracao, deleto todas as linhas do Grid	
					If nOpc == 4
						For nJ := 1 to oModel:GetModel( "MODEL_T6P"  ):Length()
							oModel:GetModel( "MODEL_T6P"  ):GoLine(nJ)
							oModel:GetModel( "MODEL_T6P"  ):DeleteLine()
						Next nJ
					EndIf
				
					//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Dependentes )
					nT6P := 1
					While oDados:XPathHasNode(cT6PPath )
						If nOpc == 4 .Or. nT6P > 1
							oModel:GetModel( "MODEL_T6P" ):lValid:= .T.
							oModel:GetModel( "MODEL_T6P" ):AddLine()
						EndIf
	
						If oDados:XPathHasNode( cT6PPath + "/perRef"  )
							oModel:LoadValue( "MODEL_T6P" ,"T6P_PERREF", StrTran(FTafGetVal( cT6PPath + "/perRef","C",.F.,@aIncons,.F. ),"-",""))
						EndIf
					 				
						If oDados:XPathHasNode( cT6PPath + "/ideDmDev"  )
							oModel:LoadValue( "MODEL_T6P" , "T6P_IDEDMD", FTafGetVal( cT6PPath + "/ideDmDev",    "C", .F., @aIncons, .F. ) )
						EndIf
	
						If oDados:XPathHasNode( cT6PPath + "/indPgtoTt"  )
							oModel:LoadValue( "MODEL_T6P" , "T6P_INDPGT", FTafGetVal( cT6PPath + "/indPgtoTt",    "C", .F., @aIncons, .F. ) )
						EndIf
					 		
						If oDados:XPathHasNode( cT6PPath + "/vrLiq"  )
							oModel:LoadValue( "MODEL_T6P", "T6P_VLRLIQ", FTafGetVal( cT6PPath + "/vrLiq"   ,    "N", .F., @aIncons, .F. ) )
						EndIf
				 						
						nT6Q := 1
						cT6QPath := cT6PPath + "/retPgtoTot[" + cValToChar(nT6Q) + "]"
							
						//Quando se trata de uma alteracao, deleto todas as linhas do Grid	
						If nOpc == 4 .and. oDados:XPathHasNode( cT6PPath )
							For nJ := 1 to oModel:GetModel( "MODEL_T6Q" ):Length()
								oModel:GetModel( "MODEL_T6Q" ):GoLine(nJ)
								oModel:GetModel( "MODEL_T6Q" ):DeleteLine()
							Next nJ
						EndIf
				 			
						nT6Q := 1
						While oDados:XPathHasNode(cT6QPath)
				 			
							If nOpc == 4 .Or. nT6Q > 1
								oModel:GetModel( "MODEL_T6Q" ):lValid:= .T.
								oModel:GetModel( "MODEL_T6Q" ):AddLine()
							EndIf
		
							If oDados:XPathHasNode( cT6QPath + "/codRubr"  )
								oModel:LoadValue( "MODEL_T6Q", "T6Q_IDRUBR", FGetIdInt( "codRubr", "", cT6QPath + "/codRubr",,,,@cInconMsg, @nSeqErrGrv))
							EndIf
								
							If oDados:XPathHasNode( cT6QPath + "/qtdRubr"  )
								oModel:LoadValue( "MODEL_T6Q", "T6Q_QTDRUB", FTafGetVal( cT6QPath + "/qtdRubr",    "N", .F., @aIncons, .F. ) )
							EndIf
											
							If oDados:XPathHasNode( cT6QPath + "/fatorRubr"  )
								oModel:LoadValue( "MODEL_T6Q", "T6Q_FATRUB", FTafGetVal( cT6QPath + "/fatorRubr",   "N", .F., @aIncons, .F. ) )
							EndIf
				 				
							If oDados:XPathHasNode( cT6QPath + "/vrUnit"  )
								oModel:LoadValue( "MODEL_T6Q", "T6Q_VLRUNI", FTafGetVal( cT6QPath + "/vrUnit",    "N", .F., @aIncons, .F. ) )
							EndIf
								
							If oDados:XPathHasNode( cT6QPath + "/vrRubr"  )
								oModel:LoadValue( "MODEL_T6Q", "T6Q_VLRRUB", FTafGetVal( cT6QPath + "/vrRubr",    "N", .F., @aIncons, .F. ) )
							EndIf
		
					 					 				
							nT6Q++
							cT6QPath := cT6PPath + "/retPgtoTot[" + cValToChar(nT6Q) + "]"
						EndDo
				 			
						nT6R := 1
						cT6RPath := cT6PPath + "/infoPgtoParc[" + cValToChar(nT6R) + "]"
						
						//Quando se trata de uma alteracao, deleto todas as linhas do Grid
						If nOpc == 4 .and. oDados:XPathHasNode( cT6RPath )
							For nJ := 1 to oModel:GetModel( "MODEL_T6R" ):Length()
								oModel:GetModel( "MODEL_T6R" ):GoLine(nJ)
								oModel:GetModel( "MODEL_T6R" ):DeleteLine()
							Next nJ
						EndIf


						nT6R := 1
						While oDados:XPathHasNode(cT6RPath)
				 			
							oModel:GetModel( "MODEL_T6R" ):lValid:= .T.
							If nOpc == 4 .Or. nT6R > 1
								oModel:GetModel( "MODEL_T6R" ):AddLine()
							EndIf
								
							If oDados:XPathHasNode( cT6RPath + "/codRubr"  )
								oModel:LoadValue( "MODEL_T6R", "T6R_IDRUBR", FGetIdInt( "codRubr", "", cT6RPath + "/codRubr",,,,@cInconMsg, @nSeqErrGrv))
							EndIf
								
							If oDados:XPathHasNode( cT6RPath + "/qtdRubr"  )
								oModel:LoadValue( "MODEL_T6R", "T6R_QTDRUB", FTafGetVal( cT6RPath + "/qtdRubr",    "N", .F., @aIncons, .F. ) )
							EndIf
											
							If oDados:XPathHasNode( cT6RPath + "/fatorRubr"  )
								oModel:LoadValue( "MODEL_T6R", "T6R_FATRUB", FTafGetVal( cT6RPath + "/fatorRubr",   "N", .F., @aIncons, .F. ) )
							EndIf
				 				
							If oDados:XPathHasNode( cT6RPath + "/vrUnit"  )
								oModel:LoadValue( "MODEL_T6R", "T6R_VLRUNI", FTafGetVal( cT6RPath + "/vrUnit",    "N", .F., @aIncons, .F. ) )
							EndIf
											
							If oDados:XPathHasNode( cT6RPath + "/vrRubr"  )
								oModel:LoadValue( "MODEL_T6R", "T6R_VLRRUB", FTafGetVal( cT6RPath + "/vrRubr",    "N", .F., @aIncons, .F. ) )
							EndIf
				 			 			
							nT6R++
							cT6RPath := cT6PPath + "/infoPgtoParc[" + cValToChar(nT6R) + "]"
						EndDo
				 		
						nT6P++
						cT6PPath := cT6PPath + "/detPgtoFl[" + cValToChar(nT6P) + "]"
					EndDo
						
				EndIf
	           	
				If oDados:XPathHasNode( cT3QPath + "/detPgtoFer"  )
					
					nT5U := 1
					cT5UPath := cT3QPath + "/detPgtoFer[" + cValToChar(nT5U) + "]"
						
					//Quando se trata de uma alteracao, deleto todas as linhas do Grid	
					If nOpc == 4
						For nJ := 1 to oModel:GetModel( "MODEL_T5U" ):Length()
							oModel:GetModel( "MODEL_T5U" ):GoLine(nJ)
							oModel:GetModel( "MODEL_T5U" ):DeleteLine()
						Next nJ
					EndIf
				
					//Rodo o XML parseado para gravar as novas informacoes no GRID ( Cadastro de Dependentes )
					nT5U := 1
					While oDados:XPathHasNode(cT5UPath )
					
						oModel:GetModel( "MODEL_T5U"  ):lValid:= .T.
						If nOpc == 4 .or. nT5U > 1
							oModel:GetModel( "MODEL_T5U"  ):AddLine()
						EndIf
	
						If oDados:XPathHasNode( cT5UPath + "/codCateg" )
							oModel:LoadValue( "MODEL_T5U", "T5U_IDCATE", FGetIdInt( "codCateg", "", cT5UPath + "/codCateg",,,,@cInconMsg, @nSeqErrGrv))
						EndIf
					 				
						If oDados:XPathHasNode( cT5UPath + "/dtIniGoz" )
							oModel:LoadValue( "MODEL_T5U" , "T5U_DTINIG", FTafGetVal( cT5UPath + "/dtIniGoz",    "D", .F., @aIncons, .F. ) )
						EndIf
	
						If oDados:XPathHasNode( cT5UPath + "/qtDias" )
							oModel:LoadValue( "MODEL_T5U" , "T5U_QTDIAS", FTafGetVal( cT5UPath + "/qtDias",    "N", .F., @aIncons, .F. ) )
						EndIf
					 		
						If oDados:XPathHasNode( cT5UPath + "/vrLiq" )
							oModel:LoadValue( "MODEL_T5U", "T5U_VLRLIQ", FTafGetVal( cT5UPath + "/vrLiq"   ,    "N", .F., @aIncons, .F. ) )
						EndIf
					 		
						nT5Y := 1
						cT5YPath := cT5UPath + "/detRubrFer[" + cValToChar(nT5Y) + "]"
								
						//Quando se trata de uma alteracao, deleto todas as linhas do Grid
						If nOpc == 4
							For nJ := 1 to oModel:GetModel( "MODEL_T5Y" ):Length()
								oModel:GetModel( "MODEL_T5Y" ):GoLine(nJ)
								oModel:GetModel( "MODEL_T5Y" ):DeleteLine()
							Next nJ
						EndIf
				 			
						nT5Y := 1
						While oDados:XPathHasNode(cT5YPath)
				 			
							oModel:GetModel( "MODEL_T5Y" ):lValid:= .T.
							If nOpc == 4 .or. nT5Y > 1
								oModel:GetModel( "MODEL_T5Y" ):AddLine()
							EndIf
		
							If oDados:XPathHasNode( cT5YPath + "/codRubr" )
								oModel:LoadValue( "MODEL_T5Y", "T5Y_IDRUBR", FGetIdInt( "codRubr", "", cT5YPath + "/codRubr",,,,@cInconMsg, @nSeqErrGrv))
							EndIf
								
							If oDados:XPathHasNode( cT5YPath + "/qtdRubr" )
								oModel:LoadValue( "MODEL_T5Y", "T5Y_QTDRUB", FTafGetVal( cT5YPath + "/qtdRubr",    "N", .F., @aIncons, .F. ) )
							EndIf
											
							If oDados:XPathHasNode( cT5YPath + "/fatorRubr" )
								oModel:LoadValue( "MODEL_T5Y", "T5Y_FATRUB", FTafGetVal( cT5YPath + "/fatorRubr",   "N", .F., @aIncons, .F. ) )
							EndIf
				 				
							If oDados:XPathHasNode( cT5YPath + "/vrUnit" )
								oModel:LoadValue( "MODEL_T5Y", "T5Y_VLRUNI", FTafGetVal( cT5YPath + "/vrUnit",    "N", .F., @aIncons, .F. ) )
							EndIf
						
							If oDados:XPathHasNode( cT5YPath + "/vrRubr" )
								oModel:LoadValue( "MODEL_T5Y", "T5Y_VLRRUB", FTafGetVal( cT5YPath + "/vrRubr",    "N", .F., @aIncons, .F. ) )
							EndIf
								
							nT5Z := 1
							cT5ZPath := cT5YPath + "/penAlim[" + cValToChar(nT5Z) + "]"
								
							//Quando se trata de uma alteracao, deleto todas as linhas do Grid
							If nOpc == 4
								For nJ := 1 to oModel:GetModel( "MODEL_T5Z" ):Length()
									oModel:GetModel( "MODEL_T5Z" ):GoLine(nT5Z)
									oModel:GetModel( "MODEL_T5Z" ):DeleteLine()
								Next nJ
							EndIf
		
							nT5Z := 1
							While oDados:XPathHasNode(cT5ZPath)
					 			
								oModel:GetModel( "MODEL_T5Z" ):lValid:= .T.
								If nOpc == 4 .or. nT5Z > 1
									oModel:GetModel( "MODEL_T5Z" ):AddLine()
								EndIf
					 				
								If oDados:XPathHasNode( cT5ZPath + "/cpfBenef" )
									oModel:LoadValue( "MODEL_T5Z", "T5Z_CPFBEN", FTafGetVal( cT5ZPath + "/cpfBenef",   "C", .F., @aIncons, .F. ) )
								EndIf
					 				
								If oDados:XPathHasNode( cT5ZPath + "/dtNasctoBenef" )
									oModel:LoadValue( "MODEL_T5Z", "T5Z_DTNSBE", FTafGetVal( cT5ZPath + "/dtNasctoBenef",   "D", .F., @aIncons, .F. ) )
								EndIf
					 				
								If oDados:XPathHasNode( cT5ZPath + "/nmBenefic" )
									oModel:LoadValue( "MODEL_T5Z", "T5Z_NMBEN ", FTafGetVal( cT5ZPath + "/nmBenefic",   "C", .F., @aIncons, .F. ) )
								EndIf
					 				
								If oDados:XPathHasNode( cT5ZPath + "/vlrPensao" )
									oModel:LoadValue( "MODEL_T5Z", "T5Z_VLRPEN", FTafGetVal( cT5ZPath + "/vlrPensao",   "N", .F., @aIncons, .F. ) )
								EndIf
					 				
								nT5Z++
								cT5ZPath := cT5YPath + "/penAlim[" + cValToChar(nT5Z) + "]"
							EndDo
					 					 				
							nT5Y++
							cT5YPath := cT5UPath + "/detRubrFer[" + cValToChar(nT5Y) + "]"
						EndDo
						
						nT5U++
						cT5UPath := cT3QPath + "/detPgtoFer[" + cValToChar(nT5U) + "]"
					EndDo
					
				EndIf
					
				If oDados:XPathHasNode( cT3QPath + "/detPgtoAnt" )
					
					nT5V := 1
					cT5VPath := cT3QPath + "/detPgtoAnt[" + cValToChar(nT5V) + "]"
							
					//Quando se trata de uma alteracao, deleto todas as linhas do Grid
					If nOpc == 4
						For nJ := 1 to oModel:GetModel( "MODEL_T5V"  ):Length()
							oModel:GetModel( "MODEL_T5V"  ):GoLine(nJ)
							oModel:GetModel( "MODEL_T5V"  ):DeleteLine()
						Next nJ
					EndIf
				
					nT5V := 1
					While oDados:XPathHasNode(cT5VPath)
						
						oModel:GetModel( "MODEL_T5V" ):lValid:= .T.
						If nOpc == 4 .or. nT5V > 1
							oModel:GetModel( "MODEL_T5V" ):AddLine()
						EndIf
	
						If oDados:XPathHasNode( cT5VPath + "/codCateg" )
							oModel:LoadValue( "MODEL_T5V", "T5V_IDCATE", FGetIdInt( "codCateg", "", cT5VPath + "/codCateg",,,,@cInconMsg, @nSeqErrGrv))
						EndIf
					 				
						nT5X := 1
						cT5XPath := cT5VPath + "/infoPgtoAnt[" + cValToChar(nT5X) + "]"
						
						//Quando se trata de uma alteracao, deleto todas as linhas do Grid
						If nOpc == 4
							For nJ := 1 to oModel:GetModel( "MODEL_T5X" ):Length()
								oModel:GetModel( "MODEL_T5X" ):GoLine(nJ)
								oModel:GetModel( "MODEL_T5X" ):DeleteLine()
							Next nJ
						EndIf

						nT5X := 1
						While oDados:XPathHasNode(cT5XPath)
				 			
							oModel:GetModel( "MODEL_T5X" ):lValid:= .T.
							If nOpc == 4 .or. nT5X > 1
								oModel:GetModel( "MODEL_T5X" ):AddLine()
							EndIf
								
							oModel:LoadValue( "MODEL_T5X", "T5X_SEQUEN", StrZero( nT5X, nT5X_SEQUEN ) )
								
							If oDados:XPathHasNode( cT5XPath + "/tpBcIRRF" )
								oModel:LoadValue( "MODEL_T5X", "T5X_IDTPIR", FGetIdInt( "tpBcIRRF", "", cT5XPath + "/tpBcIRRF",,,,@cInconMsg, @nSeqErrGrv))
							EndIf
				 				
							If oDados:XPathHasNode( cT5XPath + "/vrBcIRRF" )
								oModel:LoadValue( "MODEL_T5X", "T5X_VLRBCI", FTafGetVal( cT5XPath + "/vrBcIRRF",    "N", .F., @aIncons, .F. ) )
							EndIf
								
							nT5X++
							cT5XPath := cT5VPath + "/infoPgtoAnt[" + cValToChar(nT5X) + "]"
						EndDo
				 		
						nT5V++
						cT5VPath := cT3QPath + "/detPgtoAnt[" + cValToChar(nT5V) + "]"
					EndDo
					
				EndIf
					
				nT3Q++
				cT3QPath := cCabec + "/infoPgto[" + CVALTOCHAR(nT3Q) + "]"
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
aSize( aRulesCad, 0 )
aRulesCad := Nil
	
aSize( aChave, 0 )
aChave := Nil
	
Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF407Rul           
Regras para gravacao das informacoes do registro S-2365

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes

@author Vitor Siqueira 
@since 29/12/2015
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF407Rul( cCabec, cInconMsg, nSeqErrGrv, cCodEvent, cOwner )

Local aRull		:= {}
Local cPeriodo	:= ""

Default cCabec		:= ""
Default cInconMsg		:= ""
Default nSeqErrGrv	:= 0	
Default cCodEvent		:= ""
Default cOwner		:= ""

//**********************************
//eSocial/evtPgtos/ideEvento/
//**********************************	
If TafXNode( oDados, cCodEvent, cOwner,( "/eSocial/evtPgtos/ideEvento/indApuracao" ) )
	Aadd( aRull, { "T3P_INDAPU", "/eSocial/evtPgtos/ideEvento/indApuracao", 		"C",  .F. } )	//indApuracao
EndIf

If TafXNode( oDados, cCodEvent, cOwner,( "/eSocial/evtPgtos/ideEvento/perApur" ) )
	cPeriodo	:= FTafGetVal("/eSocial/evtPgtos/ideEvento/perApur", "C", .F.,, .F. )
	If At("-", cPeriodo) > 0
		Aadd( aRull, {"T3P_PERAPU", StrTran(cPeriodo, "-", "" ) ,"C",.T.} )	
	Else
		Aadd( aRull, {"T3P_PERAPU", cPeriodo ,"C", .T.} )		
	EndIf
EndIf
//----------------------------------

//**********************************
//eSocial/evtPgtos/ideBenef/cpfBenef
//**********************************					
If TafXNode( oDados, cCodEvent, cOwner,( "/eSocial/evtPgtos/ideBenef/cpfBenef" ) )
	//*****************************************************************************************************************************************
	//a tag de referencia para buscar o id do beneficiario neste caso é o cpfTrab, pois o trabalhador é considerado o beneficiario de pagamento 
	//*****************************************************************************************************************************************
	Aadd( aRull, {"T3P_BENEFI", FGetIdInt( "cpfTrab", "", "/eSocial/evtPgtos/ideBenef/cpfBenef",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } )   		//cpfBenef
EndIf 

If TafXNode( oDados, cCodEvent, cOwner,( "/eSocial/evtPgtos/ideBenef/deps/vrDedDep" ) )
	Aadd( aRull, {"T3P_VLDEDB", "/eSocial/evtPgtos/ideBenef/deps/vrDedDep", "N", .F. } )   		//vrDedDep
EndIf 
//----------------------------------

Return ( aRull )

//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF407Xml
Retorna o Xml do Registro Posicionado 
	
@author Vitor Siqueira 
@since 29/12/2015
@version 1.0

@Param:
lJob - Informa se foi chamado por Job

@return
cXml - Estrutura do Xml do Layout S-1210
/*/
//-------------------------------------------------------------------
Function TAF407Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    	:= ""
Local cXmlIdePais	:= ""
Local cXmlEndExt	:= ""
Local cLayout 	:= "1210"
Local cReg    	:= "Pgtos" 
Local cTpPgto   	:= ""
Local cPerRef   	:= ""
Local cNrRecArq 	:= ""
Local aMensal		:= {}
	
Default lJob 		:= .F.
Default cAlias 	:= "T3P"
Default nRecno	:= 1
Default nOpc		:= 1
	
If T3P->T3P_INDAPU == '1'	 
	aAdd(aMensal, T3P->T3P_INDAPU)
	If Len(Alltrim(T3P->T3P_PERAPU)) <= 4
		aAdd(aMensal,T3P->T3P_PERAPU)  
	Else 
		aAdd(aMensal,substr(T3P->T3P_PERAPU, 1, 4) + '-' + substr(T3P->T3P_PERAPU, 5, 2) )
	EndIf
EndIf

cXml +=	"<ideBenef>"	
cXml += xTafTag( "cpfBenef" , POSICIONE( "C9V" , 1 , xFilial( "C9V" ) + T3P->T3P_BENEFI , "C9V_CPF" ) )

if !empty( T3P->T3P_VLDEDB )
	cXml +=	"<deps>"	
	cXml +=		xTafTag( "vrDedDep" , T3P->T3P_VLDEDB,PesqPict("T3P","T3P_VLDEDB") )
	cXml +=	"</deps>"
endif

DBSelectArea("CMD")  
CMD->(DBSetOrder(2))

DBSelectArea("T92")  
T92->(DBSetOrder(3))

DBSelectArea("T3Q")  
T3Q->(DBSetOrder(1))

DBSelectArea("T3R")
T3R->(DBSetOrder(1))  //T3R_FILIAL+T3R_ID+T3R_VERSAO+DTOS(T3R_DTPGTO)+T3R_TPPGTO

DBSelectArea("LE2")
LE2->(DBSetOrder(1)) //LE2_FILIAL+LE2_ID+LE2_VERSAO+DTOS(LE2_DTPGTO)+LE2_TPPGTO+LE2_PERREF+LE2_IDEDMD+LE2_INDPGT

DBSelectArea("LE3")
LE3->(DBSetOrder(1)) //LE3_FILIAL+LE3_ID+LE3_VERSAO+DTOS(LE3_DTPGTO)+LE3_TPPGTO+LE3_PERREF+LE3_IDEDMD+LE3_INDPGT+LE3_IDRUBR+LE3_SEQUEN+LE3_CPFBEN
						
DBSelectArea("LE4")
LE4->(DBSetOrder(1)) //LE4_FILIAL+LE4_ID+LE4_VERSAO+DTOS(LE4_DTPGTO)+LE4_TPPGTO+LE4_PERREF+LE4_IDEDMD+LE4_INDPGT+LE4_IDRUBR+LE4_IDENPG

DBSelectArea("T5U")
T5U->(DBSetOrder(1))  //T5U_FILIAL+T5U_ID+T5U_VERSAO+DTOS(T5U_DTPGTO)+T5U_TPPGTO+T5U_IDCATE

DBSelectArea("T5Z")
T5Z->(DBSetOrder(1)) //T5Z_FILIAL+T5Z_ID+T5Z_VERSAO+DTOS(T5Z_DTPGTO)+T5Z_TPPGTO+T5Z_IDCATE+DTOS(T5Z_DTINIG)+T5Z_IDRUBR+T5Z_CPFBEN

DBSelectArea("T5X")
T5X->(DBSetOrder(1)) //T5X_FILIAL+T5X_ID+T5X_VERSAO+DTOS(T5X_DTPGTO)+T5X_TPPGTO+T5X_IDCATE+T5X_IDTPIR

DBSelectArea("T5V")
T5V->(DBSetOrder(1))  //T5V_FILIAL+T5V_ID+T5V_VERSAO+DTOS(T5V_DTPGTO)+T5V_TPPGTO+T5V_IDCATE

DBSelectArea("T5Y")
T5Y->(DBSetOrder(1)) //T5Y_FILIAL+T5Y_ID+T5Y_VERSAO+DTOS(T5Y_DTPGTO)+T5Y_TPPGTO+T5Y_IDCATE+DTOS(T5Y_DTINIG)

DBSelectArea("T6P")  
T6P->(DBSetOrder(1))  //T6P_FILIAL+T6P_ID+T6P_VERSAO+DTOS(T6P_DTPGTO)+T6P_TPPGTO

DBSelectArea("T6Q")  
T6Q->(DBSetOrder(1)) //T6Q_FILIAL+T6Q_ID+T6Q_VERSAO+DTOS(T6Q_DTPGTO)+T6Q_TPPGTO+T6Q_PERREF+T6Q_IDEDMD+T6Q_INDPGT

DBSelectArea("T6R")  
T6R->(DBSetOrder(1)) //T6R_FILIAL+T6R_ID+T6R_VERSAO+DTOS(T6R_DTPGTO)+T6R_TPPGTO+T6R_PERREF+T6R_IDEDMD+T6R_INDPGT+T6R_IDRUBR

DBSelectArea("CMD")  
CMD->(DBSetOrder(5)) //CMD_FILIAL+CMD_FUNC+CMD_ATIVO
								
If T3Q->( MsSeek( xFilial( "T3Q" ) + T3P->T3P_ID + T3P->T3P_VERSAO ) )
	
	While T3Q->(!Eof()) .And. T3Q->( T3Q_FILIAL + T3Q_ID + T3Q_VERSAO) == xFilial( "T3Q" ) + T3P->T3P_ID + T3P->T3P_VERSAO
		
		cXml +=		"<infoPgto>"
		cXml +=			xTafTag( "dtPgto" , T3Q->T3Q_DTPGTO )
		cXml +=			xTafTag( "tpPgto" , T3Q->T3Q_TPPGTO )
		cXml +=			xTafTag( "indResBr" , xFunTrcSN( T3Q->T3Q_INDRES , 1 ) )
			
		If T3R->( MsSeek( xFilial( "T3R" ) + T3Q->T3Q_ID + T3Q->T3Q_VERSAO + DTOS(T3Q->T3Q_DTPGTO) + T3Q->T3Q_TPPGTO ) )
		
			While T3R->(!Eof()) .And. T3R->( T3R_FILIAL + T3R_ID + T3R_VERSAO + DTOS(T3R_DTPGTO) + T3R_TPPGTO) == xFilial( "T3Q" ) + T3Q->T3Q_ID + T3Q->T3Q_VERSAO + DTOS(T3Q->T3Q_DTPGTO) + T3Q->T3Q_TPPGTO
					
				If Len(Alltrim(T3R->T3R_PERREF)) > 4
					cPerRef := substr(T3R->T3R_PERREF, 1, 4) + '-' + substr(T3R->T3R_PERREF, 5, 2)
				Else
					cPerRef := substr(T3R->T3R_PERREF, 1, 4)
				EndIf
						
				If T3Q->T3Q_TPPGTO $ '2|3'

					If T3Q->T3Q_TPPGTO == '2'
						//Posiciono no desligamento
						If CMD->( MsSeek( xFilial( "CMD" ) + T3P->T3P_BENEFI + "1" ) )
							cNrRecArq := CMD->CMD_PROTUL
						EndIf
						
					ElseIf T3Q->T3Q_TPPGTO == '3'
						
						//Posiciono no termino
						If T92->( MsSeek( xFilial( "T92" ) + T3P->T3P_BENEFI + "1" ) )
							cNrRecArq := T92->T92_PROTUL
						EndIf
						
					EndIf
				EndIf
				
				cXml +=	"<detPgtoFl>"
				cXml +=		xTafTag( "perRef"	, cPerRef			,, .T. )
				cXml +=		xTafTag( "ideDmDev" , T3R->T3R_IDEDMD	,, .F. )
				cXml +=		xTafTag( "indPgtoTt", T3R->T3R_INDPGT	,, .F. )
				cXml +=		xTafTag( "vrLiq"	, T3R->T3R_VLRLIQ	,PesqPict("T3R","T3R_VLRLIQ"), .F. ,,.T.)
				cXml +=		xTafTag( "nrRecArq" , cNrRecArq 		,, .T. )
					
				If LE2->( MsSeek( xFilial( "LE2" ) + T3R->(  T3R_ID + T3R_VERSAO + DTOS(T3R_DTPGTO) + T3R_TPPGTO + T3R_PERREF + T3R_IDEDMD + T3R_INDPGT) ) )
					
					While LE2->(!Eof()) .And.  LE2->(LE2_FILIAL + LE2_ID + LE2_VERSAO + DTOS(LE2_DTPGTO) + LE2_TPPGTO + LE2_PERREF + LE2_IDEDMD + LE2_INDPGT) == T3R->(T3R_FILIAL + T3R_ID + T3R_VERSAO + DTOS(T3R_DTPGTO) + T3R_TPPGTO + T3R_PERREF + T3R_IDEDMD + T3R_INDPGT )
							
						cXml +=	"<retPgtoTot>"
						cXml +=		xTafTag( "codRubr"		, Posicione("C8R",5,xFilial("C8R") + LE2->LE2_IDRUBR + "1","C8R_CODRUB"),,.F.)
						cXml +=		xTafTag( "ideTabRubr"	, Posicione("C8R",5,xFilial("C8R") + LE2->LE2_IDRUBR + "1","C8R_IDTBRU"),,.T.)
						cXml +=		xTafTag( "qtdRubr"		, LE2->LE2_QTDRUB	, PesqPict("LE2","LE2_QTDRUB"), .T. )
						cXml +=		xTafTag( "fatorRubr"	, LE2->LE2_FATRUB	, PesqPict("LE2","LE2_FATRUB"), .T. )
						cXml +=		xTafTag( "vrUnit"		, LE2->LE2_VLRUNI	, PesqPict("LE2","LE2_VLRUNI"), .T. )
						cXml +=		xTafTag( "vrRubr"		, LE2->LE2_VLRRUB	, PesqPict("LE2","LE2_VLRRUB"), .F. )
								
						If LE3->( MsSeek( xFilial( "LE3" ) + LE2->(  LE2_ID + LE2_VERSAO + DTOS(LE2_DTPGTO) + LE2_TPPGTO + LE2_PERREF + LE2_IDEDMD + LE2_INDPGT + LE2_IDRUBR + LE2_SEQUEN) ) )
										
							While LE3->(!Eof()) .And. LE3->(LE3_FILIAL + LE3_ID + LE3_VERSAO + DTOS(LE3_DTPGTO) + LE3_TPPGTO + LE3_PERREF + LE3_IDEDMD + LE3_INDPGT + LE3_IDRUBR + LE3_SEQUEN )  == LE2->(LE2_FILIAL + LE2_ID + LE2_VERSAO + DTOS(LE2_DTPGTO) + LE2_TPPGTO + LE2_PERREF + LE2_IDEDMD + LE2_INDPGT + LE2_IDRUBR + LE2_SEQUEN)
									
								cXml +=	"<penAlim>"
								cXml +=		xTafTag( "cpfBenef"		, LE3->LE3_CPFBEN								,,.F.)
								cXml +=		xTafTag( "dtNasctoBenef", LE3->LE3_DTNSBE								,,.T.)
								cXml +=		xTafTag( "nmBenefic"	, FwCutOff(LE3->LE3_NMBEN, .T.)					,,.F.)
								cXml +=		xTafTag( "vlrPensao"	, LE3->LE3_VLRPEN, PesqPict("LE3","LE3_VLRPEN")	, .F.)
								cXml +=	"</penAlim>"
								
								LE3->(DBSkip())
							EndDo
						EndIF
								
						cXml +=	"</retPgtoTot>"
						LE2->(DBSkip())
					EndDo
							
				EndIf
							
				If LE4->( MsSeek( xFilial( "LE4" ) + T3R->( T3R_ID + T3R_VERSAO + DTOS(T3R_DTPGTO) + T3R_TPPGTO + T3R_PERREF + T3R_IDEDMD + T3R_INDPGT) ) )
					While LE4->(!Eof()) .And. LE4->(LE4_FILIAL + LE4_ID + LE4_VERSAO + DTOS(LE4_DTPGTO) + LE4_TPPGTO + LE4_PERREF + LE4_IDEDMD + LE4_INDPGT) == T3R->(T3R_FILIAL + T3R_ID + T3R_VERSAO + DTOS(T3R_DTPGTO) + T3R_TPPGTO + T3R_PERREF + T3R_IDEDMD + T3R_INDPGT)
						
						cXml +=	"<infoPgtoParc>"
						if TafLayESoc("02_04_02")
							cXml +=	xTafTag("matricula",POSICIONE("C9V",1, xFilial("C9V")+T3P->T3P_BENEFI,"C9V_MATRIC"))
						endif
						cXml +=		xTafTag( "codRubr"		,Posicione("C8R",5,xFilial("C8R") + LE4->LE4_IDRUBR + "1","C8R_CODRUB"),,.F.)
						cXml +=		xTafTag( "ideTabRubr"	,Posicione("C8R",5,xFilial("C8R") + LE4->LE4_IDRUBR + "1","C8R_IDTBRU"),,.T.)
						cXml +=		xTafTag( "qtdRubr"		,LE4->LE4_QTDRUB	,PesqPict("LE4","LE4_QTDRUB")	,.T. )
						cXml +=		xTafTag( "fatorRubr"	,LE4->LE4_FATRUB	,PesqPict("LE4","LE4_FATRUB")	,.T. )
						cXml +=		xTafTag( "vrUnit"		,LE4->LE4_VLRUNI	,PesqPict("LE4","LE4_VLRUNI")	,.T. )
						cXml +=		xTafTag( "vrRubr"		,LE4->LE4_VLRRUB	,PesqPict("LE4","LE4_VLRRUB")	,.F. )
 																																															
						cXml +=	"</infoPgtoParc>"
					
						LE4->( dbSkip() )
					EndDo
							
				EndIf
						
				cXml += "</detPgtoFl>"
				T3R->(DBSkip())
			EndDo
		EndIf
					
		If T6P->( MsSeek( xFilial( "T6P" ) + T3Q->T3Q_ID + T3Q->T3Q_VERSAO + DTOS(T3Q->T3Q_DTPGTO) + T3Q->T3Q_TPPGTO ) )
			While T6P->(!Eof()) .And. T6P->(T6P_FILIAL + T6P_ID + T6P_VERSAO + DTOS(T6P_DTPGTO) + T6P_TPPGTO) == T3Q->(T3Q_FILIAL + T3Q_ID + T3Q_VERSAO + DTOS(T3Q_DTPGTO) + T3Q_TPPGTO)
		
				cXml +=	"<detPgtoBenPr>"
				cXml +=		xTafTag("perRef"	,substr(T6P->T6P_PERREF, 1, 4) + '-' + substr(T6P->T6P_PERREF, 5, 2),,.F.)
				cXml +=		xTafTag("ideDmDev" 	,T6P->T6P_IDEDMD	,								,.F.	)
				cXml +=		xTafTag("indPgtoTt"	,T6P->T6P_INDPGT	,								,.F.	)
				cXml +=		xTafTag("vrLiq"	   	,T6P->T6P_VLRLIQ	,PesqPict("T6P","T6P_VLRLIQ")	,.F.,,.T.)
					
				If T6Q->( MsSeek( xFilial( "T6Q" ) + T6P->(  T6P_ID + T6P_VERSAO + DTOS(T6P_DTPGTO) + T6P_TPPGTO + T6P_PERREF + T6P_IDEDMD + T6P_INDPGT) ) )
					While T6Q->(!Eof()) .And. T6Q->( T6Q_FILIAL + T6Q_ID + T6Q_VERSAO + DTOS(T6Q_DTPGTO) + T6Q_TPPGTO + T6Q_PERREF + T6Q_IDEDMD + T6Q_INDPGT) == T6P->(T6P_FILIAL + T6P_ID + T6P_VERSAO + DTOS(T6P_DTPGTO) + T6P_TPPGTO + T6P_PERREF + T6P_IDEDMD + T6P_INDPGT )
					
						cXml +=	"<retPgtoTot>"
						cXml +=		xTafTag( "codRubr"		, Posicione("C8R",5,xFilial("C8R") + T6Q->T6Q_IDRUBR + "1","C8R_CODRUB"),,.F.)
						cXml +=		xTafTag( "ideTabRubr"	, Posicione("C8R",5,xFilial("C8R") + T6Q->T6Q_IDRUBR + "1","C8R_IDTBRU"),,.T.)
						cXml +=		xTafTag( "qtdRubr"  	, T6Q->T6Q_QTDRUB	,PesqPict("T6Q","T6Q_QTDRUB")	,.T.)
						cXml +=		xTafTag( "fatorRubr"	, T6Q->T6Q_FATRUB	,PesqPict("T6Q","T6Q_FATRUB")	,.T.)
						cXml +=		xTafTag( "vrUnit"   	, T6Q->T6Q_VLRUNI	,PesqPict("T6Q","T6Q_VLRUNI")	,.T.)
						cXml +=		xTafTag( "vrRubr"   	, T6Q->T6Q_VLRRUB	,PesqPict("T6Q","T6Q_VLRRUB")	,.F.)
						cXml +=	"</retPgtoTot>"
							
						T6Q->(DBSkip())
					EndDo
							
				EndIf
							
				If T6R->( MsSeek( xFilial( "T6R" ) + T6P->( T6P_ID + T6P_VERSAO + DTOS(T6P_DTPGTO) + T6P_TPPGTO + T6P_PERREF + T6P_IDEDMD + T6P_INDPGT) ) )
					While T6R->(!Eof()) .And. T6R->( T6R_FILIAL + T6R_ID + T6R_VERSAO + DTOS(T6R_DTPGTO) + T6R_TPPGTO + T6R_PERREF + T6R_IDEDMD + T6R_INDPGT) == T6P->( T6P_FILIAL + T6P_ID + T6P_VERSAO + DTOS(T6P_DTPGTO) + T6P_TPPGTO + T6P_PERREF + T6P_IDEDMD + T6P_INDPGT)
									
						cXml +=	"<infoPgtoParc>"
						cXml +=		xTafTag( "codRubr"		,Posicione("C8R",5,xFilial("C8R") + T6R->T6R_IDRUBR + "1","C8R_CODRUB"),,.F.)
						cXml +=		xTafTag( "ideTabRubr"	,Posicione("C8R",5,xFilial("C8R") + T6R->T6R_IDRUBR + "1","C8R_IDTBRU"),,.T.)
						cXml +=		xTafTag( "qtdRubr"		,T6R->T6R_QTDRUB	,PesqPict("T6R","T6R_QTDRUB")	,.T.)
						cXml +=		xTafTag( "fatorRubr"	,T6R->T6R_FATRUB	,PesqPict("T6R","T6R_FATRUB")	,.T.)
						cXml +=		xTafTag( "vrUnit"		,T6R->T6R_VLRUNI	,PesqPict("T6R","T6R_VLRUNI")	,.T.)
						cXml +=		xTafTag( "vrRubr"		,T6R->T6R_VLRRUB	,PesqPict("T6R","T6R_VLRRUB")	,.F.)
						cXml +=	"</infoPgtoParc>"
					
						T6R->(DBSkip())
					EndDo
							
				EndIf
						
				cXml +=	"</detPgtoBenPr>"
				T6P->(DBSkip())
				
			EndDo
		EndIf
			
		If T5U->( MsSeek( xFilial( "T5U" ) + T3Q->T3Q_ID + T3Q->T3Q_VERSAO + DTOS(T3Q->T3Q_DTPGTO) + T3Q->T3Q_TPPGTO ) )
			While T5U->(!Eof()) .And. T5U->(T5U_FILIAL + T5U_ID + T5U_VERSAO + DTOS(T5U_DTPGTO) + T5U_TPPGTO ) == T3Q->(T3Q_FILIAL + T3Q_ID + T3Q_VERSAO + DTOS(T3Q_DTPGTO) + T3Q_TPPGTO)
						
				cXml +=	"<detPgtoFer>"
				cXml +=		xTafTag( "codCateg" , Posicione("C87",1,xFilial("C87") + T5U->T5U_IDCATE,"C87_CODIGO" ),,.F.)
				if TafLayESoc("02_04_02")
					cXml +=	xTafTag("matricula",POSICIONE("C9V",1, xFilial("C9V")+T3P->T3P_BENEFI,"C9V_MATRIC"))
				endif
				cXml +=		xTafTag( "dtIniGoz" , T5U->T5U_DTINIG,	,							,.F.)
				cXml +=		xTafTag( "qtDias"   , T5U->T5U_QTDIAS,	,							,.F.)
				cXml +=		xTafTag( "vrLiq"	, T5U->T5U_VLRLIQ,	PesqPict("T5U","T5U_VLRLIQ"),.F.,,.T.)
						
				If T5Y->( MsSeek( xFilial( "T5Y" ) + T5U->(T5U_ID+T5U_VERSAO+DTOS(T5U_DTPGTO)+T5U_TPPGTO+T5U_IDCATE+DTOS(T5U_DTINIG)) ) )
					While T5Y->(!Eof()) .And. T5Y->(T5Y_FILIAL + T5Y_ID + T5Y_VERSAO + DTOS(T5Y_DTPGTO) + T5Y_TPPGTO + T5Y_IDCATE + DTOS(T5Y_DTINIG) ) == T5U->(T5U_FILIAL + T5U_ID + T5U_VERSAO + DTOS(T5U_DTPGTO) + T5U_TPPGTO + T5U_IDCATE + DTOS(T5U_DTINIG))
								
						cXml +=	"<detRubrFer>"
						cXml +=		xTafTag( "codRubr"		,Posicione("C8R",5,xFilial("C8R") + T5Y->T5Y_IDRUBR + "1","C8R_CODRUB"),,.F.)
						cXml +=		xTafTag( "ideTabRubr"	,Posicione("C8R",5,xFilial("C8R") + T5Y->T5Y_IDRUBR + "1","C8R_IDTBRU"),,.T.)
						cXml +=		xTafTag( "qtdRubr"		,T5Y->T5Y_QTDRUB	,PesqPict("T5Y","T5Y_QTDRUB")	,.T.)
						cXml +=		xTafTag( "fatorRubr"	,T5Y->T5Y_FATRUB	,PesqPict("T5Y","T5Y_FATRUB")	,.T.)
						cXml +=		xTafTag( "vrUnit"		,T5Y->T5Y_VLRUNI	,PesqPict("T5Y","T5Y_VLRUNI")	,.T.)
						cXml +=		xTafTag( "vrRubr"		,T5Y->T5Y_VLRRUB	,PesqPict("T5Y","T5Y_VLRRUB")	,.F.)
								
						If T5Z->( MsSeek( xFilial( "T5Z" ) + T5Y->(T5Y_ID+T5Y_VERSAO+DTOS(T5Y_DTPGTO)+T5Y_TPPGTO+T5Y_IDCATE+DTOS(T5Y_DTINIG)+T5Y_IDRUBR) ) )
							While T5Z->(!Eof()) .And. T5Z->( T5Z_FILIAL + T5Z_ID + T5Z_VERSAO + DTOS(T5Z_DTPGTO) + T5Z_TPPGTO + T5Z_IDCATE + DTOS(T5Z_DTINIG) + T5Z_IDRUBR )  == T5Y->(T5Y_FILIAL + T5Y_ID + T5Y_VERSAO + DTOS(T5Y_DTPGTO) + T5Y_TPPGTO + T5Y_IDCATE + DTOS(T5Y_DTINIG) + T5Y_IDRUBR)
									
								cXml +=	"<penAlim>"
								cXml +=		xTafTag("cpfBenef"		,T5Z->T5Z_CPFBEN				,,.F.)
								cXml +=		xTafTag("dtNasctoBenef"	,T5Z->T5Z_DTNSBE				,,.T.)
								cXml +=		xTafTag("nmBenefic"		,FwCutOff(T5Z->T5Z_NMBEN, .T.)	,,.F.)
								cXml +=		xTafTag("vlrPensao"		,T5Z->T5Z_VLRPEN				,PesqPict("T5Z","T5Z_VLRPEN"),.F.)
								cXml +=	"</penAlim>"
								T5Z->(DBSkip())
									
							EndDo
						EndIF
								
						cXml += 	"</detRubrFer>"
						T5Y->(DBSkip())
					EndDo
							
				Else
						//Seek retorna .f. -> grupo de tags obrigatorio
					xTafTagGroup("detRubrFer"	,{ {"codRubr"		,	''	, , .F. } ;
						,  {"ideTabRubr"	,	''	, , .T. } ;
						,  {"qtdRubr"		,	''	, , .T. } ;
						,  {"fatorRubr"		,	''	, , .T. } ;
						,  {"vrUnit"		,	''	, , .T. } ;
						,  {"vrRubr"		,	''	, , .T. } } ;
						,  @cXml , , .T.)
				EndIf
					
				cXml +=	"</detPgtoFer>"
				T5U->(DBSkip())
			EndDo

		EndIf
			
		If T5V->( MsSeek( xFilial( "T5U" ) + T3Q->T3Q_ID + T3Q->T3Q_VERSAO + DTOS(T3Q->T3Q_DTPGTO) + T3Q->T3Q_TPPGTO ) )
			While T5V->(!Eof()) .And. T5V->( T5V_FILIAL + T5V_ID + T5V_VERSAO + DTOS(T5V_DTPGTO) + T5V_TPPGTO ) == T3Q->(T3Q_FILIAL + T3Q_ID + T3Q_VERSAO + DTOS(T3Q_DTPGTO) + T3Q_TPPGTO)
						
				if T3Q->T3Q_TPPGTO == "9"
					cXml +=	"<detPgtoAnt>"
					cXml +=		xTafTag( "codCateg" ,Posicione("C87",1,xFilial("C87") + T5V->T5V_IDCATE,"C87_CODIGO" )	,,.F.,,"T5Z_VLRPEN")
												
								
					If T5X->( MsSeek( xFilial( "T5X" ) +  T5V->( T5V_ID+T5V_VERSAO+DTOS(T5V_DTPGTO)+T5V_TPPGTO + T5V_IDCATE ) ) )
						While T5X->(!Eof()) .And. T5X->( T5X_FILIAL + T5X_ID + T5X_VERSAO + DTOS(T5X_DTPGTO) + T5X_TPPGTO + T5X_IDCATE) == T5V->(T5V_FILIAL + T5V_ID + T5V_VERSAO + DTOS(T5V_DTPGTO) + T5V_TPPGTO + T5V_IDCATE)
											
							cXml +=	"<infoPgtoAnt>"
							cXml +=		xTafTag( "tpBcIRRF"	,Posicione("C8U",1,xFilial("C8U") + T5X->T5X_IDTPIR,"C8U_CODIGO")	,,.F.,,"T5X_IDTPIR")
							cXml +=		xTafTag( "vrBcIRRF"	,T5X->T5X_VLRBCI													,PesqPict("T5X","T5X_VLRBCI"),.F.,,"T5X_VLRBCI")
							cXml +=	"</infoPgtoAnt>"
									
							T5X->(DBSkip())
						EndDo
					Else
						
							//Seek retorna .f. -> grupo de tags obrigatorio
						xTafTagGroup("infoPgtoAnt"	,{ {"tpBcIRRF"		,	''	, , .F. } ;
							,  {"vrBcIRRF"		,	''	, , .F. } } ;
							,  @cXml , , .T. )
							
					EndIf
					cXml +=	"</detPgtoAnt>"
				Endif

				T5V->(DBSkip())
			EndDo

		EndIf
			
		//Utilizacao da funcao xTafTagGroup - Encadeamento de grupos de tags (eh funcional quando nao existe um laço na geração dos grupos de tags filhos )
		xTafTagGroup("idePais"	,{ {"codPais"		,	Posicione("C08",3,xFilial("C08") + T3Q->T3Q_IDPAIS,"C08_PAISSX")	, , .F. } ;
			,  {"indNIF"		,	T3Q->T3Q_INDNIF	, , .F. } ;
			,  {"nifBenef"		,	T3Q->T3Q_NIFBEN	, , .T. } } ;
			,  @cXmlIdePais )
			
		//Seek retorna .f. -> grupo de tags obrigatorio
		xTafTagGroup("endExt"	,{ {"dscLograd"		,	FwCutOff(T3Q->T3Q_DLOUGR, .T.)	, , .F. } ;
			,  {"nrLograd"		,	T3Q->T3Q_NUMLOG					, , .T. } ;
			,  {"complem"		,	FwCutOff(T3Q->T3Q_COMPLE, .T.)	, , .T. } ;
			,  {"bairro"		,	FwCutOff(T3Q->T3Q_BAIRRO, .T.)	, , .T. } ;
			,  {"nmCid"			,	FwCutOff(T3Q->T3Q_CIDADE, .T.)	, , .F. } ;
			,  {"codPostal"		,	T3Q->T3Q_CEP					, , .T. } } ;
			,  @cXmlEndExt)
			
		xTafTagGroup( "idePgtoExt" , , @cXml , { { "idePais" , cXmlIdePais , 1 } , { "endExt" , cXmlEndExt , 1 } } ,,.T.)
			
		cXml +=	"</infoPgto>"
		
		T3Q->(DBSkip())
	EndDo

Else
	//Seek retorna .f. -> grupo de tags obrigatorio
	xTafTagGroup("infoPgto"	,{ {"dtPgto"		,	''	, , .F. } ;
		,  {"tpPgto"			,	''	, , .F. } ;
		,  {"indResBr"		,	''	, , .F. } } ;
		,  @cXml , , .T. )

EndIf

cXml +=	"</ideBenef>"

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Estrutura do cabecalho³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cXml := xTafCabXml(cXml,"T3P",cLayout,cReg, aMensal)
	
T3Q->(DbCloseArea())
T3R->(DbCloseArea())
LE2->(DbCloseArea())
LE3->(DbCloseArea())
LE4->(DbCloseArea())
T6P->(DbCloseArea())
T6Q->(DbCloseArea())
T6R->(DbCloseArea())
T5U->(DbCloseArea())
T5Z->(DbCloseArea())
T5Y->(DbCloseArea())
T5V->(DbCloseArea())
T5X->(DbCloseArea())
	
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Executa gravacao do registro³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf
	
Return(cXml)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} TAF407Vld

@author Vitor Siqueira 
@since 29/12/2015
@version 1.0
/*/                                                                                                                                          
//------------------------------------------------------------------------------------
Function TAF407Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro	:= {}	
Local aDadosUtil	:= {}
Local aAreaT3Q	:= Nil

Local cStatus		:= ""
Local cIdNtJur   	:= ""
Local cNatJur	  	:= ""
Local cBenefic		:= T3P->T3P_BENEFI
Local cTpPgto		:= ""

Local lOrgPub	 	:= ""    

Local cC8uCod		:= ""
Local cT3RPer		:= ""
Local cT3PPer		:= ""
Local dDatAPU		:= Date()
Local nTotRub		:= 0
Local lValida		:= T3P->T3P_STATUS $ ( " |1" )

Default lJob := .F.

//verificar se Orgão Público
cIdNtJur := Posicione("C1E",3,xFilial("C1E")+SM0->M0_CODFIL+"1","C1E_NATJUR")  
cNatJur  := Posicione("C8P",1,xFilial("C8P")+cIdNtJur,"C8P_CODIGO")          
lOrgPub	 := cNatJur $ "1015|1040|1074|1163"


//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T3P->( Recno() )

If !lValida
	aAdd( aLogErro, { "T3P_ID", "000305", "T3P", nRecno } ) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else
	
	//********************************************************
	//		Regras Genéricas
	//	REGRA_EXISTE_INFO_EMPREGADOR
	//	REGRA_PAGTO_IND_RETIFICACAO  - Não Desenvolvida
	//	REGRA_PAGTO_PERMITE_EXCLUSAO - Não Desenvolvida
	//	REGRA_VALIDA_DT_PGTO
	//	REGRA_VALIDA_PER_APUR_PGTO
	//********************************************************
	
	//	REGRA_EXISTE_INFO_EMPREGADOR
	If Empty(Substr(T3P->T3P_PERAPU,5,6))
		dDatAPU:= StoD(Substr(T3P->T3P_PERAPU,1,4)+ "01" + "01" )
	Else
		dDatAPU:= StoD(Substr(T3P->T3P_PERAPU,1,4)+ Substr(T3P->T3P_PERAPU,5,6) + "01" )			
	Endif
	
    aAdd(aDadosUtil, {dDatAPU, , T3P->T3P_FILIAL}) 	
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "T3P" ) 
	
	
	//REGRA_VALIDA_PER_APUR_PGTO
	cT3PPer := "01/" + Substr(T3P->T3P_PERAPU,5) + "/" + Substr(T3P->T3P_PERAPU,1,4)
	If CtoD( cT3PPer ) > dDatabase 
		aAdd(aLogErro,{"T3P_PERAPU","000951","T3P", nRecno }) //STR0951 - "O evento de pagamento somente pode ser enviado se o mês/ano do período de apuração {perApur} for igual ou inferior ao mês/ano corrente" 
	EndIf
	//Depois de usar a data formato ela novamente para ser utilizada em outra validação
	cT3PPer := Substr(T3P->T3P_PERAPU,5) + "/" + Substr(T3P->T3P_PERAPU,1,4)
	 	       	     
	//***********************************************
	//			Validação dos Campos
	//***********************************************
	
	//**********************************
	// -> eSocial/evtPgtos
	//**********************************
	//indApuracao
	If Empty(T3P->T3P_INDAPU)
		aAdd(aLogErro,{"T3P_INDAPU","000010","T3P", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	ElseIf !( T3P->T3P_INDAPU $ ("1") )
		aAdd(aLogErro,{"T3P_INDAPU","000006","T3P", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
	EndIf
	
	//perApur
	If Empty(T3P->T3P_PERAPU)	
		aAdd(aLogErro,{"T3P_PERAPU","000010","T3P", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio" 
	Else
		If T3P->T3P_INDAPU == "1"
			If SubStr(T3P->T3P_PERAPU,5,2) < "01" .Or. SubStr(T3P->T3P_PERAPU,5,2) > "12" .Or. Len(AllTrim(T3P->T3P_PERAPU)) <> 6 //Formato MMAAAA
				aAdd(aLogErro,{"T3P_PERAPU","000805","T3P", nRecno }) //STR0805 - "Deve ser um mês/ano válido e estar no formato AAAA-MM (Ano-Mês)."
			EndIf
		EndIf
	EndIf
	
	//**********************************
	// -> eSocial/evtPgtos/ideBenef
	//**********************************
	//cpfBenef
	If Empty(T3P->T3P_BENEFI)
		aAdd( aLogErro, { "T3P_BENEFI", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	
	//****************************************
	// -> eSocial/evtPgtos/ideBenef/infoPgto
	//****************************************	
	T3Q->( DbSetOrder( 1 ) )
	If T3Q->( MsSeek( xFilial( "T3Q" ) + T3P->T3P_ID + T3P->T3P_VERSAO) ) 
		While T3Q->(!Eof()) .And. T3Q->T3Q_ID+T3Q->T3Q_VERSAO == T3P->T3P_ID+T3P->T3P_VERSAO
		
			//dtPgto
			If Empty(T3Q->T3Q_DTPGTO)
				aAdd( aLogErro, { "T3Q_DTPGTO", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If T3Q->T3Q_DTPGTO > dDataBase
					aAdd( aLogErro, { "T3Q_DTPGTO", "000943", "T3P", nRecno } ) ////STR0943 - A Data de Pagamento deve ser igual ou anterior à data atual
				Else 
					If Substr(Dtoc(T3Q->T3Q_DTPGTO),4) <> cT3PPer
						aAdd( aLogErro, { "T3Q_DTPGTO", "000944", "T3P", nRecno } ) ////STR0944 - A Data de Pagamento deve estar compreendida dentro do período de apuração.
					EndIf
				EndIf				
			EndIf
			
			//indResBr
			If Empty(T3Q->T3Q_INDRES)
				aAdd( aLogErro, { "T3Q_INDRES", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If !T3Q->T3Q_INDRES $ ('1|2|')
					aAdd( aLogErro, { "T3Q_INDRES", "000006", "T3P", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				Endif	
			EndIf
			
			//tpPgto	
			If Empty(T3Q->T3Q_TPPGTO)
				aAdd( aLogErro, { "T3Q_TPPGTO", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				If !T3Q->T3Q_TPPGTO $ ('1|2|3|5|6|7|9|') //
					aAdd( aLogErro, { "T3Q_TPPGTO", "000006", "T3P", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
				Endif
				
				
				//REGRA_VALIDA_DT_PGTO - PART 1			
				If Alltrim(T3Q->T3Q_TPPGTO) == "2" //S2299
					CMD->( DbSetOrder( 4 ) )
					If CMD->( MsSeek( xFilial( "CMD" ) + T3P->T3P_BENEFI + "1"))
						If T3Q->T3Q_DTPGTO < CMD->CMD_DTDESL
							aAdd( aLogErro, { "T3Q_DTPGTO", "000950", "T3P", nRecno } ) //STR0950 - Se {tpPgto} = [1,5] a data de pagamento não pode ser anterior a {perRef} informado no grupo {detPgtoFl}. Se {tpPgto} = [2] a data de pagamento não pode ser anterior ao mês da data informada em {dtDeslig} informada no evento S-2299; Se {tpPgto} = [3] a data de pagamento não pode ser anterior ao mês da data informada em {dtTerm} informada no evento S-2399.
						EndIf
					EndIf
			
				ElseIf Alltrim(T3Q->T3Q_TPPGTO) == "3" //S2399
					T92->( DbSetOrder( 3 ) ) // T92_FILIAL, T92_TRABAL, T92_ATIVO, R_E_C_N_O_, D_E_L_E_T_
					If T92->( MsSeek( xFilial( "T92" ) + T3P->T3P_BENEFI + "1"))
						If T3Q->T3Q_DTPGTO < T92->T92_DTERAV 
							aAdd( aLogErro, { "T3Q_DTPGTO", "000950", "T3P", nRecno } ) //STR0950 - Se {tpPgto} = [1,5] a data de pagamento não pode ser anterior a {perRef} informado no grupo {detPgtoFl}. Se {tpPgto} = [2] a data de pagamento não pode ser anterior ao mês da data informada em {dtDeslig} informada no evento S-2299; Se {tpPgto} = [3] a data de pagamento não pode ser anterior ao mês da data informada em {dtTerm} informada no evento S-2399.
						EndIf
					EndIf
				EndIf	
			
			EndIf
			
			
			//***********************************************************
			// -> eSocial/evtPgtos/ideBenef/infoPgto/idePgtoExt/idePais
			//***********************************************************
			//codPais
			//If Empty(T3Q->T3Q_IDPAIS)  //Campo não obrigatório 
			//	aAdd( aLogErro, { "T3Q_IDPAIS", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			//Else
				xValRegTab( "C08", T3Q->T3Q_IDPAIS, 3, , @aLogErro, /*Data validacao periodo*/, { "T3Q", "T3Q_IDPAIS", nRecno } )
			//indNIF
			If Empty(T3Q->T3Q_INDNIF) .AND. !Empty(T3Q->T3Q_IDPAIS) //Campo não obrigatório caso T3Q_IDPAIS nulo 
				aAdd( aLogErro, { "T3Q_INDNIF", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				//Só valida o NIF para estrangeiro
				If AllTrim(T3Q->T3Q_INDRES) == '2'
					If !T3Q->T3Q_INDNIF $ ('1|2|3|')
						aAdd( aLogErro, { "T3Q_INDNIF", "000006", "T3P", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
					
					ElseIf T3Q->T3Q_INDNIF == "1"
						//nifBenef
						If Empty(T3Q->T3Q_NIFBEN)
							aAdd( aLogErro, { "T3Q_NIFBEN", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
						EndIf
					EndIf
				EndIf
			EndIf

			
			//**********************************************************
			// -> eSocial/evtPgtos/ideBenef/infoPgto/idePgtoExt/endExt
			//**********************************************************
			//dscLograd
			If Empty(T3Q->T3Q_DLOUGR) .AND. !Empty(T3Q->T3Q_IDPAIS)  //Campo não obrigatório caso T3Q_IDPAIS nulo 
				aAdd( aLogErro, { "T3Q_DLOUGR", "000632", "T3P", nRecno } ) //Se não houver número a ser informado, preencher com "S/N"
			EndIf
			//nrLograd	 -> Sem Validação
			//complem	 -> Sem Validação	
			//bairro 	 -> Sem Validação
			//nmCid
			If Empty(T3Q->T3Q_CIDADE) .AND. !Empty(T3Q->T3Q_IDPAIS) //Campo não obrigatório caso T3Q_IDPAIS nulo 
				aAdd( aLogErro, { "T3Q_CIDADE", "000632", "T3P", nRecno } ) //Se não houver número a ser informado, preencher com "S/N"
			EndIf 


			//*************************************************
			// -> eSocial/evtPgtos/ideBenef/infoPgto/detPgtoFl
			//*************************************************
			T3R->( DbSetOrder( 1 ) ) //T3R_FILIAL+T3R_ID+T3R_VERSAO+DTOS(T3R_DTPGTO)+T3R_TPPGTO+T3R_PERREF+T3R_IDEDMD+T3R_INDPGT	
			If T3R->( MsSeek( xFilial( "T3R" )+T3Q->T3Q_ID+T3Q->T3Q_VERSAO+DTOS(T3Q->T3Q_DTPGTO)+T3Q->T3Q_TPPGTO) ) 
				While T3R->(!Eof()) .And. T3R->T3R_ID + T3R->T3R_VERSAO + DTOS(T3R->T3R_DTPGTO) + T3R->T3R_TPPGTO == T3Q->T3Q_ID + T3Q->T3Q_VERSAO + DTOS(T3Q->T3Q_DTPGTO) + T3Q->T3Q_TPPGTO
								
				
					//perRef
					If !Empty(T3R->T3R_PERREF) 					
						If Len(Alltrim(T3R->T3R_PERREF)) <> 6 .Or. (Val(Substr(T3R->T3R_PERREF,5)) < 0  .or. Val(Substr(T3R->T3R_PERREF,5)) > 12)
								aAdd( aLogErro, { "T3R_PERREF", "000805", "T3P", nRecno } ) //"Deve ser um mês/ano válido e estar no formato AAAA-MM (Ano-Mês)."
							Else
							//REGRA_VALIDA_DT_PGTO - PART 2		
							If Alltrim(T3Q->T3Q_TPPGTO) $ '1|5'	
						
								cT3RPer := Substr(T3R->T3R_PERREF,5) + "/" + Substr(T3R->T3R_PERREF,1,4)
												
								If !( Substr(DTOC(T3Q->T3Q_DTPGTO),4) == cT3RPer )
									aAdd( aLogErro, { "T3Q_DTPGTO", "000950", "T3P", nRecno } ) //"Se {tpPgto} = [1,5] a data de pagamento não pode ser anterior a {perRef} informado no grupo {detPgtoFl}. Se {tpPgto} = [2] a data de pagamento não pode ser anterior ao mês da data informada em {dtDeslig} informada no evento S-2299; Se {tpPgto} = [3] a data de pagamento não pode ser anterior ao mês da data informada em {dtTerm} informada no evento S-2399."
								EndIf

							EndIf	
						EndIf
					EndIf

					If !(T3Q->T3Q_TPPGTO $ "1|5") .AND. !Empty(T3R->T3R_PERREF)				
						aAdd( aLogErro, { "T3R_PERREF", "000952", "T3P", nRecno } ) //STR0952 - A Informação é obrigatória se {tpPgto} = [1,5].Caso contrário não deve haver informação no campo.
					ElseIf T3Q->T3Q_TPPGTO $ "1|5" .AND. Empty(T3R->T3R_PERREF)
						aAdd( aLogErro, { "T3R_PERREF", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					EndIf			

					//ideDmDev				
					If Empty(T3R->T3R_IDEDMD)
						aAdd( aLogErro, { "T3R_IDEDMD", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					EndIf
				
					//indPgtoTt
					If Empty(T3R->T3R_INDPGT)
						aAdd( aLogErro, { "T3R_INDPGT", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					Else
						If !T3R->T3R_INDPGT $ ('S|N|') //
							aAdd( aLogErro, { "T3R_INDPGT", "000006", "T3P", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
						Endif
					EndIf
						
					// vrLiq 
					If T3R->T3R_VLRLIQ < 0   
					  	aAdd( aLogErro, { "T3R_VLRLIQ", "000010", "T3R", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio				  	
					EndIf
					
					//nrRecArq
					If !(T3Q->T3Q_TPPGTO $ "2|3") .AND. !Empty(T3R->T3R_NRARQ)				
						aAdd( aLogErro, { "T3R_NRARQ", "000953", "T3P", nRecno } ) //STR0953 - A Informação É obrigatória se {tpPgto} = [2,3].Caso contrário não deve haver informação nesse campo.
					ElseIf T3Q->T3Q_TPPGTO $ "2|3" .AND. Empty(T3R->T3R_NRARQ)
						aAdd( aLogErro, { "T3R_NRARQ", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					EndIf
					
					
					LE2->( DbSetOrder( 1 ) )//LE2_FILIAL+LE2_ID+LE2_VERSAO+DTOS(LE2_DTPGTO)+LE2_TPPGTO+LE2_PERREF+LE2_IDEDMD+LE2_INDPGT+LE2_IDRUBR				
					If LE2->(MsSeek( xFilial( "LE2" )+T3R->(T3R_ID+T3R_VERSAO+DTOS(T3R_DTPGTO)+T3R_TPPGTO+T3R_PERREF+T3R_IDEDMD+T3R_INDPGT))) 
						While LE2->(!Eof()) .AND.  LE2->(LE2_ID+LE2_VERSAO+DTOS(LE2_DTPGTO)+LE2_TPPGTO+LE2_PERREF+LE2_IDEDMD+LE2_INDPGT) == T3R->(T3R_ID+T3R_VERSAO+DTOS(T3R_DTPGTO)+T3R_TPPGTO+T3R_PERREF+T3R_IDEDMD+T3R_INDPGT)
					 		
					 		//codRubr
					 		If Empty(LE2->LE2_IDRUBR)
					 			aAdd( aLogErro, { "LE2_IDRUBR", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					 		Else
					 			C8R->( DbSetOrder( 5 ) )
					 			If !(C8R->(MsSeek( xFilial( "LE2" )+LE2->LE2_IDRUBR+"1")))
					 				aAdd( aLogErro, { "LE2_IDRUBR", "000882", "T3P", nRecno } )//O código informado deve existir na tabela S-1010 - Tabela de Rubricas.
					 			Else
					 				cC8uCod := POSICIONE("C8U",1,xFilial("C8U")+C8R->C8R_CINTIR,"C8U_CODIGO")
					 				If !cC8uCod $ ("31|32|33|34|35|51|52|53|54|55|81|82|83|")//retirado 56|57|58
					 					aAdd( aLogErro, { "LE2_IDRUBR", "000888", "T3P", nRecno } )//Só pode ser utilizada rubrica cujo {codIncIRRF} em S-1010 seja igual a [31, 32, 33, 34, 35, 51, 52, 53, 54, 55, 56, 57, 58, 81, 82, 83].
					 				EndIF
					 			EndIf
					 			
					 			//ideTabRubr -> Validação já realizada pelo S-1010 Tabela de rúbricas
					 			
					 		EndIf
					 		
					 		
					 		//vrRubr
					 		If !Empty(LE2->LE2_VLRRUB)
					 			If LE2->LE2_VLRRUB <= 0 
					 				aAdd( aLogErro, { "LE2_VLRRUB", "000665", "T3P", nRecno } ) //"O valor da rúbrica deve ser maior que 0(Zero)"	
					 			EndIf
					 		Else
					 			aAdd( aLogErro, { "LE2_VLRRUB", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					 		EndIf
					 		
					 		
							LE3->( DbSetOrder( 1 ) ) //LE3_FILIAL+LE3_ID+LE3_VERSAO+DTOS(LE3_DTPGTO)+LE3_TPPGTO+LE3_PERREF+LE3_IDEDMD+LE3_INDPGT+LE3_IDRUBR+LE3_CPFBEN
							If LE3->(MsSeek( xFilial( "LE3" )+LE2->(LE2_ID+LE2_VERSAO+DTOS(LE2_DTPGTO)+LE2_TPPGTO+LE2_PERREF+LE2_IDEDMD+LE2_INDPGT+LE2_IDRUBR))) 
								While LE3->(!Eof()) .And. LE3->(LE3_ID+LE3_VERSAO+DTOS(LE3_DTPGTO)+LE3_TPPGTO+LE3_PERREF+LE3_IDEDMD+LE3_INDPGT+LE3_IDRUBR) == LE2->(LE2_ID+LE2_VERSAO+DTOS(LE2_DTPGTO)+LE2_TPPGTO+LE2_PERREF+LE2_IDEDMD+LE2_INDPGT+LE2_IDRUBR)
					 		
					 				//cpfBenef
						 			If !CGC(LE3->LE3_CPFBEN)
										aAdd(aLogErro,{"LE3_CPFBEN","000667","T3P", nRecno }) //"CPF do beneficiário Inválido."	
									EndIf
									
									//dtNasctoBenef
									If !Empty(LE3->LE3_DTNSBE)
							 			If LE3->LE3_DTNSBE <= Ctod("01/01/1900") .OR. LE3->LE3_DTNSBE >= dDataBase
											aAdd(aLogErro,{"LE3_DTNSBE","000643","T3P",nRecno}) //"A data informada deve ser maior que 01/01/1900 e anterior à data atual"  
										EndIf	
							 		EndIf
							 		
							 		//nmBenefic
									If Empty(LE3->LE3_NMBEN)
										aAdd( aLogErro, { "LE3_NMBEN", "000391", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
						 			EndIf
						 			
						 		LE3->( dbSkip() )
								EndDo
							EndIf
						
						LE2->( dbSkip() )
						EndDo
					EndIf
					
					LE4->( DbSetOrder( 1 ) )//LE4_FILIAL+LE4_ID+LE4_VERSAO+DTOS(LE4_DTPGTO)+LE4_TPPGTO+LE4_PERREF+LE4_IDEDMD+LE4_INDPGT+LE4_IDRUBR
					If LE4->(MsSeek( xFilial( "LE4" )+T3R->(T3R_ID+T3R_VERSAO+DTOS(T3R_DTPGTO)+T3R_TPPGTO+T3R_PERREF+T3R_IDEDMD+T3R_INDPGT))) 
						While LE4->(!Eof()) .And.  LE4->(LE4_ID+LE4_VERSAO+DTOS(LE4_DTPGTO)+LE4_TPPGTO+LE4_PERREF+LE4_IDEDMD+LE4_INDPGT) == T3R->(T3R_ID+T3R_VERSAO+DTOS(T3R_DTPGTO)+T3R_TPPGTO+T3R_PERREF+T3R_IDEDMD+T3R_INDPGT)							
							
							//codRubr
							If Empty(LE4->LE4_IDRUBR)
					 			aAdd( aLogErro, { "LE4_IDRUBR", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					 		Else
					 			C8R->( DbSetOrder( 5 ) )
					 			If !(C8R->(MsSeek( xFilial( "LE4" )+LE4->LE4_IDRUBR+"1")))
					 				aAdd( aLogErro, { "LE4_IDRUBR", "000882", "T3P", nRecno } )//O código informado deve existir na tabela S-1010 - Tabela de Rubricas.
					 			Else
					 				cC8uCod := POSICIONE("C8U",1,xFilial("C8U")+C8R->C8R_CINTIR,"C8U_CODIGO") 
					 				If !cC8uCod $ ("31|32|33|34|35|51|52|53|54|55|56|57|58|81|82|83|")
					 					aAdd( aLogErro, { "LE4_IDRUBR", "000888", "T3P", nRecno } )//Só pode ser utilizada rubrica cujo {codIncIRRF} em S-1010 seja igual a [31, 32, 33, 34, 35, 51, 52, 53, 54, 55, 56, 57, 58, 81, 82, 83].
					 				EndIF
					 			EndIf
					 		EndIf
					 		
					 		//ideTabRubr -> Validação já realizada pelo S-1010 Tabela de rúbricas
					 		
					 		//vrRubr
					 		If !Empty(LE4->LE4_VLRRUB)
					 			If LE4->LE4_VLRRUB <= 0 
					 				aAdd( aLogErro, { "LE4_VLRRUB", "000665", "T3P", nRecno } ) //"O valor da rúbrica deve ser maior que 0(Zero)"	
					 			EndIf
					 		Else
					 			aAdd( aLogErro, { "LE4_VLRRUB", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					 		EndIf
					 		
					 	LE4->( dbSkip() )
						EndDo
					EndIf
					
					T3R->( dbSkip() )
				EndDo
			EndIf	
			
								
			//*****************************************************
			// -> eSocial/evtPgtos/ideBenef/infoPgto/detPgtoBenPr
			//*****************************************************
			T6P->( DbSetOrder( 1 ) )
			If T6P->( MsSeek( xFilial( "T6P" )+T3Q->T3Q_ID+T3Q->T3Q_VERSAO+DTOS(T3Q->T3Q_DTPGTO)+T3Q->T3Q_TPPGTO) ) //T6P_FILIAL+T6P_ID+T6P_VERSAO+DTOS(T6P_DTPGTO)+T6P_TPPGTO+T6P_PERREF+T6P_IDEDMD+T6P_INDPGT  				
				While T6P->(!Eof()) .and. T6P->(T6P_ID + T6P_VERSAO + DTOS(T6P_DTPGTO) + T6P_TPPGTO) == T3Q->(T3Q_ID + T3Q_VERSAO + DTOS(T3Q_DTPGTO) + T3Q_TPPGTO)
				
					//perRef
					If Empty(T6P->T6P_PERREF)
						aAdd( aLogErro, { "T6P_PERREF", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
							Else
						If Len(Alltrim(T6P->T6P_PERREF)) <> 6 .Or. (Val(Substr(T6P->T6P_PERREF,5)) < 0  .or. Val(Substr(T6P->T6P_PERREF,5)) > 12)
							aAdd( aLogErro, { "T6P_PERREF", "000805", "T3P", nRecno } ) //"Deve ser um mês/ano válido e estar no formato AAAA-MM (Ano-Mês)."
						EndIf
					EndIf

					// vrLiq 
					If Empty(T6P->T6P_VLRLIQ)   
						aAdd( aLogErro, { "T6P_VLRLIQ", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
									Else
						If T6P->T6P_VLRLIQ < 0 
			 				aAdd( aLogErro, { "T6P_VLRLIQ", "000954", "T3P", nRecno } ) //STR0954 - O valor apresentado nesse campo não deve ser negativo.	
								EndIf
							EndIf
					
					//ideDmDev				
					If Empty(T6P->T6P_IDEDMD)
						aAdd( aLogErro, { "T6P_IDEDMD", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
									Else
						T63->( DbSetOrder( 3 ) )
						If T63->( MsSeek( xFilial( "T63" ) + T6P->T6P_PERREF + T6P->T6P_IDEDMD) )						
							aAdd( aLogErro, { "T6P_IDEDMD", "000829", "T3P", nRecno } ) //O Identificador de Recibo de Pgto deve ser um valor atribuído pela empresa em S-1207.							
								EndIf
							EndIf
				
					//indPgtoTt
					If Empty(T6P->T6P_INDPGT)
						aAdd( aLogErro, { "T6P_INDPGT", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					Else
						If !T6P->T6P_INDPGT $ ('S|N|') //
							aAdd( aLogErro, { "T6P_INDPGT", "000006", "T3P", nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
						Endif
					EndIf
						
					
					T6Q->( DbSetOrder( 1 ) )//T6Q_FILIAL+T6Q_ID+T6Q_VERSAO+DTOS(T6Q_DTPGTO)+T6Q_TPPGTO+T6Q_PERREF+T6Q_IDEDMD+T6Q_INDPGT+T6Q_IDRUBR				
					If T6Q->(MsSeek( xFilial( "T6Q" )+T6P->(T6P_ID+T6P_VERSAO+DTOS(T6P_DTPGTO)+T6P_TPPGTO+T6P_PERREF+T6P_IDEDMD+T6P_INDPGT))) 
						While T6Q->(!Eof()) .AND.  T6Q->(T6Q_ID + T6Q_VERSAO + DTOS(T6Q_DTPGTO) + T6Q_TPPGTO + T6Q_PERREF + T6Q_IDEDMD + T6Q_INDPGT) == T6P->(T6P_ID + T6P_VERSAO + DTOS(T6P_DTPGTO) + T6P_TPPGTO + T6P_PERREF + T6P_IDEDMD + T6P_INDPGT)
					
					 		//codRubr
					 		If Empty(T6Q->T6Q_IDRUBR)
					 			aAdd( aLogErro, { "T6Q_IDRUBR", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					 		Else
					 			C8R->( DbSetOrder( 5 ) )
					 			If !(C8R->(MsSeek( xFilial( "T6Q" )+T6Q->T6Q_IDRUBR+"1")))
					 				aAdd( aLogErro, { "T6Q_IDRUBR", "000882", "T3P", nRecno } )//O código informado deve existir na tabela S-1010 - Tabela de Rubricas.
					 			Else
					 				cC8uCod := POSICIONE("C8U",1,xFilial("C8U")+C8R->C8R_CINTIR,"C8U_CODIGO") 
					 				If !cC8uCod $ ("31|32|33|34|35|51|52|53|54|55|56|57|58|81|82|83|")
					 					aAdd( aLogErro, { "T6Q_IDRUBR", "000888", "T3P", nRecno } )//Só pode ser utilizada rubrica cujo {codIncIRRF} em S-1010 seja igual a [31, 32, 33, 34, 35, 51, 52, 53, 54, 55, 56, 57, 58, 81, 82, 83].
					 				EndIF
					 			EndIf
					 		EndIf
					 		
					 		//ideTabRubr -> Validação já realizada pelo S-1010 Tabela de rúbricas
					 		
					 		//vrRubr
					 		If !Empty(T6Q->T6Q_VLRRUB)
					 			If T6Q->T6Q_VLRRUB <= 0 
					 				aAdd( aLogErro, { "T6Q_VLRRUB", "000665", "T3P", nRecno } ) //"O valor da rúbrica deve ser maior que 0(Zero)"	
					 			EndIf
					 		EndIf
					 		
						T6Q->( dbSkip() )
						EndDo
					EndIf
					
					T6R->( DbSetOrder( 1 ) )//T6R_FILIAL+T6R_ID+T6R_VERSAO+DTOS(T6R_DTPGTO)+T6R_TPPGTO+T6R_PERREF+T6R_IDEDMD+T6R_INDPGT+T6R_IDRUBR
					If T6R->(MsSeek( xFilial( "T6R" )+T6P->(T6P_ID+T6P_VERSAO+DTOS(T6P_DTPGTO)+T6P_TPPGTO+T6P_PERREF+T6P_IDEDMD+T6P_INDPGT))) 
						While T6R->(!Eof()) .And. T6R->(T6R_ID + T6R_VERSAO + DTOS(T6R_DTPGTO) + T6R_TPPGTO + T6R_PERREF + T6R_IDEDMD + T6R_INDPGT) == T6P->(T6P_ID + T6P_VERSAO + DTOS(T6P_DTPGTO) + T6P_TPPGTO + T6P_PERREF + T6P_IDEDMD + T6P_INDPGT)							
							
							//codRubr
							If Empty(T6R->T6R_IDRUBR)
					 			aAdd( aLogErro, { "T6R_IDRUBR", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					 		Else
					 			C8R->( DbSetOrder( 5 ) )
					 			If !(C8R->(MsSeek( xFilial( "T6R" )+T6R->T6R_IDRUBR+"1")))
					 				aAdd( aLogErro, { "T6R_IDRUBR", "000882", "T3P", nRecno } )//O código informado deve existir na tabela S-1010 - Tabela de Rubricas.
					 			Else
					 				cC8uCod := POSICIONE("C8U",1,xFilial("C8U")+C8R->C8R_CINTIR,"C8U_CODIGO") 
					 				If !cC8uCod $ ("31|32|33|34|35|51|52|53|54|55|56|57|58|81|82|83|")
					 					aAdd( aLogErro, { "T6R_IDRUBR", "000888", "T3P", nRecno } )//Só pode ser utilizada rubrica cujo {codIncIRRF} em S-1010 seja igual a [31, 32, 33, 34, 35, 51, 52, 53, 54, 55, 56, 57, 58, 81, 82, 83].
					 				EndIF
					 			EndIf
					 		EndIf
					 		
					 		//ideTabRubr -> Validação já realizada pelo S-1010 Tabela de rúbricas
					 		
					 		//vrRubr
					 		If !Empty(T6R->T6R_VLRRUB)
					 			If T6R->T6R_VLRRUB <= 0 
					 				aAdd( aLogErro, { "T6R_VLRRUB", "000665", "T3P", nRecno } ) //"O valor da rúbrica deve ser maior que 0(Zero)"	
					 			EndIf
					 		Else
					 			aAdd( aLogErro, { "T6R_VLRRUB", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					 		EndIf
					 		
					 	T6R->( dbSkip() )
						EndDo
					EndIf

					T6P->( dbSkip() )
				EndDo
			EndIf	
			
			
			
			//****************************************************
			// -> eSocial/evtPgtos/ideBenef/infoPgto/detPgtoFer
			//****************************************************
			T5U->( DbSetOrder( 1 ) )
			If T5U->( MsSeek( xFilial( "T3R" )+T3Q->T3Q_ID+T3Q->T3Q_VERSAO+DTOS(T3Q->T3Q_DTPGTO)+T3Q->T3Q_TPPGTO) ) //T5U_FILIAL+T5U_ID+T5U_VERSAO+DTOS(T5U_DTPGTO)+T5U_TPPGTO+T5U_IDCATE+DTOS(T5U_DTINIG) 
				While T5U->(!Eof()) .AND. T5U->(T5U_ID + T5U_VERSAO + DTOS(T5U_DTPGTO) + T5U_TPPGTO) == T3Q->(T3Q_ID + T3Q_VERSAO + DTOS(T3Q_DTPGTO) + T3Q_TPPGTO)
							
					//codCateg
					If Empty(T5U->T5U_IDCATE)
						aAdd( aLogErro, { "T5U_IDCATE", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					Else
						xValRegTab( "C87", T5U->T5U_IDCATE, 1, , @aLogErro, /*Data validacao periodo*/, { "T5U", "T5U_CODCATT", nRecno } )
					Endif
				
					//vrLiq 
					If Empty(T5U->T5U_VLRLIQ) 
						aAdd( aLogErro, { "T5U_VLRLIQ", "000010", "T5U", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					ElseIf T5U->T5U_VLRLIQ <= 0   
					  	aAdd( aLogErro, { "T5U_VLRLIQ", "000954", "T3P", nRecno } ) //STR0954 - O valor apresentado nesse campo não deve ser negativo.	
					EndIf
				
					T5Y->( DbSetOrder( 1 ) )//T5Y_FILIAL+T5Y_ID+T5Y_VERSAO+DTOS(T5Y_DTPGTO)+T5Y_TPPGTO+T5Y_IDCATE+DTOS(T5Y_DTINIG)+T5Y_IDRUBR
					If T5Y->(MsSeek( xFilial( "T5Y" )+T5U->(T5U_ID+T5U_VERSAO+DTOS(T5U_DTPGTO)+T5U_TPPGTO+T5U_IDCATE+DTOS(T5U_DTINIG)))) 
						While T5Y->(!Eof()) .AND.  T5Y->(T5Y_ID + T5Y_VERSAO + DTOS(T5Y_DTPGTO) + T5Y_TPPGTO + T5Y_IDCATE + DTOS(T5Y_DTINIG)) == T5U->(T5U_ID + T5U_VERSAO + DTOS(T5U_DTPGTO) + T5U_TPPGTO + T5U_IDCATE + DTOS(T5U_DTINIG))
					 		
					 		//codRubr
					 		If Empty(T5Y->T5Y_IDRUBR)
					 			aAdd( aLogErro, { "T5Y_IDRUBR", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					 		Else
					 			C8R->( DbSetOrder( 5 ) )
					 			If !(C8R->(MsSeek( xFilial( "T5Y" )+T5Y->T5Y_IDRUBR+"1")))
					 				aAdd( aLogErro, { "T5Y_IDRUBR", "000882", "T3P", nRecno } )//O código informado deve existir na tabela S-1010 - Tabela de Rubricas.
					 			Else
					 				cC8uCod := POSICIONE("C8U",1,xFilial("C8U")+C8R->C8R_CINTIR,"C8U_CODIGO") 

									if TafLayESoc("02_04_02")
										If !cC8uCod $ ("00|01|09|13|33|43|46|53|63|75|93|")
											aAdd( aLogErro, { "T5Y_IDRUBR", "001126", "T3P", nRecno } )//"Só pode ser utilizada rubrica cujo {codIncIRRF} em S-1010 seja igual a [00, 01, 09, 13, 33, 43, 46, 53, 63, 75, 93]."
										EndIF
									else
										If !cC8uCod $ ("00|01|13|33|43|46|53|63|75|93|")
											aAdd( aLogErro, { "T5Y_IDRUBR", "000940", "T3P", nRecno } )//Só pode ser utilizada rubrica cujo {codIncIRRF} em S-1010 seja igual a [00, 01, 13, 33, 43, 46, 53, 63, 75, 93].
										EndIF
									endif
					 			EndIf
					 		EndIf
					 		
					 		//vrRubr
					 		If !Empty(T5Y->T5Y_VLRRUB)
					 			If T5Y->T5Y_VLRRUB <= 0 
					 				aAdd( aLogErro, { "T5Y_VLRRUB", "000665", "T3P", nRecno } ) //STR0665 - O valor da rúbrica deve ser maior que 0(Zero)	
					 			EndIf
					 		Else
					 			aAdd( aLogErro, { "T5Y_VLRRUB", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					 		EndIf
					 		
					 		//Somando valor das rúbricas para validação					 		
					 		nTotRub += T5Y->T5Y_VLRRUB

					 		
					 		  				 
							T5Z->( DbSetOrder( 1 ) ) //T5Z_FILIAL+T5Z_ID+T5Z_VERSAO+DTOS(T5Z_DTPGTO)+T5Z_TPPGTO+T5Z_IDCATE+DTOS(T5Z_DTINIG)+T5Z_IDRUBR+T5Z_CPFBEN
							if T5Z->(MsSeek( xFilial( "T5Z" )+T5Y->(T5Y_ID+T5Y_VERSAO+DTOS(T5Y_DTPGTO)+T5Y_TPPGTO+T5Y_IDCATE+DTOS(T5Y_DTINIG)+T5Y_IDRUBR))) 
								While T5Z->(!Eof()) .And. T5Z->(T5Z_ID+T5Z_VERSAO+DTOS(T5Z_DTPGTO)+T5Z_TPPGTO+T5Z_IDCATE+DTOS(T5Z_DTINIG)+T5Z_IDRUBR) == T5Y->(T5Y_ID+T5Y_VERSAO+DTOS(T5Y_DTPGTO)+T5Y_TPPGTO+T5Y_IDCATE+DTOS(T5Y_DTINIG)+T5Y_IDRUBR)
					 		
					 				//cpfBenef
						 			If !CGC(T5Z->T5Z_CPFBEN)
										aAdd(aLogErro,{"T5Z_CPFBEN","000667","T3P", nRecno }) //"CPF do beneficiário Inválido."	
									EndIf
									
									//dtNasctoBenef
									If !Empty(T5Z->T5Z_DTNSBE)
							 			If T5Z->T5Z_DTNSBE <= Ctod("01/01/1900") .OR. T5Z->T5Z_DTNSBE >= dDataBase
											aAdd(aLogErro,{"T5Z_DTNSBE","000643","T3P",nRecno}) //"A data informada deve ser maior que 01/01/1900 e anterior à data atual"  
										EndIf	
							 		EndIf
							 		
							 		//nmBenefic
									If Empty(T5Z->T5Z_NMBEN)
										aAdd( aLogErro, { "T5Z_NMBEN", "000391", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
						 			EndIf
						 			
						 			//vlrPensao
						 			If Empty(T5Z->T5Z_VLRPEN)
										aAdd( aLogErro, { "T5Z_VLRPEN", "000391", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
						 			EndIf
						 			
						 		T5Z->( dbSkip() )
								EndDo
							EndIf
						
						T5Y->( dbSkip() )
						EndDo
					EndIf
				
					//vrLiq 
					If !(T5U->T5U_VLRLIQ)
						If T5U->T5U_VLRLIQ <> nTotRub
							aAdd( aLogErro, { "T5U_VLRLIQ", "000955", "T3P", nRecno } ) //STR0955 - Este campo deve corresponder ao somatório dos valores de vencimentos e descontos descritos em {detRubrFer}.
						EndIf
					EndIf
				
				T5U->( dbSkip() )
				EndDo
				
			EndIf
			

			//***************************************************
			// -> eSocial/evtPgtos/ideBenef/infoPgto/detPgtoAnt
			//***************************************************
			T5V->( DbSetOrder( 1 ) )
			If T5V->( MsSeek( xFilial( "T3R" )+T3Q->T3Q_ID+T3Q->T3Q_VERSAO+DTOS(T3Q->T3Q_DTPGTO)+T3Q->T3Q_TPPGTO) ) //T5V_FILIAL+T5V_ID+T5V_VERSAO+DTOS(T5V_DTPGTO)+T5V_TPPGTO+T5V_IDCATE
				While T5V->(!Eof()) .AND. T5V->(T5V_ID + T5V_VERSAO + DTOS(T5V_DTPGTO) + T5V_TPPGTO) == T3Q->(T3Q_ID + T3Q_VERSAO + DTOS(T3Q_DTPGTO) + T3Q_TPPGTO)
					
					//codCateg
					If Empty(T5V->T5V_IDCATE)
						aAdd( aLogErro, { "T5V_IDCATE", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					Else
						xValRegTab( "C87", T5V->T5V_IDCATE, 1, , @aLogErro, /*Data validacao periodo*/, { "T5V", "T5V_IDCATE", nRecno } )
					Endif
									
					
					T5X->( DbSetOrder( 1 ) )//T5X_FILIAL+T5X_ID+T5X_VERSAO+DTOS(T5X_DTPGTO)+T5X_TPPGTO+T5X_IDCATE+T5X_IDTPIR 				
					If T5X->(MsSeek( xFilial( "T5X" )+T5V->(T5V_ID+T5V_VERSAO+DTOS(T5V_DTPGTO)+T5V_TPPGTO+T5V_IDCATE))) 
						While T5X->(!Eof()) .AND.  T5X->(T5X_ID + T5X_VERSAO + DTOS(T5X_DTPGTO) + T5X_TPPGTO + T5X_IDCATE) == T5V->(T5V_ID + T5V_VERSAO + DTOS(T5V_DTPGTO) + T5V_TPPGTO + T5V_IDCATE)
					
							//tpBcIRRF
							If Empty(T5X->T5X_IDTPIR)
								aAdd( aLogErro, { "T5X_IDTPIR", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
							Endif
							
							//vrBcIRRF
							If Empty(T5X->T5X_VLRBCI) .or. (T5X->T5X_VLRBCI > 0) 
								aAdd( aLogErro, { "T5X_VLRBCI", "000010", "T3P", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
							Endif
						
							T5X->( dbSkip() )
						EndDo
					EndIf
					
				T5V->( dbSkip() )
				EndDo
			EndIf
			
			
		T3Q->( dbSkip() )
		EndDo
	EndIf
	

	//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&		
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := Iif( Len( aLogErro ) > 0, "1", "0" )

	If RecLock( "T3P", .F. )
		T3P->T3P_STATUS := cStatus
		T3P->( MsUnlock() )
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr( aLogErro )
EndIf

Return(aLogErro)
//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que gera a exclusão do evento (S-3000)

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@author Vitor Siqueira 
@since 29/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc )

Local cVerAnt    	:= ""
Local cProtocolo 	:= ""
Local cVersao    	:= ""
Local cChvRegAnt 	:= ""
Local cEvento	 	:= ""
Local cId		 	:= ""

Local nOperation 	:= oModel:GetOperation()

Local aGrava		:= {}
Local aGravaT3Q	:= {}
Local aGravaT3R	:= {}
Local aGravaLE2	:= {}
Local aGravaLE3	:= {}
Local aGravaLE4	:= {}
Local aGravaT6P	:= {}
Local aGravaT6Q	:= {}
Local aGravaLE3	:= {}
Local aGravaT6R	:= {}
Local aGravaT5U	:= {}
Local aGravaT5Y	:= {}
Local aGravaT5Z	:= {}
Local aGravaT5V	:= {}
Local aGravaT5X	:= {}

Local oModelT3P 	:= Nil
Local oModelT3Q 	:= Nil
Local oModelT3R 	:= Nil
Local oModelLE2	:= Nil
Local oModelLE3 	:= Nil	
Local oModelLE4 	:= Nil
Local oModelT6P 	:= Nil
Local oModelT6Q	:= Nil
Local oModelT5U 	:= Nil
Local oModelT5Y 	:= Nil
Local oModelT5Z	:= Nil
Local oModelT5V 	:= Nil
Local oModelT5X	:= Nil

Local nI			:= 0
Local nT3Q			:= 0
Local nT3R			:= 0
Local nT6P			:= 0
Local nLE2			:= 0
Local nT6Q			:= 0
Local nLE3			:= 0
Local nLE4			:= 0
Local nT6R			:= 0
Local nT5U			:= 0
Local nT5Y			:= 0
Local nT5Z			:= 0
Local nT5V			:= 0
Local nT5X			:= 0

Local nT3RAdd		:= 0
Local nLE2Add		:= 0
Local nLE3Add		:= 0
Local nLE4Add		:= 0
Local nT6PAdd		:= 0
Local nT6QAdd		:= 0
Local nT6RAdd		:= 0
Local nT5UAdd		:= 0
Local nT5XAdd		:= 0
Local nT5YAdd		:= 0
Local nT5ZAdd		:= 0
Local nT5VAdd		:= 0

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	//Posiciona o item
	("T3P")->( DBGoTo( nRecno ) )			
	
	oModelT3P 	:= oModel:GetModel( "MODEL_T3P" )
	oModelT3Q 	:= oModel:GetModel( "MODEL_T3Q" )
	oModelT3R 	:= oModel:GetModel( "MODEL_T3R" )
	oModelLE2	:= oModel:GetModel( "MODEL_LE2" )
	oModelLE3 	:= oModel:GetModel( "MODEL_LE3" )
	oModelLE4 	:= oModel:GetModel( "MODEL_LE4" )
	oModelT6P 	:= oModel:GetModel( "MODEL_T6P" )
	oModelT6Q 	:= oModel:GetModel( "MODEL_T6Q" )
	oModelT6R 	:= oModel:GetModel( "MODEL_T6R" )		
	oModelT5U 	:= oModel:GetModel( "MODEL_T5U" )
	oModelT5Y 	:= oModel:GetModel( "MODEL_T5Y" )
	oModelT5Z 	:= oModel:GetModel( "MODEL_T5Z" )	
	oModelT5V 	:= oModel:GetModel( "MODEL_T5V" )	
	oModelT5X 	:= oModel:GetModel( "MODEL_T5X" )	

	//Guardo as informações do registro corrente para rastro do registro
	cVerAnt   	:= oModelT3P:GetValue( "T3P_VERSAO" )
	cProtocolo	:= oModelT3P:GetValue( "T3P_PROTUL" )
	cEvento	:= oModelT3P:GetValue( "T3P_EVENTO" )
	
	//Armazeno as informações correntes do cadastro( Depois da alteração do Usuário )
	
	/*------------------------------------------
	T3P - Pgto Rendimentos do Trabalho  
	--------------------------------------------*/	  
	For nI := 1 to Len( oModelT3P:aDataModel[ 1 ] )
		Aadd( aGrava, { oModelT3P:aDataModel[ 1, nI, 1 ], oModelT3P:aDataModel[ 1, nI, 2 ] } )
	Next nI
	//------------------
	
	//Posicionando no registro
	DBSelectArea("T3Q")
	DBSetOrder(1)
	
	If T3Q->(MsSeek(xFilial("T3Q")+T3P->(T3P_ID + T3P_VERSAO) ) )
		/*------------------------------------------
		T3Q - Informações dos Pagamentos Efetuados
		--------------------------------------------*/	
		For nT3Q := 1 To oModel:GetModel( "MODEL_T3Q" ):Length() 
			oModel:GetModel( "MODEL_T3Q" ):GoLine(nT3Q)						
			If !oModel:GetModel( "MODEL_T3Q" ):IsDeleted()								
				aAdd(aGravaT3Q,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
				                oModelT3Q:GetValue("T3Q_TPPGTO"),;
				                oModelT3Q:GetValue("T3Q_INDRES"),;
				                oModelT3Q:GetValue("T3Q_IDPAIS"),;
				                oModelT3Q:GetValue("T3Q_INDNIF"),;
								oModelT3Q:GetValue("T3Q_NIFBEN"),;
								oModelT3Q:GetValue("T3Q_DLOUGR"),;
				                oModelT3Q:GetValue("T3Q_NUMLOG"),;
				                oModelT3Q:GetValue("T3Q_COMPLE"),;
								oModelT3Q:GetValue("T3Q_BAIRRO"),;
								oModelT3Q:GetValue("T3Q_CIDADE"),;
								oModelT3Q:GetValue("T3Q_CEP")})
				              					  
				/*------------------------------------------
				   T3R - Detalhamento dos pagamentos efetuados, apurados em S-1200 ou S-1202/
				   Detalhamento dos pagamentos efetuados relativos a rescisões contratuais
				--------------------------------------------*/			  		
				For nT3R := 1 to oModel:GetModel( "MODEL_T3R" ):Length()
					oModel:GetModel( "MODEL_T3R" ):GoLine(nT3R)
					If !oModel:GetModel( "MODEL_T3R" ):IsEmpty()	
						If !oModel:GetModel( "MODEL_T3R" ):IsDeleted()
							aAdd (aGravaT3R ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
											  oModelT3Q:GetValue("T3Q_TPPGTO"),;
											  oModelT3R:GetValue('T3R_PERREF'),; 
											  oModelT3R:GetValue('T3R_IDEDMD'),;
											  oModelT3R:GetValue('T3R_INDPGT'),;
											  oModelT3R:GetValue('T3R_VLRLIQ')})
												  															  
							/*------------------------------------------
							LE2 - Retenções efetuadas (Rubrica)
							--------------------------------------------*/	
						   For nLE2 := 1 to oModel:GetModel( "MODEL_LE2" ):Length()
											  oModel:GetModel( "MODEL_LE2" ):GoLine(nLE2)
								If !oModel:GetModel( "MODEL_LE2" ):IsEmpty()	
									If !oModel:GetModel( "MODEL_LE2" ):IsDeleted()
										aAdd (aGravaLE2 ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
														  oModelT3Q:GetValue("T3Q_TPPGTO"),;
														  oModelT3R:GetValue('T3R_PERREF'),; 
														  oModelT3R:GetValue('T3R_IDEDMD'),;
														  oModelT3R:GetValue('T3R_INDPGT'),;
														  oModelLE2:GetValue('LE2_IDRUBR'),;
												          oModelLE2:GetValue('LE2_QTDRUB'),;
												          oModelLE2:GetValue('LE2_FATRUB'),;
												          oModelLE2:GetValue('LE2_VLRRUB'),;
												          oModelLE2:GetValue('LE2_VLRUNI'),;
												          oModelLE2:GetValue('LE2_SEQUEN')})
							
								/*------------------------------------------
								LE3 - Informações sobre beneficiários de pensão alimentícia
								--------------------------------------------*/
										For nLE3 := 1 to oModel:GetModel( "MODEL_LE3" ):Length()
										  oModel:GetModel( "MODEL_LE3" ):GoLine(nLE3)
											If !oModel:GetModel( "MODEL_LE3" ):IsEmpty()	
												If !oModel:GetModel( "MODEL_LE3" ):IsDeleted()
													aAdd (aGravaLE3 ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
														   				oModelT3Q:GetValue("T3Q_TPPGTO"),;
														   				oModelT3R:GetValue('T3R_PERREF'),; 
														   				oModelT3R:GetValue('T3R_IDEDMD'),;
														  				oModelT3R:GetValue('T3R_INDPGT'),;
																		oModelLE2:GetValue('LE2_IDRUBR'),; 
																		oModelLE3:GetValue('LE3_CPFBEN'),;
												 		 				oModelLE3:GetValue('LE3_DTNSBE'),;
												 						oModelLE3:GetValue('LE3_NMBEN'),;
												 		 				oModelLE3:GetValue('LE3_VLRPEN')})												
												EndIF
											EndIF
										Next//LE3
								/**********************************************/
								
									EndIf
								EndIF
							Next//LE2		
						   /**********************************************/
						   
							/*------------------------------------------
							LE4 - Composição das bases de cálculo, deduções e isenções do IRRF 
							--------------------------------------------*/
							 For nLE4 := 1 to oModel:GetModel( "MODEL_LE4" ):Length()
											  oModel:GetModel( "MODEL_LE4" ):GoLine(nLE4)
								If !oModel:GetModel( "MODEL_LE4" ):IsEmpty()	
									If !oModel:GetModel( "MODEL_LE4" ):IsDeleted()
										aAdd (aGravaLE4 ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
														   	oModelT3Q:GetValue("T3Q_TPPGTO"),;
														   	oModelT3R:GetValue('T3R_PERREF'),; 
														   	oModelT3R:GetValue('T3R_IDEDMD'),;
														  	oModelT3R:GetValue('T3R_INDPGT'),; 
															oModelLE4:GetValue('LE4_IDRUBR'),;
												  			oModelLE4:GetValue('LE4_QTDRUB'),;
												  			oModelLE4:GetValue('LE4_FATRUB'),;
												  			oModelLE4:GetValue('LE4_VLRRUB'),;
												  			oModelLE4:GetValue('LE4_VLRUNI')})
									EndIf
								EndIF
							Next//LE4		
							/**********************************************/	
							
						EndIf
					EndIF
				Next//nT3R
				/**********************************************/
				
				
				/*------------------------------------------
				   T6P - Detalhamento dos pagamentos efetuados, apurados em S-1200 ou S-1202/
				   Detalhamento dos pagamentos efetuados relativos a rescisões contratuais
				--------------------------------------------*/			  		
				For nT6P := 1 to oModel:GetModel( "MODEL_T6P" ):Length()
					oModel:GetModel( "MODEL_T6P" ):GoLine(nT6P)
					If !oModel:GetModel( "MODEL_T6P" ):IsEmpty()	
						If !oModel:GetModel( "MODEL_T6P" ):IsDeleted()
							aAdd (aGravaT6P ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
											  oModelT3Q:GetValue("T3Q_TPPGTO"),;
											  oModelT6P:GetValue('T6P_PERREF'),; 
											  oModelT6P:GetValue('T6P_IDEDMD'),;
											  oModelT6P:GetValue('T6P_INDPGT'),;
											  oModelT6P:GetValue('T6P_VLRLIQ')})

							/*------------------------------------------
								T6Q - Retenções efetuadas (Rubrica)
							--------------------------------------------*/	
						   For nT6Q := 1 to oModel:GetModel( "MODEL_T6Q" ):Length()
											  oModel:GetModel( "MODEL_T6Q" ):GoLine(nT6Q)
								If !oModel:GetModel( "MODEL_T6Q" ):IsEmpty()	
									If !oModel:GetModel( "MODEL_T6Q" ):IsDeleted()
										aAdd (aGravaT6Q ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
														  oModelT3Q:GetValue("T3Q_TPPGTO"),;
														  oModelT6P:GetValue('T6P_PERREF'),; 
														  oModelT6P:GetValue('T6P_IDEDMD'),;
														  oModelT6P:GetValue('T6P_INDPGT'),;
														  oModelT6Q:GetValue('T6Q_IDRUBR'),;
												          oModelT6Q:GetValue('T6Q_QTDRUB'),;
												          oModelT6Q:GetValue('T6Q_FATRUB'),;
												          oModelT6Q:GetValue('T6Q_VLRRUB'),;
												          oModelT6Q:GetValue('T6Q_VLRUNI')})
							
									EndIf
								EndIF
							Next//T6Q		
						   /**********************************************/
						   
							/*------------------------------------------
								T6R - Composição das bases de cálculo, deduções e isenções do IRRF 
							--------------------------------------------*/
							 For nT6R := 1 to oModel:GetModel( "MODEL_T6R" ):Length()
											  oModel:GetModel( "MODEL_T6R" ):GoLine(nT6R)
								If !oModel:GetModel( "MODEL_T6R" ):IsEmpty()	
									If !oModel:GetModel( "MODEL_T6R" ):IsDeleted()
										aAdd (aGravaT6R ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
														  oModelT3Q:GetValue("T3Q_TPPGTO"),;
														  oModelT6P:GetValue('T6P_PERREF'),; 
														  oModelT6P:GetValue('T6P_IDEDMD'),;
														  oModelT6P:GetValue('T6P_INDPGT'),; 
														  oModelT6R:GetValue('T6R_IDRUBR'),;
												  		  oModelT6R:GetValue('T6R_QTDRUB'),;
												  		  oModelT6R:GetValue('T6R_FATRUB'),;
												  		  oModelT6R:GetValue('T6R_VLRRUB'),;
												  		  oModelT6R:GetValue('T6R_VLRUNI')})
									EndIf
								EndIF
							Next//T6R		
							/**********************************************/	
							
						EndIf
					EndIF
				Next//nT6P
				/**********************************************/
				
				
				/*------------------------------------------
				   T5U - Detalhamento Rub Recibo Férias
				--------------------------------------------*/			  		
				For nT5U := 1 to oModel:GetModel( "MODEL_T5U" ):Length()
					oModel:GetModel( "MODEL_T5U" ):GoLine(nT5U)
					If !oModel:GetModel( "MODEL_T5U" ):IsEmpty()	
						If !oModel:GetModel( "MODEL_T5U" ):IsDeleted()
							aAdd (aGravaT5U ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
											  oModelT3Q:GetValue("T3Q_TPPGTO"),;
											  oModelT5U:GetValue('T5U_IDCATE'),; 
											  oModelT5U:GetValue('T5U_DTINIG'),;
											  oModelT5U:GetValue('T5U_QTDIAS'),;
											  oModelT5U:GetValue('T5U_VLRLIQ')})
												  															  
							/*------------------------------------------
							T5Y - Retenções efetuadas (Rubrica)
							--------------------------------------------*/	
						   For nT5Y := 1 to oModel:GetModel( "MODEL_T5Y" ):Length()
											  oModel:GetModel( "MODEL_T5Y" ):GoLine(nT5Y)
								If !oModel:GetModel( "MODEL_T5Y" ):IsEmpty()	
									If !oModel:GetModel( "MODEL_T5Y" ):IsDeleted()
										aAdd (aGravaT5Y ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
														  oModelT3Q:GetValue("T3Q_TPPGTO"),;
														  oModelT5U:GetValue('T5U_IDCATE'),; 
														  oModelT5U:GetValue('T5U_DTINIG'),;
														  oModelT5Y:GetValue('T5Y_IDRUBR'),;
												          oModelT5Y:GetValue('T5Y_QTDRUB'),;
												          oModelT5Y:GetValue('T5Y_FATRUB'),;
												          oModelT5Y:GetValue('T5Y_VLRRUB'),;
												          oModelT5Y:GetValue('T5Y_VLRUNI')})
							
							
								/*------------------------------------------
								T5Z - Informações sobre beneficiários de pensão alimentícia
								--------------------------------------------*/
										For nT5Z := 1 to oModel:GetModel( "MODEL_T5Z" ):Length()
										  oModel:GetModel( "MODEL_T5Z" ):GoLine(nT5Z)
											If !oModel:GetModel( "MODEL_T5Z" ):IsEmpty()	
												If !oModel:GetModel( "MODEL_T5Z" ):IsDeleted()
													aAdd (aGravaT5Z ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
														   				oModelT3Q:GetValue("T3Q_TPPGTO"),;
														   				oModelT5U:GetValue('T5U_IDCATE'),; 
														   				oModelT5U:GetValue('T5U_DTINIG'),;
																		oModelT5Y:GetValue('T5Y_IDRUBR'),; 
																		oModelT5Z:GetValue('T5Z_CPFBEN'),;
												 		 				oModelT5Z:GetValue('T5Z_DTNSBE'),;
												 						oModelT5Z:GetValue('T5Z_NMBEN'),;
												 		 				oModelT5Z:GetValue('T5Z_VLRPEN')})												
												EndIF
											EndIF
										Next//T5Z
								/**********************************************/
								
									EndIf
								EndIF
							Next//T5Y		
						   /**********************************************/
						   
						EndIf
					EndIF
				Next//T5U
				/**********************************************/
				
				/*------------------------------------------
				   T5V - Pgto Relat Compet Anteriores  
				--------------------------------------------*/			  		
				For nT5V := 1 to oModel:GetModel( "MODEL_T5V" ):Length()
					oModel:GetModel( "MODEL_T5V" ):GoLine(nT5V)
					If !oModel:GetModel( "MODEL_T5V" ):IsEmpty()	
						If !oModel:GetModel( "MODEL_T5V" ):IsDeleted()
							aAdd (aGravaT5V ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
											  oModelT3Q:GetValue("T3Q_TPPGTO"),;
											  oModelT5V:GetValue('T5V_IDCATE')})
												  															  
							/*------------------------------------------
							T5X - Retenções efetuadas (Rubrica)
							--------------------------------------------*/	
						   For nT5X := 1 to oModel:GetModel( "MODEL_T5X" ):Length()
											  oModel:GetModel( "MODEL_T5X" ):GoLine(nT5X)
								If !oModel:GetModel( "MODEL_T5X" ):IsEmpty()	
									If !oModel:GetModel( "MODEL_T5X" ):IsDeleted()
										aAdd (aGravaT5X ,{oModelT3Q:GetValue("T3Q_DTPGTO"),;
														  oModelT3Q:GetValue("T3Q_TPPGTO"),;
														  oModelT5V:GetValue('T5V_IDCATE'),; 
														  oModelT5X:GetValue('T5V_SEQUEN'),;
														  oModelT5X:GetValue('T5X_IDTPIR'),;
												          oModelT5X:GetValue('T5X_VLRBCI')})
							
									EndIf
								EndIF
							Next//T5X		
						   /**********************************************/
						EndIf
					EndIF
				Next//nT5V
				/**********************************************/
			EndIf
		Next //nT3Q
		/**********************************************/
	EndIf			
	/*---------------------------------------------------------- 
	Seto o campo como Inativo e gravo a versao do novo registro
	no registro anterior                                       
	          
	ATENCAO -> A alteracao destes campos deve sempre estar     
	abaixo do Loop do For, pois devem substituir as informacoes
	que foram armazenadas no Loop acima 
	-----------------------------------------------------------*/                        
	FAltRegAnt( "T3P", "2" )
	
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
	
	/*------------------------------------------
		T3P - Pgto Rendimentos do Trabalho  
	--------------------------------------------*/	                		
	For nI := 1 to Len( aGrava )
		oModel:LoadValue( "MODEL_T3P", aGrava[ nI, 1 ], aGrava[ nI, 2 ] )
	Next nI      
	
	/*------------------------------------------
	T3Q - Informações dos Pagamentos Efetuados
	--------------------------------------------*/
	For nT3Q := 1 to Len( aGravaT3Q )
	
		oModel:GetModel( 'MODEL_T3Q' ):LVALID	:= .T.
		
		If nT3Q > 1
			oModel:GetModel( "MODEL_T3Q" ):AddLine()
		EndIf
		
		oModel:LoadValue( "MODEL_T3Q", "T3Q_DTPGTO" , aGravaT3Q[nT3Q][1] )
		oModel:LoadValue( "MODEL_T3Q", "T3Q_TPPGTO" , aGravaT3Q[nT3Q][2] )
		oModel:LoadValue( "MODEL_T3Q", "T3Q_INDRES",  aGravaT3Q[nT3Q][3] )
		oModel:LoadValue( "MODEL_T3Q", "T3Q_IDPAIS",  aGravaT3Q[nT3Q][4] )
		oModel:LoadValue( "MODEL_T3Q", "T3Q_INDNIF",  aGravaT3Q[nT3Q][5] )
		oModel:LoadValue( "MODEL_T3Q", "T3Q_NIFBEN",  aGravaT3Q[nT3Q][6] )
		oModel:LoadValue( "MODEL_T3Q", "T3Q_DLOUGR",  aGravaT3Q[nT3Q][7] )
		oModel:LoadValue( "MODEL_T3Q", "T3Q_NUMLOG",  aGravaT3Q[nT3Q][8] )
		oModel:LoadValue( "MODEL_T3Q", "T3Q_COMPLE",  aGravaT3Q[nT3Q][9] )
		oModel:LoadValue( "MODEL_T3Q", "T3Q_BAIRRO",  aGravaT3Q[nT3Q][10] )
		oModel:LoadValue( "MODEL_T3Q", "T3Q_CIDADE",  aGravaT3Q[nT3Q][11] )
		oModel:LoadValue( "MODEL_T3Q", "T3Q_CEP"   ,  aGravaT3Q[nT3Q][12] )	
		
		/*------------------------------------------------------------------------------
		T3R - Detalhamento dos pagamentos efetuados, apurados em S-1200 ou S-1202/
		Detalhamento dos pagamentos efetuados relativos a rescisões contratuais
		--------------------------------------------------------------------------------*/			  		
		nT3RAdd := 1	
		For nT3R := 1 to Len( aGravaT3R )		
			If  DTOS(aGravaT3R[nT3R][1])+aGravaT3R[nT3R][2] == DTOS(aGravaT3Q[nT3Q][1])+aGravaT3Q[nT3Q][2]
				oModel:GetModel( "MODEL_T3R" ):LVALID := .T.
				
				If nT3RAdd > 1
					oModel:GetModel( "MODEL_T3R" ):AddLine()
				EndIf
				
				oModel:LoadValue( "MODEL_T3R", "T3R_PERREF", aGravaT3R[nT3R][3] )
				oModel:LoadValue( "MODEL_T3R", "T3R_IDEDMD", aGravaT3R[nT3R][4] )
				oModel:LoadValue( "MODEL_T3R", "T3R_INDPGT", aGravaT3R[nT3R][5] )
				oModel:LoadValue( "MODEL_T3R", "T3R_VLRLIQ", aGravaT3R[nT3R][6] )
				
				/*------------------------------------------
				LE2 - Retenções efetuadas (Rubrica)
				--------------------------------------------*/			
				nLE2Add := 1	
				For nLE2 := 1 to Len( aGravaLE2 )	
					If  DTOS(aGravaLE2[nLE2][1])+aGravaLE2[nLE2][2]+aGravaLE2[nLE2][3]+aGravaLE2[nLE2][4]+aGravaLE2[nLE2][5] == DTOS(aGravaT3R[nT3R][1])+aGravaT3R[nT3R][2]+aGravaT3R[nT3R][3]+aGravaT3R[nT3R][4]+aGravaT3R[nT3R][5]
						oModel:GetModel( "MODEL_LE2" ):LVALID := .T.
						
						If nLE2Add > 1
							oModel:GetModel( "MODEL_LE2" ):AddLine()
						EndIf
						
						oModel:LoadValue( "MODEL_LE2" , "LE2_IDRUBR", aGravaLE2[nLE2][6] )
						oModel:LoadValue( "MODEL_LE2" , "LE2_QTDRUB", aGravaLE2[nLE2][7] )
						oModel:LoadValue( "MODEL_LE2" , "LE2_FATRUB", aGravaLE2[nLE2][8] )
						oModel:LoadValue( "MODEL_LE2" , "LE2_VLRRUB", aGravaLE2[nLE2][9] )
						oModel:LoadValue( "MODEL_LE2" , "LE2_VLRUNI", aGravaLE2[nLE2][10] )
						oModel:LoadValue( "MODEL_LE2" , "LE2_SEQUEN", aGravaLE2[nLE2][11] )
						
						/*------------------------------------------------------------
						LE3 - Informações sobre beneficiários de pensão alimentícia
						--------------------------------------------------------------*/
						nLE3Add := 1	
						For nLE3 := 1 to Len( aGravaLE3 )									
							If  DTOS(aGravaLE3[nLE3][1])+aGravaLE3[nLE3][2]+aGravaLE3[nLE3][3]+aGravaLE3[nLE3][4]+aGravaLE3[nLE3][5]+aGravaLE3[nLE3][6] == DTOS(aGravaLE2[nLE2][1])+aGravaLE2[nLE2][2]+aGravaLE2[nLE2][3]+aGravaLE2[nLE2][4]+aGravaLE2[nLE2][5]+aGravaLE2[nLE2][6]
								oModel:GetModel( "MODEL_LE3" ):LVALID := .T.										

								If nLE3Add > 1
									oModel:GetModel( "MODEL_LE3" ):AddLine()
								EndIf											
							
								oModel:LoadValue( "MODEL_LE3" , "LE3_CPFBEN", aGravaLE3[nLE3][7] )
								oModel:LoadValue( "MODEL_LE3" , "LE3_DTNSBE", aGravaLE3[nLE3][8] )
								oModel:LoadValue( "MODEL_LE3" , "LE3_NMBEN",  aGravaLE3[nLE3][9] )
								oModel:LoadValue( "MODEL_LE3" , "LE3_VLRPEN", aGravaLE3[nLE3][10] )
								nLE3Add++
							EndIf
						Next//nLE3
						/**********************************************/
											
						nLE2Add++
					EndIf
				Next//LE2
				/**********************************************/
				
				/*----------------------------------------------------------------------------------
				LE4 - Composição das bases de cálculo, deduções e isenções do IRRF 
				-----------------------------------------------------------------------------------*/	
				nLE4Add := 1	
				For nLE4 := 1 to Len( aGravaLE4 )									
					If  DTOS(aGravaLE4[nLE4][1])+aGravaLE4[nLE4][2]+aGravaLE4[nLE4][3]+aGravaLE4[nLE4][4]+aGravaLE4[nLE4][5] == DTOS(aGravaT3R[nT3R][1])+aGravaT3R[nT3R][2]+aGravaT3R[nT3R][3]+aGravaT3R[nT3R][4]+aGravaT3R[nT3R][5]
						oModel:GetModel( "MODEL_LE4" ):LVALID := .T.										

						If nLE4Add > 1
							oModel:GetModel( "MODEL_LE4" ):AddLine()
						EndIf
									
						oModel:LoadValue( "MODEL_LE4" , "LE4_IDRUBR", aGravaLE4[nLE4][6] )
						oModel:LoadValue( "MODEL_LE4" , "LE4_QTDRUB", aGravaLE4[nLE4][7] )
						oModel:LoadValue( "MODEL_LE4" , "LE4_FATRUB", aGravaLE4[nLE4][8] )
						oModel:LoadValue( "MODEL_LE4" , "LE4_VLRUNI", aGravaLE4[nLE4][9] )
						oModel:LoadValue( "MODEL_LE4" , "LE4_VLRRUB", aGravaLE4[nLE4][10] )
								
						nLE4Add++										
					EndIf
				Next//nLE4	
				/**********************************************/			
				nT3RAdd++
			EndIf
		Next //nT3R			
		/**********************************************/
   	
   	
   		/*------------------------------------------------------------
			T6P - Detalhamento dos pagamentos efetuados, apurados em S-1200 ou S-1202/
		Detalhamento dos pagamentos efetuados relativos a rescisões contratuais
		--------------------------------------------------------------*/			  		
		nT6PAdd := 1	
		For nT6P := 1 to Len( aGravaT6P )		
			If  DTOS(aGravaT6P[nT6P][1])+aGravaT6P[nT6P][2] == DTOS(aGravaT3Q[nT3Q][1])+aGravaT3Q[nT3Q][2]
				oModel:GetModel( "MODEL_T6P" ):LVALID := .T.
				
				If nT6PAdd > 1
					oModel:GetModel( "MODEL_T6P" ):AddLine()
				EndIf
				
				oModel:LoadValue( "MODEL_T6P", "T6P_PERREF", aGravaT6P[nT6P][3] )
				oModel:LoadValue( "MODEL_T6P", "T6P_IDEDMD", aGravaT6P[nT6P][4] )
				oModel:LoadValue( "MODEL_T6P", "T6P_INDPGT", aGravaT6P[nT6P][5] )
				oModel:LoadValue( "MODEL_T6P", "T6P_VLRLIQ", aGravaT6P[nT6P][6] )
				
				
				/*------------------------------------------
				T6Q - Retenções efetuadas (Rubrica)
				--------------------------------------------*/							
				nT6QAdd := 1	
				For nT6Q := 1 to Len( aGravaT6Q )	
					If  DTOS(aGravaT6Q[nT6Q][1])+aGravaT6Q[nT6Q][2]+aGravaT6Q[nT6Q][3]+aGravaT6Q[nT6Q][4]+aGravaT6Q[nT6Q][5] == DTOS(aGravaT6P[nT6P][1])+aGravaT6P[nT6P][2]+aGravaT6P[nT6P][3]+aGravaT6P[nT6P][4]+aGravaT6P[nT6P][5]
						oModel:GetModel( "MODEL_T6Q" ):LVALID := .T.
						
						If nT6QAdd > 1
							oModel:GetModel( "MODEL_T6Q" ):AddLine()
						EndIf
						
						oModel:LoadValue( "MODEL_T6Q" , "T6Q_IDRUBR", aGravaT6Q[nT6Q][6]  )
						oModel:LoadValue( "MODEL_T6Q" , "T6Q_QTDRUB", aGravaT6Q[nT6Q][7]  )
						oModel:LoadValue( "MODEL_T6Q" , "T6Q_FATRUB", aGravaT6Q[nT6Q][8]  )
						oModel:LoadValue( "MODEL_T6Q" , "T6Q_VLRRUB", aGravaT6Q[nT6Q][9]  )
						oModel:LoadValue( "MODEL_T6Q" , "T6Q_VLRUNI", aGravaT6Q[nT6Q][10] )
						nT6QAdd++
					EndIf
				Next//T6Q
				/**********************************************/
				
				/*------------------------------------------
				T6R - Composição das bases de cálculo, deduções e isenções do IRRF 
				--------------------------------------------*/	
				nT6RAdd := 1	
				For nT6R := 1 to Len( aGravaT6R )									
					If  DTOS(aGravaT6R[nT6R][1])+aGravaT6R[nT6R][2]+aGravaT6R[nT6R][3]+aGravaT6R[nT6R][4]+aGravaT6R[nT6R][5] == DTOS(aGravaT6P[nT6P][1])+aGravaT6P[nT6P][2]+aGravaT6P[nT6P][3]+aGravaT6P[nT6P][4]+aGravaT6P[nT6P][5]
						oModel:GetModel( "MODEL_T6R" ):LVALID := .T.										

						If nT6RAdd > 1
							oModel:GetModel( "MODEL_T6R" ):AddLine()
						EndIf
									
						oModel:LoadValue( "MODEL_T6R" , "T6R_IDRUBR", aGravaT6R[nT6R][6] )
						oModel:LoadValue( "MODEL_T6R" , "T6R_QTDRUB", aGravaT6R[nT6R][7] )
						oModel:LoadValue( "MODEL_T6R" , "T6R_FATRUB", aGravaT6R[nT6R][8] )
						oModel:LoadValue( "MODEL_T6R" , "T6R_VLRUNI", aGravaT6R[nT6R][9] )
						oModel:LoadValue( "MODEL_T6R" , "T6R_VLRRUB", aGravaT6R[nT6R][10] )
								
						nT6RAdd++										
					EndIf
				Next//nT6R	
				/**********************************************/			
				nT6PAdd++
			EndIf
		Next //nT6P			
		/**********************************************/ 	
   	
   	
   		/*------------------------------------------
		T5U - Detalhamento dos pagamentos efetuados, apurados em S-1200 ou S-1202/
		Detalhamento dos pagamentos efetuados relativos a rescisões contratuais
		--------------------------------------------*/			  		
		nT5UAdd := 1		
		For nT5U := 1 to Len( aGravaT5U )		
			If  DTOS(aGravaT5U[nT5U][1])+aGravaT5U[nT5U][2] == DTOS(aGravaT3Q[nT3Q][1])+aGravaT3Q[nT3Q][2]
				oModel:GetModel( "MODEL_T5U" ):LVALID := .T.
				
				If nT5UAdd > 1
					oModel:GetModel( "MODEL_T5U" ):AddLine()
				EndIf
				
				oModel:LoadValue( "MODEL_T5U", "T5U_IDCATE", aGravaT5U[nT5U][3] )
				oModel:LoadValue( "MODEL_T5U", "T5U_DTINIG", aGravaT5U[nT5U][4] )
				oModel:LoadValue( "MODEL_T5U", "T5U_QTDIAS", aGravaT5U[nT5U][5] )
				oModel:LoadValue( "MODEL_T5U", "T5U_VLRLIQ", aGravaT5U[nT5U][6] )
				
				/*------------------------------------------
				T5Y - Retenções efetuadas (Rubrica)
				--------------------------------------------*/							
				nT5YAdd := 1	
				For nT5Y := 1 to Len( aGravaT5Y )	
					If  DTOS(aGravaT5Y[nT5Y][1])+aGravaT5Y[nT5Y][2]+aGravaT5Y[nT5Y][3]+DTOS(aGravaT5Y[nT5Y][4])== DTOS(aGravaT5U[nT5U][1])+aGravaT5U[nT5U][2]+aGravaT5U[nT5U][3]+DTOS(aGravaT5U[nT5U][4])
						oModel:GetModel( "MODEL_T5Y" ):LVALID := .T.
						
						If nT5YAdd > 1
							oModel:GetModel( "MODEL_T5Y" ):AddLine()
						EndIf
						
						
						oModel:LoadValue( "MODEL_T5Y" , "T5Y_IDRUBR", aGravaT5Y[nT5Y][5] )
						oModel:LoadValue( "MODEL_T5Y" , "T5Y_QTDRUB", aGravaT5Y[nT5Y][6] )
						oModel:LoadValue( "MODEL_T5Y" , "T5Y_FATRUB", aGravaT5Y[nT5Y][7] )
						oModel:LoadValue( "MODEL_T5Y" , "T5Y_VLRRUB", aGravaT5Y[nT5Y][8] )
						oModel:LoadValue( "MODEL_T5Y" , "T5Y_VLRUNI", aGravaT5Y[nT5Y][9] )
						
						/*------------------------------------------
						T5Z - Informações sobre beneficiários de pensão alimentícia
						--------------------------------------------*/
						nT5ZAdd := 1	
						For nT5Z := 1 to Len( aGravaT5Z )									
							If  DTOS(aGravaT5Z[nT5Z][1])+aGravaT5Z[nT5Z][2]+aGravaT5Z[nT5Z][3]+DTOS(aGravaT5Z[nT5Z][4])+aGravaT5Z[nT5Z][5] == DTOS(aGravaT5Y[nT5Y][1])+aGravaT5Y[nT5Y][2]+aGravaT5Y[nT5Y][3]+DTOS(aGravaT5Y[nT5Y][4])+aGravaT5Y[nT5Y][5]
								oModel:GetModel( "MODEL_T5Z" ):LVALID := .T.										

								If nT5ZAdd > 1
									oModel:GetModel( "MODEL_T5Z" ):AddLine()
								EndIf											
							
								oModel:LoadValue( "MODEL_T5Z" , "T5Z_CPFBEN", aGravaT5Z[nT5Z][6] )
								oModel:LoadValue( "MODEL_T5Z" , "T5Z_DTNSBE", aGravaT5Z[nT5Z][7] )
								oModel:LoadValue( "MODEL_T5Z" , "T5Z_NMBEN",  aGravaT5Z[nT5Z][8] )
								oModel:LoadValue( "MODEL_T5Z" , "T5Z_VLRPEN", aGravaT5Z[nT5Z][9] )
								nT5ZAdd++
							EndIf
						Next//T5Z
						/**********************************************/
											
						nT5YAdd++
					EndIf
				Next//T5Y
				/**********************************************/
					
				nT5UAdd++
			EndIf
		Next //T5U			
		/**********************************************/
   	
   	
		/*------------------------------------------
		T5V - Detalhamento dos pagamentos efetuados, apurados em S-1200 ou S-1202/
		Detalhamento dos pagamentos efetuados relativos a rescisões contratuais
		--------------------------------------------*/			  		
		nT5VAdd := 1	
		For nT5V := 1 to Len( aGravaT5V )		
			If  DTOS(aGravaT5V[nT5V][1])+aGravaT5V[nT5V][2] == DTOS(aGravaT3Q[nT3Q][1])+aGravaT3Q[nT3Q][2]
				oModel:GetModel( "MODEL_T5V" ):LVALID := .T.
				
				If nT5VAdd > 1
					oModel:GetModel( "MODEL_T5V" ):AddLine()
				EndIf
				
				oModel:LoadValue( "MODEL_T5V", "T5V_IDCATE", aGravaT5V[nT5V][3] )
				
				/*------------------------------------------
				T5X - Composição das bases de cálculo, deduções e isenções do IRRF 
				--------------------------------------------*/	
				nT5XAdd := 1	
				For nT5X := 1 to Len( aGravaT5X )									
					If  DTOS(aGravaT5X[nT5X][1])+aGravaT5X[nT5X][2]+aGravaT5X[nT5X][3]+aGravaT5X[nT5X][4] == DTOS(aGravaT5V[nT5V][1])+aGravaT5V[nT5V][2]+aGravaT5V[nT5V][3]+aGravaT5V[nT5V][4]
						oModel:GetModel( "MODEL_T5X" ):LVALID := .T.										

						If nT5XAdd > 1
							oModel:GetModel( "MODEL_T5X" ):AddLine()
						EndIf
						
						oModel:LoadValue( "MODEL_T5X" , "T5X_SEQUEN", aGravaT5X[nT5V][4] )			
						oModel:LoadValue( "MODEL_T5X" , "T5X_IDTPIR", aGravaT5X[nT5X][5] )
						oModel:LoadValue( "MODEL_T5X" , "T5X_VLRBCI", aGravaT5X[nT5X][6] )

						nT5XAdd++										
					EndIf
				Next//T5X	
				/**********************************************/			
				nT5VAdd++
			EndIf
		Next //nT5V			
		/**********************************************/

   Next //nT3Q
   /**********************************************/
	
	//Busco a nova versao do registro
	cVersao := xFunGetVer()
	
	/*---------------------------------------------------------
	ATENCAO -> A alteracao destes campos deve sempre estar      
	abaixo do Loop do For, pois devem substituir as informacoes
	que foram armazenadas no Loop acima                        
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_T3P", "T3P_VERSAO", cVersao )
	oModel:LoadValue( "MODEL_T3P", "T3P_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_T3P", "T3P_PROTPN", cProtocolo )
	oModel:LoadValue( "MODEL_T3P", "T3P_PROTUL", "" )
		
	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_T3P", "T3P_EVENTO", "E" )
	oModel:LoadValue( "MODEL_T3P", "T3P_ATIVO", "1" )

	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_T3P', 'T3P' )	
	EndIf

	FwFormCommit( oModel )
	TAFAltStat( 'T3P',"6" )

End Transaction

Return ( .T. )
